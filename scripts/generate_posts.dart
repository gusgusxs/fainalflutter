import 'package:faker/faker.dart';
import 'package:pocketbase/pocketbase.dart';

void main() async {
  final pb = PocketBase('http://127.0.0.1:8090');
  final faker = Faker();

  for (int i = 0; i < 5; i++) {
    await pb.collection('post').create(body: {
      'title': faker.lorem.sentence(),
      'content': faker.lorem.sentences(3).join(' '),
      'author': faker.person.name(),
    });
  }
  print('✅ 5 Posts created successfully');
}
