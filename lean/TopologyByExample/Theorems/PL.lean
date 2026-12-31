/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PL.Geometric.Charts
public import TopologyByExample.Theorems.PL.Geometric.Triangulation
public import TopologyByExample.Theorems.PL.LocallyFinite.Recognition
public import TopologyByExample.Theorems.PL.Surface.VertexGraph
public import TopologyByExample.Theorems.PL.Triangulation.Charted
public import TopologyByExample.Theorems.PL.Triangulation.Odd
public import TopologyByExample.Theorems.PL.Triangulation.Small

/-!
# Triangulations, links and isotopies

* `PL.Triangulation` uses the weak topology and allows any number of vertices.
* `PL.Geometric.homeomorph` identifies finite geometric complexes with abstract realizations.
* `PL.three_iff_spherical_restrictions` recognises three-manifolds by their vertex links.
* `PL.Triangulation.motion_of_three` moves every point at every positive time.
* `PL.FinitelyTriangulable.isotopy_iff_eulerCharacteristicZero` gives the criterion for
  connected, finitely triangulated manifolds in every dimension.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/
