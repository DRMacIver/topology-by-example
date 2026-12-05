import Engelking.Glossary.Ch1
import Engelking.Ch1.S1_2.I1_2_2
import Engelking.Ch1.S1_4.I1_4_4
open Set Topology Filter
open scoped Classical
/-! Engelking 1.5.D.Tychonoff-examples. The book says every space defined in §1.1 is Tychonoff. That is false for the
anti-discrete space on two or more points, so only the intended spaces are stated here. See docs/DECISIONS.md, D3 errata. -/

namespace Engelking

universe u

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


/-! ### Generic helpers -/

/-- A function that is `1` on an open set `S` and `0` off it is continuous when `S` is clopen. -/
theorem tych_indicator_continuous {X : Type*} [TopologicalSpace X] (S : Set X)
    (hS : IsOpen S) (hSc : IsOpen Sᶜ) :
    Continuous (fun y : X => if y ∈ S then (1 : unitInterval) else 0) := by
  refine continuous_def.2 fun V _ => ?_
  by_cases h0 : (0 : unitInterval) ∈ V <;> by_cases h1 : (1 : unitInterval) ∈ V
  · have e : (fun y : X => if y ∈ S then (1 : unitInterval) else 0) ⁻¹' V = univ := by
      ext y; by_cases hy : y ∈ S <;> simp [hy, h0, h1]
    rw [e]; exact isOpen_univ
  · have e : (fun y : X => if y ∈ S then (1 : unitInterval) else 0) ⁻¹' V = Sᶜ := by
      ext y; by_cases hy : y ∈ S <;> simp [hy, h0, h1]
    rw [e]; exact hSc
  · have e : (fun y : X => if y ∈ S then (1 : unitInterval) else 0) ⁻¹' V = S := by
      ext y; by_cases hy : y ∈ S <;> simp [hy, h0, h1]
    rw [e]; exact hS
  · have e : (fun y : X => if y ∈ S then (1 : unitInterval) else 0) ⁻¹' V = ∅ := by
      ext y; by_cases hy : y ∈ S <;> simp [hy, h0, h1]
    rw [e]; exact isOpen_empty

/-- A continuous real function with values in `[0, 1]` gives a continuous map into `I`. -/
theorem tych_unitInterval_of_real {X : Type*} [TopologicalSpace X] (h : X → ℝ) (hc : Continuous h)
    (hb : ∀ z, h z ∈ Icc (0 : ℝ) 1) :
    ∃ f : X → unitInterval, Continuous f ∧ ∀ z, (f z : ℝ) = h z :=
  ⟨fun z => ⟨h z, hb z⟩, hc.subtype_mk _, fun _ => rfl⟩

/-! ### Sorgenfrey line -/

/-- Each basic set `[x, q[` is open in the Sorgenfrey line. -/
theorem tych_sorg_Ico_open {x : ℝ} {q : ℚ} (hxq : x < q) :
    IsOpen (X := SorgenfreyLine) (Ico x (q : ℝ) : Set ℝ) :=
  (isOpen_sorgenfreyLine_iff _).2
    ⟨{Ico x (q : ℝ)}, singleton_subset_iff.2 ⟨x, q, hxq, rfl⟩, (sUnion_singleton _).symm⟩

/-- The Sorgenfrey line is `T₁`: the basic set `[z, q[` avoids every point other than `z` when
`q` lies between `z` and any point `y ≠ z` on the far side, so singletons are closed. -/
theorem sorgenfreyLine_t1 : T1Space SorgenfreyLine := by
  refine ⟨fun y => isOpen_compl_iff.1 (isOpen_iff_forall_mem_open.2 fun z hz => ?_)⟩
  have hzy : (id z : ℝ) ≠ (id y : ℝ) := fun e => hz (mem_singleton_iff.2 e)
  rcases lt_or_gt_of_ne hzy with h | h
  · obtain ⟨q, hq1, hq2⟩ := exists_rat_btwn h
    refine ⟨Ico (α := ℝ) (id z : ℝ) (q : ℝ), ?_, tych_sorg_Ico_open hq1, ⟨le_refl (id z : ℝ), hq1⟩⟩
    intro w hw hwy
    rw [mem_singleton_iff] at hwy
    have h3 : (id w : ℝ) < (id y : ℝ) := lt_trans hw.2 hq2
    rw [hwy] at h3
    exact lt_irrefl _ h3
  · obtain ⟨q, hq⟩ := exists_rat_gt (id z : ℝ)
    refine ⟨Ico (α := ℝ) (id z : ℝ) (q : ℝ), ?_, tych_sorg_Ico_open hq, ⟨le_refl (id z : ℝ), hq⟩⟩
    intro w hw hwy
    rw [mem_singleton_iff] at hwy
    have hw1 : (id z : ℝ) ≤ (id w : ℝ) := hw.1
    rw [hwy] at hw1
    exact not_le.2 h hw1

