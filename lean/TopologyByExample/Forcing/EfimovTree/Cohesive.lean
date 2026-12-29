/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.EfimovTree.StagedStationary

/-!
# A criterion for cohesion

Let a system of nodes have the following two properties. In a family of branches which first differ
at one countable ordinal, uncountably many members have only neighbourhoods which contain all
branches leaving them in the direction of some other member. In a stationary family with enough
earlier branches which leave the members, some member has only neighbourhoods which contain all
branches leaving it at one of these places. Then the first two clauses of cohesion hold.

For two sequences of branches as in the first clause there are two cases. If some countable ordinal
has uncountably many restrictions, we use the first property. Otherwise the second property
applies: either stationarily many of the branches have their restrictions on one branch, or the
restrictions are incomparable often enough.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model)
working under the direction of David R. MacIver.
-/

public section

open Set Filter

namespace TopologyByExample.EfimovTree

open OrdinalCombinatorics SplittingCompacta SplittingCompacta.System

variable {S : System}

/-- Neighbourhoods of members of two kinds of families contain all branches which leave the member
at some place given by another member. -/
structure HasHoods (S : System) : Prop where
  /-- Families which first differ at one ordinal. -/
  apart : ∀ {y : OmegaOne → Branch} {δ : OmegaOne}, (∀ b < δ, Thin y b) → Apart y δ →
    ∀ {N : Set OmegaOne}, N.Countable → ∃ u ∉ N, ∀ F : Finset OmegaOne, ∃ v, ∃ d < δ,
      IsDiff (y u) (y v) d ∧ ∀ z : Branch, IsDiff (y u) z d → z ∈ hood S (y u) F
  /-- Thin stationary families with earlier branches which leave the members.
  The places above their indices are needed only along a common branch. -/
  recurrent : ∀ {A : Set OmegaOne} {x : OmegaOne → Branch} {D : OmegaOne → OmegaOne}, IsStat A →
    Recurrent A x D → (∀ b, Thin x b) → ((∀ v ∈ A, D v < v) ∨ ((∀ v ∈ A, v ≤ D v) ∧
      ∀ u ∈ A, ∀ v ∈ A, v < u → AgreeBelow (x u) (x v) v)) →
    ∃ u ∈ A, ∀ F : Finset OmegaOne, ∃ d ∈ drops A x D u,
      ∀ z : Branch, IsDiff (x u) z d → z ∈ hood S (x u) F

