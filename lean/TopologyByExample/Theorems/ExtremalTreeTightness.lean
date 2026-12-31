/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ExtremalTreeTraces
public import TopologyByExample.Theorems.ExtremalTreeSequences
public import TopologyByExample.Theorems.CountableSpread
import TopologyByExample.Theorems.ClopenRefinementObstruction

/-!
# Countable tightness in normal F-spaces

A family indexed by the subsets of a countable set cannot realise every partition
by the trace of an open separation on that countable set. In a normal space of
countable tightness it already suffices for disjoint countable subfamilies to have
disjoint closures. This excludes infinite countably compact subsets of normal
Hausdorff F-spaces of countable tightness.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.ExtremalTree

open Cardinal CardinalCharacteristics

variable {X : Type*} [TopologicalSpace X] {D : Type*} {K : Set X}

private theorem countable_indices [CountablyTightSpace X] {y : X} {I : Type*}
    (p : I → X) {A : Set I} (h : y ∈ closure (p '' A)) :
    ∃ B ⊆ A, B.Countable ∧ y ∈ closure (p '' B) := by
  obtain ⟨C, hs, hc, hy⟩ := CountablyTightSpace.out _ _ h
  choose b hb he using fun c : C ↦ hs c.property
  have : Countable C := hc.to_subtype
  have hs' : C ⊆ p '' range b :=
    fun z hz ↦ ⟨b ⟨z, hz⟩, mem_range_self _, he ⟨z, hz⟩⟩
  exact ⟨range b, forall_mem_range.mpr hb, countable_range _, closure_mono hs' hy⟩

/-- In a normal space of countable tightness, the closure of an indexed family cannot
contain a family indexed by the power set of its indices in which disjoint countable
parts have disjoint closures. -/
theorem no_countably_separated_powerset [NormalSpace X] [CountablyTightSpace X]
    (x : D → X) (p : Set D → X) (hp : ∀ s, p s ∈ closure (range x))
    (hs : ∀ A B : Set (Set D), A.Countable → B.Countable → Disjoint A B →
      Disjoint (closure (p '' A)) (closure (p '' B))) : False := by
  let S := {s : Set D | p s ∉ closure (x '' s)}
  have hd : Disjoint (closure (p '' S)) (closure (p '' Sᶜ)) := by
    refine disjoint_left.mpr fun y hy hz ↦ ?_
    obtain ⟨A, ha, hca, hya⟩ := countable_indices p hy
    obtain ⟨B, hb, hcb, hyb⟩ := countable_indices p hz
    exact disjoint_left.mp (hs A B hca hcb (disjoint_compl_right.mono ha hb)) hya hyb
  obtain ⟨U, V, hu, hv, hU, hV, h⟩ := normal_separation isClosed_closure isClosed_closure hd
  let s := x ⁻¹' U
  have hn : s ∉ S := by
    intro hmem
    apply hmem
    rw [image_preimage_eq_inter_range]
    exact hu.inter_closure ⟨hU (subset_closure (mem_image_of_mem p hmem)), hp s⟩
  apply hn
  intro hc
  obtain ⟨_, hy, i, hi, rfl⟩ := mem_closure_iff.mp hc _ hv
    (hV (subset_closure (mem_image_of_mem p (show s ∈ Sᶜ from hn))))
  exact disjoint_left.mp h hi hy

private theorem no_sequence [NormalSpace X] [CountablyTightSpace X]
    {x : ℕ → X} (hs : Separates x) (hk : IsCountablyCompact K)
    (hx : ∀ n, x n ∈ K) : False := by
  obtain ⟨p, -, hp, -, -, hd⟩ := discrete_family hs hk hx
  refine no_countably_separated_powerset x p (fun s ↦ (hp s).2) fun A B ha hb ↦ hd A B ?_
  exact (mk_le_aleph0_iff.mpr (ha.union hb).to_subtype).trans_lt
    (aleph0_lt_aleph_one.trans_le aleph_one_le_pseudoIntersectionNumber)

variable [FSpace X]

/-- Normal Hausdorff F-spaces of countable tightness have only finite countably compact
subsets. -/
theorem finite_of_tight [T2Space X] [NormalSpace X] [CountablyTightSpace X]
    (hk : IsCountablyCompact K) : K.Finite := by
  by_contra hi
  obtain ⟨x, hx, hs⟩ := sequence_of_fSpace hk hi
  exact no_sequence hs hk hx

/-- One can instead assume normality and countable tightness on the subspace itself. -/
theorem finite_of_tight_subspace [FunctionallyHausdorffSpace X] [NormalSpace K]
    [CountablyTightSpace K] (hk : IsCountablyCompact K) : K.Finite := by
  by_contra hi
  obtain ⟨x, hx, hs⟩ := sequence_of_fSpace hk hi
  have : CountablyCompactSpace K := isCountablyCompact_iff_countablyCompactSpace.mp hk
  exact no_sequence (hs.subtype hx) isClosed_univ.isCountablyCompact (fun _ ↦ mem_univ _)

/-- In functionally Hausdorff F-spaces countable spread suffices. -/
theorem finite_of_spread [FunctionallyHausdorffSpace X] [CountableSpread X]
    (hk : IsCountablyCompact K) : K.Finite := by
  by_contra hi
  obtain ⟨x, hx, hs⟩ := sequence_of_fSpace hk hi
  obtain ⟨p, V, -, ho, hv, -⟩ := discrete_family hs hk hx
  have hc := mk_le_aleph0_iff.mpr (CountableSpread.countable_index p V ho hv)
  rw [mk_set, mk_nat] at hc
  exact (cantor _).not_ge hc

/-- Complete normality also excludes infinite countably compact subsets of Hausdorff
F-spaces. -/
theorem finite_of_completelyNormal [T2Space X] [CompletelyNormalSpace X]
    (hk : IsCountablyCompact K) : K.Finite := by
  by_contra hi
  obtain ⟨x, hx, hs⟩ := sequence_of_fSpace hk hi
  obtain ⟨p, V, hp, ho, hv, -⟩ := discrete_family hs hk hx
  exact ExtremalCompactness.no_discrete_powerset x p V (fun s ↦ (hp s).2) ho hv

end TopologyByExample.ExtremalTree
