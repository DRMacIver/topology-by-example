/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CofiniteProfiles
public import TopologyByExample.Theorems.GridProperties
import all TopologyByExample.Theorems.CofiniteProfiles
import TopologyByExample.Theorems.DendriteWeak
import TopologyByExample.Theorems.ForcingBaseTwin092

/-!
# Paths and dense sets in small spaces

* A countable, countable dense homogeneous space is discrete.
* Under Martin's axiom for `σ`-centred posets, every path in a `T₁` space with fewer than
  continuum many points is constant.
* If the unit interval is not a union of `ℵ₁` disjoint nonempty closed sets, every path in a `T₁`
  space with at most `ℵ₁` points is constant.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology Cardinal unitInterval

namespace TopologyByExample.SmallSpaces

/-- A countable space that is countable dense homogeneous is discrete. -/
theorem discreteTopology_of_countable {X : Type*} [TopologicalSpace X] [Countable X]
    [CountableDenseHomogeneousSpace X] : DiscreteTopology X := by
  refine discreteTopology_iff_isOpen_singleton.mpr fun x ↦ ?_
  by_contra hx
  have hd : Dense ({x}ᶜ : Set X) := by
    refine dense_iff_inter_open.mpr fun U hU ⟨y, hy⟩ ↦ ?_
    by_contra h
    have hs : U ⊆ {x} := fun z hz ↦ by_contra fun hzx ↦ h ⟨z, hz, hzx⟩
    exact hx ((subset_singleton_iff_eq.mp hs).resolve_left (nonempty_iff_ne_empty'.mp ⟨y, hy⟩) ▸ hU)
  obtain ⟨e, he⟩ := CountableDenseHomogeneousSpace.out Set.univ ({x}ᶜ : Set X) (to_countable _)
    dense_univ (to_countable _) hd
  rw [image_univ, e.surjective.range_eq] at he
  exact (he ▸ mem_univ x : x ∈ ({x}ᶜ : Set X)) rfl

/-- Under Martin's axiom for `σ`-centred posets every path in a `T₁` space with fewer than
continuum many points is constant. -/
theorem totallyPathDisconnected {X : Type*} [TopologicalSpace X] [T1Space X]
    (hMA : SetTheory.MartinsAxiomSigmaCentredFull) (h : #X < 𝔠) :
    TotallyPathDisconnectedSpace X := by
  have : HasCofiniteTopology (_root_.CofiniteTopology X) := HasCofiniteTopology.canonical
  have hY := HasCofiniteTopology.totallyPathDisconnected (X := _root_.CofiniteTopology X) hMA
    ((mk_congr (_root_.CofiniteTopology.of (X := X))).symm.trans_lt h)
  have hc : Continuous (_root_.CofiniteTopology.of (X := X)) := CofiniteTopology.continuous_of
  exact ⟨fun x y hxy ↦ _root_.CofiniteTopology.of.injective (hY.eq_of_joined _ _ (hxy.map hc))⟩

/-- If the unit interval does not split into `ℵ₁` disjoint nonempty closed sets, every path in a
`T₁` space with at most `ℵ₁` points is constant. -/
theorem totallyPathDisconnected_of_not_partition {X : Type*} [TopologicalSpace X] [T1Space X]
    (hp : ¬ IntervalAlephOnePartition) (h : #X ≤ ℵ₁) : TotallyPathDisconnectedSpace X := by
  refine ⟨fun x y ⟨γ⟩ ↦ ?_⟩
  by_cases hc : (range γ).Countable
  · have : Countable (range γ) := hc.to_subtype
    let δ : Path (⟨x, 0, γ.source⟩ : range γ) ⟨y, 1, γ.target⟩ :=
      { toFun := fun t ↦ ⟨γ t, mem_range_self t⟩
        continuous_toFun := γ.continuous.subtype_mk _
        source' := Subtype.ext γ.source
        target' := Subtype.ext γ.target }
    exact congrArg Subtype.val (Joined.eq_of_countable ⟨δ⟩)
  · refine (hp ⟨range fun z : range γ ↦ γ ⁻¹' {z.val}, ?_, ?_, ?_, ?_⟩).elim
    · have hi : Function.Injective fun z : range γ ↦ γ ⁻¹' {z.val} := by
        rintro ⟨_, s, rfl⟩ z hz
        have hs : s ∈ γ ⁻¹' {γ s} := rfl
        exact Subtype.ext ((Set.ext_iff.mp hz s).mp hs)
      have hle : #(range fun z : range γ ↦ γ ⁻¹' {z.val}) ≤ ℵ₁ := by
        have he := mk_range_eq_of_injective hi
        rw [lift_id'] at he
        exact lift_le_aleph_one.mp (he ▸ (mk_subtype_le _).trans h)
      refine hle.antisymm ?_
      rw [aleph_one_le_iff, ← not_le, mk_le_aleph0_iff]
      intro hr
      exact hc (countable_coe_iff.mp ((Equiv.ofInjective _ hi).countable_iff.mpr hr))
    · rintro _ ⟨⟨_, s, rfl⟩, rfl⟩
      exact ⟨isClosed_singleton.preimage γ.continuous, s, rfl⟩
    · rintro _ ⟨z, rfl⟩ _ ⟨w, rfl⟩ hzw
      refine disjoint_left.mpr fun t ht ht' ↦ hzw ?_
      have : z = w := Subtype.ext ((ht : γ t = z.val).symm.trans ht')
      rw [this]
    · exact eq_univ_of_forall fun t ↦ ⟨_, ⟨⟨γ t, mem_range_self t⟩, rfl⟩, rfl⟩

/-- If the unit interval does not split into `ℵ₁` disjoint nonempty closed sets, every path in a
`T₁` space with exactly `ℵ₁` points is constant. -/
theorem totallyPathDisconnected_of_mk_eq {X : Type*} [TopologicalSpace X] [T1Space X]
    (hp : ¬ IntervalAlephOnePartition) (h : #X = ℵ₁) : TotallyPathDisconnectedSpace X :=
  totallyPathDisconnected_of_not_partition hp h.le

end TopologyByExample.SmallSpaces
