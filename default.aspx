<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="default.aspx.cs" Inherits="LogFileFilter_Arhaan.WebForm1" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Log File Filter</title>
    <script src="https://code.jquery.com/jquery-3.3.1.min.js"></script>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.0.2/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-EVSTQN3/azprG1Anm3QDgpJLIm9Nao0Yz1ztcQTwFspd3yD65VohhpuuCOmLASjC" crossorigin="anonymous"/>
    <script src="https://unpkg.com/gijgo@1.9.14/js/gijgo.min.js" type="text/javascript"></script>
    <link href="https://unpkg.com/gijgo@1.9.14/css/gijgo.min.css" rel="stylesheet" type="text/css" />
	<link rel="stylesheet" href="https://use.fontawesome.com/releases/v5.6.1/css/all.css" integrity="sha384-gfdkjb5BdAXd+lj+gudLWI+BXq4IuLW5IT+brZEZsLFm++aCMlF1V92rMkPaX4PP" crossorigin="anonymous"/>
  <style>
              body{
            margin:0;
            height:100vh;
            background: linear-gradient(to right,lightblue,lightgrey);
            display:flex;
            justify-items:center;
            justify-content:center;
    

        }
              .insideCard{
                width:35em;
                height:33em;
                background-color:snow;
                border-radius: 12px;
               
                margin-top:20px;
    

            }
              .txtbox{
                  border-radius:8px;
                  /*margin-left:50px;*/
                  
                  
                  
               
              }
              .filterBtn{
                  /*margin-left:300px;*/
                  border-radius:8px;
                  text-align:center;
                 
                  
              }
               .myGridClass {
     width: 100%;
     /*this will be the color of the odd row*/
     background-color: #fff;
     margin: 10px 0 20px 0;
     border: solid 6px #fff;
     border-collapse: collapse;
     font-size: 0.8em;
    
 }

     /*data elements*/
     .myGridClass td {
         padding: 2px;
         border: solid 1px #fff;
         color: #717171;
     }

     /*header elements*/
     .myGridClass th {
         padding: 4px 2px;
         color: #fff;
         background: #424242;
         border-left: solid 1px #525252;
         font-size: 0.9em;
         top:0;
         position:sticky;
         z-index:999;
         
     }

     /*his will be the color of even row*/
     .myGridClass .myAltRowClass {
         background: #fff  repeat-x top;
        
         
         
         
     }
     
    
     

     /*and finally, we style the pager on the bottom*/
     .myGridClass .myPagerClass {
         background: #424242;
     }

         .myGridClass .myPagerClass table {
             margin: 5px 0;
         }

         .myGridClass .myPagerClass td {
             border-width: 0;
             padding: 0 6px;
             border-left: solid 1px #666;
             font-weight: bold;
             color: #fff;
             line-height: 12px;
         }

         .myGridClass .myPagerClass a {
             color: #666;
             text-decoration: none;
         }

             .myGridClass .myPagerClass a:hover {
                 color: #000;
                 text-decoration: none;
             }
             .margindd{
                 border-radius: 8px;
                 margin-left: 218px;
                 margin-top: 8px;
                 background-color: lightgrey;
                
             }
             .sticky{
                 position:sticky;
                 z-index : 1000;
             }

             .grid-container{
                  overflow-y:auto;
                  max-height: 400px;
             }











  </style>

</head>

<body>
    <form id="form1" runat="server">
        <div>
            
            
            <div class="insideCard">
               

               <div align="center" class="sticky"> <input id="datepicker" runat="server" width="276" class="txtbox"/>
                <script class="txtbox" >
                $('#datepicker').datepicker({
                uiLibrary: 'bootstrap5'
                });
                </script>
               <asp:LinkButton runat="server" 
                ID="Button1" Text= "Filter"  OnClick="Button1_Click" CssClass="filterBtn"
                 Width="50px" 
                BackColor="black" ForeColor="white" > </asp:LinkButton></div>
                   <div class="sticky"><asp:DropDownList ID="ddType" runat="server" Height="25px" cssClass="margindd" Width="120px">
                    <asp:ListItem Value="0" >-- Select Log--</asp:ListItem>
                    <asp:ListItem >IN-BREAK HIT</asp:ListItem>
                    <asp:ListItem>OUT-BREAK HIT</asp:ListItem>
                </asp:DropDownList>
                 </div>
                
              <div class="grid-container">  <asp:GridView ID ="Gridview1" runat="server" AutoGenerateColumns="false"
                     CssClass="myGridClass"
                     AlternatingRowStyle-CssClass="myAltRowClass"> 
                    <Columns><asp:BoundField DataField="Info" HeaderText="Info"  />
                        <asp:BoundField DataField="Date" HeaderText="Date" ReadOnly="true" />
                        <asp:BoundField DataField="Time" HeaderText="Time" ReadOnly="true" /></Columns>
                   
                </asp:GridView></div>
               
              
               





            </div>

        </div>
     
    </form>
</body>
</html>
