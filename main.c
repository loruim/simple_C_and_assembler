#include <stdio.h>
#include <stdlib.h>
#include <time.h>

extern void process_array(int *arr, int rows, int cols);

int main() {
    int rows, cols;
    int low = 0;
    int high = 100;

    printf("Hello word!");

    printf("Количество строк: ");
    scanf("%d", &rows);

    printf("Количество столбцов: ");
    scanf("%d", &cols);

    printf("Нижняя граница диапазона: ");
    scanf("%d", &low);

    printf("Верхняя граница диапазона: ");
    scanf("%d", &high);

    int *arr = (int*)malloc(rows * cols * sizeof(int));

    if (rows <= 0 || cols <= 0 || low < 0 || high < low) {
        printf("Некорректные входные данные\n");
        return 1;
    }

    srand(time(NULL));

    for (int i = 0; i < rows; i++) {
        for (int j = 0; j < cols; j++) {
            arr[i * cols + j] = low + rand() % (high - low);
        }
    }

    printf("Массив %dx%d:\n", cols, rows);
    for (int i = 0; i < rows; i++) {
        for (int j = 0; j < cols; j++) {
            printf("%3d ", arr[i * cols + j]);
        }
        printf("\n");
    }

    process_array(arr, rows, cols);

    printf("Результат\n");
    for (int i = 0; i < rows; i++) {
        for (int j = 0; j < cols; j++) {
            printf("%3d ", arr[i * cols + j]);
        }
        printf("\n");
    }
    free(arr);

    return 0;
}
