/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCubical.Gluing
public import Mathlib.Data.Int.Interval
public import Mathlib.Order.Interval.Set.Basic
public import Mathlib.Order.Interval.Finset.Basic

/-!
# Cocycles on lattice boxes

Clamping all coordinates above a moving corner gives a discrete
contraction. Consecutive maps carry each adjacent pair to a clique,
so potentials transport along this contraction.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FixedPointIndex.Cubical

/-- The three coordinate positions. -/
abbrev Axis := Fin 3

/-- Integer coordinates, for either a vertex or the lower corner of a cell. -/
abbrev Site := Axis → ℤ

/-- Adjacency in the lattice, allowing diagonal steps and equality. -/
def Near (x y : Site) : Prop :=
  ∀ i, x i ≤ y i + 1 ∧ y i ≤ x i + 1

@[refl] theorem Near.refl (x : Site) : Near x x := by
  intro i
  omega

@[symm] theorem Near.symm {x y : Site} (h : Near x y) : Near y x :=
  fun i ↦ (h i).symm

/-- Clamp to an upper corner increasing by unit steps. -/
def clamp (l : Site) (n : ℕ) (x : Site) : Site :=
  fun i ↦ min (x i) (l i + n)

variable {l u x y : Site}

theorem Near.clamp (h : Near x y) (l : Site) {a b : ℕ}
    (hab : a ≤ b + 1) (hba : b ≤ a + 1) :
    Near (Cubical.clamp l a x) (Cubical.clamp l b y) := by
  intro i
  have := h i
  simp only [Cubical.clamp]
  omega

theorem clamp_zero (h : l ≤ x) : clamp l 0 x = l := by
  ext i
  simp only [clamp, Nat.cast_zero, add_zero, min_eq_right (h i)]

theorem clamp_mem (h : x ∈ Set.Icc l u) (n : ℕ) : clamp l n x ∈ Set.Icc l u := by
  constructor
  · intro i
    exact le_min (h.1 i) (le_add_of_nonneg_right (Int.natCast_nonneg n))
  · intro i
    exact (min_le_left _ _).trans (h.2 i)

theorem clamp_stop (l u : Site) :
    ∃ n : ℕ, ∀ x ∈ Set.Icc l u, clamp l n x = x := by
  refine ⟨Finset.univ.sup (fun i ↦ (u i - l i).toNat), fun x h ↦ ?_⟩
  ext i
  have hi := Finset.le_sup (f := fun j ↦ (u j - l j).toNat) (Finset.mem_univ i)
  apply min_eq_left
  apply (h.2 i).trans
  rw [add_comm, ← sub_le_iff_le_add]
  exact (Int.self_le_toNat _).trans (Int.ofNat_le.mpr hi)

theorem box_path {ι : Type*} {r : ι → ι → Prop}
    {f : Site → ι} (hr : ∀ a ∈ Set.Icc l u, ∀ b ∈ Set.Icc l u, Near a b → r (f a) (f b))
    (hs : ∀ ⦃i j⦄, r i j → r j i) (hx : x ∈ Set.Icc l u) (hy : y ∈ Set.Icc l u) :
    Relation.ReflTransGen r (f x) (f y) := by
  obtain ⟨n, hn⟩ := clamp_stop l u
  have hp (m : ℕ) : Relation.ReflTransGen r (f (clamp l m x)) (f (clamp l m y)) := by
    induction m with
    | zero => rw [clamp_zero hx.1, clamp_zero hy.1]
    | succ m ih =>
      exact (ih.head (hs (hr _ (clamp_mem hx _) _ (clamp_mem hx _)
        ((Near.refl x).clamp _ (by omega) (by omega))))).tail
          (hr _ (clamp_mem hy _) _ (clamp_mem hy _)
            ((Near.refl y).clamp _ (by omega) (by omega)))
  simpa only [hn x hx, hn y hy] using hp n

theorem box_potential {ι : Type*} {D : Nerve ι} {c : ι → ι → Bit}
    {f : Site → ι} (hc : D.Cycle c)
    (hr : ∀ a ∈ Set.Icc l u, ∀ b ∈ Set.Icc l u, Near a b → D.edge (f a) (f b)) :
    ∃ p : Site → Bit, ∀ a ∈ Set.Icc l u, ∀ b ∈ Set.Icc l u, Near a b →
      c (f a) (f b) = p a + p b := by
  have ih (n : ℕ) : ∃ p : Site → Bit, ∀ a ∈ Set.Icc l u, ∀ b ∈ Set.Icc l u,
      Near a b → c (f (clamp l n a)) (f (clamp l n b)) = p a + p b := by
    induction n with
    | zero =>
      refine ⟨fun _ ↦ 0, fun a ha b hb _ ↦ ?_⟩
      rw [clamp_zero ha.1, clamp_zero hb.1, hc.diag, add_zero]
    | succ n ih =>
      obtain ⟨p, hp⟩ := ih
      refine ⟨fun a ↦ p a + c (f (clamp l n a)) (f (clamp l (n + 1) a)),
        fun a ha b hb h ↦ ?_⟩
      have hm (m k : ℕ) (hm : m ≤ k + 1) (hk : k ≤ m + 1) :=
        hr _ (clamp_mem ha m) _ (clamp_mem hb k) (h.clamp l hm hk)
      have h₁ := hr _ (clamp_mem ha n) _ (clamp_mem ha (n + 1))
        ((Near.refl a).clamp _ (by omega) (by omega))
      have h₂ := hr _ (clamp_mem hb n) _ (clamp_mem hb (n + 1))
        ((Near.refl b).clamp _ (by omega) (by omega))
      have h₃ := hm (n + 1) n (by omega) (by omega)
      rw [add_add_add_comm, ← hp a ha b hb h, ← add_assoc,
        hc.symm h₁]
      have t := hc (D.symm h₁) (hm n n (by omega) (by omega)) h₃
      rw [add_comm (c (f (clamp l n a)) _) (c _ _), t, hc h₃ h₂ (hm _ _ (by omega) (by omega))]
  obtain ⟨n, hn⟩ := clamp_stop l u
  obtain ⟨p, hp⟩ := ih n
  refine ⟨p, fun a ha b hb h ↦ ?_⟩
  simpa only [hn a ha, hn b hb] using hp a ha b hb h

end TopologyByExample.FixedPointIndex.Cubical
