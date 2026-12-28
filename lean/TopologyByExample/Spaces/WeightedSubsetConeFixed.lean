/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.WeightedSubsetConeApex
public import TopologyByExample.Theorems.PolishSpacesProperties

/-!
# Fixed points in weighted subset cones

Look at the ray supporting the image of the apex. Its heights form a
closed interval. Above the last height where a self-map raises points
of that ray, their images stay below the apex and hence on that same
ray. Continuity forces a fixed point at the transition.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.WeightedSubsetCone

open WeightedSets

variable {X : Type*} [MetricSpace X] [CompactSpace X] {p : X} {m : ℝ}

/-- A support occurring below the apex has a least admissible height in the cone. -/
theorem least_height (x : Space p m) :
    ∃ b ∈ Icc m 1, Fits p (support x : Set X) b ∧
      ∀ s ∈ Icc m 1, Fits p (support x : Set X) s → b ≤ s := by
  let D := Icc m 1 ∩ {s | Fits p (support x : Set X) s}
  have hd : IsCompact D :=
    isCompact_Icc.inter_right ((isClosed_fits p).preimage (continuous_id.prodMk
      (continuous_const (y := support x))))
  obtain ⟨b, hb, hmin⟩ := hd.exists_isLeast ⟨height x, (data x).1, (data x).2.2.1⟩
  exact ⟨b, hb.1, hb.2, fun _ h₁ h₂ ↦ hmin ⟨h₁, h₂⟩⟩

private theorem last_crossing {b : ℝ} (hb : b ≤ 1) (g : Icc b (1 : ℝ) → ℝ)
    (hg : Continuous g) (ht : g ⟨1, right_mem_Icc.mpr hb⟩ < 0) :
    ∃ c : Icc b (1 : ℝ), (c.val = b ∨ g c = 0) ∧ ∀ s ≥ c, g s ≤ 0 := by
  let a : Icc b (1 : ℝ) := ⟨b, left_mem_Icc.mpr hb⟩
  let z : Icc b (1 : ℝ) := ⟨1, right_mem_Icc.mpr hb⟩
  have hc : IsCompact (insert a {s | g s = 0}) :=
    (isClosed_eq hg continuous_const).isCompact.insert a
  obtain ⟨c, he, hm⟩ := hc.exists_isGreatest ⟨a, mem_insert _ _⟩
  refine ⟨c, he.imp_left fun h ↦ congrArg Subtype.val h, ?_⟩
  intro s hs
  by_contra! h
  have hsz : s ≤ z := s.property.2
  have : Fact (b ≤ 1) := ⟨hb⟩
  obtain ⟨t, hst, ht0⟩ := intermediate_value_Icc' hsz hg.continuousOn
    (show 0 ∈ Icc (g z) (g s) from ⟨ht.le, h.le⟩)
  have hts : t ≤ s := (hm (mem_insert_of_mem a ht0)).trans hs
  exact h.ne' ((congrArg g (hst.1.antisymm hts)).trans ht0)

/-- Every self-map of a weighted subset cone over a totally path
disconnected compact metric space has a fixed point. -/
theorem fixedPointProperty [TotallyPathDisconnectedSpace X] (p : X) (hm : m ≤ 1) :
    FixedPointProperty (Space p m) := by
  refine ⟨fun f hf ↦ ?_⟩
  let a : Space p m := spine p 1 (right_mem_Icc.mpr hm)
  rcases (data (f a)).1.2.eq_or_lt with he | hlt
  · exact ⟨a, eq_apex _ he (hm := hm)⟩
  obtain ⟨b, hb, hfit, hmin⟩ := least_height (f a)
  let Z := Icc b (1 : ℝ)
  let γ (t : Z) : Space p m := place ⟨(t.val, support (f a)),
    ⟨⟨hb.1.trans t.property.1, t.property.2⟩, (data (f a)).2.1, hfit.mono t.property.1⟩⟩
  have hc : Continuous γ :=
    (continuous_encode.comp (continuous_subtypeVal.prodMk continuous_const)).subtype_mk _
  let z : Z := ⟨1, right_mem_Icc.mpr hb.2⟩
  have hz : γ z = a := eq_apex _ rfl (hm := hm)
  let g (t : Z) := height (f (γ t)) - t.val
  have hg : Continuous g :=
    (continuous_height.comp (hf.comp hc)).sub continuous_subtypeVal
  have ht : g z < 0 := sub_neg.mpr (show height (f (γ z)) < 1 by rwa [hz])
  obtain ⟨c, he, hlow⟩ := last_crossing hb.2 g hg ht
  let T := Icc c.val (1 : ℝ)
  let i (s : T) : Z := ⟨s.val, c.property.1.trans s.property.1, s.property.2⟩
  have hi : Continuous i := continuous_subtypeVal.subtype_mk _
  have hbelow (s : T) : height (f (γ (i s))) < 1 := by
    rcases s.property.2.eq_or_lt with he | he
    · rw [show i s = z from Subtype.ext he, hz]
      exact hlt
    exact (sub_nonpos.mp (hlow (i s) s.property.1)).trans_lt he
  have : LocallyPathConnectedSpace T :=
    (convex_Icc c.val (1 : ℝ)).locallyPathConnectedSpace
  have : PreconnectedSpace T := Subtype.preconnectedSpace isPreconnected_Icc
  have hs : support (f (γ c)) = support (f (γ z)) :=
    support_constant (hf.comp (hc.comp hi)) hbelow
      ⟨c.val, left_mem_Icc.mpr c.property.2⟩ ⟨1, right_mem_Icc.mpr c.property.2⟩
  rw [hz] at hs
  have hh : height (f (γ c)) = c.val := by
    rcases he with he | he
    · apply (sub_nonpos.mp (hlow c le_rfl)).antisymm
      rw [he]
      exact hmin _ (data (f (γ c))).1 (hs ▸ (data (f (γ c))).2.2.1)
    exact sub_eq_zero.mp he
  refine ⟨γ c, Subtype.ext (Prod.ext hh ?_)⟩
  rw [(data (f (γ c))).2.2.2, hh, hs]
  rfl

end TopologyByExample.WeightedSubsetCone
