using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace LibraryWebForm
{
    public partial class Login : System.Web.UI.Page
    {
        LibraryService.LibraryService web = new LibraryService.LibraryService();
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btnLogin_ServerClick(object sender, EventArgs e)
        {
            string username = txtUsername.Value;
            string password = txtPasswd.Value;
            if (web.CheckUser(username, password))
            {
                Session["username"] = username;
                Response.Redirect("Library.aspx");
            }
            
        }
    }
}