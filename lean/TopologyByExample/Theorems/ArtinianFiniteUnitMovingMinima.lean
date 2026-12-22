/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianStabilizers
public import TopologyByExample.Theorems.ArtinianFiniteUnitMovingCut
import all TopologyByExample.Theorems.ArtinianFiniteUnitMovingCut
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.TypeStar

/-!
# Closed points moved by a homeomorphism

In an Artinian space with abelian homeomorphism group and no isolated
points, every closed point shares a generisation with its image. When
the image differs and the dimension is at most one, the two principal
open sets form a clopen union and the pair supplies a discrete kernel
on that union.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.AbelianHomeomorphismGroup

variable {X : Type*} [TopologicalSpace X] [ArtinianSpace X] [AbelianHomeomorphismGroup X]

private theorem common (hn : ¬ HasIsolatedPoint X) (e : X ≃ₜ X)
    (x : X) : ∃ z : X, z ⤳ x ∧ z ⤳ e x := by
  have : AlexandrovDiscrete X := ArtinianSpace.alexandrov
  obtain ⟨V, hsub, hv, ⟨z, hz⟩, ht⟩ := ArtinianSpace.exists_open_indiscrete
    (isOpen_nhdsKer (s := {x})) ⟨x, subset_nhdsKer (mem_singleton x)⟩
  obtain ⟨w, hw, hwz⟩ : ∃ w ∈ V, w ≠ z := by
    by_contra! hh
    exact hn ⟨z, show IsOpen ({z} : Set X) from
      (Subset.antisymm (show V ⊆ {z} from fun t h ↦ hh t h) (singleton_subset_iff.mpr hz)) ▸ hv⟩
  have hzw : Inseparable z w :=
    (indiscrete_iff_forall_inseparable.mp ht ⟨z, hz⟩ ⟨w, hw⟩).map continuous_subtypeVal
  have hzx := mem_nhdsKer_singleton.mp (hsub hz)
  exact ⟨z, hzx, (pair hwz hzw e).symm.specializes.trans (hzx.map e.continuous)⟩

/-- Every closed point is fixed if closed points with a common
generisation must coincide. -/
theorem hfpp_cwh [CollectionwiseHausdorffSpace X] [HasClosedPoint X]
    (hn : ¬ HasIsolatedPoint X) : HomeomorphismFixedPointProperty X := by
  obtain ⟨p, hp⟩ := HasClosedPoint.exists_isClosed (X := X)
  constructor
  intro e
  obtain ⟨z, h, k⟩ := common hn e p
  have he : IsClosed ({e p} : Set X) := by simpa using e.isClosedMap _ hp
  exact ⟨p, PointStabilizers.unique_closed he hp k h⟩

variable [DimAtMostOneSpace X]

omit [AbelianHomeomorphismGroup X] in
private theorem two_closed {p q y z : X} (hp : IsClosed ({p} : Set X))
    (hq : IsClosed ({q} : Set X)) (hne : p ≠ q)
    (hzp : z ⤳ p) (hzq : z ⤳ q) (hzy : z ⤳ y) : y ⤳ p ∨ y ⤳ q := by
  have : AlexandrovDiscrete X := ArtinianSpace.alexandrov
  let U : Fin 3 → Set X := ![nhdsKer {p}, nhdsKer {q}, {p, q}ᶜ]
  have ho (i : Fin 3) : IsOpen (U i) := by
    fin_cases i
    exacts [isOpen_nhdsKer, isOpen_nhdsKer, (hp.union hq).isOpen_compl]
  have hc : ⋃ i, U i = univ := by
    refine eq_univ_of_forall fun x ↦ mem_iUnion.mpr ?_
    by_cases h : x ∈ ({p, q} : Set X)
    · rcases h with rfl | rfl
      · exact ⟨0, subset_nhdsKer (mem_singleton x)⟩
      exact ⟨1, subset_nhdsKer (mem_singleton x)⟩
    exact ⟨2, h⟩
  obtain ⟨V, hv, hs, he, hd⟩ := DimAtMostOneSpace.out 3 U ho hc
  have cover (x : X) : ∃ i, x ∈ V i := mem_iUnion.mp (he.symm ▸ mem_univ x)
  obtain ⟨i, hi⟩ := cover p
  obtain ⟨j, hj⟩ := cover q
  obtain ⟨k, hk⟩ := cover y
  have i0 : i = 0 := by
    have h := hs i hi
    fin_cases i
    · rfl
    · exact (hne.symm ((mem_nhdsKer_singleton.mp h).mem_closed hp (mem_singleton p))).elim
    exact (h (Or.inl rfl)).elim
  have j1 : j = 1 := by
    have h := hs j hj
    fin_cases j
    · exact (hne ((mem_nhdsKer_singleton.mp h).mem_closed hq (mem_singleton q))).elim
    · rfl
    exact (h (Or.inr rfl)).elim
  subst i j
  have hz0 := hzp.mem_open (hv 0) hi
  have hz1 := hzq.mem_open (hv 1) hj
  fin_cases k
  · exact Or.inl (mem_nhdsKer_singleton.mp (hs _ hk))
  · exact Or.inr (mem_nhdsKer_singleton.mp (hs _ hk))
  exact ((hd z).not_gt ((two_lt_ncard_iff (toFinite _)).mpr
    ⟨0, 1, 2, hz0, hz1, hzy.mem_open (hv _) hk, by decide⟩)).elim

