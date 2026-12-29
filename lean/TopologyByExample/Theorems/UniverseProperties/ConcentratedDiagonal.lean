/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MengerProductReal
import TopologyByExample.Theorems.CohenAndRandomTopology
import TopologyByExample.Theorems.TinyBundle014

/-!
# A closed diagonal obstructing Menger products

The common points of two subspaces of a Hausdorff space give a closed diagonal in their
product. If a coordinate of these points codes the graphs of a dominating family, the graph
decoder maps the diagonal continuously onto that family. Thus the product is not Menger.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Filter Set

namespace TopologyByExample.CoverGames

open CardinalCharacteristics

variable {X : Type} [TopologicalSpace X] [T2Space X]

/-- A binary matrix recording the graph of a function. -/
@[expose] def graphMatrix (f : ℕ → ℕ) (p : ℕ × ℕ) : Bool := decide (f p.1 = p.2)

/-- If the matrices at the common points code a dominating family, the product fails Menger
selection. -/
theorem not_menger_product_of_graphs {A B : Set (X × (ℕ × ℕ → Bool))}
    (hc : ∀ x ∈ A, x ∈ B → ∃ f, x.2 = graphMatrix f)
    (hd : ∀ g : ℕ → ℕ, ∃ x ∈ A, x ∈ B ∧ ∃ f, x.2 = graphMatrix f ∧ g ≤ᶠ[atTop] f) :
    ¬Wins .point .fin .sequence (A × B) := by
  classical
  intro hm
  let D : Set (A × B) := {p | p.1.val = p.2.val}
  have hD : IsClosed D := isClosed_eq (continuous_subtypeVal.comp continuous_fst)
    (continuous_subtypeVal.comp continuous_snd)
  have h (p : D) : p.val.1.val ∈ B := by
    rw [show p.val.1.val = p.val.2.val from p.property]
    exact p.val.2.property
  choose f hf using fun p : D ↦ hc p.val.1.val p.val.1.property (h p)
  have he (p : D) (n k : ℕ) : p.val.1.val.2 (n, k) = true ↔ f p n = k := by
    rw [hf, graphMatrix, decide_eq_true_iff]
  have hcont : Continuous f := by
    refine continuous_pi fun n ↦ continuous_def.mpr fun S _ ↦ ?_
    have heq : (fun p : D ↦ f p n) ⁻¹' S =
        ⋃ k ∈ S, {p : D | p.val.1.val.2 (n, k) = true} := by
      ext p
      simp [he]
    rw [heq]
    refine isOpen_iUnion fun k ↦ isOpen_iUnion fun _ ↦ ?_
    exact (isOpen_discrete ({true} : Set Bool)).preimage
      (show Continuous (fun p : D ↦ p.val.1.val.2 (n, k)) by fun_prop)
  apply (CohenAndRandomTopology.selectionMenger_of_coverGames
    (hm.closed_subspace hD)).not_isDominating_range hcont
  intro g
  obtain ⟨x, hx, hy, u, hu, hgu⟩ := hd g
  let p : D := ⟨(⟨x, hx⟩, ⟨x, hy⟩), rfl⟩
  have heq : f p = u := by
    funext n
    apply (he p n (u n)).mp
    change x.2 _ = _
    simp [hu, graphMatrix]
  exact ⟨u, ⟨p, heq⟩, hgu⟩

end TopologyByExample.CoverGames
