/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp3817.CompactDomain

/-!
# TBE-OP-3817: compact core-compact test spaces give a larger class of DCPOs

We prove `disproved : ¬ LawsonMisloveCompactCoreCompactSameLDomainClass`, which settles in the
negative the second question of Lawson and Mislove's Problem 532 in *Open Problems in Topology*
(p. 359) as formalized: a DCPO `P` with its Scott topology such that the pointwise-ordered space
`[X → P]` of continuous maps is a continuous DCPO for every compact core-compact space `X` need not
have this property for every core-compact `X`.

The witness is `P = ℕ` with the reversed order (`TbeOp3817.Level`), a DCPO without a least
element, in which every nonempty set has a greatest element. For compact core-compact `X`,
compactness bounds each continuous `f` numerically by some `m`, the constant `m` is way below `f`,
and core-compactness gives step functions way below `f` agreeing with `f` at any given point
(`TbeOp3817.compact_maps`). For the countable discrete space `ℕ`, which is core-compact but not
compact, the constant top map has no map way below it.

The example uses that `P` has no least element: the printed problem asks about arbitrary DCPOs
(the chapter's definition of DCPO does not require a least element), and the formal statement
does too. Only the implication is settled; neither class is characterized here, and for DCPOs
with a least element the question is not addressed.

The example and the proof were found and formalized by an AI model (OpenAI's Codex,
GPT-6.2 Astra) and checked by Claude agents and by Lean. No published source recording this
answer was found; the result is not claimed as new and may well be known.

This file was written by Codex (OpenAI's AI model, GPT-6.2 Astra) and checked and edited by
Claude (Anthropic's AI model), working under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Topology
open TopologyByExample.OpenProblems.Opit1GeneralContinuaAlgCp

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3817

private theorem discrete_core : IsCoreCompactSpace ℕ := by
  classical
  intro x U _ hx
  refine ⟨{x}, isOpen_discrete _, rfl, singleton_subset_iff.mpr hx, ?_⟩
  intro C _ hcov
  obtain ⟨W, hW, hxW⟩ := hcov hx
  exact ⟨{W}, by simpa using hW, by simpa using hxW⟩

private theorem discrete_not_continuous : ¬ IsContinuousDCPO (Maps ℕ) := by
  intro hc
  let f : Maps ℕ := ⟨fun _ => ⟨0⟩, continuous_const⟩
  obtain ⟨g, hg⟩ := (hc.2 f).1
  let d (k : ℕ) : Maps ℕ :=
    ⟨fun i => ⟨if i < k then 0 else (g.val i).val + 1⟩, continuous_of_discreteTopology⟩
  have hd : Monotone d := by
    intro i j hij x
    change (if x < j then 0 else _) ≤ (if x < i then 0 else _)
    split_ifs <;> omega
  have hub : IsLUB (range d) f := by
    refine ⟨?_, fun h hh x => ?_⟩
    · rintro _ ⟨i, rfl⟩ x
      exact Nat.zero_le _
    · have hl := hh (mem_range_self (x + 1)) x
      simpa [d, f] using hl
  obtain ⟨_, ⟨i, rfl⟩, h⟩ := hg (range d) (range_nonempty _) hd.directed_le.directedOn_range
    f hub le_rfl
  have hi := h i
  change (if i < i then 0 else (g.val i).val + 1) ≤ (g.val i).val at hi
  simp at hi

/-- The reverse natural number chain passes all compact core-compact tests, but fails the
countable discrete test in the compact-test implication from Lawson and Mislove's Problem 532. -/
theorem disproved : ¬ LawsonMisloveCompactCoreCompactSameLDomainClass := by
  intro h
  apply discrete_not_continuous
  exact h Level inferInstance level_dcpo level_scott
    (fun _ _ _ hc => compact_maps hc) ℕ discrete_core

end TopologyByExample.OpenProblems.Solutions.TbeOp3817
