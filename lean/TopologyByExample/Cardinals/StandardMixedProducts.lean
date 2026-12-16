/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.StandardCubeValues
public import TopologyByExample.Cardinals.StandardLimits
import TopologyByExample.Crosswalk.AssertDecl
public import TopologyByExample.Spaces.ContinuumCubeProducts
public import TopologyByExample.Spaces.DeletedFortCube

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
