/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.WedgeOfCopies
public import TopologyByExample.Theorems.CWComplexProperties
public import TopologyByExample.Theorems.Disconnectedness

/-!
# Fundamental groups of a wedge with totally path disconnected base

The label map into each fibre induces a surjection on fundamental groups,
even at the common vertex and without connectivity assumptions on the labels.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology
open scoped unitInterval

namespace TopologyByExample

variable {X L : Type*} [TopologicalSpace X] [TopologicalSpace L]

namespace Copies

variable [T1Space X] [TotallyPathDisconnectedSpace X]

/-- Every loop lifts to the space of labels. At the vertex use a constant lift. -/
private theorem lift_loop (b x : X) (l : L) (p : Path (fibre b x l) (fibre b x l)) :
    ∃ q : Path l l, q.map (continuous_fibre x) = p := by
  have h (t : I) : x = proj b (p t) := by
    have hj : Joined (fibre b x l) (p t) := ⟨(p.subpath 0 t).cast p.source.symm rfl⟩
    exact TotallyPathDisconnectedSpace.eq_of_joined _ _ (hj.map continuous_proj)
  by_cases hx : x = b
  · subst x
    refine ⟨Path.refl l, ?_⟩
    ext t
    exact eq_of_proj rfl (h t).symm
  have he := (isClosedEmbedding_fibre (L := L) hx).isEmbedding
  have hr (t : I) : ∃ m, fibre b x m = p t := by
    obtain ⟨⟨a, m⟩, ha⟩ := mk_surjective _ (p t)
    have hxa : x = a := (h t).trans (congrArg (proj b) ha.symm)
    exact ⟨m, hxa.symm ▸ ha⟩
  choose q hq using hr
  have hc : Continuous q := he.isInducing.continuous_iff.mpr (by
    rw [show fibre b x ∘ q = p from funext hq]
    exact p.continuous)
  let r : Path l l := ⟨⟨q, hc⟩, he.injective ((hq 0).trans p.source),
    he.injective ((hq 1).trans p.target)⟩
  exact ⟨r, Path.ext (funext hq)⟩

/-- The fibre map from the labels induces a surjection on fundamental groups. -/
theorem surjective_fundamentalGroup_fibre (b x : X) (l : L) :
    Function.Surjective (FundamentalGroup.map ⟨fibre b x, continuous_fibre x⟩ l) := by
  intro g
  have hg : FundamentalGroup.fromPath (FundamentalGroup.toPath g) = g := rfl
  rw [← hg]
  refine Quotient.inductionOn (FundamentalGroup.toPath g) fun p ↦ ?_
  obtain ⟨q, hq⟩ := lift_loop b x l p
  refine ⟨FundamentalGroup.fromPath ⟦q⟧, ?_⟩
  change FundamentalGroup.fromPath ⟦q.map (continuous_fibre x)⟧ = FundamentalGroup.fromPath ⟦p⟧
  rw [hq]
  rfl

end Copies

/-- A wedge of copies of a totally path disconnected T₁ space inherits finiteness
of fundamental groups from the label space. -/
theorem WedgeOfCopies.finiteFundamentalGroup [Nonempty X] [T1Space X]
    [TotallyPathDisconnectedSpace X] [FiniteFundamentalGroupSpace L] :
    FiniteFundamentalGroupSpace (WedgeOfCopies X L) := by
  unfold WedgeOfCopies
  rw [base_eq]
  constructor
  intro z
  obtain ⟨⟨x, l⟩, rfl⟩ := Copies.mk_surjective _ z
  have := FiniteFundamentalGroupSpace.out l
  exact Finite.of_surjective _ (Copies.surjective_fundamentalGroup_fibre (basePoint X) x l)

end TopologyByExample
