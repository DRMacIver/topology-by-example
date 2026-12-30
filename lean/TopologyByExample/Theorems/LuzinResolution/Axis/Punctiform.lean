/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LuzinResolution.Axis.Basics
import Mathlib.Topology.Order.IntermediateValue

/-!
# Punctiform midpoint axes

Compact subsets meet only countably many sites. When the sites fill
out every subinterval, any nondegenerate connected subset has to
meet uncountably many.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.LuzinResolution

namespace Axis

open Midpoint

/-- Every nonempty open subinterval of the axis is populated
with uncountably many sites. -/
abbrev Throughout (E : Set ℝ) := Placed E (Ioo (-1 : ℝ) 1)

variable {E : Set ℝ} {K : Set (Points E)}

/-- Any nontrivial connected subset meets uncountably many sites. -/
theorem many (h : Throughout E) (hk : IsPreconnected K)
    {p q : Points E} (hp : p ∈ K) (hq : q ∈ K) (he : pos p < pos q) :
    ¬(sites (Subtype.val '' K)).Countable := by
  have hc := (hk.image _ (continuous_pos E).continuousOn).Icc_subset
    (mem_image_of_mem _ hp) (mem_image_of_mem _ hq)
  intro hs
  apply h.many (Ioo (pos p) (pos q))
    (Ioo_subset_Ioo (position p.property).1 (position q.property).2)
    isOpen_Ioo (nonempty_Ioo.mpr he)
  refine (hs.image Subtype.val).mono ?_
  rintro x ⟨hx, hx'⟩
  obtain ⟨r, hr, hr'⟩ := hc (Ioo_subset_Icc_self hx')
  exact ⟨⟨x, hx⟩, ⟨r.val, mem_image_of_mem _ hr, hr', level r.property⟩, rfl⟩

/-- Compact subsets project homeomorphically onto compact subsets
of the line, so can meet only countably many sites. -/
theorem few (h : Thin E) (hk : IsCompact K) :
    (sites (Subtype.val '' K)).Countable := by
  have := isCompact_iff_compactSpace.mp hk
  have hi :=
     ((continuous_pos E).comp (continuous_subtypeVal (p := fun x ↦ x ∈ K))).isClosedEmbedding
      ((injective_pos E).comp Subtype.val_injective)
  have := hi.isEmbedding.secondCountableTopology
  have hc := h.countable_sites (f := fun p : K ↦ p.val.val)
    (continuous_subtypeVal.comp continuous_subtypeVal)
  change (sites (range (Subtype.val ∘ (Subtype.val : K → Points E)))).Countable at hc
  rwa [range_comp, Subtype.range_val] at hc

/-- An axis with thin sites throughout has no nonsingleton subcontinuum. -/
theorem punctiform (h : Thin E) (hu : Throughout E) : PunctiformSpace (Points E) := by
  refine ⟨fun K hk hc p hp q hq ↦ injective_pos E ?_⟩
  exact le_antisymm (le_of_not_gt fun he ↦ many hu hc hq hp he (few h hk))
    (le_of_not_gt fun he ↦ many hu hc hp hq he (few h hk))

end Axis

end TopologyByExample.LuzinResolution
