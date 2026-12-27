/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.Collapse.Poset
public import TopologyByExample.Forcing.Cichon.Families.Family
public import TopologyByExample.Forcing.Cichon.Localization.ReadReal
public import TopologyByExample.Forcing.Cichon.Reflection.Points

/-!
# Internal minima of covering relations on Baire space

An internal cover is a single graph in the model, indexed by an ordinal.
The order of quantifiers matters for the lower estimate, which excludes
each graph in the extension but permits the missed real to depend on it.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.Reflection

universe u v w

open Filter hiding map_inf map_bot map_top
open Preparation BooleanRelation

/-- An internal family of length K covers all Baire reals in the model. -/
def CoversIn (N : Set ZFSet.{u}) (r : (ℕ → ℕ) → (ℕ → ℕ) → Prop) (K : ZFSet.{u}) : Prop :=
  ∃ T, Family N K T ∧ ∀ x, Inside N x → ∃ i ∈ K, ∃ y, Reads T i y ∧ r x y

/-- K is an internal cardinal admitting a cover, and no smaller ordinal does. -/
def MinimumIn (N : Set ZFSet.{u}) (r : (ℕ → ℕ) → (ℕ → ℕ) → Prop) (K : ZFSet.{u}) : Prop :=
  K ∈ N ∧ IsCardinalIn N K ∧ CoversIn N r K ∧ ∀ a ∈ K, ¬ CoversIn N r a

theorem MinimumIn.unique {N : Set ZFSet.{u}} {r : (ℕ → ℕ) → (ℕ → ℕ) → Prop}
    {K L : ZFSet.{u}} (h : MinimumIn N r K) (k : MinimumIn N r L) : K = L := by
  rcases ZFSet.IsOrdinal.mem_trichotomous h.2.1.1 k.2.1.1 with hkl | he | hlk
  · exact (k.2.2.2 _ hkl h.2.2.1).elim
  · exact he
  · exact (h.2.2.2 _ hlk k.2.2.1).elim

variable {B : Type u} [CompleteBooleanAlgebra B] [Nontrivial B]

/-- The interpretation agrees on all visible pairs in every sufficiently closed frame.
The relation on reals may itself quantify over sets in the extension. -/
def Interprets (R : RealName B → RealName B → B)
    (r : Set ZFSet.{u} → (ℕ → ℕ) → (ℕ → ℕ) → Prop) : Prop :=
  ∀ᶠ t in frames B, ∀ x y, t.visible x → t.visible y →
    (t.w (R x y) ↔ r t.N (Point.real t.w x) (Point.real t.w y))

/-- There are frames satisfying every given countable set of closure requirements. -/
theorem frames_neBot (hc : BooleanCCC B) : (frames B).NeBot := by
  refine ⟨fun h => ?_⟩
  have hf : ∀ᶠ _ in frames B, False := by rw [h]; exact eventually_bot
  obtain ⟨s, ⟨P, hr, hp⟩, hs⟩ := ((eventually_restrict _ (BooleanForcing.hasCCC hc)).and
    (eventually_all_generics hf)).exists
  obtain ⟨G, hg, -⟩ := exists_generic s.model P P.one_mem_P
  obtain ⟨_, _, hfalse⟩ := hs P hr hp G hg
  exact hfalse

variable {R : RealName B → RealName B → B}

/-- Countable calculations on Boolean evaluations suffice for the interpretation. -/
theorem Interprets.of_points {r : (ℕ → ℕ) → (ℕ → ℕ) → Prop}
    (h : ∀ x y, ∀ᶠ w in Point.evaluations B,
      w (R x y) ↔ r (Point.real w x) (Point.real w y)) :
    Interprets R (fun _ => r) := by
  filter_upwards [eventually_point (paired (nameCode B) (nameCode B)) _
    (fun a => h a.1 a.2)] with t ht x y hx hy
  exact ht (x, y) (t.s.pair_mem hx hy)

theorem Interprets.dual {r : Set ZFSet.{u} → (ℕ → ℕ) → (ℕ → ℕ) → Prop}
    (h : Interprets R r) : Interprets (dual R) (fun N x y => ¬r N y x) := by
  filter_upwards [h] with t ht x y hx hy
  rw [BooleanRelation.dual, map_compl']
  exact not_congr (ht y x hy hx)

end TopologyByExample.Forcing.Reflection
