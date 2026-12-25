/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch18To37
import TopologyByExample.OpenProblems.Resolved.Hyperspaces
import TopologyByExample.OpenProblems.Resolved.TriplingTree
import Mathlib.Tactic

/-!
# A dendrite with infinitely many end points and an open mean

The infinite ternary tree with its ends is a dendrite which is not a finite tree, and it has an
open mean. This answers a question of A. Illanes.

The points of the tree are given by words `ω` over the group with three elements and heights `t`.
The mean of the points `(ω, s)` and `(ω', t)` is the point `(-(ω + ω'), min s t)`. This formula is
symmetric, and it is a mean since `-(a + a) = a` in the group with three elements. The mean is open
since a letter of the value can be prescribed by a choice of the letter of the lower point.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Topology Filter unitInterval

namespace TopologyByExample.OpenProblems.Resolved.OpenMean

open TriplingTree Opit2Ch18To37

/-! ### The tree is a dendrite -/

/-- A connected set which meets the part above a point and the rest of the tree contains the
point. -/
private theorem mem_of_separates {S : Set Tree} (hS : IsPreconnected S) {ω : Word} {s : I}
    {x y : Tree} (hx : x ∈ S) (hxP : x ∈ Part ω s 2) (hy : y ∈ S) (hyP : y ∉ Part ω s 2) :
    pt (ω, s) ∈ S := by
  by_contra hb
  have h1 : ∀ z ∈ S, z ∉ Part ω s 2 → z ∈ (closure (Part ω s 2))ᶜ := by
    intro z hz hzP h
    rcases closure_part_subset ω s 2 h with rfl | h
    · exact hb hz
    · exact hzP h
  obtain ⟨z, -, h2, h3⟩ := hS _ _ (isOpen_part ω s 2) isClosed_closure.isOpen_compl
    (fun z hz ↦ or_iff_not_imp_left.2 (h1 z hz)) ⟨x, hx, hxP⟩ ⟨y, hy, h1 y hy hyP⟩
  exact h3 (subset_closure h2)

private theorem pt_notMem (ω : Word) (s : I) : pt (ω, s) ∉ Part ω s 2 := fun h ↦
  lt_irrefl _ (pt_mem_part.1 h).1.1

