/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.EscapingTraceFamilies
public import TopologyByExample.Theorems.SparseTwin001
public import TopologyByExample.Theorems.SparseTwin002

/-!
# Pseudocompactness and the discrete finite chain condition

A discrete family is locally finite. Ruling out all infinite locally
finite families of nonempty open sets also yields pseudocompactness.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.EscapingTraces.Data

open Set Space Topology

variable {X I : Type} [TopologicalSpace X] (M : Data X)

theorem discrete_finite (U : I → Set M.Space) (h : ∀ i, IsOpen (U i) ∧ (U i).Nonempty)
    (hd : IsDiscreteFamily U) : Finite I :=
  M.locally_finite U h hd.locallyFinite

instance : PseudocompactSpace M.Space := by
  apply SimonTironiMoore.pseudocompactSpace_of_no_infinite_discrete_open
  rintro ⟨U, hu, hd⟩
  obtain ⟨y, hy⟩ := M.frequent_open U hu
  obtain ⟨V, hv, hs⟩ := hd y
  exact hy V hv (hs.finite.subset fun i hi ↦ by
    change (V ∩ U i).Nonempty
    rwa [inter_comm])

end TopologyByExample.EscapingTraces.Data
