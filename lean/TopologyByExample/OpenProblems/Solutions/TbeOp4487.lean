/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ1

/-!
# TBE-OP-4487: Compact connected metrizable spaces 4-point cleavable over the simple triod embed

We prove `QagtPartQ1.ArhangelskiiThompsonFourPointCleavableOverTriodEmbeds`
(A. V. Arhangel'skii & S. L. Thompson, QAGT 28(2), Question 4, p. 10): every compact, connected,
metrizable space `X` that is 4-point cleavable over `SimpleTriod` embeds into `SimpleTriod`.

## Proof overview

1. **At most 3 non-cut points:** Any 4 distinct points in `SimpleTriod` contain one point `y_k`
   separating two others `y_a, y_b` in `SimpleTriod`. Pulling back this separation along a
   continuous map cleaving 4 distinct non-cut points gives a contradiction.
2. **Moore's theorem:** Every nondegenerate compact connected Hausdorff space has at least 2
   non-cut points (via Zorn's lemma on nested cut-point separations).
3. **Arc characterization:** Any compact, connected, metrizable space `K` with two distinct points
   `a, b` such that every `x ∈ K \ {a, b}` separates `a` from `b` is homeomorphic to `[0, 1]` via
   a homeomorphism sending `a ↦ 0` and `b ↦ 1` (using the separation linear order, which matches
   the topology of `K`, followed by a countable sum of monotone Urysohn functions).
4. **3-non-cut-point decomposition:** If `X` has exactly 3 non-cut points `e 0, e 1, e 2`, the
   three tip-separation branches `B i = {x | x = e i ∨ x separates e i from {e j | j ≠ i}}` cover
   `X` and share a unique central cut point `v`, with `X = K 0 ∪ K 1 ∪ K 2` where each
   `K i = B i` is a compact connected metrizable space in which every `x ∈ K i \ {v, e i}`
   separates `v` from `e i`.
5. **Embedding into `SimpleTriod`:** If `|X| ≤ 1`, `X` embeds trivially. If `X` has 2 non-cut
   points, `X ≃ₜ [0, 1]` embeds into the first branch of `SimpleTriod`. If `X` has 3 non-cut
   points, gluing the three homeomorphisms `K i ≃ₜ [0, 1]` (sending `v ↦ 0`) onto the three
   branches of `SimpleTriod` yields a continuous bijection from compact `X` to Hausdorff
   `SimpleTriod`, hence a homeomorphism (and embedding).

This formalization was generated with Gemini 4 Neon in Antigravity and submitted by
Evgenii Pavlov. Codex prepared the submission.
-/

@[expose] public section

open Set Filter Function Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4487

open TopologyByExample.OpenProblems TopologyByExample.OpenProblems.QagtPartQ1

/-! ### Step 1: 4-point cleavability over `SimpleTriod` implies at most 3 non-cut points -/

/-- Branch index of a point in `SimpleTriod \ {(0, 0)}`:
`0` for `(0, 1] × {0}`, `1` for `[-1, 0) × {0}`, `2` for `{0} × (0, 1]`. -/
noncomputable def triodBranch (p : ↥SimpleTriod) : Fin 3 :=
  if 0 < p.val.1 then 0 else if p.val.1 < 0 then 1 else 2

/-- Radial distance `|x| + |y|` from the center `(0, 0)` on `SimpleTriod`. -/
def triodRadius (p : ↥SimpleTriod) : ℝ :=
  |p.val.1| + |p.val.2|

/-- The center vertex `(0, 0)` of `SimpleTriod`. -/
def triodCenter : ↥SimpleTriod :=
  ⟨(0, 0), Or.inl ⟨le_rfl, zero_le_one, rfl⟩⟩

lemma triodRadius_eq_zero_iff (p : ↥SimpleTriod) : triodRadius p = 0 ↔ p = triodCenter := by
  constructor
  · intro h
    unfold triodRadius at h
    have h1 : |p.val.1| = 0 := by linarith [abs_nonneg p.val.1, abs_nonneg p.val.2]
    have h2 : |p.val.2| = 0 := by linarith [abs_nonneg p.val.1, abs_nonneg p.val.2]
    exact Subtype.ext (Prod.ext (abs_eq_zero.mp h1) (abs_eq_zero.mp h2))
  · rintro rfl
    simp [triodRadius, triodCenter]

lemma triodRadius_pos_of_ne_center {p : ↥SimpleTriod} (hp : p ≠ triodCenter) :
    0 < triodRadius p :=
  lt_of_le_of_ne (add_nonneg (abs_nonneg _) (abs_nonneg _))
    (Ne.symm (mt (triodRadius_eq_zero_iff p).mp hp))

lemma triod_branch_eq_and_radius_eq {p q : ↥SimpleTriod} (hp : p ≠ triodCenter)
    (hq : q ≠ triodCenter) (hb : triodBranch p = triodBranch q)
    (hr : triodRadius p = triodRadius q) : p = q := by
  have hpProp := p.property
  have hqProp := q.property
  rcases hpProp with ⟨hp1, _, hp2⟩ | ⟨_, hp1, hp2⟩ | ⟨hp1, hp2, _⟩ <;>
  rcases hqProp with ⟨hq1, _, hq2⟩ | ⟨_, hq1, hq2⟩ | ⟨hq1, hq2, _⟩
  · have : p.val.1 = q.val.1 := by
      simp only [triodRadius, hp2, hq2, abs_zero, add_zero, abs_of_nonneg hp1,
        abs_of_nonneg hq1] at hr
      exact hr
    exact Subtype.ext (Prod.ext this (hp2.trans hq2.symm))
  · have hppos : 0 < p.val.1 := lt_of_le_of_ne hp1 fun h ↦
      hp (Subtype.ext (Prod.ext h.symm hp2))
    have hqneg : q.val.1 < 0 := lt_of_le_of_ne hq1 fun h ↦
      hq (Subtype.ext (Prod.ext h hq2))
    simp [triodBranch, hppos, hqneg, not_lt.mpr (le_of_lt hqneg)] at hb
  · have hppos : 0 < p.val.1 := lt_of_le_of_ne hp1 fun h ↦
      hp (Subtype.ext (Prod.ext h.symm hp2))
    simp [triodBranch, hppos, hq1] at hb
  · have hpneg : p.val.1 < 0 := lt_of_le_of_ne hp1 fun h ↦
      hp (Subtype.ext (Prod.ext h hp2))
    have hqpos : 0 < q.val.1 := lt_of_le_of_ne hq1 fun h ↦
      hq (Subtype.ext (Prod.ext h.symm hq2))
    simp [triodBranch, hpneg, hqpos, not_lt.mpr (le_of_lt hpneg)] at hb
  · have : p.val.1 = q.val.1 := by
      simp only [triodRadius, hp2, hq2, abs_zero, add_zero, abs_of_nonpos hp1,
        abs_of_nonpos hq1] at hr
      linarith
    exact Subtype.ext (Prod.ext this (hp2.trans hq2.symm))
  · have hpneg : p.val.1 < 0 := lt_of_le_of_ne hp1 fun h ↦
      hp (Subtype.ext (Prod.ext h hp2))
    simp [triodBranch, hpneg, not_lt.mpr (le_of_lt hpneg), hq1] at hb
  · have hqpos : 0 < q.val.1 := lt_of_le_of_ne hq1 fun h ↦
      hq (Subtype.ext (Prod.ext h.symm hq2))
    simp [triodBranch, hp1, hqpos] at hb
  · have hqneg : q.val.1 < 0 := lt_of_le_of_ne hq1 fun h ↦
      hq (Subtype.ext (Prod.ext h hq2))
    simp [triodBranch, hp1, hqneg, not_lt.mpr (le_of_lt hqneg)] at hb
  · have : p.val.2 = q.val.2 := by
      simp only [triodRadius, hp1, hq1, abs_zero, zero_add, abs_of_nonneg hp2,
        abs_of_nonneg hq2] at hr
      exact hr
    exact Subtype.ext (Prod.ext (hp1.trans hq1.symm) this)

lemma isOpen_triod_outer (b : Fin 3) {r : ℝ} (hr : 0 < r) :
    IsOpen {p : ↥SimpleTriod | p ≠ triodCenter ∧ triodBranch p = b ∧ r < triodRadius p} := by
  have heq : {p : ↥SimpleTriod | p ≠ triodCenter ∧ triodBranch p = b ∧ r < triodRadius p} =
      Subtype.val ⁻¹' (match b with
        | 0 => {q : ℝ × ℝ | r < q.1}
        | 1 => {q : ℝ × ℝ | q.1 < -r}
        | 2 => {q : ℝ × ℝ | r < q.2}) := by
    ext p
    fin_cases b
    · simp only [mem_ofPred_eq, mem_preimage, triodBranch, triodRadius]
      rcases p.property with ⟨h1, _, h2⟩ | ⟨_, h1, h2⟩ | ⟨h1, h2, _⟩
      · constructor
        · rintro ⟨_, _, hrad⟩
          simp only [h2, abs_zero, add_zero, abs_of_nonneg h1] at hrad
          exact hrad
        · intro hlt
          have hpos : 0 < p.val.1 := lt_trans hr hlt
          refine ⟨fun h ↦ by simp [h, triodCenter] at hpos, ?_, ?_⟩
          · simp [hpos]
          · simp [h2, abs_of_nonneg h1, hlt]
      · constructor
        · rintro ⟨hne, hb, _⟩
          have hneg : p.val.1 < 0 := lt_of_le_of_ne h1 fun h ↦
            hne (Subtype.ext (Prod.ext h h2))
          simp [not_lt.mpr h1, hneg] at hb
        · intro hlt
          linarith
      · constructor
        · rintro ⟨_, hb, _⟩
          simp [h1] at hb
        · intro hlt
          linarith
    · simp only [mem_ofPred_eq, mem_preimage, triodBranch, triodRadius]
      rcases p.property with ⟨h1, _, h2⟩ | ⟨_, h1, h2⟩ | ⟨h1, h2, _⟩
      · constructor
        · rintro ⟨hne, hb, _⟩
          have hpos : 0 < p.val.1 := lt_of_le_of_ne h1 fun h ↦
            hne (Subtype.ext (Prod.ext h.symm h2))
          simp [hpos] at hb
        · intro hlt
          linarith
      · constructor
        · rintro ⟨_, _, hrad⟩
          simp only [h2, abs_zero, add_zero, abs_of_nonpos h1] at hrad
          linarith
        · intro hlt
          have hneg : p.val.1 < 0 := by linarith
          refine ⟨fun h ↦ by simp [h, triodCenter] at hneg, ?_, ?_⟩
          · simp [not_lt.mpr (le_of_lt hneg), hneg]
          · simp [h2, abs_of_nonpos h1]; linarith
      · constructor
        · rintro ⟨_, hb, _⟩
          simp [h1] at hb
        · intro hlt
          linarith
    · simp only [mem_ofPred_eq, mem_preimage, triodBranch, triodRadius]
      rcases p.property with ⟨h1, _, h2⟩ | ⟨_, h1, h2⟩ | ⟨h1, h2, _⟩
      · constructor
        · rintro ⟨hne, hb, _⟩
          have hpos : 0 < p.val.1 := lt_of_le_of_ne h1 fun h ↦
            hne (Subtype.ext (Prod.ext h.symm h2))
          simp [hpos] at hb
        · intro hlt
          linarith
      · constructor
        · rintro ⟨hne, hb, _⟩
          have hneg : p.val.1 < 0 := lt_of_le_of_ne h1 fun h ↦
            hne (Subtype.ext (Prod.ext h h2))
          simp [not_lt.mpr h1, hneg] at hb
        · intro hlt
          linarith
      · constructor
        · rintro ⟨_, _, hrad⟩
          simp only [h1, abs_zero, zero_add, abs_of_nonneg h2] at hrad
          exact hrad
        · intro hlt
          have hpos : 0 < p.val.2 := lt_trans hr hlt
          refine ⟨fun h ↦ by simp [h, triodCenter] at hpos, ?_, ?_⟩
          · simp [h1]
          · simp [h1, abs_of_nonneg h2, hlt]
  rw [heq]
  fin_cases b
  · exact (isOpen_lt continuous_const continuous_fst).preimage continuous_subtypeVal
  · exact (isOpen_lt continuous_fst continuous_const).preimage continuous_subtypeVal
  · exact (isOpen_lt continuous_const continuous_snd).preimage continuous_subtypeVal

lemma isOpen_triod_inner (b : Fin 3) {r : ℝ} (hr : 0 < r) :
    IsOpen {p : ↥SimpleTriod | p = triodCenter ∨ triodBranch p ≠ b ∨ triodRadius p < r} := by
  have heq : {p : ↥SimpleTriod | p = triodCenter ∨ triodBranch p ≠ b ∨ triodRadius p < r} =
      Subtype.val ⁻¹' (match b with
        | 0 => {q : ℝ × ℝ | q.1 < r}
        | 1 => {q : ℝ × ℝ | -r < q.1}
        | 2 => {q : ℝ × ℝ | q.2 < r}) := by
    ext p
    fin_cases b
    · simp only [mem_ofPred_eq, mem_preimage, triodBranch, triodRadius]
      rcases p.property with ⟨h1, _, h2⟩ | ⟨_, h1, h2⟩ | ⟨h1, h2, _⟩
      · constructor
        · rintro (rfl | hb | hrad)
          · exact hr
          · by_contra hge
            push Not at hge
            have hpos : 0 < p.val.1 := lt_of_lt_of_le hr hge
            exact hb (by simp [hpos])
          · simp only [h2, abs_zero, add_zero, abs_of_nonneg h1] at hrad
            exact hrad
        · intro hlt
          exact Or.inr (Or.inr (by simp [h2, abs_of_nonneg h1, hlt]))
      · constructor
        · intro _; linarith
        · intro _
          by_cases h0 : p.val.1 = 0
          · exact Or.inl (Subtype.ext (Prod.ext h0 h2))
          · have hneg : p.val.1 < 0 := lt_of_le_of_ne h1 h0
            exact Or.inr (Or.inl (by simp [not_lt.mpr h1, hneg]))
      · constructor
        · intro _; linarith
        · intro _
          exact Or.inr (Or.inl (by simp [h1]))
    · simp only [mem_ofPred_eq, mem_preimage, triodBranch, triodRadius]
      rcases p.property with ⟨h1, _, h2⟩ | ⟨_, h1, h2⟩ | ⟨h1, h2, _⟩
      · constructor
        · intro _; linarith
        · intro _
          by_cases h0 : p.val.1 = 0
          · exact Or.inl (Subtype.ext (Prod.ext h0 h2))
          · have hpos : 0 < p.val.1 := lt_of_le_of_ne h1 (Ne.symm h0)
            exact Or.inr (Or.inl (by simp [hpos]))
      · constructor
        · rintro (rfl | hb | hrad)
          · simp [triodCenter]; linarith
          · by_contra hle
            push Not at hle
            have hneg : p.val.1 < 0 := by linarith
            exact hb (by simp [not_lt.mpr h1, hneg])
          · simp only [h2, abs_zero, add_zero, abs_of_nonpos h1] at hrad
            linarith
        · intro hlt
          exact Or.inr (Or.inr (by simp [h2, abs_of_nonpos h1]; linarith))
      · constructor
        · intro _; linarith
        · intro _
          exact Or.inr (Or.inl (by simp [h1]))
    · simp only [mem_ofPred_eq, mem_preimage, triodBranch, triodRadius]
      rcases p.property with ⟨h1, _, h2⟩ | ⟨_, h1, h2⟩ | ⟨h1, h2, _⟩
      · constructor
        · intro _; linarith
        · intro _
          by_cases h0 : p.val.1 = 0
          · exact Or.inl (Subtype.ext (Prod.ext h0 h2))
          · have hpos : 0 < p.val.1 := lt_of_le_of_ne h1 (Ne.symm h0)
            exact Or.inr (Or.inl (by simp [hpos]))
      · constructor
        · intro _; linarith
        · intro _
          by_cases h0 : p.val.1 = 0
          · exact Or.inl (Subtype.ext (Prod.ext h0 h2))
          · have hneg : p.val.1 < 0 := lt_of_le_of_ne h1 h0
            exact Or.inr (Or.inl (by simp [not_lt.mpr h1, hneg]))
      · constructor
        · rintro (rfl | hb | hrad)
          · exact hr
          · exact absurd (by simp [h1]) hb
          · simp only [h1, abs_zero, zero_add, abs_of_nonneg h2] at hrad
            exact hrad
        · intro hlt
          exact Or.inr (Or.inr (by simp [h1, abs_of_nonneg h2, hlt]))
  rw [heq]
  fin_cases b
  · exact (isOpen_lt continuous_fst continuous_const).preimage continuous_subtypeVal
  · exact (isOpen_lt continuous_const continuous_fst).preimage continuous_subtypeVal
  · exact (isOpen_lt continuous_snd continuous_const).preimage continuous_subtypeVal

lemma isOpen_triod_branch (b : Fin 3) :
    IsOpen {p : ↥SimpleTriod | p ≠ triodCenter ∧ triodBranch p = b} := by
  have heq : {p : ↥SimpleTriod | p ≠ triodCenter ∧ triodBranch p = b} =
      Subtype.val ⁻¹' (match b with
        | 0 => {q : ℝ × ℝ | 0 < q.1}
        | 1 => {q : ℝ × ℝ | q.1 < 0}
        | 2 => {q : ℝ × ℝ | 0 < q.2}) := by
    ext p
    fin_cases b
    · simp only [mem_ofPred_eq, mem_preimage, triodBranch]
      rcases p.property with ⟨h1, _, h2⟩ | ⟨_, h1, h2⟩ | ⟨h1, h2, _⟩
      · constructor
        · intro ⟨hne, _⟩
          exact lt_of_le_of_ne h1 fun h ↦ hne (Subtype.ext (Prod.ext h.symm h2))
        · intro hlt
          exact ⟨fun h ↦ by simp [h, triodCenter] at hlt, by simp [hlt]⟩
      · constructor
        · intro ⟨hne, hb⟩
          have hneg : p.val.1 < 0 := lt_of_le_of_ne h1 fun h ↦ hne (Subtype.ext (Prod.ext h h2))
          simp [not_lt.mpr h1, hneg] at hb
        · intro hlt; linarith
      · constructor
        · intro ⟨_, hb⟩; simp [h1] at hb
        · intro hlt; linarith
    · simp only [mem_ofPred_eq, mem_preimage, triodBranch]
      rcases p.property with ⟨h1, _, h2⟩ | ⟨_, h1, h2⟩ | ⟨h1, h2, _⟩
      · constructor
        · intro ⟨hne, hb⟩
          have hpos : 0 < p.val.1 := lt_of_le_of_ne h1 fun h ↦
            hne (Subtype.ext (Prod.ext h.symm h2))
          simp [hpos] at hb
        · intro hlt; linarith
      · constructor
        · intro ⟨hne, _⟩
          exact lt_of_le_of_ne h1 fun h ↦ hne (Subtype.ext (Prod.ext h h2))
        · intro hlt
          exact ⟨fun h ↦ by simp [h, triodCenter] at hlt,
            by simp [not_lt.mpr (le_of_lt hlt), hlt]⟩
      · constructor
        · intro ⟨_, hb⟩; simp [h1] at hb
        · intro hlt; linarith
    · simp only [mem_ofPred_eq, mem_preimage, triodBranch]
      rcases p.property with ⟨h1, _, h2⟩ | ⟨_, h1, h2⟩ | ⟨h1, h2, _⟩
      · constructor
        · intro ⟨hne, hb⟩
          have hpos : 0 < p.val.1 := lt_of_le_of_ne h1 fun h ↦
            hne (Subtype.ext (Prod.ext h.symm h2))
          simp [hpos] at hb
        · intro hlt; linarith
      · constructor
        · intro ⟨hne, hb⟩
          have hneg : p.val.1 < 0 := lt_of_le_of_ne h1 fun h ↦ hne (Subtype.ext (Prod.ext h h2))
          simp [not_lt.mpr h1, hneg] at hb
        · intro hlt; linarith
      · constructor
        · intro ⟨hne, _⟩
          exact lt_of_le_of_ne h2 fun h ↦ hne (Subtype.ext (Prod.ext h1 h.symm))
        · intro hlt
          exact ⟨fun h ↦ by simp [h, triodCenter] at hlt, by simp [h1]⟩
  rw [heq]
  fin_cases b
  · exact (isOpen_lt continuous_const continuous_fst).preimage continuous_subtypeVal
  · exact (isOpen_lt continuous_fst continuous_const).preimage continuous_subtypeVal
  · exact (isOpen_lt continuous_const continuous_snd).preimage continuous_subtypeVal

