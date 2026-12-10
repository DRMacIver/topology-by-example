/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp3749.Space
public import TopologyByExample.OpenProblems.RecentProgress3Part2

/-!
# A continuous selection on three-point sets of the sine curve with two limit points

Let `X = G ∪ {(0, 1), (0, -1)}`, `G` the graph of `sin t⁻¹` over `(0, 1]`. Only the two added
points have first coordinate `0`, and points of `G` are determined by their first coordinate.
Hence a three-point subset `K` of `X` has a unique point of largest first coordinate: if two
distinct points of `K` shared the largest first coordinate, it would be `0`, and `K` would lie in
the two-point set `{(0, 1), (0, -1)}`.

Selecting that point is continuous on `[X]³` in the Vietoris topology. Given `K` with selected
point `a`, choose `r` strictly between `a`'s first coordinate and those of the other points of `K`.
For an open `W ∋ a`, put `V = W ∩ {x₁ > r}`. The Vietoris-open set of all `K'` contained in
`V ∪ {x₁ < r}` and meeting `V` contains `K`, and for every such `K'` the point of largest first
coordinate lies in `V`, hence in `W`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Filter Set Topology TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.RecentProgress3Part2

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3749

/-- Every nonempty finite set of points of the space has a point of largest first coordinate. -/
theorem exists_max (K : ExactNSubsetSpace Space 3) :
    ∃ a ∈ K.val.val, ∀ b ∈ K.val.val, b.val.1 ≤ a.val.1 :=
  Set.exists_max_image _ (fun b : Space ↦ b.val.1) K.property.1 K.val.property.2

/-- The selection: a point of largest first coordinate. -/
noncomputable def sel (K : ExactNSubsetSpace Space 3) : Space := Classical.choose (exists_max K)

/-- The selected point lies in the set. -/
theorem sel_mem (K : ExactNSubsetSpace Space 3) : sel K ∈ K.val.val :=
  (Classical.choose_spec (exists_max K)).1

/-- The selected point has the largest first coordinate. -/
theorem le_sel (K : ExactNSubsetSpace Space 3) {b : Space} (hb : b ∈ K.val.val) :
    b.val.1 ≤ (sel K).val.1 :=
  (Classical.choose_spec (exists_max K)).2 b hb

/-- In a three-point set, a point of largest first coordinate is the only one. -/
theorem lt_of_max {K : Set Space} (hK : K.ncard = 3) {a : Space}
    (hmax : ∀ b ∈ K, b.val.1 ≤ a.val.1) {b : Space} (hb : b ∈ K) (hba : b ≠ a) :
    b.val.1 < a.val.1 := by
  refine (hmax b hb).lt_of_ne fun heq ↦ ?_
  rcases (fst_nonneg a).lt_or_eq with hpos | hzero
  · exact hba (eq_of_fst_eq b a heq (heq ▸ hpos))
  · have hsub : K ⊆ {topPt, botPt} := fun c hc ↦ by
      have hc0 : c.val.1 = 0 := le_antisymm (hzero ▸ hmax c hc) (fst_nonneg c)
      rcases eq_top_or_bot_of_fst_eq_zero c hc0 with rfl | rfl
      · exact mem_insert _ _
      · exact mem_insert_of_mem _ rfl
    have h1 := Set.ncard_le_ncard hsub
    have h2 := Set.ncard_insert_le topPt ({botPt} : Set Space)
    rw [Set.ncard_singleton] at h2
    omega

/-- The selected point has strictly the largest first coordinate. -/
theorem lt_sel (K : ExactNSubsetSpace Space 3) {b : Space} (hb : b ∈ K.val.val)
    (hne : b ≠ sel K) : b.val.1 < (sel K).val.1 :=
  lt_of_max K.property.2 (fun _ hc ↦ le_sel K hc) hb hne

/-- A three-point set has a first-coordinate threshold separating the selected point from the
others. -/
theorem exists_threshold (K : ExactNSubsetSpace Space 3) :
    ∃ r : ℝ, r < (sel K).val.1 ∧ ∀ b ∈ K.val.val, b ≠ sel K → b.val.1 < r := by
  have hne : (K.val.val \ {sel K}).Nonempty := by
    by_contra h
    rw [not_nonempty_iff_eq_empty, sdiff_eq_empty] at h
    have := Set.ncard_le_ncard h
    rw [Set.ncard_singleton, K.property.2] at this
    omega
  obtain ⟨m, hm, hmax⟩ :=
    Set.exists_max_image _ (fun b : Space ↦ b.val.1) (K.property.1.sdiff) hne
  have hm' : m.val.1 < (sel K).val.1 := lt_sel K hm.1 hm.2
  refine ⟨(m.val.1 + (sel K).val.1) / 2, by linarith, fun b hb hbne ↦ ?_⟩
  have := hmax b ⟨hb, hbne⟩
  linarith

/-- The selection is continuous on `[X]³`. -/
theorem continuous_sel : Continuous sel := by
  refine continuous_iff_continuousAt.2 fun K ↦ ?_
  refine ((nhds_basis_opens (sel K)).tendsto_right_iff).2 fun W ⟨haW, hW⟩ ↦ ?_
  obtain ⟨r, hra, hr⟩ := exists_threshold K
  set V : Set Space := W ∩ {x | r < x.val.1}
  set L : Set Space := {x | x.val.1 < r}
  have hcont : Continuous fun x : Space ↦ x.val.1 := continuous_fst.comp continuous_subtypeVal
  have hV : IsOpen V := hW.inter (isOpen_lt continuous_const hcont)
  have hL : IsOpen L := isOpen_lt hcont continuous_const
  have hA : IsOpen {F : VietorisHyperspace Space | F.val ⊆ V ∪ L} :=
    TopologicalSpace.isOpen_generateFrom_of_mem (Or.inl ⟨V ∪ L, hV.union hL, rfl⟩)
  have hB : IsOpen {F : VietorisHyperspace Space | (F.val ∩ V).Nonempty} :=
    TopologicalSpace.isOpen_generateFrom_of_mem (Or.inr ⟨V, hV, rfl⟩)
  have hN : IsOpen ({K' : ExactNSubsetSpace Space 3 | K'.val.val ⊆ V ∪ L} ∩
      {K' | (K'.val.val ∩ V).Nonempty}) :=
    (hA.preimage continuous_subtypeVal).inter (hB.preimage continuous_subtypeVal)
  have hKV : sel K ∈ V := ⟨haW, hra⟩
  have hKN : K ∈ ({K' : ExactNSubsetSpace Space 3 | K'.val.val ⊆ V ∪ L} ∩
      {K' | (K'.val.val ∩ V).Nonempty}) := by
    refine ⟨fun b hb ↦ ?_, ⟨sel K, sel_mem K, hKV⟩⟩
    by_cases hba : b = sel K
    · exact Or.inl (hba ▸ hKV)
    · exact Or.inr (hr b hb hba)
  filter_upwards [hN.mem_nhds hKN] with K' ⟨hsub, z, hzK, hzV⟩
  have hz : r < (sel K').val.1 := lt_of_lt_of_le hzV.2 (le_sel K' hzK)
  rcases hsub (sel_mem K') with h | h
  · exact h.1
  · exact absurd h (not_lt.2 hz.le)

/-- The space `G ∪ {(0, 1), (0, -1)}` has a continuous selection on `[X]³`. -/
theorem hasExactNSelection : HasExactNSelection Space 3 :=
  ⟨sel, continuous_sel, sel_mem⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp3749
