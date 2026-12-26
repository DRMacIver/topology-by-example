/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Resolved.CubeRamsey
public import Mathlib.Data.Set.Countable

/-!
# Selecting independent packets of coordinates

Each packet asks us to leave countably many other packets untouched.
Color ordered pairs by the index of that request, if present, in each
direction. On a homogeneous triple neither request can be present, since
one index can identify only one packet.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

open Set Function

namespace TopologyByExample.OpenProblems.Resolved.Cube

public theorem packets :
    ∃ K : Type, ∀ D : K → Set K, (∀ k, (D k).Countable) →
      ∃ p : ℕ → K, Injective p ∧ ∀ i j, i ≠ j → p j ∉ D (p i) := by
  classical
  obtain ⟨K, hK, hw, h⟩ := partition (Option ℕ × Option ℕ) ℕ 2
  refine ⟨K, ?_⟩
  intro D hc
  have hd (i : K) : Countable (D i) := hc i
  choose u hu using fun i ↦ Countable.exists_injective_nat (D i)
  let label (i j : K) := if h : j ∈ D i then some (u i ⟨j, h⟩) else none
  have uniq {i j k : K} (e : label i j = label i k) (hj : j ∈ D i) : j = k := by
    by_cases hk : k ∈ D i
    · simp only [label, dite_eq_left hj, dite_eq_left hk, Option.some.injEq] at e
      exact congrArg Subtype.val (hu i e)
    · simp [label, hj, hk] at e
  let c : List K → Option ℕ × Option ℕ
    | i :: j :: _ => (label i j, label j i)
    | _ => (none, none)
  obtain ⟨p, hp, ht⟩ := h c
  have he (i j : ℕ) (hij : i < j) :
      (label (p j) (p i), label (p i) (p j)) = (label (p 1) (p 0), label (p 0) (p 1)) :=
    ht [j, i] [1, 0] (by simp [hij]) (by simp) rfl le_rfl
  have no (i j : ℕ) (hij : i < j) :
      p j ∉ D (p i) ∧ p i ∉ D (p j) := by
    constructor
    · intro hd
      have e := (he i j hij).trans (he i (j + 1) (Nat.lt_succ_of_lt hij)).symm
      exact Nat.ne_of_lt (Nat.lt_succ_self j) (hp.injective (uniq (congrArg Prod.snd e) hd))
    · intro hd
      have e := congrArg Prod.fst ((he i j hij).trans (he 0 2 (by decide)).symm)
      have he' : label (p 2) (p 0) = label (p 2) (p 1) :=
        congrArg Prod.fst ((he 0 2 (by decide)).trans (he 1 2 (by decide)).symm)
      have hm : p 0 ∈ D (p 2) := by
        by_contra hh
        change label (p j) (p i) = label (p 2) (p 0) at e
        simp [label, hd, hh] at e
      exact Nat.zero_ne_one (hp.injective (uniq he' hm))
  refine ⟨p, hp.injective, ?_⟩
  intro i j hij
  rcases hij.lt_or_gt with hlt | hgt
  · exact (no i j hlt).1
  · exact (no j i hgt).2

end TopologyByExample.OpenProblems.Resolved.Cube
