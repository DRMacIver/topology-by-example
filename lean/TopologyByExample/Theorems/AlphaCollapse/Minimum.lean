/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaCollapse.Composition
public import TopologyByExample.Theorems.AlphaFibres.All
public import TopologyByExample.Theorems.AlphaMoving.Hierarchy
import all TopologyByExample.Theorems.AlphaMoving.Quotients

/-!
# The bottom of all proper image profiles

Suppose the sequence together with its limit contains every nonisolated
point. The local answer after collapsing the whole sequence is then
the minimum over all proper images, even after collapsing any portion
first. No condition on the size of the remaining space is needed.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Filter Topology

namespace TopologyByExample.Alpha.Along

variable {X : Type*} [TopologicalSpace X] [T2Space X] {x : X} {z : ℕ → X} {k : Kind}

/-- A single successful collapse suffices for all proper images. -/
theorem all (ht : Tendsto z atTop (𝓝 x)) (ho : ∀ a ∉ fibre x z univ, IsOpen ({a} : Set X))
    (hs : univ ∈ success x z k) : AllProperImages k X := by
  have hp := first ht univ
  intro Y _ g hg hsurj
  refine Fibres.minimum hp.proper.continuous hp.proper.isClosedMap hp.onto
    (away (mem_insert x _)) ?_ ?_ ?_ hs hg hsurj
  · exact hp.proper.isCompact_preimage isCompact_singleton
  · rw [collapse_fibre (K := fibre x z univ) (mem_insert x _)]
    exact countable _ _ _
  exact fun a ha ↦ ho a fun he ↦ ha (Collapse.mk_eq_mk_of_mem he (mem_insert _ _))

/-- The least profile is attained by a single sequence test. -/
theorem minimum (ht : Tendsto z atTop (𝓝 x)) (ho : ∀ a ∉ fibre x z univ, IsOpen ({a} : Set X))
    (L : Set ℕ) (k : Kind) :
    [Motion.Level (Collapse (fibre x z L)) k, SequenceQuotients k (Collapse (fibre x z L)),
      ProperImages k (Collapse (fibre x z L)), AllProperImages k (Collapse (fibre x z L)),
      univ ∈ success x z k].TFAE := by
  let p := Collapse.mk (fibre x z L)
  have hp := first ht L
  have := hp.hausdorff
  tfae_have 1 ↔ 2 := Motion.sequence_iff.symm
  tfae_have 2 → 5 := by
    intro h
    have hu := union (k := k) ht L univ
    rw [union_univ] at hu
    apply hu.mp
    change Selects k (Collapse.mk (fibre (p x) (p ∘ z) univ) (p x))
    have aux (K : Set (Collapse (fibre x z L))) (he : K = insert (p x) (range (p ∘ z))) :
        Selects k (Collapse.mk K (p x)) := by
      subst K
      exact h _ _ ((hp.proper.continuous.tendsto x).comp ht)
    exact aux _ (congrArg (insert (p x)) (show (p ∘ z) '' univ = range (p ∘ z) from image_univ))
  tfae_have 5 → 4 := fun h ↦ (all ht ho h).image hp.proper hp.onto
  tfae_have 4 → 3 := AllProperImages.first
  tfae_have 3 → 2 := ProperImages.sequence
  tfae_finish

end TopologyByExample.Alpha.Along
