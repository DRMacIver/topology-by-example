/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
public import TopologyByExample.Spaces.VanDouwenSubspaces

/-!
# A Fréchet space with KC square that is not sober

Deleting one point of van Douwen's anti-Hausdorff Fréchet space makes
every compact subset Hausdorff while preserving hyperconnectedness.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions

open VanDouwen

/-- TBE-OP-10995, witnessed by puncturing the original van Douwen space. -/
theorem vanDouwen10995 : FrontierMined.Curated100Frontier10995 :=
  ⟨punctured, inferInstance, inferInstance, kcSquare_of_ne_univ punctured_ne_univ,
    not_sober_of_dense dense_punctured⟩

/-- TBE-OP-11000, since a Fréchet–Urysohn space is sequential. -/
theorem vanDouwen11000 : FrontierMined.Curated100Frontier11000 := by
  obtain ⟨X, t, h, k, n⟩ := vanDouwen10995
  exact ⟨X, t, k, inferInstance, n⟩

end TopologyByExample.OpenProblems.Solutions
