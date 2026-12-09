/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.Topology.Baire.BaireMeasurable
public import Mathlib.Topology.MetricSpace.Polish
public import Mathlib.Topology.MetricSpace.PiNat
public import Mathlib.Topology.Separation.GDelta

/-!
# Continuous images of Polish spaces have the Baire property

Let `Y` be a second-countable Hausdorff space and `f : P → Y` a continuous map from a Polish
space. We prove that `Set.range f`, and more generally `f '' (U ∩ C)` for `U` open and `C` closed
in `P`, has the property of Baire (`BaireMeasurableSet`). This is the Baire-category half of the
Lusin–Sierpiński theorem that analytic sets have the Baire property (treated in Kechris,
*Classical Descriptive Set Theory*, which was not consulted for this file); the argument below
is the standard one through Baire-property hulls and the Souslin operation, written out here
directly by the agents.

* For `A ⊆ Y`, the set `nonMeagrePoints A` of points every neighbourhood of which meets `A` in a
  non-meagre set is closed, contains no point outside `closure A`, and misses only a meagre part
  of `A` (by second countability). So `A` has a *hull*: a Baire measurable set `H ⊇ A`, contained
  in `closure A`, such that `H \ B` is meagre for every Baire measurable `B ⊇ A`.
* Pull `f` back to a continuous surjection from the Baire space `ℕ → ℕ`. For a finite sequence `s`
  let `A s` be the image of the cylinder of sequences beginning with `s` and `H s` a hull of it.
  Since `A s` is the union of the `A (k :: s)`, each `H s \ ⋃ k, H (k :: s)` is meagre. A point of
  `H []` outside all of these countably many meagre sets determines a branch `x : ℕ → ℕ` with the
  point in the closure of the image of every cylinder around `x`; as `Y` is Hausdorff and `f` is
  continuous, the point is `f x`. Hence `range f` differs from the Baire measurable set `H []` by
  a meagre set.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology TopologicalSpace PiNat

namespace TopologyByExample.OpenProblems.Solutions.UniformlyPathConnected

section Hull

variable {Y : Type*} [TopologicalSpace Y]

/-- If `t ⊆ s` and `s \ t` is meagre, then `s` and `t` agree up to a meagre set. -/
theorem residualEq_of_subset_of_isMeagre {s t : Set Y} (hts : t ⊆ s) (h : IsMeagre (s \ t)) :
    s =ᵇ t := by
  filter_upwards [show (s \ t)ᶜ ∈ residual Y from h] with y hy
  exact ⟨fun hs => by_contra fun ht => hy ⟨hs, ht⟩, fun ht => hts ht⟩

/-- If `s` and `t` agree up to a meagre set, then `s \ t` is meagre. -/
theorem isMeagre_diff_of_residualEq {s t : Set Y} (h : s =ᵇ t) : IsMeagre (s \ t) := by
  unfold IsMeagre
  filter_upwards [h] with y hy
  rintro ⟨hs, ht⟩
  exact ht (hy.1 hs)

/-- The points of `Y` every open neighbourhood of which meets `A` in a non-meagre set. -/
def nonMeagrePoints (A : Set Y) : Set Y :=
  {y | ∀ W : Set Y, IsOpen W → y ∈ W → ¬ IsMeagre (W ∩ A)}

/-- The set `nonMeagrePoints A` is closed. -/
theorem isClosed_nonMeagrePoints (A : Set Y) : IsClosed (nonMeagrePoints A) := by
  rw [← isOpen_compl_iff, isOpen_iff_forall_mem_open]
  intro y hy
  simp only [nonMeagrePoints, mem_compl_iff, mem_ofPred_eq, not_forall, not_not] at hy
  obtain ⟨W, hW, hyW, hm⟩ := hy
  exact ⟨W, fun z hz hz' => hz' W hW hz hm, hW, hyW⟩

/-- Every point of `nonMeagrePoints A` lies in the closure of `A`. -/
theorem nonMeagrePoints_subset_closure (A : Set Y) : nonMeagrePoints A ⊆ closure A := by
  intro y hy
  by_contra h
  refine hy (closure A)ᶜ isClosed_closure.isOpen_compl h (IsMeagre.empty.mono ?_)
  rintro z ⟨h1, h2⟩
  exact h1 (subset_closure h2)

