/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FiniteDiscreteSubspaces
public import Mathlib.Topology.Compactness.CountablyCompact
import TopologyByExample.Theorems.Compactness

/-!
# Convergent subsequences from strict specialisation chains

A non-Noetherian sequence range contains an infinite strict specialisation
chain if all discrete subspaces are finite. We can realise an infinite
subchain as a subsequence. Every cluster point is then a limit.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Filter Function

namespace TopologyByExample.NoInfiniteDiscreteSubspace

variable {X : Type*} [TopologicalSpace X]

/-- Countable compactness implies sequential compactness in spaces
whose discrete subspaces are finite. -/
theorem seqCompact [CountablyCompactSpace X] [NoInfiniteDiscreteSubspace X] :
    SeqCompactSpace X := by
  constructor
  intro u _
  by_cases hn : NoetherianSpace (range u)
  · have : Countable (range u) := (countable_range _).to_subtype
    have hs : IsSeqCompact (range u) :=
      isSeqCompact_iff_seqCompactSpace.mpr seqCompactSpace_of_compactSpace_of_countable
    obtain ⟨x, -, hx⟩ := hs (x := u) fun n ↦ mem_range_self n
    exact ⟨x, mem_univ _, hx⟩
  have : NoInfiniteDiscreteSubspace (range u) := of_embedding IsEmbedding.subtypeVal
  obtain ⟨y, hy⟩ := exists_specializes_chain hn
  choose f hf using fun n ↦ (y n).property
  have ne {i j : ℕ} (hlt : i < j) : f i ≠ f j := by
    intro he
    have he' : y i = y j := Subtype.ext ((hf i).symm.trans ((congrArg u he).trans (hf j)))
    exact (hy i j hlt).2 (specializes_of_eq he'.symm)
  have hi : Injective f := fun _ _ h ↦ le_antisymm
    (le_of_not_gt fun e ↦ ne e h.symm) (le_of_not_gt fun e ↦ ne e h)
  have ht : Tendsto f atTop atTop := by
    rw [← Nat.cofinite_eq_atTop]
    exact hi.tendsto_cofinite
  obtain ⟨g, hg, hfg⟩ := strictMono_subseq_of_tendsto_atTop ht
  have hc := isCountablyCompact_univ_iff.mpr (inferInstance : CountablyCompactSpace X)
  obtain ⟨x, hx, h⟩ := hc.seq_clusterPt (u ∘ f ∘ g) (Eventually.of_forall fun _ ↦ mem_univ _)
  refine ⟨x, hx, f ∘ g, hfg, tendsto_nhds.mpr fun U ho hu ↦ Eventually.of_forall fun i ↦ ?_⟩
  obtain ⟨j, hj, hij⟩ := ((h.frequently (ho.mem_nhds hu)).and_eventually
    (eventually_gt_atTop i)).exists
  change u (f (g j)) ∈ U at hj
  change u (f (g i)) ∈ U
  rw [hf] at hj ⊢
  exact (hy _ _ (hg hij)).1.mem_open (ho.preimage continuous_subtypeVal) hj

end TopologyByExample.NoInfiniteDiscreteSubspace
