/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Real.Cardinality
public import TopologyByExample.Theorems.BasisMultiplicity
public import TopologyByExample.Theorems.ClosureCovers
public import TopologyByExample.Theorems.MoreCompressions
public import TopologyByExample.Operators.WidelyConnectedRefinements

/-!
# A finitely labelled square

Give each point of the unit square a finite subset of the unit interval as
a label. On the bottom edge use the singleton of the first coordinate.
Above that edge each label occurs densely. Adjoining open sets testing
for inclusion of individual labels gives an H-closed refinement with a
σ-point-finite base and a large closed discrete subspace.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace
open scoped unitInterval

namespace TopologyByExample.LabelSquare

/-- The square with the refined topology. -/
@[ext]
structure Space where
  /-- The point of the ordinary square. -/
  val : I × I

/-- The label attached to a point of the square. -/
def label (x : I × I) : Finset I :=
  if x.2 = 0 then {x.1} else (exists_dense_labelling I).choose x.1

/-- The bottom edge. -/
def edge (a : I) : Space := ⟨(a, 0)⟩

theorem label_edge (a : I) : label (edge a).val = {a} := by
  simp [label, edge]

theorem dense_label (L : Finset I) : Dense {x : I × I | label x = L} := by
  refine (((exists_dense_labelling I).choose_spec L).prod (dense_compl_singleton (0 : I))).mono ?_
  rintro ⟨x, y⟩ ⟨hx, hy⟩
  change y ≠ 0 at hy
  change label (x, y) = L
  simpa only [label, ite_eq_right hy] using (show (exists_dense_labelling I).choose x = L from hx)

/-- An ordinary open condition together with a test on labels. -/
def patch (V : Set (I × I)) (L : Finset I) :=
  {x : Space | x.val ∈ V ∧ L ⊆ label x.val}

instance : TopologicalSpace Space where
  IsOpen U := ∀ x ∈ U, ∃ V : Set (I × I), IsOpen V ∧ x.val ∈ V ∧ patch V (label x.val) ⊆ U
  isOpen_univ := fun _ _ ↦ ⟨univ, isOpen_univ, mem_univ _, subset_univ _⟩
  isOpen_inter := by
    rintro U W hu hw x ⟨hx, hy⟩
    obtain ⟨A, ha, hxa, hs⟩ := hu x hx
    obtain ⟨B, hb, hxb, ht⟩ := hw x hy
    exact ⟨A ∩ B, ha.inter hb, ⟨hxa, hxb⟩, fun _ h ↦
      ⟨hs ⟨h.1.1, h.2⟩, ht ⟨h.1.2, h.2⟩⟩⟩
  isOpen_sUnion := by
    intro C hc x hx
    obtain ⟨U, hu, hxu⟩ := mem_sUnion.mp hx
    obtain ⟨A, ha, hxa, hs⟩ := hc U hu x hxu
    exact ⟨A, ha, hxa, hs.trans (subset_sUnion_of_mem hu)⟩

theorem isOpen_patch {V : Set (I × I)} (ho : IsOpen V) (L : Finset I) :
    IsOpen (patch V L) :=
  fun _ h ↦ ⟨V, ho, h.1, fun _ hy ↦ ⟨hy.1, h.2.trans hy.2⟩⟩

theorem continuous_val : Continuous Space.val :=
  continuous_def.mpr fun V ho _ hx ↦ ⟨V, ho, hx, fun _ h ↦ h.1⟩

instance : T2Space Space :=
  .of_injective_continuous (fun _ _ h ↦ Space.ext h) continuous_val

instance : Nontrivial Space :=
  ⟨edge 0, edge 1, fun h ↦ zero_ne_one (congrArg (fun x ↦ x.val.1) h)⟩

theorem mem_closure_patch {V : Set (I × I)} (ho : IsOpen V) (L : Finset I)
    {x : Space} (hx : x.val ∈ V) : x ∈ closure (patch V L) := by
  classical
  refine mem_closure_iff.mpr fun U hu hxu ↦ ?_
  obtain ⟨W, hw, hxw, hs⟩ := hu x hxu
  obtain ⟨y, hy, he⟩ := (dense_label (L ∪ label x.val)).inter_open_nonempty _
    (ho.inter hw) ⟨x.val, hx, hxw⟩
  change label y = L ∪ label x.val at he
  exact ⟨⟨y⟩, hs ⟨hy.2, he.symm ▸ Finset.subset_union_right⟩,
    hy.1, he.symm ▸ Finset.subset_union_left⟩