private theorem descend (hn : ¬ HasIsolatedPoint X) (e : X ≃ₜ X)
    {p x y : X} (hp : IsClosed ({p} : Set X)) (hne : p ≠ e p)
    (hxp : x ⤳ p) (hxy : x ⤳ y) : y ⤳ p ∨ y ⤳ e p := by
  obtain ⟨z, hzx, hze⟩ := common hn e x
  have hq : IsClosed ({e p} : Set X) := by simpa using e.isClosedMap _ hp
  exact two_closed hp hq hne (hzx.trans hxp) (hze.trans (hxp.map e.continuous)) (hzx.trans hxy)

/-- If a closed point is moved, it and its image form a closed
discrete kernel for every neighbourhood assignment. -/
theorem kernel_moving [PreconnectedSpace X] [HasClosedPoint X]
    (hn : ¬ HasIsolatedPoint X) (hf : ¬ HomeomorphismFixedPointProperty X) :
    VanDouwenDSpace X := by
  have : AlexandrovDiscrete X := ArtinianSpace.alexandrov
  obtain ⟨p, hp⟩ := HasClosedPoint.exists_isClosed (X := X)
  obtain ⟨e, hne⟩ : ∃ e : X ≃ₜ X, p ≠ e p := by
    by_contra! h
    exact hf ⟨fun f ↦ ⟨p, (h f).symm⟩⟩
  have hq : IsClosed ({e p} : Set X) := by simpa using e.isClosedMap _ hp
  let S := nhdsKer ({p} : Set X) ∪ nhdsKer ({e p} : Set X)
  have mem (z : X) : z ∈ S ↔ z ⤳ p ∨ z ⤳ e p :=
    or_congr mem_nhdsKer_singleton mem_nhdsKer_singleton
  have hc : IsClosed S := by
    rw [← isOpen_compl_iff]
    apply isOpen_iff_mem_nhds.mpr
    intro y hy
    apply Filter.mem_of_superset ((isOpen_nhdsKer (s := {y})).mem_nhds
      (subset_nhdsKer (mem_singleton y)))
    intro x hx h
    have hxy := mem_nhdsKer_singleton.mp hx
    apply hy
    apply (mem y).mpr
    rcases (mem x).mp h with h | h
    · exact descend hn e hp hne h hxy
    have inv : e p ≠ e.symm (e p) := by rwa [e.symm_apply_apply, ne_comm]
    simpa only [e.symm_apply_apply, or_comm] using descend hn e.symm hq inv h hxy
  have hu : S = univ :=
    (preconnectedSpace_iff_clopen.mp inferInstance S ⟨hc, isOpen_nhdsKer.union isOpen_nhdsKer⟩)
      |>.resolve_left (ne_empty_iff_nonempty.mpr ⟨p, Or.inl (subset_nhdsKer (mem_singleton p))⟩)
  intro N hN
  have hd : ({p, e p} : Set X) ⊆ closedPoints X :=
    insert_subset hp (singleton_subset_iff.mpr hq)
  refine ⟨{p, e p}, hp.union hq,
    ((finite_singleton _).insert _).isDiscrete_of_subset_closedPoints hd, eq_univ_of_forall ?_⟩
  intro x
  rcases (mem x).mp (hu.symm ▸ mem_univ _) with h | h
  · exact mem_iUnion₂.mpr ⟨p, Or.inl rfl, h.mem_open (hN _).2 (hN _).1⟩
  exact mem_iUnion₂.mpr ⟨e p, Or.inr rfl, h.mem_open (hN _).2 (hN _).1⟩

end TopologyByExample.AbelianHomeomorphismGroup
