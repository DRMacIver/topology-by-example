/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.DefinitionsExt
public import Mathlib.Analysis.Normed.Group.AddCircle
public import Mathlib.Topology.MetricSpace.Closeds
public import Mathlib.Topology.Sets.VietorisTopology
public import Mathlib.Topology.MetricSpace.HausdorffDistance

/-!
# A continuum whose hyperspace of subcontinua is not its continuous image: definitions

This file fixes the continuum `X` used to show that some metric continuum admits no continuous
surjection onto its hyperspace `C(X)` of subcontinua. The example is that of A. Illanes,
*A continuum whose hyperspace of subcontinua is not its continuous image*, Proc. Amer. Math. Soc.
135 (2007), no. 12, 4019–4022. The published version was not read; the construction and the
argument follow the author's preprint of the same title (dated 7 April 2005), and the numbering
of properties and claims below is that of the preprint.

The preprint takes a circle `S` and a sequence of "packman" continua `Y_n`, each the union of `S`
and a ray winding around `S` whose oscillations turn back at a point `z_n` of `S` (a copy of the
`sin (1/x)`-continuum with the two ends of its limit arc identified), with the rays pairwise
disjoint and converging to `S`; it allows any such sequence satisfying a path-lifting property.
We choose an explicit model. Angles are measured in turns, in `𝕋 = ℝ/ℤ`, and we work in
`E = 𝕋 × ℝ × ℝ` with the sup metric.

* `S` is the circle `{(θ, 0, 0)}`.
* The peaks are `z n = 1/(n+2)` (in turns), `n ∈ ℕ`; they converge to `0`.
* `tri` is the triangle wave of period `2` (the distance to the nearest even integer).
* The `n`-th ray is `P n s = (z n + tri s, h, h/(n+1))` for `s ≥ 0`, where
  `h = hgt n s = 1/((n+1)(1+s))`. As `s` runs through `[2k, 2k+1]` the angle runs once
  around `𝕋`, starting and ending at `z n`, and back again on `[2k+1, 2k+2]`; the height tends
  to `0`. The ratio of the third coordinate to the second is `1/(n+1)`, so the rays are pairwise
  disjoint.
* `X` is the union of `S` and the rays.

The explicit model is our choice; nothing here is claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Topology Metric

namespace TopologyByExample.OpenProblems.Solutions.IllanesContinuum

/-- The circle `ℝ/ℤ`, angles measured in turns. -/
abbrev Circ : Type := UnitAddCircle

/-- The ambient space `𝕋 × ℝ × ℝ` (with the sup metric). -/
abbrev E : Type := Circ × ℝ × ℝ

/-- The triangle wave of period `2`: the distance from `s` to the nearest even integer. -/
def tri (s : ℝ) : ℝ := 2 * ‖((s / 2 : ℝ) : Circ)‖

/-- The peaks `z n = 1/(n+2)` (in turns); they converge to `0`. -/
def z (n : ℕ) : Circ := ((1 / ((n : ℝ) + 2) : ℝ) : Circ)

/-- The height of the `n`-th ray at parameter `s`. -/
def hgt (n : ℕ) (s : ℝ) : ℝ := 1 / (((n : ℝ) + 1) * (1 + s))

/-- The `n`-th ray, parametrized by `s ≥ 0`. -/
def P (n : ℕ) (s : ℝ) : E :=
  (z n + ((tri s : ℝ) : Circ), hgt n s, hgt n s / ((n : ℝ) + 1))

/-- The circle `S`, embedded in `E`. -/
def σE (θ : Circ) : E := (θ, 0, 0)

/-- The continuum: the circle together with all the rays. -/
def XSet : Set E := range σE ∪ ⋃ n : ℕ, P n '' Ici 0

/-- The continuum, as a type (a metric space with the metric of `E`). -/
abbrev X : Type := XSet

/-- The point of the circle `S ⊆ X` at angle `θ`. -/
def σ (θ : Circ) : X := ⟨σE θ, mem_union_left _ ⟨θ, rfl⟩⟩

/-- The point of the `n`-th ray at parameter `max s 0`. -/
def PX (n : ℕ) (s : ℝ) : X :=
  ⟨P n (max s 0), mem_union_right _ (mem_iUnion.2 ⟨n, max s 0, le_max_right s 0, rfl⟩)⟩

/-- The angle of a point of `X`. -/
def θX (x : X) : Circ := x.val.1

/-- The circle `S` as a subset of `X`. -/
def SX : Set X := range σ

/-- The `n`-th ray `R_n` as a subset of `X`. -/
def RX (n : ℕ) : Set X := PX n '' Ici 0

/-- The arc of the circle `S ⊆ X` of angles `c + t`, `t ∈ [y₁, y₂]`. -/
def arcX (c : Circ) (y₁ y₂ : ℝ) : Set X := σ '' ((fun t : ℝ => c + (t : Circ)) '' Icc y₁ y₂)

/-- The condition of Property (f) of the preprint, on the circle: a set `A ⊆ 𝕋` does not
contain points on both sides of a point not in `A`, in the chart `y ↦ u + y`, `y ∈ (0, 1)`, of
`𝕋 ∖ {u}`. -/
def OneSide (A : Set Circ) (u : Circ) : Prop :=
  ∀ y₁ y y₂ : ℝ, 0 < y₁ → y₁ < y → y < y₂ → y₂ < 1 →
    u + (y₁ : Circ) ∈ A → u + (y₂ : Circ) ∈ A → u + (y : Circ) ∈ A

end TopologyByExample.OpenProblems.Solutions.IllanesContinuum
