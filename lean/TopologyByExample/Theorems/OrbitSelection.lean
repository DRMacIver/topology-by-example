/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Compactness.Compact
public import Mathlib.Logic.Function.Iterate

/-!
# Orbits along a sequence of closed sets

One can prescribe closed constraints at all times provided the
initial constraint is compact, each set in the sequence is
nonempty and every point in a constraint has a predecessor in
the previous one. Only the initial set needs to be compact.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Function

namespace TopologyByExample

variable {X : Type*} {T : ℕ → Set X} {f : X → X}

/-- Finite orbit selection by backward lifting. -/
theorem exists_finite_orbit_mem_of_cover (h : ∀ n, T (n + 1) ⊆ f '' T n)
    (hn : ∀ n, (T n).Nonempty) (i k : ℕ) :
    ∃ x, ∀ j ≤ k, f^[j] x ∈ T (i + j) := by
  induction k generalizing i with
  | zero =>
    obtain ⟨x, hx⟩ := hn i
    exact ⟨x, fun j hj ↦ by simpa only [Nat.le_zero.mp hj, iterate_zero_apply, add_zero] using hx⟩
  | succ k ih =>
    obtain ⟨y, hy⟩ := ih (i + 1)
    obtain ⟨x, hx, hxy⟩ := h i (hy 0 (Nat.zero_le k))
    refine ⟨x, ?_⟩
    rintro (_ | j) hj
    · exact hx
    · rw [iterate_succ_apply, hxy, show i + (j + 1) = i + 1 + j by omega]
      exact hy j (Nat.le_of_succ_le_succ hj)

/-- A continuous map covering each successive closed set admits
an orbit through them all if the first set is compact. -/
theorem exists_orbit_mem_of_cover [TopologicalSpace X] (hf : Continuous f)
    (h : ∀ n, T (n + 1) ⊆ f '' T n) (hn : ∀ n, (T n).Nonempty)
    (hc : ∀ n, IsClosed (T n)) (hk : IsCompact (T 0)) :
    ∃ x, ∀ n, f^[n] x ∈ T n := by
  let S (k : ℕ) := ⋂ j ≤ k, f^[j] ⁻¹' T j
  have hd (k : ℕ) : S (k + 1) ⊆ S k :=
    fun _ hy ↦ mem_iInter₂.mpr fun j hj ↦ mem_iInter₂.mp hy j (Nat.le_succ_of_le hj)
  have he (k : ℕ) : (S k).Nonempty := by
    obtain ⟨x, hx⟩ := exists_finite_orbit_mem_of_cover h hn 0 k
    refine ⟨x, mem_iInter₂.mpr ?_⟩
    intro j hj
    simpa only [mem_preimage, zero_add] using hx j hj
  have hcl (k : ℕ) : IsClosed (S k) :=
    isClosed_iInter fun j ↦ isClosed_iInter fun _ ↦ (hc j).preimage (hf.iterate j)
  have h₀ : IsCompact (S 0) :=
    hk.of_isClosed_subset (hcl 0) (fun _ hy ↦ mem_iInter₂.mp hy 0 le_rfl)
  obtain ⟨x, hx⟩ :=
    IsCompact.nonempty_iInter_of_sequence_nonempty_isCompact_isClosed S hd he h₀ hcl
  exact ⟨x, fun n ↦ mem_iInter₂.mp (mem_iInter.mp hx n) n le_rfl⟩

end TopologyByExample
