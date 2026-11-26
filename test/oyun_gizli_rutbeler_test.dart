import 'package:flutter_test/flutter_test.dart';
import 'package:oyun_gizli_rutbeler/oyun_gizli_rutbeler.dart';
import 'package:studio_core/core/level_plan.dart';

void main() {
  test('33 dilde ad ve anlatım', () {
    expect(gizliRutbelerConfig.title.length, 33);
    expect(gizliRutbelerConfig.tagline.length, 33);
    for (final s in gizliRutbelerConfig.tutorial) {
      expect(s.text.length, 33);
    }
    expect(gizliRutbelerConfig.gameId, gizliRutbelerId);
    expect(gizliRutbelerRules.gameId, gizliRutbelerId);
    expect(gizliRutbelerRules.levelCount, 100000);
  });

  test('bölümler üretilir ve doğrulanır', () {
    expect(gizliRutbelerRules.localPlayers, 2);
    final planner = LevelPlanner(gameId: gizliRutbelerId, optionalMechanics: const []);
    for (final lv in [1, 77, 1500, 33333, 99999]) {
      final gl = gizliRutbelerRules.build(planner.spec(lv));
      expect(gl.validation.ok, isTrue, reason: 'bölüm $lv');
      final back = gl.puzzle.rules.parse(gl.puzzle.start.serialize());
      expect(back.serialize(), gl.puzzle.start.serialize());
    }
  }, timeout: const Timeout(Duration(minutes: 8)));
}
