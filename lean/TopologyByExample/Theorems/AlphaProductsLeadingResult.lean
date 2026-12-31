/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaProductsLeadingDense
public import TopologyByExample.Theorems.AlphaProductsBound
public import TopologyByExample.Spaces.AlphaTwoLeadingHalf

/-!
# All five α-properties on dense subspaces of powers

In the absence of a nontrivial convergent sequence the group has α₁,
so its countable powers do too. Otherwise a sequence supplies nonroot
labels approaching the root. The countable traces then transfer all
five properties from any dense subspace.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology Function

namespace TopologyByExample.Alpha.Leading

variable {X : Type*} [TopologicalSpace X] [T1Space X] {r : X}
  {e : ℕ ≃ {x : X // x ≠ r}}

/-- A sequence avoiding its limit supplies nonroot labels approaching the root. -/
theorem labels_of_sequence {v : ℕ → Group e} {x : Group e} (ht : Tendsto v atTop (𝓝 x))
    (he : ∀ᶠ n in atTop, v n ≠ x) :
    ∃ u : ℕ → {z : X // z ≠ r}, Tendsto (fun n ↦ (u n).val) atTop (𝓝 r) := by
  classical
  let u (n : ℕ) : {z : X // z ≠ r} :=
    if h : marked x (v n) = r then e 0 else ⟨marked x (v n), h⟩
  have hm := ((marked_continuous x).tendsto x).comp ht
  rw [marked_self] at hm
  refine ⟨u, hm.congr' ?_⟩
  filter_upwards [he, ht.eventually (eventually_mem_set.mpr (basic_mem x univ_mem))]
    with n hn hu
  rcases hu with h | ⟨i, -, hs⟩
  · exact (hn h).elim
  have hne : marked x (v n) ≠ r := by rw [hs.marked_eq]; exact (e i).property
  simp only [u, dite_eq_right hne, comp_apply]

variable {I : Type} [Countable I] {D : Set (I → Group e)}

/-- Every dense subset of a countable power has precisely the
α-properties of the full power. This includes the disjoint-row property. -/
theorem dense_power_alpha_iff (hd : Dense D) (k : Kind) :
    Space k D ↔ Space k (I → Group e) := by
  refine ⟨fun h ↦ ?_, fun _ ↦ of_embedding IsEmbedding.subtypeVal⟩
  by_cases hs : HasNontrivialConvergentSequence (Group e) ∧ Nonempty I
  · obtain ⟨v, x, hi, ht⟩ := hs.1.out
    have he : ∀ᶠ n in atTop, v n ≠ x := by
      rw [← Nat.cofinite_eq_atTop]
      exact hi.tendsto_cofinite (finite_singleton x).compl_mem_cofinite
    obtain ⟨u, hu⟩ := labels_of_sequence ht he
    have := hs.2
    exact (dense_traces hd hu).alpha h
  have h₁ : Space .one (I → Group e) :=
    one_pi fun i ↦ of_no_sequence (fun h' ↦ hs ⟨h', ⟨i⟩⟩)
  cases k
  · exact h₁
  · exact one_half h₁
  · exact one_two h₁
  · exact two_three (one_two h₁)
  exact three_four (two_three (one_two h₁))

/-- For isolated nonroot labels, even on a dense subspace of a power
the disjoint-row test is exactly the first property of the labels' power. -/
theorem dense_power_half_iff (hd : Dense D) (ho : ∀ z : X, z ≠ r → IsOpen {z}) :
    Space .half D ↔ Space .one (I → X) := by
  rw [dense_power_alpha_iff hd]
  exact ⟨fun h ↦ one_pi (fun i ↦ (group_half_iff ho e).mp (of_pi h i)),
    fun h ↦ one_half (power_alpha (by simp) h e)⟩

end TopologyByExample.Alpha.Leading
