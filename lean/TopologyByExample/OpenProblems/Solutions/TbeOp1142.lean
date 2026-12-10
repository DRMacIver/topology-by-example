/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2
public import TopologyByExample.OpenProblems.Solutions.TbeOp1142.Isometries
public import TopologyByExample.OpenProblems.Solutions.TbeOp1142.Operators
public import TopologyByExample.OpenProblems.Solutions.TbeOp1142.Sequences

/-!
# A second-countable group without a second-countable zero-dimensional refinement

Problem TBE-OP-1142 (A. V. Arhangel'skii and M. Tkachenko, *Topological Groups and Related
Structures*, 2008, Open Problem 7.6.1) asks whether every second-countable Hausdorff topological
group admits a finer second-countable zero-dimensional Hausdorff group topology. It does not.
Let `G` be the isometry group of `L¹(ℝ²)` with the topology of pointwise convergence, a
second-countable Hausdorff topological group. For real `t` let `r t` be the isometry induced by
reflecting the half-plane `{x < t}` in the horizontal axis. Measure-preserving changes of the
horizontal coordinate conjugate any strictly increasing convergent sequence of cutoffs, with its
limit, to any other, and translations conjugate `r t` to `r (t + s)`. In any second-countable
group topology on `G` some point is a left limit of the curve `r`; conjugation makes `r` left
continuous everywhere, a Baire argument gives a point of continuity, and translation makes `r`
continuous. Its range is then connected and contains two distinct points, so the topology is not
zero-dimensional. The same answer also follows from the theorem of C. Rosendal and S. Solecki,
as recorded in M. Megrelishvili's chapter of *Open Problems in Topology II* (2007), that every
homomorphism from the group of orientation-preserving homeomorphisms of `[0, 1]` into a separable
group is continuous: a finer separable group topology on that path-connected Polish group must
coincide with its own topology. The argument formalized here is different. Not claimed as new.

The proof was written by an AI model (OpenAI's Codex, GPT-6.2 Astra) and checked by Claude
agents and by Lean.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Filter Set Topology
open scoped ENNReal

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1142

private theorem continuous_curve (t : TopologicalSpace (L ≃ᵢ L)) [IsTopologicalGroup (L ≃ᵢ L)]
    [SecondCountableTopology (L ≃ᵢ L)] : Continuous curve := by
  have hc (g : L ≃ᵢ L) : Continuous fun z : L ≃ᵢ L ↦ g⁻¹ * z * g :=
    (continuous_const.mul continuous_id).mul continuous_const
  have hl (b : ℝ) : Tendsto curve (𝓝[<] b) (𝓝 (curve b)) := by
    apply tendsto_left_of_transport
    intro a b u v hu ha hv hb h
    obtain ⟨g, he, hn⟩ := curve_transport hu ha hv hb
    simpa only [Function.comp_def, he, hn] using (hc g).continuousAt.tendsto.comp h
  obtain ⟨a, ha⟩ := exists_continuousAt_of_left curve hl
  rw [continuous_iff_continuousAt]
  intro b
  let d := b - a
  obtain ⟨g, hg⟩ := curve_translate d
  have hab : b - d = a := by dsimp [d]; ring
  have hshift : Tendsto (fun y : ℝ ↦ y - d) (𝓝 b) (𝓝 a) := by
    rw [← hab]
    exact (continuous_id.sub continuous_const).tendsto b
  have h := (hc g).continuousAt.tendsto.comp (ha.tendsto.comp hshift)
  have he (y : ℝ) : g⁻¹ * curve (y - d) * g = curve y := by
    simpa using (hg (y - d)).symm
  rw [← hab] at h
  simpa only [ContinuousAt, Function.comp_def, he] using h

/-- The full isometry group of the integrable functions on the plane is a counterexample to
the proposed refinement. -/
theorem disproved :
    ¬ ArhangelskiiTkachenkoGroups2.SecondCountableGroupFinerZeroDimGroupTopology := by
  intro h
  have : Fact ((1 : ℝ≥0∞) ≠ ∞) := ⟨ENNReal.one_ne_top⟩
  obtain ⟨t, ht, hsep, hcount⟩ := exists_isometry_group_topology L
  obtain ⟨t', _, hg, hHaus, hsc, hzero⟩ := @h (L ≃ᵢ L) _ t ht hsep hcount
  let _ := t'
  exact curve_zero_ne_one ((isPreconnected_range (continuous_curve t')).subsingleton
    (mem_range_self 0) (mem_range_self 1))

end TopologyByExample.OpenProblems.Solutions.TbeOp1142
