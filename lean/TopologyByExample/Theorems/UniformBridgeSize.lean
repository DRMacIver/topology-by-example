/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.AmalgamBouquetValues

/-!
# The cardinality of the uniform metric bridge tree and of its bouquets

The uniform metric bridge tree is built over an index set of cardinality `ℵ₁` and has exactly
`2 ^ ℵ₁` points. So has every bouquet of copies of it over a nonempty base with at most `𝔠` points.
Whether such a space has cardinality `𝔠` is therefore the question whether `2 ^ ℵ₁ = 𝔠`.

## Main results

* `TopologyByExample.MetricBridge.cardinality_uniform`
* `TopologyByExample.MetricBridge.sharpUniform_cardinality`
* `TopologyByExample.LiphamUniformPort.cardinality`

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

open Set Topology TopologicalSpace Function
open Cardinal hiding univ

namespace TopologyByExample

/-- `𝔠 ≤ 2 ^ ℵ₁`. -/
theorem continuum_le_two_pow_aleph_one : 𝔠 ≤ (2 : Cardinal.{0}) ^ aleph 1 := by
  rw [← two_power_aleph0]
  exact power_le_power_left two_ne_zero (aleph0_le_aleph 1)

namespace MetricBridge

open FanBridgeTree BiconnectedBridge FanTests SequentialBridge
open PrunedFan (Scale)

private theorem mk_index : #I = aleph 1 := by
  change #(OmegaOne × ℕ) = aleph 1
  rw [mk_prod, lift_id, lift_id, mk_nat, OrdinalCardinalities.omegaOne]
  exact mul_aleph0_eq (aleph0_le_aleph 1)

