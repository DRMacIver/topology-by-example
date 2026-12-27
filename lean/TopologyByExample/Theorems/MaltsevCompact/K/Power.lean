/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MaltsevCompact.K.PolynomialIndex

/-!
# Clearing negative powers on the equator

Multiplication by z^n changes the target by the n-th character twist.
This is itself a polynomial transition. Consequently the correction to
the reduced class lies in the image of Bott.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.MaltsevCompact.K

variable {G : Type} [Group G] {X : Base G} {E F : Bundle X} {χ : G →* Circle}

/-- The monomial z^n acting on a bundle. -/
def monomial (χ : G →* Circle) (E : Bundle X) (n : ℕ) : Poly χ E (E.twist (χ ^ n)) where
  a _ := LinearMap.proj n
  cont := (continuous_apply n).comp continuous_snd
  maps _ _ h := h n
  equiv g x u _ := by
    change (χ g : ℂ)^n • E.V.act g (u n) = ((χ ^ n) g : ℂ) • E.V.act g (u n)
    rw [MonoidHom.pow_apply, Circle.coe_pow]

/-- Clutch by a nonnegative power of the circle variable. -/
def power (χ : G →* Circle) (E : Bundle X) (n : ℕ) : Clutch χ E (E.twist (χ ^ n)) :=
  Bridge.ofMono (monomial χ E n).rim
    (fun p _ _ h ↦ (smul_eq_zero.mp h).resolve_left (pow_ne_zero n p.2.coe_ne_zero))
    (fun _ ↦ rfl)

theorem power_apply (χ : G →* Circle) (E : Bundle X) (n : ℕ) (x : X) (z : Circle) (v : E.V) :
    (power χ E n).f.a (x,z) v = (z : ℂ)^n • v := rfl

theorem power_index (χ : G →* Circle) (E : Bundle X) (n : ℕ) :
    ∃ c : K₀ X, symbol (power χ E n) = bott χ c := by
  have h : (monomial χ E n).Degree n := fun _ _ _ he ↦ he n le_rfl
  obtain ⟨P, -, e⟩ := (monomial χ E n).index h (a := power χ E n) (fun _ _ _ _ ↦ rfl)
  exact ⟨_, e⟩

/-- Multiply an equatorial isomorphism by z^n. -/
def clear (a : Clutch χ E F) (n : ℕ) : Clutch χ E (F.twist (χ ^ n)) :=
  a.trans (power χ F n)

theorem clear_apply (a : Clutch χ E F) (n : ℕ) (x : X) (z : Circle) (v : E.V) :
    (clear a n).f.a (x,z) v = (z : ℂ)^n • a.f.a (x,z) v := rfl

end TopologyByExample.MaltsevCompact.K
