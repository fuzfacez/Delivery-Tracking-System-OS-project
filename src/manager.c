#include <stdio.h>
#include <stdlib.h>
#include <mysql/mysql.h>

void editDataByBarcode(MYSQL *conn, const char *barcode) {
    char column[50], newValue[50];
    int productID;

    printf("Enter the name of the column you want to change: ");
    scanf("%s", column);

    // Формирование SQL-запроса для редактирования данных по Barcode
    char query[200];
    sprintf(query, "SELECT productID, %s FROM aboutOrder WHERE Barcode = '%s'", column, barcode);

    if (mysql_query(conn, query)) {
        fprintf(stderr, "Request error: %s\n", mysql_error(conn));
        return;
    }

    MYSQL_RES *result = mysql_store_result(conn);
    if (!result) {
        fprintf(stderr, "Error receiving a result: %s\n", mysql_error(conn));
        return;
    }

    MYSQL_ROW row = mysql_fetch_row(result);
    if (!row) {
        printf("Barcode '%s' does not exist in the database.\n", barcode);
        mysql_free_result(result);
        return;
    }

    printf("Enter the new value: ");
    scanf("%s", newValue);

    // Формирование SQL-запроса для обновления данных по Barcode
    sprintf(query, "UPDATE aboutOrder SET %s = '%s' WHERE Barcode = '%s'", column, newValue, barcode);

    if (mysql_query(conn, query)) {
        fprintf(stderr, "Request error: %s\n", mysql_error(conn));
        return;
    }

    printf("Data successfully updated!\n");
}

void deleteDataByBarcode(MYSQL *conn, const char *barcode) {
    // Формирование SQL-запроса для удаления данных по Barcode
    char query[200];
    sprintf(query, "DELETE FROM aboutOrder WHERE Barcode = '%s'", barcode);

    if (mysql_query(conn, query)) {
        fprintf(stderr, "Request error: %s\n", mysql_error(conn));
        return;
    }

    printf("Data with Barcode '%s' successfully deleted!\n", barcode);
}

int main() {
    MYSQL *conn;

    const char *server = "localhost";
    const char *user = "new_user";
    const char *password = "password";
    const char *database = "testBase";

    conn = mysql_init(NULL);

    if (!mysql_real_connect(conn, server, user, password, database, 0, NULL, 0)) {
        fprintf(stderr, "Connection error: %s\n", mysql_error(conn));
        return 1;
    }

        int choice = 0;
    do {
        char barcode[50];
        printf("Enter the Barcode you want to search (or enter 'exit' to quit): ");
        scanf("%s", barcode);

        if (strcmp(barcode, "exit") == 0) {
            printf("Exiting...\n");
            break; // Выход из цикла, если введено 'exit'
        }

        // Поиск данных по Barcode
        char query[200];
        sprintf(query, "SELECT * FROM aboutOrder WHERE Barcode = '%s'", barcode);

        if (mysql_query(conn, query)) {
            fprintf(stderr, "Request error: %s\n", mysql_error(conn));
            continue; // Продолжаем цикл, если запрос завершился ошибкой
        }

        MYSQL_RES *result = mysql_store_result(conn);
        if (!result) {
            fprintf(stderr, "Error receiving a result: %s\n", mysql_error(conn));
            continue; // Продолжаем цикл, если не удалось получить результат
        }

        int num_rows = mysql_num_rows(result);
        if (num_rows == 0) {
            printf("Barcode '%s' does not exist in the database.\n", barcode);
            mysql_free_result(result);
            continue; // Продолжаем цикл, если Barcode не найден
        }

        // Отображение названий столбцов
        MYSQL_FIELD *field;
        while ((field = mysql_fetch_field(result))) {
            printf("%s ", field->name);
        }
        printf("\n");

        // Отображение найденных данных
        int num_fields = mysql_num_fields(result);
        MYSQL_ROW row;
        while ((row = mysql_fetch_row(result))) {
            for (int i = 0; i < num_fields; i++) {
                printf("%s ", row[i] ? row[i] : "NULL");
            }
            printf("\n");
        }
        mysql_free_result(result);

        do {
            printf("Select an action:\n");
            printf("1. Edit data\n");
            printf("2. Delete data\n");
            printf("3. Enter another Barcode\n");
            printf("4. Exit\n");

            printf("Enter your choice: ");
            scanf("%d", &choice);

            switch (choice) {
                case 1:
                    editDataByBarcode(conn, barcode);
                    break;
                case 2:
                    deleteDataByBarcode(conn, barcode);
                    break;
                case 3:
                    break; // Продолжаем цикл для ввода нового Barcode
                case 4:
                    printf("Exiting...\n");
                    break;
                default:
                    printf("Invalid choice. Please enter a valid option.\n");
                    break;
            }
        } while (choice != 3 && choice != 4);

    } while (choice != 4);

    mysql_close(conn);
    return 0;
}
