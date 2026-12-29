/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module


public import TopologyByExample.OpenProblems.Resolved.Waerden.Words
public import Mathlib.Data.Fintype.Pigeonhole
public import Mathlib.Tactic.Linarith

/-!
# Progressions on finite cubes

On a suitably chosen line of a finite cube, a progression with more
terms than letters must already occur on one slice. Indeed two of its
terms use the same letter. Their values determine the progression,
so passing to a parallel line leaves all the other terms unchanged.
The equality pattern on the transverse lines now lets us fix this
letter throughout the progression.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Resolved.Waerden

open Set Filter

/-- An increasing arithmetic progression. -/
def Runs {m : ℕ} (f : Fin m → ℕ) : Prop :=
  ∃ a d : ℕ, 0 < d ∧ ∀ i, f i = a + i.val * d

/-- There is no arithmetic progression with `m` terms. -/
def Avoid (m : ℕ) (A : Set ℕ) : Prop :=
  ∀ f : Fin m → ℕ, Runs f → ¬ (∀ i, f i ∈ A)

private theorem determine {m : ℕ} {f g : Fin m → ℕ} (hf : Runs f) (hg : Runs g)
    {i j : Fin m} (hne : i ≠ j) (hi : f i = g i) (hj : f j = g j) : f = g := by
  obtain ⟨a, d, _, hd⟩ := hf
  obtain ⟨b, e, _, he⟩ := hg
  rw [hd, he] at hi hj
  have hv : i.val ≠ j.val := fun h ↦ hne (Fin.ext h)
  have hh : ((i.val : ℤ) - j.val) * ((d : ℤ) - e) = 0 := by
    have h₁ : (a : ℤ) + i.val * d = b + i.val * e := by exact_mod_cast hi
    have h₂ : (a : ℤ) + j.val * d = b + j.val * e := by exact_mod_cast hj
    linarith
  have : d = e := by
    have h : (i.val : ℤ) ≠ j.val := by exact_mod_cast hv
    exact_mod_cast (sub_eq_zero.mp ((mul_eq_zero.mp hh).resolve_left (sub_ne_zero.mpr h)))
  subst d
  have := Nat.add_right_cancel hi
  subst a
  exact funext fun i ↦ (hd i).trans (he i).symm

private theorem plug_twice {α : Type} (x y : α) (w : Letters α) :
    plug x (plug y w) = plug y w := by simp [plug, Function.comp_def]

private abbrev Paint (k : ℕ) (B I C : Type) :=
  ((Fin (k + 1) × B) → C) ×
  (I → (Fin (k + 1) × B) → (Fin (k + 1) × B) → Prop) ×
  (I → (Fin (k + 2) → Fin (k + 1) × B) → Prop)

private def paint {k : ℕ} {B I C : Type}
    (f : I → Letters (Fin (k + 1)) → B → ℕ) (c : Letters (Fin (k + 1)) → B → C)
    (w : Letters (Fin (k + 1))) : Paint k B I C :=
  let F (i : I) (a : Fin (k + 1) × B) := f i (plug a.1 w) a.2
  ⟨fun a ↦ c (plug a.1 w) a.2, fun i a b ↦ F i a = F i b,
    fun i g ↦ Runs (fun j ↦ F i (g j))⟩

theorem shrinkAxis (k : ℕ) (B I C : Type) [Finite B] [Finite I] [Finite C] :
    ∃ n, ∀ (f : I → Letters (Fin (k + 1)) → B → ℕ) (c : Letters (Fin (k + 1)) → B → C),
      ∃ w : Letters (Fin (k + 1)), none ∈ w ∧ w.length ≤ n ∧
        (∀ x y b, c (plug x w) b = c (plug y w) b) ∧
        ∀ i (x : Fin (k + 2) → Fin (k + 1)) (b : Fin (k + 2) → B),
          Runs (fun j ↦ f i (plug (x j) w) (b j)) →
          ∃ a, ∀ j, f i (plug (x j) w) (b j) = f i (plug a w) (b j) := by
  obtain ⟨n, hn⟩ := finite_square (Fin (k + 1)) (Paint k B I C)
  refine ⟨n, fun f c ↦ ?_⟩
  obtain ⟨u, v, hu, _, hlen, h⟩ := hn (paint f c)
  have id₁ (x y : Fin (k + 1)) : plug x (u ++ plug y v) = plug x u ++ plug y v := by
    rw [show plug x (u ++ plug y v) = plug x u ++ plug x (plug y v) by
      simp only [plug, List.map_append], plug_twice]
  have id₂ (x y : Fin (k + 1)) : plug y (plug x u ++ v) = plug x u ++ plug y v := by
    rw [show plug y (plug x u ++ v) = plug y (plug x u) ++ plug y v by
      simp only [plug, List.map_append], plug_twice]
  have id₃ (x : Fin (k + 1)) : plug x (u ++ v) = plug x u ++ plug x v := by
    simp only [plug, List.map_append]
  refine ⟨u ++ v, List.mem_append_left _ hu, by simpa using hlen, ?_, ?_⟩
  · intro x y b
    have h₁ : c (plug x (u ++ v)) b = c (plug x (u ++ plug y v)) b :=
      congrFun (congrArg Prod.fst (h y).1) (x, b)
    have h₂ : c (plug y (u ++ v)) b = c (plug y (plug x u ++ v)) b :=
      congrFun (congrArg Prod.fst (h x).2) (y, b)
    rw [h₁, h₂, id₁, id₂]
  · intro i x b hx
    obtain ⟨r, s, hrs, hrs'⟩ := Fintype.exists_ne_map_eq_of_card_lt x
      (by simp)
    let a := x r
    refine ⟨a, fun j ↦ ?_⟩
    have hrun : Runs (fun j ↦ f i (plug (x j) (u ++ plug a v)) (b j)) :=
      Eq.mp (congrFun (congrFun (congrArg (fun p ↦ p.2.2) (h a).1) i)
        (fun j ↦ (x j, b j))) hx
    have hh (l) (hl : x l = a) :
        f i (plug (x l) (u ++ v)) (b l) = f i (plug (x l) (u ++ plug a v)) (b l) := by
      rw [id₁, id₃, hl]
    have he := congrFun (determine hx hrun hrs (hh r rfl) (hh s hrs'.symm)) j
    apply Eq.mpr (congrFun (congrFun (congrFun
      (congrArg (fun p ↦ p.2.1) (h (x j)).2) i) (x j, b j)) (a, b j))
    change f i (plug (x j) (plug (x j) u ++ v)) (b j) =
      f i (plug a (plug (x j) u ++ v)) (b j)
    rw [id₁, id₃] at he
    rw [id₂, id₂]
    exact he

end TopologyByExample.OpenProblems.Resolved.Waerden
