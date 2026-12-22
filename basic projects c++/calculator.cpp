#include <iostream>
using namespace std;

int main(){
    long double a{}, b{};
    cout<<"enter the value of a: "<<endl; 
    if (!(cin >> a)) {
        cerr << "Invalid first number." << endl;
        return 1;
    }
    cout<<"enter the value of b: "<<endl;
    if (!(cin >> b)) {
        cerr << "Invalid second number." << endl;
        return 1;
    }
    char op;
    cout<<"enter the sign: "<<endl;
    if (!(cin >> op)) {
        cerr << "Missing operator." << endl;
        return 1;
    }

    if(op == '+'){
       cout<<"the value of a+b is: "<<a+b<<endl;
    }
    else if (op == '-'){
       cout<<"the value of a-b is: "<<a-b<<endl;
    }
    else if (op == '*'){
       cout<<"the value of a*b is: "<<a*b<<endl;
    }
    else if (op == '/'){
       if (b == 0) {
           cerr << "Division by zero is not allowed." << endl;
           return 1;
       }
       cout<<"the value of a/b is: "<<a/b<<endl;
    }
    else{
        cerr << "Invalid operator." << endl;
        return 1;
    }

    
    return 0;
}
