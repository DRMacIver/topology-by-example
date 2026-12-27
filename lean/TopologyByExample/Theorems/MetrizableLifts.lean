/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Connectedness
public import Mathlib.AlgebraicTopology.FundamentalGroupoid.FundamentalGroup
public import Mathlib.Topology.Metrizable.Basic
import Mathlib.Topology.Metrizable.Uniformity
import Mathlib.Tactic.TypeStar

/-!
# Lifting from closed subspaces of metrizable spaces

A map with relative lifting for metrizable domains lifts paths with fixed
endpoints. It also lifts relative homotopies between given lifts agreeing on
the fixed subset. Consequently it induces bijections on path classes and
isomorphisms of fundamental groups.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace Function
open scoped unitInterval

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- For maps from a metrizable domain, any prescribed lift on a closed subset
extends to a lift of the whole map. Values of the prescription off the closed
subset are irrelevant. -/
def LiftsMetrizablePairs (f : C(X, Y)) : Prop :=
  ∀ {Z : Type} [TopologicalSpace Z] [MetrizableSpace Z] {A : Set Z}, IsClosed A →
    ∀ {g : Z → Y}, Continuous g → ∀ {v : Z → X}, ContinuousOn v A →
      (∀ z ∈ A, f (v z) = g z) →
      ∃ u : Z → X, Continuous u ∧ (∀ z, f (u z) = g z) ∧ EqOn u v A

namespace LiftsMetrizablePairs

variable {f : C(X, Y)} (hf : LiftsMetrizablePairs f)

include hf

/-- A path lifts with any choice of endpoints over its two endpoints. -/
theorem path {a b : X} (p : Path (f a) (f b)) :
    ∃ q : Path a b, q.map f.continuous = p := by
  let v : I → X := fun t ↦ if t = 0 then a else b
  have hA : IsClosed ({0, 1} : Set I) := ((finite_singleton _).insert _).isClosed
  have hv : ContinuousOn v ({0, 1} : Set I) := by
    rw [show ({0, 1} : Set I) = {0} ∪ {1} from rfl]
    exact (continuousOn_singleton v _).union_of_isClosed (continuousOn_singleton v _)
      isClosed_singleton isClosed_singleton
  have he (t : I) (ht : t ∈ ({0, 1} : Set I)) : f (v t) = p t := by
    rcases ht with rfl | rfl <;> simp [v]
  obtain ⟨u, hu, hp, hb⟩ := hf hA p.continuous hv he
  have h0 : u 0 = a := by simpa [v] using hb (show (0 : I) ∈ ({0, 1} : Set I) from .inl rfl)
  have h1 : u 1 = b := by simpa [v] using hb (show (1 : I) ∈ ({0, 1} : Set I) from .inr rfl)
  exact ⟨⟨⟨u, hu⟩, h0, h1⟩, Path.ext (funext hp)⟩

/-- Path preconnectedness lifts. -/
theorem pathPreconnectedSpace [PathPreconnectedSpace Y] : PathPreconnectedSpace X := by
  constructor
  intro a b
  obtain ⟨p⟩ := PathPreconnectedSpace.joined (f a) (f b)
  obtain ⟨q, -⟩ := hf.path p
  exact ⟨q⟩

