/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.Basic

/-!
# A cardinal bound on incompatible finite assignments

Suppose each coordinate has at most κ possible labels. For an infinite
cardinal κ there are at most κ pairwise incompatible finite assignments,
regardless of the number of coordinates. The proof inducts on a common
bound for the size of their supports.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Cardinal Topology TopologicalSpace Filter

namespace TopologyByExample.Cardinals

universe u v

section

variable {κ : Cardinal.{u}} {I A : Type u}

/-- A union of at most κ sets, each of size at most κ, has size at most κ. -/
theorem mk_union_family_le (hk : ℵ₀ ≤ κ) (S : I → Set A) (hi : #I ≤ κ)
    (hs : ∀ i, #(S i) ≤ κ) : #(⋃ i, S i) ≤ κ :=
  (mk_iUnion_le S).trans
    ((mul_le_mul' hi (ciSup_le' hs)).trans_eq (mul_eq_self hk))

theorem mk_countable_union_le (hk : ℵ₀ ≤ κ) (S : ℕ → Set A)
    (hs : ∀ i, #(S i) ≤ κ) : #(⋃ i, S i) ≤ κ := by
  have h := mk_iUnion_le_lift S
  simp only [lift_uzero, mk_nat, lift_aleph0] at h
  exact h.trans ((mul_le_mul' hk (ciSup_le' hs)).trans_eq (mul_eq_self hk))

end

variable {κ : Cardinal.{max u v}} {I : Type u} {A : Type (max u v)} {D : I → Type v}

private theorem bounded_conflicts (hk : ℵ₀ ≤ κ) (hd : ∀ i, lift.{u} #(D i) ≤ κ) (n : ℕ)
    (s : A → Finset I) (f : A → ∀ i, D i) (hs : ∀ a, (s a).card ≤ n)
    (hf : ∀ a b, a ≠ b → ∃ i ∈ s a, i ∈ s b ∧ f a i ≠ f b i) : #A ≤ κ := by
  classical
  induction n generalizing A with
  | zero =>
    have : Subsingleton A := by
      constructor
      intro a b
      by_contra h
      obtain ⟨i, hi, -⟩ := hf a b h
      exact (Finset.card_pos.mpr ⟨i, hi⟩).not_ge (hs a)
    exact mk_le_aleph0.trans hk
  | succ n ih =>
    rcases subsingleton_or_nontrivial A with ha | ha
    · exact mk_le_aleph0.trans hk
    obtain ⟨a, b, hab⟩ := exists_pair_ne A
    let J := Σ i : s a, D i.val
    have hj : #J ≤ κ := by
      rw [show #J = _ from mk_sigma _]
      exact (sum_le_lift_mk_mul_iSup_lift _).trans
        ((mul_le_mul' (show lift.{v} #(s a) ≤ κ from
          (show lift.{v} #(s a) ≤ ℵ₀ by simp).trans hk)
          (ciSup_le' fun i : s a ↦ hd i.val)).trans_eq
          (mul_eq_self hk))
    let S (j : J) : Set A := {c | j.1.val ∈ s c ∧ f c j.1.val = j.2}
    have he : (⋃ j, S j) = Set.univ := by
      refine eq_univ_of_forall fun c ↦ mem_iUnion.mpr ?_
      have h : ∃ i ∈ s a, i ∈ s c := by
        by_cases hc : a = c
        · obtain ⟨i, hi, -⟩ := hf a b hab
          exact ⟨i, hi, hc ▸ hi⟩
        obtain ⟨i, hi, hj, -⟩ := hf a c hc
        exact ⟨i, hi, hj⟩
      obtain ⟨i, hi, hj⟩ := h
      exact ⟨⟨⟨i, hi⟩, f c i⟩, hj, rfl⟩
    rw [← Cardinal.mk_univ, ← he]
    refine mk_union_family_le hk S hj fun j ↦
      ih (fun c : S j ↦ (s c.val).erase j.1.val) (fun c ↦ f c.val) ?_ ?_
    · intro c
      rw [Finset.card_erase_of_mem c.property.1]
      exact Nat.sub_le_iff_le_add.mpr (hs _)
    intro c d hcd
    obtain ⟨i, hi, hi', hn⟩ := hf c.val d.val (fun e ↦ hcd (Subtype.ext e))
    have hne : i ≠ j.1.val := by
      rintro rfl
      exact hn (c.property.2.trans d.property.2.symm)
    exact ⟨i, Finset.mem_erase.mpr ⟨hne, hi⟩, Finset.mem_erase.mpr ⟨hne, hi'⟩, hn⟩

theorem mk_le_of_finite_conflicts (hk : ℵ₀ ≤ κ) (hd : ∀ i, lift.{u} #(D i) ≤ κ)
    (s : A → Finset I) (f : A → ∀ i, D i)
    (hf : ∀ a b, a ≠ b → ∃ i ∈ s a, i ∈ s b ∧ f a i ≠ f b i) : #A ≤ κ := by
  let S (n : ℕ) := {a | (s a).card ≤ n}
  have he : (⋃ n, S n) = Set.univ :=
    eq_univ_of_forall fun a ↦ mem_iUnion.mpr ⟨(s a).card, Nat.le_refl (s a).card⟩
  rw [← Cardinal.mk_univ, ← he]
  exact mk_countable_union_le hk S fun n ↦ bounded_conflicts hk hd n
    (fun a : S n ↦ s a.val) (fun a ↦ f a.val) (fun a ↦ a.property)
    (fun a b h ↦ hf a.val b.val (fun e ↦ h (Subtype.ext e)))

end TopologyByExample.Cardinals
