/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module


public import TopologyByExample.OpenProblems.Resolved.SolenoidEssential
public import TopologyByExample.OpenProblems.Resolved.SolenoidDisconnected
public import TopologyByExample.OpenProblems.Resolved.SolenoidSequence
public import TopologyByExample.OpenProblems.Resolved.CountableClopens

/-!
# A minimal sequentially complete hereditarily disconnected group
that is not zero-dimensional

The one-parameter subgroup on the distinguished axis returns to the
tuple group at a nonzero time. Its entire trajectory can be realized
in every countable projection, so no clopen in the tuple group
distinguishes these two points. This answers the hereditarily
disconnected part of Dikranjan and Megrelishvili, Question 8.28(b).

This file was written by Codex (OpenAI's GPT-6 model) working under the
direction of Evgenii Pavlov.
-/


@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Resolved.Solenoid

/-- A curve in the compact closure, with a nontrivial return to the
dense subgroup. -/
def curve (t : ℝ) : K :=
  ⟨spike starJ (rot (path t)), special_mem _⟩

theorem curve_cont : Continuous curve :=
  ((spike_cont starJ).comp (rot_cont.comp path_cont)).subtype_mk _

theorem curve_zero : curve 0 = 1 := by
  apply Subtype.ext
  change spike starJ (rot (path 0)) = 1
  rw [path_zero, rot_zero, spike_one]

theorem curve_project (C : Set J) (hC : C.Countable) (x : K) (hx : x ∈ range curve) :
    ∃ y : H, EqOn x.val y.val.val C := by
  obtain ⟨t, rfl⟩ := hx
  obtain ⟨z, hz, he⟩ :=
    lift_spike starJ (rot (path t)) (evaluator (path t)) (evaluator_cont _) rfl hC
  exact ⟨mkH z hz, he⟩

/-- No clopen containing the identity separates it from the time-one
element of the curve. -/
theorem not_zero_dimensional : ¬ ZeroDimensionalSpace H := by
  intro h
  let y : H := ⟨curve 1, kernel_spike starJ ev_path_one⟩
  have hne : y ≠ 1 := by
    intro he
    exact spike_ne starJ (rot_ne path_one_ne) (congrArg obs he)
  have hb := zeroDimensionalSpace_iff_isTopologicalBasis_isClopen.mp h
  obtain ⟨U, hu, hx, hs⟩ := hb.exists_subset_of_mem_open
    (show (1 : H) ∈ ({y} : Set H)ᶜ from Ne.symm hne) isClosed_singleton.isOpen_compl
  have h0 : (1 : H).val ∈ range curve := ⟨0, curve_zero⟩
  have hy : y.val ∈ range curve := ⟨1, rfl⟩
  have hym := clopen_projection dense_H (isPreconnected_range curve_cont)
    curve_project h0 hy hu hx
  exact hs hym rfl

/-- TBE-OP-3302. The hereditarily disconnected version of Question
8.28(b) has a negative answer in ZFC. -/
theorem op3302 :
    ¬ RecentProgress3Part1.MinimalHereditarilyDisconnectedSeqCompleteGroupZeroDim :=
  fun h ↦ not_zero_dimensional (h H minimal seq_complete disconnected)

end TopologyByExample.OpenProblems.Resolved.Solenoid
