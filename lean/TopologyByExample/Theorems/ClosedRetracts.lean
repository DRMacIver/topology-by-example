/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.UniqueSequentialLimits
public import TopologyByExample.Theorems.SmallClasses
public import TopologyByExample.Theorems.LinesWithOrigins
public import TopologyByExample.Spaces.Telophase
public import TopologyByExample.Spaces.CircleTwoOrigins
public import TopologyByExample.Spaces.OmegaOnePlusOneDoubledEndpoint
public import TopologyByExample.Spaces.OpcRationals
public import TopologyByExample.Operators.ConsolidatedPart01
public import Mathlib.Topology.Compactness.CountablyCompact
public import TopologyByExample.Theorems.CocountableTopology
public import TopologyByExample.Spaces.FreeUltrafilterTopology
public import TopologyByExample.Spaces.CompactComplement
public import TopologyByExample.Spaces.EverywhereDoubledLine
public import TopologyByExample.Spaces.ModifiedFort
public import TopologyByExample.Spaces.CountableComplementExtension
public import TopologyByExample.Spaces.DeletedTychonoffCorkscrew
public import TopologyByExample.Spaces.FiniteSupportOrdinalPower
public import TopologyByExample.Spaces.ContinuumCube
public import TopologyByExample.Spaces.OmegaOnePlusOnePlusReverseOmega
public import TopologyByExample.Spaces.LongCircle
public import TopologyByExample.Spaces.StrongUltrafilter
public import TopologyByExample.Spaces.HartModifiedProperties
public import TopologyByExample.Spaces.DeletedDieudonnePlank
public import TopologyByExample.Theorems.CompactCountablyCompact
public import TopologyByExample.Theorems.PSpaces
public import TopologyByExample.Spaces.NaturalsSupercontinuumPower
public import Mathlib.Topology.Compactness.CompactlyGeneratedSpace
public import Mathlib.Topology.Compactification.StoneCech
public import TopologyByExample.Spaces.RealsCocountablePoint
public import TopologyByExample.Spaces.OpcArensFort
public import TopologyByExample.Spaces.TwoLimitLattice
public import TopologyByExample.Spaces.ModifiedTelophase
public import TopologyByExample.Spaces.CofiniteRightRayOmegaOnePlusOne


/-!
# Closed retracts and countably compact subsets

A retraction onto a subset is represented by a continuous self-map taking values
in that subset and fixing it pointwise. We also study compact generation
and the weak Hausdorff property. For both, tests by compact Hausdorff
domains in the universe of the target suffice even for maps from larger spaces.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample

/-- Every retract is closed. -/
class ClosedRetracts (X : Type*) [TopologicalSpace X] : Prop where
  /-- A subset admitting a continuous retraction is closed. -/
  out : ∀ A : Set X, ∀ f : X → X, Continuous f → (∀ x, f x ∈ A) → EqOn f id A → IsClosed A

/-- Every countably compact subset is closed. -/
class StronglyKCSpace (X : Type*) [TopologicalSpace X] : Prop where
  /-- Countably compact subsets are closed. -/
  out : ∀ A : Set X, IsCountablyCompact A → IsClosed A

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

