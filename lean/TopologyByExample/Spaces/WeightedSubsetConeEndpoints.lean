/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.WeightedSubsetConeApex
public import TopologyByExample.Theorems.PseudoAvoidanceHomotopy
import Mathlib.Tactic.Linarith

/-!
# Homotopically unstable points of a weighted subset cone

The initial points of all rays are avoided instantly by increasing
heights. Conversely, small homotopies must preserve the supports of
points in any segment bounded away from the apex. The only points
which can be avoided are the initial points.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace
open scoped unitInterval

namespace TopologyByExample.WeightedSubsetCone

open WeightedSets UnstablePoint

variable {X : Type*} [MetricSpace X] [CompactSpace X] {p : X} {m : ℝ}

/-- A point below the apex lies at the lower end of its ray. -/
def IsInitial (y : Space p m) : Prop :=
  height y < 1 ∧ ∀ s ∈ Icc m 1, Fits p (support y : Set X) s → height y ≤ s

private noncomputable def rise (x : Space p m) (u : I) : Space p m := by
  let t := 1 - (1 - u.val) * (1 - height x)
  have h : height x ≤ t := by
    unfold t
    linarith only [mul_nonneg u.property.1 (sub_nonneg.mpr (data x).1.2)]
  have ht : t ≤ 1 :=
    sub_le_self _ (mul_nonneg (sub_nonneg.mpr u.property.2) (sub_nonneg.mpr (data x).1.2))
  exact place ⟨(t, support x), ⟨⟨(data x).1.1.trans h, ht⟩, (data x).2.1, (data x).2.2.1.mono h⟩⟩

private theorem rise_val (x : Space p m) (u : I) :
    (rise x u).val = (1 - (1 - u.val) * (1 - height x), (1 - u.val) • x.val.2) := by
  refine Prod.ext ?_ ?_
  · rfl
  change (1 - (1 - (1 - u.val) * (1 - height x))) • coordinates X (support x) =
    (1 - u.val) • x.val.2
  rw [sub_sub_cancel, (data x).2.2.2, smul_smul]

