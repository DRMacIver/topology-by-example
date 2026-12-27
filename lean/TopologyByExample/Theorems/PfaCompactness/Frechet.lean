/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PfaCompactness.Diagonal
import TopologyByExample.Theorems.TinyBundle007

/-!
# Sequential closure in countably compact completely normal Hausdorff spaces

A sequence of sequential limits can be lifted to a sequence from the original set.
The diagonal lemma keeps every cluster point of the chosen sequence at the prescribed
limit, so countable compactness gives convergence.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample.CompactHausdorff

open FreeTower

variable {X : Type*} [TopologicalSpace X]

/-- Sequential closure is monotone. -/
theorem seqClosure_mono {A B : Set X} (h : A ⊆ B) : seqClosure A ⊆ seqClosure B := by
  rintro _ ⟨u, hu, ht⟩
  exact ⟨u, fun i ↦ h (hu i), ht⟩

variable [T2Space X]

private theorem right_separated {p : ℕ → X} {x : X}
    (ht : Tendsto p atTop (𝓝 x)) (hi : Function.Injective p) (hn : x ∉ range p) (i : ℕ) :
    p i ∉ closure (p '' Ioi i) := by
  let q := fun n ↦ p (n + (i + 1))
  have hq : Tendsto q atTop (𝓝 x) := ht.comp (tendsto_add_atTop_nat _)
  have hsub : p '' Ioi i ⊆ insert x (range q) := by
    rintro _ ⟨j, hj, rfl⟩
    exact Or.inr ⟨j - (i + 1), congrArg p (Nat.sub_add_cancel (Nat.succ_le_of_lt hj))⟩
  intro h
  rcases closure_minimal hsub hq.isCompact_insert_range.isClosed h with he | ⟨j, hj⟩
  · exact hn ⟨i, he⟩
  have : j + (i + 1) = i := hi hj
  omega

variable [CountablyCompactSpace X] [CompletelyNormalSpace X]

/-- In a countably compact completely normal Hausdorff space, a nontrivial sequence in
the closure of a countable set can be replaced by a sequence in that set with the same
limit. -/
theorem mem_seqClosure_of_tendsto_countablyCompact_t5 {D : Set X} (hc : D.Countable)
    {u : ℕ → X} {x : X} (hu : ∀ n, u n ∈ closure D) (hx : x ∉ range u)
    (hux : Tendsto u atTop (𝓝 x)) : x ∈ seqClosure D := by
  have hinf : (range u).Infinite := fun hf ↦
    hx (hf.isClosed.mem_of_tendsto hux (Eventually.of_forall mem_range_self))
  obtain ⟨f, hf, hi⟩ := SelectionPrinciples.exists_strictMono_injective_subsequence hinf
  let p := u ∘ f
  have hpx : Tendsto p atTop (𝓝 x) := hux.comp hf.tendsto_atTop
  have hn : x ∉ range p := fun ⟨n, h⟩ ↦ hx ⟨f n, h⟩
  obtain ⟨d, hd⟩ := hc.exists_eq_range (closure_nonempty_iff.mp ⟨_, hu 0⟩)
  subst D
  obtain ⟨j, hj, hjc⟩ := diagonal p d (right_separated hpx hi hn) fun i ↦ hu (f i)
  refine ⟨d ∘ j, fun n ↦ mem_range_self (j n), tendsto_of_clusterSet d hj (hjc.trans ?_)⟩
  intro y hy
  have h := closure_minimal (subset_insert x (range p)) hpx.isCompact_insert_range.isClosed hy.1
  exact (mem_insert_iff.mp h).resolve_right hy.2

/-- In a countably compact completely normal Hausdorff space the sequential closure of
every subset is sequentially closed. -/
theorem isSeqClosed_seqClosure_of_countablyCompact_t5 (A : Set X) :
    IsSeqClosed (seqClosure A) := by
  intro u x hu hux
  by_cases hx : x ∈ range u
  · obtain ⟨n, rfl⟩ := hx
    exact hu n
  choose q hq hqp using fun i ↦ show ∃ q : ℕ → X, (∀ n, q n ∈ A) ∧ Tendsto q atTop (𝓝 (u i))
    from hu i
  let D := ⋃ i, range (q i)
  have hc : D.Countable := countable_iUnion fun _ ↦ countable_range _
  have hD : D ⊆ A := iUnion_subset fun i ↦ range_subset_iff.mpr (hq i)
  refine seqClosure_mono hD (mem_seqClosure_of_tendsto_countablyCompact_t5 hc ?_ hx hux)
  exact fun i ↦ isClosed_closure.mem_of_tendsto (hqp i)
    (Eventually.of_forall fun n ↦ subset_closure (mem_iUnion.mpr ⟨i, mem_range_self n⟩))

/-- Every sequential countably compact completely normal Hausdorff space is Fréchet–Urysohn. -/
theorem frechetUrysohn_of_sequential_countablyCompact_t5 [SequentialSpace X] :
    FrechetUrysohnSpace X :=
  ⟨fun A ↦ closure_minimal subset_seqClosure
    (isSeqClosed_seqClosure_of_countablyCompact_t5 A).isClosed⟩

end TopologyByExample.CompactHausdorff
