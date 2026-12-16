/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.StandardProducts
import TopologyByExample.Crosswalk.AssertDecl
public import TopologyByExample.Spaces.CompactHausdorffBatch2Spaces
public import TopologyByExample.Spaces.CompactHausdorffBatch4Independence
public import TopologyByExample.Spaces.CompactHausdorffBatch4ZfcSpaces
public import TopologyByExample.Spaces.CompactHausdorffHighWeightSpaces
public import TopologyByExample.Spaces.ContinuumCube
public import TopologyByExample.Spaces.OpenProblemFrontierSpaces
public import TopologyByExample.Spaces.SparseTwin012

/-!
# Cantor cubes, Tychonoff cubes and finite supports

The local coordinate estimates give sharp weight, spread, tightness,
pseudocharacter and π-character. Two large cubes have the same density
even when distinct exponents produce equal powers of two.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Cardinal Topology

namespace TopologyByExample.Cardinals.Standard

private theorem weight_power_of_secondCountable (I Y : Type) [TopologicalSpace Y]
    [SecondCountableTopology Y] [Infinite I] : weight (I → Y) ≤ #I :=
  weight_power_le le_rfl ((weight_eq_aleph0_iff.mpr inferInstance).trans_le (aleph0_le_mk _))

theorem cantorCubeReal_size : #CantorCubeContinuum.Space = 2 ^ 𝔠 := by
  simpa only [mk_real] using size_power_eq ℝ Bool (aleph0_le_mk _)

theorem cantorCubeReal_weight : weight CantorCubeContinuum.Space ≤ 𝔠 := by
  simpa only [mk_real] using weight_power_of_secondCountable ℝ Bool

theorem cantorCubeReal_spread : 𝔠 ≤ spread CantorCubeContinuum.Space := by
  simpa only [mk_real] using (coords_le_power ℝ Bool).1

theorem cantorCubeReal_piCharacter : 𝔠 ≤ piCharacter CantorCubeContinuum.Space := by
  simpa only [mk_real] using (coords_le_power ℝ Bool).2.1

theorem cantorCubeReal_pseudocharacter : 𝔠 ≤ pseudocharacter CantorCubeContinuum.Space := by
  simpa only [mk_real] using (coords_le_power ℝ Bool).2.2

theorem cantorCubeReal_tightness : 𝔠 ≤ tightness CantorCubeContinuum.Space := by
  simpa only [mk_real] using mk_le_tightness_power ℝ Bool

theorem cantorCubeOne_size : #CantorCubeOmegaOne.Space = 2 ^ ℵ₁ := by
  simpa only [mk_omegaOne] using size_power_eq OmegaOne Bool (aleph0_le_mk _)

theorem cantorCubeOne_weight : weight CantorCubeOmegaOne.Space ≤ ℵ₁ := by
  simpa only [mk_omegaOne] using weight_power_of_secondCountable OmegaOne Bool

theorem cantorCubeOne_spread : ℵ₁ ≤ spread CantorCubeOmegaOne.Space := by
  simpa only [mk_omegaOne] using (coords_le_power OmegaOne Bool).1

theorem cantorCubeOne_piCharacter : ℵ₁ ≤ piCharacter CantorCubeOmegaOne.Space := by
  simpa only [mk_omegaOne] using (coords_le_power OmegaOne Bool).2.1

theorem cantorCubeOne_pseudocharacter : ℵ₁ ≤ pseudocharacter CantorCubeOmegaOne.Space := by
  simpa only [mk_omegaOne] using (coords_le_power OmegaOne Bool).2.2

theorem cantorCubeOne_tightness : ℵ₁ ≤ tightness CantorCubeOmegaOne.Space := by
  simpa only [mk_omegaOne] using mk_le_tightness_power OmegaOne Bool

theorem tychonoffCubeOne_size : #TychonoffCubeOmegaOne.Space = 2 ^ ℵ₁ := by
  simpa only [mk_omegaOne] using size_power_eq OmegaOne unitInterval (aleph0_le_mk _)

theorem tychonoffCubeOne_weight : weight TychonoffCubeOmegaOne.Space ≤ ℵ₁ := by
  simpa only [mk_omegaOne] using weight_power_of_secondCountable OmegaOne unitInterval

theorem tychonoffCubeOne_spread : ℵ₁ ≤ spread TychonoffCubeOmegaOne.Space := by
  simpa only [mk_omegaOne] using (coords_le_power OmegaOne unitInterval).1