/-- Raising heights instantly avoids every lower endpoint. -/
theorem IsInitial.instantPush {y : Space p m} (h : IsInitial y) : InstantPush y := by
  refine ⟨fun z ↦ rise z.1 z.2, ?_, ?_, ?_⟩
  · apply IsEmbedding.subtypeVal.continuous_iff.mpr
    have hu : Continuous (fun z : Space p m × I ↦ 1 - z.2.val) :=
      continuous_const.sub (continuous_subtypeVal.comp continuous_snd)
    simp only [Function.comp_def, rise_val]
    exact (continuous_const.sub (hu.mul (continuous_const.sub
      (continuous_height.comp continuous_fst)))).prodMk
      (hu.smul (continuous_snd.comp (continuous_subtypeVal.comp continuous_fst)))
  · intro x
    apply Subtype.ext
    simp [rise_val, height]
  intro x u hu he
  change rise x u = y at he
  have hr : height (rise x u) < 1 := he.symm ▸ h.1
  have hs : support (rise x u) = support x := support_eq hr rfl
  have ht : height (rise x u) ≤ height x := by
    rw [he] at hs ⊢
    exact h.2 _ (data x).1 (hs.symm ▸ (data x).2.2.1)
  have ht' : height x < 1 := by
    refine (data x).1.2.lt_of_ne fun hx ↦ ?_
    change 1 - (1 - u.val) * (1 - height x) < 1 at hr
    simp [hx] at hr
  change 1 - (1 - u.val) * (1 - height x) ≤ height x at ht
  linarith only [ht, mul_pos hu (sub_pos.mpr ht')]

variable [TotallyPathDisconnectedSpace X]

/-- A point below the apex which can be missed by small homotopies
is necessarily the lower endpoint of its ray. -/
theorem isInitial_of_below {y : Space p m} (hy : height y < 1) (h : SmallPushes y) :
    IsInitial y := by
  refine ⟨hy, fun s hs hfit ↦ ?_⟩
  by_contra! hlt
  let r := (height y + 1) / 2
  have hr : height y < r := by unfold r; linarith
  have hr' : r < 1 := by unfold r; linarith
  obtain ⟨ε, he, he'⟩ := exists_between
    (lt_min (sub_pos.mpr hlt) (lt_min (sub_pos.mpr hr) (sub_pos.mpr hr')))
  rw [lt_min_iff, lt_min_iff] at he'
  obtain ⟨H, hc, h₀, hsmall, h₁⟩ := h ε he
  let T := Icc s r
  let γ (t : T) : Space p m := place ⟨(t.val, support y),
    ⟨⟨hs.1.trans t.property.1, t.property.2.trans hr'.le⟩, (data y).2.1,
      hfit.mono t.property.1⟩⟩
  have hd (t : T) (u : I) :
      -ε < t.val - height (H (γ t, u)) ∧ t.val - height (H (γ t, u)) < ε := by
    have hb := hsmall (γ t) u
    rw [Subtype.dist_eq, Prod.dist_eq, max_lt_iff, Real.dist_eq, abs_lt] at hb
    exact hb.1
  let a : T := ⟨s, left_mem_Icc.mpr (hlt.trans hr).le⟩
  let b : T := ⟨r, right_mem_Icc.mpr (hlt.trans hr).le⟩
  have hγ : Continuous γ :=
    (continuous_encode.comp (continuous_subtypeVal.prodMk continuous_const)).subtype_mk _
  have : PreconnectedSpace T := Subtype.preconnectedSpace isPreconnected_Icc
  obtain ⟨t, ht⟩ := intermediate_value_univ a b
    (continuous_height.comp (hc.comp (hγ.prodMk continuous_const))) (show
      height y ∈ Icc (height (H (γ a, 1))) (height (H (γ b, 1))) from by
        have ha : a.val = s := rfl
        have hb : b.val = r := rfl
        constructor
        · linarith only [ha, (hd a 1).1, he'.1]
        linarith only [hb, (hd b 1).2, he'.2.1])
  have hbelow (u : I) : height (H (γ t, u)) < 1 := by
    linarith only [(hd t u).1, t.property.2, he'.2.2]
  have : LocallyPathConnectedSpace I := (convex_Icc (0 : ℝ) 1).locallyPathConnectedSpace
  have heq : support (H (γ t, 1)) = support (H (γ t, 0)) :=
    support_constant (hc.comp (continuous_const.prodMk continuous_id)) hbelow 1 0
  rw [h₀] at heq
  have hsy : support (γ t) = support y := support_eq (t.property.2.trans_lt hr') rfl
  apply h₁ (γ t)
  change height (H (γ t, 1)) = height y at ht
  refine Subtype.ext (Prod.ext ht ?_)
  rw [(data (H (γ t, 1))).2.2.2, ht, heq, hsy]
  exact (data y).2.2.2.symm

variable [ConnectedSpace X] [Nontrivial X]

/-- The homotopically unstable points are exactly the lower endpoints. -/
theorem smallPushes_iff {y : Space p m} (hm : m ≤ 0) : SmallPushes y ↔ IsInitial y := by
  refine ⟨fun h ↦ isInitial_of_below ?_ h, fun h ↦ h.instantPush.smallPushes⟩
  have := compactSpace p m
  have hp := h.pseudoAvoids
  refine (data y).1.2.lt_of_ne fun he ↦ ?_
  rw [eq_apex _ he (hm := hm.trans zero_le_one)] at hp
  exact not_pseudoAvoids_apex p hm hp

/-- With the interval attached, only the bottom endpoint on the spine
is pseudo-unstable. -/
theorem pseudoAvoids_spine_iff (p : X) (hm : m < 0) {s : ℝ} (hs : s ∈ Icc m 1) :
    PseudoAvoids {spine p s hs} ↔ s = m := by
  have := compactSpace p m
  constructor
  · intro h
    rcases hs.2.eq_or_lt with h₁ | h₁
    · subst s
      exact (not_pseudoAvoids_apex p hm.le h).elim
    exact hs.1.eq_or_lt.resolve_right (fun hlt ↦ not_pseudoAvoids p hm hlt h₁ h) |>.symm
  intro he
  subst s
  have hi : IsInitial (spine p m hs) := ⟨hm.trans zero_lt_one, fun _ ht _ ↦ ht.1⟩
  exact hi.instantPush.smallPushes.pseudoAvoids

end TopologyByExample.WeightedSubsetCone
