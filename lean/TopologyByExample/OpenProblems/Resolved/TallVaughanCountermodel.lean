/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.EncyclopediaAndHandbook
import TopologyByExample.OpenProblems.Resolved.VaughanGap
import TopologyByExample.Theorems.SparseTwin013
import TopologyByExample.Theorems.CollectionwiseNormal
import TopologyByExample.Theorems.Paracompactness

/-!
# Tall's countably paracompact spaces under CH

Apply the solution to Vaughan's question (TBE-OP-0732) and pass to the separation quotient.
This gives the counterexample even with first countability imposed.

This file was written by Codex (OpenAI's GPT-6.3 Astra model) working under the direction
of Deklan Webster.
-/

open Cardinal TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.TallVaughanCountermodel

open EncyclopediaAndHandbook

/-- Under CH there is even a first-countable counterexample to the collectionwise normality
assertion in Tall's question. -/
public theorem counterexample (ch : (𝔠 : Cardinal.{0}) = ℵ₁) :
    ∃ (X : Type) (_ : TopologicalSpace X), RegularSpace X ∧ T1Space X ∧ SeparableSpace X ∧
      CountablyParacompactSpace X ∧ FirstCountableTopology X ∧ ¬ IsCollectionwiseNormal X := by
  obtain ⟨Y, t, hR, hS, hF, hC, hn⟩ := VaughanGap.example_of_ch ch
  refine ⟨SeparationQuotient Y, inferInstance, inferInstance, inferInstance, inferInstance,
    inferInstance, inferInstance, ?_⟩
  intro h
  have : CollectionwiseNormalSpace (SeparationQuotient Y) := by
    constructor
    intro F hc hd
    obtain ⟨U, hu, hd'⟩ := h F Subtype.val (fun i => hc _ i.property) hd
    exact ⟨U, fun i => (hu i).1, fun i => (hu i).2, hd'⟩
  exact hn (SeparationQuotient.normalSpace_iff.mp inferInstance)

/-- TBE-OP-11160. CH both separates the two powers and supplies a counterexample. -/
public theorem refuted_of_ch (ch : (𝔠 : Cardinal.{0}) = ℵ₁) :
    ¬ TallCountablyParacompactSeparableCollectionwiseNormalConditional := by
  obtain ⟨X, t, hR, hT, hS, hC, _, hn⟩ := counterexample ch
  exact fun h => hn (h (ch.trans_lt (Cardinal.cantor _)) X hR hT hS hC)

end TopologyByExample.OpenProblems.Resolved.TallVaughanCountermodel
