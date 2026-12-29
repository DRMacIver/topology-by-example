/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointPanelContact.Change
import Mathlib.Topology.Order.Basic

/-!
# Reparametrising the interior of a strip

A homeomorphism moving only the first coordinate inside the open
part of a strip preserves its edges and its underlying set. The
source and image constraints of the panel are unchanged.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.FixedPointIndex.PanelContact

open Crossing

local notation "V" => ℝ × ℝ × ℝ

variable {a b : ℝ} {l r : ℝ → ℝ} {F : V ≃ₜ V}

/-- The open part of the strip, extended in the second coordinate. -/
def active (a b : ℝ) (l r : ℝ → ℝ) : Set V :=
  {p | p.1 ∈ Ioo a b ∧ p.2.2 ∈ Ioo (l p.1) (r p.1)}

theorem isOpen_active (H : Heights a b l r) : IsOpen (active a b l r) := by
  obtain ⟨L, R, hL, hR, _, hl, hr, _⟩ := H.extend
  have h : active a b l r = active a b L R := by
    ext p
    exact and_congr_right fun hs ↦ by
      rw [hl (Ioo_subset_Icc_self hs), hr (Ioo_subset_Icc_self hs)]
  rw [h]
  exact (isOpen_Ioo.preimage continuous_fst).inter
    ((isOpen_lt (hL.comp continuous_fst) continuous_snd.snd).inter
      (isOpen_lt continuous_snd.snd (hR.comp continuous_fst)))

/-- A change confined to the interior, preserving the second and
third coordinates. -/
structure Relabel (F : V ≃ₜ V) (a b : ℝ) (l r : ℝ → ℝ) : Prop where
  /-- Outside the open part every coordinate is preserved. -/
  fix : ∀ p ∉ active a b l r, F p = p
  /-- Only the parameter can change. -/
  snd : ∀ p, (F p).2 = p.2

namespace Relabel

theorem symm (h : Relabel F a b l r) : Relabel F.symm a b l r where
  fix p hp := F.symm_apply_eq.mpr (h.fix p hp).symm
  snd p := by simpa using (h.snd (F.symm p)).symm

theorem move (h : Relabel F a b l r) {s z : ℝ} (hs : s ∈ Icc a b)
    (hz : z ∈ Icc (l s) (r s)) :
    ∃ t ∈ Icc a b, z ∈ Icc (l t) (r t) ∧ (l s < r s → l t < r t) ∧
      F (s, 0, z) = (t, 0, z) := by
  by_cases hy : F (s, 0, z) = (s, 0, z)
  · exact ⟨s, hs, hz, id, hy⟩
  have ht : F (s, 0, z) ∈ active a b l r := by
    by_contra hn
    exact hy (F.injective (h.fix _ hn))
  let t := (F (s, 0, z)).1
  have he : F (s, 0, z) = (t, 0, z) := Prod.ext rfl (h.snd _)
  rw [he] at ht
  exact ⟨t, Ioo_subset_Icc_self ht.1, Ioo_subset_Icc_self ht.2,
    fun _ ↦ ht.2.1.trans ht.2.2, he⟩

theorem maps (h : Relabel F a b l r) : MapsTo F (strip id a b l r) (strip id a b l r) := by
  rintro _ ⟨s, hs, z, hz, rfl⟩
  obtain ⟨t, ht, hz', _, he⟩ := h.move hs hz
  exact ⟨t, ht, z, hz', he.symm⟩

variable {X : Type} {e : V → X}

theorem same (h : Relabel F a b l r) (e : V → X) :
    SameEdges e (e ∘ F) a b l r := by
  intro s _
  exact ⟨congrArg e (h.fix _ fun hx ↦ (lt_irrefl _) hx.2.1),
    congrArg e (h.fix _ fun hx ↦ (lt_irrefl _) hx.2.2)⟩

theorem subset (h : Relabel F a b l r) (e : V → X) :
    strip (e ∘ F) a b l r ⊆ strip e a b l r := by
  rw [strip_image, strip_image (e := e)]
  exact image_subset_iff.mpr fun x hx ↦ mem_image_of_mem e (h.maps hx)

theorem clear [MetricSpace X] {O C B : Set X} {f : X ≃ₜ X}
    (h : Relabel F a b l r) (H : Clear f O C B e a b l r) :
    Clear f O C B (e ∘ F) a b l r := by
  refine H.change (H.chart.comp F.isOpenEmbedding) (h.same e) ((h.subset e).trans H.inside) ?_
  intro s hs hlt z hz
  obtain ⟨t, ht, hz', hlt', he⟩ := h.move hs hz
  rw [comp_apply, he]
  exact H.clear t ht (hlt' hlt) z hz'

end Relabel

end TopologyByExample.FixedPointIndex.PanelContact
