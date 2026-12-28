/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.OrderDuality.Chambers
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Checking connectivity in the dual graphs of stars

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset.Dual.PairCheck

open TopologyByExample.FiniteT0.Lefschetz (Chain)
open HomologyCert LinkCheck Relation

variable {c : Code}

/-- Some face of the first flag is contained in the second. -/
def near (t s : List ℕ) : Bool :=
  t.any fun i ↦ sub (tmask (t.erase i)) (tmask s)

/-- Explore from a queue of known chambers until the unseen list is empty. -/
def visit : ℕ → List (List ℕ) → List (List ℕ) → Bool
  | _, _, [] => true
  | n+1, a :: q, rest@(_ :: _) =>
    visit n (q ++ rest.filter (near a)) (rest.filter fun b ↦ !near a b)
  | _, _, _ => false

theorem visit_sound (P : List ℕ → Prop) (n : ℕ) (q rest : List (List ℕ))
    (hq : ∀ a ∈ q, P a) (step : ∀ a, P a → ∀ b ∈ rest, near a b = true → P b)
    (ok : visit n q rest = true) : ∀ b ∈ rest, P b := by
  induction n generalizing q rest with
  | zero => cases rest <;> simp_all [visit]
  | succ n ih =>
    cases rest with
    | nil => simp
    | cons r rs =>
      cases q with
      | nil => simp [visit] at ok
      | cons a q =>
        have hit := step a (hq a (by simp))
        rw [visit] at ok
        have miss := ih _ _ (by
          intro b hb
          rcases List.mem_append.mp hb with m | m
          · exact hq b (List.mem_cons_of_mem _ m)
          · exact hit b (List.mem_filter.mp m).1 (List.mem_filter.mp m).2)
          (fun u hu b hb ↦ step u hu b (List.mem_filter.mp hb).1) ok
        intro b hb
        by_cases e : near a b = true
        · exact hit b hb e
        exact miss b (List.mem_filter.mpr ⟨hb, by simp [e]⟩)

/-- The star of a vertex (equal indices) or an edge. -/
def starList (c : Code) (i j : ℕ) :=
  selectFlags 7 (levelTuples c 4) (2 ^ i ||| 2 ^ j)

theorem starList_eq (c : Code) (i j : ℕ) : starList c i j =
    (levelTuples c 4).filter (fun t ↦ (tmask t).testBit i && (tmask t).testBit j) := by
  rw [starList, selectFlags_eq]
  apply congrArg (fun p ↦ (levelTuples c 4).filter p)
  funext t
  apply Bool.eq_iff_iff.mpr
  rw [sub, beq_iff_eq, Bool.and_eq_true]
  have h : (2 ^ i ||| 2 ^ j) &&& tmask t = (2 ^ i ||| 2 ^ j) ↔
      subMask (2 ^ i ||| 2 ^ j) (tmask t) = true := Nat.beq_eq.symm.to_iff
  rw [h, subMask_eq_true]
  simp only [Nat.testBit_lor, Nat.testBit_two_pow, Bool.or_eq_true, decide_eq_true_eq]
  exact ⟨fun f ↦ ⟨f _ (.inl rfl), f _ (.inr rfl)⟩,
    fun h k hk ↦ hk.elim (fun e ↦ e ▸ h.1) (fun e ↦ e ▸ h.2)⟩

/-- Check connectivity at every comparable pair, allowing equal vertices. -/
def connected (c : Code) (fuel : ℕ) : Bool :=
  (List.range c.n).all fun j ↦ (List.range (j+1)).all fun i ↦
    !(c.row j).testBit i || match starList c i j with
      | [] => true
      | a :: rest => visit fuel [a] rest

variable {D : Chambers c.Space (Chain c.Space 4) (Chain c.Space 3)}

theorem shared (d : D.Genuine) {a b : List ℕ} (va : validT c a = true) (la : a.length = 4)
    {s t : Chain c.Space 4} (es : mask s = tmask a) (et : mask t = tmask b)
    (h : near a b = true) : s = t ∨ D.Adj s t := by
  obtain ⟨i, hi, e⟩ := List.any_eq_true.mp h
  obtain ⟨good, lt⟩ := good_of_validT va
  have tup : Tup c (3+1) a := ⟨good, lt, la⟩
  have f := tup.erase hi
  let r : Chain c.Space 3 :=
    ⟨_, f.good.isChain, (card_maskSet f.good.nodup f.lt).trans f.length⟩
  have er : mask r = tmask (a.erase i) := cm_maskSet (testBit_tmask_lt f.lt)
  have hs := (d.touch s r).mpr (by
    intro x hx
    rw [← LinkCheck.bit, es, testBit_tmask, decide_eq_true_eq]
    rw [← LinkCheck.bit, er, testBit_tmask, decide_eq_true_eq] at hx
    exact List.mem_of_mem_erase hx)
  have ht := (d.touch t r).mpr ((sub_iff r t).mp (by rw [er, et]; exact e))
  rcases hs with hs | hs <;> rcases ht with ht | ht
  · exact Or.inl (hs.trans ht.symm)
  · exact Or.inr ⟨r, Or.inl ⟨hs, ht⟩⟩
  · exact Or.inr ⟨r, Or.inr ⟨ht, hs⟩⟩
  · exact Or.inl (hs.trans ht.symm)

