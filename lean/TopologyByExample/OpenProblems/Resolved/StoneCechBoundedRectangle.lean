/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2
public import TopologyByExample.OpenProblems.QagtPartQ1
public import Mathlib.Topology.UrysohnsLemma

/-!
# The Stone–Čech projection over a bounded rectangle

The projection maps the closure of the rectangle onto the product of closures.
Injectivity turns it into a homeomorphism, so bounded restrictions extend by truncation.
Conversely, extension lets us separate points in a single fibre.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

public section

namespace TopologyByExample.OpenProblems.Resolved.StoneCechBoundedRectangle

open Set Topology QagtPartQ1

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]

private theorem project (A : Set X) (B : Set Y)
    (π : StoneCech (X × Y) → StoneCech X × StoneCech Y) (hc : Continuous π)
    (he : ∀ z : X × Y, π (stoneCechUnit z) = (stoneCechUnit z.1, stoneCechUnit z.2)) :
    ∃ f : ↥(closure (stoneCechUnit '' (A ×ˢ B))) →
        ↥(closure (stoneCechUnit '' A)) × ↥(closure (stoneCechUnit '' B)),
      Continuous f ∧ Function.Surjective f ∧ ∀ z, ((f z).1.val, (f z).2.val) = π z := by
  have hi : π '' (stoneCechUnit '' (A ×ˢ B)) =
      (stoneCechUnit '' A) ×ˢ (stoneCechUnit '' B) := by
    ext q
    constructor
    · rintro ⟨_, ⟨⟨a, b⟩, ⟨ha, hb⟩, rfl⟩, rfl⟩
      rw [he]
      exact ⟨⟨a, ha, rfl⟩, ⟨b, hb, rfl⟩⟩
    rintro ⟨⟨a, ha, ha'⟩, ⟨b, hb, hb'⟩⟩
    exact ⟨_, ⟨(a, b), ⟨ha, hb⟩, rfl⟩, (he _).trans (Prod.ext ha' hb')⟩
  have him : π '' closure (stoneCechUnit '' (A ×ˢ B)) =
      closure (stoneCechUnit '' A) ×ˢ closure (stoneCechUnit '' B) := by
    rw [image_closure_of_isCompact isClosed_closure.isCompact hc.continuousOn, hi, closure_prod_eq]
  have hm (z : ↥(closure (stoneCechUnit '' (A ×ˢ B)))) :
      π z ∈ closure (stoneCechUnit '' A) ×ˢ closure (stoneCechUnit '' B) :=
    him ▸ mem_image_of_mem π z.property
  refine ⟨fun z ↦ (⟨(π z).1, (hm z).1⟩, ⟨(π z).2, (hm z).2⟩),
    ((hc.comp continuous_subtypeVal).fst.subtype_mk _).prodMk
      ((hc.comp continuous_subtypeVal).snd.subtype_mk _), ?_, fun _ ↦ rfl⟩
  rintro ⟨x, y⟩
  have h : (x.val, y.val) ∈ π '' closure (stoneCechUnit '' (A ×ˢ B)) :=
    him.symm ▸ (show (x.val, y.val) ∈ _ ×ˢ _ from ⟨x.property, y.property⟩)
  obtain ⟨z, hz, heq⟩ := h
  exact ⟨⟨z, hz⟩, Prod.ext (Subtype.ext (congrArg Prod.fst heq))
    (Subtype.ext (congrArg Prod.snd heq))⟩

