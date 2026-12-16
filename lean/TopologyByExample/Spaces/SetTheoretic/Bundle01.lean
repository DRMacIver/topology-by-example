/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Analysis.Normed.Lp.lpSpace
public import TopologyByExample.Theorems.ArcConnectedness
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.General.Bundle03
public import TopologyByExample.Theorems.Submetrizable

/-!
# `TopologyByExample.Spaces.SetTheoretic.Bundle01`

Consolidated from 2 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Spaces.CountableExceptionHedgehog
section _Consolidated_001

/-!
# A hedgehog with continuum many spines and a countable-exception hub

Take a hub `∗` and, for each real `i`, a spine `{i} × ℝ`, where height `t → -∞` means approaching
the hub. A set `U` is open when its trace on each spine is open, and, if `∗ ∈ U`, `U` contains a
lower ray of every spine and all of every spine except for countably many spines.

* The space has cardinality `𝔠`.
* It is Hausdorff, and locally arc connected: a point of a spine has small
  open intervals of its spine as neighbourhoods; an open set `U ∋ ∗` contains the open *star*
  of points `(i, t)` with `(i, t') ∈ U` for all `t' ≤ t`, and two points of the star are joined
  inside it by an arc along a spine or through the hub, using `u ↦ (i, s + 1 - 1/u)` near the hub.
* It is not countably tight: the hub lies in the closure of the set of points `(i, 0)`, but not
  in the closure of any countable part of it, since one can delete the upper halves of countably
  many spines from a neighbourhood of the hub.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster. The Hausdorff property was added by Claude Opus 5.5 working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology Filter Function Cardinal

namespace TopologyByExample.CountableExceptionHedgehog

/-- The points: a hub, and the points `(i, t)` of the spines. -/
def Space : Type := Option (ℝ × ℝ)

/-- The hub. -/
def hub : Space := (none : Option (ℝ × ℝ))

/-- The point at height `t` on spine `i`. -/
def arm (i t : ℝ) : Space := (some (i, t) : Option (ℝ × ℝ))

/-- Open sets: open trace on each spine; if the hub belongs to the set, it contains a lower ray of
every spine and all but countably many whole spines. -/
def IsOpenSet (U : Set Space) : Prop :=
  (∀ i, IsOpen (arm i ⁻¹' U)) ∧
    (hub ∈ U → (∀ i, ∃ M : ℝ, ∀ t < M, arm i t ∈ U) ∧ {i | ∃ t, arm i t ∉ U}.Countable)

/-- The topology of the hedgehog. -/
instance : TopologicalSpace Space where
  IsOpen := IsOpenSet
  isOpen_univ := ⟨fun _ ↦ isOpen_univ, fun _ ↦ ⟨fun _ ↦ ⟨0, fun _ _ ↦ mem_univ _⟩, by simp⟩⟩
  isOpen_inter s t hs ht := by
    refine ⟨fun i ↦ (hs.1 i).inter (ht.1 i), fun h ↦ ?_⟩
    obtain ⟨hs1, hs2⟩ := hs.2 h.1
    obtain ⟨ht1, ht2⟩ := ht.2 h.2
    refine ⟨fun i ↦ ?_, (hs2.union ht2).mono ?_⟩
    · obtain ⟨M, hM⟩ := hs1 i
      obtain ⟨N, hN⟩ := ht1 i
      exact ⟨min M N, fun t htM ↦ ⟨hM t (htM.trans_le (min_le_left _ _)),
        hN t (htM.trans_le (min_le_right _ _))⟩⟩
    · rintro i ⟨t, ht⟩
      by_contra hc
      simp only [mem_union, mem_ofPred_eq, not_or, not_exists, not_not] at hc
      exact ht ⟨hc.1 t, hc.2 t⟩
  isOpen_sUnion S hS := by
    refine ⟨fun i ↦ ?_, fun h ↦ ?_⟩
    · rw [preimage_sUnion]; exact isOpen_biUnion fun s hs ↦ (hS s hs).1 i
    · obtain ⟨s, hsS, hs⟩ := h
      obtain ⟨h1, h2⟩ := (hS s hsS).2 hs
      refine ⟨fun i ↦ ?_, h2.mono ?_⟩
      · obtain ⟨M, hM⟩ := h1 i
        exact ⟨M, fun t ht ↦ ⟨s, hsS, hM t ht⟩⟩
      · rintro i ⟨t, ht⟩
        exact ⟨t, fun h' ↦ ht ⟨s, hsS, h'⟩⟩

/-- Spine points are determined by their spine and height. -/
theorem arm_inj {i j t u : ℝ} : arm i t = arm j u ↔ i = j ∧ t = u := by
  change (some (i, t) : Option (ℝ × ℝ)) = some (j, u) ↔ _
  simp

/-- A spine point is not the hub. -/
theorem arm_ne_hub (i t : ℝ) : arm i t ≠ hub := Option.some_ne_none _

/-- Every point is the hub or a spine point. -/
theorem eq_hub_or_arm (z : Space) : z = hub ∨ ∃ i t, z = arm i t := by
  rcases z with _ | ⟨i, t⟩
  · exact Or.inl rfl
  · exact Or.inr ⟨i, t, rfl⟩

/-- Each spine is continuously embedded. -/
theorem continuous_arm (i : ℝ) : Continuous (arm i) :=
  continuous_def.2 fun _ hU ↦ hU.1 i

/-! ### Paths -/

/-- Restriction of a path to a set containing its image. -/
def restrictPath {X : Type*} [TopologicalSpace X] {V : Set X} {x y : X} (p : Path x y)
    (h : ∀ u, p u ∈ V) : Path (⟨x, by simpa using h 0⟩ : V) ⟨y, by simpa using h 1⟩ where
  toFun u := ⟨p u, h u⟩
  continuous_toFun := p.continuous.subtype_mk _
  source' := Subtype.ext p.source
  target' := Subtype.ext p.target

/-- A set in which any two distinct points are joined by an injective path is arc connected. -/
theorem injectivelyPathConnectedSpace_of {X : Type*} [TopologicalSpace X] {V : Set X}
    (h : ∀ x ∈ V, ∀ y ∈ V, x ≠ y → ∃ p : Path x y, Injective p ∧ ∀ u, p u ∈ V) :
    TopologyByExample.InjectivelyPathConnectedSpace V := by
  refine ⟨fun x y hxy ↦ ?_⟩
  obtain ⟨p, hp, hpV⟩ := h x.val x.property y.val y.property fun h' ↦ hxy (Subtype.ext h')
  exact ⟨restrictPath p hpV, fun u v huv ↦ hp (congrArg Subtype.val huv)⟩

/-- Concatenating two injective paths meeting only at the junction gives an injective path. -/
theorem trans_injective {X : Type*} [TopologicalSpace X] {x y z : X} (p : Path x y)
    (q : Path y z) (hp : Injective p) (hq : Injective q)
    (hpq : ∀ s t, p s = q t → (t : ℝ) = 0) : Injective (p.trans q) := by
  intro s t hst
  rw [Path.trans_apply, Path.trans_apply] at hst
  split_ifs at hst with h1 h2 h2
  · have := congrArg Subtype.val (hp hst)
    simp only at this
    exact Subtype.ext (by linarith)
  · have := hpq _ _ hst
    simp only at this
    linarith
  · have := hpq _ _ hst.symm
    simp only at this
    linarith
  · have := congrArg Subtype.val (hq hst)
    simp only at this
    exact Subtype.ext (by linarith)

/-- The height along the leg towards the hub. -/
noncomputable def legFun (s : ℝ) (u : unitInterval) : ℝ := s + 1 - (u : ℝ)⁻¹

/-- The leg height is continuous away from `0`. -/
theorem continuousOn_legFun (s : ℝ) : ContinuousOn (legFun s) {u | 0 < (u : ℝ)} :=
  continuousOn_const.sub (continuous_subtypeVal.continuousOn.inv₀ fun _ hu ↦ ne_of_gt hu)

/-- The leg from the hub to the point `(i, s)`. -/
noncomputable def legPath (i s : ℝ) : Path hub (arm i s) where
  toFun u := if (u : ℝ) = 0 then hub else arm i (legFun s u)
  continuous_toFun := by
    refine continuous_def.2 fun U hU ↦ ?_
    have hopen : IsOpen ({u : unitInterval | 0 < (u : ℝ)} ∩ legFun s ⁻¹' (arm i ⁻¹' U)) :=
      (continuousOn_legFun s).isOpen_inter_preimage
        (isOpen_lt continuous_const continuous_subtypeVal) (hU.1 i)
    by_cases hh : hub ∈ U
    · obtain ⟨M, hM⟩ := (hU.2 hh).1 i
      set δ : ℝ := (|M - s| + 2)⁻¹ with hδ
      have hδpos : 0 < δ := inv_pos.2 (by positivity)
      have hEq : (fun u : unitInterval ↦ if (u : ℝ) = 0 then hub else arm i (legFun s u)) ⁻¹' U =
          {u : unitInterval | (u : ℝ) < δ} ∪
            ({u : unitInterval | 0 < (u : ℝ)} ∩ legFun s ⁻¹' (arm i ⁻¹' U)) := by
        ext u
        simp only [mem_preimage, mem_union, mem_ofPred_eq, mem_inter_iff]
        by_cases h0 : (u : ℝ) = 0
        · simp only [h0, ite_true]
          exact ⟨fun _ ↦ Or.inl hδpos, fun _ ↦ hh⟩
        · have hpos : 0 < (u : ℝ) := lt_of_le_of_ne u.property.1 (Ne.symm h0)
          simp only [h0, ite_false]
          refine ⟨fun h ↦ Or.inr ⟨hpos, h⟩, ?_⟩
          rintro (h | ⟨-, h⟩)
          · refine hM _ ?_
            have h1 : δ⁻¹ < (u : ℝ)⁻¹ := (inv_lt_inv₀ hδpos hpos).2 h
            rw [hδ, inv_inv] at h1
            simp only [legFun]
            linarith [neg_abs_le (M - s)]
          · exact h
      rw [hEq]
      exact (isOpen_lt continuous_subtypeVal continuous_const).union hopen
    · have hEq : (fun u : unitInterval ↦ if (u : ℝ) = 0 then hub else arm i (legFun s u)) ⁻¹' U =
          {u : unitInterval | 0 < (u : ℝ)} ∩ legFun s ⁻¹' (arm i ⁻¹' U) := by
        ext u
        simp only [mem_preimage, mem_ofPred_eq, mem_inter_iff]
        by_cases h0 : (u : ℝ) = 0
        · simp only [h0, ite_true, lt_irrefl, false_and, iff_false]
          exact hh
        · have hpos : 0 < (u : ℝ) := lt_of_le_of_ne u.property.1 (Ne.symm h0)
          simp only [h0, ite_false, hpos, true_and]
      rw [hEq]
      exact hopen
  source' := by simp
  target' := by simp [legFun]

