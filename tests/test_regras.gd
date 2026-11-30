extends SceneTree
## Testes automatizados das regras do jogo (rodam sem abrir janela).
##   godot --headless --script res://tests/test_regras.gd
## Sai com código 1 se algum teste falhar, o que deixa o CI vermelho.

const VerdadeiroFalso = preload("res://scripts/verdadeiro_falso.gd")

var falhas := 0


func _init() -> void:
	_testa_bonus_de_gabarito()
	_testa_sem_bonus_quando_erra()
	_testa_sem_perguntas_nao_da_bonus()

	if falhas > 0:
		printerr("%d teste(s) falharam." % falhas)
		quit(1)
	else:
		print("Todos os testes passaram.")
		quit(0)


## Issue #6: acertar todas as perguntas soma o bônus de gabarito.
func _testa_bonus_de_gabarito() -> void:
	_igual(VerdadeiroFalso.pontos_do_desafio(3, 3), 90, "3 de 3 = 3 x 20 + 30 de bônus")


func _testa_sem_bonus_quando_erra() -> void:
	_igual(VerdadeiroFalso.pontos_do_desafio(2, 3), 40, "2 de 3 = só os acertos, sem bônus")
	_igual(VerdadeiroFalso.pontos_do_desafio(0, 3), 0, "0 de 3 = 0")


func _testa_sem_perguntas_nao_da_bonus() -> void:
	_igual(VerdadeiroFalso.pontos_do_desafio(0, 0), 0, "sem perguntas não há gabarito")


func _igual(obtido: int, esperado: int, nome: String) -> void:
	if obtido == esperado:
		print("  ok    %s" % nome)
	else:
		falhas += 1
		printerr("  FALHA %s: esperado %d, obtido %d" % [nome, esperado, obtido])
