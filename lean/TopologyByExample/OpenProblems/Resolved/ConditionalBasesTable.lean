/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.ConditionalBasesPairs
public import Mathlib.Data.Nat.Factorial.Basic
public import Mathlib.Logic.Equiv.Finset
public import Mathlib.Data.Finset.Sort
public import Mathlib.Data.Finset.Sigma
public import Mathlib.Data.Finset.Prod
public import Mathlib.Data.Finset.Lattice.Fold

/-!
# Coding finite histories by triple colours

This is a block variant of the argument of J. López-Abad and S. Todorcevic,
*Positional graphs and conditional structure of weakly null sequences*, §§4–5.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the
direction of Deklan Webster.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Resolved.Positional


open Finset

variable {I : Type}

/-- Each block carries a label which determines its size. -/
abbrev Block (I : Type) := ℕ × Finset I

/-- The square root of half the support size. -/
def radius (n : ℕ) : ℕ := (n + 1).factorial ^ 2

/-- The part of a history preceding label n. -/
def earlier (S : Finset (Block I)) (n : ℕ) := S.filter fun A => A.1 < n

variable (P : Paint I)

/-- Five labels followed by three colours. -/
abbrev Entry := ℕ × ℕ × ℕ × ℕ × ℕ × ℕ × ℕ × ℕ

/-- A point together with its block. -/
abbrev Point (I : Type) := Σ _ : Block I, I

/-- Encoded data on five points. -/
def recordRow (a b c d e : Point I) : Entry :=
  (a.1.1, b.1.1, c.1.1, d.1.1, e.1.1, P.f a.2 b.2 c.2,
    P.f b.2 d.2 e.2, P.f c.2 d.2 e.2)

open Classical in
/-- The full table of colour data. -/
def table (S : Finset (Block I)) : Finset Entry :=
  let t := S.sigma Prod.snd
  (t ×ˢ t ×ˢ t ×ˢ t ×ˢ t).image fun (a, b, c, d, e) => recordRow P a b c d e

/-- The next scale records the final length and the finite table, and exceeds all old labels. -/
def tag (k : ℕ) (S : Finset (Block I)) : ℕ :=
  Nat.pair (S.sup Prod.fst + 1) (Nat.pair k (Encodable.encode (table P S)))

/-- The length never exceeds a scale. -/
theorem length_le_tag (k : ℕ) (S : Finset (Block I)) : k ≤ tag P k S :=
  (Nat.left_le_pair _ _).trans (Nat.right_le_pair _ _)

/-- Labels strictly increase during construction. -/
theorem lt_tag (k : ℕ) {S : Finset (Block I)} {A : Block I} (ha : A ∈ S) :
    A.1 < tag P k S :=
  (Nat.succ_le_succ (le_sup (f := Prod.fst) ha)).trans (Nat.left_le_pair _ _)

/-- Conditions on a prefix of a family of planned length k. -/
structure Special (k : ℕ) (S : Finset (Block I)) : Prop where
  /-- One block at each scale. -/
  unique : Set.InjOn Prod.fst (S : Set (Block I))
  /-- Distinct blocks have disjoint supports. -/
  apart : ∀ A ∈ S, ∀ B ∈ S, A ≠ B → Disjoint A.2 B.2
  /-- The scale determines the size. -/
  size : ∀ A ∈ S, A.2.card = 2 * radius A.1 ^ 2
  /-- Each block codes the earlier blocks. -/
  code : ∀ A ∈ S, A.1 = tag P k (earlier S A.1)
  /-- Admissibility and separation of minima. -/
  triple : ∀ A ∈ S, ∀ B ∈ S, ∀ C ∈ S, A.1 < B.1 → B.1 < C.1 → Good P A.2 B.2 C.2

variable {P} {S T : Finset (Block I)} {k d : ℕ}