private theorem HasHoods.later (hS : HasHoods S) (z : OmegaOne → Branch)
    (F : OmegaOne → Finset OmegaOne) (hF : ∃ d, ∀ u, ∀ a ∈ F u, a < d) :
    ∃ v, ∃ u < v, z v ∈ hood S (z u) (F u) := by
  by_cases h : ∀ a, Thin z a
  · obtain ⟨d, hd⟩ := hF
    have hc := countable_small _ (h d)
    obtain ⟨u, hu⟩ : ∃ u, u ∉ _ := by
      by_contra! h
      exact not_countable (hc.mono fun u _ ↦ h u)
    obtain ⟨v, hv, huv⟩ : ∃ v ∈ {v | (fun b : Iio d ↦ z v b) = fun b : Iio d ↦ z u b}, u < v := by
      by_contra! h
      exact hu ((countable_Iio u).insert u |>.mono fun v hv ↦ (h v hv).eq_or_lt)
    exact ⟨v, u, huv, mem_hood_of_agree (a := d) (fun b hb ↦ (congrFun hv ⟨b, hb⟩).symm) (hd u)⟩
  push Not at h
  obtain ⟨a, ha⟩ := h
  obtain ⟨δ, hthin, j, hj, hd⟩ := exists_apart ha
  have hthin' (b) (hb : b < δ) : Thin (z ∘ j) b := (hthin b hb).comp j
  -- Remove the members with a restriction shared by only countably many members.
  have hM : (⋃ d ∈ Iio δ, {u | {v | upTo (z ∘ j) d v = upTo (z ∘ j) d u}.Countable}).Countable :=
    (countable_Iio δ).biUnion fun d hd ↦ countable_small _ (hthin' d hd).upTo
  obtain ⟨i, hi, hiM⟩ := exists_enumeration fun h : Set.Countable (⋃ d ∈ Iio δ,
    {u | {v | upTo (z ∘ j) d v = upTo (z ∘ j) d u}.Countable})ᶜ ↦
      not_countable ((hM.union h).mono fun u _ ↦ em _)
  obtain ⟨u, -, h⟩ := hS.apart (y := (z ∘ j) ∘ i)
    (fun b hb ↦ (hthin' b hb).comp i) (hd.comp hi) countable_empty
  obtain ⟨v, d, hdδ, hdv, hz⟩ := h (F (j (i u)))
  have hunc : ¬ {w | upTo (z ∘ j) d w = upTo (z ∘ j) d (i v)}.Countable := fun h ↦
    hiM v (mem_biUnion (mem_Iio.mpr hdδ) h)
  obtain ⟨w, hw, hlt⟩ : ∃ w ∈ {w | upTo (z ∘ j) d w = upTo (z ∘ j) d (i v)}, j (i u) < j w := by
    by_contra! h
    exact hunc ((countable_preimage hj ((countable_Iio (j (i u))).insert (j (i u)))).mono
      fun w hw ↦ (h w hw).eq_or_lt)
  exact ⟨j w, j (i u), hlt, hz _ (isDiff_of_upTo (y := z ∘ j) hdv hw)⟩

/-- The first clause of cohesion for sequences with countably many restrictions to each ordinal. -/
private theorem HasHoods.earlier_of_thin (hS : HasHoods S) (z w : OmegaOne → Branch)
    (F : OmegaOne → Finset OmegaOne) (hzw : ∀ u, AgreeBelow (z u) (w u) u)
    (hw : ∀ x, ∃ b, ∀ v, b ≤ v → w v ≠ x) (h : ∀ a, Thin z a) :
    ∃ u, ∃ v < u, w v ∈ hood S (z u) (F u) := by
  by_cases hx : ∃ x, IsStat {u | AgreeBelow (z u) x u}
  · obtain ⟨x, hx⟩ := hx
    obtain ⟨b, hb⟩ := hw x
    have hdiff (v) (hv : b ≤ v) : ∃ d, IsDiff x (w v) d := by
      obtain ⟨c, hc⟩ := Function.ne_iff.mp (hb v hv).symm
      obtain ⟨d, -, hd⟩ := exists_isDiff_of_ne hc
      exact ⟨d, hd⟩
    have : Nonempty OmegaOne := ⟨b⟩
    choose! D hD using hdiff
    let A := {u | AgreeBelow (z u) x u ∧ b < u}
    have hle (v) (hv : v ∈ A) : v ≤ D v := by
      by_contra hlt
      refine (hD v hv.2.le).2 ?_
      exact (hv.1 _ (not_le.mp hlt)).symm.trans (hzw v _ (not_le.mp hlt))
    have hA : IsStat A := fun f ↦ by
      obtain ⟨u, hu, ⟨ξ, hξ⟩, hcl⟩ := hx fun ξ ↦ max b (f ξ)
      exact ⟨u, ⟨hu, (le_max_left _ _).trans_lt (hcl ξ hξ)⟩, ⟨ξ, hξ⟩,
        fun ξ hξ ↦ (le_max_right _ _).trans_lt (hcl ξ hξ)⟩
    have hrec : Recurrent A z D := fun T hT hTs ξ ↦ by
      obtain ⟨v, hv, hξv⟩ := hTs.exists_gt ξ
      obtain ⟨u, hu, hlt⟩ := hTs.exists_gt (D v)
      have hvD := hle v (hT hv)
      exact ⟨u, hu, D v, ⟨hlt, v, hv, hvD.trans_lt hlt, .inr ⟨rfl, hvD,
        ((hT hu).1.mono (hvD.trans hlt.le)).trans (hT hv).1.symm⟩⟩, hξv.le.trans hvD⟩
    obtain ⟨u, hu, hF⟩ := hS.recurrent hA hrec h (.inr ⟨hle, fun _ hu _ hv hvu ↦
      (hu.1.mono hvu.le).trans hv.1.symm⟩)
    obtain ⟨d, ⟨hdu, v, hv, hvu, h'⟩, hz⟩ := hF (F u)
    refine ⟨u, v, hvu, hz _ ?_⟩
    rcases h' with ⟨hdv, h'⟩ | ⟨rfl, -, -⟩
    · exact (h'.symm.congr hdv (hzw v)).symm
    · exact (hD v hv.2.le).congr hdu hu.1.symm
  push Not at hx
  obtain ⟨o, -⟩ := exists_forall_lt countable_empty
  let A := {u | o < u}
  have hA : IsStat A := fun f ↦ by
    obtain ⟨u, -, ⟨ξ, hξ⟩, hcl⟩ := isStat_univ fun ξ ↦ max o (f ξ)
    exact ⟨u, (le_max_left _ _).trans_lt (hcl ξ hξ), ⟨ξ, hξ⟩,
      fun ξ hξ ↦ (le_max_right _ _).trans_lt (hcl ξ hξ)⟩
  have hrec : Recurrent A z fun _ ↦ o := fun T hT hTs ξ ↦ by
    by_contra! hno
    let φ : OmegaOne → Iio ξ → Bool := fun u b ↦ z u b
    have : Countable (range φ) := (h ξ).to_subtype
    obtain ⟨q, hq⟩ := hTs.exists_fiber (rangeFactorization φ)
    have hsame {u v} (hu : rangeFactorization φ u = q) (hv : rangeFactorization φ v = q) :
        AgreeBelow (z u) (z v) ξ := fun b hb ↦
      congrFun (congrArg Subtype.val (hu.trans hv.symm)) ⟨b, hb⟩
    have hcomp {u v} (hu : u ∈ {u ∈ T | rangeFactorization φ u = q})
        (hv : v ∈ {u ∈ T | rangeFactorization φ u = q}) (hvu : v < u) :
        AgreeBelow (z u) (z v) v := by
      by_contra hn
      obtain ⟨d, hd, hdiff⟩ := not_agreeBelow_iff.mp hn
      refine hdiff.2 (hsame hu.2 hv.2 d ?_)
      exact hno u hu.1 d ⟨hd.trans hvu, v, hv.1, hvu, .inl ⟨hd, hdiff⟩⟩
    choose t ht hlt using fun b ↦ hq.exists_gt b
    refine hx (fun b ↦ z (t b) b) (hq.mono fun u hu b hb ↦ ?_)
    rcases lt_trichotomy u (t b) with h | h | h
    · exact (hcomp (ht b) hu h b hb).symm
    · exact congrFun (congrArg z h) b
    · exact hcomp hu (ht b) h b (hlt b)
  obtain ⟨u, hu, hF⟩ := hS.recurrent hA hrec h (.inl fun _ hv ↦ hv)
  obtain ⟨d, ⟨hdu, v, hv, hvu, h'⟩, hz⟩ := hF (F u)
  refine ⟨u, v, hvu, hz _ ?_⟩
  rcases h' with ⟨hdv, h'⟩ | ⟨-, hle, -⟩
  · exact (h'.symm.congr hdv (hzw v)).symm
  · exact (hle.not_gt hv).elim

private theorem HasHoods.earlier (hS : HasHoods S) (z w : OmegaOne → Branch)
    (F : OmegaOne → Finset OmegaOne) (hzw : ∀ u, AgreeBelow (z u) (w u) u)
    (hw : ∀ x, ∃ b, ∀ v, b ≤ v → w v ≠ x) : ∃ u, ∃ v < u, w v ∈ hood S (z u) (F u) := by
  by_cases h : ∀ a, Thin z a
  · exact hS.earlier_of_thin z w F hzw hw h
  push Not at h
  obtain ⟨a, ha⟩ := h
  obtain ⟨δ, hthin, j, hj, hd⟩ := exists_apart ha
  -- Keep only the members with numbers at least `δ`.
  obtain ⟨i, hi, hiδ⟩ := exists_enumeration fun h : {u | δ ≤ j u}.Countable ↦
    not_countable (((countable_preimage hj (countable_Iio δ)).union h).mono
      fun u _ ↦ lt_or_ge (j u) δ)
  have hthin' (b) (hb : b < δ) : Thin (z ∘ (j ∘ i)) b := (hthin b hb).comp _
  choose! A hA hAs using fun d (hd : d < δ) ↦ exists_section _ (hthin' d hd).upTo
  obtain ⟨c, hc⟩ := exists_forall_lt (((countable_Iio δ).biUnion hA).image (j ∘ i))
  obtain ⟨u, hu, h⟩ := hS.apart hthin' (hd.comp hi)
    (countable_preimage (hj.comp hi) (countable_Iio c))
  obtain ⟨v, d, hdδ, hdv, hz⟩ := h (F (j (i u)))
  obtain ⟨v', hv', he⟩ := hAs d hdδ v
  refine ⟨j (i u), j (i v'), (hc _ ⟨v', mem_biUnion (mem_Iio.mpr hdδ) hv', rfl⟩).trans_le
    (not_lt.mp hu), hz _ ?_⟩
  exact ((isDiff_of_upTo (y := z ∘ (j ∘ i)) hdv he).symm.congr hdδ
    ((hzw _).mono (hiδ v'))).symm

/-- **The criterion.** The third clause of cohesion is about sequences and is given separately. -/
theorem HasHoods.isCohesive (hS : HasHoods S) (h : ∀ (x : Branch) (y : ℕ → Branch),
    (∀ n, y n ≠ x) → ∃ a, ∃ᶠ n in atTop, y n ∉ nb S x a) : IsCohesive S :=
  ⟨hS.earlier, hS.later, h⟩

end TopologyByExample.EfimovTree
