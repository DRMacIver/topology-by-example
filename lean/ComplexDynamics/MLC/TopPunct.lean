/-
Copyright (c) 2026 Kaarel Kurik, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Kaarel Kurik, David R. MacIver
-/
module

public import MLC.PunctD
public import MLC.TopCov

@[expose] public section

/-! # The top theorem with the generators for coverings of a punctured plane proved

Original formalization by Claude (Anthropic's AI model) for Kaarel Kurik.
Adapted by Codex (OpenAI's AI model) under the direction of David R. MacIver.
See the ComplexDynamics port notes for sources and changes.
-/

open Set Filter Topology Metric Complex

namespace MLC
open MLC.Annul MLC.Primitive MLC.SatFam MLC.Prim

/-- `SurfaceC` without the bound for the generators of coverings of a punctured plane, which is proved (`Punct.punctFact`). ALL FIELDS ARE PROVED (`SurfaceE.full`). -/
structure SurfaceD : Prop where
  /-- Carathéodory: the Riemann map of the complement of a full locally connected continuum extends to the circle -/
  cara : KahnTreeB.CaraExt
  /-- Gauss-Bonnet: the area of the convex core -/
  core : CanonProof.CoreArea
  /-- [Kahn-Lyubich 2009, Annals, Lemma 2.6], the number of disjoint arcs -/
  count : CanonProof.ArcCount
  /-- [Kahn-Lyubich 2009, Annals, Lemma 2.6] for a surface of finite type: at most `-3 χ` disjoint non-parallel arcs -/
  bound : ArcCnt.ArcBound
  /-- removing `q` points from a surface raises the number of generators of its first homology group by at most `q` (PROVED: `ArcCnt.punctRank`) -/
  rank : ArcCnt.PunctRank
  /-- the uniformization theorem for simply connected Riemann surfaces -/
  unif : RectF.PlaneUniformization

lemma SurfaceD.full (G : SurfaceD) : SurfaceC :=
  ⟨G.cara, G.core, G.count, G.bound, G.rank, G.unif, Punct.punctFact⟩

end MLC
