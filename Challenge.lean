module

@[expose] public section

namespace C7Sixth

/-- There are 1131 words of length 6 over `Fin 7` such that any two differ by at least 2 around the
7-cycle in some coordinate. So they are an independent set of size 1131 in the strong power `C_7^6`. -/
theorem alpha_c7_pow6_ge_1131 :
    ∃ v : Fin 1131 → Fin 6 → Fin 7, ∀ i j, i ≠ j →
      ∃ t, 2 ≤ (v i t - v j t).val ∧ (v i t - v j t).val ≤ 5 := by
  sorry

end C7Sixth
