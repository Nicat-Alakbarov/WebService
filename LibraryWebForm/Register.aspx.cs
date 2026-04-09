using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace LibraryWebForm
{
    public partial class Register : System.Web.UI.Page
    {
        LibraryService.LibraryService web = new LibraryService.LibraryService();

        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btnSubmit_ServerClick(object sender, EventArgs e)
        {
            string username = txtUsername.Value;
            string email = txtEmail.Value;
            string password = txtPasswd.Value;

            if (string.IsNullOrEmpty(username) || string.IsNullOrEmpty(email) || string.IsNullOrEmpty(password) )
            {
                return;
            }

            if (!web.IsUsernameTaken(username, email))
            {
                if (web.RegisterUser(username, email, password))
                {
                    Response.Redirect("Login.aspx");
                }
            }
        }
    }
}