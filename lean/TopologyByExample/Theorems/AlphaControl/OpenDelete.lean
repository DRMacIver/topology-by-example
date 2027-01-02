/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaControl.OpenBlocks
public import TopologyByExample.Theorems.AlphaControl.Finite
import all TopologyByExample.Theorems.AlphaOpenCodes

/-!
# Continuous reductions by deleting finite blocks

Marking blocks in a disjoint family defines a continuous operation on
binary codes. For finite blocks the remainder is open wherever only
finitely many marked blocks occur locally. A single nonisolated point
with a winning finite Markov strategy already gives Fσ-hardness.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TallIdeal

namespace TopologyByExample.Alpha.Control

variable {X ι : Type*} {W : Set X} {B : ι → Set X} {z : ι → Bool}

/-- Remove from W precisely the blocks marked by the input. -/
def deleted (W : Set X) (B : ι → Set X) (z : ι → Bool) : Set X :=
  {y ∈ W | ∀ i, y ∈ B i → z i ≠ true}

/-- The result misses every marked block. -/
theorem deleted_disjoint {i : ι} (hi : z i = true) : Disjoint (deleted W B z) (B i) :=
  disjoint_left.mpr fun _ hy hm ↦ hy.2 i hm hi

variable [TopologicalSpace X] {f : ℕ → X}

/-- Deleting disjoint blocks is continuous in the marking bits. -/
theorem reduces_of_deleted (hf : Surjective f) (hd : Pairwise (Disjoint on B))
    {S : Set (ι → Bool)} (h : ∀ z, z ∈ S ↔ IsOpen (deleted W B z)) :
    Reduces S (openCodes f) := by
  classical
  let g (z : ι → Bool) (n : ℕ) := decide (f n ∈ deleted W B z)
  refine ⟨g, continuous_pi fun n ↦ ?_, ?_⟩
  · by_cases hn : ∃ a, f n ∈ B a
    · obtain ⟨a, ha⟩ := hn
      let b (v : Bool) := decide (f n ∈ W ∧ v ≠ true)
      have he : (fun z ↦ g z n) = fun z ↦ b (z a) := by
        funext z
        apply Bool.eq_iff_iff.mpr
        unfold g b
        rw [decide_eq_true_iff, decide_eq_true_iff]
        simp only [deleted, mem_ofPred_eq]
        refine and_congr_right fun _ ↦ ⟨fun hz ↦ hz a ha, fun hz i hi ↦ ?_⟩
        have he : i = a := by_contra fun h ↦ disjoint_left.mp (hd h) hi ha
        exact he.symm ▸ hz
      rw [he]
      exact (continuous_of_discreteTopology (f := b)).comp (continuous_apply a)
    have he : (fun z ↦ g z n) = fun _ ↦ decide (f n ∈ W) := by
      funext z
      apply Bool.eq_iff_iff.mpr
      unfold g
      rw [decide_eq_true_iff, decide_eq_true_iff]
      simp only [deleted, mem_ofPred_eq]
      exact and_iff_left fun i hi ↦ (hn ⟨i, hi⟩).elim
    rw [he]
    exact continuous_const
  ext z
  have he : decode (g z) = f ⁻¹' deleted W B z := by
    ext i
    simp [decode, g]
  rw [h]
  refine ⟨fun ho ↦ ⟨_, ho, he⟩, ?_⟩
  rintro ⟨U, ho, hu⟩
  exact (hf.preimage_injective (hu.symm.trans he)) ▸ ho

/-- Openness at a point is unaffected by deletion of locally finitely
many marked blocks provided the point survives. -/
theorem deleted_mem [T1Space X] (hb : ∀ i, (B i).Finite) {x : X}
    (hx : x ∈ deleted W B z) {U : Set X} (hu : U ∈ 𝓝 x) (hs : U ⊆ W)
    (hf : {i | z i = true ∧ (U ∩ B i).Nonempty}.Finite) :
    deleted W B z ∈ 𝓝 x := by
  let F := {i | z i = true ∧ (U ∩ B i).Nonempty}
  have hn : x ∉ ⋃ i ∈ F, B i := by
    intro h
    obtain ⟨i, hi, hm⟩ := mem_iUnion₂.mp h
    exact hx.2 i hm hi.1
  have hv : (⋃ i ∈ F, B i)ᶜ ∈ 𝓝 x :=
    (hf.biUnion fun i _ ↦ hb i).isClosed.isOpen_compl.mem_nhds hn
  exact mem_of_superset (inter_mem hu hv) fun y hy ↦
    ⟨hs hy.1, fun i hi hz ↦ hy.2 (mem_iUnion₂.mpr ⟨i, ⟨hz, y, hy.1, hi⟩, hi⟩)⟩

/-- One nonisolated point suffices for the first hardness bound. -/
theorem openCodes_hard [T1Space X] (hf : Surjective f) {x : X}
    (hx : ¬IsOpen ({x} : Set X)) (h : Games.FanMarkov .fin x) :
    FSigmaHard (openCodes f) := by
  have hm : x ∈ derivedSet univ := derived_univ.symm.subset hx
  rw [mem_derivedSet, accPt_principal_iff_clusterPt, ← mem_closure_iff_clusterPt] at hm
  obtain ⟨B, hb⟩ := blocks_of_markov h hm
  have hr : Reduces finiteBits (openCodes f) := by
    refine reduces_of_deleted (W := univ) hf hb.disjoint fun z ↦ ⟨?_, ?_⟩
    · intro hz
      exact isOpen_iff_mem_nhds.mpr fun _ hy ↦ deleted_mem hb.finite hy univ_mem
        Subset.rfl ((show (decode z).Finite from hz).subset fun _ hi ↦ hi.1)
    intro ho
    have hx' : x ∈ deleted univ B z :=
      ⟨mem_univ _, fun i hi ↦ ((hb.sub i hi).2 rfl).elim⟩
    exact (hb.finite_deleted (ho.mem_nhds hx')).subset fun _ hi ↦ deleted_disjoint hi
  exact fun A ha ↦ (finiteBits_complete.2 A ha).trans hr

end TopologyByExample.Alpha.Control
