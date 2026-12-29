/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TinyBundle004

/-!
# Compatible finite boxes on an uncountable subfamily

Thin the coordinate sets to a Δ-system, and fix both the auxiliary
colour and the assignment on the root. The resulting coordinate
prescriptions can all be met at once.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function
open Cardinal hiding univ

namespace TopologyByExample.OpenProblems.Resolved.BohrUncountable

variable {A I C Z : Type}

theorem tagged [Countable C] {S : Set A} (hs : Uncountable S) (c : A → C) :
    ∃ T ⊆ S, Uncountable T ∧ ∃ a, ∀ i ∈ T, c i = a := by
  obtain ⟨a, ha⟩ := Morita.exists_fiber_card_le isRegular_aleph_one
    (aleph_one_le_iff.mpr (aleph0_lt_mk_iff.mpr hs)) c
    (mk_le_aleph0.trans_lt aleph0_lt_aleph_one)
  exact ⟨S ∩ c ⁻¹' {a}, inter_subset_left,
    aleph0_lt_mk_iff.mp (aleph_one_le_iff.mp ha), a, fun _ h ↦ h.2⟩

theorem tagged_univ [Countable C] [Uncountable A] (c : A → C) :
    ∃ T : Set A, Uncountable T ∧ ∃ a, ∀ i ∈ T, c i = a := by
  have hu : Uncountable (univ : Set A) := aleph0_lt_mk_iff.mp (by
    rw [mk_univ]
    exact aleph0_lt_mk)
  obtain ⟨T, -, hT, a, ha⟩ := tagged hu c
  exact ⟨T, hT, a, ha⟩

theorem petals [Uncountable A] [Countable C] [Countable Z] [Inhabited Z]
    (T : A → Finset I) (z : A → I → Z) (c : A → C) :
    ∃ S : Set A, Uncountable S ∧ ∃ (R : Finset I) (b : I → Z) (a : C),
      (∀ j ∈ S, c j = a ∧ ∀ i ∈ T j, b i = z j i) ∧
      ∀ j ∈ S, ∀ k ∈ S, j ≠ k → ∀ i ∈ T j, i ∈ T k → i ∈ R := by
  classical
  have hu : ℵ₁ ≤ #(univ : Set A) := by rw [mk_univ]; exact aleph_one_le_iff.mpr aleph0_lt_mk
  obtain ⟨S, -, hS, R, -, hd⟩ :=
    Morita.exists_deltaSystem isRegular_aleph_one aleph0_lt_aleph_one hu T
  obtain ⟨U, hus, hu, ⟨a, p⟩, hp⟩ := tagged
    (aleph0_lt_mk_iff.mp (aleph_one_le_iff.mp hS)) (fun j ↦ (c j, fun i : R ↦ z j i))
  have hR (j) (hj : j ∈ U) (k) (hk : k ∈ U) (hne : j ≠ k) (i) (hij : i ∈ T j)
      (hik : i ∈ T k) : i ∈ R := by
    by_contra hn
    exact Finset.disjoint_left.mp (hd (hus hj) (hus hk) hne)
      (Finset.mem_sdiff.mpr ⟨hij, hn⟩) (Finset.mem_sdiff.mpr ⟨hik, hn⟩)
  have hb (i) : ∃ v, ∀ j ∈ U, i ∈ T j → v = z j i := by
    by_cases h : ∃ j ∈ U, i ∈ T j
    · obtain ⟨j, hj, hij⟩ := h
      refine ⟨z j i, fun k hk hik ↦ ?_⟩
      by_cases he : j = k
      · rw [he]
      exact congrFun (Prod.mk.inj ((hp j hj).trans (hp k hk).symm)).2
        (⟨i, hR j hj k hk he i hij hik⟩ : R)
    exact ⟨default, fun j hj hij ↦ (h ⟨j, hj, hij⟩).elim⟩
  choose b hb using hb
  exact ⟨U, hu, R, b, a, fun j hj ↦ ⟨(Prod.mk.inj (hp j hj)).1,
    fun i hi ↦ hb i j hj hi⟩, hR⟩

end TopologyByExample.OpenProblems.Resolved.BohrUncountable
