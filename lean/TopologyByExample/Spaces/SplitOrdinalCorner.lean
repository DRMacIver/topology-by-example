/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PLots
public import TopologyByExample.Theorems.StarCovering
public import TopologyByExample.Theorems.KCSquare
public import TopologyByExample.Theorems.LocalProperties
import TopologyByExample.Theorems.StarSeparated
import Mathlib.Topology.Compactness.CountablyCompact

/-!
# Splitting the missing corner of a rectangle of ordinals

Adjoin countably many copies of the upper corner to the open-ended
rectangle of sides ω₁ and ω₂. A countable collection of neighbourhoods
of the new points always has a common point. Meanwhile the difference
in cofinalities keeps compact sets away from that end of the rectangle.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.SplitOrdinalCorner

open PLotsSpace StarCover

/-- The second coordinate carries its order topology. -/
local instance : TopologicalSpace OmegaTwo := Preorder.topology _
local instance : OrderTopology OmegaTwo := ⟨rfl⟩

/-- The rectangle with a sequence of new corners. -/
inductive Space
  /-- An ordinary point of the rectangle. -/
  | pt (p : OmegaOne × OmegaTwo)
  /-- A copy of the missing upper corner. -/
  | corner (n : ℕ)

open Space

instance : Nontrivial Space := ⟨corner 0, corner 1, by simp⟩

