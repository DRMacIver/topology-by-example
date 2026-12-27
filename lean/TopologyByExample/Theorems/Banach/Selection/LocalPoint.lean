/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Selection.LocalGlue
public import TopologyByExample.Theorems.Banach.Selection.PointFinite

/-!
# Local selections from point-finite families

On a closed set where the label sets of an open cover are locally
constant, collectionwise normality gives disjoint open domains of
selections. For point-finite covers, apply this at each finite
multiplicity after removing the neighborhoods already covered.
Gluing over closed levels requires only normality.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set

namespace TopologyByExample.Banach.HasLocalSelection

variable {X E ι : Type*} [TopologicalSpace X] [CollectionwiseNormalSpace X]
  [TopologicalSpace E] [Nonempty E] {F : X → Set E} {s : Set X}

/-- Locally constant label sets on a closed set allow disjoint open
expansions. -/
theorem of_locally_constant_labels {U : ι → Set X} (hs : IsClosed s)
    (hU : ∀ i, SelectionDomain F (U i))
    (hc : ∀ x ∈ s, {i | x ∈ U i}.Nonempty)
    (hl : ∀ x ∈ s, ∃ W : Set X, IsOpen W ∧ x ∈ W ∧
      ∀ y ∈ s, y ∈ W → {i | y ∈ U i} = {i | x ∈ U i}) : HasLocalSelection F s := by
  let l (x : X) := {i | x ∈ U i}
  let A (t : {t : Set ι // t.Nonempty}) := {x | x ∈ s ∧ l x = t.val}
  have hclosed (t) : IsClosed (A t) := by
    rw [← isOpen_compl_iff, isOpen_iff_forall_mem_open]
    intro x hx
    by_cases h : x ∈ s
    · obtain ⟨W, ho, hw, he⟩ := hl x h
      exact ⟨W, fun y hy h' ↦ hx ⟨h, (he y h'.1 hy).symm.trans h'.2⟩, ho, hw⟩
    · exact ⟨sᶜ, fun _ hy h' ↦ hy h'.1, hs.isOpen_compl, h⟩
  have hd : IsDiscreteFamily A := by
    intro x
    by_cases h : x ∈ s
    · obtain ⟨W, ho, hw, he⟩ := hl x h
      refine ⟨W, ho, hw, ?_⟩
      rintro i j ⟨y, hy, hys, hiy⟩ ⟨z, hz, hzs, hjz⟩
      exact Subtype.ext (hiy.symm.trans ((he y hys hy).trans ((he z hzs hz).symm.trans hjz)))
    · refine ⟨sᶜ, hs.isOpen_compl, h, ?_⟩
      rintro _ _ ⟨_, hy, hys, _⟩
      exact (hy hys).elim
  obtain ⟨V, hv, hsub, hdis⟩ :=
    CollectionwiseNormalSpace.disjoint_open_expansion A hclosed hd
  let W (t : {t : Set ι // t.Nonempty}) := V t ∩ U t.property.choose
  have hW (t) : SelectionDomain F (W t) :=
    (hU _).mono ((hv _).inter (hU _).1) inter_subset_right
  refine ⟨⋃ t, W t, ?_, SelectionDomain.iUnion hW
    (fun _ _ h ↦ (hdis h).mono inter_subset_left inter_subset_left)⟩
  intro x hx
  exact mem_iUnion.mpr ⟨⟨l x, hc x hx⟩, hsub _ ⟨hx, rfl⟩, (hc x hx).choose_spec⟩

omit [Nonempty E] in
/-- Point-finite open covers of closed sets by selection domains
give a selection on an open neighborhood. -/
theorem of_pointFinite [AddCommGroup E] [Module ℝ E] [ContinuousAdd E] [ContinuousSMul ℝ E]
    (hs : IsClosed s) (hcv : ∀ x, Convex ℝ (F x))
    {U : ι → Set X} (hU : ∀ i, SelectionDomain F (U i))
    (hf : ∀ x ∈ s, {i | x ∈ U i}.Finite) (hc : s ⊆ ⋃ i, U i) : HasLocalSelection F s := by
  let l (x : X) := {i | x ∈ U i}
  let A (n : ℕ) := {x | x ∈ s ∧ (l x).ncard ≤ n}
  have hne (x : X) (hx : x ∈ s) : (l x).Nonempty := mem_iUnion.mp (hc hx)
  have ho := fun i ↦ (hU i).1
  have hclosed (n : ℕ) : IsClosed (A n) := by
    rw [← isOpen_compl_iff, isOpen_iff_forall_mem_open]
    intro x hx
    by_cases h : x ∈ s
    · obtain ⟨W, hW, hw, hsub⟩ := HasSelectionCover.exists_labels_subset ho (hf x h)
      exact ⟨W, fun y hy h' ↦ hx ⟨h, (ncard_le_ncard (hsub y hy)
        (hf y h'.1)).trans h'.2⟩, hW, hw⟩
    · exact ⟨sᶜ, fun _ hy h' ↦ hy h'.1, hs.isOpen_compl, h⟩
  refine of_countable_closed hs hcv hclosed ?_
    (fun x hx ↦ mem_iUnion.mpr ⟨(l x).ncard, hx, le_rfl⟩)
  intro n
  induction n with
  | zero =>
    refine ⟨∅, ?_, SelectionDomain.empty _⟩
    exact fun x hx ↦ ((hne x hx.1).ncard_pos (hf x hx.1)).not_ge hx.2 |>.elim
  | succ n ih =>
    obtain ⟨V, hsub, hV⟩ := ih
    let B := A (n + 1) \ V
    have hcard (x : X) (hx : x ∈ B) : (l x).ncard = n + 1 :=
      hx.1.2.antisymm (Nat.succ_le_of_lt (not_le.mp fun h ↦ hx.2 (hsub ⟨hx.1.1, h⟩)))
    have hh : HasLocalSelection F B := by
      refine of_locally_constant_labels ((hclosed _).sdiff hV.1) hU
        (fun x hx ↦ hne x hx.1.1) ?_
      intro x hx
      obtain ⟨W, hW, hw, hle⟩ := HasSelectionCover.exists_labels_subset ho (hf x hx.1.1)
      exact ⟨W, hW, hw, fun y hy hyw ↦ (eq_of_subset_of_ncard_le (hle y hyw)
        ((hcard y hy).trans (hcard x hx).symm).le (hf y hy.1.1)).symm⟩
    obtain ⟨W, hsub', hW⟩ := hh
    exact of_union (hclosed _) hcv hV hW fun _ hx ↦
      or_iff_not_imp_left.mpr fun hn ↦ hsub' ⟨hx, hn⟩

end TopologyByExample.Banach.HasLocalSelection