/-- The index set of the uniform tree, with the exponent `ℵ₁` in the size bound. -/
@[instance_reducible]
private def smallScale : Scale I where
  seq := Scale.seq
  exponent := #I
  lower := le_rfl
  upper := SmallFanTree.bound
  Label := Set I
  card := mk_set
  code := by
    have h : Nonempty (I ↪ ℝ) := by
      rw [← Cardinal.le_def, mk_real]
      exact SmallFanTree.bound
    exact ⟨fun s ↦ {(fun i ↦ {h.some i}) '' s}, fun s t h' ↦
      image_injective.mpr (fun i j hij ↦ h.some.injective (singleton_injective hij))
        (singleton_injective h')⟩

private theorem defect_singleton (D : Set I) :
    Defect (({D} : Set (Set I)).boolIndicator) := by
  obtain ⟨E, hE⟩ := (toFinite ({D, Dᶜ} : Set (Set I))).exists_notMem
  simp only [mem_insert_iff, mem_singleton_iff, not_or] at hE
  refine ⟨E, ?_⟩
  have he : Eᶜ ≠ D := fun h ↦ hE.2 (by rw [← h, compl_compl])
  exact ((notMem_iff_boolIndicator ({D} : Set (Set I)) _).mp hE.1).trans
    ((notMem_iff_boolIndicator ({D} : Set (Set I)) _).mp he).symm

private theorem singleton_mem_core (D : Set I) :
    ({D} : Set (Set I)).boolIndicator ∈ SmallBridgeCube.core (system I) := by
  let : MeasurableSpace (Set I) := SmallBridgeCube.masks (system I)
  let : MeasurableSingletonClass (Set I) := SmallBridgeCube.atomic (system I)
  change MeasurableSet {i | ({D} : Set (Set I)).boolIndicator i = true}
  simp [← mem_iff_boolIndicator]

private theorem le_uniform : #(Set I) ≤ #Uniform := by
  let f (D : Set I) : Uniform :=
    ⟨.child (.apex (LiphamBouquet.index (system I))) ⟨_, defect_singleton D⟩, trivial,
      singleton_mem_core D⟩
  refine mk_le_of_injective (f := f) fun D E h ↦ ?_
  have hval := congrArg Subtype.val h
  simp only [f, MetricTree.child.injEq] at hval
  have he : ({D} : Set (Set I)).boolIndicator = ({E} : Set (Set I)).boolIndicator :=
    congrArg Subtype.val hval.2
  exact (show D ∈ ({E} : Set (Set I)) from (mem_iff_boolIndicator _ _).mpr
    ((congrFun he D).symm.trans ((mem_iff_boolIndicator _ _).mp rfl)))

/-- The uniform metric bridge tree has exactly `2 ^ ℵ₁` points. -/
theorem cardinality_uniform : #Uniform = 2 ^ aleph 1 := by
  refine le_antisymm ?_ ?_
  · have h := @size_le I _ _ smallScale
    exact h.trans_eq (congrArg (2 ^ ·) mk_index)
  · rw [← mk_index, ← mk_set]
    exact le_uniform

/-- The uniform metric bridge tree has cardinality `𝔠` if `2 ^ ℵ₁ = 𝔠`. -/
theorem uniform_cardinality_continuum (h : (2 : Cardinal.{0}) ^ aleph 1 = 𝔠) : #Uniform = 𝔠 :=
  cardinality_uniform.trans h

/-- The uniform metric bridge tree does not have cardinality `𝔠` if `2 ^ ℵ₁ ≠ 𝔠`. -/
theorem uniform_not_cardinality_continuum (h : ¬(2 : Cardinal.{0}) ^ aleph 1 = 𝔠) :
    ¬#Uniform = 𝔠 := fun h' ↦ h (cardinality_uniform.symm.trans h')

variable (B : Type) [Nonempty B]

/-- The sharp bouquet of the uniform metric bridge tree over a nonempty base with at most `𝔠`
points has exactly `2 ^ ℵ₁` points. -/
theorem sharpUniform_cardinality (h : #B ≤ 𝔠) : #(SharpUniformPlain B) = 2 ^ aleph 1 := by
  have hB := h.trans continuum_le_two_pow_aleph_one
  refine le_antisymm ?_ ?_
  · have hs : Surjective fun a : B × Uniform ↦ SharpBouquet.copy B (LiphamBouquet.port uFrame)
        (SharpBouquet.secondPort uFrame) false a.1 a.2 := fun x ↦ by
      obtain ⟨b, y, rfl⟩ := SharpBouquet.exists_copy B _ _ false x
      exact ⟨(b, y), rfl⟩
    refine (mk_le_of_surjective hs).trans ?_
    rw [mk_prod, lift_id, lift_id, cardinality_uniform]
    exact (mul_le_mul' hB le_rfl).trans_eq
      (mul_eq_self (aleph0_le_continuum.trans continuum_le_two_pow_aleph_one))
  · rw [← cardinality_uniform]
    exact mk_le_of_injective
      (SharpBouquet.injective_copy B _ _ false (Classical.arbitrary B))

/-- The sharp uniform bouquet over a nonempty base with at most `𝔠` points does not have fewer than
`𝔠` points. -/
theorem sharpUniform_not_cardinality_lt (h : #B ≤ 𝔠) : ¬#(SharpUniformPlain B) < 𝔠 := by
  rw [sharpUniform_cardinality B h]
  exact continuum_le_two_pow_aleph_one.not_gt

/-- If `2 ^ ℵ₁ = 𝔠`, the sharp uniform bouquet over a nonempty base with at most `𝔠` points has
cardinality `𝔠`. -/
theorem sharpUniform_cardinality_continuum (h : #B ≤ 𝔠) (hc : (2 : Cardinal.{0}) ^ aleph 1 = 𝔠) :
    #(SharpUniformPlain B) = 𝔠 := (sharpUniform_cardinality B h).trans hc

/-- If `2 ^ ℵ₁ ≠ 𝔠`, the sharp uniform bouquet over a nonempty base with at most `𝔠` points does
not have cardinality `𝔠`. -/
theorem sharpUniform_not_cardinality_continuum (h : #B ≤ 𝔠)
    (hc : ¬(2 : Cardinal.{0}) ^ aleph 1 = 𝔠) : ¬#(SharpUniformPlain B) = 𝔠 := fun h' ↦
  hc ((sharpUniform_cardinality B h).symm.trans h')

end MetricBridge

namespace LiphamUniformPort

open PortBouquet MetricBridge LiphamBouquet

variable (B : Type) [Nonempty B]

/-- The port bouquet of the uniform metric bridge tree over a nonempty base with at most `𝔠` points
has exactly `2 ^ ℵ₁` points. -/
theorem cardinality (h : #B ≤ 𝔠) : #(Over B) = 2 ^ aleph 1 := by
  have hB := h.trans continuum_le_two_pow_aleph_one
  refine le_antisymm ?_ ?_
  · have hs : Surjective fun a : B × Uniform ↦ copy B (port uFrame) a.1 a.2 := fun x ↦ by
      obtain ⟨b, y, rfl⟩ := exists_copy B (port uFrame) x
      exact ⟨(b, y), rfl⟩
    refine (mk_le_of_surjective hs).trans ?_
    rw [mk_prod, lift_id, lift_id, cardinality_uniform]
    exact (mul_le_mul' hB le_rfl).trans_eq
      (mul_eq_self (aleph0_le_continuum.trans continuum_le_two_pow_aleph_one))
  · rw [← cardinality_uniform]
    exact mk_le_of_injective (injective_copy B (port uFrame) (Classical.arbitrary B))

/-- The port bouquet of the uniform tree over a nonempty base with at most `𝔠` points does not have
fewer than `𝔠` points. -/
theorem not_cardinality_lt (h : #B ≤ 𝔠) : ¬#(Over B) < 𝔠 := by
  rw [cardinality B h]
  exact continuum_le_two_pow_aleph_one.not_gt

/-- The port bouquet of the uniform tree over a nonempty base with at most `𝔠` points has at most
`2 ^ 𝔠` points. -/
theorem cardinality_le (h : #B ≤ 𝔠) : #(Over B) ≤ 2 ^ 𝔠 := by
  rw [cardinality B h]
  exact power_le_power_left two_ne_zero aleph_one_le_continuum

/-- If `2 ^ ℵ₁ = 𝔠`, the port bouquet of the uniform tree over a nonempty base with at most `𝔠`
points has cardinality `𝔠`. -/
theorem cardinality_continuum (h : #B ≤ 𝔠) (hc : (2 : Cardinal.{0}) ^ aleph 1 = 𝔠) :
    #(Over B) = 𝔠 := (cardinality B h).trans hc

/-- If `2 ^ ℵ₁ ≠ 𝔠`, the port bouquet of the uniform tree over a nonempty base with at most `𝔠`
points does not have cardinality `𝔠`. -/
theorem not_cardinality_continuum (h : #B ≤ 𝔠) (hc : ¬(2 : Cardinal.{0}) ^ aleph 1 = 𝔠) :
    ¬#(Over B) = 𝔠 := fun h' ↦ hc ((cardinality B h).symm.trans h')

end LiphamUniformPort

end TopologyByExample
