/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BasisMultiplicity
public import Mathlib.Topology.Baire.Lemmas
import TopologyByExample.Theorems.CompactHausdorffBatch11LocallyCompactParacompact
import Mathlib.Tactic.TypeStar

/-!
# Point-finite families in Baire spaces

Apply the point-finite family theorem to one family of basic opens
at a time.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set TopologicalSpace

namespace TopologyByExample

/-- A σ-point-finite basis on a Baire ccc space gives second countability. -/
theorem HasSigmaPointFiniteBase.secondCountable {X : Type*} [TopologicalSpace X] [BaireSpace X]
    (h : HasSigmaPointFiniteBase X)
    (hc : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable) : SecondCountableTopology X := by
  obtain ⟨B, hb, h⟩ := h
  have hd (n : ℕ) : (B n \ {∅} : Set (Set X)).Countable := by
    let D := (B n \ {∅} : Set (Set X))
    change Countable D
    refine CompactHausdorff.countable_of_pointFinite_open_ccc_baire hc
      (U := fun i : D ↦ (i : Set X))
      (fun i ↦ ⟨hb.isOpen (mem_iUnion.mpr ⟨n, i.property.1⟩),
        ne_empty_iff_nonempty.mp i.property.2⟩) fun x ↦ ?_
    refine Set.Finite.of_finite_image ((h n x).subset ?_) Subtype.val_injective.injOn
    rintro _ ⟨i, hi, rfl⟩
    exact ⟨i.property.1, hi⟩
  refine hb.sdiff_empty.secondCountableTopology ((countable_iUnion hd).mono ?_)
  rintro U ⟨hu, hn⟩
  obtain ⟨n, hU⟩ := mem_iUnion.mp hu
  exact mem_iUnion.mpr ⟨n, hU, hn⟩

end TopologyByExample
