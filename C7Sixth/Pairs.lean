module

public import C7Sixth.Part0
public import C7Sixth.Part1
public import C7Sixth.Part2
public import C7Sixth.Part3
public import C7Sixth.Part4
public import C7Sixth.Part5
public import C7Sixth.Part6
public import C7Sixth.Part7

set_option maxRecDepth 100000

@[expose] public section

namespace C7Sixth

theorem pieces : ∀ c, c < 71 → piece c = true
  | 0, _ => piece0
  | 1, _ => piece1
  | 2, _ => piece2
  | 3, _ => piece3
  | 4, _ => piece4
  | 5, _ => piece5
  | 6, _ => piece6
  | 7, _ => piece7
  | 8, _ => piece8
  | 9, _ => piece9
  | 10, _ => piece10
  | 11, _ => piece11
  | 12, _ => piece12
  | 13, _ => piece13
  | 14, _ => piece14
  | 15, _ => piece15
  | 16, _ => piece16
  | 17, _ => piece17
  | 18, _ => piece18
  | 19, _ => piece19
  | 20, _ => piece20
  | 21, _ => piece21
  | 22, _ => piece22
  | 23, _ => piece23
  | 24, _ => piece24
  | 25, _ => piece25
  | 26, _ => piece26
  | 27, _ => piece27
  | 28, _ => piece28
  | 29, _ => piece29
  | 30, _ => piece30
  | 31, _ => piece31
  | 32, _ => piece32
  | 33, _ => piece33
  | 34, _ => piece34
  | 35, _ => piece35
  | 36, _ => piece36
  | 37, _ => piece37
  | 38, _ => piece38
  | 39, _ => piece39
  | 40, _ => piece40
  | 41, _ => piece41
  | 42, _ => piece42
  | 43, _ => piece43
  | 44, _ => piece44
  | 45, _ => piece45
  | 46, _ => piece46
  | 47, _ => piece47
  | 48, _ => piece48
  | 49, _ => piece49
  | 50, _ => piece50
  | 51, _ => piece51
  | 52, _ => piece52
  | 53, _ => piece53
  | 54, _ => piece54
  | 55, _ => piece55
  | 56, _ => piece56
  | 57, _ => piece57
  | 58, _ => piece58
  | 59, _ => piece59
  | 60, _ => piece60
  | 61, _ => piece61
  | 62, _ => piece62
  | 63, _ => piece63
  | 64, _ => piece64
  | 65, _ => piece65
  | 66, _ => piece66
  | 67, _ => piece67
  | 68, _ => piece68
  | 69, _ => piece69
  | 70, _ => piece70
  | c + 71, h => absurd h (by omega)

theorem row_true (i : Fin 1131) : row i = true := by
  have h := List.all_eq_true.mp (pieces (i.val / 16) (by omega)) i (List.mem_finRange i)
  simpa using h

theorem good_true (i j : Fin 1131) (hij : i ≠ j) : good (pt i) (pt j) = true := by
  have h := List.all_eq_true.mp (row_true i) j (List.mem_finRange j)
  have hne : (i == j) = false := by simpa using hij
  simpa only [hne, Bool.false_or] using h

end C7Sixth