/-- In a second-countable space, the points of `A` outside `nonMeagrePoints A` form a meagre
set. -/
theorem isMeagre_diff_nonMeagrePoints [SecondCountableTopology Y] (A : Set Y) :
    IsMeagre (A \ nonMeagrePoints A) := by
  obtain ⟨b, hbc, -, hb⟩ := exists_countable_basis Y
  have hI : {B ∈ b | IsMeagre (B ∩ A)}.Countable := hbc.mono fun B hB => hB.1
  refine (isMeagre_biUnion hI (f := fun B => B ∩ A) fun B hB => hB.2).mono ?_
  rintro y ⟨hyA, hy⟩
  simp only [nonMeagrePoints, mem_ofPred_eq, not_forall, not_not] at hy
  obtain ⟨W, hW, hyW, hm⟩ := hy
  obtain ⟨B, hBb, hyB, hBW⟩ := hb.exists_subset_of_mem_open hyW hW
  exact mem_biUnion (x := B) ⟨hBb, hm.mono (inter_subset_inter_left _ hBW)⟩ ⟨hyB, hyA⟩

/-- In a second-countable space every set `A` has a Baire measurable hull inside its closure:
a Baire measurable `H ⊇ A`, contained in `closure A`, such that `H \ B` is meagre for every
Baire measurable `B ⊇ A`. -/
theorem exists_baireMeasurable_hull [SecondCountableTopology Y] (A : Set Y) :
    ∃ H : Set Y, A ⊆ H ∧ H ⊆ closure A ∧ BaireMeasurableSet H ∧
      ∀ B : Set Y, A ⊆ B → BaireMeasurableSet B → IsMeagre (H \ B) := by
  set D := nonMeagrePoints A with hD
  refine ⟨D ∪ (A \ D), ?_, ?_, ?_, ?_⟩
  · intro y hy
    by_cases h : y ∈ D
    · exact Or.inl h
    · exact Or.inr ⟨hy, h⟩
  · exact union_subset (nonMeagrePoints_subset_closure A) (sdiff_subset.trans subset_closure)
  · exact (isClosed_nonMeagrePoints A).isOpen_compl.baireMeasurableSet.of_compl.union
      (isMeagre_diff_nonMeagrePoints A).baireMeasurableSet
  · intro B hAB hB
    obtain ⟨V, hV, hBV⟩ := hB.residualEq_isOpen
    have h1 : D ⊆ closure V := by
      intro y hy
      by_contra hyV
      refine hy (closure V)ᶜ isClosed_closure.isOpen_compl hyV
        ((isMeagre_diff_of_residualEq hBV).mono ?_)
      rintro z ⟨hz1, hz2⟩
      exact ⟨hAB hz2, fun hzV => hz1 (subset_closure hzV)⟩
    refine (isMeagre_diff_of_residualEq
      ((closure_residualEq hV.isLocallyClosed).trans hBV.symm)).mono ?_
    rintro y ⟨hy | hy, hyB⟩
    · exact ⟨h1 hy, hyB⟩
    · exact absurd (hAB hy.1) hyB

end Hull

section Souslin

variable {Y : Type*} [TopologicalSpace Y]

/-- The image under `h` of the cylinder of sequences whose restriction (as produced by
`PiNat.res`) is the finite sequence `s`. -/
def cylImage (h : (ℕ → ℕ) → Y) (s : List ℕ) : Set Y :=
  h '' {x | res x s.length = s}

omit [TopologicalSpace Y] in
/-- The image of a cylinder is the union of the images of its one-step extensions. -/
theorem cylImage_eq_iUnion (h : (ℕ → ℕ) → Y) (s : List ℕ) :
    cylImage h s = ⋃ k, cylImage h (k :: s) := by
  ext y
  simp only [cylImage, mem_image, mem_iUnion, mem_ofPred_eq, List.length_cons]
  constructor
  · rintro ⟨x, hx, rfl⟩
    exact ⟨x s.length, x, by rw [res_succ, hx], rfl⟩
  · rintro ⟨k, x, hx, rfl⟩
    refine ⟨x, ?_, rfl⟩
    rw [res_succ] at hx
    exact (List.cons_eq_cons.1 hx).2

omit [TopologicalSpace Y] in
/-- The image of the cylinder of the empty sequence is the whole range. -/
theorem cylImage_nil (h : (ℕ → ℕ) → Y) : cylImage h [] = range h := by
  simp [cylImage, res_zero]

