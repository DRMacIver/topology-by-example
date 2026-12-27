/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.IdealPointStudy
public import TopologyByExample.Spaces.IdealPointDiagonal
public import TopologyByExample.Spaces.IdealPointScales
public import TopologyByExample.Spaces.IdealPointNonanalytic
public import TopologyByExample.Spaces.IdealPointNetwork

/-!
# Coverings and convergence for copies of the ranked ideal

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.IdealPoint

namespace System.Relabel

variable {D : Type} {I : System D}

theorem ranked_no_alpha (h : I.Relabel Ranked.family) : ¬Alpha.Space .four I.Domain :=
  fun ha ↦ Ranked.not_alpha ((Alpha.space_iff h.homeo.some).mp ha)

theorem ranked_no_window (h : I.Relabel Ranked.family) :
    ¬CoverGames.CountableSubcover .compact I.Domain :=
  fun hk ↦ Ranked.Tree.not_k_lindelof ((CoverGames.countableSubcover_iff h.homeo.some).mp hk)

theorem ranked_no_analytic (h : I.Relabel Ranked.family) : ¬CompactlyAnalytic I.Domain :=
  fun hk ↦ Ranked.Tree.not_analytic ((CompactlyAnalytic.invariant h.homeo.some).mp hk)

theorem ranked_network (h : I.Relabel Ranked.family) : PytkeevSpace I.Domain :=
  Ranked.pytkeev.of_embedding h.homeo.some.isEmbedding

end System.Relabel

end TopologyByExample.IdealPoint
