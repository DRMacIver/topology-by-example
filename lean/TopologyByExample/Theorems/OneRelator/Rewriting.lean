/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Data.Set.Finite.Lemmas
public import TopologyByExample.Theorems.OneRelator.Support
import Mathlib.Tactic.Group

/-!
# Rewriting by a generator of exponent sum zero

First identify the kernel of the exponent sum with a free group indexed
by the remaining generators and integral levels. Then choose an interval
of levels supporting a shorter relation, with an essential generator at
both extremes.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OneRelator

/-! ## Magnus rewriting by scanning from the right

The kernel of one exponent sum in a free group has a basis indexed by
the other generators and the integers. Scanning a word from right to left
in these coordinates uses no more letters than its non-distinguished letters,
even after each generator is modified by a power of the distinguished one.
-/

section

open Set Function
open FreeGroup hiding map_one map_inv map_mul map

universe u

variable {I : Type u} (t : I)

/-- The other columns. -/
abbrev Col (t : I) := {i : I // i ≠ t}

/-- A basis for the kernel of one exponent sum. -/
abbrev Level (t : I) := Col t × ℤ

/-- The substitution from the level basis. -/
def decode : FreeGroup (Level t) →* FreeGroup I :=
  FreeGroup.lift fun p ↦ of t ^ p.2 * of p.1.val * (of t ^ p.2)⁻¹

@[simp] theorem decode_of (p : Level t) :
    decode t (of p) = of t ^ p.2 * of p.1.val * (of t ^ p.2)⁻¹ :=
  lift_apply_of

/-- A scan state has the form tⁿ L(w). -/
abbrev State (t : I) := ℤ × FreeGroup (Level t)

/-- Left multiplication by the distinguished letter. -/
def tick : Equiv.Perm (State t) where
  toFun s := (s.1 + 1, s.2)
  invFun s := (s.1 - 1, s.2)
  left_inv s := by simp
  right_inv s := by simp

/-- Left multiplication by a different letter. -/
def enter (j : Col t) : Equiv.Perm (State t) where
  toFun s := (s.1, of (j, -s.1) * s.2)
  invFun s := (s.1, (of (j, -s.1))⁻¹ * s.2)
  left_inv s := by simp
  right_inv s := by simp

open Classical in
/-- A free group action performing the scan from right to left. -/
def scan : FreeGroup I →* Equiv.Perm (State t) :=
  FreeGroup.lift fun j ↦ if h : j = t then tick t else enter t ⟨j, h⟩

private theorem scan_self : scan t (of t) = tick t := by simp [scan]

private theorem scan_ne {j : I} (h : j ≠ t) :
    scan t (of j) = enter t ⟨j, h⟩ := by simp [scan, h]

theorem scan_pow (n : ℤ) (s : State t) :
    scan t (of t ^ n) s = (s.1 + n, s.2) := by
  induction n using Int.induction_on with
  | zero => simp
  | succ n ih =>
    conv_lhs => rw [add_comm (n : ℤ), zpow_add, zpow_one]
    rw [map_mul, Equiv.Perm.mul_apply, ih, scan_self]
    exact Prod.ext (add_assoc ..) rfl
  | pred n ih =>
    conv_lhs => rw [sub_eq_add_neg, add_comm (-(n : ℤ)), zpow_add, zpow_neg_one]
    rw [map_mul, Equiv.Perm.mul_apply, ih, map_inv, scan_self]
    exact Prod.ext (add_sub_assoc ..) rfl

theorem scan_decode (w : FreeGroup (Level t)) (z : FreeGroup (Level t)) :
    scan t (decode t w) (0, z) = (0, w * z) := by
  induction w generalizing z with
  | one => simp
  | of a =>
    obtain ⟨i, k⟩ := a
    rw [decode_of, ← zpow_neg, map_mul, map_mul, Equiv.Perm.mul_apply, Equiv.Perm.mul_apply,
      scan_pow, scan_ne t i.property]
    rw [scan_pow]
    simp [enter]
  | inv_of a ih =>
    rw [map_inv, map_inv]
    exact (Equiv.symm_apply_eq _).mpr (by rw [ih, mul_inv_cancel_left])
  | mul x y hx hy =>
    rw [map_mul, map_mul, Equiv.Perm.mul_apply, hy, hx, mul_assoc]

theorem decode_injective : Injective (decode t) := by
  intro x y h
  have he := congrArg (fun z ↦ scan t z (0, 1)) h
  simpa only [scan_decode, mul_one, Prod.mk.injEq, true_and] using he

private def joinState (s : State t) := of t ^ s.1 * decode t s.2

private theorem scan_exact (x : FreeGroup I) (s : State t) :
    joinState t (scan t x s) = x * joinState t s := by
  induction x generalizing s with
  | one => simp
  | of i =>
    by_cases hi : i = t
    · subst i
      rw [scan_self]
      change of t ^ (s.1 + 1) * decode t s.2 = of t * (of t ^ s.1 * decode t s.2)
      rw [add_comm, zpow_add, zpow_one, mul_assoc]
    rw [scan_ne t hi]
    simp only [joinState, enter, Equiv.coe_fn_mk, map_mul, decode_of, zpow_neg]
    group
  | inv_of a ih =>
    symm
    rw [map_inv, inv_mul_eq_iff_eq_mul, ← ih,
      ← Equiv.Perm.mul_apply, mul_inv_cancel, Equiv.Perm.one_apply]
  | mul x y hx hy =>
    rw [map_mul, Equiv.Perm.mul_apply, hx, hy, mul_assoc]

theorem expSum_decode (w : FreeGroup (Level t)) : expSum t (decode t w) = 0 := by
  induction w with
  | one => simp
  | of i => rw [decode_of, expSum_conj, expSum_ne i.1.property]
  | inv_of _ h => rw [map_inv, expSum_inv, h, neg_zero]
  | mul _ _ h₁ h₂ => simp [h₁, h₂]

theorem decode_scan {x : FreeGroup I} (hx : expSum t x = 0) :
    decode t (scan t x (0, 1)).2 = x := by
  have he := scan_exact t x (0, 1)
  simp only [joinState, zpow_zero, map_one, mul_one] at he
  have hs := congrArg (expSum t) he
  simp only [expSum_mul, expSum_zpow, expSum_self, expSum_decode, hx, mul_one, add_zero] at hs
  rwa [hs, zpow_zero, one_mul] at he

open Classical in
/-- Right-multiply each of the other generators by any power of t and send
t to any power of itself. -/
def spread (q : I → ℤ) : FreeGroup I →* FreeGroup I :=
  FreeGroup.lift fun i ↦ if i = t then of t ^ q t else of i * of t ^ q i

@[simp] theorem spread_self (q : I → ℤ) : spread t q (of t) = of t ^ q t := by
  simp [spread]

theorem spread_ne {j : I} (h : j ≠ t) (q : I → ℤ) :
    spread t q (of j) = of j * of t ^ q j := by simp [spread, h]

open Classical in
theorem spread_id : spread t (fun j ↦ if j = t then 1 else 0) = MonoidHom.id _ := by
  refine FreeGroup.ext_hom _ _ fun i ↦ ?_
  by_cases hi : i = t <;> simp [spread, hi]

private theorem len_enter (j : Col t) (b : Bool) (s : State t) :
    len ((cond b (enter t j) (enter t j)⁻¹) s).2 ≤ 1 + len s.2 := by
  classical
  cases b
  · change len ((of (j, -s.1))⁻¹ * s.2) ≤ _
    exact (len_mul_le _ _).trans (by simp [len, toWord_inv, invRev_length])
  · change len (of (j, -s.1) * s.2) ≤ _
    exact (len_mul_le _ _).trans (by simp [len])

open Classical in
private theorem scan_letter (q : I → ℤ) (a : I × Bool) (s : State t) (b : Bool) :
    len (scan t (spread t q (FreeGroup.mk [a])) s).2 +
      [a].count (t, b) ≤ 1 + len s.2 := by
  rcases a with ⟨j, d⟩
  by_cases hj : j = t
  · subst j
    have hc : [(t, d)].count (t, b) ≤ 1 := List.count_le_length ..
    cases d
    · rw [mk_eq_inv_of, map_inv, spread_self, ← zpow_neg, scan_pow]
      exact (Nat.add_le_add_left hc _).trans_eq (Nat.add_comm ..)
    · rw [mk_eq_of, spread_self, scan_pow]
      exact (Nat.add_le_add_left hc _).trans_eq (Nat.add_comm ..)
  rw [List.count_eq_zero.mpr (by simp [Ne.symm hj]), add_zero]
  cases d
  · rw [mk_eq_inv_of, map_inv, spread_ne t hj, mul_inv_rev, map_mul, Equiv.Perm.mul_apply,
      ← zpow_neg, scan_pow, map_inv, scan_ne t hj]
    exact len_enter t ⟨j, hj⟩ false s
  · rw [mk_eq_of, spread_ne t hj, map_mul, Equiv.Perm.mul_apply, scan_pow, scan_ne t hj]
    exact len_enter t ⟨j, hj⟩ true (s.1 + q j, s.2)

open Classical in
private theorem scan_list (q : I → ℤ) (L : List (I × Bool)) (b : Bool) :
    len (scan t (spread t q (FreeGroup.mk L)) (0, 1)).2 + L.count (t, b) ≤ L.length := by
  induction L with
  | nil => rw [← one_eq_mk]; simp [len]
  | cons a L ih =>
    have h := scan_letter t q a (scan t (spread t q (FreeGroup.mk L)) (0, 1)) b
    rw [show FreeGroup.mk (a :: L) = FreeGroup.mk [a] * FreeGroup.mk L from rfl,
      map_mul, map_mul, Equiv.Perm.mul_apply, List.length_cons,
      show (a :: L).count (t, b) = [a].count (t, b) + L.count (t, b) from
        List.count_append (l₁ := [a]) (l₂ := L)]
    omega

/-- After the scan the word is strictly shorter whenever t occurs in the
original reduced word. -/
theorem len_scan_lt (q : I → ℤ) {x : FreeGroup I} (ht : Occurs x t) :
    len (scan t (spread t q x) (0, 1)).2 < len x := by
  classical
  obtain ⟨b, hb⟩ := ht
  have h := scan_list t q x.toWord b
  rw [mk_toWord] at h
  have := List.count_pos_iff.mpr hb
  unfold len at *
  omega

end

/-! ## Interval subalphabets in Magnus rewriting

We retain a bounded interval of levels in each marked column and leave all
other columns unrestricted. Adjacent levels give the two subalphabets of
a later HNN extension. The substitution based at the lower endpoint has a
root-closed image in the original free group.
-/

section

open Set Function
open FreeGroup hiding map_one map_inv map_mul map

universe u

variable {I : Type u} {t : I}

/-- The interval in the marked columns of a level alphabet. -/
structure Window (t : I) where
  /-- Columns restricted to the interval. -/
  mark : Col t → Prop
  /-- Lower endpoint. -/
  lo : ℤ
  /-- Upper endpoint. -/
  hi : ℤ
  le : lo ≤ hi

namespace Window

variable (W : Window t)

/-- Membership of a level in the interval alphabet. -/
def allows (i : Col t) (k : ℤ) : Prop := W.mark i → W.lo ≤ k ∧ k ≤ W.hi

/-- Generators for the base group. -/
abbrev Letter := {p : Level t // W.allows p.1 p.2}

/-- Adjacencies in columns. -/
abbrev Pair := {p : Level t // W.allows p.1 p.2 ∧ W.allows p.1 (p.2 + 1)}

/-- Starting generator of a column. -/
def base (i : Col t) : W.Letter := ⟨(i, W.lo), fun _ ↦ ⟨le_rfl, W.le⟩⟩

/-- Lower generator of a shift. -/
def pre (s : W.Pair) : W.Letter := ⟨s.val, s.property.1⟩

/-- Upper generator of a shift. -/
def post (s : W.Pair) : W.Letter := ⟨(s.val.1, s.val.2 + 1), s.property.2⟩

theorem pre_injective : Injective W.pre :=
  fun _ _ h ↦ Subtype.ext (congrArg (fun p : W.Letter ↦ p.val) h)

theorem post_injective : Injective W.post := by
  intro s u h
  exact Subtype.ext (Prod.ext (congrArg (fun p ↦ p.val.1) h)
    (add_right_cancel (congrArg (fun p ↦ p.val.2) h)))

theorem pre_ne_top {b : W.Letter} (hm : W.mark b.val.1) (hk : b.val.2 = W.hi)
    (s : W.Pair) : W.pre s ≠ b := by
  rintro rfl
  have h : s.val.2 + 1 ≤ W.hi := (s.property.2 hm).2
  change s.val.2 = W.hi at hk
  omega

theorem post_ne_bot {b : W.Letter} (hm : W.mark b.val.1) (hk : b.val.2 = W.lo)
    (s : W.Pair) : W.post s ≠ b := by
  rintro rfl
  have h : W.lo ≤ s.val.2 := (s.property.1 hm).1
  change s.val.2 + 1 = W.lo at hk
  omega

/-- Induction within columns, with the same starting level even in the
unrestricted columns. -/
theorem induction (P : W.Letter → Prop) (hbase : ∀ i, P (W.base i))
    (step : ∀ s, P (W.pre s) ↔ P (W.post s)) (b : W.Letter) : P b := by
  obtain ⟨⟨i, k⟩, hk⟩ := b
  suffices h : ∀ d : ℤ, ∀ hd : W.allows i (W.lo + d), P ⟨(i, W.lo + d), hd⟩ by
    simpa only [add_sub_cancel] using h (k - W.lo) (by simpa using hk)
  intro d
  induction d using Int.induction_on with
  | zero => rw [add_zero]; exact fun _ ↦ hbase i
  | succ n ih =>
    rw [← add_assoc]
    intro hs
    have h : W.allows i (W.lo + n) := by
      intro hm
      have := (hs hm).2
      omega
    exact (step ⟨(i, W.lo + n), h, hs⟩).mp (ih h)
  | pred n ih =>
    intro hs
    have h : W.allows i (W.lo + (-↑n - 1) + 1) := by
      intro hm
      have := (hs hm).1
      omega
    apply (step ⟨(i, W.lo + (-↑n - 1)), hs, h⟩).mpr
    simpa only [post, add_assoc, sub_add_cancel] using
      ih (by simpa only [add_assoc, sub_add_cancel] using h)

/-- Re-indexing, with the starting generators at level zero. -/
def shift (b : W.Letter) : Level t := (b.val.1, b.val.2 - W.lo)

theorem shift_injective : Injective W.shift := by
  intro x y h
  obtain ⟨ha, hb⟩ := Prod.mk.inj h
  exact Subtype.ext (Prod.ext ha (by omega))

/-- The rewritten basis as words on the original letters. -/
def subst : FreeGroup W.Letter →* FreeGroup I :=
  (decode t).comp (FreeGroup.map W.shift)

theorem subst_injective : Injective W.subst :=
  (decode_injective t).comp (FreeGroup.map_injective W.shift_injective)

theorem subst_of (b : W.Letter) :
    W.subst (of b) = of t ^ (b.val.2 - W.lo) * of b.val.1.val *
      (of t ^ (b.val.2 - W.lo))⁻¹ := by
  rw [subst, MonoidHom.comp_apply, FreeGroup.map.of, decode_of]
  rfl

@[simp] theorem subst_base (i : Col t) : W.subst (of (W.base i)) = of i.val := by
  simp [subst_of, base]

theorem subst_post (s : W.Pair) :
    W.subst (of (W.post s)) = of t * W.subst (of (W.pre s)) * (of t)⁻¹ := by
  rw [subst_of, subst_of, pre, post]
  change of t ^ (s.val.2 + 1 - W.lo) * _ * (of t ^ (s.val.2 + 1 - W.lo))⁻¹ = _
  rw [show s.val.2 + 1 - W.lo = 1 + (s.val.2 - W.lo) by omega, zpow_add, zpow_one]
  group

theorem subst_shift (v : FreeGroup W.Letter) :
    W.subst v = (of t ^ W.lo)⁻¹ * decode t (FreeGroup.map Subtype.val v) * (of t ^ W.lo) := by
  induction v with
  | one => simp
  | of b =>
    rw [subst_of, FreeGroup.map.of, decode_of,
      show b.val.2 - W.lo = -W.lo + b.val.2 by omega, zpow_add, zpow_neg]
    group
  | inv_of b h =>
    rw [map_inv, map_inv, map_inv, h]
    group
  | mul x y hx hy =>
    rw [map_mul, map_mul, map_mul, hx, hy]
    group

/-- Root-closure of the image of the window substitution. -/
theorem root {x : FreeGroup I} {v : FreeGroup W.Letter} {n : ℕ} (hn : n ≠ 0)
    (h : x ^ n = W.subst v) : ∃ z : FreeGroup W.Letter, z ^ n = v ∧ W.subst z = x := by
  have hx : expSum t x = 0 := by
    have he := congrArg (expSum t) h
    rw [expSum_pow, subst, MonoidHom.comp_apply, expSum_decode] at he
    exact (mul_eq_zero.mp he).resolve_left (by exact_mod_cast hn)
  let w := (scan t x (0, 1)).2
  have hw : decode t w = x := decode_scan t hx
  have he : w ^ n = FreeGroup.map W.shift v := decode_injective t (by rw [map_pow, hw, h]; rfl)
  obtain ⟨z, hz, hz'⟩ := root_of_map W.shift_injective hn he
  exact ⟨z, hz, (congrArg (decode t) hz').trans hw⟩

end Window

end

/-! ## Choosing a Magnus interval

For an omitted letter other than the distinguished one, restrict precisely
its column. For the distinguished letter restrict every column. Extreme
occurrences in a cyclically reduced conjugate then supply the two generators
omitted from the shift subgroups.
-/

section

open Set Function
open FreeGroup hiding map_one map_inv map_mul map

universe u

variable {I : Type u} {t m : I} {r : FreeGroup I}

theorem not_occurs_of_erase {i : I} (h : erase i r = r) : ¬ Occurs r i := by
  classical
  let f : FreeGroup I →* FreeGroup (Col i) :=
    FreeGroup.lift fun j ↦ if hj : j = i then 1 else of ⟨j, hj⟩
  have he : (FreeGroup.map Subtype.val).comp f = erase i := by
    refine FreeGroup.ext_hom _ _ fun j ↦ ?_
    by_cases hj : j = i
    · subst j
      simp [f]
    · simp [f, hj, erase_of_ne]
  intro hi
  have hc : Occurs (FreeGroup.map Subtype.val (f r)) i := by
    rwa [← MonoidHom.comp_apply, he, h]
  obtain ⟨j, _, hj⟩ := hc.of_map
  exact j.property hj

theorem Essential.ne_one (h : Essential r m) : r ≠ 1 := by
  rintro rfl
  exact not_occurs_of_erase (map_one (erase m)) h.occurs

private theorem marked_occurs {u : FreeGroup (Level t)}
    (hm : Essential (decode t u) m) : ∃ p, Occurs u p ∧ (m = t ∨ p.1.val = m) := by
  classical
  by_cases ht : m = t
  · have hu : u ≠ 1 := by
      intro he
      apply hm.ne_one
      rw [he, map_one]
    obtain ⟨p, hp⟩ := exists_occurs hu
    exact ⟨p, hp, Or.inl ht⟩
  by_contra hf
  refine not_occurs_of_erase (i := m) ?_ hm.occurs
  refine hom_congr ((erase m).comp (decode t)) (decode t) ?_
  intro p hp
  have h : p.1.val ≠ m := fun h ↦ hf ⟨p, hp, Or.inr h⟩
  rw [MonoidHom.comp_apply, decode_of, map_mul, map_mul, map_inv, map_zpow,
    erase_of_ne h, erase_of_ne (Ne.symm ht)]

private theorem no_single_level {u : FreeGroup (Level t)}
    (hm : Essential (decode t u) t) (l : ℤ)
    (h : ∀ p, Occurs u p → p.2 = l) : False := by
  let g : Level t → I := fun p ↦ p.1.val
  have hi : ¬ Occurs (FreeGroup.map g u) t := by
    intro ho
    obtain ⟨p, -, hp⟩ := ho.of_map
    exact p.1.property hp
  let f := (MulAut.conj (of t ^ l)).toMonoidHom.comp (FreeGroup.map g)
  have he : decode t u = f u := by
    refine hom_congr _ _ fun p hp ↦ ?_
    simp only [f, g, MonoidHom.comp_apply, FreeGroup.map.of, MulEquiv.coe_toMonoidHom,
      MulAut.conj_apply, decode_of, h p hp]
  have ha := hm (of t ^ l)⁻¹
  rw [he] at ha
  simp only [f, MonoidHom.comp_apply, MulEquiv.coe_toMonoidHom, MulAut.conj_apply,
    inv_inv, mul_assoc, inv_mul_cancel, mul_one, inv_mul_cancel_left] at ha
  exact hi ha

namespace Window

/-- What is needed from the interval. The marked columns are determined by the
letter omitted in the Freiheitssatz. -/
structure Captures (W : Window t) (m : I) (v : FreeGroup W.Letter) : Prop where
  marks : ∀ i, W.mark i ↔ m = t ∨ i.val = m
  bot : ∃ b : W.Letter, Essential v b ∧ W.mark b.val.1 ∧ b.val.2 = W.lo
  top : ∃ b : W.Letter, Essential v b ∧ W.mark b.val.1 ∧ b.val.2 = W.hi
  gap : m = t → W.lo < W.hi

open Classical in
/-- Choose the marked columns and endpoints using only the rewritten word. -/
theorem exists_capture {u : FreeGroup (Level t)} (hc : Cyclic u)
    (hm : Essential (decode t u) m) :
    ∃ (W : Window t) (v : FreeGroup W.Letter), FreeGroup.map Subtype.val v = u ∧
      len v ≤ len u ∧ W.Captures m v := by
  let S : Set (Level t) := {p | Occurs u p ∧ (m = t ∨ p.1.val = m)}
  have hS : S.Finite := (finite_occurs u).subset fun _ hp ↦ hp.1
  have hn : S.Nonempty := marked_occurs hm
  obtain ⟨a, ha, hmin⟩ := Set.exists_min_image S Prod.snd hS hn
  obtain ⟨b, hb, hmax⟩ := Set.exists_max_image S Prod.snd hS hn
  let W : Window t := ⟨fun i ↦ m = t ∨ i.val = m, a.2, b.2, hmin b hb⟩
  have mem (p) (hp : Occurs u p) : W.allows p.1 p.2 :=
    fun h ↦ ⟨hmin p ⟨hp, h⟩, hmax p ⟨hp, h⟩⟩
  have : Nonempty W.Letter := ⟨⟨a, mem _ ha.1⟩⟩
  obtain ⟨v, hv, hl⟩ := restrict_word (x := u) (Subtype.val : W.Letter → Level t)
    (fun p hp ↦ ⟨⟨p, mem p hp⟩, rfl⟩)
  have hv' (p : W.Letter) (hp : Occurs u p.val) : Essential v p :=
    Essential.of_map (f := Subtype.val) Subtype.val_injective (by
      rw [hv]
      exact essential_of_cyclic hc hp)
  refine ⟨W, v, hv, hl, fun _ ↦ Iff.rfl,
    ⟨⟨a, mem _ ha.1⟩, hv' _ ha.1, ha.2, rfl⟩,
    ⟨⟨b, mem _ hb.1⟩, hv' _ hb.1, hb.2, rfl⟩, ?_⟩
  intro ht
  refine lt_of_le_of_ne W.le fun he ↦ no_single_level (ht ▸ hm) W.lo ?_
  intro p hp
  have bounds := mem p hp (Or.inl ht)
  exact bounds.1.antisymm (he ▸ bounds.2) |>.symm

/-- Magnus rewriting gives a shorter relation in an interval alphabet,
up to conjugation. Here the bound may come from the word before spreading. -/
theorem exists_rewriting (ht : expSum t r = 0) (hm : Essential r m) :
    ∃ (W : Window t) (v : FreeGroup W.Letter) (c : FreeGroup I), W.Captures m v ∧
      len v ≤ len (scan t r (0, 1)).2 ∧ W.subst v = c * r * c⁻¹ := by
  obtain ⟨u, z, hc, hl, hu⟩ := cyclic_conjugate (scan t r (0, 1)).2
  have he : decode t u = decode t z * r * (decode t z)⁻¹ := by
    rw [hu, map_mul, map_inv, map_mul, decode_scan t ht]
  have h' : Essential (decode t u) m := by
    intro c
    rw [he]
    simpa only [mul_inv_rev, mul_assoc] using hm (c * decode t z)
  obtain ⟨W, v, hv, hl', hm'⟩ := exists_capture hc h'
  refine ⟨W, v, (of t ^ W.lo)⁻¹ * decode t z, hm', hl'.trans hl, ?_⟩
  rw [subst_shift, hv, he]
  group

variable {W : Window t} {v : FreeGroup W.Letter}

/-- Lifting words omitting the distinguished letter only requires generators
at the starting level. -/
private theorem lift_base (h : W.Captures t v) {b : W.Letter} (hb : b.val.2 = W.hi)
    (x : FreeGroup I) (hx : ¬ Occurs x t) :
    ∃ w : FreeGroup W.Letter, W.subst w = x ∧ ¬ Occurs w b := by
  classical
  let f : FreeGroup I →* FreeGroup W.Letter :=
    FreeGroup.lift fun j ↦ if hj : j = t then 1 else of (W.base ⟨j, hj⟩)
  have he : W.subst.comp f = erase t := by
    refine FreeGroup.ext_hom _ _ fun j ↦ ?_
    by_cases hj : j = t
    · subst j
      simp [f]
    · simp [f, hj, erase_of_ne]
  refine ⟨f x, by rw [← MonoidHom.comp_apply, he, erase_fix hx], not_occurs_of_erase ?_⟩
  have hh : (erase b).comp f = f := by
    refine FreeGroup.ext_hom _ _ fun j ↦ ?_
    by_cases hj : j = t
    · simp [f, hj]
    have hn : W.base ⟨j, hj⟩ ≠ b := by
      intro eq
      exact (h.gap rfl).ne ((congrArg (fun p ↦ p.val.2) eq).trans hb)
    simp [f, hj, erase_of_ne hn]
  rw [← MonoidHom.comp_apply, hh]

/-- Omission of a different letter means the single restricted column can be
ignored, so the unbounded columns suffice. -/
private theorem lift_other (h : W.Captures m v) (ht : m ≠ t)
    {b : W.Letter} (hb : W.mark b.val.1) (x : FreeGroup I)
    (hx : ¬ Occurs x m) (hz : expSum t x = 0) :
    ∃ w : FreeGroup W.Letter, W.subst w = x ∧ ¬ Occurs w b := by
  classical
  let includeOther (p : Level t) (hp : p.1.val ≠ m) : W.Letter :=
    ⟨(p.1, p.2 + W.lo), fun hm ↦ (hp (((h.marks _).mp hm).resolve_left ht)).elim⟩
  let f : FreeGroup (Level t) →* FreeGroup W.Letter :=
    FreeGroup.lift fun p ↦ if hp : p.1.val = m then 1 else of (includeOther p hp)
  have he : W.subst.comp f = (erase m).comp (decode t) := by
    refine FreeGroup.ext_hom _ _ fun p ↦ ?_
    by_cases hp : p.1.val = m
    · simp [f, hp, erase_of_ne ht.symm]
    · simp only [f, MonoidHom.comp_apply, decode_of, map_mul, map_inv, map_zpow,
        erase_of_ne hp, erase_of_ne ht.symm, lift_apply_of, dite_eq_right hp, subst_of,
        includeOther, add_sub_cancel_right]
  have hh : (erase b).comp f = f := by
    refine FreeGroup.ext_hom _ _ fun p ↦ ?_
    by_cases hp : p.1.val = m
    · simp [f, hp]
    have hn : includeOther p hp ≠ b := by
      intro eq
      exact hp ((congrArg (fun q : W.Letter ↦ q.val.1.val) eq).trans
        (((h.marks _).mp hb).resolve_left ht))
    simp [f, hp, erase_of_ne hn]
  let w := (scan t x (0, 1)).2
  refine ⟨f w, ?_, not_occurs_of_erase ?_⟩
  · rw [← MonoidHom.comp_apply, he, MonoidHom.comp_apply, show decode t w = x from
      decode_scan t hz, erase_fix hx]
  · rw [← MonoidHom.comp_apply, hh]

/-- Words of exponent zero omitting the chosen letter can be lifted avoiding
an essential letter of the interval relator. -/
theorem Captures.lift (h : W.Captures m v) (x : FreeGroup I)
    (hx : ¬ Occurs x m) (hz : expSum t x = 0) :
    ∃ (b : W.Letter) (w : FreeGroup W.Letter), Essential v b ∧
      W.subst w = x ∧ ¬ Occurs w b := by
  obtain ⟨b, hb, hm, hk⟩ := h.top
  obtain ⟨w, he⟩ : ∃ w : FreeGroup W.Letter, W.subst w = x ∧ ¬ Occurs w b := by
    by_cases ht : m = t
    · subst m
      exact lift_base h hk x hx
    · exact lift_other h ht hm x hx hz
  exact ⟨b, w, hb, he⟩

end Window

end

end TopologyByExample.OneRelator