/-- The injectivity and real-function extension formulations are equivalent. -/
theorem projection_iff :
    ArhangelskiiTkachenkoGroups2.StoneCechClosureProductBoundedSubsets ↔
      SanchisGlicksbergEqualityForBoundedProducts := by
  constructor
  · intro h X Y _ _ A B tx ty ha hb hab f
    have hu : Continuous (fun p : X × Y ↦ (stoneCechUnit p.1, stoneCechUnit p.2)) :=
      (continuous_stoneCechUnit.comp continuous_fst).prodMk
        (continuous_stoneCechUnit.comp continuous_snd)
    obtain ⟨p, hp, hs, he⟩ := project A B _ (continuous_stoneCechExtend hu)
      (stoneCechExtend_stoneCechUnit hu)
    have hi := h X Y A B tx ty ha hb hab _ (continuous_stoneCechExtend hu)
      (stoneCechExtend_stoneCechUnit hu)
    have hinj : Function.Injective p := by
      intro x y hxy
      apply Subtype.ext
      apply hi x.property y.property
      rw [← he, ← he, hxy]
    let K := closure (stoneCechUnit '' (A ×ˢ B))
    have : CompactSpace K := isCompact_iff_compactSpace.mp isClosed_closure.isCompact
    let e := Continuous.homeoOfEquivCompactToT2 (f := Equiv.ofBijective p ⟨hinj, hs⟩) hp
    obtain ⟨M, hm⟩ := hab f
    let g (z : X × Y) : Icc (-|M|) |M| :=
      ⟨max (-|M|) (min (f z) |M|), le_max_left _ _,
        max_le (neg_le_self (abs_nonneg _)) (min_le_right _ _)⟩
    have hg : Continuous g :=
      (continuous_const.max (f.continuous.min continuous_const)).subtype_mk _
    refine ⟨⟨fun z ↦ (stoneCechExtend hg (e.symm z).val).val, continuous_subtypeVal.comp
      ((continuous_stoneCechExtend hg).comp (continuous_subtypeVal.comp e.symm.continuous))⟩, ?_⟩
    intro x y a b ha' hb' hx hy
    let z : K := ⟨stoneCechUnit (a, b), subset_closure ⟨_, ⟨ha', hb'⟩, rfl⟩⟩
    have hz : e z = (x, y) := by
      have hz' : ((p z).1.val, (p z).2.val) = (x.val, y.val) := by
        rw [he, hx, hy]
        exact stoneCechExtend_stoneCechUnit hu (a, b)
      exact Prod.ext (Subtype.ext (congrArg Prod.fst hz')) (Subtype.ext (congrArg Prod.snd hz'))
    change (stoneCechExtend hg (e.symm (x, y)).val).val = f (a, b)
    rw [← hz, e.symm_apply_apply]
    change (stoneCechExtend hg (stoneCechUnit (a, b))).val = _
    rw [stoneCechExtend_stoneCechUnit]
    have hv := abs_le.mp ((hm (a, b) ⟨ha', hb'⟩).trans (le_abs_self _))
    exact (congrArg (max (-|M|)) (min_eq_left hv.2)).trans (max_eq_right hv.1)
  intro h X Y _ _ A B tx ty ha hb hab π hc he
  obtain ⟨p, hp, _, heq⟩ := project A B π hc he
  intro x hx y hy hxy
  by_contra hn
  obtain ⟨f, fx, fy, _⟩ := exists_continuous_zero_one_of_isClosed
    (isClosed_singleton (x := x)) (isClosed_singleton (x := y)) (disjoint_singleton.mpr hn)
  obtain ⟨g, hg⟩ := h X Y A B tx ty ha hb hab (f.comp ⟨_, continuous_stoneCechUnit⟩)
  let S := stoneCechUnit '' (A ×ˢ B)
  have hd : Dense {z : ↥(closure S) | z.val ∈ S} := by
    apply Subtype.dense_iff.mpr
    exact closure_mono (fun z hz ↦ ⟨⟨z, subset_closure hz⟩, hz, rfl⟩)
  have hall : (fun z : ↥(closure S) ↦ g (p z)) = fun z ↦ f z.val := by
    apply Continuous.ext_on hd (g.continuous.comp hp) (f.continuous.comp continuous_subtypeVal)
    rintro ⟨_, hz⟩ ⟨⟨a, b⟩, ⟨ha', hb'⟩, rfl⟩
    have hu := (heq ⟨_, hz⟩).trans (he (a, b))
    exact hg _ _ a b ha' hb' (congrArg Prod.fst hu) (congrArg Prod.snd hu)
  have hu := (heq ⟨x, hx⟩).trans (hxy.trans (heq ⟨y, hy⟩).symm)
  have hv : p ⟨x, hx⟩ = p ⟨y, hy⟩ :=
    Prod.ext (Subtype.ext (congrArg Prod.fst hu)) (Subtype.ext (congrArg Prod.snd hu))
  have hf : f x = f y := (congrFun hall ⟨x, hx⟩).symm.trans
    ((congrArg g hv).trans (congrFun hall ⟨y, hy⟩))
  exact zero_ne_one ((fx (mem_singleton x)).symm.trans (hf.trans (fy (mem_singleton y))))

end TopologyByExample.OpenProblems.Resolved.StoneCechBoundedRectangle
