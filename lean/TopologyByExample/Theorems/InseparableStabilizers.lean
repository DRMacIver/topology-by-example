/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DisconnectedStabilizers
public import TopologyByExample.Theorems.TinyBundle063
import all TopologyByExample.Theorems.DisconnectedStabilizers
import TopologyByExample.Theorems.RigidT0

/-!
# Trivial point stabilizers and transpositions

If a point has trivial stabilizer, it occurs in every pair of distinct
topologically indistinguishable points. Consequently a non-T₀ space with
such a point admits exactly one nonidentity homeomorphism.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set
open Cardinal hiding univ

namespace TopologyByExample.PointStabilizers

variable {X : Type*} [TopologicalSpace X]

/-- If some point of a non-T₀ space has trivial stabilizer, the only nonidentity
homeomorphism transposes that point with an indistinguishable partner. -/
theorem two_of_not_t0 (ht : ¬ T0Space X)
    (hn : ¬ ∀ x : X, ∃ e : X ≃ₜ X, e x = x ∧ e ≠ Homeomorph.refl X) :
    ∃ (x y : X) (g : X ≃ₜ X), x ≠ y ∧ Inseparable x y ∧ g x = y ∧ g y = x ∧
      (∀ z, z ≠ x → z ≠ y → g z = z) ∧ ∀ e : X ≃ₜ X, e = Homeomorph.refl X ∨ e = g := by
  classical
  obtain ⟨x, hx⟩ := not_forall.mp hn
  have hi := injective_of_trivial hx
  have meet {a b : X} (h : Inseparable a b) (hab : a ≠ b) : x = a ∨ x = b := by
    by_cases hxa : x = a
    · exact Or.inl hxa
    right
    by_contra hxb
    have he : RigidT0.swapHomeomorph h = Homeomorph.refl X :=
      hi (Equiv.swap_apply_of_ne_of_ne hxa hxb)
    exact hab ((Equiv.swap_apply_left a b).symm.trans
      (congrArg (fun e : X ≃ₜ X ↦ e a) he)).symm
  rw [t0Space_iff_inseparable] at ht
  push Not at ht
  obtain ⟨a, b, h, hab⟩ := ht
  obtain ⟨y, hxy, hy⟩ : ∃ y, x ≠ y ∧ Inseparable x y := by
    rcases meet h hab with rfl | rfl
    · exact ⟨b, hab, h⟩
    · exact ⟨a, hab.symm, h.symm⟩
  let g := RigidT0.swapHomeomorph hy
  have hg : g x = y := Equiv.swap_apply_left x y
  refine ⟨x, y, g, hxy, hy, hg, Equiv.swap_apply_right x y,
    fun _ ha hb ↦ Equiv.swap_apply_of_ne_of_ne ha hb, fun e ↦ ?_⟩
  have he := hy.map e.continuous
  rcases meet he (e.injective.ne hxy) with hxe | hye
  · exact Or.inl (hi hxe.symm)
  right
  apply hi
  change e x = g x
  rw [hg]
  by_contra he'
  have h' : Inseparable (e x) y := he.trans (hye ▸ hy)
  rcases meet h' he' with hx' | hx'
  · exact e.injective.ne hxy (hx'.symm.trans hye)
  exact hxy hx'

/-- An infinite homeomorphism group on a non-T₀ space has nontrivial
stabilizers at all points. -/
theorem of_not_t0 (ht : ¬ T0Space X) (hi : ¬ FiniteHomeomorphismGroup X) :
    ∀ x : X, ∃ e : X ≃ₜ X, e x = x ∧ e ≠ Homeomorph.refl X := by
  by_contra hn
  obtain ⟨_, _, _, -, -, -, -, -, h⟩ := two_of_not_t0 ht hn
  exact hi (finite_of_two h)

/-- A non-T₀ space with a trivial stabilizer has abelian homeomorphism group. -/
theorem abelian_of_not_t0 (ht : ¬ T0Space X)
    (hn : ¬ ∀ x : X, ∃ e : X ≃ₜ X, e x = x ∧ e ≠ Homeomorph.refl X) :
    AbelianHomeomorphismGroup X := by
  obtain ⟨_, _, _, -, -, -, -, -, h⟩ := two_of_not_t0 ht hn
  refine ⟨fun e f ↦ ?_⟩
  rcases h e with rfl | rfl <;> rcases h f with rfl | rfl <;> rfl

/-- On a non-T₀ space with at least three points, a trivial stabilizer
forces the homeomorphism fixed point property. -/
theorem hfpp_of_not_t0 (ht : ¬ T0Space X)
    (hn : ¬ ∀ x : X, ∃ e : X ≃ₜ X, e x = x ∧ e ≠ Homeomorph.refl X)
    (hc : 3 ≤ #X) : HomeomorphismFixedPointProperty X := by
  obtain ⟨x, y, g, hxy, -, -, -, hfix, h⟩ := two_of_not_t0 ht hn
  have hne : ({x, y}ᶜ : Set X).Nonempty := by
    by_contra hs
    have he : ({x, y} : Set X) = univ := by simpa using not_nonempty_iff_eq_empty.mp hs
    rw [← mk_univ, ← he, mk_insert (show x ∉ ({y} : Set X) from hxy), mk_singleton] at hc
    norm_num at hc
  obtain ⟨z, hz⟩ := hne
  refine ⟨fun e ↦ ⟨z, ?_⟩⟩
  rcases h e with rfl | rfl
  · rfl
  exact hfix z (fun he ↦ hz (Or.inl he)) (fun he ↦ hz (Or.inr he))

/-- In an uncountable separable countable dense homogeneous space,
every point stabilizer is nontrivial. -/
theorem of_cdh [TopologicalSpace.SeparableSpace X] [CountableDenseHomogeneousSpace X]
    (hc : ¬ Countable X) : ∀ x : X, ∃ e : X ≃ₜ X, e x = x ∧ e ≠ Homeomorph.refl X := by
  intro x
  by_contra hn
  apply hc
  apply HomeoGroups.countable_of_countable_stabilizer x
  exact (countable_singleton (Homeomorph.refl X)).mono fun e he ↦
    Classical.byContradiction fun h ↦ hn ⟨e, he, h⟩

end TopologyByExample.PointStabilizers
