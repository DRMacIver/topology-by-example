/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.BorelCover.Thin
public import TopologyByExample.OpenProblems.SelectionAndReals
import TopologyByExample.OpenProblems.Resolved.TowerCH
import Mathlib.MeasureTheory.MeasurableSpace.Card

/-!
# A dominating family with meagre Borel images under CH

Arrange the ranges of the increasing functions in a tower. At each
stage thin for the next Borel map before meeting the next domination
requirement. Only countably many earlier members escape the resulting
restriction on the image.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.OpenProblems.Resolved.BorelCover

open Set Filter Cardinal TopologicalSpace CardinalCharacteristics

private abbrev Seq := ℕ → ℕ
private abbrev Maps := {g : Seq → Seq // Measurable g}

private theorem maps_small : #Maps ≤ 𝔠 := by
  let Γ : Maps → {A : Set (Seq × Seq) // MeasurableSet A} := fun g ↦
    ⟨{p | g.val p.1 = p.2}, measurableSet_eq_fun (g.property.comp measurable_fst) measurable_snd⟩
  have hΓ : Function.Injective Γ := by
    intro f g h
    apply Subtype.ext
    funext x
    have hmem : (x, f.val x) ∈ (Γ g).val := h ▸ (show (x, f.val x) ∈ (Γ f).val from rfl)
    exact Eq.symm hmem
  apply (mk_le_of_injective hΓ).trans
  have hc := MeasurableSpace.cardinal_measurableSet_le_continuum
    (s := countableBasis (Seq × Seq))
    ((countable_countableBasis _).le_aleph0.trans aleph0_le_continuum)
  rwa [← (isBasis_countableBasis _).borel_eq_generateFrom,
    ← BorelSpace.measurable_eq (α := Seq × Seq)] at hc

private theorem dominate (f : Seq) {B : Set ℕ} (hB : B.Infinite) :
    ∃ x : Seq, StrictMono x ∧ range x ⊆ B ∧ f ≤ x := by
  have h (k : ℕ) : ∃ m ∈ B, k < m := hB.exists_gt k
  choose a ha hgt using h
  let x : Seq := Nat.rec (a (f 0)) (fun n m ↦ a (max m (f (n + 1))))
  refine ⟨x, strictMono_nat_of_lt_succ fun n ↦
    (le_max_left _ _).trans_lt (hgt (max (x n) (f (n + 1)))), ?_, ?_⟩
  · rintro _ ⟨_ | n, rfl⟩
    · exact ha _
    · exact ha _
  · rintro (_ | n)
    · exact (hgt _).le
    · exact (le_max_right _ _).trans (hgt (max (x n) (f (n + 1)))).le

private theorem listing (hch : (𝔠 : Cardinal.{0}) = ℵ₁) :
    ∃ e : OmegaOne → Seq × Maps, Function.Surjective e := by
  have : Nonempty Maps := ⟨⟨id, measurable_id⟩⟩
  have hc : #Seq = 𝔠 := by simp [Seq, aleph0_power_aleph0]
  have hle : #(Seq × Maps) ≤ #OmegaOne := by
    rw [mk_prod, lift_uzero, lift_uzero, hc, show #OmegaOne = 𝔠 by simp [OmegaOne, hch]]
    exact (mul_le_mul_right maps_small _).trans_eq (mul_eq_self aleph0_le_continuum)
  obtain ⟨i⟩ := hle
  exact ⟨Function.invFun i, Function.invFun_surjective i.injective⟩


private theorem tower (e : OmegaOne → Seq × Maps) :
    ∃ y : OmegaOne → Seq, ∀ i, StrictMono (y i) ∧ (e i).1 ≤ y i ∧
      IsMeagre ((e i).2.val '' cone (range (y i))) ∧
      ∀ j : Iio i, (range (y i) \ range (y j.val)).Finite := by
  apply TowerRecursion.exists_transfinite (fun i (z : Iio i → Seq) (x : Seq) ↦
    StrictMono x ∧ (e i).1 ≤ x ∧ IsMeagre ((e i).2.val '' cone (range x)) ∧
      ∀ j, (range x \ range (z j)).Finite)
  intro i z hz
  have : Countable (Iio i) := (OmegaOne.countable_Iio i).to_subtype
  obtain ⟨A, ha, hsub⟩ := TowerRecursion.exists_pseudointersection (fun j ↦ range (z j))
    (fun j ↦ infinite_range_of_injective (hz j).1.injective) (fun j k ↦ by
      rcases lt_trichotomy j k with h | rfl | h
      · exact Or.inr ((hz k).2.2.2 ⟨j.val, h⟩)
      · simp
      · exact Or.inl ((hz j).2.2.2 ⟨k.val, h⟩))
  obtain ⟨B, hb, hi, hm⟩ := thin (e i).2.property ha
  obtain ⟨x, hx, hxb, hf⟩ := dominate (e i).1 hi
  refine ⟨x, hx, hf, hm.mono (image_mono ?_), fun j ↦
    (hsub j).subset (sdiff_subset_sdiff_left (hxb.trans hb))⟩
  exact fun _ hy ↦ ⟨hy.1, hy.2.mono fun _ h ↦ hxb h⟩


/-- Countable subsets of Baire space are meagre. -/
theorem countable_meagre {S : Set (ℕ → ℕ)} (hc : S.Countable) : IsMeagre S := by
  have h := isMeagre_biUnion hc fun x _ ↦ (SetTheory.isNowhereDense_singleton_baire x).isMeagre
  exact h.mono fun x hx ↦ mem_iUnion₂.mpr ⟨x, hx, rfl⟩

/-- Under CH there is a dominating family in Baire space with all Borel images meagre. -/
theorem dominating (hch : (𝔠 : Cardinal.{0}) = ℵ₁) :
    ∃ Y : Set (ℕ → ℕ), IsDominating Y ∧
      ∀ g : (ℕ → ℕ) → ℕ → ℕ, Measurable g → IsMeagre (g '' Y) := by
  obtain ⟨e, he⟩ := listing hch
  obtain ⟨y, hy⟩ := tower e
  refine ⟨range y, ?_, ?_⟩
  · intro f
    obtain ⟨i, hi⟩ := he (f, ⟨id, measurable_id⟩)
    have hf := (hy i).2.1
    rw [hi] at hf
    exact ⟨y i, mem_range_self _, Eventually.of_forall hf⟩
  intro g hg
  obtain ⟨i, hi⟩ := he (fun _ ↦ 0, ⟨g, hg⟩)
  have hm := (hy i).2.2.1
  rw [hi] at hm
  have hc := countable_meagre ((OmegaOne.countable_Iic i).image (g ∘ y))
  refine (hc.union hm).mono ?_
  rintro _ ⟨_, ⟨j, rfl⟩, rfl⟩
  rcases le_or_gt j i with hj | hj
  · exact Or.inl ⟨j, hj, rfl⟩
  refine Or.inr ⟨y j, ⟨(hy j).1, ?_⟩, rfl⟩
  have hf := (hy j).2.2.2 ⟨i, hj⟩
  have ht : (range (y j) \ range (y i))ᶜ ∈ (atTop : Filter ℕ) :=
    Nat.cofinite_eq_atTop ▸ hf.compl_mem_cofinite
  filter_upwards [(hy j).1.tendsto_atTop.eventually ht] with n hn
  exact of_not_not fun h ↦ hn ⟨mem_range_self n, h⟩

end TopologyByExample.OpenProblems.Resolved.BorelCover