/-- Unfolding the leg. -/
theorem legPath_apply (i s : ℝ) (u : unitInterval) :
    legPath i s u = if (u : ℝ) = 0 then hub else arm i (legFun s u) := rfl

/-- The leg meets the hub only at its start. -/
theorem legPath_eq_hub {i s : ℝ} {u : unitInterval} (h : legPath i s u = hub) : (u : ℝ) = 0 := by
  rw [legPath_apply] at h
  by_contra h0
  simp only [h0, ite_false] at h
  exact arm_ne_hub _ _ h

/-- Points of the leg are the hub or points of spine `i` below height `s`. -/
theorem legPath_mem (i s : ℝ) (u : unitInterval) :
    legPath i s u = hub ∨ ∃ t ≤ s, legPath i s u = arm i t := by
  rw [legPath_apply]
  by_cases h0 : (u : ℝ) = 0
  · simp [h0]
  · refine Or.inr ⟨legFun s u, ?_, by simp [h0]⟩
    have hpos : 0 < (u : ℝ) := lt_of_le_of_ne u.property.1 (Ne.symm h0)
    have : 1 ≤ (u : ℝ)⁻¹ := one_le_inv₀ hpos |>.2 u.property.2
    simp only [legFun]
    linarith

/-- The legs are injective. -/
theorem legPath_injective (i s : ℝ) : Injective (legPath i s) := by
  intro u v huv
  rw [legPath_apply, legPath_apply] at huv
  by_cases hu : (u : ℝ) = 0 <;> by_cases hv : (v : ℝ) = 0
  · exact Subtype.ext (hu.trans hv.symm)
  · simp only [hu, hv, ite_true, ite_false] at huv; exact absurd huv.symm (arm_ne_hub _ _)
  · simp only [hu, hv, ite_true, ite_false] at huv; exact absurd huv (arm_ne_hub _ _)
  · simp only [hu, hv, ite_false, arm_inj, legFun, true_and, sub_right_inj, inv_inj] at huv
    exact Subtype.ext huv

/-- The segment of spine `i` between heights `a` and `b`. -/
noncomputable def segPath (i a b : ℝ) : Path (arm i a) (arm i b) where
  toFun u := arm i (a + (u : ℝ) * (b - a))
  continuous_toFun := (continuous_arm i).comp (by fun_prop)
  source' := by simp
  target' := by simp

/-- Unfolding the segment. -/
theorem segPath_apply (i a b : ℝ) (u : unitInterval) :
    segPath i a b u = arm i (a + (u : ℝ) * (b - a)) := rfl

/-- The segment between distinct heights is injective. -/
theorem segPath_injective {i a b : ℝ} (h : a ≠ b) : Injective (segPath i a b) := by
  intro s t hst
  simp only [segPath_apply, arm_inj, true_and, add_right_inj] at hst
  exact Subtype.ext (mul_right_cancel₀ (sub_ne_zero.2 h.symm) hst)

/-- The heights along a segment stay in any convex set containing the endpoints. -/
theorem seg_mem {S : Set ℝ} (hS : Convex ℝ S) {a b : ℝ} (ha : a ∈ S) (hb : b ∈ S)
    (u : unitInterval) : a + (u : ℝ) * (b - a) ∈ S := by
  simpa [smul_eq_mul] using hS.add_smul_sub_mem ha hb u.property

/-! ### Local arc connectedness -/

/-- The star of an open set around the hub. -/
def star (U : Set Space) : Set Space := {z | ∀ i t, z = arm i t → ∀ t' ≤ t, arm i t' ∈ U}

