/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp4123.Levels

/-!
# Pseudocompleteness passes to the Wijsman hyperspace

J. Cao, *Three open problems on the Wijsman topology* (Questions and Answers in General
Topology 35 (2017); arXiv:1609.03119), Question 3.11 (from Cao and Junnila), asks whether the
Wijsman hyperspace of a pseudocomplete metric space is pseudocomplete. The answer is yes. From
the `π`-bases of `X` one keeps the members that start a nested chain (`level`); the hyperspace
`π`-base at level `n` consists of finite-test neighbourhoods requiring a set to hit finitely many
such members (`Pattern`). In a nested chain of these, every part has a successor part whose
closure it contains (`force_closure`), so pseudocompleteness of `X` gives points persisting in
the parts at all late levels; the closure of the set of such points lies in every member of the
chain. The buffered finite tests are those of `TbeOp2247.Window`.

The argument was proposed by an AI model (OpenAI's Codex, GPT-6.2 Astra) and checked by the agents
and by Lean. No published source recording this answer was found; it may well be known. It is not
claimed as new.

This file was written by OpenAI's Codex (GPT-6.2 Astra) and revised by Claude (Anthropic's AI
model), working under the direction of Lucas Wiman (lucaswiman); the proof was checked by Claude
agents and by Lean.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4123

open Set Filter Topology TopologicalSpace Function

noncomputable section

open QagtPartQ2 TbeOp2247 Metric

variable {X : Type} [MetricSpace X]

/-- The Wijsman topology on the hyperspace, used locally in this file. -/
local instance instWijsmanMain : TopologicalSpace (VietorisHyperspace X) :=
  wijsmanTopology X

private theorem common_point {G : ℕ → Set (Set X)} (p : ∀ n, Pattern X (G n))
    (he : ∀ n, closure (p (n + 1)).target ⊆ (p n).target)
    (hk : ∀ n, ∀ P ∈ (p n).parts, (persistent (fun j ↦ (p j).parts) ∩ P).Nonempty) :
    (⋂ n, (p n).target).Nonempty := by
  classical
  let K := persistent fun j ↦ (p j).parts
  obtain ⟨P₀, hP₀⟩ := (p 0).inhabited
  obtain ⟨x₀, hx₀, -⟩ := hk 0 P₀ hP₀
  let F : VietorisHyperspace X := ⟨closure K, isClosed_closure, x₀, subset_closure hx₀⟩
  have anti : Antitone fun n ↦ (p n).target :=
    antitone_nat_of_succ_le fun n ↦ subset_closure.trans (he n)
  suffices near : ∀ n, F ∈ closure (p n).target from
    ⟨F, mem_iInter.mpr fun n ↦ he n (near (n + 1))⟩
  intro n
  apply _root_.mem_closure_iff.mpr
  intro U ho hF
  let w := (window_exists ho hF).some
  let J := ↥w.needs
  have hit (i : J) : (i.val ∩ K).Nonempty := by
    obtain ⟨z, hz, hzo⟩ := (w.tests i i.property).2
    exact _root_.mem_closure_iff.mp hz i.val (w.tests i i.property).1 hzo
  choose z hzo hzk using hit
  have late : ∀ᶠ m in atTop, ∀ i : J, ∃ P ∈ (p m).parts, z i ∈ P :=
    eventually_all.mpr hzk
  obtain ⟨m, hmn, hm⟩ := ((eventually_ge_atTop n).and late).exists
  let I := ↥(p m).parts
  choose y hyK hyP using fun i : I ↦ hk m i.val i.property
  let T := range z ∪ range y
  have hTK : T ⊆ K := union_subset (range_subset_iff.mpr hzk) (range_subset_iff.mpr hyK)
  let : Nonempty J := w.inhabited.to_subtype
  let A : VietorisHyperspace X :=
    ⟨T, ((finite_range z).union (finite_range y)).isClosed,
      (range_nonempty z).mono subset_union_left⟩
  refine ⟨A, w.capture A (w.inside A (w.free A ((hTK.trans subset_closure).trans w.room_nhds.2)))
    (fun O hO ↦ ⟨z ⟨O, hO⟩, Or.inl (mem_range_self _), hzo ⟨O, hO⟩⟩), anti hmn ?_⟩
  apply (p m).free
  · rintro x (⟨i, rfl⟩ | ⟨i, rfl⟩)
    · exact hm i
    · exact ⟨i, i.property, hyP i⟩
  · intro P hP
    let i : I := ⟨P, hP⟩
    exact ⟨y i, Or.inr (mem_range_self i), hyP i⟩

/-- The Wijsman hyperspace of a pseudocomplete metric space is pseudocomplete. -/
theorem proved : CaoPseudocompleteWijsmanPseudocomplete := by
  classical
  intro X d h
  obtain ⟨-, G, hG, comp⟩ := h
  let : RegularSpace (VietorisHyperspace X) := regularSpace_induced
    (fun F : VietorisHyperspace X ↦ fun x : X ↦ sInf (dist x '' F.val))
  refine ⟨?_, fun n ↦ range (Pattern.target (G := level G n)), ?_, ?_⟩
  · intro U ho hne
    obtain ⟨F, hF⟩ := hne
    obtain ⟨K, hK, hc, hs⟩ := exists_mem_nhds_isClosed_subset (ho.mem_nhds hF)
    exact ⟨interior K, isOpen_interior, ⟨F, mem_interior_iff_mem_nhds.mpr hK⟩,
      (closure_minimal interior_subset hc).trans hs⟩
  · intro n
    refine ⟨?_, fun U ho hne ↦ ?_⟩
    · rintro _ ⟨p, rfl⟩
      exact p.proper
    · obtain ⟨p, hp⟩ := pattern_inside (level_base G hG n) ho hne
      exact ⟨_, mem_range_self p, hp⟩
  · intro U hU hn
    choose p hp using hU
    have hnest (n : ℕ) : closure (p (n + 1)).target ⊆ (p n).target := by
      rw [hp, hp]
      exact hn n
    have hs (n : ℕ) (P : Set X) (hP : P ∈ (p n).parts) :=
      force_closure (p (n + 1)) P fun F hF ↦ (p n).hits F (hnest n hF) P hP
    simpa only [hp] using common_point p hnest (persistent_hits G comp _
      (fun n ↦ (p n).fromBase) hs)

end

end TopologyByExample.OpenProblems.Solutions.TbeOp4123

