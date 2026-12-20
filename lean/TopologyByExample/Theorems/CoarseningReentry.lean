/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CoarseningCompact
public import Mathlib.Topology.MetricSpace.ProperSpace.Real
public import TopologyByExample.Theorems.SparseTwin008
import Mathlib.Topology.Baire.LocallyCompactRegular
import Mathlib.Topology.Order.IntermediateValue

/-!
# The extended real line with reentry

Lattenero's density modification of a quotient collapsing a closed set retains
all countable closed subsets for a compact Hausdorff input without isolated points.
On sequential inputs this allows continuous tests by arbitrary compact Hausdorff
spaces, answering part (1) of Problem 7.1 of arXiv:2603.03228v6.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

open CompactTests

universe u

/-- Testing coincidence of two maps is equivalent to testing kernels of single maps. -/
theorem CompactTests.kTwoHausdorff_iff_kernel {X : Type u} [TopologicalSpace X] :
    KTwoHausdorff X ↔ ∀ (K : Type u) [TopologicalSpace K] [CompactSpace K] [T2Space K],
      ∀ f : K → X, Continuous f → IsClosed {p : K × K | f p.1 = f p.2} := by
  constructor
  · intro h K _ _ _ f hf
    exact h.out _ (f ∘ Prod.fst) (f ∘ Prod.snd) (hf.comp continuous_fst) (hf.comp continuous_snd)
  intro h
  constructor
  intro K _ _ _ f g hf hg
  let j : K → (K ⊕ K) × (K ⊕ K) := fun x ↦ (Sum.inl x, Sum.inr x)
  have hj : Continuous j := continuous_inl.prodMk continuous_inr
  exact (h _ (Sum.elim f g) (hf.sumElim hg)).preimage hj

variable {X : Type u}

/-- A copy of the quotient collapsing a subset, for use with the density modification. -/
structure DensityCollapse (A : Set X) where
  /-- The corresponding point of the ordinary quotient. -/
  val : Collapse A

namespace DensityCollapse

variable {A : Set X}

/-- The projection to the density modification. -/
def project (A : Set X) (x : X) : DensityCollapse A := mk (Collapse.mk A x)

variable [TopologicalSpace X]

instance : TopologicalSpace (DensityCollapse A) where
  IsOpen U := IsOpen (project A ⁻¹' U) ∧
    (∀ a ∈ A, project A a ∈ U → Dense (project A ⁻¹' U))
  isOpen_univ := ⟨isOpen_univ, fun _ _ _ ↦ dense_univ⟩
  isOpen_inter U V hu hv := ⟨hu.1.inter hv.1, fun a ha h ↦
    (hu.2 a ha h.1).inter_of_isOpen_left (hv.2 a ha h.2) hu.1⟩
  isOpen_sUnion S hs := by
    constructor
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U hu ↦ (hs U hu).1
    intro a ha h
    obtain ⟨U, hu, hx⟩ := mem_sUnion.mp h
    exact ((hs U hu).2 a ha hx).mono (preimage_mono (subset_sUnion_of_mem hu))

/-- Open sets pull back to open sets, and those containing the collapsed point
have dense preimage. -/
theorem isOpen_iff {U : Set (DensityCollapse A)} :
    IsOpen U ↔ IsOpen (project A ⁻¹' U) ∧
      (∀ a ∈ A, project A a ∈ U → Dense (project A ⁻¹' U)) := Iff.rfl

/-- Collapsing a closed subset in a compact Hausdorff space gives a Hausdorff quotient. -/
theorem hausdorff [CompactSpace X] [T2Space X] (ha : IsClosed A) :
    T2Space (Collapse A) := by
  have := Collapse.t1Space ha
  have := Collapse.normalSpace ha
  infer_instance

/-- A countable closed set in the ordinary quotient stays closed after modification. -/
theorem isClosed_val_preimage [T1Space X] [BaireSpace X]
    (hn : ∀ x : X, ¬IsOpen ({x} : Set X)) {D : Set (Collapse A)}
    (hc : D.Countable) (hd : IsClosed D) :
    IsClosed (val ⁻¹' D : Set (DensityCollapse A)) := by
  have hq : Continuous (Collapse.mk A) := continuous_quotient_mk'
  apply isOpen_compl_iff.mp
  refine ⟨(hd.preimage hq).isOpen_compl, fun a ha h ↦ ?_⟩
  change Dense (Collapse.mk A ⁻¹' D)ᶜ
  apply interior_eq_empty_iff_dense_compl.mp
  have hi : InjOn (Collapse.mk A) (Collapse.mk A ⁻¹' D) := by
    intro x hx y _ he
    rcases Collapse.mk_eq_mk_iff.mp he with hxy | ⟨hxa, _⟩
    · exact hxy
    · exact (h (show Collapse.mk A a ∈ D from (Collapse.mk_eq_mk_iff.mpr (Or.inr ⟨hxa, ha⟩)) ▸
        (show Collapse.mk A x ∈ D from hx))).elim
  have hs (x : X) (_ : x ∈ Collapse.mk A ⁻¹' D) : IsNowhereDense ({x} : Set X) := by
    rw [IsNowhereDense, isClosed_singleton.closure_eq]
    apply eq_empty_of_forall_notMem
    intro z hz
    have he : z = x := interior_subset hz
    subst z
    have he' : interior ({x} : Set X) = {x} :=
      Subset.antisymm interior_subset (singleton_subset_iff.mpr hz)
    exact hn x (he' ▸ isOpen_interior)
  have hI := interior_biUnion_of_isClosed (f := fun x ↦ ({x} : Set X))
    (fun _ _ ↦ isClosed_singleton) (hc.preimage_of_injOn hi) hs
  rwa [biUnion_of_singleton] at hI

/-- The compact Hausdorff diagonal test for a density-modified quotient.
The collapsed closed set can be infinite. -/
theorem kTwoHausdorff [CompactSpace X] [T2Space X] [SequentialSpace X]
    (ha : IsClosed A) (hn : ∀ x : X, ¬IsOpen ({x} : Set X)) :
    KTwoHausdorff (DensityCollapse A) := by
  have := hausdorff ha
  have := t2_k1h (X := Collapse A)
  have := k1h_k2h (X := Collapse A)
  exact kTwoHausdorff_of_countable_closed_preimages (f := val)
    (fun _ _ e ↦ congrArg mk e) (fun _ ↦ isClosed_val_preimage hn)
    (fun _ hd _ ↦ hd.isCompact)

end DensityCollapse

/-- The extended real line with reentry, as in Lattenero, Definition 2.1. -/
abbrev ExtendedRealLineWithReentry :=
  DensityCollapse ({⊥, 0, ⊤} : Set EReal)

/-- Problem 7.1(1) of arXiv:2603.03228v6, without any restriction on the compact
Hausdorff domain. -/
theorem extendedRealLineWithReentry_kTwoHausdorff :
    KTwoHausdorff ExtendedRealLineWithReentry := by
  apply DensityCollapse.kTwoHausdorff
  · exact (finite_singleton _ |>.insert _ |>.insert _).isClosed
  intro x ho
  obtain ⟨y, hy⟩ := exists_ne x
  have he := IsClopen.eq_univ ⟨isClosed_singleton, ho⟩ (singleton_nonempty _)
  exact hy (show y ∈ ({x} : Set EReal) from he ▸ mem_univ y)

end TopologyByExample
