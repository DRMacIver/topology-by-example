/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FenceContraction
public import Mathlib.Topology.AlexandrovDiscrete
import Mathlib.Tactic.TypeStar

/-!
# Relative homotopies from a sequence of comparable maps

On an Alexandrov space, eventual specialisation to the argument suffices
for continuity of a fence homotopy at its limiting time. This extends the
fence construction to a relative homotopy with a general endpoint.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, adapting the fence contraction by Claude (Anthropic's AI
model) under the same direction.
-/

public section

open Set Topology ContinuousMap
open scoped unitInterval

namespace TopologyByExample.FenceContraction

variable {X : Type*} [TopologicalSpace X] [AlexandrovDiscrete X]

/-- An infinite fence of maps tending pointwise to the identity in an
Alexandrov space gives a homotopy fixing the common fixed points. -/
theorem homotopicRel {D : Set X} (f : ℕ → C(X, X))
    (hup : ∀ n x, f (2 * n + 1) x ⤳ f (2 * n) x)
    (hdown : ∀ n x, f (2 * n + 1) x ⤳ f (2 * n + 2) x)
    (hid : ∀ x, ∃ N, ∀ n ≥ N, f n x ⤳ x)
    (hfix : ∀ n, ∀ x ∈ D, f n x = x) :
    HomotopicRel (ContinuousMap.id X) (f 0) D := by
  let g (n : ℕ) := ⇑(f n)
  have hK (x : X) : nhdsKer {x} ∈ 𝓝 x :=
    isOpen_nhdsKer.mem_nhds (subset_nhdsKer rfl)
  have hc : Continuous (move g) := by
    refine continuous_iff_continuousAt.2 fun ⟨t, x⟩ ↦ Filter.tendsto_def.2 fun U hU ↦ ?_
    by_cases ht : t = 0
    · subst ht
      obtain ⟨N, hN⟩ := hid x
      have hV : {s : I | s.val * (N + 2) < 1} ∈ 𝓝 (0 : I) :=
        (isOpen_lt (by fun_prop) continuous_const).mem_nhds (by simp)
      refine Filter.mem_of_superset (prod_mem_nhds hV (hK x)) ?_
      rintro ⟨s, y⟩ ⟨hs, hy⟩
      have hyx := mem_nhdsKer_singleton.mp hy
      have hm : move g (s, y) ⤳ move g (0, x) := by
        by_cases h : s = 0
        · simpa [move, h] using hyx
        simpa [move, h, g] using
          (hyx.map (f (clock s)).continuous).trans (hN _ (le_clock h hs))
      exact mem_preimage.mpr (mem_of_mem_nhds (specializes_iff_nhds.mp hm hU))
    obtain ⟨V, hV, h0V, h⟩ := eventually_clock ht
    refine Filter.mem_of_superset (prod_mem_nhds hV (hK x)) ?_
    rintro ⟨s, y⟩ ⟨hs, hy⟩
    have hs0 : s ≠ 0 := fun h ↦ h0V (h ▸ hs)
    have hm : move g (s, y) ⤳ move g (t, x) := by
      simp only [move, g, ite_eq_right ht, ite_eq_right hs0]
      refine ((mem_nhdsKer_singleton.mp hy).map (f (clock s)).continuous).trans ?_
      rcases h s hs with h | ⟨⟨n, hn⟩, h | h⟩
      · rw [h]
      · rw [h, hn, ← two_mul]
        exact hup n x
      obtain ⟨m, rfl⟩ : ∃ m, n = m + 1 := ⟨n - 1, by omega⟩
      rw [show clock t = 2 * m + 2 by omega, show clock s = 2 * m + 1 by omega]
      exact hdown m x
    exact mem_preimage.mpr (mem_of_mem_nhds (specializes_iff_nhds.mp hm hU))
  exact ⟨{
    toFun := move g
    continuous_toFun := hc
    map_zero_left := fun x ↦ by simp [move]
    map_one_left := fun x ↦ by simp [move, clock, g]
    prop' := fun t x hx ↦ by simp [move, g, hfix _ x hx] }⟩

/-- Two interleaved sequences give a fence when each member of the second
sequence specialises to both adjacent members of the first. -/
theorem interleave {D : Set X} (T R : ℕ → C(X, X))
    (hup : ∀ n x, R n x ⤳ T n x)
    (hdown : ∀ n x, R n x ⤳ T (n + 1) x)
    (hid : ∀ x, ∃ N, ∀ n ≥ N, T n x ⤳ x ∧ R n x ⤳ x)
    (hfix : ∀ n, ∀ x ∈ D, T n x = x ∧ R n x = x) :
    HomotopicRel (ContinuousMap.id X) (T 0) D := by
  let f (n : ℕ) := if n % 2 = 0 then T (n / 2) else R (n / 2)
  have he (n : ℕ) : f (2 * n) = T n := by simp [f]
  have ho (n : ℕ) : f (2 * n + 1) = R n := by
    simp [f, show (2 * n + 1) / 2 = n by omega]
  rw [← he 0]
  refine homotopicRel f (fun n x ↦ ?_) (fun n x ↦ ?_) (fun x ↦ ?_) ?_
  · rw [he, ho]
    exact hup _ _
  · rw [ho, show 2 * n + 2 = 2 * (n + 1) by omega, he]
    exact hdown _ _
  · obtain ⟨N, hN⟩ := hid x
    refine ⟨2 * N, fun n hn ↦ ?_⟩
    have h := hN (n / 2) (by omega)
    unfold f
    split
    · exact h.1
    exact h.2
  intro n x hx
  unfold f
  split
  · exact (hfix _ x hx).1
  exact (hfix _ x hx).2

end TopologyByExample.FenceContraction
