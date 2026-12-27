/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Ambient.Cardinals
public import TopologyByExample.Forcing.Cardinals.Finite

/-!
# External types and their codes in the universe

An explicit bijection with the elements of a set gives codes for subsets
and for functions. The codes here concern the ambient universe only.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.CohenSymmetry

open TransitiveModel

/-- A bijective presentation of the elements of a set. -/
structure Coding (α : Type) (a : ZFSet.{0}) where
  /-- The code of an element. -/
  enc : α → ZFSet.{0}
  /-- Distinct elements have distinct codes. -/
  inj : Function.Injective enc
  /-- Every code belongs to the set. -/
  mem : ∀ x, enc x ∈ a
  /-- Every element of the set has a code. -/
  onto : ∀ z ∈ a, ∃ x, enc x = z

namespace Coding

variable {α β : Type} {a b : ZFSet.{0}} (e : Coding α a) (d : Coding β b)

/-- Every injection presents its range. -/
def ofInjection {f : α → ZFSet.{0}} (hf : Function.Injective f) : Coding α (ZFSet.range f) :=
  ⟨f, hf, ZFSet.mem_range_self, fun _ h ↦ ZFSet.mem_range.mp h⟩

/-- Every set admits a small presentation. -/
def small (a : ZFSet.{0}) : Coding (Shrink.{0} a) a where
  enc x := ((equivShrink a).symm x).val
  inj := Subtype.val_injective.comp (equivShrink a).symm.injective
  mem x := ((equivShrink a).symm x).property
  onto z hz := ⟨equivShrink a ⟨z, hz⟩, by simp⟩

/-- Represent a subset of the type by its image. -/
def image (S : Set α) := ZFSet.range (fun x : S ↦ e.enc x.val)

/-- Read a set as a subset of the type, ignoring any extraneous elements. -/
def pre (U : ZFSet.{0}) : Set α := {x | e.enc x ∈ U}

theorem mem_image {S : Set α} {x : α} : e.enc x ∈ e.image S ↔ x ∈ S := by
  rw [image, ZFSet.mem_range]
  exact ⟨fun ⟨y, h⟩ ↦ e.inj h ▸ y.property, fun h ↦ ⟨⟨x, h⟩, rfl⟩⟩

theorem image_sub (S : Set α) : e.image S ⊆ a := by
  intro x hx
  obtain ⟨y, rfl⟩ := ZFSet.mem_range.mp hx
  exact e.mem _

theorem pre_image (S : Set α) : e.pre (e.image S) = S :=
  Set.ext fun _ ↦ e.mem_image

theorem image_pre {U : ZFSet.{0}} (hu : U ⊆ a) : e.image (e.pre U) = U := by
  apply ZFSet.ext
  intro x
  constructor
  · intro hx
    obtain ⟨y, rfl⟩ := ZFSet.mem_range.mp hx
    exact y.property
  intro hx
  obtain ⟨y, rfl⟩ := e.onto x (hu hx)
  exact e.mem_image.mpr hx


/-- Restrict a presentation to a subset. -/
def restrict (S : Set α) : Coding S (e.image S) :=
  ofInjection (f := fun x : S ↦ e.enc x.val) (e.inj.comp Subtype.val_injective)

/-- Present the entire power set. -/
def power : Coding (Set α) (powersetIn Set.univ a) :=
  ⟨e.image, Function.LeftInverse.injective e.pre_image,
    fun S ↦ mem_powersetIn_univ.mpr (e.image_sub S),
    fun U h ↦ ⟨e.pre U, e.image_pre (mem_powersetIn_univ.mp h)⟩⟩

/-- Present an arbitrary subset given by its set code. -/
def fibre (U : ZFSet.{0}) (h : U ⊆ a) : Coding (e.pre U) U :=
  (congrArg (Coding (e.pre U)) (e.image_pre h)).mp (e.restrict (e.pre U))

/-- Codes for finite sets are internally finite. -/
theorem image_finite {S : Set α} (hs : S.Finite) : IsFiniteIn Set.univ (e.image S) := by
  apply isFiniteIn_of_finite (Set.mem_univ _)
  apply (hs.image e.enc).subset
  intro z hz
  obtain ⟨x, rfl⟩ := ZFSet.mem_range.mp hz
  exact ⟨x.val, x.property, rfl⟩

/-- Internal finite sets determine ordinary finite sets. -/
theorem pre_finite {U : ZFSet.{0}} (hu : IsFiniteIn Set.univ U) : (e.pre U).Finite :=
  (IsFiniteIn.finite hu).preimage e.inj.injOn

/-- The usual presentation of the finite ordinals. -/
def naturals : Coding ℕ ZFSet.omega :=
  ⟨zfNat, zfNat_injective, zfNat_mem_omega, fun _ h ↦
    let ⟨n, he⟩ := mem_omega_iff.mp h
    ⟨n, he.symm⟩⟩

/-- Reals represented as subsets of ω. -/
def reals : Coding (Set ℕ) (powersetIn Set.univ ZFSet.omega) := naturals.power

end Coding
end TopologyByExample.Forcing.CohenSymmetry
