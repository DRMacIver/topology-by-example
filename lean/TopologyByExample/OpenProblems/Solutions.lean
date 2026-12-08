/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

/-!
# Solutions to catalogued open problems

Anchor module for the Lean resolutions of problems from the open-problems catalogue
(`TopologyByExample.OpenProblems`).

Individual solution modules live under `TopologyByExample/OpenProblems/Solutions/` (for example,
`TbeOp4824.lean` and any helper directories) and are discovered and built automatically via the
`TopologyByExample.OpenProblems.Solutions.+` glob in `lean/lakefile.toml`. Contributors do **not**
need to add imports to this file or to `lean/TopologyByExample.lean`; keeping this file free of a
hand-maintained import list prevents merge conflicts between concurrent solution pull requests.
Each verified resolution is paired with a per-problem YAML record in
`data/open-problems/solutions/<PROBLEM-ID>.yaml`.

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/
