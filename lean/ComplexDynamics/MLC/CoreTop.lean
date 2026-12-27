/-
Copyright (c) 2026 Kaarel Kurik, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Kaarel Kurik, David R. MacIver
-/
module

public import MLC.TopArcs
public import MLC.CoreAD

@[expose] public section

/-! # The top theorem without `CanonProof.CoreArea` (Gauss-Bonnet for the convex core of a disk with holes), which is proved (`CoreA.coreArea`)

Original formalization by Claude (Anthropic's AI model) for Kaarel Kurik.
Adapted by Codex (OpenAI's AI model) under the direction of David R. MacIver.
See the ComplexDynamics port notes for sources and changes.
-/

open Set Filter Topology Metric Complex

namespace MLC
open scoped Real
open MLC.Annul MLC.Primitive MLC.SatFam MLC.Prim

/-- `SurfaceF` without `CanonProof.CoreArea` (`CoreA.coreArea`). ALL FIELDS ARE PROVED (`SurfaceH.full`). -/
structure SurfaceG : Prop where
  /-- [Kahn-Lyubich 2009, Annals, Lemma 2.6] for a surface of finite type: at most `-3 χ` disjoint non-parallel arcs -/
  bound : ArcCnt.ArcBound
  /-- removing `q` points from a surface raises the number of generators of its first homology group by at most `q` (PROVED: `ArcCnt.punctRank`) -/
  rank : ArcCnt.PunctRank
  /-- the uniformization theorem for simply connected Riemann surfaces -/
  unif : RectF.PlaneUniformization

lemma SurfaceG.full (G : SurfaceG) (hS : Schoenflies) : SurfaceF :=
  ⟨CoreA.coreArea (extRiemann (Unif.riemannMapping (Unif.planeUnif SCov.covFact G.unif) hS)), G.bound, G.rank, G.unif⟩

end MLC
