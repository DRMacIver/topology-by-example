/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Bases
public import Mathlib.Topology.Separation.GDelta
import Mathlib.Topology.Constructions.SumProd

/-!
# Graphs of fibrewise closures

For a lower semicontinuous set-valued map to a second countable
perfectly normal target, taking the closure of each fibre gives
a Gδ graph, even if the original graph was not Borel.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set TopologicalSpace

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
  [SecondCountableTopology Y] [PerfectlyNormalSpace Y]

/-- The graph of the closures of a family with open hit sets is Gδ. -/
theorem isGδ_graph_closure_of_open_hits {F : X → Set Y}
    (hF : ∀ V, IsOpen V → IsOpen {x | (F x ∩ V).Nonempty}) :
    IsGδ {p : X × Y | p.2 ∈ closure (F p.1)} := by
  obtain ⟨B, hc, -, hb⟩ := exists_countable_basis Y
  have := hc.to_subtype
  have he : {p : X × Y | p.2 ∈ closure (F p.1)} =
      ⋂ V : B, Prod.snd ⁻¹' V.valᶜ ∪ Prod.fst ⁻¹' {x | (F x ∩ V.val).Nonempty} := by
    ext ⟨x, y⟩
    constructor
    · intro hy
      apply mem_iInter.mpr
      intro V
      by_cases hv : y ∈ V.val
      · obtain ⟨w, hw, hf⟩ := mem_closure_iff.mp hy _ (hb.isOpen V.property) hv
        exact .inr ⟨w, hf, hw⟩
      · exact .inl hv
    · intro hy
      apply mem_closure_iff.mpr
      intro U hu hyu
      obtain ⟨V, hv, hyv, hsub⟩ := hb.mem_nhds_iff.mp (hu.mem_nhds hyu)
      obtain ⟨w, hw, hvw⟩ := (mem_iInter.mp hy ⟨V, hv⟩).resolve_left (fun h ↦ h hyv)
      exact ⟨w, hsub hvw, hw⟩
  rw [he]
  exact IsGδ.iInter fun V ↦
    ((hb.isOpen V.property).isClosed_compl.isGδ.preimage continuous_snd).union
      (((hF _ (hb.isOpen V.property)).preimage continuous_fst).isGδ)

/-- Closed values and lower semicontinuity suffice for a Gδ graph. -/
theorem isGδ_graph_of_open_hits {F : X → Set Y}
    (hF : ∀ V, IsOpen V → IsOpen {x | (F x ∩ V).Nonempty}) (hc : ∀ x, IsClosed (F x)) :
    IsGδ {p : X × Y | p.2 ∈ F p.1} := by
  simpa only [fun x ↦ (hc x).closure_eq] using isGδ_graph_closure_of_open_hits hF

end TopologyByExample
