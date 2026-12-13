/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp2656.Profiles

/-!
# Uniquely homogeneous spaces with noncommuting homeomorphisms

The problems in Chapter 1 of *Recent Progress in General Topology III* are from
Arhangel'skii and van Mill, *Topological Homogeneity*. The construction uses paired
fractional linear maps of the complex plane, an orbit of zero, and a transfinite
diagonalization of continuous maps. All results are in
`TopologyByExample.OpenProblems.Solutions.TbeOp2656`.

* `uniquelyHomogeneous` answers Problem 17.18 (TBE-OP-2656) affirmatively.
* `notCoset` refutes the semitopological version of Problem 13.13 (TBE-OP-2204).
* `largeWeight` answers Problem 17.13(a) (TBE-OP-3806) affirmatively.

The same orbit and subgroups of powers also give `metrizableProfile` (TBE-OP-6178),
`nonmetrizableProfile` (TBE-OP-6177) and `nonseparableProfile` (TBE-OP-6181).
Continuity of the compact-open group
operations follows from three-point recovery of each fractional linear map.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/
