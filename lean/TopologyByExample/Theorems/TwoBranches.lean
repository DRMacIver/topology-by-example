/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.UnitInterval
public import Mathlib.Topology.ContinuousMap.Basic
public import Mathlib.Topology.SeparatedMap
import Mathlib.Topology.Order.IntermediateValue
import Mathlib.Tactic.TypeStar

/-!
# Two curves meeting only at their starting point

A branch pair is local and preserved by homeomorphisms. A point
admitting a continuous injective real coordinate with a local minimum
cannot support a branch pair. This distinguishes the free end of an arc
from points in its interior and from points on circles.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter TopologicalSpace Topology

namespace TopologyByExample

open scoped unitInterval

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- Two curves start at the given point and their only coincidence
occurs at time zero on each curve. -/
def TwoBranches (x : X) : Prop :=
  ∃ f g : C(I, X), f 0 = x ∧ g 0 = x ∧ ∀ s t, f s = g t → s = 0 ∧ t = 0

namespace TwoBranches

variable {x : X}

/-- A continuous injection takes two branches to two branches. -/
theorem map (h : TwoBranches x) {e : X → Y} (he : Continuous e) (hi : Function.Injective e) :
    TwoBranches (e x) := by
  obtain ⟨f, g, hf, hg, hd⟩ := h
  let k : C(X, Y) := ⟨e, he⟩
  exact ⟨k.comp f, k.comp g, congrArg e hf, congrArg e hg, fun s t hst ↦ hd s t (hi hst)⟩

/-- A homeomorphism preserves the property at each point. -/
theorem congr (e : X ≃ₜ Y) : TwoBranches x ↔ TwoBranches (e x) :=
  ⟨fun h ↦ h.map e.continuous e.injective, fun h ↦
    (e.symm_apply_apply x) ▸ h.map e.symm.continuous e.symm.injective⟩

/-- An injective real line through a point supplies the two curves. -/
theorem of_line {f : ℝ → X} (hc : Continuous f) (hi : Function.Injective f) :
    TwoBranches (f 0) := by
  refine ⟨⟨_, hc.comp continuous_subtypeVal⟩,
    ⟨_, hc.comp continuous_subtypeVal.neg⟩, rfl, ?_, ?_⟩
  · change f (-(0 : ℝ)) = _
    rw [neg_zero]
  intro s t he
  have h : (s : ℝ) = -t := hi he
  have hs := le_antisymm (h.le.trans (neg_nonpos.mpr t.property.1)) s.property.1
  rw [hs, eq_comm, neg_eq_zero] at h
  exact ⟨Subtype.ext hs, Subtype.ext h⟩

private theorem small {U : Set I} (hu : U ∈ 𝓝 (0 : I)) :
    ∃ a : I, 0 < a ∧ Icc 0 a ⊆ U := by
  obtain ⟨b, hb, hs⟩ := (nhdsGE_basis_of_exists_gt
    (show ∃ b : I, 0 < b from ⟨1, zero_lt_one⟩)).mem_iff.mp (nhdsWithin_le_nhds hu)
  obtain ⟨a, ha, hab⟩ := exists_between hb
  exact ⟨a, ha, (Icc_subset_Ico_right hab).trans hs⟩

