/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.Mandate
public import TopologyByExample.Forcing.TreePoset.Definable

/-!
# The common branch requirement for both kinds of guesses

Use ordinary letters (i,t) with the first uncountable ordinal
and the tree itself as the two reserved indices. The empty
letter at zero selects the stationary ideal requirement.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.TightIteration

open TransitiveModel TreePoset StageChoice ProperIteration

variable {V : Set ZFSet.{u}} [TransitiveModel V] {H K N α β θ x y z A B f : ZFSet.{u}}
  {t s r w : ∀ (V : Set ZFSet.{u}) [TransitiveModel V], (ℕ → ZFSet.{u}) → ZFSet.{u}}


/-- An arbitrary letter at a column of the argument. -/
def letter (x a l : ZFSet.{u}) := ZFSet.pair (ZFSet.pair ∅ a) l ∈ x

/-- One incidence in the argument. -/
def bit (x a i t : ZFSet.{u}) := letter x a (ZFSet.pair i t)

/-- The flag distinguishing the two types of argument. -/
def flag (x : ZFSet.{u}) := letter x ∅ ∅

/-- The incidence is witnessed on the branch h. -/
def onPath (h x a i : ZFSet.{u}) := ∃ t ∈ h, bit x a i t

/-- The domain on the branch has a stationary subset whose initial
segments are almost contained in assigned columns. -/
def Positive (V : Set ZFSet.{u}) [TransitiveModel V] (h x T : ZFSet.{u}) :=
  ∃ E ∈ V, IsStationaryIn V E ∧ (∀ i ∈ E, onPath h x ∅ i) ∧ ∀ δ ∈ aleph1In V,
    ∃ a ∈ V, onPath h x a (aleph1In V) ∧ ∃ F ∈ V, IsFiniteIn V F ∧
      ∀ i ∈ E, i ∈ δ → i ∉ F → bit x a i T

/-- Uncountably many active columns are isolated from one another. -/
def Scattered (V : Set ZFSet.{u}) [TransitiveModel V] (h x T : ZFSet.{u}) :=
  ∃ A ∈ V, ¬ IsCountableIn V A ∧ ∀ a ∈ A, bit x a (aleph1In V) T ∧
    ∃ i ∈ aleph1In V, onPath h x a i ∧ ∀ b ∈ A, onPath h x b i → b = a

/-- Branch requirement after the two steps. -/
def Effect (V : Set ZFSet.{u}) [TransitiveModel V] (h x : ZFSet.{u}) :=
  ∀ T ∈ V, ZFSet.pair ∅ T ∈ x →
    (flag x → Positive V h x T) ∧ (¬ flag x → Scattered V h x T)

/-- Stationarity is uniform. -/
theorem stationary_test (ht : Term t) :
    Uniform fun V _ ρ ↦ IsStationaryIn V (t V ρ) := by
  apply ht.bind (P := fun V _ ρ ↦ IsStationaryIn V (ρ 0))
  unfold IsStationaryIn IsClubIn
  udef

/-- Uniformity of the positive alternative. -/
theorem positive_test (ht : Term t) (hs : Term s) (hr : Term r) :
    Uniform fun V _ ρ ↦ Positive V (t V ρ) (s V ρ) (r V ρ) := by
  apply ternary (F := fun V _ ↦ Positive V) _ ht hs hr
  unfold Positive onPath bit letter
  udef [stationary_test]

/-- Uniformity of the discrete incidence requirement. -/
theorem scattered_test (ht : Term t) (hs : Term s) (hr : Term r) :
    Uniform fun V _ ρ ↦ Scattered V (t V ρ) (s V ρ) (r V ρ) := by
  apply ternary (F := fun V _ ↦ Scattered V) _ ht hs hr
  unfold Scattered onPath bit letter
  udef

/-- One formula giving both effects. -/
theorem effect_formula : ∃ φ, Interprets.{u} φ Effect := by
  apply interprets
  unfold Effect flag letter
  udef [positive_test, scattered_test]

end TopologyByExample.Forcing.TightIteration
