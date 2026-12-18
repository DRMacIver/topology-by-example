/-
Copyright (c) 2026 David R. MacIver, Evgenii Pavlov, Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Evgenii Pavlov, Lucas Wiman
-/
module

public import Mathlib.Analysis.CStarAlgebra.Matrix
import TopologyByExample.Crosswalk.AssertDecl
public import TopologyByExample.Theorems.Consolidated.GeneralLayer015
public import TopologyByExample.Theorems.Consolidated.GeneralLayer016
public import TopologyByExample.Theorems.Consolidated.GeneralLayer017
public import TopologyByExample.Theorems.Consolidated.GeneralLayer018
public import TopologyByExample.Theorems.Consolidated.GeneralLayer019
public import TopologyByExample.Theorems.Consolidated.GeneralLayer020
public import TopologyByExample.Theorems.Consolidated.GeneralLayer021
public import TopologyByExample.Theorems.Consolidated.TreeLike

/-!
# `TopologyByExample.Theorems.Consolidated.GeneralLayer023`

DAG-level domain-clustered bundle of 9 module(s) for parallel build speed.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: IngramExpansionParity.lean
section _Consolidated_001

/-!
# Old-vertex collisions in the Ingram expansion

We prove the old-vertex part of Hoehn and Maldonado-Garcia, *Combinatorial n-od covers
of graphs* (arXiv:2506.11979), Lemma 7.3 for n = 3. Its eight-edge walks have four
even-position colors. A vertex of the target triod has at most three neighbors. The missing
color defines edge weights whose parity changes along every complete walk, so original
origins and branch vertices have disjoint images.

One of the two internal colors 1 and 3 always gives a straight passage away from the target
hub. At this color, the radial inequality identifies the original leg number on each collision.
Integrating one Boolean indicator per leg along the target tree proves the old-vertex result.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver,
who reviews it and is responsible for it.
-/

public section

open Function
open TopologyByExample.OpenProblems.Solutions.IngramStar
open TopologyByExample.OpenProblems.Solutions.IngramStar.WordThree
namespace TopologyByExample.OpenProblems.Solutions.IngramStar.WordThree.ExpansionParity

private theorem exists_missing (lab : V → ℕ) (u : V) :
    ∃ m : Fin 4, ∀ v, Adj u v → lab v ≠ m.val := by
  by_contra! h
  choose v hv hc using h
  apply no_star_cover (n := 3) (by decide) u v hv
  exact fun i j hij ↦ Fin.ext ((hc i).symm.trans ((congrArg lab hij).trans (hc j)))

private noncomputable def missing (lab : V → ℕ) (u : V) : Fin 4 := (exists_missing lab u).choose

private theorem not_missing (lab : V → ℕ) {u v : V} (h : Adj u v) :
    lab v ≠ (missing lab u).val := (exists_missing lab u).choose_spec v h

private theorem adj_symm {u v : V} : Adj u v → Adj v u := by
  cases u with
  | none => cases v <;> tauto
  | some u =>
    obtain ⟨i, k⟩ := u
    cases v with
    | none => exact id
    | some v =>
      obtain ⟨j, l⟩ := v
      simp only [Adj, eq_comm, or_comm, imp_self]

private noncomputable def halfWeight (lab : V → ℕ) (u v : V) : Bool :=
  decide (lab u = 4 ∧ lab v < (missing lab u).val)

private noncomputable def weight (lab : V → ℕ) (u v : V) : Bool :=
  halfWeight lab u v ^^ halfWeight lab v u

private theorem weight_comm (lab : V → ℕ) (u v : V) :
    weight lab u v = weight lab v u := Bool.xor_comm _ _

private def point (i : Fin 3) : ℕ → V
  | 0 => none
  | k + 1 => some (i, k)

private noncomputable def along (w : V → V → Bool) (i : Fin 3) : ℕ → Bool
  | 0 => false
  | k + 1 => along w i k ^^ w (point i k) (point i (k + 1))

private noncomputable def parity (w : V → V → Bool) : V → Bool
  | none => false
  | some (i, k) => along w i (k + 1)

private theorem parity_point (w : V → V → Bool) (i : Fin 3) (k : ℕ) :
    parity w (point i k) = along w i k := by cases k <;> rfl

private theorem parity_succ (w : V → V → Bool) (i : Fin 3) (k : ℕ) :
    parity w (point i (k + 1)) = (parity w (point i k) ^^ w (point i k) (point i (k + 1))) := by
  simp only [parity_point, along]

private theorem parity_adj (w : V → V → Bool) (symm : ∀ a b, w a b = w b a)
    {u v : V} (h : Adj u v) :
    parity w v = (parity w u ^^ w u v) := by
  have rev (a b : V) (hh : parity w b = (parity w a ^^ w a b)) :
      parity w a = (parity w b ^^ w b a) := by
    rw [symm b a, hh]
    cases parity w a <;> cases w a b <;> rfl
  cases u with
  | none =>
    obtain _ | ⟨j, l⟩ := v
    · exact False.elim h
    · change l = 0 at h
      exact h ▸ parity_succ w j 0
  | some u =>
    obtain ⟨i, k⟩ := u
    cases v with
    | none =>
      change k = 0 at h
      subst k
      exact rev _ _ (parity_succ w i 0)
    | some v =>
      obtain ⟨j, l⟩ := v
      obtain ⟨rfl, hl | hk⟩ := h
      · subst l
        exact parity_succ w i (k + 1)
      · subst k
        exact rev _ _ (parity_succ w i (l + 1))

/-- At an odd vertex, the two incident edge weights have opposite parity exactly when
the successive even colors pass from 3 to 0. -/
private theorem two_steps (lab : V → ℕ) {a o b : V} (hao : Adj a o) (hob : Adj o b)
    {c : Fin 4} (ha : lab a = c.val) (ho : lab o = 4) (hb : lab b = (c.val + 1) % 4) :
    parity (weight lab) b = (parity (weight lab) a ^^ decide (c.val = 3)) := by
  have hm₁ := not_missing lab (adj_symm hao)
  have hm₂ := not_missing lab hob
  rw [ha] at hm₁
  rw [hb] at hm₂
  rw [parity_adj (weight lab) (weight_comm lab) hob, parity_adj (weight lab) (weight_comm lab) hao]
  have hne : (c.val + 1) % 4 ≠ 4 := by omega
  have hne' : c.val ≠ 4 := by omega
  simp only [weight, halfWeight, ha, hb, ho, hne, hne', false_and, decide_false,
    true_and, Bool.false_xor, Bool.xor_false, Bool.xor_assoc]
  have hcalc (m c : Fin 4) (ha : c.val ≠ m.val) (hb : (c.val + 1) % 4 ≠ m.val) :
      (decide (c.val < m.val) ^^ decide ((c.val + 1) % 4 < m.val)) = decide (c.val = 3) := by
    revert ha hb
    fin_cases m <;> fin_cases c <;> decide
  rw [hcalc (missing lab o) c hm₁ hm₂]

/-- Traversing any complete eight-edge wrapping word changes the target parity. -/
private theorem wrapping_flips (lab : V → ℕ) (f : ℕ → V)
    (he : ∀ k < 8, Adj (f k) (f (k + 1)))
    (hc : ∀ k ≤ 8, lab (f k) = color k) :
    parity (weight lab) (f 8) = !(parity (weight lab) (f 0)) := by
  have step (k : Fin 4) : parity (weight lab) (f (2*k.val + 2)) =
      (parity (weight lab) (f (2*k.val)) ^^ decide (k.val = 3)) := by
    apply two_steps (c := k) lab (he _ (by omega)) (he _ (by omega))
    · rw [hc _ (by omega)]
      fin_cases k <;> decide
    · rw [hc _ (by omega)]
      fin_cases k <;> decide
    · rw [hc _ (by omega)]
      fin_cases k <;> decide
  have h₀ := step 0
  have h₁ := step 1
  have h₂ := step 2
  have h₃ := step 3
  simp only [Fin.isValue, Fin.coe_ofNat_eq_mod, Nat.zero_mod, mul_zero, zero_add,
      OfNat.zero_ne_ofNat, decide_false, Bool.bne_false, Nat.one_mod, mul_one, Nat.reduceAdd,
      OfNat.one_ne_ofNat, Nat.reduceMod, Nat.reduceMul, Nat.reduceEqDiff, Nat.mod_succ,
      decide_true, Bool.bne_true] at h₀ h₁ h₂ h₃
  grind



/-- Given all color - compatible eight-edge walks of a connected expansion, the images of
old origin vertices and old nonorigin vertices cannot meet. The two oriented endpoints
of each old edge have opposite roles. -/
theorem old_roles {X E : Type*} (lo hi : E → X) (origin : X → Bool)
    (hlo : ∀ e, origin (lo e) = true) (hhi : ∀ e, origin (hi e) = false)
    (connected : ∀ x y, Relation.ReflTransGen
      (fun a b ↦ ∃ e, (lo e = a ∧ hi e = b) ∨ (lo e = b ∧ hi e = a)) x y)
    (old : X → V) (f : E → ℕ → V)
    (hstart : ∀ e, f e 0 = old (lo e)) (hend : ∀ e, f e 8 = old (hi e))
    (edge : ∀ e k, k < 8 → Adj (f e k) (f e (k + 1)))
    (collision : ∀ e d p q, p ≤ 8 → q ≤ 8 → f e p = f d q → color p = color q)
    {x y : X} (hxy : old x = old y) : origin x = origin y := by
  classical
  let P (v : V) := ∃ e p, p ≤ 8 ∧ f e p = v
  let lab (v : V) : ℕ := if h : P v then color h.choose_spec.choose else 4
  have hlab (e : E) (k : ℕ) (hk : k ≤ 8) : lab (f e k) = color k := by
    have h : P (f e k) := ⟨e, k, hk, rfl⟩
    simp only [lab, dite_eq_left h]
    exact collision _ _ _ _ h.choose_spec.choose_spec.1 hk h.choose_spec.choose_spec.2
  let g (x : X) := origin x ^^ parity (weight lab) (old x)
  have heq (e : E) : g (lo e) = g (hi e) := by
    have h := wrapping_flips lab (f e) (edge e) (hlab e)
    rw [hstart, hend] at h
    simp only [hlo, Bool.true_bne, hhi, h, Bool.bne_not, Bool.false_bne, g]
  have invariant (a b : X) (path : Relation.ReflTransGen
      (fun a b ↦ ∃ e, (lo e = a ∧ hi e = b) ∨ (lo e = b ∧ hi e = a)) a b) :
      g a = g b := by
    induction path with
    | refl => rfl
    | tail _ hab ih =>
      obtain ⟨e, ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩⟩ := hab
      · exact ih.trans (heq e)
      · exact ih.trans (heq e).symm
  have h := invariant x y (connected x y)
  change (origin x ^^ parity (weight lab) (old x)) = (origin y ^^ parity (weight lab) (old y)) at h
  rw [hxy] at h
  cases parity (weight lab) (old y) <;> simpa using h



private def outFlag : V → V → Bool
  | some (_, k), some (_, l) => decide (l = k + 1)
  | _, _ => false

private def inward (i : Fin 3) : ℕ → V
  | 0 => none
  | k + 1 => some (i, k)

private theorem either_neighbor {i : Fin 3} {k : ℕ} {v : V} (h : Adj (some (i, k)) v) :
    (outFlag (some (i, k)) v = true ∧ v = some (i, k + 1)) ∨
      (outFlag (some (i, k)) v = false ∧ v = inward i k) := by
  cases v with
  | none =>
    change k = 0 at h
    subst k
    exact Or.inr ⟨rfl, rfl⟩
  | some v =>
    obtain ⟨j, l⟩ := v
    obtain ⟨rfl, he|he⟩ := h
    · subst l
      exact Or.inl ⟨by simp [outFlag], rfl⟩
    · subst k
      exact Or.inr ⟨by simp only [outFlag, decide_eq_false_iff_not]; omega, rfl⟩

private theorem outFlag_inj {v x y : V} (h : v ≠ none) (hx : Adj v x) (hy : Adj v y)
    (heq : outFlag v x = outFlag v y) : x = y := by
  obtain _ | ⟨i, k⟩ := v
  · contradiction
  · rcases either_neighbor hx with ⟨hx₁, hx₂⟩|⟨hx₁, hx₂⟩ <;>
      rcases either_neighbor hy with ⟨hy₁, hy₂⟩|⟨hy₁, hy₂⟩ <;> grind

private theorem hub_of_three {v x y z : V} (hx : Adj v x) (hy : Adj v y) (hz : Adj v z)
    (hxy : x ≠ y) (hxz : x ≠ z) (hyz : y ≠ z) : v = none := by
  by_contra hn
  have h1 := hxy ∘ outFlag_inj hn hx hy
  have h2 := hxz ∘ outFlag_inj hn hx hz
  have h3 := hyz ∘ outFlag_inj hn hy hz
  change outFlag v x ≠ outFlag v y at h1
  change outFlag v x ≠ outFlag v z at h2
  change outFlag v y ≠ outFlag v z at h3
  revert h1 h2 h3
  cases outFlag v x <;> cases outFlag v y <;> cases outFlag v z <;> decide

private def near (lab : V → ℕ) (k : ℕ) := ∃ v, Adj none v ∧ lab v = k

private def bad (lab : V → ℕ) (q : ℕ) :=
  lab none = q ∨ lab none = 4 ∧ near lab ((q + 3) % 4) ∧ near lab q ∧ near lab ((q + 1) % 4)

private theorem select_color (lab : V → ℕ) : ∃ q, (q = 1 ∨ q = 3) ∧ ¬ bad lab q := by
  by_cases h : bad lab 1
  · refine ⟨3, Or.inr rfl, ?_⟩
    intro h'
    unfold bad at h h'
    norm_num at h h'
    obtain ⟨m, hm⟩ := exists_missing lab none
    have hall : ∀ i : Fin 4, near lab i.val := by
      intro i
      fin_cases i <;> simp <;> grind
    obtain ⟨v, hv, hc⟩ := hall m
    exact hm v hv hc
  · exact ⟨1, Or.inl rfl, h⟩

