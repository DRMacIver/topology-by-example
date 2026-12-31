/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ProjectiveFree.Rows

/-!
# Combining reflection for single names with reflection for pairs

A pair of rows may have extensions in a relation and also admit
a diagonal extension in that relation above each common prefix.
In this situation reflection works without requiring an early
disagreement between the rows.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.ProjectiveParity

open OpenProblems.Resolved.FreeTree

local notation "Ω" => OrdinalCombinatorics.OmegaOne

variable {f : Ω → Row}

/-- Two extension tests suffice for reflection of arbitrary pairs.
These tests will be supplied by openness and independence of two
binary projections. -/
theorem reflect_rel (hf : Free f) (R : Set (Node × Node)) (a₀ : Ω) :
    ∃ a > a₀, ∀ u v : Node, a ≤ u.1 → a ≤ v.1 →
      (∃ s t, Le f u s ∧ Le f v t ∧ (s,t) ∈ R) →
      (∀ r, Le f r u → Le f r v → ∃ w, Le f r w ∧ (w,w) ∈ R) →
      ∃ p ∈ R, (p.1.1 < a ∧ p.2.1 < a) ∧ Le f p.1 u ∧ Le f p.2 v := by
  obtain ⟨b,hb,hb'⟩ := hf.reflect_one {w | (w,w) ∈ R} a₀
  obtain ⟨a,ha,ha'⟩ := hf.reflect R b
  refine ⟨a,hb.trans ha,fun u v hu hv h₁ h₂ ↦ ?_⟩
  by_cases he : Agree a (f u.1 u.2) (f v.1 v.2)
  · obtain ⟨m,hm⟩ := hf.mono (inTree_row _ _) hu
    have hx : Le f (a,m) u := ⟨hu,hm⟩
    have hy : Le f (a,m) v := ⟨hv,he.symm.trans hm⟩
    obtain ⟨w,hw,hr⟩ := h₂ _ hx hy
    obtain ⟨q,hq,hl,hq'⟩ := hb' (f w.1 w.2)
      (hf.mono (inTree_row _ _) (ha.le.trans hw.1)) w hr (Le.refl w).2
    have hq'' := hq'.le hw.2 (hl.trans ha).le
    exact ⟨(q,q),hq,⟨hl.trans ha,hl.trans ha⟩,hq''.trans hx,hq''.trans hy⟩
  obtain ⟨s,t,hs,ht,hr⟩ := h₁
  have hst : ¬ Agree a (f s.1 s.2) (f t.1 t.2) :=
    fun h ↦ he ((hs.2.mono hu).symm.trans (h.trans (ht.2.mono hv)))
  obtain ⟨p,hp,hl,hx,hy⟩ := ha' _ _ (hf.mono (inTree_row _ _) (hu.trans hs.1))
    (hf.mono (inTree_row _ _) (hv.trans ht.1)) hst (s,t) hr (Le.refl s).2 (Le.refl t).2
  exact ⟨p,hp,hl,hx.le hs.2 (hl.1.le.trans hu),hy.le ht.2 (hl.2.le.trans hv)⟩

end TopologyByExample.ProjectiveParity
