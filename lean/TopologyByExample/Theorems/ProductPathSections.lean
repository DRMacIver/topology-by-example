/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ProductPaths
public import Mathlib.Topology.Perfect
import Mathlib.Tactic.TypeStar

/-!
# Lifting injective paths from a product

Consider a projection onto a product with a continuous section. Suppose the
section point of each fibre specialises to every point of the fibre. Distinct
projections allow us to lift an injective path by changing its endpoints.
To join distinct points over the same pair, traverse an injective path in
the second coordinate in both directions, using two different values of
the first coordinate on the interiors of the two legs.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Function Topology
open scoped unitInterval

namespace TopologyByExample.ProductPaths

variable {X Y Z : Type*} [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace Z]

private theorem continuous_update_of_specializes {f : I → X} {t : I} {x : X}
    (hf : Continuous f) (hx : f t ⤳ x) : Continuous (Function.update f t x) := by
  rw [← continuousOn_univ, continuousOn_update_iff]
  exact ⟨hf.continuousOn, fun _ ↦
    (hf.continuousAt.tendsto.mono_left nhdsWithin_le_nhds).mono_right hx.nhds_le_nhds⟩

/-- Specialising the two endpoint values of a path preserves continuity. -/
theorem specialize_endpoints {x y : X} {f : I → X} (hf : Continuous f)
    (hx : f 0 ⤳ x) (hy : f 1 ⤳ y) :
    ∃ p : Path x y, ∀ t, t ≠ 0 → t ≠ 1 → p t = f t := by
  have h : Function.update f 0 x 1 ⤳ y := by rwa [update_of_ne one_ne_zero]
  refine ⟨⟨⟨_, continuous_update_of_specializes (continuous_update_of_specializes hf hx) h⟩,
    ?_, ?_⟩, fun t ht ht' ↦ ?_⟩
  · exact (update_of_ne zero_ne_one _ _).trans (update_self _ _ _)
  · exact update_self _ _ _
  · exact (update_of_ne ht' _ _).trans (update_of_ne ht _ _)

private theorem different_images (r : X → Y) (i : Y → X) (hi : Continuous i)
    (hri : LeftInverse r i) (hs : ∀ x, i (r x) ⤳ x) [InjectivelyPathConnectedSpace Y]
    {x y : X} (hxy : r x ≠ r y) : ∃ p : Path x y, Injective p := by
  obtain ⟨q, hq⟩ := InjectivelyPathConnectedSpace.exists_injective_path _ _ hxy
  obtain ⟨p, hp⟩ := specialize_endpoints (hi.comp q.continuous)
    (show i (q 0) ⤳ x by rw [q.source]; exact hs x)
    (show i (q 1) ⤳ y by rw [q.target]; exact hs y)
  have he (t : I) : r (p t) = q t := by
    by_cases h : t = 0
    · rw [h, p.source, q.source]
    by_cases h' : t = 1
    · rw [h', p.target, q.target]
    rw [hp t h h']
    exact hri _
  exact ⟨p, fun s t h ↦ hq ((he s).symm.trans ((congrArg r h).trans (he t)))⟩

private theorem leg (r : X → Y × Z) (i : Y × Z → X) (hi : Continuous i)
    (hri : LeftInverse r i) (hs : ∀ x, i (r x) ⤳ x)
    {x : X} {y v : Y} {a b : Z} (hx : r x = (y, a)) (hv : v ⤳ y) (q : Path a b) :
    ∃ p : Path x (i (y, b)), (∀ t, (r (p t)).2 = q t) ∧
      ∀ t, t ≠ 0 → t ≠ 1 → (r (p t)).1 = v := by
  obtain ⟨p, hp⟩ := specialize_endpoints (hi.comp
    ((continuous_const (y := v)).prodMk q.continuous))
    (show i (v, q 0) ⤳ x by
      rw [q.source]
      exact ((hv.prod (specializes_refl a)).map hi).trans (hx ▸ hs x))
    (show i (v, q 1) ⤳ i (y, b) by
      rw [q.target]
      exact (hv.prod specializes_rfl).map hi)
  have he (t : I) (ht : t ≠ 0) (ht' : t ≠ 1) : r (p t) = (v, q t) := by
    rw [hp t ht ht']
    exact hri _
  refine ⟨p, fun t ↦ ?_, fun t ht ht' ↦ congrArg Prod.fst (he t ht ht')⟩
  by_cases h : t = 0
  · rw [h, p.source, q.source, hx]
  by_cases h' : t = 1
  · rw [h', p.target, q.target, hri]
  exact congrArg Prod.snd (he t h h')

/-- A product with an injectively path connected nontrivial second factor
supports injective paths between all points of the total space, provided
the path connected first factor admits a strict generalisation at each point. -/
theorem injective_of_section [PathPreconnectedSpace Y] [InjectivelyPathConnectedSpace Z]
    [Nontrivial Z] (r : X → Y × Z) (i : Y × Z → X) (hi : Continuous i)
    (hri : LeftInverse r i) (hs : ∀ x, i (r x) ⤳ x)
    (hY : ∀ y : Y, ∃ v, v ⤳ y ∧ v ≠ y) : InjectivelyPathConnectedSpace X := by
  refine ⟨fun x x' hxx' ↦ ?_⟩
  by_cases he : r x = r x'
  · obtain ⟨y, a, hx⟩ : ∃ y a, r x = (y, a) := ⟨_, _, rfl⟩
    obtain ⟨v, hv, hn⟩ := hY y
    obtain ⟨b, hb⟩ := exists_ne a
    obtain ⟨q, hq⟩ := InjectivelyPathConnectedSpace.exists_injective_path a b hb.symm
    obtain ⟨p, hp, hpv⟩ := leg r i hi hri hs hx hv q
    obtain ⟨p', hp', hpy⟩ := leg r i hi hri hs (he.symm.trans hx) (specializes_refl y) q
    have match_time {f g : I → X} (hf : ∀ t, (r (f t)).2 = q t)
        (hg : ∀ t, (r (g t)).2 = q t) ⦃s t : I⦄ (h : f s = g t) : s = t :=
      hq ((hf s).symm.trans ((congrArg (fun z ↦ (r z).2) h).trans (hg t)))
    have hinj : Injective p' := match_time hp' hp'
    refine ⟨p.trans p'.symm, injective_trans (match_time hp hp)
      (hinj.comp unitInterval.symm_bijective.injective) ?_⟩
    intro s t h
    change p s = p' (unitInterval.symm t) at h
    rw [← match_time hp hp' h] at h
    by_cases hz : s = 0
    · rw [hz, p.source, p'.source] at h
      exact (hxx' h).elim
    by_cases ho : s = 1
    · rw [ho, p.target]
    exact (hn ((hpv s hz ho).symm.trans
      ((congrArg (fun z ↦ (r z).1) h).trans (hpy s hz ho)))).elim
  · have : InjectivelyPathConnectedSpace (Y × Z) := injective
    exact different_images r i hi hri hs he

/-- The local version uses small open rectangles. Perfectness ensures the
second-coordinate neighbourhood always contains a second point. -/
theorem locallyInjective_of_section [LocallyPathConnectedSpace Y]
    [LocallyInjectivelyPathConnectedSpace Z] [PerfectSpace Z]
    (r : X → Y × Z) (i : Y × Z → X) (hr : Continuous r) (hi : Continuous i)
    (hri : LeftInverse r i) (hs : ∀ x, i (r x) ⤳ x)
    (hY : ∀ y : Y, ∃ v, v ⤳ y ∧ v ≠ y) : LocallyInjectivelyPathConnectedSpace X := by
  refine ⟨fun x O ho hx ↦ ?_⟩
  obtain ⟨V, W, hv, hw, hxv, hxw, hsub⟩ := isOpen_prod_iff.mp (ho.preimage hi)
    (r x).1 (r x).2 ((hs x).mem_open ho hx)
  obtain ⟨B, ⟨hb, hxb, hpath⟩, hbv⟩ :=
    (isOpen_isPathConnected_basis _).mem_iff.mp (hv.mem_nhds hxv)
  obtain ⟨C, hc, hxc, hcw, harc⟩ :=
    LocallyInjectivelyPathConnectedSpace.exists_open _ W hw hxw
  obtain ⟨z, hz, hzc⟩ := (accPt_iff_frequently.mp (hc.preperfect _ hxc)).exists
  have : Nontrivial C := ⟨⟨⟨z, hzc⟩, ⟨_, hxc⟩, fun e ↦ hz (congrArg Subtype.val e)⟩⟩
  have : PathConnectedSpace B := isPathConnected_iff_pathConnectedSpace.mp hpath
  let U := O ∩ r ⁻¹' (B ×ˢ C)
  let r' (u : U) : B × C :=
    (⟨(r u.val).1, u.property.2.1⟩, ⟨(r u.val).2, u.property.2.2⟩)
  let i' (w : B × C) : U :=
    ⟨i (w.1.val, w.2.val), hsub ⟨hbv w.1.property, hcw w.2.property⟩,
      show r (i (w.1.val, w.2.val)) ∈ B ×ˢ C by
        rw [hri]; exact ⟨w.1.property, w.2.property⟩⟩
  refine ⟨U, ho.inter ((hb.prod hc).preimage hr), ⟨hx, hxb, hxc⟩, inter_subset_left,
    injective_of_section r' i' ?_ ?_ ?_ ?_⟩
  · exact (hi.comp ((continuous_subtypeVal.comp continuous_fst).prodMk
      (continuous_subtypeVal.comp continuous_snd))).subtype_mk _
  · exact fun w ↦ Prod.ext (Subtype.ext (congrArg Prod.fst (hri (w.1.val, w.2.val))))
      (Subtype.ext (congrArg Prod.snd (hri (w.1.val, w.2.val))))
  · exact fun u ↦ (subtype_specializes_iff _ _).mpr (hs u.val)
  · intro y
    obtain ⟨v, hvy, hne⟩ := hY y.val
    exact ⟨⟨v, hvy.mem_open hb y.property⟩, (subtype_specializes_iff _ _).mpr hvy,
      fun e ↦ hne (congrArg Subtype.val e)⟩

end TopologyByExample.ProductPaths
