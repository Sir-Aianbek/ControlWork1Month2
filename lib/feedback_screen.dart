import 'package:flutter/material.dart';

// ══════════════════════════════════════════════════════════════
// STATELESS ЧАСТЬ — заголовок и описание
// StatelessWidget НЕ меняется при действиях пользователя
// Используем его для статичного контента (заголовок, описание)
// ══════════════════════════════════════════════════════════════
class FeedbackHeader extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Заголовок «Обратная связь»
        Text(
          'Обратная связь',
          style: TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.bold,
            color: Colors.indigo,
          ),
        ),

        SizedBox(height: 8),

        // Краткое описание под заголовком
        Text(
          'Напишите ваше имя и нажмите «Отправить».\nМы обязательно вам ответим!',
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 14,
            color: Colors.grey.shade600,
          ),
        ),
      ],
    );
  }
}

// ══════════════════════════════════════════════════════════════
// STATEFUL ЧАСТЬ — экран с формой
// StatefulWidget используем потому что:
// 1) TextField меняет переменную name при вводе
// 2) Кнопка меняет isSent → UI обновляется
// Заголовок (FeedbackHeader) остаётся неизменным — он StatelessWidget
// ══════════════════════════════════════════════════════════════
class FeedbackScreen extends StatefulWidget {
  @override
  FeedbackScreenState createState() => FeedbackScreenState();
}

class FeedbackScreenState extends State<FeedbackScreen> {
  // Переменные состояния (из подсказок задания)
  String name = '';    // Текст введённый пользователем
  bool isSent = false; // Флаг: была ли нажата кнопка «Отправить»

  // showError — флаг для показа красной подсказки под полем
  // true = показать ошибку, false = скрыть
  bool showError = false;

  // TextEditingController нужен для очистки поля после отправки
  final TextEditingController nameController = TextEditingController();

  // Метод отправки формы
  void handleSubmit() {
    // Проверка: имя не должно быть пустым
    // trim() убирает пробелы по краям — чтобы "   " тоже считалось пустым
    if (name.trim().isEmpty) {
      setState(() {
        showError = true; // Показываем красную подсказку под полем
      });
      return; // Выходим — форму не отправляем
    }

    // setState() сообщает Flutter: состояние изменилось, перерисуй UI
    setState(() {
      isSent = true;      // Поднимаем флаг — покажем текст «Отправлено!»
      showError = false;  // Скрываем ошибку при успешной отправке

      // Дополнительное задание: очищаем поле после отправки
      nameController.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFF5F5FF),

      // AppBar
      appBar: AppBar(
        title: Text(
          'Форма обратной связи',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        backgroundColor: Colors.indigo,
      ),

      body: Padding(
        padding: EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            // STATELESS ЧАСТЬ: заголовок и описание
            // FeedbackHeader — отдельный StatelessWidget
            // Он НИКОГДА не перерисовывается при изменении name/isSent
            FeedbackHeader(),

            SizedBox(height: 32),

            // STATEFUL ЧАСТЬ: поле ввода имени
            TextField(
              controller: nameController,

              // onChanged вызывается при каждом изменении текста в поле
              // value — текущее содержимое поля
              onChanged: (value) {
                name = value; // Сохраняем введённое имя

                // Если пользователь начал вводить — убираем ошибку
                if (showError && value.trim().isNotEmpty) {
                  setState(() {
                    showError = false;
                  });
                }
              },

              decoration: InputDecoration(
                labelText: 'Ваше имя',
                labelStyle: TextStyle(color: Colors.indigo),
                hintText: 'Введите ваше имя...',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(color: Colors.indigo, width: 2),
                ),
                // errorBorder — красная рамка когда есть ошибка
                errorBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(color: Colors.red, width: 2),
                ),
                focusedErrorBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(color: Colors.red, width: 2),
                ),
                filled: true,
                fillColor: Colors.white,
                prefixIcon: Icon(Icons.person, color: Colors.indigo),

                // errorText — красный текст под полем
                // Если showError == true — показываем подсказку
                // Если false — null означает "не показывать ошибку"
                errorText: showError ? 'Пожалуйста, введите ваше имя!' : null,
              ),
            ),

            SizedBox(height: 20),

            // Кнопка «Отправить» на всю ширину
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: handleSubmit,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.indigo,
                  foregroundColor: Colors.white,
                  padding: EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: Text(
                  'Отправить',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
              ),
            ),

            SizedBox(height: 24),

            // Текст «Отправлено!» — показываем ТОЛЬКО если isSent == true
            // if внутри Column — стандартный способ условного показа виджета
            if (isSent)
              Container(
                width: double.infinity,
                padding: EdgeInsets.all(16),
                decoration: BoxDecoration(
                  // Дополнительное задание: зелёный фон после отправки
                  color: Colors.green.shade50,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.green, width: 1.5),
                ),
                child: Text(
                  // Показываем имя которое было введено до очистки поля
                  'Отправлено! Спасибо, $name',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    // Дополнительное задание: зелёный цвет текста после отправки
                    color: Colors.green.shade700,
                  ),
                ),
              ),

            // Подсказка пока форма ещё не отправлена
            if (!isSent && !showError)
              Text(
                'Введите имя и нажмите кнопку',
                style: TextStyle(
                  color: Colors.grey.shade400,
                  fontSize: 13,
                ),
              ),
          ],
        ),
      ),
    );
  }
}
