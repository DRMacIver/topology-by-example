/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TodorcevicPairs.Oscillation
public import Mathlib.Data.Nat.Pairing

/-!
# A strong colouring at the bounding number

The oscillation matrix theorem gives arbitrary prescribed matrices of natural colours
between two rows of a finite array. Long intervals of constant colour select a common
finite lookup table. Initial segments of the scale functions distinguish the slots.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Cardinal Order
open TopologyByExample.CardinalCharacteristics

namespace TopologyByExample.TodorcevicPairs.Scale

local notation "Γ" => BoundingIndex
attribute [local instance] regular nonempty noMax

/-- A code taking each value on arbitrarily long intervals. -/
def block (k : ℕ) : ℕ := k.unpair.2.unpair.1

theorem block_constant (m L : ℕ) : ∃ k, ∀ r ≤ L, block (r + k) = m := by
  let b := Nat.pair m (L + 1)
  refine ⟨b * b, fun r hr ↦ ?_⟩
  have hb : r < b := (Nat.lt_succ_of_le hr).trans_le (Nat.right_le_pair _ _)
  have he : r + b * b = Nat.pair r b := by rw [Nat.pair, ite_eq_left hb, Nat.add_comm]
  rw [he, block, Nat.unpair_pair]
  exact congrArg Prod.fst (Nat.unpair_pair m (L + 1))

/-- A finite table of values assigned to pairs of finite sequences of a common length. -/
abbrev Table := Σ n : ℕ, Finset ((Fin n → ℕ) × (Fin n → ℕ) × ℕ)

theorem enumerate_tables : ∃ e : ℕ → Table, Function.Surjective e := by
  have : Nonempty Table := ⟨⟨0, ∅⟩⟩
  exact exists_surjective_nat _

/-- The initial segment of the sequence at rank a. -/
def initial (n : ℕ) (a : Γ) (k : Fin n) : ℕ := f a k

/-- Consult a finite table on the initial segments of the two functions. -/
def lookup (p : Table) (a b : Γ) : ℕ := by
  classical
  exact if h : ∃ m, (initial p.1 a, initial p.1 b, m) ∈ p.2 then h.choose else 0

/-- A symmetric colouring of pairs of ranks, using the smaller rank first. -/
def color (a b : Γ) : ℕ :=
  let i := min a b
  let j := max a b
  lookup (enumerate_tables.choose (block (oscillation (f i) (f j)))) i j

theorem color_comm (a b : Γ) : color a b = color b a := by
  unfold color
  rw [min_comm, max_comm]

variable {I : Type} [Finite I] {x : Array I} {s : Set Γ}

private theorem initial_injective (z : I → Γ) (hz : Function.Injective z) :
    ∃ n, Function.Injective fun i ↦ initial n (z i) := by
  classical
  have hi (i j : I) (h : i ≠ j) : ∃ k, f (z i) k ≠ f (z j) k :=
    Function.ne_iff.mp (injective.ne (hz.ne h))
  choose! k hk using hi
  obtain ⟨n, hn⟩ := (finite_range fun p : I × I ↦ k p.1 p.2).bddAbove
  refine ⟨n + 1, fun i j he ↦ by_contra fun h ↦ hk i j h ?_⟩
  exact congrFun he ⟨k i j, Nat.lt_succ_of_le (hn (mem_range_self (i, j)))⟩

private theorem fixed_prefixes (hs : IsCofinal s) (hi : ∀ a ∈ s, Function.Injective (x a)) :
    ∃ t ⊆ s, IsCofinal t ∧ ∃ (n : ℕ) (v : I → Fin n → ℕ), Function.Injective v ∧
      ∀ a ∈ t, ∀ i, initial n (x a i) = v i := by
  let P (a : Γ) (p : Σ n : ℕ, I → Fin n → ℕ) :=
    Function.Injective p.2 ∧ record x a p.1 = p.2
  have hp (a : Γ) (ha : a ∈ s) : ∃ p, P a p := by
    obtain ⟨n, hn⟩ := initial_injective _ (hi a ha)
    exact ⟨⟨n, record x a n⟩, hn, rfl⟩
  obtain ⟨p, hp⟩ := concentrate hs (mk_le_aleph0.trans_lt uncountable_cof) P hp
  obtain ⟨a, ha, _⟩ := hp (Classical.arbitrary Γ)
  refine ⟨_, ?_, hp, p.1, p.2, ha.2.1, fun _ hb i ↦ congrFun hb.2.2 i⟩
  exact fun _ ha ↦ ha.1

private theorem table_for {n : ℕ} {v : I → Fin n → ℕ} (hv : Function.Injective v)
    (u : I → I → ℕ) :
    ∃ p : Table, ∀ a b i j, initial n a = v i → initial n b = v j →
      lookup p a b = u i j := by
  classical
  let g (p : I × I) := (v p.1, v p.2, u p.1 p.2)
  let F := (finite_range g).toFinset
  refine ⟨⟨n, F⟩, fun a b i j ha hb ↦ ?_⟩
  have hm : (initial n a, initial n b, u i j) ∈ F := by
    simp only [ha, hb, F, Set.Finite.mem_toFinset]
    exact mem_range_self (i, j)
  unfold lookup
  split
  · rename_i h
    let m := h.choose
    have hmem : (initial n a, initial n b, m) ∈ F := h.choose_spec
    simp only [ha, hb, F, Set.Finite.mem_toFinset] at hmem
    obtain ⟨⟨i', j'⟩, he⟩ := hmem
    have hi := hv (show v i' = v i from congrArg Prod.fst he)
    have hj := hv (show v j' = v j from congrArg (fun p ↦ p.2.1) he)
    subst i' j'
    exact (congrArg (fun p ↦ p.2.2) he).symm
  · rename_i h
    exact absurd ⟨_, hm⟩ h

/-- Every finite matrix is realised between two rows of any cofinal family of injective
tuples whose coordinates tend to infinity. -/
theorem color_matrix (hs : IsCofinal s) (hx : Escapes s x)
    (hi : ∀ a ∈ s, Function.Injective (x a)) (u : I → I → ℕ) :
    ∃ a ∈ s, ∃ b ∈ s, (∀ i j, x a i < x b j) ∧
      ∀ i j, color (x a i) (x b j) = u i j := by
  obtain ⟨t, hts, ht, n, v, hv, he⟩ := fixed_prefixes hs hi
  obtain ⟨p, hp⟩ := table_for hv u
  obtain ⟨m, hm⟩ := enumerate_tables.choose_spec p
  obtain ⟨h, h'⟩ := oscillation_matrix ht (hx.mono hts)
  obtain ⟨L, hL⟩ := (finite_range fun q : I × I ↦ h q.1 q.2).bddAbove
  obtain ⟨k, hk⟩ := block_constant m L
  obtain ⟨a, ha, b, hb, hab, ho⟩ := h' k
  refine ⟨a, hts ha, b, hts hb, hab, fun i j ↦ ?_⟩
  have hl : h i j ≤ L := hL (mem_range_self (i, j))
  simp only [color, min_eq_left (hab i j).le, max_eq_right (hab i j).le, ho, hk _ hl, hm]
  exact hp _ _ i j (he a ha i) (he b hb j)

end TopologyByExample.TodorcevicPairs.Scale
