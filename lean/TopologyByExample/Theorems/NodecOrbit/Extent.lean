/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.NodecOrbit.Graph
public import TopologyByExample.Theorems.NodecOrbit.Pairs
public import TopologyByExample.Theorems.TinyBundle009

/-!
# Closed discrete sets survive in every open patch of every product

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.NodecOrbit

open RigidTraces (Branch Free)
open BooleanLuzin
open Cardinal

namespace Good

variable {S : Set Branch} (hs : Good S) {r s : Free}
  {Y : Type} [TopologicalSpace Y] [Nonempty Y] {e : Y → Lift r S × Lift s S}

include hs

/-- A choice between the two tail relations exhibits an uncountable
closed discrete set even after restriction to any open patch. -/
theorem extent (he : IsOpenEmbedding e) :
    ∃ D : Set Y, IsClosed D ∧ IsDiscrete D ∧ ¬ D.Countable := by
  obtain ⟨⟨x, y⟩, hx⟩ := range_nonempty e
  obtain ⟨U, V, hu, hv, hxu, hyv, hw⟩ := isOpen_prod_iff.mp he.isOpen_range x y hx
  obtain ⟨i, hi⟩ := hs.tails hu ⟨x, hxu⟩
  obtain ⟨j, hj⟩ := hs.tails hv ⟨y, hyv⟩
  obtain ⟨d, hd, hD⟩ := discrete_relations S r s
  let k := max i j
  let D := e ⁻¹' relation S r s d k
  refine ⟨D, (closed_relation _ _ _ _ _).preimage he.continuous,
    (hD k).preimage he.continuous.continuousOn he.injective, fun hc ↦ hs.graph ?_⟩
  let R := (fun z ↦ project (e z).1) '' D
  have hr : R.Countable := hc.image _
  apply (seed_countable.biUnion fun t _ ↦ hr.image (plus t)).mono
  rintro a ⟨ha, ha'⟩
  let b : Branch := fun n ↦ a (n + d)
  have hb : b ∈ S := by
    rcases (show d = 0 ∨ d = 1 by omega) with h | h
    · subst d
      exact ha
    subst d
    exact ha'
  obtain ⟨p, hp, hp'⟩ := hi a ha
  obtain ⟨q, hq, hq'⟩ := hj b hb
  obtain ⟨z, hz⟩ : (p, q) ∈ range e := hw ⟨hp, hq⟩
  have hm : z ∈ D := by
    rw [show D = e ⁻¹' relation S r s d k from rfl, mem_preimage, hz]
    intro n hn
    change project p (n + d) = project q n
    rw [hp' _ (by unfold k at hn; omega), hq' _ (by unfold k at hn; omega)]
  have ht : a ⊕ₙ project p ∈ seed := by
    refine ⟨i, fun n hn ↦ ?_⟩
    simp [plus, hp' n hn]
  exact mem_biUnion ht ⟨project p, ⟨z, hm, by simp [hz]⟩, by rw [assoc, self, zero_right]⟩

theorem large (hCH : continuum.{0} = ℵ₁) (he : IsOpenEmbedding e) :
    ∃ D : Set Y, IsClosed D ∧ IsDiscrete D ∧ 𝔠 ≤ #D := by
  obtain ⟨D, hc, hd, hu⟩ := hs.extent he
  refine ⟨D, hc, hd, ?_⟩
  rwa [hCH, aleph_one_le_iff, ← not_le, le_aleph0_iff_set_countable]

theorem bad_separation (hCH : continuum.{0} = ℵ₁) (he : IsOpenEmbedding e) :
    ¬ NormalSpace Y ∧ ¬ CountablyParacompactSpace Y := by
  have : SeparableSpace (Lift r S) := by
    have := pi_weight r hs.dense
    exact CountablePiWeight.separable
  have : SeparableSpace (Lift s S) := by
    have := pi_weight s hs.dense
    exact CountablePiWeight.separable
  have := he.separableSpace
  exact ⟨not_normalSpace_of_exists_closed_discrete_continuum_le (hs.large hCH he),
    not_countablyParacompactSpace_of_exists_closed_discrete_continuum_le (hs.large hCH he)⟩

end Good

end TopologyByExample.NodecOrbit
