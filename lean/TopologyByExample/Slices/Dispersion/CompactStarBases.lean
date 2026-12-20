/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.Dispersion.CompactStar
public import TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.AlphaProperties
import TopologyByExample.Theorems.CompactHausdorffCore
import TopologyByExample.Theorems.PolishSpacesOperators
import TopologyByExample.Theorems.PiBases

/-!
# Convergence, dimension and bases on compact stars

Each countable subset lies in a compact metrizable substar. This gives α₁,
including on the cylinder. The open punctured arms give both lower bounds
on bases and a decomposition into zero-dimensional subspaces.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

open Set Topology Function TopologicalSpace Filter Cardinal
open scoped unitInterval

namespace TopologyByExample.PilotCompactStar

open PolishSpaces

variable {J : Type}

/-- The punctured arm is open. -/
theorem open_arm (i : J) : IsOpen {x : Space J | proj i x ≠ 0} :=
  isOpen_compl_singleton.preimage (proj i).continuous

private abbrev Punctured := ↥({0}ᶜ : Set I)

private theorem open_interval (i : J) :
    IsOpenEmbedding (arm i ∘ (Subtype.val : Punctured → I)) where
  toIsEmbedding := (embedding_arm i).comp IsEmbedding.subtypeVal
  isOpen_range := by
    have he : range (arm i ∘ (Subtype.val : Punctured → I)) = {x | proj i x ≠ 0} := by
      ext x
      constructor
      · rintro ⟨u, rfl⟩
        change proj i (arm i u.val) ≠ 0
        rw [proj_arm]
        exact u.property
      intro h
      exact ⟨⟨_, h⟩, arm_proj h⟩
    rw [he]
    exact open_arm _

private theorem open_param [TopologicalSpace J] [DiscreteTopology J] :
    IsOpenEmbedding (fun p : J × Punctured ↦ arm p.1 p.2.val) := by
  refine IsOpenEmbedding.of_continuous_injective_isOpenMap
    (continuous_prod_of_discrete_left.mpr fun i ↦ (open_interval i).continuous) ?_
    (isOpenMap_prod_of_discrete_left.mpr fun i ↦ (open_interval i).isOpenMap)
  rintro ⟨i, u⟩ ⟨j, v⟩ h
  change arm i u.val = arm j v.val at h
  have he : i = j := by
    by_contra hn
    have hp := congrArg (proj i) h
    rw [proj_arm, proj_other hn] at hp
    exact u.property hp
  subst j
  exact Prod.ext rfl (Subtype.ext ((embedding_arm _).injective h))

/-- The disjoint union of the punctured arms has countable dimension.
The origin requires just one more piece. -/
theorem countableDimensionalSpace : CountableDimensionalSpace (Space J) := by
  let : TopologicalSpace J := ⊥
  have : DiscreteTopology J := ⟨rfl⟩
  have : CountableDimensionalSpace J := zeroDimensional_countableDimensional
  have := unitInterval_embeddableInRealLine
  have := embeddableInRealLine_countableDimensional (X := I)
  have : CountableDimensionalSpace Punctured :=
    countableDimensionalSpace_of_isEmbedding IsEmbedding.subtypeVal
  obtain ⟨Z, hz, hd⟩ := (prod_countableDimensional (X := J) (Y := Punctured)).out
  let f (p : J × Punctured) := arm p.1 p.2.val
  let A : ℕ → Set (Space J)
    | 0 => {origin}
    | n + 1 => f '' Z n
  refine ⟨A, eq_univ_of_forall fun x ↦ mem_iUnion.mpr ?_, fun n ↦ ?_⟩
  · by_cases h : ∀ i, proj i x = 0
    · exact ⟨0, Subtype.ext (funext h)⟩
    obtain ⟨i, hi⟩ := not_forall.mp h
    let p : J × Punctured := (i, ⟨proj i x, hi⟩)
    obtain ⟨n, hn⟩ := mem_iUnion.mp (hz.symm.subset (mem_univ p))
    exact ⟨n + 1, p, hn, arm_proj hi⟩
  cases n with
  | zero => exact inferInstanceAs (ZeroDimensionalSpace ({origin} : Set (Space J)))
  | succ n =>
    exact (Homeomorph.zeroDimensionalSpace_iff
      ((open_param (J := J)).isEmbedding.homeomorphImage (Z n))).mp (hd n)

/-- The same cover can be multiplied by a countable zero-dimensional cover
of the interval. -/
theorem countableDimensionalSpace_cylinder : CountableDimensionalSpace (Cylinder J) := by
  have := countableDimensionalSpace (J := J)
  have := unitInterval_embeddableInRealLine
  have := embeddableInRealLine_countableDimensional (X := I)
  exact prod_countableDimensional

