#include <iostream>
#include <string>
#include <filesystem> 

const std::string TODO_FILE = (std::filesystem::path(std::getenv("HOME")) / ".todo_list.txt").string(); 


void listTo_Do(){}
void addTo_Do(){}
void removeTodo(){}

int main(int argc, char *argv[]) {
    if(argc < 2){
        std::cerr << "error\n"; 
    }
    return 0;
}
