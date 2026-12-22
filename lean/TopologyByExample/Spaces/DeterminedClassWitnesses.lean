/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SmallPropertySetWitnesses
public import TopologyByExample.Spaces.SparseTwin003
public import TopologyByExample.Theorems.LargeCardinalSpaces
public import TopologyByExample.Theorems.OrdinalProfiles
public import TopologyByExample.Theorems.PseudoProperties

/-!
# Witnesses for classes of spaces determined by few properties

This file gives the discrete space of cardinality `ℵ₂`, homeomorphism fixed points for sums of the
metric fan with locally compact spaces, and products of discrete and indiscrete spaces above a
measurable cardinal.

## Main statements

* `hfpp_of_unique_not_locallyCompact`: a point that is the only one without a compact neighbourhood
  is fixed by every homeomorphism.
* `metricFan_sum_hfpp`: the sum of the metric fan and a locally compact space has the homeomorphism
  fixed-point property.
* `BelowMeasurable.exists_blocks`: homogeneous partition spaces above a measurable cardinal.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology Cardinal

namespace TopologyByExample

universe u v

/-- If exactly one point has no compact neighbourhood, every homeomorphism fixes it. -/
theorem hfpp_of_unique_not_locallyCompact {X : Type*} [TopologicalSpace X]
    (h : ∃! p : X, ¬ ∃ K ∈ 𝓝 p, IsCompact K) : HomeomorphismFixedPointProperty X := by
  obtain ⟨p, hp, hu⟩ := h
  refine ⟨fun e ↦ ⟨p, hu _ ?_⟩⟩
  rintro ⟨K, hK, hc⟩
  exact hp ⟨e ⁻¹' K, e.continuous.continuousAt.preimage_mem_nhds hK, e.isCompact_preimage.mpr hc⟩

/-- The sum of the metric fan and a weakly locally compact space has the homeomorphism fixed-point
property. -/
theorem metricFan_sum_hfpp {Y : Type*} [TopologicalSpace Y] [WeaklyLocallyCompactSpace Y] :
    HomeomorphismFixedPointProperty (MetricFan ⊕ Y) := by
  refine hfpp_of_unique_not_locallyCompact ⟨Sum.inl MetricFan.vertex, ?_, ?_⟩
  · rintro ⟨K, hK, hc⟩
    refine MetricFan.not_weaklyLocallyCompactSpace ⟨fun x ↦ ?_⟩
    rcases MetricFan.eq_vertex_or_exists_pt x with rfl | ⟨m, n, rfl⟩
    · exact ⟨Sum.inl ⁻¹' K, IsClosedEmbedding.inl.isCompact_preimage hc,
        continuous_inl.continuousAt.preimage_mem_nhds hK⟩
    · exact ⟨_, isCompact_singleton, (MetricFan.isOpen_singleton_pt m n).mem_nhds rfl⟩
  · rintro (x | y) hx
    · rcases MetricFan.eq_vertex_or_exists_pt x with rfl | ⟨m, n, rfl⟩
      · rfl
      · refine absurd ⟨Sum.inl '' {MetricFan.pt m n}, ?_, isCompact_singleton.image
          continuous_inl⟩ hx
        exact (isOpenMap_inl _ (MetricFan.isOpen_singleton_pt m n)).mem_nhds ⟨_, rfl, rfl⟩
    · obtain ⟨K, hK, hy⟩ := exists_compact_mem_nhds y
      exact absurd ⟨Sum.inr '' K, isOpenMap_inr.image_mem_nhds hy, hK.image continuous_inr⟩ hx

/-- The sum of the metric fan and `[0, ω^ω]` has the homeomorphism fixed-point property. -/
theorem metricFan_sum_omegaToOmega_hfpp : HomeomorphismFixedPointProperty
    (MetricFan ⊕ Set.Iio SmallPropertySetWitnesses.omegaToOmegaSuccessor) :=
  have := OrdinalSpace.compactSpace SmallPropertySetWitnesses.omegaToOmega_not_limit
  metricFan_sum_hfpp

