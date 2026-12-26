/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OmittingAlephTwo.Candidates
public import TopologyByExample.Spaces.OmittingAlephTwo.Colors

/-!
# Inheritance and accumulation conditions for the recursion

An assignment at a later stage must retain all earlier values on a branch whenever
the earlier stage was active. Limit branches also have to be approximated on each
finite collection of columns by uncountably many of their source branches.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Cardinal hiding univ
open Set Function

namespace TopologyByExample.OmittingAlephTwo

/-- The first index of a column gives the stage at which it is introduced. -/
abbrev Column := Stage × Tag

/-- At a given stage a row of values will be read at the restriction of the branch. -/
abbrev Table := Branch → Column → Bool

namespace Coding

/-- The family coded by a possible limit with this active restriction. -/
def Source (C : Coding) (d : Stage) (t : Branch) (F : Idx → Branch) : Prop :=
  ∃ x, C.Candidate x F ∧ C.Active d x ∧ cut d x = t

variable {C : Coding} {a d : Stage} {x t : Branch} {F G : Idx → Branch}

theorem Source.lower (h : C.Source d t F) (i : Idx) : (cut d (F i)).1 < t.1 := by
  obtain ⟨_, hx, _, rfl⟩ := h
  exact hx.rank i

theorem Source.inj (h : C.Source d t F) : Injective (cut d ∘ F) := by
  obtain ⟨_, hx, ha, _⟩ := h
  exact hx.inj ha

theorem Source.same (h : C.Source d t F) (k : C.Source d t G) (i : Idx) :
    cut d (F i) = cut d (G i) := by
  obtain ⟨_, hx, ha, he⟩ := h
  obtain ⟨_, hy, _, he'⟩ := k
  exact hx.same hy ha (he.trans he'.symm) i

theorem Source.earlier (h : C.Source d t F) (ha : a < d) (ht : C.Active a t) :
    C.Source a (cut a t) F ∧ ∀ i, C.Active a (cut d (F i)) := by
  obtain ⟨x, hx, _, rfl⟩ := h
  have he := cut_cut ha.le x
  have hax := ht.congr he
  exact ⟨⟨x, hx, hax, he.symm⟩, fun i ↦
    (hx.active hax i).congr (cut_cut ha.le _).symm⟩

/-- All commitments made at shorter active restrictions. -/
def Inherits (C : Coding) (d : Stage) (A : Stage → Table) (t : Branch)
    (v : Column → Bool) : Prop :=
  ∀ a < d, C.Active a t → ∀ p : Column, p.1 ≤ a → v p = A a (cut a t) p

/-- The pattern on each finite set of columns occurs uncountably often. -/
def Frequent (d : Stage) (R : Table) (F : Idx → Branch) (v : Column → Bool) : Prop :=
  ∀ s : Finset Column, ¬{i | ∀ p ∈ s, R (cut d (F i)) p = v p}.Countable

theorem Frequent.transfer {R T : Table} {v : Column → Bool} (h : Frequent d R F v)
    (he : ∀ i, R (cut d (F i)) = T (cut d (G i))) : Frequent d T G v := by
  intro s hc
  apply h s
  apply hc.mono
  intro i hi p hp
  rw [← he i]
  exact hi p hp

/-- Induction requirements at a stage. -/
structure Rules (C : Coding) (d : Stage) (A : Stage → Table) (R : Table) : Prop where
  /-- Earlier values are inherited by all extensions. -/
  inherits : ∀ t, C.Inherits d A t (R t)
  /-- A single new column separates each active row from any countably many others. -/
  separates : Separates (C.rows d) (fun t p ↦ R t (d, p))
  /-- Every proposed limit has the finite approximation property on its source. -/
  frequent : ∀ t F, C.Source d t F → Frequent d R F (R t)

theorem Rules.transfer {A B : Stage → Table} {R : Table} (h : C.Rules d A R)
    (he : ∀ a, a < d → A a = B a) : C.Rules d B R := by
  refine ⟨fun t a ha ht p hp ↦ ?_, h.separates, h.frequent⟩
  rw [← he a ha]
  exact h.inherits t a ha ht p hp

end Coding

end TopologyByExample.OmittingAlephTwo
