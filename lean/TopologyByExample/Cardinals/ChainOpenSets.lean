/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.OpenSetCount
public import TopologyByExample.Theorems.CountableChainSpaces
import TopologyByExample.Theorems.CountableChainOrders
import Mathlib.Tactic.TypeStar

/-!
# Counting opens in chains

Quasi-sobriety codes proper opens of a hereditarily connected space by
points. In an Alexandrov chain the fixed-point property supplies endpoints
on at least one side of each cut. Finiteness of intervals within orbits
also bounds the number of cuts when there are only finitely many orbits.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Cardinal hiding univ
open Set Topology TopologicalSpace

namespace TopologyByExample.Cardinals

universe u

variable {X : Type u} [TopologicalSpace X]

private theorem openSetCount_le_of_cover {s t : Set (Set X)} (hs : #s ≤ card X)
    (ht : #t ≤ card X) (h : ∀ U : Set X, IsOpen U → U ∈ s ∪ t) : openSetCount X ≤ card X := by
  rw [openSetCount, mk_opens]
  refine max_le (aleph0_le_card X) ((mk_le_mk_of_subset (show {U : Set X | IsOpen U} ⊆ s ∪ t
    from fun U hu ↦ h U hu)).trans ?_)
  exact (mk_union_le _ _).trans ((add_le_add hs ht).trans_eq (add_eq_self (aleph0_le_card X)))

/-- Every proper open is the complement of a singleton closure. -/
theorem openSetCount_le_card_of_quasiSober (X : Type u) [TopologicalSpace X]
    [HereditarilyConnectedSpace X] [QuasiSober X] : openSetCount X ≤ card X := by
  let f : X → Set X := fun x ↦ (closure {x})ᶜ
  have h : #({univ} : Set (Set X)) ≤ card X :=
    (le_aleph0_iff_set_countable.mpr (countable_singleton _)).trans (aleph0_le_card X)
  refine openSetCount_le_of_cover h ((mk_range_le (f := f)).trans (mk_le_card X)) ?_
  intro U hU
  by_cases hu : U = univ
  · exact Or.inl hu
  have hi : IsIrreducible Uᶜ := by
    refine ⟨nonempty_compl.mpr hu, fun V W hv hw ⟨x, hx, hxv⟩ ⟨y, hy, hyw⟩ ↦ ?_⟩
    rcases HereditarilyConnectedSpace.subset_or_subset hv hw with h | h
    · exact ⟨x, hx, hxv, h hxv⟩
    · exact ⟨y, hy, h hyw, hyw⟩
  obtain ⟨x, hx⟩ := QuasiSober.sober hi hU.isClosed_compl
  exact Or.inr ⟨x, by simp only [f, hx.def, compl_compl]⟩

/-- Every upper set in a chain with the fixed-point property is a ray. -/
theorem openSetCount_le_card_of_fixedPoint (X : Type u) [TopologicalSpace X]
    [HereditarilyConnectedSpace X] [T0Space X] [AlexandrovDiscrete X] [FixedPointProperty X] :
    openSetCount X ≤ card X := by
  obtain ⟨_, hX, -⟩ := ChainSpace.exists_linearOrder X
  refine openSetCount_le_of_cover ((mk_range_le (f := Ioi)).trans (mk_le_card X))
    ((mk_range_le (f := Ici)).trans (mk_le_card X)) ?_
  intro U hU
  have hu := (hX U).mp hU
  by_contra hn
  refine ChainSpace.not_fixedPointProperty_of_gap hX hu.compl ?_ ?_ inferInstance
  · intro x hx
    by_contra! hm
    apply hn
    left
    refine ⟨x, Subset.antisymm (fun y hy ↦ ?_) (fun y hy ↦ ?_)⟩
    · exact by_contra fun he ↦ hy.not_ge (hm y he)
    · exact lt_of_not_ge fun he ↦ hx (hu he hy)
  · intro x hx
    have hx' : x ∈ U := not_not.mp hx
    by_contra! hm
    apply hn
    right
    exact ⟨x, Subset.antisymm (fun _ hy ↦ hu hy hx') (fun y hy ↦ hm y (not_not.mpr hy))⟩

private theorem countable_of_bound [Countable X] (h : openSetCount X ≤ card X) :
    CountablyManyOpenSets X :=
  openSetCount_eq_aleph0_iff.mp ((h.trans (card_eq_aleph0_iff.mpr inferInstance).le).antisymm
    (aleph0_le_openSetCount X))

variable [HereditarilyConnectedSpace X]

/-- Countable quasi-sober hereditarily connected spaces have countably many opens. -/
theorem countablyManyOpenSets_of_quasiSober [Countable X] [QuasiSober X] :
    CountablyManyOpenSets X :=
  countable_of_bound (openSetCount_le_card_of_quasiSober X)

/-- Countable Alexandrov chains with the fixed-point property have countably many opens. -/
theorem countablyManyOpenSets_of_fixedPoint [Countable X] [T0Space X] [AlexandrovDiscrete X]
    [FixedPointProperty X] : CountablyManyOpenSets X :=
  countable_of_bound (openSetCount_le_card_of_fixedPoint X)

open CountableChain in
/-- With finitely many orbits and countably many automorphisms, a countable chain has
only countably many upper sets. Either such a set consists of whole orbits or it has
a least member. -/
theorem countablyManyOpenSets_of_finiteOrbits [Countable X] [T0Space X] [AlexandrovDiscrete X]
    [CountableHomeomorphismGroup X] [FinitelyManyOrbitsSpace X] : CountablyManyOpenSets X := by
  obtain ⟨_, hX, -, -, e⟩ := ChainSpace.exists_linearOrder X
  have hc : Countable (X ≃o X) := by
    have := CountableHomeomorphismGroup.out (X := X)
    choose F hF using fun g : X ≃o X ↦ (e g).mpr ⟨g, rfl⟩
    refine Function.Injective.countable (f := F) fun g g' h ↦ ?_
    exact DFunLike.coe_injective ((hF g).symm.trans (h ▸ hF g'))
  obtain ⟨S, hS, h⟩ := finitelyManyOrbitsSpace_iff_exists_finite_set.mp
    (inferInstance : FinitelyManyOrbitsSpace X)
  have ho (x : X) : ∃ s ∈ S, x ∈ orbit s := by
    obtain ⟨s, hs, k, rfl⟩ := h x
    obtain ⟨g, hg⟩ := (e k).mp ⟨k, rfl⟩
    exact ⟨s, hs, g, congrFun hg s⟩
  rw [CountablyManyOpenSets, ← mk_le_aleph0_iff, mk_opens, le_aleph0_iff_set_countable]
  let F (T : Set X) := ⋃ s ∈ T, orbit s
  refine ((hS.powerset.countable.image F).union (countable_range Ici)).mono ?_
  intro U hU
  have hu := (hX U).mp hU
  let T := {s ∈ S | ∃ y ∈ orbit s, y ∈ U}
  by_cases hsub : F T ⊆ U
  · left
    refine ⟨T, fun _ hs ↦ hs.1, Subset.antisymm hsub ?_⟩
    intro y hy
    obtain ⟨s, hs, hys⟩ := ho y
    exact mem_biUnion (show s ∈ T from ⟨hs, y, hys, hy⟩) hys
  obtain ⟨x, hxt, hx⟩ := Set.not_subset.mp hsub
  obtain ⟨s, ⟨-, y, hys, hy⟩, hxs⟩ := mem_iUnion₂.mp hxt
  have hlow (z : X) (hz : z ∈ U) : x ≤ z := le_of_not_gt fun hzx ↦ hx (hu hzx.le hz)
  have hfin := (finite_Icc_of_mem_orbit hS ho hxs hys).inter_of_left U
  obtain ⟨a, ⟨ha, hau⟩, hmin⟩ := (Icc x y ∩ U).exists_min_image id hfin
    ⟨y, ⟨hlow y hy, le_rfl⟩, hy⟩
  right
  refine ⟨a, Subset.antisymm (fun _ hz ↦ hu hz hau) ?_⟩
  intro z hz
  rcases le_total z y with hzy | hyz
  · exact hmin z ⟨⟨hlow z hz, hzy⟩, hz⟩
  · exact ha.2.trans hyz

end TopologyByExample.Cardinals
