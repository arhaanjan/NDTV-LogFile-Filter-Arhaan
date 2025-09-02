using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace LogFileFilter_Arhaan
{
    public partial class WebForm1 : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void Button1_Click(object sender, EventArgs e)
        {
            string date = datepicker.Value;
            string dateX = String.Join("", date.Split('/'));
            string x = dateX.Substring(0,2);
            string y = dateX.Substring(2,2);
            string z = dateX.Substring(4,4);
            string dateF = y + x + z;

            string dateFF = "";
            int ddvalue = ddType.SelectedIndex;
            if (ddvalue == 0)
            {
                Response.Write("<script>alert('Select an event')</script>");
            }
            else if (dateF == "")
            {
                Response.Write("<script>alert('Insert a valid date')</script>");
            }
            else
            {

                if (dateF[0].Equals('0'))
                {
                    dateFF = dateF.Remove(0, 1);

                    if (dateFF[1].Equals('0'))
                    {
                        dateFF = dateF.Remove(1, 1);
                    }
                }
                else if (dateF[2].Equals('0'))
                {
                    dateFF = dateF.Remove(2, 1);
                }
                string lineOfText;
                try
                {
                    var filestream = new System.IO.FileStream("C:\\Users\\DELL\\Downloads\\Compressed\\Projects NDTV-20250801T140354Z-1-001\\Projects NDTV\\LogFileFilter_Arhaan\\App_Data\\" + dateFF + ".txt",
                                                  System.IO.FileMode.Open,
                                                  System.IO.FileAccess.Read,
                                                  System.IO.FileShare.ReadWrite);
                    var file = new System.IO.StreamReader(filestream, System.Text.Encoding.UTF8, true, 128);
                    if (ddvalue == 1)
                    {
                        DataTable dt = new DataTable();
                        dt.Columns.Add("Info");
                        dt.Columns.Add("Date");
                        dt.Columns.Add("Time");
                        while ((lineOfText = file.ReadLine()) != null)
                        {
                            if (lineOfText.Contains("IN-BREAK HIT"))
                            {

                                var dr = dt.NewRow();
                                dr["Info"] = "IN BREAK";
                                dr["Date"] = lineOfText.Substring(0, 10);
                                dr["Time"] = lineOfText.Substring(11, 8);
                                dt.Rows.Add(dr);
                                Gridview1.DataSource = dt;
                                Gridview1.DataBind();


                            }

                        }

                    }

                    if (ddvalue == 2)
                    {
                        DataTable dt = new DataTable();
                        dt.Columns.Add("Info");
                        dt.Columns.Add("Date");
                        dt.Columns.Add("Time");
                        while ((lineOfText = file.ReadLine()) != null)
                        {
                            if (lineOfText.Contains("OUT-BREAK HIT"))
                            {

                                var dr = dt.NewRow();
                                dr["Info"] = "Out Break";
                                dr["Date"] = lineOfText.Substring(0, 10);
                                dr["Time"] = lineOfText.Substring(11, 8);
                                dt.Rows.Add(dr);
                                Gridview1.DataSource = dt;
                                Gridview1.DataBind();


                            }

                        }

                    }


                }
                catch (Exception ex)
                {
                    Response.Write("<script>alert('File does not exist')</script>");
                    string cep = ex.ToString();
                }
            }

        }
    }
}