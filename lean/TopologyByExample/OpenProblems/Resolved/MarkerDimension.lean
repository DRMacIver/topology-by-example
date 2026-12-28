/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module


public import TopologyByExample.OpenProblems.Resolved.MarkerSpace
public import TopologyByExample.Theorems.PolishSpacesBrouwerDim
public import TopologyByExample.Theorems.PolishSpacesCore
import Mathlib.Tactic.Choose

/-!
# Weak infinite dimensionality from the markers

The last partition required for weak infinite dimensionality can avoid
a closed subset of distinguished points. In its ambient closure every
one of these points has a singleton component, by detection of nontrivial
continua by markers. Thus the closed subset is zero-dimensional, even
though the full distinguished set can be strongly infinite-dimensional.

This is the dimension step of van Mill and Pol, *A complete C-space
whose square is strongly infinite-dimensional* (2006), Section 3.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample.OpenProblems.Resolved.VanMillPol


open PolishSpaces

/-- Cover a countable-dimensional subspace by zero-dimensional pieces,
expressed as sets in the ambient space. -/
theorem pieces {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    {f : Y → X} (hf : IsEmbedding f) (hc : CountableDimensionalSpace Y) :
    ∃ Z : ℕ → Set X, range f ⊆ ⋃ n, Z n ∧ ∀ n, ZeroDimensionalSpace (Z n) := by
  obtain ⟨A, ha, hz⟩ := CountableDimensionalSpace.out (X := Y)
  let g (n : ℕ) := f ∘ (Subtype.val : A n → Y)
  refine ⟨fun n ↦ range (g n), ?_, fun n ↦ ?_⟩
  · rintro _ ⟨y, rfl⟩
    obtain ⟨n, hn⟩ := mem_iUnion.mp (ha.symm ▸ mem_univ y : y ∈ ⋃ n, A n)
    exact mem_iUnion.mpr ⟨n, ⟨y, hn⟩, rfl⟩
  · have he : IsEmbedding (g n) := hf.comp IsEmbedding.subtypeVal
    exact (Homeomorph.zeroDimensionalSpace_iff he.toHomeomorph).mp (hz n)

/-- The intersection of partitions of a sequence of closed pairs
can be made to miss a prescribed countable-dimensional subspace. -/
theorem avoid {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    [SecondCountableTopology X] [CompletelyNormalSpace X]
    {f : Y → X} (hf : IsEmbedding f) (hc : CountableDimensionalSpace Y)
    (A B : ℕ → Set X) (hab : ∀ n, IsClosed (A n) ∧ IsClosed (B n) ∧ Disjoint (A n) (B n)) :
    ∃ L : ℕ → Set X, (∀ n, IsPartitionBetween (L n) (A n) (B n)) ∧
      Disjoint (⋂ n, L n) (range f) := by
  obtain ⟨Z, hh, hz⟩ := pieces hf hc
  choose L hL hd using fun n ↦ exists_partitionBetween_disjoint_of_zeroDimensional
    (hz n) (hab n).1 (hab n).2.1 (hab n).2.2
  refine ⟨L, hL, disjoint_left.mpr fun x hx hx' ↦ ?_⟩
  obtain ⟨n, hn⟩ := mem_iUnion.mp (hh hx')
  exact disjoint_left.mp (hd n) (mem_iInter.mp hx n) hn

private theorem singleton_components {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    [CompactSpace X] [T2Space X] {f : Y → X} (hf : IsEmbedding f)
    (hc : ∀ y, (connectedComponent (f y)).Subsingleton) : ZeroDimensionalSpace Y := by
  classical
  rw [zeroDimensionalSpace_iff_isTopologicalBasis_isClopen]
  refine isTopologicalBasis_of_isOpen_of_nhds (fun _ hh ↦ hh.isOpen) ?_
  intro y U hy hu
  obtain ⟨V, hv, rfl⟩ := hf.isInducing.isOpen_iff.mp hu
  let ι := {s : Set X // IsClopen s ∧ f y ∈ s}
  have hd : Disjoint Vᶜ (⋂ s : ι, s.val) := by
    rw [← connectedComponent_eq_iInter_isClopen]
    exact disjoint_left.mpr fun z hz hz' ↦ hz ((hc y hz' mem_connectedComponent).symm ▸
      (show f y ∈ V from hy))
  obtain ⟨u, hu⟩ := hv.isClosed_compl.isCompact.elim_finite_subfamily_closed
    (fun s : ι ↦ s.val) (fun s ↦ s.property.1.isClosed) hd
  let E : Set X := ⋂ s ∈ u, (s : ι).val
  have he : IsClopen E := isClopen_biInter_finset fun s _ ↦ s.property.1
  refine ⟨f ⁻¹' E, he.preimage hf.continuous, mem_iInter₂.mpr fun s _ ↦ s.property.2, ?_⟩
  exact preimage_mono fun z hz ↦ Classical.byContradiction fun h ↦ disjoint_left.mp hu h hz

variable {K : Type} [MetricSpace K] [CompactSpace K]

private theorem closed_fixed_subset (F : Reference K) {U Z : Set K}
    (hz : IsClosed Z) (hus : U ⊆ Z)
    (hm : ∀ C ⊆ Z, IsCompact C → IsPreconnected C → ∀ x ∈ C, F.f x = x →
      (∃ y ∈ C, y ≠ x) → ∃ y ∈ C, y ∈ U ∧ F.f y ≠ y)
    {L : Set U} (hl : IsClosed L) (hf : ∀ x ∈ L, F.f x.val = x.val) :
    ZeroDimensionalSpace L := by
  let A : Set K := closure (Subtype.val '' L)
  have hac : IsClosed A := isClosed_closure
  have : CompactSpace A := isCompact_iff_compactSpace.mp hac.isCompact
  have has : A ⊆ Z := closure_minimal (image_subset_iff.mpr fun x _ ↦ hus x.property) hz
  let e (x : L) : A := ⟨x.val.val, subset_closure (mem_image_of_mem _ x.property)⟩
  have he : IsEmbedding e := IsEmbedding.of_comp (g := Subtype.val)
    ((continuous_subtypeVal.comp continuous_subtypeVal).subtype_mk _)
    continuous_subtypeVal (show IsEmbedding ((Subtype.val : U → K) ∘
      (Subtype.val : L → U)) from IsEmbedding.subtypeVal.comp IsEmbedding.subtypeVal)
  apply singleton_components he
  intro x
  let C := Subtype.val '' connectedComponent (e x)
  have hcs : C ⊆ Z := image_subset_iff.mpr fun z _ ↦ has z.property
  have hcc : IsCompact C := isClosed_connectedComponent.isCompact.image continuous_subtypeVal
  have hcp : IsPreconnected C :=
    isPreconnected_connectedComponent.image _ continuous_subtypeVal.continuousOn
  have hx : x.val.val ∈ C := mem_image_of_mem _ mem_connectedComponent
  have hall : ∀ y ∈ connectedComponent (e x), y = e x := by
    intro y hy
    by_contra hh
    obtain ⟨z, ⟨w, _, rfl⟩, hu, hne⟩ := hm C hcs hcc hcp _ hx (hf _ x.property)
      ⟨y.val, mem_image_of_mem _ hy, fun h ↦ hh (Subtype.ext h)⟩
    have hw : (⟨w.val, hu⟩ : U) ∈ L := by
      rw [← hl.closure_eq, IsEmbedding.subtypeVal.closure_eq_preimage_closure_image]
      exact w.property
    exact hne (hf _ hw)
  exact fun a ha b hb ↦ (hall a ha).trans (hall b hb).symm

/-- A marked subspace retaining non-countable dimension, but with the
weak partition property. -/
theorem marker_dimension (F : Reference K) {Z : Set K} (hz : IsClosed Z) (hn : NestedOn Z)
    (hc : CountableDimensionalSpace ({y : K | F.f y = y}ᶜ : Set K))
    (hbad : ¬ CountableDimensionalSpace (Z ∩ {y | F.f y = y} : Set K)) :
    ∃ U : Set K, IsGδ U ∧ TotallyDisconnectedSpace U ∧ ¬ CountableDimensionalSpace U ∧
      WeaklyInfiniteDimensionalSpace U := by
  obtain ⟨U, hg, ht, hus, hi, hm⟩ := marker_space F hz hn
  refine ⟨U, hg, ht, fun h ↦ hbad (countableDimensionalSpace_of_isEmbedding
    (IsEmbedding.inclusion hi)), ⟨fun A B hab ↦ ?_⟩⟩
  let D : Set U := {u | F.f u.val ≠ u.val}
  let j (x : D) : ({y : K | F.f y = y}ᶜ : Set K) := ⟨x.val.val, x.property⟩
  have hj : IsEmbedding j := IsEmbedding.of_comp (g := Subtype.val)
    ((continuous_subtypeVal.comp continuous_subtypeVal).subtype_mk _)
    continuous_subtypeVal (show IsEmbedding ((Subtype.val : U → K) ∘
      (Subtype.val : D → U)) from IsEmbedding.subtypeVal.comp IsEmbedding.subtypeVal)
  have hd : CountableDimensionalSpace D := countableDimensionalSpace_of_isEmbedding hj
  obtain ⟨L, hp, hl⟩ := avoid IsEmbedding.subtypeVal hd (fun n ↦ A (n + 1))
    (fun n ↦ B (n + 1)) (fun n ↦ hab (n + 1))
  have hz' : ZeroDimensionalSpace (⋂ n, L n : Set U) := by
    apply closed_fixed_subset F hz hus hm (isClosed_iInter fun n ↦ (hp n).1)
    intro x hx
    by_contra h
    exact disjoint_left.mp hl hx ⟨⟨x, h⟩, rfl⟩
  obtain ⟨M, hM, hm'⟩ := exists_partitionBetween_disjoint_of_zeroDimensional hz'
    (hab 0).1 (hab 0).2.1 (hab 0).2.2
  let P : ℕ → Set U
    | 0 => M
    | n + 1 => L n
  refine ⟨P, fun n ↦ ?_, eq_empty_iff_forall_notMem.mpr fun x hx ↦ ?_⟩
  · cases n with
    | zero => exact hM
    | succ n => exact hp n
  · exact disjoint_left.mp hm' (mem_iInter.mp hx 0)
      (mem_iInter.mpr fun n ↦ mem_iInter.mp hx (n + 1))

end TopologyByExample.OpenProblems.Resolved.VanMillPol