theorem tychonoffCubeOne_piCharacter : ℵ₁ ≤ piCharacter TychonoffCubeOmegaOne.Space := by
  simpa only [mk_omegaOne] using (coords_le_power OmegaOne unitInterval).2.1

theorem tychonoffCubeOne_pseudocharacter : ℵ₁ ≤ pseudocharacter TychonoffCubeOmegaOne.Space := by
  simpa only [mk_omegaOne] using (coords_le_power OmegaOne unitInterval).2.2

theorem tychonoffCubeOne_tightness : ℵ₁ ≤ tightness TychonoffCubeOmegaOne.Space := by
  simpa only [mk_omegaOne] using mk_le_tightness_power OmegaOne unitInterval

theorem continuumCube_weight : weight ContinuumCube ≤ 𝔠 := by
  simpa only [mk_unitInterval] using weight_power_of_secondCountable unitInterval unitInterval

theorem continuumCube_spread : 𝔠 ≤ spread ContinuumCube := by
  simpa only [mk_unitInterval] using (coords_le_power unitInterval unitInterval).1

theorem continuumCube_piCharacter : 𝔠 ≤ piCharacter ContinuumCube := by
  simpa only [mk_unitInterval] using (coords_le_power unitInterval unitInterval).2.1

theorem continuumCube_pseudocharacter : 𝔠 ≤ pseudocharacter ContinuumCube := by
  simpa only [mk_unitInterval] using (coords_le_power unitInterval unitInterval).2.2

theorem continuumCube_tightness : 𝔠 ≤ tightness ContinuumCube := by
  simpa only [mk_unitInterval] using mk_le_tightness_power unitInterval unitInterval

theorem cantorCubePower_size : #CantorCubeTwoToC.Space = 2 ^ (2 ^ 𝔠 : Cardinal) := by
  simpa only [mk_set, mk_real] using size_power_eq (Set ℝ) Bool (aleph0_le_mk _)

theorem cantorCubePower_density : density CantorCubeTwoToC.Space = logPower :=
  density_power Bool

theorem cantorCubePower_weight : weight CantorCubeTwoToC.Space ≤ (2 : Cardinal.{0}) ^ 𝔠 := by
  simpa only [mk_set, mk_real] using weight_power_of_secondCountable (Set ℝ) Bool

theorem cantorCubePower_spread : (2 : Cardinal.{0}) ^ 𝔠 ≤ spread CantorCubeTwoToC.Space := by
  simpa only [mk_set, mk_real] using (coords_le_power (Set ℝ) Bool).1

theorem cantorCubePower_piCharacter :
    (2 : Cardinal.{0}) ^ 𝔠 ≤ piCharacter CantorCubeTwoToC.Space := by
  simpa only [mk_set, mk_real] using (coords_le_power (Set ℝ) Bool).2.1

theorem cantorCubePower_pseudocharacter :
    (2 : Cardinal.{0}) ^ 𝔠 ≤ pseudocharacter CantorCubeTwoToC.Space := by
  simpa only [mk_set, mk_real] using (coords_le_power (Set ℝ) Bool).2.2

theorem cantorCubePower_tightness : (2 : Cardinal.{0}) ^ 𝔠 ≤ tightness CantorCubeTwoToC.Space := by
  simpa only [mk_set, mk_real] using mk_le_tightness_power (Set ℝ) Bool

theorem tychonoffCubePower_size : #TychonoffCubeTwoToC.Space = 2 ^ (2 ^ 𝔠 : Cardinal) := by
  simpa only [mk_set, mk_real] using size_power_eq (Set ℝ) unitInterval (aleph0_le_mk _)

theorem tychonoffCubePower_density : density TychonoffCubeTwoToC.Space = logPower :=
  density_power unitInterval

theorem tychonoffCubePower_weight : weight TychonoffCubeTwoToC.Space ≤ (2 : Cardinal.{0}) ^ 𝔠 := by
  simpa only [mk_set, mk_real] using weight_power_of_secondCountable (Set ℝ) unitInterval

theorem tychonoffCubePower_spread : (2 : Cardinal.{0}) ^ 𝔠 ≤ spread TychonoffCubeTwoToC.Space := by
  simpa only [mk_set, mk_real] using (coords_le_power (Set ℝ) unitInterval).1

