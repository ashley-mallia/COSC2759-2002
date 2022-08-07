const mockingoose = require('mockingoose');
const Note = require("../../models/note")

// Unit Tests only test the validation built into Note

describe('mockingoose', () => {
    beforeEach(() => {
        mockingoose.resetAll();
        jest.clearAllMocks()
    })

    describe("Test Both Fields Are Set", () => {
        it('Validate Model', async () => {
            const note = new Note({
                title: "Task Note",
                description: "Description" // "This can't be blank"
            });

            const result = await note.validateSync();
            expect(result).toBe(undefined);
        });
    })
})
