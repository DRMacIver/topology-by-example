/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LinkedTracks
public import TopologyByExample.Theorems.SignLimits
public import TopologyByExample.Theorems.AlephOneCozero
import Mathlib.Topology.Connected.Clopen

/-!
# Linked tracks with sign separation

Choose a connected operation admitting sign separators and realise it by
a space of linked tracks. The space has exactly two to the aleph one
points and separates cozero sets by zero sets, but is not normal.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Cardinal

namespace TopologyByExample.SignLimitTracks

open LinkedTracks

/-- The index set of the chosen operation. -/
def J : Type := SignLimits.exists_data.choose

/-- The set of labels. -/
def X : Type := SignLimits.exists_data.choose_spec.choose

/-- The chosen free ultrafilter. -/
def D : Ultrafilter J := SignLimits.exists_data.choose_spec.choose_spec.choose

/-- The limit operation with connectedness and sign separation. -/
def data : SignLimits.Data J D X :=
  Classical.choice SignLimits.exists_data.choose_spec.choose_spec.choose_spec.2.2

/-- The linked tracks associated to all families of labels. -/
abbrev Space := Via D data.lim

instance : Nonempty X := by
  obtain ⟨_, _, x, _⟩ := data.varied
  exact ⟨x⟩

/-- Maps into T₁ spaces correspond to functions preserving the chosen limits. -/
theorem functions {Y : Type} [TopologicalSpace Y] [T1Space Y] (g : Space → Y) :
    Continuous g ↔ ∃ f : X → Y, SignLimits.Preserves D data.lim f ∧
      g = f ∘ value (tracks D data.lim) :=
  functions_via D data.lim g

/-- Binary functions preserving limits are constant. -/
theorem preconnected : PreconnectedSpace Space :=
  via_preconnected D data.lim data.connected

/-- Some continuous real function is nonconstant. -/
theorem not_stronglyConnected : ¬StronglyConnectedSpace Space :=
  via_not_stronglyConnected D data.lim data.varied

/-- Sign separation gives disjoint zero-set supersets for disjoint cozero sets. -/
theorem zeroSetFSpace : ZeroSetFSpace Space :=
  via_zeroSetFSpace D data.lim data.signs

/-- The two closed endpoints of a link at the limit cannot be separated. -/
theorem not_normal : ¬NormalSpace Space := via_not_normal D data.lim

/-- The links are isolated and dense. -/
theorem baire : BaireSpace Space := via_baire D data.lim

/-- Convergent sets can be amalgamated up to finite exceptions. -/
theorem alphaOne : Alpha.Space .one Space := via_alphaOne D data.lim

/-- The links require at most two colours. -/
theorem dimAtMostOne : DimAtMostOneSpace Space := via_dimAtMostOne D data.lim

/-- The space is the union of four discrete subspaces. -/
theorem countableDimensional : CountableDimensionalSpace Space :=
  via_countableDimensional D data.lim

/-- In a connected zero-set F-space a nonconstant real function forces
at least two to the first uncountable power many points. -/
theorem power_le {Y : Type*} [TopologicalSpace Y] [PreconnectedSpace Y]
    [ZeroSetFSpace Y] (h : ¬StronglyConnectedSpace Y) : 2 ^ ℵ₁ ≤ #Y := by
  refine le_of_not_gt fun hlt ↦ h ⟨fun f x y ↦ ?_⟩
  by_contra hxy
  have hs := ZeroSetFSpace.stronglyZeroDimensional_of_lt_power hlt
  have hz (a : ℝ) : ZeroSets.IsZeroSet {z : Y | f z = a} := by
    refine ⟨fun z ↦ f z - a, f.continuous.sub continuous_const, ?_⟩
    ext
    exact sub_eq_zero
  obtain ⟨U, hu, hx, hy⟩ := hs.out _ _ (hz (f x)) (hz (f y))
    (disjoint_left.mpr fun {z} h₁ h₂ ↦ hxy ((show f z = f x from h₁).symm.trans h₂))
  exact hy (show f y = f y from rfl) ((hu.eq_univ ⟨x, hx rfl⟩).symm ▸ mem_univ y)

/-- The space of tracks attains the lower bound. -/
theorem cardinality : #Space = 2 ^ ℵ₁ := by
  obtain ⟨hi, hx, _⟩ := SignLimits.exists_data.choose_spec.choose_spec.choose_spec
  have : PreconnectedSpace Space := preconnected
  have : ZeroSetFSpace Space := zeroSetFSpace
  exact le_antisymm (via_cardinality D data.lim hi hx) (power_le not_stronglyConnected)

/-- An unconditional upper bound in terms of the continuum. -/
theorem cardinalityAtMostTwoToContinuum : #Space ≤ 2 ^ 𝔠 :=
  cardinality.le.trans (power_le_power_left two_ne_zero aleph_one_le_continuum)

/-- The space has at most continuum many points under equality of powers. -/
theorem cardinalityAtMostContinuum (h : (2 : Cardinal.{0}) ^ ℵ₁ = 𝔠) : #Space ≤ 𝔠 :=
  (cardinality.trans h).le

/-- Otherwise the continuum bound fails. -/
theorem not_cardinalityAtMostContinuum (h : ¬(2 : Cardinal.{0}) ^ ℵ₁ = 𝔠) : ¬#Space ≤ 𝔠 := by
  rw [cardinality]
  exact fun he ↦ h (le_antisymm he (power_le_power_left two_ne_zero aleph0_lt_aleph_one.le))

/-- The existence of a connected zero-set F-space of size at most the continuum
admitting a nonconstant real function is equivalent to equality of the two powers. -/
theorem exists_small_iff :
    (∃ (Y : Type) (_ : TopologicalSpace Y), PreconnectedSpace Y ∧ ZeroSetFSpace Y ∧
      ¬StronglyConnectedSpace Y ∧ #Y ≤ 𝔠) ↔ (2 : Cardinal.{0}) ^ ℵ₁ = 𝔠 := by
  constructor
  · rintro ⟨Y, t, hp, hz, hn, hc⟩
    exact le_antisymm ((power_le hn).trans hc)
      (power_le_power_left two_ne_zero aleph0_lt_aleph_one.le)
  · intro h
    exact ⟨Space, inferInstance, preconnected, zeroSetFSpace, not_stronglyConnected,
      cardinalityAtMostContinuum h⟩

end TopologyByExample.SignLimitTracks
