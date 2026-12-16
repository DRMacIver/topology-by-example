/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.ConsolidatedPart01
public import TopologyByExample.Cardinals.ConsolidatedPart02
public import TopologyByExample.Cardinals.ConsolidatedPart06
public import TopologyByExample.Cardinals.ConsolidatedPart07
public import TopologyByExample.Cardinals.ConsolidatedPart08
public import TopologyByExample.Cardinals.ConsolidatedPart10
import TopologyByExample.Crosswalk.AssertDecl
public import TopologyByExample.Operators.ConsolidatedPart03
public import TopologyByExample.Spaces.BaireMetricC
public import TopologyByExample.Spaces.CantorSet
public import TopologyByExample.Spaces.CocountableReals
public import TopologyByExample.Spaces.CofiniteReal
public import TopologyByExample.Spaces.CofiniteRightRayOmegaOnePlusOne
public import TopologyByExample.Spaces.ColumnLimitGrid
import all TopologyByExample.Spaces.ColumnLimitGrid
public import TopologyByExample.Spaces.CompactHausdorffBatch2Spaces
public import TopologyByExample.Spaces.CompactHausdorffBatch4Independence
public import TopologyByExample.Spaces.CompactHausdorffBatch4ZfcSpaces
public import TopologyByExample.Spaces.CompactHausdorffHighWeightSpaces
public import TopologyByExample.Spaces.CompactUltrafilterSpaces
public import TopologyByExample.Spaces.ContinuumCube
public import TopologyByExample.Spaces.ContinuumCubeProducts
public import TopologyByExample.Spaces.CuratedPruningPass2Spaces
public import TopologyByExample.Spaces.DeletedFortCube
public import TopologyByExample.Spaces.DiscreteReals
public import TopologyByExample.Spaces.DiscreteSourceCardinalities
public import TopologyByExample.Spaces.DomainTheoryFrontierSpaces
public import TopologyByExample.Spaces.FiniteSupportOrdinalPower
public import TopologyByExample.Spaces.ForkPower
public import TopologyByExample.Spaces.FortissimoSierpinski
public import TopologyByExample.Spaces.FreeUltrafilterTopology
public import TopologyByExample.Spaces.LeftRay
public import TopologyByExample.Spaces.LiphamLocallyConnectedWitnesses
public import TopologyByExample.Spaces.NaturalsSupercontinuumPower
public import TopologyByExample.Spaces.OmegaOnePlusOneDoubledEndpoint
public import TopologyByExample.Spaces.OpenNatIndiscreteLoopCube
public import TopologyByExample.Spaces.OpenProblemFrontierSpaces
public import TopologyByExample.Spaces.RealsCocountablePoint
public import TopologyByExample.Spaces.RealsContinuumPower
public import TopologyByExample.Spaces.ReverseNatExtensionOmegaOne
public import TopologyByExample.Spaces.RigidContinuumCube
public import TopologyByExample.Spaces.SequentialFan
public import TopologyByExample.Spaces.SigmaProductCantorCube
public import TopologyByExample.Spaces.SimpleProducts
public import TopologyByExample.Spaces.UltrafilterCofinite
public import TopologyByExample.Spaces.UltrafilterDiscreteExtension
public import TopologyByExample.Theorems.Disconnectedness
public import TopologyByExample.Theorems.EventualBounds
public import TopologyByExample.Theorems.ExcludedPointTopologies
public import TopologyByExample.Theorems.FortSpaces
public import TopologyByExample.Theorems.MediumCluster2MainClosures
public import TopologyByExample.Theorems.OrdinalCardinalities
public import TopologyByExample.Theorems.SizeTwoGapResolutions
public import TopologyByExample.Theorems.SmallClasses

/-!
# `TopologyByExample.Cardinals.ConsolidatedPart11`

Consolidated from 31 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Cardinals.StandardProducts
section _Consolidated_001

/-!
# Local cardinal functions on powers

Finite coordinate tests detect spread, pseudocharacter and π-character
in powers and finite-support subspaces. The support argument for tightness
of the full product also computes density in the finite-support subspace.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Cardinal Topology

namespace TopologyByExample.Cardinals.Standard

variable {I X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]

private theorem cover_bound {κ : Cardinal} (hκ : ℵ₀ ≤ κ) {B : Type} (hB : #B ≤ κ)
    (F : B → Set I) (hf : ∀ b, (F b).Finite) (h : ∀ i, ∃ b, i ∈ F b) : #I ≤ κ := by
  have hs : (univ : Set I) ⊆ ⋃ b, F b := fun i _ ↦ mem_iUnion.mpr (h i)
  rw [← mk_univ]
  exact (mk_le_mk_of_subset hs).trans ((mk_iUnion_le _).trans
    ((mul_le_mul' hB (ciSup_le' fun b ↦
      (le_aleph0_iff_set_countable.mpr (hf b).countable).trans hκ)).trans_eq (mul_eq_self hκ)))

private theorem finite_coords {e : X → (I → Y)} (he : IsInducing e)
    {U : Set X} (hU : IsOpen U) {x : X} (hx : x ∈ U) :
    ∃ F : Set I, F.Finite ∧ ∀ z, (∀ i ∈ F, e z i = e x i) → z ∈ U := by
  obtain ⟨V, ho, rfl⟩ := he.isOpen_iff.mp hU
  obtain ⟨F, W, hw, hs⟩ := isOpen_pi_iff.mp ho (e x) hx
  refine ⟨F, F.finite_toSet, fun z hz ↦ hs fun i hi ↦ ?_⟩
  rw [hz i hi]
  exact (hw i hi).2