/-- The hub lies in every star. -/
theorem hub_mem_star (U : Set Space) : hub ∈ star U :=
  fun i t h ↦ absurd h.symm (arm_ne_hub i t)

/-- A spine point lies in the star when the spine below it lies in the set. -/
theorem arm_mem_star {U : Set Space} {i t : ℝ} :
    arm i t ∈ star U ↔ ∀ t' ≤ t, arm i t' ∈ U := by
  refine ⟨fun h ↦ h i t rfl, fun h j s hjs ↦ ?_⟩
  obtain ⟨rfl, rfl⟩ := arm_inj.1 hjs
  exact h

/-- The star of a set containing the hub lies in the set. -/
theorem star_subset {U : Set Space} (hU : hub ∈ U) : star U ⊆ U := by
  intro z hz
  rcases eq_hub_or_arm z with rfl | ⟨i, t, rfl⟩
  · exact hU
  · exact arm_mem_star.1 hz t le_rfl

/-- The star of an open set containing the hub is open. -/
theorem isOpen_star {U : Set Space} (hU : IsOpen U) (hh : hub ∈ U) : IsOpen (star U) := by
  refine ⟨fun i ↦ ?_, fun _ ↦ ⟨fun i ↦ ?_, ?_⟩⟩
  · rw [isOpen_iff_mem_nhds]
    intro t ht
    have ht' : ∀ t' ≤ t, arm i t' ∈ U := arm_mem_star.1 ht
    obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.1 (hU.1 i) t (ht' t le_rfl)
    refine mem_of_superset (Iio_mem_nhds (show t < t + ε / 2 by linarith)) fun r hr ↦ ?_
    refine arm_mem_star.2 fun t' ht'r ↦ ?_
    rcases le_or_gt t' t with h | h
    · exact ht' t' h
    · refine hball ?_
      rw [Real.ball_eq_Ioo]
      exact ⟨by linarith, by linarith [hr.out]⟩
  · obtain ⟨M, hM⟩ := (hU.2 hh).1 i
    exact ⟨M, fun t ht ↦ arm_mem_star.2 fun t' ht' ↦ hM t' (ht'.trans_lt ht)⟩
  · refine (hU.2 hh).2.mono ?_
    rintro i ⟨t, ht⟩
    rw [arm_mem_star] at ht
    push Not at ht
    obtain ⟨t', -, ht'⟩ := ht
    exact ⟨t', ht'⟩

/-- The leg to a point of a star stays in the star. -/
theorem legPath_mem_star {U : Set Space} {i s : ℝ} (hs : arm i s ∈ star U) (u : unitInterval) :
    legPath i s u ∈ star U := by
  rcases legPath_mem i s u with h | ⟨t, hts, h⟩
  · rw [h]; exact hub_mem_star U
  · rw [h]
    exact arm_mem_star.2 fun t' ht' ↦ arm_mem_star.1 hs t' (ht'.trans hts)

