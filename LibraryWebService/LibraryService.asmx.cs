using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.Services;

namespace LibraryWebService
{
    /// <summary>
    /// Summary description for LibraryService
    /// </summary>
    [WebService(Namespace = "http://tempuri.org/")]
    [WebServiceBinding(ConformsTo = WsiProfiles.BasicProfile1_1)]
    [System.ComponentModel.ToolboxItem(false)]
    // To allow this Web Service to be called from script, using ASP.NET AJAX, uncomment the following line. 
    // [System.Web.Script.Services.ScriptService]
    public class LibraryService : System.Web.Services.WebService
    {
        readonly string connection = ConfigurationManager.ConnectionStrings["myDB"].ConnectionString;
        DataHelper db;

        [WebMethod]
        public bool CheckUser(string username, string password)
        {
            db = new DataHelper(connection);
            string query = "select count(*) from Users where Username = @username and Password = @password";
            SqlParameter[] p = new SqlParameter[]
            {
                new SqlParameter("@username", username),
                new SqlParameter("@password", password)
            };

            return (int)db.ExecuteScalar(query, p) > 0;
        }

        [WebMethod]
        public bool RegisterUser(string username, string email, string password)
        {
            try
            {
                db = new DataHelper(connection);
                string query = "Insert into Users(Username, Email, Password) values(@username, @email, @password)";
                SqlParameter[] p =
                {
                    new SqlParameter("@username", username),
                    new SqlParameter("@email", email),
                    new SqlParameter("@password", password)
                };

                db.ExecuteNonQuery(query, p);
                return true;
            }
            catch (Exception ex)
            {
                return false;
            }
        }

        [WebMethod]
        public bool IsUsernameTaken(string username, string email)
        {
            db = new DataHelper(connection);
            string query = "Select count(*) from Users where Username = @username or Email = @email";
            SqlParameter[] p =
            {
                    new SqlParameter("@username", username),
                    new SqlParameter("@email", email)
                };

            return (int)db.ExecuteScalar(query, p) > 0;
        }

        [WebMethod]
        public DataTable GetGenres()
        {
            db = new DataHelper(connection);
            string query = "Select * from Genres";
            DataTable table = db.ExecuteReader(query);
            table.TableName = "Genres";

            return table;
        }

        [WebMethod]
        public DataTable GetBooks()
        {
            db = new DataHelper(connection);
            string query = "Select l.Id, l.Title, l.Author, l.Year, g.Name as Genre from Library l join Genres g on l.GenreId = g.GenreId";
            DataTable table = db.ExecuteReader(query);

            table.TableName = "Books";
            return table;
        }

        [WebMethod]
        public void DeleteBook(string id)
        {
            db = new DataHelper(connection);
            string query = "Delete from Library where Id = @id";
            SqlParameter[] p =
            {
                new SqlParameter("@id", id)
            };

            db.ExecuteNonQuery(query, p);
        }

        [WebMethod]
        public DataTable GetBookById(string id)
        {
            db = new DataHelper(connection);
            string query = "Select * from Library where id = @id";
            SqlParameter[] p =
            {
                new SqlParameter("@id", id)
            };

            DataTable table = db.ExecuteReader(query, p);
            table.TableName = "Book";

            return table;
        }

        [WebMethod]
        public void SaveBook(string id, string title, string author, string year, string genreId)
        {
            if (string.IsNullOrEmpty(title) || string.IsNullOrEmpty(genreId)) return;

            object sqlYear = DBNull.Value;
            if (!string.IsNullOrEmpty(year) && int.TryParse(year, out int validYear))
                sqlYear = validYear;

            db = new DataHelper(connection);

            if (string.IsNullOrEmpty(id)) // add
            {
                string query = "Insert into Library (Title, Author, Year, GenreId) values (@title, @author, @year, @genreId)";
                SqlParameter[] p = new SqlParameter[]
                {
                    new SqlParameter("@title",title),
                    new SqlParameter("@author",author),
                    new SqlParameter("@year",sqlYear),
                    new SqlParameter("@genreId",genreId)
                };

                db.ExecuteNonQuery(query, p);
            }
            else // edit
            {
                string query = "Update Library set Title = @title, Author = @author, Year = @year, GenreId = @genreId where Id = @id";
                SqlParameter[] p = new SqlParameter[]
                {
                    new SqlParameter("@id", id),
                    new SqlParameter("@title", title),
                    new SqlParameter("@author", author),
                    new SqlParameter("@year", sqlYear),
                    new SqlParameter("@genreId", genreId)
                };

                db.ExecuteNonQuery(query, p);
            }
        }
    }
}
