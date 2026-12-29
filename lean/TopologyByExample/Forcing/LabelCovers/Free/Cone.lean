/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LabelCovers.Criteria
public import TopologyByExample.Forcing.Boolean.Below.Basic

/-!
# Restricting preservation to a cone

Every strengthening used in the label tests stays below the original
condition. Compatibility of two conditions there is unchanged.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.LabelCovers

open TransitiveModel

open ForcingPoset

variable {V : Set ZFSet.{u}} [TransitiveModel V] {P : ForcingPoset V}
  {B H p : ZFSet.{u}} {S : ZFSet.{u} → ZFSet.{u} → Prop}

private theorem cone_sub (hp : p ∈ P.P) : (P.below hp).P ⊆ P.P :=
  fun _ h ↦ ((mem_below hp).mp h).mem_left

theorem Hits.below (h : Hits P B H S) (hp : p ∈ P.P) : Hits (P.below hp) B H S := by
  intro n hn J hJ hs hu f hf hff g hg hgf
  have hl (i) (hi : i ∈ J) := (mem_below hp).mp (apply_mem_codomain hgf hi)
  obtain ⟨i, hi, r, _, hri, ξ, hξ, hh⟩ := h n hn J hJ hs hu f hf hff g hg
    (isFunc_mono hgf (cone_sub hp))
  refine ⟨i, hi, r, (mem_below hp).mpr (hri.trans (hl i hi)),
    (below_le hp).mpr ⟨hri, hl i hi⟩, ξ, hξ, fun t ht htr D hD hd ↦ ?_⟩
  obtain ⟨j, hj, hjξ, hs', ha, hc⟩ :=
    hh t (cone_sub hp ht) ((below_le hp).mp htr).1 D hD hd
  exact ⟨j, hj, hjξ, hs', ha, (below_compat hp ((mem_below hp).mp ht) (hl j hj)).mpr hc⟩

/-- Preserving the label tests is inherited below any condition. -/
theorem Keeps.below (h : Keeps P B H) (hp : p ∈ P.P) : Keeps (P.below hp) B H := by
  refine ⟨h.left.below hp, h.right.below hp, ?_⟩
  intro J hJ hs hu f hf hff hl g hg hgf
  have ht (i) (hi : i ∈ J) := (mem_below hp).mp (apply_mem_codomain hgf hi)
  obtain ⟨i, hi, F, hF, hsub, hc, r, _, hri, hh⟩ := h.cover J hJ hs hu f hf hff hl g hg
    (isFunc_mono hgf (cone_sub hp))
  exact ⟨i, hi, F, hF, hsub, hc, r, (mem_below hp).mpr (hri.trans (ht i hi)),
    (below_le hp).mpr ⟨hri, ht i hi⟩, fun j hj ↦
      (below_le hp).mpr ⟨hh j hj, ht j (ZFSet.mem_inter.mp (hsub hj)).1⟩⟩

end TopologyByExample.Forcing.LabelCovers
