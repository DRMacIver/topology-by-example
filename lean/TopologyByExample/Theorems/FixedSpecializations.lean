/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.ForbiddenTriples.Games
public import TopologyByExample.Theorems.AbelianExceptionalPoints
public import TopologyByExample.Theorems.CollectionwisePairs
import all TopologyByExample.ForbiddenTriples.Games
import all TopologyByExample.Theorems.CollectionwisePairs

/-!
# A common fixed point from an indistinguishable pair

In an abelian homeomorphism group a pair of distinct indistinguishable points
forms an orbit. Its closure in a D-space contains a closed point. If distinct
closed points have disjoint neighbourhoods, this point is unique and hence
fixed by every homeomorphism.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.AbelianExceptionalPoints

variable {X : Type*} [TopologicalSpace X] [AbelianHomeomorphismGroup X]

/-- A D-space failing T₀ has a common closed fixed point if the homeomorphism
group is abelian and distinct closed points have disjoint open neighbourhoods. -/
theorem exists_closed_fixedPoint (ht : ¬ T0Space X) (hd : VanDouwenDSpace X)
    (hsep : ∀ ⦃a b : X⦄, IsClosed ({a} : Set X) → IsClosed ({b} : Set X) → a ≠ b →
      ∃ U V : Set X, IsOpen U ∧ IsOpen V ∧ a ∈ U ∧ b ∈ V ∧ Disjoint U V) :
    ∃ p : X, IsClosed ({p} : Set X) ∧ ∀ f : X ≃ₜ X, f p = p := by
  rw [t0Space_iff_inseparable] at ht
  push Not at ht
  obtain ⟨x, y, hxy, hne⟩ := ht
  obtain ⟨p, hp, hx⟩ := ForbiddenTriples.closed_specialization X hd x
  have hxp := specializes_iff_mem_closure.mpr hx
  refine ⟨p, hp, fun f ↦ ?_⟩
  have hfx : f x ∈ ({x, y} : Set X) := by
    rw [← orbit_eq_pair hne.symm hxy]
    exact ⟨f, rfl⟩
  have hi : Inseparable x (f x) := by
    rcases hfx with h | h
    · rw [h]
    · rwa [show f x = y from h]
  have hfp : IsClosed ({f p} : Set X) := by
    simpa only [image_singleton] using f.isClosedMap _ hp
  by_contra hn
  obtain ⟨U, V, hu, hv, hU, hV, huv⟩ := hsep hfp hp hn
  exact disjoint_left.mp huv ((hxp.map f.continuous).mem_open hu hU)
    ((hi.mem_open_iff hv).mp (hxp.mem_open hv hV))

/-- Pseudonormality separates any two distinct closed singletons. -/
theorem homeomorphismFixedPoint_of_pseudonormal [PseudonormalSpace X]
    (ht : ¬ T0Space X) (hd : VanDouwenDSpace X) : HomeomorphismFixedPointProperty X := by
  have h := exists_closed_fixedPoint ht hd fun {a b} ha hb hne ↦ by
    obtain ⟨U, V, hu, hv, hU, hV, huv⟩ := PseudonormalSpace.out (countable_singleton a)
      ha hb (disjoint_singleton.mpr hne)
    exact ⟨U, V, hu, hv, hU rfl, hV rfl, huv⟩
  obtain ⟨p, -, hp⟩ := h
  exact ⟨fun f ↦ ⟨p, hp f⟩⟩

/-- Collectionwise Hausdorffness separates the closed discrete pair. -/
theorem homeomorphismFixedPoint_of_collectionwiseHausdorff [CollectionwiseHausdorffSpace X]
    (ht : ¬ T0Space X) (hd : VanDouwenDSpace X) : HomeomorphismFixedPointProperty X := by
  obtain ⟨p, -, hp⟩ := exists_closed_fixedPoint ht hd fun {_ _} ha hb ↦
    CollectionwiseHausdorffSpace.separate ha hb
  exact ⟨fun f ↦ ⟨p, hp f⟩⟩

end TopologyByExample.AbelianExceptionalPoints
