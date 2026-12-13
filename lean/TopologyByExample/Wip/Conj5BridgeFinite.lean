/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.Wip.Conj5BridgeCountable

/-!
# The finite dispersion set equivalences

Each finite equivalence from the connectedness study follows by
selecting a finite initial segment of the countable family.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public section
noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.Conj5Bridge

open OpenProblems.FrontierMined

/-- An affirmative answer to TBE-OP-0169 is equivalent to the existence, for
each finite size, of a witness with that many disjoint dispersion sets whose
union is countable, closed and discrete. -/
theorem lipham_iff_finite_discrete : LiphamPolishBiconnectedNoDispersion ↔
    ∀ k : ℕ, ∃ (Y : Type) (_ : TopologicalSpace Y), PolishSpace Y ∧ Nontrivial Y ∧
      BiconnectedSpace Y ∧ ¬HasDispersionPoint Y ∧ ∃ D : Fin k → Set Y,
        Pairwise (fun i j ↦ Disjoint (D i) (D j)) ∧ (⋃ i, D i).Countable ∧
        IsClosed (⋃ i, D i) ∧ IsDiscrete (⋃ i, D i) ∧
        ∀ i, IsTotallyDisconnected (D i)ᶜ := by
  constructor
  · intro h k
    obtain ⟨W, _, _, _, _, hw, D, hp, hc, hcl, hd, ht⟩ := lipham_iff_infinite_discrete.mp h
    have hs : (⋃ i : Fin k, D i.val) ⊆ ⋃ i, D i := iUnion_subset fun i ↦ subset_iUnion D i.val
    obtain ⟨V, hV, he⟩ := isDiscrete_iff_forall_mem_exists_isClosed.mp hd _ hs
    exact ⟨W, inferInstance, inferInstance, inferInstance, inferInstance, hw, fun i ↦ D i.val,
      fun _ _ h ↦ hp (Fin.val_injective.ne h), hc.mono hs, he ▸ hV.inter hcl, hd.mono hs,
      fun i ↦ ht i.val⟩
  · intro h
    obtain ⟨Y, _, _, hn, hb, hd, _⟩ := h 1
    exact ⟨Y, inferInstance, hn, inferInstance, inferInstance, hb, hd⟩

end TopologyByExample.Conj5Bridge