/-- The curves may be taken in any given neighbourhood. -/
theorem restrict (h : TwoBranches x) {U : Set X} (hu : U ∈ 𝓝 x) :
    TwoBranches (⟨x, mem_of_mem_nhds hu⟩ : U) := by
  obtain ⟨f, g, hf, hg, hd⟩ := h
  obtain ⟨a, ha, hs⟩ := small (inter_mem
    (f.continuous.continuousAt.preimage_mem_nhds (hf.symm ▸ hu))
    (g.continuous.continuousAt.preimage_mem_nhds (hg.symm ▸ hu)))
  have hb (t : I) : a * t ∈ Icc 0 a :=
    ⟨bot_le, show (a : ℝ) * t ≤ a from mul_le_of_le_one_right a.property.1 t.property.2⟩
  let v : C(I, I) := ⟨fun t ↦ a * t, (continuous_const.mul continuous_subtypeVal).subtype_mk _⟩
  refine ⟨⟨fun t ↦ ⟨f (a * t), (hs (hb t)).1⟩, (f.comp v).continuous.subtype_mk _⟩,
    ⟨fun t ↦ ⟨g (a * t), (hs (hb t)).2⟩, (g.comp v).continuous.subtype_mk _⟩,
    Subtype.ext (by simpa using hf), Subtype.ext (by simpa using hg), ?_⟩
  intro s t he
  simpa only [mul_eq_zero, ha.ne', false_or] using
    hd (a * s) (a * t) (congrArg (fun z : U ↦ z.val) he)

/-- Local injectivity near the starting point suffices to preserve both branches. -/
theorem map_of_injOn (h : TwoBranches x) {f : X → Y} (hc : Continuous f) {U : Set X}
    (hu : U ∈ 𝓝 x) (hi : InjOn f U) : TwoBranches (f x) :=
  (h.restrict hu).map (e := fun z ↦ f z.val) (hc.comp continuous_subtypeVal)
    (fun _ _ he ↦ Subtype.ext (hi (Subtype.property _) (Subtype.property _) he))

/-- A continuous locally injective surjection fixes a unique point without two
branches, and that point has no other preimage. -/
theorem fixed_of_unique (h : ¬TwoBranches x) (hh : ∀ y, y ≠ x → TwoBranches y)
    {f : X → X} (hc : Continuous f) (hi : IsLocallyInjective f) (hs : Function.Surjective f) :
    f x = x ∧ ∀ y, f y = x → y = x := by
  have hu (y) (hy : f y = x) : y = x := by
    by_contra hn
    obtain ⟨U, ho, hm, hj⟩ := hi y
    exact h (hy ▸ (hh y hn).map_of_injOn hc (ho.mem_nhds hm) hj)
  obtain ⟨y, hy⟩ := hs x
  exact ⟨(congrArg f (hu y hy)).symm.trans hy, hu⟩

/-- An injective real coordinate with a local minimum rules out two branches. -/
theorem impossible {u : X → ℝ} (hc : Continuous u) {U : Set X} (hu : U ∈ 𝓝 x)
    (hi : InjOn u U) (hl : ∀ y ∈ U, u x ≤ u y) : ¬TwoBranches x := by
  intro h
  obtain ⟨f, g, hf, hg, hd⟩ := h.restrict hu
  let z : U := ⟨x, mem_of_mem_nhds hu⟩
  let v : C(↥U, ℝ) := ⟨fun y ↦ u y.val, hc.comp continuous_subtypeVal⟩
  have hv : Function.Injective v := fun a b he ↦ Subtype.ext (hi a.property b.property he)
  have hs := (hl _ (f 1).property).lt_of_ne fun he ↦
    one_ne_zero (hd 1 0 ((hv (show v z = v (f 1) from he)).symm.trans hg.symm)).1
  have ht := (hl _ (g 1).property).lt_of_ne fun he ↦
    one_ne_zero (hd 0 1 (hf.trans (hv (show v z = v (g 1) from he)))).2
  have hf' : (v.comp f) 0 = u x := congrArg v hf
  have hg' : (v.comp g) 0 = u x := congrArg v hg
  rcases le_total (v (f 1)) (v (g 1)) with hfg | hgf
  · obtain ⟨t, -, he⟩ := intermediate_value_Icc (zero_le_one : (0 : I) ≤ 1)
      (v.comp g).continuous.continuousOn (show v (f 1) ∈ Icc _ _ from
        ⟨hg'.le.trans hs.le, hfg⟩)
    exact one_ne_zero (hd 1 t (hv he.symm)).1
  obtain ⟨s, -, he⟩ := intermediate_value_Icc (zero_le_one : (0 : I) ≤ 1)
    (v.comp f).continuous.continuousOn (show v (g 1) ∈ Icc _ _ from
      ⟨hf'.le.trans ht.le, hgf⟩)
  exact one_ne_zero (hd s 1 (hv he)).2

end TwoBranches

end TopologyByExample
