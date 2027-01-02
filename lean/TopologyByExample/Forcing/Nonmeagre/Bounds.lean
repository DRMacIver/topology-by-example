/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Nonmeagre.Measures
import TopologyByExample.Forcing.Cardinals.ClosureOrdinals

/-!
# Countable initial segments of an enumeration of the reals

We adapt the bounds of `FiniteHitting` to an enumeration `F` of all reals in an
early model. Only the good entries of `F` must be met. This includes finite
good sets, which can occur because the empty list is a valid measure code.

The family `R` of potential witnesses and the enumeration belong to the model
where we take bounds. This lets us apply regularity of its first uncountable
ordinal to a definable family indexed by a countable set of the model.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Nonmeagre

open TransitiveModel SummableLaver

/-- The set `B` meets every good set appearing before `η` in `F`. -/
def Passes (F η B : ZFSet.{u}) : Prop :=
  ∀ ξ ∈ η, Good (apply F ξ) → ∃ i ∈ apply F ξ, i ∈ B

/-- Meeting the good sets listed before `η` suffices to meet `W`, for every member of `R`. -/
def Tests (R F η W : ZFSet.{u}) : Prop :=
  ∀ B ∈ R, Passes F η B → ∃ i ∈ W, i ∈ B

/-- Each good set in `V` is tested by a countable initial segment of `F`. -/
structure Tested (V : Set ZFSet.{u}) [TransitiveModel V] (R F : ZFSet.{u}) : Prop where
  /-- The family to which the tests apply. -/
  reals : R ∈ V
  /-- The enumeration providing the tests. -/
  enum : F ∈ V
  /-- A sufficient initial segment for each good set. -/
  test : ∀ W ∈ V, Good W → ∃ η ∈ aleph1In V, Tests R F η W

variable {V : Set ZFSet.{u}} [TransitiveModel V] {R F I η θ A : ZFSet.{u}}

/-- A longer initial segment still suffices. -/
theorem Tests.mono (h : Tests R F η A) (hs : η ⊆ θ) : Tests R F θ A :=
  fun B hB hp ↦ h B hB fun ξ hξ ↦ hp ξ (hs hξ)

/-- In the early model, take the initial segment ending with the given set. -/
theorem tested_of_surjection (hR : R ∈ V) (hF : F ∈ V)
    (hf : IsSurjection (aleph1In V) (powersetIn V ZFSet.omega) F) : Tested V R F := by
  refine ⟨hR, hF, fun W hW hw ↦ ?_⟩
  obtain ⟨ξ, hξ, h⟩ := hf.2 W ((mem_powersetIn omega_mem).mpr ⟨hW, hw.1⟩)
  rw [← apply_eq_of_mem (isFunction_of_isFunc hf.1) h] at hw ⊢
  exact ⟨_, isLimitOrdinal_aleph1In.2.2 _ hξ, fun _ _ hp ↦ hp ξ (ZFSet.mem_insert _ _) hw⟩

/-- Bound tests for a countable family from their individual bounds. -/
theorem tests_bound (hR : R ∈ V) (hF : F ∈ V) (hI : I ∈ V) (hc : IsCountableIn V I)
    {W : ZFSet.{u} → ZFSet.{u}} (hW : DefTerm V (fun ρ ↦ W (ρ 0)))
    (ht : ∀ i ∈ I, Good (W i) → ∃ θ ∈ aleph1In V, Tests R F θ (W i)) :
    ∃ η ∈ aleph1In V, ∀ i ∈ I, Good (W i) → Tests R F η (W i) := by
  let P (i θ) := Good (W i) → Tests R F θ (W i)
  have hd : Definable2 V P := by
    have hL := measureRows_mem (V := V)
    have hg : Definable1 V Good := by unfold Good; zfdef
    unfold P Tests Passes
    zfdef [hg, hW, hW.shift]
  have he : ∀ i ∈ I, ∃ θ ∈ aleph1In V, P i θ := by
    intro i hi
    by_cases hw : Good (W i)
    · obtain ⟨θ, hθ, h⟩ := ht i hi hw
      exact ⟨θ, hθ, fun _ ↦ h⟩
    · exact ⟨_, omega_mem_aleph1In, fun h ↦ (hw h).elim⟩
  obtain ⟨η, hη, hb⟩ := MillerReflect.regular_bound aleph1In_mem
    isRegularCardinalIn_aleph1In omega_mem_aleph1In hI hc hd he
  refine ⟨η, hη, fun i hi hw ↦ ?_⟩
  obtain ⟨θ, hθ, h⟩ := hb i hi
  exact (h hw).mono ((isOrdinal_aleph1In.mem hη).isTransitive _ hθ)

/-- One countable initial segment works for all good members of a sequence in `V`. -/
theorem Tested.uniform (h : Tested V R F) {D : ZFSet.{u}} (hD : D ∈ V) :
    ∃ η ∈ aleph1In V, ∀ n ∈ ZFSet.omega,
      Good (natSection D n) → Tests R F η (natSection D n) :=
  tests_bound h.reals h.enum omega_mem isCountableIn_omega (W := natSection D)
    (by unfold natSection sectionIn; zfdef)
    fun _ hn ↦ h.test _ (natSection_mem hD (trans omega_mem hn))

end TopologyByExample.Forcing.Nonmeagre