theorem search_sound (d : D.Genuine) (valid : (levelTuples c 4).all (validT c) = true)
    {fuel : ℕ} (checked : connected c fuel = true) : D.Links := by
  intro x y xy s t xs ys xt yt
  let L := starList c x.val y.val
  let R := fun a b ↦ D.Adj a b ∧ D.inc x a ∧ D.inc y a ∧ D.inc x b ∧ D.inc y b
  have repr (u) (hx : D.inc x u) (hy : D.inc y u) : ∃ a ∈ L, tmask a = mask u := by
    obtain ⟨a, ha, ea⟩ := represented u
    refine ⟨a, ?_, ea⟩
    rw [show L = _ from starList_eq c x.val y.val]
    refine List.mem_filter.mpr ⟨ha, ?_⟩
    rw [ea, Bool.and_eq_true, LinkCheck.bit, LinkCheck.bit]
    exact ⟨(d.inc _ _).mp hx, (d.inc _ _).mp hy⟩
  have readFlag (a) (ha : a ∈ L) :
      validT c a = true ∧ a.length = 4 ∧
      ∃ u, mask u = tmask a ∧ D.inc x u ∧ D.inc y u := by
    rw [show L = _ from starList_eq c x.val y.val] at ha
    obtain ⟨mem, bits⟩ := List.mem_filter.mp ha
    have v := List.all_eq_true.mp valid a mem
    have len := (mem_levelTuples.mp mem).2
    obtain ⟨u, eu, _⟩ := decode v len
    rw [← eu, Bool.and_eq_true, LinkCheck.bit, LinkCheck.bit] at bits
    exact ⟨v, len, u, eu, (d.inc _ _).mpr bits.1, (d.inc _ _).mpr bits.2⟩
  obtain ⟨a, ha, ea⟩ := repr s xs ys
  obtain ⟨b, hb, eb⟩ := repr t xt yt
  unfold connected at checked
  have h := List.all_eq_true.mp (List.all_eq_true.mp checked y.val
    (List.mem_range.mpr y.lt)) x.val
    (List.mem_range.mpr (Nat.lt_succ_of_le (Code.val_le_of_le xy)))
  rw [Code.le_iff_testBit.mp xy, Bool.not_true, Bool.false_or] at h
  cases eq : L with
  | nil => simp [eq] at ha
  | cons o rest =>
    rw [show starList c x.val y.val = o :: rest from eq] at h
    have mo : o ∈ L := by simp [eq]
    obtain ⟨_, _, root, er, _, _⟩ := readFlag o mo
    let P := fun v ↦ v ∈ L ∧ ∃ u, mask u = tmask v ∧
      ReflTransGen R u root ∧ ReflTransGen R root u
    have start : P o := ⟨mo, root, er, .refl, .refl⟩
    have all : ∀ v ∈ L, P v := by
      have reached := visit_sound P fuel [o] rest (by simpa using start) (by
        rintro v ⟨mv, u, eu, ur, ru⟩ w mw adj
        have mw' : w ∈ L := by simp [eq, mw]
        obtain ⟨vv, lv, u', eu', xu, yu⟩ := readFlag v mv
        obtain rfl := mask_inj (eu'.trans eu.symm)
        obtain ⟨_, _, z, ez, xz, yz⟩ := readFlag w mw'
        refine ⟨mw', z, ez, ?_⟩
        rcases shared d vv lv eu ez adj with rfl | edge
        · exact ⟨ur, ru⟩
        have rev : D.Adj z u' := by
          obtain ⟨r, hr⟩ := edge
          exact ⟨r, hr.symm⟩
        exact ⟨.head ⟨rev, xz, yz, xu, yu⟩ ur, .tail ru ⟨edge, xu, yu, xz, yz⟩⟩) h
      rw [eq]
      exact List.forall_mem_cons.mpr ⟨start, reached⟩
    obtain ⟨_, u, eu, ur, _⟩ := all a ha
    obtain ⟨_, v, ev, _, rv⟩ := all b hb
    rw [← mask_inj (eu.trans ea), ← mask_inj (ev.trans eb)]
    exact ur.trans rv

end TopologyByExample.FinitePoset.Dual.PairCheck
