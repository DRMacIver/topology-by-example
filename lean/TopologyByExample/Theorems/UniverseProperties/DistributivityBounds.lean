/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DistributivityCompactum
public import TopologyByExample.Theorems.MillerCardinals
import all TopologyByExample.Axioms.SetTheoryFoundation

/-!
# Bounds for the distributivity number

The distributivity number `𝔥` satisfies `𝔱 ≤ 𝔥 ≤ 𝔟` and `𝔥 ≤ 𝔤`, where `𝔤` is the groupwise
density number.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Cardinal Filter Set

namespace TopologyByExample

/-- Every infinite set has an infinite subset in which the member after `x` is at least `f x`. -/
theorem exists_sparse_subset {Y : Set ℕ} (hY : Y.Infinite) (f : ℕ → ℕ) :
    ∃ S ⊆ Y, S.Infinite ∧ ∀ x ∈ S, ∀ y ∈ S, x < y → f x ≤ y := by
  choose g hgY hg using fun n ↦ hY.exists_gt n
  let s : ℕ → ℕ := fun k ↦ Nat.rec (g 0) (fun _ x ↦ g (max x (f x))) k
  have hs (k : ℕ) : s (k + 1) = g (max (s k) (f (s k))) := rfl
  have hlt (k : ℕ) : s k < s (k + 1) ∧ f (s k) < s (k + 1) := by
    rw [hs]
    exact ⟨(le_max_left _ _).trans_lt (hg _), (le_max_right _ _).trans_lt (hg _)⟩
  have hmono : StrictMono s := strictMono_nat_of_lt_succ fun k ↦ (hlt k).1
  refine ⟨range s, ?_, infinite_range_of_injective hmono.injective, ?_⟩
  · rintro _ ⟨k, rfl⟩
    cases k
    · exact hgY _
    · exact hgY _
  · rintro _ ⟨i, rfl⟩ _ ⟨j, rfl⟩ h
    exact (hlt i).2.le.trans (hmono.monotone (hmono.lt_iff_lt.mp h))

namespace CardinalCharacteristics

/-- The infinite sets in which the member after `x` is almost always at least `f x` form a dense
open family. -/
theorem denseOpenFamily_sparse (f : ℕ → ℕ) :
    DenseOpenFamily {A | A.Infinite ∧ ∃ m, ∀ x ∈ A, ∀ y ∈ A, m ≤ x → x < y → f x ≤ y} := by
  refine ⟨fun _ h ↦ h.1, ?_, fun Y hY ↦ ?_⟩
  · rintro A ⟨-, m, hm⟩ B hB hBA
    obtain ⟨k, hk⟩ := (almostSubset_iff.mp hBA).bddAbove
    have hBA' {x : ℕ} (hx : x ∈ B) (hkx : k < x) : x ∈ A :=
      by_contra fun h ↦ (hk ⟨hx, h⟩).not_gt hkx
    refine ⟨hB, max m (k + 1), fun x hx y hy hle hxy ↦ ?_⟩
    have hkx : k < x := (le_max_right _ _).trans hle
    exact hm x (hBA' hx hkx) y (hBA' hy (hkx.trans hxy)) ((le_max_left _ _).trans hle) hxy
  · obtain ⟨S, hSY, hS, h⟩ := exists_sparse_subset hY f
    exact ⟨S, ⟨hS, 0, fun x hx y hy _ ↦ h x hx y hy⟩, hSY⟩

