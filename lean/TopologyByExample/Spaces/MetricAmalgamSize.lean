/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LiphamAmalgamWitnesses
public import TopologyByExample.Theorems.NormalDimension

/-!
# The cardinality of the complete metric amalgam

The complete metric amalgam is glued from repeated copies of thin pieces indexed by the Cantor
parametrisations of the planar carrier. A parametrisation is determined by a continuous map from
the Cantor set to a separable metrizable space, so there are at most `𝔠` of them, and each piece
has at most `𝔠` points.

## Main results

* `TopologyByExample.MetricZFC.cardinality_amalgam`: the amalgam has cardinality `𝔠`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace
open Cardinal hiding univ

namespace TopologyByExample

namespace MetricZFC

open Conj5Carrier Conj5ThinSeed MillerPlane MetricAmalgam

private theorem mk_continuousMap_le {X Y : Type} [TopologicalSpace X] [SeparableSpace X]
    [TopologicalSpace Y] [T2Space Y] (hY : #Y ≤ 𝔠) : #C(X, Y) ≤ 𝔠 := by
  obtain ⟨s, hs, hd⟩ := exists_countable_dense X
  have := hs.to_subtype
  have hi : Function.Injective fun (f : C(X, Y)) (x : s) ↦ f x := fun f g h ↦
    ContinuousMap.coe_injective (Continuous.ext_on hd f.continuous g.continuous
      fun x hx ↦ congrFun h ⟨x, hx⟩)
  calc #C(X, Y) ≤ #(s → Y) := mk_le_of_injective hi
    _ = #Y ^ #s := by simp
    _ ≤ 𝔠 ^ ℵ₀ := (power_le_power_right hY).trans
      (power_le_power_left continuum_ne_zero mk_le_aleph0)
    _ = 𝔠 := continuum_power_aleph0

private theorem mk_metric_le {X : Type} [TopologicalSpace X] [SecondCountableTopology X]
    [T0Space X] : #X ≤ 𝔠 := cardinal_mk_le_continuum_of_secondCountable_t0

private theorem mk_parametrization_le {d : StripData} {D M : Set carrier} :
    #(Parametrization d D M) ≤ 𝔠 := by
  let f : Parametrization d D M → C(Horizontal, carrier) := fun P ↦
    ⟨fun x ↦ (P.homeomorph x).val, continuous_subtypeVal.comp P.homeomorph.continuous⟩
  have hr (P : Parametrization d D M) : range (f P) = P.piece.points := by
    ext x
    constructor
    · rintro ⟨y, rfl⟩
      exact (P.homeomorph y).property
    · intro hx
      exact ⟨P.homeomorph.symm ⟨x, hx⟩, by simp [f]⟩
  have hi : Function.Injective f := fun P Q h ↦ by
    have hp : P.piece.points = Q.piece.points := by rw [← hr, ← hr, h]
    obtain ⟨⟨s, _⟩, _, e, _⟩ := P
    obtain ⟨⟨t, _⟩, _, e', _⟩ := Q
    obtain rfl : s = t := hp
    obtain rfl : e = e' := Homeomorph.ext fun x ↦ Subtype.ext (DFunLike.congr_fun h x)
    rfl
  have : CompactSpace Horizontal := isCompact_iff_compactSpace.mp isCompact_cantorSet
  exact (mk_le_of_injective hi).trans (mk_continuousMap_le mk_metric_le)

private theorem mk_piece_le {d : StripData} {D M : Set carrier} (P : Parametrization d D M) :
    #(Conj5CompletePieces.Space P) ≤ 𝔠 := by
  rw [mk_congr UnitSum.homeomorph.toEquiv, mk_sum, lift_id, lift_id,
    mk_congr (Conj5CompletePieces.normalizedHomeomorph P).toEquiv, mk_congr DiscreteCore.equiv]
  exact (add_le_add mk_metric_le mk_metric_le).trans (add_eq_self aleph0_le_continuum).le

/-- The complete metric amalgam has the cardinality of the continuum. -/
theorem cardinality_amalgam : #Amalgam = 𝔠 := by
  refine le_antisymm ?_ (not_lt.mp fun h ↦ ?_)
  · let i := Complete.isometry_port plan
    have hs : Function.Surjective
        fun x : Σ j, Complete.Piece plan j ↦ ofPiece (Complete.port plan) i x.1 x.2 := fun x ↦ by
      obtain ⟨j, y, hy⟩ := exists_piece (Complete.port plan) i x
      exact ⟨⟨j, y⟩, hy⟩
    calc #Amalgam ≤ #(Σ j, Complete.Piece plan j) := mk_le_of_surjective hs
      _ ≤ sum fun _ : Complete.Copies plan ↦ 𝔠 := by
        rw [mk_sigma]
        exact sum_le_sum _ _ fun j ↦ mk_piece_le j.1
      _ = #(Complete.Copies plan) * 𝔠 := by simp
      _ ≤ 𝔠 * 𝔠 * 𝔠 := by
        refine mul_le_mul_left ?_ _
        rw [mk_prod, lift_id, lift_id, mk_real]
        exact mul_le_mul_left mk_parametrization_le _
      _ = 𝔠 := by rw [mul_eq_self aleph0_le_continuum, mul_eq_self aleph0_le_continuum]
  · have := PolishSpaces.zeroDimensional_of_completelyRegular_small (X := Amalgam) h
    have := indiscreteTopology_of_preconnectedSpace (X := Amalgam)
    have : CompactSpace Amalgam := inferInstance
    exact LiphamDoubled.amalgam_not_lindelofSpace inferInstance

end MetricZFC

end TopologyByExample