/-- Engelking 1.5.D.Tychonoff-examples. The Sorgenfrey line is a Tychonoff space. -/
theorem sorgenfreyLine_isTychonoff : IsTychonoff SorgenfreyLine := by
  refine ⟨sorgenfreyLine_t1, fun x F hF hxF => ?_⟩
  obtain ⟨A, hA, hAU⟩ := (isOpen_sorgenfreyLine_iff _).1 hF.isOpen_compl
  have hx : (id x : ℝ) ∈ ⋃₀ A := by rw [← hAU]; exact hxF
  obtain ⟨B, hBA, hxB⟩ := mem_sUnion.1 hx
  obtain ⟨a, q, haq, rfl⟩ := hA hBA
  have hxq : (id x : ℝ) < (q : ℝ) := hxB.2
  have hIco : ∀ w : SorgenfreyLine, (id x : ℝ) ≤ (id w : ℝ) → (id w : ℝ) < (q : ℝ) → w ∉ F :=
    fun w h1 h2 hw => by
      have hmem : (id w : ℝ) ∈ ⋃₀ A :=
        mem_sUnion.2 ⟨Ico a (q : ℝ), hBA, ⟨by linarith [hxB.1], h2⟩⟩
      rw [← hAU] at hmem
      exact hmem hw
  have hc := continuous_sorgenfreyLine_indicator_Ico (id x : ℝ) q hxq
  exact ⟨_, hc, ite_eq_left ⟨le_rfl, hxq⟩, fun y hy => ite_eq_right (fun h => hIco y h.1 h.2 hy)⟩

/-! ### Niemytzki plane -/

/-- Neighbourhood base at a point of the Niemytzki plane. -/
theorem tych_nhds_basis (y : NiemytzkiPlane) :
    (𝓝 y).HasBasis (fun U => U ∈ niemytzkiNbhd y) id :=
  (isBaseAt_iff.1 (niemytzkiNbhd_nbhdSystemAxioms.isNbhdSystem y)).2

theorem tych_prod_dist_lt {a b : ℝ × ℝ} {δ : ℝ} (h : dist a b < δ) :
    |a.1 - b.1| < δ ∧ |a.2 - b.2| < δ := by
  rw [Prod.dist_eq, max_lt_iff, Real.dist_eq, Real.dist_eq] at h
  exact h

theorem tych_dist_of_abs {a b : ℝ × ℝ} {δ : ℝ} (h1 : |a.1 - b.1| < δ) (h2 : |a.2 - b.2| < δ) :
    dist a b < δ := by
  rw [Prod.dist_eq, max_lt_iff, Real.dist_eq, Real.dist_eq]
  exact ⟨h1, h2⟩

