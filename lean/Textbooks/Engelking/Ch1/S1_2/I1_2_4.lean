import Engelking.Glossary.Ch1
import Engelking.Ch1.S1_1.I1_1_D_BP1_BP3

open Set Topology

namespace Engelking

/-! Auxiliary facts about the Niemytzki plane. Points of `NiemytzkiPlane` are pairs `(a, b)` with
`b ≥ 0`; a point `x` is in `L₁` iff `x.1.2 = 0`. The neighbourhood `U(x, r)` of a point of `L₁` is
the open disc tangent to `L₁` at `x`, and of a point of `L₂` the open disc centred at `x`. -/

theorem niemytzki_nonneg (z : NiemytzkiPlane) : 0 ≤ z.1.2 := z.2

/-- Some index `i > 0` makes `1/i` smaller than a given positive number. -/
theorem niemytzki_exists_index_small {ε : ℝ} (hε : 0 < ε) :
    ∃ i : ℕ, 0 < i ∧ 1 / (i : ℝ) < ε := by
  obtain ⟨n, hn⟩ := exists_nat_one_div_lt hε
  exact ⟨n + 1, Nat.succ_pos n, by push_cast; exact hn⟩

theorem niemytzki_one_div_le {i k : ℕ} (hi : 0 < i) (hik : i ≤ k) :
    1 / (k : ℝ) ≤ 1 / (i : ℝ) := by
  apply one_div_le_one_div_of_le
  · exact_mod_cast hi
  · exact_mod_cast hik

/-- If `a² + b² < s²` with `s ≥ 0`, then `|a| < s` and `|b| < s`. -/
theorem niemytzki_abs_lt_of_sq {a b s : ℝ} (hs : 0 ≤ s) (h : a ^ 2 + b ^ 2 < s ^ 2) :
    |a| < s ∧ |b| < s :=
  ⟨abs_lt_of_sq_lt_sq (by nlinarith [sq_nonneg b]) hs,
    abs_lt_of_sq_lt_sq (by nlinarith [sq_nonneg a]) hs⟩

/-- A set `D` of `ℝ × ℝ` open in the product (sup) metric yields, around each of its points `x`,
a box of some radius `ε` whose points all lie in `D`. -/
theorem niemytzki_box_of_open {D : Set (ℝ × ℝ)} (hD : IsOpen D) {x : NiemytzkiPlane}
    (hx : x.1 ∈ D) :
    ∃ ε > 0, ∀ z : NiemytzkiPlane, |z.1.1 - x.1.1| < ε → |z.1.2 - x.1.2| < ε →
      z ∈ {z : NiemytzkiPlane | z.1 ∈ D} := by
  obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.1 hD x.1 hx
  refine ⟨ε, hε, fun z h1 h2 => hball ?_⟩
  rw [Metric.mem_ball, Prod.dist_eq, max_lt_iff, Real.dist_eq, Real.dist_eq]
  exact ⟨h1, h2⟩