/-- The range of a continuous map from the Baire space `ℕ → ℕ` to a second-countable Hausdorff
space is Baire measurable. -/
theorem baireMeasurableSet_range_of_baireSpace [T2Space Y] [SecondCountableTopology Y]
    {h : (ℕ → ℕ) → Y} (hh : Continuous h) : BaireMeasurableSet (range h) := by
  choose H hAH hHcl hHB hHmin using fun s : List ℕ => exists_baireMeasurable_hull (cylImage h s)
  let E : List ℕ → Set Y := fun s => H s \ ⋃ k, H (k :: s)
  have hE : ∀ s, IsMeagre (E s) := fun s =>
    hHmin s _ (by rw [cylImage_eq_iUnion]; exact iUnion_mono fun k => hAH _)
      (BaireMeasurableSet.iUnion fun k => hHB _)
  have key : H [] \ ⋃ s, E s ⊆ range h := by
    rintro y ⟨hy0, hyE⟩
    simp only [mem_iUnion, not_exists] at hyE
    have hnext : ∀ s, y ∈ H s → ∃ k, y ∈ H (k :: s) := fun s hs => by
      by_contra hc
      exact hyE s ⟨hs, by simpa using hc⟩
    choose! nxt hnxt using hnext
    let sq : ℕ → List ℕ := fun n => Nat.rec [] (fun _ s => nxt s :: s) n
    have hsq : ∀ n, y ∈ H (sq n) := by
      intro n
      induction n with
      | zero => exact hy0
      | succ n ih => exact hnxt _ ih
    let x : ℕ → ℕ := fun n => nxt (sq n)
    have hres : ∀ n, res x n = sq n := by
      intro n
      induction n with
      | zero => rfl
      | succ n ih => rw [res_succ, ih]
    have hcl : ∀ n, y ∈ closure (h '' cylinder x n) := by
      intro n
      have := hHcl _ (hsq n)
      rwa [← hres n, cylImage, res_length, ← cylinder_eq_res] at this
    refine ⟨x, ?_⟩
    by_contra hne
    obtain ⟨U, V, hU, hV, hxU, hyV, hUV⟩ := t2_separation hne
    obtain ⟨c, ⟨z, m, rfl⟩, hxc, hcU⟩ :=
      (isTopologicalBasis_cylinders fun _ : ℕ => ℕ).exists_subset_of_mem_open
        (show x ∈ h ⁻¹' U from hxU) (hU.preimage hh)
    rw [← mem_cylinder_iff_eq.1 hxc] at hcU
    have hsub : h '' cylinder x m ⊆ Vᶜ := by
      rintro w ⟨u, hu, rfl⟩ hwV
      exact Set.disjoint_left.1 hUV (hcU hu) hwV
    exact closure_minimal hsub hV.isClosed_compl (hcl m) hyV
  have hmeag : IsMeagre (H [] \ range h) := by
    refine (isMeagre_iUnion hE).mono ?_
    rintro y ⟨hy, hyr⟩
    by_contra hc
    exact hyr (key ⟨hy, hc⟩)
  exact (hHB []).congr
    (residualEq_of_subset_of_isMeagre ((cylImage_nil h).symm ▸ hAH []) hmeag)

end Souslin

/-- **Lusin–Sierpiński** (Baire-category form): the range of a continuous map from a Polish
space to a second-countable Hausdorff space has the property of Baire. -/
theorem baireMeasurableSet_range {P Y : Type*} [TopologicalSpace P] [PolishSpace P]
    [TopologicalSpace Y] [T2Space Y] [SecondCountableTopology Y] {f : P → Y}
    (hf : Continuous f) : BaireMeasurableSet (Set.range f) := by
  rcases isEmpty_or_nonempty P with hP | hP
  · rw [range_eq_empty]
    exact IsMeagre.empty.baireMeasurableSet
  · obtain ⟨g, hg, hgs⟩ := PolishSpace.exists_nat_nat_continuous_surjective P
    rw [← hgs.range_comp]
    exact baireMeasurableSet_range_of_baireSpace (hf.comp hg)

/-- The image under a continuous map from a Polish space to a second-countable Hausdorff space of
the intersection of an open set and a closed set has the property of Baire. -/
theorem baireMeasurableSet_image_inter {P Y : Type*} [TopologicalSpace P] [PolishSpace P]
    [TopologicalSpace Y] [T2Space Y] [SecondCountableTopology Y] {f : P → Y}
    (hf : Continuous f) {U C : Set P} (hU : IsOpen U) (hC : IsClosed C) :
    BaireMeasurableSet (f '' (U ∩ C)) := by
  let := upgradeIsCompletelyMetrizable P
  have : PolishSpace (U ∩ C : Set P) := (hU.isGδ.inter hC.isGδ).polishSpace
  rw [image_eq_range]
  exact baireMeasurableSet_range (hf.comp continuous_subtypeVal)

end TopologyByExample.OpenProblems.Solutions.UniformlyPathConnected