/-- Two points are separated by a point of the tree. -/
private theorem exists_separating {x y : Tree} (h : x ≠ y) : ∃ (ω : Word) (s : I),
    y ≠ pt (ω, s) ∧ x ≠ pt (ω, s) ∧
      ((x ∈ Part ω s 2 ∧ y ∉ Part ω s 2) ∨ (y ∈ Part ω s 2 ∧ x ∉ Part ω s 2)) := by
  obtain ⟨⟨ω, t⟩, rfl⟩ := surjective_pt x
  obtain ⟨⟨ω', t'⟩, rfl⟩ := surjective_pt y
  have key {ω ω' : Word} {t t' : I} (h : pt (ω, t) ≠ pt (ω', t')) (ht : t' ≤ t) :
      ∃ s : I, pt (ω', t') ≠ pt (ω, s) ∧ pt (ω, t) ∈ Part ω s 2 ∧
        pt (ω', t') ∉ Part ω s 2 := by
    have hmem {s : I} (hs : s < t) : pt (ω, t) ∈ Part ω s 2 :=
      pt_mem_part.2 ⟨⟨hs, by linarith [t.property.2]⟩, fun _ _ ↦ rfl⟩
    rcases ht.lt_or_eq with ht | rfl
    · obtain ⟨s, h1, h2⟩ := exists_between ht
      exact ⟨s, fun h3 ↦ h1.ne (pt_eq.1 h3).1, hmem h2, fun h3 ↦
        lt_asymm h1 (pt_mem_part.1 h3).1.1⟩
    · obtain ⟨k, hk, hkω⟩ : ∃ k, lev k < t' ∧ ω k ≠ ω' k := by
        by_contra! h1
        exact h (pt_eq.2 ⟨rfl, h1⟩)
      obtain ⟨s, h1, h2⟩ := exists_between
        (show (⟨lev k, lev_nonneg k, (lev_lt_one k).le⟩ : I) < t' from hk)
      exact ⟨s, fun h3 ↦ h2.ne' (pt_eq.1 h3).1, hmem h2, fun h3 ↦
        hkω ((pt_mem_part.1 h3).2 k (show lev k ≤ s from h1.le)).symm⟩
  rcases le_total t' t with ht | ht
  · obtain ⟨s, h1, h2, h3⟩ := key h ht
    exact ⟨ω, s, h1, fun h4 ↦ pt_notMem ω s (h4 ▸ h2), Or.inl ⟨h2, h3⟩⟩
  · obtain ⟨s, h1, h2, h3⟩ := key h.symm ht
    exact ⟨ω', s, fun h4 ↦ pt_notMem ω' s (h4 ▸ h2), h1, Or.inr ⟨h2, h3⟩⟩

/-- The circle without a point is connected. -/
private theorem isPreconnected_compl (c : Circle) : IsPreconnected ({c}ᶜ : Set Circle) := by
  have h1 : ({c}ᶜ : Set Circle) = (fun s ↦ c * Circle.exp s) '' Ioo 0 (2 * Real.pi) := by
    have hpi := Real.pi_pos
    ext z
    constructor
    · intro hz
      have h2 : c * Circle.exp (Complex.arg (z / c : Circle)) = z := by
        rw [Circle.exp_arg, mul_div_cancel]
      have h3 := Complex.neg_pi_lt_arg ((z / c : Circle) : ℂ)
      have h4 := Complex.arg_le_pi ((z / c : Circle) : ℂ)
      rcases lt_trichotomy (Complex.arg (z / c : Circle)) 0 with h5 | h5 | h5
      · refine ⟨Complex.arg (z / c : Circle) + 2 * Real.pi, ⟨by linarith, by linarith⟩, ?_⟩
        change c * Circle.exp _ = z
        rw [Circle.exp_add, Circle.exp_two_pi, mul_one, h2]
      · rw [h5, Circle.exp_zero, mul_one] at h2
        exact (hz h2.symm).elim
      · exact ⟨_, ⟨h5, by linarith⟩, h2⟩
    · rintro ⟨s, hs, rfl⟩ h2
      have h3 : Circle.exp s = Circle.exp 0 := by
        rw [Circle.exp_zero]
        exact mul_eq_left.1 h2
      obtain ⟨m, hm⟩ := Circle.exp_eq_exp.1 h3
      rw [zero_add] at hm
      have h4 : (0 : ℝ) < m := pos_of_mul_pos_left (hm ▸ hs.1) (by linarith)
      have h5 : (1 : ℝ) ≤ m := by exact_mod_cast (show 0 < m by exact_mod_cast h4)
      nlinarith [hs.2]
  rw [h1]
  exact isPreconnected_Ioo.image _ (by fun_prop)

private theorem dendriteSpace : DendriteSpace Tree := by
  refine ⟨inferInstance, inferInstance, inferInstance, inferInstance, fun f hf ↦ ?_⟩
  obtain ⟨ω, s, h1, h2, h3⟩ := exists_separating (hf.ne (Circle.neg_ne_self 1).symm)
  -- the image of the circle without the separating point
  obtain ⟨S, hS, hxS, hyS, hbS⟩ : ∃ S, IsPreconnected S ∧ f 1 ∈ S ∧ f (-1) ∈ S ∧
      pt (ω, s) ∉ S := by
    by_cases h4 : pt (ω, s) ∈ range f
    · obtain ⟨c, hc⟩ := h4
      refine ⟨f '' {c}ᶜ, (isPreconnected_compl c).image _ f.continuous.continuousOn,
        ⟨1, ?_, rfl⟩, ⟨-1, ?_, rfl⟩, ?_⟩
      · rintro rfl
        exact h2 hc
      · rintro rfl
        exact h1 hc
      · rintro ⟨d, hd, hdc⟩
        exact hd (hf (hdc.trans hc.symm))
    · exact ⟨range f, isPreconnected_range f.continuous, ⟨1, rfl⟩, ⟨-1, rfl⟩, h4⟩
  rcases h3 with ⟨h3, h4⟩ | ⟨h3, h4⟩
  · exact hbS (mem_of_separates hS hxS h3 hyS h4)
  · exact hbS (mem_of_separates hS hyS h3 hxS h4)

private theorem isEndpoint (ω : Word) : IsEndpointInDendroid (pt (ω, 1)) := by
  intro e he t ht
  by_contra! hne
  have h0 : e 0 ≠ pt (ω, 1) := fun h ↦ hne.1 (he.injective (ht.trans h.symm))
  have h1 : e 1 ≠ pt (ω, 1) := fun h ↦ hne.2 (he.injective (ht.trans h.symm))
  obtain ⟨a, b, ha, hb, hab⟩ := exists_part_subset (ω := ω) (t := 1) (O := {e 0, e 1}ᶜ)
    ((toFinite _).isClosed.isOpen_compl.mem_nhds (by
      rintro (h | h)
      · exact h0 h.symm
      · exact h1 h.symm))
  obtain ⟨r, hr1, hr2⟩ := exists_between (max_lt ha (show (0 : ℝ) < ((1 : I) : ℝ) from one_pos))
  let s : I := ⟨r, (le_max_right _ _).trans hr1.le, hr2.le⟩
  have has : a < s := (le_max_left _ _).trans_lt hr1
  have hsub : Part ω s 2 ⊆ {e 0, e 1}ᶜ := by
    refine Subset.trans ?_ hab
    rintro _ ⟨p, hp, rfl⟩
    exact ⟨p, ⟨⟨has.trans hp.1.1, p.2.property.2.trans_lt hb⟩,
      fun k hk ↦ hp.2 k (hk.trans has.le)⟩, rfl⟩
  have htop : pt (ω, 1) ∈ Part ω s 2 := pt_mem_part.2
    ⟨⟨hr2, by norm_num⟩, fun _ _ ↦ rfl⟩
  have hmem (S : Set I) (hS : IsPreconnected S) (htS : t ∈ S) {u : I} (hu : u ∈ S)
      (hue : e u ∈ ({e 0, e 1} : Set Tree)) : ∃ v ∈ S, e v = pt (ω, s) :=
    mem_of_separates (hS.image _ he.continuous.continuousOn) ⟨t, htS, ht⟩ htop ⟨u, hu, rfl⟩
      fun h ↦ hsub h hue
  obtain ⟨u, hu, hue⟩ := hmem (Icc 0 t) isPreconnected_Icc ⟨t.property.1, le_rfl⟩
    ⟨le_rfl, t.property.1⟩ (Or.inl rfl)
  obtain ⟨v, hv, hve⟩ := hmem (Icc t 1) isPreconnected_Icc ⟨le_rfl, t.property.2⟩
    ⟨t.property.2, le_rfl⟩ (Or.inr rfl)
  have huv : u = v := he.injective (hue.trans hve.symm)
  have hut : u = t := hu.2.antisymm (huv ▸ hv.1)
  have h2 : (s : I) = 1 := (pt_eq.1 (hue.symm.trans (hut ▸ ht))).1
  exact hr2.ne (congrArg Subtype.val h2)

private theorem not_isFiniteTreeSpace : ¬ IsFiniteTreeSpace Tree := by
  rintro ⟨-, h⟩
  have hinj : Function.Injective fun ω : Word ↦ pt (ω, 1) := fun ω ω' h ↦
    funext fun k ↦ (pt_eq.1 h).2 k (lev_lt_one k)
  exact infinite_range_of_injective hinj (h.subset (range_subset_iff.2 isEndpoint))

/-! ### The mean -/

/-- The mean of two points. -/
private noncomputable def mean (z : Tree × Tree) : Tree :=
  pt (-((Function.surjInv surjective_pt z.1).1 + (Function.surjInv surjective_pt z.2).1),
    min (Function.surjInv surjective_pt z.1).2 (Function.surjInv surjective_pt z.2).2)

private theorem mean_pt (p q : Word × I) : mean (pt p, pt q) = pt (-(p.1 + q.1), min p.2 q.2) := by
  obtain ⟨h1, h2⟩ := pt_eq.1 (Function.surjInv_eq surjective_pt (pt p))
  obtain ⟨h3, h4⟩ := pt_eq.1 (Function.surjInv_eq surjective_pt (pt q))
  refine pt_eq.2 ⟨by rw [h1, h3], fun k hk ↦ ?_⟩
  have hk' : (⟨lev k, lev_nonneg k, (lev_lt_one k).le⟩ : I) < min _ _ := hk
  obtain ⟨h5, h6⟩ := lt_min_iff.1 hk'
  change -(_ + _) = -(p.1 k + q.1 k)
  rw [h2 k h5, h4 k h6]

private theorem mean_comm (x y : Tree) : mean (x, y) = mean (y, x) := by
  obtain ⟨p, rfl⟩ := surjective_pt x
  obtain ⟨q, rfl⟩ := surjective_pt y
  rw [mean_pt, mean_pt, add_comm, min_comm]

private theorem mean_self (x : Tree) : mean (x, x) = x := by
  obtain ⟨p, rfl⟩ := surjective_pt x
  rw [mean_pt, min_self]
  congr 1
  refine Prod.ext (funext fun k ↦ ?_) rfl
  change -(p.1 k + p.1 k) = p.1 k
  generalize p.1 k = a
  revert a
  decide

private theorem continuous_mean : Continuous mean := by
  have h1 : IsQuotientMap (Prod.map pt pt) :=
    (continuous_pt.prodMap continuous_pt).isClosedMap.isQuotientMap
      (continuous_pt.prodMap continuous_pt) (surjective_pt.prodMap surjective_pt)
  refine h1.continuous_iff.2 ?_
  have h2 : mean ∘ Prod.map pt pt = fun z ↦ pt (-(z.1.1 + z.2.1), min z.1.2 z.2.2) :=
    funext fun z ↦ mean_pt z.1 z.2
  rw [h2]
  exact continuous_pt.comp (by fun_prop)

/-- The mean is open. -/
private theorem isOpenMap_mean : IsOpenMap mean := by
  have key {ω ω' : Word} {s t : I} (hts : t ≤ s) {O O' : Set Tree} (hO : O ∈ 𝓝 (pt (ω, s)))
      (hO' : O' ∈ 𝓝 (pt (ω', t))) : mean '' (O ×ˢ O') ∈ 𝓝 (mean (pt (ω, s), pt (ω', t))) := by
    rw [mean_pt, min_eq_right hts]
    obtain ⟨a, b, ha, hb, hab⟩ := exists_part_subset hO'
    -- heights near `t`
    have h1 : Continuous fun r : I ↦ pt (ω, max s r) := continuous_pt.comp (by fun_prop)
    have h2 : ∀ᶠ r in 𝓝 t, pt (ω, max s r) ∈ O :=
      h1.continuousAt (by rwa [max_eq_left hts])
    obtain ⟨δ, hδ, h2⟩ := Metric.eventually_nhds_iff.1 h2
    refine mem_of_superset ((isOpen_part (-(ω + ω')) (max a (t - δ)) (min b (t + δ))).mem_nhds
      (pt_mem_part.2 ⟨⟨max_lt ha (sub_lt_self _ hδ), lt_min hb (lt_add_of_pos_right _ hδ)⟩,
        fun _ _ ↦ rfl⟩)) ?_
    rintro _ ⟨⟨ζ, r⟩, ⟨⟨hr1, hr2⟩, hζ⟩, rfl⟩
    obtain ⟨h3, h4⟩ := max_lt_iff.1 hr1
    obtain ⟨h5, h6⟩ := lt_min_iff.1 hr2
    refine ⟨(pt (ω, max s r), pt (-(ζ + ω), r)),
      ⟨h2 ?_, hab (pt_mem_part.2 ⟨⟨h3, h5⟩, fun k hk ↦ ?_⟩)⟩, ?_⟩
    · exact abs_lt.2 ⟨by change -δ < (r : ℝ) - t; linarith, by change (r : ℝ) - t < δ; linarith⟩
    · have h7 : ζ k = -(ω k + ω' k) := hζ k (hk.trans (le_max_left _ _))
      change -(ζ k + ω k) = ω' k
      rw [h7]
      ring
    · rw [mean_pt, min_eq_right (le_max_right s r)]
      congr 1
      refine Prod.ext ?_ rfl
      change -(ω + -(ζ + ω)) = ζ
      abel
  refine isOpenMap_iff_nhds_le.2 fun ⟨x, y⟩ U hU ↦ ?_
  obtain ⟨O, hO, O', hO', hOU⟩ := mem_nhds_prod_iff.1 (mem_map.1 hU)
  obtain ⟨⟨ω, s⟩, rfl⟩ := surjective_pt x
  obtain ⟨⟨ω', t⟩, rfl⟩ := surjective_pt y
  rcases le_total t s with hts | hts
  · exact mem_of_superset (key hts hO hO') (image_subset_iff.2 hOU)
  · rw [mean_comm]
    refine mem_of_superset (key hts hO' hO) ?_
    rintro _ ⟨⟨y, x⟩, ⟨hy, hx⟩, rfl⟩
    rw [mean_comm]
    exact hOU ⟨hx, hy⟩

/-! ### Unordered pairs -/

/-- The unordered pair of two points. -/
private def pair (z : Tree × Tree) : SymmetricProductSpace Tree 2 :=
  ⟨⟨{z.1, z.2}, (toFinite _).isClosed, z.1, Or.inl rfl⟩, toFinite _,
    (ncard_insert_le _ _).trans (by rw [ncard_singleton])⟩

private theorem continuous_pair : Continuous pair := by
  refine continuous_induced_rng.2 (continuous_generateFrom_iff.2 ?_)
  rintro _ (⟨U, hU, rfl⟩ | ⟨U, hU, rfl⟩)
  · have h : {z : Tree × Tree | ({z.1, z.2} : Set Tree) ⊆ U} = U ×ˢ U := by
      ext z; simp [insert_subset_iff]
    change IsOpen {z : Tree × Tree | ({z.1, z.2} : Set Tree) ⊆ U}
    rw [h]
    exact hU.prod hU
  · have h : {z : Tree × Tree | (({z.1, z.2} : Set Tree) ∩ U).Nonempty} =
        Prod.fst ⁻¹' U ∪ Prod.snd ⁻¹' U := by
      ext z
      constructor
      · rintro ⟨x, rfl | rfl, hx⟩
        exacts [Or.inl hx, Or.inr hx]
      · rintro (hx | hx)
        exacts [⟨_, Or.inl rfl, hx⟩, ⟨_, Or.inr rfl, hx⟩]
    change IsOpen {z : Tree × Tree | (({z.1, z.2} : Set Tree) ∩ U).Nonempty}
    rw [h]
    exact (hU.preimage continuous_fst).union (hU.preimage continuous_snd)

private theorem surjective_pair : Function.Surjective pair := by
  rintro ⟨⟨F, hF, x, hx⟩, hfin, hcard⟩
  suffices h : ∃ y, F = {x, y} by
    obtain ⟨y, rfl⟩ := h
    exact ⟨(x, y), rfl⟩
  by_cases h : ∃ y ∈ F, y ≠ x
  · obtain ⟨y, hy, hyx⟩ := h
    refine ⟨y, (eq_of_subset_of_ncard_le (insert_subset hx (singleton_subset_iff.2 hy)) ?_
      hfin).symm⟩
    rw [ncard_pair hyx.symm]
    exact hcard
  · push Not at h
    refine ⟨x, ?_⟩
    rw [pair_eq_singleton]
    exact Subset.antisymm (fun y hy ↦ h y hy) (singleton_subset_iff.2 hx)

private theorem mean_eq {z w : Tree × Tree} (h : pair z = pair w) : mean z = mean w := by
  have h1 : ({z.1, z.2} : Set Tree) = {w.1, w.2} := congrArg (fun F ↦ F.val.val) h
  rcases pair_eq_pair_iff.1 h1 with ⟨h2, h3⟩ | ⟨h2, h3⟩
  · rw [show z = w from Prod.ext h2 h3]
  · rw [show z = (w.2, w.1) from Prod.ext h2 h3, mean_comm]

/-- There is a dendrite which is not a finite tree and has an open mean. -/
public theorem op4213 : IllanesNonTreeDendriteOpenMean := by
  have hT : T2Space (SymmetricProductSpace Tree 2) := by
    have := IsEmbedding.subtypeVal (p := fun K : VietorisHyperspace Tree ↦
      K.val.Finite ∧ K.val.ncard ≤ 2)
    exact this.t2Space
  let m (F : SymmetricProductSpace Tree 2) : Tree := mean (Function.surjInv surjective_pair F)
  have hm (z : Tree × Tree) : m (pair z) = mean z :=
    mean_eq (Function.surjInv_eq surjective_pair _)
  have hmp : m ∘ pair = mean := funext hm
  refine ⟨Tree, inferInstance, dendriteSpace, not_isFiniteTreeSpace, m, ?_, fun O hO ↦ ?_,
    fun x F hF ↦ ?_⟩
  · refine (continuous_pair.isClosedMap.isQuotientMap continuous_pair
      surjective_pair).continuous_iff.2 ?_
    rw [hmp]
    exact continuous_mean
  · rw [← image_preimage_eq O surjective_pair, ← image_comp, hmp]
    exact isOpenMap_mean _ (hO.preimage continuous_pair)
  · have h1 : F = pair (x, x) := by
      refine Subtype.ext (Subtype.ext (hF.trans ?_))
      exact (pair_eq_singleton x).symm
    rw [h1, hm, mean_self]

end TopologyByExample.OpenProblems.Resolved.OpenMean
