/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Separation.Dichotomy
public import TopologyByExample.Theorems.Transversal.Separation.Frechet
public import TopologyByExample.Theorems.Transversal.Separation.Subspace

/-!
# The generated-ideal criterion on a punctured space

For a countable Fréchet–Urysohn T₁ space one can work at a point
with the two ideals on the complement of that point. Either one
being generated suffices for the two local dichotomies.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set

namespace TopologyByExample.Alpha.Transversal.Separation

variable {X : Type*} [TopologicalSpace X] [FrechetUrysohnSpace X] [T1Space X]
  {x : X} {D : Set X}

/-- On countable supports omitting the centre, separation from the full
orthogonal is necessary and sufficient for the countable network. -/
theorem separated_orth_iff_network (hd : D.Countable) (hx : x ∉ D) :
    CountablySeparated (converging x D) (orth (converging x D)) ↔
      ∃ L : Set (Set X), L.Countable ∧ NetworkOn x D L := by
  rw [← avoiding_eq_orth_converging hx]
  exact separated_iff_network hd

/-- Generation of either of the two topologically defined families suffices
for separation when the centre is outside the support. -/
theorem separated_of_generated_frechet (hx : x ∉ D)
    (hg : Generated (converging x D) ∨ Generated (avoiding x D)) :
    CountablySeparated (converging x D) (avoiding x D) := by
  rw [avoiding_eq_orth_converging hx] at hg ⊢
  exact separated_of_generated hg

variable [Countable X]

/-- Countable cs*-character is equivalent to countable separation of the
converging ideal on each punctured support from its orthogonal. -/
theorem countableCsStar_iff_separated_orth :
    CountableCsStar X ↔ ∀ x : X, CountablySeparated
      (converging x ({x}ᶜ : Set X)) (orth (converging x ({x}ᶜ : Set X))) := by
  rw [countableCsStar_iff_punctured]
  apply forall_congr'
  intro x
  rw [avoiding_eq_orth_converging (show x ∉ ({x}ᶜ : Set X) from fun h ↦ h rfl)]

/-- At one point a generated ideal on the punctured support supplies a
single countable network on every support. -/
theorem network_of_generated_punctured
    (hg : Generated (converging x ({x}ᶜ : Set X)) ∨ Generated (avoiding x ({x}ᶜ : Set X))) :
    ∃ L : Set (Set X), L.Countable ∧ ∀ D : Set X, NetworkOn x D L := by
  obtain ⟨L, hl, hw⟩ := network_of_separated (to_countable _)
    (separated_of_generated_frechet (show x ∉ ({x}ᶜ : Set X) from fun h ↦ h rfl) hg)
  exact ⟨L, hl, network_of_punctured hw⟩

/-- The punctured criterion gives both dichotomies at the specified point. -/
theorem transversal_of_generated_punctured
    (hg : Generated (converging x ({x}ᶜ : Set X)) ∨ Generated (avoiding x ({x}ᶜ : Set X))) :
    FullAt x ∧ PartialAt x := by
  obtain ⟨L, hl, hw⟩ := network_of_generated_punctured hg
  exact transversal_of_network fun D _ _ ↦ ⟨L, hl, hw D⟩

/-- If either ideal is generated at each point, the space has countable
cs*-character. -/
theorem countableCsStar_of_generated_punctured
    (hg : ∀ x : X, Generated (converging x ({x}ᶜ : Set X)) ∨
      Generated (avoiding x ({x}ᶜ : Set X))) : CountableCsStar X :=
  countableCsStar_iff_punctured.mpr fun x ↦
    separated_of_generated_frechet (fun h ↦ h rfl) (hg x)

/-- The two global dichotomies for the punctured criterion. -/
theorem dichotomies_of_generated_punctured
    (hg : ∀ x : X, Generated (converging x ({x}ᶜ : Set X)) ∨
      Generated (avoiding x ({x}ᶜ : Set X))) :
    FullTransversalDichotomy X ∧ PartialTransversalDichotomy X :=
  (countableCsStar_of_generated_punctured hg).transversal

end TopologyByExample.Alpha.Transversal.Separation
