/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PlanarLipschitz.Derivative
public import TopologyByExample.Theorems.PlanarLipschitz.Graphs
public import TopologyByExample.Theorems.PlanarLipschitz.InvariantCore
public import TopologyByExample.Theorems.PlanarLipschitz.InvariantDivergence
public import TopologyByExample.Theorems.PlanarLipschitz.InvariantLogarithmic
public import TopologyByExample.Theorems.PlanarLipschitz.LogError
public import TopologyByExample.Theorems.PlanarLipschitz.MetricPlane
public import TopologyByExample.Theorems.PlanarLipschitz.OrbitCriterion
public import TopologyByExample.Theorems.PlanarLipschitz.Sections
public import TopologyByExample.Theorems.PlanarLipschitz.SigmaLength
public import TopologyByExample.Theorems.PlanarLipschitz.Singular
public import TopologyByExample.Theorems.PlanarLipschitz.PowerError
public import TopologyByExample.Theorems.PlanarLipschitz.Sparse
public import TopologyByExample.Theorems.PlanarLipschitz.Unbounded
public import TopologyByExample.Theorems.PlanarLipschitz.Witnesses

/-!
# Fixed point criteria on nonseparating plane continua

A fixed-point-free continuous map forces detours near the images of
overlapping small neighbourhoods. The orbit criteria use successive
detours. The area and length estimates count contributions from
different scales on one collar or one enclosing frontier. Their
constants are uniform over all invariant subcontinua, including ones
that separate the plane. Counting contributions between distances δ and
3δ gives a summability obstruction for excess expansion and an integral
criterion for fixed points.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/
