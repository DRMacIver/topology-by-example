/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianEnds
public import TopologyByExample.Theorems.ArtinianActions
public import TopologyByExample.Theorems.PolishSpacesProperties
import Mathlib.Tactic.TypeStar

/-!
# Homeomorphisms of ordinal sums of Artinian spaces

A point cannot move between the summands, as strictly comparable points
in an Artinian space belong to distinct homeomorphism orbits. The group
is therefore the direct product of the two homeomorphism groups.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.ArtinianEnds.End

variable {Z T : Type*} [TopologicalSpace Z] [TopologicalSpace T]

private def act (f : Z ≃ₜ Z) (g : T ≃ₜ T) : End Z T → End Z T
  | low z => low (f z)
  | high t => high (g t)

private theorem continuous_act (f : Z ≃ₜ Z) (g : T ≃ₜ T) : Continuous (act f g) :=
  continuous_def.mpr fun _ hu ↦ ⟨hu.1.preimage f.continuous, hu.2.1.preimage g.continuous,
    fun t ht z ↦ hu.2.2 (g t) ht (f z)⟩

/-- The independent actions on the two summands. -/
def combine (f : Z ≃ₜ Z) (g : T ≃ₜ T) : End Z T ≃ₜ End Z T where
  toFun := act f g
  invFun := act f.symm g.symm
  left_inv := by rintro (z | t) <;> simp [act]
  right_inv := by rintro (z | t) <;> simp [act]
  continuous_toFun := continuous_act _ _
  continuous_invFun := continuous_act _ _

/-- Combine the two actions as a group homomorphism. -/
def combineHom : (Z ≃ₜ Z) × (T ≃ₜ T) →* (End Z T ≃ₜ End Z T) where
  toFun p := combine p.1 p.2
  map_one' := by apply Homeomorph.ext; rintro (z | t) <;> rfl
  map_mul' _ _ := by apply Homeomorph.ext; rintro (z | t) <;> rfl

private theorem restrict {A B : Type*} [TopologicalSpace A] [TopologicalSpace B]
    {i : A → B} (hi : IsEmbedding i) (e : B ≃ₜ B)
    (h : ∀ f : B ≃ₜ B, ∀ a, ∃ b, f (i a) = i b) :
    ∃ g : A ≃ₜ A, ∀ a, i (g a) = e (i a) := by
  choose g hg using h
  have hc (f : B ≃ₜ B) : Continuous (g f) := by
    rw [hi.continuous_iff, show i ∘ g f = f ∘ i from funext fun a ↦ (hg f a).symm]
    exact f.continuous.comp hi.continuous
  let f : A ≃ₜ A :=
    { toFun := g e
      invFun := g e.symm
      left_inv := fun a ↦ hi.injective (by rw [← hg, ← hg, e.symm_apply_apply])
      right_inv := fun a ↦ hi.injective (by rw [← hg, ← hg, e.apply_symm_apply])
      continuous_toFun := hc _
      continuous_invFun := hc _ }
  exact ⟨f, fun a ↦ (hg _ _).symm⟩

variable [ArtinianSpace Z] [ArtinianSpace T]

/-- Every homeomorphism acts separately on the two summands. -/
theorem split (e : End Z T ≃ₜ End Z T) :
    ∃ (f : Z ≃ₜ Z) (g : T ≃ₜ T), e = combine f g := by
  have hhigh (h : End Z T ≃ₜ End Z T) (t : T) : ∃ u, h (high t) = high u := by
    cases he : h (high t) with
    | high u => exact ⟨u, rfl⟩
    | low z =>
      have hrev := ArtinianSpace.reverse_specializes h (high t) (he.symm ▸ across z t)
      rw [he] at hrev
      exact (no_reverse z t hrev).elim
  have hlow (h : End Z T ≃ₜ End Z T) (z : Z) : ∃ u, h (low z) = low u := by
    cases he : h (low z) with
    | low u => exact ⟨u, rfl⟩
    | high t =>
      obtain ⟨u, hu⟩ := hhigh h.symm t
      rw [← he, h.symm_apply_apply] at hu
      contradiction
  obtain ⟨f, hf⟩ := restrict low_open.isEmbedding e hlow
  obtain ⟨g, hg⟩ := restrict high_closed.isEmbedding e hhigh
  refine ⟨f, g, Homeomorph.ext ?_⟩
  rintro (z | t)
  · exact (hf z).symm
  exact (hg t).symm

/-- The homeomorphism group of an ordinal sum of Artinian spaces is
the direct product of their groups. -/
noncomputable def actionEquiv :
    (Z ≃ₜ Z) × (T ≃ₜ T) ≃* (End Z T ≃ₜ End Z T) := by
  refine MulEquiv.ofBijective combineHom ⟨?_, ?_⟩
  · intro p q hp
    exact Prod.ext (Homeomorph.ext fun z ↦ low.inj
      (congrArg (fun e : End Z T ≃ₜ End Z T ↦ e (low z)) hp))
      (Homeomorph.ext fun t ↦ high.inj
        (congrArg (fun e : End Z T ≃ₜ End Z T ↦ e (high t)) hp))
  intro e
  obtain ⟨f, g, he⟩ := split e
  exact ⟨(f, g), he.symm⟩

/-- The group isomorphism given by the two summands. -/
theorem actions : Nonempty ((Z ≃ₜ Z) × (T ≃ₜ T) ≃* (End Z T ≃ₜ End Z T)) :=
  ⟨actionEquiv⟩

/-- Joining two rigid Artinian spaces gives another rigid space. -/
theorem rigid [RigidSpace Z] [RigidSpace T] : RigidSpace (End Z T) := by
  refine ⟨fun e ↦ ?_⟩
  obtain ⟨f, g, rfl⟩ := split e
  rw [RigidSpace.out f, RigidSpace.out g]
  apply Homeomorph.ext
  rintro (z | t) <;> rfl

end TopologyByExample.ArtinianEnds.End
