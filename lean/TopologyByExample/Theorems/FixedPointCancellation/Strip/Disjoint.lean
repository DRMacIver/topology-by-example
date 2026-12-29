/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCancellation.Strip.Bars
public import TopologyByExample.Theorems.FixedPointCancellation.Strip.Collar
public import TopologyByExample.Theorems.FixedPointCancellation.Strip.Safe
import Mathlib.Tactic.Linarith

/-!
# Removing contacts between the two open arcs

The parameters near the endpoints already give the required graph.
A small motion separates the middle portion from the entire axis.
It can be supported off the images of the protected parameters and
off the fixed points.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Metric Topology Filter
open scoped unitInterval

namespace TopologyByExample.FixedPointIndex.Cancellation

open ChartStrip

variable {n : ℕ} {X : Type} [MetricSpace X]
  {e : Space n → X} {f g : X ≃ₜ X} {F : Set (Space n)}

/-- The image of the open horizontal arc misses the whole closed arc. -/
def Separated (f : X ≃ₜ X) (e : Space n → X) : Prop :=
  ∀ s ∈ Ioo (0 : ℝ) 1, ∀ t ∈ Icc (0 : ℝ) 1, f (e (s, 0, 0)) ≠ e (t, 0, 0)

private theorem middle_contacts (h : Ready f e F) {r : ℝ} (hr : 0 < r)
    (hc : ∀ s ∈ collars r, f (e (s, 0, 0)) = e (s, tent s, 0)) :
    lower (f ∘ e) '' Icc r (1 - r) ∩ lower e '' Icc (0 : ℝ) 1 ⊆
      range e \ lower (f ∘ e) '' collars r := by
  rintro _ ⟨⟨s, hs, rfl⟩, t, _, ht⟩
  have hi : s ∈ Ioo (0 : ℝ) 1 := ⟨hr.trans_le hs.1, hs.2.trans_lt (by linarith)⟩
  refine ⟨h.mapped _ (Ioo_subset_Icc_self hi), ?_⟩
  rintro ⟨u, hu, he⟩
  have hus : u = s := congrArg Prod.fst (h.chart.injective (f.injective he))
  subst u
  apply above h.chart hi (t := t)
  exact (hc _ hu).symm.trans ht.symm

/-- Separate the open arcs without changing the fixed locus or any fixed germ. -/
theorem Ready.separate (hn : 2 ≤ n) (h : Ready f e F) :
    ∃ H ∈ Isotopy.supportedIn (range e),
      (∀ x, H.map 1 (f x) = x ↔ f x = x) ∧
      (∀ x, f x = x → H.map 1 =ᶠ[𝓝 x] id) ∧ Separated (f.trans (H.map 1)) e := by
  obtain ⟨r, hr, -, hc⟩ := h.collar
  let d := f ∘ e
  have hd : IsOpenEmbedding d := f.isOpenEmbedding.comp h.chart
  have hu := h.chart.isOpen_range.sdiff
    ((compact_collars r).image (continuous_lower hd)).isClosed
  have hk : IsCompact (lower d '' Icc r (1 - r) ∩ lower e '' Icc (0 : ℝ) 1) :=
    (isCompact_Icc.image (continuous_lower hd)).inter
      (isCompact_Icc.image (continuous_lower h.chart))
  have hf : ∀ x ∈ lower d '' Icc r (1 - r) ∩ lower e '' Icc (0 : ℝ) 1, f x ≠ x := by
    rintro _ ⟨⟨s, hs, rfl⟩, _⟩ he
    have hi : s ∈ Ioo (0 : ℝ) 1 := ⟨hr.trans_le hs.1, hs.2.trans_lt (by linarith)⟩
    exact h.not_fixed hi (f.injective he)
  obtain ⟨O, ε, ho, hsub, hs, hε, hsafe⟩ :=
    safe_patch f hu hk (middle_contacts h hr hc) hf
  obtain ⟨H, hH, he, hdis⟩ :=
    lower_disjunction hn hd h.chart isCompact_Icc isCompact_Icc ho hsub hε
  obtain ⟨hfix, hg⟩ := hsafe H hH he
  refine ⟨H, fun t x hx ↦ hH t x (fun h ↦ hx (hs h).1), hfix, hg, ?_⟩
  intro s hs' t ht heq
  by_cases hm : s ∈ Icc r (1 - r)
  · exact disjoint_left.mp hdis (mem_image_of_mem _ (mem_image_of_mem _ hm))
      ⟨t, ht, heq.symm⟩
  have hcol : s ∈ collars r := by
    rw [mem_collars (Ioo_subset_Icc_self hs')]
    exact or_iff_not_imp_left.mpr fun h' ↦ le_of_not_ge fun h'' ↦ hm ⟨le_of_not_ge h', h''⟩
  have hn : f (e (s, 0, 0)) ∉ O := fun h ↦ (hs h).2 ⟨s, hcol, rfl⟩
  change H.map 1 (f (e (s, 0, 0))) = e (t, 0, 0) at heq
  rw [hH 1 _ hn, hc s hcol] at heq
  exact above h.chart hs' heq

end TopologyByExample.FixedPointIndex.Cancellation
