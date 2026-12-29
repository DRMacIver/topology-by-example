/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LabelCovers.Build.Stable
import Mathlib.Data.Set.Finite.Range
import Mathlib.Data.Fintype.Sigma
import TopologyByExample.Forcing.Cardinals.FiniteSubsetOperations

/-!
# Recording stable codes on bounded levels

The part on and below the determining level specifies a stable code.
Such a record is finite, hence there are only countably many codes.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.LabelCovers.Build

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V] {k T U : ZFSet.{u}}

theorem finite_levels (hk : k ∈ ZFSet.omega.{u}) :
    {s | s ∈ rndBinSeqs ∧ dom s ⊆ k}.Finite := by
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hk
  let f (w : Σ i : Fin (n + 1), Fin i.val → Bool) := rndOfFinBool.{u} w.2
  refine (Set.finite_range f).subset fun s hs ↦ ?_
  obtain ⟨h, hs⟩ := hs
  obtain ⟨i, hi, hf⟩ := mem_finSeqs.mp h
  rw [dom_eq_of_isFunc hf] at hs
  obtain ⟨j, rfl⟩ := mem_omega_iff.mp hi
  obtain ⟨v, rfl⟩ := exists_rndOfFinBool hf
  exact ⟨⟨⟨j, Nat.lt_succ_of_le (zfNat_subset_iff.mp hs)⟩, v⟩, rfl⟩

theorem Reads.unique (hk : k ∈ ZFSet.omega) (ht : T ⊆ rndBinSeqs) (hu : U ⊆ rndBinSeqs)
    (h : Reads k T) (h' : Reads k U)
    (he : ∀ s, dom s ⊆ k → (s ∈ T ↔ s ∈ U)) : T = U := by
  refine ZFSet.ext fun s ↦ ?_
  by_cases hs : s ∈ rndBinSeqs
  · obtain ⟨i, hi⟩ := mem_omega_iff.mp (node_dom hs)
    obtain ⟨j, rfl⟩ := mem_omega_iff.mp hk
    rcases le_total i j with hij | hji
    · exact he s (by rw [hi]; exact zfNat_subset_iff.mpr hij)
    have hle : zfNat j ⊆ dom s := by rw [hi]; exact zfNat_subset_iff.mpr hji
    rw [h _ hs hle, h' _ hs hle]
    exact he _ (by rw [prefix_dom hs (zfNat_mem_omega _) hle])
  exact iff_of_false (fun hx ↦ hs (ht hx)) (fun hx ↦ hs (hu hx))

theorem blocks_count : IsCountableIn V (blocks V) := by
  have hb : rndBinSeqs ∈ V := rndBinSeqs_mem
  have hm := finSubsetsIn_mem hb
  refine isCountableIn_of_hasInjectionIn blocks_mem (prod_mem omega_mem hm) ?_
    (isCountableIn_prod omega_mem hm isCountableIn_omega
      (isCountableIn_finSubsetsIn hb isCountableIn_rndBinSeqs))
  refine hasInjectionIn_of_selector blocks_mem (prod_mem omega_mem hm)
    (P := fun T z ↦ ∃ k ∈ ZFSet.omega, ∃ R ∈ finSubsetsIn V rndBinSeqs, z = ZFSet.pair k R ∧
      Reads k T ∧ ∀ s ∈ rndBinSeqs, dom s ⊆ k → (s ∈ T ↔ s ∈ R))
    (by unfold Reads; zfdef) ?_ ?_
  · intro T ht
    obtain ⟨⟨-, hs⟩, k, hk, h⟩ := mem_blocks.mp ht
    have hf : {s | s ∈ T ∧ dom s ⊆ k}.Finite :=
      (finite_levels hk).subset fun _ hx ↦ ⟨hs hx.1, hx.2⟩
    obtain ⟨R, hr, he⟩ := exists_mem_finSubsetsIn hb hf fun _ hx ↦ hs hx.1
    exact ⟨_, ZFSet.pair_mem_prod.mpr ⟨hk, hr⟩, k, hk, R, hr, rfl, h, fun s _ hle ↦
      ⟨fun h ↦ (he s).mpr ⟨h, hle⟩, fun h ↦ ((he s).mp h).1⟩⟩
  · rintro T ht U hu _ _ ⟨k, hk, R, _, rfl, ht', h₁⟩ ⟨l, _, S, _, he, hu', h₂⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    have hs := (mem_blocks.mp ht).1.2
    have hs' := (mem_blocks.mp hu).1.2
    exact ht'.unique hk hs hs' hu' fun s hle ↦
      ⟨fun h ↦ (h₂ s (hs h) hle).mpr ((h₁ s (hs h) hle).mp h),
        fun h ↦ (h₁ s (hs' h) hle).mpr ((h₂ s (hs' h) hle).mp h)⟩

end TopologyByExample.Forcing.LabelCovers.Build