theorem tychonoffCubePower_piCharacter :
    (2 : Cardinal.{0}) ^ 𝔠 ≤ piCharacter TychonoffCubeTwoToC.Space := by
  simpa only [mk_set, mk_real] using (coords_le_power (Set ℝ) unitInterval).2.1

theorem tychonoffCubePower_pseudocharacter :
    (2 : Cardinal.{0}) ^ 𝔠 ≤ pseudocharacter TychonoffCubeTwoToC.Space := by
  simpa only [mk_set, mk_real] using (coords_le_power (Set ℝ) unitInterval).2.2

theorem tychonoffCubePower_tightness :
    (2 : Cardinal.{0}) ^ 𝔠 ≤ tightness TychonoffCubeTwoToC.Space := by
  simpa only [mk_set, mk_real] using mk_le_tightness_power (Set ℝ) unitInterval

open OpenProblemFrontierSpaces OpenProblems.Solutions.SigmaProductCantorCube

theorem sigmaPower_size : #SigmaProductCantorCubePowersetReals = 2 ^ 𝔠 := by
  have hd := (mk_le_density_sigma (Set ℝ)).trans (density_le_card _)
  have hs := size_sigma_le (Set ℝ)
  rw [mk_set, mk_real] at hs hd
  apply le_antisymm hs
  exact (le_max_iff.mp hd).resolve_left ((aleph0_lt_continuum.trans (cantor 𝔠)).not_ge)

theorem sigmaPower_density :
    (2 : Cardinal.{0}) ^ 𝔠 ≤ density SigmaProductCantorCubePowersetReals := by
  simpa only [mk_set, mk_real] using mk_le_density_sigma (Set ℝ)

theorem sigmaPower_weight : weight SigmaProductCantorCubePowersetReals ≤ 2 ^ 𝔠 := by
  have hw := weight_power_of_secondCountable (Set ℝ) Bool
  rw [mk_set, mk_real] at hw
  exact (weight_subtype_le _).trans hw

theorem sigmaPower_spread :
    (2 : Cardinal.{0}) ^ 𝔠 ≤ spread SigmaProductCantorCubePowersetReals := by
  simpa only [mk_set, mk_real] using (coords_le_sigma (Set ℝ)).1

theorem sigmaPower_piCharacter :
    (2 : Cardinal.{0}) ^ 𝔠 ≤ piCharacter SigmaProductCantorCubePowersetReals := by
  simpa only [mk_set, mk_real] using (coords_le_sigma (Set ℝ)).2.1

theorem sigmaPower_pseudocharacter :
    (2 : Cardinal.{0}) ^ 𝔠 ≤ pseudocharacter SigmaProductCantorCubePowersetReals := by
  simpa only [mk_set, mk_real] using (coords_le_sigma (Set ℝ)).2.2

/-- Fixing a single coordinate in a discrete alphabet gives disjoint open sets. -/
theorem cellularity_power_discrete (I D : Type) [Nonempty I] [TopologicalSpace D]
    [DiscreteTopology D] : #D ≤ cellularity (I → D) := by
  obtain ⟨i⟩ := ‹Nonempty I›
  let C : D → Set (I → D) := fun d ↦ {x | x i = d}
  have hi : Function.Injective C := by
    intro a b hab
    have hm : (fun _ ↦ a) ∈ C b := hab ▸ (show (fun _ ↦ a) ∈ C a from rfl)
    exact hm
  rw [← mk_range_eq _ hi]
  apply mk_le_cellularity
  · rintro _ ⟨d, rfl⟩
    exact ⟨(isOpen_discrete ({d} : Set D)).preimage
      (continuous_apply i : Continuous fun x : I → D ↦ x i), fun _ ↦ d, rfl⟩
  rintro _ ⟨a, rfl⟩ _ ⟨b, rfl⟩ hne
  exact disjoint_left.mpr (fun _ ha hb ↦ hne (congrArg C (ha.symm.trans hb)))

theorem baireMetric_cellularity : 𝔠 ≤ cellularity BaireMetricC.Space := by
  have he : #(WithDiscreteTopology ℝ) = 𝔠 := (mk_congr (WithTopology.equiv ℝ ⊥)).trans mk_real
  exact he.symm.trans_le (cellularity_power_discrete ℕ _)

assert_standard_axioms cantorCubePower_size
assert_standard_axioms sigmaPower_size
assert_standard_axioms baireMetric_cellularity

end TopologyByExample.Cardinals.Standard
