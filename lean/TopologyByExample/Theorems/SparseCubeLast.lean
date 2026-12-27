/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.VolterraSpaces

/-!
# A last-occurrence criterion for disjoint dense Gδ sets

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Function

namespace TopologyByExample.SparseCube

/-- If each point sees only finitely many open tests, and either parity
can occur last in every open set, there are disjoint dense Gδ sets. -/
theorem not_weaklyVolterra_of_last {X : Type} [TopologicalSpace X] (U : ℕ → Set X)
    (ho : ∀ n, IsOpen (U n)) (hg : ∀ n, IsGδ (U n)ᶜ)
    (hf : ∀ x, {n | x ∈ U n}.Finite)
    (hd : ∀ i < 2, ∀ W : Set X, IsOpen W → W.Nonempty →
      ∃ x ∈ W, ∃ n, x ∈ U n ∧ n % 2 = i ∧ ∀ m, x ∈ U m → m ≤ n) :
    ¬ WeaklyVolterraSpace X := by
  let V (i n : ℕ) := ⋃ m ∈ {m | n ≤ m ∧ m % 2 = i}, U m
  let A (i : ℕ) := (⋃ n, U n) ∩ ⋂ n, ((U n)ᶜ ∪ V i n)
  have ha (i) : IsGδ (A i) := by
    apply (isOpen_iUnion ho).isGδ.inter
    refine IsGδ.iInter fun n ↦ (hg n).union (IsOpen.isGδ ?_)
    exact isOpen_iUnion fun m ↦ isOpen_iUnion fun _ ↦ ho m
  have dense (i : ℕ) (hi : i < 2) : Dense (A i) := by
    apply dense_iff_inter_open.mpr
    intro W hw hn
    obtain ⟨x, hx, n, hu, he, hm⟩ := hd i hi W hw hn
    refine ⟨x, hx, mem_iUnion.mpr ⟨n, hu⟩, mem_iInter.mpr fun k ↦ ?_⟩
    exact or_iff_not_imp_left.mpr fun h ↦
      mem_iUnion₂.mpr ⟨n, ⟨hm k (not_not.mp h), he⟩, hu⟩
  intro h
  obtain ⟨x, hx, hy⟩ := h _ _ (dense 0 (by decide)) (ha 0) (dense 1 (by decide)) (ha 1)
  obtain ⟨n, hn, hmax⟩ := Set.exists_max_image _ id (hf x) (mem_iUnion.mp hx.1)
  have parity (i : ℕ) (hi : x ∈ A i) : n % 2 = i := by
    obtain ⟨m, ⟨hle, he⟩, hm⟩ :=
      mem_iUnion₂.mp ((mem_iInter.mp hi.2 n).resolve_left fun e ↦ e hn)
    exact (le_antisymm hle (hmax m hm)) ▸ he
  exact Nat.zero_ne_one ((parity 0 hx).symm.trans (parity 1 hy))

end TopologyByExample.SparseCube
