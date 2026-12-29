/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.Fibres.Capacity

/-!
# Realising all specifications on countably many coordinates

A countable set of distinct subsets of κ can be distinguished using
countably many tests. Recording the traces and their prescribed values
costs only κ codes when κ is fixed by countable powers.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function Cardinal Topology

namespace TopologyByExample.OpenProblems.Resolved.Fibres

variable {I A B : Type} {κ : Cardinal.{0}}

theorem traces [Nonempty B] (f : I ↪ Set B) {S : Set I} (hs : S.Countable) :
    ∃ t : ℕ → B, InjOn (fun i ↦ t ⁻¹' f i) S := by
  classical
  have he (i j : S) : ∃ b : B, (b ∈ f i.val ↔ b ∈ f j.val) → i = j := by
    by_contra! h
    exact (h (Classical.arbitrary B)).2 (Subtype.ext (f.injective
      (Set.ext fun b ↦ (h b).1)))
  choose g hg using he
  have : Countable S := hs.to_subtype
  obtain ⟨t, ht⟩ := Countable.exists_injective_nat (S × S)
  let d (z : S × S) := g z.1 z.2
  refine ⟨Function.extend t d (fun _ ↦ Classical.arbitrary B), fun i hi j hj heq ↦ ?_⟩
  let z : S × S := (⟨i, hi⟩, ⟨j, hj⟩)
  have h := Set.ext_iff.mp heq (t z)
  simp only [mem_preimage, ht.extend_apply] at h
  exact congrArg Subtype.val (hg z.1 z.2 h)

theorem dense [Nonempty A] (hc : 𝔠 ≤ κ) (hk : κ ^ ℵ₀ ≤ κ)
    (hi : #I ≤ 2 ^ κ) (ha : #A ≤ κ) :
    ∃ f : κ.out → I → A, ∀ S : Set I, S.Countable → ∀ v : I → A,
      ∃ j, ∀ i ∈ S, f j i = v i := by
  classical
  have hω := aleph0_le_continuum.trans hc
  have : Infinite κ.out := aleph0_le_mk_iff.mp (hω.trans_eq (mk_out _).symm)
  obtain ⟨b⟩ : Nonempty (I ↪ Set κ.out) := (Cardinal.le_def _ _).mp
    (by rwa [mk_set, mk_out])
  let C := (ℕ → κ.out) × (ℕ → Set ℕ × A)
  have hs : #(Set ℕ × A) ≤ κ := by
    rw [mk_prod, lift_id, lift_id, mk_set, mk_nat, two_power_aleph0]
    exact mul_le_of_le hω hc ha
  have hm : #C ≤ #κ.out := by
    unfold C
    rw [mk_prod, lift_id, lift_id, mk_arrow, mk_arrow, lift_id, lift_id, lift_id,
      mk_out, mk_nat]
    exact mul_le_of_le hω hk ((power_le_power_right hs).trans hk)
  obtain ⟨e⟩ := (Cardinal.le_def _ _).mp hm
  let val (c : C) (i : I) :=
    if h : ∃ n, (c.2 n).1 = c.1 ⁻¹' b i then (c.2 h.choose).2 else Classical.arbitrary A
  refine ⟨extend e val (fun _ _ ↦ Classical.arbitrary A), fun S hS v ↦ ?_⟩
  rcases S.eq_empty_or_nonempty with rfl | hn
  · exact ⟨Classical.arbitrary _, by simp⟩
  have : Countable S := hS.to_subtype
  have : Nonempty S := hn.to_subtype
  obtain ⟨t, ht⟩ := traces b hS
  obtain ⟨x, hx⟩ := exists_surjective_nat S
  let c : C := (t, fun n ↦ (t ⁻¹' b (x n).val, v (x n).val))
  refine ⟨e c, fun i hi' ↦ ?_⟩
  have h : ∃ n, (c.2 n).1 = c.1 ⁻¹' b i := by
    obtain ⟨n, hn⟩ := hx ⟨i, hi'⟩
    exact ⟨n, by simp [c, hn]⟩
  rw [e.injective.extend_apply]
  unfold val
  rw [dite_eq_left h]
  exact congrArg v (ht (x h.choose).property hi' h.choose_spec)

end TopologyByExample.OpenProblems.Resolved.Fibres
