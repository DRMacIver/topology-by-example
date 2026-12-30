/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ChartDiagonal.Bundle
public import TopologyByExample.Theorems.ChartDiagonal.Distance
public import TopologyByExample.Theorems.NormalSurface.Capture

/-!
# Lifting countably many closure requirements

Suppose that the projection of each requested set accumulates at every
point of the new ray. For each basic neighbourhood meeting the lifted
ray we can move an old point into it by translating its fibre. Choose
these points at distinct positive distances tending to zero and
interpolate the translations.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.ChartDiagonal

open NormalSurface TopologicalSpace

/-- Three ordinary real coordinates on the lifted chart. -/
def coords (f : Chart) (g : Point → ℝ) (p : Total Point) :=
  (f.coord p.base, p.label + g p.base)

/-- All labelled points of the new ray are approached in lifted coordinates. -/
def Captured (f : Chart) (a : ℝ) (g : Point → ℝ) (D : Set (Total Point)) : Prop :=
  ∀ r : ℝ, 0 ≤ r → ∀ t : ℝ, (f.coord ⟨a, r⟩, t) ∈ closure (coords f g '' D)

-- The point topology varies with the plan used to construct the surface.
set_option linter.concreteInstances false
variable [TopologicalSpace Point]

/-- A set whose projection approaches the ray from other horizontal positions. -/
def Reaches (a : ℝ) (D : Set (Total Point)) : Prop :=
  (∀ p ∈ D, p.base.x ≠ a) ∧
    ∀ r : ℝ, 0 ≤ r → (⟨a, r⟩ : Point) ∈ closure (Total.base '' D)

variable {a : ℝ} {f : Chart} {D : Set (Total Point)}
  (hc : Continuous collapse) (hf : Continuous f.coord)

include hc hf

private theorem place (g : Point → ℝ) (hd : Reaches a D)
    {V : Set ((ℝ × ℝ) × ℝ)} (hv : IsOpen V) {r t : ℝ} (hr : 0 ≤ r)
    (ht : (f.coord ⟨a, r⟩, t) ∈ V) (ε : ℝ) (he : 0 < ε) :
    ∃ d : Positive, ∃ b : ℝ, d.val < ε ∧
      ∃ p ∈ D, gap a p.base = d.val ∧ (f.coord p.base, p.label + (g p.base + b)) ∈ V := by
  have h₁ : {p | (f.coord p, t) ∈ V} ∈ 𝓝 (⟨a, r⟩ : Point) :=
    (hv.preimage (hf.prodMk continuous_const)).mem_nhds ht
  have h₂ : {p | gap a p < ε} ∈ 𝓝 (⟨a, r⟩ : Point) :=
    (isOpen_lt (continuous_gap hc a) continuous_const).mem_nhds
      (show gap a ⟨a, r⟩ < ε by rw [gap_ray hr, dist_self]; exact he)
  obtain ⟨_, ⟨hm, hl⟩, p, hp, rfl⟩ :=
    mem_closure_iff_nhds.mp (hd.2 _ hr) _ (inter_mem h₁ h₂)
  refine ⟨⟨_, gap_pos (Or.inr (hd.1 p hp))⟩, t - p.label - g p.base,
    hl, p, hp, rfl, ?_⟩
  rwa [add_sub_cancel, add_sub_cancel]

/-- Choose the free translation to realise all the required closures
on the new ray. -/
theorem capture (g : Point → ℝ) {A : Set (Set (Total Point))} (ha : A.Countable) (a : ℝ) :
    ∃ F : C(Positive, ℝ), ∀ D ∈ A, Reaches a D → Captured f a (g + offset a F) D := by
  let J : Set (Set (Total Point) × Set ((ℝ × ℝ) × ℝ)) :=
    {j | j.1 ∈ A ∧ j.2 ∈ countableBasis _ ∧ Reaches a j.1 ∧
      ∃ r : ℝ, 0 ≤ r ∧ ∃ t : ℝ, (f.coord ⟨a, r⟩, t) ∈ j.2}
  have hj : J.Countable := by
    apply (ha.prod (countable_countableBasis ((ℝ × ℝ) × ℝ))).mono
    exact fun _ h ↦ ⟨h.1, h.2.1⟩
  let R (j : Set (Total Point) × Set ((ℝ × ℝ) × ℝ)) (d : Positive) (b : ℝ) :=
    ∃ p ∈ j.1, gap a p.base = d.val ∧ (f.coord p.base, p.label + (g p.base + b)) ∈ j.2
  have hR : ∀ j ∈ J, ∀ ε : ℝ, 0 < ε → ∃ d b, d.val < ε ∧ R j d b := by
    rintro j ⟨_, hv, hd, r, hr, t, ht⟩
    exact place hc hf g hd (isOpen_of_mem_countableBasis hv) hr ht
  obtain ⟨F, hF⟩ := interpolate hj R hR
  refine ⟨F, fun D hD hd r hr t ↦ (isBasis_countableBasis _).mem_closure_iff.mpr ?_⟩
  intro V hv ht
  obtain ⟨d, p, hp, he, hm⟩ := hF (D, V) ⟨hD, hv, hd, r, hr, t, ht⟩
  refine ⟨_, ?_, p, hp, rfl⟩
  change (f.coord p.base, p.label + (g p.base + offset a F p.base)) ∈ V
  rw [offset_pos he]
  exact hm

end TopologyByExample.ChartDiagonal
