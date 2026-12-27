/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BranchBoxDecision
public import TopologyByExample.Spaces.BranchBoxComplete
public import TopologyByExample.Spaces.BranchBoxMissing
public import Mathlib.Topology.GDelta.MetrizableSpace

/-!
# The graph cannot be separated from the undetected points

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function Topology TopologicalSpace

namespace TopologyByExample.BranchBox

open PiNat

variable {A : Set Branch} {E : Copy} {U : Set (Space A)}

/-- Once the words are fixed, a neighbourhood on the graph need only
restrict the data at finitely many positions. -/
theorem thin (ho : IsOpen U) (hs : graph A E ⊆ U) :
    ∃ q : Branch → ℕ, ∀ y t : Branch, (∀ j < q y, t j = y j) → pack A (E.trace y) t ∈ U := by
  refine Classical.axiomOfChoice (r := fun y N ↦ ∀ t : Branch,
    (∀ j < N, t j = y j) → pack A (E.trace y) t ∈ U) ?_
  intro y
  obtain ⟨N, F, _, he⟩ := Space.basis.mp (ho.mem_nhds
    (hs (show diag A E y ∈ graph A E from rfl)))
  refine ⟨N, fun t ht ↦ he _ fun n ↦ ⟨rfl, ?_, fun _ _ ↦ Iff.rfl⟩⟩
  intro hn
  exact congrArg (Letter.mk n (E.trace y n)) (ht n hn).symm

/-- A stopped path belongs to the closure of any open enlargement of
the graph. The stopping point can depend on the enlargement. -/
theorem approach (ho : IsOpen U) (hs : graph A E ⊆ U) :
    ∃ t i, pack A (E.stop t i) t ∈ closure U := by
  obtain ⟨q, hq⟩ := thin ho hs
  obtain ⟨t, i, _, hd⟩ := decide_bound q 0 0
  refine ⟨t, i, mem_closure_iff.mpr ?_⟩
  intro V hv hx
  obtain ⟨N, F, hf, he⟩ := Space.basis.mp (hv.mem_nhds hx)
  obtain ⟨M, hm⟩ := E.free hf (E.path t i)
  let L := max N (max M i) + 1
  obtain ⟨y, hy, hb, hl, _⟩ := move_one hd (show i < L by unfold L; omega)
  have hn : N ≤ y i := by unfold L at hl; omega
  have hg : M ≤ y i := by unfold L at hl; omega
  refine ⟨pack A (E.trace y) t, he _ (approximate hy hn (hm _ hg)), hq y t fun j hj ↦ ?_⟩
  exact (mem_cylinder_iff.mp hy j (hj.trans_le hb)).symm

/-- A Cantor set of tests suffices for nonnormality. -/
theorem not_normal (h : range E.code ⊆ A) : ¬NormalSpace (Space A) := by
  intro hn
  obtain ⟨U, ho, hs, hc⟩ := normal_exists_closure_subset (closed_graph A E)
    (open_detected A) (graph_subset h)
  obtain ⟨t, i, hi⟩ := approach ho hs
  exact not_detected A E t i (hc hi)

/-- For closed families of tests, normality is equivalent to countability
of the family. -/
theorem normal_iff (h : IsClosed A) : NormalSpace (Space A) ↔ A.Countable := by
  constructor
  · intro hn
    by_contra ha
    obtain ⟨e, he, hc, hi⟩ := h.exists_nat_bool_injection_of_not_countable ha
    exact not_normal (E := ⟨e, hc, hi⟩) he hn
  intro ha
  have := complete ha
  infer_instance

theorem uncountable : ¬(univ : Set Branch).Countable := by
  intro h
  have := countable_univ_iff.mp h
  obtain ⟨f, hf⟩ := exists_surjective_nat Branch
  obtain ⟨n, hn⟩ := hf (fun n ↦ f n n + 1)
  exact Nat.succ_ne_self (f n n) (congrFun hn n).symm

/-- In particular, test all branches. -/
theorem full : ¬NormalSpace (Space univ) := by
  intro hn
  exact uncountable ((normal_iff isClosed_univ).mp hn)

end TopologyByExample.BranchBox
