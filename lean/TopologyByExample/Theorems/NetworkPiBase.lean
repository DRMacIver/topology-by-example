/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.OrbitInteriors
public import TopologyByExample.Theorems.WeaklyLindelof

/-!
# Countable π-bases from σ-locally finite networks

In a semiregular Baire space the nonempty interiors of closures of network
members form a π-base if the network is σ-locally finite. Weak Lindelöfness
makes each locally finite layer of this π-base countable.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.NetworkPiBase

variable {X : Type*} [TopologicalSpace X] [BaireSpace X] [SemiregularSpace X]

/-- Weak Lindelöfness reduces a σ-locally finite network to a countable π-base
after taking interiors of closures. -/
theorem countablePiWeight [SigmaLocallyFiniteNetwork X] [WeaklyLindelofSpace X] :
    CountablePiWeight X := by
  obtain ⟨N, hn, hf⟩ := SigmaLocallyFiniteNetwork.out (X := X)
  let V (n : ℕ) (A : N n) := interior (closure (A : Set X))
  let P (n : ℕ) := V n '' {A | (V n A).Nonempty}
  have hc (n : ℕ) : (P n).Countable := by
    have hl : LocallyFinite (V n) := (hf n).closure.subset fun _ ↦ interior_subset
    exact (WeaklyLindelofSpace.countable_nonempty hl (fun _ ↦ isOpen_interior)).image _
  refine ⟨⋃ n, P n, ⟨?_, ?_⟩, countable_iUnion hc⟩
  · intro v hv
    obtain ⟨n, A, ha, rfl⟩ := mem_iUnion.mp hv
    exact ⟨isOpen_interior, ha⟩
  rintro U hu ⟨x, hx⟩
  obtain ⟨W, hw, hxw, hwu⟩ :=
    SemiregularSpace.isTopologicalBasis.mem_nhds_iff.mp (hu.mem_nhds hx)
  have hr : IsRegularOpen W := hw
  obtain ⟨y, hy, hg⟩ := (OrbitInteriors.dense_off_boundaries_of_closures hf).inter_open_nonempty
    W hr.isOpen ⟨x, hxw⟩
  obtain ⟨A, ha, hya, haw⟩ := hn y W hr.isOpen hy
  obtain ⟨n, hn⟩ := mem_iUnion.mp ha
  have hi := hg A ha (subset_closure hya)
  refine ⟨interior (closure A), mem_iUnion.mpr ⟨n, ⟨A, hn⟩, ⟨y, hi⟩, rfl⟩, ?_⟩
  exact (interior_mono (closure_mono haw)).trans ((isRegularOpen_iff.mp hr).subset.trans hwu)

end TopologyByExample.NetworkPiBase