/-- The distributivity number is at most the bounding number. -/
theorem distributivityNumber_le_boundingNumber : distributivityNumber ≤ boundingNumber := by
  obtain ⟨F, hF, hc⟩ := exists_unbounded_cardinal_eq
  let hull (f : ℕ → ℕ) (n : ℕ) : ℕ := (Finset.range (n + 1)).sup f
  have le_hull (f : ℕ → ℕ) {m n : ℕ} (hmn : m ≤ n) : f m ≤ hull f n :=
    Finset.le_sup (f := f) (Finset.mem_range.mpr (Nat.lt_succ_of_le hmn))
  rw [← hc]
  let G (f : ℕ → ℕ) : Set (Set ℕ) :=
    {A | A.Infinite ∧ ∃ m, ∀ x ∈ A, ∀ y ∈ A, m ≤ x → x < y → hull f x ≤ y}
  refine le_trans (csInf_le' ⟨G '' F, ?_, ⟨univ, infinite_univ, fun A _ hA ↦ ?_⟩, rfl⟩) mk_image_le
  · rintro _ ⟨f, -, rfl⟩
    exact denseOpenFamily_sparse _
  · by_contra! hall
    choose g hgA hg using fun n ↦ hA.exists_gt n
    refine hF ⟨fun n ↦ g (g n), fun f hf ↦ ?_⟩
    obtain ⟨-, m, hm⟩ := hall _ ⟨f, hf, rfl⟩
    refine eventually_atTop.mpr ⟨m, fun n hn ↦ ?_⟩
    exact (le_hull f (hg n).le).trans
      (hm _ (hgA n) _ (hgA _) (hn.trans (hg n).le) (hg _))

/-- A groupwise dense family is a dense open family. -/
theorem GroupwiseDense.denseOpenFamily {G : Set (Set ℕ)} (hG : GroupwiseDense G) :
    DenseOpenFamily G := by
  refine ⟨hG.1, fun A hA B hB hBA ↦ hG.2.1 A hA B hB (almostSubset_iff.mp hBA), fun Y hY ↦ ?_⟩
  -- Intervals which all meet `Y`.
  choose g hgY hg using fun n ↦ hY.exists_gt n
  let e (k : ℕ) : ℕ := (fun x ↦ g x + 1)^[k] 0
  have he (k : ℕ) : e (k + 1) = g (e k) + 1 := Function.iterate_succ_apply' _ k 0
  have hmono : StrictMono e := strictMono_nat_of_lt_succ fun k ↦ by
    rw [he]; exact (hg _).trans (Nat.lt_succ_self _)
  obtain ⟨I, hI, hmem⟩ := hG.2.2 e hmono
  have hin {k : ℕ} (hk : k ∈ I) : g (e k) ∈ Y ∩ ⋃ n ∈ I, Ico (e n) (e (n + 1)) :=
    ⟨hgY _, mem_iUnion₂.mpr ⟨k, hk, (hg _).le, by rw [he]; exact Nat.lt_succ_self _⟩⟩
  have hinf : (Y ∩ ⋃ n ∈ I, Ico (e n) (e (n + 1))).Infinite := by
    refine infinite_of_forall_exists_gt fun m ↦ ?_
    obtain ⟨k, hk, hmk⟩ := hI.exists_gt m
    exact ⟨_, hin hk, hmk.trans_le (hmono.le_apply.trans (hg _).le)⟩
  refine ⟨_, hG.2.1 _ hmem _ hinf ?_, inter_subset_left⟩
  exact finite_empty.subset fun x hx ↦ hx.2 hx.1.2

/-- The distributivity number is at most the groupwise density number. -/
theorem distributivityNumber_le_groupwiseDensityNumber :
    distributivityNumber ≤ groupwiseDensityNumber := by
  obtain ⟨C, hC, he, hc⟩ := exists_groupwiseDensityNumber
  rw [← hc]
  refine csInf_le' ⟨C, fun G hG ↦ (hC G hG).denseOpenFamily,
    ⟨univ, infinite_univ, fun A _ _ ↦ ?_⟩, rfl⟩
  by_contra! h
  exact notMem_empty A (he ▸ mem_sInter.mpr h)

/-- The tower number is at most the distributivity number. -/
theorem towerNumber_le_distributivityNumber : towerNumber ≤ distributivityNumber := by
  obtain ⟨C, hC, ⟨Y, hY, hno⟩, hc⟩ := exists_distributivityNumber
  rw [← hc]
  by_contra! hlt
  -- Work inside `Y` by means of an enumeration.
  let φ := Nat.nth (· ∈ Y)
  have hφ : StrictMono φ := Nat.nth_strictMono hY
  have hφY (n : ℕ) : φ n ∈ Y := Nat.nth_mem_of_infinite hY n
  let ι : Type := (#C).ord.ToType
  have hι : #ι = #C := mk_ord_toType _
  obtain ⟨e⟩ := Cardinal.eq.mp hι
  obtain ⟨Z, hZ, hZP⟩ := exists_pseudoIntersection_of_step (hι.trans_lt hlt)
    (fun i A ↦ φ '' A ∈ (e i).val) fun i A hA ↦ by
      have hG := hC (e i) (e i).property
      obtain ⟨B, hBA, hB, hAB⟩ := exists_infinite_subset_infinite_sdiff hA
      obtain ⟨D, hD, hDB⟩ := hG.2.2 _ (hB.image hφ.injective.injOn)
      have hDφ : φ '' (φ ⁻¹' D) = D :=
        image_preimage_eq_of_subset (hDB.trans (image_subset_range _ _))
      have hDB' : φ ⁻¹' D ⊆ B := fun x hx ↦ by
        obtain ⟨y, hy, hyx⟩ := hDB hx
        exact hφ.injective hyx ▸ hy
      refine ⟨φ ⁻¹' D, hDB'.trans hBA, .of_image φ ?_, hAB.mono (sdiff_subset_sdiff_right hDB'), ?_⟩
      · rw [hDφ]
        exact hG.1 D hD
      · rwa [hDφ]
  obtain ⟨G, hG, hn⟩ := hno (φ '' Z) (by rintro _ ⟨n, -, rfl⟩; exact hφY n)
    (hZ.image hφ.injective.injOn)
  obtain ⟨i, hi⟩ := e.surjective ⟨G, hG⟩
  obtain ⟨A, hA, hZA⟩ := hZP i
  rw [hi] at hA
  refine hn ((hC G hG).2.1 _ hA _ (hZ.image hφ.injective.injOn) (almostSubset_iff.mpr ?_))
  rw [← image_sdiff hφ.injective]
  exact (almostSubset_iff.mp hZA).image φ

/-- If `ℵ₁ < 𝔱` then `ℵ₁ < 𝔤`, so that at most `ℵ₁` groupwise dense families have a common
member. -/
theorem _root_.TopologyByExample.SelectionPrinciples.millerGrouping_of_lt_towerNumber
    (h : ℵ₁ < towerNumber) : SelectionPrinciples.MillerGrouping :=
  SelectionPrinciples.millerGrouping_iff_lt_groupwiseDensityNumber.mpr <|
    h.trans_le (towerNumber_le_distributivityNumber.trans
      distributivityNumber_le_groupwiseDensityNumber)

end CardinalCharacteristics

end TopologyByExample
