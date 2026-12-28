/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Resolved.MatveevSpace
import TopologyByExample.Theorems.CpExtraDensity
import Mathlib.Tactic.Choose

/-!
# A single sequence serving all boundary points of an open set

Call a clopen set permanent if it lies in every sufficiently late
layer of the given open set. Choose a maximal disjoint family of
nonempty open subsets of permanent sets. The cube is ccc, so the family
is countable. Schedule the corresponding permanent sets one by one,
waiting until they are available. The union of the resulting sequence
is dense in every permanent set.

The maximal-family argument follows the ccc argument in
`CompactHausdorffBatch4ZfcTheorems`.

This file was written by Codex (OpenAI's GPT-6 model) working under the
direction of Evgenii Pavlov.
-/

open Set

namespace TopologyByExample.OpenProblems.Resolved.Matveev

private def permanent (U : Set X) (B : Set K) :=
  IsClopen B ∧ ∃ n : ℕ, ∀ m ≥ n, B ⊆ trace U m

private def eligible (U : Set X) : Set (Set K) :=
  {V | IsOpen V ∧ V.Nonempty ∧ ∃ B, permanent U B ∧ V ⊆ B}

private theorem maximal (U : Set X) :
    ∃ M ⊆ eligible U, M.Countable ∧
      ∀ V ∈ eligible U, ∃ W ∈ M, (V ∩ W).Nonempty := by
  obtain ⟨M, ⟨hM, hd⟩, hmax⟩ := zorn_subset
    {S : Set (Set K) | S ⊆ eligible U ∧ S.PairwiseDisjoint id} fun c hc hchain ↦ by
      refine ⟨⋃₀ c, ⟨sUnion_subset fun _ h ↦ (hc h).1, ?_⟩,
        fun _ h ↦ subset_sUnion_of_mem h⟩
      intro V hv W hw hne
      obtain ⟨A, ha, ha'⟩ := mem_sUnion.mp hv
      obtain ⟨B, hb, hb'⟩ := mem_sUnion.mp hw
      rcases hchain.total ha hb with h | h
      · exact (hc hb).2 (h ha') hb' hne
      exact (hc ha).2 ha' (h hb') hne
  have hc := ccc_pi_of_separable (Y := fun _ : Label ↦ Bool) M
    (fun _ h ↦ ⟨(hM h).1, (hM h).2.1⟩) hd
  refine ⟨M, hM, hc, fun V hv ↦ ?_⟩
  by_contra hn
  have hi : insert V M ⊆ eligible U ∧ (insert V M).PairwiseDisjoint id := by
    refine ⟨insert_subset hv hM, pairwiseDisjoint_insert.mpr ⟨hd, ?_⟩⟩
    exact fun W hw _ ↦ Set.disjoint_left.mpr fun x hx hx' ↦ hn ⟨W, hw, x, hx, hx'⟩
  have hv' : V ∈ M := hmax hi (subset_insert V M) (mem_insert V M)
  obtain ⟨x, hx⟩ := hv.2.1
  exact hn ⟨V, hv', x, hx, hx⟩

private theorem schedule (U : Set X) :
    ∃ P : Patch, (∀ n, P.B n ⊆ trace U n) ∧
      ∀ B, permanent U B → B ⊆ closure (⋃ n, P.B n) := by
  classical
  obtain ⟨M, hM, hc, hm⟩ := maximal U
  obtain ⟨e, he⟩ := Set.countable_iff_exists_injective.mp hc
  choose B hb hs using fun V : M ↦ (hM V.property).2.2
  choose start ht using fun V ↦ (hb V).2
  let due (n : ℕ) := {V : M | e V ≤ n ∧ start V ≤ n}
  have hf (n : ℕ) : (due n).Finite :=
    ((finite_Iic n).preimage he.injOn).subset (fun _ h ↦ h.1)
  let P : Patch := {
    B := fun n ↦ ⋃ V ∈ due n, B V
    clopen := fun n ↦ (hf n).isClopen_biUnion fun V _ ↦ (hb V).1
    mono := by
      intro n m hnm x hx
      obtain ⟨V, hV, hv⟩ := mem_iUnion₂.mp hx
      exact mem_iUnion₂.mpr ⟨V, ⟨hV.1.trans hnm, hV.2.trans hnm⟩, hv⟩ }
  refine ⟨P, fun n x hx ↦ ?_, fun C hC x hx ↦ ?_⟩
  · obtain ⟨V, hV, hv⟩ := mem_iUnion₂.mp hx
    exact ht V n hV.2 hv
  · refine mem_closure_iff.mpr fun O ho hxo ↦ ?_
    obtain ⟨W, hw, y, hy, hy'⟩ := hm (O ∩ C)
      ⟨ho.inter hC.1.isOpen, ⟨x, hxo, hx⟩, C, hC, inter_subset_right⟩
    let V : M := ⟨W, hw⟩
    refine ⟨y, hy.1, mem_iUnion.mpr ⟨max (e V) (start V), ?_⟩⟩
    exact mem_iUnion₂.mpr ⟨V, ⟨le_max_left _ _, le_max_right _ _⟩, hs V hy'⟩

/-- Compress the patches at all the boundary points of U into one patch. -/
public theorem compress (U : Set X) (ho : IsOpen U) :
    ∃ P : Patch, (∀ n, P.B n ⊆ trace U n) ∧
      ∀ d, top d ∈ U → pt d ∈ interior (closure (⋃ n, P.B n)) := by
  obtain ⟨P, hp, hp'⟩ := schedule U
  refine ⟨P, hp, fun d hd ↦ ?_⟩
  obtain ⟨Q, hq, hq'⟩ := ((open_iff U).mp ho).2 d hd
  have h : (⋃ n, Q.B n) ⊆ closure (⋃ n, P.B n) := by
    refine iUnion_subset fun n ↦ hp' _ ⟨Q.clopen n, n, ?_⟩
    exact fun m hnm ↦ (Q.mono hnm).trans (hq m)
  exact interior_mono (closure_minimal h isClosed_closure) hq'

end TopologyByExample.OpenProblems.Resolved.Matveev
