/-
Copyright (c) 2026 Kaarel Kurik, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Kaarel Kurik, David R. MacIver
-/
module

public import MLC.TopPunct
public import MLC.TopCount
public import MLC.CaraTop
public import MLC.ArcFromA
public import MLC.UnifB

@[expose] public section

/-! # The top theorem with one form of the count of disjoint arcs: `CanonProof.ArcCount` is derived from `ArcCnt.ArcBound` and `ArcCnt.PunctRank`

Original formalization by Claude (Anthropic's AI model) for Kaarel Kurik.
Adapted by Codex (OpenAI's AI model) under the direction of David R. MacIver.
See the ComplexDynamics port notes for sources and changes.
-/

open Set Filter Topology Metric Complex

namespace MLC
open scoped Real
open MLC.Annul MLC.Primitive MLC.SatFam MLC.Prim

/-- `SurfaceE` without `CanonProof.ArcCount` (`ArcFrom.arcCount`). ALL FIELDS ARE PROVED (`SurfaceG.full`). -/
structure SurfaceF : Prop where
  /-- Gauss-Bonnet: the area of the convex core -/
  core : CanonProof.CoreArea
  /-- [Kahn-Lyubich 2009, Annals, Lemma 2.6] for a surface of finite type: at most `-3 χ` disjoint non-parallel arcs -/
  bound : ArcCnt.ArcBound
  /-- removing `q` points from a surface raises the number of generators of its first homology group by at most `q` (PROVED: `ArcCnt.punctRank`) -/
  rank : ArcCnt.PunctRank
  /-- the uniformization theorem for simply connected Riemann surfaces -/
  unif : RectF.PlaneUniformization

lemma SurfaceF.full (G : SurfaceF) (hS : Schoenflies) : SurfaceE := ⟨G.core, ArcFrom.arcCount G.bound G.rank (PlaneRest.collapseFact (Unif.riemannMapping (Unif.planeUnif SCov.covFact G.unif) hS) (Cara.caratheodory hS)), G.bound, G.rank, G.unif⟩

end MLC
