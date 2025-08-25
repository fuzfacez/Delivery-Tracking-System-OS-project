#include <mysql.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <time.h>

void sender() {
    MYSQL* conn = mysql_init(NULL);

    if (conn == NULL) {
        fprintf(stderr, "mysql_init() failed\n");
        exit(1);
    }

    const char* server = "localhost";
    const char* user = "root";
    const char* password = "root04";
    const char* database = "OSproject";

    if (mysql_real_connect(conn, server, user, password, database, 0, NULL, 0) == NULL) {
        fprintf(stderr, "mysql_real_connect() failed: %s\n", mysql_error(conn));
        mysql_close(conn);
        exit(1);
    }

    char name[256];
    char weight[256];
    char size[256];
    char type[256];
    char price[256];
    char deliveryAddress[256];
    char recieverName[256];
    char currentLocation[256];

    printf("Enter product name: ");
    fgets(name, sizeof(name), stdin);
    remove_newline(name);

    printf("Enter weight in kg: ");
    fgets(weight, sizeof(weight), stdin);
    remove_newline(weight);

    printf("Enter size in cm: ");
    fgets(size, sizeof(size), stdin);
    remove_newline(size);

    printf("Enter type: ");
    fgets(type, sizeof(type), stdin);
    remove_newline(type);

    printf("Enter price: ");
    fgets(price, sizeof(price), stdin);
    remove_newline(price);

    printf("Enter delivery address: ");
    fgets(deliveryAddress, sizeof(deliveryAddress), stdin);
    remove_newline(deliveryAddress);

    printf("Enter reciever's name: ");
    fgets(recieverName, sizeof(recieverName), stdin);
    remove_newline(recieverName);
    
    printf("Enter your current Location, so our courier could find you: ");
    fgets(currentLocation, sizeof(currentLocation), stdin);
    remove_newline(currentLocation);
    
    // Generation of new unique tracknumber 
    char tracknumber[13];
    snprintf(tracknumber, sizeof(tracknumber), "%c%c%c%u%c%c%c%u",
             'A' + rand() % 26, 'A' + rand() % 26, 'A' + rand() % 26,
             (unsigned int)time(NULL), 'X', 'Y', 'Z', rand() % 1000);

    // Recieving current time in format YYYY-MM-DD
    time_t rawtime;
    struct tm* timeinfo;
    time(&rawtime);
    timeinfo = localtime(&rawtime);
    char sendingDate[11];
    strftime(sendingDate, sizeof(sendingDate), "%Y-%m-%d", timeinfo);

    // Generation of the approximate date of receipt from 5 days to 3 months from the date of dispatch
    timeinfo->tm_mday += rand() % (90 - 5 + 1) + 5; 
    mktime(timeinfo); 
    char approxReceiveDate[11];
    strftime(approxReceiveDate, sizeof(approxReceiveDate), "%Y-%m-%d", timeinfo);

    // Adding a new row to the Order Table
    char query[1024];
    snprintf(query, sizeof(query),
             "INSERT INTO OrderTable (name, weight, size, type, price, deliveryAddress, recieverName, "
             "tracknumber, sendingDateddmmyyyy, approxReceiveDate, status, currentLocation) "
             "VALUES ('%s', '%s', '%s', '%s', '%s', '%s', '%s', '%s', '%s', '%s', 'on his way' ,'%s')",
             name, weight, size, type, price, deliveryAddress, recieverName,
             tracknumber, sendingDate, approxReceiveDate, currentLocation);

    if (mysql_query(conn, query)) {
        fprintf(stderr, "mysql_query() failed: %s\n", mysql_error(conn));
        mysql_close(conn);
        exit(1);
    }

    printf("We have received your order. The courier on his the way. Your tracknumber is: %s\n", tracknumber);

    mysql_close(conn);
}

void remove_newline(char* str) {
    size_t len = strlen(str);
    if (len > 0 && str[len - 1] == '\n') {
        str[len - 1] = '\0';
    }
}

int main() {
    sender();
    return 0;
}

