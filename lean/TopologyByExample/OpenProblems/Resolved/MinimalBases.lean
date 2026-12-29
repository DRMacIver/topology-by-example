/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.GeneralAndOrdered
public import TopologyByExample.OpenProblems.Opit1MobiOrderedCpMauldin
import TopologyByExample.Theorems.Separation
import Mathlib.Topology.Metrizable.Urysohn

/-!
# Perfection and metrizability of compact ordered spaces with hereditary σ-minimal bases

In a perfect compact space every open set is a countable union of compact sets, hence
Lindelöf. A minimal family of open sets must therefore be countable, since no proper
subfamily covers its union. Thus a σ-minimal base is countable.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Set TopologicalSpace
open TopologyByExample.OpenProblems.GeneralAndOrdered

namespace TopologyByExample.OpenProblems.Resolved.MinimalBases

private theorem second_countable {X : Type} [TopologicalSpace X] [HereditarilyLindelofSpace X]
    (h : HasSigmaMinimalBase X) : SecondCountableTopology X := by
  obtain ⟨B, hb, hm⟩ := h
  refine hb.secondCountableTopology (countable_iUnion fun n ↦ ?_)
  have ho (V : Set X) (hv : V ∈ B n) := hb.isOpen (mem_iUnion_of_mem n hv)
  have hl := HereditarilyLindelofSpace.isLindelof (⋃₀ B n)
  obtain ⟨S, hs, hc, hsub⟩ := hl.elim_countable_subcover_image (c := id) ho
    (by rw [sUnion_eq_biUnion]; exact subset_rfl)
  refine hc.mono fun V hv ↦ by_contra fun hn ↦ hm n V hv ?_
  intro x hx
  obtain ⟨W, hw, hxw⟩ := mem_iUnion₂.mp (hsub (mem_sUnion_of_mem hx hv))
  exact mem_sUnion.mpr ⟨W, ⟨hs hw, fun he ↦ hn ((show W = V from he) ▸ hw)⟩, hxw⟩

/-- TBE-OP-3812 and TBE-OP-2666 are equivalent in ZFC. -/
public theorem op3812 :
    BennettLutzerCompactLOTSSigmaMinimalBase ↔
      Opit1MobiOrderedCpMauldin.BennettLutzerCompactLotsHereditarySigmaMinimalPerfect := by
  constructor
  · intro h X t hc ho hb F hf
    have := h X hc ho hb
    exact hf.isGδ
  intro h X t hc ho hb
  have hp := h X hc ho hb
  obtain ⟨le, ht⟩ := ho
  have : PerfectlyNormalSpace X := { closed_gdelta := fun {F} ↦ hp F }
  have : HereditarilyLindelofSpace X :=
    hereditarilyLindelofSpace_of_lindelofSpace_of_perfectlyNormalSpace
  have := second_countable (hb univ)
  exact (Homeomorph.Set.univ X).symm.isEmbedding.metrizableSpace

end TopologyByExample.OpenProblems.Resolved.MinimalBases
