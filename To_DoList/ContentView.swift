//
//  ContentView.swift
//  To_DoList
//
//  Created by Mohd Kamran on 10/2/25.
//

import SwiftUI

struct ContentView: View {
    //MARK:- Properties
    
    @State private var newTask: String = ""
    @State private var tasks: [String] = []

    
    //Body
    var body: some View {
        NavigationView{
            VStack{
                // MARK:- Input Field and Add Button
                
                HStack{
                    TextField("Enter new task", text: $newTask).textFieldStyle(RoundedBorderTextFieldStyle()).padding(.horizontal)
                    Button(action: addTask){
                        Image(systemName: "plus.circle.fill").font(.title).foregroundColor(.green)
                    }
                    .padding(.trailing)
                    
                }
                
                //list of task
                
                List{
                    ForEach(tasks, id: \.self) {
                        task in Text(task)
                    }
                    .onDelete(perform: deleteTask)
                }
                
            }
            .navigationTitle("To-Do List")
        }
    }
    
    //functions
    func addTask(){
        guard !newTask.isEmpty else{
            return
        }
        tasks.append(newTask)
        newTask = ""
    }
    
    func deleteTask(at offsets: IndexSet){
        tasks.remove(atOffsets: offsets)
        
    }
}
#Preview {
    ContentView()
}