/-- Usual topology on the rectangle and a rectangular tail at each corner. -/
instance : TopologicalSpace Space where
  IsOpen U := IsOpen (pt ⁻¹' U) ∧ ∀ n, corner n ∈ U → ∃ a : OmegaOne, ∃ b : OmegaTwo,
    ∀ p : OmegaOne × OmegaTwo, a < p.1 → b < p.2 → pt p ∈ U
  isOpen_univ := ⟨isOpen_univ, fun _ _ ↦ ⟨⊥, ⊥, fun _ _ _ ↦ trivial⟩⟩
  isOpen_inter U V hu hv := by
    refine ⟨hu.1.inter hv.1, fun n hn ↦ ?_⟩
    obtain ⟨a, b, h⟩ := hu.2 n hn.1
    obtain ⟨c, d, k⟩ := hv.2 n hn.2
    refine ⟨max a c, max b d, fun p hp hq ↦ ?_⟩
    exact ⟨h p (max_lt_iff.mp hp).1 (max_lt_iff.mp hq).1,
      k p (max_lt_iff.mp hp).2 (max_lt_iff.mp hq).2⟩
  isOpen_sUnion F hF := by
    constructor
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U hU ↦ (hF _ hU).1
    intro n hn
    obtain ⟨U, hu, hx⟩ := mem_sUnion.mp hn
    obtain ⟨a, b, ha⟩ := (hF _ hu).2 n hx
    exact ⟨a, b, fun p hp hq ↦ mem_sUnion.mpr ⟨U, hu, ha p hp hq⟩⟩

private theorem embed : IsOpenEmbedding pt := by
  have hi : Injective pt := fun _ _ h ↦ pt.inj h
  have hc : Continuous pt := continuous_def.mpr fun _ hu ↦ hu.1
  apply IsOpenEmbedding.of_continuous_injective_isOpenMap hc hi
  intro U hu
  refine ⟨by rwa [Set.preimage_image_eq _ hi], ?_⟩
  rintro n ⟨p, _, he⟩
  cases he

private def above (a : OmegaOne) (S : Set ℕ) : Set Space := {x | match x with
  | pt p => a < p.1
  | corner n => n ∈ S}

private theorem open_above (a : OmegaOne) (S : Set ℕ) : IsOpen (above a S) :=
  ⟨isOpen_lt continuous_const continuous_fst, fun _ _ ↦ ⟨a, ⊥, fun _ hp _ ↦ hp⟩⟩

private def right (b : OmegaTwo) : Set Space := {x | match x with
  | pt p => b < p.2
  | corner _ => True}

private theorem open_right (b : OmegaTwo) : IsOpen (right b) :=
  ⟨isOpen_lt continuous_const continuous_snd, fun _ _ ↦ ⟨⊥, b, fun _ _ hq ↦ hq⟩⟩

private theorem bounded_snd (f : ℕ → OmegaTwo) : ∃ b, ∀ n, f n < b := by
  let i : ℕ ↪ OmegaOne := Infinite.natEmbedding _
  obtain ⟨b, hb⟩ := OmegaTwo.exists_gt_of_omegaOne (extend i f fun _ ↦ ⊥)
  refine ⟨b, fun n ↦ ?_⟩
  simpa only [i.injective.extend_apply] using hb (i n)

private theorem rectangle_countablyCompact : CountablyCompactSpace (OmegaOne × OmegaTwo) := by
  refine ⟨isCountablyCompact_iff_seq_clusterPt.mpr fun f _ ↦ ?_⟩
  obtain ⟨a, -, ha⟩ := OmegaOne.exists_gt_and_forall_gt ⊥ (fun n ↦ (f n).1)
  obtain ⟨b, hb⟩ := bounded_snd (fun n ↦ (f n).2)
  have hc : IsCompact (Iic b) := Icc_bot (a := b) ▸ isCompact_Icc
  obtain ⟨x, -, hx⟩ := ((OmegaOne.isCompact_Iic a).prod hc).isCountablyCompact.seq_clusterPt
    f (Eventually.of_forall fun n ↦ ⟨(ha n).le, (hb n).le⟩)
  exact ⟨x, mem_univ _, hx⟩

/-- Every open cover is covered by the star of a finite set. -/
theorem stronglyStarCompact : StronglyStarCompact Space := by
  intro 𝒰 ho hc
  have pick (n : ℕ) : ∃ U ∈ 𝒰, corner n ∈ U :=
    mem_sUnion.mp (hc.symm ▸ mem_univ (corner n))
  choose U hU hm using pick
  choose a b h using fun n ↦ (ho _ (hU n)).2 n (hm n)
  obtain ⟨c, -, ha⟩ := OmegaOne.exists_gt_and_forall_gt ⊥ a
  obtain ⟨d, hb⟩ := bounded_snd b
  have := rectangle_countablyCompact
  let 𝒱 := (fun V ↦ pt ⁻¹' V) '' 𝒰
  have hv : ⋃₀ 𝒱 = univ := by simp only [𝒱, sUnion_image, ← preimage_sUnion, hc, preimage_univ]
  have hvopen : ∀ V ∈ 𝒱, IsOpen V := by
    rintro _ ⟨V, hV, rfl⟩
    exact (ho _ hV).1
  obtain ⟨D, hD, he⟩ := StronglyStarCompact.of_countablyCompact 𝒱 hvopen hv
  have hf : D.Finite := hD
  refine ⟨insert (pt (c, d)) (pt '' D), (hf.image pt).insert _, eq_univ_of_forall ?_⟩
  rintro (p | n)
  · obtain ⟨_, ⟨⟨V, hV, rfl⟩, q, hq, hqV⟩, hp⟩ :=
      mem_sUnion.mp (show p ∈ star D 𝒱 from he.symm ▸ mem_univ p)
    exact mem_sUnion.mpr ⟨V, ⟨hV, pt q, mem_insert_of_mem _ (mem_image_of_mem pt hq), hqV⟩, hp⟩
  · exact mem_sUnion.mpr
      ⟨U n, ⟨hU n, pt (c, d), mem_insert _ _, h n (c, d) (ha n) (hb n)⟩, hm n⟩

/-- The sequence of distinct corners has no cluster point. -/
theorem not_countablyCompact : ¬CountablyCompactSpace Space := by
  intro h
  obtain ⟨x, -, hx⟩ := h.isCountablyCompact_univ.seq_clusterPt corner
    (Eventually.of_forall fun _ ↦ mem_univ _)
  cases x with
  | pt p =>
    obtain ⟨n, q, he⟩ := (mapClusterPt_iff_frequently.mp hx (range pt)
      (embed.isOpen_range.mem_nhds (mem_range_self _))).exists
    cases he
  | corner m =>
    obtain ⟨n, hmn, hn⟩ := frequently_atTop'.mp
      (mapClusterPt_iff_frequently.mp hx (above ⊥ {m})
        ((open_above _ _).mem_nhds (show m ∈ ({m} : Set ℕ) from rfl))) m
    exact hmn.ne (show n = m from hn).symm

/-- Away from a neighbourhood of all corners, compactness can be tested
in the ordinary product topology. -/
private theorem compact_cut {K U : Set Space} (hk : IsCompact K) (hu : IsOpen U)
    (h : ∀ n, corner n ∈ U) : IsCompact (pt ⁻¹' (K \ U)) := by
  rw [embed.isEmbedding.isCompact_iff, image_preimage_eq_of_subset]
  · exact hk.diff hu
  rintro (p | n) hx
  · exact mem_range_self _
  · exact (hx.2 (h n)).elim

/-- The difference in cofinalities prevents a compact subset from
approaching the missing corner along the rectangle. -/
private theorem bound {K : Set Space} (hk : IsCompact K) :
    ∃ a : OmegaOne, ∀ p : OmegaOne × OmegaTwo, pt p ∈ K → p.1 ≤ a := by
  by_contra! hn
  choose p hp ha using hn
  obtain ⟨b, hb⟩ := OmegaTwo.exists_gt_of_omegaOne fun a ↦ (p a).2
  have hc := compact_cut hk (open_right b) (fun _ ↦ trivial)
  obtain ⟨a, hu⟩ := (hc.image continuous_fst).bddAbove
  exact (ha a).not_ge (hu ⟨p a, ⟨hp a, (hb a).not_gt⟩, rfl⟩)

private theorem closed {K : Set Space} (hk : IsCompact K) : IsClosed K := by
  obtain ⟨a, ha⟩ := bound hk
  have hc := compact_cut hk (open_above a univ) (fun _ ↦ trivial)
  have he : pt ⁻¹' (K \ above a univ) = pt ⁻¹' K := by
    ext p
    exact ⟨fun h ↦ h.1, fun h ↦ ⟨h, (ha p h).not_gt⟩⟩
  rw [he] at hc
  exact isOpen_compl_iff.mp ⟨hc.isClosed.isOpen_compl, fun _ _ ↦
    ⟨a, ⊥, fun p hp _ h ↦ hp.not_ge (ha p h)⟩⟩

private theorem separate_point (p : OmegaOne × OmegaTwo) (x : Space) (hne : pt p ≠ x) :
    ∃ U V : Set Space, IsOpen U ∧ IsOpen V ∧ pt p ∈ U ∧ x ∈ V ∧ Disjoint U V := by
  cases x with
  | pt q =>
    obtain ⟨U, V, hu, hv, hp, hq, hd⟩ := t2_separation (show p ≠ q from mt (congrArg pt) hne)
    exact ⟨pt '' U, pt '' V, embed.isOpenMap U hu, embed.isOpenMap V hv,
      mem_image_of_mem _ hp, mem_image_of_mem _ hq, disjoint_image_of_injective embed.injective hd⟩
  | corner n =>
    let U := {q : OmegaOne × OmegaTwo | q.1 ≤ p.1}
    have hu : IsOpen U := (OmegaOne.isOpen_Iic p.1).preimage continuous_fst
    refine ⟨pt '' U, above p.1 univ, embed.isOpenMap U hu, open_above _ _,
      ⟨p, show p.1 ≤ p.1 from le_rfl, rfl⟩, trivial, disjoint_left.mpr ?_⟩
    rintro _ ⟨q, hq, rfl⟩ ht
    exact (show q.1 ≤ p.1 from hq).not_gt ht

private theorem hausdorff {K : Set Space}
    (hs : ∀ m n : ℕ, corner m ∈ K → corner n ∈ K → m ≠ n →
      ∃ a : OmegaOne, ∀ p : OmegaOne × OmegaTwo, pt p ∈ K → p.1 ≤ a) : T2Space K := by
  constructor
  rintro ⟨x, hx⟩ ⟨y, hy⟩ hn
  have hne : x ≠ y := fun e ↦ hn (Subtype.ext e)
  have lift {U V : Set Space} (hu : IsOpen U) (hv : IsOpen V)
      (hxy : x ∈ U) (hyx : y ∈ V) (hd : ∀ z ∈ K, z ∈ U → z ∉ V) :
      ∃ A B : Set K, IsOpen A ∧ IsOpen B ∧ (⟨x, hx⟩ : K) ∈ A ∧
        (⟨y, hy⟩ : K) ∈ B ∧ Disjoint A B :=
    ⟨_, _, hu.preimage continuous_subtypeVal, hv.preimage continuous_subtypeVal, hxy, hyx,
      disjoint_left.mpr fun z ↦ hd z.val z.prop⟩
  cases x with
  | pt p =>
    obtain ⟨_, _, hu, hv, hp, hq, hd⟩ := separate_point p y hne
    exact lift hu hv hp hq fun _ _ hz ↦ disjoint_left.mp hd hz
  | corner m =>
    cases y with
    | pt p =>
      obtain ⟨_, _, hu, hv, hp, hq, hd⟩ := separate_point p (corner m) hne.symm
      exact lift hv hu hq hp fun _ _ hz ↦ disjoint_left.mp hd.symm hz
    | corner n =>
      have hmn : m ≠ n := mt (congrArg corner) hne
      obtain ⟨a, ha⟩ := hs m n hx hy hmn
      refine lift (open_above a {m}) (open_above a {n}) rfl rfl ?_
      rintro (p | k) hk hm hn
      · exact (ha p hk).not_gt hm
      · exact hmn ((show k = m from hm).symm.trans (show k = n from hn))

/-- The rectangle and any one corner form an open Hausdorff subspace. -/
theorem locallyHausdorff : LocallyHausdorffSpace Space := by
  let chart (n : ℕ) := insert (corner n) (range pt)
  have hc (n : ℕ) : IsOpen (chart n) := by
    have he : pt ⁻¹' chart n = univ :=
      eq_univ_of_forall fun p ↦ mem_insert_of_mem _ (mem_range_self p)
    exact ⟨he.symm ▸ isOpen_univ, fun _ _ ↦
      ⟨⊥, ⊥, fun p _ _ ↦ mem_insert_of_mem _ (mem_range_self p)⟩⟩
  have ht (n : ℕ) : T2Space (chart n) := by
    have only {m : ℕ} (h : corner m ∈ chart n) : m = n := by
      rcases h with h | ⟨p, h⟩
      · exact corner.inj h
      · cases h
    exact hausdorff fun _ _ hm hk h ↦ (h ((only hm).trans (only hk).symm)).elim
  constructor
  rintro (p | n)
  · exact ⟨_, (hc 0).mem_nhds (mem_insert_of_mem _ (mem_range_self p)), ht 0⟩
  · exact ⟨_, (hc n).mem_nhds (mem_insert _ _), ht n⟩

/-- Every compact subset is closed and Hausdorff. Hence the square is KC. -/
theorem kcSquare : KCSquare Space :=
  kcSquare_iff.mpr fun _ hk ↦ ⟨closed hk, hausdorff fun _ _ _ _ _ ↦ bound hk⟩

end TopologyByExample.SplitOrdinalCorner
