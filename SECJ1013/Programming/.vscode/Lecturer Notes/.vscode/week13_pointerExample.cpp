#include <iostream>
using namespace std;

int main(){
    /*int vals[]={4,7,11}, *valptr;
    valptr= vals;//assign to first value of array
    valptr++;//points to the second value of array

    cout<<*valptr<<endl;
    cout<<*(valptr+1)<<endl;//must put bracket--or not it becomes a mathematical expression
    cout<<*valptr<<endl;//returns back to first value of array

    valptr +=1;
    cout<<*valptr<<endl;
    cout<<valptr-vals<<endl;
        cout<<vals[1]<<endl;
    cout<<valptr[1]<<endl;*/
    int abc=1;
    //int *valptr;//points to garbage address (unseen address)
    //correct statement
   // int *valptr=NULL; //--for uninitializes valptr
    int *valptr=&abc;
    if (!valptr)//to check and see for an invalid address
        cout<<"Not pointing to anything"<<endl;
        else
        cout<<"Pointing to something"<<endl;
    





    return 0;

}