/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.Spaces.UltrafilterCantorCube
public import Mathlib.Order.Filter.Ultrafilter.Basic
public import TopologyByExample.OpenProblems.FrontierMined.Homeomorphisms
public import TopologyByExample.Theorems.HomeomorphismGroupCore

/-!
# TBE-OP-5061: a compact-open, SLH, Hausdorff space that is not countable dense homogeneous

We prove
`FrontierMined.HomeomorphismGroupsRowMUA4x048CompactOpenHomeoGroupAndStronglyLocallyHomoH1F7774`.
The witness is the generalized Cantor cube `X := I → Bool`, where `I := {A : Set ℕ // A ∈ 𝒰}` for
a fixed non-principal ultrafilter `𝒰 := Ultrafilter.of Filter.cofinite` on `ℕ`:

* `X` is compact and Hausdorff (`T2Space`, hence `T0Space`), so `Homeo(X)` is a compact-open
  topological group by Arens's theorem (`HomeoGroups.compact_t2_compactOpenHomeoGroup`).
* `X` is strongly locally homogeneous: every basic clopen cylinder `U = {y | ∀ i ∈ F, y i = x i}`
  admits the clopen-supported involution `z ↦ (if z ∈ U then z ⊕ a ⊕ b else z)` sending `a ↦ b`.
* `X` is not countable dense homogeneous:
  - By Fichtenholz–Kantorovich on `E = Finset ℕ × Finset (Finset ℕ)`, `X` has an explicit
    countable dense sequence `e : E → X`.
  - Modifying `e` via `d (k, n) A := if n ∈ A.val then e k A else false` produces a countable
    dense subset `D₁ := insert (const true) (range d)` in which no nontrivial sequence converges
    to `const true` (using the ultrafilter property of `𝒰`).
  - On the other hand, adding finite XORs of the coordinate indicators `cs m A := decide (A = A_m)`
    (for `A_m = {m}ᶜ ∈ 𝒰`) to `range e` produces a countable dense subset `D₂` in which every point
    is the limit of a nontrivial sequence in `D₂`.
  - Hence no autohomeomorphism can map `D₁` onto `D₂`.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5061

open Set Filter Topology TopologicalSpace Function
open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.FrontierMined

/-- TBE-OP-5061 holds: `UltrafilterCantorCube.Cube` is a compact Hausdorff (hence compact-open),
strongly locally homogeneous space that is not countable dense homogeneous. -/
theorem proved :
    HomeomorphismGroupsRowMUA4x048CompactOpenHomeoGroupAndStronglyLocallyHomoH1F7774 :=
  ⟨UltrafilterCantorCube.Cube, inferInstance,
    HomeoGroups.compact_t2_compactOpenHomeoGroup,
    UltrafilterCantorCube.not_cdh,
    UltrafilterCantorCube.slh,
    inferInstance,
    inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5061
