import Foundation
import CoreData

protocol DataControllerProtocol {
    func createExercise()
    func createWorkout()
    func createMeal()
}

class DataController {
    
    let persistentContainer: NSPersistentContainer
    
    var viewContext: NSManagedObjectContext { persistentContainer.viewContext }
    
    init() {
        self.persistentContainer = NSPersistentContainer(name: "TapiocaModel")
        
        self.persistentContainer.loadPersistentStores { (description, error) in
            if let error = error as NSError? {
                fatalError("Unresolved error \(error), \(error.userInfo)")
            }
        }
    }
    
    func createExercise(){
        let newExercise = Exercise(context: viewContext)
        newExercise.name = "Test"
        
        do {
            try viewContext.save()
        } catch {
            print("Coudn't save new exercise: \(error.localizedDescription)")
        }
    }
}
