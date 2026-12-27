/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SubmaximalFundamental
import TopologyByExample.Theorems.DomainTheoryCore
import Mathlib.Tactic.TypeStar

/-!
# Higher homotopy of submaximal spaces

A cubical representative deforms relative to its boundary into a
finite subspace. Its specialisation order has height at most one.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology
open scoped unitInterval

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- Every finite T₁⁄₂ space is aspherical. -/
theorem THalfSpace.aspherical [Finite X] (h : THalfSpace X) : AsphericalSpace X := by
  have : TDSpace X := h.td
  have : T0Space X := t0Space_of_tdSpace
  let := specializationOrder X
  have := FiniteT0.isUpperSet_specializationOrder X
  exact FinitePoset.asphericalSpace_of_heightAtMostOne h.height

/-- Every higher homotopy group of a submaximal space is trivial. -/
theorem SubmaximalSpace.aspherical (h : SubmaximalSpace X) : AsphericalSpace X := by
  refine ⟨fun x n hn ↦ ?_⟩
  have : LocallyPathConnectedSpace I := (convex_Icc (0 : ℝ) 1).locallyPathConnectedSpace
  have hc : IsClosed (Cube.boundary (Fin n)) := by
    simp only [Cube.boundary, ofPred_exists]
    exact isClosed_iUnion_of_finite fun i ↦
      (isClosed_eq (continuous_apply i) continuous_const).union
        (isClosed_eq (continuous_apply i) continuous_const)
  have trivial (f : GenLoop (Fin n) X x) : GenLoop.Homotopic f GenLoop.const := by
    have hs : (f.val '' Cube.boundary (Fin n)).Subsingleton := by
      rintro _ ⟨p, hp, rfl⟩ _ ⟨q, hq, rfl⟩
      exact (f.property p hp).trans (f.property q hq).symm
    obtain ⟨g, hg, hh⟩ := h.finite_image_rel f.val hc hs
    let A := range g
    have : Finite A := hg
    have ht : THalfSpace A := h.tHalf.of_injective Subtype.val_injective continuous_subtypeVal
    have he (p : Fin n → I) (hp : p ∈ Cube.boundary (Fin n)) : g p = x :=
      (hh.fst_eq_snd hp).symm.trans (f.property p hp)
    have hx : x ∈ A := ⟨0, he 0 ⟨⟨0, by omega⟩, .inl rfl⟩⟩
    let a : A := ⟨x, hx⟩
    let p : GenLoop (Fin n) A a :=
      ⟨⟨_, g.continuous.codRestrict (fun y ↦ mem_range_self y)⟩,
        fun y hy ↦ Subtype.ext (he y hy)⟩
    have hz := ht.aspherical.out a n hn
    have hnull : GenLoop.Homotopic p GenLoop.const :=
      Quotient.exact (hz.elim ⟦p⟧ ⟦GenLoop.const⟧)
    change p.val.HomotopicRel (ContinuousMap.const _ a) (Cube.boundary _) at hnull
    exact hh.trans (hnull.comp_continuousMap (ContinuousMap.subtypeVal A))
  exact ⟨fun a b ↦ Quotient.inductionOn₂ a b fun p q ↦
    Quotient.sound ((trivial p).trans (trivial q).symm)⟩

end TopologyByExample