/-- If a box around `x` lies in `S`, then some centred disc of `x` lies in `S`. -/
theorem niemytzki_centred_sub {S : Set NiemytzkiPlane} {x : NiemytzkiPlane}
    (h : ∃ ε > 0, ∀ z : NiemytzkiPlane, |z.1.1 - x.1.1| < ε → |z.1.2 - x.1.2| < ε → z ∈ S) :
    ∃ i : ℕ, 0 < i ∧ ∀ z : NiemytzkiPlane, z ∈ centredDisc x (1 / (i : ℝ)) → z ∈ S := by
  obtain ⟨ε, hε, hS⟩ := h
  obtain ⟨i, hi, hsmall⟩ := niemytzki_exists_index_small hε
  have hs : (0 : ℝ) ≤ 1 / (i : ℝ) := by positivity
  refine ⟨i, hi, fun z hz => hS z ?_ ?_⟩
  · have hz' : (z.1.1 - x.1.1) ^ 2 + (z.1.2 - x.1.2) ^ 2 < (1 / (i : ℝ)) ^ 2 := hz
    exact lt_trans (niemytzki_abs_lt_of_sq hs hz').1 hsmall
  · have hz' : (z.1.1 - x.1.1) ^ 2 + (z.1.2 - x.1.2) ^ 2 < (1 / (i : ℝ)) ^ 2 := hz
    exact lt_trans (niemytzki_abs_lt_of_sq hs hz').2 hsmall

/-- If `x ∈ L₁` and a box around `x` lies in `S`, then some tangent disc at `x` lies in `S`. The
tangent disc of radius `s` has all its points within distance `2s` of `x`. -/
theorem niemytzki_tangent_sub {S : Set NiemytzkiPlane} {x : NiemytzkiPlane} (hx : x.1.2 = 0)
    (h : ∃ ε > 0, ∀ z : NiemytzkiPlane, |z.1.1 - x.1.1| < ε → |z.1.2 - x.1.2| < ε → z ∈ S) :
    ∃ i : ℕ, 0 < i ∧ ∀ z : NiemytzkiPlane, z ∈ tangentDisc x.1.1 (1 / (i : ℝ)) → z ∈ S := by
  obtain ⟨ε, hε, hS⟩ := h
  obtain ⟨i, hi, hsmall⟩ := niemytzki_exists_index_small (half_pos hε)
  have hs : (0 : ℝ) ≤ 1 / (i : ℝ) := by positivity
  have hs0 : (0 : ℝ) < 1 / (i : ℝ) := one_div_pos.2 (by exact_mod_cast hi)
  refine ⟨i, hi, fun z hz => hS z ?_ ?_⟩
  · have hz' : (z.1.1 - x.1.1) ^ 2 + (z.1.2 - 1 / (i : ℝ)) ^ 2 < (1 / (i : ℝ)) ^ 2 := hz
    exact lt_trans (niemytzki_abs_lt_of_sq hs hz').1 (by linarith)
  · have hz' : (z.1.1 - x.1.1) ^ 2 + (z.1.2 - 1 / (i : ℝ)) ^ 2 < (1 / (i : ℝ)) ^ 2 := hz
    have hz2 : z.1.2 < 2 * (1 / (i : ℝ)) := by
      nlinarith [sq_nonneg (z.1.1 - x.1.1), niemytzki_nonneg z]
    rw [hx, sub_zero, abs_of_nonneg (niemytzki_nonneg z)]
    linarith

/-- Tangent discs are monotone in the radius (for points of `L`). -/
theorem niemytzki_tangent_mono {a s s' : ℝ} {z : NiemytzkiPlane} (hss : s ≤ s')
    (hz : z ∈ tangentDisc a s) : z ∈ tangentDisc a s' := by
  have hz' : (z.1.1 - a) ^ 2 + (z.1.2 - s) ^ 2 < s ^ 2 := hz
  show (z.1.1 - a) ^ 2 + (z.1.2 - s') ^ 2 < s' ^ 2
  nlinarith [mul_nonneg (niemytzki_nonneg z) (sub_nonneg.2 hss)]

/-- Centred discs are monotone in the radius. -/
theorem niemytzki_centred_mono {x z : NiemytzkiPlane} {s s' : ℝ} (hs : 0 ≤ s) (hss : s ≤ s')
    (hz : z ∈ centredDisc x s) : z ∈ centredDisc x s' := by
  have hz' : (z.1.1 - x.1.1) ^ 2 + (z.1.2 - x.1.2) ^ 2 < s ^ 2 := hz
  show (z.1.1 - x.1.1) ^ 2 + (z.1.2 - x.1.2) ^ 2 < s' ^ 2
  nlinarith [mul_nonneg hs (sub_nonneg.2 hss), mul_nonneg (sub_nonneg.2 hss) (sub_nonneg.2 hss)]

/-- A point of a tangent disc (at a point of `L₁`) lies in `L₂`. -/
theorem niemytzki_pos_of_mem_tangentDisc {a s : ℝ} {z : NiemytzkiPlane}
    (hz : z ∈ tangentDisc a s) : 0 < z.1.2 := by
  rcases (niemytzki_nonneg z).eq_or_lt with h | h
  · exfalso
    have hz' : (z.1.1 - a) ^ 2 + (z.1.2 - s) ^ 2 < s ^ 2 := hz
    rw [← h] at hz'
    nlinarith [sq_nonneg (z.1.1 - a)]
  · exact h

/-- Engelking 1.2.4. The neighbourhood system of the Niemytzki plane satisfies (BP1)-(BP3). -/
theorem niemytzkiNbhd_nbhdSystemAxioms : NbhdSystemAxioms niemytzkiNbhd := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · -- (BP1) part 1: each `𝓑(x)` is nonempty; take `i = 1`.
    intro x
    by_cases hx : x.1.2 = 0
    · exact ⟨tangentDisc x.1.1 (1 / ((1 : ℕ) : ℝ)) ∪ {x}, Or.inl ⟨hx, 1, one_pos, rfl⟩⟩
    · have hpos : 0 < x.1.2 := lt_of_le_of_ne (niemytzki_nonneg x) (Ne.symm hx)
      exact ⟨centredDisc x (1 / ((1 : ℕ) : ℝ)), Or.inr ⟨hpos, 1, one_pos, rfl⟩⟩
  · -- (BP1) part 2: each member of `𝓑(x)` contains `x`.
    intro x U hU
    rcases hU with ⟨_, i, _, rfl⟩ | ⟨_, i, hi, rfl⟩
    · exact Or.inr (mem_singleton x)
    · have hi' : (0 : ℝ) < i := by exact_mod_cast hi
      show (x.1.1 - x.1.1) ^ 2 + (x.1.2 - x.1.2) ^ 2 < (1 / (i : ℝ)) ^ 2
      nlinarith [pow_pos (one_div_pos.2 hi') 2]
  · -- (BP2)
    intro x y U hxU hU
    rcases hU with ⟨hy0, i, hi, rfl⟩ | ⟨hy0, i, hi, rfl⟩
    · -- `U = U(y, 1/i) ∪ {y}` with `y ∈ L₁`.
      rcases hxU with hT | hxy
      · -- `x` lies in the tangent disc, so `x ∈ L₂`; use a centred disc around `x`.
        have hx0 : 0 < x.1.2 := niemytzki_pos_of_mem_tangentDisc hT
        have hDopen : IsOpen {w : ℝ × ℝ | (w.1 - y.1.1) ^ 2 + (w.2 - 1 / (i : ℝ)) ^ 2 < (1 / (i : ℝ)) ^ 2} :=
          isOpen_lt (by fun_prop) continuous_const
        obtain ⟨ε, hε, hbox⟩ := niemytzki_box_of_open hDopen (x := x) hT
        have hbox' : ∃ ε > 0, ∀ z : NiemytzkiPlane, |z.1.1 - x.1.1| < ε → |z.1.2 - x.1.2| < ε →
            z ∈ tangentDisc y.1.1 (1 / (i : ℝ)) ∪ {y} :=
          ⟨ε, hε, fun z h1 h2 => Or.inl (hbox z h1 h2)⟩
        obtain ⟨j, hj, hsub⟩ := niemytzki_centred_sub hbox'
        exact ⟨centredDisc x (1 / (j : ℝ)), Or.inr ⟨hx0, j, hj, rfl⟩, fun z hz => hsub z hz⟩
      · -- `x = y`: take `V = U`.
        rw [mem_singleton_iff] at hxy
        rw [hxy]
        exact ⟨tangentDisc y.1.1 (1 / (i : ℝ)) ∪ {y}, Or.inl ⟨hy0, i, hi, rfl⟩, subset_rfl⟩
    · -- `U = U(y, 1/i)` with `y ∈ L₂`.
      have hDopen : IsOpen {w : ℝ × ℝ | (w.1 - y.1.1) ^ 2 + (w.2 - y.1.2) ^ 2 < (1 / (i : ℝ)) ^ 2} :=
        isOpen_lt (by fun_prop) continuous_const
      obtain ⟨ε, hε, hbox⟩ := niemytzki_box_of_open hDopen (x := x) hxU
      have hbox' : ∃ ε > 0, ∀ z : NiemytzkiPlane, |z.1.1 - x.1.1| < ε → |z.1.2 - x.1.2| < ε →
          z ∈ centredDisc y (1 / (i : ℝ)) :=
        ⟨ε, hε, fun z h1 h2 => hbox z h1 h2⟩
      rcases (niemytzki_nonneg x).eq_or_lt with h0 | hpos
      · -- `x ∈ L₁`: use a tangent disc at `x`, together with `x` itself.
        obtain ⟨j, hj, hsub⟩ := niemytzki_tangent_sub h0.symm hbox'
        refine ⟨tangentDisc x.1.1 (1 / (j : ℝ)) ∪ {x}, Or.inl ⟨h0.symm, j, hj, rfl⟩, ?_⟩
        intro z hz
        rcases hz with hz | hz
        · exact hsub z hz
        · rw [mem_singleton_iff] at hz
          rw [hz]
          exact hxU
      · -- `x ∈ L₂`: use a centred disc at `x`.
        obtain ⟨j, hj, hsub⟩ := niemytzki_centred_sub hbox'
        exact ⟨centredDisc x (1 / (j : ℝ)), Or.inr ⟨hpos, j, hj, rfl⟩, fun z hz => hsub z hz⟩
  · -- (BP3)
    intro x U₁ hU₁ U₂ hU₂
    rcases hU₁ with ⟨h1, i, hi, rfl⟩ | ⟨h1, i, hi, rfl⟩ <;>
      rcases hU₂ with ⟨h2, j, hj, rfl⟩ | ⟨h2, j, hj, rfl⟩
    · -- both tangent type: `x ∈ L₁`; take `U(x, 1/(i+j)) ∪ {x}`.
      have hki := niemytzki_one_div_le hi (show i ≤ i + j by omega)
      have hkj := niemytzki_one_div_le hj (show j ≤ i + j by omega)
      refine ⟨tangentDisc x.1.1 (1 / ((i + j : ℕ) : ℝ)) ∪ {x}, Or.inl ⟨h1, i + j, by omega, rfl⟩, ?_⟩
      intro z hz
      rcases hz with hz | hz
      · exact ⟨Or.inl (niemytzki_tangent_mono hki hz), Or.inl (niemytzki_tangent_mono hkj hz)⟩
      · rw [mem_singleton_iff] at hz
        rw [hz]
        exact ⟨Or.inr (mem_singleton x), Or.inr (mem_singleton x)⟩
    · exact absurd h1 h2.ne'
    · exact absurd h2 h1.ne'
    · -- both centred type: `x ∈ L₂`; take `U(x, 1/(i+j))`.
      have hki := niemytzki_one_div_le hi (show i ≤ i + j by omega)
      have hkj := niemytzki_one_div_le hj (show j ≤ i + j by omega)
      have hk0 : (0 : ℝ) ≤ 1 / ((i + j : ℕ) : ℝ) := by positivity
      refine ⟨centredDisc x (1 / ((i + j : ℕ) : ℝ)), Or.inr ⟨h1, i + j, by omega, rfl⟩, ?_⟩
      intro z hz
      exact ⟨niemytzki_centred_mono hk0 hki hz, niemytzki_centred_mono hk0 hkj hz⟩

/-- The set of points of `L₂` is open in the topology generated by `niemytzkiNbhd`: each such
point `p` has the disc `U(p, 1/i)`, with `1/i < p.2`, inside `L₂`. -/
theorem niemytzki_isOpen_upper : IsOpen {p : NiemytzkiPlane | 0 < p.1.2} := by
  refine (niemytzkiNbhd_nbhdSystemAxioms.isOpen_topologyOfNbhdSystem_iff).2
    ⟨{V | V ∈ (⋃ x, niemytzkiNbhd x) ∧ V ⊆ {p : NiemytzkiPlane | 0 < p.1.2}}, fun V hV => hV.1, ?_⟩
  apply Set.Subset.antisymm
  · intro p hp
    have hp' : 0 < p.1.2 := hp
    obtain ⟨i, hi, hsmall⟩ := niemytzki_exists_index_small hp'
    have hs : (0 : ℝ) ≤ 1 / (i : ℝ) := by positivity
    refine mem_sUnion.2 ⟨centredDisc p (1 / (i : ℝ)),
      ⟨mem_iUnion.2 ⟨p, Or.inr ⟨hp', i, hi, rfl⟩⟩, ?_⟩, ?_⟩
    · intro z hz
      have hz' : (z.1.1 - p.1.1) ^ 2 + (z.1.2 - p.1.2) ^ 2 < (1 / (i : ℝ)) ^ 2 := hz
      have hb := (abs_lt.1 (niemytzki_abs_lt_of_sq hs hz').2).1
      show 0 < z.1.2
      linarith
    · show (p.1.1 - p.1.1) ^ 2 + (p.1.2 - p.1.2) ^ 2 < (1 / (i : ℝ)) ^ 2
      nlinarith [pow_pos (one_div_pos.2 (by exact_mod_cast hi : (0 : ℝ) < i)) 2]
  · intro z hz
    obtain ⟨V, hVA, hzV⟩ := hz
    exact hVA.2 hzV

/-- Engelking 1.2.4. The line `L₁ = {(a, 0)}` is a closed subset of the Niemytzki plane, with
the topology generated by its neighbourhood system. -/
theorem isClosed_niemytzkiLine :
    IsClosed {p : NiemytzkiPlane | p.1.2 = 0} := by
  have hc : {p : NiemytzkiPlane | p.1.2 = 0} = {p : NiemytzkiPlane | 0 < p.1.2}ᶜ := by
    ext p
    simp only [mem_ofPred_eq, mem_compl_iff, not_lt]
    exact ⟨fun h => h.le, fun h => le_antisymm h (niemytzki_nonneg p)⟩
  rw [hc]
  exact niemytzki_isOpen_upper.isClosed_compl

end Engelking