private theorem straight {lab : V → ℕ} {q : ℕ} (hq : q = 1 ∨ q = 3) (hn : ¬ bad lab q)
    (f : ℕ → V) (hadj : ∀ k < 8, Adj (f k) (f (k + 1)))
    (hl : ∀ k ≤ 8, lab (f k) = color k) :
    f (2*q) ≠ none ∧ f (2*q - 1) ≠ f (2*q + 1) := by
  have hq' : lab (f (2*q)) = q := by
    rw [hl _ (by omega)]
    rcases hq with rfl|rfl <;> rfl
  refine ⟨fun heq ↦ hn (Or.inl (heq ▸ hq')), fun heq ↦ ?_⟩
  let p := 2*q
  have hp : p = 2 ∨ p = 6 := by dsimp only [p]; omega
  have hsub : p - 2 + 1 = p - 1 := by omega
  have hsub' : p - 1 + 1 = p := by omega
  have h₀ : Adj (f (p - 1)) (f (p - 2)) := by
    have := adj_symm (hadj (p - 2) (by omega))
    rwa [hsub] at this
  have h₁ : Adj (f (p - 1)) (f p) := by
    have := hadj (p - 1) (by omega)
    rwa [hsub'] at this
  have h₂ : Adj (f (p - 1)) (f (p + 2)) := heq ▸ hadj (p + 1) (by omega)
  have hc₀ : lab (f (p - 2)) = (q + 3) % 4 := by
    rw [hl _ (by omega)]
    dsimp only [p]
    rcases hq with rfl | rfl <;> rfl
  have hc₂ : lab (f (p + 2)) = (q + 1) % 4 := by
    rw [hl _ (by omega)]
    dsimp only [p]
    rcases hq with rfl | rfl <;> rfl
  have hmid : lab (f (p - 1)) = 4 := by
    rw [hl _ (by omega)]
    dsimp only [p]
    rcases hq with rfl | rfl <;> rfl
  have hq₁ : lab (f p) = q := hq'
  have hhub := hub_of_three h₀ h₁ h₂ (fun h ↦ by rw [h, hq₁] at hc₀; omega)
    (fun h ↦ by rw [h, hc₂] at hc₀; omega) (fun h ↦ by rw [h, hc₂] at hq₁; omega)
  exact hn (Or.inr ⟨hhub ▸ hmid, ⟨_, hhub ▸ h₀, hc₀⟩,
    ⟨_, hhub ▸ h₁, hq₁⟩, ⟨_, hhub ▸ h₂, hc₂⟩⟩)



private def bitWeight (lab : V → ℕ) (q : ℕ) (tag : V → Bool) (u v : V) : Bool :=
  (decide (lab u = q) && tag u && outFlag u v) ^^
    (decide (lab v = q) && tag v && outFlag v u)

private theorem bitWeight_comm (lab : V → ℕ) (q : ℕ) (tag : V → Bool) (u v : V) :
    bitWeight lab q tag u v = bitWeight lab q tag v u := Bool.xor_comm _ _

private theorem read_tag (lab : V → ℕ) {q : ℕ} (hq : q = 1 ∨ q = 3) (hn : ¬ bad lab q)
    (tag : V → Bool) (f : ℕ → V) (hadj : ∀ k < 8, Adj (f k) (f (k + 1)))
    (hl : ∀ k ≤ 8, lab (f k) = color k) :
    parity (bitWeight lab q tag) (f 8) =
      (parity (bitWeight lab q tag) (f 0) ^^ tag (f (2*q))) := by
  obtain ⟨hc, ht⟩ := straight hq hn f hadj hl
  have ha : Adj (f (2*q)) (f (2*q - 1)) := by
    have h := adj_symm (hadj (2*q - 1) (by omega))
    rwa [show 2*q - 1 + 1 = 2*q by omega] at h
  have hb := hadj (2*q) (by omega)
  have hflag := ht ∘ outFlag_inj hc ha hb
  change outFlag (f (2*q)) (f (2*q - 1)) ≠ outFlag (f (2*q)) (f (2*q + 1)) at hflag
  let w := bitWeight lab q tag
  have step (k : ℕ) (hk : k < 8) : parity w (f (k + 1)) = (parity w (f k) ^^ w (f k) (f (k + 1))) :=
    parity_adj w (bitWeight_comm lab q tag) (hadj k hk)
  rw [step 7 (by decide), step 6 (by decide), step 5 (by decide), step 4 (by decide),
    step 3 (by decide), step 2 (by decide), step 1 (by decide), step 0 (by decide)]
  rcases hq with rfl|rfl
  all_goals
    norm_num [w, bitWeight, hl, color] at hflag ⊢
    generalize parity _ (f 0) = s
    revert hflag
    cases tag _ <;> cases outFlag _ _ <;> grind



/-- The original endpoints retain their branch numbers under collisions in a connected expansion.
The radial assumption is CIII at the internal even vertices of the eight-edge words. -/
theorem old_mark_equality {X E : Type*} (lo hi : E → X) (mark : X → Option (Fin 4))
    (leg : E → Fin 4) (hlo : ∀ e, mark (lo e) = none)
    (hhi : ∀ e, mark (hi e) = some (leg e))
    (connected : ∀ x y, Relation.ReflTransGen
      (fun a b ↦ ∃ e, (lo e = a ∧ hi e = b) ∨ (lo e = b ∧ hi e = a)) x y)
    (old : X → V) (f : E → ℕ → V)
    (hstart : ∀ e, f e 0 = old (lo e)) (hend : ∀ e, f e 8 = old (hi e))
    (edge : ∀ e k, k < 8 → Adj (f e k) (f e (k + 1)))
    (collision : ∀ e d p q, p ≤ 8 → q ≤ 8 → f e p = f d q → color p = color q)
    (radial : ∀ e d p, p ∈ [2, 4, 6] → leg e < leg d → f e p = f d p →
      f d p = none ∨ f d (p - 1) = f d (p + 1))
    {x y : X} (hxy : old x = old y) : mark x = mark y := by
  classical
  have roles := old_roles lo hi (fun a ↦ (mark a).isNone) (by simp [hlo])
    (by simp [hhi]) connected old f hstart hend edge collision hxy
  let P (v : V) := ∃ e p, p ≤ 8 ∧ f e p = v
  let lab (v : V) : ℕ := if h : P v then color h.choose_spec.choose else 4
  have hlab (e : E) (k : ℕ) (hk : k ≤ 8) : lab (f e k) = color k := by
    have h : P (f e k) := ⟨e, k, hk, rfl⟩
    simp only [lab, dite_eq_left h]
    exact collision _ _ _ _ h.choose_spec.choose_spec.1 hk h.choose_spec.choose_spec.2
  obtain ⟨q, hq, hn⟩ := select_color lab
  have heven : 2*q ∈ [2, 4, 6] := by rcases hq with rfl|rfl <;> decide
  have hseparate {e d : E} (hlt : leg e < leg d) : f e (2*q) ≠ f d (2*q) := by
    intro heq
    have hs := straight hq hn (f d) (edge d) (hlab d)
    exact (radial _ _ _ heven hlt heq).elim hs.1 hs.2
  have hnum (i : Fin 4) : decide (mark x = some i) = decide (mark y = some i) := by
    let tag (v : V) := decide (∃ e, f e (2*q) = v ∧ leg e = i)
    have htag (e : E) : tag (f e (2*q)) = decide (leg e = i) := by
      apply decide_eq_decide.mpr
      constructor
      · rintro ⟨d, h, rfl⟩
        exact le_antisymm (le_of_not_gt (fun hlt ↦ hseparate hlt h))
          (le_of_not_gt (fun hlt ↦ hseparate hlt h.symm))
      · exact fun h ↦ ⟨e, rfl, h⟩
    let w := bitWeight lab q tag
    let g (a : X) := decide (mark a = some i) ^^ parity w (old a)
    have he (e : E) : g (lo e) = g (hi e) := by
      have h := read_tag lab hq hn tag (f e) (edge e) (hlab e)
      change parity w (f e 8) = (parity w (f e 0) ^^ tag (f e (2*q))) at h
      rw [hstart, hend, htag] at h
      simp only [hlo, reduceCtorEq, decide_false, Bool.false_bne, hhi, Option.some.injEq, h, g]
      cases parity w (old (lo e)) <;> cases decide (leg e = i) <;> rfl
    have eqg (a b : X) (path : Relation.ReflTransGen
        (fun a b ↦ ∃ e, (lo e = a ∧ hi e = b) ∨ (lo e = b ∧ hi e = a)) a b) :
        g a = g b := by
      induction path with
      | refl => rfl
      | tail _ hed ih =>
        obtain ⟨e, ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩⟩ := hed
        · exact ih.trans (he e)
        · exact ih.trans (he e).symm
    have h := eqg x y (connected x y)
    change (decide (mark x = some i) ^^ parity w (old x)) =
      (decide (mark y = some i) ^^ parity w (old y)) at h
    rw [hxy] at h
    cases parity w (old y) <;> simpa using h
  cases hx : mark x with
  | none => cases hy : mark y <;> simp_all
  | some a =>
    have hh := hnum a
    symm
    simpa only [hx, decide_true, decide_eq_true_eq] using hh.symm



assert_standard_axioms old_mark_equality

end TopologyByExample.OpenProblems.Solutions.IngramStar.WordThree.ExpansionParity

end

end _Consolidated_001

-- Source: ProperFsigma/Parameters.lean
section _Consolidated_002

/-!
# A Baire parametrization of the valid Fσ codes

The two sequences witnessing failure to be Gδ are included as part of the parameter.
All their required properties can then be tested by countably many Borel conditions.

This file was written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace MeasureTheory
namespace TopologyByExample.OpenProblems.Solutions.ProperFsigma

local instance : PolishSpace (Basic → Bool) := PolishSpace.mk
local instance : PolishSpace Bits := PolishSpace.mk
local instance : PolishSpace Witness := by
  have : IsCompletelyMetrizableSpace (ℕ → Baire) := inferInstance
  have : IsCompletelyMetrizableSpace ((ℕ → Baire) × (ℕ → Baire)) :=
    IsCompletelyMetrizableSpace.prod
  have : IsCompletelyMetrizableSpace Witness := IsCompletelyMetrizableSpace.prod
  exact PolishSpace.mk
/-- Use the Borel σ-algebra of the topology of witnesses. -/
local instance : MeasurableSpace Witness := borel _
local instance : BorelSpace Witness := ⟨rfl⟩

/-- Codes containing a certificate of failure to be Gδ. -/
def valid : Set Witness := {w | Cert (eval w.1) w.2.1 w.2.2}

private theorem measurable_eval (f : Witness → Baire) (hf : Continuous f) :
    MeasurableSet {w : Witness | f w ∈ eval w.1} := by
  change MeasurableSet {w : Witness | ∃ n, Row w.1 n (f w)}
  rw [ofPred_exists]
  exact MeasurableSet.iUnion fun n ↦
    ((closed_row n).preimage (continuous_fst.prodMk hf)).measurableSet

private theorem measurable_hits (f : Witness → ℕ → Baire) (hf : Continuous f) (U : Basic) :
    MeasurableSet {w : Witness | Hits (f w) U} := by
  change MeasurableSet {w : Witness | ∃ n, f w n ∈ U.val}
  rw [ofPred_exists]
  exact MeasurableSet.iUnion fun n ↦ ((isOpen_of_mem_countableBasis U.property).preimage
    ((continuous_apply n).comp hf)).measurableSet

/-- The witness conditions on the code form a Borel set. -/
theorem measurable_valid : MeasurableSet valid := by
  have he : valid = (⋂ n, {w : Witness | w.2.1 n ∈ eval w.1}) ∩
      (⋂ n, {w : Witness | w.2.2 n ∉ eval w.1}) ∩
      ⋂ U : Basic, {w : Witness | Hits w.2.1 U ↔ Hits w.2.2 U} := by
    ext w
    simp only [valid, Cert, mem_ofPred_eq, mem_inter_iff, mem_iInter, range_subset_iff,
      ← hits_iff_closures, mem_compl_iff, and_assoc]
  rw [he]
  exact ((MeasurableSet.iInter fun n ↦ measurable_eval _ ((continuous_apply n).comp
    (continuous_fst.comp continuous_snd))).inter (MeasurableSet.iInter fun n ↦
    (measurable_eval _ ((continuous_apply n).comp
      (continuous_snd.comp continuous_snd))).compl)).inter
    (MeasurableSet.iInter fun U ↦ (measurable_hits _ (continuous_fst.comp continuous_snd) U).iff
      (measurable_hits _ (continuous_snd.comp continuous_snd) U))

private theorem dense_compl_range (s : ℕ → Baire) : Dense (range s)ᶜ := by
  intro x
  let f (n k : ℕ) := if k < n then x k else s (k - n) k + 1
  have h : Tendsto f atTop (𝓝 x) := by
    apply tendsto_pi_nhds.mpr
    intro k
    apply tendsto_nhds_of_eventually_eq
    filter_upwards [eventually_gt_atTop k] with n hn
    simp only [hn, ↓reduceIte, f]
  apply mem_closure_of_tendsto h
  filter_upwards with n
  rintro ⟨j,hj⟩
  have := congrFun hj (j+n)
  simp only [Nat.not_lt.mpr (show n ≤ j + n by omega), ↓reduceIte, add_tsub_cancel_right,
      Nat.left_eq_add, one_ne_zero, f] at this

/-- There is a proper Fσ set in Baire space, namely the range of a dense sequence. -/
theorem valid_nonempty : valid.Nonempty := by
  obtain ⟨s,hs⟩ := exists_dense_seq Baire
  have hc := (countable_range s).isGδ_compl
  have hn : ¬ IsGδ (range s) := by
    intro h
    have a : range s ∈ residual Baire := mem_residual.mpr ⟨_, Subset.rfl,h,hs⟩
    have b : (range s)ᶜ ∈ residual Baire :=
      mem_residual.mpr ⟨_, Subset.rfl,hc,dense_compl_range s⟩
    obtain ⟨_,hx,hnx⟩ := (dense_of_mem_residual (inter_mem a b)).nonempty
    exact hnx hx
  obtain ⟨p,q,hpq⟩ := exists_cert hn
  obtain ⟨b,hb⟩ := code_for (fun n ↦ {s n}) (fun _ ↦ isClosed_singleton)
  have hr : eval b = range s := by
    ext x
    simp only [eval, mem_ofPred_eq, hb, mem_singleton_iff, mem_range]
    exact exists_congr fun _ ↦ eq_comm
  exact ⟨(b,p,q), show Cert (eval b) p q from hr ▸ hpq⟩

/-- Continuous parametrization of all valid codes with their certificates. -/
theorem parameterization : ∃ f : Baire → Witness, Continuous f ∧ range f = valid := by
  obtain ⟨Y,tY,hY,g,hg,hr⟩ :=
    analyticSet_iff_exists_polishSpace_range.mp measurable_valid.analyticSet
  obtain ⟨_,y,hy⟩ := hr.symm ▸ valid_nonempty
  have : Nonempty Y := ⟨y⟩
  obtain ⟨f,hf,hs⟩ := PolishSpace.exists_nat_nat_continuous_surjective Y
  exact ⟨g ∘ f, hg.comp hf, (hs.range_comp g).trans hr⟩

end TopologyByExample.OpenProblems.Solutions.ProperFsigma

end

end _Consolidated_002

-- Source: Shani/Tagged.lean
section _Consolidated_003

/-!
# Shani's strengthening of Moore's oscillation theorem

This is the countably tagged form of Theorem 13 of Assaf Shani,
*On Moore's partition*. Two tuples and their matrix of initial counts are fixed
before the desired tag and chain length are specified. The dependence on a column
is recorded by natural counts in the matrix, so differences between columns do
not require a sign convention.

The original single-column formalization was written by Claude (Anthropic) under
the direction of Lucas Wiman. Codex (OpenAI) adapted that proof for tuples and
wrote this file under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Order TopologyByExample.OpenProblems.Solutions.MooreLSpace
namespace TopologyByExample.OpenProblems.Solutions.Shani

variable {k l : ℕ} (e : Ω → Ω → ℕ) (L : Ω → Ω → Finset Ω) (A : Set (Tup k)) (B : Set (Tup l))

/-- The three closure properties used with the two families. -/
private def Ready (δ : Ω) : Prop :=
  Step e L A B Eq δ ∧ Step e L A B (· > ·) δ ∧ PickBelow e A δ

private theorem operation (he : CoherentFTO e) (hL : LowerTraceAxioms L) :
    ∃ F : Ω → Set Ω, (∀ ν, (F ν).Countable) ∧ ∀ δ, IsSuccLimit δ → ClosedUnder F δ →
      (∀ β < δ, ∃ δ', β < δ' ∧ δ' < δ ∧ IsSuccLimit δ' ∧ ClosedUnder F δ') →
      Ready e L A B δ := by
  obtain ⟨F₁,hF₁,h₁⟩ := exists_step_eq e L A B he hL
  obtain ⟨F₂,hF₂,h₂⟩ := exists_step_gt e L A B he hL
  obtain ⟨F₃,hF₃,h₃⟩ := exists_pickBelow e A he
  refine ⟨F₁ ⊔ F₂ ⊔ F₃,fun ν ↦ ((hF₁ ν).union (hF₂ ν)).union (hF₃ ν),fun δ hδ hcl hcof ↦ ?_⟩
  have hcl' := (closedUnder_union.1 hcl).1
  refine ⟨h₁ δ hδ (closedUnder_union.1 hcl').1,h₂ δ hδ (closedUnder_union.1 hcl').2 ?_,
    h₃ δ (closedUnder_union.1 hcl).2⟩
  intro β hβ
  obtain ⟨δ',h1,h2,h3,h4⟩ := hcof β hβ
  exact ⟨δ',h1,h2,h3,(closedUnder_union.1 (closedUnder_union.1 h4).1).2⟩

private theorem realize (he : CoherentFTO e) (hL : LowerTraceAxioms L)
    {δ : Ω} (hδ : IsSuccLimit δ) (hr : Ready e L A B δ) {a₀ : Tup k} {b₀ : Tup l}
    (hg : Good e L A B δ a₀ b₀) (n : ℕ) :
    ∃ a ∈ A, ∃ b : Fin (n + 1) → Tup l, (∀ m, b m ∈ B) ∧
      (∀ i m j, a i < b m j) ∧ ∃ t : Fin k → ℕ, ∀ i m j,
        osc e L (a i) (b m j) = t i + count e L δ a₀ b₀ i j + (m : ℕ) := by
  obtain ⟨a,b,hgood,hrel,hcount⟩ := chain e L A B hr.1 hr.2.1 hg
  let obs (m : Fin (n + 1)) (j : Fin l) : Set Ω := {ξ | ξ < δ ∧ e (b m j) ξ ≠ e δ ξ}
  obtain ⟨θ,hθ,hθ'⟩ := exists_gt_of_finite hδ
    (S := (⋃ m, ⋃ j, obs m j) ∪ ⋃ j, ↑(L δ (b n j)))
    ((finite_iUnion fun m : Fin (n+1) ↦
      finite_iUnion fun j ↦ he.finite_ne' ((hgood m).2.2.2.1 j)).union
      (finite_iUnion fun j ↦ (L δ (b n j)).finite_toSet))
    (by
      rintro ξ (h | h)
      · obtain ⟨m,hm⟩ := mem_iUnion.1 h
        obtain ⟨j,hj⟩ := mem_iUnion.1 hm
        exact hj.1
      · obtain ⟨j,hj⟩ := mem_iUnion.1 h
        exact hL.lt_of_mem hδ.bot_lt hj)
  obtain ⟨γ,hγ,hlim⟩ := hL.limit δ hδ θ hθ
  obtain ⟨a',ha',ha'δ,ha'eq⟩ :=
    hr.2.2 (a n) (hgood n).1 (hgood n).2.1 γ hγ θ hθ
  have hLb (m : Fin (n+1)) (j) (x) (hx : x ∈ L δ (b m j)) : x < θ :=
    hθ' x (.inr (mem_iUnion.2 ⟨j,(hrel m n (Nat.lt_succ_iff.mp m.isLt) j).1 hx⟩))
  have hb' (m : Fin (n+1)) (j) (ξ) (hlo : θ < ξ) (hhi : ξ < δ) : e (b m j) ξ = e δ ξ := by
    by_contra hne
    exact lt_asymm hlo (hθ' ξ (.inl (mem_iUnion.2 ⟨m,mem_iUnion.2 ⟨j,hhi,hne⟩⟩)))
  refine ⟨a',ha',fun m ↦ b m,fun m ↦ (hgood m).2.2.1,
    fun i m j ↦ (ha'δ i).2.trans_le ((hgood m).2.2.2.1 j),
    fun i ↦ oscList (e (a' i)) (e δ) ((L (a' i) δ).sort (· ≤ ·)),?_⟩
  intro i m j
  have ha'0 : ⊥ < a' i := bot_le.trans_lt (ha'δ i).1
  have hLa (y) (hy : y ∈ L (a' i) δ) : θ < y ∧ y < δ :=
    ⟨hlim (a' i) (ha'δ i).1 (ha'δ i).2 y hy, (hL.lt_of_mem ha'0 hy).trans (ha'δ i).2⟩
  have hsep : ∀ x ∈ L δ (b m j), ∀ y ∈ L (a' i) δ, x < y :=
    fun x hx y hy ↦ (hLb m j x hx).trans (hLa y hy).1
  have hcat : L (a' i) (b m j) = L δ (b m j) ∪ L (a' i) δ := by
    rw [hL.concat (a' i) δ _ (ha'δ i).2.le ((hgood m).2.2.2.1 j) hsep, Finset.union_comm]
  have hagm (x) (hx : x ∈ L δ (b m j)) : e (a' i) x = e (a m i) x := by
    rw [ha'eq i x (hLb m j x hx)]
    exact ((hrel m n (Nat.lt_succ_iff.mp m.isLt) j).2.2.1 i).of_mem hx
  have key : osc e L (a' i) (b m j) = count e L δ (a m) (b m) i j +
      oscList (e (a' i)) (e δ) ((L (a' i) δ).sort (· ≤ ·)) := by
    unfold osc count
    rw [hcat, sort_union_of_lt _ _ hsep, oscList_append_of_last_gt _ (fun x hx ↦ ?_),
      oscList_congr (s := e (a m i)) (t := e (b m j)) (fun x hx ↦ hagm x (by simpa using hx))
        (fun _ _ ↦ rfl),
      oscList_congr (l := (L (a' i) δ).sort (· ≤ ·)) (s := e (a' i)) (t := e δ)
        (fun _ _ ↦ rfl)
        (fun y hy ↦ hb' m j y (hLa y (by simpa using hy)).1 (hLa y (by simpa using hy)).2)]
    obtain ⟨hxL,hxmax⟩ := getLast?_sort hx
    obtain ⟨x',hx'L,hx'max,hx'gt⟩ := (hgood m).2.2.2.2 j i
    have hxx' : x = x' := le_antisymm (hx'max x hxL) (hxmax x' hx'L)
    subst hxx'
    rw [hagm x hxL]
    exact hx'gt
  rw [key,hcount (m : ℕ) i j]
  exact Nat.add_comm _ _ |>.trans (Nat.add_assoc _ _ _).symm

/-- Shani's simultaneous, countably tagged oscillation theorem. -/
theorem tagged (he : CoherentFTO e) (hL : LowerTraceAxioms L)
    (hA : ∀ δ, ∃ a ∈ A, Above δ a) (hB : ∀ δ, ∃ b ∈ B, Above δ b)
    (u : ℕ → Tup k → ℕ) (v : ℕ → Tup l → ℕ) :
    ∃ a₀ ∈ A, ∃ b₀ ∈ B, ∃ D : Fin k → Fin l → ℕ, ∀ s n : ℕ,
      ∃ a ∈ A, ∃ b : Fin (n + 1) → Tup l, (∀ m, b m ∈ B) ∧
        u s a = u s a₀ ∧ (∀ m, v s (b m) = v s b₀) ∧
        (∀ i m j, a i < b m j) ∧ ∃ t : Fin k → ℕ,
          ∀ i m j, osc e L (a i) (b m j) = t i + D i j + (m : ℕ) := by
  classical
  let U (p : Option (ℕ × ℕ × ℕ)) := A ∩ {a | ∀ q, p = some q → u q.1 a = q.2.1}
  let V (p : Option (ℕ × ℕ × ℕ)) := B ∩ {b | ∀ q, p = some q → v q.1 b = q.2.2}
  choose F hF hr using fun p ↦ operation e L (U p) (V p) he hL
  let G (ν : Ω) := ⋃ p, F p ν
  obtain ⟨δ,_,hδ,hcl,hcof⟩ := exists_closedUnder G (fun ν ↦ countable_iUnion (hF · ν)) ⊥
  have hsub (p) {γ} (h : ClosedUnder G γ) : ClosedUnder (F p) γ :=
    fun ν hν x hx ↦ h ν hν x (mem_iUnion.2 ⟨p,hx⟩)
  have ready (p) : Ready e L (U p) (V p) δ := hr p δ hδ (hsub p hcl) fun ξ hξ ↦ by
    obtain ⟨γ,h1,h2,h3,h4⟩ := hcof ξ hξ
    exact ⟨γ,h1,h2,h3,hsub p h4⟩
  obtain ⟨aa,haa,hAA⟩ := hA δ
  obtain ⟨bb,hbb,hBB⟩ := hB δ
  obtain ⟨a₀,b₀,ha₀,ha₀δ,hb₀,hb₀δ,hm⟩ :=
    base e L (U none) (V none) (ready none).2.1 (show aa ∈ U none from ⟨haa,by simp⟩) hAA
      (show bb ∈ V none from ⟨hbb,by simp⟩) hBB
  refine ⟨a₀,ha₀.1,b₀,hb₀.1,count e L δ a₀ b₀,fun s n ↦ ?_⟩
  let p := some (s,u s a₀,v s b₀)
  have hgu : a₀ ∈ U p := ⟨ha₀.1,by rintro q hq; cases Option.some.inj hq; rfl⟩
  have hgv : b₀ ∈ V p := ⟨hb₀.1,by rintro q hq; cases Option.some.inj hq; rfl⟩
  obtain ⟨a,ha,b,hb,hab,t,ht⟩ := realize e L (U p) (V p) he hL hδ (ready p)
    ⟨hgu,ha₀δ,hgv,hb₀δ,hm⟩ n
  exact ⟨a,ha.1,b,fun m ↦ (hb m).1,ha.2 _ rfl,fun m ↦ (hb m).2 _ rfl,hab,t,ht⟩

end TopologyByExample.OpenProblems.Solutions.Shani

end

end _Consolidated_003

-- Source: TbeOp0328/Construction.lean
section _Consolidated_004

/-!
# A totally disconnected topological field that is not zero-dimensional

The field is `K = ℚ(X_α : α < 𝔠)`, the fraction field of `MvPolynomial Idx ℚ`, with the topology
induced by an injective ring homomorphism `e = (σ, τ) : K → ℝ × ℂ`. The values `e (X_α) = p_α` are
chosen by transfinite recursion along the initial well-order `Idx` of cardinality `𝔠`:

* the open sets `V ∋ 0` inside the unit ball of `ℝ × ℂ` are enumerated as `U α` (`GoodOpen`);
* `p_α` is a boundary point of `U α` whose real coordinate is transcendental over the field
  generated by a fixed transcendental real `c` and the earlier real coordinates, and whose complex
  coordinate is transcendental over the field generated by the earlier complex coordinates
  (`exists_frontier_transcendental`).

Then both coordinate families are algebraically independent, so `σ` and `τ` exist; `c` is not in
the image of `σ`, so the image of `σ` misses the dense set `c + ℚ`, which makes `K` totally
disconnected; and `e (K)` meets the boundary of every open set `V ∋ 0` inside the unit ball, which
(using complete normality of `ℝ × ℂ`) rules out a clopen neighbourhood of `0` inside the unit ball.

The construction was proposed by an AI model (OpenAI's Codex, GPT-6.2 Astra) asked for help on this
problem, and checked by the agents and by Lean; it is not taken from a published source that was
read. The agents' changes: a fixed transcendental real `c` (instead of `√2`) as the value omitted by
`σ`, and a connected segment (instead of the first exit point of a ray) to find the boundary point.
M. I. Ursul (*On dimension theory of topological fields*, Izv. Akad. Nauk Mold. SSR 1987) announced
totally disconnected separable metrizable topological fields of positive inductive dimension; only
the zbMATH review of that note (Zbl 0659.12020) was read, not the note. Not claimed as new; not
checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Cardinal Set Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0328

/-- Every initial segment of `Idx` has fewer than `𝔠` elements. -/
theorem mk_Iio_idx_lt (α : Idx) : #(Iio α) < 𝔠 := by
  have h : #Idx = 𝔠 := mk_ord_toType _
  exact (mk_Iio_lt α ((congrArg Cardinal.ord h).trans (Ordinal.type_toType _).symm)).trans_eq h

/-- The recursion step: a boundary point of `V` that is generic over a small set `P` of earlier
points (and over `c` in the real coordinate). -/
theorem exists_step (V : GoodOpen) (c : ℝ) (P : Set (ℝ × ℂ)) (hP : #P < 𝔠) :
    ∃ p ∈ frontier V.val,
      Transcendental (Algebra.adjoin ℚ (insert c (Prod.fst '' P))) p.1 ∧
      Transcendental (Algebra.adjoin ℚ (Prod.snd '' P)) p.2 := by
  refine exists_frontier_transcendental V.property.1 V.property.2.1 V.property.2.2 ?_
    (mk_image_le.trans_lt hP)
  exact mk_insert_le.trans_lt (add_lt_of_lt aleph0_le_continuum (mk_image_le.trans_lt hP)
    (nat_lt_continuum 1))

/-- A real number transcendental over `ℚ` (in the form used by the recursion). -/
theorem exists_transcendental_real :
    ∃ c : ℝ, Transcendental (Algebra.adjoin ℚ (∅ : Set ℝ)) c := by
  obtain ⟨c, -, -, hc⟩ := exists_transcendental_real_notMem (S := ∅) (Z := ∅) (I := univ)
    (by simp [continuum_pos]) (by simp [continuum_pos]) (by rw [mk_univ, mk_real])
  exact ⟨c, hc⟩

/-- The fixed transcendental real. -/
noncomputable def c₀ : ℝ := exists_transcendental_real.choose

/-- The enumeration of the good open sets. -/
noncomputable def U : Idx → GoodOpen := exists_surjective_goodOpen.choose

/-- Every good open set occurs in the enumeration `U`. -/
theorem U_surjective : Function.Surjective U := exists_surjective_goodOpen.choose_spec

/-- The points chosen by transfinite recursion. -/
noncomputable def pt : Idx → ℝ × ℂ :=
  wellFounded_lt.fix fun α g =>
    (exists_step (U α) c₀ (range fun β : Iio α => g β.val β.property)
      (mk_range_le.trans_lt (mk_Iio_idx_lt α))).choose

/-- The recursion equation for `pt`. -/
theorem pt_eq (α : Idx) :
    pt α = (exists_step (U α) c₀ (range fun β : Iio α => pt β.val)
      (mk_range_le.trans_lt (mk_Iio_idx_lt α))).choose := by
  rw [pt, wellFounded_lt.fix_eq]

/-- The earlier points, as a range and as an image. -/
theorem range_Iio_eq (α : Idx) : (range fun β : Iio α => pt β.val) = pt '' Iio α := by
  ext; simp only [mem_range, Subtype.exists, mem_Iio, exists_prop, mem_image]

/-- The defining properties of the recursion. -/
theorem pt_spec (α : Idx) :
    pt α ∈ frontier (U α).val ∧
      Transcendental (Algebra.adjoin ℚ (insert c₀ (Prod.fst '' (pt '' Iio α)))) (pt α).1 ∧
      Transcendental (Algebra.adjoin ℚ (Prod.snd '' (pt '' Iio α))) (pt α).2 := by
  rw [pt_eq α, ← range_Iio_eq α]
  exact (exists_step (U α) c₀ _ (mk_range_le.trans_lt (mk_Iio_idx_lt α))).choose_spec

/-- The real coordinates. -/
noncomputable def ra (α : Idx) : ℝ := (pt α).1

/-- The complex coordinates. -/
noncomputable def cb (α : Idx) : ℂ := (pt α).2

/-- The complex coordinates are algebraically independent over `ℚ`. -/
theorem cb_indep : AlgebraicIndependent ℚ cb := by
  refine algebraicIndependent_of_transcendental_Iio cb (algebraMap ℚ ℂ).injective fun α => ?_
  have h := (pt_spec α).2.2
  rwa [image_image] at h

/-- The real family with `c₀` adjoined at the bottom. -/
noncomputable def raBot : WithBot Idx → ℝ := fun o => Option.elim o c₀ ra

/-- `c₀` together with the real coordinates is algebraically independent over `ℚ`. -/
theorem raBot_indep : AlgebraicIndependent ℚ raBot := by
  refine algebraicIndependent_of_transcendental_Iio raBot (algebraMap ℚ ℝ).injective ?_
  intro o
  cases o with
  | bot =>
    have : raBot '' Iio ⊥ = ∅ := by simp only [isMin_iff_eq_bot, IsMin.Iio_eq, image_empty]
    rw [this]
    exact exists_transcendental_real.choose_spec
  | coe α =>
    have h := (pt_spec α).2.1
    have : raBot '' Iio (α : WithBot Idx) = insert c₀ (Prod.fst '' (pt '' Iio α)) := by
      ext x
      simp only [mem_image, mem_Iio, mem_insert_iff]
      constructor
      · rintro ⟨o, ho, rfl⟩
        cases o with
        | bot => exact Or.inl rfl
        | coe β => exact Or.inr ⟨pt β, ⟨β, WithBot.coe_lt_coe.mp ho, rfl⟩, rfl⟩
      · rintro (rfl | ⟨q, ⟨β, hβ, rfl⟩, rfl⟩)
        · exact ⟨⊥, WithBot.bot_lt_coe α, rfl⟩
        · exact ⟨β, WithBot.coe_lt_coe.mpr hβ, rfl⟩
    rw [this]
    exact h

/-- The real coordinates are algebraically independent over `ℚ`, and `c₀` is transcendental
over the subalgebra they generate. -/
theorem ra_indep_and_c :
    AlgebraicIndependent ℚ ra ∧ Transcendental (Algebra.adjoin ℚ (range ra)) c₀ :=
  AlgebraicIndependent.option_iff.mp raBot_indep

/-- The field `ℚ(X_α : α ∈ Idx)`. -/
def K : Type := FractionRing (MvPolynomial Idx ℚ)

noncomputable instance : Field K := inferInstanceAs (Field (FractionRing (MvPolynomial Idx ℚ)))

noncomputable instance : Algebra (MvPolynomial Idx ℚ) K :=
  inferInstanceAs (Algebra (MvPolynomial Idx ℚ) (FractionRing (MvPolynomial Idx ℚ)))

instance : IsFractionRing (MvPolynomial Idx ℚ) K :=
  inferInstanceAs (IsFractionRing (MvPolynomial Idx ℚ) (FractionRing (MvPolynomial Idx ℚ)))

/-- The real embedding `X_α ↦ ra α`. -/
noncomputable def σ : K →+* ℝ :=
  IsFractionRing.lift (g := (MvPolynomial.aeval (R := ℚ) ra).toRingHom)
    (show Function.Injective _ from ra_indep_and_c.1)

/-- The complex embedding `X_α ↦ cb α`. -/
noncomputable def τ : K →+* ℂ :=
  IsFractionRing.lift (g := (MvPolynomial.aeval (R := ℚ) cb).toRingHom)
    (show Function.Injective _ from cb_indep)

/-- The embedding into `ℝ × ℂ`. -/
noncomputable def e : K →+* ℝ × ℂ := σ.prod τ

/-- The embedding `e` sends the generator `X_α` to the chosen point `pt α`. -/
theorem e_X (α : Idx) : e (algebraMap (MvPolynomial Idx ℚ) K (MvPolynomial.X α)) = pt α := by
  simp only [e, σ, AlgHom.toRingHom_eq_coe, τ, RingHom.prod_apply, IsFractionRing.lift_algebraMap,
      RingHom.coe_coe, MvPolynomial.aeval_X, ra, cb, Prod.mk.eta]

/-- `c₀` is not a value of `σ`. -/
theorem σ_ne_c (k : K) : σ k ≠ c₀ := by
  intro hk
  set F := IntermediateField.adjoin ℚ (range ra)
  have hmem : ∀ p : MvPolynomial Idx ℚ, σ (algebraMap _ K p) ∈ F := fun p => by
    rw [σ, IsFractionRing.lift_algebraMap]
    apply IntermediateField.algebra_adjoin_le_adjoin
    rw [Algebra.adjoin_range_eq_range_aeval]
    exact ⟨p, rfl⟩
  obtain ⟨p, q, -, rfl⟩ := IsFractionRing.div_surjective (A := MvPolynomial Idx ℚ) k
  have hc : c₀ ∈ F := by
    rw [← hk, map_div₀]
    exact div_mem (hmem p) (hmem q)
  have h := ra_indep_and_c.2
  rw [← IntermediateField.transcendental_adjoin_iff] at h
  exact h (isAlgebraic_algebraMap (⟨c₀, hc⟩ : F))

end TopologyByExample.OpenProblems.Solutions.TbeOp0328

end

end _Consolidated_004

-- Source: TbeOp0461/Unitary.lean
section _Consolidated_005

/-!
# The length function `‖1 - u‖` on a unitary group

On the unitary group `U(n) = Matrix.unitaryGroup (Fin n) ℂ`, with the `L²` operator norm on
matrices, the function `uLen u = ‖1 - u‖` is a Thom length (`isThomLength_uLen`): this is Lemma
2.1 of A. Thom, *Convergent sequences in discrete groups*, Canad. Math. Bull. 56 (2013).

We also prove Thom's Lemma 3.2 (`exists_pow_uLen_le`): for every `ε > 0` there is `q` such that
every `u ∈ U(n)` has a power `u ^ m` with `1 ≤ m ≤ q` and `‖1 - u ^ m‖ ≤ ε`. Thom argues with
the Haar measure of `U(n)`; we use a finite cover of the closed unit ball by balls of radius
`ε / 2` and the pigeonhole principle.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open scoped Matrix.Norms.L2Operator commutatorElement

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0461

/-- The length `‖1 - u‖` (operator norm) of a unitary matrix. -/
noncomputable def uLen {n : ℕ} (u : Matrix.unitaryGroup (Fin n) ℂ) : ℝ :=
  ‖(1 : Matrix (Fin n) (Fin n) ℂ) - (u : Matrix (Fin n) (Fin n) ℂ)‖

variable {n : ℕ}

local notation "Mat" => Matrix (Fin n) (Fin n) ℂ

/-- A unitary matrix has operator norm at most `1`. -/
theorem norm_coe_unitary_le (u : Matrix.unitaryGroup (Fin n) ℂ) : ‖(u : Mat)‖ ≤ 1 := by
  rcases subsingleton_or_nontrivial Mat with h | h
  · simp only [Subsingleton.elim (u : Mat) 0, norm_zero, zero_le_one]
  · exact (CStarRing.norm_coe_unitary u).le

/-- The inverse of a unitary matrix is its conjugate transpose. -/
theorem coe_inv_unitary (u : Matrix.unitaryGroup (Fin n) ℂ) :
    ((u⁻¹ : Matrix.unitaryGroup (Fin n) ℂ) : Mat) = star (u : Mat) := rfl

/-- `‖1 - u‖ ≤ 2` for a unitary `u`. -/
theorem uLen_le_two (u : Matrix.unitaryGroup (Fin n) ℂ) : uLen u ≤ 2 := by
  unfold uLen
  have h1 := norm_coe_unitary_le (1 : Matrix.unitaryGroup (Fin n) ℂ)
  have h2 := norm_coe_unitary_le u
  rw [Submonoid.coe_one] at h1
  linarith [norm_sub_le (1 : Mat) (u : Mat)]

/-- `‖1 - u‖` is invariant under conjugation. -/
theorem uLen_conj (g h : Matrix.unitaryGroup (Fin n) ℂ) : uLen (g * h * g⁻¹) = uLen h := by
  unfold uLen
  have e : (1 : Mat) - ((g * h * g⁻¹ : Matrix.unitaryGroup (Fin n) ℂ) : Mat) =
      (g : Mat) * ((1 : Mat) - (h : Mat)) * ((g⁻¹ : Matrix.unitaryGroup (Fin n) ℂ) : Mat) := by
    have hg : (g : Mat) * ((g⁻¹ : Matrix.unitaryGroup (Fin n) ℂ) : Mat) = 1 := by
      rw [← Submonoid.coe_mul, mul_inv_cancel, Submonoid.coe_one]
    rw [mul_sub, sub_mul, mul_one, hg, Submonoid.coe_mul, Submonoid.coe_mul]
  rw [e, CStarRing.norm_mul_coe_unitary, CStarRing.norm_coe_unitary_mul]

/-- `‖1 - g h‖ ≤ ‖1 - g‖ + ‖1 - h‖`. -/
theorem uLen_mul_le (g h : Matrix.unitaryGroup (Fin n) ℂ) : uLen (g * h) ≤ uLen g + uLen h := by
  unfold uLen
  have e : (1 : Mat) - ((g * h : Matrix.unitaryGroup (Fin n) ℂ) : Mat) =
      ((1 : Mat) - (g : Mat)) + (g : Mat) * ((1 : Mat) - (h : Mat)) := by
    simp only [Submonoid.coe_mul, mul_sub, mul_one]; abel
  rw [e]
  refine (norm_add_le _ _).trans ?_
  rw [CStarRing.norm_coe_unitary_mul]

/-- The commutator estimate `‖1 - ⁅g, h⁆‖ ≤ 2 ‖1 - g‖ ‖1 - h‖` (Thom, Lemma 2.1). -/
theorem uLen_comm (g h : Matrix.unitaryGroup (Fin n) ℂ) :
    uLen ⁅g, h⁆ ≤ 2 * uLen g * uLen h := by
  unfold uLen
  have e : (1 : Mat) - ((⁅g, h⁆ : Matrix.unitaryGroup (Fin n) ℂ) : Mat) =
      (((1 : Mat) - h) * ((1 : Mat) - g) - ((1 : Mat) - g) * ((1 : Mat) - h)) *
        ((g⁻¹ * h⁻¹ : Matrix.unitaryGroup (Fin n) ℂ) : Mat) := by
    have hg : (g : Mat) * ((g⁻¹ : Matrix.unitaryGroup (Fin n) ℂ) : Mat) = 1 := by
      rw [← Submonoid.coe_mul, mul_inv_cancel, Submonoid.coe_one]
    have hh : (h : Mat) * ((h⁻¹ : Matrix.unitaryGroup (Fin n) ℂ) : Mat) = 1 := by
      rw [← Submonoid.coe_mul, mul_inv_cancel, Submonoid.coe_one]
    simp only [commutatorElement_def, Submonoid.coe_mul]
    have e2 : ((1 : Mat) - h) * ((1 : Mat) - g) - ((1 : Mat) - g) * ((1 : Mat) - h) =
        (h : Mat) * g - (g : Mat) * h := by noncomm_ring
    rw [e2, sub_mul]
    have e3 : (h : Mat) * g * (((g⁻¹ : Matrix.unitaryGroup (Fin n) ℂ) : Mat) *
        ((h⁻¹ : Matrix.unitaryGroup (Fin n) ℂ) : Mat)) = 1 := by
      rw [mul_assoc, ← mul_assoc (g : Mat), hg, one_mul, hh]
    rw [e3]
    simp only [mul_assoc]
  rw [e, CStarRing.norm_mul_coe_unitary]
  refine (norm_sub_le _ _).trans ?_
  have a1 := norm_mul_le ((1 : Mat) - h) ((1 : Mat) - g)
  have a2 := norm_mul_le ((1 : Mat) - g) ((1 : Mat) - h)
  nlinarith

/-- `u ↦ ‖1 - u‖` is a Thom length on `U(n)` (Thom, Lemma 2.1). -/
theorem isThomLength_uLen : IsThomLength (uLen (n := n)) where
  nonneg _ := norm_nonneg _
  le_two := uLen_le_two
  conj := uLen_conj
  mul_le := uLen_mul_le
  comm := uLen_comm

/-- The distance between two powers of a unitary is the length of a power. -/
theorem norm_pow_sub_pow (u : Matrix.unitaryGroup (Fin n) ℂ) {i j : ℕ} (hij : i ≤ j) :
    ‖((u ^ i : Matrix.unitaryGroup (Fin n) ℂ) : Mat) - ((u ^ j : Matrix.unitaryGroup (Fin n) ℂ) :
      Mat)‖ = uLen (u ^ (j - i)) := by
  unfold uLen
  have e : ((u ^ j : Matrix.unitaryGroup (Fin n) ℂ) : Mat) =
      ((u ^ i : Matrix.unitaryGroup (Fin n) ℂ) : Mat) *
        ((u ^ (j - i) : Matrix.unitaryGroup (Fin n) ℂ) : Mat) := by
    rw [← Submonoid.coe_mul, ← pow_add, Nat.add_sub_cancel' hij]
  rw [e, ← mul_one ((u ^ i : Matrix.unitaryGroup (Fin n) ℂ) : Mat), mul_assoc, one_mul, ← mul_sub,
    CStarRing.norm_coe_unitary_mul]

/-- **Thom's Lemma 3.2.** For `ε > 0` there is `q` such that every unitary `u` has a power `u ^ m`
with `1 ≤ m ≤ q` and `‖1 - u ^ m‖ ≤ ε`. -/
theorem exists_pow_uLen_le {ε : ℝ} (hε : 0 < ε) :
    ∃ q : ℕ, ∀ u : Matrix.unitaryGroup (Fin n) ℂ, ∃ m, 1 ≤ m ∧ m ≤ q ∧ uLen (u ^ m) ≤ ε := by
  have htb : TotallyBounded (Metric.closedBall (0 : Mat) 1) :=
    (isCompact_closedBall (0 : Mat) 1).totallyBounded
  obtain ⟨t, htf, hcov⟩ := Metric.totallyBounded_iff.1 htb (ε / 2) (by positivity)
  classical
  refine ⟨htf.toFinset.card, fun u => ?_⟩
  have hmem : ∀ i : ℕ, ∃ c ∈ t, ((u ^ i : Matrix.unitaryGroup (Fin n) ℂ) : Mat) ∈
      Metric.ball c (ε / 2) := by
    intro i
    have : ((u ^ i : Matrix.unitaryGroup (Fin n) ℂ) : Mat) ∈ Metric.closedBall (0 : Mat) 1 := by
      rw [Metric.mem_closedBall, dist_zero_right]
      exact norm_coe_unitary_le _
    have := hcov this
    rw [Set.mem_iUnion₂] at this
    obtain ⟨c, hc, hb⟩ := this
    exact ⟨c, hc, hb⟩
  choose c hct hcb using hmem
  obtain ⟨i, hi, j, hj, hne, heq⟩ := Finset.exists_ne_map_eq_of_card_lt_of_maps_to
    (s := Finset.range (htf.toFinset.card + 1)) (t := htf.toFinset) (f := c)
    (by simp) (fun i _ => htf.mem_toFinset.2 (hct i))
  simp only [Finset.mem_range] at hi hj
  have key : ∀ a b : ℕ, a < b → b < htf.toFinset.card + 1 → c a = c b →
      ∃ m, 1 ≤ m ∧ m ≤ htf.toFinset.card ∧ uLen (u ^ m) ≤ ε := by
    intro a b hab hb hc
    refine ⟨b - a, by omega, by omega, ?_⟩
    rw [← norm_pow_sub_pow u hab.le, ← dist_eq_norm]
    have h1 := hcb a
    have h2 := hcb b
    rw [hc] at h1
    rw [Metric.mem_ball] at h1 h2
    linarith [dist_triangle_right ((u ^ a : Matrix.unitaryGroup (Fin n) ℂ) : Mat)
      ((u ^ b : Matrix.unitaryGroup (Fin n) ℂ) : Mat) (c b)]
  rcases lt_or_gt_of_ne hne with h | h
  · exact key i j h hj heq
  · exact key j i h hi heq.symm

end TopologyByExample.OpenProblems.Solutions.TbeOp0461

end

end _Consolidated_005

-- Source: TbeOp0465/Action.lean
section _Consolidated_006

/-!
# Continuity of the action of the lifted shifts

We prove that the acting group `Gsub` (with the topology of pointwise convergence) acts jointly
continuously on the ultrametric space `Pt` (`continuous_act`).

The key estimate (`dist_lift_le`) is a version of Pestov's observation (*A topological
transformation group without non-trivial equivariant compactifications*, Adv. Math. 311 (2017),
proof of Lemma 5.2) that a transformation cannot increase small distances by more than a factor of
two: in a small ball around `p`, a lift `lift a` moves points by at most `2 ^ (E + 1)` times the
radius, where `E` bounds the shifts of the (at most two) slots attached to `p`. Fixing finitely
many points of these slots fixes the shifts, which gives joint continuity.

The details are our own (the tree ultrametric replaces Pestov's path pseudometrics).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0465

open Pt

theorem shiftPos_outerPos (e : Bool → ℕ → ℤ) (s : Bool) (k : ℕ) :
    shiftPos e (outerPos s k) = outerPos s k := by
  cases k <;> rfl

theorem fan_ne_root (x y : Pt) (n : ℕ) (p : Pos) : Pt.fan x y n p ≠ .base false := by
  intro h; cases h

theorem lift_fan_ne_root (a : Slot → ℤ) (x y : Pt) (n : ℕ) (p : Pos) :
    lift a (Pt.fan x y n p) ≠ .base false := by
  rw [lift_fan]; exact fan_ne_root _ _ _ _

/-- A tip or a mark keeps its weight and is sent to a child of the image of its parent. -/
theorem dist_lift_par_of_not_slot (a : Slot → ℤ) (x y : Pt) (n : ℕ) (p : Pos)
    (hp : ∀ s k j, p ≠ .slot s k j) :
    dist (lift a (.fan x y n p)) (lift a (par (.fan x y n p))) = wt (.fan x y n p) := by
  cases p with
  | slot s k j => exact absurd rfl (hp s k j)
  | tip =>
    have : lift a (par (.fan x y n .tip)) = par (lift a (.fan x y n .tip)) := rfl
    rw [this, dist_par (lift_fan_ne_root _ _ _ _ _)]; rfl
  | mark s k =>
    have : lift a (par (.fan x y n (.mark s k))) = par (lift a (.fan x y n (.mark s k))) := by
      cases s <;> rfl
    rw [this, dist_par (lift_fan_ne_root _ _ _ _ _)]; rfl

theorem lift_fan_mark (a : Slot → ℤ) (x y : Pt) (n : ℕ) (s : Bool) (k : ℕ) :
    lift a (.fan x y n (.mark s k)) = .fan (lift a x) (lift a y) n (.mark s k) := rfl

theorem lift_fan_outer (a : Slot → ℤ) (x y : Pt) (n : ℕ) (s : Bool) (k : ℕ) :
    lift a (.fan x y n (outerPos s k)) = .fan (lift a x) (lift a y) n (outerPos s k) := by
  rw [lift_fan, shiftPos_outerPos]

theorem par_slot (x y : Pt) (n : ℕ) (s : Bool) (k : ℕ) (j : ℤ) :
    par (.fan x y n (.slot s k j)) =
      if j ≤ 0 then .fan x y n (.mark s k) else .fan x y n (outerPos s k) := rfl

theorem lift_par_slot (a : Slot → ℤ) (x y : Pt) (n : ℕ) (s : Bool) (k : ℕ) (j : ℤ) :
    lift a (par (.fan x y n (.slot s k j))) =
      if j ≤ 0 then .fan (lift a x) (lift a y) n (.mark s k)
      else .fan (lift a x) (lift a y) n (outerPos s k) := by
  rw [par_slot]; split_ifs
  · rfl
  · exact lift_fan_outer _ _ _ _ _ _

theorem wt_slot (x y : Pt) (n : ℕ) (s : Bool) (k : ℕ) (j : ℤ) :
    wt (.fan x y n (.slot s k j)) = 2⁻¹ ^ (k + 2) * 2⁻¹ ^ j.natAbs := rfl

/-- A slot point whose shift does not cross zero stays a child of the image of its parent. -/
theorem dist_lift_par_slot_same (a : Slot → ℤ) (x y : Pt) (n : ℕ) (s : Bool) (k : ℕ) (j : ℤ)
    (h : j ≤ 0 ↔ j + a (x, y, n, s, k) ≤ 0) :
    dist (lift a (.fan x y n (.slot s k j))) (lift a (par (.fan x y n (.slot s k j)))) =
      (2⁻¹ : ℝ) ^ (k + 2) * 2⁻¹ ^ (j + a (x, y, n, s, k)).natAbs := by
  have hl : lift a (.fan x y n (.slot s k j)) =
      .fan (lift a x) (lift a y) n (.slot s k (j + a (x, y, n, s, k))) := rfl
  have : lift a (par (.fan x y n (.slot s k j))) = par (lift a (.fan x y n (.slot s k j))) := by
    rw [lift_par_slot, hl, par_slot]
    by_cases hj : j ≤ 0
    · simp only [hj, (h.1 hj), ↓reduceIte]
    · have hj' : ¬ j + a (x, y, n, s, k) ≤ 0 := fun h' => hj (h.2 h')
      simp only [hj, hj', ↓reduceIte]
  rw [this, dist_par (lift_fan_ne_root _ _ _ _ _), hl, wt_slot]
  push_cast; rfl

theorem dist_mark_mark (X Y : Pt) (n : ℕ) (s : Bool) (k k' : ℕ) :
    dist (Pt.fan X Y n (.mark s k)) (Pt.fan X Y n (.mark s k')) ≤
      max ((2⁻¹ : ℝ) ^ (k + 1)) (2⁻¹ ^ (k' + 1)) := by
  have := dist_le_of_par_eq (fan_ne_root X Y n (.mark s k)) (fan_ne_root X Y n (.mark s k'))
    (by cases s <;> rfl)
  simpa only [inv_pow, le_max_iff, wt, NNReal.coe_inv, NNReal.coe_pow, NNReal.coe_ofNat] using this

/-- A slot point next to marks only moves by at most `2⁻¹ ^ k` from the image of its parent. -/
theorem dist_lift_par_slot_le (a : Slot → ℤ) (x y : Pt) (n : ℕ) (s : Bool) (k : ℕ) (j : ℤ)
    (hk : 1 ≤ k) :
    dist (lift a (.fan x y n (.slot s k j))) (lift a (par (.fan x y n (.slot s k j)))) ≤
      (2⁻¹ : ℝ) ^ k := by
  obtain ⟨k, rfl⟩ : ∃ k', k = k' + 1 := ⟨k - 1, by omega⟩
  set X := lift a x
  set Y := lift a y
  set j' := j + a (x, y, n, s, k + 1)
  have hl : lift a (.fan x y n (.slot s (k + 1) j)) = .fan X Y n (.slot s (k + 1) j') := rfl
  have hpar : par (Pt.fan X Y n (.slot s (k + 1) j')) =
      if j' ≤ 0 then .fan X Y n (.mark s (k + 1)) else .fan X Y n (.mark s k) := rfl
  have hlp : lift a (par (.fan x y n (.slot s (k + 1) j))) =
      if j ≤ 0 then .fan X Y n (.mark s (k + 1)) else .fan X Y n (.mark s k) := by
    rw [lift_par_slot]; rfl
  have h2 : (2⁻¹ : ℝ) ^ (k + 1 + 1) ≤ 2⁻¹ ^ (k + 1) :=
    pow_le_pow_of_le_one (by norm_num) (by norm_num) (by omega)
  have hw : (wt (Pt.fan X Y n (.slot s (k + 1) j')) : ℝ) ≤ 2⁻¹ ^ (k + 1) := by
    rw [wt_slot]; push_cast
    calc (2⁻¹ : ℝ) ^ (k + 1 + 2) * 2⁻¹ ^ j'.natAbs ≤ 2⁻¹ ^ (k + 1 + 2) * 1 := by
          gcongr; exact pow_le_one₀ (by norm_num) (by norm_num)
      _ ≤ 2⁻¹ ^ (k + 1) := by
          rw [mul_one]; exact pow_le_pow_of_le_one (by norm_num) (by norm_num) (by omega)
  have hmm : ∀ k₁ k₂ : ℕ, k₁ ∈ ({k, k + 1} : Set ℕ) → k₂ ∈ ({k, k + 1} : Set ℕ) →
      dist (Pt.fan X Y n (.mark s k₁)) (Pt.fan X Y n (.mark s k₂)) ≤ (2⁻¹ : ℝ) ^ (k + 1) := by
    intro k₁ k₂ h₁ h₂
    refine (dist_mark_mark X Y n s k₁ k₂).trans (max_le ?_ ?_)
    · rcases h₁ with rfl | rfl
      · exact le_rfl
      · exact h2
    · rcases h₂ with rfl | rfl
      · exact le_rfl
      · exact h2
  rw [hl, hlp]
  calc dist (Pt.fan X Y n (.slot s (k + 1) j')) _
      ≤ max (dist (Pt.fan X Y n (.slot s (k + 1) j')) (par (Pt.fan X Y n (.slot s (k + 1) j'))))
          (dist (par (Pt.fan X Y n (.slot s (k + 1) j')))
            (if j ≤ 0 then Pt.fan X Y n (.mark s (k + 1)) else .fan X Y n (.mark s k))) :=
        dist_le_max _ _ _
    _ ≤ (2⁻¹ : ℝ) ^ (k + 1) := by
        refine max_le ?_ ?_
        · rw [dist_par (fan_ne_root _ _ _ _)]; exact hw
        · rw [hpar]
          split_ifs
          · exact hmm _ _ (by simp) (by simp)
          · exact hmm _ _ (by simp) (by simp)
          · exact hmm _ _ (by simp) (by simp)
          · exact hmm _ _ (by simp) (by simp)

/-- The slots attached to a point (whose points have it as parent). -/
def adj : Pt → Finset Slot
  | .fan x y n (.mark s k) => {(x, y, n, s, k), (x, y, n, s, k + 1)}
  | .fan x y n .tip => {(x, y, n, false, 0), (x, y, n, true, 0)}
  | _ => ∅

theorem mem_adj_of_par_eq {x y : Pt} {n : ℕ} {s : Bool} {k : ℕ} {j : ℤ} {p : Pt}
    (h : par (.fan x y n (.slot s k j)) = p) : (x, y, n, s, k) ∈ adj p := by
  subst h
  rw [par_slot]
  split_ifs
  · simp only [adj, Finset.mem_insert, Finset.mem_singleton, Prod.mk.injEq, Nat.left_eq_add,
      one_ne_zero, and_false, or_false]
  · cases k with
    | zero => cases s <;> simp [outerPos, adj]
    | succ k => simp only [adj, outerPos, Finset.mem_insert, Prod.mk.injEq, Nat.add_eq_left,
        one_ne_zero, and_false, Finset.mem_singleton, or_true]

theorem natAbs_add_ge (j d : ℤ) : j.natAbs ≤ (j + d).natAbs + d.natAbs := by omega

/-- The key estimate: in a small ball around `p`, `lift a` moves points by at most
`2 ^ (E + 1)` times the radius, where `E` bounds the shifts of the slots attached to `p`. -/
theorem dist_lift_le (a : Slot → ℤ) (p : Pt) (E : ℕ)
    (hE : ∀ t ∈ adj p, (a t).natAbs ≤ E) {η : ℝ} (hη0 : 0 ≤ η) (hη1 : η ≤ 1 / 2)
    (hη2 : η ≤ wt p * 2⁻¹ ^ (E + 3)) (q : Pt) (hpq : p ∈ anc q)
    (hw : ∀ r ∈ anc q, r ∉ anc p → (wt r : ℝ) < η) :
    dist (lift a q) (lift a p) ≤ 2 ^ (E + 1) * η := by
  have hpow : (1 : ℝ) ≤ 2 ^ (E + 1) := one_le_pow₀ (by norm_num)
  induction q using par_induction with
  | h0 =>
    simp only [anc, Bool.false_eq_true, ↓reduceIte, Finset.mem_singleton] at hpq
    subst hpq; simp only [dist_self]; positivity
  | hs q hq ih =>
    by_cases hqp : q = p
    · subst hqp; simp only [dist_self]; positivity
    have hqp' : q ∉ anc p := fun h => by
      rcases eq_or_rank_lt_of_mem_anc h with h | h
      · exact hqp h
      rcases eq_or_rank_lt_of_mem_anc hpq with h' | h'
      · exact hqp h'.symm
      · omega
    have hwq : (wt q : ℝ) < η := hw q (mem_anc_self q) hqp'
    have hpq' : p ∈ anc (par q) := by
      rw [anc_eq hq, Finset.mem_insert] at hpq
      exact hpq.resolve_left (Ne.symm hqp)
    have hsub : anc (par q) ⊆ anc q := anc_subset_of_mem
      (by rw [anc_eq hq]; exact Finset.mem_insert_of_mem (mem_anc_self _))
    have ih' := ih hpq' (fun r hr hr' => hw r (hsub hr) hr')
    -- the step from `q` to its parent
    have step : dist (lift a q) (lift a (par q)) ≤ 2 ^ (E + 1) * η := by
      cases q with
      | base b =>
        cases b
        · exact absurd rfl hq
        · have : dist (lift a (.base true)) (lift a (par (.base true))) = 1 := by
            have := dist_par (q := .base true) (by simp)
            simpa only [lift, par, wt, NNReal.coe_one] using this
          rw [this]
          have : (wt (Pt.base true) : ℝ) = 1 := by simp only [wt, NNReal.coe_one]
          linarith [hwq, this, hη1]
      | fan x y n p' =>
        cases p' with
        | tip =>
          rw [dist_lift_par_of_not_slot a x y n .tip (by intros; simp)]
          nlinarith
        | mark s k =>
          rw [dist_lift_par_of_not_slot a x y n (.mark s k) (by intros; simp)]
          nlinarith
        | slot s k j =>
          by_cases hpar : par (.fan x y n (.slot s k j)) = p
          · -- first step: the shift is bounded by `E`
            have hd := hE _ (mem_adj_of_par_eq hpar)
            set d := a (x, y, n, s, k)
            have hwp : (wt p : ℝ) ≤ 2⁻¹ ^ k := by
              rw [← hpar, par_slot]
              split_ifs
              · simp only [wt]; push_cast
                exact pow_le_pow_of_le_one (by norm_num) (by norm_num) (by omega)
              · cases k with
                | zero => simp only [wt, outerPos, NNReal.coe_one, pow_zero, Std.le_refl]
                | succ k => simp only [wt, outerPos, inv_pow, NNReal.coe_inv, NNReal.coe_pow,
                    NNReal.coe_ofNat, Std.le_refl]
            have hwq' : (2⁻¹ : ℝ) ^ (k + 2) * 2⁻¹ ^ j.natAbs < 2⁻¹ ^ k * 2⁻¹ ^ (E + 3) := by
              have := hwq; rw [wt_slot] at this; push_cast at this
              calc _ < η := this
                _ ≤ wt p * 2⁻¹ ^ (E + 3) := hη2
                _ ≤ _ := by gcongr
            have hj : E + 1 < j.natAbs := by
              rw [← pow_add, ← pow_add] at hwq'
              have := (pow_lt_pow_iff_right_of_lt_one₀ (by norm_num : (0 : ℝ) < 2⁻¹)
                (by norm_num)).1 hwq'
              omega
            have hsame : j ≤ 0 ↔ j + d ≤ 0 := by omega
            rw [dist_lift_par_slot_same a x y n s k j hsame]
            have h1 : (2⁻¹ : ℝ) ^ (j + d).natAbs ≤ 2 ^ E * 2⁻¹ ^ j.natAbs := by
              have hle : j.natAbs ≤ (j + d).natAbs + E := by omega
              calc (2⁻¹ : ℝ) ^ (j + d).natAbs
                  = 2 ^ E * 2⁻¹ ^ ((j + d).natAbs + E) := by
                    rw [pow_add, mul_comm (2⁻¹ ^ _ : ℝ), ← mul_assoc, ← mul_pow]; norm_num
                _ ≤ 2 ^ E * 2⁻¹ ^ j.natAbs :=
                    mul_le_mul_of_nonneg_left
                      (pow_le_pow_of_le_one (by norm_num) (by norm_num) hle) (by positivity)
            have hwq2 := hwq; rw [wt_slot] at hwq2; push_cast at hwq2
            calc (2⁻¹ : ℝ) ^ (k + 2) * 2⁻¹ ^ (j + d).natAbs
                ≤ 2⁻¹ ^ (k + 2) * (2 ^ E * 2⁻¹ ^ j.natAbs) := by gcongr
              _ = 2 ^ E * (2⁻¹ ^ (k + 2) * 2⁻¹ ^ j.natAbs) := by ring
              _ ≤ 2 ^ E * η := by gcongr
              _ ≤ 2 ^ (E + 1) * η := by
                  gcongr
                  · norm_num
                  · omega
          · -- later steps: the parent has small weight
            have hpar' : par (.fan x y n (.slot s k j)) ∉ anc p := fun h => by
              rcases eq_or_rank_lt_of_mem_anc h with h | h
              · exact hpar h
              rcases eq_or_rank_lt_of_mem_anc hpq' with h' | h'
              · exact hpar h'.symm
              · omega
            have hwpar : (wt (par (.fan x y n (.slot s k j))) : ℝ) < η :=
              hw _ (hsub (mem_anc_self _)) hpar'
            have hwpar' : (wt (par (.fan x y n (.slot s k j))) : ℝ) < 1 / 2 :=
              lt_of_lt_of_le hwpar hη1
            rw [par_slot] at hwpar hwpar'
            split_ifs at hwpar hwpar' with hj
            · -- parent `mark s k`, so `k ≥ 1`
              simp only [wt] at hwpar hwpar'; push_cast at hwpar hwpar'
              have hk : 1 ≤ k := by
                by_contra hk
                have : k = 0 := by omega
                subst this; norm_num at hwpar'
              refine (dist_lift_par_slot_le a x y n s k j hk).trans ?_
              have : (2⁻¹ : ℝ) ^ k = 2 * 2⁻¹ ^ (k + 1) := by rw [pow_succ]; ring
              rw [this]
              have h4 : (2 : ℝ) ≤ 2 ^ (E + 1) := by
                calc (2 : ℝ) = 2 ^ 1 := by norm_num
                  _ ≤ 2 ^ (E + 1) := pow_le_pow_right₀ (by norm_num) (by omega)
              nlinarith
            · -- parent the outer mark (the tip is excluded by its weight)
              cases k with
              | zero => simp [outerPos, wt] at hwpar'; norm_num at hwpar'
              | succ k =>
                simp only [outerPos, wt] at hwpar; push_cast at hwpar
                refine (dist_lift_par_slot_le a x y n s (k + 1) j (by omega)).trans ?_
                nlinarith
    calc dist (lift a q) (lift a p)
        ≤ max (dist (lift a q) (lift a (par q))) (dist (lift a (par q)) (lift a p)) :=
          dist_le_max _ _ _
      _ ≤ 2 ^ (E + 1) * η := max_le step ih'

/-- The action of the acting group on `Pt`. -/
def act (g : Gsub) (p : Pt) : Pt := (g : Equiv.Perm Pt) p

/-- Points of the slots attached to `p`, used to pin down the shifts near `p`. -/
def pins (p : Pt) : Finset Pt :=
  (adj p).image fun t => .fan t.1 t.2.1 t.2.2.1 (.slot t.2.2.2.1 t.2.2.2.2 0)

theorem eq_of_agree_pin {a b : Slot → ℤ} {t : Slot}
    (h : lift a (.fan t.1 t.2.1 t.2.2.1 (.slot t.2.2.2.1 t.2.2.2.2 0)) =
      lift b (.fan t.1 t.2.1 t.2.2.1 (.slot t.2.2.2.1 t.2.2.2.2 0))) : a t = b t := by
  simp only [lift, shiftPos, zero_add, Pt.fan.injEq, Pos.slot.injEq, true_and] at h
  exact h.2.2

theorem continuous_act : Continuous fun x : Gsub × Pt => act x.1 x.2 := by
  refine continuous_iff_continuousAt.2 fun ⟨σ0, p0⟩ => ?_
  obtain ⟨a0, ha0⟩ := exists_lift σ0
  rw [ContinuousAt, Metric.tendsto_nhds]
  intro ε hε
  set E : ℕ := ∑ t ∈ adj p0, (a0 t).natAbs
  set η : ℝ := min (1 / 2) (min (wt p0 * 2⁻¹ ^ (E + 3)) (ε / 2 ^ (E + 2)))
  have hηpos : 0 < η := by
    have := wt_pos p0
    simp only [η, lt_min_iff]
    refine ⟨by norm_num, by positivity, by positivity⟩
  have hη1 : η ≤ 1 / 2 := min_le_left _ _
  have hη2 : η ≤ wt p0 * 2⁻¹ ^ (E + 3) := (min_le_right _ _).trans (min_le_left _ _)
  have hη3 : η ≤ ε / 2 ^ (E + 2) := (min_le_right _ _).trans (min_le_right _ _)
  have hηw : η ≤ wt p0 := hη2.trans (mul_le_of_le_one_right (wt p0).property
    (pow_le_one₀ (by norm_num) (by norm_num)))
  have hW := setOf_agree_mem_nhds σ0 (insert p0 (pins p0))
  have hB : Metric.ball p0 η ∈ 𝓝 p0 := Metric.ball_mem_nhds p0 hηpos
  rw [nhds_prod_eq]
  filter_upwards [prod_mem_prod hW hB] with ⟨g, q⟩ ⟨hg, hq⟩
  simp only [Set.mem_ofPred_eq, Finset.mem_insert] at hg
  simp only [Metric.mem_ball] at hq
  obtain ⟨a, ha⟩ := exists_lift g
  have hgp : (g : Equiv.Perm Pt) p0 = (σ0 : Equiv.Perm Pt) p0 := hg p0 (Or.inl rfl)
  have hE : ∀ t ∈ adj p0, (a t).natAbs ≤ E := by
    intro t ht
    have hpin := hg (.fan t.1 t.2.1 t.2.2.1 (.slot t.2.2.2.1 t.2.2.2.2 0))
      (Or.inr (Finset.mem_image_of_mem _ ht))
    rw [ha, ha0] at hpin
    rw [eq_of_agree_pin hpin]
    exact Finset.single_le_sum (f := fun t => (a0 t).natAbs) (fun _ _ => Nat.zero_le _) ht
  obtain ⟨hanc, hw⟩ := mem_anc_of_dist_lt hq hηw
  have key := dist_lift_le a p0 E hE hηpos.le hη1 hη2 q hanc hw
  change dist ((g : Equiv.Perm Pt) q) ((σ0 : Equiv.Perm Pt) p0) < ε
  rw [← hgp, ha]
  calc dist (lift a q) (lift a p0) ≤ 2 ^ (E + 1) * η := key
    _ ≤ 2 ^ (E + 1) * (ε / 2 ^ (E + 2)) := by gcongr
    _ = ε / 2 := by rw [pow_succ 2 (E + 1)]; field_simp
    _ < ε := by linarith

end TopologyByExample.OpenProblems.Solutions.TbeOp0465

end

end _Consolidated_006

-- Source: TbeOp0635/SigmaCompact.lean
section _Consolidated_007

/-!
# Lindelöf scattered subsets of compact spaces with point-countable families are σ-compact

Let `K` be a compact Hausdorff space such that for every point `p` there is a family of open
`F_σ` sets avoiding `p`, covering `K \ {p}`, and point-countable. Then every Lindelöf scattered
subset of `K` is σ-compact.

This is the argument of the proof of Theorem 1.2 of Avilés and Krupski, specialised to a compact
ambient space carrying the required families (for a compact subset of a Σ-product of real lines
the families are their sets `U_{ξ,n}`; there is then no need for the compactifications `K_γ`).
Their induction on the Cantor–Bendixson rank of the subspace is organised here as a minimal
counterexample: call a point `y ∈ Y` *good* if some open `W ∋ y` has `closure W ∩ Y` σ-compact.
If some point is not good, an isolated non-good point `p` and a closed neighbourhood of it give a
Lindelöf scattered set in which only `p` can fail to be good, and the successor step of their
proof (Lemma 2.4, then Lemma 2.3, then compactness) shows that `p` is good after all.

Lemma 2.3 (Tkachuk's Lemma 3.1, whose proof is not reproduced by Avilés and Krupski; Tkachuk's
paper was not read) is proved here by the standard argument with decreasing open approximations.

## Main results

* `isGδ_of_pointFinite`: Lemma 2.3.
* `isSigmaCompact_of_good`: the successor step.
* `isSigmaCompact_of_isLindelof_of_isScatteredSet`: the theorem.

## References

* A. Avilés and M. Krupski, *Every Lindelöf scattered subspace of a Σ-product of real lines is
  σ-compact*, Topology Appl. 363 (2025) 109234 (arXiv:2411.10035), Lemma 2.3 and the proof of
  Theorem 1.2.
* V. V. Tkachuk, *Lindelöf scattered subspaces of nice σ-products are σ-compact*, Houston J.
  Math. 48 (2022) 171–181, Lemma 3.1 (cited via Avilés and Krupski; not read).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0635

variable {K : Type} [TopologicalSpace K]

/-- **Lemma 2.3** (Tkachuk). If `G t` are `G_δ` sets missing `X`, with an open expansion `V t`
point-finite on `X`, then some `G_δ` set contains every `G t` and misses `X`. -/
theorem isGδ_of_pointFinite {ι : Type} {X : Set K} (V G : ι → Set K)
    (hV : ∀ t, IsOpen (V t)) (hG : ∀ t, IsGδ (G t)) (hGV : ∀ t, G t ⊆ V t)
    (hGX : ∀ t, Disjoint (G t) X) (hfin : ∀ x ∈ X, {t | x ∈ V t}.Finite) :
    ∃ G' : Set K, IsGδ G' ∧ (⋃ t, G t) ⊆ G' ∧ Disjoint G' X := by
  classical
  choose O hO hGO using fun t ↦ isGδ_iff_eq_iInter_nat.1 (hG t)
  let P : ι → ℕ → Set K := fun t n ↦ V t ∩ ⋂ i ∈ Finset.range (n + 1), O t i
  have hP : ∀ t n, IsOpen (P t n) := fun t n ↦
    (hV t).inter (isOpen_biInter_finset fun i _ ↦ hO t i)
  refine ⟨⋂ n, ⋃ t, P t n, IsGδ.iInter_of_isOpen fun n ↦ isOpen_iUnion fun t ↦ hP t n,
    ?_, ?_⟩
  · intro y hy
    obtain ⟨t, hyt⟩ := mem_iUnion.1 hy
    have hyO : y ∈ ⋂ n, O t n := hGO t ▸ hyt
    exact mem_iInter.2 fun n ↦ mem_iUnion.2 ⟨t, hGV t hyt,
      mem_iInter₂.2 fun i _ ↦ mem_iInter.1 hyO i⟩
  · rw [Set.disjoint_left]
    intro x hxG hxX
    have hnot : ∀ t, x ∈ V t → ∃ i, x ∉ O t i := by
      intro t _
      by_contra hcon
      push Not at hcon
      have : x ∈ G t := hGO t ▸ mem_iInter.2 hcon
      exact Set.disjoint_left.1 (hGX t) this hxX
    choose! idx hidx using hnot
    let N := (hfin x hxX).toFinset.sup idx
    obtain ⟨t, hxV, hxO⟩ := mem_iUnion.1 (mem_iInter.1 hxG N)
    have hle : idx t ≤ N := Finset.le_sup ((hfin x hxX).mem_toFinset.2 hxV)
    exact hidx t hxV (mem_iInter₂.1 hxO (idx t) (Finset.mem_range.2 (Nat.lt_succ_of_le hle)))

/-- The intersection of a σ-compact set with a closed set is σ-compact. -/
theorem IsSigmaCompact.inter_isClosed {s t : Set K} (hs : IsSigmaCompact s)
    (ht : IsClosed t) : IsSigmaCompact (s ∩ t) := by
  obtain ⟨c, hc, rfl⟩ := hs
  exact ⟨fun n ↦ c n ∩ t, fun n ↦ (hc n).inter_right ht, by rw [iUnion_inter]⟩

/-- A point `y` of `Y` is *good* if it has an open neighbourhood `W` with `closure W ∩ Y`
σ-compact. -/
def IsGoodPoint (Y : Set K) (y : K) : Prop :=
  ∃ W : Set K, IsOpen W ∧ y ∈ W ∧ IsSigmaCompact (closure W ∩ Y)

/-- If every point of `F ∩ Y` is good, `F` is closed and `Y` is Lindelöf, then `F ∩ Y` is
σ-compact. -/
theorem isSigmaCompact_inter_of_good {Y F : Set K} (hY : IsLindelof Y) (hF : IsClosed F)
    (hgood : ∀ y ∈ Y ∩ F, IsGoodPoint Y y) : IsSigmaCompact (F ∩ Y) := by
  choose W hWo hyW hWs using hgood
  let W' : ↥(Y ∩ F) → Set K := fun y ↦ W y.val y.property
  obtain ⟨r, hr, hcov⟩ := (hY.inter_right hF).elim_countable_subcover W'
    (fun y ↦ hWo _ _) fun y hy ↦ mem_iUnion.2 ⟨⟨y, hy⟩, hyW y hy⟩
  have heq : F ∩ Y = ⋃ y ∈ r, (closure (W' y) ∩ Y) ∩ F := by
    apply Subset.antisymm
    · intro z hz
      obtain ⟨y, hyr, hzy⟩ := mem_iUnion₂.1 (hcov ⟨hz.2, hz.1⟩)
      exact mem_iUnion₂.2 ⟨y, hyr, ⟨subset_closure hzy, hz.2⟩, hz.1⟩
    · exact iUnion₂_subset fun y _ _ ⟨⟨_, hzY⟩, hzF⟩ ↦ ⟨hzF, hzY⟩
  rw [heq]
  exact isSigmaCompact_biUnion hr fun y _ ↦ IsSigmaCompact.inter_isClosed (hWs _ _) hF

/-- A family of open `F_σ` sets avoiding `p`, covering the complement of `p`, and
point-countable: the family `U` of the proof of Theorem 1.2 of Avilés and Krupski. -/
def IsPointFamily (p : K) (𝒰 : Set (Set K)) : Prop :=
  (∀ U ∈ 𝒰, IsOpen U ∧ ∃ F : ℕ → Set K, (∀ n, IsClosed (F n) ∧ p ∉ F n) ∧ U = ⋃ n, F n) ∧
    ⋃₀ 𝒰 = {p}ᶜ ∧ ∀ x, {U ∈ 𝒰 | x ∈ U}.Countable

/-- A set whose complement in a compact space is a `G_δ` set is σ-compact. -/
theorem isSigmaCompact_of_isGδ_compl [CompactSpace K] {Y : Set K} (h : IsGδ Yᶜ) :
    IsSigmaCompact Y := by
  obtain ⟨O, hO, hYO⟩ := isGδ_iff_eq_iInter_nat.1 h
  refine ⟨fun n ↦ (O n)ᶜ, fun n ↦ (hO n).isClosed_compl.isCompact, ?_⟩
  rw [← compl_iInter, ← hYO, compl_compl]

/-- **The successor step of the proof of Theorem 1.2.** Let `Y` be a Lindelöf scattered subset of
a compact Hausdorff space, `p ∈ Y`, and suppose that every point of `Y` other than `p` is good and
that `p` has a family as in `IsPointFamily`. Then `Y` is σ-compact. -/
theorem isSigmaCompact_of_good [CompactSpace K] [T2Space K] {Y : Set K} {p : K}
    (hY : IsLindelof Y) (hsc : IsScatteredSet Y) (hp : p ∈ Y)
    (hgood : ∀ y ∈ Y, y ≠ p → IsGoodPoint Y y) {𝒰 : Set (Set K)} (h𝒰 : IsPointFamily p 𝒰) :
    IsSigmaCompact Y := by
  obtain ⟨hU, hcov, hcount⟩ := h𝒰
  -- traces of members of `𝒰` are σ-compact
  have htr : ∀ U ∈ 𝒰, IsSigmaCompact (U ∩ Y) := by
    intro U hU𝒰
    obtain ⟨-, F, hF, rfl⟩ := hU U hU𝒰
    rw [iUnion_inter]
    exact isSigmaCompact_iUnion _ fun n ↦
      isSigmaCompact_inter_of_good hY (hF n).1 fun y hy ↦
        hgood y hy.1 fun hyp ↦ (hF n).2 (hyp ▸ hy.2)
  choose! k hkc hkeq using htr
  have hdata : AlsterData Y 𝒰 k :=
    { scattered := hsc
      countable := fun x _ ↦ hcount x
      compact := hkc
      subset := fun U hU n ↦ (hkeq U hU) ▸ subset_iUnion (k U) n
      cover := fun U hU ↦ (hkeq U hU).symm.subset }
  obtain ⟨B, hBc, hBcov, hBfin⟩ := exists_blocks 𝒰 hdata
  -- the sets `V b` and `G b`
  let V : B → Set K := fun b ↦ ⋃₀ b.val
  have hVo : ∀ b, IsOpen (V b) := fun b ↦
    isOpen_sUnion fun U hUb ↦ (hU U ((hBc b.val b.property).2 hUb)).1
  have hVY : ∀ b, IsSigmaCompact (V b ∩ Y) := fun b ↦ by
    simp only [V, sUnion_eq_biUnion, iUnion₂_inter]
    exact isSigmaCompact_biUnion (hBc b.val b.property).1 fun U hUb ↦
      ⟨k U, hkc U ((hBc b.val b.property).2 hUb), hkeq U ((hBc b.val b.property).2 hUb)⟩
  let G : B → Set K := fun b ↦ V b \ Y
  have hG : ∀ b, IsGδ (G b) := by
    intro b
    obtain ⟨c, hc, hceq⟩ := hVY b
    have : G b = V b ∩ ⋂ n, (c n)ᶜ := by
      ext z
      simp only [G, Set.mem_sdiff, mem_inter_iff, mem_iInter, mem_compl_iff]
      constructor
      · rintro ⟨hzV, hzY⟩
        exact ⟨hzV, fun n hzc ↦ hzY ((hceq ▸ mem_iUnion.2 ⟨n, hzc⟩ : z ∈ V b ∩ Y).2)⟩
      · rintro ⟨hzV, hzc⟩
        refine ⟨hzV, fun hzY ↦ ?_⟩
        have hz : z ∈ ⋃ n, c n := by
          rw [hceq]
          exact ⟨hzV, hzY⟩
        obtain ⟨n, hn⟩ := mem_iUnion.1 hz
        exact hzc n hn
    rw [this]
    exact (hVo b).isGδ.inter (IsGδ.iInter_of_isOpen fun n ↦ (hc n).isClosed.isOpen_compl)
  obtain ⟨G', hG'δ, hGG', hG'Y⟩ := isGδ_of_pointFinite V G hVo hG (fun b ↦ sdiff_subset)
    (fun b ↦ Set.disjoint_left.2 fun _ hz ↦ hz.2)
    (fun x hx ↦ ((hBfin x hx).preimage Subtype.val_injective.injOn).subset
      fun t ht ↦ ⟨t.property, ht⟩)
  -- `G'` is the complement of `Y`
  have hcompl : G' = Yᶜ := by
    apply Subset.antisymm
    · exact fun z hz hzY ↦ Set.disjoint_left.1 hG'Y hz hzY
    · intro z hzY
      have hzp : z ∈ ⋃₀ 𝒰 := hcov ▸ fun hzp ↦ hzY (hzp ▸ hp)
      obtain ⟨U, hU𝒰, hzU⟩ := hzp
      obtain ⟨b, hbB, hUb⟩ := hBcov U hU𝒰
      exact hGG' (mem_iUnion.2 ⟨⟨b, hbB⟩, ⟨U, hUb, hzU⟩, hzY⟩)
  exact isSigmaCompact_of_isGδ_compl (hcompl ▸ hG'δ)

/-- **Avilés–Krupski, Theorem 1.2, for a compact ambient space.** In a compact Hausdorff space in
which every point has a family as in `IsPointFamily`, every Lindelöf scattered subset is
σ-compact. -/
theorem isSigmaCompact_of_isLindelof_of_isScatteredSet [CompactSpace K] [T2Space K]
    (hfam : ∀ p : K, ∃ 𝒰, IsPointFamily p 𝒰) {Y : Set K} (hY : IsLindelof Y)
    (hsc : IsScatteredSet Y) : IsSigmaCompact Y := by
  by_cases hbad : ∀ y ∈ Y, IsGoodPoint Y y
  · simpa only [subset_univ,
      inf_of_le_right] using isSigmaCompact_inter_of_good hY isClosed_univ fun y hy ↦ hbad y hy.1
  push Not at hbad
  obtain ⟨p, ⟨hpY, hpbad⟩, O, hO, hOp⟩ :=
    hsc {y ∈ Y | ¬ IsGoodPoint Y y} (sep_subset _ _) hbad
  have hpO : p ∈ O := (hOp.symm ▸ mem_singleton p : p ∈ O ∩ _).1
  obtain ⟨t, htp, htc, htO⟩ := exists_mem_nhds_isClosed_subset (hO.mem_nhds hpO)
  set W := interior t
  have hpW : p ∈ W := mem_interior_iff_mem_nhds.2 htp
  have hWO : closure W ⊆ O := (closure_minimal interior_subset htc).trans htO
  exfalso
  apply hpbad
  refine ⟨W, isOpen_interior, hpW, ?_⟩
  obtain ⟨𝒰, h𝒰⟩ := hfam p
  refine isSigmaCompact_of_good (by simpa only [inter_comm] using hY.inter_right isClosed_closure)
    (hsc.mono inter_subset_right) ⟨subset_closure hpW, hpY⟩ ?_ h𝒰
  intro y hy hyp
  have hygood : IsGoodPoint Y y := by
    by_contra hng
    have : y ∈ O ∩ {y ∈ Y | ¬ IsGoodPoint Y y} := ⟨hWO hy.1, hy.2, hng⟩
    rw [hOp] at this
    exact hyp this
  obtain ⟨W', hW'o, hyW', hW's⟩ := hygood
  refine ⟨W', hW'o, hyW', ?_⟩
  have : closure W' ∩ (closure W ∩ Y) = (closure W' ∩ Y) ∩ closure W := by
    ext z
    simp only [mem_inter_iff]
    tauto
  rw [this]
  exact IsSigmaCompact.inter_isClosed hW's isClosed_closure

end TopologyByExample.OpenProblems.Solutions.TbeOp0635

end

end _Consolidated_007

-- Source: TbeOp2156/Units.lean
section _Consolidated_008

/-!
# Complementary positive units in the cubic order

The two norm equations constrain the trace. Reduction modulo five eliminates two of
the four possible traces for the larger of the two complementary biases.

The proof was written by an AI model (OpenAI's Codex, GPT-6.2 Astra) and checked by Claude
agents and by Lean.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

public section

open Polynomial
open scoped ComplexConjugate

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2156

private theorem norm_one {r : ℝ} {z : ℂ} (he : r ^ 3 + r ^ 2 - 1 = 0)
    (hz : z ^ 3 + z ^ 2 - 1 = 0)
    (hN : ∀ p : ℤ[X], ∃ N : ℤ, (N : ℝ) = aeval r p * Complex.normSq (aeval z p))
    (p v : ℤ[X]) (hs : 0 ≤ aeval r p) (hv : aeval r p * aeval r v = 1) :
    aeval r p * Complex.normSq (aeval z p) = 1 := by
  obtain ⟨N, h₁⟩ := hN p
  obtain ⟨M, h₂⟩ := hN v
  have hm : aeval z p * aeval z v = 1 := by
    have ht := transfer_zero he (p := p * v - 1) (by simp [hv]) z hz
    exact sub_eq_zero.mp (by simpa only [aeval_sub, map_mul, map_one] using ht)
  have hNM : (N : ℝ) * M = 1 := by
    rw [h₁, h₂, mul_mul_mul_comm, ← Complex.normSq_mul, hv, hm]
    simp only [map_one, mul_one]
  have hn := Int.eq_one_or_neg_one_of_mul_eq_one (show N * M = 1 by exact_mod_cast hNM)
  have hn' : 0 ≤ (N : ℝ) := h₁ ▸ mul_nonneg hs (Complex.normSq_nonneg _)
  rcases hn with h | h
  · simpa only [h, Int.cast_one] using h₁.symm
  · norm_num [h] at hn'

private theorem no_mod_five (t : ℤ) (ht : t = -2 ∨ t = 0) (y : ZMod 5) :
    y ^ 3 - (t : ZMod 5) * y ^ 2 + (t + 1 : ZMod 5) * y - 1 ≠ 0 := by
  rcases ht with rfl | rfl <;> revert y <;> decide

private theorem classify_larger {r s : ℝ} (hr : 0 < r) (hr' : r < 1)
    (he : r ^ 3 + r ^ 2 - 1 = 0) (hs : 1 / 2 ≤ s) (hs' : s ≤ 1)
    (p v w : ℤ[X]) (hps : aeval r p = s) (hv : s * aeval r v = 1)
    (hw : (1 - s) * aeval r w = 1) : s = r ∨ s = r ^ 2 := by
  obtain ⟨z, hz, hi⟩ := cubic_conjugate hr hr' he
  let u := aeval z p
  have h₁ : s * Complex.normSq u = 1 := by
    simpa only [hps, u] using norm_one he hz (fun q => (hi q).1) p v (by linarith) (hps ▸ hv)
  have h₂ : (1 - s) * (1 + Complex.normSq u - 2 * u.re) = 1 := by
    have h := norm_one he hz (fun q => (hi q).1) (1 - p) w
      (by simp [hps]; linarith) (by simpa [hps] using hw)
    simpa only [aeval_sub, map_one, hps, Complex.normSq_sub, one_mul, Complex.conj_re] using h
  obtain ⟨a, ha⟩ := (hi p).2
  change (a : ℝ) = aeval r p + 2 * u.re at ha
  rw [hps] at ha
  have eqn : s ^ 3 - (a : ℝ) * s ^ 2 + (a + 1) * s - 1 = 0 := by
    linear_combination (-s) * h₂ + (1 - s) * h₁ + (s - s ^ 2) * ha
  have hlow : -3 < (a : ℝ) := by
    have hn : Complex.normSq u ≤ 2 := by
      nlinarith [mul_nonneg (by linarith : 0 ≤ s - 1 / 2) (Complex.normSq_nonneg u)]
    by_contra! h
    have hh : u.re ≤ -(3/2) := by linarith
    nlinarith [Complex.re_sq_le_normSq u,
      mul_nonneg (by linarith : 0 ≤ -u.re - 3 / 2) (by linarith : 0 ≤ -u.re + 3 / 2)]
  have hhigh : (a : ℝ) < 2 := by
    by_contra! h
    have hs0 : 0 < s := by linarith
    nlinarith [mul_nonneg (sub_nonneg.mpr h) (mul_nonneg hs0.le (sub_nonneg.mpr hs')),
      mul_nonneg (by linarith : 0 ≤ 2 * s - 1) (sub_nonneg.mpr hs'), pow_pos hs0 3]
  have hn : ¬(a = -2 ∨ a = 0) := by
    intro h
    let q : ℤ[X] := p ^ 3 - C a * p ^ 2 + (C a + 1) * p - 1
    have hq : aeval r q = 0 := by simpa [q, hps] using eqn
    have h₅ := transfer_zero he hq (3 : ZMod 5) (by decide)
    exact no_mod_five a h (aeval (3 : ZMod 5) p) (by simpa [q] using h₅)
  have hlow' : (-3 : ℤ) < a := by exact_mod_cast hlow
  have hhigh' : a < (2 : ℤ) := by exact_mod_cast hhigh
  have hcases : a = -1 ∨ a = 1 := by omega
  rcases hcases with rfl | rfl
  · left
    have h : (s - r) * (s ^ 2 + s * r + r ^ 2 + s + r) = 0 := by
      norm_num at eqn
      linear_combination eqn - he
    have hp : 0 < s := by linarith
    exact sub_eq_zero.mp ((mul_eq_zero.mp h).resolve_right (by positivity))
  · right
    have hroot : (r ^ 2) ^ 3 - (r ^ 2) ^ 2 + 2 * r ^ 2 - 1 = 0 := by
      linear_combination (r ^ 3 - r ^ 2 + 1) * he
    have h : (s - r ^ 2) * (s ^ 2 + s * r ^ 2 + (r ^ 2) ^ 2 - s - r ^ 2 + 2) = 0 := by
      norm_num at eqn
      linear_combination eqn - hroot
    have hr₂ : r ^ 2 < 1 := by nlinarith [mul_pos hr (sub_pos.mpr hr')]
    have hs0 : 0 ≤ s := by linarith
    exact sub_eq_zero.mp ((mul_eq_zero.mp h).resolve_right (ne_of_gt (by
      nlinarith [sq_nonneg s, sq_nonneg (r ^ 2), mul_nonneg hs0 (sq_nonneg r)])))

/-- Classification of positive complementary units when both have inverses in the cubic order. -/
theorem classify_bias {r s : ℝ} (hr : 0 < r) (hr' : r < 1)
    (he : r ^ 3 + r ^ 2 - 1 = 0) (hs : 0 ≤ s) (hs' : s ≤ 1)
    (p v w : ℤ[X]) (hps : aeval r p = s) (hv : s * aeval r v = 1)
    (hw : (1 - s) * aeval r w = 1) :
    s = r ∨ s = 1 - r ∨ s = r ^ 2 ∨ s = 1 - r ^ 2 := by
  by_cases h : 1 / 2 ≤ s
  · rcases classify_larger hr hr' he h hs' p v w hps hv hw with e | e <;> tauto
  · rcases classify_larger hr hr' he (show 1 / 2 ≤ 1 - s by linarith) (by linarith)
      (1 - p) w v (by simp [hps]) hw (by simpa using hv) with e | e
    · exact Or.inr (Or.inl (by linarith))
    · exact Or.inr (Or.inr (Or.inr (by linarith)))

end TopologyByExample.OpenProblems.Solutions.TbeOp2156

end

end _Consolidated_008

-- Source: TbeOp4041/WedgeCover.lean
section _Consolidated_009

/-!
# Refining open covers of the finite wedge

A tree cover can be adjusted so the base point belongs to one specified set.
After this adjustment, three copies of the cover can be joined at that vertex.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction of
Evgenii Pavlov.
-/

@[expose] public section
noncomputable section
open Set Function Topology TopologyByExample.TreeLike
namespace TopologyByExample.OpenProblems.Solutions.TbeOp4041.Wedge

variable {X V : Type} [TopologicalSpace X] {p : X} {r : V} {G : SimpleGraph V}
  {U : V → Set X}

/-- Removing the base point from a nonempty open set leaves a point in a nondegenerate
connected Hausdorff space. -/
theorem exists_ne_mem_open [ConnectedSpace X] [T1Space X] [Nontrivial X]
    (p : X) {S : Set X} (ho : IsOpen S) (hne : S.Nonempty) : ∃ x ∈ S, x ≠ p := by
  by_contra! hh
  obtain ⟨a, ha⟩ := hne
  have heq : S = {p} := Set.Subset.antisymm (fun x hx => hh x hx)
    (Set.singleton_subset_iff.mpr (hh a ha ▸ ha))
  have hne : S.Nonempty := ⟨a, ha⟩
  have hfull := (show IsClopen S from ⟨heq ▸ isClosed_singleton, ho⟩).eq_univ hne
  obtain ⟨x, hx⟩ := exists_ne p
  exact hx (hh x (hfull ▸ Set.mem_univ _))

/-- A finite cover with only one member containing the base point. -/
def clean (p : X) (r : V) (U : V → Set X) (a : V) : Set X :=
  {x | x ∈ U a ∧ (a = r ∨ x ≠ p)}

theorem clean_treeCover [ConnectedSpace X] [T1Space X] [Nontrivial X]
    (hU : IsTreeCover G U) (hp : p ∈ U r) : IsTreeCover G (clean p r U) where
  isTree := hU.isTree
  isOpen a := by
    by_cases h : a = r
    · simpa only [clean, h, ne_eq, true_or, and_true, ofPred_mem_eq] using hU.isOpen r
    · simpa [clean, h, Set.sdiff_eq, Set.inter_def] using (hU.isOpen a).sdiff
        (isClosed_singleton (X := X) (x := p))
  nonempty a := by
    obtain ⟨x, hx, hn⟩ := exists_ne_mem_open p (hU.isOpen a) (hU.nonempty a)
    exact ⟨x, hx, Or.inr hn⟩
  iUnion_eq := by
    apply Set.iUnion_eq_univ_iff.mpr
    intro x
    by_cases hx : x = p
    · exact ⟨r, hx ▸ hp, Or.inl rfl⟩
    · obtain ⟨a, ha⟩ := Set.iUnion_eq_univ_iff.mp hU.iUnion_eq x
      exact ⟨a, ha, Or.inr hx⟩
  adj_iff a b hab := by
    rw [hU.adj_iff a b hab]
    constructor
    · intro h
      obtain ⟨x, ⟨ha, hb⟩, hn⟩ := exists_ne_mem_open p ((hU.isOpen a).inter (hU.isOpen b)) h
      exact ⟨x, ⟨ha, Or.inr hn⟩, hb, Or.inr hn⟩
    · exact fun ⟨x, ha, hb⟩ => ⟨x, ha.1, hb.1⟩
  inter_inter_eq_empty a b c hab hbc hac := by
    apply Set.eq_empty_iff_forall_notMem.mpr
    intro x hx
    exact Set.notMem_empty x (hU.inter_inter_eq_empty a b c hab hbc hac ▸
      (show x ∈ U a ∩ U b ∩ U c from ⟨⟨hx.1.1.1, hx.1.2.1⟩, hx.2.1⟩))

/-- The union of the copies of each cover member with the prescribed vertex label. -/
def member (p : X) (r : V) (U : V → Set X) (v : Nodes r) : Set (Space p) :=
  {z | ∃ i a x, put r i a = v ∧ x ∈ U a ∧ put p i x = z}

omit [TopologicalSpace X] in
theorem mem_member (hr : ∀ a, p ∈ U a ↔ a = r) (i : Fin 3) (x : X) (v : Nodes r) :
    put p i x ∈ member p r U v ↔ ∃ a, put r i a = v ∧ x ∈ U a := by
  constructor
  · rintro ⟨j, a, z, ha, hz, he⟩
    obtain ⟨rfl, h | hp⟩ := put_eq.mp he
    · exact ⟨a, h ▸ ha, hz⟩
    · subst z
      have har := (hr a).mp hz
      subst a
      exact ⟨r, by simpa only [put_root, ne_eq] using ha, hz⟩
  · rintro ⟨a, ha, hx⟩
    exact ⟨i, a, x, ha, hx, rfl⟩

theorem member_treeCover [Finite V] [CompactSpace X] [T2Space X]
    (hU : IsTreeCover G U) (hr : ∀ a, p ∈ U a ↔ a = r) :
    IsTreeCover (graph G r) (member p r U) where
  isTree := graph_isTree hU.isTree r
  isOpen v := by
    apply (isOpen_wedge_iff p _).mpr
    intro i
    have heq : (fun x => put p i x) ⁻¹' member p r U v =
        ⋃ a : {z : V // put r i z = v}, U a.val := by
      ext x
      change (put p i x ∈ member p r U v) ↔ _
      simp only [mem_member hr, Set.mem_iUnion, Subtype.exists, exists_prop]
    rw [heq]
    exact isOpen_iUnion fun a => hU.isOpen _
  nonempty v := by
    obtain ⟨i, a, rfl⟩ := exists_put v
    obtain ⟨x, hx⟩ := hU.nonempty a
    exact ⟨put p i x, i, a, x, rfl, hx, rfl⟩
  iUnion_eq := by
    apply Set.iUnion_eq_univ_iff.mpr
    intro z
    obtain ⟨i, x, rfl⟩ := exists_put (p := p) z
    obtain ⟨a, ha⟩ := Set.iUnion_eq_univ_iff.mp hU.iUnion_eq x
    exact ⟨put r i a, i, a, x, rfl, ha, rfl⟩
  adj_iff v w hvw := by
    constructor
    · rintro ⟨i, a, b, rfl, rfl, hab⟩
      obtain ⟨x, ha, hb⟩ := (hU.adj_iff a b hab.ne).mp hab
      exact ⟨put p i x, ⟨i, a, x, rfl, ha, rfl⟩, i, b, x, rfl, hb, rfl⟩
    · rintro ⟨z, hv, hw⟩
      obtain ⟨i, x, rfl⟩ := exists_put (p := p) z
      obtain ⟨a, rfl, ha⟩ := (mem_member hr i x v).mp hv
      obtain ⟨b, rfl, hb⟩ := (mem_member hr i x w).mp hw
      have hab : a ≠ b := fun he => hvw (congrArg (put r i) he)
      exact ⟨i, a, b, rfl, rfl, (hU.adj_iff a b hab).mpr ⟨x, ha, hb⟩⟩
  inter_inter_eq_empty v w t hvw hwt hvt := by
    apply Set.eq_empty_iff_forall_notMem.mpr
    rintro z ⟨⟨hv, hw⟩, ht⟩
    obtain ⟨i, x, rfl⟩ := exists_put (p := p) z
    obtain ⟨a, rfl, ha⟩ := (mem_member hr i x v).mp hv
    obtain ⟨b, rfl, hb⟩ := (mem_member hr i x w).mp hw
    obtain ⟨c, rfl, hc⟩ := (mem_member hr i x t).mp ht
    have heq := hU.inter_inter_eq_empty a b c (fun h => hvw (h ▸ rfl))
      (fun h => hwt (h ▸ rfl)) (fun h => hvt (h ▸ rfl))
    exact Set.notMem_empty x (heq ▸ (show x ∈ U a ∩ U b ∩ U c from ⟨⟨ha, hb⟩, hc⟩))

end TopologyByExample.OpenProblems.Solutions.TbeOp4041.Wedge

end
end

end _Consolidated_009