/-- Stars are arc connected. -/
theorem injectivelyPathConnectedSpace_star {U : Set Space} :
    TopologyByExample.InjectivelyPathConnectedSpace (star U) := by
  refine injectivelyPathConnectedSpace_of fun x hx y hy hxy ↦ ?_
  rcases eq_hub_or_arm x with rfl | ⟨i, a, rfl⟩ <;>
    rcases eq_hub_or_arm y with rfl | ⟨j, b, rfl⟩
  · exact absurd rfl hxy
  · exact ⟨legPath j b, legPath_injective j b, legPath_mem_star hy⟩
  · exact ⟨(legPath i a).symm, (legPath_injective i a).comp unitInterval.symm_bijective.injective,
      fun u ↦ legPath_mem_star hx _⟩
  · by_cases hij : i = j
    · subst hij
      have hab : a ≠ b := fun h ↦ hxy (by rw [h])
      refine ⟨segPath i a b, segPath_injective hab, fun u ↦ ?_⟩
      rw [segPath_apply]
      refine arm_mem_star.2 fun t' ht' ↦ ?_
      have hle : a + (u : ℝ) * (b - a) ≤ max a b :=
        seg_mem (convex_Iic (max a b)) (le_max_left a b) (le_max_right a b) u
      rcases le_total a b with h | h
      · exact arm_mem_star.1 hy t' (ht'.trans (hle.trans (max_eq_right h).le))
      · exact arm_mem_star.1 hx t' (ht'.trans (hle.trans (max_eq_left h).le))
    · refine ⟨(legPath i a).symm.trans (legPath j b),
        trans_injective _ _ ((legPath_injective i a).comp unitInterval.symm_bijective.injective)
          (legPath_injective j b) fun s t hst ↦ ?_, fun u ↦ ?_⟩
      · change legPath i a (unitInterval.symm s) = legPath j b t at hst
        rcases legPath_mem i a (unitInterval.symm s) with h | ⟨r, -, h⟩
        · exact legPath_eq_hub (hst ▸ h)
        · rcases legPath_mem j b t with h' | ⟨r', -, h'⟩
          · exact legPath_eq_hub h'
          · rw [h, h', arm_inj] at hst
            exact absurd hst.1 hij
      · rw [Path.trans_apply]
        split_ifs
        · rw [Path.symm_apply]; exact legPath_mem_star hx _
        · exact legPath_mem_star hy _

/-- An open interval of a spine. -/
theorem isOpen_arm_image_Ioo (i c d : ℝ) : IsOpen (arm i '' Ioo c d) := by
  refine ⟨fun j ↦ ?_, fun h ↦ ?_⟩
  · by_cases hij : j = i
    · subst hij
      convert isOpen_Ioo (a := c) (b := d) using 1
      ext t; simp [arm_inj]
    · convert isOpen_empty using 1
      ext t
      simp only [mem_preimage, mem_image, arm_inj, mem_empty_iff_false, iff_false, not_exists,
        not_and]
      exact fun x _ h ↦ absurd h.symm hij
  · obtain ⟨t, -, ht⟩ := h
    exact absurd ht (arm_ne_hub i t)

/-- The hedgehog is locally arc connected. -/
theorem locallyInjectivelyPathConnectedSpace :
    TopologyByExample.LocallyInjectivelyPathConnectedSpace Space := by
  refine ⟨fun x U hU hx ↦ ?_⟩
  rcases eq_hub_or_arm x with rfl | ⟨i, t, rfl⟩
  · exact ⟨star U, isOpen_star hU hx, hub_mem_star U, star_subset hx,
      injectivelyPathConnectedSpace_star⟩
  · obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.1 (hU.1 i) t hx
    refine ⟨arm i '' Ioo (t - ε) (t + ε), isOpen_arm_image_Ioo i _ _,
      ⟨t, ⟨by linarith, by linarith⟩, rfl⟩, ?_, ?_⟩
    · rintro _ ⟨r, hr, rfl⟩
      exact hball (by rw [Real.ball_eq_Ioo]; exact hr)
    · refine injectivelyPathConnectedSpace_of fun x hx y hy hxy ↦ ?_
      obtain ⟨a, ha, rfl⟩ := hx
      obtain ⟨b, hb, rfl⟩ := hy
      have hab : a ≠ b := fun h ↦ hxy (by rw [h])
      exact ⟨segPath i a b, segPath_injective hab, fun u ↦
        ⟨_, seg_mem (convex_Ioo _ _) ha hb u, rfl⟩⟩

/-- The hub together with everything off the upper part `[c, ∞)` of spine `i`. -/
theorem isOpen_away (i c : ℝ) : IsOpen {z : Space | ∀ s, z = arm i s → s < c} := by
  refine ⟨fun j ↦ ?_, fun _ ↦ ⟨fun j ↦ ⟨c, fun t ht s hs ↦ (arm_inj.1 hs).2 ▸ ht⟩, ?_⟩⟩
  · by_cases hij : j = i
    · subst hij
      convert isOpen_Iio (a := c) using 1
      ext t
      simp only [mem_preimage, mem_ofPred_eq, mem_Iio]
      exact ⟨fun h ↦ h t rfl, fun h s hs ↦ (arm_inj.1 hs).2 ▸ h⟩
    · convert isOpen_univ using 1
      ext t
      simp only [mem_preimage, mem_ofPred_eq, mem_univ, iff_true]
      exact fun s hs ↦ absurd (arm_inj.1 hs).1 hij
  · refine (countable_singleton i).mono ?_
    rintro j ⟨t, ht⟩
    by_contra hji
    exact ht fun s hs ↦ absurd (arm_inj.1 hs).1 hji

/-- The hub and a spine point have disjoint neighbourhoods. -/
theorem separate_hub (i t : ℝ) : ∃ u v : Set Space, IsOpen u ∧ IsOpen v ∧ hub ∈ u ∧
    arm i t ∈ v ∧ Disjoint u v := by
  refine ⟨_, _, isOpen_away i (t - 1), isOpen_arm_image_Ioo i (t - 1) (t + 1),
    fun s hs ↦ absurd hs.symm (arm_ne_hub i s), ⟨t, ⟨by linarith, by linarith⟩, rfl⟩, ?_⟩
  refine Set.disjoint_left.2 fun z hz ⟨s, hs, hzs⟩ ↦ ?_
  exact absurd (hz s hzs.symm) (not_lt.2 hs.1.le)

/-- Two points of one spine have disjoint neighbourhoods. -/
theorem separate_arm (i : ℝ) {t u : ℝ} (htu : t < u) : ∃ v w : Set Space, IsOpen v ∧
    IsOpen w ∧ arm i t ∈ v ∧ arm i u ∈ w ∧ Disjoint v w := by
  refine ⟨_, _, isOpen_arm_image_Ioo i (t - 1) ((t + u) / 2),
    isOpen_arm_image_Ioo i ((t + u) / 2) (u + 1), ⟨t, ⟨by linarith, by linarith⟩, rfl⟩,
    ⟨u, ⟨by linarith, by linarith⟩, rfl⟩, ?_⟩
  refine Set.disjoint_left.2 fun z ⟨a, ha, haz⟩ ⟨b, hb, hbz⟩ ↦ ?_
  have := (arm_inj.1 (hbz.trans haz.symm)).2
  linarith [ha.2, hb.1]

/-- The hedgehog is Hausdorff. -/
instance : T2Space Space := by
  refine ⟨fun x y hxy ↦ ?_⟩
  rcases eq_hub_or_arm x with rfl | ⟨i, t, rfl⟩ <;> rcases eq_hub_or_arm y with rfl | ⟨j, u, rfl⟩
  · exact absurd rfl hxy
  · exact separate_hub j u
  · obtain ⟨v, w, hv, hw, hx, hy, hd⟩ := separate_hub i t
    exact ⟨w, v, hw, hv, hy, hx, hd.symm⟩
  · by_cases hij : i = j
    · subst hij
      rcases lt_or_gt_of_ne (fun h : t = u ↦ hxy (by rw [h])) with h | h
      · exact separate_arm i h
      · obtain ⟨v, w, hv, hw, hx, hy, hd⟩ := separate_arm i h
        exact ⟨w, v, hw, hv, hy, hx, hd.symm⟩
    · refine ⟨_, _, isOpen_arm_image_Ioo i (t - 1) (t + 1), isOpen_arm_image_Ioo j (u - 1) (u + 1),
        ⟨t, ⟨by linarith, by linarith⟩, rfl⟩, ⟨u, ⟨by linarith, by linarith⟩, rfl⟩, ?_⟩
      exact Set.disjoint_left.2 fun z ⟨a, _, haz⟩ ⟨b, _, hbz⟩ ↦
        hij (arm_inj.1 (haz.trans hbz.symm)).1

/-- The hedgehog is locally connected by arcs. -/
theorem locallyArcConnectedSpace : TopologyByExample.LocallyArcConnectedSpace Space :=
  have := locallyInjectivelyPathConnectedSpace
  .of_locallyInjectivelyPathConnectedSpace

/-! ### Tightness and cardinality -/

/-- The hedgehog is not countably tight. -/
theorem not_countablyTightSpace : ¬ TopologyByExample.CountablyTightSpace Space := by
  rintro ⟨h⟩
  set A : Set Space := range fun i ↦ arm i 0
  have hA : hub ∈ closure A := by
    rw [mem_closure_iff]
    intro U hU hh
    obtain ⟨-, hc⟩ := hU.2 hh
    obtain ⟨i, hi⟩ : ∃ i, i ∉ {i | ∃ t, arm i t ∉ U} := by
      by_contra hne
      push Not at hne
      exact Cardinal.not_countable_real (hc.mono fun i _ ↦ hne i)
    simp only [mem_ofPred_eq, not_exists, not_not] at hi
    exact ⟨arm i 0, hi 0, i, rfl⟩
  obtain ⟨C, hCA, hCc, hC⟩ := h A hub hA
  set J : Set ℝ := (fun i ↦ arm i 0) ⁻¹' C
  have hJ : J.Countable :=
    hCc.preimage fun i j hij ↦ (arm_inj.1 hij).1
  set W : Set Space := {z | ∀ i t, z = arm i t → i ∉ J ∨ t < 0}
  have hW : IsOpen W := by
    refine ⟨fun j ↦ ?_, fun _ ↦ ⟨fun i ↦ ⟨0, fun t ht i' t' h ↦ ?_⟩, hJ.mono ?_⟩⟩
    · by_cases hj : j ∈ J
      · convert isOpen_Iio (a := (0 : ℝ)) using 1
        ext t
        simp only [W, mem_preimage, mem_ofPred_eq, arm_inj, mem_Iio]
        refine ⟨fun h ↦ (h j t ⟨rfl, rfl⟩).resolve_left (not_not.2 hj), ?_⟩
        rintro ht i' t' ⟨rfl, rfl⟩
        exact Or.inr ht
      · convert isOpen_univ using 1
        ext t
        simp only [W, mem_preimage, mem_ofPred_eq, arm_inj, mem_univ, iff_true]
        rintro i' t' ⟨rfl, rfl⟩
        exact Or.inl hj
    · obtain ⟨rfl, rfl⟩ := arm_inj.1 h
      exact Or.inr ht
    · rintro i ⟨t, ht⟩
      by_contra hiJ
      exact ht fun i' t' h ↦ by obtain ⟨rfl, rfl⟩ := arm_inj.1 h; exact Or.inl hiJ
  have hhW : hub ∈ W := fun i t h ↦ absurd h.symm (arm_ne_hub i t)
  obtain ⟨z, hzW, hzC⟩ := mem_closure_iff.1 hC W hW hhW
  obtain ⟨i, rfl⟩ := hCA hzC
  rcases hzW i 0 rfl with h | h
  · exact h hzC
  · exact lt_irrefl _ h

/-- The hedgehog has cardinality of the continuum. -/
theorem mk_space : Cardinal.mk Space = 𝔠 := by
  change #(Option (ℝ × ℝ)) = 𝔠
  rw [mk_option, mk_prod, lift_id, mk_real, continuum_mul_self, add_one_eq aleph0_le_continuum]

end TopologyByExample.CountableExceptionHedgehog

end

end _Consolidated_001

-- Source: TopologyByExample.Spaces.BoundedHedgehog
section _Consolidated_002

/-!
# A locally arc connected submetrizable hedgehog without countable tightness

Take a hub `∗` and, for each `i : ℕ × ℝ`, a spine `{i} × ℝ`, where height `t → -∞` means
approaching the hub. A set `U` is open when its trace on each spine is open and, if `∗ ∈ U`,
`U` contains a lower ray of every spine and, for some common height `M`, the ray of heights
below `M` of all but countably many spines.

* It is locally arc connected: an open set `U ∋ ∗` contains its open *star*, the points `(i, t)`
  with `(i, t') ∈ U` for all `t' ≤ t`, and two points of the star are joined inside it by an arc
  along a spine or through the hub (the arcs are those of
  `TopologyByExample.CountableExceptionHedgehog`).
* It is submetrizable: sending `∗` to `0` and `(i, t)` to `exp t` times the `i`-th unit vector of
  `ℓ^∞(ℕ × ℝ)` is a continuous injection into a metric space.
* It is not countably tight: the hub lies in the closure of the points `((n, x), -n)`, but not
  in the closure of any countable set of them, since one can cut countably many spines below the
  heights of those points.

The declarations are in the namespace `TopologyByExample.BoundedHedgehog`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology Filter Function Cardinal
open scoped ENNReal

namespace TopologyByExample.BoundedHedgehog

open TopologyByExample.CountableExceptionHedgehog
  (restrictPath injectivelyPathConnectedSpace_of trans_injective)

/-- The spine indices. -/
abbrev I : Type := ℕ × ℝ

/-- The points: a hub, and the points `(i, t)` of the spines. -/
def Space : Type := Option (I × ℝ)

/-- The hub. -/
def hub : Space := (none : Option (I × ℝ))

/-- The point at height `t` on spine `i`. -/
def arm (i : I) (t : ℝ) : Space := (some (i, t) : Option (I × ℝ))

/-- Open sets: open trace on each spine; if the hub belongs to the set, it contains a lower ray of
every spine and, below a common height, the lower rays of all but countably many spines. -/
def IsOpenSet (U : Set Space) : Prop :=
  (∀ i, IsOpen (arm i ⁻¹' U)) ∧
    (hub ∈ U → (∀ i, ∃ M : ℝ, ∀ t < M, arm i t ∈ U) ∧
      ∃ M : ℝ, {i | ∃ t < M, arm i t ∉ U}.Countable)

/-- The topology of the hedgehog. -/
instance : TopologicalSpace Space where
  IsOpen := IsOpenSet
  isOpen_univ := ⟨fun _ ↦ isOpen_univ, fun _ ↦ ⟨fun _ ↦ ⟨0, fun _ _ ↦ mem_univ _⟩,
    ⟨0, by simp⟩⟩⟩
  isOpen_inter s t hs ht := by
    refine ⟨fun i ↦ (hs.1 i).inter (ht.1 i), fun h ↦ ?_⟩
    obtain ⟨hs1, M₁, hs2⟩ := hs.2 h.1
    obtain ⟨ht1, M₂, ht2⟩ := ht.2 h.2
    refine ⟨fun i ↦ ?_, min M₁ M₂, (hs2.union ht2).mono ?_⟩
    · obtain ⟨M, hM⟩ := hs1 i
      obtain ⟨N, hN⟩ := ht1 i
      exact ⟨min M N, fun t htM ↦ ⟨hM t (htM.trans_le (min_le_left _ _)),
        hN t (htM.trans_le (min_le_right _ _))⟩⟩
    · rintro i ⟨t, htM, ht⟩
      by_contra hc
      simp only [mem_union, mem_ofPred_eq, not_or, not_exists, not_and, not_not] at hc
      exact ht ⟨hc.1 t (htM.trans_le (min_le_left _ _)),
        hc.2 t (htM.trans_le (min_le_right _ _))⟩
  isOpen_sUnion S hS := by
    refine ⟨fun i ↦ ?_, fun h ↦ ?_⟩
    · rw [preimage_sUnion]; exact isOpen_biUnion fun s hs ↦ (hS s hs).1 i
    · obtain ⟨s, hsS, hs⟩ := h
      obtain ⟨h1, M, h2⟩ := (hS s hsS).2 hs
      refine ⟨fun i ↦ ?_, M, h2.mono ?_⟩
      · obtain ⟨M, hM⟩ := h1 i
        exact ⟨M, fun t ht ↦ ⟨s, hsS, hM t ht⟩⟩
      · rintro i ⟨t, htM, ht⟩
        exact ⟨t, htM, fun h' ↦ ht ⟨s, hsS, h'⟩⟩

/-- Spine points are determined by their spine and height. -/
theorem armInj {i j : I} {t u : ℝ} : arm i t = arm j u ↔ i = j ∧ t = u := by
  change (some (i, t) : Option (I × ℝ)) = some (j, u) ↔ _
  simp

/-- A spine point is not the hub. -/
theorem armNeHub (i : I) (t : ℝ) : arm i t ≠ hub := Option.some_ne_none _

/-- Every point is the hub or a spine point. -/
theorem eqHubOrArm (z : Space) : z = hub ∨ ∃ i t, z = arm i t := by
  rcases z with _ | ⟨i, t⟩
  · exact Or.inl rfl
  · exact Or.inr ⟨i, t, rfl⟩

/-- Each spine is continuously embedded. -/
theorem continuousArm (i : I) : Continuous (arm i) :=
  continuous_def.2 fun _ hU ↦ hU.1 i

/-! ### Paths and local arc connectedness -/

/-- The height along the leg towards the hub. -/
noncomputable def legFun (s : ℝ) (u : unitInterval) : ℝ := s + 1 - (u : ℝ)⁻¹

/-- The leg height is continuous away from `0`. -/
theorem continuousOnLegFun (s : ℝ) : ContinuousOn (legFun s) {u | 0 < (u : ℝ)} :=
  continuousOn_const.sub (continuous_subtypeVal.continuousOn.inv₀ fun _ hu ↦ ne_of_gt hu)

/-- The leg from the hub to the point `(i, s)`. -/
noncomputable def legPath (i : I) (s : ℝ) : Path hub (arm i s) where
  toFun u := if (u : ℝ) = 0 then hub else arm i (legFun s u)
  continuous_toFun := by
    refine continuous_def.2 fun U hU ↦ ?_
    have hopen : IsOpen ({u : unitInterval | 0 < (u : ℝ)} ∩ legFun s ⁻¹' (arm i ⁻¹' U)) :=
      (continuousOnLegFun s).isOpen_inter_preimage
        (isOpen_lt continuous_const continuous_subtypeVal) (hU.1 i)
    by_cases hh : hub ∈ U
    · obtain ⟨M, hM⟩ := (hU.2 hh).1 i
      set δ : ℝ := (|M - s| + 2)⁻¹ with hδ
      have hδpos : 0 < δ := inv_pos.2 (by positivity)
      have hEq : (fun u : unitInterval ↦ if (u : ℝ) = 0 then hub else arm i (legFun s u)) ⁻¹' U =
          {u : unitInterval | (u : ℝ) < δ} ∪
            ({u : unitInterval | 0 < (u : ℝ)} ∩ legFun s ⁻¹' (arm i ⁻¹' U)) := by
        ext u
        simp only [mem_preimage, mem_union, mem_ofPred_eq, mem_inter_iff]
        by_cases h0 : (u : ℝ) = 0
        · simp only [h0, ite_true]
          exact ⟨fun _ ↦ Or.inl hδpos, fun _ ↦ hh⟩
        · have hpos : 0 < (u : ℝ) := lt_of_le_of_ne u.property.1 (Ne.symm h0)
          simp only [h0, ite_false]
          refine ⟨fun h ↦ Or.inr ⟨hpos, h⟩, ?_⟩
          rintro (h | ⟨-, h⟩)
          · refine hM _ ?_
            have h1 : δ⁻¹ < (u : ℝ)⁻¹ := (inv_lt_inv₀ hδpos hpos).2 h
            rw [hδ, inv_inv] at h1
            simp only [legFun]
            linarith [neg_abs_le (M - s)]
          · exact h
      rw [hEq]
      exact (isOpen_lt continuous_subtypeVal continuous_const).union hopen
    · have hEq : (fun u : unitInterval ↦ if (u : ℝ) = 0 then hub else arm i (legFun s u)) ⁻¹' U =
          {u : unitInterval | 0 < (u : ℝ)} ∩ legFun s ⁻¹' (arm i ⁻¹' U) := by
        ext u
        simp only [mem_preimage, mem_ofPred_eq, mem_inter_iff]
        by_cases h0 : (u : ℝ) = 0
        · simp only [h0, ite_true, lt_irrefl, false_and, iff_false]
          exact hh
        · have hpos : 0 < (u : ℝ) := lt_of_le_of_ne u.property.1 (Ne.symm h0)
          simp only [h0, ite_false, hpos, true_and]
      rw [hEq]
      exact hopen
  source' := by simp
  target' := by simp [legFun]

