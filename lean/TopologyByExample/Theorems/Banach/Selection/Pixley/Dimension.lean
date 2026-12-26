/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.Banach.Selection.Cover.Blocks
import Mathlib.Topology.PartitionOfUnity
import Mathlib.Topology.Compactness.Paracompact

/-!
# Covering compact finite-dimensional pieces by disjoint layers

On a compact set of covering dimension at most d take a finite
shrinking of multiplicity at most d+1. Separate the possible
strictly leading sets of any one size in a subordinate partition
of unity. The resulting d+1 disjoint families of open sets cover
the compact set. This proves Haver's property C for countable
unions of compact finite-dimensional subspaces.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology

namespace TopologyByExample.Banach

variable {X ι : Type*} [TopologicalSpace X] {K : Set X}

private def leading (ρ : PartitionOfUnity ι X K) (s : Set ι) : Set X :=
  {x | ∀ i ∈ s, 0 < ρ i x ∧ ∀ j ∉ s, ρ j x < ρ i x}

private theorem isOpen_leading [Finite ι] (ρ : PartitionOfUnity ι X K) (s : Set ι) :
    IsOpen (leading ρ s) := by
  simp only [leading, ofPred_forall, ofPred_and]
  exact isOpen_iInter_of_finite fun i ↦ isOpen_iInter_of_finite fun _ ↦
    (isOpen_lt continuous_const (ρ i).continuous).inter
      (isOpen_iInter_of_finite fun j ↦ isOpen_iInter_of_finite fun _ ↦
        isOpen_lt (ρ j).continuous (ρ i).continuous)

private theorem eq_of_mem_leading [Finite ι] {ρ : PartitionOfUnity ι X K}
    {s t : Set ι} {x : X} (he : s.ncard = t.ncard)
    (hs : x ∈ leading ρ s) (ht : x ∈ leading ρ t) : s = t := by
  have h : s ⊆ t := by
    intro i hi
    by_contra hi'
    have hsub : t ⊆ s := by
      intro j hj
      by_contra hj'
      exact ((hs i hi).2 j hj').not_ge ((ht j hj).2 i hi').le
    exact hi' ((eq_of_subset_of_ncard_le hsub he.le).symm ▸ hi)
  exact eq_of_subset_of_ncard_le h he.ge

variable [ParacompactSpace X] [T2Space X]