/-- A nonempty countable first factor preserves the cardinality `ℵ₁`. -/
theorem alephOne_countable_prod {X : Type u} {Y : Type v} (k : Countable X) (h : #Y = ℵ₁) :
    IsEmpty X ∨ #(X × Y) = ℵ₁ := by
  refine (CardinalityAlephOne.prod_countable h k).imp_right fun h' ↦ ?_
  rw [mk_prod, ← h', mk_prod, mul_comm]

/-- A slice of a product with a discrete first factor is an open copy of the second factor, so
local injective path connectedness passes to the second factor. -/
theorem locallyInjectivelyPathConnected_of_discrete_prod {X Y : Type*} [TopologicalSpace X]
    [TopologicalSpace Y] [DiscreteTopology X] [Nonempty X]
    [LocallyInjectivelyPathConnectedSpace (X × Y)] : LocallyInjectivelyPathConnectedSpace Y := by
  let d := Classical.arbitrary X
  have he : IsOpenEmbedding fun y : Y ↦ (d, y) :=
    ⟨isEmbedding_prodMkRight d, by
      convert (isOpen_discrete ({d} : Set X)).prod (isOpen_univ (X := Y)) using 1
      ext z
      simp [eq_comm, Prod.ext_iff]⟩
  refine ⟨fun y U hU hy ↦ ?_⟩
  obtain ⟨V, hV, hyV, hVU, hi⟩ := LocallyInjectivelyPathConnectedSpace.exists_open (d, y)
    ((fun y : Y ↦ (d, y)) '' U) (he.isOpenMap U hU) ⟨y, hy, rfl⟩
  have hsub : (fun y : Y ↦ (d, y)) ⁻¹' V ⊆ U := fun z hz ↦ by
    obtain ⟨w, hw, hwz⟩ := hVU hz
    exact he.injective hwz ▸ hw
  refine ⟨_, hV.preimage he.continuous, hyV, hsub, ?_⟩
  refine (Homeomorph.injectivelyPathConnectedSpace_iff (he.isEmbedding.homeomorphImage _)).mpr ?_
  rwa [image_preimage_eq_of_subset (hVU.trans (image_subset_range _ _))]

namespace DiscreteAlephTwo

/-- The set of ordinals less than `ω₂` with the discrete topology. -/
abbrev Space := WithDiscreteTopology (InitialOrdinal (aleph 2))

private theorem mk_eq : #Space = #(InitialOrdinal (aleph 2)) := mk_congr (WithTopology.equiv _ ⊥)

/-- The space is uncountable. -/
theorem uncountable : Uncountable Space := by
  rw [← aleph0_lt_mk_iff, mk_eq, InitialOrdinal.cardinality, ← aleph_zero]
  exact aleph_lt_aleph.mpr two_pos

/-- The cardinality differs from `ℵ₁`. -/
theorem ne_aleph_one : #Space ≠ ℵ₁ := mk_eq ▸ InitialOrdinal.aleph_two_ne_aleph_one

/-- The cardinality is at most `2 ^ 𝔠`. -/
theorem le_power : #Space ≤ 2 ^ 𝔠 := mk_eq ▸ InitialOrdinal.aleph_two_le_power

/-- The cardinality is less than the continuum if `ℵ₂ < 𝔠`. -/
theorem lt (h : (aleph 2 : Cardinal.{0}) < 𝔠) : #Space < 𝔠 :=
  mk_eq ▸ InitialOrdinal.aleph_two_lt h

/-- The cardinality is not less than the continuum if `𝔠 ≤ ℵ₂`. -/
theorem not_lt (h : ¬ (aleph 2 : Cardinal.{0}) < 𝔠) : ¬ #Space < 𝔠 :=
  mk_eq ▸ InitialOrdinal.aleph_two_not_lt h

/-- The cardinality exceeds the continuum under the continuum hypothesis. -/
theorem not_le_of_ch (h : (𝔠 : Cardinal.{0}) = ℵ₁) : ¬ #Space ≤ 𝔠 :=
  mk_eq ▸ InitialOrdinal.aleph_two_not_le_of_ch h

/-- The cardinality is at most the continuum if the continuum hypothesis fails. -/
theorem le_of_not_ch (h : ¬ (𝔠 : Cardinal.{0}) = ℵ₁) : #Space ≤ 𝔠 :=
  mk_eq ▸ InitialOrdinal.aleph_two_le_of_not_ch h

/-- The cardinality is `2 ^ 𝔠` under the generalized continuum hypothesis. -/
theorem not_lt_of_gch (h : Cardinals.GCH.{u}) : ¬ #Space < 2 ^ 𝔠 :=
  mk_eq ▸ InitialOrdinal.aleph_two_not_lt_of_gch h

/-- The cardinality is less than `2 ^ 𝔠` if `ℵ_ω ≤ 2 ^ 𝔠`. -/
theorem lt_power (h : aleph.{0} Ordinal.omega0 ≤ 2 ^ 𝔠) : #Space < 2 ^ 𝔠 :=
  mk_eq ▸ InitialOrdinal.aleph_two_lt_power h

end DiscreteAlephTwo

/-- If a measurable cardinal exists, then for every nonempty set `B` there is a set `A` of at least
measurable cardinality such that both products of one of the two sets with the discrete topology and
the other with the indiscrete topology are homogeneous partition spaces above the measurable
cardinal. -/
theorem BelowMeasurable.exists_blocks (h : ∃ A : Type, MeasurableSize A) (B : Type) [Nonempty B] :
    ∃ A : Type, ¬ BelowMeasurable A ∧
      (PartitionTopologySpace (WithTopology B ⊥ × WithTopology A ⊤) ∧
        HomogeneousSpace (WithTopology B ⊥ × WithTopology A ⊤) ∧
        ¬ BelowMeasurable (WithTopology B ⊥ × WithTopology A ⊤)) ∧
      PartitionTopologySpace (WithTopology A ⊥ × WithTopology B ⊤) ∧
        HomogeneousSpace (WithTopology A ⊥ × WithTopology B ⊤) ∧
        ¬ BelowMeasurable (WithTopology A ⊥ × WithTopology B ⊤) := by
  obtain ⟨A, hA⟩ := h
  have hb : Nonempty (WithTopology B ⊥) := (WithTopology.equiv B ⊥).nonempty
  have hb' : Nonempty (WithTopology B ⊤) := (WithTopology.equiv B ⊤).nonempty
  have hd (Z : Type) : HomogeneousSpace (WithTopology Z ⊥) := by
    classical
    exact ⟨fun x y ↦ ⟨(Equiv.swap x y).toHomeomorph fun s ↦ by simp, Equiv.swap_apply_left x y⟩⟩
  have hi (Z : Type) : HomogeneousSpace (WithTopology Z ⊤) := by
    classical
    exact ⟨fun x y ↦ ⟨⟨Equiv.swap x y, continuous_of_indiscreteTopology,
      continuous_of_indiscreteTopology⟩, Equiv.swap_apply_left x y⟩⟩
  have pd (Z : Type) : PartitionTopologySpace (WithTopology Z ⊥) := .of_discrete
  have pi (Z : Type) : PartitionTopologySpace (WithTopology Z ⊤) := .of_indiscrete
  refine ⟨A, hA.not_below, ⟨.prod, PolishSpaces.prod_homogeneous, fun h ↦ hA.not_below ?_⟩,
    .prod, PolishSpaces.prod_homogeneous, fun h ↦ hA.not_below ?_⟩
  · refine of_injective (f := fun a ↦ (Classical.arbitrary _, (WithTopology.equiv A ⊤).symm a))
      (fun a b hab ↦ ?_) h
    simpa using hab
  · refine of_injective (f := fun a ↦ ((WithTopology.equiv A ⊥).symm a, Classical.arbitrary _))
      (fun a b hab ↦ ?_) h
    simpa using hab

end TopologyByExample
