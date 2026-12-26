/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.EfimovTree.Stages
import TopologyByExample.Forcing.EfimovTree.StagedStationary

/-!
# Staged systems are cohesive

A system built along a well-ordered set of stages is cohesive. For two sequences of branches as in
the first clause of cohesion there are two cases. If some countable ordinal has uncountably many
restrictions, we use the lemma for families which differ below a countable ordinal. Otherwise the
lemma for stationary families applies: either stationarily many of the branches have their
restrictions on one branch, or the restrictions are incomparable often enough.

The clause on sequences follows for a branch whose stages exceed that of the sequence, see
`exists_frequently_of_goodOn`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter

namespace TopologyByExample.EfimovTree

open OrdinalCombinatorics SplittingCompacta SplittingCompacta.System

variable {S : System} {L : Type*} [LinearOrder L] {stage : OmegaOne → Branch → L}

/-- If the node of `x` at `a` splits the levels of an infinite set `H` of first differences, then
some node of `x` separates infinitely many members of `H`. -/
theorem exists_frequently_of_goodOn {x : Branch} {D : ℕ → OmegaOne} {a : OmegaOne}
    (hD : Function.Injective D) (ha : ∀ n, D n < a) (hg : GoodOn S (range D) x a) :
    ∃ b, ∃ᶠ n in atTop, D n < b ∧ S.real b x (S.level x b (D n)) ≠ x b := by
  by_contra! h
  have hne (b) : ∀ᶠ n in atTop, D n ≠ b := by
    rw [← Nat.cofinite_eq_atTop]
    exact hD.tendsto_cofinite.eventually (finite_singleton b).compl_mem_cofinite
  have hinf : (S.level x a '' range D).Infinite := by
    refine infinite_of_forall_exists_gt fun m ↦ ?_
    obtain ⟨n, hn⟩ := ((eventually_all_finite (finite_index_le S a m)).mpr fun b _ ↦
      (h b).and (hne b)).exists
    refine ⟨_, ⟨_, ⟨n, rfl⟩, rfl⟩, not_le.mp fun hle ↦ ?_⟩
    obtain ⟨b, hb, hbi, hne⟩ := exists_index_eq_level (S := S) (isDiff_flip x (D n)) (ha n)
    obtain ⟨h₁, h₂⟩ := hn b ⟨hb, hbi.trans_le hle⟩
    rcases lt_or_gt_of_ne h₂ with hlt | hlt
    · exact hne ((side_of_isDiff (isDiff_flip x _) hlt).trans (h₁ hlt))
    · refine hne ((side_of_agree ((isDiff_flip x _).1.mono hlt.le)).trans ?_)
      exact ((isDiff_flip x _).1 b hlt).symm
  obtain ⟨k, hk⟩ := eventually_atTop.mp (h a)
  refine hg hinf (!x a) (((finite_Iio k).image fun n ↦ S.level x a (D n)).subset ?_)
  rintro _ ⟨⟨_, ⟨n, rfl⟩, rfl⟩, hm⟩
  refine ⟨n, mem_Iio.mpr (not_le.mp fun hkn ↦ ?_), rfl⟩
  exact Bool.not_ne_self _ (hm.symm.trans (hk n hkn (ha n)))

/-! ### The three properties -/

private theorem IsStaged.separates (hS : IsStaged S stage) (x : Branch) (y : ℕ → Branch)
    (hy : ∀ n, y n ≠ x) : ∃ a, ∃ᶠ n in atTop, y n ∉ nb S x a := by
  have hdiff (n) : ∃ d, IsDiff x (y n) d := by
    obtain ⟨b, hb⟩ := Function.ne_iff.mp (hy n).symm
    obtain ⟨d, -, hd⟩ := exists_isDiff_of_ne hb
    exact ⟨d, hd⟩
  choose D hD using hdiff
  by_cases hr : (range D).Finite
  · have := hr.to_subtype
    obtain ⟨⟨d, hd⟩, hinf⟩ := Finite.exists_infinite_fiber (rangeFactorization D)
    refine ⟨d, (Nat.frequently_atTop_iff_infinite.mpr (infinite_coe_iff.mp hinf)).mono ?_⟩
    intro n hn hmem
    have hn : D n = d := congrArg Subtype.val hn
    exact side_ne_of_isDiff (S := S) (hD n) (hn ▸ hmem)
  have : Infinite (range D) := infinite_coe_iff.mpr hr
  let e := Infinite.natEmbedding (range D)
  choose φ hφ using fun k ↦ (e k).property
  have hinj : Function.Injective (D ∘ φ) := fun k l h ↦
    e.injective (Subtype.ext ((hφ k).symm.trans (h.trans (hφ l))))
  obtain ⟨a, ha⟩ := hS.separate x _ hinj
  refine ⟨a, (hinj.of_comp.nat_tendsto_atTop).frequently (ha.mono fun k hk hmem ↦ hk.2 ?_)⟩
  exact (side_of_isDiff (hD _) hk.1).symm.trans hmem

