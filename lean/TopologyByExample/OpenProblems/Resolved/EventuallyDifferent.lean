/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Data.Nat.Pairing
public import TopologyByExample.Axioms.Independence.NSVTower
public import TopologyByExample.Spaces.OmegaOne

/-!
# Eventually different functions on the first uncountable ordinal

Jensen's diamond-star gives a map from the subsets of `ω₁` to the functions from `ω₁` to the
natural numbers such that the images of two different sets agree at only countably many places.
At the place `a` the function belonging to `X` records the last element `c ≤ a` of a club at whose
elements `X` is guessed, together with the index of the guess `X ∩ c`.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Order Function
open scoped Cardinal Ordinal

namespace TopologyByExample.OpenProblems.Resolved.EventuallyDifferent

open Forcing

private theorem countable_family {D : ZFSet.{0}}
    (hD : IsCountableIn (univ : Set ZFSet.{0}) D) :
    {A : Set OmegaOne | codeSpaceClub A ∈ D}.Countable := by
  have hc : (D : Set ZFSet.{0}).Countable := by
    rw [← Cardinal.le_aleph0_iff_set_countable]
    change #D ≤ ℵ₀
    rw [ZFSet.cardinalMk_coe_sort]
    simpa only [Cardinal.lift_aleph0] using Cardinal.lift_le.{1}.mpr
      (isCountableIn_univ_iff.mp hD)
  have hin : Injective codeSpaceClub := by
    intro A B h
    ext a
    rw [← spaceOmegaOneIso_mem_codeSpaceClub_iff, h, spaceOmegaOneIso_mem_codeSpaceClub_iff]
  exact hc.preimage hin

private theorem guesses_of_axL (hL : Satisfies (univ : Set ZFSet.{0}) axL.{0}) :
    ∃ G : OmegaOne → ℕ → Set OmegaOne, ∀ A : Set OmegaOne,
      ∃ C : Set OmegaOne, IsClub C ∧ ∀ b ∈ C, ∃ k, G b k = A ∩ Iio b := by
  obtain ⟨D, -, -, hd, hguess⟩ := diamondStarIn_of_satisfies_axL hL
  choose G hG using fun b : OmegaOne ↦ countable_iff_exists_subset_range.mp
    (countable_family (hd _ (spaceOmegaOneIso b).property).1)
  refine ⟨G, fun A ↦ ?_⟩
  obtain ⟨C, -, hC, hCA⟩ := hguess (codeSpaceClub A)
    (by rw [powersetIn_univ]; exact ZFSet.mem_powerset.mpr (codeSpaceClub_subset_aleph1In A))
  let E := {b : OmegaOne | (spaceOmegaOneIso b : ZFSet.{0}) ∈ C}
  have hc : codeSpaceClub E = C := by
    ext x
    by_cases hx : x ∈ aleph1In (univ : Set ZFSet.{0})
    · obtain ⟨a, rfl⟩ := exists_spaceOmegaOneIso_eq hx
      exact spaceOmegaOneIso_mem_codeSpaceClub_iff
    exact iff_of_false (fun h ↦ hx (codeSpaceClub_subset_aleph1In E h)) (fun h ↦ hx (hC.1 h))
  refine ⟨E, isClubIn_univ_codeSpaceClub_iff.mp (hc.symm ▸ hC), fun b hb ↦ hG b ?_⟩
  have he : codeSpaceClub (A ∩ Iio b) = codeSpaceClub A ∩ (spaceOmegaOneIso b : ZFSet.{0}) := by
    ext x
    rw [ZFSet.mem_inter]
    by_cases hx : x ∈ aleph1In (univ : Set ZFSet.{0})
    · obtain ⟨a, rfl⟩ := exists_spaceOmegaOneIso_eq hx
      rw [spaceOmegaOneIso_mem_codeSpaceClub_iff, spaceOmegaOneIso_mem_codeSpaceClub_iff,
        spaceOmegaOneIso_mem_iff]
      rfl
    exact iff_of_false (fun h ↦ hx (codeSpaceClub_subset_aleph1In _ h))
      (fun h ↦ hx (codeSpaceClub_subset_aleph1In _ h.1))
  change codeSpaceClub (A ∩ Iio b) ∈ Forcing.apply D (spaceOmegaOneIso b)
  rw [he]
  exact hCA _ hb