/-- Unfolding the leg. -/
theorem legPathApply (i : I) (s : ℝ) (u : unitInterval) :
    legPath i s u = if (u : ℝ) = 0 then hub else arm i (legFun s u) := rfl

/-- The leg meets the hub only at its start. -/
theorem legPathEqHub {i : I} {s : ℝ} {u : unitInterval} (h : legPath i s u = hub) :
    (u : ℝ) = 0 := by
  rw [legPathApply] at h
  by_contra h0
  simp only [h0, ite_false] at h
  exact armNeHub _ _ h

/-- Points of the leg are the hub or points of spine `i` below height `s`. -/
theorem legPathMem (i : I) (s : ℝ) (u : unitInterval) :
    legPath i s u = hub ∨ ∃ t ≤ s, legPath i s u = arm i t := by
  rw [legPathApply]
  by_cases h0 : (u : ℝ) = 0
  · simp [h0]
  · refine Or.inr ⟨legFun s u, ?_, by simp [h0]⟩
    have hpos : 0 < (u : ℝ) := lt_of_le_of_ne u.property.1 (Ne.symm h0)
    have : 1 ≤ (u : ℝ)⁻¹ := one_le_inv₀ hpos |>.2 u.property.2
    simp only [legFun]
    linarith

/-- The legs are injective. -/
theorem legPathInjective (i : I) (s : ℝ) : Injective (legPath i s) := by
  intro u v huv
  rw [legPathApply, legPathApply] at huv
  by_cases hu : (u : ℝ) = 0 <;> by_cases hv : (v : ℝ) = 0
  · exact Subtype.ext (hu.trans hv.symm)
  · simp only [hu, hv, ite_true, ite_false] at huv; exact absurd huv.symm (armNeHub _ _)
  · simp only [hu, hv, ite_true, ite_false] at huv; exact absurd huv (armNeHub _ _)
  · simp only [hu, hv, ite_false, armInj, legFun, true_and, sub_right_inj, inv_inj] at huv
    exact Subtype.ext huv