variable [WellFoundedLT L]

private theorem IsStaged.later (hS : IsStaged S stage) (z : OmegaOne → Branch)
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
  obtain ⟨N, hN, h⟩ := exists_isDiff_hood hS (y := (z ∘ j) ∘ i)
    (fun b hb ↦ (hthin' b hb).comp i) (hd.comp hi)
  obtain ⟨u, hu⟩ : ∃ u, u ∉ N := by
    by_contra! h
    exact not_countable (hN.mono fun u _ ↦ h u)
  obtain ⟨v, d, hdδ, hdv, hz⟩ := h u hu (F (j (i u)))
  have hunc : ¬ {w | upTo (z ∘ j) d w = upTo (z ∘ j) d (i v)}.Countable := fun h ↦
    hiM v (mem_biUnion (mem_Iio.mpr hdδ) h)
  obtain ⟨w, hw, hlt⟩ : ∃ w ∈ {w | upTo (z ∘ j) d w = upTo (z ∘ j) d (i v)}, j (i u) < j w := by
    by_contra! h
    exact hunc ((countable_preimage hj ((countable_Iio (j (i u))).insert (j (i u)))).mono
      fun w hw ↦ (h w hw).eq_or_lt)
  exact ⟨j w, j (i u), hlt, hz _ (isDiff_of_upTo (y := z ∘ j) hdv hw)⟩

/-- The first clause of cohesion for sequences with countably many restrictions to each ordinal. -/
private theorem IsStaged.earlier_of_thin (hS : IsStaged S stage) (z w : OmegaOne → Branch)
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
    obtain ⟨u, hu, hF⟩ := hrec.exists_hood hS hA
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
  obtain ⟨u, hu, hF⟩ := hrec.exists_hood hS hA
  obtain ⟨d, ⟨hdu, v, hv, hvu, h'⟩, hz⟩ := hF (F u)
  refine ⟨u, v, hvu, hz _ ?_⟩
  rcases h' with ⟨hdv, h'⟩ | ⟨-, hle, -⟩
  · exact (h'.symm.congr hdv (hzw v)).symm
  · exact (hle.not_gt hv).elim

private theorem IsStaged.earlier (hS : IsStaged S stage) (z w : OmegaOne → Branch)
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
  obtain ⟨N, hN, h⟩ := exists_isDiff_hood hS hthin' (hd.comp hi)
  choose! A hA hAs using fun d (hd : d < δ) ↦ exists_section _ (hthin' d hd).upTo
  obtain ⟨c, hc⟩ := exists_forall_lt (((countable_Iio δ).biUnion hA).image (j ∘ i))
  obtain ⟨u, hu⟩ : ∃ u, u ∉ N ∪ (j ∘ i) ⁻¹' Iio c := by
    by_contra! h
    exact not_countable ((hN.union (countable_preimage (hj.comp hi) (countable_Iio c))).mono
      fun u _ ↦ h u)
  rw [mem_union, not_or] at hu
  obtain ⟨v, d, hdδ, hdv, hz⟩ := h u hu.1 (F (j (i u)))
  obtain ⟨v', hv', he⟩ := hAs d hdδ v
  refine ⟨j (i u), j (i v'), (hc _ ⟨v', mem_biUnion (mem_Iio.mpr hdδ) hv', rfl⟩).trans_le
    (not_lt.mp hu.2), hz _ ?_⟩
  exact ((isDiff_of_upTo (y := z ∘ (j ∘ i)) hdv he).symm.congr hdδ
    ((hzw _).mono (hiδ v'))).symm

/-- **A staged system is cohesive.** -/
theorem IsStaged.isCohesive (hS : IsStaged S stage) : IsCohesive S :=
  ⟨hS.earlier, hS.later, hS.separates⟩

/-- A staged system gives the tree splitting principle. -/
theorem IsStaged.treeSplitting (hS : IsStaged S stage) : TreeSplitting := ⟨S, hS.isCohesive⟩

end TopologyByExample.EfimovTree
