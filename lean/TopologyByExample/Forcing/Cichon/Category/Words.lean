/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.Category.Read
public import TopologyByExample.Forcing.Cichon.Category.Represented

/-!
# Coding meagre subsets of Baire space

At each stage we specify a dense family of cylinders by their finite words.
The meagre set consists of the reals eventually missing these open sets.
A sequence of ordinary codes depending on a point is represented if all
word-membership tests have Boolean values.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.BooleanCategory

open Point Filter

/-- A basic cylinder in Baire space is indexed by a finite word. -/
abbrev Word := List ℕ

/-- Membership of the real x in the cylinder indexed by s. -/
def Begins (x : ℕ → ℕ) (s : Word) : Prop := ∀ i, ∀ h : i < s.length, x i = s[i]

/-- The initial segment of length n. -/
def initial (x : ℕ → ℕ) (n : ℕ) : Word := List.ofFn fun i : Fin n => x i

theorem initial_length (x : ℕ → ℕ) (n : ℕ) : (initial x n).length = n :=
  List.length_ofFn

theorem begins_initial (x : ℕ → ℕ) (n : ℕ) : Begins x (initial x n) := by
  intro i hi
  simp only [initial, List.getElem_ofFn]

theorem Begins.unique {x : ℕ → ℕ} {s : Word} (h : Begins x s) :
    initial x s.length = s := by
  refine List.ext_getElem (initial_length _ _) ?_
  intro i hi hi'
  exact ((begins_initial x _ i hi).symm.trans (h i hi'))

theorem Begins.prefix {x : ℕ → ℕ} {s : Word} (h : Begins x s) {n : ℕ} (hn : s.length ≤ n) :
    s <+: initial x n := by
  refine List.prefix_iff_getElem?.mpr fun i hi => ?_
  have hi' : i < (initial x n).length := (initial_length _ _).symm ▸ hi.trans_le hn
  rw [List.getElem?_eq_getElem hi', ← begins_initial x n i hi', h i hi]

theorem Begins.of_prefix {s t : Word} {x : ℕ → ℕ} (h : Begins x t) (hp : s <+: t) :
    Begins x s :=
  fun i hi => (h i (hi.trans_le hp.length_le)).trans (hp.getElem hi).symm

/-- A sequence of sets of finite words. -/
abbrev Code := ℕ → Word → Prop

namespace Code

/-- Every finite word has an extension in each family. -/
def Dense (c : Code) : Prop := ∀ n s, ∃ t, s <+: t ∧ c n t

/-- Eventually all the specified open sets are missed. -/
def Misses (c : Code) (x : ℕ → ℕ) : Prop :=
  ∃ N, ∀ n ≥ N, ¬∃ s, c n s ∧ Begins x s

/-- At stage n use the words agreeing with y somewhere at or beyond n. -/
def agree (y : ℕ → ℕ) : Code :=
  fun n s => ∃ i ≥ n, ∃ h : i < s.length, y i = s[i]

theorem dense_agree (y : ℕ → ℕ) : Dense (agree y) := by
  intro n s
  let m := max n s.length
  let t := s ++ List.replicate (m + 1 - s.length) (y m)
  have hm : m < t.length := by
    simp only [t, List.length_append, List.length_replicate]
    omega
  have hsm : s.length ≤ m := le_max_right _ _
  exact ⟨t, List.prefix_append _ _, m, le_max_left _ _, hm,
    by simp only [t, List.getElem_append_right hsm, List.getElem_replicate]⟩

theorem misses_agree (x y : ℕ → ℕ) : Misses (agree y) x ↔ ¬ Agrees x y := by
  unfold Misses Agrees
  rw [not_forall]
  refine exists_congr fun N => ⟨fun h ⟨n, hn, he⟩ => ?_, fun h n hn => ?_⟩
  · have hn' : n < (initial x (n + 1)).length := by rw [initial_length]; omega
    exact h n hn ⟨_, ⟨n, le_rfl, hn', he.symm.trans (begins_initial _ _ n hn')⟩,
      begins_initial _ _⟩
  · rintro ⟨s, ⟨i, hi, hi', he⟩, hx⟩
    exact h ⟨i, hn.trans hi, (hx i hi').trans he.symm⟩

variable {B : Type u} [CompleteBooleanAlgebra B]

/-- A represented code on evaluation points. -/
def Named (c : Point B → Code) : Prop :=
  ∀ n s, Represented (fun w => c w n s)

theorem represented_agree (y : Preparation.RealName B) :
    Named (fun w => agree (real w y)) :=
  fun _ _ => Represented.some fun i => (Represented.const _).conj
    (Represented.ex fun _ => ⟨_, read_rep (y i) _⟩)

end Code

end TopologyByExample.Forcing.BooleanCategory
