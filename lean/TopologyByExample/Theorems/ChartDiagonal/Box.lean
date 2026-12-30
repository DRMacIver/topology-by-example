/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ChartDiagonal.Radius
public import TopologyByExample.Theorems.ChartDiagonal.Shear
public import TopologyByExample.Theorems.ChartDiagonal.Steep
public import TopologyByExample.Theorems.NormalSurface.Capture
import Mathlib.Tactic.Linarith

/-!
# Uniform estimates away from the new ray

On a compact region of a chart, a Lebesgue number turns the local
translation estimates into a bound for every sufficiently short step.
A linear shear in the chart height then works on each vertical
interval in that region.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.ChartDiagonal

open NormalSurface Metric

/-- A compact part of the strip, avoiding the line through `a`. -/
def box (a : ℝ) (n : ℕ) : Set (ℝ × ℝ) :=
  (closedBall a 1 ∩ {x | radius n ≤ dist x a}) ×ˢ Icc (radius n) (1 - radius n)

theorem compact_box (a : ℝ) (n : ℕ) : IsCompact (box a n) :=
  ((isCompact_closedBall a 1).inter_right
    (isClosed_le continuous_const (continuous_id.dist continuous_const))).prod isCompact_Icc

variable {f : Chart} {a : ℝ} {g : Point → ℝ}

private theorem inside {p : Point} {n : ℕ} (h : f.coord p ∈ box a n) :
    p ∈ f.domain := by
  change f.z p < 1
  exact h.2.2.trans_lt (sub_lt_self _ (radius_pos n))

-- The point topology varies with the plan used to construct the surface.
set_option linter.concreteInstances false
variable [TopologicalSpace Point]
  (hf : IsEmbedding (f.coord ∘ (Subtype.val : f.domain → Point)))
  (hg : ∀ p ∈ f.domain, p.x ≠ a → SteepAt g p)

include hf hg

private theorem neighbourhood (n : ℕ) (q : box a n) :
    ∃ V : Set (ℝ × ℝ), IsOpen V ∧ q.val ∈ V ∧
      Estimate g (f.domain ∩ f.coord ⁻¹' V) (n + 1) (radius n) := by
  have ht : q.val.2 ∈ Band := ⟨(radius_pos n).trans_le q.property.2.1,
    q.property.2.2.trans_lt (sub_lt_self _ (radius_pos n))⟩
  obtain ⟨y, hy⟩ := f.onto q.val.1 q.val.2 ht
  let p : Point := ⟨q.val.1, y⟩
  have he : f.coord p = q.val := Prod.ext rfl hy
  have hp : p ∈ f.domain := hy.trans_lt ht.2
  have ha : p.x ≠ a := dist_pos.mp ((radius_pos n).trans_le q.property.1.2)
  obtain ⟨U, hu, hU⟩ := hg p hp ha (n + 1) _ (by positivity) (radius_pos n)
  obtain ⟨W, hw, ho, hmem⟩ := mem_nhds_iff.mp hu
  obtain ⟨V, hv, hvw⟩ := hf.isInducing.isOpen_iff.mp (ho.preimage continuous_subtypeVal)
  have hiff (r : Point) (hr : r ∈ f.domain) : f.coord r ∈ V ↔ r ∈ W :=
    Set.ext_iff.mp hvw ⟨r, hr⟩
  refine ⟨V, hv, he ▸ (hiff p hp).mpr hmem, hU.mono ?_⟩
  exact fun r hr ↦ hw ((hiff r hr.1).mp hr.2)

/-- One lower bound for the shear slope works over this compact part
of the chart. -/
theorem slope (n : ℕ) :
    ∃ C : ℝ, ∀ L ≥ C, ∀ x u v : ℝ, 0 ≤ u → u ≤ v →
      f.coord ⟨x, u⟩ ∈ box a n → f.coord ⟨x, v⟩ ∈ box a n →
      (n + 1 : ℝ) * (v - u) - radius n ≤ g ⟨x, v⟩ - g ⟨x, u⟩ +
        L * (f.z ⟨x, v⟩ - f.z ⟨x, u⟩) := by
  choose V ho hv he using neighbourhood hf hg n
  obtain ⟨δ, hd, hh⟩ := lebesgue_number_lemma_of_metric (compact_box a n) ho
    (fun q hq ↦ mem_iUnion.mpr ⟨⟨q, hq⟩, hv _⟩)
  refine ⟨radius n / (δ / 2), fun L hL x u v hu huv h₁ h₂ ↦ ?_⟩
  let S := {t : ℝ | 0 ≤ t ∧ f.coord ⟨x, t⟩ ∈ box a n}
  have hs : ∀ r ∈ S, ∀ s ∈ S, Icc r s ⊆ S := by
    intro r hr s hs t ht
    exact ⟨hr.1.trans ht.1, hr.2.1, hr.2.2.1.trans (f.mono x ht.1),
      (f.mono x ht.2).trans hs.2.2.2⟩
  apply steepen _ _ (f.vertical x) (f.mono x) hs (radius_pos n) hd _ hL u ⟨hu, h₁⟩ v
    ⟨hu.trans huv, h₂⟩ huv
  intro r hr s hs hrs ht
  obtain ⟨i, hi⟩ := hh _ hr.2
  have hin : f.coord ⟨x, s⟩ ∈ ball (f.coord ⟨x, r⟩) δ := by
    rw [mem_ball, Prod.dist_eq, max_lt_iff, Real.dist_eq, Real.dist_eq]
    change |x - x| < δ ∧ |f.z ⟨x, s⟩ - f.z ⟨x, r⟩| < δ
    rw [sub_self, abs_zero, abs_of_nonneg (sub_nonneg.mpr (f.mono x hrs))]
    exact ⟨hd, ht⟩
  exact he i x r s hr.1 hrs ⟨inside hr.2, hi (mem_ball_self hd)⟩ ⟨inside hs.2, hi hin⟩

end TopologyByExample.ChartDiagonal
