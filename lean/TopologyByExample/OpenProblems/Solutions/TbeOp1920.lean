/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1
public import TopologyByExample.Spaces.ConcentricCircles
public import TopologyByExample.Theorems.CompactHausdorffClasses
public import TopologyByExample.OpenProblems.Solutions.TbeOp1920.GeneratingSet

/-!
# A compact `G_δ` subset of a Hausdorff semitopological group that is not dyadic

Problem TBE-OP-1920 (A. V. Arhangel'skii and M. G. Tkachenko, *Topological Groups and Related
Structures*, 2008, Open Problem 4.1.6) asks whether every compact `G_δ` subset of a Hausdorff
semitopological group is dyadic. The answer is no.

Let `K` be the Alexandroff duplicate of the circle (`Spaces.ConcentricCircles`), a compact,
Hausdorff, first-countable space without the countable chain condition, hence not dyadic. Give
the free abelian group on `K` the finest topology making every map `x ↦ a + x` (for `a` in the
group) continuous. Translations are continuous, so this is a semitopological group; the
homomorphisms obtained by integrating continuous real functions on `K` are continuous and
separate points, so it is Hausdorff. The generators form a copy of `K`, which is compact, and
first countability of `K` makes it a `G_δ` subset (`generating_gdelta`).

Multiplication in this group is only separately continuous. For the question as printed the
answer is elementary.

The construction and proof were written by an AI model (OpenAI's Codex, GPT-6.2 Astra) and
checked by Claude agents and by Lean. No published source recording this answer was found. Not
claimed as new (it may well be known); not checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

public noncomputable section

open Set Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1920

/-- The generating copy of the Alexandroff duplicate refutes Problem 4.1.6. -/
theorem disproved :
    ¬ ArhangelskiiTkachenkoGroups1.At416CompactGDeltaSubsetHausdorffSemiDyadic := by
  intro h
  let G := Multiplicative (ConcentricCircles →₀ ℤ)
  let _ : TopologicalSpace G := shiftTopology ConcentricCircles
  let _ : T2Space G := t2_shiftTopology
  let φ : ConcentricCircles → G := atom
  have hc : Continuous φ := continuous_atom
  have he := (hc.isClosedEmbedding injective_atom).isEmbedding.toHomeomorph
  have hs : IsSemitopologicalGroup G := by
    refine ⟨fun a => continuous_shift_add a, fun a => ?_⟩
    simp_rw [mul_comm _ a]
    exact continuous_shift_add a
  have hd := h G (range φ) hs inferInstance (isCompact_range hc) generating_gdelta
  have : DyadicSpace ConcentricCircles := (Homeomorph.dyadicSpace_iff he).mpr hd
  exact ConcentricCircles.not_countableChainCondition CompactHausdorff.dyadic_ccc

end TopologyByExample.OpenProblems.Solutions.TbeOp1920
