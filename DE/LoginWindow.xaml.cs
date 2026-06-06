using System.Linq;
using System.Windows;

namespace DE
{
    public partial class LoginWindow : Window
    {
        User23Entities db = new User23Entities();

        public LoginWindow()
        {
            InitializeComponent();
        }

        private void LoginButton_Click(object sender, RoutedEventArgs e)
        {
            var user = db.UserDE.FirstOrDefault(x =>
                x.Login == LoginTextBox.Text &&
                x.Password == PasswordBox.Password);

            if (user == null)
            {
                MessageBox.Show("Неверный логин или пароль");
                return;
            }
            MessageBox.Show("Добро пожаловать!" + user.FullName);
            ByRole(user.Role);
            Close();
        }

        private void GuestButton_Click(object sender, RoutedEventArgs e)
        {
            new GuestWindow().Show();
            Close();
        }

        private void ByRole(string role)
        {
            switch (role)
            {
                case "Администратор":
                    new AdminWindow().Show();
                    break;
                case "Клиент":
                    new ClientWindow().Show();
                    break;
            }
        }
    }
}
