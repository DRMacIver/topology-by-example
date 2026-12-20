/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.Dispersion.DisjointParts
import all TopologyByExample.Slices.Dispersion.Open
import all TopologyByExample.Theorems.LocalHomotopy
import TopologyByExample.Theorems.TinyBundle041
import TopologyByExample.Theorems.PolishSpacesCore
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Discrete summands of three cardinalities

Infinite discrete summands introduce infinitely generated degree-zero homology.
The singletons must occur in every basis and every π-base, so larger discrete
summands also allow two different failures of the basis bounds.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Cardinal

namespace TopologyByExample.Pilot

open LocalHomotopy PolishSpaces

variable {X : Type} [TopologicalSpace X] [DiscreteTopology X]

/-- Every cover of a discrete space is refined by the singleton cover. -/
theorem discrete_ultra : UltraparacompactSpace X := by
  constructor
  intro U _ hc
  let S := range (fun x : X ↦ ({x} : Set X))
  refine ⟨fun _ ↦ S, fun _ ↦ ⟨fun _ _ ↦ isOpen_discrete _, ?_, ?_⟩, ?_⟩
  · exact eq_univ_of_forall fun x ↦ mem_sUnion.mpr ⟨{x}, mem_range_self x, rfl⟩
  · rintro _ ⟨x, rfl⟩
    obtain ⟨u, hu, hx⟩ := Refinements.member hc x
    exact ⟨u, hu, singleton_subset_iff.mpr hx⟩
  · rintro x _ ⟨⟨y, rfl⟩, hxy⟩ _ ⟨⟨z, rfl⟩, hxz⟩
    rw [mem_singleton_iff] at hxy hxz
    rw [← hxy, ← hxz]

/-- Discrete weight is bounded by the continuum precisely for small enough carriers. -/
theorem discrete_weight_iff : WeightAtMostContinuum X ↔ #X ≤ 𝔠 := by
  refine ⟨?_, discrete_weight⟩
  rintro ⟨B, hb, hc⟩
  have hs (x : X) : {x} ∈ B := by
    obtain ⟨V, hv, hx, hvx⟩ := hb.isOpen_iff.mp (isOpen_discrete {x}) x rfl
    rwa [Subset.antisymm hvx (singleton_subset_iff.mpr hx)] at hv
  let f (x : X) : B := ⟨{x}, hs x⟩
  exact (mk_le_of_injective (f := f) fun _ _ h ↦
    singleton_injective (congrArg Subtype.val h)).trans hc

/-- The signs of an infinite discrete summand. -/
theorem discrete_sumPart [Infinite X] :
    SumPart X True True True (Countable X) False True True True True True True True (#X ≤ 𝔠) := by
  have : TotallyPathDisconnectedSpace X := by
    constructor
    rintro a b ⟨p⟩
    exact (isPreconnected_range p.continuous).subsingleton
      ⟨0, p.source⟩ ⟨1, p.target⟩
  have := discrete_ultra (X := X)
  refine ⟨inferInstance, iff_true_intro Alpha.firstCountable, iff_true_intro inferInstance,
    iff_true_intro zeroDimensional_countableDimensional, ?_,
    iff_false_intro (fun _ ↦ Infinite.not_finite
      (TotallyPathDisconnectedSpace.finite_of_finitelyGeneratedHomology (X := X))),
    iff_true_intro inferInstance, iff_true_intro inferInstance, iff_true_intro (semi_of_weak ?_),
    iff_true_intro strong_of_ultra, iff_true_intro subpara_of_ultra,
    iff_true_intro TotallyPathDisconnectedSpace.torsionFreeFundamentalGroupSpace,
    iff_true_intro TotallyPathDisconnectedSpace.trivialFirstHomologySpace, discrete_weight_iff⟩
  · exact ⟨fun _ ↦ separableSpace_iff_countable.mp CountablePiWeight.separable,
      fun _ ↦ CountablePiWeight.of_second⟩
  · intro x
    exact ⟨{x}, (isOpen_discrete _).mem_nhds rfl, inferInstance⟩

/-- Choose the empty set of failures, or a discrete summand of cardinality
ℵ₀, continuum, or the cardinality of its power set. -/
theorem chooseDiscrete {p g w : Prop} (hg : g → p) (hp : p → w) :
    SumMix True True True p g True True True True True True True w := by
  by_cases he : g
  · simpa only [he, hg he, hp (hg he)] using pointArcMix.sumMix
  by_cases hf : p
  · have hu := discrete_sumPart (X := ℕ)
    have hw : #ℕ ≤ 𝔠 := mk_nat.le.trans aleph0_le_continuum
    refine ⟨ℕ, inferInstance, ?_⟩
    simpa only [he, hf, hp hf, hw, iff_true_intro (inferInstance : Countable ℕ)] using hu
  have big (Z : Type) (hz : 𝔠 ≤ #Z) :
      SumMix True True True False False True True True True True True True (#Z ≤ 𝔠) := by
    let T := WithDiscreteTopology Z
    have heq : #T = #Z := mk_congr (WithTopology.equiv Z ⊥)
    have : Uncountable T := aleph0_lt_mk_iff.mp
      (aleph0_lt_continuum.trans_le (hz.trans heq.ge))
    refine ⟨T, inferInstance, ?_⟩
    simpa only [not_countable, heq] using discrete_sumPart (X := T)
  by_cases hw : w
  · simpa only [he, hf, hw, mk_real, le_refl] using big ℝ mk_real.ge
  have h : 𝔠 < #(Set ℝ) := by rw [mk_set, mk_real]; exact cantor _
  simpa only [he, hf, hw, h.not_ge] using big (Set ℝ) h.le

assert_standard_axioms chooseDiscrete

end TopologyByExample.Pilot
