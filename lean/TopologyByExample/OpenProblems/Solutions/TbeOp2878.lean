/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp2878.Recursion
public import TopologyByExample.OpenProblems.TopologicalGroups

/-!
# Countable groups without involutions are resolvable

The question, attributed to I. V. Protasov and recorded in A. Arhangel'skii and M. Tkachenko,
*Topological Groups and Related Structures* (2008), Chapter 4 (not read), asks whether every
nondiscrete countable Hausdorff topological group with no elements of order `2` is resolvable. The
answer is yes. This is a published theorem: Y. Zelenyuk, *Regular homeomorphisms of finite order on
countable spaces*, Canad. J. Math. 61 (2009), 708–720, Corollary 3.4 (every countable nondiscrete
topological group with no open Boolean subgroup is `ω`-resolvable, derived there from Theorem 3.1
and Proposition 3.2), first proved in Y. Zelenyuk, Topology Appl. 126 (2002), 327–339 (not read).

The proof formalized here is not Zelenyuk's, which goes through a structure theorem. It is a
direct two-colouring argument using the reflections `y ↦ x y⁻¹ x`: such a group has no isolated
points, and each open set `P ∋ x` splits at `x` along the reflection through `x`
(`exists_isSplit`), so the general construction `isResolvableSpace_of_split` applies. The argument
was proposed by an AI model (OpenAI's Codex, GPT-6.2 Astra) asked for help on this problem, and
checked by the agents and by Lean. Not claimed as new. Not checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2878

open TopologyByExample.OpenProblems TopologyByExample.OpenProblems.TopologicalGroups
  TopologyByExample.ResolvableSplit

/-- Every nondiscrete countable Hausdorff topological group with no elements of order `2` is
resolvable. -/
theorem proved : ProtasovNoInvolutionCountableGroupResolvable := by
  intro G _ _ hG _ _ hnd hinv
  have hiso : ∀ y : G, ∀ W, IsOpen W → y ∈ W → ∃ z ∈ W, z ≠ y := by
    intro y W hW hyW
    by_contra! h
    have hW1 : W = {y} := Set.eq_singleton_iff_unique_mem.2 ⟨hyW, h⟩
    refine hnd (discreteTopology_of_isOpen_singleton_one ?_)
    have : ((y * ·) ⁻¹' W : Set G) = {1} := by
      ext z
      simp [hW1]
    rw [← this]
    exact hW.preimage (by fun_prop)
  exact isResolvableSpace_of_split hiso fun P hP x hx =>
    ⟨reflection x, exists_isSplit hinv hP hx⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp2878
