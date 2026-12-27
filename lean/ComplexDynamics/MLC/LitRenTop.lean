/-
Copyright (c) 2026 Kaarel Kurik, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Kaarel Kurik, David R. MacIver
-/
module

public import MLC.LitRenH
public import MLC.CovFactA
public import MLC.UnifB
public import MLC.UnifC

public section

/-! # The top theorem with `Lit.LitRen` proved from literal citations

`LitRen` ("every simply renormalizable parameter lies in a small copy of `T`") had no source with a complete proof. Here it is replaced by statements of [Mil00b], [McM94], [DH85], [Lyu99] (`MLC/LitRenD.lean`); the proof is in notes-review/LitRen-proof.md and `MLC/LitRenA.lean`-`MLC/LitRenH.lean`.

Original formalization by Claude (Anthropic's AI model) for Kaarel Kurik.
Adapted by Codex (OpenAI's AI model) under the direction of David R. MacIver.
See the ComplexDynamics port notes for sources and changes.
-/

open Set Filter Topology Metric Complex

namespace MLC
open MLC.Annul MLC.Primitive MLC.SatFam MLC.Prim MLC.PrimCopy
open MLC.Lit

/-- `LitRen` from the literal citations `P`, `C`, `hS`, `K` and hypotheses that are in the top theorem already. The Riemann mapping theorem comes from the uniformization theorem and the theorem of Schoenflies, as in `BaseT.full`. -/
theorem litRen_of (hUn : RectF.PlaneUniformization) (hSch : Schoenflies) (hFl : RootMap.Flower) {T : TuningData} {Φ : ℂ → ℂ} {Y : ℂ → ℂ → ℂ} {R : ℂ → ℝ → ℝ → ℂ} (hR : Pseudo.Rays R) (hY : RecordWire.Boe Y)
    (hRY : ∀ c ∈ M, ∀ θ t : ℝ, 0 < t → R c θ t = Crossing.rayG (fun w => Y w c) θ t) (hRL : Centers.RaysLand) (N : Orbit.Mil00bL Φ R)
    (P : LitRen.Mil00bP Φ R) (C : LitRen.McM94P R) (hS : LitRen.StrExists) (K : LitRen.PortCopies T Φ R) : LitRen T :=
  LitRen.litRen ⟨Unif.riemannMapping (Unif.planeUnif SCov.covFact hUn) hSch, hR, hY, hRY, hRL, N, P, C⟩ hFl hS K

end MLC
