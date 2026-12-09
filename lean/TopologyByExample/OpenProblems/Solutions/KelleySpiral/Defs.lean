/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.WijsmanBaire.VietorisMetric
public import Mathlib.Analysis.Normed.Group.AddCircle

/-!
# The doubled Charatonik spiral continuum: definitions

This file fixes the continuum used to answer the questions whether `X × [0, 1]` has the property
of Kelley, or is semi-Kelley, for every continuum `X` with the property of Kelley. The example is
that of E. Castañeda-Alvarado and I. Vidal-Escobar, *Property of being semi-Kelley for the
cartesian products and hyperspaces*, Comment. Math. Univ. Carolin. 58 (2017) 359–369, Example 2.1,
which doubles the continuum of J. J. Charatonik and W. J. Charatonik, *Property of Kelley for the
Cartesian products and hyperspaces*, Proc. Amer. Math. Soc. 136 (2008) 341–346, Theorem 1.

We work in the cylinder `E = 𝕋 × ℝ`, `𝕋 = ℝ/ℤ` (angles measured in turns), with points `(θ, s)`.
The first copy `Y` consists of
* the circle `R = {s = 0}` and the circles `R_n = {s = 1/n}`, `n ≥ 1`;
* the outer spiral `{(φ, 1/φ) : φ ≥ 1}` and the inner spiral `{(φ, -1/φ) : φ ≥ 1}`.
The outer spiral meets `R_n` in `q_n = (0, 1/n)`. The second copy is the mirror image of `Y` under
the isometric involution `τ (θ, s) = (θ, 4 - s)`, and the segment `Λ = {0} × [1, 3]` joins `q_1` to
`τ q_1`. The space `X` is `Y ∪ Λ ∪ τ Y`. Up to the map `(θ, s) ↦ (1 + s/2π) e^{2πiθ}` on the first
copy, this is the construction of the cited Example 2.1, with the joining arc taken straight.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Topology Metric
open TopologyByExample.OpenProblems.Solutions.WijsmanBaire

namespace TopologyByExample.OpenProblems.Solutions.KelleySpiral

/-- The ambient cylinder `ℝ/ℤ × ℝ`. -/
abbrev E : Type := UnitAddCircle × ℝ

/-- Membership in the first copy `Y` (circles `s = 0`, `s = 1/n`, and the two spirals). -/
def InY (p : E) : Prop :=
  p.2 = 0 ∨
    (0 < p.2 ∧ p.2 ≤ 1 ∧ (p.1 = ((1 / p.2 : ℝ) : UnitAddCircle) ∨ ∃ n : ℕ, 1 / p.2 = n)) ∨
    (-1 ≤ p.2 ∧ p.2 < 0 ∧ p.1 = ((-1 / p.2 : ℝ) : UnitAddCircle))

/-- The isometric involution `τ (θ, s) = (θ, 4 - s)` of the cylinder. -/
def tau (p : E) : E := (p.1, 4 - p.2)

/-- Membership in the joining segment `Λ = {0} × [1, 3]`. -/
def InLam (p : E) : Prop := p.1 = 0 ∧ 1 ≤ p.2 ∧ p.2 ≤ 3

/-- The doubled spiral continuum as a subset of the cylinder. -/
def XSet : Set E := {p | InY p ∨ InLam p ∨ InY (tau p)}

/-- The doubled spiral continuum. -/
abbrev X : Type := XSet

/-- The radial coordinate `s` of a point of `X`. -/
def sc (p : X) : ℝ := p.val.2

/-- The angular coordinate `θ` of a point of `X`. -/
def ang (p : X) : UnitAddCircle := p.val.1

/-- The outer spiral, parametrized: `φ ↦ (φ, 1/φ)`. -/
def outer (φ : ℝ) : E := ((φ : UnitAddCircle), 1 / φ)

/-- The inner spiral, parametrized: `φ ↦ (φ, -1/φ)`. -/
def inner (φ : ℝ) : E := ((φ : UnitAddCircle), -1 / φ)

/-- The circle at height `c`, parametrized: `φ ↦ (φ, c)`. -/
def circ (c φ : ℝ) : E := ((φ : UnitAddCircle), c)

/-- The metric form of Kelley's condition at a point `x` of a subcontinuum `K`: points `y` near
`x` lie in closed connected sets `ε`-close to `K`. -/
def MetricKelleyAt {α : Type*} [PseudoMetricSpace α] (x : α) (K : Set α) : Prop :=
  ∀ ε > 0, ∃ δ > 0, ∀ y : α, dist x y < δ →
    ∃ L : Set α, IsClosed L ∧ IsConnected L ∧ y ∈ L ∧ CloseTo ε L K

end TopologyByExample.OpenProblems.Solutions.KelleySpiral
