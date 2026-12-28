/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BranchBoxBasis
public import TopologyByExample.Spaces.BranchBoxTrace
public import Mathlib.Topology.Separation.Regular

/-!
# A closed graph in the open set of infinitely successful tests

The data run through Baire space. Each test sees the entire set of
its successful positions at once. Every coordinate of the graph depends
on only finitely many entries of the data.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function Topology TopologicalSpace

namespace TopologyByExample.BranchBox

open PiNat

variable {A : Set Branch}

/-- Assemble the words and data with level n in position n. -/
def pack (A : Set Branch) (w : ℕ → Word) (t : Branch) : Space A :=
  UniformFun.ofFun fun n ↦ ⟨n, w n, t n⟩

/-- Use the same branch to supply both words and data. -/
def diag (A : Set Branch) (E : Copy) (t : Branch) := pack A (E.trace t) t

/-- The sequence of data on the letters of a point. -/
def data (x : Space A) : Branch := fun n ↦ (x.coord n).datum

theorem continuous_data : Continuous (data (A := A)) :=
  continuous_pi fun n ↦ (continuous_of_discreteTopology (f := Letter.datum)).comp
    (Space.continuous_coord n)

/-- Keep exactly the path specified by the data. -/
def graph (A : Set Branch) (E : Copy) : Set (Space A) :=
  {x | x = diag A E (data x)}

/-- Wrong data, level or word is detected by a finite condition. -/
theorem closed_graph (A : Set Branch) (E : Copy) : IsClosed (graph A E) := by
  have hf (n : ℕ) : Continuous (fun x : Space A ↦ (diag A E (data x)).coord n) := by
    refine continuous_iff_continuousAt.mpr fun x ↦ ContinuousAt.congr
      (f := fun _ ↦ (diag A E (data x)).coord n) continuousAt_const ?_
    have hc := (continuous_data (A := A)).continuousAt (x := x)
    filter_upwards [hc.preimage_mem_nhds
      ((isOpen_cylinder (fun _ ↦ ℕ) (data x) (n + 1)).mem_nhds (self_mem_cylinder _ _))] with y hy
    have h := mem_cylinder_iff.mp (show data y ∈ cylinder (data x) (n + 1) from hy)
    change Letter.mk n (E.trace (data x) n) (data x n) =
      (⟨n, E.trace (data y) n, data y n⟩ : Letter A)
    rw [E.trace_depends (n := n) (fun i hi ↦ h i (Nat.lt_succ_of_lt hi)), h n (Nat.lt_succ_self n)]
  have he : graph A E = ⋂ n, {x : Space A | x.coord n = (diag A E (data x)).coord n} := by
    ext x
    simp only [graph, mem_ofPred_eq, mem_iInter]
    exact ⟨fun h n ↦ congrArg (fun y : Space A ↦ y.coord n) h,
      fun h ↦ UniformFun.toFun.injective (funext h)⟩
  rw [he]
  exact isClosed_iInter fun n ↦ isClosed_eq (Space.continuous_coord n) (hf n)

/-- A single test succeeds at arbitrarily late positions. -/
def detected (A : Set Branch) : Set (Space A) :=
  {x | ∃ a : A, ∀ M : ℕ, ∃ n ≥ M, (x.coord n).tests a}

theorem open_detected (A : Set Branch) : IsOpen (detected A) := by
  refine isOpen_iff_mem_nhds.mpr ?_
  rintro x ⟨a, ha⟩
  refine Space.basis.mpr ⟨0, {a}, finite_singleton _, fun y h ↦ ⟨a, fun M ↦ ?_⟩⟩
  obtain ⟨n, hn, he⟩ := ha M
  exact ⟨n, hn, ((h n).2.2 a (mem_singleton a)).mp he⟩

theorem graph_subset {E : Copy} (h : range E.code ⊆ A) :
    graph A E ⊆ detected A := by
  intro x hx
  obtain ⟨c, hc⟩ := E.branch (data x)
  have he : diag A E (data x) ∈ detected A := by
    refine ⟨⟨_, h (mem_range_self c)⟩, fun M ↦ ⟨_, (E.grows (data x)).id_le M, ?_⟩⟩
    exact (E.visit _ M).trans (hc M).symm
  exact (show x = diag A E (data x) from hx).symm ▸ he

end TopologyByExample.BranchBox
