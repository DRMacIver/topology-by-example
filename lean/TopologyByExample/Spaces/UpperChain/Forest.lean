/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OrdinalTree.Coherence
public import TopologyByExample.Spaces.UpperChain.OrdinalLayers
import Mathlib.Order.Filter.Ultrafilter.Cardinality

/-!
# The coherent forest extension below a Scott chain

The auxiliary vertices are finite words of clopens with an original point.
Adding a countable upper chain preserves coherence, the dimension and
cardinality bounds and the given copy of the ultrafilters.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Cardinal

namespace TopologyByExample.ForestChain

open OrdinalTree Vertex

local notation "Y" => Ultrafilter ℕ

/-- The extension before adjoining the Scott chain. -/
abbrev Lower := OrdinalTree.Space Y

instance : Nonempty Lower := ⟨Space.old (pure 0)⟩

/-- The extension with the Scott chain on top. -/
abbrev Point := UpperChain.Point Lower

private theorem letters : #(Letter Y) ≤ continuum := by
  let f : Letter Y → Set ℕ := fun s ↦ pure ⁻¹' s.val
  have sub (s t : Letter Y) (h : f s = f t) : s.val ⊆ t.val := by
    intro x hx
    by_contra hn
    obtain ⟨_, ⟨hs, ht⟩, n, rfl⟩ := mem_closure_iff.mp (denseRange_pure x)
      (s.val \ t.val) (s.property.isOpen.sdiff t.property.isClosed) ⟨hx, hn⟩
    exact ht (show n ∈ f t by rw [← h]; exact hs)
  have hi : Function.Injective f := fun s t h ↦ Subtype.ext
    (Subset.antisymm (sub s t h) (sub t s h.symm))
  simpa only [mk_set, mk_nat, two_power_aleph0] using mk_le_of_injective hi

private theorem vertices : #(Vertex Y) ≤ 2 ^ continuum := by
  let f : Y × List (Letter Y) → Vertex Y :=
    fun p ↦ p.2.foldr (fun s v ↦ child v s) (root p.1)
  have hf : Function.Surjective f := by
    intro v
    induction v with
    | root x => exact ⟨(x, []), rfl⟩
    | child p s ih =>
      obtain ⟨⟨y, l⟩, rfl⟩ := ih
      exact ⟨(y, s :: l), rfl⟩
  refine (mk_le_of_surjective hf).trans ?_
  rw [mk_prod, lift_id, lift_id, mk_ultrafilter_of_infinite, mk_nat, two_power_aleph0]
  have hc := (cantor continuum).le
  exact mul_le_of_le (aleph0_le_continuum.trans hc) le_rfl
    ((mk_list_le_max _).trans ((max_le aleph0_le_continuum letters).trans hc))

/-- A countable collection of the forests respects the cardinal bound. -/
theorem cardinal : #Lower ≤ 2 ^ continuum := by
  let f : Y ⊕ ℕ × Vertex Y → Lower := Sum.elim Space.old fun p ↦ Space.tree p.1 p.2
  have hf : Function.Surjective f := by
    rintro (x | ⟨i, v⟩)
    · exact ⟨.inl x, rfl⟩
    · exact ⟨.inr (i, v), rfl⟩
  refine (mk_le_of_surjective hf).trans ?_
  rw [mk_sum, lift_id, lift_id, mk_prod, lift_id, lift_id, mk_ultrafilter_of_infinite,
    mk_nat, two_power_aleph0]
  have ha := aleph0_le_continuum.trans (cantor _).le
  exact add_le_of_le ha le_rfl (mul_le_of_le ha ha vertices)

/-- The ultrafilters occur in the closed lower space. -/
theorem contains : ContainsBetaNat Point :=
  ⟨_, UpperChain.lowerEmbedding.isEmbedding.comp embedding⟩

/-- The countable chain preserves the cardinal bound. -/
theorem size : #Point ≤ 2 ^ continuum := UpperChain.cardinal cardinal

/-- The chain adds just countably many singleton pieces. -/
theorem countableDimensional : CountableDimensionalSpace Point :=
  UpperChain.countableDimensional_of_lower dimension

/-- Pseudoradiality passes to the extension. -/
theorem pseudoradial : RadialMore.Pseudo Point :=
  UpperChain.pseudoradial pseudo

/-- Compact Hausdorff domains detect openness. -/
theorem k2 : CompactlyGeneratedSpace Point :=
  UpperChain.generated_of_lower generated

/-- The points of the extension remain distinguishable. -/
theorem kolmogorov : T0Space Point := by
  have : T0Space Lower := OrdinalTree.t0
  exact UpperChain.t0

/-- Every nonempty irreducible closed set has a generic point. -/
theorem quasiSober : QuasiSober Point := by
  have : QuasiSober Lower := OrdinalTree.sober
  exact UpperChain.quasiSober

/-- Compact saturated sets have compact intersections. -/
theorem coherence : CoherentSpace Point :=
  UpperChain.coherent_of_lower coherent

end TopologyByExample.ForestChain
