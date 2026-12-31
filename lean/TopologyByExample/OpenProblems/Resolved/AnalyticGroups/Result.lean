/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.AnalyticGroups.Compact
public import TopologyByExample.OpenProblems.Resolved.AnalyticGroups.Thin
public import TopologyByExample.OpenProblems.Resolved.AnalyticGroups.Parameters

/-!
# Analytic remotely sequential countable groups

Apply the neighborhood dichotomy twice. Failure of first countability
forces a closed capturing family with sequentially dense complements.
Failure of the compact cover in the sequential coreflection gives a
countable local π-network with escaping sequences. These two families
contradict remote sequentiality.

The argument is inspired by Hrušák and Shibakov, *Invariant Ideal Axiom
and Definable Topology*, Theorem 14. In the analytic case the Baire
argument gives the dichotomy without additional set-theoretic assumptions.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.AnalyticGroups

variable {X : Type} [TopologicalSpace X]

open QagtPartQ3

/-- An increasing family of thin closed sets suffices. -/
theorem increasing {x : X} (hc : Captures x (fun P ↦ IsClosed P ∧ Thin P)) :
    ∃ P : ℕ → Set X, (∀ n, IsClosed (P n)) ∧ Monotone P ∧ (∀ n, Thin (P n)) ∧
    ∀ s : ℕ → X, Tendsto s atTop (𝓝 x) → ∃ i, ∀ᶠ n in atTop, s n ∈ P i := by
  obtain ⟨A, ha, hs⟩ := hc
  let P : ℕ → Set X := Nat.rec (A 0) fun n T ↦ T ∪ A (n + 1)
  have hp (n) : IsClosed (P n) ∧ Thin (P n) := by
    induction n with
    | zero => exact ha 0
    | succ n ih => exact ⟨ih.1.union (ha _).1, ih.2.union (ha _).2 ih.1⟩
  have hsub (n) : A n ⊆ P n := by
    cases n
    · exact Subset.rfl
    · exact subset_union_right
  refine ⟨P, fun n ↦ (hp n).1, monotone_nat_of_le_succ fun _ ↦ subset_union_left,
    fun n ↦ (hp n).2, fun s ht ↦ ?_⟩
  obtain ⟨i, hi⟩ := hs s ht
  exact ⟨i, hi.mono fun _ h ↦ hsub i h⟩

/-- The classification follows for any countable Hausdorff group satisfying
the neighborhood dichotomy at the identity. -/
theorem classification {G : Type} [Group G] [TopologicalSpace G] [IsTopologicalGroup G]
    [Countable G] [T2Space G] (hr : IsRemotelySequentialSpace G) (h : Dichotomy (1 : G)) :
    FirstCountableTopology G ∨ @IsKOmegaSpace G (seqCoreflectionTop G) := by
  by_cases hf : FirstCountableTopology G
  · exact Or.inl hf
  right
  rcases h BoundedNear with hc | hn
  · exact core_of_capture hc
  obtain ⟨P, hc, ha, hd, ht⟩ := increasing (closed_capture hr h hf)
  obtain ⟨H, he, hn, hu⟩ := network_escapes hn
  exact (incompatible hr P hc ha hd ht H he hn hu).elim

/-- TBE-OP-0889. An analytic remotely sequential Hausdorff group on the
natural numbers is first countable or has a kω sequential coreflection. -/
theorem op889 : HrusakShibakovAnalyticRemotelySeqGroupCoreflectionZfc := by
  intro g t hg ht ha hr
  exact classification hr (analytic_dichotomy t ha _)

end TopologyByExample.OpenProblems.Resolved.AnalyticGroups