/-- Among any 4 distinct points in `SimpleTriod`, one separates two others. -/
lemma triod_four_points_separation (y : Fin 4 → ↥SimpleTriod) (hy : Injective y) :
    ∃ (k a b : Fin 4) (U V : Set ↥SimpleTriod),
      IsOpen U ∧ IsOpen V ∧ Disjoint U V ∧ U ∪ V = ({y k}ᶜ : Set ↥SimpleTriod) ∧
      y a ∈ U ∧ y b ∈ V := by
  classical
  by_cases hbranch : ∃ (s : Fin 3) (i j : Fin 4),
      i ≠ j ∧ y i ≠ triodCenter ∧ y j ≠ triodCenter ∧
      triodBranch (y i) = s ∧ triodBranch (y j) = s
  · obtain ⟨s, i₀, j₀, hij₀, hi₀c, hj₀c, hi₀s, hj₀s⟩ := hbranch
    let S : Finset (Fin 4) := Finset.univ.filter fun i ↦ y i ≠ triodCenter ∧ triodBranch (y i) = s
    have hSge : 2 ≤ S.card := by
      have hsub : ({i₀, j₀} : Finset (Fin 4)) ⊆ S := by
        intro t ht
        rcases Finset.mem_insert.mp ht with rfl | ht'
        · exact Finset.mem_filter.mpr ⟨Finset.mem_univ _, hi₀c, hi₀s⟩
        · rw [Finset.mem_singleton.mp ht']
          exact Finset.mem_filter.mpr ⟨Finset.mem_univ _, hj₀c, hj₀s⟩
      calc 2 = ({i₀, j₀} : Finset (Fin 4)).card := (Finset.card_pair hij₀).symm
        _ ≤ S.card := Finset.card_le_card hsub
    have hSne : S.Nonempty := Finset.card_pos.mp (by omega)
    obtain ⟨a, haS, haMax⟩ := S.exists_max_image (fun i ↦ triodRadius (y i)) hSne
    have hS'ne : (S.erase a).Nonempty := by
      rw [← Finset.card_pos, Finset.card_erase_of_mem haS]
      omega
    obtain ⟨k, hkS', hkMax⟩ := (S.erase a).exists_max_image (fun i ↦ triodRadius (y i)) hS'ne
    have hka : k ≠ a := (Finset.mem_erase.mp hkS').1
    have hkS : k ∈ S := (Finset.mem_erase.mp hkS').2
    have hac : y a ≠ triodCenter := (Finset.mem_filter.mp haS).2.1
    have has : triodBranch (y a) = s := (Finset.mem_filter.mp haS).2.2
    have hkc : y k ≠ triodCenter := (Finset.mem_filter.mp hkS).2.1
    have hks : triodBranch (y k) = s := (Finset.mem_filter.mp hkS).2.2
    have hrlt : triodRadius (y k) < triodRadius (y a) := by
      refine lt_of_le_of_ne (haMax k hkS) fun heq ↦ hka (hy ?_)
      exact triod_branch_eq_and_radius_eq hkc hac (hks.trans has.symm) heq
    have hexB : ∃ b : Fin 4, b ≠ a ∧ b ≠ k := by
      have hcard : ({a, k} : Finset (Fin 4)).card < (Finset.univ : Finset (Fin 4)).card := by
        rw [Finset.card_pair hka.symm, Finset.card_fin]; omega
      obtain ⟨b, _, hbnot⟩ := Finset.exists_mem_notMem_of_card_lt_card hcard
      exact ⟨b, fun h ↦ hbnot (by rw [h]; simp), fun h ↦ hbnot (by rw [h]; simp)⟩
    obtain ⟨b, hba, hbk⟩ := hexB
    let r : ℝ := triodRadius (y k)
    have hrpos : 0 < r := triodRadius_pos_of_ne_center hkc
    let U : Set ↥SimpleTriod :=
      {p | p ≠ triodCenter ∧ triodBranch p = s ∧ r < triodRadius p}
    let V : Set ↥SimpleTriod :=
      {p | p = triodCenter ∨ triodBranch p ≠ s ∨ triodRadius p < r}
    refine ⟨k, a, b, U, V, isOpen_triod_outer s hrpos, isOpen_triod_inner s hrpos, ?_, ?_,
      ⟨hac, has, hrlt⟩, ?_⟩
    · rw [Set.disjoint_left]
      rintro p ⟨hpne, hpb, hpr⟩ (rfl | hpb' | hpr')
      · exact hpne rfl
      · exact hpb' hpb
      · linarith
    · ext p
      simp only [U, V, mem_union, mem_ofPred_eq, mem_compl_iff, mem_singleton_iff]
      constructor
      · rintro (⟨_, _, hpr⟩ | (hpc | hpb | hpr)) rfl
        · linarith
        · exact hkc hpc
        · exact hpb hks
        · linarith
      · intro hpne
        by_cases hpc : p = triodCenter
        · exact Or.inr (Or.inl hpc)
        · by_cases hpb : triodBranch p = s
          · rcases lt_trichotomy (triodRadius p) r with hlt | heq | hgt
            · exact Or.inr (Or.inr (Or.inr hlt))
            · exact absurd (triod_branch_eq_and_radius_eq hpc hkc (hpb.trans hks.symm) heq) hpne
            · exact Or.inl ⟨hpc, hpb, hgt⟩
          · exact Or.inr (Or.inr (Or.inl hpb))
    · by_cases hbc : y b = triodCenter
      · exact Or.inl hbc
      · by_cases hbs : triodBranch (y b) = s
        · have hbS' : b ∈ S.erase a :=
            Finset.mem_erase.mpr ⟨hba, Finset.mem_filter.mpr ⟨Finset.mem_univ _, hbc, hbs⟩⟩
          have hble : triodRadius (y b) ≤ r := hkMax b hbS'
          have hblt : triodRadius (y b) < r := lt_of_le_of_ne hble fun heq ↦
            hbk (hy (triod_branch_eq_and_radius_eq hbc hkc (hbs.trans hks.symm) heq))
          exact Or.inr (Or.inr hblt)
        · exact Or.inr (Or.inl hbs)
  · push Not at hbranch
    have hexC : ∃ k : Fin 4, y k = triodCenter := by
      by_contra hnoC
      push Not at hnoC
      have hnotInj : ¬ Injective (fun i : Fin 4 ↦ triodBranch (y i)) := by
        intro hinj
        have := Fintype.card_le_of_injective _ hinj
        simp at this
      rw [Injective] at hnotInj
      push Not at hnotInj
      obtain ⟨i, j, heq, hne⟩ := hnotInj
      exact hbranch (triodBranch (y i)) i j hne (hnoC i) (hnoC j) rfl heq.symm
    obtain ⟨k, hkc⟩ := hexC
    have hexA : ∃ a : Fin 4, a ≠ k :=
      if h : (0 : Fin 4) = k then ⟨1, by omega⟩ else ⟨0, h⟩
    obtain ⟨a, hak⟩ := hexA
    have hexB : ∃ b : Fin 4, b ≠ k ∧ b ≠ a := by
      have hcard : ({k, a} : Finset (Fin 4)).card < (Finset.univ : Finset (Fin 4)).card := by
        rw [Finset.card_pair hak.symm, Finset.card_fin]; omega
      obtain ⟨b, _, hbnot⟩ := Finset.exists_mem_notMem_of_card_lt_card hcard
      exact ⟨b, fun h ↦ hbnot (by rw [h]; simp), fun h ↦ hbnot (by rw [h]; simp)⟩
    obtain ⟨b, hbk, hba⟩ := hexB
    have hac : y a ≠ triodCenter := fun h ↦ hak (hy (h.trans hkc.symm))
    have hbc : y b ≠ triodCenter := fun h ↦ hbk (hy (h.trans hkc.symm))
    have hbrNe : triodBranch (y a) ≠ triodBranch (y b) := fun h ↦
      hbranch (triodBranch (y a)) a b hba.symm hac hbc rfl h.symm
    let s := triodBranch (y a)
    let U : Set ↥SimpleTriod := {p | p ≠ triodCenter ∧ triodBranch p = s}
    let V : Set ↥SimpleTriod := {p | p ≠ triodCenter ∧ triodBranch p ≠ s}
    have hUo : IsOpen U := isOpen_triod_branch s
    have hVo : IsOpen V := by
      have hVeq : V = ⋃ (t : Fin 3) (_ : t ≠ s), {p | p ≠ triodCenter ∧ triodBranch p = t} := by
        ext p
        simp only [V, mem_ofPred_eq, mem_iUnion]
        exact ⟨fun ⟨h1, h2⟩ ↦ ⟨triodBranch p, h2, h1, rfl⟩, fun ⟨_, ht, h1, h2⟩ ↦ ⟨h1, h2 ▸ ht⟩⟩
      rw [hVeq]
      exact isOpen_iUnion fun t ↦ isOpen_iUnion fun _ ↦ isOpen_triod_branch t
    refine ⟨k, a, b, U, V, hUo, hVo, Set.disjoint_left.mpr fun _ h₁ h₂ ↦ h₂.2 h₁.2, ?_,
      ⟨hac, rfl⟩, ⟨hbc, hbrNe.symm⟩⟩
    ext p
    simp only [U, V, hkc, mem_union, mem_ofPred_eq, mem_compl_iff, mem_singleton_iff]
    tauto

lemma isPreconnected_iff_subset_of_disjoint_open' {X : Type} [TopologicalSpace X] {s : Set X} :
    IsPreconnected s ↔ ∀ u v : Set X, IsOpen u → IsOpen v → s ⊆ u ∪ v → s ∩ (u ∩ v) = ∅ →
      s ⊆ u ∨ s ⊆ v := by
  constructor
  · intro hs u v hu hv hsub hdisj
    by_contra h
    push Not at h
    rcases h with ⟨hnu, hnv⟩
    obtain ⟨x, hxs, hxu⟩ := Set.not_subset.mp hnu
    obtain ⟨y, hys, hyv⟩ := Set.not_subset.mp hnv
    obtain ⟨z, hz⟩ := hs u v hu hv hsub
      ⟨y, hys, (hsub hys).resolve_right hyv⟩ ⟨x, hxs, (hsub hxs).resolve_left hxu⟩
    rw [hdisj] at hz
    exact hz
  · intro h u v hu hv hsub ⟨x, hxs, hxu⟩ ⟨y, hys, hyv⟩
    by_contra hempty
    have heq : s ∩ (u ∩ v) = ∅ := Set.eq_empty_iff_forall_notMem.mpr fun z hz ↦ hempty ⟨z, hz⟩
    rcases h u v hu hv hsub heq with hsu | hsv
    · have : y ∈ s ∩ (u ∩ v) := ⟨hys, hsu hys, hyv⟩
      rw [heq] at this
      exact this
    · have : x ∈ s ∩ (u ∩ v) := ⟨hxs, hxu, hsv hxs⟩
      rw [heq] at this
      exact this

/-- A 4-point cleavable space over `SimpleTriod` cannot have 4 distinct non-cut points. -/
lemma not_four_nonCutPoints {X : Type} [TopologicalSpace X]
    (hcleave : IsNPointCleavableOver 4 X ↥SimpleTriod)
    (x : Fin 4 → X) (hx : Injective x)
    (hnc : ∀ i : Fin 4, IsConnected ({x i}ᶜ : Set X)) : False := by
  obtain ⟨f, hf, hfib⟩ := hcleave x
  have hfinj : Injective (fun i : Fin 4 ↦ f (x i)) := by
    intro i j hij
    have hmem : x i ∈ f ⁻¹' {f (x j)} := hij
    rw [hfib j] at hmem
    exact hx hmem
  obtain ⟨k, a, b, U, V, hUo, hVo, hUVdisj, hUVcov, haU, hbV⟩ :=
    triod_four_points_separation (fun i ↦ f (x i)) hfinj
  have hcov : ({x k}ᶜ : Set X) ⊆ f ⁻¹' U ∪ f ⁻¹' V := by
    intro z hz
    have hfz : f z ∈ ({f (x k)}ᶜ : Set ↥SimpleTriod) := by
      intro heq
      have : z ∈ f ⁻¹' {f (x k)} := heq
      rw [hfib k] at this
      exact hz this
    rw [← hUVcov] at hfz
    exact hfz
  have hdisj : ({x k}ᶜ : Set X) ∩ (f ⁻¹' U ∩ f ⁻¹' V) = ∅ := by
    ext z
    simp only [mem_inter_iff, mem_preimage, mem_empty_iff_false, iff_false, not_and]
    intro _ hzU hzV
    exact Set.disjoint_left.mp hUVdisj hzU hzV
  rcases isPreconnected_iff_subset_of_disjoint_open'.mp (hnc k).2
      (f ⁻¹' U) (f ⁻¹' V) (hUo.preimage hf) (hVo.preimage hf) hcov hdisj with hsubU | hsubV
  · have hbk : x b ∈ ({x k}ᶜ : Set X) := fun h ↦ by
      have : f (x b) = f (x k) := congrArg f h
      have : f (x b) ∈ U ∪ V := Or.inr hbV
      rw [hUVcov] at this
      exact this ‹f (x b) = f (x k)›
    exact Set.disjoint_left.mp hUVdisj (hsubU hbk) hbV
  · have hak : x a ∈ ({x k}ᶜ : Set X) := fun h ↦ by
      have : f (x a) = f (x k) := congrArg f h
      have : f (x a) ∈ U ∪ V := Or.inl haU
      rw [hUVcov] at this
      exact this ‹f (x a) = f (x k)›
    exact Set.disjoint_left.mp hUVdisj haU (hsubV hak)

/-! ### Step 2: Cut-point connectedness lemmas and Moore's theorem (≥ 2 non-cut points) -/

/-- If `U` is a nonempty proper open set with `closure U ⊆ U ∪ {x}` in a connected space `X`,
then `U ∪ {x}` is closed and connected. -/
lemma isClosed_and_isConnected_union_singleton {X : Type} [TopologicalSpace X] [ConnectedSpace X]
    {x : X} {U V : Set X} (hUo : IsOpen U) (hVo : IsOpen V) (hUVdisj : Disjoint U V)
    (hUVcov : U ∪ V = {x}ᶜ) : IsClosed (U ∪ {x}) ∧ IsConnected (U ∪ {x}) := by
  have hUeq : U ∪ {x} = Vᶜ := by
    ext z
    constructor
    · rintro (hzU | hzx) hzV
      · exact Set.disjoint_left.mp hUVdisj hzU hzV
      · have hzx' : z = x := hzx
        have : z ∈ U ∪ V := Or.inr hzV
        rw [hUVcov] at this
        exact this hzx'
    · intro hzV
      by_cases hzx : z = x
      · exact Or.inr hzx
      · have : z ∈ U ∪ V := by rw [hUVcov]; exact hzx
        exact Or.inl (this.resolve_right hzV)
  have hUc : IsClosed (U ∪ {x}) := by rw [hUeq]; exact hVo.isClosed_compl
  refine ⟨hUc, ⟨x, Or.inr rfl⟩, ?_⟩
  rw [isPreconnected_iff_subset_of_disjoint_closed]
  intro A B hAc hBc hsub hdisj
  have hxAB : x ∈ A ∪ B := hsub (Or.inr rfl)
  rcases hxAB with hxA | hxB
  · left
    have hBM : IsClosed ((U ∪ {x}) ∩ B) := hUc.inter hBc
    have hBeq : (U ∪ {x}) ∩ B = U ∩ Aᶜ := by
      ext z
      constructor
      · rintro ⟨hzU | hzx, hzB⟩
        · refine ⟨hzU, fun hzA ↦ ?_⟩
          have : z ∈ (U ∪ {x}) ∩ (A ∩ B) := ⟨Or.inl hzU, hzA, hzB⟩
          rw [hdisj] at this
          exact this
        · have hzx' : z = x := hzx
          have : z ∈ (U ∪ {x}) ∩ (A ∩ B) := ⟨Or.inr hzx', hzx' ▸ hxA, hzB⟩
          rw [hdisj] at this
          exact False.elim this
      · rintro ⟨hzU, hzA⟩
        exact ⟨Or.inl hzU, (hsub (Or.inl hzU)).resolve_left hzA⟩
    have hBo : IsOpen ((U ∪ {x}) ∩ B) := by rw [hBeq]; exact hUo.inter hAc.isOpen_compl
    rcases isClopen_iff.mp ⟨hBM, hBo⟩ with hempty | huniv
    · intro z hz
      rcases hsub hz with hzA | hzB
      · exact hzA
      · have : z ∈ (U ∪ {x}) ∩ B := ⟨hz, hzB⟩
        rw [hempty] at this
        exact False.elim this
    · have : x ∈ (U ∪ {x}) ∩ B := by rw [huniv]; trivial
      have : x ∈ (U ∪ {x}) ∩ (A ∩ B) := ⟨Or.inr rfl, hxA, this.2⟩
      rw [hdisj] at this
      exact False.elim this
  · right
    have hAM : IsClosed ((U ∪ {x}) ∩ A) := hUc.inter hAc
    have hAeq : (U ∪ {x}) ∩ A = U ∩ Bᶜ := by
      ext z
      constructor
      · rintro ⟨hzU | hzx, hzA⟩
        · refine ⟨hzU, fun hzB ↦ ?_⟩
          have : z ∈ (U ∪ {x}) ∩ (A ∩ B) := ⟨Or.inl hzU, hzA, hzB⟩
          rw [hdisj] at this
          exact this
        · have hzx' : z = x := hzx
          have : z ∈ (U ∪ {x}) ∩ (A ∩ B) := ⟨Or.inr hzx', hzA, hzx' ▸ hxB⟩
          rw [hdisj] at this
          exact False.elim this
      · rintro ⟨hzU, hzB⟩
        exact ⟨Or.inl hzU, (hsub (Or.inl hzU)).resolve_right hzB⟩
    have hAo : IsOpen ((U ∪ {x}) ∩ A) := by rw [hAeq]; exact hUo.inter hBc.isOpen_compl
    rcases isClopen_iff.mp ⟨hAM, hAo⟩ with hempty | huniv
    · intro z hz
      rcases hsub hz with hzA | hzB
      · have : z ∈ (U ∪ {x}) ∩ A := ⟨hz, hzA⟩
        rw [hempty] at this
        exact False.elim this
      · exact hzB
    · have : x ∈ (U ∪ {x}) ∩ A := by rw [huniv]; trivial
      have : x ∈ (U ∪ {x}) ∩ (A ∩ B) := ⟨Or.inr rfl, this.2, hxB⟩
      rw [hdisj] at this
      exact False.elim this

/-- A point `x` is a cut point of `X` iff `{x}ᶜ` is disconnected (splits into two disjoint nonempty
open sets). -/
lemma not_isConnected_compl_singleton_iff {X : Type} [TopologicalSpace X] [T1Space X]
    [Nontrivial X] (x : X) :
    ¬ IsConnected ({x}ᶜ : Set X) ↔
      ∃ U V : Set X, IsOpen U ∧ IsOpen V ∧ U.Nonempty ∧ V.Nonempty ∧
        Disjoint U V ∧ U ∪ V = {x}ᶜ := by
  have hne : ({x}ᶜ : Set X).Nonempty := by
    obtain ⟨y, hy⟩ := exists_ne x
    exact ⟨y, hy⟩
  constructor
  · intro hnc
    have hnp : ¬ IsPreconnected ({x}ᶜ : Set X) := fun hp ↦ hnc ⟨hne, hp⟩
    rw [isPreconnected_iff_subset_of_disjoint_open'] at hnp
    push Not at hnp
    obtain ⟨U', V', hU'o, hV'o, hsub, hdisj, hnotU', hnotV'⟩ := hnp
    let U : Set X := U' ∩ {x}ᶜ
    let V : Set X := V' ∩ {x}ᶜ
    have hUo : IsOpen U := hU'o.inter isClosed_singleton.isOpen_compl
    have hVo : IsOpen V := hV'o.inter isClosed_singleton.isOpen_compl
    have hUVcov : U ∪ V = {x}ᶜ := by
      ext z
      simp only [U, V, mem_union, mem_inter_iff, mem_compl_iff, mem_singleton_iff]
      refine ⟨fun h ↦ by rcases h with ⟨_, h⟩ | ⟨_, h⟩ <;> exact h, fun hz ↦ ?_⟩
      rcases hsub hz with hzU | hzV
      · exact Or.inl ⟨hzU, hz⟩
      · exact Or.inr ⟨hzV, hz⟩
    have hUVdisj : Disjoint U V := by
      rw [Set.disjoint_left]
      rintro z ⟨hzU', hzx⟩ ⟨hzV', _⟩
      have : z ∈ {x}ᶜ ∩ (U' ∩ V') := ⟨hzx, hzU', hzV'⟩
      rw [hdisj] at this
      exact this
    have hUne : U.Nonempty := by
      by_contra h
      have hUempty : U = ∅ := Set.eq_empty_iff_forall_notMem.mpr fun z hz ↦ h ⟨z, hz⟩
      apply hnotV'
      intro z hz
      have hzUV : z ∈ U ∪ V := by rw [hUVcov]; exact hz
      rw [hUempty, empty_union] at hzUV
      exact hzUV.1
    have hVne : V.Nonempty := by
      by_contra h
      have hVempty : V = ∅ := Set.eq_empty_iff_forall_notMem.mpr fun z hz ↦ h ⟨z, hz⟩
      apply hnotU'
      intro z hz
      have hzUV : z ∈ U ∪ V := by rw [hUVcov]; exact hz
      rw [hVempty, union_empty] at hzUV
      exact hzUV.1
    exact ⟨U, V, hUo, hVo, hUne, hVne, hUVdisj, hUVcov⟩
  · rintro ⟨U, V, hUo, hVo, ⟨u, hu⟩, ⟨v, hv⟩, hUVdisj, hUVcov⟩ hconn
    have hdisj : ({x}ᶜ : Set X) ∩ (U ∩ V) = ∅ := by
      ext z
      simp only [mem_inter_iff, mem_empty_iff_false, iff_false, not_and]
      intro _ hzU hzV
      exact Set.disjoint_left.mp hUVdisj hzU hzV
    rcases isPreconnected_iff_subset_of_disjoint_open'.mp hconn.2 U V hUo hVo (by rw [hUVcov])
        hdisj with hsubU | hsubV
    · have hvx : v ∈ ({x}ᶜ : Set X) := by rw [← hUVcov]; exact Or.inr hv
      exact Set.disjoint_left.mp hUVdisj (hsubU hvx) hv
    · have hux : u ∈ ({x}ᶜ : Set X) := by rw [← hUVcov]; exact Or.inl hu
      exact Set.disjoint_left.mp hUVdisj hu (hsubV hux)

/-- If `U ∪ V = {x}ᶜ` is a separation by disjoint open sets in a connected space `X`, then `Uᶜ` is
connected. -/
lemma isConnected_compl_cutSide {X : Type} [TopologicalSpace X] [ConnectedSpace X]
    {x : X} {U V : Set X} (hUo : IsOpen U) (hVo : IsOpen V) (hdisj : Disjoint U V)
    (hcov : U ∪ V = {x}ᶜ) : IsConnected Uᶜ := by
  have heq : Uᶜ = V ∪ {x} := by
    ext z
    constructor
    · intro hzU
      by_cases hzx : z = x
      · exact Or.inr hzx
      · have : z ∈ U ∪ V := by rw [hcov]; exact hzx
        exact Or.inl (this.resolve_left hzU)
    · rintro (hzV | hzx) hzU
      · exact Set.disjoint_left.mp hdisj hzU hzV
      · have hzx' : z = x := hzx
        have : z ∈ U ∪ V := Or.inl hzU
        rw [hcov] at this
        exact this hzx'
  rw [heq]
  exact (isClosed_and_isConnected_union_singleton hVo hUo hdisj.symm (by rw [union_comm, hcov])).2

/-- A cut-side `U` of a cut point `x` in a compact connected Hausdorff space `X` contains a
non-cut point of `X` (Moore's theorem, side-localized form via Zorn's lemma). -/
lemma exists_nonCutPoint_in_cutSide {X : Type} [TopologicalSpace X]
    [CompactSpace X] [ConnectedSpace X] [T2Space X]
    {x₀ : X} {U₀ V₀ : Set X}
    (hU₀o : IsOpen U₀) (hV₀o : IsOpen V₀) (hU₀ne : U₀.Nonempty) (hV₀ne : V₀.Nonempty)
    (hUV₀disj : Disjoint U₀ V₀) (hUV₀cov : U₀ ∪ V₀ = {x₀}ᶜ) :
    ∃ e ∈ U₀, IsConnected ({e}ᶜ : Set X) := by
  have _ : Nontrivial X := ⟨⟨x₀, hU₀ne.some, fun h ↦ by
    have : x₀ ∈ U₀ ∪ V₀ := Or.inl (h ▸ hU₀ne.some_mem)
    rw [hUV₀cov] at this
    exact this rfl⟩⟩
  let CutPair : Type := {p : X × Set X //
    ∃ V : Set X, IsOpen p.2 ∧ IsOpen V ∧ p.2.Nonempty ∧ V.Nonempty ∧
      Disjoint p.2 V ∧ p.2 ∪ V = {p.1}ᶜ}
  let r : CutPair → CutPair → Prop := fun p q ↦ p = q ∨ q.val.2 ∪ {q.val.1} ⊆ p.val.2
  have hr_refl : ∀ p : CutPair, r p p := fun _ ↦ Or.inl rfl
  have hr_trans : ∀ {p q s : CutPair}, r p q → r q s → r p s := fun {p q s} hpq hqs ↦ by
    rcases hpq with rfl | hpq'
    · exact hqs
    · rcases hqs with rfl | hqs'
      · exact Or.inr hpq'
      · exact Or.inr (hqs'.trans (subset_union_left.trans hpq'))
  have hcl : ∀ p : CutPair, IsClosed (p.val.2 ∪ {p.val.1}) := fun p ↦ by
    obtain ⟨V, hUo, hVo, _, _, hdisj, hcov⟩ := p.property
    exact (isClosed_and_isConnected_union_singleton hUo hVo hdisj hcov).1
  have hcomplConn : ∀ p : CutPair, IsConnected (p.val.2)ᶜ := fun p ↦ by
    obtain ⟨V, hUo, hVo, _, _, hdisj, hcov⟩ := p.property
    exact isConnected_compl_cutSide hUo hVo hdisj hcov
  let p₀ : CutPair := ⟨(x₀, U₀), V₀, hU₀o, hV₀o, hU₀ne, hV₀ne, hUV₀disj, hUV₀cov⟩
  let Chains : Set (Set CutPair) := {C | p₀ ∈ C ∧ IsChain r C}
  have hZorn : ∃ C ∈ Chains, ∀ D ∈ Chains, C ⊆ D → D = C := by
    obtain ⟨C, hCmax⟩ := zorn_subset Chains fun 𝒞 h𝒞 h𝒞ch ↦ by
      by_cases hne : 𝒞.Nonempty
      · refine ⟨⋃₀ 𝒞, ⟨?_, ?_⟩, fun C hC ↦ subset_sUnion_of_mem hC⟩
        · obtain ⟨C, hC⟩ := hne
          exact mem_sUnion.mpr ⟨C, hC, (h𝒞 hC).1⟩
        · intro p hp q hq hne'
          obtain ⟨C₁, hC₁, hpC₁⟩ := mem_sUnion.mp hp
          obtain ⟨C₂, hC₂, hqC₂⟩ := mem_sUnion.mp hq
          rcases h𝒞ch.total hC₁ hC₂ with hsub | hsub
          · exact (h𝒞 hC₂).2 (hsub hpC₁) hqC₂ hne'
          · exact (h𝒞 hC₁).2 hpC₁ (hsub hqC₂) hne'
      · have h𝒞e : 𝒞 = ∅ := Set.eq_empty_iff_forall_notMem.mpr fun C hC ↦ hne ⟨C, hC⟩
        subst h𝒞e
        refine ⟨{p₀}, ⟨rfl, fun _ ha _ hb hne' ↦ absurd (ha.trans hb.symm) hne'⟩,
          fun _ h ↦ False.elim h⟩
    exact ⟨C, hCmax.prop, fun D hD hsub ↦ (hCmax.le_of_ge hD hsub).antisymm hsub⟩
  obtain ⟨C, ⟨hp₀C, hCch⟩, hCmax⟩ := hZorn
  classical
  have htot : ∀ {p q : CutPair}, p ∈ C → q ∈ C → r p q ∨ r q p := fun {p q} hp hq ↦
    if h : p = q then Or.inl (Or.inl h) else hCch hp hq h
  have hstep : ∀ (p : CutPair) (y : X), y ∈ p.val.2 → ¬ IsConnected ({y}ᶜ : Set X) →
      ∃ q : CutPair, q.val.1 = y ∧ q.val.2 ∪ {y} ⊆ p.val.2 := by
    intro p y hy hnc
    obtain ⟨A, B, hAo, hBo, hAne, hBne, hABdisj, hABcov⟩ :=
      (not_isConnected_compl_singleton_iff y).mp hnc
    have hdisj : (p.val.2)ᶜ ∩ (A ∩ B) = ∅ := by
      ext z; simp only [mem_inter_iff, mem_empty_iff_false, iff_false, not_and]
      intro _ hA hB; exact Set.disjoint_left.mp hABdisj hA hB
    have hsub : (p.val.2)ᶜ ⊆ A ∪ B := by
      rw [hABcov]; intro z hz hzy; exact hz (hzy ▸ hy)
    rcases isPreconnected_iff_subset_of_disjoint_open'.mp (hcomplConn p).2 A B hAo hBo hsub hdisj
        with hsubA | hsubB
    · refine ⟨⟨(y, B), A, hBo, hAo, hBne, hAne, hABdisj.symm, by rw [union_comm, hABcov]⟩,
        rfl, ?_⟩
      rintro z (hzB | rfl)
      · by_contra hzU
        exact Set.disjoint_left.mp hABdisj (hsubA hzU) hzB
      · exact hy
    · refine ⟨⟨(y, A), B, hAo, hBo, hAne, hBne, hABdisj, hABcov⟩, rfl, ?_⟩
      rintro z (hzA | rfl)
      · by_contra hzU
        exact Set.disjoint_left.mp hABdisj hzA (hsubB hzU)
      · exact hy
  by_cases hhasMax : ∃ m ∈ C, ∀ p ∈ C, r p m
  · obtain ⟨m, _, hmMax⟩ := hhasMax
    obtain ⟨_, _, _, ⟨e, heM⟩, _, _, _⟩ := m.property
    have heU₀ : e ∈ U₀ := by
      rcases hmMax p₀ hp₀C with rfl | hsub
      · exact heM
      · exact hsub (Or.inl heM)
    refine ⟨e, heU₀, ?_⟩
    by_contra hnc
    obtain ⟨q, hq1, hqsub⟩ := hstep m e heM hnc
    have hqNotC : q ∉ C := by
      intro hqC
      rcases hmMax q hqC with hqm | hmq
      · obtain ⟨V, _, _, _, _, _, hcov⟩ := m.property
        have hmem : e ∈ m.val.2 ∪ V := Or.inl heM
        rw [hcov] at hmem
        exact hmem (hq1.symm.trans (congrArg (fun p : CutPair ↦ p.val.1) hqm))
      · have : m.val.1 ∈ m.val.2 := hqsub (Or.inl (hmq (Or.inr rfl)))
        obtain ⟨V, _, _, _, _, _, hcov⟩ := m.property
        have hmem : m.val.1 ∈ m.val.2 ∪ V := Or.inl this
        rw [hcov] at hmem
        exact hmem rfl
    have hC' : insert q C ∈ Chains := by
      refine ⟨mem_insert_of_mem q hp₀C, ?_⟩
      intro a ha b hb _
      rcases mem_insert_iff.mp ha with rfl | haC <;>
      rcases mem_insert_iff.mp hb with rfl | hbC
      · exact Or.inl (hr_refl _)
      · exact Or.inr (hr_trans (hmMax b hbC) (Or.inr (hq1 ▸ hqsub)))
      · exact Or.inl (hr_trans (hmMax a haC) (Or.inr (hq1 ▸ hqsub)))
      · exact htot haC hbC
    exact hqNotC ((hCmax (insert q C) hC' (subset_insert q C)) ▸ mem_insert q C)
  · push Not at hhasMax
    have hlt : ∀ p ∈ C, ∃ q ∈ C, q.val.2 ∪ {q.val.1} ⊆ p.val.2 := by
      intro p hpC
      obtain ⟨q, hqC, hnot⟩ := hhasMax p hpC
      rcases htot hpC hqC with hpq | hqp
      · rcases hpq with rfl | hsub
        · exact absurd (hr_refl p) hnot
        · exact ⟨q, hqC, hsub⟩
      · exact absurd hqp hnot
    have : Nonempty C := ⟨⟨p₀, hp₀C⟩⟩
    have hdir : Directed (· ⊇ ·) (fun p : C ↦ p.val.val.2 ∪ {p.val.val.1}) := by
      intro p q
      rcases htot p.property q.property with hpq | hqp
      · refine ⟨q, ?_, subset_rfl⟩
        rcases hpq with h | hsub
        · simp [h]
        · exact hsub.trans subset_union_left
      · refine ⟨p, subset_rfl, ?_⟩
        rcases hqp with h | hsub
        · simp [h]
        · exact hsub.trans subset_union_left
    obtain ⟨e, heInter⟩ := IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed
      (fun p : C ↦ p.val.val.2 ∪ {p.val.val.1}) hdir
      (fun p ↦ ⟨p.val.val.1, Or.inr rfl⟩)
      (fun p ↦ (hcl p.val).isCompact) (fun p ↦ hcl p.val)
    have heAll : ∀ p ∈ C, e ∈ p.val.2 := by
      intro p hpC
      obtain ⟨q, hqC, hqsub⟩ := hlt p hpC
      exact hqsub (mem_iInter.mp heInter ⟨q, hqC⟩)
    refine ⟨e, heAll p₀ hp₀C, ?_⟩
    by_contra hnc
    obtain ⟨A, B, hAo, hBo, hAne, hBne, hABdisj, hABcov⟩ :=
      (not_isConnected_compl_singleton_iff e).mp hnc
    have hside : ∀ p ∈ C, (p.val.2)ᶜ ⊆ A ∨ (p.val.2)ᶜ ⊆ B := by
      intro p hpC
      have hdisj : (p.val.2)ᶜ ∩ (A ∩ B) = ∅ := by
        ext z; simp only [mem_inter_iff, mem_empty_iff_false, iff_false, not_and]
        intro _ hA hB; exact Set.disjoint_left.mp hABdisj hA hB
      have hsub : (p.val.2)ᶜ ⊆ A ∪ B := by
        rw [hABcov]; intro z hz hze; exact hz (hze ▸ heAll p hpC)
      exact isPreconnected_iff_subset_of_disjoint_open'.mp (hcomplConn p).2 A B hAo hBo hsub hdisj
    have hneCompl : ∀ p : CutPair, ((p.val.2)ᶜ).Nonempty := fun p ↦ ⟨p.val.1, fun h ↦ by
      obtain ⟨V, _, _, _, _, _, hcov⟩ := p.property
      have : p.val.1 ∈ p.val.2 ∪ V := Or.inl h; rw [hcov] at this; exact this rfl⟩
    have hmonoCompl : ∀ {p q : CutPair}, r p q → (p.val.2)ᶜ ⊆ (q.val.2)ᶜ := fun hpq ↦
      hpq.elim (fun h ↦ h ▸ subset_rfl) fun hsub ↦
        compl_subset_compl.mpr (subset_union_left.trans hsub)
    have hnoMix : ∀ {p q : CutPair}, p ∈ C → q ∈ C → (p.val.2)ᶜ ⊆ A → (q.val.2)ᶜ ⊆ B → False :=
      fun {p q} hp hq hA hB ↦ (htot hp hq).elim
        (fun hpq ↦ let ⟨z, hz⟩ := hneCompl p
          Set.disjoint_left.mp hABdisj (hA hz) (hB (hmonoCompl hpq hz)))
        (fun hqp ↦ let ⟨z, hz⟩ := hneCompl q
          Set.disjoint_left.mp hABdisj (hA (hmonoCompl hqp hz)) (hB hz))
    have hsame : (∀ p ∈ C, (p.val.2)ᶜ ⊆ A) ∨ (∀ p ∈ C, (p.val.2)ᶜ ⊆ B) :=
      (hside p₀ hp₀C).elim
        (fun hA₀ ↦ Or.inl fun p hpC ↦ (hside p hpC).resolve_right (hnoMix hp₀C hpC hA₀))
        (fun hB₀ ↦ Or.inr fun p hpC ↦ (hside p hpC).resolve_left fun hAp ↦ hnoMix hpC hp₀C hAp hB₀)
    have hcontra : ∀ (U' V' : Set X), IsOpen U' → IsOpen V' → U'.Nonempty → V'.Nonempty →
        Disjoint U' V' → U' ∪ V' = {e}ᶜ → (∀ p ∈ C, (p.val.2)ᶜ ⊆ V') → False := by
      intro U' V' hU'o hV'o hU'ne hV'ne hdisj' hcov' hallV'
      let q : CutPair := ⟨(e, U'), V', hU'o, hV'o, hU'ne, hV'ne, hdisj', hcov'⟩
      have hrall : ∀ p ∈ C, r p q := by
        intro p hpC
        refine Or.inr ?_
        rintro z (hzU' | rfl)
        · by_contra hzp
          exact Set.disjoint_left.mp hdisj' hzU' (hallV' p hpC hzp)
        · exact heAll p hpC
      have hqNotC : q ∉ C := fun hqC ↦
        hhasMax q hqC |> fun ⟨p, hpC, hnot⟩ ↦ hnot (hrall p hpC)
      have hC' : insert q C ∈ Chains := by
        refine ⟨mem_insert_of_mem q hp₀C, ?_⟩
        intro a ha b hb _
        rcases mem_insert_iff.mp ha with rfl | haC <;>
        rcases mem_insert_iff.mp hb with rfl | hbC
        · exact Or.inl (hr_refl _)
        · exact Or.inr (hrall b hbC)
        · exact Or.inl (hrall a haC)
        · exact htot haC hbC
      exact hqNotC ((hCmax (insert q C) hC' (subset_insert q C)) ▸ mem_insert q C)
    rcases hsame with hallA | hallB
    · exact hcontra B A hBo hAo hBne hAne hABdisj.symm (by rw [union_comm, hABcov]) hallA
    · exact hcontra A B hAo hBo hAne hBne hABdisj hABcov hallB

/-- Moore's theorem: every nondegenerate compact connected Hausdorff space has at least two
distinct non-cut points. -/
lemma exists_two_nonCutPoints {X : Type} [TopologicalSpace X]
    [Nontrivial X] [CompactSpace X] [ConnectedSpace X] [T2Space X] :
    ∃ a b : X, a ≠ b ∧ IsConnected ({a}ᶜ : Set X) ∧ IsConnected ({b}ᶜ : Set X) := by
  by_cases hcut : ∃ x : X, ¬ IsConnected ({x}ᶜ : Set X)
  · obtain ⟨x, hx⟩ := hcut
    obtain ⟨U, V, hUo, hVo, hUne, hVne, hdisj, hcov⟩ :=
      (not_isConnected_compl_singleton_iff x).mp hx
    obtain ⟨a, haU, haNC⟩ := exists_nonCutPoint_in_cutSide hUo hVo hUne hVne hdisj hcov
    obtain ⟨b, hbV, hbNC⟩ :=
      exists_nonCutPoint_in_cutSide hVo hUo hVne hUne hdisj.symm (by rw [union_comm, hcov])
    exact ⟨a, b, fun h ↦ Set.disjoint_left.mp hdisj haU (h ▸ hbV), haNC, hbNC⟩
  · push Not at hcut
    obtain ⟨a, b, hab⟩ := exists_pair_ne X
    exact ⟨a, b, hab, hcut a, hcut b⟩

/-! ### Step 3: Arc characterization via separation order and monotone Urysohn sum -/

/-- If a compact space carries a linear order whose open rays `Iio x` and `Ioi x` are open,
then its topology equals the order topology. -/
lemma orderTopology_of_compact_open_rays {K : Type} [t : TopologicalSpace K]
    [CompactSpace K] [LinearOrder K]
    (hLo : ∀ x : K, IsOpen (Iio x)) (hRo : ∀ x : K, IsOpen (Ioi x)) :
    OrderTopology K := by
  let tOrd : TopologicalSpace K := Preorder.topology K
  have hOrd : @OrderTopology K tOrd _ := ⟨rfl⟩
  have hOrdT2 : @T2Space K tOrd := @OrderClosedTopology.to_t2Space K tOrd _ _
  have hcontId : @Continuous K K t tOrd id := by
    rw [continuous_generateFrom_iff]
    rintro _ ⟨x, rfl | rfl⟩
    · exact hRo x
    · exact hLo x
  let idHomeo : @Homeomorph K K t tOrd :=
    @Continuous.homeoOfEquivCompactToT2 K K t tOrd _ hOrdT2 (Equiv.refl K) hcontId
  exact @OrderTopology.mk K t _ (by
    ext U
    exact @Homeomorph.isOpen_preimage K K t tOrd idHomeo U)

/-- On a linearly ordered space with an `OrderTopology`, minimum `a`, and maximum `b`,
for any `p < q` there is a continuous monotone function `h : K → ℝ` into `[0, 1]` that is `0` on
`Iic p` and `1` on `Ici q`. -/
lemma exists_monotone_urysohn_of_orderTopology {K : Type} [TopologicalSpace K]
    [LinearOrder K] [OrderTopology K]
    {a b : K} (haMin : ∀ x : K, a ≤ x) (hbMax : ∀ x : K, x ≤ b)
    {p q : K} (hpq : p < q) :
    ∃ h : K → ℝ, Continuous h ∧ Monotone h ∧ (∀ x, 0 ≤ h x ∧ h x ≤ 1) ∧
      (∀ x ≤ p, h x = 0) ∧ (∀ x, q ≤ x → h x = 1) := by
  have hdisj : Disjoint (Iic p) (Ici q) := by
    rw [Set.disjoint_left]
    intro z hzp hzq
    exact not_lt_of_ge (le_trans hzq hzp) hpq
  obtain ⟨g, hg0, hg1, hgrange⟩ :=
    exists_continuous_zero_one_of_isClosed isClosed_Iic isClosed_Ici hdisj
  let h : K → ℝ := fun x ↦ sSup (g '' Iic x)
  have hneI : ∀ x : K, (g '' Iic x).Nonempty := fun x ↦ ⟨g a, a, haMin x, rfl⟩
  have hbdd : ∀ x : K, BddAbove (g '' Iic x) := fun x ↦
    ⟨1, by rintro _ ⟨y, _, rfl⟩; exact (hgrange y).2⟩
  have hmono : Monotone h := fun x y hxy ↦
    csSup_le_csSup (hbdd y) (hneI x) (image_mono (Iic_subset_Iic.mpr hxy))
  have hrange : ∀ x : K, 0 ≤ h x ∧ h x ≤ 1 := fun x ↦
    ⟨le_trans (hgrange a).1 (le_csSup (hbdd x) ⟨a, haMin x, rfl⟩),
     csSup_le (hneI x) (by rintro _ ⟨y, _, rfl⟩; exact (hgrange y).2)⟩
  have hzero : ∀ x ≤ p, h x = 0 := fun x hxp ↦
    le_antisymm (csSup_le (hneI x) (by
      rintro _ ⟨y, hyx, rfl⟩
      have hgy : g y = 0 := hg0 (le_trans hyx hxp)
      exact le_of_eq hgy)) (hrange x).1
  have hone : ∀ x, q ≤ x → h x = 1 := fun x hqx ↦
    le_antisymm (hrange x).2 (by
      have hgq : g q = 1 := hg1 (le_refl q)
      rw [← hgq]
      exact le_csSup (hbdd x) ⟨q, hqx, rfl⟩)
  have hcont : Continuous h := by
    rw [continuous_iff_continuousAt]
    intro x
    rw [Metric.continuousAt_iff']
    intro ε hε
    have hlow : ∃ W₁ : Set K, IsOpen W₁ ∧ x ∈ W₁ ∧ ∀ z ∈ W₁, h x - ε < h z := by
      have hlt : h x - ε < sSup (g '' Iic x) := by dsimp only [h]; linarith
      obtain ⟨_, ⟨y₀, hy₀x, rfl⟩, hy₀gt⟩ := (lt_csSup_iff (hbdd x) (hneI x)).mp hlt
      rcases eq_or_lt_of_le hy₀x with hy₀eq | hy₀lt
      · refine ⟨g ⁻¹' Ioi (h x - ε), isOpen_Ioi.preimage g.continuous, hy₀eq ▸ hy₀gt,
          fun z hz ↦ ?_⟩
        exact lt_of_lt_of_le hz (le_csSup (hbdd z) ⟨z, le_rfl, rfl⟩)
      · refine ⟨Ioi y₀, isOpen_Ioi, hy₀lt, fun z hz ↦ ?_⟩
        exact lt_of_lt_of_le hy₀gt (le_csSup (hbdd z) ⟨y₀, le_of_lt hz, rfl⟩)
    have hhigh : ∃ W₂ : Set K, IsOpen W₂ ∧ x ∈ W₂ ∧ ∀ z ∈ W₂, h z < h x + ε := by
      by_cases hxb : x = b
      · subst hxb
        exact ⟨univ, isOpen_univ, trivial, fun z _ ↦ lt_of_le_of_lt (hmono (hbMax z))
          (by linarith)⟩
      · have hxg : g x < h x + ε / 2 :=
          lt_of_le_of_lt (le_csSup (hbdd x) ⟨x, le_rfl, rfl⟩) (by linarith)
        have hGmem : g ⁻¹' Iio (h x + ε / 2) ∈ 𝓝 x :=
          (isOpen_Iio.preimage g.continuous).mem_nhds hxg
        obtain ⟨x', hx'gt, hIsub⟩ :=
          exists_Ico_subset_of_mem_nhds hGmem ⟨b, lt_of_le_of_ne (hbMax x) hxb⟩
        refine ⟨Iio x', isOpen_Iio, hx'gt, fun z hz ↦ ?_⟩
        have hle : h z ≤ h x + ε / 2 := by
          apply csSup_le (hneI z)
          rintro _ ⟨y, hyz, rfl⟩
          by_cases hyx : y ≤ x
          · exact le_trans (le_csSup (hbdd x) ⟨y, hyx, rfl⟩) (by linarith)
          · exact le_of_lt (hIsub ⟨le_of_not_ge hyx, lt_of_le_of_lt hyz hz⟩)
        linarith
    obtain ⟨W₁, hW₁o, hxW₁, hW₁⟩ := hlow
    obtain ⟨W₂, hW₂o, hxW₂, hW₂⟩ := hhigh
    refine Filter.mem_of_superset ((hW₁o.inter hW₂o).mem_nhds ⟨hxW₁, hxW₂⟩) fun z hz ↦ ?_
    change dist (h z) (h x) < ε
    rw [Real.dist_eq, abs_lt]
    exact ⟨by linarith [hW₁ z hz.1], by linarith [hW₂ z hz.2]⟩
  exact ⟨h, hcont, hmono, hrange, hzero, hone⟩

/-- A compact connected metrizable space with an `OrderTopology`, minimum `a`, and maximum `b`
(`a < b`) is homeomorphic to `unitInterval` sending `a ↦ 0` and `b ↦ 1`. -/
lemma exists_homeomorph_unitInterval_of_orderTopology {K : Type} [TopologicalSpace K]
    [CompactSpace K] [ConnectedSpace K] [TopologicalSpace.MetrizableSpace K]
    [LinearOrder K] [OrderTopology K]
    {a b : K} (hab : a < b) (haMin : ∀ x : K, a ≤ x) (hbMax : ∀ x : K, x ≤ b) :
    ∃ e : K ≃ₜ unitInterval, e a = 0 ∧ e b = 1 := by
  have _ : DenselyOrdered K := ⟨fun x y hxy ↦ by
    by_contra hno
    push Not at hno
    have heq : Iic x = Iio y := by
      ext z
      exact ⟨fun hzx ↦ lt_of_le_of_lt hzx hxy, fun hzy ↦ by
        by_contra hnot
        exact not_lt_of_ge (hno z (lt_of_not_ge hnot)) hzy⟩
    have hclopen : IsClopen (Iic x) := ⟨isClosed_Iic, heq ▸ isOpen_Iio⟩
    rcases isClopen_iff.mp hclopen with hempty | huniv
    · have : x ∈ (∅ : Set K) := hempty ▸ (le_refl x)
      exact this
    · have hy : y ∈ Iic x := by rw [huniv]; trivial
      exact not_lt_of_ge hy hxy⟩
  have _ : TopologicalSpace.SeparableSpace K := inferInstance
  obtain ⟨D, hDcount, hDdense⟩ := TopologicalSpace.exists_countable_dense K
  let Pairs : Type := {pq : K × K // pq.1 ∈ D ∧ pq.2 ∈ D ∧ pq.1 < pq.2}
  have : Countable Pairs := by
    have _ : Countable ↥D := hDcount.to_subtype
    have hinj : Injective (fun r : Pairs ↦ (⟨r.val.1, r.property.1⟩, ⟨r.val.2, r.property.2.1⟩) :
        Pairs → ↥D × ↥D) := fun r₁ r₂ h ↦ Subtype.ext (Prod.ext
      (congrArg (fun z : ↥D × ↥D ↦ z.1.val) h) (congrArg (fun z : ↥D × ↥D ↦ z.2.val) h))
    exact hinj.countable
  have hPairsNe : Nonempty Pairs := by
    obtain ⟨m, ham, hmb⟩ := exists_between hab
    obtain ⟨d₁, hd₁I, hd₁D⟩ := hDdense.inter_open_nonempty (Ioo a m) isOpen_Ioo
      (by obtain ⟨z, hz1, hz2⟩ := exists_between ham; exact ⟨z, hz1, hz2⟩)
    obtain ⟨d₂, hd₂I, hd₂D⟩ := hDdense.inter_open_nonempty (Ioo m b) isOpen_Ioo
      (by obtain ⟨z, hz1, hz2⟩ := exists_between hmb; exact ⟨z, hz1, hz2⟩)
    exact ⟨⟨(d₁, d₂), hd₁D, hd₂D, lt_trans hd₁I.2 hd₂I.1⟩⟩
  obtain ⟨enum, henum⟩ := exists_surjective_nat Pairs
  choose hfn hcont hmono hrange hzero hone using fun n : ℕ ↦
    exists_monotone_urysohn_of_orderTopology haMin hbMax (enum n).property.2.2
  let w : ℕ → ℝ := fun n ↦ (1 / 2 : ℝ) ^ (n + 1)
  have hw_pos : ∀ n, 0 < w n := fun n ↦ pow_pos (by norm_num) _
  have hw_summable : Summable w :=
    (summable_geometric_of_lt_one (by norm_num) (by norm_num)).comp_injective Nat.succ_injective
  have hw_tsum : ∑' n : ℕ, w n = 1 := by
    have h1 : (∑' n : ℕ, (1 / 2 : ℝ) ^ (n + 1)) = (1 / 2 : ℝ) * ∑' n : ℕ, (1 / 2 : ℝ) ^ n := by
      simp_rw [pow_succ']
      exact tsum_mul_left
    rw [show w = fun n ↦ (1 / 2 : ℝ) ^ (n + 1) from rfl, h1, tsum_geometric_two]
    norm_num
  let fReal : K → ℝ := fun x ↦ ∑' n : ℕ, w n * hfn n x
  have hf_summable : ∀ x : K, Summable fun n ↦ w n * hfn n x := fun x ↦
    Summable.of_nonneg_of_le (fun n ↦ mul_nonneg (le_of_lt (hw_pos n)) (hrange n x).1)
      (fun n ↦ mul_le_of_le_one_right (le_of_lt (hw_pos n)) (hrange n x).2) hw_summable
  have hf_cont : Continuous fReal :=
    continuous_tsum (fun n ↦ continuous_const.mul (hcont n)) hw_summable fun n x ↦ by
      rw [Real.norm_eq_abs, abs_of_nonneg (mul_nonneg (le_of_lt (hw_pos n)) (hrange n x).1)]
      exact mul_le_of_le_one_right (le_of_lt (hw_pos n)) (hrange n x).2
  have hf_a : fReal a = 0 := by
    have : (fun n : ℕ ↦ w n * hfn n a) = fun _ ↦ 0 := funext fun n ↦ by
      rw [hzero n a (haMin _), mul_zero]
    simp [fReal, this]
  have hf_b : fReal b = 1 := by
    have : (fun n : ℕ ↦ w n * hfn n b) = w := funext fun n ↦ by
      rw [hone n b (hbMax _), mul_one]
    simp [fReal, this, hw_tsum]
  have hf_range : ∀ x : K, fReal x ∈ unitInterval := fun x ↦ by
    refine ⟨tsum_nonneg fun n ↦ mul_nonneg (le_of_lt (hw_pos n)) (hrange n x).1, ?_⟩
    rw [← hw_tsum]
    exact (hf_summable x).tsum_le_tsum
      (fun n ↦ mul_le_of_le_one_right (le_of_lt (hw_pos n)) (hrange n x).2) hw_summable
  have hf_strictMono : StrictMono fReal := by
    intro x y hxy
    obtain ⟨m, hxm, hmy⟩ := exists_between hxy
    obtain ⟨d₁, hd₁I, hd₁D⟩ := hDdense.inter_open_nonempty (Ioo x m) isOpen_Ioo
      (by obtain ⟨z, hz1, hz2⟩ := exists_between hxm; exact ⟨z, hz1, hz2⟩)
    obtain ⟨d₂, hd₂I, hd₂D⟩ := hDdense.inter_open_nonempty (Ioo m y) isOpen_Ioo
      (by obtain ⟨z, hz1, hz2⟩ := exists_between hmy; exact ⟨z, hz1, hz2⟩)
    obtain ⟨n₀, hn₀⟩ := henum ⟨(d₁, d₂), hd₁D, hd₂D, lt_trans hd₁I.2 hd₂I.1⟩
    have hlt0 : w n₀ * hfn n₀ x < w n₀ * hfn n₀ y := by
      have hx0 : hfn n₀ x = 0 := hzero n₀ x (by rw [hn₀]; exact le_of_lt hd₁I.1)
      have hy1 : hfn n₀ y = 1 := hone n₀ y (by rw [hn₀]; exact le_of_lt hd₂I.2)
      rw [hx0, hy1, mul_zero, mul_one]
      exact hw_pos n₀
    exact (hf_summable x).tsum_lt_tsum (i := n₀)
      (fun n ↦ mul_le_mul_of_nonneg_left (hmono n (le_of_lt hxy)) (le_of_lt (hw_pos n)))
      hlt0 (hf_summable y)
  let f : K → unitInterval := fun x ↦ ⟨fReal x, hf_range x⟩
  have hfC : Continuous f := hf_cont.subtype_mk hf_range
  have hfInj : Injective f := fun x y h ↦ hf_strictMono.injective (congrArg Subtype.val h)
  have hfSurj : Surjective f := by
    intro ⟨t, ht0, ht1⟩
    have hconn : IsPreconnected (fReal '' univ) :=
      isPreconnected_univ.image fReal hf_cont.continuousOn
    obtain ⟨x, _, hfx⟩ := hconn.Icc_subset ⟨a, trivial, hf_a⟩ ⟨b, trivial, hf_b⟩ ⟨ht0, ht1⟩
    exact ⟨x, Subtype.ext hfx⟩
  let e : K ≃ₜ unitInterval :=
    Continuous.homeoOfEquivCompactToT2 (f := Equiv.ofBijective f ⟨hfInj, hfSurj⟩) hfC
  exact ⟨e, Subtype.ext hf_a, Subtype.ext hf_b⟩

/-- A compact connected metrizable space `K` with distinct points `a, b` such that every
`x ∈ K \ {a, b}` separates `a` from `b` is homeomorphic to `[0, 1]` sending `a ↦ 0, b ↦ 1`. -/
lemma exists_homeomorph_unitInterval_of_two_endpoints {K : Type} [TopologicalSpace K]
    [CompactSpace K] [ConnectedSpace K] [TopologicalSpace.MetrizableSpace K]
    {a b : K} (hab : a ≠ b)
    (hsep : ∀ x : K, x ≠ a → x ≠ b →
      ∃ U V : Set K, IsOpen U ∧ IsOpen V ∧ Disjoint U V ∧ U ∪ V = {x}ᶜ ∧ a ∈ U ∧ b ∈ V) :
    ∃ e : K ≃ₜ unitInterval, e a = 0 ∧ e b = 1 := by
  have _ : T2Space K := inferInstance
  have hchoose : ∀ x : K, ∃ L R : Set K,
      IsOpen L ∧ IsOpen R ∧ Disjoint L R ∧ L ∪ R = {x}ᶜ ∧
      (x ≠ a → a ∈ L) ∧ (x ≠ b → b ∈ R) ∧ (x = a → L = ∅) ∧ (x = b → R = ∅) := by
    intro x
    by_cases hxa : x = a
    · exact ⟨∅, {x}ᶜ, isOpen_empty, isClosed_singleton.isOpen_compl, empty_disjoint _,
        empty_union _, fun h ↦ absurd hxa h, fun _ ↦ hxa ▸ hab.symm, fun _ ↦ rfl,
        fun h ↦ absurd (hxa.symm.trans h) hab⟩
    · by_cases hxb : x = b
      · exact ⟨{x}ᶜ, ∅, isClosed_singleton.isOpen_compl, isOpen_empty, disjoint_empty _,
          union_empty _, fun _ ↦ hxb ▸ hab, fun h ↦ absurd hxb h,
          fun h ↦ absurd (hxb.symm.trans h) hab.symm, fun _ ↦ rfl⟩
      · obtain ⟨U, V, hUo, hVo, hdisj, hcov, haU, hbV⟩ := hsep x hxa hxb
        exact ⟨U, V, hUo, hVo, hdisj, hcov, fun _ ↦ haU, fun _ ↦ hbV,
          fun h ↦ absurd h hxa, fun h ↦ absurd h hxb⟩
  choose L R hLo hRo hLRdisj hLRcov haL hbR hLa hRb using hchoose
  have hLconn : ∀ x : K, IsConnected (L x ∪ {x}) := fun x ↦
    (isClosed_and_isConnected_union_singleton (hLo x) (hRo x) (hLRdisj x) (hLRcov x)).2
  have hRconn : ∀ x : K, IsConnected (R x ∪ {x}) := fun x ↦
    (isClosed_and_isConnected_union_singleton (hRo x) (hLo x) (hLRdisj x).symm
      (by rw [union_comm, hLRcov x])).2
  have hL_sub : ∀ {x y : K}, x ∈ L y → L x ∪ {x} ⊆ L y := by
    intro x y hxy
    have hne : x ≠ y := fun h ↦ by
      have : y ∈ L y ∪ R y := Or.inl (h ▸ hxy)
      rw [hLRcov y] at this
      exact this rfl
    by_cases hxa : x = a
    · rw [hLa x hxa, empty_union, singleton_subset_iff]
      exact hxy
    · have hsub : L x ∪ {x} ⊆ L y ∪ R y := by
        rw [hLRcov y]
        rintro z (hzL | hzx) hzy
        · have hyL : y ∈ L x := hzy ▸ hzL
          have hsubR : R y ∪ {y} ⊆ L x ∪ R x := by
            rw [hLRcov x]
            rintro w (hwR | hwy) hwx
            · exact Set.disjoint_left.mp (hLRdisj y) hxy (hwx ▸ hwR)
            · exact hne (hwx.symm.trans hwy)
          have hdisjR : (R y ∪ {y}) ∩ (L x ∩ R x) = ∅ := by
            ext w; simp only [mem_inter_iff, mem_empty_iff_false, iff_false, not_and]
            intro _ h1 h2; exact Set.disjoint_left.mp (hLRdisj x) h1 h2
          rcases isPreconnected_iff_subset_of_disjoint_open'.mp (hRconn y).2 (L x) (R x)
              (hLo x) (hRo x) hsubR hdisjR with hsubL | hsubR'
          · by_cases hyb : y = b
            · have hbLx : b ∈ L x := hyb ▸ hsubL (Or.inr rfl)
              exact Set.disjoint_left.mp (hLRdisj x) hbLx (hbR x (hyb ▸ hne))
            · have hbLx : b ∈ L x := hsubL (Or.inl (hbR y hyb))
              by_cases hxb : x = b
              · have : b ∈ L x ∪ R x := Or.inl hbLx
                rw [hLRcov x] at this
                exact this hxb.symm
              · exact Set.disjoint_left.mp (hLRdisj x) hbLx (hbR x hxb)
          · exact Set.disjoint_left.mp (hLRdisj x) hyL (hsubR' (Or.inr rfl))
        · exact hne (hzx.symm.trans hzy)
      have hdisj : (L x ∪ {x}) ∩ (L y ∩ R y) = ∅ := by
        ext w; simp only [mem_inter_iff, mem_empty_iff_false, iff_false, not_and]
        intro _ h1 h2; exact Set.disjoint_left.mp (hLRdisj y) h1 h2
      rcases isPreconnected_iff_subset_of_disjoint_open'.mp (hLconn x).2 (L y) (R y)
          (hLo y) (hRo y) hsub hdisj with hsubL | hsubR
      · exact hsubL
      · exact False.elim (Set.disjoint_left.mp (hLRdisj y) hxy (hsubR (Or.inr rfl)))
  have hmemL_iff_memR : ∀ {x y : K}, x ∈ L y ↔ y ∈ R x := by
    intro x y
    constructor
    · intro hxy
      have hne : x ≠ y := fun h ↦ by
        have : y ∈ L y ∪ R y := Or.inl (h ▸ hxy)
        rw [hLRcov y] at this
        exact this rfl
      have hyin : y ∈ L x ∪ R x := by rw [hLRcov x]; exact hne.symm
      exact hyin.resolve_left fun hyx ↦ by
        have : y ∈ L y ∪ R y := Or.inl (hL_sub hxy (Or.inl hyx))
        rw [hLRcov y] at this
        exact this rfl
    · intro hyx
      have hne : x ≠ y := fun h ↦ by
        have : x ∈ L x ∪ R x := Or.inr (h ▸ hyx)
        rw [hLRcov x] at this
        exact this rfl
      have hxin : x ∈ L y ∪ R y := by rw [hLRcov y]; exact hne
      refine hxin.resolve_right fun hxyR ↦ ?_
      have hsub : L y ∪ {y} ⊆ L x ∪ R x := by
        rw [hLRcov x]
        rintro z (hzL | hzy) hzx
        · exact Set.disjoint_left.mp (hLRdisj y) (hzx ▸ hzL) hxyR
        · exact hne (hzx.symm.trans hzy)
      have hdisj : (L y ∪ {y}) ∩ (L x ∩ R x) = ∅ := by
        ext w; simp only [mem_inter_iff, mem_empty_iff_false, iff_false, not_and]
        intro _ h1 h2; exact Set.disjoint_left.mp (hLRdisj x) h1 h2
      rcases isPreconnected_iff_subset_of_disjoint_open'.mp (hLconn y).2 (L x) (R x)
          (hLo x) (hRo x) hsub hdisj with hsubL | hsubR
      · exact Set.disjoint_left.mp (hLRdisj x) (hsubL (Or.inr rfl)) hyx
      · by_cases hya : y = a
        · exact Set.disjoint_left.mp (hLRdisj x) (haL x (hya ▸ hne)) (hya ▸ hyx)
        · have haRx : a ∈ R x := hsubR (Or.inl (haL y hya))
          by_cases hxa : x = a
          · have : a ∈ L x ∪ R x := Or.inr haRx
            rw [hLRcov x] at this
            exact this hxa.symm
          · exact Set.disjoint_left.mp (hLRdisj x) (haL x hxa) haRx
  classical
  let linOrd : LinearOrder K :=
    { le := fun x y ↦ x = y ∨ x ∈ L y
      lt := fun x y ↦ x ∈ L y
      le_refl := fun _ ↦ Or.inl rfl
      le_trans := fun x y z hxy hyz ↦ by
        rcases hxy with rfl | hxy'
        · exact hyz
        · rcases hyz with rfl | hyz'
          · exact Or.inr hxy'
          · exact Or.inr (hL_sub hyz' (Or.inl hxy'))
      lt_iff_le_not_ge := fun x y ↦ by
        constructor
        · intro hxy
          refine ⟨Or.inr hxy, ?_⟩
          rintro (hyxEq | hyx)
          · have : y ∈ L y ∪ R y := Or.inl (hyxEq ▸ hxy)
            rw [hLRcov y] at this
            exact this rfl
          · have hmem : x ∈ L x ∪ R x := Or.inl (hL_sub hyx (Or.inl hxy))
            rw [hLRcov x] at hmem
            exact hmem rfl
        · rintro ⟨rfl | hxy, hnot⟩
          · exact False.elim (hnot (Or.inl rfl))
          · exact hxy
      le_antisymm := fun x y hxy hyx ↦ by
        rcases hxy with rfl | hxy'
        · rfl
        · rcases hyx with rfl | hyx'
          · rfl
          · have hmem : x ∈ L x ∪ R x := Or.inl (hL_sub hyx' (Or.inl hxy'))
            rw [hLRcov x] at hmem
            exact False.elim (hmem rfl)
      le_total := fun x y ↦ by
        by_cases hxy : x = y
        · exact Or.inl (Or.inl hxy)
        · have : x ∈ L y ∪ R y := by rw [hLRcov y]; exact hxy
          rcases this with hL | hR
          · exact Or.inl (Or.inr hL)
          · exact Or.inr (Or.inr (hmemL_iff_memR.mpr hR))
      toDecidableLE := Classical.decRel _ }
  let _ : LinearOrder K := linOrd
  have _ : OrderTopology K := orderTopology_of_compact_open_rays hLo fun x ↦ by
    have heq : Ioi x = R x := by
      ext z
      exact hmemL_iff_memR
    rw [heq]
    exact hRo x
  have haMin : ∀ x : K, a ≤ x := fun x ↦
    if h : x = a then Or.inl h.symm else Or.inr (haL x h)
  have hbMax : ∀ x : K, x ≤ b := fun x ↦
    if h : x = b then Or.inl h else Or.inr (hmemL_iff_memR.mpr (hbR x h))
  exact exists_homeomorph_unitInterval_of_orderTopology (lt_of_le_of_ne (haMin b) hab) haMin hbMax

/-! ### Step 4: 3-non-cut-point decomposition and gluing into `SimpleTriod` -/

/-- Embedding of `unitInterval` into `SimpleTriod` along branch `0`, `1`, or `2`. -/
def triodBranchMap (i : Fin 3) (t : unitInterval) : ↥SimpleTriod :=
  match i with
  | 0 => ⟨(t.val, 0), Or.inl ⟨t.property.1, t.property.2, rfl⟩⟩
  | 1 => ⟨(-t.val, 0), Or.inr (Or.inl
      ⟨by linarith [t.property.2], by linarith [t.property.1], rfl⟩)⟩
  | 2 => ⟨(0, t.val), Or.inr (Or.inr ⟨rfl, t.property.1, t.property.2⟩)⟩

lemma continuous_triodBranchMap (i : Fin 3) : Continuous (triodBranchMap i) := by
  fin_cases i
  · exact (continuous_subtypeVal.prodMk continuous_const).subtype_mk _
  · exact (continuous_subtypeVal.neg.prodMk continuous_const).subtype_mk _
  · exact (continuous_const.prodMk continuous_subtypeVal).subtype_mk _

lemma triodBranchMap_zero (i : Fin 3) : triodBranchMap i 0 = triodCenter := by
  fin_cases i <;> exact Subtype.ext (by simp [triodBranchMap, triodCenter])

lemma triodBranchMap_inj {i j : Fin 3} {t s : unitInterval}
    (h : triodBranchMap i t = triodBranchMap j s) :
    (i = j ∧ t = s) ∨ (t = 0 ∧ s = 0) := by
  have hv := congrArg Subtype.val h
  fin_cases i <;> fin_cases j <;> simp only [triodBranchMap, Prod.mk.injEq] at hv
  · exact Or.inl ⟨rfl, Subtype.ext hv.1⟩
  · have ht0 : (t : ℝ) = 0 := by linarith [t.property.1, s.property.1, hv.1]
    have hs0 : (s : ℝ) = 0 := by linarith [t.property.1, s.property.1, hv.1]
    exact Or.inr ⟨Subtype.ext ht0, Subtype.ext hs0⟩
  · exact Or.inr ⟨Subtype.ext hv.1, Subtype.ext hv.2.symm⟩
  · have ht0 : (t : ℝ) = 0 := by linarith [t.property.1, s.property.1, hv.1]
    have hs0 : (s : ℝ) = 0 := by linarith [t.property.1, s.property.1, hv.1]
    exact Or.inr ⟨Subtype.ext ht0, Subtype.ext hs0⟩
  · exact Or.inl ⟨rfl, Subtype.ext (by linarith [hv.1])⟩
  · have ht0 : (t : ℝ) = 0 := by linarith [hv.1]
    exact Or.inr ⟨Subtype.ext ht0, Subtype.ext hv.2.symm⟩
  · exact Or.inr ⟨Subtype.ext hv.2, Subtype.ext hv.1.symm⟩
  · have hs0 : (s : ℝ) = 0 := by linarith [hv.1]
    exact Or.inr ⟨Subtype.ext hv.2, Subtype.ext hs0⟩
  · exact Or.inl ⟨rfl, Subtype.ext hv.2⟩

/-- Tip-separation data for a compact connected Hausdorff space with exactly 3 non-cut points. -/
structure ThreeTipData {X : Type} [TopologicalSpace X] (e : Fin 3 → X) where
  /-- The `i`-th tip branch: `e i` together with points separating `e i` from `{e j | j ≠ i}`. -/
  B : Fin 3 → Set X
  /-- Open tip-side of `x ∈ B i \ {e i}` containing `e i`. -/
  Utip : Fin 3 → X → Set X
  /-- Open complementary side of `x ∈ B i \ {e i}` containing `{e j | j ≠ i}`. -/
  Vtip : Fin 3 → X → Set X
  /-- Open interior `⋃_{x ∈ B i \ {e i}} Utip i x` of the `i`-th branch. -/
  O : Fin 3 → Set X
  hBcov : ∀ x : X, ∃ i : Fin 3, x ∈ B i
  heiB : ∀ i : Fin 3, e i ∈ B i
  hB_of_sep : ∀ {i : Fin 3} {x : X} {U V : Set X}, IsOpen U → IsOpen V → Disjoint U V →
    U ∪ V = {x}ᶜ → e i ∈ U → (∀ j : Fin 3, j ≠ i → e j ∈ V) → x ∈ B i
  hUtipo : ∀ i x, IsOpen (Utip i x)
  hVtipo : ∀ i x, IsOpen (Vtip i x)
  hUVtipDisj : ∀ i x, Disjoint (Utip i x) (Vtip i x)
  hUVtipProp : ∀ i x, x ∈ B i → x ≠ e i →
    Utip i x ∪ Vtip i x = {x}ᶜ ∧ e i ∈ Utip i x ∧ ∀ j : Fin 3, j ≠ i → e j ∈ Vtip i x
  hOeq : ∀ i, O i = ⋃ (x : X) (_ : x ∈ B i ∧ x ≠ e i), Utip i x
  hOo : ∀ i, IsOpen (O i)
  hOsubB : ∀ i, O i ⊆ B i
  hOBdisj : ∀ {i j : Fin 3}, i ≠ j → Disjoint (O i) (B j)
  hOOdisj : Pairwise fun i j : Fin 3 ↦ Disjoint (O i) (O j)
  hUtip_chain : ∀ {i : Fin 3} {x y : X}, x ∈ B i → x ≠ e i → y ∈ B i → y ≠ e i →
    x ∈ Utip i y → Utip i x ∪ {x} ⊆ Utip i y
  hUtip_total : ∀ {i : Fin 3} {x y : X}, x ∈ B i → x ≠ e i → y ∈ B i → y ≠ e i → x ≠ y →
    x ∈ Utip i y ∨ y ∈ Utip i x
  hBdiffSub : ∀ i : Fin 3, (B i \ O i).Subsingleton
  hFfin : ((⋃ i : Fin 3, O i)ᶜ : Set X).Finite

/-- The `i`-th tip branch of a space with 3 distinguished non-cut points `e`. -/
def tipBranch {X : Type} [TopologicalSpace X] (e : Fin 3 → X) (i : Fin 3) : Set X :=
  {x : X | x = e i ∨ ∃ U V : Set X, IsOpen U ∧ IsOpen V ∧ Disjoint U V ∧ U ∪ V = {x}ᶜ ∧
    e i ∈ U ∧ ∀ j : Fin 3, j ≠ i → e j ∈ V}

/-- Every point in a compact connected Hausdorff space with exactly 3 non-cut points lies in some
tip branch `tipBranch e i`. -/
lemma mem_tipBranch_exists {X : Type} [TopologicalSpace X]
    [CompactSpace X] [ConnectedSpace X] [T2Space X]
    (e : Fin 3 → X) (heInj : Injective e)
    (heNC : ∀ i : Fin 3, IsConnected ({e i}ᶜ : Set X))
    (honly : ∀ x : X, IsConnected ({x}ᶜ : Set X) → ∃ i : Fin 3, x = e i) :
    ∀ x : X, ∃ i : Fin 3, x ∈ tipBranch e i := by
  have _ : Nontrivial X := ⟨⟨e 0, e 1, heInj.ne (by decide)⟩⟩
  intro x
  by_cases hxnc : IsConnected ({x}ᶜ : Set X)
  · obtain ⟨i, rfl⟩ := honly x hxnc
    exact ⟨i, Or.inl rfl⟩
  · obtain ⟨U, V, hUo, hVo, hUne, hVne, hdisj, hcov⟩ :=
      (not_isConnected_compl_singleton_iff x).mp hxnc
    obtain ⟨p, hpU, hpNC⟩ := exists_nonCutPoint_in_cutSide hUo hVo hUne hVne hdisj hcov
    obtain ⟨q, hqV, hqNC⟩ :=
      exists_nonCutPoint_in_cutSide hVo hUo hVne hUne hdisj.symm (by rw [union_comm, hcov])
    obtain ⟨ip, rfl⟩ := honly p hpNC
    obtain ⟨iq, rfl⟩ := honly q hqNC
    have hipq : ip ≠ iq := fun h ↦ Set.disjoint_left.mp hdisj hpU (h ▸ hqV)
    obtain ⟨ir, hirp, hirq⟩ : ∃ ir : Fin 3, ir ≠ ip ∧ ir ≠ iq := by
      fin_cases ip <;> fin_cases iq
      all_goals first
        | exact absurd rfl hipq
        | exact ⟨0, by decide, by decide⟩
        | exact ⟨1, by decide, by decide⟩
        | exact ⟨2, by decide, by decide⟩
    have hne_ir : e ir ≠ x := fun h ↦ hxnc (h ▸ heNC ir)
    have hirIn : e ir ∈ U ∪ V := by rw [hcov]; exact hne_ir
    rcases hirIn with hirU | hirV
    · refine ⟨iq, Or.inr ⟨V, U, hVo, hUo, hdisj.symm, by rw [union_comm, hcov], hqV, ?_⟩⟩
      intro j hjiq
      fin_cases j <;> fin_cases ip <;> fin_cases iq <;> fin_cases ir <;> simp_all
    · refine ⟨ip, Or.inr ⟨U, V, hUo, hVo, hdisj, hcov, hpU, ?_⟩⟩
      intro j hjip
      fin_cases j <;> fin_cases ip <;> fin_cases iq <;> fin_cases ir <;> simp_all

/-- Construct the `ThreeTipData` decomposition for a compact connected Hausdorff space with
exactly 3 non-cut points. -/
lemma exists_threeTipData {X : Type} [TopologicalSpace X]
    [CompactSpace X] [ConnectedSpace X] [T2Space X]
    (e : Fin 3 → X) (heInj : Injective e)
    (heNC : ∀ i : Fin 3, IsConnected ({e i}ᶜ : Set X))
    (honly : ∀ x : X, IsConnected ({x}ᶜ : Set X) → ∃ i : Fin 3, x = e i) :
    Nonempty (ThreeTipData e) := by
  let B : Fin 3 → Set X := tipBranch e
  have hBcov : ∀ x : X, ∃ i : Fin 3, x ∈ B i := mem_tipBranch_exists e heInj heNC honly
  have htipChoose : ∀ (i : Fin 3) (x : X),
      ∃ U V : Set X, IsOpen U ∧ IsOpen V ∧ Disjoint U V ∧
        (x ∈ B i → x ≠ e i → U ∪ V = {x}ᶜ ∧ e i ∈ U ∧ ∀ j : Fin 3, j ≠ i → e j ∈ V) := by
    intro i x
    by_cases h : x ∈ B i ∧ x ≠ e i
    · rcases h.1 with rfl | ⟨U, V, hUo, hVo, hdisj, hcov, hei, hej⟩
      · exact absurd rfl h.2
      · exact ⟨U, V, hUo, hVo, hdisj, fun _ _ ↦ ⟨hcov, hei, hej⟩⟩
    · exact ⟨∅, ∅, isOpen_empty, isOpen_empty, disjoint_empty _, fun h1 h2 ↦ absurd ⟨h1, h2⟩ h⟩
  choose Utip Vtip hUtipo hVtipo hUVtipDisj hUVtipProp using htipChoose
  let O : Fin 3 → Set X := fun i ↦ ⋃ (x : X) (_ : x ∈ B i ∧ x ≠ e i), Utip i x
  have hOo : ∀ i, IsOpen (O i) := fun i ↦
    isOpen_iUnion fun x ↦ isOpen_iUnion fun _ ↦ hUtipo i x
  have hUtip_mem_B : ∀ {i : Fin 3} {x : X}, x ∈ B i → x ≠ e i → ∀ z ∈ Utip i x,
      z ∈ B i ∧ ∀ j : Fin 3, j ≠ i → z ∉ B j := by
    intro i x hxB hxne z hzU
    obtain ⟨hcov, hei, hej⟩ := hUVtipProp i x hxB hxne
    have hVconn : IsConnected (Vtip i x ∪ {x}) :=
      (isClosed_and_isConnected_union_singleton (hVtipo i x) (hUtipo i x)
        (hUVtipDisj i x).symm (by rw [union_comm, hcov])).2
    have hzx : z ≠ x := fun h ↦ by
      have : x ∈ Utip i x ∪ Vtip i x := Or.inl (h ▸ hzU)
      rw [hcov] at this; exact this rfl
    have hnotBj : ∀ j : Fin 3, j ≠ i → z ∉ B j := by
      intro j hji hzBj
      rcases hzBj with rfl | ⟨A, C, hAo, hCo, hACdisj, hACcov, hejA, hekC⟩
      · exact Set.disjoint_left.mp (hUVtipDisj i x) hzU (hej j hji)
      · have hsub : Vtip i x ∪ {x} ⊆ A ∪ C := by
          rw [hACcov]
          rintro w (hwV | rfl) hwz
          · exact Set.disjoint_left.mp (hUVtipDisj i x) hzU (hwz ▸ hwV)
          · exact hzx hwz.symm
        have hdisj : (Vtip i x ∪ {x}) ∩ (A ∩ C) = ∅ := by
          ext w; simp only [mem_inter_iff, mem_empty_iff_false, iff_false, not_and]
          intro _ hA hC; exact Set.disjoint_left.mp hACdisj hA hC
        obtain ⟨k, hki, hkj⟩ : ∃ k : Fin 3, k ≠ i ∧ k ≠ j := by
          fin_cases i <;> fin_cases j
          all_goals first
            | exact absurd rfl hji
            | exact ⟨0, by decide, by decide⟩
            | exact ⟨1, by decide, by decide⟩
            | exact ⟨2, by decide, by decide⟩
        rcases isPreconnected_iff_subset_of_disjoint_open'.mp hVconn.2 A C hAo hCo hsub hdisj
            with hsubA | hsubC
        · exact Set.disjoint_left.mp hACdisj (hsubA (Or.inl (hej k hki))) (hekC k hkj)
        · exact Set.disjoint_left.mp hACdisj hejA (hsubC (Or.inl (hej j hji)))
    refine ⟨?_, hnotBj⟩
    obtain ⟨j, hj⟩ := hBcov z
    by_cases hji : j = i
    · exact hji ▸ hj
    · exact False.elim (hnotBj j hji hj)
  have hOsubB : ∀ i, O i ⊆ B i := fun i z hz ↦ by
    obtain ⟨x, hx, hzx⟩ := mem_iUnion₂.mp hz
    exact (hUtip_mem_B hx.1 hx.2 z hzx).1
  have hOBdisj : ∀ {i j : Fin 3}, i ≠ j → Disjoint (O i) (B j) := fun {i j} hij ↦
    Set.disjoint_left.mpr fun z hzOi hzBj ↦ by
      obtain ⟨x, hx, hzx⟩ := mem_iUnion₂.mp hzOi
      exact (hUtip_mem_B hx.1 hx.2 z hzx).2 j hij.symm hzBj
  have hUtip_chain : ∀ {i : Fin 3} {x y : X},
      x ∈ B i → x ≠ e i → y ∈ B i → y ≠ e i →
      x ∈ Utip i y → Utip i x ∪ {x} ⊆ Utip i y := by
    intro i x y hxB hxne hyB hyne hxy
    obtain ⟨hcovx, _, hejx⟩ := hUVtipProp i x hxB hxne
    obtain ⟨hcovy, _, hejy⟩ := hUVtipProp i y hyB hyne
    have hUxConn : IsConnected (Utip i x ∪ {x}) :=
      (isClosed_and_isConnected_union_singleton (hUtipo i x) (hVtipo i x) (hUVtipDisj i x) hcovx).2
    have hVyConn : IsConnected (Vtip i y ∪ {y}) :=
      (isClosed_and_isConnected_union_singleton (hVtipo i y) (hUtipo i y)
        (hUVtipDisj i y).symm (by rw [union_comm, hcovy])).2
    have hxyne : x ≠ y := fun h ↦ by
      have : y ∈ Utip i y ∪ Vtip i y := Or.inl (h ▸ hxy)
      rw [hcovy] at this; exact this rfl
    have hyVx : y ∈ Vtip i x := by
      have hsub : Vtip i y ∪ {y} ⊆ Utip i x ∪ Vtip i x := by
        rw [hcovx]
        rintro w (hwV | rfl) hwx
        · exact Set.disjoint_left.mp (hUVtipDisj i y) hxy (hwx ▸ hwV)
        · exact hxyne hwx.symm
      have hdisj : (Vtip i y ∪ {y}) ∩ (Utip i x ∩ Vtip i x) = ∅ := by
        ext w; simp only [mem_inter_iff, mem_empty_iff_false, iff_false, not_and]
        intro _ h1 h2; exact Set.disjoint_left.mp (hUVtipDisj i x) h1 h2
      obtain ⟨j, hji⟩ : ∃ j : Fin 3, j ≠ i :=
        if h : (0 : Fin 3) = i then ⟨1, by omega⟩ else ⟨0, h⟩
      rcases isPreconnected_iff_subset_of_disjoint_open'.mp hVyConn.2 (Utip i x) (Vtip i x)
          (hUtipo i x) (hVtipo i x) hsub hdisj with hsubU | hsubV
      · exact False.elim (Set.disjoint_left.mp (hUVtipDisj i x) (hsubU (Or.inl (hejy j hji)))
          (hejx j hji))
      · exact hsubV (Or.inr rfl)
    have hsub : Utip i x ∪ {x} ⊆ Utip i y ∪ Vtip i y := by
      rw [hcovy]
      rintro w (hwU | rfl) hwy
      · exact Set.disjoint_left.mp (hUVtipDisj i x) (hwy ▸ hwU) hyVx
      · exact hxyne hwy
    have hdisj : (Utip i x ∪ {x}) ∩ (Utip i y ∩ Vtip i y) = ∅ := by
      ext w; simp only [mem_inter_iff, mem_empty_iff_false, iff_false, not_and]
      intro _ h1 h2; exact Set.disjoint_left.mp (hUVtipDisj i y) h1 h2
    rcases isPreconnected_iff_subset_of_disjoint_open'.mp hUxConn.2 (Utip i y) (Vtip i y)
        (hUtipo i y) (hVtipo i y) hsub hdisj with hsubU | hsubV
    · exact hsubU
    · exact False.elim (Set.disjoint_left.mp (hUVtipDisj i y) hxy (hsubV (Or.inr rfl)))
  have hUtip_total : ∀ {i : Fin 3} {x y : X},
      x ∈ B i → x ≠ e i → y ∈ B i → y ≠ e i → x ≠ y →
      x ∈ Utip i y ∨ y ∈ Utip i x := by
    intro i x y hxB hxne hyB hyne hne
    obtain ⟨hcovx, heix, _⟩ := hUVtipProp i x hxB hxne
    obtain ⟨hcovy, heiy, _⟩ := hUVtipProp i y hyB hyne
    rcases (by rw [hcovy]; exact hne : x ∈ Utip i y ∪ Vtip i y) with hxy | hxVy
    · exact Or.inl hxy
    · right
      have hUyConn : IsConnected (Utip i y ∪ {y}) :=
        (isClosed_and_isConnected_union_singleton
          (hUtipo i y) (hVtipo i y) (hUVtipDisj i y) hcovy).2
      have hsub : Utip i y ∪ {y} ⊆ Utip i x ∪ Vtip i x := by
        rw [hcovx]
        rintro w (hwU | rfl) hwx
        · exact Set.disjoint_left.mp (hUVtipDisj i y) (hwx ▸ hwU) hxVy
        · exact hne hwx.symm
      have hdisj : (Utip i y ∪ {y}) ∩ (Utip i x ∩ Vtip i x) = ∅ := by
        ext w; simp only [mem_inter_iff, mem_empty_iff_false, iff_false, not_and]
        intro _ h1 h2; exact Set.disjoint_left.mp (hUVtipDisj i x) h1 h2
      rcases isPreconnected_iff_subset_of_disjoint_open'.mp hUyConn.2 (Utip i x) (Vtip i x)
          (hUtipo i x) (hVtipo i x) hsub hdisj with hsubU | hsubV
      · exact hsubU (Or.inr rfl)
      · exact False.elim (Set.disjoint_left.mp (hUVtipDisj i x) heix (hsubV (Or.inl heiy)))
  have hBdiffSub : ∀ i : Fin 3, (B i \ O i).Subsingleton := by
    intro i x hx y hy
    by_contra hne
    by_cases hxe : x = e i
    · subst hxe
      have hyne : y ≠ e i := Ne.symm hne
      exact hx.2 (mem_iUnion₂.mpr ⟨y, ⟨hy.1, hyne⟩, (hUVtipProp i y hy.1 hyne).2.1⟩)
    · by_cases hye : y = e i
      · subst hye
        exact hy.2 (mem_iUnion₂.mpr ⟨x, ⟨hx.1, hxe⟩, (hUVtipProp i x hx.1 hxe).2.1⟩)
      · rcases hUtip_total hx.1 hxe hy.1 hye hne with hxy | hyx
        · exact hx.2 (mem_iUnion₂.mpr ⟨y, ⟨hy.1, hye⟩, hxy⟩)
        · exact hy.2 (mem_iUnion₂.mpr ⟨x, ⟨hx.1, hxe⟩, hyx⟩)
  have hFfin : ((⋃ i : Fin 3, O i)ᶜ : Set X).Finite := by
    have hsub : (⋃ i : Fin 3, O i)ᶜ ⊆ ⋃ i : Fin 3, B i \ O i := fun x hxF ↦ by
      obtain ⟨i, hi⟩ := hBcov x
      exact mem_iUnion.mpr ⟨i, hi, fun h ↦ hxF (mem_iUnion.mpr ⟨i, h⟩)⟩
    exact (finite_iUnion fun i ↦ (hBdiffSub i).finite).subset hsub
  exact ⟨⟨B, Utip, Vtip, O, hBcov, fun _ ↦ Or.inl rfl,
    fun hUo hVo hdisj hcov hei hej ↦ Or.inr ⟨_, _, hUo, hVo, hdisj, hcov, hei, hej⟩,
    hUtipo, hVtipo, hUVtipDisj, hUVtipProp, fun _ ↦ rfl, hOo, hOsubB, hOBdisj,
    fun _ _ hij ↦ (hOBdisj hij).mono_right (hOsubB _), hUtip_chain, hUtip_total, hBdiffSub, hFfin⟩⟩

/-- Every closed interval `(Utip i y ∪ {y}) \ Utip i x` along a tip branch is connected. -/
lemma isConnected_tipInterval {X : Type} [TopologicalSpace X] [ConnectedSpace X]
    {e : Fin 3 → X} (d : ThreeTipData e) {i : Fin 3} {x y : X}
    (hxB : x ∈ d.B i) (hxne : x ≠ e i) (hyB : y ∈ d.B i) (hyne : y ≠ e i)
    (hxyU : x ∈ d.Utip i y) (hyNotU : y ∉ d.Utip i x) :
    IsConnected ((d.Utip i y ∪ {y}) \ d.Utip i x) := by
  obtain ⟨hcovx, _, _⟩ := d.hUVtipProp i x hxB hxne
  obtain ⟨hcovy, _, _⟩ := d.hUVtipProp i y hyB hyne
  let Ixy : Set X := (d.Utip i y ∪ {y}) \ d.Utip i x
  have hxNotU : x ∉ d.Utip i x := fun h ↦ by
    have : x ∈ d.Utip i x ∪ d.Vtip i x := Or.inl h
    rw [hcovx] at this; exact this rfl
  have hxIxy : x ∈ Ixy := ⟨Or.inl hxyU, hxNotU⟩
  have hyIxy : y ∈ Ixy := ⟨Or.inr rfl, hyNotU⟩
  have hIxyClosed : IsClosed Ixy := by
    have heq : Ixy = (d.Utip i y ∪ {y}) ∩ (d.Vtip i x ∪ {x}) := by
      ext z
      simp only [Ixy, Set.mem_sdiff, mem_inter_iff]
      constructor
      · rintro ⟨hz, hzNot⟩
        refine ⟨hz, ?_⟩
        by_cases hzx : z = x
        · exact Or.inr hzx
        · exact Or.inl ((by rw [hcovx]; exact hzx : z ∈ d.Utip i x ∪ d.Vtip i x).resolve_left hzNot)
      · rintro ⟨hz, hzV | rfl⟩
        · exact ⟨hz, fun hzU ↦ Set.disjoint_left.mp (d.hUVtipDisj i x) hzU hzV⟩
        · exact ⟨hz, hxNotU⟩
    rw [heq]
    exact (isClosed_and_isConnected_union_singleton (d.hUtipo i y) (d.hVtipo i y)
      (d.hUVtipDisj i y) hcovy).1.inter
      (isClosed_and_isConnected_union_singleton (d.hVtipo i x) (d.hUtipo i x)
        (d.hUVtipDisj i x).symm (by rw [union_comm, hcovx])).1
  refine ⟨⟨x, hxIxy⟩, ?_⟩
  rw [isPreconnected_iff_subset_of_disjoint_closed]
  intro C D hCc hDc hsub hdisj
  have hcase : ∀ (A₁ A₂ : Set X), IsClosed A₁ → IsClosed A₂ →
      Ixy ⊆ A₁ ∪ A₂ → Ixy ∩ (A₁ ∩ A₂) = ∅ → x ∈ A₁ → Ixy ⊆ A₁ := by
    intro A₁ A₂ hA₁c hA₂c hsubA hdisjA hxA₁
    by_cases hyA₁ : y ∈ A₁
    · have hMclosed : IsClosed (Ixy ∩ A₂) := hIxyClosed.inter hA₂c
      have hMeq : Ixy ∩ A₂ = (d.Utip i y ∩ d.Vtip i x) ∩ A₁ᶜ := by
        ext z
        constructor
        · rintro ⟨⟨hzU | hzy, hzNot⟩, hzA₂⟩
          · have hzNotA₁ : z ∉ A₁ := fun hzA₁ ↦ by
              have : z ∈ Ixy ∩ (A₁ ∩ A₂) := ⟨⟨Or.inl hzU, hzNot⟩, hzA₁, hzA₂⟩
              rw [hdisjA] at this; exact this
            have hzx : z ≠ x := fun h ↦ hzNotA₁ (h ▸ hxA₁)
            have hzVx : z ∈ d.Vtip i x :=
              (by rw [hcovx]; exact hzx : z ∈ d.Utip i x ∪ d.Vtip i x).resolve_left hzNot
            exact ⟨⟨hzU, hzVx⟩, hzNotA₁⟩
          · have : y ∈ Ixy ∩ (A₁ ∩ A₂) := ⟨hyIxy, hyA₁, hzy ▸ hzA₂⟩
            rw [hdisjA] at this; exact False.elim this
        · rintro ⟨⟨hzUy, hzVx⟩, hzNotA₁⟩
          have hzI : z ∈ Ixy := ⟨Or.inl hzUy, fun hzUx ↦
            Set.disjoint_left.mp (d.hUVtipDisj i x) hzUx hzVx⟩
          exact ⟨hzI, (hsubA hzI).resolve_left hzNotA₁⟩
      have hMopen : IsOpen (Ixy ∩ A₂) := by
        rw [hMeq]; exact ((d.hUtipo i y).inter (d.hVtipo i x)).inter hA₁c.isOpen_compl
      rcases isClopen_iff.mp ⟨hMclosed, hMopen⟩ with hempty | huniv
      · intro z hzI
        rcases hsubA hzI with hz1 | hz2
        · exact hz1
        · have : z ∈ Ixy ∩ A₂ := ⟨hzI, hz2⟩
          rw [hempty] at this; exact False.elim this
      · have : x ∈ Ixy ∩ A₂ := by rw [huniv]; trivial
        have : x ∈ Ixy ∩ (A₁ ∩ A₂) := ⟨hxIxy, hxA₁, this.2⟩
        rw [hdisjA] at this; exact False.elim this
    · have hyA₂ : y ∈ A₂ := (hsubA hyIxy).resolve_left hyA₁
      let P₁ : Set X := d.Utip i x ∪ (Ixy ∩ A₁)
      let P₂ : Set X := d.Vtip i y ∪ (Ixy ∩ A₂)
      have hP₁c : IsClosed P₁ := by
        have heq : P₁ = (d.Utip i x ∪ {x}) ∪ (Ixy ∩ A₁) := by
          ext z; simp only [P₁, mem_union, mem_singleton_iff]
          constructor
          · exact fun h ↦ h.elim (fun h ↦ Or.inl (Or.inl h)) Or.inr
          · rintro ((h | rfl) | h)
            · exact Or.inl h
            · exact Or.inr ⟨hxIxy, hxA₁⟩
            · exact Or.inr h
        rw [heq]
        exact (isClosed_and_isConnected_union_singleton (d.hUtipo i x) (d.hVtipo i x)
          (d.hUVtipDisj i x) hcovx).1.union (hIxyClosed.inter hA₁c)
      have hP₂c : IsClosed P₂ := by
        have heq : P₂ = (d.Vtip i y ∪ {y}) ∪ (Ixy ∩ A₂) := by
          ext z; simp only [P₂, mem_union, mem_singleton_iff]
          constructor
          · exact fun h ↦ h.elim (fun h ↦ Or.inl (Or.inl h)) Or.inr
          · rintro ((h | rfl) | h)
            · exact Or.inl h
            · exact Or.inr ⟨hyIxy, hyA₂⟩
            · exact Or.inr h
        rw [heq]
        exact (isClosed_and_isConnected_union_singleton (d.hVtipo i y) (d.hUtipo i y)
          (d.hUVtipDisj i y).symm (by rw [union_comm, hcovy])).1.union (hIxyClosed.inter hA₂c)
      have hPcov : P₁ ∪ P₂ = univ := by
        ext z; simp only [P₁, P₂, mem_union, mem_univ, iff_true]
        by_cases hzUx : z ∈ d.Utip i x
        · exact Or.inl (Or.inl hzUx)
        · by_cases hzVy : z ∈ d.Vtip i y
          · exact Or.inr (Or.inl hzVy)
          · have hzI : z ∈ Ixy := by
              refine ⟨?_, hzUx⟩
              by_cases hzy : z = y
              · exact Or.inr hzy
              · exact Or.inl ((by rw [hcovy]; exact hzy :
                  z ∈ d.Utip i y ∪ d.Vtip i y).resolve_right hzVy)
            rcases hsubA hzI with hz1 | hz2
            · exact Or.inl (Or.inr ⟨hzI, hz1⟩)
            · exact Or.inr (Or.inr ⟨hzI, hz2⟩)
      have hPdisj : Disjoint P₁ P₂ := by
        rw [Set.disjoint_left]
        rintro z (hzUx | ⟨hzI, hzA₁⟩) (hzVy | ⟨hzI', hzA₂⟩)
        · exact Set.disjoint_left.mp (d.hUVtipDisj i y)
            (d.hUtip_chain hxB hxne hyB hyne hxyU (Or.inl hzUx)) hzVy
        · exact hzI'.2 hzUx
        · rcases hzI.1 with hzUy | rfl
          · exact Set.disjoint_left.mp (d.hUVtipDisj i y) hzUy hzVy
          · exact hyA₁ hzA₁
        · have : z ∈ Ixy ∩ (A₁ ∩ A₂) := ⟨hzI, hzA₁, hzA₂⟩
          rw [hdisjA] at this; exact this
      have hP₁clopen : IsClopen P₁ := by
        refine ⟨hP₁c, ?_⟩
        have : P₁ᶜ = P₂ := by
          ext z; constructor
          · intro h; exact (by rw [hPcov]; trivial : z ∈ P₁ ∪ P₂).resolve_left h
          · intro h2 h1; exact Set.disjoint_left.mp hPdisj h1 h2
        rw [← isClosed_compl_iff, this]; exact hP₂c
      rcases isClopen_iff.mp hP₁clopen with hempty | huniv
      · have : x ∈ P₁ := Or.inr ⟨hxIxy, hxA₁⟩
        rw [hempty] at this; exact False.elim this
      · have : y ∈ P₁ := by rw [huniv]; trivial
        exact False.elim (Set.disjoint_left.mp hPdisj this (Or.inr ⟨hyIxy, hyA₂⟩))
  rcases hsub hxIxy with hxC | hxD
  · exact Or.inl (hcase C D hCc hDc hsub hdisj hxC)
  · exact Or.inr (hcase D C hDc hCc (by rwa [union_comm])
      (by rw [inter_comm D C]; exact hdisj) hxD)

/-- In the no-top-element case (`B i \ {e i} ⊆ O i`), every tail `closure (O i) \ Utip i x` is
connected. -/
lemma isConnected_closure_sdiff_Utip {X : Type} [TopologicalSpace X] [ConnectedSpace X]
    {e : Fin 3 → X} (d : ThreeTipData e) {i : Fin 3}
    (hAllInO : ∀ x ∈ d.B i, x ≠ e i → x ∈ d.O i)
    {x : X} (hxB : x ∈ d.B i) (hxne : x ≠ e i) :
    IsConnected (closure (d.O i) \ d.Utip i x) := by
  obtain ⟨hcovx, heix, _⟩ := d.hUVtipProp i x hxB hxne
  let Sx : Set X := d.O i \ d.Utip i x
  have hxSx : x ∈ Sx := ⟨hAllInO x hxB hxne, fun h ↦ by
    have : x ∈ d.Utip i x ∪ d.Vtip i x := Or.inl h
    rw [hcovx] at this; exact this rfl⟩
  have hSxConn : IsConnected Sx := by
    refine ⟨⟨x, hxSx⟩, ?_⟩
    have hpiece : ∀ y ∈ Sx, IsConnected ((d.Utip i y ∪ {y}) \ d.Utip i x) ∧
        x ∈ (d.Utip i y ∪ {y}) \ d.Utip i x ∧ y ∈ (d.Utip i y ∪ {y}) \ d.Utip i x ∧
        (d.Utip i y ∪ {y}) \ d.Utip i x ⊆ Sx := by
      intro y ⟨hyO, hyNotU⟩
      have hyB : y ∈ d.B i := d.hOsubB i hyO
      by_cases hyx : y = x
      · subst hyx
        have heq : (d.Utip i y ∪ {y}) \ d.Utip i y = {y} := by
          ext z
          simp only [Set.mem_sdiff, mem_union, mem_singleton_iff]
          exact ⟨fun ⟨h1, h2⟩ ↦ h1.resolve_left h2, fun h ↦ ⟨Or.inr h, h ▸ hyNotU⟩⟩
        rw [heq]
        exact ⟨isConnected_singleton, rfl, rfl, singleton_subset_iff.mpr hxSx⟩
      · have hyne : y ≠ e i := fun h ↦ hyNotU (h ▸ heix)
        have hxyU : x ∈ d.Utip i y := by
          rcases d.hUtip_total hxB hxne hyB hyne (Ne.symm hyx) with h | h
          · exact h
          · exact False.elim (hyNotU h)
        refine ⟨isConnected_tipInterval d hxB hxne hyB hyne hxyU hyNotU,
          ⟨Or.inl hxyU, hxSx.2⟩, ⟨Or.inr rfl, hyNotU⟩, ?_⟩
        rintro z ⟨hzU | rfl, hzNot⟩
        · exact ⟨by rw [d.hOeq i]; exact mem_iUnion₂.mpr ⟨y, ⟨hyB, hyne⟩, hzU⟩, hzNot⟩
        · exact ⟨hyO, hzNot⟩
    have hUnion : Sx = ⋃₀ ((fun y ↦ (d.Utip i y ∪ {y}) \ d.Utip i x) '' Sx) := by
      rw [sUnion_image]
      ext z
      exact ⟨fun hz ↦ mem_iUnion₂.mpr ⟨z, hz, (hpiece z hz).2.2.1⟩,
        fun hz ↦ by obtain ⟨y, hy, hzy⟩ := mem_iUnion₂.mp hz; exact (hpiece y hy).2.2.2 hzy⟩
    rw [hUnion]
    exact isPreconnected_sUnion x _
      (by rintro _ ⟨y, hy, rfl⟩; exact (hpiece y hy).2.1)
      (by rintro _ ⟨y, hy, rfl⟩; exact (hpiece y hy).1.2)
  have hTeq : closure Sx = closure (d.O i) \ d.Utip i x := by
    apply Subset.antisymm
    · refine subset_sdiff.mpr ⟨closure_mono sdiff_subset, ?_⟩
      rw [Set.disjoint_left]
      intro z hzcl hzU
      obtain ⟨w, hwU, hwSx⟩ := mem_closure_iff.mp hzcl (d.Utip i x) (d.hUtipo i x) hzU
      exact hwSx.2 hwU
    · rintro z ⟨hzcl, hzNotU⟩
      by_cases hzx : z = x
      · exact subset_closure (hzx ▸ hxSx)
      · have hzVx : z ∈ d.Vtip i x :=
          (by rw [hcovx]; exact hzx : z ∈ d.Utip i x ∪ d.Vtip i x).resolve_left hzNotU
        rw [mem_closure_iff]
        intro G hGo hzG
        obtain ⟨w, hwG, hwO⟩ :=
          mem_closure_iff.mp hzcl (G ∩ d.Vtip i x) (hGo.inter (d.hVtipo i x)) ⟨hzG, hzVx⟩
        exact ⟨w, hwG.1, hwO, fun hwU ↦ Set.disjoint_left.mp (d.hUVtipDisj i x) hwU hwG.2⟩
  rw [← hTeq]
  exact hSxConn.closure

/-- Whenever `d.O i` is nonempty, its frontier `closure (d.O i) \ d.O i` is a singleton `{w}` with
`w ∈ d.B i \ d.O i` and `w ≠ e j` for all `j`. -/
lemma threeTipData_frontier_single {X : Type} [TopologicalSpace X]
    [CompactSpace X] [ConnectedSpace X] [T2Space X]
    {e : Fin 3 → X} (heInj : Injective e)
    (heNC : ∀ i : Fin 3, IsConnected ({e i}ᶜ : Set X))
    (d : ThreeTipData e) {i : Fin 3} (hOne : (d.O i).Nonempty) :
    ∃ w : X, closure (d.O i) \ d.O i = {w} ∧ w ∈ d.B i \ d.O i ∧ ∀ j : Fin 3, w ≠ e j := by
  have _ : Nontrivial X := ⟨⟨e 0, e 1, heInj.ne (by decide)⟩⟩
  let F : Set X := (⋃ j : Fin 3, d.O j)ᶜ
  have hFrSubF : closure (d.O i) \ d.O i ⊆ F := by
    intro z ⟨hzcl, hznot⟩ hmem
    obtain ⟨j, hzj⟩ := mem_iUnion.mp hmem
    by_cases hji : j = i
    · exact hznot (hji ▸ hzj)
    · obtain ⟨u, huOj, huOi⟩ := mem_closure_iff.mp hzcl (d.O j) (d.hOo j) hzj
      exact Set.disjoint_left.mp (d.hOOdisj (Ne.symm hji)) huOi huOj
  have hFrNe : (closure (d.O i) \ d.O i).Nonempty := by
    by_contra hempty
    have heqE : closure (d.O i) \ d.O i = ∅ :=
      Set.eq_empty_iff_forall_notMem.mpr fun z hz ↦ hempty ⟨z, hz⟩
    have hOcl : IsClosed (d.O i) := by
      rw [← closure_subset_iff_isClosed]
      intro z hz
      by_contra hznot
      have : z ∈ closure (d.O i) \ d.O i := ⟨hz, hznot⟩
      rw [heqE] at this; exact this
    rcases isClopen_iff.mp ⟨hOcl, d.hOo i⟩ with hOe | hOu
    · obtain ⟨u, hu⟩ := hOne; rw [hOe] at hu; exact hu
    · obtain ⟨j, hji⟩ : ∃ j : Fin 3, j ≠ i :=
        if h : (0 : Fin 3) = i then ⟨1, by omega⟩ else ⟨0, h⟩
      have hejO : e j ∈ d.O i := by rw [hOu]; trivial
      exact Set.disjoint_left.mp (d.hOBdisj hji.symm) hejO (d.heiB j)
  have hFrSub : (closure (d.O i) \ d.O i).Subsingleton := by
    by_cases hhasTop : ∃ v ∈ d.B i \ d.O i, v ≠ e i
    · obtain ⟨v, ⟨hvB, hvNotO⟩, hvne⟩ := hhasTop
      have hOeq : d.O i = d.Utip i v := by
        rw [d.hOeq i]; ext z
        constructor
        · intro hz
          obtain ⟨x, ⟨hxB, hxne⟩, hzx⟩ := mem_iUnion₂.mp hz
          by_cases hxv : x = v
          · exact hxv ▸ hzx
          · rcases d.hUtip_total hxB hxne hvB hvne hxv with hxvU | hvxU
            · exact d.hUtip_chain hxB hxne hvB hvne hxvU (Or.inl hzx)
            · exact False.elim (hvNotO
                (by rw [d.hOeq i]; exact mem_iUnion₂.mpr ⟨x, ⟨hxB, hxne⟩, hvxU⟩))
        · intro hz; exact mem_iUnion₂.mpr ⟨v, ⟨hvB, hvne⟩, hz⟩
      obtain ⟨hcovv, _, _⟩ := d.hUVtipProp i v hvB hvne
      have hclSub : closure (d.O i) ⊆ d.Utip i v ∪ {v} := by
        rw [hOeq]
        exact closure_minimal subset_union_left
          (isClosed_and_isConnected_union_singleton (d.hUtipo i v) (d.hVtipo i v)
            (d.hUVtipDisj i v) hcovv).1
      intro w₁ hw₁ w₂ hw₂
      exact ((hclSub hw₁.1).resolve_left (hOeq ▸ hw₁.2)).trans
        ((hclSub hw₂.1).resolve_left (hOeq ▸ hw₂.2)).symm
    · push Not at hhasTop
      have hAllInO : ∀ x ∈ d.B i, x ≠ e i → x ∈ d.O i := fun x hxB hxne ↦ by
        by_contra hxNot; exact hxne (hhasTop x ⟨hxB, hxNot⟩)
      intro w₁ hw₁ w₂ hw₂
      by_contra hne
      have hFrFin : (closure (d.O i) \ d.O i).Finite := d.hFfin.subset hFrSubF
      let R₂ : Set X := (closure (d.O i) \ d.O i) \ {w₁}
      obtain ⟨G₁, G₂, hG₁o, hG₂o, hw₁G₁, hR₂G₂, hGdisj⟩ :=
        normal_separation isClosed_singleton (hFrFin.sdiff).isClosed
          (Set.disjoint_left.mpr fun _ h1 h2 ↦ h2.2 h1)
      let T : {x : X // x ∈ d.B i ∧ x ≠ e i} → Set X := fun x ↦ closure (d.O i) \ d.Utip i x.val
      have hTclosed : ∀ x, IsClosed (T x) := fun x ↦ isClosed_closure.sdiff (d.hUtipo i x.val)
      have : Nonempty {x : X // x ∈ d.B i ∧ x ≠ e i} := by
        obtain ⟨u, hu⟩ := hOne
        rw [d.hOeq i] at hu
        obtain ⟨x, hx, _⟩ := mem_iUnion₂.mp hu
        exact ⟨⟨x, hx⟩⟩
      have hTdir : Directed (· ⊇ ·) (fun x ↦ T x ∩ (G₁ ∪ G₂)ᶜ) := by
        intro a b
        by_cases hab : a.val = b.val
        · exact ⟨b, by simp [T, hab], subset_rfl⟩
        · rcases d.hUtip_total a.property.1 a.property.2 b.property.1 b.property.2 hab
              with hlt | hgt
          · exact ⟨b, inter_subset_inter_left _ (sdiff_subset_sdiff_right
              (subset_union_left.trans
                (d.hUtip_chain a.property.1 a.property.2 b.property.1 b.property.2 hlt))),
              subset_rfl⟩
          · exact ⟨a, subset_rfl, inter_subset_inter_left _ (sdiff_subset_sdiff_right
              (subset_union_left.trans
                (d.hUtip_chain b.property.1 b.property.2 a.property.1 a.property.2 hgt)))⟩
      have hTne : ∀ x₀, (T x₀ ∩ (G₁ ∪ G₂)ᶜ).Nonempty := fun x₀ ↦ by
        by_contra hempty
        have heqE : T x₀ ∩ (G₁ ∪ G₂)ᶜ = ∅ :=
          Set.eq_empty_iff_forall_notMem.mpr fun z hz ↦ hempty ⟨z, hz⟩
        have hsubG : T x₀ ⊆ G₁ ∪ G₂ := fun z hz ↦ by
          by_contra hzG; have : z ∈ T x₀ ∩ (G₁ ∪ G₂)ᶜ := ⟨hz, hzG⟩; rw [heqE] at this; exact this
        have hdisjT : T x₀ ∩ (G₁ ∩ G₂) = ∅ := by
          ext z; simp only [mem_inter_iff, mem_empty_iff_false, iff_false, not_and]
          intro _ h1 h2; exact Set.disjoint_left.mp hGdisj h1 h2
        have hw₁T : w₁ ∈ T x₀ := ⟨hw₁.1, fun h ↦ hw₁.2
          (by rw [d.hOeq i]; exact mem_iUnion₂.mpr ⟨x₀.val, x₀.property, h⟩)⟩
        have hw₂T : w₂ ∈ T x₀ := ⟨hw₂.1, fun h ↦ hw₂.2
          (by rw [d.hOeq i]; exact mem_iUnion₂.mpr ⟨x₀.val, x₀.property, h⟩)⟩
        rcases isPreconnected_iff_subset_of_disjoint_open'.mp
            (isConnected_closure_sdiff_Utip d hAllInO x₀.property.1 x₀.property.2).2
            G₁ G₂ hG₁o hG₂o hsubG hdisjT with hsub1 | hsub2
        · exact Set.disjoint_left.mp hGdisj (hsub1 hw₂T) (hR₂G₂ ⟨hw₂, Ne.symm hne⟩)
        · exact Set.disjoint_left.mp hGdisj (hw₁G₁ rfl) (hsub2 hw₁T)
      obtain ⟨z, hz⟩ := IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed
        (fun x ↦ T x ∩ (G₁ ∪ G₂)ᶜ) hTdir hTne
        (fun x ↦ ((hTclosed x).inter (hG₁o.union hG₂o).isClosed_compl).isCompact)
        (fun x ↦ (hTclosed x).inter (hG₁o.union hG₂o).isClosed_compl)
      obtain ⟨x₀⟩ := ‹Nonempty {x : X // x ∈ d.B i ∧ x ≠ e i}›
      have hzFr : z ∈ closure (d.O i) \ d.O i := by
        refine ⟨(mem_iInter.mp hz x₀).1.1, fun hzO ↦ ?_⟩
        rw [d.hOeq i] at hzO
        obtain ⟨x, hx, hzx⟩ := mem_iUnion₂.mp hzO
        exact (mem_iInter.mp hz ⟨x, hx⟩).1.2 hzx
      by_cases hzw : z = w₁
      · exact (mem_iInter.mp hz x₀).2 (Or.inl (hzw ▸ hw₁G₁ rfl))
      · exact (mem_iInter.mp hz x₀).2 (Or.inr (hR₂G₂ ⟨hzFr, hzw⟩))
  obtain ⟨w, hw⟩ := hFrNe
  have hFrEq : closure (d.O i) \ d.O i = {w} := by
    ext z; exact ⟨fun hz ↦ hFrSub hz hw, fun hz ↦ hz ▸ hw⟩
  have hcovW : d.O i ∪ (closure (d.O i))ᶜ = ({w}ᶜ : Set X) := by
    ext z; simp only [mem_union, mem_compl_iff, mem_singleton_iff]
    constructor
    · rintro (hzO | hznot) rfl
      · exact hw.2 hzO
      · exact hznot hw.1
    · intro hzne
      by_cases hzcl : z ∈ closure (d.O i)
      · by_contra hnot
        have : z ∈ closure (d.O i) \ d.O i := ⟨hzcl, fun h ↦ hnot (Or.inl h)⟩
        rw [hFrEq] at this; exact hzne this
      · exact Or.inr hzcl
  have hdisjW : Disjoint (d.O i) (closure (d.O i))ᶜ :=
    Set.disjoint_left.mpr fun _ h1 h2 ↦ h2 (subset_closure h1)
  have hwNotEj : ∀ j : Fin 3, w ≠ e j := by
    intro j hwe
    obtain ⟨k, hki, hkj⟩ : ∃ k : Fin 3, k ≠ i ∧ k ≠ j := by
      fin_cases i <;> fin_cases j
      all_goals first
        | exact ⟨0, by decide, by decide⟩
        | exact ⟨1, by decide, by decide⟩
        | exact ⟨2, by decide, by decide⟩
    have hekNotCl : e k ∈ (closure (d.O i))ᶜ := fun hcl ↦ by
      have hnotO : e k ∉ d.O i := fun h ↦ Set.disjoint_left.mp (d.hOBdisj hki.symm) h (d.heiB k)
      have : e k ∈ closure (d.O i) \ d.O i := ⟨hcl, hnotO⟩
      rw [hFrEq, hwe] at this; exact hkj (heInj this)
    exact (not_isConnected_compl_singleton_iff (e j)).mpr
      ⟨d.O i, (closure (d.O i))ᶜ, d.hOo i, isClosed_closure.isOpen_compl, hOne,
        ⟨e k, hekNotCl⟩, hdisjW, hwe ▸ hcovW⟩ (heNC j)
  have hwBi : w ∈ d.B i := d.hB_of_sep (d.hOo i) isClosed_closure.isOpen_compl hdisjW hcovW
    (by
      obtain ⟨u, hu⟩ := hOne
      rw [d.hOeq i] at hu ⊢
      obtain ⟨x, ⟨hxB, hxne⟩, _⟩ := mem_iUnion₂.mp hu
      exact mem_iUnion₂.mpr ⟨x, ⟨hxB, hxne⟩, (d.hUVtipProp i x hxB hxne).2.1⟩)
    (fun j hji hcl ↦ by
      have hnotO : e j ∉ d.O i := fun h ↦ Set.disjoint_left.mp (d.hOBdisj hji.symm) h (d.heiB j)
      have : e j ∈ closure (d.O i) \ d.O i := ⟨hcl, hnotO⟩
      rw [hFrEq] at this; exact hwNotEj j this.symm)
  exact ⟨w, hFrEq, ⟨hwBi, hw.2⟩, hwNotEj⟩

/-- All three open branch interiors `d.O 0, d.O 1, d.O 2` are nonempty and share a unique common
frontier point `v` with `d.B i = closure (d.O i) = d.O i ∪ {v}`. -/
lemma threeTipData_common_center {X : Type} [TopologicalSpace X]
    [CompactSpace X] [ConnectedSpace X] [T2Space X]
    {e : Fin 3 → X} (heInj : Injective e)
    (heNC : ∀ i : Fin 3, IsConnected ({e i}ᶜ : Set X))
    (d : ThreeTipData e) :
    ∃ v : X, (∀ i : Fin 3, closure (d.O i) = d.O i ∪ {v}) ∧
      (∀ i : Fin 3, d.B i = closure (d.O i)) ∧
      (∀ i : Fin 3, v ∈ d.B i \ d.O i) ∧ (∀ j : Fin 3, v ≠ e j) := by
  have hOne : ∀ i : Fin 3, (d.O i).Nonempty := by
    intro i
    by_contra hOe
    have hOempty : d.O i = ∅ := Set.eq_empty_iff_forall_notMem.mpr fun z hz ↦ hOe ⟨z, hz⟩
    have hnotCl : ∀ j : Fin 3, e i ∉ closure (d.O j) := by
      intro j hjcl
      by_cases hje : (d.O j).Nonempty
      · obtain ⟨w, hwFr, _, hwNotE⟩ := threeTipData_frontier_single heInj heNC d hje
        by_cases heiOj : e i ∈ d.O j
        · by_cases hji : j = i
          · rw [hji, hOempty] at heiOj; exact heiOj
          · exact Set.disjoint_left.mp (d.hOBdisj hji) heiOj (d.heiB i)
        · have : e i ∈ closure (d.O j) \ d.O j := ⟨hjcl, heiOj⟩
          rw [hwFr] at this; exact hwNotE i this.symm
      · have hjeE : d.O j = ∅ := Set.eq_empty_iff_forall_notMem.mpr fun z hz ↦ hje ⟨z, hz⟩
        rw [hjeE, closure_empty] at hjcl; exact hjcl
    let F : Set X := (⋃ j : Fin 3, d.O j)ᶜ
    let Uopen : Set X := (⋃ j : Fin 3, closure (d.O j))ᶜ ∩ (F \ {e i})ᶜ
    have hUo : IsOpen Uopen :=
      (isClosed_iUnion_of_finite fun _ ↦ isClosed_closure).isOpen_compl.inter
        (d.hFfin.sdiff).isClosed.isOpen_compl
    have heiU : e i ∈ Uopen := ⟨fun hmem ↦ by
      obtain ⟨j, hj⟩ := mem_iUnion.mp hmem; exact hnotCl j hj, fun h ↦ h.2 rfl⟩
    have hUeq : Uopen = {e i} := by
      ext z; refine ⟨fun hz ↦ ?_, fun h ↦ h ▸ heiU⟩
      by_contra hzne
      have hzF : z ∈ F := fun hmem ↦ by
        obtain ⟨j, hzj⟩ := mem_iUnion.mp hmem
        exact hz.1 (mem_iUnion.mpr ⟨j, subset_closure hzj⟩)
      exact hz.2 ⟨hzF, hzne⟩
    rcases isClopen_iff.mp ⟨isClosed_singleton, hUeq ▸ hUo⟩ with hempty | huniv
    · have : e i ∈ (∅ : Set X) := hempty ▸ rfl; exact this
    · obtain ⟨j, hji⟩ : ∃ j : Fin 3, j ≠ i :=
        if h : (0 : Fin 3) = i then ⟨1, by omega⟩ else ⟨0, h⟩
      have : e j ∈ ({e i} : Set X) := by rw [huniv]; trivial
      exact hji (heInj this)
  choose w hwFr hwBi hwNotE using fun i : Fin 3 ↦
    threeTipData_frontier_single heInj heNC d (hOne i)
  have hclEq : ∀ i : Fin 3, closure (d.O i) = d.O i ∪ {w i} := fun i ↦ by
    ext z
    constructor
    · intro hz
      by_cases hzO : z ∈ d.O i
      · exact Or.inl hzO
      · have : z ∈ closure (d.O i) \ d.O i := ⟨hz, hzO⟩
        rw [hwFr i] at this; exact Or.inr this
    · rintro (hzO | rfl)
      · exact subset_closure hzO
      · have : w i ∈ closure (d.O i) \ d.O i := by rw [hwFr i]; rfl
        exact this.1
  have hBeqCl : ∀ i : Fin 3, d.B i = closure (d.O i) := fun i ↦ by
    rw [hclEq i]; ext z
    constructor
    · intro hzB
      by_cases hzO : z ∈ d.O i
      · exact Or.inl hzO
      · exact Or.inr (d.hBdiffSub i ⟨hzB, hzO⟩ (hwBi i))
    · rintro (hzO | rfl)
      · exact d.hOsubB i hzO
      · exact (hwBi i).1
  have hclDisjOfNe : ∀ {i j : Fin 3}, i ≠ j → w i ≠ w j →
      Disjoint (closure (d.O i)) (closure (d.O j)) := by
    intro i j hij hne
    rw [hclEq i, hclEq j, Set.disjoint_left]
    rintro z (hzO | rfl) (hzO' | hzw)
    · exact Set.disjoint_left.mp (d.hOOdisj hij) hzO hzO'
    · exact Set.disjoint_left.mp (d.hOBdisj hij) hzO (hzw ▸ (hwBi j).1)
    · exact Set.disjoint_left.mp (d.hOBdisj hij.symm) hzO' (hwBi i).1
    · exact hne hzw
  have hstepEq : ∀ i j k : Fin 3, i ≠ j → i ≠ k → j ≠ k → w i = w j ∨ w i = w k := by
    intro i j k hij hik hjk
    by_contra hnot
    rcases not_or.mp hnot with ⟨hne1, hne2⟩
    have hdisj : Disjoint (closure (d.O i)) (closure (d.O j) ∪ closure (d.O k)) :=
      disjoint_union_right.mpr ⟨hclDisjOfNe hij hne1, hclDisjOfNe hik hne2⟩
    have hcov3 : closure (d.O i) ∪ (closure (d.O j) ∪ closure (d.O k)) = univ := by
      ext z; simp only [mem_union, mem_univ, iff_true]
      obtain ⟨r, hr⟩ := d.hBcov z
      rw [hBeqCl r] at hr
      have h1 : i.val ≠ j.val := Fin.val_ne_of_ne hij
      have h2 : i.val ≠ k.val := Fin.val_ne_of_ne hik
      have h3 : j.val ≠ k.val := Fin.val_ne_of_ne hjk
      have hv : r.val = i.val ∨ r.val = j.val ∨ r.val = k.val := by omega
      rcases hv with h | h | h
      · exact Or.inl (Fin.ext h ▸ hr)
      · exact Or.inr (Or.inl (Fin.ext h ▸ hr))
      · exact Or.inr (Or.inr (Fin.ext h ▸ hr))
    have hclopen : IsClopen (closure (d.O i)) := by
      refine ⟨isClosed_closure, ?_⟩
      have : (closure (d.O i))ᶜ = closure (d.O j) ∪ closure (d.O k) := by
        ext z; constructor
        · intro h; exact (by rw [hcov3]; trivial : z ∈ closure (d.O i) ∪ _).resolve_left h
        · intro h2 h1; exact Set.disjoint_left.mp hdisj h1 h2
      rw [← isClosed_compl_iff, this]; exact isClosed_closure.union isClosed_closure
    rcases isClopen_iff.mp hclopen with hempty | huniv
    · obtain ⟨u, hu⟩ := hOne i; have : u ∈ (∅ : Set X) := hempty ▸ subset_closure hu; exact this
    · obtain ⟨u, hu⟩ := hOne j; have : u ∈ closure (d.O i) := by rw [huniv]; trivial
      exact Set.disjoint_left.mp hdisj this (Or.inl (subset_closure hu))
  have h0 := hstepEq 0 1 2 (by decide) (by decide) (by decide)
  have h1 := hstepEq 1 0 2 (by decide) (by decide) (by decide)
  have h2 := hstepEq 2 0 1 (by decide) (by decide) (by decide)
  have h01 : w 0 = w 1 := h0.elim id fun h ↦ h1.elim Eq.symm (fun h' ↦ h.trans h'.symm)
  have h02 : w 0 = w 2 := h0.elim (fun h ↦ h2.elim Eq.symm (fun h'' ↦ h.trans h''.symm)) id
  have hwEq : ∀ i : Fin 3, w i = w 0 := fun i ↦
    match i with | 0 => rfl | 1 => h01.symm | 2 => h02.symm
  exact ⟨w 0, fun i ↦ hwEq i ▸ hclEq i, hBeqCl, fun i ↦ hwEq i ▸ hwBi i, hwNotE 0⟩

/-- If `X` is a compact connected metrizable space with exactly 3 non-cut points `e 0, e 1, e 2`,
then `X` embeds into `SimpleTriod`. -/
lemma embeds_into_triod_of_three_nonCutPoints {X : Type} [TopologicalSpace X]
    [CompactSpace X] [ConnectedSpace X] [TopologicalSpace.MetrizableSpace X]
    (e : Fin 3 → X) (heInj : Injective e)
    (heNC : ∀ i : Fin 3, IsConnected ({e i}ᶜ : Set X))
    (honly : ∀ x : X, IsConnected ({x}ᶜ : Set X) → ∃ i : Fin 3, x = e i) :
    ∃ emb : X → ↥SimpleTriod, Topology.IsEmbedding emb := by
  have _ : T2Space X := inferInstance
  obtain ⟨d⟩ := exists_threeTipData e heInj heNC honly
  obtain ⟨v, hclEq, hBeqCl, hvBi, hvNotE⟩ := threeTipData_common_center heInj heNC d
  have hKarc : ∀ i : Fin 3, ∃ φ : ↥(closure (d.O i)) ≃ₜ unitInterval,
      φ ⟨v, by rw [hclEq i]; exact Or.inr rfl⟩ = 0 := by
    intro i
    have hvMem : v ∈ closure (d.O i) := by rw [hclEq i]; exact Or.inr rfl
    have heiMem : e i ∈ closure (d.O i) := by rw [← hBeqCl i]; exact d.heiB i
    have hvei : v ≠ e i := hvNotE i
    have _ : CompactSpace ↥(closure (d.O i)) :=
      isCompact_iff_compactSpace.mp isClosed_closure.isCompact
    have _ : ConnectedSpace ↥(closure (d.O i)) := by
      rw [← isConnected_iff_connectedSpace]
      have hOeqV : d.O i = d.Utip i v := by
        rw [d.hOeq i]; ext z
        constructor
        · intro hz
          obtain ⟨x, ⟨hxB, hxne⟩, hzx⟩ := mem_iUnion₂.mp hz
          by_cases hxv : x = v
          · exact hxv ▸ hzx
          · rcases d.hUtip_total hxB hxne (hvBi i).1 hvei hxv with hxvU | hvxU
            · exact d.hUtip_chain hxB hxne (hvBi i).1 hvei hxvU (Or.inl hzx)
            · exact False.elim ((hvBi i).2
                (by rw [d.hOeq i]; exact mem_iUnion₂.mpr ⟨x, ⟨hxB, hxne⟩, hvxU⟩))
        · intro hz; exact mem_iUnion₂.mpr ⟨v, ⟨(hvBi i).1, hvei⟩, hz⟩
      rw [hclEq i, hOeqV]
      exact (isClosed_and_isConnected_union_singleton (d.hUtipo i v) (d.hVtipo i v)
        (d.hUVtipDisj i v) (d.hUVtipProp i v (hvBi i).1 hvei).1).2
    have hKsep : ∀ x : ↥(closure (d.O i)), x ≠ ⟨v, hvMem⟩ → x ≠ ⟨e i, heiMem⟩ →
        ∃ U V : Set ↥(closure (d.O i)), IsOpen U ∧ IsOpen V ∧ Disjoint U V ∧ U ∪ V = {x}ᶜ ∧
          ⟨v, hvMem⟩ ∈ U ∧ ⟨e i, heiMem⟩ ∈ V := by
      intro x hxv hxe
      have hxB : x.val ∈ d.B i := by rw [hBeqCl i]; exact x.property
      have hxne : x.val ≠ e i := fun h ↦ hxe (Subtype.ext h)
      have hxnv : x.val ≠ v := fun h ↦ hxv (Subtype.ext h)
      obtain ⟨hcovx, heix, _⟩ := d.hUVtipProp i x.val hxB hxne
      have hvVx : v ∈ d.Vtip i x.val := by
        have hvIn : v ∈ d.Utip i x.val ∪ d.Vtip i x.val := by rw [hcovx]; exact hxnv.symm
        exact hvIn.resolve_left fun hvUx ↦ (hvBi i).2
          (by rw [d.hOeq i]; exact mem_iUnion₂.mpr ⟨x.val, ⟨hxB, hxne⟩, hvUx⟩)
      refine ⟨Subtype.val ⁻¹' d.Vtip i x.val, Subtype.val ⁻¹' d.Utip i x.val,
        (d.hVtipo i x.val).preimage continuous_subtypeVal,
        (d.hUtipo i x.val).preimage continuous_subtypeVal,
        (d.hUVtipDisj i x.val).symm.preimage Subtype.val, ?_, hvVx, heix⟩
      ext z; simp only [mem_union, mem_preimage, mem_compl_iff, mem_singleton_iff]
      have hz := congrArg (fun S : Set X ↦ z.val ∈ S) hcovx
      simp only [mem_union, mem_compl_iff, mem_singleton_iff] at hz
      rw [or_comm, hz]
      exact ⟨fun h h' ↦ h (congrArg Subtype.val h'), fun h h' ↦ h (Subtype.ext h')⟩
    obtain ⟨φ, hφ0, _⟩ := exists_homeomorph_unitInterval_of_two_endpoints
      (a := ⟨v, hvMem⟩) (b := ⟨e i, heiMem⟩) (fun h ↦ hvei (congrArg Subtype.val h)) hKsep
    exact ⟨φ, hφ0⟩
  choose φ hφ0 using hKarc
  classical
  let emb : X → ↥SimpleTriod := fun x ↦
    if h0 : x ∈ closure (d.O 0) then triodBranchMap 0 (φ 0 ⟨x, h0⟩)
    else if h1 : x ∈ closure (d.O 1) then triodBranchMap 1 (φ 1 ⟨x, h1⟩)
    else triodBranchMap 2 (φ 2 ⟨x, by
      obtain ⟨i, hi⟩ := d.hBcov x; rw [hBeqCl i] at hi
      fin_cases i
      · exact absurd hi h0
      · exact absurd hi h1
      · exact hi⟩)
  have hemb_eq : ∀ (i : Fin 3) (x : X) (hx : x ∈ closure (d.O i)),
      emb x = triodBranchMap i (φ i ⟨x, hx⟩) := by
    intro i x hx
    have hclInter : ∀ {a b : Fin 3}, a ≠ b →
        x ∈ closure (d.O a) → x ∈ closure (d.O b) → x = v := by
      intro a b hab ha hb
      rw [hclEq a] at ha; rw [hclEq b] at hb
      rcases ha with haO | rfl
      · rcases hb with hbO | rfl
        · exact False.elim (Set.disjoint_left.mp (d.hOOdisj hab) haO hbO)
        · exact False.elim ((hvBi a).2 haO)
      · rfl
    match i, hx with
    | 0, hx => simp only [emb, hx, ↓reduceDIte]
    | 1, hx =>
      by_cases h0 : x ∈ closure (d.O 0)
      · have hxv : x = v := hclInter (by decide) h0 hx
        subst hxv; simp only [emb, h0, ↓reduceDIte, hφ0 0, hφ0 1, triodBranchMap_zero]
      · simp only [emb, h0, hx, ↓reduceDIte]
    | 2, hx =>
      by_cases h0 : x ∈ closure (d.O 0)
      · have hxv : x = v := hclInter (by decide) h0 hx
        subst hxv; simp only [emb, h0, ↓reduceDIte, hφ0 0, hφ0 2, triodBranchMap_zero]
      · by_cases h1 : x ∈ closure (d.O 1)
        · have hxv : x = v := hclInter (by decide) h1 hx
          subst hxv; simp only [emb, h0, h1, ↓reduceDIte, hφ0 1, hφ0 2, triodBranchMap_zero]
        · simp only [emb, h0, h1, ↓reduceDIte]
  have hembCont : Continuous emb := by
    rw [continuous_iff_isClosed]; intro S hSc
    have hdecomp : emb ⁻¹' S = ⋃ i : Fin 3, (Subtype.val '' ((fun y : ↥(closure (d.O i)) ↦
        triodBranchMap i (φ i y)) ⁻¹' S)) := by
      ext x; simp only [mem_preimage, mem_iUnion, mem_image]
      constructor
      · intro hxS
        obtain ⟨i, hi⟩ := d.hBcov x; rw [hBeqCl i] at hi
        refine ⟨i, ⟨x, hi⟩, ?_, rfl⟩; rw [← hemb_eq i x hi]; exact hxS
      · rintro ⟨i, ⟨y, hy⟩, hyS, rfl⟩; rw [hemb_eq i y hy]; exact hyS
    rw [hdecomp]
    refine isClosed_iUnion_of_finite fun i ↦ ?_
    exact isClosed_closure.isClosedEmbedding_subtypeVal.isClosedMap _
      (hSc.preimage ((continuous_triodBranchMap i).comp (φ i).continuous))
  have hembInj : Injective emb := by
    intro x y hxy
    obtain ⟨i, hi⟩ := d.hBcov x; rw [hBeqCl i] at hi
    obtain ⟨j, hj⟩ := d.hBcov y; rw [hBeqCl j] at hj
    rw [hemb_eq i x hi, hemb_eq j y hj] at hxy
    rcases triodBranchMap_inj hxy with ⟨rfl, hφeq⟩ | ⟨h0x, h0y⟩
    · exact congrArg Subtype.val ((φ i).injective hφeq)
    · exact (congrArg Subtype.val ((φ i).injective (h0x.trans (hφ0 i).symm))).trans
        (congrArg Subtype.val ((φ j).injective (h0y.trans (hφ0 j).symm))).symm
  exact ⟨emb, (hembCont.isClosedEmbedding hembInj).isEmbedding⟩

/-- **TBE-OP-4487** is true: every compact connected metrizable space that is 4-point cleavable
over `SimpleTriod` embeds into `SimpleTriod`. -/
theorem proved : QagtPartQ1.ArhangelskiiThompsonFourPointCleavableOverTriodEmbeds := by
  intro X _ _ _ _ hcleave
  by_cases hnt : Nontrivial X
  · obtain ⟨e₀, e₁, h01, hnc0, hnc1⟩ := exists_two_nonCutPoints (X := X)
    by_cases hthird : ∃ e₂ : X, e₂ ≠ e₀ ∧ e₂ ≠ e₁ ∧ IsConnected ({e₂}ᶜ : Set X)
    · obtain ⟨e₂, h20, h21, hnc2⟩ := hthird
      let e : Fin 3 → X := ![e₀, e₁, e₂]
      have heInj : Injective e := fun i j hij ↦
        match i, j, hij with
        | 0, 0, _ => rfl
        | 0, 1, h => absurd h h01
        | 0, 2, h => absurd h h20.symm
        | 1, 0, h => absurd h h01.symm
        | 1, 1, _ => rfl
        | 1, 2, h => absurd h h21.symm
        | 2, 0, h => absurd h h20
        | 2, 1, h => absurd h h21
        | 2, 2, _ => rfl
      have heNC : ∀ i : Fin 3, IsConnected ({e i}ᶜ : Set X) := by
        intro i; fin_cases i
        · exact hnc0
        · exact hnc1
        · exact hnc2
      have honly : ∀ x : X, IsConnected ({x}ᶜ : Set X) → ∃ i : Fin 3, x = e i := by
        intro x hxNC
        by_contra hno
        push Not at hno
        let x4 : Fin 4 → X := ![e₀, e₁, e₂, x]
        have hx4Inj : Injective x4 := fun i j hij ↦
          match i, j, hij with
          | 0, 0, _ => rfl
          | 0, 1, h => absurd h h01
          | 0, 2, h => absurd h h20.symm
          | 0, 3, h => absurd h.symm (hno 0)
          | 1, 0, h => absurd h h01.symm
          | 1, 1, _ => rfl
          | 1, 2, h => absurd h h21.symm
          | 1, 3, h => absurd h.symm (hno 1)
          | 2, 0, h => absurd h h20
          | 2, 1, h => absurd h h21
          | 2, 2, _ => rfl
          | 2, 3, h => absurd h.symm (hno 2)
          | 3, 0, h => absurd h (hno 0)
          | 3, 1, h => absurd h (hno 1)
          | 3, 2, h => absurd h (hno 2)
          | 3, 3, _ => rfl
        have hx4NC : ∀ i : Fin 4, IsConnected ({x4 i}ᶜ : Set X) := by
          intro i; fin_cases i
          · exact hnc0
          · exact hnc1
          · exact hnc2
          · exact hxNC
        exact not_four_nonCutPoints hcleave x4 hx4Inj hx4NC
      exact embeds_into_triod_of_three_nonCutPoints e heInj heNC honly
    · push Not at hthird
      have honly2 : ∀ x : X, IsConnected ({x}ᶜ : Set X) → x = e₀ ∨ x = e₁ := by
        intro x hxNC
        by_contra hnot
        rcases not_or.mp hnot with ⟨h0, h1⟩
        exact hthird x h0 h1 hxNC
      have hsep2 : ∀ x : X, x ≠ e₀ → x ≠ e₁ →
          ∃ U V : Set X, IsOpen U ∧ IsOpen V ∧ Disjoint U V ∧ U ∪ V = {x}ᶜ ∧ e₀ ∈ U ∧ e₁ ∈ V := by
        intro x hx0 hx1
        have hncx : ¬ IsConnected ({x}ᶜ : Set X) := fun h ↦ (honly2 x h).elim hx0 hx1
        obtain ⟨U, V, hUo, hVo, hUne, hVne, hdisj, hcov⟩ :=
          (not_isConnected_compl_singleton_iff x).mp hncx
        obtain ⟨p, hpU, hpNC⟩ := exists_nonCutPoint_in_cutSide hUo hVo hUne hVne hdisj hcov
        obtain ⟨q, hqV, hqNC⟩ :=
          exists_nonCutPoint_in_cutSide hVo hUo hVne hUne hdisj.symm (by rw [union_comm, hcov])
        rcases honly2 p hpNC with rfl | rfl <;> rcases honly2 q hqNC with rfl | rfl
        · exact False.elim (Set.disjoint_left.mp hdisj hpU hqV)
        · exact ⟨U, V, hUo, hVo, hdisj, hcov, hpU, hqV⟩
        · exact ⟨V, U, hVo, hUo, hdisj.symm, by rw [union_comm, hcov], hqV, hpU⟩
        · exact False.elim (Set.disjoint_left.mp hdisj hpU hqV)
      obtain ⟨φ, _, _⟩ := exists_homeomorph_unitInterval_of_two_endpoints h01 hsep2
      let emb : X → ↥SimpleTriod := fun x ↦ triodBranchMap 0 (φ x)
      have hembCont : Continuous emb := (continuous_triodBranchMap 0).comp φ.continuous
      have hembInj : Injective emb := fun x y h ↦ by
        rcases triodBranchMap_inj h with ⟨_, hφ⟩ | ⟨h0x, h0y⟩
        · exact φ.injective hφ
        · exact φ.injective (h0x.trans h0y.symm)
      exact ⟨emb, (hembCont.isClosedEmbedding hembInj).isEmbedding⟩
  · rw [not_nontrivial_iff_subsingleton] at hnt
    exact ⟨fun _ ↦ triodCenter,
      (continuous_const.isClosedEmbedding fun _ _ _ ↦ Subsingleton.elim _ _).isEmbedding⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp4487
