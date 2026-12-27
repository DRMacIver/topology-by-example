/-
Copyright (c) 2026 Kaarel Kurik, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Kaarel Kurik, David R. MacIver
-/
module

public import MLC.AlignModel
public import MLC.NcN

@[expose] public section

/-! # The marking of the polynomial itself

`notes-review/AL-blueprint-B.md`, section 4 (`Mrk`), the level `j = 0`. **`mrk_poly`**: the disk `{G < 1}` with the flowers of a nest as holes is marked by a map `Θ` that is the identity for `G ≤ 1/2`. `mrk_polys`: the same for all disks `{G < 2^{-t}}`, compatible with `f`; **`tm_poly`**: so the hypotheses `Tm` hold for every time `t`.

`Θ` moves the points along the rays, from the potential `t` to `φ t = max t (t / (2 (1 - t)))`. Its inverse is of the same kind (`ψ s = min s (2 s / (1 + 2 s))`), so continuity is one lemma, `rad_cont`.

Original formalization by Claude (Anthropic's AI model) for Kaarel Kurik.
Adapted by Codex (OpenAI's AI model) under the direction of David R. MacIver.
See the ComplexDynamics port notes for sources and changes.
-/

open Set Filter Topology Complex Metric Function
open scoped Real

namespace MLC.Nc
open MLC.StarRot MLC.Prim MLC.FinOrb MLC.Delay

noncomputable section
variable {p q : ℕ} [NeZero p] [NeZero q] {c : ℂ} {r : ℝ → ℝ → ℂ} {K : Pt p q → Set ℂ} {a : ZMod p → ℂ} {θ : Pt p q → ℝ} {Z F : Set ℂ} {f' : ℂ → ℂ} {g : ℂ → ℝ}

/-! ## 1. Motion along the rays -/

open Classical in
/-- the points with `σ < g` move along their rays, from the potential `t` to `h t` -/
def rad (r : ℝ → ℝ → ℂ) (g : ℂ → ℝ) (σ : ℝ) (h : ℝ → ℝ) (z : ℂ) : ℂ := if H : σ < g z ∧ ∃ x, z = r x (g z) then r H.2.choose (h (g z)) else z

/-! ## 2. The two maps of the potential -/

/-! ## 3. The flowers -/

/-! ## 4. The marking -/

/-- the flowers of a nest as a family of closed sets -/
abbrev Flws (K : Pt p q → Set ℂ) (j : ZMod p) : Set ℂ := ⋃ i ∈ {i : Pt p q | fl i = j}, K i

/-! ## 5. Words -/

end
end MLC.Nc
