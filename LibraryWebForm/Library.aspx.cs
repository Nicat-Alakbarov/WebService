using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace LibraryWebForm
{
    public partial class Library : System.Web.UI.Page
    {
        LibraryService.LibraryService web = new LibraryService.LibraryService();

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["username"] == null)
            {
                Response.Redirect("Login.aspx");
                return;
            }

            userName.InnerHtml = Session["username"].ToString();

            if (!IsPostBack)
            {
                LoadGenres();

                string id = Request.QueryString["id"];
                string action = Request.QueryString["action"];

                if (!string.IsNullOrEmpty(id) && !string.IsNullOrEmpty(action))
                {
                    if (action == "edit") FillFormForEdit(id);
                    if (action == "delete") DeleteBook(id);
                }

                LoadLibraryTable();
            }

        }

        protected void btn_logout_ServerClick(object sender, EventArgs e)
        {
            Session.Abandon();
            Response.Redirect("Login.aspx");
        }

        protected void LoadGenres()
        {
            DataTable table = web.GetGenres();

            ddlGenre.Items.Clear(); 
            ddlGenre.Items.Add(new ListItem("Janr seçin...", ""));

            foreach (DataRow row in table.Rows)
            {
                ddlGenre.Items.Add(new ListItem(row["Name"].ToString(), row["GenreId"].ToString()));
            }
        }

        protected void LoadLibraryTable()
        {
            library.InnerHtml = "";
            int i = 0;
            DataTable table = web.GetBooks();

            emptyMsg.Visible = (table.Rows.Count < 1);

            foreach (DataRow row in table.Rows)
            {
                i++;
                library.InnerHtml += $@"
                <tr>
                    <td>{i}</td>
                    <td>{row["Title"]}</td>
                    <td>{row["Author"]}</td>
                    <td>{row["Year"]}</td>
                    <td>{row["Genre"]}</td>
                    <td>
                        <a href='Library.aspx?action=edit&id={row["id"]}' class='action-link link-edit'>Redaktə</a>
                        <a href='Library.aspx?action=delete&id={row["id"]}' class='action-link link-delete' onclick='return confirm(""Silinsin?"")'>Sil</a>
                    </td>
                </tr>";
            }
            bookCount.InnerText = i.ToString();
        }

        protected void btn_save_ServerClick(object sender, EventArgs e)
        {
            string id = Request.QueryString["id"];

            web.SaveBook(id, txtTitle.Value, txtAuthor.Value, txtYear.Value, ddlGenre.Value);

            Response.Redirect("Library.aspx");
        }

        protected void FillFormForEdit(string id)
        {
            DataTable table = web.GetBookById(id);
            if (table.Rows.Count > 0)
            {
                DataRow row = table.Rows[0];
                txtTitle.Value = row["Title"].ToString();
                txtAuthor.Value = row["Author"].ToString();
                txtYear.Value = row["Year"].ToString();
                ddlGenre.Value = row["GenreId"].ToString();
                btn_save.InnerText = "Yenilə";
            }
        }

        protected void DeleteBook(string id)
        {
            web.DeleteBook(id);
            Response.Redirect("Library.aspx");
        }

    }
}