private theorem small [Nonempty J] : Alpha.Small (Space J) := by
  intro x A ha
  choose i t ht using cover (J := J)
  let K := i '' insert x A
  have : Countable K := ((ha.insert x).image i).to_subtype
  let B := {y : Space J | ∀ j, j ∉ K → proj j y = 0}
  have hsub : insert x A ⊆ B := by
    intro y hy j hj
    have hn : j ≠ i y := fun he ↦ hj (he.symm ▸ mem_image_of_mem i hy)
    rw [ht y, proj_other hn]
  have hc : IsClosed B := by
    simp only [B, ofPred_forall]
    exact isClosed_iInter fun j ↦ isClosed_iInter fun _ ↦
      isClosed_eq (proj j).continuous continuous_const
  have := isCompact_iff_compactSpace.mp hc.isCompact
  let g (y : B) (j : K) := proj j.val y.val
  have hg : Continuous g := continuous_pi fun j ↦ (proj j.val).continuous.comp continuous_subtypeVal
  have hi : Injective g := by
    intro u v he
    apply Subtype.ext
    apply Subtype.ext
    funext j
    by_cases hj : j ∈ K
    · exact congrFun he ⟨j, hj⟩
    exact (u.property j hj).trans (v.property j hj).symm
  have := (hg.isClosedEmbedding hi).isEmbedding.isInducing.firstCountableTopology
  have he : 𝓝[A] x = 𝓝[B] x ⊓ 𝓟 A := by
    rw [← nhdsWithin_inter', inter_eq_self_of_subset_right (subset_insert x A |>.trans hsub)]
  rw [he, nhdsWithin_eq_map_subtypeVal (hsub (mem_insert _ _))]
  infer_instance

/-- All countably many input sequences lie in a metrizable substar. -/
theorem alphaOne [Nonempty J] : Alpha.Space .one (Space J) :=
  Alpha.of_countably_generated small

/-- The same argument works with an extra interval coordinate. -/
theorem alphaOne_cylinder [Nonempty J] : Alpha.Space .one (Cylinder J) :=
  Alpha.of_countably_generated (Alpha.small_prod small (fun _ _ _ ↦ inferInstance))

/-- The open arms force the weight to exceed the continuum. -/
theorem not_weight : ¬ WeightAtMostContinuum (Space (Set ℝ)) := by
  rintro ⟨B, hb, hc⟩
  have h (i : Set ℝ) : proj i (arm i 1) ≠ 0 := by rw [proj_arm]; exact one_ne_zero
  choose U hu hm hs using fun i ↦ hb.isOpen_iff.mp (open_arm i) (arm i 1) (h i)
  let f (i : Set ℝ) : B := ⟨U i, hu i⟩
  have hi : Injective f := by
    intro i j he
    have e : U i = U j := congrArg Subtype.val he
    exact (arm i 1).property _ _ (h i) (hs j (e ▸ hm i))
  have he := (mk_le_of_injective hi).trans hc
  rw [mk_set, mk_real] at he
  exact (cantor 𝔠).not_ge he

/-- The smaller cylinder has cardinality at most continuum and is compact Hausdorff. -/
theorem weightAtMostContinuum_cylinder : WeightAtMostContinuum (Cylinder ℝ) := by
  apply CompactHausdorff.compact_t2_cardinalityAtMostContinuum_weight
  let f (p : ℝ × I × I) : Cylinder ℝ := (arm p.1 p.2.1, p.2.2)
  have hf : Surjective f := by
    rintro ⟨x, t⟩
    obtain ⟨i, u, rfl⟩ := cover x
    exact ⟨(i, u, t), rfl⟩
  apply (mk_le_of_surjective hf).trans
  have hi : #I ≤ 𝔠 := mk_real ▸ mk_le_of_injective (Subtype.val_injective (p := (· ∈ I)))
  simp only [mk_prod, lift_id, mk_real]
  exact (mul_le_mul' le_rfl (mul_le_mul' hi hi)).trans (by
    rw [Cardinal.mul_eq_self aleph0_le_continuum, Cardinal.mul_eq_self aleph0_le_continuum])

/-- The uncountably many disjoint open arm strips preclude a countable π-base. -/
theorem not_countablePiWeight : ¬ CountablePiWeight (Cylinder ℝ) := by
  rintro ⟨B, ⟨ho, hr⟩, hc⟩
  have h (i : ℝ) : proj i (arm i 1) ≠ 0 := by rw [proj_arm]; exact one_ne_zero
  choose U hu hs using fun i : ℝ ↦ hr _ ((open_arm i).preimage continuous_fst)
    ⟨(arm i 1, 0), h i⟩
  let f (i : ℝ) : B := ⟨U i, hu i⟩
  have hi : Injective f := by
    intro i j he
    have e : U i = U j := congrArg Subtype.val he
    obtain ⟨p, hp⟩ := (ho _ (hu i)).2
    exact p.1.property i j (hs i hp) (hs j (e ▸ hp))
  have he := (mk_le_of_injective hi).trans (le_aleph0_iff_set_countable.mpr hc)
  rw [mk_real] at he
  exact aleph0_lt_continuum.not_ge he

end TopologyByExample.PilotCompactStar
