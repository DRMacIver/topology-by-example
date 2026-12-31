/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaWeakRankTrace
public import TopologyByExample.Theorems.THalfClosedPoints
public import TopologyByExample.Theorems.AlphaTypeOneTests
import TopologyByExample.Theorems.Subspaces.LocallyClosed
import all TopologyByExample.Theorems.AlphaTypeOneTests

/-!
# Countably compact sets in weakly σ-discrete spaces with weak bases

The isolated-point bounds apply successively to the closed initial
segments of a weakly σ-discrete decomposition. For T₁⁄₂ spaces we
apply them in the closed subspace of nonisolated points.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.RadialMore.Weak

variable {X : Type*} [TopologicalSpace X] [Weak X] [WeaklySigmaDiscreteSpace X]

/-- In the T₁ case all closed countably compact sets are countable. -/
theorem countable_closed_cc [T1Space X] {K : Set X} (hk : IsClosed K)
    (hc : IsCountablyCompact K) : K.Countable := by
  have : SigmaDiscreteSpace X := WeaklySigmaDiscreteSpace.sigmaDiscrete
  have hcomp := Alpha.compact_sigma hc
  obtain ⟨D, hd, hf, he⟩ := WeaklySigmaDiscreteSpace.out (X := X)
  let F (n : ℕ) := ⋃ i < n, D i
  have step (n : ℕ) : cbDerivedSet (K ∩ F (n + 1)) ⊆ K ∩ F n := by
    intro x hx
    refine ⟨hx.1.1, by_contra fun hn ↦ ?_⟩
    have eq : F (n + 1) = F n ∪ D n := biUnion_lt_succ _ _
    have hxd : x ∈ D n := (eq.subset hx.1.2).resolve_left hn
    obtain ⟨U, hu, hxU⟩ := isDiscrete_iff_forall_mem_exists_isOpen.mp (hd n) x hxd
    obtain ⟨y, ⟨hyU, hyF⟩, hy, hne⟩ := mem_closure_iff.mp hx.2 _
      (hu.inter (hf n).isOpen_compl) ⟨(hxU.symm.subset (mem_singleton x)).1, hn⟩
    exact hne (hxU.subset ⟨hyU, (eq.subset hy.2).resolve_left hyF⟩)
  have hcount (n) : (K ∩ F n).Countable := by
    induction n with
    | zero => simp [F]
    | succ n ih =>
      have h := countable_trace (hk.inter (hf (n + 1))) isOpen_univ
        (compact_below hcomp (subset_univ _)) (ih.mono (inter_subset_left.trans (step n)))
      apply h.mono
      exact fun _ h ↦ ⟨h, h.1⟩
  refine (countable_iUnion hcount).mono fun x hx ↦ ?_
  obtain ⟨n, hn⟩ := mem_iUnion.mp (he.symm.subset (mem_univ x))
  exact mem_iUnion.mpr ⟨n + 1, hx, mem_iUnion₂.mpr ⟨n, Nat.lt_succ_self n, hn⟩⟩

/-- Only nonisolated points are needed for the sequence test.
They form a closed T₁ subspace under T₁⁄₂. -/
theorem countable_closed_cc_half (h : THalfSpace X) {K : Set X} (hk : IsClosed K)
    (hc : IsCountablyCompact K) : {x ∈ K | ¬IsOpen ({x} : Set X)}.Countable := by
  let F := K ∩ {x | ¬IsOpen ({x} : Set X)}
  have hf : IsClosed F := by
    apply hk.inter
    apply isOpen_compl_iff.mp
    refine isOpen_iff_forall_mem_open.mpr fun x hx ↦ ⟨{x}, singleton_subset_iff.mpr hx, ?_, rfl⟩
    exact not_not.mp hx
  have : Weak F := Subspaces.weaklyFirstCountable IsEmbedding.subtypeVal
    hf.isClosedEmbedding_subtypeVal.isClosed_range.isLocallyClosed
  have : WeaklySigmaDiscreteSpace F :=
    WeaklySigmaDiscreteSpace.of_injective continuous_subtypeVal Subtype.val_injective
  have : T1Space F := by
    constructor
    intro x
    have he : ({x} : Set F) = Subtype.val ⁻¹' {x.val} := by
      ext y
      exact Subtype.ext_iff
    rw [he]
    exact ((h x.val).resolve_left x.property.2).preimage continuous_subtypeVal
  have : CountablyCompactSpace F := isCountablyCompact_iff_countablyCompactSpace.mp
    (hc.of_isClosed_subset hf fun _ hx ↦ hx.1)
  have hcount : Countable F := countable_univ_iff.mp
    (countable_closed_cc (X := F) isClosed_univ CountablyCompactSpace.isCountablyCompact_univ)
  exact Set.countable_coe_iff.mp hcount

end TopologyByExample.RadialMore.Weak
