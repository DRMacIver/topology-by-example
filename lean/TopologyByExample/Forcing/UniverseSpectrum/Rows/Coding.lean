/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.UniverseSpectrum.Rows.Basic
public import TopologyByExample.Forcing.UniverseSpectrum.Rows.Bounds
import TopologyByExample.Forcing.CreatureTower.Covering
import TopologyByExample.Forcing.FSRandom.Bounding

/-!
# Forcing an uncountable Q-set

The coding recipes can start from a GCH ground with a tree. A few first
add a family of Cohen reals and then use `CodeStep` over that intermediate
model. Coding gives the required power automatically. In most cells a small
splitting, bounding or covering number gives a tower as well.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.UniverseProfile.Pattern

open TransitiveModel

/-- Keep the forcing fixed so that additional conclusions from the same
iteration can be combined with the four assertions used by `coding_of_ch`. -/
@[expose] def CodeAt (x : Pattern) (sh : Bool) {M : CTM.{u}} (P : ForcingPoset M.carrier) :
    Prop :=
  ∀ G (hG : IsGeneric P G),
    (sh ↔ ¬ ExistsBinarySouslinTreeIn (M.extend P hG).carrier) ∧
    ExistsQSetIn (M.extend P hG).carrier ∧ TowerNumberEqAleph1In (M.extend P hG).carrier ∧
    x.Fits (M.extend P hG).carrier

/-- A single step producing the requested coding pattern. -/
@[expose] def CodeStep (x : Pattern) (sh : Bool) (M : CTM.{u}) : Prop :=
  ∃ P : ForcingPoset M.carrier, x.CodeAt (M := M) sh P

/-- A coding iteration available over any GCH ground with a tree. -/
@[expose] def Codes (x : Pattern) (sh : Bool) : Prop :=
  ∀ M : CTM.{u}, GCHIn M.carrier → ExistsBinarySouslinTreeIn M.carrier → x.CodeStep sh M

variable {x : Pattern} {sh : Bool} {M : CTM.{u}}

/-- A small splitting, bounding or covering number implies the missing tower entry. -/
theorem CodeAt.of_small (hsmall : x.splitting || !x.bounding || !x.covering)
    (P : ForcingPoset M.carrier) (h : ∀ G (hG : IsGeneric P G),
      (sh ↔ ¬ ExistsBinarySouslinTreeIn (M.extend P hG).carrier) ∧
      ExistsQSetIn (M.extend P hG).carrier ∧ x.Fits (M.extend P hG).carrier) :
    x.CodeAt (M := M) sh P := by
  intro G hG
  obtain ⟨ht, hQ, hx⟩ := h G hG
  refine ⟨ht, hQ, ?_, hx⟩
  simp only [Bool.or_eq_true, Bool.not_eq_true'] at hsmall
  rcases hsmall with (hs | hb) | hc
  · exact splittingNumberEqAleph1In_implies_towerNumberEqAleph1In (hx.1.mp hs)
  · exact boundingNumberEqAleph1In_implies_towerNumberEqAleph1In
      (not_not.mp fun h ↦ Bool.false_ne_true (hb ▸ hx.2.1.mpr h))
  · exact CreatureTower.towerNumberEqAleph1In_of_meagreCoveringEqAleph1In
      (not_not.mp fun h ↦ Bool.false_ne_true (hc ▸ hx.2.2.2.1.mpr h))

/-- A poset which codes a Q-set gives the profile in each extension. -/
theorem CodeAt.holds {P : ForcingPoset M.carrier} (h : x.CodeAt (M := M) sh P)
    {G : Set ZFSet.{u}} (hG : IsGeneric P G) : (x.coding sh).Holds (M.extend P hG).carrier :=
  let ⟨hT, hQ, ht, hfit⟩ := h G hG
  hfit.coding hT hQ ht

/-- Forget the explicit poset after using all its properties. -/
theorem CodeAt.step {P : ForcingPoset M.carrier} (h : x.CodeAt (M := M) sh P) :
    x.CodeStep sh M := ⟨P, h⟩

/-- A single coding step when one of the three numbers is small. -/
theorem CodeStep.of_small (hsmall : x.splitting || !x.bounding || !x.covering)
    (P : ForcingPoset M.carrier) (h : ∀ G (hG : IsGeneric P G),
      (sh ↔ ¬ ExistsBinarySouslinTreeIn (M.extend P hG).carrier) ∧
      ExistsQSetIn (M.extend P hG).carrier ∧ x.Fits (M.extend P hG).carrier) :
    x.CodeStep sh M := (CodeAt.of_small hsmall P h).step

/-- A code step over CH always gives a proper extension. -/
theorem CodeStep.uniform (h : x.CodeStep sh M) (hCH : CHIn M.carrier) :
    (x.coding sh).Next M := by
  obtain ⟨P, hP⟩ := h
  exact coding_of_ch M P hCH hP

/-- Realise a coding recipe over any of the common grounds. -/
theorem Codes.uniform (h : x.Codes.{u} sh) : UniformlyPresented.{u} (x.coding sh) := by
  apply CTM.Builds.single
  rintro M ⟨hg, ht⟩
  exact (h M hg ht).uniform (gchIn_implies_chIn hg)

end TopologyByExample.Forcing.UniverseProfile.Pattern