theorem separableCompression : SeparableCompression Space :=
  .of_injection continuous_val (fun _ _ h ↦ Space.ext h)

theorem hClosed : HClosedSpace Space := by
  refine ⟨inferInstance, fun C ho hc ↦ ?_⟩
  have hh (x : I × I) : ∃ U ∈ C, (⟨x⟩ : Space) ∈ U :=
    mem_sUnion.mp (hc.symm ▸ mem_univ _)
  choose U hU hx using hh
  choose V hv hm hs using fun x ↦ ho _ (hU x) _ (hx x)
  obtain ⟨t, ht⟩ := isCompact_univ.elim_finite_subcover V hv
    (fun x _ ↦ mem_iUnion.mpr ⟨x, hm x⟩)
  refine ⟨U '' t, image_subset_iff.mpr fun x _ ↦ hU x, t.finite_toSet.image U, fun y ↦ ?_⟩
  obtain ⟨x, hx, hy⟩ := mem_iUnion₂.mp (ht (mem_univ y.val))
  exact ⟨U x, mem_image_of_mem _ hx, closure_mono (hs x) (mem_closure_patch (hv x) _ hy)⟩

theorem sigmaPointFinite : HasSigmaPointFiniteBase Space := by
  obtain ⟨V, hv, -⟩ := (isBasis_countableBasis (I × I)).exists_subset_of_mem_open
    (mem_univ (0 : I × I)) isOpen_univ
  obtain ⟨B, he⟩ := (countable_countableBasis (I × I)).exists_eq_range ⟨V, hv⟩
  have hb := isBasis_countableBasis (I × I)
  rw [he] at hb
  refine ⟨fun n ↦ range (patch (B n)), isTopologicalBasis_of_isOpen_of_nhds ?_ ?_, ?_⟩
  · intro U hu
    obtain ⟨n, L, rfl⟩ := mem_iUnion.mp hu
    exact isOpen_patch (hb.isOpen (mem_range_self n)) L
  · intro x U hx hu
    obtain ⟨W, hw, hxw, hs⟩ := hu x hx
    obtain ⟨_, ⟨n, rfl⟩, hxn, ht⟩ := hb.exists_subset_of_mem_open hxw hw
    exact ⟨_, mem_iUnion.mpr ⟨n, label x.val, rfl⟩, ⟨hxn, Finset.Subset.refl _⟩,
      fun _ h ↦ hs ⟨ht h.1, h.2⟩⟩
  · intro n x
    refine ((label x.val).powerset.finite_toSet.image (patch (B n))).subset ?_
    rintro _ ⟨⟨L, rfl⟩, hx⟩
    exact ⟨L, Finset.mem_powerset.mpr hx.2, rfl⟩

theorem closedDiscreteContinuum :
    ∃ s : Set Space, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s := by
  refine ⟨range edge, ?_, ?_, ?_⟩
  · have he : range edge = (fun x : Space ↦ x.val.2) ⁻¹' {0} := by
      ext ⟨a, b⟩
      simp [edge, eq_comm]
    rw [he]
    exact isClosed_singleton.preimage continuous_val.snd
  · refine isDiscrete_iff_forall_mem_exists_isOpen.mpr ?_
    rintro _ ⟨a, rfl⟩
    refine ⟨_, isOpen_patch isOpen_univ {a}, ?_⟩
    ext y
    constructor
    · rintro ⟨h, b, rfl⟩
      have he : a = b := by simpa [label_edge] using h.2
      exact he ▸ mem_singleton _
    · rintro rfl
      exact ⟨⟨mem_univ _, by simp [label_edge]⟩, mem_range_self _⟩
  · have hinj : Function.Injective edge := fun _ _ h ↦ congrArg (fun x ↦ x.val.1) h
    rw [← Cardinal.mk_congr (Equiv.ofInjective edge hinj), Cardinal.mk_unitInterval]

end TopologyByExample.LabelSquare
