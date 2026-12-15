/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.ClassicSix
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Accumulation nodes for infinite families of branches

Take a well-ordered set of coordinates and binary branches. At each step
retain an infinite half at the first coordinate where the current family
splits. The successive common prefixes give a node. The original family
approximates that node arbitrarily well even after excluding all branches
that extend the node.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Cardinal

namespace TopologyByExample.Cardinals.NodeTree

/-- A binary map on a countably generated nonempty initial segment, padded
by zeros. Neither the generating sequence nor any extension is part of its data. -/
@[ext]
structure Node (I : Type) [LinearOrder I] where
  /-- The initial segment. -/
  dom : Set I
  /-- The padded binary map. -/
  bits : I → Bool
  /-- Countably many principal initial segments exhaust the domain. -/
  generated : ∃ s : ℕ → I, ∀ i, i ∈ dom ↔ ∃ n, i ≤ s n
  /-- The values outside the domain are fixed. -/
  pad : ∀ i, i ∉ dom → bits i = false

variable {I : Type} [LinearOrder I]

/-- Choose countably many cutoffs generating the node's domain. -/
def Node.cut (p : Node I) : ℕ → I := p.generated.choose

theorem Node.mem_iff (p : Node I) (i : I) : i ∈ p.dom ↔ ∃ n, i ≤ p.cut n :=
  p.generated.choose_spec i

theorem Node.cut_mem (p : Node I) (n : ℕ) : p.cut n ∈ p.dom :=
  (p.mem_iff _).mpr ⟨n, le_rfl⟩

theorem Node.mem_of_le (p : Node I) {i j : I} (hi : i ∈ p.dom) (hj : j ≤ i) : j ∈ p.dom := by
  obtain ⟨n, hn⟩ := (p.mem_iff _).mp hi
  exact (p.mem_iff _).mpr ⟨n, hj.trans hn⟩

/-- A branch agreeing through the indicated cutoff but failing to extend the node. -/
def Near (p : Node I) (i : I) (b : I → Bool) : Prop :=
  (∀ j ≤ i, b j = p.bits j) ∧ ∃ j ∈ p.dom, b j ≠ p.bits j

theorem Near.mono {p : Node I} {i j : I} {b : I → Bool} (h : Near p i b)
    (hj : j ≤ i) : Near p j b :=
  ⟨fun a ha ↦ h.1 a (ha.trans hj), h.2⟩

section Splitting

variable [WellFoundedLT I]

private abbrev Family (I : Type) := {S : Set (I → Bool) // S.Infinite}

/-- Retain an infinite subfamily agreeing through the first splitting coordinate. -/
private theorem exists_step (S : Family I) :
    ∃ (i : I) (T : Family I), T.val ⊆ S.val ∧
      (∀ x ∈ T.val, ∀ y ∈ T.val, ∀ j ≤ i, x j = y j) ∧
      ∃ x ∈ S.val, ∃ y ∈ S.val, x i ≠ y i := by
  let R := {i : I | ∃ x ∈ S.val, ∃ y ∈ S.val, x i ≠ y i}
  have hn : R.Nonempty := by
    obtain ⟨x, hx, y, hy, hxy⟩ := S.property.nontrivial
    obtain ⟨i, hi⟩ := Function.ne_iff.mp hxy
    exact ⟨i, x, hx, y, hy, hi⟩
  let i := WellFounded.min wellFounded_lt R hn
  have h : ∃ v : Bool, {x ∈ S.val | x i = v}.Infinite := by
    have he : S.val = {x ∈ S.val | x i = true} ∪ {x ∈ S.val | x i = false} := by
      ext x
      cases hx : x i <;> simp [hx]
    rcases infinite_union.mp (he ▸ S.property : (_ ∪ _ : Set (I → Bool)).Infinite) with h | h
    · exact ⟨true, h⟩
    · exact ⟨false, h⟩
  obtain ⟨v, hv⟩ := h
  refine ⟨i, ⟨_, hv⟩, fun _ hx ↦ hx.1, ?_, WellFounded.min_mem wellFounded_lt R hn⟩
  intro x hx y hy j hj
  rcases hj.eq_or_lt with rfl | hj
  · exact hx.2.trans hy.2.symm
  · exact of_not_not fun hne ↦
      WellFounded.not_lt_min wellFounded_lt R (show j ∈ R from ⟨x, hx.1, y, hy.1, hne⟩) hj

/-- Every infinite set of full branches meets every basic neighbourhood of some node. -/
theorem exists_accumulation_node {S : Set (I → Bool)} (hS : S.Infinite) :
    ∃ p : Node I, ∀ i ∈ p.dom, ∃ b ∈ S, Near p i b := by
  classical
  choose idx next hsub hagree hsplit using exists_step (I := I)
  let T : ℕ → Family I := Nat.rec ⟨S, hS⟩ fun _ t ↦ next t
  let s (n : ℕ) := idx (T n)
  have hdec : Antitone (fun n ↦ (T n).val) :=
    antitone_nat_of_succ_le fun n ↦ hsub (T n)
  have hbits (i : I) : ∃ v : Bool, ∀ n, i ≤ s n → ∀ b ∈ (T (n + 1)).val, b i = v := by
    by_cases hi : ∃ n, i ≤ s n
    · obtain ⟨n, hin⟩ := hi
      obtain ⟨x, hx⟩ := (T (n + 1)).property.nonempty
      refine ⟨x i, fun m him b hb ↦ ?_⟩
      rcases le_total n m with h | h
      · exact hagree (T n) b (hdec (Nat.succ_le_succ h) hb) x hx i hin
      · exact hagree (T m) b hb x (hdec (Nat.succ_le_succ h) hx) i him
    · exact ⟨false, fun n hin ↦ (hi ⟨n, hin⟩).elim⟩
  choose bits hbits' using hbits
  let R := {i | ∃ n, i ≤ s n}
  let p : Node I := ⟨R, fun i ↦ if i ∈ R then bits i else false, ⟨s, fun _ ↦ Iff.rfl⟩,
    fun _ hi ↦ ite_eq_right hi⟩
  refine ⟨p, ?_⟩
  rintro i ⟨n, hin⟩
  have hnear (b) (hb : b ∈ (T (n + 1)).val) : ∀ j ≤ i, b j = p.bits j := by
    intro j hji
    have hj : j ∈ R := ⟨n, hji.trans hin⟩
    exact (hbits' j n (hji.trans hin) b hb).trans (ite_eq_left hj).symm
  obtain ⟨x, hx, y, hy, hne⟩ := hsplit (T (n + 1))
  have hmem : s (n + 1) ∈ p.dom := ⟨n + 1, le_rfl⟩
  have hsubS : (T (n + 1)).val ⊆ S := hdec (Nat.zero_le (n + 1))
  by_cases h : x (s (n + 1)) = p.bits (s (n + 1))
  · exact ⟨y, hsubS hy, hnear y hy, _, hmem, fun he ↦ hne (h.trans he.symm)⟩
  · exact ⟨x, hsubS hx, hnear x hx, _, hmem, h⟩

end Splitting

assert_standard_axioms exists_accumulation_node

end TopologyByExample.Cardinals.NodeTree
