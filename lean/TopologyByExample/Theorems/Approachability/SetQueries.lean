/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Approachability.Representation
public import TopologyByExample.Theorems.Approachability.Variables

/-!
# Interpreting set formulas over the preceding records

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Approachability

open Set

open Expr Forcing Record

variable {L A : Type} [LinearOrder L] {f : Table L} {a : A → L}
    {v : List (A → Record L)}

/-- The frames immediately preceding the indicated levels. -/
abbrev Before (f : Table L) (a : A → L) := prior f ∘ a

theorem read_staged {x : A → Record L} (hx : x ∈ v) :
    Reads (Before f a) v (fun i ↦ Staged (x i)) :=
  (read_rel (M := Before f a) (u := [x]) 4 (by simp [hx])).congr fun _ ↦ by
    simp [Before, prior, view, atomic]

theorem read_mem_val {x y : A → Record L} (hx : x ∈ v) (hy : y ∈ v) :
    Reads (Before f a) v (fun i ↦ (f (x i)).value ∈ (f (y i)).value) :=
  (read_rel (M := Before f a) (u := [x, y]) 3 (by simp [hx, hy])).congr fun _ ↦ by
    simp [Before, prior, view, atomic]

theorem read_eq_val {x y : A → Record L} (hx : x ∈ v) (hy : y ∈ v) :
    Reads (Before f a) v (fun i ↦ (f (x i)).value = (f (y i)).value) :=
  (read_rel (M := Before f a) (u := [x, y]) 2 (by simp [hx, hy])).congr fun _ ↦ by
    simp [Before, prior, view, atomic]

/-- Evaluate the represented sets in an environment. -/
def environment (f : Table L) (ρ : ℕ → A → Record L) (i : A) (n : ℕ) :=
  (f (ρ n i)).value

variable [WellFoundedLT L]

theorem read_realize (hf : Complete f) (φ : ZFFormula) {ρ : ℕ → A → Record L}
    (h : ∀ n, ρ n ∈ v) :
    Reads (Before f a) v (fun i ↦
      Realize {z | z ∈ lStage (number (a i))} φ (environment f ρ i)) := by
  induction φ generalizing A with
  | mem i j =>
    exact (read_mem_val (f := f) (a := a) (h i) (h j)).congr fun _ ↦ by rw [Realize]; rfl
  | eq i j =>
    exact (read_eq_val (f := f) (a := a) (h i) (h j)).congr fun _ ↦ by rw [Realize]; rfl
  | not _ ih => exact (ih (a := a) h).neg.congr fun _ ↦ by rw [Realize]
  | and _ _ ih ih' =>
    exact ((ih (a := a) h).and (ih' h)).congr fun _ ↦ by rw [Realize]
  | ex φ ih =>
    let R (i : A) (t : Record L) := Staged t ∧
      Realize {z | z ∈ lStage (number (a i))} φ (envCons (f t).value (environment f ρ i))
    have hr : Reads (Before f a) v (fun i ↦ ∃ t < mark (a i), R i t) := by
      apply read_exists (R := R)
      intro B g u x e hx _
      let σ : ℕ → B → Record L := fun n ↦ Nat.casesOn n x (fun m ↦ ρ m ∘ g)
      have hs : ∀ n, σ n ∈ u := by
        rintro (_ | n)
        · exact hx
        · exact e.mem (h n)
      refine (read_staged (f := f) (a := a ∘ g) hx).and ((ih hs).congr fun b ↦ ?_)
      have he : environment f σ b = envCons (f (x b)).value (environment f ρ (g b)) := by
        funext n
        cases n <;> rfl
      rw [he]
      rfl
    apply hr.congr
    intro i
    rw [Realize]
    constructor
    · rintro ⟨t, ht, hs, hr⟩
      exact ⟨_, hf.earlier ht hs, hr⟩
    · rintro ⟨y, hy, hr⟩
      obtain ⟨t, ht, hs, rfl⟩ := hf.covers hy
      exact ⟨t, ht, hs, hr⟩

end TopologyByExample.Approachability
