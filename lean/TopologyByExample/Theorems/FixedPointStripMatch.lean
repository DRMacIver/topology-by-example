/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointHorizontalArc
public import TopologyByExample.Theorems.FixedPointStripHeight
import TopologyByExample.Theorems.FixedPointRelativeMatch
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Straightening the image of an arc while preserving the arc

Apply relative matching in the common chart. Use its inverse to
change the chart while keeping the homeomorphism and all the
parameters of the lower segment unchanged.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Metric Topology
open scoped unitInterval

namespace TopologyByExample.FixedPointIndex.ChartStrip

variable {n : ℕ} {X : Type} [MetricSpace X] {e : Space n → X} {h : X → X}
local notation "V" => (Fin (2 + n) → ℝ)

/-- A height vanishing at precisely the fixed parameters. -/
theorem Trimmed.height (ha : Trimmed h e) (hh : Continuous h) :
    ∃ d : ℝ → ℝ, Height d ∧ ∀ s : I, d s = 0 ↔ h (bottom e s) = bottom e s := by
  let a (s : ℝ) := e (s, 0, 0)
  let O := Ioo (0 : ℝ) 1 ∩ {s | h (a s) ≠ a s}
  have hc : Continuous a := ha.chart.continuous.comp (continuous_id.prodMk continuous_const)
  have ho : IsOpen O := isOpen_Ioo.inter (isOpen_ne_fun (hh.comp hc) hc)
  have hn : Oᶜ.Nonempty := ⟨0, fun h ↦ h.1.1.false⟩
  refine ⟨fun s ↦ infDist s Oᶜ, ⟨lipschitz_infDist_pt _, fun _ ↦ infDist_nonneg,
    fun s hs ↦ infDist_zero_of_mem (show s ∈ Oᶜ from fun h ↦ hs h.1)⟩, fun s ↦ ?_⟩
  rw [← ho.isClosed_compl.mem_iff_infDist_zero hn]
  refine ⟨fun hs ↦ ?_, fun hs h' ↦ h'.2 hs⟩
  rcases s.property.1.eq_or_lt with h₀ | h₀
  · rw [show s = 0 from Subtype.ext h₀.symm]
    exact ha.left
  rcases s.property.2.eq_or_lt with h₁ | h₁
  · rw [show s = 1 from Subtype.ext h₁]
    exact ha.right
  exact by_contra fun h' ↦ hs ⟨⟨h₀, h₁⟩, h'⟩

variable [CompactSpace X]

/-- Change coordinates to represent the second arc by a graph. -/
theorem Trimmed.straighten (hm : 4 ≤ 2 + n)
    (hc : ∀ x : X, ∃ e : V → X, IsOpenEmbedding e ∧ e 0 = x)
    {g : X ≃ₜ X} (ha : Trimmed g e) :
    ∃ (f : Space n → X) (d : ℝ → ℝ), Straight g f d := by
  obtain ⟨d, hd, hfix⟩ := ha.height g.continuous
  let q := e ∘ splitAxes n
  let L := range fun s : I ↦ s.val • horizontal n
  have hL : IsCompact L := isCompact_range (continuous_subtypeVal.smul continuous_const)
  have hl : ∀ y ∈ L, ∃ s : ℝ, y = s • horizontal n := by
    rintro _ ⟨s, rfl⟩
    exact ⟨s, rfl⟩
  have heq : q '' L = range (bottom e) := by
    unfold L
    rw [← range_comp]
    exact congrArg range (funext fun s ↦ congrArg e (horizontal_apply _ s))
  have hr : range q = range e := by
    unfold q
    rw [range_comp, (splitAxes n).surjective.range_eq, image_univ]
  have hb := (bottom_lines ha.chart).move g
  have hu := upper_lines ha.chart hd.continuous
  have hs : range (g ∘ bottom e) ⊆ range q := hr.symm ▸ range_subset_iff.mpr ha.inside
  have ht : range (upper e d) ⊆ range q := by
    rw [hr]
    exact range_subset_iff.mpr fun s ↦ mem_range_self (s.val, d s, 0)
  have hmatch (s : I) (h : (g ∘ bottom e) s ∈ q '' L ∨ upper e d s ∈ q '' L) :
      (g ∘ bottom e) s = upper e d s := by
    rw [heq] at h
    have hz : d s = 0 :=
      h.elim (fun hb ↦ (hfix _).mpr (ha.contacts _ hb)) (upper_contacts ha.chart)
    rw [Function.comp_apply, (hfix s).mp hz]
    simp [bottom, upper, hz]
  obtain ⟨i, hi⟩ := horizontal_zero n
  obtain ⟨H, hH, hmap⟩ := hb.match_relative hm hc hi hL hl
    (ha.chart.comp (splitAxes n).toHomeomorph.isOpenEmbedding) hu hs ht hmatch
  let f := (H.map 1).symm ∘ e
  have hbottom : bottom f = bottom e := by
    refine funext fun s ↦ (H.map 1).symm_apply_eq.mpr ?_
    exact (hH 1 _ fun h ↦ h.2 (heq.symm ▸ mem_range_self s)).symm
  refine ⟨f, d, (H.map 1).symm.isOpenEmbedding.comp ha.chart, hd, ?_, fun s ↦ ?_⟩
  · rw [hbottom]
    exact ha.fixed
  · rw [hbottom]
    exact (H.map 1).eq_symm_apply.mpr (hmap s)

/-- In dimension at least four, obtain an isotopy with at most one
endpoint fixed point or put the fixed set on the horizontal segment
of a strip with the prescribed image graph. -/
theorem isotopy_strip [ConnectedSpace X] (hm : 4 ≤ 2 + n)
    (hc : ∀ x : X, ∃ e : V → X, IsOpenEmbedding e ∧ e 0 = x) :
    ∃ F : Isotopy X, {x | F.map 1 x = x}.Subsingleton ∨
      ∃ (e : Space n → X) (d : ℝ → ℝ), Straight (F.map 1) e d := by
  obtain ⟨F, hf⟩ := horizontal_arc hm hc
  exact ⟨F, hf.imp_right fun ⟨_, ha⟩ ↦ ha.straighten hm hc⟩

assert_standard_axioms isotopy_strip

end TopologyByExample.FixedPointIndex.ChartStrip