/-- The segment of spine `i` between heights `a` and `b`. -/
noncomputable def segPath (i : I) (a b : ℝ) : Path (arm i a) (arm i b) where
  toFun u := arm i (a + (u : ℝ) * (b - a))
  continuous_toFun := (continuousArm i).comp (by fun_prop)
  source' := by simp
  target' := by simp

/-- Unfolding the segment. -/
theorem segPathApply (i : I) (a b : ℝ) (u : unitInterval) :
    segPath i a b u = arm i (a + (u : ℝ) * (b - a)) := rfl

/-- The segment between distinct heights is injective. -/
theorem segPathInjective {i : I} {a b : ℝ} (h : a ≠ b) : Injective (segPath i a b) := by
  intro s t hst
  simp only [segPathApply, armInj, true_and, add_right_inj] at hst
  exact Subtype.ext (mul_right_cancel₀ (sub_ne_zero.2 h.symm) hst)

/-- The heights along a segment stay in any convex set containing the endpoints. -/
theorem segMem {S : Set ℝ} (hS : Convex ℝ S) {a b : ℝ} (ha : a ∈ S) (hb : b ∈ S)
    (u : unitInterval) : a + (u : ℝ) * (b - a) ∈ S := by
  simpa [smul_eq_mul] using hS.add_smul_sub_mem ha hb u.property

/-! ### Local arc connectedness -/

/-- The star of an open set around the hub. -/
def star (U : Set Space) : Set Space :=
  {z | ∀ (i : I) (t : ℝ), z = arm i t → ∀ t' ≤ t, arm i t' ∈ U}

/-- The hub lies in every star. -/
theorem hubMemStar (U : Set Space) : hub ∈ star U :=
  fun i t h ↦ absurd h.symm (armNeHub i t)

/-- A spine point lies in the star when the spine below it lies in the set. -/
theorem armMemStar {U : Set Space} {i : I} {t : ℝ} :
    arm i t ∈ star U ↔ ∀ t' ≤ t, arm i t' ∈ U := by
  refine ⟨fun h ↦ h i t rfl, fun h j s hjs ↦ ?_⟩
  obtain ⟨rfl, rfl⟩ := armInj.1 hjs
  exact h

/-- The star of a set containing the hub lies in the set. -/
theorem starSubset {U : Set Space} (hU : hub ∈ U) : star U ⊆ U := by
  intro z hz
  rcases eqHubOrArm z with rfl | ⟨i, t, rfl⟩
  · exact hU
  · exact armMemStar.1 hz t le_rfl

