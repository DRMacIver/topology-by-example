/-
Copyright (c) 2026 Kaarel Kurik, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Kaarel Kurik, David R. MacIver
-/
module

public import MLC.AnnulD
public import MLC.CoverFacts
public import MLC.CoverH
public import MLC.RootMap

@[expose] public section

/-! # The top theorem with the uniformization of plane domains and the Riemann mapping theorem proved

Original formalization by Claude (Anthropic's AI model) for Kaarel Kurik.
Adapted by Codex (OpenAI's AI model) under the direction of David R. MacIver.
See the ComplexDynamics port notes for sources and changes.
-/

open Set Filter Topology Metric Complex

namespace MLC
open scoped Real
open MLC.Annul MLC.Primitive MLC.Prim

/-- `BaseS` without the uniformization of plane domains and the Riemann mapping theorem; they are proved from the uniformization theorem for simply connected surfaces, in `SurfaceC`, and the theorem of Schoenflies.
ALL FIELDS ARE PROVED (`BaseU.full`). -/
structure BaseT : Prop where
  /-- measurable Riemann mapping theorem -/
  mrmt : CoverFacts.SmoothMRMT
  /-- Carathéodory's theorem for Jordan domains -/
  cara : CoverFacts.Caratheodory
  /-- the attracting basins of quadratic polynomials are Jordan domains (Douady-Hubbard) -/
  hyp : CoverFacts.HypJordan
  schoenflies : Schoenflies
  /-- Gauss-Bonnet: the plane without `n ≥ 2` points has hyperbolic area `2π(n-1)`; the field `area` of `Cusp.Uniformization` -/
  area : ∀ E : Finset ℂ, (E : Set ℂ).Nontrivial → ∫⁻ z in (E : Set ℂ)ᶜ, ENNReal.ofReal (Cusp.lam (E : Set ℂ)ᶜ z ^ 2) = ENNReal.ofReal (2 * π * (E.card - 1))
  gaussBonnet : FinOrb.GaussBonnet
  /-- the Leau-Fatou flower theorem -/
  flower : RootMap.Flower
  /-- Douady-Hubbard's charts of hyperbolic components -/
  charts : Quad.Charts

end MLC
