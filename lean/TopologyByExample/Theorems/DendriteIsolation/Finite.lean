/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DendriteIsolation.Edges
import Mathlib.SetTheory.Cardinal.SchroederBernstein

/-!
# Dendrites with finitely many branch points are isolated

Align the two maps on the branch sets. Lifting edges gives injections in
both directions with the same incidence constraint. Apply the relational
Schröder–Bernstein theorem, then extend the resulting matching of edges
and branch points to a homeomorphism.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace
open TopologyByExample.DendriteTheory TopologyByExample.DendriteC2

open TopologyByExample.MonotoneDendrites

namespace TopologyByExample.DendriteIsolation

/-- Isolation among dendrites for the equivalence relation of mutual
monotone surjectivity. -/
def Isolated (X : Type) [TopologicalSpace X] : Prop :=
  ∀ (Y : Type) [TopologicalSpace Y], DendriteSpace Y →
    (∃ f : X → Y, MonotoneOnto f) → (∃ g : Y → X, MonotoneOnto g) →
      Nonempty (X ≃ₜ Y)

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
  {f : X → Y} {g : Y → X}

namespace Aligned

private def skeleton [T2Space X] [T2Space Y] (h : Aligned f g) (hx : (branches X).Finite)
    (hy : (branches Y).Finite) : Skeleton X ≃ₜ Skeleton Y where
  toFun x := ⟨f x.val, subset_closure (h.map (hx.isClosed.closure_eq.subset x.property))⟩
  invFun y := ⟨g y.val, subset_closure (h.inv (hy.isClosed.closure_eq.subset y.property))⟩
  left_inv x := Subtype.ext (h.left _ (hx.isClosed.closure_eq.subset x.property))
  right_inv y := Subtype.ext (h.right _ (hy.isClosed.closure_eq.subset y.property))
  continuous_toFun := (h.forward.continuous.comp continuous_subtypeVal).subtype_mk _
  continuous_invFun := (h.backward.continuous.comp continuous_subtypeVal).subtype_mk _

variable [DendriteC2.Tree X] [DendriteC2.Tree Y]

/-- Aligned maps determine a homeomorphism in the finite branch case. -/
theorem homeomorph (h : Aligned f g) (hx : (branches X).Finite) : Nonempty (X ≃ₜ Y) := by
  have hy := Set.Finite.of_surjOn f (branch_surj h.forward) hx
  rcases subsingleton_or_nontrivial X with hs | ht
  · have : Subsingleton Y := h.forward.surjective.subsingleton
    exact ⟨⟨⟨f, g, fun _ ↦ Subsingleton.elim _ _, fun _ ↦ Subsingleton.elim _ _⟩,
      h.forward.1, h.backward.1⟩⟩
  have : Nontrivial Y := h.backward.surjective.nontrivial
  by_cases hn : (branches X).Nonempty
  case neg =>
    have hn' : ¬ (branches Y).Nonempty := fun ⟨y, hy⟩ ↦ hn ⟨g y, h.inv hy⟩
    obtain ⟨u⟩ := branchless_arc hn
    obtain ⟨v⟩ := branchless_arc hn'
    exact ⟨u.symm.trans v⟩
  obtain ⟨a, ha, ha'⟩ := h.edge_injection hx hy
  obtain ⟨b, hb, hb'⟩ := h.symm.edge_injection hy hx
  let R (E : Edge X) (D : Edge Y) := ∀ p ∈ branches X,
    p ∈ closure E.val ↔ f p ∈ closure D.val
  have hrel (E) : R E (b E) := by
    intro p hp
    have he := hb' E (f p) (h.map hp)
    rw [h.left p hp] at he
    exact he.symm
  obtain ⟨σ, hσ, hs⟩ := Embedding.schroeder_bernstein_of_rel hb ha R hrel ha'
  exact reassemble hn (h.skeleton hx hy) (Equiv.ofBijective σ hσ)
    fun p E ↦ hs E p.val (hx.isClosed.closure_eq.subset p.property)

end Aligned

/-- A dendrite with only finitely many branch points is isolated under
mutual monotone surjections, including in the singleton case. -/
theorem isolated_of_finite (hX : DendriteSpace X) (hx : (branches X).Finite) :
    Isolated X := by
  have := tree_of_dendrite hX
  rintro Y _ hY ⟨f, hf⟩ ⟨g, hg⟩
  have := tree_of_dendrite hY
  obtain ⟨_, h⟩ := exists_aligned hx hf hg
  exact h.homeomorph hx

end TopologyByExample.DendriteIsolation