/-- A bounded nonempty part of a club has a greatest element in the club. -/
private theorem exists_last {C : Set OmegaOne} (hC : IsClub C) {a b : OmegaOne} (hb : b ∈ C)
    (hab : b ≤ a) : ∃ c ∈ C, c ≤ a ∧ ∀ d ∈ C, d ≤ a → d ≤ c := by
  obtain ⟨c, hc, hmin⟩ := wellFounded_lt.has_min {u | ∀ d ∈ C, d ≤ a → d ≤ u}
    ⟨a, fun _ _ h ↦ h⟩
  have hca : c ≤ a := not_lt.mp (hmin a fun _ _ h ↦ h)
  refine ⟨c, hC.dirSupClosed (d := {d | d ∈ C ∧ d ≤ a}) (fun _ h ↦ h.1) ⟨b, hb, hab⟩
    (fun x hx y hy ↦ (le_total x y).elim (fun h ↦ ⟨y, hy, h, le_rfl⟩)
      fun h ↦ ⟨x, hx, le_rfl, h⟩) ⟨fun d hd ↦ hc d hd.1 hd.2, fun u hu ↦
      not_lt.mp (hmin u fun d hd h ↦ hu ⟨hd, h⟩)⟩, hca, hc⟩

/-- Every countable initial segment has an injection to the natural numbers. -/
theorem exists_injOn_Iic (a : OmegaOne) : ∃ f : OmegaOne → ℕ, InjOn f (Iic a) := by
  classical
  have := (OmegaOne.countable_Iic a).to_subtype
  obtain ⟨f, hf⟩ := exists_injective_nat (Iic a)
  refine ⟨fun x ↦ if h : x ≤ a then f ⟨x, h⟩ else 0, fun x hx y hy h ↦ ?_⟩
  dsimp only at h
  rw [dite_eq_left (show x ≤ a from hx), dite_eq_left (show y ≤ a from hy)] at h
  exact congrArg Subtype.val (hf h)

/-- Diamond-star gives functions from `ω₁` to the natural numbers, one for each subset of `ω₁`,
any two of which agree at only countably many places. -/
theorem exists_family (hL : Satisfies (univ : Set ZFSet.{0}) axL.{0}) :
    ∃ F : Set OmegaOne → OmegaOne → ℕ, ∀ X Y, X ≠ Y → {a | F X a = F Y a}.Countable := by
  classical
  obtain ⟨G, hG⟩ := guesses_of_axL hL
  choose C hC hk using hG
  choose! k hk using hk
  choose f hf using exists_injOn_Iic
  have hlast (X : Set OmegaOne) (a : OmegaOne) : ∃ c, (∃ b ∈ C X, b ≤ a) →
      c ∈ C X ∧ c ≤ a ∧ ∀ d ∈ C X, d ≤ a → d ≤ c := by
    by_cases h : ∃ b ∈ C X, b ≤ a
    · obtain ⟨b, hb, hab⟩ := h
      obtain ⟨c, hc⟩ := exists_last (hC X) hb hab
      exact ⟨c, fun _ ↦ hc⟩
    · exact ⟨a, fun h' ↦ (h h').elim⟩
  choose c hc using hlast
  refine ⟨fun X a ↦ Nat.pair (f a (c X a)) (k X (c X a)), fun X Y hXY ↦ ?_⟩
  obtain ⟨x, hx⟩ : ∃ x, ¬ (x ∈ X ↔ x ∈ Y) := by
    by_contra h
    push Not at h
    exact hXY (Set.ext h)
  have hub (Z : Set OmegaOne) : ∃ b ∈ C Z, x < b := by
    obtain ⟨y, hy⟩ := exists_gt x
    obtain ⟨b, hb, hyb⟩ := (hC Z).isCofinal y
    exact ⟨b, hb, hy.trans_le hyb⟩
  obtain ⟨b, hb, hxb⟩ := hub X
  obtain ⟨d, hd, hxd⟩ := hub Y
  refine (OmegaOne.countable_Iio (max b d)).mono fun a ha ↦ ?_
  by_contra hlt
  obtain ⟨hba, hda⟩ := max_le_iff.mp (not_lt.mp (show ¬a < max b d from hlt))
  obtain ⟨h1, h2⟩ := Nat.pair_eq_pair.mp ha
  obtain ⟨hcX, hcaX, hX⟩ := hc X a ⟨b, hb, hba⟩
  obtain ⟨hcY, hcaY, hY⟩ := hc Y a ⟨d, hd, hda⟩
  have he := hf a hcaX hcaY h1
  have hgX := hk X _ hcX
  have hgY := hk Y _ hcY
  rw [← h2, ← he, hgX] at hgY
  have hxc : x < c X a := hxb.trans_le (hX b hb hba)
  have hm := Set.ext_iff.mp hgY x
  exact hx ⟨fun h ↦ (hm.mp ⟨h, hxc⟩).1, fun h ↦ (hm.mpr ⟨h, he ▸ hxc⟩).1⟩

end TopologyByExample.OpenProblems.Resolved.EventuallyDifferent
