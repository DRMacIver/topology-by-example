/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Solutions.SakaiReflection
public import TopologyByExample.OpenProblems.Solutions.CpReflection
public import TopologyByExample.OpenProblems.CpTheoryAndFunctionSpaces
public import TopologyByExample.OpenProblems.TkachukCpOpenProblems

/-!
# A realcompact non-Lindelöf space with Lindelöf function space

Masami Sakai constructed a variable-height subspace of the product of a second-countable
space and the first uncountable ordinal. Finite-tuple approximation by ordinal truncation
yields the Lindelöf property for its pointwise function space. Since the domain is
realcompact, its identity map also realizes its Hewitt realcompactification.

This file was written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0627

open Topology Set Function

/-- The pointwise function space of Sakai's domain is Lindelöf for any height function. -/
theorem lindelof_cp (φ : ℝ → OmegaOne) : LindelofSpace (CpSpace (SakaiOrdinal.X φ)) := by
  let : Nonempty (SakaiOrdinal.X φ) := ⟨⟨(0, φ 0), le_rfl⟩⟩
  apply CpReflection.lindelof
  intro F
  obtain ⟨r, hr, -, E, hE⟩ := SakaiOrdinal.exists_reflection φ F
  exact ⟨r, hr, E, hE⟩

/-- Negative answer to TBE-OP-0627. -/
theorem disproved : ¬ CpTheoryAndFunctionSpaces.CpLindelofRealcompactImpliesLindelof := by
  intro h
  obtain ⟨φ, hφ⟩ := SakaiOrdinal.exists_height
  have := SakaiOrdinal.realcompact φ
  exact SakaiOrdinal.not_lindelof φ hφ (h _ inferInstance this (lindelof_cp φ))

/-- The same realcompact domain disproves TBE-OP-0841, taking its identity embedding. -/
theorem disproved_hewitt :
    ¬ TkachukCpOpenProblems.CpLindelofImpliesHewittRealcompactificationLindelof := by
  intro h
  apply disproved
  intro X _ hX hR hL
  exact h X X id hX hL hX hR IsEmbedding.id (by simp) (fun f => ⟨f, fun _ => rfl⟩)

end TopologyByExample.OpenProblems.Solutions.TbeOp0627
