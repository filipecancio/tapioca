import Foundation
import CoreData

protocol DataControllerProtocol {
    func createExercise()
    func createWorkout()
    func createMeal()
    func fetchExercises() -> [Exercise]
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
    
    func createExercise(with exercise: ExerciseWrapper) -> Result<Exercise,Error>{
        let newExercise = Exercise(context: viewContext)
        newExercise.name = exercise.name
        
        do {
            try viewContext.save()
            return .success(newExercise)
        } catch {
            print("Coudn't save new exercise: \(error.localizedDescription)")
            return .failure(DataError.failedToCreate)
        }
    }
    
    func deleteExercise(exercise: Exercise) -> Result<String,Error>{
        let exerciseName = exercise.name ?? "Unknown"
        self.viewContext.delete(exercise)
        return .success(exerciseName)
    }
    
    func fetchExercises() -> Result<[Exercise],Error> {
        let request: NSFetchRequest<Exercise> = Exercise.fetchRequest()
        
        do {
            let exercises = try viewContext.fetch(request)
            return .success(exercises)
        } catch {
            print("Failed to fetch exercises: \(error.localizedDescription)")
            return .failure(DataError.failedToFetch)
        }
        
    }
    
    enum DataError: Error {
        case failedToCreate
        case failedToDelete
        case failedToFetch
        
        var description: String {
            switch self {
            case .failedToCreate: return "Failed to create new exercise"
            case .failedToDelete: return "Failed to delete exercise"
            case .failedToFetch: return "Failed to fetch exercises"
            }
        }
    }
}