/-- The star of an open set containing the hub is open. -/
theorem isOpenStar {U : Set Space} (hU : IsOpen U) (hh : hub ∈ U) : IsOpen (star U) := by
  refine ⟨fun i ↦ ?_, fun _ ↦ ⟨fun i ↦ ?_, ?_⟩⟩
  · rw [isOpen_iff_mem_nhds]
    intro t ht
    have ht' : ∀ t' ≤ t, arm i t' ∈ U := armMemStar.1 ht
    obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.1 (hU.1 i) t (ht' t le_rfl)
    refine mem_of_superset (Iio_mem_nhds (show t < t + ε / 2 by linarith)) fun r hr ↦ ?_
    refine armMemStar.2 fun t' ht'r ↦ ?_
    rcases le_or_gt t' t with h | h
    · exact ht' t' h
    · refine hball ?_
      rw [Real.ball_eq_Ioo]
      exact ⟨by linarith, by linarith [hr.out]⟩
  · obtain ⟨M, hM⟩ := (hU.2 hh).1 i
    exact ⟨M, fun t ht ↦ armMemStar.2 fun t' ht' ↦ hM t' (ht'.trans_lt ht)⟩
  · obtain ⟨M, hM⟩ := (hU.2 hh).2
    refine ⟨M, hM.mono ?_⟩
    rintro i ⟨t, htM, ht⟩
    rw [armMemStar] at ht
    push Not at ht
    obtain ⟨t', ht't, ht'⟩ := ht
    exact ⟨t', ht't.trans_lt htM, ht'⟩

/-- The leg to a point of a star stays in the star. -/
theorem legPathMemStar {U : Set Space} {i : I} {s : ℝ} (hs : arm i s ∈ star U) (u : unitInterval) :
    legPath i s u ∈ star U := by
  rcases legPathMem i s u with h | ⟨t, hts, h⟩
  · rw [h]; exact hubMemStar U
  · rw [h]
    exact armMemStar.2 fun t' ht' ↦ armMemStar.1 hs t' (ht'.trans hts)

