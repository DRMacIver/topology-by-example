/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Independence.Compactification
public import TopologyByExample.Theorems.DenseSets
import Mathlib.Topology.NatEmbedding

/-!
# A countably compact small trace with dense isolated points

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.Independence

open Cardinal hiding univ

variable {X : Type*} [TopologicalSpace X]

/-- A discrete subset consists of isolated points in any intermediate
subspace between the set and its closure. -/
theorem dense_isolated_of_discrete [T1Space X] {D S : Set X} (hd : IsDiscrete D)
    (hs : D ⊆ S) (ht : S ⊆ closure D) : DenseIsolatedPoints S := by
  have h : D ⊆ Subtype.val '' {x : S | IsOpen ({x} : Set S)} := by
    intro x hx
    obtain ⟨U, hu, he⟩ := isDiscrete_iff_forall_mem_exists_isOpen.mp hd x hx
    refine ⟨⟨x, hs hx⟩, ?_, rfl⟩
    have eq : ({⟨x, hs hx⟩} : Set S) = Subtype.val ⁻¹' U := by
      refine Subset.antisymm (singleton_subset_iff.mpr ?_) ?_
      · have : x ∈ U ∩ D := he.symm ▸ mem_singleton x
        exact this.1
      intro y hy
      have hmem : y.val ∈ closure (U ∩ D) := hu.inter_closure ⟨hy, ht y.property⟩
      rw [he, closure_singleton] at hmem
      exact Subtype.ext (mem_singleton_iff.mp hmem)
    change IsOpen ({⟨x, hs hx⟩} : Set S)
    rw [eq]
    exact hu.preimage continuous_subtypeVal
  exact fun x ↦ closure_subtype.mpr (closure_mono h (ht x.property))

/-- A compact Hausdorff space of countable tightness contains a small
countably compact subspace with dense isolated points and the same ambient
closure as its chosen discrete seed. -/
theorem exists_discrete_trace [CompactSpace X] [T2Space X] [CountablyTightSpace X]
    [Infinite X] :
    ∃ S : Set X, S.Infinite ∧ #S ≤ 𝔠 ∧ CountablyCompactSpace S ∧
      DenseIsolatedPoints S ∧ (ZeroDimensionalSpace X → UltranormalSpace S) ∧
      ∃ e : StoneCech S ≃ₜ closure S, ∀ x : S, (e (stoneCechUnit x)).val = x.val := by
  obtain ⟨f, hf⟩ := exists_topology_isEmbedding_nat X
  have hinf := infinite_range_of_injective hf.injective
  have hd : IsDiscrete (range f) := isDiscrete_iff_discreteTopology.mpr
    hf.toHomeomorph.symm.isEmbedding.discreteTopology
  obtain ⟨S, hs, ht, hc, hcc, hu, e, he⟩ := exists_small_stoneCech hinf.nonempty
    ((mk_le_aleph0_iff.mpr (countable_range f)).trans aleph0_le_continuum)
  have heq : closure (range f) = closure S :=
    Subset.antisymm (closure_mono hs) (closure_minimal ht isClosed_closure)
  exact ⟨S, hinf.mono hs, hc, hcc, dense_isolated_of_discrete hd hs ht, hu,
    e.trans (Homeomorph.setCongr heq), he⟩

end TopologyByExample.Independence
