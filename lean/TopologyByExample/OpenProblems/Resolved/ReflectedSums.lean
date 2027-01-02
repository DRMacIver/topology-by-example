/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.HomeomorphismObstructions
import TopologyByExample.Spaces.SharpGraphs.ReflectedPieces
import TopologyByExample.Theorems.HomeomorphismPieces.SumOrbits
import Mathlib.Topology.MetricSpace.Gluing

/-!
# The sum of uniquely homogeneous graphs with any number of reflections

We take the topological sum of the uniquely homogeneous graphs with `n` reflected coordinates over
the field with three elements, one for each natural number `n`. The pieces are connected and
pairwise not homeomorphic, and their homeomorphism groups have exponent six. So the homeomorphism
group of the sum has exponent six as well, and the orbits are the pieces.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Function Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.ReflectedSums

open ReflectedPieces SumPieces FrontierMined

/-- **TBE-OP-11545**: some metrizable space has infinitely many orbits, which are all open, and its
homeomorphism group is torsion. -/
theorem op11545 : HomeomorphismObstructionRowMUA11545 := by
  choose A mA hA using exists_piece
  have (n : ℕ) := (hA n).conn
  have hh (m n : ℕ) (h : Nonempty (A m ≃ₜ A n)) : m = n := (hA m).unique (hA n) h.some
  have hH (n : ℕ) := (hA n).hom
  let mX : MetricSpace (Σ n, A n) := Metric.Sigma.metricSpace
  refine ⟨Σ n, A n, inferInstance, inferInstance, ⟨fun f ↦ ⟨6, by norm_num, funext ?_⟩⟩,
    not_finitelyManyOrbits hh hH, openOrbits hh hH, inferInstance⟩
  rintro ⟨n, x⟩
  obtain ⟨r, hr⟩ := exists_restrict hh f
  have h1 (m : ℕ) : f^[m] ⟨n, x⟩ = ⟨n, (r n)^[m] x⟩ := by
    induction m with
    | zero => rfl
    | succ m ih => rw [iterate_succ_apply', iterate_succ_apply', ih, hr]
  rw [h1, (hA n).exponent]
  rfl

end TopologyByExample.OpenProblems.Resolved.ReflectedSums