/-- Stars are injectively path connected. -/
theorem injectivelyPathConnectedSpaceStar {U : Set Space} :
    TopologyByExample.InjectivelyPathConnectedSpace (star U) := by
  refine injectivelyPathConnectedSpace_of fun x hx y hy hxy ↦ ?_
  rcases eqHubOrArm x with rfl | ⟨i, a, rfl⟩ <;>
    rcases eqHubOrArm y with rfl | ⟨j, b, rfl⟩
  · exact absurd rfl hxy
  · exact ⟨legPath j b, legPathInjective j b, legPathMemStar hy⟩
  · exact ⟨(legPath i a).symm, (legPathInjective i a).comp unitInterval.symm_bijective.injective,
      fun u ↦ legPathMemStar hx _⟩
  · by_cases hij : i = j
    · subst hij
      have hab : a ≠ b := fun h ↦ hxy (by rw [h])
      refine ⟨segPath i a b, segPathInjective hab, fun u ↦ ?_⟩
      rw [segPathApply]
      refine armMemStar.2 fun t' ht' ↦ ?_
      have hle : a + (u : ℝ) * (b - a) ≤ max a b :=
        segMem (convex_Iic (max a b)) (le_max_left a b) (le_max_right a b) u
      rcases le_total a b with h | h
      · exact armMemStar.1 hy t' (ht'.trans (hle.trans (max_eq_right h).le))
      · exact armMemStar.1 hx t' (ht'.trans (hle.trans (max_eq_left h).le))
    · refine ⟨(legPath i a).symm.trans (legPath j b),
        trans_injective _ _ ((legPathInjective i a).comp unitInterval.symm_bijective.injective)
          (legPathInjective j b) fun s t hst ↦ ?_, fun u ↦ ?_⟩
      · change legPath i a (unitInterval.symm s) = legPath j b t at hst
        rcases legPathMem i a (unitInterval.symm s) with h | ⟨r, -, h⟩
        · exact legPathEqHub (hst ▸ h)
        · rcases legPathMem j b t with h' | ⟨r', -, h'⟩
          · exact legPathEqHub h'
          · rw [h, h', armInj] at hst
            exact absurd hst.1 hij
      · rw [Path.trans_apply]
        split_ifs
        · rw [Path.symm_apply]; exact legPathMemStar hx _
        · exact legPathMemStar hy _

/-- An open interval of a spine. -/
theorem isOpenArmImageIoo (i : I) (c d : ℝ) : IsOpen (arm i '' Ioo c d) := by
  refine ⟨fun j ↦ ?_, fun h ↦ ?_⟩
  · by_cases hij : j = i
    · subst hij
      convert isOpen_Ioo (a := c) (b := d) using 1
      ext t; simp [armInj]
    · convert isOpen_empty using 1
      ext t
      simp only [mem_preimage, mem_image, armInj, mem_empty_iff_false, iff_false, not_exists,
        not_and]
      exact fun x _ h ↦ absurd h.symm hij
  · obtain ⟨t, -, ht⟩ := h
    exact absurd ht (armNeHub i t)

/-- The hedgehog is locally injectively path connected. -/
theorem locallyInjectivelyPathConnectedSpace :
    TopologyByExample.LocallyInjectivelyPathConnectedSpace Space := by
  refine ⟨fun x U hU hx ↦ ?_⟩
  rcases eqHubOrArm x with rfl | ⟨i, t, rfl⟩
  · exact ⟨star U, isOpenStar hU hx, hubMemStar U, starSubset hx,
      injectivelyPathConnectedSpaceStar⟩
  · obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.1 (hU.1 i) t hx
    refine ⟨arm i '' Ioo (t - ε) (t + ε), isOpenArmImageIoo i _ _,
      ⟨t, ⟨by linarith, by linarith⟩, rfl⟩, ?_, ?_⟩
    · rintro _ ⟨r, hr, rfl⟩
      exact hball (by rw [Real.ball_eq_Ioo]; exact hr)
    · refine injectivelyPathConnectedSpace_of fun x hx y hy hxy ↦ ?_
      obtain ⟨a, ha, rfl⟩ := hx
      obtain ⟨b, hb, rfl⟩ := hy
      have hab : a ≠ b := fun h ↦ hxy (by rw [h])
      exact ⟨segPath i a b, segPathInjective hab, fun u ↦
        ⟨_, segMem (convex_Ioo _ _) ha hb u, rfl⟩⟩


/-! ### Tightness -/

/-- The hedgehog is not countably tight. -/
theorem notCountablyTightSpace : ¬ TopologyByExample.CountablyTightSpace Space := by
  rintro ⟨h⟩
  set A : Set Space := range fun i : I ↦ arm i (-(i.1 : ℝ))
  have hA : hub ∈ closure A := by
    rw [mem_closure_iff]
    intro U hU hh
    obtain ⟨-, M, hc⟩ := hU.2 hh
    obtain ⟨n, hn⟩ := exists_nat_gt (-M)
    obtain ⟨x, hx⟩ : ∃ x : ℝ, (n, x) ∉ {i | ∃ t < M, arm i t ∉ U} := by
      by_contra hne
      push Not at hne
      exact Cardinal.not_countable_real
        ((hc.preimage (Prod.mk_right_injective n)).mono fun x _ ↦ hne x)
    simp only [mem_ofPred_eq, not_exists, not_and, not_not] at hx
    exact ⟨arm (n, x) (-(n : ℝ)), hx _ (by linarith), (n, x), rfl⟩
  obtain ⟨C, hCA, hCc, hC⟩ := h A hub hA
  set J : Set I := (fun i : I ↦ arm i (-(i.1 : ℝ))) ⁻¹' C
  have hJ : J.Countable :=
    hCc.preimage fun i j hij ↦ (armInj.1 hij).1
  set W : Set Space := {z | ∀ i t, z = arm i t → i ∉ J ∨ t < -(i.1 : ℝ)}
  have hW : IsOpen W := by
    refine ⟨fun j ↦ ?_, fun _ ↦ ⟨fun i ↦ ⟨-(i.1 : ℝ), fun t ht i' t' h ↦ ?_⟩, -1, hJ.mono ?_⟩⟩
    · by_cases hj : j ∈ J
      · convert isOpen_Iio (a := -(j.1 : ℝ)) using 1
        ext t
        simp only [W, mem_preimage, mem_ofPred_eq, armInj, mem_Iio]
        refine ⟨fun h ↦ (h j t ⟨rfl, rfl⟩).resolve_left (not_not.2 hj), ?_⟩
        rintro ht i' t' ⟨rfl, rfl⟩
        exact Or.inr ht
      · convert isOpen_univ using 1
        ext t
        simp only [W, mem_preimage, mem_ofPred_eq, armInj, mem_univ, iff_true]
        rintro i' t' ⟨rfl, rfl⟩
        exact Or.inl hj
    · obtain ⟨rfl, rfl⟩ := armInj.1 h
      exact Or.inr ht
    · rintro i ⟨t, htM, ht⟩
      by_contra hiJ
      exact ht fun i' t' h ↦ by obtain ⟨rfl, rfl⟩ := armInj.1 h; exact Or.inl hiJ
  have hhW : hub ∈ W := fun i t h ↦ absurd h.symm (armNeHub i t)
  obtain ⟨z, hzW, hzC⟩ := mem_closure_iff.1 hC W hW hhW
  obtain ⟨i, rfl⟩ := hCA hzC
  rcases hzW i _ rfl with h | h
  · exact h hzC
  · exact lt_irrefl _ h

/-! ### Submetrizability -/

/-- The target metric space `ℓ^∞(ℕ × ℝ)`. -/
abbrev Target : Type := lp (fun _ : I ↦ ℝ) ∞

/-- A unit vector of `ℓ^∞` scaled by `a` has norm at most `|a|`. -/
theorem normSingleLe (i : I) (a : ℝ) : ‖(lp.single ∞ i a : Target)‖ ≤ ‖a‖ := by
  classical
  refine lp.norm_le_of_forall_le (norm_nonneg a) fun j ↦ ?_
  rw [lp.single_apply]
  by_cases hj : j = i
  · subst hj; simp
  · simp [hj]

/-- The comparison map to `ℓ^∞(ℕ × ℝ)`. -/
noncomputable def toTarget : Space → Target
  | none => 0
  | some (i, t) => lp.single ∞ i (Real.exp t)

/-- The comparison map on a spine. -/
theorem toTargetArm (i : I) (t : ℝ) : toTarget (arm i t) = lp.single ∞ i (Real.exp t) := rfl

/-- The comparison map on the hub. -/
theorem toTargetHub : toTarget hub = 0 := rfl

/-- The comparison map is continuous along each spine. -/
theorem continuousToTargetArm (i : I) : Continuous fun t : ℝ ↦ toTarget (arm i t) := by
  simp only [toTargetArm]
  have hL : LipschitzWith 1 fun a : ℝ ↦ (lp.single ∞ i a : Target) := by
    refine LipschitzWith.of_dist_le_mul fun a b ↦ ?_
    rw [dist_eq_norm, dist_eq_norm, ← lp.single_sub]
    simpa using normSingleLe i (a - b)
  exact hL.continuous.comp Real.continuous_exp

/-- The comparison map is continuous. -/
theorem continuousToTarget : Continuous toTarget := by
  refine continuous_def.2 fun W hW ↦ ⟨fun i ↦ (hW.preimage (continuousToTargetArm i)), ?_⟩
  intro hh
  obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.1 hW 0 hh
  have hsmall : ∀ i, ∀ t < Real.log ε, arm i t ∈ toTarget ⁻¹' W := by
    intro i t ht
    refine hball ?_
    rw [Metric.mem_ball, dist_zero_right, toTargetArm]
    refine (normSingleLe i _).trans_lt ?_
    rw [Real.norm_eq_abs, abs_of_pos (Real.exp_pos t)]
    calc Real.exp t < Real.exp (Real.log ε) := Real.exp_lt_exp.2 ht
      _ = ε := Real.exp_log hε
  refine ⟨fun i ↦ ⟨Real.log ε, hsmall i⟩, Real.log ε, ?_⟩
  refine countable_empty.mono fun i hi ↦ ?_
  obtain ⟨t, ht, hn⟩ := hi
  exact hn (hsmall i t ht)

/-- The comparison map is injective. -/
theorem injectiveToTarget : Injective toTarget := by
  classical
  have hval : ∀ (i : I) (t : ℝ), (toTarget (arm i t) : I → ℝ) i = Real.exp t := by
    intro i t
    rw [toTargetArm, lp.single_apply, Pi.single_eq_same]
  intro x y hxy
  rcases eqHubOrArm x with rfl | ⟨i, t, rfl⟩ <;>
    rcases eqHubOrArm y with rfl | ⟨j, u, rfl⟩
  · rfl
  · have := congrArg (fun f : Target ↦ (f : I → ℝ) j) hxy
    simp only [toTargetHub, hval] at this
    exact absurd this.symm (Real.exp_pos u).ne'
  · have := congrArg (fun f : Target ↦ (f : I → ℝ) i) hxy
    simp only [toTargetHub, hval] at this
    exact absurd this (Real.exp_pos t).ne'
  · have h1 := congrArg (fun f : Target ↦ (f : I → ℝ) i) hxy
    simp only [hval] at h1
    by_cases hij : i = j
    · subst hij
      rw [hval] at h1
      rw [Real.exp_eq_exp.1 h1]
    · rw [toTargetArm, lp.single_apply, Pi.single_eq_of_ne hij] at h1
      exact absurd h1 (Real.exp_pos t).ne'

/-- The hedgehog is submetrizable. -/
theorem submetrizableSpace : TopologyByExample.SubmetrizableSpace Space := by
  refine ⟨⟨TopologicalSpace.induced toTarget inferInstance,
    continuous_iff_le_induced.1 continuousToTarget, ?_⟩⟩
  let _ : TopologicalSpace Space := TopologicalSpace.induced toTarget inferInstance
  exact (Topology.IsEmbedding.mk ⟨rfl⟩ injectiveToTarget).metrizableSpace

/-- The hedgehog is Hausdorff, being submetrizable. -/
theorem t2Space : T2Space Space :=
  T2Space.of_injective_continuous injectiveToTarget continuousToTarget

/-- The hedgehog is locally arc connected. -/
theorem locallyArcConnectedSpace : TopologyByExample.LocallyArcConnectedSpace Space := by
  have := t2Space
  have := locallyInjectivelyPathConnectedSpace
  exact .of_locallyInjectivelyPathConnectedSpace

end TopologyByExample.BoundedHedgehog

end

end _Consolidated_002