/-- Every neighbourhood of a point of the Niemytzki plane contains a basic set lying within
coordinate distance `δ` of that point. -/
theorem tych_small_nbhd (y : NiemytzkiPlane) {δ : ℝ} (hδ : 0 < δ) :
    ∃ B ∈ niemytzkiNbhd y, ∀ z ∈ B, dist z.1 y.1 < δ := by
  rcases (niemytzki_nonneg y).eq_or_lt with h0 | hpos
  · obtain ⟨k, hk, hks⟩ := niemytzki_exists_index_small (half_pos hδ)
    have hs : (0 : ℝ) ≤ 1 / (k : ℝ) := by positivity
    refine ⟨tangentDisc y.1.1 (1 / (k : ℝ)) ∪ {y}, Or.inl ⟨h0.symm, k, hk, rfl⟩, ?_⟩
    intro z hz
    rcases hz with hz | hz
    · have hz' : (z.1.1 - y.1.1) ^ 2 + (z.1.2 - 1 / (k : ℝ)) ^ 2 < (1 / (k : ℝ)) ^ 2 := hz
      obtain ⟨h1, h2⟩ := niemytzki_abs_lt_of_sq hs hz'
      have h2' := abs_lt.1 h2
      apply tych_dist_of_abs
      · linarith
      · rw [← h0, sub_zero, abs_of_nonneg (niemytzki_nonneg z)]
        linarith [h2'.2]
    · rw [mem_singleton_iff.1 hz, dist_self]
      exact hδ
  · obtain ⟨k, hk, hks⟩ := niemytzki_exists_index_small hδ
    have hs : (0 : ℝ) ≤ 1 / (k : ℝ) := by positivity
    refine ⟨centredDisc y (1 / (k : ℝ)), Or.inr ⟨hpos, k, hk, rfl⟩, fun z hz => ?_⟩
    have hz' : (z.1.1 - y.1.1) ^ 2 + (z.1.2 - y.1.2) ^ 2 < (1 / (k : ℝ)) ^ 2 := hz
    obtain ⟨h1, h2⟩ := niemytzki_abs_lt_of_sq hs hz'
    exact tych_dist_of_abs (by linarith) (by linarith)

/-- Eventually (in the Niemytzki topology) close to `y` in the coordinates. -/
theorem tych_eventually_dist (y : NiemytzkiPlane) {δ : ℝ} (hδ : 0 < δ) :
    ∀ᶠ z in 𝓝 y, dist z.1 y.1 < δ := by
  obtain ⟨B, hB, hsub⟩ := tych_small_nbhd y hδ
  exact (tych_nhds_basis y).eventually_iff.2 ⟨B, hB, hsub⟩

/-- A real function on the Niemytzki plane is continuous if at each point, for each `ε`, some
neighbourhood of that point keeps its values within `ε`. -/
theorem tych_continuous_of_nbhd (h : NiemytzkiPlane → ℝ)
    (hc : ∀ y : NiemytzkiPlane, ∀ ε > 0, ∃ B ∈ niemytzkiNbhd y, ∀ z ∈ B, |h z - h y| < ε) :
    Continuous h := by
  rw [continuous_iff_continuousAt]
  intro y
  refine Metric.tendsto_nhds.2 fun ε hε => ?_
  obtain ⟨B, hB, hsub⟩ := hc y ε hε
  exact (tych_nhds_basis y).eventually_iff.2
    ⟨B, hB, fun z hz => by rw [Real.dist_eq]; exact hsub z hz⟩

/-- A Euclidean-continuous function of the coordinates is continuous on the Niemytzki plane (its
topology is finer than the Euclidean one). -/
theorem tych_continuous_val_comp {g : ℝ × ℝ → ℝ} (hg : Continuous g) :
    Continuous (fun z : NiemytzkiPlane => g z.1) := by
  rw [continuous_iff_continuousAt]
  intro y
  have ht : Tendsto (fun z : NiemytzkiPlane => z.1) (𝓝 y) (𝓝 y.1) :=
    Metric.tendsto_nhds.2 fun ε hε => tych_eventually_dist y hε
  exact (hg.tendsto y.1).comp ht

/-- Local version: at a point of `L₂`, a function that agrees with a Euclidean-continuous `g` on
`L₂` satisfies the continuity criterion. -/
theorem tych_local_of_pos (h : NiemytzkiPlane → ℝ) (g : ℝ × ℝ → ℝ) (y : NiemytzkiPlane)
    (hy : 0 < y.1.2) (hagree : ∀ z : NiemytzkiPlane, 0 < z.1.2 → h z = g z.1)
    (hg : ContinuousAt g y.1) (ε : ℝ) (hε : 0 < ε) :
    ∃ B ∈ niemytzkiNbhd y, ∀ z ∈ B, |h z - h y| < ε := by
  obtain ⟨δ, hδ, hgδ⟩ := Metric.continuousAt_iff.1 hg ε hε
  have hm1 : min δ (y.1.2 / 2) ≤ δ := min_le_left _ _
  have hm2 : min δ (y.1.2 / 2) ≤ y.1.2 / 2 := min_le_right _ _
  obtain ⟨B, hB, hsub⟩ := tych_small_nbhd y (lt_min hδ (half_pos hy))
  refine ⟨B, hB, fun z hz => ?_⟩
  have hd := hsub z hz
  have h2 := (tych_prod_dist_lt hd).2
  have hzpos : 0 < z.1.2 := by
    have := abs_lt.1 (lt_of_lt_of_le h2 hm2)
    linarith [this.1]
  rw [hagree z hzpos, hagree y hy, ← Real.dist_eq]
  exact hgδ (lt_of_lt_of_le hd hm1)

/-- `T₁` for the Niemytzki plane. -/
theorem niemytzki_t1 : T1Space NiemytzkiPlane := by
  refine ⟨fun x => isOpen_compl_iff.1 (isOpen_iff_mem_nhds.2 fun z hz => ?_)⟩
  have hzx : z ≠ x := by simpa using hz
  have hpos : 0 < dist z.1 x.1 := dist_pos.2 fun h => hzx (Subtype.ext h)
  filter_upwards [tych_eventually_dist z (half_pos hpos)] with w hw
  intro hwx
  rw [mem_singleton_iff] at hwx
  rw [hwx, dist_comm] at hw
  linarith

open Classical in
/-- The function used when `x ∈ L₁`: it is `0` at `x`, `1` on the rest of `L₁`, and `min 1 q` on
`L₂`, where `q` is the quotient below. -/
noncomputable def tychH1 (x : NiemytzkiPlane) (R : ℝ) (z : NiemytzkiPlane) : ℝ :=
  if z.1.2 = 0 then (if z.1 = x.1 then 0 else 1)
  else min 1 (((z.1.1 - x.1.1) ^ 2 + z.1.2 ^ 2) / (2 * R * z.1.2))

theorem tychH1_pos (x : NiemytzkiPlane) (R : ℝ) {z : NiemytzkiPlane} (hz : 0 < z.1.2) :
    tychH1 x R z = min 1 (((z.1.1 - x.1.1) ^ 2 + z.1.2 ^ 2) / (2 * R * z.1.2)) := by
  unfold tychH1
  rw [ite_eq_right hz.ne']

theorem tychH1_of_L1_ne (x y : NiemytzkiPlane) (R : ℝ) (hy : y.1.2 = 0) (hne : y.1.1 ≠ x.1.1) :
    tychH1 x R y = 1 := by
  unfold tychH1
  rw [ite_eq_left hy, ite_eq_right (fun e => hne (congrArg Prod.fst e))]

theorem tychH1_of_x (x : NiemytzkiPlane) (R : ℝ) (hx : x.1.2 = 0) : tychH1 x R x = 0 := by
  unfold tychH1
  rw [ite_eq_left hx, ite_eq_left rfl]

theorem tychH1_mem (x : NiemytzkiPlane) {R : ℝ} (hR : 0 < R) (z : NiemytzkiPlane) :
    tychH1 x R z ∈ Icc (0 : ℝ) 1 := by
  rcases (niemytzki_nonneg z).eq_or_lt with h0 | hpos
  · unfold tychH1
    rw [ite_eq_left h0.symm]
    split_ifs
    · exact ⟨le_refl _, zero_le_one⟩
    · exact ⟨zero_le_one, le_refl _⟩
  · rw [tychH1_pos x R hpos]
    exact ⟨le_min zero_le_one (div_nonneg (add_nonneg (sq_nonneg _) (sq_nonneg _))
      (mul_nonneg (mul_nonneg zero_le_two hR.le) hpos.le)), min_le_left _ _⟩

/-- `tychH1 x R` is continuous on the Niemytzki plane when `x ∈ L₁`. -/
theorem tychH1_continuous (x : NiemytzkiPlane) (hx : x.1.2 = 0) {R : ℝ} (hR : 0 < R) :
    Continuous (tychH1 x R) := by
  refine tych_continuous_of_nbhd _ fun y ε hε => ?_
  rcases (niemytzki_nonneg y).eq_or_lt with hy0 | hy
  · by_cases hyx : y = x
    · rw [hyx]
      obtain ⟨k, hk, hks⟩ := niemytzki_exists_index_small (mul_pos hε hR)
      refine ⟨tangentDisc x.1.1 (1 / (k : ℝ)) ∪ {x}, Or.inl ⟨hx, k, hk, rfl⟩, fun z hz => ?_⟩
      rw [tychH1_of_x x R hx, sub_zero]
      rcases hz with hz | hz
      · have hzpos := niemytzki_pos_of_mem_tangentDisc hz
        have hz' : (z.1.1 - x.1.1) ^ 2 + (z.1.2 - 1 / (k : ℝ)) ^ 2 < (1 / (k : ℝ)) ^ 2 := hz
        have hq : ((z.1.1 - x.1.1) ^ 2 + z.1.2 ^ 2) / (2 * R * z.1.2) < ε := by
          rw [div_lt_iff₀ (mul_pos (mul_pos two_pos hR) hzpos)]
          nlinarith [mul_pos (sub_pos.2 hks) hzpos]
        have hm := tychH1_mem x hR z
        rw [abs_of_nonneg hm.1, tychH1_pos x R hzpos]
        exact lt_of_le_of_lt (min_le_right _ _) hq
      · rw [mem_singleton_iff.1 hz, tychH1_of_x x R hx, abs_zero]
        exact hε
    · have hyx1 : y.1.1 ≠ x.1.1 :=
        fun e => hyx (Subtype.ext (Prod.ext e (hy0.symm.trans hx.symm)))
      have hd : 0 < |y.1.1 - x.1.1| := abs_pos.2 (sub_ne_zero.2 hyx1)
      obtain ⟨k, hk, hks⟩ := niemytzki_exists_index_small
        (lt_min (half_pos hd) (div_pos (pow_pos hd 2) (mul_pos (by norm_num : (0:ℝ) < 16) hR)))
      have hs1 : 1 / (k : ℝ) < |y.1.1 - x.1.1| / 2 := lt_of_lt_of_le hks (min_le_left _ _)
      have hs2 : 1 / (k : ℝ) < |y.1.1 - x.1.1| ^ 2 / (16 * R) :=
        lt_of_lt_of_le hks (min_le_right _ _)
      have hs3 : 16 * R * (1 / (k : ℝ)) < |y.1.1 - x.1.1| ^ 2 := by
        have := (lt_div_iff₀ (mul_pos (by norm_num : (0:ℝ) < 16) hR)).1 hs2
        linarith
      have hs0 : (0 : ℝ) ≤ 1 / (k : ℝ) := by positivity
      refine ⟨tangentDisc y.1.1 (1 / (k : ℝ)) ∪ {y}, Or.inl ⟨hy0.symm, k, hk, rfl⟩,
        fun z hz => ?_⟩
      have hy1 : tychH1 x R y = 1 := tychH1_of_L1_ne x y R hy0.symm hyx1
      have hz1 : tychH1 x R z = 1 := by
        rcases hz with hz | hz
        · have hzpos := niemytzki_pos_of_mem_tangentDisc hz
          have hz' : (z.1.1 - y.1.1) ^ 2 + (z.1.2 - 1 / (k : ℝ)) ^ 2 < (1 / (k : ℝ)) ^ 2 := hz
          obtain ⟨h1, h2⟩ := niemytzki_abs_lt_of_sq hs0 hz'
          have h2' := abs_lt.1 h2
          have htri : |y.1.1 - x.1.1| ≤ |z.1.1 - y.1.1| + |z.1.1 - x.1.1| := by
            have := abs_sub_le y.1.1 z.1.1 x.1.1
            rw [abs_sub_comm y.1.1 z.1.1] at this
            exact this
          have hza : |y.1.1 - x.1.1| / 2 ≤ |z.1.1 - x.1.1| := by linarith
          have hsq : (|y.1.1 - x.1.1| / 2) ^ 2 ≤ (z.1.1 - x.1.1) ^ 2 := by
            rw [← sq_abs (z.1.1 - x.1.1)]
            nlinarith [abs_nonneg (y.1.1 - x.1.1)]
          have hq1 : 1 ≤ ((z.1.1 - x.1.1) ^ 2 + z.1.2 ^ 2) / (2 * R * z.1.2) := by
            rw [le_div_iff₀ (mul_pos (mul_pos two_pos hR) hzpos)]
            have hz2 : z.1.2 < 2 * (1 / (k : ℝ)) := by linarith [h2'.2]
            nlinarith [mul_lt_mul_of_pos_left hz2 (mul_pos two_pos hR), sq_nonneg z.1.2]
          rw [tychH1_pos x R hzpos, min_eq_left hq1]
        · rw [mem_singleton_iff.1 hz]
          exact hy1
      rw [hz1, hy1, sub_self, abs_zero]
      exact hε
  · exact tych_local_of_pos _ (fun w => min 1 (((w.1 - x.1.1) ^ 2 + w.2 ^ 2) / (2 * R * w.2)))
      y hy (fun z hz => tychH1_pos x R hz)
      (by fun_prop (disch := exact (mul_pos (mul_pos two_pos hR) hy).ne'))
      ε hε

/-- Tychonoff witness at a point `x ∈ L₁`. -/
theorem tych_L1 (F : Set NiemytzkiPlane) (x : NiemytzkiPlane) (hx : x.1.2 = 0) (hxF : x ∉ F)
    {R : ℝ} (hR : 0 < R) (hBF : tangentDisc x.1.1 R ∪ {x} ⊆ Fᶜ) :
    ∃ f : NiemytzkiPlane → unitInterval, Continuous f ∧ f x = 0 ∧ ∀ y ∈ F, f y = 1 := by
  obtain ⟨f, hf, hfv⟩ := tych_unitInterval_of_real (tychH1 x R) (tychH1_continuous x hx hR)
    (tychH1_mem x hR)
  refine ⟨f, hf, Subtype.ext ?_, fun y hy => Subtype.ext ?_⟩
  · rw [hfv, tychH1_of_x x R hx]
    rfl
  · rw [hfv]
    have hyB : y ∉ tangentDisc x.1.1 R ∪ {x} := fun hm => hBF hm hy
    have hyx : y ≠ x := fun e => hxF (e ▸ hy)
    rcases (niemytzki_nonneg y).eq_or_lt with hy0 | hy0
    · have hne : y.1.1 ≠ x.1.1 := fun e => hyx (Subtype.ext (Prod.ext e (hy0.symm.trans hx.symm)))
      rw [tychH1_of_L1_ne x y R hy0.symm hne]
      rfl
    · have hq : 1 ≤ ((y.1.1 - x.1.1) ^ 2 + y.1.2 ^ 2) / (2 * R * y.1.2) := by
        rw [le_div_iff₀ (mul_pos (mul_pos two_pos hR) hy0)]
        have hnot : ¬ ((y.1.1 - x.1.1) ^ 2 + (y.1.2 - R) ^ 2 < R ^ 2) :=
          fun hlt => hyB (Or.inl (show y ∈ tangentDisc x.1.1 R from hlt))
        push Not at hnot
        nlinarith
      rw [tychH1_pos x R hy0, min_eq_left hq]
      rfl

/-- Tychonoff witness at a point `x ∈ L₂`. -/
theorem tych_L2 (F : Set NiemytzkiPlane) (x : NiemytzkiPlane)
    {R : ℝ} (hR : 0 < R) (hBF : centredDisc x R ⊆ Fᶜ) :
    ∃ f : NiemytzkiPlane → unitInterval, Continuous f ∧ f x = 0 ∧ ∀ y ∈ F, f y = 1 := by
  have hc : Continuous (fun z : NiemytzkiPlane =>
      min (1 : ℝ) (((z.1.1 - x.1.1) ^ 2 + (z.1.2 - x.1.2) ^ 2) / R ^ 2)) :=
    tych_continuous_val_comp (g := fun w : ℝ × ℝ =>
      min (1 : ℝ) (((w.1 - x.1.1) ^ 2 + (w.2 - x.1.2) ^ 2) / R ^ 2)) (by fun_prop)
  have hb : ∀ z : NiemytzkiPlane, min (1 : ℝ) (((z.1.1 - x.1.1) ^ 2 + (z.1.2 - x.1.2) ^ 2) / R ^ 2)
      ∈ Icc (0 : ℝ) 1 := fun z =>
    ⟨le_min zero_le_one (div_nonneg (add_nonneg (sq_nonneg _) (sq_nonneg _)) (sq_nonneg _)),
      min_le_left _ _⟩
  obtain ⟨f, hf, hfv⟩ := tych_unitInterval_of_real _ hc hb
  refine ⟨f, hf, Subtype.ext ?_, fun y hy => Subtype.ext ?_⟩
  · rw [hfv]
    simp
  · rw [hfv]
    have hyB : ¬ ((y.1.1 - x.1.1) ^ 2 + (y.1.2 - x.1.2) ^ 2 < R ^ 2) :=
      fun hlt => hBF (show y ∈ centredDisc x R from hlt) hy
    push Not at hyB
    have hq : 1 ≤ ((y.1.1 - x.1.1) ^ 2 + (y.1.2 - x.1.2) ^ 2) / R ^ 2 := by
      rw [le_div_iff₀ (pow_pos hR 2)]
      linarith
    rw [min_eq_left hq]
    rfl

/-- Engelking 1.5.D.Tychonoff-examples. The Niemytzki plane is a Tychonoff space. -/
theorem niemytzkiPlane_isTychonoff : IsTychonoff NiemytzkiPlane := by
  refine ⟨niemytzki_t1, ?_⟩
  intro x F hF hxF
  obtain ⟨B, hB, hBF⟩ : ∃ B ∈ niemytzkiNbhd x, B ⊆ Fᶜ :=
    (tych_nhds_basis x).mem_iff.1 (hF.isOpen_compl.mem_nhds hxF)
  rcases (niemytzki_nonneg x).eq_or_lt with h0 | hpos
  · rcases hB with ⟨-, i, hi, rfl⟩ | ⟨hx2, -⟩
    · exact tych_L1 F x h0.symm hxF (one_div_pos.2 (by exact_mod_cast hi)) hBF
    · exact absurd h0 hx2.ne
  · rcases hB with ⟨hx2, -⟩ | ⟨-, i, hi, rfl⟩
    · exact absurd hx2 hpos.ne'
    · exact tych_L2 F x (one_div_pos.2 (by exact_mod_cast hi)) hBF

/-! ### Discrete, cofinite-at-a-point, real line, unit interval -/

/-- Engelking 1.5.D.Tychonoff-examples. The discrete space of Section 1.1 (the topology `⊥` on any
set `X`) is a Tychonoff space. -/
theorem discreteSpace_isTychonoff (X : Type u) : @IsTychonoff X ⊥ := by
  let : TopologicalSpace X := ⊥
  have hd : DiscreteTopology X := ⟨rfl⟩
  refine ⟨inferInstance, fun x F _ hxF => ⟨fun y => if y = x then 0 else 1,
    continuous_of_discreteTopology, by simp, fun y hy => ?_⟩⟩
  have hne : y ≠ x := fun h => hxF (h ▸ hy)
  simp [hne]

/-- Engelking 1.5.D.Tychonoff-examples. The infinite set with the cofinite-at-a-point topology of
Example 1.1.8 is a Tychonoff space. -/
theorem cofiniteAtPoint_isTychonoff (X : Type u) [Infinite X] (x₀ : X) :
    @IsTychonoff X (cofiniteAtPoint x₀) := by
  let : TopologicalSpace X := cofiniteAtPoint x₀
  have hopen : ∀ S : Set X, IsOpen S ↔ x₀ ∉ S ∨ Sᶜ.Finite :=
    fun S => isOpen_cofiniteAtPoint_iff x₀ S
  have hsing : ∀ x : X, IsOpen ({x}ᶜ : Set X) := fun x =>
    (hopen _).2 (Or.inr (by rw [compl_compl]; exact finite_singleton x))
  refine ⟨⟨fun x => isOpen_compl_iff.1 (hsing x)⟩, fun x F hF hxF => ?_⟩
  by_cases hx0 : x = x₀
  · have hS : IsOpen F := (hopen F).2 (Or.inl (fun h => hxF (by rw [hx0]; exact h)))
    refine ⟨_, tych_indicator_continuous F hS hF.isOpen_compl, ?_, fun y hy => ?_⟩
    · exact ite_eq_right hxF
    · exact ite_eq_left hy
  · have hS : IsOpen ({x}ᶜ : Set X) := hsing x
    have hSc : IsOpen (({x}ᶜ : Set X))ᶜ := by
      rw [compl_compl]
      exact (hopen _).2 (Or.inl (fun h => hx0 (mem_singleton_iff.1 h).symm))
    refine ⟨_, tych_indicator_continuous _ hS hSc, ?_, fun y hy => ?_⟩
    · exact ite_eq_right (fun h => h rfl)
    · refine ite_eq_left (fun h => ?_)
      have e : y = x := mem_singleton_iff.1 h
      subst e
      exact hxF hy

/-- Engelking 1.5.D.Tychonoff-examples. The real line with its natural topology (Example 1.1.9)
is a Tychonoff space. -/
theorem real_natural_isTychonoff : IsTychonoff ℝ :=
  isTychonoff_iff_t35Space.2 inferInstance

/-- Engelking 1.5.D.Tychonoff-examples. The closed unit interval `I = [0, 1]` with its natural
topology (Example 1.1.10) is a Tychonoff space. -/
theorem unitInterval_natural_isTychonoff : IsTychonoff unitInterval :=
  isTychonoff_iff_t35Space.2 inferInstance

end Engelking
