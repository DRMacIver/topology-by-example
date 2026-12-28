/-
Copyright (c) 2026 Kaarel Kurik, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Kaarel Kurik, David R. MacIver
-/
module

public import MLC.CoreTop

@[expose] public section

/-! # The top theorem without the uniformization theorem

All uses of `RectF.PlaneUniformization` were uses of plane domains, or of coverings of plane domains. For plane domains uniformization is proved (`Uz.exists_dcov`).

Original formalization by Claude (Anthropic's AI model) for Kaarel Kurik.
Adapted by Codex (OpenAI's AI model) under the direction of David R. MacIver.
See the ComplexDynamics port notes for sources and changes.
-/

namespace MLC
open scoped Real
open MLC.Annul MLC.Primitive MLC.SatFam MLC.Prim

/-- `SurfaceG` without the uniformization theorem. ALL FIELDS ARE PROVED (`SurfaceI.full`). -/
structure SurfaceH : Prop where
  /-- [Kahn-Lyubich 2009, Annals, Lemma 2.6] for a surface of finite type: at most `-3 χ` disjoint non-parallel arcs -/
  bound : ArcCnt.ArcBound
  /-- removing `q` points from a surface raises the number of generators of its first homology group by at most `q` (PROVED: `ArcCnt.punctRank`) -/
  rank : ArcCnt.PunctRank

lemma SurfaceH.full (G : SurfaceH) : SurfaceG := ⟨G.bound, G.rank, RectF.uniformization⟩

end MLC
