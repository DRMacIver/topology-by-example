/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaControl.Cover
public import TopologyByExample.Theorems.AlphaControl.Patches
import all TopologyByExample.Theorems.AlphaProperties

/-!
# Countably many finite subdivisions suffice

Refine the parameter patch of a region so that its next coordinate is
fixed and one prescribed point belongs to every coded set. For each
finite collection of possible patches keep just one subdivision using
it. This countable choice works even on an uncountable support.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set

namespace TopologyByExample.Alpha.Control

/-- Part of the support paired with a patch of codes. -/
abbrev Region (X : Type*) := Set X × Set Param

variable {X : Type*} [TopologicalSpace X] {x : X} {D : Set X}
    {B : Param → Set X} {s : Region X}

/-- A region has a cylinder coding all countable converging sets on its part. -/
def Valid (x : X) (D : Set X) (B : Param → Set X) (s : Region X) : Prop :=
  s.1 ⊆ D ∧ s.2 ∈ patches ∧ Codes x B s.1 s.2

/-- The part missed by a proposed subdivision. -/
def gap (s : Region X) (F : Set (Region X)) := s.1 \ ⋃ t ∈ F, t.1

/-- A finite family of valid regions covering the original part up to a test. -/
def Subdivision (x : X) (D : Set X) (B : Param → Set X) (s : Region X)
    (F : Set (Region X)) : Prop :=
  F.Finite ∧ (∀ t ∈ F, Valid x D B t) ∧ gap s F ∈ Tests.testFamily x D

/-- A refinement fixing the next coordinate and ensuring inclusion of z. -/
def Refines (B : Param → Set X) (s : Region X) (n : ℕ) (z : X) (V : Set Param) : Prop :=
  V ⊆ s.2 ∧ Fixes n V ∧ ∀ p ∈ V, z ∈ B p

/-- After prescribing one point in a region, decompose its part using
only finitely many smaller cylinders, each of which forces inclusion of
that point. -/
theorem Valid.refine (hs : Valid x D B s) (h : Diagonals x D)
    (ho : ∀ z ∈ D, IsOpen {p | z ∈ B p}) (n : ℕ) {z : X} (hz : z ∈ s.1) :
    ∃ F, Subdivision x D B s F ∧ ∀ V ∈ Prod.snd '' F, Refines B s n z V := by
  let U := {V ∈ patches | Refines B s n z V}
  have hu : U.Countable := countable_patches.mono (fun _ hv ↦ hv.1)
  have hc : Codes x B s.1 (⋃₀ U) := by
    intro A ha hA hl
    have hi : Converges x (insert z A) := by
      intro W hw
      refine ((hl W hw).insert z).subset ?_
      rintro y ⟨rfl | hy, hy'⟩
      · exact mem_insert _ _
      exact mem_insert_of_mem _ ⟨hy, hy'⟩
    obtain ⟨p, hp, hpa⟩ := hs.2.2 _ (insert_subset hz ha) (hA.insert z) hi
    obtain ⟨V, hv, hsub, hf, hpv⟩ := patch_inside
      ((open_patch hs.2.1).inter (ho z (hs.1 hz))) ⟨hp, hpa (mem_insert _ _)⟩ n
    exact ⟨p, ⟨V, ⟨hv, hsub.trans inter_subset_left, hf,
      fun _ hq ↦ (hsub hq).2⟩, hpv⟩, (subset_insert _ _).trans hpa⟩
  obtain ⟨F, hfin, hF, ht⟩ := h.subdivision hs.1 hu hc
  refine ⟨F, ⟨hfin, fun t h ↦ ?_, ht⟩, ?_⟩
  · obtain ⟨hsub, hv, hc⟩ := hF t h
    exact ⟨hsub.trans hs.1, hv.1, hc⟩
  rintro _ ⟨t, h, rfl⟩
  exact (hF t h).2.1.2

/-- Retain one subdivision per finite collection of cylinders. -/
theorem countable_subdivisions (x : X) (D : Set X) (B : Param → Set X) (s : Region X) :
    ∃ L : Set (Set (Region X)), L.Countable ∧
      (∀ F ∈ L, Subdivision x D B s F) ∧
      ∀ F, Subdivision x D B s F → ∃ G ∈ L, Prod.snd '' G = Prod.snd '' F := by
  let T := {U : Set (Set Param) | ∃ F, Subdivision x D B s F ∧ Prod.snd '' F = U}
  have ht : T.Countable := by
    refine (countable_ofPred_finite_subset countable_patches).mono ?_
    rintro _ ⟨F, hf, rfl⟩
    refine ⟨hf.1.image _, ?_⟩
    rintro _ ⟨t, h, rfl⟩
    exact (hf.2.1 t h).2.1
  choose! R hr he using fun U (h : U ∈ T) ↦
    (show ∃ F, Subdivision x D B s F ∧ Prod.snd '' F = U from h)
  refine ⟨R '' T, ht.image _, ?_, fun F hf ↦ ?_⟩
  · rintro _ ⟨U, h, rfl⟩
    exact hr U h
  have hu : Prod.snd '' F ∈ T := ⟨F, hf, rfl⟩
  exact ⟨_, mem_image_of_mem _ hu, he _ hu⟩

end TopologyByExample.Alpha.Control
