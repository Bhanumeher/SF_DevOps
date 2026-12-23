public with sharing class Techzy {

    private String companyName;

    // Constructor
    public Techzy() {
        this.companyName = 'Techzy';
    }

    // Simple getter
    public String getGreeting() {
        return 'Welcome to ' + companyName + '!';
    }

    // Query Accounts (respects sharing rules and field-level security)
    public List<Account> getRecentAccounts(Integer maxRecords) {
        return [
            SELECT Id, Name, Industry
            FROM Account
            WITH USER_MODE
            ORDER BY CreatedDate DESC
            LIMIT :maxRecords
        ];
    }

    // Create a Contact
    public Contact createContact(String firstName, String lastName, Id accountId) {
        Contact c = new Contact(FirstName = firstName, LastName = lastName, AccountId = accountId);
        insert as user c;
        return c;
    }
}
// Sample Apex class created by bob.

// Techzy consulting

// created by superman

// created by venom

// created by deadpool

