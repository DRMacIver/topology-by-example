/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module


public import TopologyByExample.OpenProblems.Solutions.TbeOp1979.Cover

/-!
# Row, column and level limits in the twisted grid

The proof was written by an AI model (OpenAI's Codex, GPT-6.2 Astra) and checked by Claude
agents and by Lean.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1979

open Set Filter Topology TopologicalSpace Function

noncomputable section

open scoped OnePoint

/-- The node showing sheet s from its row and sheet t from its column. -/
@[expose] def grid (r : ℕ) (c : Col) (s t : Sheet) (n : ℕ) : Total :=
  ⟨.node r c (n, s⁻¹ * t), s⟩

/-- Escape in the column and level coordinates leaves the specified row label. -/
theorem row_limit (r : ℕ) (s t : Sheet) :
    Tendsto (fun a : Col × ℕ ↦ grid r a.1 s t a.2) (cofinite ×ˢ atTop)
      (𝓝 ⟨.row r, s⟩) := by
  let l : Filter (Col × ℕ) := cofinite ×ˢ atTop
  have hc : Tendsto (fun a : Col × ℕ ↦ (a.1 : OnePoint Col)) l (𝓝 ∞) :=
    coe_infty.comp tendsto_fst
  have hn := (level_infty (s⁻¹ * t)).comp (show Tendsto Prod.snd l atTop from tendsto_snd)
  have hl := ((continuous_tag t).tendsto ∞).comp hc
  apply model_embedding.tendsto_nhds_iff.mpr
  simpa [grid, model, base, twisting, tag, Function.comp_def] using
    (tendsto_const_nhds (x := (r : OnePoint ℕ))).prodMk_nhds (hc.prodMk_nhds hn)
      |>.prodMk_nhds ((tendsto_const_nhds (x := ((r, s) : OnePoint (ℕ × Sheet)))).prodMk_nhds hl)

/-- Escape in the row and level coordinates leaves the specified column label. -/
theorem col_limit (c : Col) (s t : Sheet) :
    Tendsto (fun a : ℕ × ℕ ↦ grid a.1 c s t a.2) (cofinite ×ˢ atTop)
      (𝓝 ⟨.col c, t⟩) := by
  let l : Filter (ℕ × ℕ) := cofinite ×ˢ atTop
  have hr : Tendsto (fun a : ℕ × ℕ ↦ (a.1 : OnePoint ℕ)) l (𝓝 ∞) :=
    coe_infty.comp tendsto_fst
  have hn := (level_infty (s⁻¹ * t)).comp (show Tendsto Prod.snd l atTop from tendsto_snd)
  have hl := ((continuous_tag s).tendsto ∞).comp hr
  apply model_embedding.tendsto_nhds_iff.mpr
  simpa [grid, model, base, twisting, tag, Function.comp_def] using
    hr.prodMk_nhds ((tendsto_const_nhds (x := (c : OnePoint Col))).prodMk_nhds hn)
      |>.prodMk_nhds (hl.prodMk_nhds (tendsto_const_nhds (x := ((c, t) : OnePoint (Col × Sheet)))))

/-- The four possible pairs of sheet labels tend to the same point downstairs. -/
theorem grid_limit (r : ℕ) (c : Col) (s t : Sheet) :
    Tendsto (fun n ↦ base (grid r c s t n).place) atTop
      (𝓝 (r, c, (∞ : OnePoint Level)) : Filter Box) :=
  tendsto_const_nhds.prodMk_nhds (tendsto_const_nhds.prodMk_nhds (level_infty (s⁻¹ * t)))

end

end TopologyByExample.OpenProblems.Solutions.TbeOp1979

