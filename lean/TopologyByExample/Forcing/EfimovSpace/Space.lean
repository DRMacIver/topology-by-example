/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.EfimovSpace.Frames
public import TopologyByExample.Forcing.EfimovTree.Staged

/-!
# Systems with refinements are cohesive

A system of nodes with refinements satisfies the tree splitting principle. For a sequence of
branches with uncountably many restrictions to some countable ordinal, the members which first
differ at the least such ordinal are considered. For the other sequences there is a stationary
family such that the places where earlier branches leave are unbounded.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter

namespace TopologyByExample.EfimovSpace

open OrdinalCombinatorics SplittingCompacta SplittingCompacta.System EfimovTree

variable {S : System} {stage : OmegaOne → Branch → Ordinal.{0}}

private theorem IsRefined.later (hS : IsRefined S stage) (z : OmegaOne → Branch)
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
  obtain ⟨u, h⟩ := (hS.exists_isDiff_hood (y := (z ∘ j) ∘ i)
    (fun b hb ↦ (hthin' b hb).comp i) (hd.comp hi)).exists
  obtain ⟨v, d, hdδ, hdv, hz⟩ := h (F (j (i u)))
  have hunc : ¬ {w | upTo (z ∘ j) d w = upTo (z ∘ j) d (i v)}.Countable := fun h ↦
    hiM v (mem_biUnion (mem_Iio.mpr hdδ) h)
  obtain ⟨w, hw, hlt⟩ : ∃ w ∈ {w | upTo (z ∘ j) d w = upTo (z ∘ j) d (i v)}, j (i u) < j w := by
    by_contra! h
    exact hunc ((countable_preimage hj ((countable_Iio (j (i u))).insert (j (i u)))).mono
      fun w hw ↦ (h w hw).eq_or_lt)
  exact ⟨j w, j (i u), hlt, hz _ (isDiff_of_upTo (y := z ∘ j) hdv hw)⟩

/-- The first clause of cohesion for sequences with countably many restrictions to each ordinal. -/
private theorem IsRefined.earlier_of_thin (hS : IsRefined S stage) (z w : OmegaOne → Branch)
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
    obtain ⟨u, hu, hF⟩ := hA.exists_of_eventually (hS.exists_hood hrec.starts)
    obtain ⟨d, ⟨hdu, v, hv, hvu, h'⟩, hz⟩ := hF hu (F u)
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
  obtain ⟨u, hu, hF⟩ := hA.exists_of_eventually (hS.exists_hood hrec.starts)
  obtain ⟨d, ⟨hdu, v, hv, hvu, h'⟩, hz⟩ := hF hu (F u)
  refine ⟨u, v, hvu, hz _ ?_⟩
  rcases h' with ⟨hdv, h'⟩ | ⟨-, hle, -⟩
  · exact (h'.symm.congr hdv (hzw v)).symm
  · exact (hle.not_gt hv).elim

private theorem IsRefined.earlier (hS : IsRefined S stage) (z w : OmegaOne → Branch)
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
  obtain ⟨u, h, hu⟩ := ((hS.exists_isDiff_hood hthin' (hd.comp hi)).and
    (eventually_notMem (countable_preimage (hj.comp hi) (countable_Iio c)))).exists
  obtain ⟨v, d, hdδ, hdv, hz⟩ := h (F (j (i u)))
  obtain ⟨v', hv', he⟩ := hAs d hdδ v
  refine ⟨j (i u), j (i v'), (hc _ ⟨v', mem_biUnion (mem_Iio.mpr hdδ) hv', rfl⟩).trans_le
    (not_lt.mp hu), hz _ ?_⟩
  exact ((isDiff_of_upTo (y := z ∘ (j ∘ i)) hdv he).symm.congr hdδ
    ((hzw _).mono (hiδ v'))).symm

/-- **A system of nodes with refinements is cohesive.** -/
theorem IsRefined.isCohesive (hS : IsRefined S stage) : IsCohesive S :=
  ⟨hS.earlier, hS.later, hS.separate⟩

/-- A system of nodes with refinements gives the tree splitting principle. -/
theorem IsRefined.treeSplitting (hS : IsRefined S stage) : TreeSplitting := ⟨S, hS.isCohesive⟩

end TopologyByExample.EfimovSpace
