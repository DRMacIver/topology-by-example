/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1

/-!
# Regularity and rectification

At a point of the diagonal, choose a rectangle in the image of a neighbourhood under
the rectifying homeomorphism. The closure of the first factor lies in the prescribed
neighbourhood, by continuity in the first variable at each point of the diagonal.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

public section

namespace TopologyByExample.OpenProblems.Resolved.RectifiableRegularity

open Set Topology ArhangelskiiTkachenkoGroups1

/-- A rectifiable space is regular. -/
theorem regular {X : Type} [TopologicalSpace X] (hr : IsRectifiableSpace X) : RegularSpace X := by
  obtain ⟨e, h, hfst, hdiag⟩ := hr
  apply RegularSpace.of_exists_mem_nhds_isClosed_subset
  intro x U hu
  have hn : h.symm ⁻¹' Prod.snd ⁻¹' U ∈ 𝓝 (x, e) := by
    have hx : h.symm (x, e) = (x, x) := h.symm_apply_eq.mpr (hdiag x).symm
    exact (continuous_snd.comp h.symm.continuous).continuousAt.preimage_mem_nhds
      (by simpa only [Function.comp_apply, hx] using hu)
  obtain ⟨V, hv, W, hw, hsub⟩ := mem_nhds_prod_iff.mp hn
  refine ⟨closure V, Filter.mem_of_superset hv subset_closure, isClosed_closure, ?_⟩
  intro y hy
  have hc : Continuous fun z ↦ (h (z, y)).2 :=
    (h.continuous.comp (continuous_id.prodMk continuous_const)).snd
  have hnear : {z | (h (z, y)).2 ∈ W} ∈ 𝓝 y :=
    hc.continuousAt.preimage_mem_nhds (by simpa only [hdiag] using hw)
  obtain ⟨z, hz, hzV⟩ := mem_closure_iff_nhds.mp hy _ hnear
  have hmem : h (z, y) ∈ V ×ˢ W := ⟨by rwa [hfst], hz⟩
  simpa only [mem_preimage, h.symm_apply_apply] using hsub hmem

/-- TBE-OP-1508 and TBE-OP-1131 ask the same question about rectifiable groups. -/
theorem rectifiable_iff :
    At576HausdorffParaRectifiableHomeoGroup ↔ At576RegularParaRectifiableHomeoGroup := by
  constructor
  · intro h G _ _ hp hr ht he
    exact h G hp inferInstance he
  · intro h G _ _ hp ht he
    exact h G hp (regular he) inferInstance he

end TopologyByExample.OpenProblems.Resolved.RectifiableRegularity
