/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RayPowerBasis

/-!
# Density in closed-ray powers

The finite restrictions in any nonempty basic open set can be
met simultaneously by a constant function.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.RayPowers

open Set Topology WithUpperSet TopologicalSpace

variable {I A : Type} [LinearOrder A]

theorem hyperconnected : PreirreducibleSpace (Space I A) := by
  refine (preirreducibleSpace_iff_open_dense _).mpr fun U hu hne ↦ ?_
  obtain ⟨x, hx⟩ := hne
  refine dense_iff_inter_open.mpr fun V hv hne ↦ ?_
  obtain ⟨y, hy⟩ := hne
  exact ⟨fun i ↦ max (x i) (y i), upper hv (fun _ ↦ le_max_right _ _) hy,
    upper hu (fun _ ↦ le_max_left _ _) hx⟩

theorem constant_mem [Nonempty A] {U : Set (Space I A)} (hu : IsOpen U) (hne : U.Nonempty) :
    ∃ a : A, (fun _ ↦ toUpperSet a) ∈ U := by
  obtain ⟨x, hx⟩ := hne
  obtain ⟨F, hs⟩ := small (hu.mem_nhds hx)
  obtain ⟨b, hb⟩ := (F.finite_toSet.image (fun i ↦ ofUpperSet (x i))).bddAbove
  exact ⟨b, hs (constant_mono fun i hi ↦ hb (mem_image_of_mem _ hi))⟩

/-- An order with a countable cofinal subset. -/
def SmallCof (A : Type) [LinearOrder A] : Prop :=
  ∃ s : Set A, s.Countable ∧ ∀ a, ∃ b ∈ s, a ≤ b

theorem separable [Nonempty A] (h : SmallCof A) : SeparableSpace (Space I A) := by
  obtain ⟨s, hs, hf⟩ := h
  refine ⟨_, hs.image (fun a _ ↦ toUpperSet a), dense_iff_inter_open.mpr fun U ho hn ↦ ?_⟩
  obtain ⟨a, ha⟩ := constant_mem ho hn
  obtain ⟨b, hb, hab⟩ := hf a
  exact ⟨fun _ ↦ toUpperSet b, upper ho (fun _ ↦ hab) ha, mem_image_of_mem _ hb⟩

theorem cofinal_of_separable [Nonempty I] (h : SeparableSpace (Space I A)) : SmallCof A := by
  obtain ⟨i⟩ := ‹Nonempty I›
  obtain ⟨D, hd, hD⟩ := h.exists_countable_dense
  refine ⟨_, hd.image (fun x ↦ ofUpperSet (x i)), fun a ↦ ?_⟩
  obtain ⟨y, hy, hya⟩ := hD.exists_mem_open (coordinate i (toUpperSet a))
    ⟨fun _ ↦ toUpperSet a, le_rfl⟩
  exact ⟨_, mem_image_of_mem _ hy, hya⟩

theorem separable_iff [Nonempty I] [Nonempty A] :
    SeparableSpace (Space I A) ↔ SmallCof A :=
  ⟨cofinal_of_separable, separable⟩

end TopologyByExample.RayPowers
