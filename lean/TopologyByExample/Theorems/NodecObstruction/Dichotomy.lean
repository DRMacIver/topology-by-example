/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.NodecObstruction.Small
public import TopologyByExample.Theorems.NodecOrbit.Profile

/-!
# Equivalent forms of Luzin set existence via nodec spaces

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.NodecObstruction

open SetTheory

/-- In a T₀ nodec space the exceptional large singletons form at
most a countable set. The thin set we find is closed and discrete
in the whole space. -/
theorem large_discrete (h : ¬ ExistsLuzinSet)
    {X : Type*} [TopologicalSpace X] [CountablePiWeight X] [T0Space X] (hn : NodecSpace X)
    {A : Set X} (hu : ¬ A.Countable) :
    ∃ D ⊆ A, IsClosed D ∧ IsDiscrete D ∧ ¬ D.Countable := by
  let B := {x : X | ¬ IsNowhereDense ({x} : Set X)}
  have hb : B.Countable := few_large (show IsEmbedding (@id X) from .id)
  have ha : ¬ (A \ B).Countable := fun he ↦ hu ((he.union hb).mono fun x hx ↦
    or_iff_not_imp_right.mpr fun hy ↦ ⟨hx, hy⟩)
  obtain ⟨D, hd, he, hc⟩ := sparse (A := A \ B) h (fun _ hx ↦ not_not.mp hx.2) ha
  exact ⟨D, hd.trans sdiff_subset, hn _ he, NodecSpace.iff_discrete.mp hn _ he, hc⟩

/-- A version of Luzin set existence with no ambient Polish space
and no separation requirement. -/
theorem iff_no_network :
    ExistsLuzinSet ↔ ∃ X : Type, ∃ _ : TopologicalSpace X,
      NodecSpace X ∧ CountablePiWeight X ∧ LindelofSpace X ∧ ¬ CountableNetwork X := by
  constructor
  · intro h
    obtain ⟨S, hd, hl, -⟩ := NodecOrbit.exists_core h
    let r := NodecOrbit.selected
    have := (NodecOrbit.hereditary r hd hl).1
    exact ⟨NodecOrbit.Lift r S, inferInstance, NodecOrbit.nodec r hd, NodecOrbit.pi_weight r hd,
      inferInstance, NodecOrbit.no_network r hd hl⟩
  rintro ⟨X, _, hn, hw, hl, he⟩
  exact by_contra fun h ↦ he (network h hn countableExtent_of_lindelofSpace)

/-- Even uncountability with T₀ and countable extent suffices.
For a witness we can simultaneously achieve T₂ and hereditary Lindelöfness. -/
theorem iff_uncountable :
    ExistsLuzinSet ↔ ∃ X : Type, ∃ _ : TopologicalSpace X,
      T0Space X ∧ NodecSpace X ∧ CountablePiWeight X ∧
      (∀ D : Set X, ¬ D.Countable → ∃ y, AccPt y (𝓟 D)) ∧ ¬ Countable X := by
  constructor
  · intro h
    obtain ⟨S, hd, hl, -⟩ := NodecOrbit.exists_core h
    let r := NodecOrbit.selected
    have := (NodecOrbit.hereditary r hd hl).1
    exact ⟨NodecOrbit.Lift r S, inferInstance, inferInstance, NodecOrbit.nodec r hd,
      NodecOrbit.pi_weight r hd, countableExtent_of_lindelofSpace, NodecOrbit.uncountable r hl⟩
  rintro ⟨X, _, ht, hn, hw, hc, he⟩
  exact by_contra fun h ↦ he (t0_countable h hn hc)

end TopologyByExample.NodecObstruction
