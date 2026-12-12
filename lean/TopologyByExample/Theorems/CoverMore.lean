/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module
public import TopologyByExample.Spaces.SolomonScattered
public import TopologyByExample.Spaces.CocountableReals
public import TopologyByExample.Spaces.SimpleProducts
public import TopologyByExample.Spaces.LongRay
public import TopologyByExample.Spaces.NaturalsSupercontinuumPower
public import TopologyByExample.Spaces.MichaelLine
public import TopologyByExample.Spaces.BaireMetricC
public import TopologyByExample.Theorems.ParticularPointTopologies
public import TopologyByExample.Theorems.LinesWithOrigins
public import TopologyByExample.Theorems.EngelkingIntegration
import all TopologyByExample.Spaces.SolomonFamilies
import Mathlib.Topology.MetricSpace.Perfect
import Mathlib.Topology.Instances.Irrational

/-!
# Subspaces and cardinal estimates

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter TopologicalSpace Cardinal Topology Function

namespace TopologyByExample.CoverMore

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]


/-- Every subset admits the same countable subcover argument. -/
theorem cocountable (A : Type*) : HereditarilyLindelofSpace (CocountableTopology A) := by
  refine ⟨fun s _ ↦ isLindelof_of_countable_subcover fun U ho hc ↦ ?_⟩
  rcases s.eq_empty_or_nonempty with rfl | ⟨x, hx⟩
  · exact ⟨∅, countable_empty, empty_subset _⟩
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hc hx)
  have h := CocountableTopology.isOpen_iff.mp (ho i) ⟨x, hi⟩
  obtain ⟨t, ht, ht'⟩ := (h.mono (sdiff_subset_compl s (U i))).isLindelof.elim_countable_subcover
    U ho (sdiff_subset.trans hc)
  refine ⟨insert i t, ht.insert _, fun y hy ↦ ?_⟩
  by_cases hi' : y ∈ U i
  · exact mem_biUnion (mem_insert _ _) hi'
  obtain ⟨j, hj, hj'⟩ := mem_iUnion₂.mp (ht' ⟨hy, hi'⟩)
  exact mem_biUnion (mem_insert_of_mem _ hj) hj'