/-- Lift a relative homotopy, prescribing both ends and fixing the given closed subset. -/
theorem homotopyRel {Z : Type} [TopologicalSpace Z] [MetrizableSpace Z] {A : Set Z}
    (ha : IsClosed A) {u v : C(Z, X)} (he : EqOn u v A)
    (H : (f.comp u).HomotopyRel (f.comp v) A) :
    ∃ G : u.HomotopyRel v A, ∀ z, f (G z) = H z := by
  let B : Set (I × Z) := {z | z.1 = 0} ∪ Prod.snd ⁻¹' A
  let D : Set (I × Z) := {z | z.1 = 1}
  have hb : IsClosed B :=
    (isClosed_eq continuous_fst continuous_const).union (ha.preimage continuous_snd)
  have hd : IsClosed D := isClosed_eq continuous_fst continuous_const
  let w (z : I × Z) := if z.1 = 1 then v z.2 else u z.2
  have h₀ : EqOn w (u ∘ Prod.snd) B := by
    intro z hz
    change (if z.1 = 1 then v z.2 else u z.2) = u z.2
    rcases hz with h | h
    · simp [show z.1 = 0 from h]
    simp [he h]
  have h₁ : EqOn w (v ∘ Prod.snd) D := fun _ hz ↦ ite_eq_left hz
  have hw : ContinuousOn w (B ∪ D) :=
    ((u.continuous.comp continuous_snd).continuousOn.congr h₀).union_of_isClosed
      ((v.continuous.comp continuous_snd).continuousOn.congr h₁) hb hd
  have hh (z : I × Z) (hz : z ∈ B ∪ D) : f (w z) = H z := by
    rcases z with ⟨t, x⟩
    rcases hz with hz | hz
    · rw [h₀ hz]
      rcases hz with h | h
      · change t = 0 at h
        rw [h]
        exact (H.apply_zero x).symm
      exact (H.eq_fst t h).symm
    rw [h₁ hz]
    change t = 1 at hz
    rw [hz]
    exact (H.apply_one x).symm
  obtain ⟨g, hg, hfg, hgw⟩ := hf (hb.union hd) H.continuous hw hh
  refine ⟨{
    toContinuousMap := ⟨g, hg⟩
    map_zero_left := fun x ↦ ?_
    map_one_left := fun x ↦ ?_
    prop' := fun t x hx ↦ ?_
  }, hfg⟩
  · have h : ((0 : I), x) ∈ B := .inl rfl
    exact (hgw (.inl h)).trans (h₀ h)
  · have h : ((1 : I), x) ∈ D := rfl
    exact (hgw (.inr h)).trans (h₁ h)
  · have h : (t, x) ∈ B := .inr hx
    exact (hgw (.inl h)).trans (h₀ h)

/-- Relative homotopies lift when the maps already agree on the fixed subset. -/
theorem homotopicRel {Z : Type} [TopologicalSpace Z] [MetrizableSpace Z] {A : Set Z}
    (ha : IsClosed A) {u v : C(Z, X)} (he : EqOn u v A)
    (H : (f.comp u).HomotopicRel (f.comp v) A) : u.HomotopicRel v A := by
  obtain ⟨H⟩ := H
  obtain ⟨G, -⟩ := hf.homotopyRel ha he H
  exact ⟨G⟩

/-- The induced map on homotopy classes of paths with fixed endpoints is bijective. -/
theorem paths_bijective (a b : X) :
    Bijective (fun p : Path.Homotopic.Quotient a b ↦ p.map f) := by
  constructor
  · intro x y
    refine Quotient.inductionOn₂ x y fun p q h ↦ ?_
    apply Quotient.sound
    have he : EqOn p.toContinuousMap q.toContinuousMap ({0, 1} : Set I) := by
      rintro _ (rfl | rfl)
      · exact p.source.trans q.source.symm
      exact p.target.trans q.target.symm
    exact hf.homotopicRel ((finite_singleton _).insert _).isClosed he
      (Quotient.exact h)
  · intro x
    refine Quotient.inductionOn x fun p ↦ ?_
    obtain ⟨q, rfl⟩ := hf.path p
    exact ⟨⟦q⟧, rfl⟩

/-- The induced homomorphism on fundamental groups is an isomorphism. -/
noncomputable def fundamentalGroupEquiv (x : X) :
    FundamentalGroup X x ≃* FundamentalGroup Y (f x) := by
  refine MulEquiv.ofBijective (FundamentalGroup.map f x) ⟨?_, ?_⟩
  · rintro ⟨a⟩ ⟨b⟩ hab
    exact congrArg FundamentalGroup.fromPath ((hf.paths_bijective x x).injective
      (a₁ := a) (a₂ := b) (congrArg FundamentalGroup.toPath hab))
  rintro ⟨a⟩
  obtain ⟨p, hp⟩ := (hf.paths_bijective x x).surjective a
  exact ⟨FundamentalGroup.fromPath p, congrArg FundamentalGroup.fromPath hp⟩

end LiftsMetrizablePairs

end TopologyByExample
