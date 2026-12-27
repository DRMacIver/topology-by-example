/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.EscapingMoreContinuity
public import TopologyByExample.Theorems.FullPermutationActions
public import Mathlib.GroupTheory.Perm.ViaEmbedding
public import Mathlib.Order.Filter.Cofinite

/-!
# Permuting a convergent sequence of isolated points

Each permutation preserves cofiniteness. Extend it by the identity
off the sequence.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.IsolatedSequences

open Set Topology Filter Function

variable {Y : Type*} [TopologicalSpace Y] [T2Space Y] {p : Y} {a : ℕ → Y}

theorem permute (ha : Tendsto a atTop (𝓝 p)) (hi : Injective a)
    (ho : ∀ n, IsOpen {a n}) (σ : Equiv.Perm ℕ) :
    ∃ h : Y ≃ₜ Y, (∀ n, h (a n) = a (σ n)) ∧ ∀ y, y ∉ range a → h y = y := by
  let j : ℕ ↪ Y := ⟨a, hi⟩
  let f := σ.viaEmbedding j
  have h (n : ℕ) : f (a n) = a (σ n) := σ.viaEmbedding_apply j n
  have g (n : ℕ) : f.symm (a n) = a (σ.symm n) := by
    rw [Equiv.symm_apply_eq, h, σ.apply_symm_apply]
  have fix (y) (hy : y ∉ range a) : f y = y := σ.viaEmbedding_apply_of_notMem j y hy
  have t : Tendsto (f ∘ a) atTop (𝓝 p) := by
    rw [show f ∘ a = a ∘ σ from funext h]
    exact ha.comp σ.injective.nat_tendsto_atTop
  have s : Tendsto (f.symm ∘ a) atTop (𝓝 p) := by
    rw [show f.symm ∘ a = a ∘ σ.symm from funext g]
    exact ha.comp σ.symm.injective.nat_tendsto_atTop
  exact ⟨⟨f, continuous_on_sequences ha ha ho ho t t fun y e _ ↦ fix y e,
    continuous_on_sequences ha ha ho ho s s fun y e _ ↦ f.symm_apply_eq.mpr (fix y e).symm⟩,
    h, fix⟩

theorem realises (ha : Tendsto a atTop (𝓝 p)) (hi : Injective a)
    (ho : ∀ n, IsOpen {a n}) : FullPermutationActions.Realises ℕ Y := by
  refine ⟨⟨a, hi⟩, fun σ ↦ ?_⟩
  obtain ⟨f, hf, _⟩ := permute ha hi ho σ
  exact ⟨f, hf⟩

theorem stabilizers (ha : Tendsto a atTop (𝓝 p)) (hi : Injective a)
    (ho : ∀ n, IsOpen {a n}) (x : Y) :
    ∃ h : Y ≃ₜ Y, h x = x ∧ h ≠ Homeomorph.refl Y := by
  classical
  have hf : {n | a n = x}.Finite :=
    (finite_singleton x).preimage hi.injOn
  obtain ⟨i, he⟩ := hf.exists_notMem
  obtain ⟨j, hj⟩ := (hf.insert i).exists_notMem
  obtain ⟨f, h, fix⟩ := permute ha hi ho (Equiv.swap i j)
  refine ⟨f, ?_, fun e ↦ ?_⟩
  · by_cases hx : x ∈ range a
    · obtain ⟨k, rfl⟩ := hx
      rw [h, Equiv.swap_apply_of_ne_of_ne (fun h' ↦ he (congrArg a h'.symm))
        (fun h' ↦ hj (mem_insert_of_mem _ (congrArg a h'.symm)))]
    exact fix x hx
  have hij := h i
  rw [e, Homeomorph.refl_apply, Equiv.swap_apply_left] at hij
  exact hj (mem_insert_iff.mpr (.inl (hi hij).symm))

end TopologyByExample.IsolatedSequences
