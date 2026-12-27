/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.InductivePerfect.Obstruction
public import TopologyByExample.Theorems.MichaelMaps.Example

/-!
# Closed rows from a closed surjection

If the first coordinate of a continuous pair is closed, each horizontal
row at a prescribed height projects to a closed subset of the base. Extend
those sets to closed subsets of the interval and reinstate the height bound.
Surjectivity and the graph condition would produce the forbidden relation.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.MichaelMaps.Restriction

open scoped unitInterval OnePoint

/-- Even a continuous parametrization of a subrelation cannot give a
closed surjection onto this base by its first coordinate. Only continuity
of the second coordinate is needed. -/
theorem no_closed_parametrization {Y : Set I} (hb : Base Y)
    {Z : Type} [TopologicalSpace Z] (p : Z → Y) (q : Z → I)
    (hs : ∀ z, ((p z).val, q z) ∈ square) (hq : Continuous q)
    (hp : IsClosedMap p) (hf : Surjective p) : False := by
  let d := ternary ∘ heights
  have hd : Injective d := injective_ternary.comp injective_heights
  let R (n : ℕ) := p '' (q ⁻¹' {d (n : Height)})
  have hc (n) : IsClosed (R n) := hp _ (isClosed_singleton.preimage hq)
  choose U hu he using fun n ↦ isClosed_induced_iff.mp (hc n)
  let T (n : ℕ) := ternary ⁻¹' U n
  suffices h : Part (region T) Y from h.impossible hb
  refine ⟨region_closed (fun n ↦ (hu n).preimage continuous_ternary), ?_, ?_⟩
  · intro x hx z hz
    refine ⟨hz.1, fun n hn ↦ ?_⟩
    have hr : (⟨ternary x, hx⟩ : Y) ∈ R n := (he n).subset (hz.2 n hn)
    obtain ⟨w, hw, hw'⟩ := hr
    obtain ⟨b, hb, hb'⟩ := hs w x (congrArg Subtype.val hw').symm
    have heq : b = (n : Height) := hd (hb'.trans hw)
    rw [heq] at hb
    exact (at_height.mp hb).2
  · intro x hx
    obtain ⟨w, hw⟩ := hf ⟨ternary x, hx⟩
    obtain ⟨z, hz, hz'⟩ := hs w x (congrArg Subtype.val hw).symm
    refine ⟨z, hz.1, fun n hn ↦ ?_⟩
    have hr : (⟨ternary x, hx⟩ : Y) ∈ R n :=
      ⟨w, show q w = d n from hz'.symm.trans (congrArg d hn), hw⟩
    exact (he n).symm.subset hr

end TopologyByExample.MichaelMaps.Restriction
