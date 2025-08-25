#include <mysql.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

void showOrderInfo(const char* tracknumber) {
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

    // Checking the existence of a tracknumber in the OrderTable table
    char checkQuery[512];
    snprintf(checkQuery, sizeof(checkQuery), "SELECT * FROM OrderTable WHERE tracknumber = '%s'", tracknumber);

    if (mysql_query(conn, checkQuery)) {
        fprintf(stderr, "mysql_query() failed: %s\n", mysql_error(conn));
        mysql_close(conn);
        exit(1);
    }

    MYSQL_RES* result = mysql_store_result(conn);
    if (result == NULL) {
        fprintf(stderr, "mysql_store_result() failed: %s\n", mysql_error(conn));
        mysql_close(conn);
        exit(1);
    }

    // If the tracknumber does not exist in the OrderTable table
    if (mysql_num_rows(result) == 0) {
        printf("Tracknumber not found.\n");
        mysql_free_result(result);
        mysql_close(conn);
        exit(0);
    }

    // Extracting order data
    MYSQL_ROW row = mysql_fetch_row(result);
    char name[256];
    char weight[256];
    char size[256];
    char type[256];
    char price[256];
    char deliAddress[256];
    char deliveryAddress[256];
    char recieverName[256];
    char sendingDate[11];
    char approxReceiveDate[11];
    char status[256];

    strncpy(name, row[1], sizeof(name));
    strncpy(weight, row[2], sizeof(weight));
    strncpy(size, row[3], sizeof(size));
    strncpy(type, row[4], sizeof(type));
    strncpy(price, row[5], sizeof(price));
    strncpy(deliAddress, row[7], sizeof(deliveryAddress));
    strncpy(deliveryAddress, row[7], sizeof(deliveryAddress));
    strncpy(recieverName, row[8], sizeof(recieverName));
    strncpy(sendingDate, row[9], sizeof(sendingDate));
    strncpy(approxReceiveDate, row[10], sizeof(approxReceiveDate));
    strncpy(status, row[11], sizeof(status));

    mysql_free_result(result);

    // Determining the delivery address based on the post_office table
    char addressQuery[512];
    snprintf(addressQuery, sizeof(addressQuery), "SELECT address FROM post_office WHERE country = '%s'", deliveryAddress);

    if (mysql_query(conn, addressQuery)) {
        fprintf(stderr, "mysql_query() failed: %s\n", mysql_error(conn));
        mysql_close(conn);
        exit(1);
    }

    result = mysql_store_result(conn);
    if (result == NULL) {
        fprintf(stderr, "mysql_store_result() failed: %s\n", mysql_error(conn));
        mysql_close(conn);
        exit(1);
    }

    // Determining the delivery address based on the post_office table
    if (mysql_num_rows(result) > 0) {
        row = mysql_fetch_row(result);
        strncpy(deliveryAddress, row[0], sizeof(deliveryAddress));
    }

    mysql_free_result(result);

    // printing information about order
    printf("Name: %s\n", name);
    printf("Weight: %s\n", weight);
    printf("Size: %s\n", size);
    printf("Type: %s\n", type);
    printf("Price: %s\n", price);
    printf("Receiver's Name: %s\n", recieverName);
    printf("Delivery Country: %s\n", deliAddress);
    printf("Delivery Address: %s\n", deliveryAddress);
    printf("Sending Date: %s\n", sendingDate);
    printf("Approximate Receive Date: %s\n", approxReceiveDate);
    printf("Status: %s\n", status);

    mysql_close(conn);
}

int main() {
    char tracknumber[13];

    printf("Enter tracknumber: ");
    fgets(tracknumber, sizeof(tracknumber), stdin);
    remove_newline(tracknumber);

    showOrderInfo(tracknumber);

    return 0;
}

void remove_newline(char* str) {
    size_t len = strlen(str);
    if (len > 0 && str[len - 1] == '\n') {
        str[len - 1] = '\0';
    }
}

