/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.EscapingMoreLimits
public import TopologyByExample.Theorems.EscapingMoreShift

/-!
# Shifts compensated outside a prescribed compact set

Choose the second sequence away from the test compactum and from
the neighbourhood containing the first sequence.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.IsolatedSequences

open Set Topology Filter Function

variable {Y : Type*} [TopologicalSpace Y] [T2Space Y] {D : Set Y}

theorem sheltered_sequence (hd : Dense D) (hc : ¬CompactSpace Y)
    (hs : HasConvergingSequences D) :
    ∃ (a : ℕ → Y) (p : Y) (U : Set Y), Injective a ∧ (∀ n, a n ∈ D) ∧
      Tendsto a atTop (𝓝 p) ∧ IsOpen U ∧ insert p (range a) ⊆ U ∧
        ∀ K : Set Y, IsCompact K → (D \ (U ∪ K)).Infinite := by
  obtain ⟨a, p, U, hi, ha, ht, ho, hp, hf⟩ := far_limit hd hc hs
  obtain ⟨N, hN⟩ := eventually_atTop.mp (ht.eventually (ho.mem_nhds hp))
  refine ⟨fun n ↦ a (n + N), p, U, hi.comp (add_left_injective N), fun _ ↦ ha _,
    ht.comp (tendsto_add_atTop_nat N), ho, insert_subset hp ?_, hf⟩
  exact range_subset_iff.mpr fun n ↦ hN _ (Nat.le_add_left _ _)

theorem compensated_shift (hs : HasConvergingSequences D) (ho : ∀ x ∈ D, IsOpen {x})
    {a : ℕ → Y} {p : Y} {K U : Set Y} (ha : Tendsto a atTop (𝓝 p)) (hi : Injective a)
    (hd : ∀ n, a n ∈ D) (hu : insert p (range a) ⊆ U)
    (hf : (D \ (U ∪ K)).Infinite) (N : ℕ) :
    ∃ h : Y ≃ₜ Y, (∀ n, h (a (n + N)) = a (n + 1 + N)) ∧ h.symm (a N) ∉ U ∧
      ∀ x ∈ K, x ∉ range (fun n ↦ a (n + N)) → h x = x := by
  obtain ⟨b, q, ib, hb, tb⟩ := hs _ sdiff_subset hf
  have hd' (i j : ℕ) : a (i + N) ≠ b j := fun he ↦
    (hb j).2 (.inl (hu (mem_insert_of_mem _ ⟨i + N, he⟩)))
  obtain ⟨h, ht, h0, fix⟩ := shift (ha.comp (tendsto_add_atTop_nat N)) tb
    (hi.comp (add_left_injective N)) ib (fun _ ↦ ho _ (hd _))
    (fun j ↦ ho _ (hb j).1) hd'
  refine ⟨h, ht, ?_, fun x hx hn ↦ fix x hn ?_⟩
  · change h (b 0) = a (0 + N) at h0
    rw [zero_add] at h0
    rw [← h0, Homeomorph.symm_apply_apply]
    exact fun hu' ↦ (hb 0).2 (.inl hu')
  rintro ⟨j, rfl⟩
  exact (hb j).2 (.inr hx)

end TopologyByExample.IsolatedSequences