/-- Changing one coordinate to a fixed value detects the entire index set
in the local bases and in the discrete subspaces. -/
theorem coords_le [T1Space Y] [T1Space X] {e : X → (I → Y)} (he : IsInducing e)
    (x : X) (b : Y) (hne : ∀ i, e x i ≠ b)
    (h : ∀ z : X, ∀ i, ∃ w, e w i = b ∧ ∀ j, j ≠ i → e w j = e z j) :
    #I ≤ spread X ∧ #I ≤ piCharacter X ∧ #I ≤ pseudocharacter X := by
  choose w hw hw' using h
  have hopen (i : I) (a : Y) : IsOpen {z : X | e z i ≠ a} :=
    isClosed_singleton.isOpen_compl.preimage ((continuous_apply i).comp he.continuous)
  have sep (i j : I) (hij : i ≠ j) : e (w x j) i ≠ b := by rw [hw' x j i hij]; exact hne i
  refine ⟨?_, ?_, ?_⟩
  · have hi : Function.Injective (w x) := by
      intro i j hij
      by_contra hne'
      exact sep i j hne' (hij ▸ hw x i)
    rw [← mk_range_eq _ hi]
    apply mk_le_spread
    rw [isDiscrete_iff_forall_mem_exists_isOpen]
    rintro _ ⟨i, rfl⟩
    refine ⟨_, hopen i (e x i), Subset.antisymm ?_
      (singleton_subset_iff.mpr ⟨?_, mem_range_self i⟩)⟩
    · rintro _ ⟨hs, j, rfl⟩
      by_cases h : i = j
      · simp [h]
      exact False.elim (hs (hw' x j i h))
    · exact (hw x i).trans_ne (hne i).symm
  · obtain ⟨B, ⟨ho, hr⟩, hb⟩ := (piCharacter_le_iff
      (X := X) (aleph0_le_piCharacter X)).mp le_rfl x
    choose z hz using fun u : B ↦ (ho _ u.property).2
    choose F hf hs using fun u : B ↦ finite_coords he (ho _ u.property).1 (hz u)
    apply cover_bound (aleph0_le_piCharacter X) hb F hf
    intro i
    obtain ⟨u, hu, hu'⟩ := hr _ (hopen i b) (hne i)
    let v : B := ⟨u, hu⟩
    refine ⟨v, ?_⟩
    by_contra hm
    exact hu' (hs v (w (z v) i) fun j hj ↦ hw' _ _ _ (fun h ↦ hm (h ▸ hj))) (hw _ _)
  · obtain ⟨B, ho, hB, hb⟩ := (pseudocharacter_le_iff
      (X := X) (aleph0_le_pseudocharacter X)).mp le_rfl x
    have hx : x ∈ ⋂₀ B := hB.symm ▸ mem_singleton _
    choose F hf hs using fun u : B ↦ finite_coords he (ho _ u.property)
      (mem_sInter.mp hx _ u.property)
    apply cover_bound (aleph0_le_pseudocharacter X) hb F hf
    intro i
    by_contra! hm
    have hx' : w x i ∈ ⋂₀ B := mem_sInter.mpr fun u hu ↦
      hs ⟨u, hu⟩ _ fun j hj ↦ hw' _ _ _ (fun h ↦ hm ⟨u, hu⟩ (h ▸ hj))
    rw [hB, mem_singleton_iff] at hx'
    exact hne i (hx' ▸ hw x i)

/-- Any set of finitely supported functions accumulating at a constant
different from the default must jointly use every coordinate. -/
theorem mk_le_tightness_power (I Y : Type) [TopologicalSpace Y] [T1Space Y]
    [Nontrivial Y] : #I ≤ tightness (I → Y) := by
  classical
  obtain ⟨a, b, hab⟩ := exists_pair_ne Y
  let D : Set (I → Y) := {f | {i | f i ≠ a}.Finite}
  have hm : (fun _ ↦ b) ∈ closure D := by
    rw [mem_closure_iff]
    intro U ho hU
    obtain ⟨F, hs, hv⟩ := finite_coords IsInducing.id ho hU
    refine ⟨fun i ↦ if i ∈ F then b else a, hv _ ?_, hs.subset ?_⟩
    · intro i hi
      simp [hi]
    · intro i hi
      by_contra h
      exact hi (by simp [h])
  obtain ⟨B, hB, hb, hx⟩ :=
    (tightness_le_iff (aleph0_le_tightness (I → Y))).mp le_rfl D _ hm
  apply cover_bound (aleph0_le_tightness _) hb (fun f : B ↦ {i | f.val i ≠ a})
    (fun f ↦ hB f.property)
  intro i
  obtain ⟨f, hf, hf'⟩ := mem_closure_iff.mp hx _ (isClosed_singleton.isOpen_compl.preimage
    (continuous_apply i)) hab.symm
  exact ⟨⟨f, hf'⟩, hf⟩

/-- The three coordinate bounds hold in every power of a nontrivial T₁ space. -/
theorem coords_le_power (I Y : Type) [TopologicalSpace Y] [T1Space Y] [Nontrivial Y] :
    #I ≤ spread (I → Y) ∧ #I ≤ piCharacter (I → Y) ∧ #I ≤ pseudocharacter (I → Y) := by
  classical
  obtain ⟨a, b, hab⟩ := exists_pair_ne Y
  apply coords_le (I := I) (Y := Y) IsInducing.id (fun _ ↦ a) b (fun _ ↦ hab)
  exact fun z i ↦ ⟨Function.update z i b, Function.update_self _ _ _,
    fun _ h ↦ Function.update_of_ne h _ _⟩

open TopologicalSpace

/-- Powers of nontrivial compact metrizable spaces have the same size as
the corresponding Boolean powers. -/
theorem size_power_eq (I Y : Type) [TopologicalSpace Y] [MetrizableSpace Y] [CompactSpace Y]
    [Nontrivial Y] (hi : ℵ₀ ≤ #I) : #(I → Y) = 2 ^ #I := by
  obtain ⟨g, _, hs⟩ := CantorSet.exists_continuous_surjective_of_compactSpace Y
  rw [mk_arrow, lift_id, lift_id]
  apply le_antisymm _ (power_le_power_right (two_le_iff.mpr (exists_pair_ne Y)))
  refine (power_le_power_right (mk_le_of_surjective hs)).trans_eq ?_
  rw [mk_arrow, lift_id, lift_id, mk_nat, mk_bool, ← power_mul, aleph0_mul_eq hi]

/-- The cardinal logarithm of the size of the power set of the reals. -/
def logPower : Cardinal.{0} := sInf {μ | (2 : Cardinal.{0}) ^ 𝔠 ≤ 2 ^ μ}

theorem logPower_le_continuum : logPower ≤ 𝔠 :=
  csInf_le' (show (𝔠 : Cardinal.{0}) ∈ {μ | (2 : Cardinal.{0}) ^ 𝔠 ≤ 2 ^ μ} from by simp)

theorem power_le_two_pow_logPower : (2 : Cardinal.{0}) ^ 𝔠 ≤ 2 ^ logPower := by
  change logPower ∈ {μ : Cardinal.{0} | (2 : Cardinal.{0}) ^ 𝔠 ≤ 2 ^ μ}
  exact csInf_mem ⟨𝔠, by simp⟩

theorem aleph_one_le_logPower : ℵ₁ ≤ logPower := by
  rw [aleph_one_le_iff]
  by_contra! h
  exact (cantor 𝔠).not_ge (power_le_two_pow_logPower.trans
    ((power_le_power_left two_ne_zero h).trans_eq two_power_aleph0))

/-- The density is the least possible size allowed by the weight inequality. -/
theorem density_power (Y : Type) [TopologicalSpace Y] [MetrizableSpace Y] [CompactSpace Y]
    [Nontrivial Y] : density (Set ℝ → Y) = logPower := by
  apply le_antisymm
  · obtain ⟨g, hc, hs⟩ := CantorSet.exists_continuous_surjective_of_compactSpace Y
    let f : ((Set ℝ × ℕ) → Bool) → Set ℝ → Y := fun p i ↦ g (fun n ↦ p (i, n))
    have hf : Continuous f :=
      continuous_pi fun i ↦ hc.comp (continuous_pi fun n ↦ continuous_apply (i, n))
    have hsur : Function.Surjective f := by
      intro x
      choose p hp using fun i ↦ hs (x i)
      exact ⟨fun t ↦ p t.1 t.2, funext hp⟩
    refine (density_le_of_continuous_surjective hf hsur).trans ?_
    have he : ((Set ℝ × ℕ) → Bool) ≃ₜ CantorCube #(Set ℝ × ℕ) :=
      Homeomorph.piCongrLeft (Y := fun _ ↦ Bool) Cardinal.outMkEquiv.symm
    rw [density_homeomorph he]
    apply CantorCube.density_le_of_le_two_pow (aleph0_lt_aleph_one.le.trans aleph_one_le_logPower)
    rw [mk_prod, lift_id, lift_id, mk_nat, mul_aleph0_eq (aleph0_le_mk _), mk_set, mk_real]
    exact power_le_two_pow_logPower
  · unfold logPower
    apply csInf_le'
    have ht := mk_le_tightness_power (Set ℝ) Y
    rw [mk_set, mk_real] at ht
    exact ht.trans ((tightness_le_character _).trans
      ((character_le_weight _).trans (weight_le_two_pow_density _)))

open OpenProblems.Solutions.SigmaProductCantorCube

/-- In the finite-support Boolean product, any dense subset must jointly
use every coordinate. -/
theorem mk_le_density_sigma (I : Type) : #I ≤ density (SigmaProduct I) := by
  obtain ⟨D, hd, hb⟩ := (density_le_iff (aleph0_le_density (SigmaProduct I))).mp le_rfl
  apply cover_bound (aleph0_le_density _) hb (fun z : D ↦ {i | z.val.val i = true})
    (fun z ↦ z.val.property)
  intro i
  have ho : IsOpen {z : SigmaProduct I | z.val i = true} :=
    (isOpen_discrete ({true} : Set Bool)).preimage
      ((continuous_apply i).comp (continuous_subtypeVal (p := fun x ↦ x ∈ SigmaProduct I)))
  classical
  have hm : {z : SigmaProduct I | z.val i = true}.Nonempty := by
    refine ⟨⟨fun j ↦ decide (j = i), (finite_singleton i).subset ?_⟩, by simp⟩
    simp
  obtain ⟨z, hz, hz'⟩ := hd.inter_open_nonempty _ ho hm
  exact ⟨⟨z, hz'⟩, hz⟩

/-- Coordinates also bound the local invariants in the finite-support subspace. -/
theorem coords_le_sigma (I : Type) :
    #I ≤ spread (SigmaProduct I) ∧ #I ≤ piCharacter (SigmaProduct I) ∧
    #I ≤ pseudocharacter (SigmaProduct I) := by
  classical
  let x : SigmaProduct I := ⟨fun _ ↦ false, by simp [SigmaProduct]⟩
  apply coords_le IsInducing.subtypeVal x true (by simp [x])
  intro z i
  refine ⟨⟨Function.update z.val i true, ?_⟩, Function.update_self _ _ _,
    fun _ h ↦ Function.update_of_ne h _ _⟩
  refine (z.property.insert i).subset ?_
  intro j hj
  by_cases h : j = i
  · exact Or.inl h
  exact Or.inr ((Function.update_of_ne h true z.val).symm.trans hj)

/-- Finite supports determine their points uniquely. -/
theorem size_sigma_le (I : Type) [Infinite I] : #(SigmaProduct I) ≤ #I := by
  have hi : Function.Injective (supp (ι := I)) := by
    intro x y h
    apply Subtype.ext
    funext i
    have he := (mem_supp (x := x) (i := i)).symm.trans (h.symm ▸ mem_supp (x := y))
    exact Bool.eq_iff_iff.mpr he
  exact (mk_le_of_injective hi).trans_eq (mk_finset_of_infinite _)

assert_standard_axioms coords_le
assert_standard_axioms mk_le_tightness_power
assert_standard_axioms density_power

end TopologyByExample.Cardinals.Standard

end

end _Consolidated_001

-- Source: TopologyByExample.Cardinals.StandardCubeValues
section _Consolidated_002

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

end

end _Consolidated_002

-- Source: TopologyByExample.Cardinals.StandardLoopCube
section _Consolidated_003

/-!
# The continuum cube with a loop, duplicate point and natural extension

The wedge with a circle remains separable and regular. The cube
embeds throughout, forcing large tightness and spread. A coordinate
restriction avoiding the wedge point gives an open subspace with
π-character continuum, which transfers along the remaining maps.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Cardinal Topology

namespace TopologyByExample.Cardinals.Standard

open TopologicalSpace

/-- Restrict a local π-base to the members inside the open subspace. -/
theorem piCharacter_le_openEmbedding {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    {f : X → Y} (he : IsOpenEmbedding f) : piCharacter X ≤ piCharacter Y := by
  rw [piCharacter_le_iff (aleph0_le_piCharacter Y)]
  intro x
  obtain ⟨B, ⟨ho, hr⟩, hb⟩ := (piCharacter_le_iff
    (X := Y) (aleph0_le_piCharacter Y)).mp le_rfl (f x)
  let C := {U ∈ B | U ⊆ range f}
  refine ⟨preimage f '' C, ⟨?_, ?_⟩,
    mk_image_le.trans ((mk_le_mk_of_subset (show C ⊆ B from fun _ h ↦ h.1)).trans hb)⟩
  · rintro _ ⟨U, ⟨hU, hs⟩, rfl⟩
    obtain ⟨y, hy⟩ := (ho _ hU).2
    obtain ⟨z, rfl⟩ := hs hy
    exact ⟨(ho _ hU).1.preimage he.continuous, z, hy⟩
  intro U hU hx
  obtain ⟨V, hv, hs⟩ := hr _ (he.isOpenMap _ hU) (mem_image_of_mem f hx)
  exact ⟨_, mem_image_of_mem _ (show V ∈ C from ⟨hv, hs.trans (image_subset_range _ _)⟩),
    fun _ h ↦ he.injective.mem_set_image.mp (hs h)⟩

/-- Initial segments account for all the extra basic open sets. -/
theorem weight_openNat_le (X : Type) [TopologicalSpace X] :
    weight (OpenNatExtension X) ≤ weight X := by
  open OpenNatExtension in
    have hi := aleph0_le_weight X
    rw [weight_le_iff hi]
    obtain ⟨B, hB, hb⟩ := exists_basis_mk_le_weight X
    refine ⟨(image inl '' B) ∪ range upTo, ?_, (mk_union_le _ _).trans
      ((add_le_add (mk_image_le.trans hb)
        (mk_range_le.trans (mk_nat.trans_le hi))).trans_eq (add_eq_self hi))⟩
    apply isTopologicalBasis_of_isOpen_of_nhds
    · rintro _ (⟨U, hu, rfl⟩ | ⟨n, rfl⟩)
      · exact isOpenEmbedding_inl.isOpenMap _ (hB.isOpen hu)
      exact isOpen_upTo _
    rintro (x | n) U hx ho
    · have hU : IsOpen (inl ⁻¹' U) := ho.preimage OpenNatExtension.continuous_inl
      obtain ⟨V, hv, hm, hs⟩ := hB.exists_subset_of_mem_open hx hU
      exact ⟨_, Or.inl (mem_image_of_mem _ hv), ⟨x, hm, rfl⟩, image_subset_iff.mpr hs⟩
    refine ⟨_, Or.inr (mem_range_self n), show n ≤ n from le_rfl, ?_⟩
    rintro (b | m) hm
    · exact ho.2.2 ⟨n, hx⟩ b
    exact ho.2.1 n m hm hx

namespace LoopCube

local instance : HasClosedPoint ContinuumCube := ⟨fun _ ↦ 0, isClosed_singleton⟩

private abbrev base := ClosedPointWedge.canonicalBasepoint (X := ContinuumCube) inferInstance
private abbrev W := WedgeAt ContinuumCube Circle base 1
private abbrev dup := PointBlowUp W (WedgeAt.inr (-1 : Circle))

private theorem weight_wedge : weight W ≤ 𝔠 := by
  have : RegularSpace W := (WedgeAt.regularSpace_iff isClosed_singleton
    isClosed_singleton).mpr ⟨inferInstance, inferInstance⟩
  have : SeparableSpace ContinuumCube := ContinuumCube.separableSpace
  let f : ContinuumCube ⊕ Circle → W := Sum.elim WedgeAt.inl WedgeAt.inr
  have hf : Continuous f := WedgeAt.continuous_inl.sumElim WedgeAt.continuous_inr
  have hs : Function.Surjective f := by
    intro y
    have hy : y ∈ range WedgeAt.inl ∪ range WedgeAt.inr := by
      rw [WedgeAt.range_inl_union_range_inr]; exact mem_univ _
    rcases hy with ⟨x, rfl⟩ | ⟨z, rfl⟩
    · exact ⟨.inl x, rfl⟩
    exact ⟨.inr z, rfl⟩
  exact (weight_le_two_pow_density _).trans_eq (by
    rw [density_eq_aleph0_iff.mpr (hs.denseRange.separableSpace hf), two_power_aleph0])

private theorem embed : ∃ f : ContinuumCube → OpenNatIndiscreteLoopCube, IsEmbedding f := by
  have h : IsEmbedding (WedgeAt.inl : ContinuumCube → W) :=
    (WedgeAt.isClosedEmbedding_inl isClosed_singleton).isEmbedding
  have hd : IsEmbedding (PointBlowUp.of : W → dup) := PointBlowUp.isEmbedding_of
  exact ⟨_, OpenNatExtension.isOpenEmbedding_inl.isEmbedding.comp
    (IndiscreteLoopBlowUp.equivBlowUp.symm.isEmbedding.comp (hd.comp h))⟩

theorem size : #OpenNatIndiscreteLoopCube = 2 ^ 𝔠 := by
  have ht : T2Space W := (WedgeAt.t2Space_iff isClosed_singleton
    isClosed_singleton).mpr ⟨inferInstance, inferInstance⟩
  have hw : #W ≤ 2 ^ 𝔠 := (mk_le_card W).trans
    ((card_le_two_pow_weight _).trans (power_le_power_left two_ne_zero weight_wedge))
  have hk := aleph0_le_continuum.trans (cantor 𝔠).le
  apply le_antisymm
  · let f : Option W → dup := (Option.elim · PointBlowUp.dup PointBlowUp.of)
    have hs : Function.Surjective f := by
      rintro (_ | y)
      · exact ⟨none, rfl⟩
      exact ⟨some y, rfl⟩
    have hd : #dup ≤ 2 ^ 𝔠 := (mk_le_of_surjective hs).trans (by
      rw [mk_option]
      exact (add_le_add hw (one_le_aleph0.trans hk)).trans_eq (add_eq_self hk))
    change #(IndiscreteLoopBlowUp ContinuumCube ⊕ ℕ) ≤ _
    rw [mk_sum, lift_id, lift_id, mk_nat, mk_congr IndiscreteLoopBlowUp.equivBlowUp.toEquiv]
    exact (add_le_add hd hk).trans_eq (add_eq_self hk)
  obtain ⟨_, he⟩ := embed
  exact ContinuumCube.cardinality.ge.trans (mk_le_of_injective he.injective)

theorem weight_le : weight OpenNatIndiscreteLoopCube ≤ 𝔠 := by
  refine (weight_openNat_le _).trans
    ((weight_homeomorph IndiscreteLoopBlowUp.equivBlowUp).trans_le ?_)
  obtain ⟨B, hb, hs⟩ := (weight_le_iff aleph0_le_continuum).mp weight_wedge
  rw [weight_le_iff aleph0_le_continuum]
  exact ⟨_, PointBlowUp.isInducing_retract.isTopologicalBasis hb, mk_image_le.trans hs⟩

theorem spread_le : 𝔠 ≤ spread OpenNatIndiscreteLoopCube := by
  obtain ⟨_, he⟩ := embed
  exact continuumCube_spread.trans (spread_le_of_isEmbedding he)

theorem tightness_le : 𝔠 ≤ tightness OpenNatIndiscreteLoopCube := by
  obtain ⟨_, he⟩ := embed
  exact continuumCube_tightness.trans (tightness_le_of_isEmbedding he)

private theorem pi_wedge : 𝔠 ≤ piCharacter W := by
  let U : Set ContinuumCube := {f | f 0 ≠ base 0}
  have hu : IsOpen U := isClosed_singleton.isOpen_compl.preimage
    (continuous_apply 0 : Continuous fun f : ContinuumCube ↦ f 0)
  have he : IsOpenEmbedding (fun x : U ↦ (WedgeAt.inl x.val : W)) := by
    refine IsOpenEmbedding.of_continuous_injective_isOpenMap
      (WedgeAt.continuous_inl.comp continuous_subtypeVal)
      (WedgeAt.inl_injective.comp Subtype.val_injective) ?_
    intro V hv
    rw [show (fun x : U ↦ (WedgeAt.inl x.val : W)) = WedgeAt.inl ∘ Subtype.val from rfl,
      image_comp]
    apply WedgeAt.isOpen_image_inl_of_notMem (hu.isOpenEmbedding_subtypeVal.isOpenMap _ hv)
    rintro ⟨x, _, hx⟩
    exact x.property (congrFun hx 0)
  refine le_trans ?_ (piCharacter_le_openEmbedding he)
  classical
  obtain ⟨a, _, ha⟩ := infinite_univ.exists_notMem_finite (finite_singleton (base 0))
  obtain ⟨b, _, hb⟩ := infinite_univ.exists_notMem_finite ((finite_singleton (base 0)).insert a)
  have hab : a ≠ b := fun h ↦ hb (Or.inl h.symm)
  let x : U := ⟨fun _ ↦ a, ha⟩
  have hm : ∀ z : U, ∀ i, ∃ w : U, w.val i = b ∧ ∀ j, j ≠ i → w.val j = z.val j := by
    intro z i
    refine ⟨⟨Function.update z.val i b, ?_⟩, Function.update_self _ _ _,
      fun _ h ↦ Function.update_of_ne h _ _⟩
    change Function.update z.val i b 0 ≠ base 0
    by_cases h : 0 = i
    · rw [h, Function.update_self, ← h]
      exact fun e ↦ hb (Or.inr e)
    rw [Function.update_of_ne h]
    exact z.property
  exact mk_unitInterval.ge.trans
    (coords_le IsInducing.subtypeVal x b (fun _ ↦ hab) hm).2.1

theorem piCharacter_le : 𝔠 ≤ piCharacter OpenNatIndiscreteLoopCube := by
  refine le_trans ?_ (piCharacter_le_openEmbedding OpenNatExtension.isOpenEmbedding_inl)
  rw [piCharacter_homeomorph IndiscreteLoopBlowUp.equivBlowUp]
  exact pi_wedge.trans (piCharacter_le_of_isOpenMap
    (PointBlowUp.isInducing_retract.isOpenMap
      (by rw [PointBlowUp.retract_surjective.range_eq]; exact isOpen_univ))
    PointBlowUp.continuous_retract PointBlowUp.retract_surjective)

assert_standard_axioms size
assert_standard_axioms weight_le
assert_standard_axioms piCharacter_le

end LoopCube

end TopologyByExample.Cardinals.Standard

end

end _Consolidated_003

-- Source: TopologyByExample.Cardinals.StandardMixedProducts
section _Consolidated_004

/-!
# Mixed products and the deleted Fort cube

A continuum cube as a factor forces the local cardinal invariants to
reach 𝔠. In the deleted Fort cube the constant functions are isolated
and closed as a family. The remaining points have small local π-bases
because the isolated points are dense.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Cardinal Topology

namespace TopologyByExample.Cardinals.Standard

/-- Pulling back the isolating family transfers pseudocharacter. -/
theorem pseudocharacter_le_injection {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    [T1Space X] [T1Space Y] {f : X → Y} (hc : Continuous f) (hi : Function.Injective f) :
    pseudocharacter X ≤ pseudocharacter Y := by
  rw [pseudocharacter_le_iff (aleph0_le_pseudocharacter Y)]
  intro x
  obtain ⟨B, ho, he, hb⟩ := (pseudocharacter_le_iff
    (X := Y) (aleph0_le_pseudocharacter Y)).mp le_rfl (f x)
  refine ⟨(preimage f) '' B, ?_, ?_, mk_image_le.trans hb⟩
  · rintro _ ⟨b, h, rfl⟩
    exact (ho b h).preimage hc
  ext y
  have h : f y ∈ ⋂₀ B ↔ y = x := by rw [he, mem_singleton_iff, hi.eq_iff]
  simpa only [mem_sInter, forall_mem_image, mem_preimage, mem_singleton_iff] using h

private theorem cube_slice (X : Type) [TopologicalSpace X] (x : X) :
    IsEmbedding (fun y : ContinuumCube ↦ (x, y)) :=
  IsEmbedding.of_comp (continuous_const.prodMk continuous_id) continuous_snd IsEmbedding.id

private theorem density_times_cube {X : Type} [TopologicalSpace X] (hw : weight X ≤ ℵ₁) :
    density (X × ContinuumCube) ≤ ℵ₁ :=
  (density_prod_le _ _).trans (max_le ((density_le_weight _).trans hw)
    ((density_eq_aleph0_iff.mpr ContinuumCube.separableSpace).trans_le aleph0_lt_aleph_one.le))

theorem omegaOneCube_density : density (OmegaOne × ContinuumCube) ≤ ℵ₁ :=
  density_times_cube weight_omegaOne

theorem omegaOneCube_lindelofDegree : lindelofDegree (OmegaOne × ContinuumCube) ≤ ℵ₁ :=
  (lindelofDegree_prod_compact_right _ _).trans_le
    ((lindelofDegree_le_weight _).trans weight_omegaOne)

theorem omegaOneCube_spread : 𝔠 ≤ spread (OmegaOne × ContinuumCube) :=
  continuumCube_spread.trans (spread_le_of_isEmbedding (cube_slice _ ⊥))

theorem omegaOneCube_piCharacter : 𝔠 ≤ piCharacter (OmegaOne × ContinuumCube) :=
  continuumCube_piCharacter.trans
    (piCharacter_le_of_isOpenMap isOpenMap_snd continuous_snd Prod.snd_surjective)

theorem omegaOneCube_tightness : 𝔠 ≤ tightness (OmegaOne × ContinuumCube) :=
  continuumCube_tightness.trans (tightness_le_of_isEmbedding (cube_slice _ ⊥))

theorem omegaOneCube_pseudocharacter : 𝔠 ≤ pseudocharacter (OmegaOne × ContinuumCube) :=
  continuumCube_pseudocharacter.trans (pseudocharacter_le_injection
    (cube_slice OmegaOne ⊥).continuous (cube_slice OmegaOne ⊥).injective)

theorem longRayCube_density : density (LongRay × ContinuumCube) ≤ ℵ₁ :=
  density_times_cube weight_longRay

theorem longRayCube_lindelofDegree : lindelofDegree (LongRay × ContinuumCube) ≤ ℵ₁ :=
  (lindelofDegree_prod_compact_right _ _).trans_le
    ((lindelofDegree_le_weight _).trans weight_longRay)

theorem longRayCube_spread : 𝔠 ≤ spread (LongRay × ContinuumCube) :=
  continuumCube_spread.trans (spread_le_of_isEmbedding (cube_slice _ ⊥))

theorem longRayCube_piCharacter : 𝔠 ≤ piCharacter (LongRay × ContinuumCube) :=
  continuumCube_piCharacter.trans
    (piCharacter_le_of_isOpenMap isOpenMap_snd continuous_snd Prod.snd_surjective)

theorem longRayCube_tightness : 𝔠 ≤ tightness (LongRay × ContinuumCube) :=
  continuumCube_tightness.trans (tightness_le_of_isEmbedding (cube_slice _ ⊥))

theorem longRayCube_pseudocharacter : 𝔠 ≤ pseudocharacter (LongRay × ContinuumCube) :=
  continuumCube_pseudocharacter.trans (pseudocharacter_le_injection
    (cube_slice LongRay ⊥).continuous (cube_slice LongRay ⊥).injective)

open _root_.OnePoint Spaces.DeletedFortCube

private theorem mk_discreteReal : #DiscreteReal = 𝔠 :=
  (mk_congr (⟨DiscreteReal.val, DiscreteReal.mk, fun _ ↦ rfl,
    fun _ ↦ rfl⟩ : DiscreteReal ≃ ℝ)).trans mk_real

private def grid (x : Fin 3 → DiscreteReal) : Space := ⟨fun i ↦ ↑(x i), 0, coe_ne_infty _⟩

private theorem grid_open (x : Fin 3 → DiscreteReal) : IsOpen ({grid x} : Set Space) := by
  have he : ({grid x} : Set Space) = ⋂ i, {z : Space | z.val i = ↑(x i)} := by
    ext z
    simp only [mem_singleton_iff, mem_iInter, mem_ofPred_eq]
    exact ⟨by rintro rfl; exact fun _ ↦ rfl, fun h ↦ Subtype.ext (funext h)⟩
  rw [he]
  apply isOpen_iInter_of_finite
  intro i
  have ho : IsOpen ({↑(x i)} : Set (OnePoint DiscreteReal)) := by
    rw [← image_singleton]
    exact OnePoint.isOpen_image_coe.mpr (isOpen_discrete _)
  exact ho.preimage (show Continuous (fun z : Space ↦ z.val i) from
    (continuous_apply i).comp continuous_subtypeVal)

private def diag (x : DiscreteReal) := grid (fun _ ↦ x)

private theorem diag_inj : Function.Injective diag :=
  fun _ _ h ↦ coe_eq_coe.mp (congrArg (fun p : Space ↦ p.val 0) h)

theorem deletedFort_cellularity : 𝔠 ≤ cellularity Space := by
  rw [← mk_discreteReal]
  exact mk_le_cellularity_of_isolated diag_inj (fun _ ↦ grid_open _)

theorem deletedFort_extent : 𝔠 ≤ extent Space := by
  rw [← mk_discreteReal, ← mk_range_eq _ diag_inj]
  apply mk_le_extent
  · have he : range diag = ⋂ i, {z : Space | z.val i = z.val 0} := by
      ext z
      rw [mem_iInter]
      constructor
      · rintro ⟨x, rfl⟩
        exact fun _ ↦ rfl
      intro hz
      obtain ⟨i, hi⟩ := z.property
      obtain ⟨a, ha⟩ := ne_infty_iff_exists.mp hi
      exact ⟨a, Subtype.ext (funext fun j ↦ ha.trans ((hz i).trans (hz j).symm))⟩
    rw [he]
    exact isClosed_iInter fun i ↦ isClosed_eq ((continuous_apply i).comp continuous_subtypeVal)
      ((continuous_apply 0).comp continuous_subtypeVal)
  rw [isDiscrete_iff_forall_mem_exists_isOpen]
  rintro _ ⟨x, rfl⟩
  exact ⟨_, grid_open (fun _ ↦ x), singleton_inter_of_mem (mem_range_self x)⟩

theorem deletedFort_pseudocharacter : 𝔠 ≤ pseudocharacter Space := by
  let y : DiscreteReal := ⟨0⟩
  let g (x : OnePoint DiscreteReal) : Space :=
    ⟨fun i ↦ if i = 0 then x else ↑y, 1, by simp⟩
  have hg : Continuous g := by
    apply Continuous.subtype_mk
    apply continuous_pi
    intro i
    by_cases h : i = 0
    · simp only [h, ↓reduceIte]
      exact continuous_id
    · simpa [h] using (continuous_const (y := (↑y : OnePoint DiscreteReal))
        (X := OnePoint DiscreteReal))
  have hi : Function.Injective g := by
    intro a b h
    simpa [g] using congrArg (fun p : Space ↦ p.val 0) h
  rw [← mk_discreteReal]
  refine (mk_le_of_injective OnePoint.coe_injective).trans
    ((mk_le_pseudocharacter (∞ : OnePoint DiscreteReal) ?_).trans
      (pseudocharacter_le_injection hg hi))
  intro U ho hm
  have hc := ((OnePoint.isOpen_iff_of_mem hm).mp ho).2.finite_of_discrete
  apply (hc.countable.image OnePoint.some).mono
  intro p hp
  obtain ⟨x, rfl⟩ := ne_infty_iff_exists.mp (show p ≠ ∞ from fun h ↦ hp (h ▸ hm))
  exact ⟨x, hp, rfl⟩

theorem deletedFort_piCharacter : piCharacter Space ≤ tightness Space := by
  have hnc : NoncompactSpace DiscreteReal := by
    have : Infinite DiscreteReal := aleph0_le_mk_iff.mp
      (mk_discreteReal.symm ▸ aleph0_lt_continuum.le)
    exact ⟨fun h ↦ infinite_univ h.finite_of_discrete⟩
  have hd : Dense (range grid) := by
    intro x
    rw [closure_subtype, ← range_comp]
    exact (DenseRange.piMap (f := fun _ : Fin 3 ↦ (OnePoint.some :
      DiscreteReal → OnePoint DiscreteReal)) (fun _ ↦ OnePoint.denseRange_coe)) x.val
  apply piCharacter_le_of_closure (aleph0_le_tightness Space)
  intro x _
  obtain ⟨D, hs, hb, hx⟩ := (tightness_le_iff
    (aleph0_le_tightness Space)).mp le_rfl _ _ (hd x)
  refine ⟨D, hb, ?_, hx⟩
  intro d h
  obtain ⟨z, rfl⟩ := hs h
  exact grid_open z

assert_standard_axioms longRayCube_pseudocharacter
assert_standard_axioms deletedFort_extent
assert_standard_axioms deletedFort_piCharacter

end TopologyByExample.Cardinals.Standard

end

end _Consolidated_004

-- Source: TopologyByExample.Cardinals.StandardFortCube
section _Consolidated_005

/-!
# Countable π-character in the deleted Fort cube

The Fréchet–Urysohn property gives a countable set witnessing any
closure membership. Applied to the dense isolated points this gives
a countable local π-base.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Cardinal Topology

namespace TopologyByExample.Cardinals.Standard

open Spaces.DeletedFortCube

theorem deletedFort_piCharacter_le_aleph0 : piCharacter Space ≤ ℵ₀ := by
  have : FrechetUrysohnSpace Space := frechetUrysohnSpace
  apply deletedFort_piCharacter.trans
  rw [tightness_le_iff le_rfl]
  intro A x hx
  obtain ⟨f, hm, ht⟩ := mem_closure_iff_seq_limit.mp hx
  exact ⟨range f, range_subset_iff.mpr hm, mk_range_le.trans_eq mk_nat,
    mem_closure_of_tendsto ht (Filter.Eventually.of_forall (fun _ ↦ mem_range_self _))⟩

assert_standard_axioms deletedFort_piCharacter_le_aleph0

end TopologyByExample.Cardinals.Standard

end

end _Consolidated_005

-- Source: TopologyByExample.Cardinals.StandardMoreOrdinals
section _Consolidated_006

/-!
# Ordinal sums, extensions and pairs of chains

The doubled endpoint of the closed ordinal has two open charts.
The Scott space of two ordinal chains with a common top has two
dense chains, neither of which contains a countable subset with
the top in its closure.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Cardinal Topology TopologicalSpace OnePoint

namespace TopologyByExample.Cardinals.Standard

theorem mk_twoLeftRays : #(LeftRay ⊕ LeftRay) = ℵ₁ := by
  change #(OmegaOne ⊕ OmegaOne) = _
  rw [mk_sum, lift_id, mk_omegaOne, add_eq_self aleph0_lt_aleph_one.le]

theorem mk_reverseNatOrdinal : #ReverseNatExtensionOmegaOne = ℵ₁ := by
  change #(OmegaOne ⊕ ℕ) = _
  rw [mk_sum, lift_id, lift_id, mk_omegaOne, mk_nat, add_eq_max aleph0_lt_aleph_one.le,
    max_eq_left aleph0_lt_aleph_one.le]

open WithOrigins

theorem weight_doubledEndpoint : weight OmegaOnePlusOneDoubledEndpoint ≤ ℵ₁ := by
  refine weight_le_of_open_cover aleph0_lt_aleph_one.le
    (mk_le_aleph0.trans aleph0_lt_aleph_one.le)
    (fun i : Bool ↦ range (chart i : OnePoint OmegaOne → OmegaOnePlusOneDoubledEndpoint))
    isOpen_range_chart (iUnion_eq_univ_iff.mp iUnion_range_chart) fun i ↦ ?_
  rw [← weight_homeomorph (isOpenEmbedding_chart i).isEmbedding.toHomeomorph]
  exact weight_omegaOnePlusOne

theorem piCharacter_doubledEndpoint : ℵ₁ ≤ piCharacter OmegaOnePlusOneDoubledEndpoint :=
  piCharacter_omegaOnePlusOne.trans (piCharacter_le_openEmbedding (isOpenEmbedding_chart false))

open TwoOmegaOneTopScottSpace

theorem mk_twoScott : #TwoOmegaOneTopScottSpace = ℵ₁ := by
  let e : TwoOmegaOneTopScottSpace ≃ (OmegaOne × Bool) ⊕ Unit :=
    ⟨fun p ↦ p.val, fun p ↦ ⟨p⟩, fun _ ↦ rfl, fun _ ↦ rfl⟩
  have h : #(OmegaOne × Bool) = ℵ₁ := by
    rw [mk_prod, lift_id, lift_id, mk_omegaOne]
    exact mul_eq_left aleph0_lt_aleph_one.le (mk_le_aleph0.trans aleph0_lt_aleph_one.le)
      (mk_ne_zero_iff.mpr inferInstance)
  rw [mk_congr e, mk_sum, lift_id, lift_id, h, add_eq_max aleph0_lt_aleph_one.le,
    max_eq_left (mk_le_aleph0.trans aleph0_lt_aleph_one.le)]

theorem weight_twoScott : weight TwoOmegaOneTopScottSpace ≤ ℵ₁ := by
  let A := {U : Set TwoOmegaOneTopScottSpace | IsOpen U ∧ U.Nonempty}
  have hs : A ⊆ range (fun p : OmegaOne × OmegaOne ↦ basicOpen p.1 p.2) := by
    rintro U ⟨hu, hn⟩
    obtain h | ⟨a, b, _, _, rfl⟩ := TwoOmegaOneTopScottSpace.isOpen_iff.mp hu
    · exact (hn.ne_empty h).elim
    exact ⟨(a, b), rfl⟩
  rw [weight_le_iff aleph0_lt_aleph_one.le]
  refine ⟨A, isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ h.1)
    (fun x U hx hu ↦ ⟨U, ⟨hu, x, hx⟩, hx, Subset.rfl⟩),
    (mk_le_mk_of_subset hs).trans (mk_range_le.trans ?_)⟩
  rw [mk_prod, lift_id, mk_omegaOne, mul_eq_self aleph0_lt_aleph_one.le]

theorem piCharacter_twoScott : ℵ₁ ≤ piCharacter TwoOmegaOneTopScottSpace := by
  let f (a : OmegaOne) : TwoOmegaOneTopScottSpace := ⟨.inl (a, false)⟩
  have hd : DenseRange f := by
    intro x
    refine mem_closure_iff.mpr fun U hu hx ↦ ?_
    obtain h | ⟨a, b, _, _, rfl⟩ := TwoOmegaOneTopScottSpace.isOpen_iff.mp hu
    · exact (Set.notMem_empty x (h ▸ hx)).elim
    exact ⟨f a, show a ≤ a from le_rfl, mem_range_self a⟩
  rw [aleph_one_le_iff]
  by_contra! hc
  obtain ⟨S, hs, hx⟩ := exists_small_accumulating_image hd ⟨.inr ()⟩
  obtain ⟨a, ha⟩ := OmegaOne.bddAbove_of_countable (le_aleph0_iff_set_countable.mp (hs.trans hc))
  have ho : IsOpen (basicOpen (Order.succ a) ⊥) :=
    TwoOmegaOneTopScottSpace.isOpen_iff.mpr (Or.inr
      ⟨_, _, Or.inr ⟨a, rfl⟩, Or.inl rfl, rfl⟩)
  obtain ⟨_, hv, b, hb, rfl⟩ := mem_closure_iff.mp hx _ ho trivial
  exact (Order.lt_succ a).not_ge ((show Order.succ a ≤ b from hv).trans (ha hb))

assert_standard_axioms mk_twoLeftRays
assert_standard_axioms mk_reverseNatOrdinal
assert_standard_axioms weight_doubledEndpoint
assert_standard_axioms piCharacter_doubledEndpoint
assert_standard_axioms weight_twoScott
assert_standard_axioms piCharacter_twoScott

end TopologyByExample.Cardinals.Standard

end

end _Consolidated_006

-- Source: TopologyByExample.Cardinals.StandardNatPower
section _Consolidated_007

/-!
# Large powers of the discrete naturals

A closed discrete family of size 𝔠 in ℕ^𝔠 yields one of size 2^𝔠 in
ℕ^(2^𝔠). The new codes record a coordinate witnessing disagreement
with each alternative. Bounded alphabets suffice to compute density.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Cardinal Topology

namespace TopologyByExample.Cardinals.Standard

namespace NatPower

open NaturalsContinuumPower

private abbrev Index := unitInterval ⊕ (Set unitInterval × unitInterval)

private theorem mk_index : #Index ≤ #(Set unitInterval) := by
  simp only [mk_sum, mk_prod, lift_id, mk_set, mk_unitInterval]
  have hc := aleph0_le_continuum.trans (cantor 𝔠).le
  exact (add_le_add (cantor 𝔠).le
    ((mul_le_mul' le_rfl (cantor 𝔠).le).trans_eq (mul_eq_self hc))).trans_eq (add_eq_self hc)

private theorem exists_coord (A B : Set unitInterval) :
    ∃ i, (i ∈ A ↔ i ∈ B) → A = B := by
  by_contra! h
  have he : A = B := Set.ext (fun i ↦ (h i).1)
  exact (h 0).2 he

private def coord (A B : Set unitInterval) := (exists_coord A B).choose

private def code (A : Set unitInterval) : Index → ℕ := by
  classical
  exact Sum.elim (fun i ↦ if i ∈ A then 1 else 0) (fun p ↦ distanceCode (coord A p.1) p.2)

private theorem code_one {A : Set unitInterval} {i : unitInterval} :
    code A (.inl i) = 1 ↔ i ∈ A := by
  classical
  simp [code]

private theorem injective : Function.Injective code :=
  fun _ _ he ↦ Set.ext (fun _ ↦ code_one.symm.trans (he ▸ code_one))

/-- A coordinate in the block addressed by a possible limit and one bit
of the original subset suffice to isolate a single candidate. -/
private theorem isolate {y : Index → ℕ} (hy : y ∈ closure (range code)) :
    ∃ U, IsOpen U ∧ y ∈ U ∧ U ∩ range code = {y} := by
  let B := {i | y (.inl i) = 1}
  let block (x : Index → ℕ) (j : unitInterval) := x (.inr (B, j))
  have hc : Continuous block := continuous_pi (fun _ ↦ continuous_apply _)
  have hr : block y ∈ range distanceCode := by
    refine (closure_minimal ?_ (isClosed_range_distanceCode.preimage hc)) hy
    rintro _ ⟨A, rfl⟩
    exact ⟨coord A B, rfl⟩
  obtain ⟨i, hi⟩ := hr
  have hz : y (.inr (B, i)) = 0 :=
    (congrFun hi i).symm.trans ((distanceCode_eq_zero_iff i i).mpr rfl)
  classical
  let F : Finset Index := {.inl i, .inr (B, i)}
  let U := DiscreteNaturalsPower.cylinder y F
  have ho : IsOpen U := DiscreteNaturalsPower.isOpen_cylinder _ _
  have hu : y ∈ U := DiscreteNaturalsPower.mem_cylinder _ _
  have hs : U ∩ range code ⊆ {code B} := by
    rintro _ ⟨hx, A, rfl⟩
    have hx := DiscreteNaturalsPower.mem_cylinder_iff.mp hx
    have hδ : coord A B = i := (distanceCode_eq_zero_iff _ _).mp
      ((hx (.inr (B, i)) (by simp [F])).trans hz)
    have he : i ∈ A ↔ i ∈ B := code_one.symm.trans
      (Iff.of_eq (congrArg (· = 1) (hx (.inl i) (by simp [F]))))
    have hAB : A = B := (exists_coord A B).choose_spec (by
      change coord A B ∈ A ↔ coord A B ∈ B
      rw [hδ]
      exact he)
    exact congrArg code hAB
  have he : y = code B := by
    by_contra hn
    obtain ⟨z, ⟨hzU, hzB⟩, hzC⟩ := mem_closure_iff.mp hy _
      (ho.inter isClosed_singleton.isOpen_compl) ⟨hu, hn⟩
    exact hzB (hs ⟨hzU, hzC⟩)
  rw [← he] at hs
  exact ⟨U, ho, hu, Subset.antisymm hs (singleton_subset_iff.mpr
    ⟨hu, he.symm ▸ mem_range_self _⟩)⟩

private theorem closed_code : IsClosed (range code) := by
  rw [← closure_subset_iff_isClosed]
  intro y hy
  obtain ⟨U, _, _, he⟩ := isolate hy
  exact (show y ∈ U ∩ range code from he.symm ▸ mem_singleton _).2

private theorem discrete_code : IsDiscrete (range code) := by
  rw [isDiscrete_iff_forall_mem_exists_isOpen]
  intro y hy
  obtain ⟨U, ho, _, he⟩ := isolate (subset_closure hy)
  exact ⟨U, ho, he⟩

theorem extent_super : (2 : Cardinal.{0}) ^ 𝔠 ≤ extent NaturalsSupercontinuumPower := by
  obtain ⟨e⟩ := mk_index
  obtain ⟨_, he⟩ := DiscreteNaturalsPower.exists_isClosedEmbedding e
  refine le_trans ?_ (extent_le_of_isClosedEmbedding he)
  rw [← mk_unitInterval, ← mk_set, ← mk_range_eq _ injective]
  exact mk_le_extent closed_code discrete_code

open DiscreteNaturalsPower

private theorem density_aux : density (Set ℝ → ℕ) ≤ logPower := by
  have hκ := aleph0_lt_aleph_one.le.trans aleph_one_le_logPower
  choose D hd hb using fun n : ℕ ↦ (density_le_iff hκ).mp (density_power (Fin (n + 2))).le
  let f (n : ℕ) (x : Set ℝ → Fin (n + 2)) (i : Set ℝ) := (x i).val
  have hc (n : ℕ) : Continuous (f n) :=
    continuous_pi fun i ↦ continuous_of_discreteTopology.comp (continuous_apply i)
  rw [density_le_iff hκ]
  refine ⟨⋃ n, f n '' D n, ?_, (mk_iUnion_le _).trans
    ((mul_le_mul' (mk_nat.trans_le hκ) (ciSup_le' fun n ↦
      mk_image_le.trans (hb n))).trans_eq (mul_eq_self hκ))⟩
  rw [dense_iff_inter_open]
  intro U ho ⟨x, hx⟩
  obtain ⟨F, hs⟩ := exists_cylinder ho hx
  let n := F.sup x
  have hu : (f n ⁻¹' U).Nonempty := by
    refine ⟨fun i ↦ ⟨min (x i) n, lt_of_le_of_lt (min_le_right _ _) (by omega)⟩, hs ?_⟩
    rw [DiscreteNaturalsPower.mem_cylinder_iff]
    intro i hi
    exact min_eq_left (Finset.le_sup (f := x) hi)
  obtain ⟨z, hz, hz'⟩ := (hd n).inter_open_nonempty _ (ho.preimage (hc n)) hu
  exact ⟨_, hz, mem_iUnion.mpr ⟨n, mem_image_of_mem _ hz'⟩⟩

theorem density_super : density NaturalsSupercontinuumPower = logPower := by
  apply le_antisymm
  · obtain ⟨e⟩ : Nonempty (Set unitInterval ≃ Set ℝ) := by
      apply Cardinal.eq.mp
      rw [mk_set, mk_set, mk_unitInterval, mk_real]
    exact (density_homeomorph (Homeomorph.piCongrLeft (Y := fun _ ↦ ℕ) e)).trans_le density_aux
  unfold logPower
  apply csInf_le'
  have ht := mk_le_tightness_power (Set unitInterval) ℕ
  rw [mk_set, mk_unitInterval] at ht
  exact ht.trans ((tightness_le_character _).trans
    ((character_le_weight _).trans (weight_le_two_pow_density _)))

theorem weight_super : weight NaturalsSupercontinuumPower ≤ 2 ^ 𝔠 :=
  weight_power_le (by rw [mk_set, mk_unitInterval]) ((weight_eq_aleph0_iff.mpr
    inferInstance).trans_le (aleph0_le_continuum.trans (cantor 𝔠).le))

theorem piCharacter_super : (2 : Cardinal.{0}) ^ 𝔠 ≤ piCharacter NaturalsSupercontinuumPower := by
  simpa only [mk_set, mk_unitInterval] using (coords_le_power (Set unitInterval) ℕ).2.1

theorem pseudocharacter_super :
    (2 : Cardinal.{0}) ^ 𝔠 ≤ pseudocharacter NaturalsSupercontinuumPower := by
  simpa only [mk_set, mk_unitInterval] using (coords_le_power (Set unitInterval) ℕ).2.2

theorem tightness_super : (2 : Cardinal.{0}) ^ 𝔠 ≤ tightness NaturalsSupercontinuumPower := by
  simpa only [mk_set, mk_unitInterval] using mk_le_tightness_power (Set unitInterval) ℕ

theorem piCharacter_nat : 𝔠 ≤ piCharacter NaturalsContinuumPower :=
  mk_unitInterval.ge.trans (coords_le_power unitInterval ℕ).2.1

theorem pseudocharacter_nat : 𝔠 ≤ pseudocharacter NaturalsContinuumPower :=
  mk_unitInterval.ge.trans (coords_le_power unitInterval ℕ).2.2

theorem tightness_nat : 𝔠 ≤ tightness NaturalsContinuumPower :=
  mk_unitInterval.ge.trans (mk_le_tightness_power unitInterval ℕ)

theorem extent_real : 𝔠 ≤ extent RealsContinuumPower :=
  (continuum_le_extent_of_exists_closed_discrete closedDiscreteContinuum).trans
    (extent_le_of_isClosedEmbedding RealsContinuumPower.isClosedEmbedding_naturals)

theorem piCharacter_real : 𝔠 ≤ piCharacter RealsContinuumPower :=
  mk_unitInterval.ge.trans (coords_le_power unitInterval ℝ).2.1

theorem pseudocharacter_real : 𝔠 ≤ pseudocharacter RealsContinuumPower :=
  mk_unitInterval.ge.trans (coords_le_power unitInterval ℝ).2.2

theorem tightness_real : 𝔠 ≤ tightness RealsContinuumPower :=
  mk_unitInterval.ge.trans (mk_le_tightness_power unitInterval ℝ)

assert_standard_axioms extent_super
assert_standard_axioms density_super
assert_standard_axioms extent_real

end NatPower

end TopologyByExample.Cardinals.Standard

end

end _Consolidated_007

-- Source: TopologyByExample.Cardinals.StandardRays
section _Consolidated_008

/-!
# Cofinite rays and a reversed tail

In the cofinite left rays an infinite bounded set is dense above its bound.
In the cofinite right rays any nonempty open has countable complement.
Adding a reversed copy of the natural numbers above the closed ordinal
interval gives a countable local π-base at its last ordinal.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Cardinal Topology TopologicalSpace Filter

namespace TopologyByExample.Cardinals.Standard

/-- An infinite subspace has a countable initial segment with infinitely many points,
and this segment is dense in the whole subspace. -/
theorem hereditaryDensity_cofiniteLeft :
    hereditaryDensity CofiniteLeftRayOmegaOne = ℵ₀ := by
  refine le_antisymm ((hereditaryDensity_le_iff le_rfl).mpr ?_) (aleph0_le_hereditaryDensity _)
  intro S
  by_cases hs : S.Finite
  · exact (density_le_card _).trans ((card_le_iff le_rfl).mpr
      (le_aleph0_iff_set_countable.mpr hs.countable))
  obtain ⟨T, ht, htc, hti⟩ := Set.Infinite.exists_subset_countable_infinite hs
  obtain ⟨b, hb⟩ : BddAbove T := OmegaOne.bddAbove_of_countable htc
  let D : Set S := Subtype.val ⁻¹' Iic b
  refine (density_le_iff le_rfl).mpr ⟨D, ?_, le_aleph0_iff_set_countable.mpr ?_⟩
  · intro x
    by_cases hx : x.val ≤ b
    · exact subset_closure hx
    rw [IsInducing.subtypeVal.closure_eq_preimage_closure_image]
    refine CofiniteLeftRayOmegaOne.mem_closure_of_infinite (hti.mono ?_)
    intro y hy
    exact ⟨⟨⟨y, ht hy⟩, hb hy, rfl⟩, (hb hy).trans (le_of_not_ge hx)⟩
  · have hc : (Iic b).Countable := OmegaOne.countable_Iic b
    exact hc.preimage Subtype.val_injective

section Right

open CofiniteRightRayOmegaOnePlusOne

/-- There are only ℵ₁ possible finite sets of exceptions. -/
theorem weight_cofiniteRight : weight CofiniteRightRayOmegaOnePlusOne ≤ ℵ₁ := by
  classical
  let f (p : OmegaOne × Finset CofiniteRightRayOmegaOnePlusOne) :=
    Ici (point p.1) \ (p.2 : Set CofiniteRightRayOmegaOnePlusOne)
  have hi : basis ⊆ range f := by
    rintro _ ⟨a, F, hf, rfl⟩
    exact ⟨(a, hf.toFinset), by simp [f]⟩
  refine (weight_le_iff aleph0_lt_aleph_one.le).mpr
    ⟨_, isTopologicalBasis, (mk_le_mk_of_subset hi).trans (mk_range_le.trans ?_)⟩
  rw [mk_prod, lift_id, lift_id, mk_omegaOne]
  have : Infinite CofiniteRightRayOmegaOnePlusOne :=
    aleph0_le_mk_iff.mp (cardinality.symm ▸ aleph0_lt_aleph_one.le)
  rw [mk_finset_of_infinite, cardinality, mul_eq_self aleph0_lt_aleph_one.le]

/-- Nonempty opens contain all but countably many points. -/
theorem piCharacter_cofiniteRight : ℵ₁ ≤ piCharacter CofiniteRightRayOmegaOnePlusOne := by
  rw [← cardinality]
  apply mk_le_piCharacter ⊤
  intro U ho hu
  obtain ⟨a, ha⟩ := contains_tail ho hu
  refine (((OmegaOne.countable_Iic a).image point).union (countable_singleton ⊤)).mono ?_
  intro x hx
  by_cases he : x = ⊤
  · exact Or.inr he
  obtain ⟨b, hb⟩ := WithTop.ne_top_iff_exists.mp
    (show (x : WithTop OmegaOne) ≠ ⊤ from he)
  have he' : point b = x := hb
  exact Or.inl ⟨b, le_of_not_ge fun h ↦ hx (he' ▸ ha _ h), he'⟩

end Right

section Reverse

open OmegaOnePlusOnePlusReverseOmega

/-- An open countable neighbourhood in a scattered space supplies countably
many isolated points accumulating at its centre. -/
theorem isolated_of_countable_open {X : Type} [TopologicalSpace X] (hs : ScatteredSpace X)
    {x : X} {U : Set X} (ho : IsOpen U) (hu : U.Countable) (hx : x ∈ U) :
    ∃ D : Set X, #D ≤ ℵ₀ ∧ (∀ d ∈ D, IsOpen ({d} : Set X)) ∧ x ∈ closure D := by
  refine ⟨{d ∈ U | IsOpen ({d} : Set X)}, le_aleph0_iff_set_countable.mpr
    (hu.mono fun _ h ↦ h.1), fun _ h ↦ h.2, mem_closure_iff.mpr ?_⟩
  intro V hv hxv
  obtain ⟨d, hd, W, hw, he⟩ := scatteredSpace_iff_exists_isolated.mp hs (V ∩ U)
    ⟨x, hxv, hx⟩
  refine ⟨d, hd.1, hd.2, (isOpen_singleton_iff_nhds_eq_pure _).mpr ?_⟩
  exact le_antisymm (le_pure_iff.mpr (mem_of_superset
    (inter_mem hw ((hv.inter ho).mem_nhds hd)) he)) (pure_le_nhds d)

/-- The reversed tail provides the isolated points at the exceptional limit. -/
theorem piCharacter_reverseOmega : piCharacter OmegaOnePlusOnePlusReverseOmega = ℵ₀ := by
  refine le_antisymm (piCharacter_le_of_closure le_rfl ?_) (aleph0_le_piCharacter _)
  intro x hx
  rcases eq_ofTop_or_eq_ofNat x with ⟨a, rfl⟩ | ⟨n, rfl⟩
  · cases a using WithTop.recTopCoe with
    | top =>
      refine ⟨range ofNat, le_aleph0_iff_set_countable.mpr (countable_range _), ?_,
        mem_closure_of_tendsto tendsto_ofNat (Eventually.of_forall fun _ ↦ mem_range_self _)⟩
      rintro _ ⟨n, rfl⟩
      exact isOpen_singleton_ofNat n
    | coe a =>
      refine isolated_of_countable_open scatteredSpace (isOpen_Iic_ofTop_coe a) ?_
        (mem_Iic.mpr le_rfl)
      refine ((OmegaOne.countable_Iic a).image fun b ↦ ofTop (b : WithTop OmegaOne)).mono ?_
      intro y hy
      rcases eq_ofTop_or_eq_ofNat y with ⟨b, rfl⟩ | ⟨n, rfl⟩
      · cases b using WithTop.recTopCoe with
        | top => exact (WithTop.coe_ne_top (top_le_iff.mp (ofTop_le_ofTop.mp hy))).elim
        | coe b => exact ⟨b, WithTop.coe_le_coe.mp (ofTop_le_ofTop.mp hy), rfl⟩
      · exact (not_ofNat_le_ofTop hy).elim
  · exact (hx (isOpen_singleton_ofNat n)).elim

/-- The complete order is compact, so its cardinality bounds its weight. -/
theorem weight_reverseOmega : weight OmegaOnePlusOnePlusReverseOmega ≤ ℵ₁ := by
  obtain ⟨o, ho⟩ := exists_completeLinearOrder_orderTopology
  let := o
  have : CompactSpace OmegaOnePlusOnePlusReverseOmega := inferInstance
  exact (weight_le_networkWeight_of_compact _).trans ((networkWeight_le_card _).trans
    ((card_le_iff aleph0_lt_aleph_one.le).mpr OrdinalCardinalities.reverseOmega.le))

end Reverse

assert_standard_axioms hereditaryDensity_cofiniteLeft
assert_standard_axioms weight_cofiniteRight
assert_standard_axioms piCharacter_cofiniteRight
assert_standard_axioms piCharacter_reverseOmega
assert_standard_axioms weight_reverseOmega

end TopologyByExample.Cardinals.Standard

end

end _Consolidated_008

-- Source: TopologyByExample.Cardinals.StandardRigidCube
section _Consolidated_009

/-!
# The rigid continuum cube has countable π-weight

The compact attachment is a closed subspace of the product with a
Hilbert cube. The original continuum cube embeds in the base. Outside
the base, countably many closed metrizable fibres suffice to cover a
dense open set, so Baire's theorem gives countable π-weight.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Cardinal Topology

namespace TopologyByExample.Cardinals.Standard

open TopologicalSpace

/-- A dense union of countably many second-countable open subspaces
gives a countable π-base. -/
theorem piWeight_le_of_dense_countable_cover {X : Type} [TopologicalSpace X]
    (U : ℕ → Set X) (ho : ∀ n, IsOpen (U n)) (hs : ∀ n, SecondCountableTopology (U n))
    (hd : Dense (⋃ n, U n)) : piWeight X ≤ ℵ₀ := by
  choose B hB hb using fun n ↦ (piWeight_le_iff le_rfl).mp
    ((piWeight_le_weight _).trans_eq (weight_eq_aleph0_iff.mpr (hs n)))
  let C (n : ℕ) := image (Subtype.val : U n → X) '' B n
  rw [piWeight_le_iff le_rfl]
  refine ⟨⋃ n, C n, ⟨?_, ?_⟩, (mk_iUnion_le _).trans ?_⟩
  · intro V hv
    obtain ⟨n, S, hm, rfl⟩ := mem_iUnion.mp hv
    exact ⟨(ho n).isOpenMap_subtypeVal _ ((hB n).1 S hm).1, ((hB n).1 S hm).2.image _⟩
  · intro V hv hn
    obtain ⟨x, hx, hx'⟩ := hd.inter_open_nonempty _ hv hn
    obtain ⟨n, hu⟩ := mem_iUnion.mp hx'
    obtain ⟨S, hS, hsub⟩ := (hB n).2 _ (hv.preimage continuous_subtypeVal) ⟨⟨x, hu⟩, hx⟩
    exact ⟨_, mem_iUnion.mpr ⟨n, mem_image_of_mem _ hS⟩, image_subset_iff.mpr hsub⟩
  exact (mul_le_mul' mk_nat.le (ciSup_le' fun n ↦ mk_image_le.trans (hb n))).trans_eq
    (mul_eq_self le_rfl)

namespace RigidCube

variable {K : Type} [TopologicalSpace K] {d : ℕ → K}

private def branch (d : ℕ → K) (n : ℕ) (z : RigidSubtree n) : RigidAttachment K d :=
  ⟨(d n, z.val), Or.inr ⟨n, rfl, z.property⟩⟩

private theorem continuous_branch (n : ℕ) : Continuous (branch d n) :=
  (continuous_const.prodMk continuous_subtypeVal).subtype_mk _

private theorem dense_off_base (hd : Dense (range d)) :
    Dense {x : RigidAttachment K d | x.val.2 ≠ 0} := by
  rw [dense_iff_inter_open]
  intro U ho ⟨z, hz⟩
  by_cases h : z.val.2 = 0
  · have hm : z.val.1 ∈ RigidAttachment.baseIncl ⁻¹' U := by
      have he : RigidAttachment.baseIncl (d := d) z.val.1 = z :=
        Subtype.ext (Prod.ext rfl h.symm)
      rw [mem_preimage, he]
      exact hz
    obtain ⟨_, ha, n, rfl⟩ := hd.inter_open_nonempty _
      (ho.preimage RigidAttachment.isClosedEmbedding_baseIncl.continuous) ⟨_, hm⟩
    let V := branch d n ⁻¹' U
    have hv : IsOpen V := ho.preimage (continuous_branch _)
    have hr : RigidSubtree.root n ∈ V := ha
    obtain ⟨y, hy, hn⟩ : ∃ y ∈ V, y ≠ RigidSubtree.root n := by
      by_contra! he
      have hs : V = {RigidSubtree.root n} :=
        Subset.antisymm (fun y hy ↦ he y hy) (singleton_subset_iff.mpr hr)
      have hall := (show IsClopen V from ⟨hs.symm ▸ isClosed_singleton, hv⟩).eq_univ ⟨_, hr⟩
      obtain ⟨w, hw⟩ := exists_ne (RigidSubtree.root n)
      exact hw (he w (hall.symm ▸ mem_univ _))
    exact ⟨_, hy, fun h ↦ hn (Subtype.ext h)⟩
  exact ⟨z, hz, h⟩

/-- The fibres over the countable attaching set contain a dense open set. -/
theorem piWeight_attachment [T2Space K] [CompactSpace K] (hd : Dense (range d)) :
    piWeight (RigidAttachment K d) ≤ ℵ₀ := by
  have : CompactSpace (RigidAttachment K d) := RigidAttachment.compactSpace
  let F (n : ℕ) := {x : RigidAttachment K d | x.val.1 = d n}
  have hc (n : ℕ) : IsClosed (F n) :=
    isClosed_eq (continuous_fst.comp continuous_subtypeVal) continuous_const
  have ho : IsOpen {x : RigidAttachment K d | x.val.2 ≠ 0} :=
    (isClosed_eq (continuous_snd.comp continuous_subtypeVal) continuous_const).isOpen_compl
  have hu : {x : RigidAttachment K d | x.val.2 ≠ 0} ⊆ ⋃ n, F n := by
    intro x hx
    obtain ⟨n, hn, _⟩ := x.property.resolve_left hx
    exact mem_iUnion.mpr ⟨n, hn⟩
  refine piWeight_le_of_dense_countable_cover (fun n ↦ interior (F n))
    (fun _ ↦ isOpen_interior) ?_ (ho.isGδ.dense_iUnion_interior_of_closed (dense_off_base hd) hc hu)
  intro n
  let f : interior (F n) → ℕ → unitInterval := fun x ↦ x.val.val.2
  let g (t : ℕ → unitInterval) := (d n, t)
  have he : g ∘ f = (fun x : interior (F n) ↦ x.val.val) :=
    funext fun x ↦ Prod.ext (show x.val.val.1 = d n from interior_subset x.property).symm rfl
  have hi : IsInducing f := by
    apply IsInducing.of_comp (g := g)
      (continuous_snd.comp (continuous_subtypeVal.comp continuous_subtypeVal))
      (continuous_const.prodMk continuous_id)
    change IsInducing (g ∘ f)
    rw [he]
    exact (IsInducing.subtypeVal (t := {x | RigidAttachmentsConstruction.IsRigidAttachmentPoint
      d x})).comp (IsInducing.subtypeVal (t := interior (F n)))
  exact hi.secondCountableTopology

open Spaces.RigidContinuumCube

theorem piWeight_le : piWeight Space ≤ ℵ₀ :=
  piWeight_attachment continuumCubeProdDenseSeq_dense

private theorem embed : ∃ f : ContinuumCube → Space, IsEmbedding f := by
  have he : IsEmbedding (fun x : ContinuumCube ↦ (x, (0 : unitInterval))) :=
    IsEmbedding.of_comp (continuous_id.prodMk continuous_const) continuous_fst IsEmbedding.id
  exact ⟨_, RigidAttachment.isClosedEmbedding_baseIncl.isEmbedding.comp he⟩

theorem weight_le : weight Space ≤ 𝔠 := by
  refine (weight_subtype_le {x | RigidAttachmentsConstruction.IsRigidAttachmentPoint
    continuumCubeProdDenseSeq x}).trans ?_
  rw [weight_prod, weight_prod]
  exact max_le (max_le continuumCube_weight
    ((weight_eq_aleph0_iff.mpr inferInstance).trans_le aleph0_le_continuum))
    ((weight_eq_aleph0_iff.mpr inferInstance).trans_le aleph0_le_continuum)

theorem size : #Space = 2 ^ 𝔠 := by
  obtain ⟨_, he⟩ := embed
  exact le_antisymm ((mk_le_card Space).trans
    ((card_le_two_pow_weight _).trans (power_le_power_left two_ne_zero weight_le)))
    (ContinuumCube.cardinality.ge.trans (mk_le_of_injective he.injective))

theorem spread_lower : 𝔠 ≤ spread Space := by
  obtain ⟨_, he⟩ := embed
  exact continuumCube_spread.trans (spread_le_of_isEmbedding he)

theorem tightness_lower : 𝔠 ≤ tightness Space := by
  obtain ⟨_, he⟩ := embed
  exact continuumCube_tightness.trans (tightness_le_of_isEmbedding he)

theorem pseudocharacter_lower : 𝔠 ≤ pseudocharacter Space := by
  obtain ⟨_, he⟩ := embed
  exact continuumCube_pseudocharacter.trans
    (pseudocharacter_le_injection he.continuous he.injective)

assert_standard_axioms size
assert_standard_axioms piWeight_attachment

end RigidCube

end TopologyByExample.Cardinals.Standard

end

end _Consolidated_009

-- Source: TopologyByExample.Cardinals.StandardRules
section _Consolidated_010

/-!
# Scattered and almost discrete spaces

In scattered spaces the isolated points are dense in the space. Applying
the same argument in every subspace gives a bound on hereditary density.
If there is just one non-isolated point, every open set containing it has
closed discrete complement.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

open Set Cardinal Topology

namespace TopologyByExample.Cardinals.Standard

open Filter

variable (X : Type u) [TopologicalSpace X]

/-- All points but one supply a family of disjoint open singletons. -/
theorem card_le_cellularity_of_almostDiscrete [AlmostDiscreteSpace X] :
    card X ≤ cellularity X := by
  obtain ⟨p, _, hp⟩ := AlmostDiscreteSpace.exists_not_isOpen_singleton (X := X)
  let D := ({p} : Set X)ᶜ
  have hd : #D ≤ cellularity X :=
    mk_le_cellularity_of_isolated (f := (Subtype.val : D → X))
      Subtype.val_injective (fun d ↦ hp _ d.property)
  have he : (Set.univ : Set X) = insert p D := by ext; simp [D, or_not]
  rw [card_le_iff (aleph0_le_cellularity X), ← mk_univ, he]
  exact mk_insert_le.trans ((add_le_add hd le_rfl).trans_eq
    (add_one_eq (aleph0_le_cellularity X)))

/-- One member covering the unique non-isolated point and at most one
per point of the remaining closed discrete set form a subcover. -/
theorem lindelofDegree_le_extent_of_almostDiscrete [AlmostDiscreteSpace X] :
    lindelofDegree X ≤ extent X := by
  obtain ⟨p, _, hp⟩ := AlmostDiscreteSpace.exists_not_isOpen_singleton (X := X)
  rw [lindelofDegree_le_iff (aleph0_le_extent X)]
  intro U ho hu
  have hc (x : X) : ∃ V ∈ U, x ∈ V := mem_sUnion.mp (hu.symm ▸ mem_univ x)
  obtain ⟨V, hv, hm⟩ := hc p
  have hd : IsDiscrete Vᶜ := by
    apply isDiscrete_iff_forall_mem_exists_isOpen.mpr
    intro x hx
    have hne : x ≠ p := fun h ↦ hx (h.symm ▸ hm)
    exact ⟨{x}, hp _ hne, inter_eq_left.mpr (singleton_subset_iff.mpr hx)⟩
  choose g hg hs using fun x : (Vᶜ : Set X) ↦ hc x.val
  refine ⟨insert V (range g), insert_subset hv (range_subset_iff.mpr hg), ?_, ?_⟩
  · have hb := mk_le_extent (ho _ hv).isClosed_compl hd
    exact mk_insert_le.trans ((add_le_add (mk_range_le.trans hb) le_rfl).trans_eq
      (add_one_eq (aleph0_le_extent X)))
  apply eq_univ_of_forall
  intro x
  by_cases h : x ∈ V
  · exact mem_sUnion.mpr ⟨_, mem_insert _ _, h⟩
  exact mem_sUnion.mpr ⟨_, mem_insert_of_mem _ (mem_range_self _), hs ⟨x, h⟩⟩

private theorem dense_isolated [ScatteredSpace X] : Dense {x : X | IsOpen ({x} : Set X)} := by
  apply dense_iff_inter_open.mpr
  intro U ho hn
  obtain ⟨x, hx, V, hv, hs⟩ := ScatteredSpace.exists_isolated hn
  refine ⟨x, hx, isOpen_iff_mem_nhds.mpr ?_⟩
  rintro y (rfl : y = x)
  exact mem_of_superset (inter_mem hv (ho.mem_nhds hx)) hs

/-- Open singletons give a π-base in every scattered space. -/
theorem piWeight_le_cellularity_of_scattered [ScatteredSpace X] :
    piWeight X ≤ cellularity X := by
  let D := {x : X | IsOpen ({x} : Set X)}
  have hd : #D ≤ cellularity X :=
    mk_le_cellularity_of_isolated (f := (Subtype.val : D → X))
      Subtype.val_injective (fun d ↦ d.property)
  refine (piWeight_le_iff (aleph0_le_cellularity X)).mpr
    ⟨(fun x ↦ ({x} : Set X)) '' D, ⟨?_, ?_⟩, mk_image_le.trans hd⟩
  · rintro _ ⟨x, hx, rfl⟩
    exact ⟨hx, singleton_nonempty _⟩
  intro U ho hn
  obtain ⟨x, hx, hd⟩ := dense_iff_inter_open.mp (dense_isolated X) _ ho hn
  exact ⟨_, mem_image_of_mem _ hd, singleton_subset_iff.mpr hx⟩

/-- Witness closure with a small set of isolated points at each point. -/
theorem piCharacter_le_tightness_of_scattered [ScatteredSpace X] :
    piCharacter X ≤ tightness X := by
  apply piCharacter_le_of_closure (aleph0_le_tightness X)
  intro x _
  obtain ⟨D, hs, hd, hx⟩ := (tightness_le_iff (X := X)
    (aleph0_le_tightness X)).mp le_rfl _ x (dense_isolated X x)
  exact ⟨D, hd, fun _ h ↦ hs h, hx⟩

/-- Each scattered subspace has a dense discrete set of isolated points. -/
theorem hereditaryDensity_le_spread_of_scattered [ScatteredSpace X] :
    hereditaryDensity X ≤ spread X := by
  rw [hereditaryDensity_le_iff (aleph0_le_spread X)]
  intro S
  let : ScatteredSpace S := ScatteredSpace.of_injective Subtype.val_injective continuous_subtypeVal
  exact (density_le_piWeight S).trans ((piWeight_le_cellularity_of_scattered S).trans
    ((cellularity_le_spread S).trans (spread_le_of_isEmbedding IsEmbedding.subtypeVal)))

end TopologyByExample.Cardinals.Standard

end

end _Consolidated_010

-- Source: TopologyByExample.Cardinals.StandardQualitative
section _Consolidated_011

/-!
# Countability consequences of bounds on standard classes

In scattered spaces, countable tightness controls local π-bases and
countable spread controls hereditary separability. In compact Hausdorff
spaces, a countable network suffices for a countable base.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Cardinal TopologicalSpace

universe u

namespace TopologyByExample.Cardinals.Standard

open CardinalCharacteristics

theorem aleph_one_le_dominating : ℵ₁ ≤ dominatingNumber :=
  aleph_one_le_iff.mpr (aleph0_lt_boundingNumber.trans_le boundingNumber_le_dominatingNumber)

variable {X : Type u} [TopologicalSpace X]

theorem countablePiCharacter_of_scattered [ScatteredSpace X] [CountablyTightSpace X] :
    CountablePiCharacter X :=
  piCharacter_eq_aleph0_iff.mp (le_antisymm
    ((piCharacter_le_tightness_of_scattered X).trans_eq
      (tightness_eq_aleph0_iff.mpr inferInstance)) (aleph0_le_piCharacter X))

theorem hereditarilySeparable_of_scattered [ScatteredSpace X] [CountableSpread X] :
    HereditarilySeparableSpace X :=
  hereditaryDensity_countable_iff.mp (le_antisymm
    ((hereditaryDensity_le_spread_of_scattered X).trans_eq
      (spread_eq_aleph0_iff.mpr inferInstance)) (aleph0_le_hereditaryDensity X))

theorem secondCountable_of_compact [CompactSpace X] [T2Space X] [CountableNetwork X] :
    SecondCountableTopology X :=
  weight_eq_aleph0_iff.mp ((weight_eq_networkWeight_of_compact X).trans
    (networkWeight_eq_aleph0_iff.mpr inferInstance))

theorem mk_le_continuum_of_almostDiscrete [AlmostDiscreteSpace X] (h : density X ≤ 𝔠) :
    #X ≤ (𝔠 : Cardinal.{u}) :=
  (mk_le_card X).trans ((card_le_cellularity_of_almostDiscrete X).trans
    ((cellularity_le_density X).trans h))

end TopologyByExample.Cardinals.Standard

end

end _Consolidated_011

-- Source: TopologyByExample.Cardinals.StandardSeparation
section _Consolidated_012

/-!
# Separating at most ℵ₂ points from countable sets

We recursively construct ℵ₂ functions on ω₁. Each is eventually larger
than every earlier function. Their graphs have pairwise countable intersections
and so separate each function from every countable collection of the others.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

open Set Cardinal Topology

namespace TopologyByExample.Cardinals.Standard

open Order

private abbrev Index := (ℵ₁ : Cardinal.{u}).ord.ToType
private abbrev Stage := (aleph (2 : Ordinal.{u})).ord.ToType

private theorem dominate (j : Stage.{u}) (p : ∀ i, i < j → Index.{u} → Index.{u}) :
    ∃ f : Index.{u} → Index.{u}, ∀ i, ∀ h : i < j, ∃ b, ∀ t, b < t → p i h t < f t := by
  have hj : #(Iio j) ≤ ℵ₁ := by
    have h := Cardinal.mk_Iio_lt j (by rw [mk_ord_toType, Ordinal.type_toType])
    exact Order.lt_succ_iff.mp (h.trans_eq
      (by rw [mk_ord_toType, succ_aleph, one_add_one_eq_two]))
  obtain ⟨e⟩ : Nonempty (Iio j ↪ Index.{u}) := hj.trans_eq (mk_ord_toType _).symm
  have hb (t : Index.{u}) : ∃ z : Index.{u},
      ∀ i : Iio j, e i < t → p i.val i.property t < z := by
    have ht : (Iio t).Countable := by
      have h := Cardinal.mk_Iio_lt t (by rw [mk_ord_toType, Ordinal.type_toType])
      exact le_aleph0_iff_set_countable.mp (Order.lt_succ_iff.mp
        (h.trans_eq (by rw [mk_ord_toType, succ_aleph0])))
    have hc := (ht.preimage e.injective).image fun i ↦ p i.val i.property t
    obtain ⟨z, hz⟩ := bound_countable isRegular_aleph_one aleph0_lt_aleph_one hc
    exact ⟨z, fun _ h ↦ hz (mem_image_of_mem _ h)⟩
  choose f hf using hb
  exact ⟨f, fun i h ↦ ⟨e ⟨i, h⟩, fun t ht ↦ hf t _ ht⟩⟩

private theorem exists_functions :
    ∃ F : Stage.{u} → Index.{u} → Index.{u}, ∀ i j, i ≠ j →
      {t | F i t = F j t}.Countable := by
  let d (j : Stage.{u}) (p : ∀ i, i < j → Index.{u} → Index.{u}) := (dominate j p).choose
  let F := wellFounded_lt.fix d
  have hf (j : Stage.{u}) : F j = d j (fun i _ ↦ F i) := WellFounded.fix_eq _ _ _
  have hc (i j : Stage.{u}) (h : i < j) : {t | F i t = F j t}.Countable := by
    obtain ⟨b, hb⟩ := (dominate j (fun i _ ↦ F i)).choose_spec i h
    have ht : (Iic b).Countable := by
      have hl := Cardinal.mk_Iic_lt b (by rw [mk_ord_toType, Ordinal.type_toType])
        (by rw [mk_ord_toType]; exact aleph0_lt_aleph_one.le)
      exact le_aleph0_iff_set_countable.mp (Order.lt_succ_iff.mp
        (hl.trans_eq (by rw [mk_ord_toType, succ_aleph0])))
    rw [hf j]
    exact ht.mono fun t he ↦ le_of_not_gt fun ht ↦ (hb t ht).ne he
  refine ⟨F, fun i j h ↦ ?_⟩
  rcases h.lt_or_gt with hij | hij
  · exact hc i j hij
  exact (hc j i hij).mono fun _ he ↦ Eq.symm he

/-- At most ℵ₂ points can be separated from countable sets using ℵ₁ coordinates. -/
theorem countableSeparation_le_aleph_one {X : Type u} (hx : #X ≤ aleph 2) :
    countableSeparation X ≤ ℵ₁ := by
  obtain ⟨e⟩ : Nonempty (X ↪ Stage.{u}) := hx.trans_eq (mk_ord_toType _).symm
  obtain ⟨F, hc⟩ := exists_functions.{u}
  let A (x : X) := {p : Index.{u} × Index.{u} | F (e x) p.1 = p.2}
  refine countableSeparation_le (A := A) ?_ aleph0_lt_aleph_one.le ?_
  · intro x s hs hx
    have ht := hs.biUnion (fun y hy ↦ hc (e x) (e y)
      (fun he ↦ hx ((e.injective he).symm ▸ hy)))
    obtain ⟨t, ht⟩ := bound_countable isRegular_aleph_one aleph0_lt_aleph_one ht
    exact ⟨(t, F (e x) t), rfl, fun y hy h ↦ lt_irrefl t
      (ht (mem_biUnion hy (Eq.symm h)))⟩
  · rw [mk_prod, mk_ord_toType, lift_id, mul_eq_self aleph0_lt_aleph_one.le]

theorem sepCountable_eq_aleph_one_of_le_aleph_two (h : (𝔠 : Cardinal.{0}) ≤ aleph 2) :
    countableSeparation ℝ = ℵ₁ :=
  le_antisymm (countableSeparation_le_aleph_one (mk_real.trans_le h)) aleph_one_le_sepCountable

end TopologyByExample.Cardinals.Standard

end

end _Consolidated_012

-- Source: TopologyByExample.Cardinals.StandardExamples
section _Consolidated_013

/-!
# Cardinal functions of standard spaces

Open singletons give the lower bounds for cellularity. At the added point
of a Fort space, any injective sequence of ordinary points gives a local
π-base of singletons. The cofinite and cocountable topologies instead
require large local π-bases at every point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

open Set Cardinal Topology

namespace TopologyByExample.Cardinals.Standard

open _root_.OnePoint

theorem cofinite_pseudocharacter : #(CofiniteTopology ℝ) ≤
    pseudocharacter (CofiniteTopology ℝ) :=
  mk_le_pseudocharacter (CofiniteTopology.of 0) fun _ ho hx ↦
    (CofiniteTopology.isOpen_iff.mp ho ⟨_, hx⟩).countable

theorem cofinite_piCharacter : (𝔠 : Cardinal) ≤ piCharacter (CofiniteTopology ℝ) :=
  mk_real.ge.trans (mk_congr CofiniteTopology.of).le |>.trans <|
    mk_le_piCharacter (CofiniteTopology.of (0 : ℝ)) fun _ ho hn ↦
    (CofiniteTopology.isOpen_iff.mp ho hn).countable

theorem cocountable_pseudocharacter :
    #(CocountableTopology ℝ) ≤ pseudocharacter (CocountableTopology ℝ) :=
  mk_le_pseudocharacter (CocountableTopology.of 0) fun _ ho hx ↦
    CocountableTopology.isOpen_iff.mp ho ⟨_, hx⟩

theorem cocountable_piCharacter :
    (𝔠 : Cardinal) ≤ piCharacter (CocountableTopology ℝ) :=
  mk_real.ge.trans (mk_congr CocountableTopology.of).le |>.trans <|
    mk_le_piCharacter (CocountableTopology.of (0 : ℝ)) fun _ ho ↦
    CocountableTopology.isOpen_iff.mp ho

theorem cocountable_hereditaryDensity : hereditaryDensity (CocountableTopology ℝ) ≤ ℵ₁ :=
  hereditaryDensity_le_aleph_one fun _ ho ↦ CocountableTopology.isOpen_iff.mp ho

theorem cocountable_networkWeight :
    networkWeight (CocountableTopology ℝ) = countableSeparation ℝ :=
  networkWeight_cocountable ℝ

open RealsCocountablePoint in
theorem cocountablePoint_pseudocharacter :
    (𝔠 : Cardinal) ≤ pseudocharacter RealsCocountablePoint := by
  refine mk_real.ge.trans ((mk_le_of_injective ofReal_injective).trans ?_)
  apply mk_le_pseudocharacter RealsCocountablePoint.infty
  intro U ho hx
  refine (((RealsCocountablePoint.isOpen_iff.mp ho).2 hx).image ofReal).mono ?_
  intro y hy
  rcases eq_infty_or_exists y with rfl | ⟨x, rfl⟩
  · exact (hy hx).elim
  exact ⟨x, hy, rfl⟩

theorem excludedPoint_cellularity : (𝔠 : Cardinal.{0}) ≤
    cellularity (OpenExtension (WithDiscreteTopology ℝ)) := by
  have h : #(WithDiscreteTopology ℝ) = 𝔠 :=
    (mk_congr (WithTopology.equiv ℝ ⊥)).trans mk_real
  exact h.ge.trans (mk_le_cellularity_of_isolated OpenExtension.some_injective
    OpenExtension.isOpen_singleton_some)

theorem fort_cellularity :
    (𝔠 : Cardinal.{0}) ≤ cellularity (OnePoint (WithDiscreteTopology ℝ)) := by
  have h : #(WithDiscreteTopology ℝ) = 𝔠 :=
    (mk_congr (WithTopology.equiv ℝ ⊥)).trans mk_real
  exact h.ge.trans (mk_le_cellularity_of_isolated OnePoint.coe_injective
    FortSpaces.isOpen_singleton_coe)

theorem fort_pseudocharacter : #(OnePoint (WithDiscreteTopology ℝ)) ≤
    pseudocharacter (OnePoint (WithDiscreteTopology ℝ)) := by
  apply mk_le_pseudocharacter ∞
  intro U ho hx
  exact (Filter.mem_cofinite.mp (FortSpaces.nhds_infty_le_cofinite (ho.mem_nhds hx))).countable

theorem fort_piCharacter_of_infinite {X : Type u} [TopologicalSpace X] [DiscreteTopology X]
    [Infinite X] : piCharacter (OnePoint X) = ℵ₀ := by
  refine le_antisymm (piCharacter_le_of_closure le_rfl ?_) (aleph0_le_piCharacter _)
  intro x hn
  cases x with
  | coe x => exact (hn (FortSpaces.isOpen_singleton_coe x)).elim
  | infty =>
    let f : ℕ → OnePoint X := OnePoint.some ∘ Infinite.natEmbedding X
    have hi : Function.Injective f := OnePoint.coe_injective.comp
      (Infinite.natEmbedding X).injective
    refine ⟨range f, le_aleph0_iff_set_countable.mpr (countable_range _), ?_,
      mem_closure_of_tendsto (FortSpaces.tendsto_infty_of_injective hi)
        (Filter.Eventually.of_forall fun n ↦ mem_range_self n)⟩
    rintro _ ⟨n, rfl⟩
    exact FortSpaces.isOpen_singleton_coe _

theorem fort_piCharacter : piCharacter (OnePoint (WithDiscreteTopology ℝ)) = ℵ₀ :=
  fort_piCharacter_of_infinite

open SizeTwoGapResolutions

theorem discrete_super : #DiscreteSuperContinuum = 2 ^ ((2 : Cardinal.{0}) ^ 𝔠) := by
  rw [mk_congr (WithTopology.equiv SuperContinuum ⊥)]
  simp only [SuperContinuum, mk_set, mk_real]

theorem indiscrete_super : #(WithTopology SuperContinuum ⊤) = 2 ^ ((2 : Cardinal.{0}) ^ 𝔠) := by
  rw [mk_congr (WithTopology.equiv SuperContinuum ⊤)]
  simp only [SuperContinuum, mk_set, mk_real]

end TopologyByExample.Cardinals.Standard

end

end _Consolidated_013

-- Source: TopologyByExample.Cardinals.StandardExtraFort
section _Consolidated_014

/-!
# Two additional variants of the Fort topology

In the Fort space on the subsets of ℝ the character is controlled by
finite complements. In the variant of Fortissimo with an additional
isolated point in every neighbourhood of the limit point, this one
singleton already supplies a local π-base.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

open Set Cardinal Topology

namespace TopologyByExample.Cardinals.Standard

open _root_.OnePoint

/-- A basis of finite complements at each non-isolated point bounds character. -/
theorem character_le_of_cofinite {X : Type u} [TopologicalSpace X] [Infinite X] [T1Space X]
    (hc : ∀ x : X, ¬ IsOpen ({x} : Set X) → ∀ U : Set X, IsOpen U → x ∈ U → Uᶜ.Finite) :
    character X ≤ #X := by
  rw [character_le_iff (aleph0_le_mk X)]
  intro x
  by_cases hx : IsOpen ({x} : Set X)
  · exact ⟨{{x}}, by simpa using hx, fun _ _ h ↦ ⟨_, mem_singleton _, singleton_subset_iff.mpr h⟩,
      (le_aleph0_iff_set_countable.mpr (countable_singleton _)).trans (aleph0_le_mk X)⟩
  let f (s : Finset X) := (s : Set X)ᶜ
  refine ⟨f '' {s : Finset X | x ∉ s}, ?_, ?_,
    mk_image_le.trans ((mk_set_le _).trans_eq (mk_finset_of_infinite _))⟩
  · rintro _ ⟨s, hs, rfl⟩
    exact ⟨s.finite_toSet.isClosed.isOpen_compl, hs⟩
  intro U ho hu
  have hf := hc x hx U ho hu
  refine ⟨f hf.toFinset, mem_image_of_mem f ?_, ?_⟩
  · simpa using hu
  simp [f]

theorem fortPower_size : #FortTwoToC.Space = 2 ^ 𝔠 := by
  change #(Option (WithDiscreteTopology (Set ℝ))) = 2 ^ 𝔠
  rw [mk_option, mk_congr (WithTopology.equiv (Set ℝ) ⊥), mk_set, mk_real,
    add_one_eq (aleph0_le_continuum.trans (cantor 𝔠).le)]

theorem fortPower_character : character FortTwoToC.Space ≤ #FortTwoToC.Space := by
  have : Infinite FortTwoToC.Space := aleph0_le_mk_iff.mp
    ((aleph0_le_continuum.trans (cantor 𝔠).le).trans fortPower_size.ge)
  apply character_le_of_cofinite
  intro x hx U ho hu
  cases x using OnePoint.rec with
  | coe x => exact (hx (FortSpaces.isOpen_singleton_coe x)).elim
  | infty => exact Filter.mem_cofinite.mp (FortSpaces.nhds_infty_le_cofinite (ho.mem_nhds hu))

theorem fortPower_pseudocharacter : #FortTwoToC.Space ≤ pseudocharacter FortTwoToC.Space := by
  apply mk_le_pseudocharacter ∞
  intro U ho hx
  exact (Filter.mem_cofinite.mp (FortSpaces.nhds_infty_le_cofinite (ho.mem_nhds hx))).countable

open FortissimoSierpinski

theorem fortSierpinski_piCharacter : piCharacter FortissimoSierpinski ≤ ℵ₀ := by
  apply piCharacter_le_of_closure le_rfl
  intro x hx
  have he : x = p := by_contra fun hn ↦ hx (isOpen_singleton_of_ne hn)
  subst x
  refine ⟨{q}, le_aleph0_iff_set_countable.mpr (countable_singleton _),
    by simpa using isOpen_singleton_of_ne q_ne_p, ?_⟩
  exact mem_closure_iff.mpr fun _ ho hp ↦ ⟨q, (ho hp).1, rfl⟩

theorem fortSierpinski_character : character FortissimoSierpinski ≤ ℵ₁ := by
  rw [character_le_iff aleph0_lt_aleph_one.le]
  intro x
  by_cases he : x = p
  · subst x
    let V (a : OmegaOne) := (pt '' Iic a)ᶜ
    refine ⟨range V, ?_, ?_, mk_range_le.trans_eq mk_omegaOne⟩
    · rintro _ ⟨a, rfl⟩
      refine ⟨fun _ ↦ ⟨by simp [V], ?_⟩, by simp [V]⟩
      exact (OmegaOne.countable_Iic a).mono fun b hb ↦
        pt_injective.mem_set_image.mp (not_not.mp hb)
    intro U ho hp
    obtain ⟨a, ha⟩ := OmegaOne.bddAbove_of_countable (ho hp).2
    refine ⟨_, mem_range_self a, fun z hz ↦ ?_⟩
    cases z with
    | p => exact hp
    | q => exact (ho hp).1
    | pt b => exact by_contra fun hn ↦ hz (mem_image_of_mem _ (ha hn))
  exact ⟨{{x}}, by simpa using isOpen_singleton_of_ne he,
    fun _ _ h ↦ ⟨_, mem_singleton _, singleton_subset_iff.mpr h⟩,
    (le_aleph0_iff_set_countable.mpr (countable_singleton _)).trans aleph0_lt_aleph_one.le⟩

end TopologyByExample.Cardinals.Standard

end

end _Consolidated_014

-- Source: TopologyByExample.Cardinals.StandardSequentialFan
section _Consolidated_015

/-!
# The sequential fan and its countable powers

Choosing a tail in every spoke identifies the character of the vertex
with the dominating number. A countable cofinal family of compact
subsets controls the point at infinity. The powers retain countable
networks and countable π-bases.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Cardinal Topology

namespace TopologyByExample.Cardinals.Standard

open Filter TopologicalSpace CardinalCharacteristics

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]

/-- Local bases pull back along an inducing map. -/
theorem character_le_inducing {f : X → Y} (hf : IsInducing f) : character X ≤ character Y := by
  rw [character_le_iff (aleph0_le_character Y)]
  intro x
  obtain ⟨B, ho, hr, hb⟩ := (character_le_iff
    (X := Y) (aleph0_le_character _)).mp le_rfl (f x)
  refine ⟨preimage f '' B, ?_, ?_, mk_image_le.trans hb⟩
  · rintro _ ⟨U, hu, rfl⟩
    exact ⟨(ho _ hu).1.preimage hf.continuous, (ho _ hu).2⟩
  intro U hu hx
  obtain ⟨V, hv, rfl⟩ := hf.isOpen_iff.mp hu
  obtain ⟨b, hm, hs⟩ := hr _ hv hx
  exact ⟨_, mem_image_of_mem _ hm, preimage_mono hs⟩

/-- Discretizing the factors gives a second-countable space mapping
continuously onto the given countable power. -/
theorem networkWeight_countable_power (X : Type) [TopologicalSpace X] [Countable X] :
    networkWeight (ℕ → X) ≤ ℵ₀ := by
  let e : WithDiscreteTopology X ≃ X := WithTopology.equiv X ⊥
  have : Countable (WithDiscreteTopology X) := e.injective.countable
  let f (x : ℕ → WithDiscreteTopology X) (i : ℕ) := e (x i)
  have hc : Continuous f := continuous_pi (fun i ↦ continuous_of_discreteTopology.comp
    (continuous_apply i))
  have hs : Function.Surjective f := fun x ↦ ⟨fun i ↦ e.symm (x i), funext fun _ ↦
    e.apply_symm_apply _⟩
  exact (networkWeight_le_of_surjective hc hs).trans
    ((networkWeight_le_weight _).trans_eq (weight_eq_aleph0_iff.mpr inferInstance))

/-- A dense set of isolated points supplies a π-base of finite cylinders. -/
theorem piWeight_power_of_isolated {D : Set X} (hd : Dense D) (ho : ∀ d ∈ D, IsOpen ({d} : Set X))
    {κ : Cardinal} (hk : ℵ₀ ≤ κ) (hb : #D ≤ κ) : piWeight (ℕ → X) ≤ κ := by
  classical
  let C (p : ℕ × D) := {f : ℕ → X | f p.1 = p.2.val}
  let B (F : Finset (ℕ × D)) := ⋂ p ∈ F, C p
  rw [piWeight_le_iff hk]
  refine ⟨{b ∈ range B | b.Nonempty}, ⟨?_, ?_⟩, ?_⟩
  · rintro _ ⟨⟨F, rfl⟩, hn⟩
    exact ⟨isOpen_biInter_finset fun p _ ↦ (ho _ p.2.property).preimage
      (continuous_apply p.1 : Continuous fun z : ℕ → X ↦ z p.1), hn⟩
  · intro U hu ⟨x, hx⟩
    obtain ⟨F, V, hv, hs⟩ := isOpen_pi_iff.mp hu x hx
    choose y hy hy' using fun i : F ↦ hd.inter_open_nonempty _
      (hv i i.property).1 ⟨_, (hv i i.property).2⟩
    let g (i : F) : ℕ × D := (i.val, ⟨y i, hy' i⟩)
    let S := Finset.univ.image g
    refine ⟨B S, ⟨mem_range_self _, ?_⟩, fun z hz ↦ hs ?_⟩
    · refine ⟨fun i ↦ if hi : i ∈ F then y ⟨i, hi⟩ else x i, ?_⟩
      apply mem_iInter₂.mpr
      intro p hp
      obtain ⟨j, _, rfl⟩ := Finset.mem_image.mp hp
      simp [C, g, j.property]
    intro i hi
    have he : z i = y ⟨i, hi⟩ := mem_iInter₂.mp hz _ (Finset.mem_image_of_mem g
      (Finset.mem_univ (⟨i, hi⟩ : F)))
    exact he.symm ▸ hy ⟨i, hi⟩
  exact (mk_le_mk_of_subset (sep_subset _ _)).trans
    (mk_range_le.trans ((mk_le_of_surjective List.toFinset_surjective).trans
      ((mk_list_le_max _).trans (max_le hk (by
        rw [mk_prod, lift_id, lift_id, mk_nat]
        exact (mul_le_mul' hk hb).trans_eq (mul_eq_self hk))))))

/-- Membership in a point of a countable product can be tested by
countably many single-coordinate neighbourhoods. -/
theorem pseudocharacter_countable_power (X : Type) [TopologicalSpace X] [T1Space X]
    [Countable X] : pseudocharacter (ℕ → X) ≤ ℵ₀ := by
  rw [pseudocharacter_le_iff le_rfl]
  intro x
  let I := {p : ℕ × X // x p.1 ≠ p.2}
  let B (p : I) := {z : ℕ → X | z p.val.1 ≠ p.val.2}
  refine ⟨range B, ?_, ?_, mk_range_le.trans mk_le_aleph0⟩
  · rintro _ ⟨p, rfl⟩
    exact isClosed_singleton.isOpen_compl.preimage
      (continuous_apply p.val.1 : Continuous fun z : ℕ → X ↦ z p.val.1)
  apply Subset.antisymm _ (singleton_subset_iff.mpr ?_)
  · intro z hz
    rw [mem_singleton_iff]
    funext i
    by_contra h
    exact mem_sInter.mp hz _ (mem_range_self (f := B) ⟨(i, z i), Ne.symm h⟩) rfl
  apply mem_sInter.mpr
  rintro _ ⟨p, rfl⟩
  exact p.property

namespace Fan

open SequentialFan _root_.OnePoint

private def tailSet (g : ℕ → ℕ) : Set SequentialFan :=
  {x | ∀ m n, x = pt m n → g m ≤ n}

private theorem tail_mem {g : ℕ → ℕ} {m n : ℕ} : pt m n ∈ tailSet g ↔ g m ≤ n := by
  refine ⟨fun h ↦ h m n rfl, fun h i j he ↦ ?_⟩
  obtain ⟨rfl, rfl⟩ := pt_inj.mp he
  exact h

private theorem tail_open (g : ℕ → ℕ) : IsOpen (tailSet g) :=
  isOpen_of_vertex_mem fun m ↦ (finite_Iio (g m)).subset fun _ h ↦
    lt_of_not_ge fun he ↦ h (tail_mem.mpr he)

private theorem vertex_tail (g : ℕ → ℕ) : vertex ∈ tailSet g :=
  fun _ _ h ↦ (vertex_ne_pt _ _ h).elim

private theorem tail_subset {U : Set SequentialFan} (hu : IsOpen U) (hx : vertex ∈ U) :
    ∃ g, tailSet g ⊆ U := by
  choose f hf using fun m ↦ (SequentialFan.isOpen_iff.mp hu hx m).bddAbove
  refine ⟨fun m ↦ f m + 1, fun z hz ↦ ?_⟩
  rcases eq_vertex_or_exists_pt z with rfl | ⟨m, n, rfl⟩
  · exact hx
  by_contra hn
  exact Nat.not_succ_le_self _ ((tail_mem.mp hz).trans (hf m hn))

private theorem lower : dominatingNumber ≤ character SequentialFan := by
  obtain ⟨B, ho, hr, hb⟩ :=
    (character_le_iff (aleph0_le_character SequentialFan)).mp le_rfl vertex
  choose g hg using fun b : B ↦ tail_subset (ho _ b.property).1 (ho _ b.property).2
  refine le_trans (b := #(range g)) (IsDominating.dominatingNumber_le ?_) (mk_range_le.trans hb)
  intro f
  obtain ⟨b, h, hs⟩ := hr _ (tail_open f) (vertex_tail _)
  exact ⟨_, mem_range_self ⟨b, h⟩, Eventually.of_forall fun _ ↦
    tail_mem.mp (hs (hg ⟨b, h⟩ (tail_mem.mpr le_rfl)))⟩

theorem character_eq : character SequentialFan = dominatingNumber := by
  have hk := aleph0_lt_boundingNumber.le.trans boundingNumber_le_dominatingNumber
  refine le_antisymm ?_ lower
  rw [character_le_iff hk]
  intro x
  by_cases he : x = vertex
  · subst x
    obtain ⟨F, hd, hm⟩ := exists_dominating_cardinal_eq
    let b (p : ℕ × F) := tailSet (fun i ↦ max p.1 (p.2.val i))
    refine ⟨range b, ?_, ?_, mk_range_le.trans ?_⟩
    · rintro _ ⟨p, rfl⟩
      exact ⟨tail_open _, vertex_tail _⟩
    · intro U ho hx
      obtain ⟨g, hg⟩ := tail_subset ho hx
      obtain ⟨f, hf, hh⟩ := hd g
      obtain ⟨j, hj⟩ := eventually_atTop.mp hh
      let m := (Finset.range j).sup g
      refine ⟨_, mem_range_self (m, ⟨f, hf⟩), fun y hy ↦ hg ?_⟩
      intro i k he
      refine le_trans ?_ (hy i k he)
      rcases lt_or_ge i j with h | h
      · exact le_max_of_le_left (Finset.le_sup (f := g) (Finset.mem_range.mpr h))
      exact le_max_of_le_right (hj i h)
    rw [mk_prod, lift_id, lift_id, mk_nat, hm, aleph0_mul_eq hk]
  exact ⟨{{x}}, by simpa using isOpen_singleton_of_ne he,
    fun _ _ hx ↦ ⟨_, mem_singleton _, singleton_subset_iff.mpr hx⟩,
    (le_aleph0_iff_set_countable.mpr (countable_singleton _)).trans hk⟩

theorem character_opc : character (OnePoint SequentialFan) = dominatingNumber := by
  have hk := aleph0_lt_boundingNumber.le.trans boundingNumber_le_dominatingNumber
  refine le_antisymm ?_ (lower.trans (character_le_onePoint _))
  rw [character_le_iff hk]
  intro x
  cases x with
  | coe x =>
    obtain ⟨B, ho, hr, hb⟩ := (character_le_iff hk).mp character_eq.le x
    refine ⟨Set.image OnePoint.some '' B, ?_, ?_, mk_image_le.trans hb⟩
    · rintro _ ⟨b, hB, rfl⟩
      exact ⟨OnePoint.isOpen_image_coe.mpr (ho _ hB).1, mem_image_of_mem _ (ho _ hB).2⟩
    intro U hu hx
    obtain ⟨b, hB, hs⟩ := hr _ (hu.preimage OnePoint.continuous_coe) hx
    exact ⟨_, mem_image_of_mem _ hB, image_subset_iff.mpr hs⟩
  | infty =>
    let b (n : ℕ) := (OnePoint.some '' initialSpines n)ᶜ
    refine ⟨range b, ?_, ?_, mk_range_le.trans (mk_nat.trans_le hk)⟩
    · rintro _ ⟨n, rfl⟩
      exact ⟨OnePoint.isOpen_compl_image_coe.mpr
        ⟨isClosed_of_vertex_mem (vertex_mem_initialSpines _), isCompact_initialSpines _⟩,
        OnePoint.infty_notMem_image_coe⟩
    intro U hu hx
    obtain ⟨n, hn⟩ := exists_spine_bound_of_isCompact ((OnePoint.isOpen_iff_of_mem hx).mp hu).2
    refine ⟨_, mem_range_self n, fun z hz ↦ ?_⟩
    cases z with
    | infty => exact hx
    | coe y => exact by_contra fun h ↦ hz (mem_image_of_mem _ (hn h))

theorem character_rat : character (SequentialFan × ℚ) = dominatingNumber := by
  rw [character_prod, character_eq, character_eq_aleph0_iff.mpr inferInstance]
  exact max_eq_left (aleph0_lt_boundingNumber.le.trans boundingNumber_le_dominatingNumber)

private instance countable_opc : Countable (OnePoint SequentialFan) :=
  inferInstanceAs (Countable (Option SequentialFan))

private instance noncompact : NoncompactSpace SequentialFan := by
  constructor
  intro h
  obtain ⟨n, hn⟩ := exists_spine_bound_of_isCompact h
  exact (lt_irrefl n) (pt_mem_initialSpines.mp (hn (mem_univ (pt n 0))))

private theorem dense_spokes : Dense ({vertex}ᶜ : Set SequentialFan) := by
  rw [dense_iff_inter_open]
  intro U hu ⟨x, hx⟩
  by_cases he : x = vertex
  · obtain ⟨g, hg⟩ := tail_subset hu (he ▸ hx)
    exact ⟨pt 0 (g 0), hg (tail_mem.mpr le_rfl), pt_ne_vertex _ _⟩
  exact ⟨x, hx, he⟩

theorem piWeight_power : piWeight (ℕ → SequentialFan) ≤ ℵ₀ :=
  piWeight_power_of_isolated dense_spokes
    (fun _ h ↦ isOpen_singleton_of_ne h) le_rfl mk_le_aleph0

theorem piWeight_power_opc : piWeight (ℕ → OnePoint SequentialFan) ≤ ℵ₀ := by
  refine piWeight_power_of_isolated (OnePoint.denseRange_coe.dense_image
    OnePoint.continuous_coe dense_spokes) ?_ le_rfl mk_le_aleph0
  rintro _ ⟨z, hz, rfl⟩
  rw [← image_singleton, OnePoint.isOpen_image_coe]
  exact isOpen_singleton_of_ne hz

private theorem weight_bound [Countable X] (h : character X = dominatingNumber) :
    weight (ℕ → X) ≤ dominatingNumber := by
  have hk := aleph0_lt_boundingNumber.le.trans boundingNumber_le_dominatingNumber
  exact weight_power_le (mk_nat.trans_le hk) ((weight_le_max_card_character _).trans
    (max_le ((card_le_iff hk).mpr (mk_le_aleph0.trans hk)) h.le))

theorem weight_power : weight (ℕ → SequentialFan) ≤ dominatingNumber :=
  weight_bound character_eq

theorem weight_power_opc : weight (ℕ → OnePoint SequentialFan) ≤ dominatingNumber :=
  weight_bound character_opc

theorem character_power : dominatingNumber ≤ character (ℕ → SequentialFan) :=
  lower.trans (character_le_inducing CorePowerTransfers.isEmbedding_const_nat.isInducing)

theorem character_power_opc : dominatingNumber ≤ character (ℕ → OnePoint SequentialFan) :=
  character_opc.ge.trans (character_le_inducing CorePowerTransfers.isEmbedding_const_nat.isInducing)

theorem networkWeight_power : networkWeight (ℕ → SequentialFan) ≤ ℵ₀ :=
  networkWeight_countable_power _

theorem networkWeight_power_opc : networkWeight (ℕ → OnePoint SequentialFan) ≤ ℵ₀ :=
  networkWeight_countable_power _

theorem pseudocharacter_power_opc : pseudocharacter (ℕ → OnePoint SequentialFan) ≤ ℵ₀ :=
  pseudocharacter_countable_power _

assert_standard_axioms character_eq
assert_standard_axioms weight_power_opc
assert_standard_axioms piWeight_power_opc

end Fan

end TopologyByExample.Cardinals.Standard

end

end _Consolidated_015

-- Source: TopologyByExample.Cardinals.StandardCountColumn
section _Consolidated_016

/-!
# Arens space inside the compactified column-limit grid

Deleting the old whole-grid limit gives an open copy of Arens space.
Indeed, a compact set contains only finitely many column limits. In
the converse direction a set containing the old whole-grid limit and
only finitely many column limits is necessarily compact.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

open Set Cardinal Topology

namespace TopologyByExample.Cardinals.Standard

open CardinalCharacteristics Filter ArensSpace ColumnLimitGrid
open scoped _root_.OnePoint

/-- The top of Arens space goes to infinity and the rest of the grid is fixed. -/
def arensToOnePoint : ArensSpace → OnePoint ColumnLimitGrid
  | .top => ∞
  | .lim m => col m
  | .pt m n => grid (m, n)

private theorem arens_inj : Function.Injective arensToOnePoint := by
  intro x y
  cases x <;> cases y <;> simp [arensToOnePoint]

private theorem arens_continuous : Continuous arensToOnePoint := by
  rw [continuous_def]
  intro U hu
  obtain ⟨hc, ho⟩ := OnePoint.isOpen_def.mp hu
  refine ArensSpace.isOpen_iff.mpr ⟨fun m hm ↦ ho.2 m hm, fun h ↦ ?_⟩
  exact eventually_cofinite.mpr (finiteColumns (hc h))

private theorem arens_open : IsOpenMap arensToOnePoint := by
  intro U hu
  let V := (OnePoint.some : ColumnLimitGrid → _) ⁻¹' (arensToOnePoint '' U)
  have hn : corner ∉ V := by
    rintro ⟨x, -, he⟩
    cases x <;> simp [arensToOnePoint] at he
  have he (m : ℕ) : col m ∈ V ↔ ArensSpace.lim m ∈ U :=
    show arensToOnePoint (.lim m) ∈ arensToOnePoint '' U ↔ .lim m ∈ U from
      arens_inj.mem_set_image
  refine OnePoint.isOpen_def.mpr ⟨?_, fun h ↦ (hn h).elim, fun m hm ↦ ?_⟩
  · intro hx
    have ht : ArensSpace.top ∈ U := arens_inj.mem_set_image.mp hx
    have hf := eventually_cofinite.mp ((ArensSpace.isOpen_iff.mp hu).2 ht)
    have hk := (compactCone grid corner (fun _ h ↦ h.1) (grid ⁻¹' Vᶜ)).union
      (hf.image col).isCompact
    have heq : insert corner (grid '' (grid ⁻¹' Vᶜ)) ∪
        col '' {m | ArensSpace.lim m ∉ U} = Vᶜ := by
      ext y
      cases y <;> simp [hn, he]
    exact heq ▸ hk
  exact ((ArensSpace.isOpen_iff.mp hu).1 m ((he m).mp hm)).mono fun n h ↦
    mem_image_of_mem arensToOnePoint h

theorem arens_openEmbedding : IsOpenEmbedding arensToOnePoint :=
  .of_continuous_injective_isOpenMap arens_continuous arens_inj arens_open

theorem opc_column_character : character (OnePoint ColumnLimitGrid) = dominatingNumber := by
  have hk := aleph0_lt_boundingNumber.le.trans boundingNumber_le_dominatingNumber
  refine le_antisymm ((character_le_iff hk).mpr ?_)
    (arens_character.symm.trans_le (character_le_inducing arens_openEmbedding.isInducing))
  intro x
  cases x with
  | coe y =>
    have hy : character ColumnLimitGrid = ℵ₀ := character_eq_aleph0_iff.mpr inferInstance
    obtain ⟨B, ho, hr, hb⟩ := (character_le_iff hk).mp (hy.trans_le hk) y
    refine ⟨Set.image OnePoint.some '' B, ?_, ?_, mk_image_le.trans hb⟩
    · rintro _ ⟨b, hB, rfl⟩
      exact ⟨OnePoint.isOpen_image_coe.mpr (ho _ hB).1, mem_image_of_mem _ (ho _ hB).2⟩
    intro U hu hx
    obtain ⟨b, hB, hs⟩ := hr _ (hu.preimage OnePoint.continuous_coe) hx
    exact ⟨_, mem_image_of_mem _ hB, image_subset_iff.mpr hs⟩
  | infty =>
    obtain ⟨B, ho, hr, hb⟩ := (character_le_iff hk).mp arens_character.le .top
    refine ⟨Set.image arensToOnePoint '' B, ?_, ?_, mk_image_le.trans hb⟩
    · rintro _ ⟨b, hB, rfl⟩
      exact ⟨arens_open _ (ho _ hB).1, mem_image_of_mem _ (ho _ hB).2⟩
    intro U hu hx
    obtain ⟨b, hB, hs⟩ := hr _ (hu.preimage arens_continuous) hx
    exact ⟨_, mem_image_of_mem _ hB, image_subset_iff.mpr hs⟩

assert_standard_axioms arens_openEmbedding
assert_standard_axioms opc_column_character

end TopologyByExample.Cardinals.Standard

end

end _Consolidated_016

-- Source: TopologyByExample.Cardinals.StandardForkPower
section _Consolidated_017

/-!
# Cardinal invariants of the fork power

Although the fork power has uncountable cellularity and π-character, it is
Lindelöf. Iteratively closing a countable set of coordinates under the
restrictions used by a chosen family of cylinders gives a countable cover.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Cardinal Topology

namespace TopologyByExample.Cardinals.Standard

namespace Fork

open ForkPower

private def support (x : ForkPower) := {i | x.val i ≠ some false}

private def graph (x : ForkPower) : Set (OmegaOne × Option Bool) :=
  (fun i ↦ (i, x.val i)) '' support x

private theorem graph_finite (x : ForkPower) : (graph x).Finite :=
  x.finite_support.image _

private theorem graph_injective : Function.Injective graph := by
  have h {x y : ForkPower} (he : graph x = graph y) (i : OmegaOne)
      (hi : x.val i ≠ some false) : x.val i = y.val i := by
    have hm : (i, x.val i) ∈ graph y := he ▸ mem_image_of_mem _ hi
    obtain ⟨j, _, hj⟩ := hm
    obtain rfl := congrArg Prod.fst hj
    exact (congrArg Prod.snd hj).symm
  intro x y he
  apply ForkPower.ext
  funext i
  by_cases hx : x.val i = some false
  · by_cases hy : y.val i = some false
    · exact hx.trans hy.symm
    exact (h he.symm i hy).symm
  exact h he i hx

theorem size : #ForkPower ≤ ℵ₁ := by
  let f (x : ForkPower) := (graph_finite x).toFinset
  have hi : Function.Injective f := by
    intro x y he
    apply graph_injective
    simpa [f] using congrArg
      (fun s : Finset (OmegaOne × Option Bool) ↦ (s : Set (OmegaOne × Option Bool))) he
  apply (mk_le_of_injective hi).trans
  rw [mk_finset_of_infinite, mk_prod, lift_id, lift_id, mk_omegaOne]
  exact (mul_le_mul' le_rfl (mk_le_aleph0.trans aleph0_lt_aleph_one.le)).trans_eq
    (mul_eq_self aleph0_lt_aleph_one.le)

theorem character_bound : character ForkPower ≤ ℵ₁ := by
  rw [character_le_iff aleph0_lt_aleph_one.le]
  intro x
  let b (i : OmegaOne) := cylinder x (Iic i)
  refine ⟨range b, ?_, ?_, mk_range_le.trans_eq mk_omegaOne⟩
  · rintro _ ⟨i, rfl⟩
    exact ⟨isOpen_cylinder _ (OmegaOne.countable_Iic _), fun _ _ _ ↦ rfl⟩
  intro U hu hx
  obtain ⟨D, hd, hs⟩ := ForkPower.isOpen_iff.mp hu x hx
  obtain ⟨i, hi⟩ := OmegaOne.bddAbove_of_countable hd
  exact ⟨_, mem_range_self i, fun _ h ↦ hs fun j hj ↦ h j (hi hj)⟩

theorem weight_bound : weight ForkPower ≤ ℵ₁ :=
  (weight_le_max_card_character _).trans
    (max_le ((card_le_iff aleph0_lt_aleph_one.le).mpr size) character_bound)

private def overwrite (x : ForkPower) (i : OmegaOne) : ForkPower where
  val j := if j = i then some true else x.val j
  finite_support := by
    refine (x.finite_support.insert i).subset fun j h ↦ ?_
    by_cases he : j = i
    · exact Or.inl he
    exact Or.inr (show x.val j ≠ some false by simpa [he] using h)

theorem size_eq : #ForkPower = ℵ₁ := by
  apply le_antisymm size
  rw [← mk_omegaOne]
  apply mk_le_of_injective (f := overwrite origin)
  intro i j h
  by_contra he
  have hn := congrArg (fun x : ForkPower ↦ x.val i) h
  simp [overwrite, origin, he] at hn

theorem piCharacter_lower : ℵ₁ ≤ piCharacter ForkPower := by
  rw [aleph_one_le_iff, lt_iff_not_ge]
  intro hn
  obtain ⟨B, ⟨ho, hr⟩, hb⟩ := (piCharacter_le_iff le_rfl).mp hn origin
  let _ : Countable B := (le_aleph0_iff_set_countable.mp hb).to_subtype
  choose x hx using fun b : B ↦ (ho _ b.property).2
  choose D hd hs using fun b : B ↦ ForkPower.isOpen_iff.mp (ho _ b.property).1 _ (hx b)
  obtain ⟨a, ha⟩ := OmegaOne.bddAbove_of_countable (countable_iUnion hd)
  obtain ⟨i, hi⟩ := exists_gt a
  obtain ⟨U, hu, hU⟩ := hr _ (isOpen_cylinder origin (countable_singleton i)) (fun _ _ _ ↦ rfl)
  let b : B := ⟨U, hu⟩
  have hm : overwrite (x b) i ∈ U := by
    apply hs b
    intro j hj _
    have hji : j ≠ i := ((ha (mem_iUnion.mpr ⟨b, hj⟩)).trans_lt hi).ne
    simp [overwrite, hji]
  have h := hU hm i (mem_singleton _) (by simp [origin])
  simp [overwrite, origin] at h

private def based (C : Set OmegaOne) := {x | support x ⊆ C}

private theorem countable_based {C : Set OmegaOne} (hc : C.Countable) :
    (based C).Countable := by
  have hf := countable_ofPred_finite_subset (hc.prod (countable_univ (α := Option Bool)))
  apply (hf.preimage graph_injective).mono
  intro x hx
  refine ⟨graph_finite x, ?_⟩
  rintro _ ⟨i, hi, rfl⟩
  exact ⟨hx hi, mem_univ _⟩

private theorem stable (D : ForkPower → Set OmegaOne) (hd : ∀ x, (D x).Countable) :
    ∃ C : Set OmegaOne, C.Countable ∧ ∀ x ∈ based C, D x ⊆ C := by
  let E : ℕ → Set OmegaOne := Nat.rec ∅ fun _ S ↦ S ∪ ⋃ x ∈ based S, D x
  have hE (n : ℕ) : (E n).Countable := by
    induction n with
    | zero => exact countable_empty
    | succ n ih => exact ih.union ((countable_based ih).biUnion fun x _ ↦ hd x)
  have hm : Monotone E := monotone_nat_of_le_succ fun _ ↦ subset_union_left
  refine ⟨⋃ n, E n, countable_iUnion hE, ?_⟩
  intro x hx
  let _ : Finite (support x) := x.finite_support.to_subtype
  choose m hm' using fun i : support x ↦ mem_iUnion.mp (hx i.property)
  obtain ⟨n, hn⟩ := (finite_range m).bddAbove
  have hb : x ∈ based (E n) := fun i hi ↦
    hm (hn (mem_range_self (⟨i, hi⟩ : support x))) (hm' ⟨i, hi⟩)
  exact fun i hi ↦ mem_iUnion.mpr ⟨n + 1, Or.inr (mem_iUnion₂.mpr ⟨x, hb, hi⟩)⟩

theorem lindelof : lindelofDegree ForkPower ≤ ℵ₀ := by
  classical
  rw [lindelofDegree_le_iff le_rfl]
  intro U ho hc
  choose V hv hu using fun x : ForkPower ↦ mem_sUnion.mp (hc.symm ▸ mem_univ x)
  choose D hd hs using fun x ↦ ForkPower.isOpen_iff.mp (ho _ (hv x)) _ (hu x)
  obtain ⟨C, hC, h⟩ := stable D hd
  refine ⟨V '' based C, image_subset_iff.mpr (fun x _ ↦ hv x),
    le_aleph0_iff_set_countable.mpr ((countable_based hC).image _), eq_univ_of_forall ?_⟩
  intro y
  let x : ForkPower :=
    ⟨fun i ↦ if i ∈ C then y.val i else some false, y.finite_support.subset fun i hi ↦
      fun he ↦ hi (by change y.val i = some false at he; simp [he])⟩
  have hx : x ∈ based C := by
    intro i hi
    by_contra hn
    exact hi (by simp [x, hn])
  refine mem_sUnion.mpr ⟨V x, mem_image_of_mem _ hx, hs x ?_⟩
  intro i hi _
  simp [x, h _ hx hi]

assert_standard_axioms lindelof
assert_standard_axioms piCharacter_lower

end Fork

end TopologyByExample.Cardinals.Standard

end

end _Consolidated_017

-- Source: TopologyByExample.Cardinals.StandardSimpleProducts
section _Consolidated_018

/-!
# Discrete factors and the finite-support ordinal power

Projection onto the discrete factor bounds cellularity and Lindelöf
degree from below. In the finite-support ordinal power, each point
lies on a coordinate section, making the projection open.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Cardinal Topology

namespace TopologyByExample.Cardinals.Standard

private theorem mk_discReal : #(WithDiscreteTopology ℝ) = 𝔠 :=
  (mk_congr (WithTopology.equiv ℝ ⊥)).trans mk_real

private theorem cellularity_discReal_right (X : Type) [TopologicalSpace X] [Nonempty X] :
    𝔠 ≤ cellularity (X × WithDiscreteTopology ℝ) := by
  rw [← mk_discReal]
  exact (mk_le_card _).trans ((card_le_cellularity_of_discrete _).trans
    (cellularity_le_of_continuous_surjective continuous_snd Prod.snd_surjective))

theorem cellularity_rationals_discReal : 𝔠 ≤ cellularity (ℚ × WithDiscreteTopology ℝ) :=
  cellularity_discReal_right _

theorem cellularity_upper_discReal :
    𝔠 ≤ cellularity (WithUpper ℝ × WithDiscreteTopology ℝ) :=
  cellularity_discReal_right _

theorem lindelofDegree_upper_discReal :
    𝔠 ≤ lindelofDegree (WithUpper ℝ × WithDiscreteTopology ℝ) := by
  rw [← mk_discReal]
  refine (mk_le_card _).trans ((card_le_extent_of_discrete _).trans
    ((extent_le_lindelofDegree _).trans ?_))
  exact lindelofDegree_le_of_continuous_surjective continuous_snd Prod.snd_surjective

open FiniteSupportOrdinalPower

theorem weight_finOrdinalPower : weight Space ≤ ℵ₁ :=
  (weight_subtype_le {x : ℕ → Coord | ∃ n, ∀ i ≥ n, x i = base}).trans (weight_power_le
    (mk_nat.trans_le aleph0_lt_aleph_one.le) weight_omegaOnePlusOne)

private theorem open_ev : IsOpenMap (ev 0) := by
  intro U ho
  rw [isOpen_iff_mem_nhds]
  rintro _ ⟨x, hx, rfl⟩
  obtain ⟨n, hn⟩ := x.property
  let s (a : Coord) : Space := ⟨Function.update x.val 0 a, n + 1, fun i hi ↦ by
    rw [Function.update_of_ne (show i ≠ 0 by omega)]
    exact hn i (by omega)⟩
  have hs : Continuous s := by
    apply Continuous.subtype_mk
    apply continuous_pi
    intro i
    by_cases h : i = 0
    · simp only [h, Function.update_self]
      exact continuous_id
    simp only [Function.update_of_ne h]
    exact continuous_const
  have he : s (ev 0 x) = x := Subtype.ext (Function.update_eq_self _ _)
  refine Filter.mem_of_superset ((ho.preimage hs).mem_nhds
    (show ev 0 x ∈ s ⁻¹' U by rw [mem_preimage, he]; exact hx)) ?_
  exact fun a ha ↦ ⟨s a, ha, by simp [s, ev]⟩

theorem piCharacter_finOrdinalPower : ℵ₁ ≤ piCharacter Space :=
  piCharacter_omegaOnePlusOne.trans
    (piCharacter_le_of_isOpenMap open_ev (continuous_ev _) leftInverse_axis.surjective)

assert_standard_axioms piCharacter_finOrdinalPower
assert_standard_axioms lindelofDegree_upper_discReal

end TopologyByExample.Cardinals.Standard

end

end _Consolidated_018

-- Source: TopologyByExample.Cardinals.StandardSpokes
section _Consolidated_019

/-!
# Fans with continuum many spokes

Each punctured spoke is discrete. The neighbourhoods of the common vertex are
obtained by deleting finitely many points per spoke. The size of a punctured
spoke determines pseudocharacter, while the cofinality of the pointwise order
on the real-indexed families of natural numbers determines character.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Cardinal Topology

namespace TopologyByExample.Cardinals.Standard

/-- A fan with continuum many spokes, given by its vertex and spoke parametrisation. -/
structure Spokes (X A : Type) [TopologicalSpace X] where
  /-- The common vertex. -/
  vertex : X
  /-- The points on the punctured spokes. -/
  pt : ℝ → A → X
  /-- No spoke point is the vertex. -/
  ne : ∀ r a, pt r a ≠ vertex
  /-- The points are uniquely indexed. -/
  inj : ∀ {r a s b}, pt r a = pt s b → r = s ∧ a = b
  /-- Every point is accounted for. -/
  cases : ∀ x, x = vertex ∨ ∃ r a, x = pt r a
  /-- Neighbourhoods of the vertex omit finitely many points in each spoke. -/
  isOpen_iff : ∀ {U : Set X}, IsOpen U ↔
    (vertex ∈ U → ∀ r, {a | pt r a ∉ U}.Finite)

namespace Spokes

variable {X A : Type} [TopologicalSpace X] (s : Spokes X A)

/-- The open set obtained by omitting the specified points from each spoke. -/
def basic (g : ℝ → Finset A) : Set X :=
  {x | ∀ r a, x = s.pt r a → a ∉ g r}

theorem vertex_mem (g : ℝ → Finset A) : s.vertex ∈ s.basic g :=
  fun r a he ↦ (s.ne r a he.symm).elim

theorem pt_mem {g : ℝ → Finset A} {r : ℝ} {a : A} :
    s.pt r a ∈ s.basic g ↔ a ∉ g r := by
  refine ⟨fun h ↦ h r a rfl, fun h t b he ↦ ?_⟩
  obtain ⟨rfl, rfl⟩ := s.inj he
  exact h

theorem basic_open (g : ℝ → Finset A) : IsOpen (s.basic g) := by
  apply s.isOpen_iff.mpr
  intro _ r
  simp only [s.pt_mem, not_not]
  exact (g r).finite_toSet

theorem isolated (r : ℝ) (a : A) : IsOpen ({s.pt r a} : Set X) :=
  s.isOpen_iff.mpr (fun h ↦ (s.ne r a (mem_singleton_iff.mp h).symm).elim)

theorem closed_pt (r : ℝ) (a : A) : IsClosed ({s.pt r a} : Set X) := by
  rw [← isOpen_compl_iff, s.isOpen_iff]
  intro _ t
  refine (finite_singleton a).subset fun b hb ↦ ?_
  have he : s.pt t b = s.pt r a := of_not_not hb
  exact (s.inj he).2

include s

theorem t2 : T2Space X where
  t2 x y h := by
    rcases s.cases x with rfl | ⟨r, a, rfl⟩
    · rcases s.cases y with rfl | ⟨t, b, rfl⟩
      · exact (h rfl).elim
      exact ⟨_, _, (s.closed_pt t b).isOpen_compl, s.isolated t b, h, rfl, disjoint_compl_left⟩
    exact ⟨_, _, s.isolated r a, (s.closed_pt r a).isOpen_compl, rfl, Ne.symm h,
      disjoint_compl_right⟩

variable [Infinite A]

theorem character_eq (ha : #A ≤ 𝔠) : character X = dominatingReal := by
  have hk := aleph0_le_continuum.trans continuum_lt_dominatingReal.le
  apply le_antisymm
  · rw [character_le_iff hk]
    intro x
    rcases s.cases x with rfl | ⟨r, a, rfl⟩
    · obtain ⟨F, hf, hb⟩ := exists_cofinal_finset ha
      refine ⟨s.basic '' F, ?_, ?_, mk_image_le.trans hb⟩
      · rintro _ ⟨g, _, rfl⟩
        exact ⟨s.basic_open g, s.vertex_mem g⟩
      intro U hu hv
      have h := s.isOpen_iff.mp hu hv
      obtain ⟨g, hg, hle⟩ := hf (fun r ↦ (h r).toFinset)
      refine ⟨s.basic g, mem_image_of_mem _ hg, ?_⟩
      intro y hy
      rcases s.cases y with rfl | ⟨r, a, rfl⟩
      · exact hv
      by_contra hn
      exact s.pt_mem.mp hy (hle r ((h r).mem_toFinset.mpr hn))
    exact ⟨{{s.pt r a}}, by simpa using s.isolated r a,
      fun _ _ hx ↦ ⟨_, mem_singleton _, singleton_subset_iff.mpr hx⟩,
      (le_aleph0_iff_set_countable.mpr (countable_singleton _)).trans hk⟩
  obtain ⟨B, ho, hr, hb⟩ := exists_nhds_basis_mk_eq_localCharacter s.vertex
  let outside (U : B) (r : ℝ) :=
    (s.isOpen_iff.mp (ho U.val U.property).1 (ho U.val U.property).2 r).toFinset
  refine (dominatingReal_le_of_finset (F := range outside) ?_).trans
    (mk_range_le.trans (hb.trans_le (localCharacter_le_character s.vertex)))
  intro g
  obtain ⟨U, hu, hsub⟩ := hr _ (s.basic_open g) (s.vertex_mem g)
  refine ⟨_, mem_range_self (f := outside) ⟨U, hu⟩, fun r a ha' ↦ ?_⟩
  exact (Set.Finite.mem_toFinset _).mpr (fun hm ↦ s.pt_mem.mp (hsub hm) ha')

theorem cellularity_lower : 𝔠 ≤ cellularity X := by
  obtain ⟨a⟩ := (inferInstance : Nonempty A)
  rw [← mk_real]
  exact mk_le_cellularity_of_isolated (f := fun r ↦ s.pt r a)
    (fun _ _ h ↦ (s.inj h).1) (fun r ↦ s.isolated r a)

theorem extent_lower : 𝔠 ≤ extent X := by
  obtain ⟨a⟩ := (inferInstance : Nonempty A)
  let f := fun r ↦ s.pt r a
  have hi : Function.Injective f := fun _ _ h ↦ (s.inj h).1
  rw [← mk_real, ← mk_range_eq _ hi]
  apply mk_le_extent
  · rw [← isOpen_compl_iff, s.isOpen_iff]
    intro _ r
    refine (finite_singleton a).subset fun b hb ↦ ?_
    obtain ⟨t, ht⟩ : s.pt r b ∈ range f := of_not_not hb
    exact (s.inj ht.symm).2
  rw [isDiscrete_iff_forall_mem_exists_isOpen]
  rintro _ ⟨r, rfl⟩
  exact ⟨_, s.isolated r a, singleton_inter_of_mem (mem_range_self _)⟩

theorem pseudocharacter_eq : pseudocharacter X = #A := by
  classical
  let _ := s.t2
  have ha := aleph0_le_mk A
  apply le_antisymm
  · rw [pseudocharacter_le_iff ha]
    intro x
    rcases s.cases x with rfl | ⟨r, a, rfl⟩
    · let b (a : A) := s.basic (fun _ ↦ {a})
      refine ⟨range b, ?_, ?_, mk_range_le⟩
      · rintro _ ⟨a, rfl⟩
        exact s.basic_open _
      apply Subset.antisymm _ (singleton_subset_iff.mpr ?_)
      · intro y hy
        rcases s.cases y with rfl | ⟨r, a, rfl⟩
        · exact mem_singleton _
        exact (s.pt_mem.mp (mem_sInter.mp hy _ (mem_range_self (f := b) a))
          (Finset.mem_singleton_self _)).elim
      apply mem_sInter.mpr
      rintro _ ⟨a, rfl⟩
      exact s.vertex_mem _
    exact ⟨{{s.pt r a}}, by simpa using s.isolated r a, sInter_singleton _,
      (le_aleph0_iff_set_countable.mpr (countable_singleton _)).trans ha⟩
  have hk := aleph0_le_pseudocharacter X
  obtain ⟨B, ho, he, hb⟩ := (pseudocharacter_le_iff hk).mp le_rfl s.vertex
  have hv : s.vertex ∈ ⋂₀ B := he.symm ▸ mem_singleton _
  let D (U : B) := {a | s.pt 0 a ∉ U.val}
  have hf (U : B) : (D U).Finite :=
    s.isOpen_iff.mp (ho _ U.property) (mem_sInter.mp hv _ U.property) 0
  have hc : (univ : Set A) ⊆ ⋃ U : B, D U := by
    intro a _
    by_contra hn
    have h : s.pt 0 a ∈ ⋂₀ B := mem_sInter.mpr fun U hU ↦
      of_not_not fun ha ↦ hn (mem_iUnion.mpr ⟨⟨U, hU⟩, ha⟩)
    rw [he] at h
    exact s.ne 0 a h
  rw [← mk_univ]
  exact (mk_le_mk_of_subset hc).trans ((mk_iUnion_le _).trans ((mul_le_mul' hb
    (ciSup_le' fun U ↦ (le_aleph0_iff_set_countable.mpr (hf U).countable).trans hk)).trans_eq
    (mul_eq_self hk)))

omit [Infinite A] in
theorem adherent {r : ℝ} {f : ℕ → A} (hf : Function.Injective f) :
    s.vertex ∈ closure (range (s.pt r ∘ f)) := by
  apply mem_closure_iff.mpr
  intro U hu hv
  have ht := (s.isOpen_iff.mp hu hv r).preimage hf.injOn
  obtain ⟨n, hn⟩ := ht.exists_notMem
  exact ⟨_, of_not_not hn, mem_range_self n⟩

theorem piCharacter_bound : piCharacter X ≤ ℵ₀ := by
  apply piCharacter_le_of_closure le_rfl
  intro x hx
  rcases s.cases x with rfl | ⟨r, a, rfl⟩
  · let e := Infinite.natEmbedding A
    refine ⟨range (s.pt 0 ∘ e), mk_range_le.trans mk_nat.le, ?_, s.adherent e.injective⟩
    rintro _ ⟨n, rfl⟩
    exact s.isolated _ _
  exact (hx (s.isolated _ _)).elim

omit [Infinite A] in
theorem tightness_bound : tightness X ≤ ℵ₀ := by
  rw [tightness_le_iff le_rfl]
  intro U x hx
  by_cases hm : x ∈ U
  · exact ⟨{x}, singleton_subset_iff.mpr hm,
      le_aleph0_iff_set_countable.mpr (countable_singleton _), subset_closure (mem_singleton _)⟩
  rcases s.cases x with rfl | ⟨r, a, rfl⟩
  · obtain ⟨r, hr⟩ : ∃ r, {a | s.pt r a ∈ U}.Infinite := by
      by_contra! hn
      have ho : IsOpen Uᶜ := s.isOpen_iff.mpr fun _ r ↦ by
        simpa only [notMem_compl_iff] using hn r
      obtain ⟨_, h, h'⟩ := mem_closure_iff.mp hx _ ho hm
      exact h h'
    let _ := hr.to_subtype
    let e := Infinite.natEmbedding {a | s.pt r a ∈ U}
    let f := Subtype.val ∘ e
    refine ⟨range (s.pt r ∘ f), ?_, mk_range_le.trans mk_nat.le,
      s.adherent (Subtype.val_injective.comp e.injective)⟩
    rintro _ ⟨n, rfl⟩
    exact (e n).property
  obtain ⟨_, he, hu⟩ := mem_closure_iff.mp hx _ (s.isolated r a) (mem_singleton _)
  exact (hm ((mem_singleton_iff.mp he) ▸ hu)).elim

assert_standard_axioms character_eq
assert_standard_axioms pseudocharacter_eq

end Spokes

end TopologyByExample.Cardinals.Standard

end

end _Consolidated_019

-- Source: TopologyByExample.Cardinals.StandardLargeFans
section _Consolidated_020

/-!
# Two sequential fans of size continuum and the real cofinite fan

The two descriptions of the sequential fan give the same spokes, indexed by
reals or by sequences of natural numbers. For the real cofinite fan, the roles
of the two real coordinates distinguish spokes from points within a spoke.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Cardinal Topology

namespace TopologyByExample.Cardinals.Standard

namespace LargeFans

/-- The real-indexed sequential fan. -/
def real : Spokes ContinuumSequentialFan ℕ where
  vertex := ContinuumSequentialFan.pt
  pt := ContinuumSequentialFan.leaf
  ne := by intro _ _; simp
  inj := by intro _ _ _ _ h; simpa using h
  cases x := by cases x <;> simp
  isOpen_iff := by
    intro U
    constructor
    · intro ho hv r
      obtain ⟨f, hf⟩ := ho hv
      exact (finite_Iio (f r)).subset fun n hn ↦ lt_of_not_ge fun h ↦ hn (hf r n h)
    intro h hv
    choose f hf using fun r ↦ (h hv r).bddAbove
    refine ⟨fun r ↦ f r + 1, fun r n hn ↦ ?_⟩
    by_contra h'
    exact Nat.not_le_of_gt hn (hf r h')

open CoreProductTransfers.ContinuumSequentialFan in
/-- The sequential fan indexed by sequences of natural numbers. -/
def seq : Spokes CoreProductTransfers.ContinuumSequentialFan ℕ := by
  let e : ℝ ≃ (ℕ → ℕ) := Classical.choice (Cardinal.eq.mp (by
    rw [mk_real, mk_arrow, lift_id, mk_nat, aleph0_power_aleph0]))
  refine ⟨vertex, fun r ↦ pt (e r), fun _ _ ↦ pt_ne_vertex _ _, ?_, ?_, ?_⟩
  · intro r n s m h
    exact ⟨e.injective (pt_inj.mp h).1, (pt_inj.mp h).2⟩
  · rintro (_ | ⟨f, n⟩)
    · exact Or.inl rfl
    exact Or.inr ⟨e.symm f, n, by rw [e.apply_symm_apply]; rfl⟩
  intro U
  rw [isOpen_iff]
  refine ⟨fun ho hv r ↦ ho hv (e r), fun ho hv f ↦ ?_⟩
  simpa using ho hv (e.symm f)

open CorePowerTransfers.RealCofiniteFan in
/-- The cofinite fan indexed by reals. -/
def cofinite : Spokes CorePowerTransfers.RealCofiniteFan ℝ where
  vertex := vertex
  pt r a := pt a r
  ne := by intro _ _; simp
  inj := fun h ↦ (CorePowerTransfers.RealCofiniteFan.pt.inj h).symm
  cases x := by
    cases x with
    | vertex => exact Or.inl rfl
    | pt x y => exact Or.inr ⟨y, x, rfl⟩
  isOpen_iff := Iff.rfl

theorem real_character : character ContinuumSequentialFan = dominatingReal :=
  real.character_eq (mk_nat.trans_le aleph0_le_continuum)

theorem real_cellularity : 𝔠 ≤ cellularity ContinuumSequentialFan := real.cellularity_lower

theorem real_extent : 𝔠 ≤ extent ContinuumSequentialFan := real.extent_lower

theorem real_piCharacter : piCharacter ContinuumSequentialFan ≤ ℵ₀ :=
  real.piCharacter_bound

theorem real_pseudocharacter : pseudocharacter ContinuumSequentialFan = ℵ₀ :=
  real.pseudocharacter_eq.trans mk_nat

theorem real_tightness : tightness ContinuumSequentialFan ≤ ℵ₀ := real.tightness_bound

/-- The continuum fan has the Hausdorff separation of the spoke construction. -/
instance : T2Space CoreProductTransfers.ContinuumSequentialFan := seq.t2

theorem seq_character : character CoreProductTransfers.ContinuumSequentialFan = dominatingReal :=
  seq.character_eq (mk_nat.trans_le aleph0_le_continuum)

theorem seq_cellularity :
    𝔠 ≤ cellularity CoreProductTransfers.ContinuumSequentialFan := seq.cellularity_lower

theorem seq_extent : 𝔠 ≤ extent CoreProductTransfers.ContinuumSequentialFan := seq.extent_lower

theorem seq_piCharacter : piCharacter CoreProductTransfers.ContinuumSequentialFan ≤ ℵ₀ :=
  seq.piCharacter_bound

theorem cofinite_character : character CorePowerTransfers.RealCofiniteFan = dominatingReal :=
  cofinite.character_eq (mk_real.le)

theorem cofinite_cellularity :
    𝔠 ≤ cellularity CorePowerTransfers.RealCofiniteFan := cofinite.cellularity_lower

theorem cofinite_extent : 𝔠 ≤ extent CorePowerTransfers.RealCofiniteFan := cofinite.extent_lower

theorem cofinite_piCharacter : piCharacter CorePowerTransfers.RealCofiniteFan ≤ ℵ₀ :=
  cofinite.piCharacter_bound

theorem cofinite_pseudocharacter : pseudocharacter CorePowerTransfers.RealCofiniteFan = 𝔠 :=
  cofinite.pseudocharacter_eq.trans mk_real

assert_standard_axioms real_character
assert_standard_axioms seq_character
assert_standard_axioms cofinite_character

end LargeFans

end TopologyByExample.Cardinals.Standard

end

end _Consolidated_020

-- Source: TopologyByExample.Cardinals.StandardFanTightness
section _Consolidated_021

/-!
# Tightness of a product of sequential fans

The product of the countable fan with the fan of size continuum has
tightness 𝔟*. An unbounded family gives a test set for the lower bound.
For the upper bound, we use a sequence of points for each proposed eventual
bound to obtain a small set retaining the pair of vertices in its closure.

## References

* K. Eda, M. Kada and Y. Yuasa, *The tightness about sequential fans and
  combinatorial properties*, Theorem 2.2, https://doi.org/10.2969/jmsj/04910181.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Cardinal Topology

namespace TopologyByExample.Cardinals.Standard

namespace FanProduct

open Filter CardinalCharacteristics

private abbrev Y := CoreProductTransfers.ContinuumSequentialFan
private abbrev X := SequentialFan × Y
private abbrev vertex := (SequentialFan.vertex, CoreProductTransfers.ContinuumSequentialFan.vertex)
private abbrev left := SequentialFan.pt
private abbrev right := CoreProductTransfers.ContinuumSequentialFan.pt

private def Fits (p : X) (k m : ℕ) (a : ℕ → ℕ) (n : ℕ) : Prop :=
  (p.1 = vertex.1 ∨ p.1 = left k m) ∧ (p.2 = vertex.2 ∨ p.2 = right a n)

private theorem fits_pt {a b : ℕ → ℕ} {k m n r s t : ℕ}
    (h : Fits (left k m, right a n) r s b t) : k = r ∧ m = s ∧ a = b ∧ n = t := by
  obtain ⟨rfl, rfl⟩ :=
    SequentialFan.pt_inj.mp (h.1.resolve_left (SequentialFan.pt_ne_vertex k m))
  exact ⟨rfl, rfl, CoreProductTransfers.ContinuumSequentialFan.pt_inj.mp
    (h.2.resolve_left (CoreProductTransfers.ContinuumSequentialFan.pt_ne_vertex _ _))⟩

private theorem closure_iff {A : Set X} :
    vertex ∈ closure A ↔ ∀ (h : ℕ → ℕ) (H : (ℕ → ℕ) → ℕ),
      ∃ (p : X) (_ : p ∈ A) (k m : ℕ) (a : ℕ → ℕ) (n : ℕ),
        h k ≤ m ∧ H a ≤ n ∧ Fits p k m a n := by
  rw [mem_closure_iff]
  constructor
  · intro hc h H
    let U := {x | ∃ k m, h k ≤ m ∧ (x = vertex.1 ∨ x = left k m)}
    let V := {y | ∃ a n, H a ≤ n ∧ (y = vertex.2 ∨ y = right a n)}
    have hu : IsOpen U := SequentialFan.isOpen_iff.mpr fun _ k ↦
      (finite_Iio (h k)).subset fun m hm ↦ lt_of_not_ge fun he ↦
        hm ⟨k, m, he, Or.inr rfl⟩
    have hv : IsOpen V := CoreProductTransfers.ContinuumSequentialFan.isOpen_iff.mpr
      fun _ a ↦ (finite_Iio (H a)).subset fun n hn ↦ lt_of_not_ge fun he ↦
        hn ⟨a, n, he, Or.inr rfl⟩
    obtain ⟨p, ⟨⟨k, m, hm, hx⟩, a, n, hn, hy⟩, hp⟩ := hc _ (hu.prod hv)
      ⟨⟨0, h 0, le_rfl, Or.inl rfl⟩, 0, H 0, le_rfl, Or.inl rfl⟩
    exact ⟨p, hp, k, m, a, n, hm, hn, hx, hy⟩
  intro ht W hw hw'
  obtain ⟨U, V, hu, hv, hU, hV, hs⟩ := isOpen_prod_iff.mp hw _ _ hw'
  choose f hf using fun k ↦ (SequentialFan.isOpen_iff.mp hu hU k).bddAbove
  choose g hg using fun a ↦
    (CoreProductTransfers.ContinuumSequentialFan.isOpen_iff.mp hv hV a).bddAbove
  obtain ⟨p, hp, k, m, a, n, hm, hn, hx, hy⟩ := ht (fun k ↦ f k + 1) (fun a ↦ g a + 1)
  refine ⟨p, hs ⟨?_, ?_⟩, hp⟩
  · rcases hx with he | he
    · exact he.symm ▸ hU
    rw [he]
    exact of_not_not fun h ↦ Nat.not_le_of_gt hm (hf k h)
  rcases hy with he | he
  · exact he.symm ▸ hV
  rw [he]
  exact of_not_not fun h ↦ Nat.not_le_of_gt hn (hg a h)

private theorem escapes {F : Set (ℕ → ℕ)} (h : IsUnbounded F) (f : ℕ → ℕ) :
    ∃ g ∈ F, ∀ m, ∃ n ≥ m, f n < g n := by
  by_contra! hn
  apply h
  refine ⟨f, fun g hg ↦ ?_⟩
  obtain ⟨m, hm⟩ := hn g hg
  exact eventually_atTop.mpr ⟨m, hm⟩

private theorem lower : boundingStar ≤ tightness X := by
  apply boundingStar_le
  intro F hf
  let A : Set X := {p | ∃ f ∈ F, ∃ k, p = (left k (f k), right f k)}
  have hv : vertex ∈ closure A := by
    rw [closure_iff]
    intro h H
    obtain ⟨f, hF, he⟩ := escapes hf h
    obtain ⟨k, hk, hle⟩ := he (H f)
    exact ⟨_, ⟨f, hF, k, rfl⟩, k, f k, f, k, hle.le, hk, Or.inr rfl, Or.inr rfl⟩
  obtain ⟨B, hB, hb, hvB⟩ := (tightness_le_iff (aleph0_le_tightness X)).mp le_rfl A _ hv
  choose f hf' k he using fun p : B ↦ show ∃ f ∈ F, ∃ k,
    p.val = (left k (f k), right f k) from hB p.property
  refine ⟨range f, range_subset_iff.mpr hf', ?_, mk_range_le.trans hb⟩
  rintro ⟨g, hg⟩
  have hcut (a : ℕ → ℕ) : ∃ N, ∀ n ≥ N, a ∈ range f → a n ≤ g n := by
    by_cases ha : a ∈ range f
    · obtain ⟨N, hN⟩ := eventually_atTop.mp (hg a ha)
      exact ⟨N, fun n hn _ ↦ hN n hn⟩
    exact ⟨0, fun _ _ h ↦ (ha h).elim⟩
  choose H hH using hcut
  obtain ⟨p, hp, i, m, a, n, hm, hn, hfit⟩ :=
    closure_iff.mp hvB (fun i ↦ g i + 1) H
  let b : B := ⟨p, hp⟩
  have he' : p = (left (k b) (f b (k b)), right (f b) (k b)) := he b
  rw [he'] at hfit
  obtain ⟨rfl, rfl, rfl, rfl⟩ := fits_pt hfit
  exact Nat.not_le_of_gt hm (hH _ _ hn (mem_range_self _))

/-! For the reverse bound a point with one isolated coordinate is immediate. -/

private theorem isolated_left {U V : Type} [TopologicalSpace U] [TopologicalSpace V]
    {x : U} {y : V} {A : Set (U × V)} (hx : IsOpen ({x} : Set U))
    (ht : tightness V ≤ ℵ₀) (ha : (x, y) ∈ closure A) :
    ∃ B ⊆ A, #B ≤ boundingStar ∧ (x, y) ∈ closure B := by
  have hc : y ∈ closure {z | (x, z) ∈ A} := by
    rw [mem_closure_iff]
    intro W hw hy
    obtain ⟨⟨u, v⟩, ⟨hu, hv⟩, hp⟩ := mem_closure_iff.mp ha _ (hx.prod hw)
      ⟨mem_singleton x, hy⟩
    change u = x at hu
    subst u
    exact ⟨v, hv, hp⟩
  obtain ⟨D, hd, hb, hc'⟩ := (tightness_le_iff le_rfl).mp ht _ _ hc
  refine ⟨Prod.mk x '' D, image_subset_iff.mpr hd,
    mk_image_le.trans (hb.trans (aleph0_lt_aleph_one.le.trans aleph_one_le_boundingStar)), ?_⟩
  exact image_closure_subset_closure_image (continuous_const.prodMk continuous_id)
    (mem_image_of_mem (Prod.mk x) hc')

private theorem isolated_right {x : SequentialFan} {y : Y} {A : Set X}
    (hy : IsOpen ({y} : Set Y)) (ha : (x, y) ∈ closure A) :
    ∃ B ⊆ A, #B ≤ boundingStar ∧ (x, y) ∈ closure B := by
  let B := A ∩ Prod.snd ⁻¹' {y}
  have hs : B ⊆ range (fun z : SequentialFan ↦ (z, y)) := by
    rintro ⟨u, v⟩ h
    exact ⟨u, Prod.ext rfl (mem_singleton_iff.mp h.2).symm⟩
  refine ⟨B, inter_subset_left, (mk_le_mk_of_subset hs).trans (mk_range_le.trans
    (mk_le_aleph0.trans (aleph0_lt_aleph_one.le.trans aleph_one_le_boundingStar))), ?_⟩
  rw [mem_closure_iff]
  intro W hw hp
  obtain ⟨p, ⟨h, h'⟩, hA⟩ := mem_closure_iff.mp ha _ (hw.inter (hy.preimage continuous_snd))
    ⟨hp, mem_singleton y⟩
  exact ⟨p, h, hA, h'⟩

private def Escaping (A : Set X) (h : ℕ → ℕ) (a : ℕ → ℕ) : Prop :=
  ∀ i : ℕ, ∃ (p : X) (_ : p ∈ A) (k m n : ℕ), i ≤ k ∧ i ≤ n ∧ h k < m ∧ Fits p k m a n

/-- Unless a single first spoke gives a countable witness, points with both
spoke index on the left and height on the right arbitrarily large can be
found at a common label on the right. -/
private theorem select {A : Set X} (ha : vertex ∈ closure A) :
    (∃ B ⊆ A, #B ≤ boundingStar ∧ vertex ∈ closure B) ∨
      ∀ h, ∃ a, Escaping A h a := by
  by_cases he : ∃ k, ∀ M : ℕ, ∃ a, ∀ N : ℕ, ∃ (p : X) (_ : p ∈ A) (m n : ℕ),
      M ≤ m ∧ N ≤ n ∧ Fits p k m a n
  · left
    obtain ⟨k, hk⟩ := he
    choose a p hp m n hm hn hf using hk
    let g := fun q : ℕ × ℕ ↦ p q.1 q.2
    refine ⟨range g, range_subset_iff.mpr fun q ↦ hp _ _, mk_range_le.trans
      (mk_le_aleph0.trans (aleph0_lt_aleph_one.le.trans aleph_one_le_boundingStar)), ?_⟩
    rw [closure_iff]
    intro h H
    let M := h k
    let N := H (a M)
    exact ⟨_, mem_range_self (f := g) (M, N), k, _, a M, _, hm M N, hn M N, hf M N⟩
  right
  push Not at he
  choose M N he' using he
  intro h
  by_contra! hn
  unfold Escaping at hn
  push Not at hn
  choose i hi using hn
  let H (a : ℕ → ℕ) := max (i a) ((Finset.range (i a)).sup fun k ↦ N k a)
  obtain ⟨p, hp, k, m, a, n, hm, hN, hf⟩ := closure_iff.mp ha
    (fun k ↦ max (M k) (h k + 1)) H
  rcases le_or_gt (i a) k with hk | hk
  · exact hi a p hp k m n hk ((le_max_left _ _).trans hN)
      ((le_max_right _ _).trans hm) hf
  have hle : N k a ≤ H a := (Finset.le_sup (f := fun k ↦ N k a)
    (Finset.mem_range.mpr hk)).trans (le_max_right _ _)
  exact he' k a p hp m n ((le_max_left _ _).trans hm) (hle.trans hN) hf

private def stages (k : ℕ → ℕ) (j : ℕ) : Finset ℕ :=
  (Finset.range (j + 1)).filter fun i ↦ k i = j

/-- Each function records the highest left value visited at each left spoke. -/
private def codes (A : Set X) : Set (ℕ → ℕ) :=
  {f | ∃ (a : ℕ → ℕ) (p : ℕ → X) (k m n : ℕ → ℕ), (∀ i, p i ∈ A) ∧
    (∀ i, i ≤ n i) ∧ (∀ i, Fits (p i) (k i) (m i) a (n i)) ∧
    ∀ j, f j = (stages k j).sup m}

private theorem unbounded {A : Set X} (h : ∀ g, ∃ a, Escaping A g a) :
    IsUnbounded (codes A) := by
  rintro ⟨g, hg⟩
  obtain ⟨a, ha⟩ := h g
  unfold Escaping at ha
  choose p hp k m n hk hn hm hf using ha
  let f (j : ℕ) := (stages k j).sup m
  obtain ⟨i, hi⟩ := eventually_atTop.mp
    (hg f ⟨a, p, k, m, n, hp, hn, hf, fun _ ↦ rfl⟩)
  have hs : i ∈ stages k (k i) := Finset.mem_filter.mpr
    ⟨Finset.mem_range.mpr (Nat.lt_succ_of_le (hk i)), rfl⟩
  exact (hm i).not_ge ((Finset.le_sup (f := m) hs).trans (hi _ (hk i)))

private theorem upper : tightness X ≤ boundingStar := by
  have hk := aleph0_lt_aleph_one.le.trans aleph_one_le_boundingStar
  rw [tightness_le_iff hk]
  rintro A ⟨x, y⟩ ha
  by_cases hx : x = vertex.1
  · by_cases hy : y = vertex.2
    · subst x y
      rcases select ha with hs | hs
      · exact hs
      obtain ⟨G, hG, hu, hb⟩ := exists_unbounded_subset (unbounded hs)
      have hc (f : G) : f.val ∈ codes A := hG f.property
      unfold codes at hc
      simp only [mem_ofPred_eq] at hc
      choose a p k m n hp hn hf he using hc
      let D := range (fun t : G × ℕ ↦ p t.1 t.2)
      refine ⟨D, range_subset_iff.mpr (fun t ↦ hp _ _), mk_range_le.trans ?_, ?_⟩
      · rw [mk_prod, lift_id, lift_id, mk_nat]
        exact (mul_le_mul' hb hk).trans_eq (mul_eq_self hk)
      rw [closure_iff]
      intro h H
      obtain ⟨g, hg, hg'⟩ := escapes hu h
      let f : G := ⟨g, hg⟩
      obtain ⟨j, hj, hj'⟩ := hg' ((Finset.range (H (a f))).sup (k f) + 1)
      change h j < f.val j at hj'
      rw [he f j] at hj'
      obtain ⟨i, hi, hm⟩ := Finset.lt_sup_iff.mp hj'
      have hki := (Finset.mem_filter.mp hi).2
      have hle : H (a f) ≤ i := by
        by_contra! hlt
        have h' := Finset.le_sup (f := k f) (Finset.mem_range.mpr hlt)
        exact Nat.not_le_of_gt hj (hki ▸ h')
      refine ⟨p f i, mem_range_self (f := fun t : G × ℕ ↦ p t.1 t.2) (f, i), k f i,
        m f i, a f, n f i, ?_, hle.trans (hn f i), hf f i⟩
      rw [hki]
      exact hm.le
    obtain ⟨r, b, he⟩ := (LargeFans.seq.cases y).resolve_left (by
      intro h
      apply hy
      rw [h]
      rfl)
    exact isolated_right (he.symm ▸ LargeFans.seq.isolated r b) ha
  exact isolated_left (SequentialFan.isOpen_singleton_of_ne hx) LargeFans.seq.tightness_bound ha

/-- The Eda–Kada–Yuasa formula for the countable fan times the continuum fan. -/
theorem tightness_eq : tightness (SequentialFan × CoreProductTransfers.ContinuumSequentialFan) =
    boundingStar :=
  le_antisymm upper lower

assert_standard_axioms tightness_eq

end FanProduct

end TopologyByExample.Cardinals.Standard

end

end _Consolidated_021

-- Source: TopologyByExample.Cardinals.StandardStoneBeta
section _Consolidated_022

/-!
# Cardinal functions on the Stone–Čech compactification of a discrete space

The principal ultrafilters form a dense set of isolated points. At a uniform
ultrafilter any local π-base must see as many of these points as there are.
The lower bounds on spread and tightness follow by mapping onto a Cantor cube.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

open Set Cardinal Topology

namespace TopologyByExample.Cardinals.Standard

variable (X : Type u) [Infinite X]

/-- Existence of an ultrafilter avoiding all sets of smaller cardinality. -/
theorem exists_uniform_ultrafilter :
    ∃ p : Ultrafilter X, ∀ A : Set X, #A < #X → Aᶜ ∈ p := by
  let F : Filter X := {
    sets := {A : Set X | #↥(Aᶜ) < #X}
    univ_sets := by simpa using aleph0_pos.trans_le (aleph0_le_mk X)
    sets_of_superset := fun hs hst ↦
      (mk_le_mk_of_subset (compl_subset_compl.mpr hst)).trans_lt hs
    inter_sets := by
      intro A B hA hB
      change #↥((A ∩ B)ᶜ) < #X
      rw [compl_inter]
      exact (mk_union_le _ _).trans_lt (add_lt_of_lt (aleph0_le_mk X) hA hB) }
  have : F.NeBot := by
    rw [Filter.neBot_iff]
    intro h
    have hem : (∅ : Set X) ∈ F := h.symm ▸ Filter.mem_bot
    exact (lt_irrefl #X) (by simpa using (show #↥((∅ : Set X)ᶜ) < #X from hem))
  refine ⟨Ultrafilter.of F, fun A hA ↦ Ultrafilter.of_le F ?_⟩
  change #↥(Aᶜᶜ) < #X
  rwa [compl_compl]

omit [Infinite X] in
/-- Each principal ultrafilter is isolated. -/
theorem isOpen_singleton_pure (x : X) : IsOpen ({pure x} : Set (Ultrafilter X)) := by
  convert ultrafilter_isOpen_basic ({x} : Set X) using 1
  ext p
  refine ⟨fun h ↦ by rw [mem_singleton_iff.mp h]; simp, fun h ↦ ?_⟩
  obtain ⟨y, hy, hp⟩ := Ultrafilter.eq_pure_of_finite_mem (finite_singleton x) h
  exact hp.trans (congrArg pure (mem_singleton_iff.mp hy))

omit [Infinite X] in
/-- Cellularity of a discrete space's Stone–Čech compactification is at least
the size of the original space. -/
theorem mk_le_cellularity_ultrafilter : #X ≤ cellularity (Ultrafilter X) :=
  mk_le_cellularity_of_isolated Ultrafilter.pure_injective (isOpen_singleton_pure X)

/-- Principal singletons suffice for a π-base. -/
theorem piWeight_ultrafilter_le : piWeight (Ultrafilter X) ≤ #X := by
  rw [piWeight_le_iff (aleph0_le_mk X)]
  refine ⟨range fun x : X ↦ ({pure x} : Set (Ultrafilter X)), ⟨?_, ?_⟩, mk_range_le⟩
  · rintro _ ⟨x, rfl⟩
    exact ⟨isOpen_singleton_pure X x, singleton_nonempty _⟩
  intro U ho hn
  obtain ⟨_, hm, x, rfl⟩ := dense_iff_inter_open.mp denseRange_pure _ ho hn
  exact ⟨_, mem_range_self x, singleton_subset_iff.mpr hm⟩

/-- A local π-base at a uniform ultrafilter has size at least that of
the original discrete space. -/
theorem mk_le_piCharacter_ultrafilter : #X ≤ piCharacter (Ultrafilter X) := by
  obtain ⟨p, hp⟩ := exists_uniform_ultrafilter X
  obtain ⟨B, ⟨ho, hr⟩, hb⟩ := (piCharacter_le_iff
    (X := Ultrafilter X) (aleph0_le_piCharacter _)).mp le_rfl p
  have hex (b : B) : ∃ x : X, pure x ∈ b.val := by
    obtain ⟨h, hn⟩ := ho b.val b.property
    obtain ⟨_, hm, x, rfl⟩ := dense_iff_inter_open.mp denseRange_pure _ h hn
    exact ⟨x, hm⟩
  choose x hx using hex
  by_contra! h
  have ha := hp (range x) (mk_range_le.trans_lt (hb.trans_lt h))
  obtain ⟨b, hB, hs⟩ := hr _ (ultrafilter_isOpen_basic _) ha
  have he : x ⟨b, hB⟩ ∈ (range x)ᶜ := hs (hx ⟨b, hB⟩)
  exact he (mem_range_self _)

/-- The usual clopen base has size at most the power set of the discrete space. -/
theorem weight_ultrafilter_le : weight (Ultrafilter X) ≤ 2 ^ #X := by
  rw [weight_le_iff ((aleph0_le_mk X).trans (cantor _).le)]
  exact ⟨_, ultrafilterBasis_is_basis, mk_range_le.trans_eq mk_set⟩

private theorem exists_cube_surjection :
    ∃ f : Ultrafilter X → CantorCube (2 ^ #X), Continuous f ∧ Function.Surjective f := by
  have : Nonempty (CantorCube (2 ^ #X)) := ⟨fun _ ↦ false⟩
  exact exists_surjection_ultrafilter
    (CantorCube.density_le_of_le_two_pow (aleph0_le_mk X) le_rfl)

/-- The Stone–Čech compactification has spread at least the cardinality
of the power set of the discrete space. -/
theorem power_le_spread_ultrafilter : 2 ^ #X ≤ spread (Ultrafilter X) := by
  obtain ⟨f, hf, hs⟩ := exists_cube_surjection X
  refine le_trans ?_ (spread_le_of_continuous_surjective hf hs)
  simpa only [mk_out] using! le_spread_cube ((2 ^ #X : Cardinal.{u}).out)

/-- Tightness is at least the cardinality of the power set of the discrete space. -/
theorem power_le_tightness_ultrafilter : 2 ^ #X ≤ tightness (Ultrafilter X) := by
  obtain ⟨f, hf, hs⟩ := exists_cube_surjection X
  refine le_trans ?_ (tightness_le_of_closed_surjection hf hf.isClosedMap hs)
  simpa only [mk_out] using! le_tightness_cube ((2 ^ #X : Cardinal.{u}).out)

assert_standard_axioms mk_le_piCharacter_ultrafilter
assert_standard_axioms power_le_spread_ultrafilter
assert_standard_axioms power_le_tightness_ultrafilter

end TopologyByExample.Cardinals.Standard

end

end _Consolidated_022

-- Source: TopologyByExample.Cardinals.StandardStoneCofinality
section _Consolidated_023

/-!
# A lower bound for the π-character of the natural number remainder

Bell and Kunen's lower bound uses a diagonal choice of a transversal of
an independent matrix. The initial segments of the chosen enumeration
of the base cannot supply a local π-base at the resulting point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

open Set Cardinal Topology

namespace TopologyByExample.Cardinals.Standard

/-- Each row contains a set avoiding all the earlier nonempty basic
sets as subsets. A point in the intersection of these choices therefore
requires cofinally many basic sets to witness its local π-character. -/
theorem cof_le_piCharacter_of_matrix {X I : Type u} [TopologicalSpace X]
    [LinearOrder I] [WellFoundedLT I] (hi : ord #I = Ordinal.type ((· < ·) : I → I → Prop))
    (B : I → Set X) (hb : ∀ V : Set X, IsOpen V → V.Nonempty →
      ∃ i, (B i).Nonempty ∧ B i ⊆ V)
    (U : I → I → Set X) (ho : ∀ i j, IsOpen (U i j))
    (hd : ∀ i, Pairwise (fun j k ↦ Disjoint (U i j) (U i k)))
    (ht : ∀ f : I → I, ∃ x, ∀ i, x ∈ U i (f i)) :
    Order.cof I ≤ piCharacter X := by
  classical
  have hr (i : I) : ∃ j, ∀ k, (B k).Nonempty → B k ⊆ U i j → i ≤ k := by
    have he (k : Iio i) : ∃ j, ∀ l, (B k).Nonempty → B k ⊆ U i l → l = j := by
      by_cases h : ∃ j, (B k).Nonempty ∧ B k ⊆ U i j
      · obtain ⟨j, ⟨x, hx⟩, hj⟩ := h
        exact ⟨j, fun l _ hl ↦ by_contra fun hne ↦
          disjoint_left.mp (hd i hne) (hl hx) (hj hx)⟩
      · exact ⟨i, fun l hn hs ↦ (h ⟨l, hn, hs⟩).elim⟩
    choose g hg using he
    obtain ⟨j, hj⟩ := not_forall.mp
      (fun h ↦ (mk_Iio_lt i hi).not_ge (mk_le_of_surjective h) : ¬ Function.Surjective g)
    refine ⟨j, fun k hn hs ↦ le_of_not_gt fun hk ↦ ?_⟩
    exact hj ⟨⟨k, hk⟩, (hg ⟨k, hk⟩ _ hn hs).symm⟩
  choose f hf using hr
  obtain ⟨x, hx⟩ := ht f
  obtain ⟨C, ⟨hC, hs⟩, hc⟩ := (piCharacter_le_iff
    (X := X) (aleph0_le_piCharacter _)).mp le_rfl x
  choose k hk hkC using fun c : C ↦ hb c.val (hC _ c.property).1 (hC _ c.property).2
  refine (Order.cof_le (s := range k) ?_).trans (mk_range_le.trans hc)
  intro i
  obtain ⟨c, hm, hsub⟩ := hs _ (ho _ _) (hx i)
  exact ⟨k ⟨c, hm⟩, mem_range_self _, hf i _ (hk _) ((hkC _).trans hsub)⟩

open StoneCechRemainder

/-- Bell and Kunen's lower bound for the π-character of ℕ*. -/
theorem remainder_piCharacter : (𝔠 : Cardinal.{0}).ord.cof ≤ piCharacter StoneCechRemainder := by
  let I := (𝔠 : Cardinal.{0}).ord.ToType
  obtain ⟨e⟩ : Nonempty (I ≃ Set ℕ) := Cardinal.eq.mp (by rw [mk_set_nat, mk_ord_toType])
  obtain ⟨U, ho, hd, ht⟩ := Matrix.exists_matrix (I := I) (mk_ord_toType _)
  rw [← Ordinal.cof_toType]
  refine cof_le_piCharacter_of_matrix (by simp) (basicSet ∘ e) ?_ U ho hd ht
  rintro V hV ⟨x, hx⟩
  obtain ⟨_, ⟨A, rfl⟩, hm, hs⟩ := isTopologicalBasis_basic.exists_subset_of_mem_open hx hV
  exact ⟨e.symm A, by simpa using (show (basicSet A).Nonempty from ⟨x, hm⟩),
    by simpa using hs⟩

/-- For regular continuum the lower bound is attained. -/
theorem remainder_piCharacter_of_regular (h : (𝔠 : Cardinal.{0}).IsRegular) :
    piCharacter StoneCechRemainder = 𝔠 := by
  refine le_antisymm ?_ (h.cof_ord ▸ remainder_piCharacter)
  refine (piCharacter_le_piWeight _).trans ((piWeight_le_weight _).trans ?_)
  rw [weight_le_iff aleph0_le_continuum]
  exact ⟨_, isTopologicalBasis_basic, mk_range_le.trans_eq mk_set_nat⟩

/-- The cofinality of the continuum is uncountable. -/
theorem aleph_one_le_cofContinuum : ℵ₁ ≤ (𝔠 : Cardinal.{0}).ord.cof :=
  aleph_one_le_iff.mpr (lt_cof_ord_power le_rfl (by norm_num : (1 : Cardinal.{0}) < 2))

assert_standard_axioms remainder_piCharacter
assert_standard_axioms remainder_piCharacter_of_regular
assert_standard_axioms aleph_one_le_cofContinuum

end TopologyByExample.Cardinals.Standard

end

end _Consolidated_023

-- Source: TopologyByExample.Cardinals.StandardStoneCompact
section _Consolidated_024

/-!
# Character of a compact Hausdorff space

Shrink each member of an isolating family at a point. Compactness ensures
that the finite intersections of the resulting neighbourhoods form a local base.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

open Set Cardinal Topology

namespace TopologyByExample.Cardinals.Standard

/-- Character is bounded by pseudocharacter in a compact Hausdorff space. -/
theorem character_le_pseudocharacter_of_compact (X : Type u) [TopologicalSpace X]
    [CompactSpace X] [T2Space X] : character X ≤ pseudocharacter X := by
  have hk := aleph0_le_pseudocharacter X
  rw [character_le_iff hk]
  intro x
  obtain ⟨B, ho, he, hb⟩ := (pseudocharacter_le_iff (X := X) hk).mp le_rfl x
  have hx : x ∈ ⋂₀ B := he.symm ▸ mem_singleton x
  have hr (b : B) : ∃ V : Set X, IsOpen V ∧ x ∈ V ∧ closure V ⊆ b.val := by
    obtain ⟨V, hV, hxV, hs⟩ :=
      isCompact_singleton.exists_isOpen_closure_subset
        (by simpa [nhdsSet_singleton] using
          (ho b.val b.property).mem_nhds (mem_sInter.mp hx _ b.property))
    exact ⟨V, hV, hxV rfl, hs⟩
  choose V hv hxv hs using hr
  let W := fun F : Finset B ↦ ⋂ b ∈ F, V b
  refine ⟨range W, ?_, ?_, mk_range_le.trans
    ((mk_finset_le_max_aleph0 B).trans (max_le hk hb))⟩
  · rintro _ ⟨F, rfl⟩
    exact ⟨isOpen_biInter_finset fun b _ ↦ hv b, mem_iInter₂.mpr fun b _ ↦ hxv b⟩
  intro U hU hxU
  have hcov : Uᶜ ⊆ ⋃ b, (closure (V b))ᶜ := by
    intro y hy
    by_contra h
    have hm : y ∈ ⋂₀ B := mem_sInter.mpr fun b hB ↦ hs ⟨b, hB⟩ (by
      by_contra hn
      exact h (mem_iUnion.mpr ⟨⟨b, hB⟩, hn⟩))
    rw [he, mem_singleton_iff] at hm
    exact hy (hm.symm ▸ hxU)
  obtain ⟨F, hF⟩ := hU.isClosed_compl.isCompact.elim_finite_subcover
    (fun b ↦ (closure (V b))ᶜ) (fun _ ↦ isClosed_closure.isOpen_compl) hcov
  refine ⟨W F, mem_range_self F, fun y hy ↦ ?_⟩
  by_contra hn
  obtain ⟨b, hB, hY⟩ := mem_iUnion₂.mp (hF hn)
  exact hY (subset_closure (mem_iInter₂.mp hy b hB))

assert_standard_axioms character_le_pseudocharacter_of_compact

end TopologyByExample.Cardinals.Standard

end

end _Consolidated_024

-- Source: TopologyByExample.Cardinals.StandardStoneUltra
section _Consolidated_025

/-!
# Cardinalities of ultrafilter bases

A uniform ultrafilter on an infinite set requires strictly more basic
sets than there are points. Given a proposed small basis, recursively
choose two fresh witnesses from each of its members. Both collections
of witnesses must belong to the ultrafilter, contradicting disjointness.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

open Set Cardinal Topology

namespace TopologyByExample.Cardinals.Standard

variable {X : Type} (p : Ultrafilter X)

/-- The least size of an inclusion basis for an ultrafilter. -/
def ultraCharacter : Cardinal.{0} :=
  sInf {κ | ∃ B : Set (Set X), (∀ b ∈ B, b ∈ p) ∧
    (∀ A ∈ p, ∃ b ∈ B, b ⊆ A) ∧ #B = κ}

theorem ultraCharacter_le_iff {κ : Cardinal.{0}} :
    ultraCharacter p ≤ κ ↔ ∃ B : Set (Set X), (∀ b ∈ B, b ∈ p) ∧
      (∀ A ∈ p, ∃ b ∈ B, b ⊆ A) ∧ #B ≤ κ := by
  constructor
  · intro h
    have he : ∃ B : Set (Set X), (∀ b ∈ B, b ∈ p) ∧
        (∀ A ∈ p, ∃ b ∈ B, b ⊆ A) ∧ #B = ultraCharacter p :=
      csInf_mem (s := {κ | ∃ B : Set (Set X), (∀ b ∈ B, b ∈ p) ∧
        (∀ A ∈ p, ∃ b ∈ B, b ⊆ A) ∧ #B = κ})
        ⟨_, {A | A ∈ p}, fun _ h ↦ h, fun A h ↦ ⟨A, h, Subset.rfl⟩, rfl⟩
    obtain ⟨B, hb, hs, heq⟩ := he
    exact ⟨B, hb, hs, heq.trans_le h⟩
  · rintro ⟨B, hb, hs, h⟩
    exact le_trans (b := #B) (csInf_le' ⟨B, hb, hs, rfl⟩) h

/-- The full filter gives a basis. -/
theorem ultraCharacter_le : ultraCharacter p ≤ 2 ^ #X := by
  rw [ultraCharacter_le_iff]
  exact ⟨{A | A ∈ p}, fun _ h ↦ h, fun A h ↦ ⟨A, h, Subset.rfl⟩,
    (mk_set_le _).trans_eq mk_set⟩

private theorem exists_representatives {I : Type} [LinearOrder I] [WellFoundedLT I]
    (hi : ord #I = Ordinal.type ((· < ·) : I → I → Prop))
    (A : I → Set X) (ha : ∀ i, #I ≤ #(A i)) :
    ∃ f : I → X, Function.Injective f ∧ ∀ i, f i ∈ A i := by
  have he (i : I) (g : ∀ j, j < i → X) : ∃ x ∈ A i, ∀ j, ∀ h : j < i, x ≠ g j h := by
    by_contra! h
    have hs : A i ⊆ range (fun j : Iio i ↦ g j j.property) := by
      intro x hx
      obtain ⟨j, hj, he⟩ := h x hx
      exact ⟨⟨j, hj⟩, he.symm⟩
    exact (mk_Iio_lt i hi).not_ge ((ha i).trans ((mk_le_mk_of_subset hs).trans mk_range_le))
  let f : I → X := WellFounded.fix (wellFounded_lt (α := I))
    fun i rec ↦ (he i rec).choose
  have hf (i : I) : f i ∈ A i ∧ ∀ j, j < i → f i ≠ f j := by
    have h : f i = (he i fun j _ ↦ f j).choose := by
      dsimp only [f]
      rw [WellFounded.fix_eq]
    rw [h]
    exact (he i fun j _ ↦ f j).choose_spec
  refine ⟨f, ?_, fun i ↦ (hf i).1⟩
  intro i j h
  exact le_antisymm (le_of_not_gt fun hlt ↦ (hf i).2 j hlt h)
    (le_of_not_gt fun hlt ↦ (hf j).2 i hlt h.symm)

/-- A uniform ultrafilter on an infinite set has no basis as small as the set. -/
theorem mk_lt_ultraCharacter [Infinite X] (hp : ∀ A ∈ p, #X ≤ #A) :
    #X < ultraCharacter p := by
  classical
  by_contra! h
  obtain ⟨B, hb, hs, hc⟩ := (ultraCharacter_le_iff p).mp h
  obtain ⟨b, hB, -⟩ := hs _ Filter.univ_mem
  have : Nonempty B := ⟨⟨b, hB⟩⟩
  let I := (Cardinal.mk X).ord.ToType
  have hi : #I = #X := mk_ord_toType _
  have hle : #(B × Bool) ≤ #I := by
    rw [hi, mk_prod, lift_id, lift_id, mk_bool]
    have hx := aleph0_le_mk X
    have htwo : (2 : Cardinal.{0}) < ℵ₀ := by simp
    exact (mul_le_mul' hc (htwo.le.trans hx)).trans_eq (mul_eq_self hx)
  obtain ⟨e⟩ : Nonempty (B × Bool ↪ I) := hle
  let g := Function.invFun e
  have hg : Function.Surjective g := Function.invFun_surjective e.injective
  obtain ⟨f, hf, hm⟩ := exists_representatives (I := I) (by simp [I])
    (fun i ↦ (g i).1.val) (fun i ↦ hi.trans_le (hp _ (hb _ (g i).1.property)))
  let A (c : Bool) := f '' {i | (g i).2 = c}
  have ha (c : Bool) : A c ∈ p := by
    by_contra hn
    obtain ⟨b, hB, hsub⟩ := hs _ (Ultrafilter.compl_mem_iff_notMem.mpr hn)
    obtain ⟨i, hi⟩ := hg (⟨b, hB⟩, c)
    have hm' := hm i
    rw [hi] at hm'
    exact hsub hm' ⟨i, congrArg Prod.snd hi, rfl⟩
  obtain ⟨_, ⟨i, hi, rfl⟩, j, hj, he⟩ := Ultrafilter.nonempty_of_mem
    (Filter.inter_mem (ha false) (ha true))
  obtain rfl := hf he
  exact Bool.false_ne_true (Eq.trans (Eq.symm hi) hj)

assert_standard_axioms mk_lt_ultraCharacter

end TopologyByExample.Cardinals.Standard

end

end _Consolidated_025

-- Source: TopologyByExample.Cardinals.StandardStoneTrace
section _Consolidated_026

/-!
# Traces of bases on an ultrafilter subspace

At an open copy of the ultrafilter topology even local π-bases encode
an inclusion basis of the ultrafilter. At a limit point of a discrete
copy, neighbourhood bases encode such a basis.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

open Set Cardinal Topology

namespace TopologyByExample.Cardinals.Standard

open Filter

variable {X I : Type} [TopologicalSpace X] {p : Ultrafilter I} {x : X} {ι : I → X}
  {κ : Cardinal.{0}}

/-- A local base at a point inducing an ultrafilter on a distinguished set
gives a basis of the ultrafilter. -/
theorem ultraCharacter_le_character_of_trace (p : Ultrafilter I) (ι : I → X) (x : X)
    (hm : ∀ V : Set X, IsOpen V → x ∈ V → ι ⁻¹' V ∈ p)
    (hr : ∀ A ∈ p, ∃ V : Set X, IsOpen V ∧ x ∈ V ∧ ι ⁻¹' V ⊆ A) :
    ultraCharacter p ≤ character X := by
  obtain ⟨B, hb, hs, hc⟩ := (character_le_iff (X := X) (aleph0_le_character _)).mp le_rfl x
  rw [ultraCharacter_le_iff]
  refine ⟨Set.preimage ι '' B, ?_, ?_, mk_image_le.trans hc⟩
  · rintro _ ⟨V, hV, rfl⟩
    exact hm _ (hb V hV).1 (hb V hV).2
  intro A hA
  obtain ⟨V, ho, hx, hr⟩ := hr A hA
  obtain ⟨b, hB, hsub⟩ := hs _ ho hx
  exact ⟨_, mem_image_of_mem _ hB, (preimage_mono hsub).trans hr⟩

/-- A local π-base in an open copy of the ultrafilter topology yields an
ultrafilter basis by deleting a single point from its members. -/
theorem ultraCharacter_le_piCharacter_of_trace [Nonempty I] (hp : (p : Filter I) ≤ cofinite)
    (hi : Function.Injective ι) (ho : ∀ A ∈ p, IsOpen (ι '' A))
    (hm : ∀ V : Set X, IsOpen V → V.Nonempty → V ⊆ range ι → ι ⁻¹' V ∈ p) :
    ultraCharacter p ≤ piCharacter X := by
  classical
  obtain ⟨o⟩ := ‹Nonempty I›
  obtain ⟨B, ⟨hb, hs⟩, hc⟩ := (piCharacter_le_iff (X := X)
    (aleph0_le_piCharacter _)).mp le_rfl (ι o)
  let g := fun V : Set X ↦ if V ⊆ range ι then (ι ⁻¹' V) ∩ {o}ᶜ else Set.univ
  rw [ultraCharacter_le_iff]
  refine ⟨g '' B, ?_, ?_, mk_image_le.trans hc⟩
  · rintro _ ⟨V, hV, rfl⟩
    by_cases h : V ⊆ range ι
    · simp only [g, ite_eq_left h]
      exact inter_mem (hm _ (hb V hV).1 (hb V hV).2 h)
        (hp (finite_singleton o).compl_mem_cofinite)
    simp only [g, ite_eq_right h]
    exact univ_mem
  intro A hA
  obtain ⟨V, hV, hsub⟩ := hs _ (ho (insert o A) (mem_of_superset hA (subset_insert _ _)))
    (mem_image_of_mem ι (mem_insert _ _))
  refine ⟨g V, mem_image_of_mem _ hV, ?_⟩
  simp only [g, ite_eq_left (hsub.trans (image_subset_range _ _))]
  intro i hi'
  have h : i ∈ ι ⁻¹' (ι '' insert o A) := hsub hi'.1
  rw [preimage_image_eq _ hi] at h
  exact h.resolve_left hi'.2

/-- A local bound at a point whose neighbourhoods are obtained by adjoining
the point to members of a given ultrafilter. -/
theorem local_base_of_trace (hp : ultraCharacter p ≤ κ)
    (hm : ∀ V : Set X, IsOpen V → x ∈ V → ι ⁻¹' V ∈ p)
    (ho : ∀ A ∈ p, IsOpen (insert x (ι '' A))) :
    ∃ B : Set (Set X), (∀ b ∈ B, IsOpen b ∧ x ∈ b) ∧
      (∀ U, IsOpen U → x ∈ U → ∃ b ∈ B, b ⊆ U) ∧ #B ≤ κ := by
  obtain ⟨B, hb, hs, hc⟩ := (ultraCharacter_le_iff p).mp hp
  refine ⟨(fun A ↦ insert x (ι '' A)) '' B, ?_, ?_, mk_image_le.trans hc⟩
  · rintro _ ⟨b, hB, rfl⟩
    exact ⟨ho b (hb _ hB), mem_insert _ _⟩
  intro U hU hx
  obtain ⟨b, hB, hsub⟩ := hs _ (hm _ hU hx)
  exact ⟨_, mem_image_of_mem _ hB, insert_subset hx (image_subset_iff.mpr hsub)⟩

/-- A cofinite neighbourhood filter on a countable T₁ space admits
a countable local base. -/
theorem local_base_of_cofinite [T1Space X] [Countable X] (hk : ℵ₀ ≤ κ)
    (hm : ∀ V : Set X, IsOpen V → x ∈ V → Vᶜ.Finite) :
    ∃ B : Set (Set X), (∀ b ∈ B, IsOpen b ∧ x ∈ b) ∧
      (∀ U, IsOpen U → x ∈ U → ∃ b ∈ B, b ⊆ U) ∧ #B ≤ κ := by
  classical
  let g (s : Finset X) := ((↑s : Set X) \ {x})ᶜ
  refine ⟨range g, ?_, ?_, mk_range_le.trans (mk_le_aleph0.trans hk)⟩
  · rintro _ ⟨s, rfl⟩
    exact ⟨s.finite_toSet.sdiff.isClosed.isOpen_compl, fun h ↦ h.2 rfl⟩
  intro U hU hx
  refine ⟨_, mem_range_self (hm _ hU hx).toFinset, ?_⟩
  intro y hy
  by_contra hn
  exact hy ⟨(hm _ hU hx).mem_toFinset.mpr hn, fun h ↦ hn (mem_singleton_iff.mp h ▸ hx)⟩

assert_standard_axioms ultraCharacter_le_piCharacter_of_trace

end TopologyByExample.Cardinals.Standard

end

end _Consolidated_026

-- Source: TopologyByExample.Cardinals.StandardStoneHyper
section _Consolidated_027

/-!
# The chosen free ultrafilter on the natural numbers

The single-ultrafilter space and its square have the same character.
For the ultrafilter topology and its compact variant this cardinal also
measures local π-bases.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

open Set Cardinal Topology

namespace TopologyByExample.Cardinals.Standard

open Filter

/-- The basis cardinality of the specific free ultrafilter on the naturals
used to construct the examples. -/
def hyperCharacter : Cardinal.{0} := ultraCharacter (hyperfilter ℕ)

theorem aleph_one_le_hyperCharacter : ℵ₁ ≤ hyperCharacter := by
  rw [aleph_one_le_iff, ← mk_nat]
  exact mk_lt_ultraCharacter _ fun A hA ↦ by
    rw [mk_nat, aleph0_le_mk_iff]
    exact Set.infinite_coe_iff.mpr fun hf ↦ hf.notMem_hyperfilter hA

theorem hyperCharacter_le_continuum : hyperCharacter ≤ 𝔠 := by
  simpa only [hyperCharacter, mk_nat, two_power_aleph0] using ultraCharacter_le (hyperfilter ℕ)

theorem aleph0_le_hyperCharacter : ℵ₀ ≤ hyperCharacter :=
  aleph0_lt_aleph_one.le.trans aleph_one_le_hyperCharacter

section Single

open SingleUltrafilter

theorem single_character : character (SingleUltrafilter (hyperfilter ℕ)) = hyperCharacter := by
  let F := hyperfilter ℕ
  have ho (A : Set ℕ) (hA : A ∈ F) : IsOpen (insert (point F) (nat F '' A)) := by
    apply isOpen_iff.mpr
    intro _
    exact mem_of_superset hA fun n hn ↦ mem_insert_of_mem _ (mem_image_of_mem _ hn)
  refine le_antisymm ?_ (ultraCharacter_le_character_of_trace F (nat F) (point F)
    (fun _ h hx ↦ isOpen_iff.mp h hx) ?_)
  · rw [character_le_iff aleph0_le_hyperCharacter]
    intro x
    rcases eq_point_or_exists_nat x with rfl | ⟨n, rfl⟩
    · exact local_base_of_trace (p := F) le_rfl (fun _ h hx ↦ isOpen_iff.mp h hx) ho
    · exact ⟨{{nat F n}}, by simpa [F] using isOpen_singleton_nat (F := F) n,
        fun U _ hx ↦ ⟨_, mem_singleton _, singleton_subset_iff.mpr hx⟩,
        (le_aleph0_iff_set_countable.mpr (countable_singleton _)).trans
          aleph0_le_hyperCharacter⟩
  intro A hA
  refine ⟨_, ho A hA, mem_insert _ _, fun n hn ↦ ?_⟩
  obtain ⟨m, hm, he⟩ := (mem_insert_iff.mp hn).resolve_left (nat_ne_point n)
  exact nat_injective he ▸ hm

theorem singleSquare_character : character (SingleUltrafilter (hyperfilter ℕ) ×
    SingleUltrafilter (hyperfilter ℕ)) = hyperCharacter := by
  have : Nonempty (SingleUltrafilter (hyperfilter ℕ)) := ⟨point _⟩
  rw [character_prod, single_character, max_self]

end Single

section Free

open UltrafilterTopology

theorem free_piCharacter :
    hyperCharacter ≤ piCharacter (UltrafilterTopology (hyperfilter ℕ)) := by
  let e := (equivNat (hyperfilter ℕ)).symm
  apply ultraCharacter_le_piCharacter_of_trace hyperfilter_le_cofinite e.injective
  · intro A hA
    apply isOpen_iff.mpr
    left
    exact mem_filter.mpr (mem_of_superset hA (subset_preimage_image _ _))
  exact fun _ ho hn _ ↦ mem_filter.mp (mem_filter_of_isOpen ho hn)

theorem free_character :
    character (UltrafilterTopology (hyperfilter ℕ)) ≤ hyperCharacter := by
  rw [character_le_iff aleph0_le_hyperCharacter]
  intro x
  let e := (equivNat (hyperfilter ℕ)).symm
  refine local_base_of_trace (p := hyperfilter ℕ) (ι := e) le_rfl
    (fun _ ho hx ↦ mem_filter.mp (mem_filter_of_isOpen ho ⟨x, hx⟩)) ?_
  intro A hA
  exact isOpen_iff.mpr (Or.inl (mem_filter.mpr (mem_of_superset hA fun _ hn ↦
    mem_insert_of_mem _ (mem_image_of_mem _ hn))))

end Free

section Compact

open CompactUltrafilterTopology

private theorem open_nat (A : Set ℕ) (hA : A ∈ hyperfilter ℕ) : IsOpen (nat '' A) := by
  refine isOpen_iff.mpr (Or.inr ⟨mem_of_superset hA (subset_preimage_image _ _), ?_⟩)
  rintro ⟨n, -, hn⟩
  exact (nat_ne_infty n hn).elim

theorem compactUltra_piCharacter : hyperCharacter ≤ piCharacter CompactUltrafilterTopology := by
  apply ultraCharacter_le_piCharacter_of_trace hyperfilter_le_cofinite nat_injective open_nat
  exact fun _ ho hn _ ↦ ((isOpen_iff.mp ho).resolve_left hn.ne_empty).1

theorem compactUltra_character : character CompactUltrafilterTopology ≤ hyperCharacter := by
  rw [character_le_iff aleph0_le_hyperCharacter]
  rintro ⟨_ | n⟩
  · refine local_base_of_cofinite aleph0_le_hyperCharacter ?_
    intro U hU hx
    have hf := ((isOpen_iff.mp hU).resolve_left ((nonempty_of_mem hx).ne_empty)).2 hx
    apply (hf.image nat).subset
    rintro ⟨_ | n⟩ hn
    · exact (hn hx).elim
    exact ⟨n, hn, rfl⟩
  refine local_base_of_trace (p := hyperfilter ℕ) (ι := nat) le_rfl
    (fun _ ho hx ↦ ((isOpen_iff.mp ho).resolve_left ((nonempty_of_mem hx).ne_empty)).1) ?_
  intro A hA
  change IsOpen (insert (nat n) _)
  rw [← image_insert_eq]
  exact open_nat _ (mem_of_superset hA (subset_insert _ _))

end Compact

assert_standard_axioms aleph_one_le_hyperCharacter
assert_standard_axioms hyperCharacter_le_continuum
assert_standard_axioms singleSquare_character
assert_standard_axioms compactUltra_piCharacter

end TopologyByExample.Cardinals.Standard

end

end _Consolidated_027

-- Source: TopologyByExample.Cardinals.StandardStoneBaire
section _Consolidated_028

/-!
# Attaching Baire space to the chosen free ultrafilter

Basic neighbourhoods on Baire space are accompanied by an ultrafilter
member. For a network, one can keep the two families separate.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

open Set Cardinal Topology

namespace TopologyByExample.Cardinals.Standard

open Filter TopologicalSpace UltrafilterBaireExtension

private theorem trace (U : Set UltrafilterBaireExtension) (ho : IsOpen U)
    (hn : U.Nonempty) : nat ⁻¹' U ∈ hyperfilter ℕ :=
  (ho.resolve_left hn.ne_empty).1

private def joinOpen (A : Set ℕ) (V : Set (ℕ → ℕ)) := nat '' A ∪ seq '' V

private theorem isOpen_joinOpen {A : Set ℕ} (ha : A ∈ hyperfilter ℕ)
    {V : Set (ℕ → ℕ)} (hv : IsOpen V) : IsOpen (joinOpen A V) := by
  refine Or.inr ⟨mem_of_superset ha fun n hn ↦ Or.inl (mem_image_of_mem nat hn), ?_⟩
  have he : UltrafilterBaireExtension.seq ⁻¹' joinOpen A V = V := by ext; simp [joinOpen]
  rwa [he]

private theorem open_nat_m028 (A : Set ℕ) (ha : A ∈ hyperfilter ℕ) : IsOpen (nat '' A) := by
  simpa [joinOpen] using isOpen_joinOpen ha (isOpen_empty (X := ℕ → ℕ))

theorem ultraBaire_size : #UltrafilterBaireExtension = 𝔠 := by
  have he : #(ℕ → ℕ) = 𝔠 := by
    rw [mk_arrow, lift_id, mk_nat, aleph0_power_aleph0]
  refine le_antisymm ?_ (he.ge.trans (mk_le_of_injective seq_injective))
  have hs : Set.univ ⊆ range nat ∪ range seq := by
    rintro (n | x) _
    exacts [Or.inl (mem_range_self n), Or.inr (mem_range_self x)]
  rw [← mk_univ]
  exact (mk_le_mk_of_subset hs).trans ((mk_union_le _ _).trans
    ((add_le_add (mk_range_le.trans (mk_nat.trans_le aleph0_le_continuum))
      (mk_range_le.trans_eq he)).trans_eq (add_eq_self aleph0_le_continuum)))

theorem ultraBaire_piCharacter : hyperCharacter ≤ piCharacter UltrafilterBaireExtension :=
  ultraCharacter_le_piCharacter_of_trace hyperfilter_le_cofinite nat_injective open_nat_m028
    (fun U ho hn _ ↦ trace U ho hn)

private theorem baire_basis :
    ∃ B : Set (Set (ℕ → ℕ)), IsTopologicalBasis B ∧ #B ≤ ℵ₀ :=
  (weight_le_iff le_rfl).mp (weight_eq_aleph0_iff.mpr inferInstance).le

theorem ultraBaire_networkWeight : networkWeight UltrafilterBaireExtension ≤ ℵ₀ := by
  obtain ⟨B, hb, hc⟩ := baire_basis
  let N := range (fun n ↦ ({nat n} : Set UltrafilterBaireExtension)) ∪ Set.image seq '' B
  refine (networkWeight_le_iff le_rfl).mpr
    ⟨N, ?_, le_aleph0_iff_set_countable.mpr ((countable_range _).union
      ((le_aleph0_iff_set_countable.mp hc).image _))⟩
  rintro (n | x) U ho hx
  · exact ⟨_, Or.inl (mem_range_self n), mem_singleton _, singleton_subset_iff.mpr hx⟩
  obtain ⟨V, hv, hm, hs⟩ := hb.exists_subset_of_mem_open
    (show x ∈ UltrafilterBaireExtension.seq ⁻¹' U from hx)
        (ho.resolve_left (nonempty_of_mem hx).ne_empty).2
  exact ⟨_, Or.inr (mem_image_of_mem _ hv), mem_image_of_mem _ hm, image_subset_iff.mpr hs⟩

theorem ultraBaire_weight : weight UltrafilterBaireExtension ≤ hyperCharacter := by
  have hk := aleph0_le_hyperCharacter
  obtain ⟨B, hb, hc⟩ := baire_basis
  obtain ⟨C, hm, hr, hd⟩ := (ultraCharacter_le_iff (hyperfilter ℕ)).mp (le_refl hyperCharacter)
  let W := fun p : (ℕ × C) × (insert (∅ : Set (ℕ → ℕ)) B : Set (Set (ℕ → ℕ))) ↦
    joinOpen (insert p.1.1 p.1.2.val) p.2.val
  refine (weight_le_iff hk).mpr ⟨range W, isTopologicalBasis_of_isOpen_of_nhds ?_ ?_,
    mk_range_le.trans ?_⟩
  · rintro _ ⟨⟨⟨n, b⟩, ⟨V, hV⟩⟩, rfl⟩
    apply isOpen_joinOpen (mem_of_superset (hm _ b.property) (subset_insert n _))
    exact hV.elim (fun h ↦ h.symm ▸ isOpen_empty) (fun h ↦ hb.isOpen h)
  · intro x U hx ho
    have hu := trace U ho ⟨x, hx⟩
    obtain ⟨A, ha, hs⟩ := hr _ hu
    cases x with
    | nat n =>
      refine ⟨_, mem_range_self ((n, (⟨A, ha⟩ : C)), ⟨∅, mem_insert _ _⟩),
        Or.inl (mem_image_of_mem _ (mem_insert _ _)), ?_⟩
      exact union_subset (image_subset_iff.mpr (insert_subset hx hs)) (by simp)
    | seq y =>
      obtain ⟨V, hV, hy, hv⟩ := hb.exists_subset_of_mem_open
        (show y ∈ UltrafilterBaireExtension.seq ⁻¹' U from hx)
        (ho.resolve_left (nonempty_of_mem hx).ne_empty).2
      obtain ⟨n, hn⟩ := Ultrafilter.nonempty_of_mem hu
      refine ⟨_, mem_range_self ((n, (⟨A, ha⟩ : C)), ⟨V, mem_insert_of_mem _ hV⟩),
        Or.inr (mem_image_of_mem _ hy), ?_⟩
      exact union_subset (image_subset_iff.mpr (insert_subset hn hs)) (image_subset_iff.mpr hv)
  simp only [mk_prod, lift_id]
  have he := le_aleph0_iff_set_countable.mpr
    ((le_aleph0_iff_set_countable.mp hc).insert (∅ : Set (ℕ → ℕ)))
  exact (mul_le_mul' ((mul_le_mul' (mk_nat.trans_le hk) hd).trans_eq (mul_eq_self hk))
    (he.trans hk)).trans_eq (mul_eq_self hk)

theorem ultraBaire_pseudocharacter : pseudocharacter UltrafilterBaireExtension ≤ ℵ₀ := by
  rw [pseudocharacter_le_iff le_rfl]
  intro x
  let T (i : ℕ) := ({i}ᶜ : Set ℕ)
  have ht (i : ℕ) : T i ∈ hyperfilter ℕ :=
    hyperfilter_le_cofinite (finite_singleton i).compl_mem_cofinite
  cases x with
  | nat n =>
    let V := fun i ↦ nat '' insert n (T i)
    refine ⟨range V, ?_, ?_, mk_range_le.trans_eq mk_nat⟩
    · rintro _ ⟨i, rfl⟩
      exact open_nat_m028 _ (mem_of_superset (ht i) (subset_insert _ _))
    rw [sInter_range]
    refine Subset.antisymm ?_ (singleton_subset_iff.mpr
      (mem_iInter.mpr fun i ↦ mem_image_of_mem _ (mem_insert _ _)))
    rintro (m | f) h
    · simpa [V, T] using mem_iInter.mp h m
    simpa [V] using mem_iInter.mp h 0
  | seq f =>
    let V := fun i ↦ joinOpen (T i) {g | g i = f i}
    refine ⟨range V, ?_, ?_, mk_range_le.trans_eq mk_nat⟩
    · rintro _ ⟨i, rfl⟩
      exact isOpen_joinOpen (ht i)
        ((isOpen_discrete ({f i} : Set ℕ)).preimage (continuous_apply (A := fun _ : ℕ ↦ ℕ) i))
    rw [sInter_range]
    refine Subset.antisymm ?_ (singleton_subset_iff.mpr
      (mem_iInter.mpr fun i ↦ Or.inr (mem_image_of_mem _ rfl)))
    rintro (m | g) h
    · simpa [V, T, joinOpen] using mem_iInter.mp h m
    exact congrArg UltrafilterBaireExtension.seq
      (funext fun i ↦ by simpa [V, joinOpen] using mem_iInter.mp h i)

assert_standard_axioms ultraBaire_weight
assert_standard_axioms ultraBaire_networkWeight
assert_standard_axioms ultraBaire_pseudocharacter

end TopologyByExample.Cardinals.Standard

end

end _Consolidated_028

-- Source: TopologyByExample.Cardinals.StandardStoneCofinite
section _Consolidated_029

/-!
# A cofinite core and an isolated ultrafilter copy

The isolated copy is dense. At each core point its traces alone determine
the size of the local base, since the core has countable character.
This persists after adjoining a cofinite point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

open Set Cardinal Topology

namespace TopologyByExample.Cardinals.Standard

open Filter UltrafilterCofinite

/-- Singletons from the indicated sequence form a countable π-base. -/
theorem piWeight_le_of_sequence {X : Type} [TopologicalSpace X] (ι : ℕ → X)
    (ho : ∀ n, IsOpen ({ι n} : Set X))
    (hd : ∀ U : Set X, IsOpen U → U.Nonempty → ∃ n, ι n ∈ U) :
    piWeight X ≤ ℵ₀ := by
  refine (piWeight_le_iff le_rfl).mpr
    ⟨range (fun n ↦ ({ι n} : Set X)), ⟨?_, ?_⟩, mk_range_le.trans_eq mk_nat⟩
  · rintro _ ⟨n, rfl⟩
    exact ⟨ho n, singleton_nonempty _⟩
  intro U hu hn
  obtain ⟨n, hm⟩ := hd _ hu hn
  exact ⟨_, mem_range_self n, singleton_subset_iff.mpr hm⟩

private def basic (S A : Set ℕ) := core '' S ∪ isolated '' A

private theorem basic_core (S A : Set ℕ) : core ⁻¹' basic S A = S := by
  ext n
  simp [basic]

private theorem basic_isolated (S A : Set ℕ) : isolated ⁻¹' basic S A = A := by
  ext n
  simp [basic]

private theorem basic_open {S A : Set ℕ} (hs : S ∈ cofinite) (ha : A ∈ hyperfilter ℕ) :
    IsOpen (basic S A) := by
  intro n _
  rw [basic_core, basic_isolated]
  exact ⟨hs, ha⟩

private theorem isolated_open (n : ℕ) : IsOpen ({isolated n} : Set UltrafilterCofinite) :=
  fun _ h ↦ by simp at h

private theorem isolated_mem (U : Set UltrafilterCofinite) (ho : IsOpen U)
    (hn : U.Nonempty) : ∃ n, isolated n ∈ U := by
  obtain ⟨n | n, hm⟩ := hn
  · exact Ultrafilter.nonempty_of_mem (ho n hm).2
  exact ⟨n, hm⟩

theorem ultraCofinite_piWeight : piWeight UltrafilterCofinite ≤ ℵ₀ :=
  piWeight_le_of_sequence isolated isolated_open isolated_mem

theorem ultraCofinite_character : character UltrafilterCofinite = hyperCharacter := by
  refine le_antisymm ?_ (ultraCharacter_le_character_of_trace (hyperfilter ℕ) isolated (core 0)
    (fun _ ho hx ↦ (ho 0 hx).2) ?_)
  · rw [character_le_iff aleph0_le_hyperCharacter]
    rintro (n | n)
    · obtain ⟨B, hb, hs, hc⟩ := (ultraCharacter_le_iff (hyperfilter ℕ)).mp
        (le_refl hyperCharacter)
      let S := fun F : Finset ℕ ↦ insert n (↑F : Set ℕ)ᶜ
      let V := fun p : Finset ℕ × B ↦ basic (S p.1) p.2.val
      refine ⟨range V, ?_, ?_, mk_range_le.trans ?_⟩
      · rintro _ ⟨⟨F, b⟩, rfl⟩
        exact ⟨basic_open (mem_of_superset F.finite_toSet.compl_mem_cofinite
          (subset_insert _ _)) (hb _ b.property), Or.inl (mem_image_of_mem _ (mem_insert _ _))⟩
      · intro U ho hx
        obtain ⟨hu, hv⟩ := ho n hx
        obtain ⟨b, hB, hsub⟩ := hs _ hv
        let F := (mem_cofinite.mp hu).toFinset
        refine ⟨_, mem_range_self (F, (⟨b, hB⟩ : B)),
          union_subset (image_subset_iff.mpr (insert_subset hx ?_))
            (image_subset_iff.mpr hsub)⟩
        simp [F]
      rw [mk_prod, lift_id, lift_id]
      exact (mul_le_mul' (mk_le_aleph0.trans aleph0_le_hyperCharacter) hc).trans_eq
        (mul_eq_self aleph0_le_hyperCharacter)
    exact ⟨{{isolated n}}, by simpa using isolated_open n,
      fun _ _ h ↦ ⟨_, mem_singleton _, singleton_subset_iff.mpr h⟩,
      (le_aleph0_iff_set_countable.mpr (countable_singleton _)).trans
        aleph0_le_hyperCharacter⟩
  intro A hA
  exact ⟨_, basic_open univ_mem hA, Or.inl (mem_image_of_mem _ (mem_univ _)),
    (basic_isolated _ _).subset⟩

open CofinitePoint

theorem extraUltraCofinite_character :
    character (CofinitePoint UltrafilterCofinite) = hyperCharacter := by
  have he := (CofinitePoint.openEmbedding (X := UltrafilterCofinite))
  have : T1Space (CofinitePoint UltrafilterCofinite) := t1Space_iff.mpr inferInstance
  refine le_antisymm ?_ (ultraCofinite_character.ge.trans
    ((character_homeomorph he.isEmbedding.toHomeomorph).trans_le (character_subtype_le _)))
  rw [character_le_iff aleph0_le_hyperCharacter]
  rintro (_ | x)
  · exact local_base_of_cofinite aleph0_le_hyperCharacter fun _ ho hx ↦ ho.2 hx
  obtain ⟨B, hb, hs, hc⟩ := (character_le_iff aleph0_le_hyperCharacter).mp
    ultraCofinite_character.le x
  refine ⟨Set.image base '' B, ?_, ?_, mk_image_le.trans hc⟩
  · rintro _ ⟨V, hv, rfl⟩
    exact ⟨he.isOpenMap _ (hb _ hv).1, mem_image_of_mem _ (hb _ hv).2⟩
  intro U ho hx
  obtain ⟨V, hv, hsub⟩ := hs _ ho.1 hx
  exact ⟨_, mem_image_of_mem _ hv, image_subset_iff.mpr hsub⟩

theorem extraUltraCofinite_piWeight : piWeight (CofinitePoint UltrafilterCofinite) ≤ ℵ₀ := by
  have he := (CofinitePoint.openEmbedding (X := UltrafilterCofinite))
  apply piWeight_le_of_sequence (base ∘ isolated)
  · intro n
    simpa using he.isOpenMap _ (isolated_open n)
  intro U ho hn
  obtain ⟨_ | x, hx⟩ := hn
  · by_contra! h
    have hi : Function.Injective (base ∘ isolated) := by
      intro i j hij
      simpa using hij
    exact infinite_range_of_injective hi ((ho.2 hx).subset (by
      rintro _ ⟨i, rfl⟩
      exact h i))
  exact isolated_mem _ ho.1 ⟨x, hx⟩

assert_standard_axioms extraUltraCofinite_character
assert_standard_axioms extraUltraCofinite_piWeight

end TopologyByExample.Cardinals.Standard

end

end _Consolidated_029

-- Source: TopologyByExample.Cardinals.StandardStoneDiscrete
section _Consolidated_030

/-!
# Discrete extensions of an ultrafilter topology

The new points are closed discrete. At each point closure is tested
by a countable open neighbourhood, and tails in the ultrafilter copy
suffice to isolate that point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

open Set Cardinal Topology

namespace TopologyByExample.Cardinals.Standard

open Filter

/-- A countable neighbourhood of a point suffices for testing closure there. -/
theorem tightness_le_of_countable_neighbourhoods {X : Type} [TopologicalSpace X]
    (h : ∀ x : X, ∃ U : Set X, IsOpen U ∧ x ∈ U ∧ U.Countable) :
    tightness X ≤ ℵ₀ := by
  rw [tightness_le_iff le_rfl]
  intro A x hx
  obtain ⟨V, ho, hxV, hc⟩ := h x
  refine ⟨V ∩ A, inter_subset_right, le_aleph0_iff_set_countable.mpr
    (hc.mono inter_subset_left), mem_closure_iff.mpr ?_⟩
  intro U hU hxU
  obtain ⟨y, ⟨hyU, hyV⟩, hy⟩ := mem_closure_iff.mp hx _ (hU.inter ho) ⟨hxU, hxV⟩
  exact ⟨y, hyU, hyV, hy⟩

/-- A countable neighbourhood at each point gives countable pseudocharacter
in a T₁ space. -/
theorem pseudocharacter_le_of_countable_neighbourhoods {X : Type} [TopologicalSpace X]
    [T1Space X] (h : ∀ x : X, ∃ U : Set X, IsOpen U ∧ x ∈ U ∧ U.Countable) :
    pseudocharacter X ≤ ℵ₀ := by
  rw [pseudocharacter_le_iff le_rfl]
  intro x
  obtain ⟨V, ho, hx, hc⟩ := h x
  let W := fun y : X ↦ ({y}ᶜ : Set X)
  refine ⟨insert V (W '' (V \ {x})), ?_, ?_, le_aleph0_iff_set_countable.mpr
    (((hc.mono sdiff_subset).image W).insert _)⟩
  · rintro _ (rfl | ⟨y, -, rfl⟩)
    · exact ho
    exact isClosed_singleton.isOpen_compl
  refine Subset.antisymm (fun y hy ↦ ?_) (singleton_subset_iff.mpr (mem_sInter.mpr ?_))
  · by_contra hn
    have h : y ∈ V \ {x} := ⟨mem_sInter.mp hy _ (mem_insert _ _), hn⟩
    exact mem_sInter.mp hy (W y) (mem_insert_of_mem _ (mem_image_of_mem _ h)) rfl
  rintro _ (rfl | ⟨y, hy, rfl⟩)
  · exact hx
  exact fun he ↦ hy.2 (mem_singleton_iff.mp he).symm

open UltrafilterDiscreteExtension

private theorem hi : Function.Injective nat := fun _ _ h ↦ nat.inj h

private theorem ho (x : UltrafilterDiscreteExtension) (A : Set ℕ) (hA : A ∈ hyperfilter ℕ) :
    IsOpen (insert x (nat '' A)) :=
  Or.inr (mem_of_superset hA fun _ hn ↦ mem_insert_of_mem _ (mem_image_of_mem _ hn))

private theorem neighbourhoods (x : UltrafilterDiscreteExtension) :
    ∃ U : Set UltrafilterDiscreteExtension, IsOpen U ∧ x ∈ U ∧ U.Countable :=
  ⟨_, ho x Set.univ univ_mem, mem_insert _ _, ((countable_univ.image nat).insert x)⟩

theorem ultraDiscrete_size : #UltrafilterDiscreteExtension = ℵ₁ := by
  have hi : Function.Injective UltrafilterDiscreteExtension.ord :=
    fun _ _ h ↦ UltrafilterDiscreteExtension.ord.inj h
  refine le_antisymm ?_ (mk_omegaOne.ge.trans (mk_le_of_injective hi))
  have hu : Set.univ ⊆ range nat ∪ range UltrafilterDiscreteExtension.ord := by
    rintro (n | a) _
    exacts [Or.inl (mem_range_self n), Or.inr (mem_range_self a)]
  rw [← mk_univ]
  exact (mk_le_mk_of_subset hu).trans ((mk_union_le _ _).trans
    ((add_le_add (mk_range_le.trans (mk_nat.trans_le aleph0_lt_aleph_one.le))
      (mk_range_le.trans_eq mk_omegaOne)).trans_eq (add_eq_self aleph0_lt_aleph_one.le)))

theorem ultraDiscrete_extent : ℵ₁ ≤ extent UltrafilterDiscreteExtension := by
  let g := UltrafilterDiscreteExtension.ord
  have hg : Function.Injective g := fun _ _ h ↦ UltrafilterDiscreteExtension.ord.inj h
  rw [← mk_omegaOne, ← mk_range_eq _ hg]
  apply mk_le_extent
  · apply isOpen_compl_iff.mp
    exact Or.inr (mem_of_superset univ_mem fun n _ ↦ by simp [g])
  refine isDiscrete_iff_forall_mem_exists_isOpen.mpr fun x hx ↦
    ⟨_, ho x Set.univ univ_mem, Subset.antisymm ?_
      (singleton_subset_iff.mpr ⟨mem_insert _ _, hx⟩)⟩
  rintro _ ⟨h, a, rfl⟩
  exact h.resolve_right (by simp [g])

theorem ultraDiscrete_piCharacter : hyperCharacter ≤ piCharacter UltrafilterDiscreteExtension := by
  apply ultraCharacter_le_piCharacter_of_trace hyperfilter_le_cofinite hi
  · exact fun _ ha ↦ Or.inr (mem_of_superset ha (subset_preimage_image _ _))
  exact fun _ ho hn _ ↦ (isOpen_iff.mp ho).resolve_left hn.ne_empty

theorem ultraDiscrete_character : character UltrafilterDiscreteExtension ≤ hyperCharacter := by
  rw [character_le_iff aleph0_le_hyperCharacter]
  exact fun x ↦ local_base_of_trace (p := hyperfilter ℕ) le_rfl
    (fun _ h hx ↦ (isOpen_iff.mp h).resolve_left (nonempty_of_mem hx).ne_empty) (ho x)

theorem ultraDiscrete_weight : weight UltrafilterDiscreteExtension ≤ 𝔠 :=
  (weight_le_max_card_character _).trans (max_le
    ((card_le_iff aleph0_le_continuum).mpr (ultraDiscrete_size.trans_le aleph_one_le_continuum))
    (ultraDiscrete_character.trans hyperCharacter_le_continuum))

theorem ultraDiscrete_pseudocharacter : pseudocharacter UltrafilterDiscreteExtension ≤ ℵ₀ :=
  pseudocharacter_le_of_countable_neighbourhoods neighbourhoods

theorem ultraDiscrete_tightness : tightness UltrafilterDiscreteExtension ≤ ℵ₀ :=
  tightness_le_of_countable_neighbourhoods neighbourhoods

assert_standard_axioms ultraDiscrete_piCharacter
assert_standard_axioms ultraDiscrete_extent

end TopologyByExample.Cardinals.Standard

end

end _Consolidated_030

-- Source: TopologyByExample.Cardinals.StandardStoneHalf
section _Consolidated_031

/-!
# A half compact extension of a free ultrafilter

At infinity a neighbourhood must contain almost all of a prescribed
set in addition to a filter member. Finite omissions cost only a
countable factor in the local base.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

open Set Cardinal Topology

namespace TopologyByExample.Cardinals.Standard

open Filter UltrafilterHalfCompactExtension

private theorem open_nat_m031 (S : Set ℕ) (hs : S ∈ hyperfilter ℕ) : IsOpen (nat '' S) :=
  Or.inr ⟨mem_of_superset hs (subset_preimage_image _ _), by simp⟩

theorem ultraHalf_piCharacter : hyperCharacter ≤ piCharacter UltrafilterHalfCompactExtension :=
  ultraCharacter_le_piCharacter_of_trace hyperfilter_le_cofinite nat_injective open_nat_m031
    (fun _ ho hn _ ↦ (ho.resolve_left hn.ne_empty).1)

theorem ultraHalf_character : character UltrafilterHalfCompactExtension ≤ hyperCharacter := by
  have hk := aleph0_le_hyperCharacter
  rw [character_le_iff hk]
  rintro (n | _)
  · refine local_base_of_trace (p := hyperfilter ℕ) (ι := nat) le_rfl
      (fun _ h hx ↦ (h.resolve_left (nonempty_of_mem hx).ne_empty).1) ?_
    intro S hs
    rw [← image_insert_eq]
    exact open_nat_m031 _ (mem_of_superset hs (subset_insert _ _))
  obtain ⟨C, hm, hr, hc⟩ := (ultraCharacter_le_iff (hyperfilter ℕ)).mp (le_refl hyperCharacter)
  let V := fun p : C × Finset ℕ ↦ insert infty (nat '' (p.1.val ∪ (A \ ↑p.2)))
  refine ⟨range V, ?_, ?_, mk_range_le.trans ?_⟩
  · rintro _ ⟨p, rfl⟩
    refine ⟨Or.inr ⟨mem_of_superset (hm _ p.1.property) (fun _ hn ↦ mem_insert_of_mem _
      (mem_image_of_mem _ (Or.inl hn))), fun _ ↦ p.2.finite_toSet.subset ?_⟩, mem_insert _ _⟩
    rintro i ⟨ha, hn⟩
    exact by_contra fun h ↦ hn (mem_insert_of_mem _ (mem_image_of_mem _ (Or.inr ⟨ha, h⟩)))
  · intro U ho hx
    obtain ⟨hu, hf⟩ := ho.resolve_left (nonempty_of_mem hx).ne_empty
    obtain ⟨S, hS, hs⟩ := hr _ hu
    refine ⟨_, mem_range_self ((⟨S, hS⟩ : C), (hf hx).toFinset),
      insert_subset hx (image_subset_iff.mpr (union_subset hs ?_))⟩
    rintro i ⟨ha, hn⟩
    exact by_contra fun h ↦ hn ((hf hx).mem_toFinset.mpr ⟨ha, h⟩)
  rw [mk_prod, lift_id, lift_id]
  exact (mul_le_mul' hc (mk_le_aleph0.trans hk)).trans_eq (mul_eq_self hk)

assert_standard_axioms ultraHalf_piCharacter
assert_standard_axioms ultraHalf_character

end TopologyByExample.Cardinals.Standard

end

end _Consolidated_031
