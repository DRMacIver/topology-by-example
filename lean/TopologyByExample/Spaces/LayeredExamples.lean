/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LayeredClassification
public import TopologyByExample.Spaces.LayeredCompactOpen

/-!
# Uncountable symmetry groups of layered metric networks

For nontrivial G all binary sequences can be encoded by translations.
An element of infinite order gives a translation of infinite order on
all layers, and singleton layers supply common fixed points.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology TopologicalSpace Equiv unitInterval

namespace TopologyByExample.LayeredSquares

variable (G : Type) (n : ℕ) [Group G] [Countable G]

theorem compactOpen : CompactOpenHomeoGroup (Space G n) := by
  apply (graph G n).compactOpen_of_symmetries rfl
  intro h
  obtain ⟨a, rfl⟩ := shift_surjective G n h
  exact ⟨symmetry G n a, rfl⟩

theorem fixed : HomeomorphismFixedPointProperty (Space G 1) := by
  constructor
  intro h
  obtain ⟨a, rfl⟩ := shift_surjective G 1 h
  exact ⟨_, (symmetry G 1 a).act_vertex (.inr 0)⟩

theorem free [Nontrivial G] : ¬HomeomorphismFixedPointProperty (Space G 0) := by
  let P := graph G 0
  obtain ⟨a, ha⟩ := exists_ne (1 : G)
  let b := symmetry G 0 (fun _ ↦ a)
  have hv (v : Nodes G 0) : b.nodes v ≠ v := by
    rcases v with ⟨i, g⟩ | e
    · intro he
      have h : (i, a * g) = (i, g) := Sum.inl.inj he
      exact ha (mul_right_cancel ((Prod.mk.inj h).2.trans (one_mul _).symm))
    exact Fin.elim0 e
  intro h
  obtain ⟨z, hz⟩ := h.out b.act
  by_cases hm : z ∈ range P.vertex
  · obtain ⟨v, rfl⟩ := hm
    rw [Cayley.Plan.Symmetry.act_vertex] at hz
    exact hv v (P.vertex_injective hz)
  obtain ⟨e, he⟩ := P.cover hm
  rw [P.strip_eq] at he
  obtain ⟨x, hx, rfl⟩ := he
  rw [Cayley.Plan.Symmetry.act_put] at hz
  have hn : e ≠ b.edges e := fun hh ↦ hv (P.src e) ((b.src e).trans (congrArg P.src hh.symm))
  exact (P.signal_ne e x).mpr hx
    ((congrArg (P.signal e) hz.symm).trans (P.signal_other _ _ hn x))

theorem uncountable [Nontrivial G] : ¬CountableHomeomorphismGroup (Space G n) := by
  classical
  rintro ⟨h⟩
  obtain ⟨a, b, hab⟩ := exists_pair_ne G
  let f (s : Set ℕ) (i : ℕ) := if i ∈ s then a else b
  have hi : Injective f := by
    intro s t he
    ext i
    have test (v : Set ℕ) : f v i = a ↔ i ∈ v := by
      by_cases hv : i ∈ v <;> simp [f, hv, Ne.symm hab]
    rw [← test s, ← test t, he]
  have : Uncountable (Set ℕ) := by
    rw [← Cardinal.aleph0_lt_mk_iff, Cardinal.mk_set, Cardinal.mk_nat]
    exact Cardinal.cantor _
  exact not_countable ((shift_injective G n).comp hi).countable

theorem infinite [Nontrivial G] : ¬FiniteHomeomorphismGroup (Space G n) := by
  rintro ⟨h⟩
  exact uncountable G n ⟨inferInstance⟩

theorem abelian (hm : ∀ g h : G, g * h = h * g) :
    AbelianHomeomorphismGroup (Space G n) := by
  constructor
  intro f g
  obtain ⟨a, rfl⟩ := shift_surjective G n f
  obtain ⟨b, rfl⟩ := shift_surjective G n g
  rw [← shift_mul, ← shift_mul]
  exact congrArg _ (funext fun i ↦ hm (b i) (a i))

theorem nonabelian (hm : ∃ g h : G, g * h ≠ h * g) :
    ¬AbelianHomeomorphismGroup (Space G n) := by
  intro h
  obtain ⟨a, b, hn⟩ := hm
  let p : ℕ → G := fun _ ↦ a
  let q : ℕ → G := fun _ ↦ b
  have he : p * q = q * p := by
    apply shift_injective G n
    rw [shift_mul, shift_mul, h.out]
  exact hn (congrFun he 0)

theorem shift_pow (a : ℕ → G) (k : ℕ) (x : Space G n) :
    shift G n (a ^ k) x = (shift G n a : Space G n → Space G n)^[k] x := by
  induction k with
  | zero => rw [pow_zero, shift_one, iterate_zero_apply]; rfl
  | succ k ih => rw [pow_succ', shift_mul, Homeomorph.trans_apply, ih, iterate_succ_apply']

theorem nontorsion (ht : Cayley.AperiodicElement G) :
    ¬TorsionHomeomorphismGroup (Space G n) := by
  intro h
  obtain ⟨a, ha⟩ := ht
  let p : ℕ → G := fun _ ↦ a
  obtain ⟨k, hk, he⟩ := h.out (shift G n p)
  have hh : p ^ k = 1 := by
    apply shift_injective G n
    exact Homeomorph.ext fun z ↦ by rw [shift_pow, he, shift_one]; rfl
  exact ha k hk (congrFun hh 0)

/-- The order-two group as a multiplicative group. -/
abbrev Pair := Multiplicative (ZMod 2)

theorem torsion : TorsionHomeomorphismGroup (Space Pair n) := by
  constructor
  intro h
  obtain ⟨a, rfl⟩ := shift_surjective Pair n h
  have he : a ^ 2 = 1 := by
    funext i
    exact (by decide : ∀ x : Pair, x ^ 2 = 1) (a i)
  exact ⟨2, by decide, funext fun z ↦ by rw [← shift_pow, he, shift_one]; rfl⟩

end TopologyByExample.LayeredSquares