private theorem closedRetracts_map (e : X ≃ₜ Y) [ClosedRetracts X] : ClosedRetracts Y := by
  constructor
  intro A f hf ha he
  have hc : IsClosed (e ⁻¹' A) := by
    refine ClosedRetracts.out _ (e.symm ∘ f ∘ e)
      (e.symm.continuous.comp (hf.comp e.continuous)) (fun x ↦ ?_) ?_
    · simpa using ha (e x)
    · intro x hx
      exact e.symm_apply_eq.mpr (he hx)
  simpa using hc.preimage e.symm.continuous

/-- Closedness of retracts is invariant under homeomorphisms. -/
theorem Homeomorph.closedRetracts_iff (e : X ≃ₜ Y) : ClosedRetracts X ↔ ClosedRetracts Y :=
  ⟨fun _ ↦ closedRetracts_map e, fun _ ↦ closedRetracts_map e.symm⟩

/-- Every subspace of a strongly KC space is strongly KC. -/
theorem stronglyKC_of_embedding [StronglyKCSpace Y] {f : X → Y} (hf : IsEmbedding f) :
    StronglyKCSpace X := by
  constructor
  intro A hA
  have hc := StronglyKCSpace.out _ (hA.image hf.continuous)
  simpa only [hf.injective.preimage_image] using hc.preimage hf.continuous

/-- Strong KC is invariant under homeomorphisms. -/
theorem Homeomorph.stronglyKCSpace_iff (e : X ≃ₜ Y) : StronglyKCSpace X ↔ StronglyKCSpace Y :=
  ⟨fun _ ↦ stronglyKC_of_embedding e.symm.isEmbedding,
    fun _ ↦ stronglyKC_of_embedding e.isEmbedding⟩

/-- Retracts of Hausdorff spaces are closed as equalizers. -/
theorem closedRetracts_of_t2 [T2Space X] : ClosedRetracts X := by
  constructor
  intro A f hf ha he
  have h : A = {x | f x = x} := by
    ext x
    exact ⟨fun hx ↦ he hx, fun hx ↦ (show f x = x from hx) ▸ ha x⟩
  rw [h]
  exact isClosed_eq hf continuous_id

/-- Singletons are retracts. -/
theorem t1_of_closedRetracts [ClosedRetracts X] : T1Space X :=
  ⟨fun x ↦ ClosedRetracts.out _ (fun _ ↦ x) continuous_const (fun _ ↦ rfl)
    (fun _ hx ↦ (mem_singleton_iff.mp hx).symm)⟩

/-- A compact KC space has closed retracts by compactness of continuous images. -/
theorem compact_kc_closedRetracts [CompactSpace X] [KCSpace X] : ClosedRetracts X := by
  constructor
  intro A f hf ha he
  have h : f '' univ = A := by
    exact subset_antisymm (image_subset_iff.mpr fun x _ ↦ ha x) fun x hx ↦
      ⟨x, mem_univ _, he hx⟩
  exact KCSpace.isClosed_of_isCompact _ (h ▸ isCompact_univ.image hf)

/-- In a sequential space with unique sequential limits, retracts are sequentially closed. -/
theorem sequential_us_closedRetracts [SequentialSpace X] [UniqueSequentialLimitsSpace X] :
    ClosedRetracts X := by
  constructor
  intro A f hf ha he
  apply IsSeqClosed.isClosed
  intro u x hu hx
  have heq : f ∘ u = u := funext fun n ↦ he (hu n)
  have ht := (hf.tendsto x).comp hx
  rw [heq] at ht
  exact UniqueSequentialLimitsSpace.eq_of_tendsto ht hx ▸ ha x

/-- The diagonal is a retract of the square. -/
theorem t2_of_closedRetracts_square [ClosedRetracts (X × X)] : T2Space X := by
  refine t2_iff_isClosed_diagonal.mpr
    (ClosedRetracts.out _ (fun p ↦ (p.1, p.1)) (continuous_fst.prodMk continuous_fst)
      (fun _ ↦ rfl) ?_)
  exact fun _ h ↦ Prod.ext rfl h

/-- The one-point compactification of the rationals has non-Hausdorff square
with a nonclosed diagonal retract. -/
theorem OpcRationals.not_closedRetracts_square : ¬ClosedRetracts (OnePoint ℚ × OnePoint ℚ) := by
  intro _
  have : T2Space (OnePoint ℚ) := t2_of_closedRetracts_square
  exact Rationals.not_weaklyLocallyCompactSpace weaklyLocallyCompactSpace_of_t2Space_onePoint

/-- Projecting to the original space and choosing one sheet gives a nonclosed retract. -/
theorem WithOrigins.not_closedRetracts {p : X} {I : Type*} [Nontrivial I] [T1Space X]
    [(𝓝[≠] p).NeBot] : ¬ClosedRetracts (WithOrigins X p I) := by
  intro h
  obtain ⟨i, j, hij⟩ := exists_pair_ne I
  have hc : IsClosed (range (chart i : X → WithOrigins X p I)) := by
    refine h.out _ (chart i ∘ proj) ((continuous_chart i).comp continuous_proj)
      (fun _ ↦ mem_range_self _) ?_
    rintro _ ⟨x, rfl⟩
    rfl
  have hj := denseRange_chart i (origin j : WithOrigins X p I)
  rw [hc.closure_eq] at hj
  exact hij (origin_mem_range_chart_iff.mp hj).symm

/-- Compact sets are countably compact. -/
theorem kc_of_stronglyKC [StronglyKCSpace X] : KCSpace X :=
  ⟨fun _ hs ↦ StronglyKCSpace.out _ hs.isCountablyCompact⟩

/-- Hereditary Lindelöfness upgrades countable compactness to compactness. -/
theorem stronglyKC_of_kc_hereditarilyLindelof [KCSpace X] [HereditarilyLindelofSpace X] :
    StronglyKCSpace X :=
  ⟨fun _ hs ↦ KCSpace.isClosed_of_isCompact _ hs.isCompact⟩

/-- In an almost discrete T₁ space a countably compact set missing the special point is finite. -/
theorem stronglyKC_of_almostDiscrete_t1 [AlmostDiscreteSpace X] [T1Space X] :
    StronglyKCSpace X := by
  constructor
  intro A hA
  obtain ⟨p, -, h⟩ := AlmostDiscreteSpace.exists_not_isOpen_singleton (X := X)
  by_cases hp : p ∈ A
  · refine isOpen_compl_iff.mp (isOpen_iff_mem_nhds.mpr fun x hx ↦ ?_)
    exact mem_of_superset ((h x (fun he ↦ hx (he.symm ▸ hp))).mem_nhds rfl)
      (singleton_subset_iff.mpr hx)
  · suffices A.Finite from this.isClosed
    by_contra hi
    obtain ⟨x, hx, ha⟩ := hA.exists_accPt_of_infinite subset_rfl hi
    have hd : IsDiscrete A := by
      rw [isDiscrete_iff_forall_mem_exists_isOpen]
      intro y hy
      exact ⟨{y}, h y (fun he ↦ hp (he ▸ hy)), inter_eq_left.mpr (singleton_subset_iff.mpr hy)⟩
    exact ha.ne (isDiscrete_iff_nhdsNE.mp hd x hx)

/-- In a strongly KC one-point compactification, countable compactness of the
original space forces compactness. -/
theorem compact_of_stronglyKC_onePoint [CountablyCompactSpace X] [StronglyKCSpace (OnePoint X)] :
    CompactSpace X := by
  have hc := StronglyKCSpace.out _ (CountablyCompactSpace.isCountablyCompact_univ.image
    (OnePoint.continuous_coe (X := X)))
  exact ⟨(OnePoint.isClosed_image_coe.mp hc).2⟩

/-- Both factors of a nonempty strongly KC product are strongly KC. -/
theorem stronglyKC_factors [Nonempty X] [Nonempty Y] [StronglyKCSpace (X × Y)] :
    StronglyKCSpace X ∧ StronglyKCSpace Y :=
  ⟨stronglyKC_of_embedding (isEmbedding_prodMkLeft (Classical.arbitrary Y)),
    stronglyKC_of_embedding (isEmbedding_prodMkRight (Classical.arbitrary X))⟩

private theorem no_closedRetracts_of_upward [PreirreducibleSpace X] {p q : X} (hpq : p ≠ q)
    (hu : ∀ s : Set X, IsOpen s → q ∈ s → IsOpen (insert p s)) : ¬ClosedRetracts X := by
  classical
  intro _
  have : T1Space X := t1_of_closedRetracts
  let f : X → X := fun x ↦ if x = p then q else x
  have hf : Continuous f := by
    rw [continuous_def]
    intro s hs
    rcases s.eq_empty_or_nonempty with rfl | hn
    · simp
    by_cases hq : q ∈ s
    · have he : f ⁻¹' s = insert p s := by
        ext x
        by_cases he : x = p <;> simp [f, he, hq]
      rw [he]
      exact hu s hs hq
    · have he : f ⁻¹' s = s \ {p} := by
        ext x
        by_cases he : x = p <;> simp [f, he, hq]
      rw [he]
      exact hs.sdiff isClosed_singleton
  have hc : IsClosed ({p}ᶜ : Set X) := by
    refine ClosedRetracts.out _ f hf (fun x ↦ ?_) ?_
    · by_cases he : x = p <;> simp [f, he, hpq.symm]
    · intro x hx
      exact ite_eq_right hx
  have ho : IsOpen ({p} : Set X) := isClosed_compl_iff.mp hc
  obtain ⟨x, -, hx, hx'⟩ := PreirreducibleSpace.isPreirreducible_univ _ _ ho
    isClosed_singleton.isOpen_compl ⟨p, trivial, rfl⟩ ⟨q, trivial, hpq.symm⟩
  exact hx' hx

/-- Moving one point onto another retracts a cocountable space onto a puncture. -/
theorem CocountableTopology.not_closedRetracts {α : Type*} [Uncountable α] :
    ¬ClosedRetracts (CocountableTopology α) := by
  have := uncountable (X := α)
  have : Nontrivial (CocountableTopology α) := not_subsingleton_iff_nontrivial.mp fun _ ↦
    not_countable (α := CocountableTopology α) inferInstance
  obtain ⟨x, y, hxy⟩ := exists_pair_ne (CocountableTopology α)
  exact no_closedRetracts_of_upward (X := CocountableTopology α) (p := x) (q := y) hxy
    fun _ hs hy ↦ isOpen_iff.mpr fun _ ↦
      (isOpen_iff.mp hs ⟨_, hy⟩).mono (compl_subset_compl.mpr (subset_insert _ _))

/-- An ultrafilter topology admits a nonclosed retract. -/
theorem UltrafilterTopology.not_closedRetracts {F : Ultrafilter ℕ} :
    ¬ClosedRetracts (UltrafilterTopology F) := by
  have : PreirreducibleSpace (UltrafilterTopology F) := preirreducibleSpace
  refine no_closedRetracts_of_upward (p := (equivNat F).symm 0)
    (q := (equivNat F).symm 1) ((equivNat F).symm.injective.ne zero_ne_one) ?_
  intro s hs hy
  have hn : s.Nonempty := ⟨_, hy⟩
  exact isOpen_iff.mpr (Or.inl (mem_of_superset ((isOpen_iff.mp hs).resolve_right hn.ne_empty)
    (subset_insert _ _)))

/-- Absolute value retracts the compact complement topology onto a nonclosed ray. -/
theorem CompactComplement.not_closedRetracts : ¬ClosedRetracts CompactComplement := by
  intro _
  let f : CompactComplement → CompactComplement := fun x ↦ ofReal |toReal x|
  have hf : Continuous f := by
    rw [continuous_iff_isClosed]
    intro s hs
    rcases isClosed_iff.mp hs with rfl | hk
    · simp
    refine isClosed_iff.mpr (Or.inr ?_)
    let K := (ofReal ⁻¹' s) ∩ Ici (0 : ℝ)
    have hK : IsCompact K := hk.inter_right isClosed_Ici
    have he : ofReal ⁻¹' (f ⁻¹' s) = K ∪ (fun x ↦ -x) '' K := by
      ext x
      simp only [mem_preimage, f, toReal_ofReal, mem_union, K, mem_inter_iff, mem_Ici, mem_image]
      constructor
      · intro h
        rcases le_total 0 x with hx | hx
        · exact Or.inl ⟨by simpa [abs_of_nonneg hx] using h, hx⟩
        · exact Or.inr ⟨-x, ⟨by simpa [abs_of_nonpos hx] using h, neg_nonneg.mpr hx⟩, neg_neg _⟩
      · rintro (⟨h, hx⟩ | ⟨y, ⟨h, hy⟩, rfl⟩)
        · simpa [abs_of_nonneg hx] using h
        · simpa [abs_of_nonneg hy] using h
    rw [he]
    exact hK.union (hK.image continuous_neg)
  have hc : IsClosed (toReal ⁻¹' Ici (0 : ℝ)) := by
    refine ClosedRetracts.out _ f hf (fun x ↦ abs_nonneg _) ?_
    intro x hx
    simp only [f, id, abs_of_nonneg (show 0 ≤ toReal x from hx), ofReal_toReal]
  rcases isClosed_iff.mp hc with he | hk
  · have h : ofReal (-1) ∈ toReal ⁻¹' Ici (0 : ℝ) := he.symm ▸ mem_univ _
    norm_num at h
  · have hi : IsCompact (Ici (0 : ℝ)) := by simpa [preimage_preimage, Function.comp_def] using hk
    exact not_bddAbove_Ici (0 : ℝ) hi.bddAbove

/-- A power with at least two values and strongly KC topology has countable index set. -/
theorem countable_index_of_stronglyKC_power {ι : Type*} [Nontrivial X]
    [StronglyKCSpace (ι → X)] : Countable ι := by
  classical
  obtain ⟨a, b, hab⟩ := exists_pair_ne X
  let S : Set (ι → X) := {f | (∀ i, f i ∈ ({a, b} : Set X)) ∧ {i | f i ≠ a}.Countable}
  have hc : IsCountablyCompact S := by
    refine isCountablyCompact_iff_seq_clusterPt.mpr fun u hu ↦ ?_
    let J := ⋃ n : ℕ, if u n ∈ S then {i | u n i ≠ a} else ∅
    have hj : J.Countable := countable_iUnion fun n ↦ by
      split
      · exact ‹u n ∈ S›.2
      · exact countable_empty
    let K (i : ι) : Set X := if i ∈ J then {a, b} else {a}
    have hk : IsCompact (univ.pi K) := isCompact_univ_pi fun i ↦ by
      unfold K
      split <;> exact Set.Finite.isCompact (by simp)
    have hs : ∀ᶠ n in atTop, u n ∈ univ.pi K := by
      filter_upwards [hu] with n hn
      intro i _
      by_cases hi : i ∈ J
      · simpa [K, hi] using hn.1 i
      · have h : u n i = a := by
          by_contra hne
          exact hi (mem_iUnion.mpr ⟨n, by simpa [hn] using hne⟩)
        simp [K, hi, h]
    obtain ⟨f, hf, h⟩ := hk.isCountablyCompact.seq_clusterPt u hs
    refine ⟨f, ⟨fun i ↦ ?_, hj.mono ?_⟩, h⟩
    · have hm := hf i (mem_univ _)
      by_cases hi : i ∈ J
      · simpa [K, hi] using hm
      · exact Or.inl (by simpa [K, hi] using hm)
    · intro i hi
      by_contra hn
      exact hi (by simpa [K, hn] using hf i (mem_univ _))
  let d : Finset ι → ι → X := fun t i ↦ if i ∈ t then b else a
  have ht : Tendsto d atTop (𝓝 fun _ ↦ b) := by
    refine tendsto_pi_nhds.mpr fun i ↦ tendsto_const_nhds.congr' ?_
    filter_upwards [eventually_ge_atTop {i}] with t ht
    simp [d, show i ∈ t from ht (Finset.mem_singleton_self i)]
  have hb := (StronglyKCSpace.out S hc).mem_of_tendsto ht (Eventually.of_forall fun t ↦ by
    refine ⟨fun i ↦ by by_cases h : i ∈ t <;> simp [d, h], t.countable_toSet.mono ?_⟩
    intro i hi
    by_contra hn
    exact hi (by simp [d, show i ∉ t from hn]))
  exact countable_univ_iff.mp (by simpa [hab.symm] using hb.2)

/-- The continuum cube contains a nonclosed countably compact subspace. -/
theorem ContinuumCube.not_stronglyKC : ¬StronglyKCSpace ContinuumCube := by
  intro h
  have hc : Countable unitInterval := countable_index_of_stronglyKC_power (X := unitInterval)
  exact Cardinal.aleph0_lt_continuum.not_ge (Cardinal.mk_unitInterval ▸
    Cardinal.mk_le_aleph0_iff.mpr hc)

/-- The supercontinuum power of the naturals is not strongly KC. -/
theorem NaturalsSupercontinuumPower.not_stronglyKC :
    ¬StronglyKCSpace NaturalsSupercontinuumPower := by
  intro h
  have hc : Countable (Set unitInterval) := countable_index_of_stronglyKC_power (X := ℕ)
  have hu := NaturalsSupercontinuumPower.singletonEmbedding.injective.countable
  exact Cardinal.aleph0_lt_continuum.not_ge (Cardinal.mk_unitInterval ▸
    Cardinal.mk_le_aleph0_iff.mpr hu)

private theorem not_stronglyKC_of_ordinal_embedding {f : OnePoint OmegaOne → X}
    (hf : IsEmbedding f) : ¬StronglyKCSpace X := by
  intro h
  have := stronglyKC_of_embedding hf
  exact OmegaOne.not_compactSpace compact_of_stronglyKC_onePoint

/-- The bottom row of the deleted plank is a copy of the closed ordinal interval. -/
theorem DeletedTychonoffPlank.not_stronglyKC : ¬StronglyKCSpace DeletedTychonoffPlank :=
  not_stronglyKC_of_ordinal_embedding
    ((show Function.LeftInverse (fun x : DeletedTychonoffPlank ↦ x.val.1)
      (fun a ↦ mkNat a 0) from fun _ ↦ rfl).isEmbedding
        (continuous_fst.comp continuous_subtypeVal) (continuous_mkNat 0))

/-- A plank in the Tychonoff corkscrew witnesses failure of strong KC. -/
theorem TychonoffCorkscrew.not_stronglyKC : ¬StronglyKCSpace TychonoffCorkscrew.Space :=
  fun _ ↦ DeletedTychonoffPlank.not_stronglyKC
    (stronglyKC_of_embedding (TychonoffCorkscrew.closedEmbedding_chart 0).isEmbedding)

/-- A plank in the deleted Tychonoff corkscrew witnesses failure of strong KC. -/
theorem DeletedTychonoffCorkscrew.not_stronglyKC :
    ¬StronglyKCSpace DeletedTychonoffCorkscrew.Space :=
  fun _ ↦ DeletedTychonoffPlank.not_stronglyKC
    (stronglyKC_of_embedding (DeletedTychonoffCorkscrew.closedEmbedding_chart 0).isEmbedding)

/-- The first axis contains the entire closed ordinal interval. -/
theorem FiniteSupportOrdinalPower.not_stronglyKC :
    ¬StronglyKCSpace FiniteSupportOrdinalPower.Space :=
  not_stronglyKC_of_ordinal_embedding (FiniteSupportOrdinalPower.leftInverse_axis.isEmbedding
    (FiniteSupportOrdinalPower.continuous_ev 0) FiniteSupportOrdinalPower.continuous_axis)

/-- In the long circle a closed tail of the open long ray witnesses failure of strong KC. -/
theorem LongCircle.not_stronglyKC : ¬StronglyKCSpace (OnePoint OpenLongRay) := by
  intro h
  let a := OpenLongRay.r 0
  have hc := h.out _ ((OpenLongRay.isCountablyCompact_Ici a).image OnePoint.continuous_coe)
  exact not_bddAbove_Ici a (OnePoint.isClosed_image_coe.mp hc).2.bddAbove

namespace OmegaOnePlusOnePlusReverseOmega

/-- The copy of the countable ordinals is countably compact but misses its supremum. -/
theorem not_stronglyKC : ¬StronglyKCSpace OmegaOnePlusOnePlusReverseOmega := by
  intro h
  have hc : Continuous fun a : OmegaOne ↦ ofTop a := by
    apply continuous_iff_continuousAt.mpr
    intro a
    refine tendsto_order.mpr ⟨fun x hx ↦ ?_, fun x hx ↦ ?_⟩
    · rcases eq_ofTop_or_eq_ofNat x with ⟨b, rfl⟩ | ⟨n, rfl⟩
      · cases b using WithTop.recTopCoe with
        | top => simp at hx
        | coe b =>
          simp only [ofTop_lt_ofTop, WithTop.coe_lt_coe] at hx
          filter_upwards [Ioi_mem_nhds hx] with z hz using
            ofTop_lt_ofTop.mpr (WithTop.coe_lt_coe.mpr hz)
      · simp at hx
    · rcases eq_ofTop_or_eq_ofNat x with ⟨b, rfl⟩ | ⟨n, rfl⟩
      · cases b using WithTop.recTopCoe with
        | top => exact Eventually.of_forall fun _ ↦ ofTop_lt_ofTop.mpr (WithTop.coe_lt_top _)
        | coe b =>
          simp only [ofTop_lt_ofTop, WithTop.coe_lt_coe] at hx
          filter_upwards [Iio_mem_nhds hx] with z hz using
            ofTop_lt_ofTop.mpr (WithTop.coe_lt_coe.mpr hz)
      · exact Eventually.of_forall fun _ ↦ ofTop_lt_ofNat _ _
  have hs : IsClosed countableOrdinals := by
    simpa only [image_univ, countableOrdinals] using
      h.out _ (CountablyCompactSpace.isCountablyCompact_univ.image hc)
  exact top_notMem (hs.closure_eq ▸ top_mem_closure)

end OmegaOnePlusOnePlusReverseOmega

/-- Every countable subset is closed. -/
class CountableSetsClosed (X : Type*) [TopologicalSpace X] : Prop where
  /-- Closedness of countable subsets. -/
  out : ∀ A : Set X, A.Countable → IsClosed A

private theorem countableSetsClosed_map (e : X ≃ₜ Y) [CountableSetsClosed X] :
    CountableSetsClosed Y := by
  constructor
  intro A hA
  simpa using (CountableSetsClosed.out _ (hA.preimage e.injective)).preimage e.symm.continuous

/-- Closedness of countable sets is invariant under homeomorphisms. -/
theorem Homeomorph.countableSetsClosed_iff (e : X ≃ₜ Y) :
    CountableSetsClosed X ↔ CountableSetsClosed Y :=
  ⟨fun _ ↦ countableSetsClosed_map e, fun _ ↦ countableSetsClosed_map e.symm⟩

/-- Every countable subset of a T₁ P-space is closed. -/
theorem countableSetsClosed_of_t1_pSpace [PSpace X] [T1Space X] : CountableSetsClosed X :=
  ⟨fun _ h ↦ PSpace.isClosed_of_countable h⟩

/-- A countably infinite subset cannot have an accumulation point when all countable
sets are closed, since removing any one point leaves a closed set. -/
theorem CountableSetsClosed.finite [CountableSetsClosed X] {A : Set X} (hA : IsCountablyCompact A) :
    A.Finite := by
  by_contra hi
  obtain ⟨S, hs, hc, hin⟩ := Set.Infinite.exists_subset_countable_infinite hi
  obtain ⟨x, _, hx⟩ := hA.exists_accPt_of_infinite hs hin
  have he := CountableSetsClosed.out (S \ {x}) (hc.mono sdiff_subset)
  have hn : (S \ {x})ᶜ ∈ 𝓝 x := he.isOpen_compl.mem_nhds (by simp)
  have hmem : Sᶜ ∈ 𝓝[≠] x := mem_of_superset
    (inter_mem (mem_nhdsWithin_of_mem_nhds hn) self_mem_nhdsWithin) (by grind)
  exact hx.ne (disjoint_iff.mp (disjoint_principal_right.mpr hmem))

/-- Closedness of countable sets implies strong KC. -/
theorem stronglyKC_of_countableSetsClosed [CountableSetsClosed X] : StronglyKCSpace X :=
  ⟨fun _ h ↦ CountableSetsClosed.out _ (CountableSetsClosed.finite h).countable⟩

/-- Every countable subset is closed in the cocountable topology. -/
theorem CocountableTopology.countableSetsClosed {α : Type*} :
    CountableSetsClosed (CocountableTopology α) :=
  ⟨fun _ h ↦ h.isClosed_cocountableTopology⟩

/-- Every countable subset of a Fortissimo space is closed. -/
theorem Fortissimo.countableSetsClosed {α : Type*} : CountableSetsClosed (Fortissimo α) :=
  ⟨fun _ h ↦ Fortissimo.isClosed_of_countable (h.preimage Fortissimo.some_injective)⟩

/-- Strong KC passes to a finer topology. -/
theorem stronglyKC_of_continuous_injective [StronglyKCSpace Y] {f : X → Y}
    (hf : Continuous f) (hi : Function.Injective f) : StronglyKCSpace X := by
  constructor
  intro A hA
  simpa only [hi.preimage_image] using (StronglyKCSpace.out _ (hA.image hf)).preimage hf

private theorem stronglyKC_of_metrizable [TopologicalSpace.MetrizableSpace X] : StronglyKCSpace X :=
  ⟨fun _ h ↦ h.isSeqCompact.isCompact.isClosed⟩

/-- Submetrizable spaces are strongly KC. -/
theorem stronglyKC_of_submetrizable {X : Type*} [τ : TopologicalSpace X] [SubmetrizableSpace X] :
    StronglyKCSpace X := by
  obtain ⟨t, hle, hm⟩ := SubmetrizableSpace.exists_metrizable_le (X := X)
  exact @stronglyKC_of_continuous_injective X X τ t (@stronglyKC_of_metrizable X t hm)
    id (continuous_id_of_le hle) Function.injective_id

/-- The first projection of a countably compact set in the deleted Dieudonné plank is
finite, so the set is countable. -/
theorem DeletedDieudonnePlank.stronglyKC : StronglyKCSpace DeletedDieudonnePlank := by
  constructor
  intro A hA
  have : Countable (OnePoint ℕ) := countable_onePoint_iff.mpr inferInstance
  have := Fortissimo.countableSetsClosed (α := OmegaOne)
  let f : DeletedDieudonnePlank → Fortissimo OmegaOne := fun z ↦ z.val.1
  have hf : Continuous f := continuous_fst.comp continuous_subtypeVal
  have hc := CountableSetsClosed.finite (hA.image hf)
  have ha : A.Countable := by
    have hp := hc.countable.prod (to_countable (univ : Set (OnePoint ℕ)))
    have hpre : (Subtype.val ⁻¹' ((f '' A) ×ˢ (univ : Set (OnePoint ℕ))) :
        Set DeletedDieudonnePlank).Countable :=
      hp.preimage Subtype.val_injective
    apply hpre.mono
    intro z hz
    exact ⟨mem_image_of_mem f hz, trivial⟩
  exact (ha.isLindelof.isCompact hA).isClosed

/-- The free ultrafilters in any countably compact subset form a finite set. -/
theorem StrongUltrafilter.stronglyKC : StronglyKCSpace StrongUltrafilter := by
  have := StrongUltrafilter.totallySeparatedSpace
  constructor
  intro A hA
  have hc : (A ∩ range free).Finite := by
    by_contra hi
    obtain ⟨x, _, hx⟩ := hA.exists_accPt_of_infinite inter_subset_left hi
    have ho : IsOpen (insert x (range nat)) := by
      cases x with
      | inl n =>
          intro F h
          rcases h with h | ⟨m, h⟩
          · exact absurd h.symm (nat_ne_free n F)
          · exact absurd h (nat_ne_free m F)
      | inr F => exact isOpen_insert_free_range_nat F
    have hn : (A ∩ range free)ᶜ ∈ 𝓝[≠] x := by
      refine mem_of_superset (inter_mem (mem_nhdsWithin_of_mem_nhds
        (ho.mem_nhds (mem_insert _ _))) self_mem_nhdsWithin) ?_
      rintro y ⟨he | ⟨n, rfl⟩, h⟩ ⟨_, F, hF⟩
      · exact h he
      · exact nat_ne_free n F hF.symm
    exact hx.ne (disjoint_iff.mp (disjoint_principal_right.mpr hn))
  have ha : A.Countable := by
    refine (hc.countable.union (countable_range nat)).mono ?_
    rintro (n | F) h
    · exact Or.inr ⟨n, rfl⟩
    · exact Or.inl ⟨h, F, rfl⟩
  exact (ha.isLindelof.isCompact hA).isClosed

/-- Hart's collapse makes a countably compact subset countable, and the trace on
the attached sequence is closed there. -/
theorem HartModifiedCocountable.stronglyKC : StronglyKCSpace HartModifiedCocountable := by
  constructor
  intro A hA
  have : Countable (OnePoint ℕ) := countable_onePoint_iff.mpr inferInstance
  have := CocountableTopology.countableSetsClosed (α := Option ℝ)
  have hc := CountableSetsClosed.finite (hA.image continuous_collapse)
  have ha := (countable_preimage_collapse hc.countable).mono (subset_preimage_image collapse A)
  have hk := isCountablyCompact_preimage_of_isProperMap hA isClosedEmbedding_right.isProperMap
  have hz : IsClosed (right ⁻¹' A) := ((to_countable _).isLindelof.isCompact hk).isClosed
  refine isOpen_compl_iff.mp (isOpen_iff.mpr fun _ ↦ ?_)
  simp only [compl_compl, preimage_compl]
  exact ⟨ha, hz.isOpen_compl⟩

/-- The countable complement extension contains the cocountable topology. -/
theorem CountableComplementExtension.countableSetsClosed :
    CountableSetsClosed CountableComplementExtension := by
  constructor
  intro A hA
  simpa only [toReal.injective.preimage_image] using
    isClosed_preimage_of_countable (hA.image toReal)

/-- The lower copy of the real line is a proper dense retract. -/
theorem EverywhereDoubledLine.not_closedRetracts : ¬ClosedRetracts EverywhereDoubledLine := by
  intro h
  have hc : IsClosed (range lower) := by
    refine h.out _ (lower ∘ coord) (continuous_lower.comp continuous_coord)
      (fun _ ↦ mem_range_self _) ?_
    rintro _ ⟨x, rfl⟩
    rfl
  have hm := dense_range_lower (pt 0 true)
  rw [hc.closure_eq] at hm
  obtain ⟨t, ht⟩ := hm
  exact Bool.false_ne_true (pt_injective.mp ht).2

/-- Identifying the two new points produces a nonclosed retract. -/
theorem ModifiedFort.not_closedRetracts {α : Type*} [Infinite α] :
    ¬ClosedRetracts (ModifiedFort α) := by
  intro h
  let f : ModifiedFort α → ModifiedFort α := Sum.elim some fun _ ↦ infty false
  have hf : Continuous f := by
    rw [continuous_def]
    intro U hU b hb
    exact hU false hb
  have hc : IsClosed ({infty true}ᶜ : Set (ModifiedFort α)) := by
    refine h.out _ f hf ?_ ?_
    · intro x
      cases x with
      | coe a => exact some_ne_infty a _
      | infty b => exact fun he ↦ Bool.false_ne_true (infty_inj.mp he)
    · rintro (a | b) hx
      · rfl
      · cases b
        · rfl
        · exact absurd rfl hx
  have ho := isClosed_compl_iff.mp hc
  have ht := isOpen_iff.mp ho true rfl
  rw [preimage_some_singleton_infty, compl_empty] at ht
  exact Set.infinite_univ ht

namespace TwoLimitLattice

/-- Folding the lattice onto the diagonal identifies the two limits. -/
theorem not_closedRetracts : ¬ClosedRetracts TwoLimitLattice := by
  intro _
  let f : TwoLimitLattice → TwoLimitLattice
    | pt m n => pt (max m n) (max m n)
    | lim _ => lim true
  have hf : Continuous f := by
    rw [continuous_def]
    intro s hs
    refine isOpen_iff.mpr fun i hi ↦ ?_
    obtain ⟨N, hN⟩ := isOpen_iff.mp hs true hi
    refine ⟨N, fun m n h ↦ hN (max m n) (max m n) (h.trans ?_)⟩
    cases i
    · exact le_max_left _ _
    · exact le_max_right _ _
  have hc := ClosedRetracts.out (range f) f hf (fun x ↦ mem_range_self x) (by
    rintro _ ⟨x, rfl⟩
    cases x <;> simp [f])
  have h := hc.mem_of_tendsto (tendsto_diag false) (Eventually.of_forall fun n ↦
    show pt n n ∈ range f from ⟨pt n n, by simp [f]⟩)
  obtain ⟨x, hx⟩ := h
  cases x <;> simp [f] at hx

end TwoLimitLattice

namespace OpcArensFort
open _root_.OnePoint ArensFort

/-- Sending the base point to infinity retracts onto its complement. -/
theorem not_closedRetracts : ¬ClosedRetracts (OnePoint ArensFort) := by
  classical
  intro _
  let p : OnePoint ArensFort := ↑basePoint
  let f : OnePoint ArensFort → OnePoint ArensFort := fun x ↦ if x = p then ∞ else x
  have hf : Continuous f := by
    rw [continuous_def]
    intro s hs
    have hfix : f ∞ = ∞ := by simp [f, p]
    have hfin (h : ∞ ∈ s) : ((↑) ⁻¹' (f ⁻¹' s) : Set ArensFort)ᶜ.Finite := by
      apply (finite_of_isCompact ((isOpen_def.mp hs).1 h)).subset
      exact compl_subset_compl.mpr fun x hx ↦ by
        change f ↑x ∈ s
        simp only [f]
        split <;> assumption
    refine isOpen_def.mpr ⟨fun h ↦ (hfin (by simpa [hfix] using h)).isCompact, ?_⟩
    refine isOpen_iff.mpr fun h ↦ mem_columnFilter.mp (columnFilter_le_cofinite
      (mem_cofinite.mpr (hfin ?_)))
    change f p ∈ s at h
    simpa [f] using h
  have hc := ClosedRetracts.out ({p}ᶜ) f hf (by
    intro x
    by_cases h : x = p
    · subst x; simp [f, p]
    · simp [f, h]) (by
    intro x hx
    exact ite_eq_right hx)
  have h := (hc.preimage (OnePoint.continuous_coe (X := ArensFort))).closure_subset_iff.mpr
    (show {basePoint}ᶜ ⊆ ((↑) ⁻¹' {p}ᶜ : Set ArensFort) by simp [p])
  exact h basePoint_mem_closure_compl rfl

end OpcArensFort

namespace CofiniteRightRayOmegaOnePlusOne

/-- The first ordinal can be folded onto its successor. -/
theorem not_closedRetracts : ¬ClosedRetracts CofiniteRightRayOmegaOnePlusOne := by
  have : PreirreducibleSpace CofiniteRightRayOmegaOnePlusOne := preirreducible
  refine no_closedRetracts_of_upward (p := point ⊥) (q := point (Order.succ ⊥))
    (WithTop.coe_injective.ne (Order.lt_succ _).ne) ?_
  intro s hs h
  obtain ⟨_, ⟨a, F, hF, rfl⟩, ha, hsub⟩ := isTopologicalBasis.exists_subset_of_mem_open h hs
  apply isClosed_compl_iff.mp
  apply Set.Finite.isClosed
  apply hF.subset
  intro x hx
  by_contra hxf
  apply hx
  by_cases he : x = point ⊥
  · exact Or.inl he
  right
  apply hsub
  refine ⟨mem_Ici.mpr ((mem_Ici.mp ha.1).trans ?_), hxf⟩
  change (↑(Order.succ (⊥ : OmegaOne)) : WithTop OmegaOne) ≤ x
  change WithTop OmegaOne at x
  cases x with
  | top => exact le_top
  | coe b =>
    exact WithTop.coe_le_coe.mpr (Order.succ_le_of_lt
      (lt_of_le_of_ne bot_le fun h ↦ he (congrArg point h.symm)))

end CofiniteRightRayOmegaOnePlusOne

namespace RealsCocountablePoint

/-- A retract omitting infinity is a singleton. Its real trace is always closed. -/
theorem closedRetracts : ClosedRetracts RealsCocountablePoint := by
  constructor
  intro A f hf ha he
  have hr : IsClosed (ofReal ⁻¹' A) := by
    apply IsSeqClosed.isClosed
    intro u x hu hx
    have ht := (hf.tendsto _).comp ((continuous_ofReal.tendsto x).comp hx)
    have hu' : f ∘ (ofReal ∘ u) = ofReal ∘ u := funext fun n ↦ he (hu n)
    rw [hu'] at ht
    rcases eq_infty_or_exists (f (ofReal x)) with h | ⟨y, h⟩
    · rw [h] at ht
      exact (not_tendsto_ofReal_infty u ht).elim
    rw [h] at ht
    obtain rfl := tendsto_nhds_unique hx
      (isOpenEmbedding_ofReal.isEmbedding.tendsto_nhds_iff.mpr ht)
    change ofReal x ∈ A
    exact h ▸ ha (ofReal x)
  apply isOpen_compl_iff.mp
  refine isOpen_iff.mpr ⟨hr.isOpen_compl, fun hi ↦ ?_⟩
  rw [preimage_compl, compl_compl]
  rcases eq_infty_or_exists (f infty) with h | ⟨x, h⟩
  · exact (hi (h ▸ ha infty)).elim
  refine (countable_singleton x).mono fun y hy ↦ ?_
  by_contra hne
  obtain ⟨U, V, hu, hv, hyu, hxv, hd⟩ := t2_separation (show y ≠ x from hne)
  obtain ⟨q, ⟨a, hau, ha'⟩, b, hbv, hb'⟩ := nonempty_inter_of_mem_nhds_infty
    (((isOpenEmbedding_ofReal.isOpenMap V hv).preimage hf).mem_nhds
      (show f infty ∈ ofReal '' V from ⟨_, hxv, h.symm⟩))
    ((isOpenEmbedding_ofReal.isOpenMap U hu).preimage hf)
    ⟨ofReal y, y, hyu, (he hy).symm⟩
  exact Set.disjoint_left.mp hd hau (ofReal_injective (hb'.trans ha'.symm) ▸ hbv)

end RealsCocountablePoint

namespace ModifiedTelophase
open scoped NNReal ENNReal

private theorem eq_emb_of_coord {q : ModifiedTelophase} {x : ℝ≥0}
    (h : coord q = x) : q = emb x := by
  rcases eq_top_or_eq_emb q with ⟨i, rfl⟩ | ⟨y, rfl⟩
  · simp at h
  · exact congrArg emb (ENNReal.coe_injective h)

/-- If a retract accumulates at an endpoint it contains a tail of the ray,
and so must contain the endpoint itself. -/
theorem closedRetracts : ClosedRetracts ModifiedTelophase := by
  have : PreconnectedSpace ModifiedTelophase := preconnectedSpace
  have : T1Space ModifiedTelophase := t1Space
  constructor
  intro A f hf ha he
  by_cases h : ∃ x, emb x ∈ A
  swap
  · apply Set.Finite.isClosed
    apply (finite_range top).subset
    intro q hq
    rcases eq_top_or_eq_emb q with ht | ⟨x, rfl⟩
    · exact ht.imp fun _ h' ↦ h'.symm
    · exact (h ⟨_, hq⟩).elim
  obtain ⟨x, hx⟩ := h
  apply isClosed_of_closure_subset
  intro q hq
  have hc : coord (f q) = coord q :=
    (isClosed_eq (continuous_coord.comp hf) continuous_coord).closure_subset_iff.mpr
      (show A ⊆ {q | (coord ∘ f) q = coord q} from fun _ hz ↦ congrArg coord (he hz)) hq
  rcases eq_top_or_eq_emb q with ⟨i, rfl⟩ | ⟨y, rfl⟩
  swap
  · exact eq_emb_of_coord (x := y) hc ▸ ha (emb y)
  obtain ⟨j, hj⟩ := exists_eq_top_of_coord_eq_top hc
  by_cases hij : i = j
  · subst j
    exact hj ▸ ha (top i)
  have htail : ∀ y : ℝ≥0, x ≤ y → emb y ∈ A := by
    intro y hy
    have hI := (isPreconnected_range (continuous_coord.comp hf)).Icc_subset
      (show (x : ℝ≥0∞) ∈ range (coord ∘ f) from ⟨emb x, congrArg coord (he hx)⟩)
      (show ⊤ ∈ range (coord ∘ f) from ⟨top i, hc⟩)
    obtain ⟨w, hw⟩ := hI (show (y : ℝ≥0∞) ∈ Icc _ _ from ⟨ENNReal.coe_le_coe.mpr hy, le_top⟩)
    exact eq_emb_of_coord hw ▸ ha w
  obtain ⟨a, ha'⟩ := exists_of_mem_nhds_top
    (((isOpen_S j).preimage hf).mem_nhds (show f (top i) ∈ S j from hj.symm ▸ top_mem_S j))
  obtain ⟨b, hb⟩ := exists_nat_gt (max x a)
  let n := 2 * b + j.toNat
  have hn : n % 2 = j.toNat := by cases j <;> simp [n, Nat.add_mod]
  have hbn : (b : ℝ≥0) ≤ n := Nat.cast_le.mpr (by unfold n; omega)
  have hs := ha' n ((le_max_right _ _).trans_lt hb |>.trans_le hbn) (by
    intro m hm heq
    have he' : n = m := Nat.cast_injective heq
    subst m
    cases i <;> cases j <;> simp_all)
  change f (emb n) ∈ S j at hs
  rw [he (htail n (((le_max_left _ _).trans hb.le).trans hbn)), id] at hs
  exact ((emb_mem_S_iff _ _).mp hs n hn rfl).elim

end ModifiedTelophase

universe w

open _root_.OnePoint in
private theorem avoids_fiber {Z : Type w} [TopologicalSpace Z] {s : Set Z}
    (hs : ∀ (K : Type w) [TopologicalSpace K], [CompactSpace K] → [T2Space K] →
      ∀ (g : K → Z), Continuous g → IsClosed (g ⁻¹' s))
    {f : X → Z} (hf : Continuous f) {p : X} (hp : f p ∉ s) (a : s) :
    p ∉ closure (f ⁻¹' {a.val}) := by
  classical
  intro hc
  let D := ULift.{w} ℕ
  let g : OnePoint D → Z := fun x ↦ if x = ∞ then f p else a.val
  have hg : Continuous g := by
    rw [continuous_def]
    intro U hu
    by_cases h : f p ∈ U
    · obtain ⟨x, hx, hx'⟩ := mem_closure_iff.mp hc _ (hu.preimage hf) h
      have ha : a.val ∈ U := (show f x = a.val from hx') ▸ (show f x ∈ U from hx)
      have he : g ⁻¹' U = univ := eq_univ_of_forall fun x ↦ by
        change g x ∈ U
        simp only [g]
        split <;> assumption
      rw [he]
      exact isOpen_univ
    · exact isOpen_def.mpr ⟨fun h' ↦ (h (by simpa [g] using h')).elim,
        isOpen_discrete _⟩
  have ho := (hs _ g hg).isOpen_compl
  have hfin := (isOpen_def.mp ho).1 (by simp [g, hp])
  have he : ((↑) ⁻¹' (g ⁻¹' s)ᶜ : Set D)ᶜ = univ := eq_univ_of_forall fun x ↦ by
    simp [g, a.property]
  rw [he] at hfin
  exact Set.infinite_univ (isCompact_iff_finite.mp hfin)

/-- Tests in the universe of the target suffice even for larger compact Hausdorff domains.
For a putative bad limit, choose closed neighbourhoods avoiding each fibre and use the
ultrafilters on finite sets of indices to compress the witness. -/
theorem isClosed_preimage_of_compact_tests {Z : Type w} [TopologicalSpace Z] {s : Set Z}
    (hs : ∀ (K : Type w) [TopologicalSpace K], [CompactSpace K] → [T2Space K] →
      ∀ (g : K → Z), Continuous g → IsClosed (g ⁻¹' s))
    [CompactSpace X] [T2Space X] {f : X → Z} (hf : Continuous f) : IsClosed (f ⁻¹' s) := by
  classical
  apply isClosed_of_closure_subset
  intro p hp
  by_contra he
  choose V hv hc hsub using fun a : s ↦ exists_mem_nhds_isClosed_subset
    (isClosed_closure.isOpen_compl.mem_nhds (avoids_fiber hs hf he a))
  have hex (F : Finset s) : ∃ x, f x ∈ s ∧ ∀ a ∈ F, x ∈ V a := by
    obtain ⟨x, hx, h⟩ := mem_closure_iff_nhds.mp hp _
      ((biInter_finset_mem F).mpr fun a _ ↦ hv a)
    exact ⟨x, h, mem_iInter₂.mp hx⟩
  choose x hx hx' using hex
  let u : Ultrafilter (Finset s) := Ultrafilter.of atTop
  let q := Ultrafilter.extend x u
  have ht : Tendsto x u (𝓝 q) := ultrafilter_extend_eq_iff.mp rfl
  have hq : f q ∈ s := by
    have hcl := hs _ (f ∘ Ultrafilter.extend x) (hf.comp (continuous_ultrafilter_extend x))
    apply hcl.mem_of_tendsto (Ultrafilter.tendsto_pure_self u)
    exact Eventually.of_forall fun i ↦ by simp [ultrafilter_extend_pure, hx]
  let a : s := ⟨f q, hq⟩
  have hmem : q ∈ V a := by
    apply (hc a).mem_of_tendsto ht
    apply (Ultrafilter.of_le (atTop : Filter (Finset s)))
    exact (eventually_ge_atTop {a}).mono fun i hi ↦ hx' i a (hi (Finset.mem_singleton_self _))
  exact hsub a hmem (subset_closure rfl)

private theorem compactlyGenerated_map (e : X ≃ₜ Y) [CompactlyGeneratedSpace X] :
    CompactlyGeneratedSpace Y := by
  refine compactlyGeneratedSpace_of_isClosed fun s hs ↦ ?_
  have hc : IsClosed (e ⁻¹' s) := CompactlyGeneratedSpace.isClosed'
    fun _ _ _ _ _ hg ↦ isClosed_preimage_of_compact_tests hs (e.continuous.comp hg)
  simpa [preimage_preimage] using hc.preimage e.symm.continuous

/-- Compact generation by maps from compact Hausdorff spaces is invariant. -/
theorem Homeomorph.compactlyGenerated_iff (e : X ≃ₜ Y) :
    CompactlyGeneratedSpace X ↔ CompactlyGeneratedSpace Y :=
  ⟨fun _ ↦ compactlyGenerated_map e, fun _ ↦ compactlyGenerated_map e.symm⟩

/-- Sequential spaces are generated by maps from compact Hausdorff spaces. -/
theorem compactlyGenerated_of_sequential [SequentialSpace X] : CompactlyGeneratedSpace X :=
  inferInstance

/-- Locally compact Hausdorff spaces are compactly generated. -/
theorem compactlyGenerated_of_weaklyLocallyCompact_t2 [WeaklyLocallyCompactSpace X] [T2Space X] :
    CompactlyGeneratedSpace X := inferInstance

namespace CofiniteRightRayOmegaOnePlusOne

local notation "R" => CofiniteRightRayOmegaOnePlusOne

private theorem open_ray (a : OmegaOne) : IsOpen (Ici (point a)) :=
  isTopologicalBasis.isOpen ⟨a, ∅, finite_empty, by simp⟩

/-- The endpoint has open preimage under each map from a compact Hausdorff space. -/
theorem isOpen_preimage_endpoint [CompactSpace X] [T2Space X] {f : X → R} (hf : Continuous f) :
    IsOpen (f ⁻¹' {⊤}) := by
  rw [isOpen_iff_mem_nhds]
  intro p hp
  change f p = ⊤ at hp
  by_contra h
  let N := {s : Set X // s ∈ 𝓝 p ∧ IsClosed s}
  have hchoose (s : N) : ∃ x ∈ s.val, ∃ a, f x = point a := by
    by_contra! he
    apply h
    refine mem_of_superset s.property.1 fun x hx ↦ ?_
    change f x = ⊤
    generalize hw : f x = y
    cases y with
    | none => rfl
    | some a => exact (he x hx a hw).elim
  choose x hx a ha using hchoose
  have hnext (s : N) : ∃ t : N, t.val ⊆ s.val ∧
      t.val ⊆ f ⁻¹' Ici (point (Order.succ (a s))) := by
    obtain ⟨t, ht, hc, hs⟩ := exists_mem_nhds_isClosed_subset
      (inter_mem s.property.1 (((open_ray (Order.succ (a s))).preimage hf).mem_nhds
        (show f p ∈ Ici (point (Order.succ (a s))) by rw [hp]; exact mem_Ici.mpr le_top)))
    exact ⟨⟨t, ht, hc⟩, hs.trans inter_subset_left, hs.trans inter_subset_right⟩
  choose next hn hl using hnext
  let S : ℕ → N := Nat.rec ⟨univ, univ_mem, isClosed_univ⟩ fun _ t ↦ next t
  have hanti : Antitone (fun n ↦ (S n).val) :=
    antitone_nat_of_succ_le fun n ↦ hn (S n)
  obtain ⟨q, -, hq⟩ := isCompact_univ.exists_clusterPt
    (f := map (fun n ↦ x (S n)) atTop) (by simp)
  have hlt (n : ℕ) : point (a (S n)) < f q := by
    have hm : (S (n + 1)).val ∈ map (fun n ↦ x (S n)) atTop :=
      mem_map.mpr (mem_of_superset (Ici_mem_atTop (n + 1)) fun m hm ↦ hanti hm (hx _))
    have hq' := hq.mem_closure_of_mem _ hm
    rw [(S (n + 1)).property.2.closure_eq] at hq'
    exact lt_of_lt_of_le (WithTop.coe_lt_coe.mpr (Order.lt_succ _)) (hl (S n) hq')
  obtain ⟨b, hb⟩ := OmegaOne.bddAbove_of_countable (Set.countable_range (fun n ↦ a (S n)))
  have hex : ∃ c, point c ≤ f q ∧ ∀ n, a (S n) < c := by
    generalize hw : f q = y at *
    cases y with
    | none => exact ⟨Order.succ b, le_top, fun n ↦
        (hb (mem_range_self n)).trans_lt (Order.lt_succ _)⟩
    | some c => exact ⟨c, le_rfl, fun n ↦ WithTop.coe_lt_coe.mp (hlt n)⟩
  obtain ⟨c, hc, hc'⟩ := hex
  obtain ⟨n, hn'⟩ := (frequently_map.mp (hq.frequently
    (((open_ray c).preimage hf).mem_nhds hc))).exists
  change point c ≤ f (x (S n)) at hn'
  rw [ha] at hn'
  exact (hc' n).not_ge (WithTop.coe_le_coe.mp hn')

/-- Compact Hausdorff test maps fail to detect that the endpoint is not isolated. -/
theorem not_compactlyGenerated : ¬CompactlyGeneratedSpace R := by
  intro _
  have ho : IsOpen ({⊤} : Set R) :=
    CompactlyGeneratedSpace.isOpen' fun _ _ _ _ _ hf ↦ isOpen_preimage_endpoint hf
  obtain ⟨b, hb⟩ := contains_tail ho (singleton_nonempty _)
  exact WithTop.coe_ne_top (hb b le_rfl)

end CofiniteRightRayOmegaOnePlusOne

/-- Images of compact Hausdorff spaces under continuous maps are closed. -/
class WeakHausdorffSpace (Z : Type w) [TopologicalSpace Z] : Prop where
  /-- Test maps may have any compact Hausdorff domain in the universe of the space. -/
  out : ∀ (K : Type w) [TopologicalSpace K], [CompactSpace K] → [T2Space K] →
    ∀ (g : K → Z), Continuous g → IsClosed (range g)

/-- To handle a larger domain, extend a choice of lifts of all values using ultrafilters. -/
theorem WeakHausdorffSpace.isClosed_range [WeakHausdorffSpace X] [CompactSpace Y] [T2Space Y]
    {f : Y → X} (hf : Continuous f) : IsClosed (range f) := by
  choose g hg using fun x : range f ↦ x.property
  have he : range f = range (f ∘ Ultrafilter.extend g) := by
    refine subset_antisymm (fun x hx ↦ ⟨pure ⟨x, hx⟩, ?_⟩) (range_comp_subset_range _ _)
    exact (congrArg f (ultrafilter_extend_pure g _)).trans (hg _)
  rw [he]
  exact WeakHausdorffSpace.out _ _ (hf.comp (continuous_ultrafilter_extend g))

/-- Images of closed subsets of compact Hausdorff spaces are closed. -/
theorem WeakHausdorffSpace.isClosedMap [WeakHausdorffSpace X] [CompactSpace Y] [T2Space Y]
    {f : Y → X} (hf : Continuous f) : IsClosedMap f := by
  intro s hs
  have : CompactSpace s := isCompact_iff_compactSpace.mp hs.isCompact
  have he : f '' s = range (fun x : s ↦ f x) := by
    ext x
    exact ⟨fun ⟨y, hy, he⟩ ↦ ⟨⟨y, hy⟩, he⟩, fun ⟨y, he⟩ ↦ ⟨_, y.property, he⟩⟩
  rw [he]
  exact WeakHausdorffSpace.isClosed_range (hf.comp continuous_subtypeVal)

private theorem weakHausdorff_map (e : X ≃ₜ Y) [WeakHausdorffSpace X] :
    WeakHausdorffSpace Y := by
  constructor
  intro K _ _ _ g hg
  have h := WeakHausdorffSpace.isClosed_range (e.symm.continuous.comp hg)
  have he : range g = e.symm ⁻¹' range (e.symm ∘ g) := by
    ext x
    simp only [mem_range, mem_preimage, Function.comp_apply, e.symm.injective.eq_iff]
  rw [he]
  exact h.preimage e.symm.continuous

/-- The weak Hausdorff property is invariant under homeomorphism. -/
theorem Homeomorph.weakHausdorff_iff (e : X ≃ₜ Y) :
    WeakHausdorffSpace X ↔ WeakHausdorffSpace Y :=
  ⟨fun _ ↦ weakHausdorff_map e, fun _ ↦ weakHausdorff_map e.symm⟩

/-- A KC space is weak Hausdorff. -/
theorem weakHausdorff_of_kc [KCSpace X] : WeakHausdorffSpace X :=
  ⟨fun _ _ _ _ _ hf ↦ KCSpace.isClosed_of_isCompact _ (isCompact_range hf)⟩

/-- A weak Hausdorff space is T₁. -/
theorem t1_of_weakHausdorff [WeakHausdorffSpace X] : T1Space X := by
  constructor
  intro x
  simpa using WeakHausdorffSpace.isClosed_range (continuous_const (X := Unit) (y := x))

/-- A product of weak Hausdorff spaces is weak Hausdorff. -/
theorem weakHausdorff_prod [WeakHausdorffSpace X] [WeakHausdorffSpace Y] :
    WeakHausdorffSpace (X × Y) := by
  have : T1Space Y := t1_of_weakHausdorff
  constructor
  intro K _ _ _ f hf
  apply isOpen_compl_iff.mp
  rw [isOpen_iff_mem_nhds]
  rintro ⟨x, y⟩ h
  let u := Prod.fst ∘ f
  let v := Prod.snd ∘ f
  have : T1Space X := t1_of_weakHausdorff
  have hc : IsClosed (u ⁻¹' {x}) := isClosed_singleton.preimage hf.fst
  have hd : IsClosed (v ⁻¹' {y}) := isClosed_singleton.preimage hf.snd
  obtain ⟨U, V, hu, hv, hU, hV, hdj⟩ := normal_separation hc hd
    (Set.disjoint_left.mpr fun k hx hy ↦ h ⟨k, Prod.ext hx hy⟩)
  have ho := (WeakHausdorffSpace.isClosedMap hf.fst _ hu.isClosed_compl).isOpen_compl
  have ho' := (WeakHausdorffSpace.isClosedMap hf.snd _ hv.isClosed_compl).isOpen_compl
  have hx : x ∉ u '' Uᶜ := fun ⟨_, hk, he⟩ ↦ hk (hU he)
  have hy : y ∉ v '' Vᶜ := fun ⟨_, hk, he⟩ ↦ hk (hV he)
  refine mem_of_superset ((ho.prod ho').mem_nhds
    (show (x, y) ∈ (u '' Uᶜ)ᶜ ×ˢ (v '' Vᶜ)ᶜ from ⟨hx, hy⟩)) ?_
  rintro _ ⟨ha, hb⟩ ⟨k, rfl⟩
  exact Set.disjoint_left.mp hdj (show k ∈ U from by_contra fun h' ↦ ha ⟨k, h', rfl⟩)
    (by_contra fun h' ↦ hb ⟨k, h', rfl⟩)

namespace RealsCocountablePoint

/-- The image of a nondegenerate compact interval is not closed. -/
theorem not_weakHausdorff : ¬WeakHausdorffSpace RealsCocountablePoint := by
  intro _
  have hc := WeakHausdorffSpace.isClosedMap
    (continuous_ofReal.comp (continuous_subtypeVal (p := (· ∈ Icc (0 : ℝ) 1))))
    _ isClosed_univ
  have hi : infty ∉ (ofReal ∘ Subtype.val) '' (univ : Set (Icc (0 : ℝ) 1)) :=
    fun ⟨x, _, h⟩ ↦ ofReal_ne_infty x h
  obtain ⟨_, ⟨x, hx, rfl⟩, hn⟩ := nonempty_inter_of_mem_nhds_infty
    (hc.isOpen_compl.mem_nhds hi) (isOpenEmbedding_ofReal.isOpenMap (Ioo 0 1) isOpen_Ioo)
    ((nonempty_Ioo.mpr zero_lt_one).image _)
  exact hn ⟨⟨x, Ioo_subset_Icc_self hx⟩, trivial, rfl⟩

end RealsCocountablePoint

namespace OpcArensFort
open _root_.OnePoint ArensFort

/-- The punctured space is the image of the one-point compactification of a discrete space. -/
theorem not_weakHausdorff : ¬WeakHausdorffSpace (OnePoint ArensFort) := by
  intro _
  let D := ({basePoint}ᶜ : Set ArensFort)
  have : DiscreteTopology D := isDiscrete_iff_discreteTopology.mp isDiscrete_compl_basePoint
  let f : OnePoint D → OnePoint ArensFort := OnePoint.map Subtype.val
  have hf : Continuous f := by
    rw [continuous_def]
    intro s hs
    refine isOpen_def.mpr ⟨fun h ↦ ?_, isOpen_discrete _⟩
    have hfin := finite_of_isCompact ((isOpen_def.mp hs).1 h)
    exact (hfin.preimage (Subtype.val_injective.injOn)).isCompact
  have hc := (WeakHausdorffSpace.isClosed_range hf).preimage
    (OnePoint.continuous_coe (X := ArensFort))
  have hsub : D ⊆ (↑) ⁻¹' range f := fun x hx ↦ ⟨↑(⟨x, hx⟩ : D), rfl⟩
  obtain ⟨z, hz⟩ := hc.closure_subset_iff.mpr hsub basePoint_mem_closure_compl
  induction z using OnePoint.rec with
  | infty => exact coe_ne_infty basePoint hz.symm
  | coe x => exact x.property (coe_injective hz)

end OpcArensFort

/-- Compact generation and the weak Hausdorff axiom together are invariant. -/
theorem Homeomorph.cgwh_iff (e : X ≃ₜ Y) :
    (CompactlyGeneratedSpace X ∧ WeakHausdorffSpace X) ↔
      (CompactlyGeneratedSpace Y ∧ WeakHausdorffSpace Y) :=
  and_congr (Homeomorph.compactlyGenerated_iff e) (Homeomorph.weakHausdorff_iff e)

/-- Combining compact generation with the weak Hausdorff property. -/
theorem cgwh_of_compactlyGenerated_weakHausdorff [CompactlyGeneratedSpace X]
    [WeakHausdorffSpace X] : CompactlyGeneratedSpace X ∧ WeakHausdorffSpace X :=
  ⟨inferInstance, inferInstance⟩

/-- A CGWH space is compactly generated. -/
theorem compactlyGenerated_of_cgwh (h : CompactlyGeneratedSpace X ∧ WeakHausdorffSpace X) :
    CompactlyGeneratedSpace X := h.1

/-- A CGWH space is weak Hausdorff. -/
theorem weakHausdorff_of_cgwh (h : CompactlyGeneratedSpace X ∧ WeakHausdorffSpace X) :
    WeakHausdorffSpace X := h.2

end TopologyByExample
