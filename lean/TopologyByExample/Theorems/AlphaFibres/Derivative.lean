/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaFibres.Pieces
public import TopologyByExample.Theorems.WeaklySigmaDiscreteRank
import all TopologyByExample.Theorems.WeaklySigmaDiscreteRank
import all TopologyByExample.Theorems.CantorBendixsonRank
import all TopologyByExample.Theorems.AlphaProperties

/-!
# Compact fibres meeting the second derivative in a finite set

Separate the finitely many points by pairwise disjoint open sets.
For each one take the closed complement of the other open sets.
Remove the isolated points of the fibre, except for the chosen
centre. On what remains of the fibre every neighbourhood of the
centre has finite complement.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Filter Topology

namespace TopologyByExample.Alpha.Fibres

open WeaklySigmaDiscreteSpace

variable {X : Type*} [TopologicalSpace X] [T2Space X] {K : Set X}

/-- A decomposition of the relevant part of X into finitely many
closed pieces on which the fibre converges to a single point. -/
theorem closed_pieces (hk : IsCompact K) (hn : K.Nonempty)
    (hf : (K ∩ cbDerivedSetIter 2 (univ : Set X)).Finite) :
    ∃ (I : Set X), I.Nonempty ∧ I.Finite ∧ ∃ D : I → Set X,
      (∀ i, IsClosed (D i)) ∧ (∀ i : I, i.val ∈ D i ∩ K) ∧
      (∀ z ∉ K, ∃ i, z ∈ D i) ∧ ∀ i : I, Converges i.val (D i ∩ K) := by
  obtain ⟨p, hp⟩ := hn
  let L := cbDerivedSet (univ : Set X)
  let I := insert p (K ∩ cbDerivedSet L)
  have hi : I.Finite := hf.insert _
  have hs : I ⊆ K := insert_subset hp inter_subset_left
  obtain ⟨U, hu, hd⟩ := hi.t2_separation
  let C (i : I) := (⋃ j : I, ⋃ _ : j ≠ i, U j.val)ᶜ
  have he (i : I) : i.val ∈ C i := by
    intro h
    obtain ⟨j, hj, hm⟩ := mem_iUnion₂.mp h
    exact disjoint_left.mp (hd j.property i.property (mt Subtype.ext hj)) hm (hu _).1
  have hex (z) : ∃ i, z ∈ C i := by
    by_cases hz : ∃ i : I, z ∈ U i.val
    · obtain ⟨i, hm⟩ := hz
      refine ⟨i, fun h ↦ ?_⟩
      obtain ⟨j, hj, hm'⟩ := mem_iUnion₂.mp h
      exact disjoint_left.mp (hd j.property i.property (mt Subtype.ext hj)) hm' hm
    refine ⟨⟨p, mem_insert _ _⟩, fun h ↦ ?_⟩
    obtain ⟨j, -, hm⟩ := mem_iUnion₂.mp h
    exact hz ⟨j, hm⟩
  let D (i : I) := C i \ ((K \ L) \ {i.val})
  have hc (i) : IsClosed (D i) := by
    apply IsClosed.sdiff
    · exact (isOpen_iUnion fun j : I ↦ isOpen_iUnion fun _ : j ≠ i ↦
        (hu j.val).2).isClosed_compl
    refine isOpen_iff_forall_mem_open.mpr fun z hz ↦
      ⟨{z}, singleton_subset_iff.mpr hz, ?_, rfl⟩
    exact not_mem_cbDerivedSet_univ_iff_isOpen_singleton.mp hz.1.2
  refine ⟨I, insert_nonempty _ _, hi, D, hc, fun i ↦
    ⟨⟨he i, fun h ↦ h.2 rfl⟩, hs i.property⟩, fun z hz ↦ ?_, fun i W hw ↦ ?_⟩
  · obtain ⟨i, h⟩ := hex z
    exact ⟨i, h, fun e ↦ hz e.1.1⟩
  obtain ⟨V, hv, ho, hm⟩ := mem_nhds_iff.mp hw
  have hsub : (D i ∩ K) \ V ⊆ L \ cbDerivedSet L := by
    rintro z ⟨⟨hz, hk⟩, hn⟩
    have hne : z ≠ i.val := fun he ↦ hn (he ▸ hm)
    refine ⟨by_contra fun h ↦ hz.2 ⟨⟨hk, h⟩, hne⟩, fun h ↦ ?_⟩
    let j : I := ⟨z, .inr ⟨hk, h⟩⟩
    exact hz.1 (mem_iUnion₂.mpr ⟨j, mt (congrArg Subtype.val) hne, (hu z).1⟩)
  have ht : IsCompact ((D i ∩ K) \ V) :=
    (hk.inter_left (hc i)).inter_right ho.isClosed_compl
  exact (ht.finite ((discrete_difference L).mono hsub)).subset (sdiff_subset_sdiff_right hv)

end TopologyByExample.Alpha.Fibres
