/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Solutions.IngramWordThree
import TopologyByExample.Crosswalk.AssertDecl
import Mathlib.Tactic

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
  simp at h₀ h₁ h₂ h₃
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
    simp [g, hlo, hhi, h]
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
      exact Or.inr ⟨by simp [outFlag]; omega, rfl⟩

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
  have hp : p = 2 ∨ p = 6 := by dsimp [p]; omega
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
    dsimp [p]
    rcases hq with rfl | rfl <;> rfl
  have hc₂ : lab (f (p + 2)) = (q + 1) % 4 := by
    rw [hl _ (by omega)]
    dsimp [p]
    rcases hq with rfl | rfl <;> rfl
  have hmid : lab (f (p - 1)) = 4 := by
    rw [hl _ (by omega)]
    dsimp [p]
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
      simp [g, hlo, hhi, h]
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
    simpa [hx] using hh.symm



assert_standard_axioms old_mark_equality

end TopologyByExample.OpenProblems.Solutions.IngramStar.WordThree.ExpansionParity
