/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Data.Fintype.EquivFin
public import Mathlib.Order.WellFounded
public import TopologyByExample.Forcing.Cichon.Thinning.Avoidance

/-!
# Labelling the predecessors of a request

Order partially labelled configurations by extension of their labels.
Every principal ideal in this new order still embeds into the original
index order, however many labels are available. This permits making
choices that use only information from earlier requests.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

open Cardinal Order Set

namespace TopologyByExample.Forcing.Thinning

/-- An index with a label at every predecessor, including itself. -/
structure Labelled (I A : Type*) [PartialOrder I] where
  /-- Current index. -/
  index : I
  /-- Values already specified. -/
  label : Iic index → A

namespace Labelled

variable {I A : Type*} [PartialOrder I]

theorem equal {a b : Labelled I A} (he : a.index = b.index)
    (hl : ∀ i ha hb, a.label ⟨i, ha⟩ = b.label ⟨i, hb⟩) : a = b := by
  obtain ⟨i, f⟩ := a
  obtain ⟨j, g⟩ := b
  change i = j at he
  subst j
  have h : f = g := funext fun t => hl t.val t.property t.property
  exact h ▸ rfl

instance : PartialOrder (Labelled I A) where
  le a b := a.index ≤ b.index ∧ ∀ i ha hb, a.label ⟨i, ha⟩ = b.label ⟨i, hb⟩
  le_refl _ := ⟨le_rfl, fun _ _ _ => rfl⟩
  le_trans _ _ _ h k := ⟨h.1.trans k.1, fun i ha hc =>
    (h.2 i ha (ha.trans h.1)).trans (k.2 i _ hc)⟩
  le_antisymm _ _ h k := equal (le_antisymm h.1 k.1) h.2

theorem strictMono_index : StrictMono (@index I A _) := by
  intro a b h
  exact lt_of_le_of_ne h.le.1 fun he => h.ne (equal he h.le.2)

instance [WellFoundedLT I] : WellFoundedLT (Labelled I A) :=
  Subrelation.wf (fun h => strictMono_index h) (InvImage.wf index wellFounded_lt)

/-- A principal ideal has at most one member above any given index. -/
theorem injective_below (b : Labelled I A) :
    Function.Injective (fun a : Iio b => a.val.index) := by
  intro a c he
  refine Subtype.ext (equal he fun i ha hc => ?_)
  have h₁ : a.val ≤ b := (show a.val < b from a.property).le
  have h₂ : c.val ≤ b := (show c.val < b from c.property).le
  have hb : i ≤ b.index := le_trans (show i ≤ a.val.index from ha) h₁.1
  exact (h₁.2 _ ha hb).trans (h₂.2 _ hc hb).symm

instance [Finite I] (b : Labelled I A) : Finite (Iio b) :=
  Finite.of_injective _ (injective_below b)

/-- Restrict a global labelling to the predecessors of an index. -/
def atIndex (x : I → A) (i : I) : Labelled I A := ⟨i, fun j => x j.val⟩

theorem monotone_atIndex (x : I → A) : Monotone (atIndex x) :=
  fun _ _ h => ⟨h, fun _ _ _ => rfl⟩

theorem atIndex_eq {x y : I → A} {i j : I} (h : ¬ i ≤ j)
    (he : ∀ k, k ≠ i → x k = y k) : atIndex x j = atIndex y j :=
  equal rfl fun k hk _ => he k fun e => h (e ▸ (show k ≤ j from hk))

end Labelled

end TopologyByExample.Forcing.Thinning