/-- A finite union of copies of the cocountable space. -/
theorem doubled :
    HereditarilyLindelofSpace (CocountableTopology ℝ × WithTopology Bool ⊤) := by
  have := cocountable ℝ
  refine ⟨fun s _ ↦ ?_⟩
  let f (b : WithTopology Bool ⊤) (x : CocountableTopology ℝ) := (x,b)
  have h (b) : IsLindelof (f b '' (f b ⁻¹' s)) :=
    (HereditarilyLindelofSpace.isLindelof _).image (continuous_id.prodMk continuous_const)
  let b := WithTopology.toTopology (⊤ : TopologicalSpace Bool)
  have he : s = f (b true) '' (f (b true) ⁻¹' s) ∪ f (b false) '' (f (b false) ⁻¹' s) := by
    refine subset_antisymm ?_ (union_subset (image_preimage_subset ..) (image_preimage_subset ..))
    rintro ⟨x,⟨_|_⟩⟩ hx
    · exact .inr ⟨x,hx,rfl⟩
    exact .inl ⟨x,hx,rfl⟩
  rw [he]
  exact (h _).union (h _)

/-- All products of copies of the discrete naturals are realcompact. -/
theorem naturals (A : Type*) : RealcompactSpace (A → ℕ) := by
  have : RealcompactSpace ℕ := realcompactSpace_of_lindelofSpace
  infer_instance

open OpenLongRay in
/-- The closed final segment would be compact. -/
theorem openRay : ¬RealcompactSpace OpenLongRay := by
  intro h
  have : CountablyCompactSpace (Ici (r 0)) :=
    isCountablyCompact_iff_countablyCompactSpace.mp (isCountablyCompact_Ici _)
  have : PseudocompactSpace (Ici (r 0)) := PseudocompactSpace.of_countablyCompactSpace
  have : RealcompactSpace (Ici (r 0)) := IsClosed.realcompactSpace isClosed_Ici
  exact not_compactSpace_of_noMaxOrder (X := Ici (r 0)) RealcompactSpace.compactSpace

private theorem large {A B : Type} [TopologicalSpace A] [TopologicalSpace B]
    {f : A → B} (hf : IsClosedEmbedding f) [DiscreteTopology A] (ha : #A = 𝔠) :
    ∃ s : Set B, IsClosed s ∧ IsDiscrete s ∧ 𝔠 ≤ #s := by
  refine ⟨f '' univ, hf.isClosedMap _ isClosed_univ,
    (show IsDiscrete (univ : Set A) from ⟨inferInstance⟩).image hf.isInducing, ?_⟩
  rw [mk_image_eq hf.injective, mk_univ, ha]

private theorem cardDisc : #(WithDiscreteTopology ℝ) = 𝔠 :=
  (Cardinal.mk_congr (WithTopology.equiv _ _)).trans mk_real

/-- The ordinary points form a closed discrete subspace. -/
theorem particular :
    ∃ s : Set (ClosedExtension (WithDiscreteTopology ℝ)), IsClosed s ∧ IsDiscrete s ∧ 𝔠 ≤ #s :=
  large ClosedExtension.isClosedEmbedding_some cardDisc

open WithOrigins in
/-- The origins alone suffice. -/
theorem origins :
    ∃ s : Set (LineWithOrigins (Set ℝ)), IsClosed s ∧ IsDiscrete s ∧ 𝔠 ≤ #s := by
  obtain ⟨hc,hd⟩ := LineWithOrigins.isClosed_range_origin_and_not_accPt (I := Set ℝ)
  refine ⟨range origin, hc, (isClosed_and_isDiscrete_iff_forall_not_accPt.mpr hd).2, ?_⟩
  rw [mk_range_eq _ origin_injective, mk_set, mk_real]
  exact (cantor _).le

/-- The closed slice at zero. -/
theorem rationals :
    ∃ s : Set (ℚ × WithDiscreteTopology ℝ), IsClosed s ∧ IsDiscrete s ∧ 𝔠 ≤ #s := by
  apply large (f := fun t : WithDiscreteTopology ℝ ↦ ((0 : ℚ),t)) _ cardDisc
  refine ⟨IsEmbedding.of_comp (continuous_const.prodMk continuous_id) continuous_snd
    IsEmbedding.id, ?_⟩
  convert isClosed_eq (continuous_fst (Y := WithDiscreteTopology ℝ))
    (continuous_const (y := (0 : ℚ))) using 1
  ext x
  simp [Prod.ext_iff, eq_comm]

/-- The constant sequences form a closed copy of the alphabet. -/
theorem baire :
    ∃ s : Set (ℕ → WithDiscreteTopology ℝ), IsClosed s ∧ IsDiscrete s ∧ 𝔠 ≤ #s := by
  apply large (f := fun t : WithDiscreteTopology ℝ ↦ fun _ : ℕ ↦ t) _ cardDisc
  refine ⟨IsEmbedding.of_comp (continuous_pi fun _ ↦ continuous_id) (continuous_apply 0)
    IsEmbedding.id, ?_⟩
  convert isClosed_eq (continuous_id (X := ℕ → WithDiscreteTopology ℝ))
    (continuous_pi fun _ ↦ continuous_apply 0) using 1
  ext f
  exact ⟨by rintro ⟨x,rfl⟩; rfl, fun h ↦ ⟨f 0, Eq.symm h⟩⟩

/-- Extend the distance codes by zero in the additional coordinates. -/
theorem power :
    ∃ s : Set NaturalsSupercontinuumPower, IsClosed s ∧ IsDiscrete s ∧ 𝔠 ≤ #s := by
  obtain ⟨f,hf⟩ := NaturalsSupercontinuumPower.exists_isClosedEmbedding
  obtain ⟨s,hc,hd,hm⟩ := NaturalsContinuumPower.closedDiscreteContinuum
  refine ⟨f '' s,hf.isClosedMap _ hc,hd.image hf.isInducing,?_⟩
  rwa [mk_image_eq hf.injective]

open MichaelLine in
/-- A Cantor set of irrationals is closed and discrete in the refinement. -/
theorem michael : ∃ s : Set MichaelLine, IsClosed s ∧ IsDiscrete s ∧ 𝔠 ≤ #s := by
  let I := {x : ℝ | Irrational x}
  have : PolishSpace I := IsGδ.setOfPred_irrational.polishSpace
  have hI : #I = 𝔠 := by
    have h : #(range ((↑) : ℚ → ℝ)) < #ℝ := by
      rw [mk_real]
      exact (le_aleph0_iff_set_countable.2 (countable_range _)).trans_lt aleph0_lt_continuum
    rw [← mk_real, ← mk_compl_of_infinite _ h]
    rfl
  have : Uncountable I := by
    rw [← aleph0_lt_mk_iff, hI]
    exact aleph0_lt_continuum
  obtain ⟨f,_,hf,hi⟩ := isClosed_univ.exists_nat_bool_injection_of_not_countable
    (α := I) not_countable_univ
  let g := toReal.symm ∘ Subtype.val ∘ f
  refine ⟨range g, ?_, isDiscrete_iff_forall_mem_exists_isOpen.mpr ?_, ?_⟩
  · have he : range g = toReal ⁻¹' range (Subtype.val ∘ f) := by
      ext x
      simp [g, Equiv.symm_apply_eq]
    rw [he]
    exact (isCompact_range (continuous_subtypeVal.comp hf)).isClosed.preimage continuous_toReal
  · rintro _ ⟨t,rfl⟩
    exact ⟨{g t}, MichaelLine.isOpen_singleton (by
      rw [show toReal (g t) = (f t).val from toReal.apply_symm_apply _]
      exact (f t).property),
      inter_eq_self_of_subset_left (singleton_subset_iff.mpr (mem_range_self _))⟩
  rw [mk_range_eq g (toReal.symm.injective.comp (Subtype.val_injective.comp hi))]
  simp [two_power_aleph0]

open Solomon SolomonSystem.Space in
/-- A middle point is determined by a level and a real sequence. -/
theorem solomon : #SolomonScattered = 𝔠 := by
  have hI : #SolomonInterval = 𝔠 := mk_Ioo_real zero_lt_one
  apply le_antisymm _ (hI.symm.le.trans (mk_le_of_injective (f := isolated)
    (by intro a b h; cases h; rfl)))
  have hs (a : Solomon.Middle) : ∃ u : ℕ → ℝ, range u = a.2.val := by
    obtain ⟨u,_,_,_,hu⟩ := family_leftSequence a.2.property
    exact ⟨u,hu⟩
  choose u hu using hs
  let f : SolomonScattered → Option (SolomonInterval ⊕ (SolomonInterval × (ℕ → ℝ)))
    | .isolated x => some (.inl x)
    | .middle a => some (.inr (a.1,u a))
    | .apex => none
  have hf : Injective f := by
    intro x y h
    cases x <;> cases y <;> simp only [f, Option.some.injEq, Sum.inl.injEq, Sum.inr.injEq,
      Prod.mk.injEq, isolated.injEq, middle.injEq, reduceCtorEq] at h ⊢
    · exact h
    · rename_i a b
      rcases a with ⟨r,s⟩
      rcases b with ⟨q,t⟩
      obtain ⟨he,hu'⟩ := h
      change r = q at he
      subst q
      have hst : s.val = t.val :=
        (hu ⟨r,s⟩).symm.trans ((congrArg range hu').trans (hu ⟨r,t⟩))
      rw [Subtype.ext hst]
  refine (mk_le_of_injective hf).trans ?_
  rw [mk_option, mk_sum, mk_prod, mk_arrow, mk_nat, mk_real, hI]
  simp only [lift_uzero, continuum_power_aleph0, mul_eq_self aleph0_le_continuum,
    add_eq_self aleph0_le_continuum, Cardinal.add_eq_left aleph0_le_continuum
      (one_le_aleph0.trans aleph0_le_continuum), le_refl]

end TopologyByExample.CoverMore
