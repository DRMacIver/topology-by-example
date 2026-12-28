/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.ResetShift.Contraction
import TopologyByExample.OpenProblems.Resolved.FrontierMinedPolish

/-!
# A contractible metric continuum with a fixed-point-free homeomorphism

For a compact metrizable contractible space with a fixed-point-free map f, follow f
at sites with control zero, and otherwise follow f by the indicated stage of a
contraction. No two successive controls can be nonzero. The two-sided shift is a
fixed-point-free homeomorphism, and deforming the controls to alternate between
zero and one contracts the entire space.

Use Kinoshita's compactum, formalised by Lucas Wiman for TBE-OP-5386, as the state
space to answer Bing's Question 12 (TBE-OP-0330). J. M. Łysko gave the first negative
answer in 1972, with a continuum of dimension 3. The construction here is different,
and no bound on dimension is imposed.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.OpenProblems.Resolved.ResetShift

open TopologicalSpace
open scoped unitInterval

/-- Turn a fixed-point-free self-map of a compact contractible metrizable space into a
fixed-point-free homeomorphism of a contractible metric continuum. -/
theorem counterexample {X : Type} [TopologicalSpace X] [MetrizableSpace X] [CompactSpace X]
    [ContractibleSpace X] (hn : ¬ FixedPointProperty X) :
    ¬ ContinuaAndDimension.ContractibleContinuumHomeoFPP := by
  obtain ⟨f, hf, hne⟩ : ∃ f : X → X, Continuous f ∧ ∀ x, f x ≠ x := by
    by_contra! h
    exact hn ⟨h⟩
  obtain ⟨p, ⟨H⟩⟩ := id_nullhomotopic X
  let T : I × X → X := fun z ↦ H (z.1, f z.2)
  have hT : Continuous T := H.continuous.comp (continuous_fst.prodMk (hf.comp continuous_snd))
  have hp (x : X) : T (1, x) = p := H.apply_one _
  have h0 (x : X) : T (0, x) ≠ x := by
    change H (0, f x) ≠ x
    rw [H.apply_zero]
    exact hne x
  have : CompactSpace (system T) :=
    isCompact_iff_compactSpace.mp (closed_system T hT).isCompact
  have : ContractibleSpace (system T) := contract hT hp
  let u := last T p hp
  have : Nontrivial (system T) := ⟨_, _, shift_ne T h0 u⟩
  have hm : IsMetricContinuum (system T) :=
    ⟨⟨inferInstance, inferInstance, inferInstance, inferInstance⟩, inferInstance⟩
  obtain ⟨q, ⟨G⟩⟩ := id_nullhomotopic (system T)
  intro h
  obtain ⟨x, hx⟩ := h _ hm ⟨q, fun z ↦ G z.swap, G.continuous.comp continuous_swap,
    G.apply_zero, G.apply_one⟩ (shift T)
  exact shift_ne T h0 x hx

/-- A negative answer to Bing's question about homeomorphisms of contractible continua. -/
theorem op0330 : ¬ ContinuaAndDimension.ContractibleContinuumHomeoFPP := by
  obtain ⟨_, _, _, h⟩ := Solutions.TbeOp5386.exists_subspace
  exact counterexample h

end TopologyByExample.OpenProblems.Resolved.ResetShift