/-- Cover a compact d-dimensional subspace by open refinements
of a prescribed sequence, disjoint within each of d+1 layers. -/
theorem exists_disjoint_layers_of_compact (hk : IsCompact K) {d : ℕ}
    (hd : CoveringDimLe K d) {U : ℕ → Set (Set X)}
    (hu : ∀ n, (∀ A ∈ U n, IsOpen A) ∧ ⋃₀ U n = univ) :
    ∃ V : ℕ → Set (Set X),
      (∀ n, (∀ A ∈ V n, IsOpen A ∧ ∃ B ∈ U n, A ⊆ B) ∧ (V n).PairwiseDisjoint id) ∧
      (∀ n, d + 1 < n → V n = ∅) ∧ K ⊆ ⋃ n, ⋃₀ V n := by
  classical
  have h (x : X) (n : ℕ) : ∃ A ∈ U n, x ∈ A :=
    mem_sUnion.mp ((hu n).2.ge (mem_univ x))
  choose A ha hx using h
  let W (x : X) := ⋂ n ∈ Iic (d + 1), A x n
  have hw (x) : IsOpen (W x) :=
    (finite_Iic _).isOpen_biInter fun n _ ↦ (hu n).1 _ (ha x n)
  obtain ⟨s, hs⟩ := hk.elim_finite_subcover W hw
    (fun x _ ↦ mem_iUnion.mpr ⟨x, mem_iInter₂.mpr (fun n _ ↦ hx x n)⟩)
  let e := s.equivFin.symm
  let R (i : Fin s.card) := W (e i)
  have hR : (⋃ i, (Subtype.val : K → X) ⁻¹' R i) = univ := by
    refine iUnion_eq_univ_iff.mpr fun x ↦ ?_
    obtain ⟨y, hy, hy'⟩ := mem_iUnion₂.mp (hs x.property)
    refine ⟨e.symm ⟨y, hy⟩, ?_⟩
    simpa only [R, mem_preimage, e.apply_symm_apply] using hy'
  obtain ⟨B, hb, hbr, hbc, horder⟩ := hd s.card _
    (fun i ↦ (hw _).preimage continuous_subtypeVal) hR
  choose T ht he using fun i ↦ isOpen_induced_iff.mp (hb i)
  let Z (i : Fin s.card) := T i ∩ R i
  have hZ : K ⊆ ⋃ i, Z i := by
    intro x hx
    obtain ⟨i, hi⟩ := iUnion_eq_univ_iff.mp hbc ⟨x, hx⟩
    exact mem_iUnion.mpr ⟨i, show (⟨x, hx⟩ : K) ∈ Subtype.val ⁻¹' T i from (he i).ge hi,
      hbr i hi⟩
  obtain ⟨ρ, hρ⟩ := PartitionOfUnity.exists_isSubordinate hk.isClosed Z
    (fun i ↦ (ht i).inter (hw _)) hZ
  let V (n : ℕ) : Set (Set X) := {D | ∃ t : Set (Fin s.card),
    t.Nonempty ∧ t.ncard = n ∧ n ≤ d + 1 ∧ D = leading ρ t}
  refine ⟨V, fun n ↦ ⟨?_, ?_⟩, fun n hn ↦ eq_empty_iff_forall_notMem.mpr ?_, ?_⟩
  · rintro _ ⟨t, ⟨i, hi⟩, _, hn, rfl⟩
    refine ⟨isOpen_leading _ _, _, ha (e i) n, fun x h ↦ ?_⟩
    exact mem_iInter₂.mp (show x ∈ W (e i) from
      (hρ i (subset_closure (show ρ i x ≠ 0 from (h i hi).1.ne'))).2) n hn
  · rintro _ ⟨t, _, ht, _, rfl⟩ _ ⟨u, _, hu, _, rfl⟩ h
    exact disjoint_left.mpr fun _ h₁ h₂ ↦ h (congrArg (leading ρ)
      (eq_of_mem_leading (ht.trans hu.symm) h₁ h₂))
  · rintro _ ⟨_, _, _, hle, _⟩
    exact hn.not_ge hle
  · intro x hx
    let t := {i | 0 < ρ i x}
    have hsub : t ⊆ {i | (⟨x, hx⟩ : K) ∈ B i} := by
      intro i hi
      exact (he i).le (show (⟨x, hx⟩ : K) ∈ Subtype.val ⁻¹' T i from
        (hρ i (subset_closure (show ρ i x ≠ 0 from (show 0 < ρ i x from hi).ne'))).1)
    have hle := (ncard_le_ncard hsub).trans (horder ⟨x, hx⟩)
    exact mem_iUnion.mpr ⟨t.ncard, mem_sUnion.mpr ⟨leading ρ t,
      ⟨t, ρ.exists_pos hx, rfl, hle, rfl⟩, fun i hi ↦
        ⟨hi, fun j hj ↦ (le_of_not_gt hj).trans_lt hi⟩⟩⟩

/-- A countable union of compact finite-dimensional pieces
has property C in a paracompact Hausdorff space. -/
theorem hasHaverPropertyC_of_compact_cover {K : ℕ → Set X}
    (hk : ∀ n, IsCompact (K n)) (hd : ∀ n, FiniteDimensionalSpace (K n))
    (hc : ⋃ n, K n = univ) : HasHaverPropertyC X := by
  intro U hu
  choose d hdim using fun n ↦ (hd n).out
  choose V hv _ hs using fun n ↦
    exists_disjoint_layers_of_compact (hk n) (hdim n) (fun k ↦ hu (Nat.pair n k))
  refine ⟨fun m ↦ V m.unpair.1 m.unpair.2, fun m ↦ ?_, iUnion_eq_univ_iff.mpr fun x ↦ ?_⟩
  · simpa only [Nat.pair_unpair] using hv m.unpair.1 m.unpair.2
  obtain ⟨n, hn⟩ := iUnion_eq_univ_iff.mp hc x
  obtain ⟨k, hk⟩ := mem_iUnion.mp (hs n hn)
  exact ⟨Nat.pair n k, by simpa only [Nat.unpair_pair] using hk⟩

end TopologyByExample.Banach
