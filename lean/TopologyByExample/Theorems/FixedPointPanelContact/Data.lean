/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointPanelContact.Axes
public import TopologyByExample.Theorems.FixedPointPanelContact.Flats
import Mathlib.Topology.Algebra.Order.Archimedean

/-!
# Contact parameters of a panel

There are two compact sets of parameters. One records the fibres
meeting the source arc. The other records the image parameters of
the contacts on the lower edge.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.FixedPointIndex.PanelContact

local notation "V" => ℝ × ℝ × ℝ

open ArcAvoidance Crossing

variable {X : Type} [MetricSpace X] {e : V → X} {a b : ℝ}
  {l r : ℝ → ℝ} {C O B : Set X} {f : X ≃ₜ X}

/-- The data for moving a panel with both edges clear of the
stationary set. -/
structure Clear (f : X ≃ₜ X) (O C B : Set X) (e : V → X) (a b : ℝ)
    (l r : ℝ → ℝ) : Prop extends Setup f O C B e a b l r where
  /-- The source is a finite union of compact subsets of chart axes. -/
  axis : Axes C
  /-- The initial edge misses the source. -/
  lower : ∀ s ∈ Icc a b, e (s, 0, l s) ∉ C
  /-- The final edge misses the source. -/
  upper : ∀ s ∈ Icc a b, e (s, 0, r s) ∉ C

/-- Parameters of the fibres meeting `C`. -/
def hits (e : V → X) (a b : ℝ) (l r : ℝ → ℝ) (C : Set X) : Set ℝ :=
  {s | s ∈ Icc a b ∧ ∃ z ∈ Icc (l s) (r s), e (s, 0, z) ∈ C}

/-- Parameters of the lower-edge points whose preimages belong to
the panel. -/
def returns (f : X ≃ₜ X) (e : V → X) (a b : ℝ) (l r : ℝ → ℝ) : Set ℝ :=
  {s | s ∈ Icc a b ∧ f.symm (e (s, 0, l s)) ∈ strip e a b l r}

theorem compact_edge (he : Continuous e) (hl : ContinuousOn l (Icc a b)) :
    IsCompact (edge e a b l) :=
  isCompact_Icc.image_of_continuousOn (he.comp_continuousOn
    (continuousOn_id.prodMk (continuousOn_const.prodMk hl)))

theorem empty_interior {K : Set ℝ} (h : ∀ q : ℚ, (q : ℝ) ∉ K) :
    interior K = ∅ := by
  apply Set.eq_empty_of_forall_notMem
  intro x hx
  obtain ⟨q, hq⟩ := Rat.denseRange_cast.exists_mem_open isOpen_interior ⟨x, hx⟩
  exact h q (interior_subset hq)

namespace Clear

theorem preimage_mem (H : Clear f O C B e a b l r) {s : ℝ} (hs : s ∈ Icc a b) :
    f.symm (e (s, 0, l s)) ∈ C := by
  obtain ⟨x, hx, he⟩ := H.image.ge (Or.inl (show e (s, 0, l s) ∈ edge e a b l from
    mem_image_of_mem _ hs))
  rwa [← he, f.symm_apply_apply]

variable (H : Clear f O C B e a b l r)

include H

theorem compact_hits : IsCompact (hits e a b l r C) := by
  have heq : hits e a b l r C =
      Prod.fst '' (strip id a b l r ∩ e ⁻¹' C) := by
    ext s
    constructor
    · rintro ⟨hs, z, hz, hc⟩
      exact ⟨(s, 0, z), ⟨⟨s, hs, z, hz, rfl⟩, hc⟩, rfl⟩
    rintro ⟨_, ⟨⟨u, hu, z, hz, rfl⟩, hc⟩, rfl⟩
    exact ⟨hu, z, hz, hc⟩
  rw [heq]
  exact (H.heights.compact.inter_right
    (H.source.isClosed.preimage H.chart.continuous)).image continuous_fst

theorem compact_returns : IsCompact (returns f e a b l r) := by
  obtain ⟨L, _, hL, _, _, hl, _⟩ := H.heights.extend
  have heq : returns f e a b l r = Icc a b ∩
      (fun s ↦ f.symm (e (s, 0, L s))) ⁻¹' strip e a b l r := by
    ext s
    simp only [returns, mem_ofPred_eq, mem_inter_iff, mem_preimage]
    exact and_congr_right fun hs ↦ by rw [hl hs]
  rw [heq]
  exact isCompact_Icc.inter_right ((compact_strip H.chart.continuous H.heights).isClosed.preimage
    (f.symm.continuous.comp (H.chart.continuous.comp (by fun_prop))))

theorem strict {s z : ℝ} (hs : s ∈ Icc a b) (hz : z ∈ Icc (l s) (r s))
    (hc : e (s, 0, z) ∈ C) : z ∈ Ioo (l s) (r s) := by
  exact ⟨hz.1.lt_of_ne (fun h ↦ H.lower s hs (h.symm ▸ hc)),
    hz.2.lt_of_ne (fun h ↦ H.upper s hs (h ▸ hc))⟩

end Clear

end TopologyByExample.FixedPointIndex.PanelContact
