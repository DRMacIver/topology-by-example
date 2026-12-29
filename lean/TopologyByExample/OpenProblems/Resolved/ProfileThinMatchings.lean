/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Logic.Relation
import Mathlib.Tactic

/-!
# Two partial matchings have a common proper two-coloring

Orient edges on a double cover, alternating the matching used at each step.
No directed path can reach the other copy of its starting vertex. At each
vertex the two sets of reachable predecessors and successors are distinct
and they exchange places on moving along an edge.

This file was written by Codex (OpenAI's AI model) working under the
direction of David R. MacIver.
-/

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Resolved.ThinAction

open Relation

variable {X : Type} {M : Bool → X → X → Prop}

def step (M : Bool → X → X → Prop) (p q : X × Bool) :=
  q.2 = !p.2 ∧ M p.2 p.1 q.1

def pathf (M : Bool → X → X → Prop) : ℕ → X × Bool → X × Bool → Prop
  | 0, p, q => p = q
  | n + 1, p, q => ∃ z, step M p z ∧ pathf M n z q

variable {p q : X × Bool} {n : ℕ}

theorem tailf (h : pathf M (n + 1) p q) :
    ∃ z, pathf M n p z ∧ step M z q := by
  induction n generalizing p with
  | zero =>
    obtain ⟨z, hp, hz⟩ := h
    change z = q at hz
    exact ⟨p, rfl, hz ▸ hp⟩
  | succ n ih =>
    obtain ⟨z, hp, hz⟩ := h
    obtain ⟨w, hw, hq⟩ := ih hz
    exact ⟨w, ⟨z, hp, hw⟩, hq⟩

theorem pathf_snoc (h : pathf M n p q) {u} (e : step M q u) :
    pathf M (n + 1) p u := by
  induction n generalizing p with
  | zero => exact ⟨u, (show p = q from h).symm ▸ e, rfl⟩
  | succ n ih =>
    obtain ⟨z, hp, hz⟩ := h
    exact ⟨z, hp, ih hz⟩

structure Matching (M : Bool → X → X → Prop) : Prop where
  sym : ∀ b x y, M b x y → M b y x
  ne : ∀ b x y, M b x y → x ≠ y
  uniq : ∀ b x y z, M b x y → M b x z → y = z

theorem no_path (hm : Matching M) (x : X) (b : Bool) :
    ¬ ReflTransGen (step M) (x,b) (x,!b) := by
  have hp : ∀ {a z}, ReflTransGen (step M) a z → ∃ k, pathf M k a z := by
    intro a z h
    induction h with
    | refl => exact ⟨0, rfl⟩
    | tail _ h ih =>
      obtain ⟨k, hk⟩ := ih
      exact ⟨_, pathf_snoc hk h⟩
  intro h
  obtain ⟨k, hk⟩ := hp h
  clear h
  induction k using Nat.strong_induction_on generalizing x b with
  | ind k ih =>
    cases k with
    | zero =>
      change (x,b) = (x,!b) at hk
      simp at hk
    | succ k =>
      obtain ⟨⟨y,c⟩, ⟨hc, hxy⟩, hy⟩ := hk
      change c = !b at hc
      subst c
      cases k with
      | zero =>
        exact hm.ne b x y hxy (Prod.mk.inj (show (y,!b) = (x,!b) from hy)).1.symm
      | succ k =>
        obtain ⟨⟨z,d⟩, hz, hd, hzx⟩ := tailf hy
        change (!b) = !d at hd
        have hd' : b = d := by simpa using congrArg Bool.not hd
        subst d
        have hyz := hm.uniq b x y z hxy (hm.sym b z x hzx)
        subst z
        exact ih k (by omega) y (!b) (by simpa using hz)

def around (M : Bool → X → X → Prop) (p : X × Bool) : Set (X × Bool) :=
  {q | ReflTransGen (step M) p q ∨ ReflTransGen (step M) q p}

theorem exchange (hm : Matching M) (h : step M p q) : around M p = around M q := by
  have out (a b c : X × Bool) (h₁ : step M a b) (h₂ : step M a c) : b = c :=
    Prod.ext (hm.uniq _ _ _ _ h₁.2 h₂.2) (h₁.1.trans h₂.1.symm)
  have pre (a b c : X × Bool) (h₁ : step M a c) (h₂ : step M b c) : a = b := by
    have e : a.2 = b.2 := by simpa using congrArg Bool.not (h₁.1.symm.trans h₂.1)
    exact Prod.ext (hm.uniq _ _ _ _ (hm.sym _ _ _ h₁.2) (hm.sym _ _ _ (e.symm ▸ h₂.2))) e
  ext z
  constructor
  · rintro (hz | hz)
    · rcases hz.cases_head with rfl | ⟨u, hu, h'⟩
      · exact Or.inr (.single h)
      exact Or.inl ((out _ _ _ h hu).symm ▸ h')
    exact Or.inr (hz.tail h)
  · rintro (hz | hz)
    · exact Or.inl (hz.head h)
    rcases hz.cases_tail with rfl | ⟨u, h', hu⟩
    · exact Or.inl (.single h)
    exact Or.inr ((pre _ _ _ h hu).symm ▸ h')


/-- Two partial matchings admit simultaneous proper colors. -/
public theorem matching_colors
    (hs : ∀ b x y, M b x y → M b y x)
    (hn : ∀ b x y, M b x y → x ≠ y)
    (hu : ∀ b x y z, M b x y → M b x z → y = z) :
    ∃ c : X → Fin 2, ∀ b x y, M b x y → c x ≠ c y := by
  classical
  have hm : Matching M := ⟨hs, hn, hu⟩
  let pick (S : Set (Set (X × Bool))) :=
    if h : S.Nonempty then h.some else ∅
  let P (x : X) : Set (Set (X × Bool)) := {around M (x,false), around M (x,true)}
  let c (x : X) : Fin 2 := if pick (P x) = around M (x,false) then 0 else 1
  refine ⟨c, ?_⟩
  intro b x y h
  have e (x y : X) (b : Bool) (h : M b x y) : around M (x,b) = around M (y,!b) :=
    exchange hm (p := (x,b)) (q := (y,!b)) ⟨rfl, h⟩
  have ef : around M (x,false) = around M (y,true) := by
    cases b
    · exact e _ _ _ h
    exact (e _ _ _ (hs _ _ _ h)).symm
  have et : around M (x,true) = around M (y,false) := by
    cases b
    · exact (e _ _ _ (hs _ _ _ h)).symm
    exact e _ _ _ h
  have ne : around M (x,false) ≠ around M (x,true) := by
    intro eq
    have hmem : (x,false) ∈ around M (x,true) := eq ▸
      (show (x,false) ∈ around M (x,false) from Or.inl .refl)
    exact hmem.elim (no_path hm x true) (no_path hm x false)
  have eq : P y = P x := by
    unfold P
    rw [← et, ← ef, pair_comm]
  have hm' : pick (P x) ∈ P x := by
    have he : (P x).Nonempty := ⟨_, Or.inl rfl⟩
    simp only [pick, dite_eq_left he]
    exact he.some_mem
  simp only [c, eq, ← et]
  rcases (show pick (P x) = around M (x,false) ∨ pick (P x) = around M (x,true) from hm') with
    h' | h' <;> simp [h', ne, ne.symm]

end TopologyByExample.OpenProblems.Resolved.ThinAction