/-- A completed family has at most as many terms as the label of any of its blocks. -/
theorem Special.bound (h : Special P k S) {A : Block I} (a : A ∈ S) : k ≤ A.1 :=
  (length_le_tag P k _).trans_eq (h.code A a).symm

private theorem transfer (t : Special P d T) {n : ℕ}
    (eq : table P (earlier S n) = table P (earlier T n))
    {A B C D E A' B' C' D' E' : Block I}
    (a : A ∈ S) (b : B ∈ S) (c : C ∈ S) (u : D ∈ S) (v : E ∈ S)
    (a' : A' ∈ T) (b' : B' ∈ T) (c' : C' ∈ T) (u' : D' ∈ T) (v' : E' ∈ T)
    (ea : A.1 = A'.1) (eb : B.1 = B'.1) (ec : C.1 = C'.1)
    (ed : D.1 = D'.1) (ee : E.1 = E'.1)
    (ab : A.1 < B.1) (bc : B.1 < C.1) (cd : C.1 < D.1)
    (de : D.1 < E.1) (en : E.1 < n)
    {x y z w r : I} (hx : x ∈ A.2) (hy : y ∈ B.2) (hz : z ∈ C.2)
    (hw : w ∈ D.2) (hr : r ∈ E.2) :
    ∃ x' ∈ A'.2, ∃ y' ∈ B'.2, ∃ z' ∈ C'.2, ∃ w' ∈ D'.2, ∃ r' ∈ E'.2,
      P.f x' y' z' = P.f x y z ∧ P.f y' w' r' = P.f y w r ∧ P.f z' w' r' = P.f z w r := by
  classical
  have row : recordRow P ⟨A, x⟩ ⟨B, y⟩ ⟨C, z⟩ ⟨D, w⟩ ⟨E, r⟩ ∈ table P (earlier S n) := by
    refine mem_image.mpr ⟨(⟨A, x⟩, ⟨B, y⟩, ⟨C, z⟩, ⟨D, w⟩, ⟨E, r⟩), ?_, rfl⟩
    simp only [mem_product, mem_sigma, earlier, mem_filter]
    exact ⟨⟨⟨a, by omega⟩, hx⟩, ⟨⟨b, by omega⟩, hy⟩, ⟨⟨c, by omega⟩, hz⟩,
      ⟨⟨u, by omega⟩, hw⟩, ⟨⟨v, en⟩, hr⟩⟩
  rw [eq] at row
  obtain ⟨⟨⟨F, i⟩, ⟨G, j⟩, ⟨H, l⟩, ⟨K, m⟩, ⟨L, o⟩⟩, hmem, hcol⟩ := mem_image.mp row
  simp only [mem_product, mem_sigma, earlier, mem_filter] at hmem
  simp only [recordRow, Prod.mk.injEq] at hcol
  obtain ⟨⟨⟨f, _⟩, hi⟩, ⟨⟨g, _⟩, hj⟩, ⟨⟨h, _⟩, hl⟩, ⟨⟨p, _⟩, hm⟩, ⟨⟨q, _⟩, ho⟩⟩ := hmem
  obtain ⟨e1, e2, e3, e4, e5, rest⟩ := hcol
  have := t.unique f a' (e1.trans ea)
  subst F
  have := t.unique g b' (e2.trans eb)
  subst G
  have := t.unique h c' (e3.trans ec)
  subst H
  have := t.unique p u' (e4.trans ed)
  subst K
  have := t.unique q v' (e5.trans ee)
  subst L
  exact ⟨i, hi, j, hj, l, hl, m, hm, o, ho, rest⟩

/-- A same-scale interaction not ruled out by disjointness or exact cancellation. -/
def Active (T : Finset (Block I)) (A : Block I) : Prop :=
  ∃ B ∈ T, A.1 = B.1 ∧ A ≠ B ∧ ∃ i ∈ A.2, i ∈ B.2

open Classical in
/-- Blocks which can give a nonzero contribution at equal scale. -/
def activeSet (S T : Finset (Block I)) := S.filter (Active T)

/-- Membership criterion for the exceptional set. -/
theorem mem_activeSet {A : Block I} : A ∈ activeSet S T ↔ A ∈ S ∧ Active T A := by
  classical
  exact mem_filter

private theorem recover (s : Special P k S) (t : Special P d T)
    {A B C D E F : Block I}
    (ha : A ∈ activeSet S T) (hb : B ∈ activeSet S T) (hc : C ∈ activeSet S T)
    (hd : D ∈ activeSet S T) (he : E ∈ activeSet S T) (hf : F ∈ activeSet S T)
    (ab : A.1 < B.1) (bc : B.1 < C.1) (cd : C.1 < D.1)
    (de : D.1 < E.1) (ef : E.1 < F.1) : False := by
  obtain ⟨a, A', a', ea, ne, _⟩ := mem_activeSet.mp ha
  obtain ⟨b, B', b', eb, _, y, hy, hy'⟩ := mem_activeSet.mp hb
  obtain ⟨c, C', c', ec, _, z, hz, hz'⟩ := mem_activeSet.mp hc
  obtain ⟨u, D', u', ed, _, w, hw, hw'⟩ := mem_activeSet.mp hd
  obtain ⟨v, E', v', ee, _, r, hr, hr'⟩ := mem_activeSet.mp he
  obtain ⟨f, F', f', eq, _⟩ := mem_activeSet.mp hf
  have code := (s.code F f).symm.trans (eq.trans (t.code F' f'))
  rw [← eq] at code
  simp only [tag, Nat.pair_eq_pair, Encodable.encode_inj] at code
  have sub : A.2 ⊆ A'.2 := by
    intro x hx
    obtain ⟨i, hi, j, hj, l, hl, m, hm, o, ho, ex, ey, ez⟩ :=
      transfer t code.2.2 a b c u v a' b' c' u' v' ea eb ec ed ee ab bc cd de ef hx hy hz hw hr
    have h1 := t.triple _ b' _ u' _ v' (by omega) (by omega)
    have h2 := t.triple _ c' _ u' _ v' (by omega) (by omega)
    have jy := h1.2 j hj y hy' m hm w hw' o ho r hr' ey
    have lz := h2.2 l hl z hz' m hm w hw' o ho r hr' ez
    subst j l
    have h3 := t.triple _ a' _ b' _ c' (by omega) (by omega)
    have ix := P.decode (h3.1 i hi y hj z hl)
      ((s.triple _ a _ b _ c ab bc).1 x hx y hy z hz) ex
    exact ix ▸ hi
  exact ne (Prod.ext ea (eq_of_subset_of_card_le sub (by rw [s.size _ a, t.size _ a', ea])))

/-- A sixth matching label would decode the first block from four common witnesses. -/
theorem active_le (s : Special P k S) (t : Special P d T) : (activeSet S T).card ≤ 5 := by
  let R := activeSet S T
  let L := R.image Prod.fst
  have h : L.card = R.card :=
    card_image_of_injOn (s.unique.mono fun _ hx => (mem_activeSet.mp hx).1)
  change R.card ≤ 5
  by_contra! high
  have big : 6 ≤ L.card := by omega
  let j : Fin 6 ↪o ℕ := (Fin.castLEOrderEmb big).trans (L.orderEmbOfFin rfl)
  have member (i : Fin 6) : ∃ A ∈ R, A.1 = j i :=
    mem_image.mp (L.orderEmbOfFin_mem rfl (Fin.castLE big i))
  choose A hA eA using member
  have lt {i l : Fin 6} (il : i < l) : (A i).1 < (A l).1 := by
    rw [eA, eA]
    exact j.strictMono il
  exact recover s t (hA 0) (hA 1) (hA 2) (hA 3) (hA 4) (hA 5)
    (lt (by decide)) (lt (by decide)) (lt (by decide)) (lt (by decide)) (lt (by decide))

end TopologyByExample.OpenProblems.Resolved.Positional

