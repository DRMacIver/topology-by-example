/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.FiniteClopenTests
import TopologyByExample.Theorems.LeafBundle001
public import TopologyByExample.Theorems.ArtinianConstructions
import Mathlib.Topology.Connected.LocallyPathConnected

/-!
# An invariant component of an infinite abelian action

An infinite group acting on finitely many clopen sets has a nonidentity
element preserving every clopen set. Restrict that element to the component
of a moved point and extend by the identity outside. Commutativity forces
every homeomorphism to preserve this component.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set TopologicalSpace

namespace TopologyByExample.AbelianHomeomorphismGroup

variable {X : Type*} [TopologicalSpace X]

private theorem action_kernel [Finite (Clopens X)] (hi : ¬ FiniteHomeomorphismGroup X) :
    ∃ (p : X) (g : X ≃ₜ X), g p ≠ p ∧
      ∀ U : Set X, IsClopen U → ∀ x, g x ∈ U ↔ x ∈ U := by
  let t (f : X ≃ₜ X) (U : Clopens X) : Clopens X := ⟨f ⁻¹' ↑U, U.isClopen.preimage f.continuous⟩
  have hn : ¬ Function.Injective t := fun h ↦ hi ⟨Finite.of_injective t h⟩
  rw [Function.Injective] at hn
  push Not at hn
  obtain ⟨f, g, he, hne⟩ := hn
  obtain ⟨x, hx⟩ := not_forall.mp (fun h ↦ hne (Homeomorph.ext h))
  refine ⟨f x, f.symm.trans g, ?_, ?_⟩
  · simpa using Ne.symm hx
  intro U hu y
  obtain ⟨z, rfl⟩ := f.surjective y
  have h : f z ∈ U ↔ g z ∈ U := Set.ext_iff.mp
    (congrArg (fun a : Clopens X ↦ (a : Set X)) (congrFun he ⟨U, hu⟩)) z
  simpa using h.symm

private theorem supported {U : Set X} (hu : IsClopen U) (g : X ≃ₜ X)
    (hg : ∀ x, g x ∈ U ↔ x ∈ U) :
    ∃ k : X ≃ₜ X, (∀ x ∈ U, k x = g x) ∧ ∀ x ∉ U, k x = x := by
  classical
  let m (e : X ≃ₜ X) (x : X) := if x ∈ U then e x else x
  have cont (e : X ≃ₜ X) : Continuous (m e) := by
    refine Continuous.if (fun x h ↦ ?_) e.continuous continuous_id
    change x ∈ frontier U at h
    rw [hu.frontier_eq] at h
    exact h.elim
  have hs (x : X) : g.symm x ∈ U ↔ x ∈ U := by simpa using (hg (g.symm x)).symm
  let k : X ≃ₜ X := {
    toFun := m g
    invFun := m g.symm
    left_inv := fun x ↦ by by_cases h : x ∈ U <;> simp [m, h, hg]
    right_inv := fun x ↦ by by_cases h : x ∈ U <;> simp [m, h, hs]
    continuous_toFun := cont g
    continuous_invFun := cont g.symm
  }
  exact ⟨k, fun x hx ↦ ite_eq_left hx, fun x hx ↦ ite_eq_right hx⟩

variable [ArtinianSpace X] [AbelianHomeomorphismGroup X]

/-- If the full homeomorphism group is infinite abelian, some path
component is invariant under the whole group. -/
theorem invariant_piece (hi : ¬ FiniteHomeomorphismGroup X) :
    ∃ p : X, ∀ f : X ≃ₜ X, f p ∈ pathComponent p := by
  have := ArtinianSpace.fgHomology (X := X)
  have := IndependentProjection.finiteClopens_of_fg X
  have := ArtinianSpace.alexandrov (X := X)
  obtain ⟨p, g, hn, hg⟩ := action_kernel hi
  have hu := IsClopen.pathComponent p
  obtain ⟨k, hk, he⟩ := supported hu g (hg _ hu)
  refine ⟨p, fun f ↦ ?_⟩
  by_contra hp
  have e : k (f p) = f (k p) :=
    congrArg (fun d : X ≃ₜ X ↦ d p) (AbelianHomeomorphismGroup.out f k)
  rw [he _ hp, hk _ (mem_pathComponent_self p)] at e
  exact hn (f.injective e.symm)

/-- Fixed points on all the path components suffice for an infinite
abelian homeomorphism group. -/
theorem fixed_of_pieces (hi : ¬ FiniteHomeomorphismGroup X)
    (h : ∀ p : X, HomeomorphismFixedPointProperty (pathComponent p)) :
    HomeomorphismFixedPointProperty X := by
  obtain ⟨p, hp⟩ := invariant_piece hi
  refine ⟨fun f ↦ ?_⟩
  have he := (f.image_pathComponent p).trans (pathComponent_congr (hp f))
  let d := (f.image (pathComponent p)).trans (Homeomorph.setCongr he)
  obtain ⟨q, hq⟩ := (h p).out d
  exact ⟨q, congrArg Subtype.val hq⟩

end TopologyByExample.AbelianHomeomorphismGroup
