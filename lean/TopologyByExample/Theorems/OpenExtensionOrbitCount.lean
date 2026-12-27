/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HomeomorphismGroupOperators
public import Mathlib.SetTheory.Cardinal.NatCard
public import Mathlib.SetTheory.Cardinal.Continuum

/-!
# Counting orbits and points of the open extension

The added point is fixed. On the remaining points the homeomorphism orbits
are exactly the old ones.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.HomeoGroups

open Function

variable {X : Type*} [TopologicalSpace X]

private abbrev Orbits (Y : Type*) [TopologicalSpace Y] := Quotient (homeoOrbitSetoid Y)

private def extendOrbit : Orbits X → Orbits (OpenExtension X) :=
  Quotient.lift (fun x ↦ Quotient.mk _ (OpenExtension.some x)) <| by
    rintro a b ⟨f, hf⟩
    exact Quotient.sound ⟨openExtensionLift f, congrArg OpenExtension.some hf⟩

private theorem extendOrbit_injective : Injective (extendOrbit (X := X)) := by
  intro a b
  induction a using Quotient.inductionOn with
  | _ x =>
    induction b using Quotient.inductionOn with
    | _ y =>
      intro h
      obtain ⟨g, hg⟩ := Quotient.exact h
      refine Quotient.sound ⟨openExtensionHomeoEquiv g, OpenExtension.some_injective ?_⟩
      have e : g = openExtensionLift (openExtensionHomeoEquiv g) :=
        (openExtensionHomeoEquiv.symm_apply_apply g).symm
      rw [e] at hg
      exact hg

private def adjoin : Option (Orbits X) → Orbits (OpenExtension X)
  | none => Quotient.mk _ OpenExtension.point
  | some a => extendOrbit a

private theorem adjoin_bijective : Bijective (adjoin (X := X)) := by
  have hne (a : Orbits X) : adjoin none ≠ adjoin (some a) := by
    induction a using Quotient.inductionOn with
    | _ x =>
      intro h
      obtain ⟨g, hg⟩ := Quotient.exact h
      exact OpenExtension.point_ne_some x ((openExtension_fixes_point g).symm.trans hg)
  constructor
  · rintro (_ | a) (_ | b) h
    · rfl
    · exact (hne b h).elim
    · exact (hne a h.symm).elim
    · exact congrArg some (extendOrbit_injective h)
  · intro q
    obtain ⟨x, rfl⟩ := Quotient.exists_rep q
    cases x with
    | point => exact ⟨none, rfl⟩
    | coe x => exact ⟨some (Quotient.mk _ x), rfl⟩

/-- The orbit space of the open extension has one extra point. -/
noncomputable def openExtensionOrbitEquiv :
    Option (Quotient (homeoOrbitSetoid X)) ≃
      Quotient (homeoOrbitSetoid (OpenExtension X)) :=
  Equiv.ofBijective _ adjoin_bijective

/-- An open extension increases a finite orbit count by one. -/
theorem openExtension_orbit_count [h : FinitelyManyOrbitsSpace X] :
    Nat.card (Quotient (homeoOrbitSetoid (OpenExtension X))) =
      Nat.card (Quotient (homeoOrbitSetoid X)) + 1 := by
  have : Finite (Quotient (homeoOrbitSetoid X)) := h.out
  rw [← Nat.card_congr openExtensionOrbitEquiv, Finite.card_option]

end TopologyByExample.HomeoGroups

namespace TopologyByExample.OpenExtension

open Cardinal

/-- Adding one point preserves and reflects the cardinality of an infinite target. -/
theorem cardinal_iff {X : Type*} {κ : Cardinal} (hκ : ℵ₀ ≤ κ) :
    #(OpenExtension X) = κ ↔ #X = κ := by
  rw [OpenExtension, mk_option]
  refine ⟨fun h ↦ ?_, fun h ↦ by rw [h, add_one_eq hκ]⟩
  have hx : ℵ₀ ≤ #X := by
    by_contra! hlt
    exact (add_lt_aleph0 hlt one_lt_aleph0).not_ge (h.symm ▸ hκ)
  rwa [add_one_eq hx] at h

/-- Adding one point preserves and reflects cardinality two to the continuum. -/
theorem powerContinuum_iff {X : Type*} :
    #(OpenExtension X) = 2 ^ 𝔠 ↔ #X = 2 ^ 𝔠 :=
  cardinal_iff (aleph0_le_continuum.trans (cantor _).le)

end TopologyByExample.OpenExtension
