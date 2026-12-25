/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.Category.Words

/-!
# Meagre codes in an arbitrary complete Boolean algebra

A Boolean code can depend on the generic point. At each stage it gives a
dense set of words, with a truth value for each word's membership. A real
belongs to the coded meagre set if it eventually misses the open sets
represented by these families.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.BooleanCategory

open Point Preparation Filter

/-- A name for a sequence of dense sets of words. -/
structure MeagreCode (B : Type u) [CompleteBooleanAlgebra B] where
  /-- Membership of each word in the n-th set. -/
  val : ℕ → Word → B
  /-- Every word has an extension in each set. -/
  dense : ∀ n s, (⨆ t, ⨆ _ : s <+: t, val n t) = ⊤

variable {B : Type u} [CompleteBooleanAlgebra B]

/-- Truth value of cylinder membership. -/
def starts (x : RealName B) (s : Word) : B :=
  ⨅ i, ⨅ h : i < s.length, (x i).val s[i]

theorem starts_rep (x : RealName B) (s : Word) :
    Rep (starts x s) (fun w => Begins (real w x) s) :=
  Rep.iInf fun i => Rep.iInf fun _ => read_rep (x i) _

/-- Membership in the meagre set associated with c. -/
def sectionValue (x : RealName B) (c : MeagreCode B) : B :=
  tailValue fun n => (⨆ s, c.val n s ⊓ starts x s)ᶜ

namespace MeagreCode

/-- Read the sequence of sets of words at an evaluation point. -/
def atPoint (c : MeagreCode B) (w : Point B) : Code :=
  fun n s => w (c.val n s)

theorem represented (c : MeagreCode B) : Code.Named c.atPoint :=
  fun n s => ⟨c.val n s, Eventually.of_forall fun _ => Iff.rfl⟩

theorem stage_rep (c : MeagreCode B) (n : ℕ) (s : Word) :
    Rep (c.val n s) (fun w => c.atPoint w n s) :=
  Eventually.of_forall fun _ => Iff.rfl

theorem eventually_dense (c : MeagreCode B) :
    ∀ᶠ w in evaluations B, (c.atPoint w).Dense := by
  refine eventually_countable_forall.mpr fun n => eventually_countable_forall.mpr fun s => ?_
  have h : Rep (⨆ t, ⨆ _ : s <+: t, c.val n t)
      (fun w => ∃ t, s <+: t ∧ c.atPoint w n t) :=
    (Rep.iSup fun t => Rep.iSup fun _ : s <+: t => c.stage_rep n t).iff fun _ => by simp
  rw [c.dense] at h
  filter_upwards [h, (Rep.top (B := B))] with _ hw ht using hw.mp (ht.mpr trivial)

theorem section_rep (x : RealName B) (c : MeagreCode B) :
    Rep (sectionValue x c) (fun w => (c.atPoint w).Misses (real w x)) :=
  Rep.iSup fun N : ℕ => Rep.iInf fun n : ℕ => Rep.iInf fun _ : N ≤ n =>
    (Rep.iSup fun s => (c.stage_rep n s).inf (starts_rep x s)).compl

theorem extensional (c : MeagreCode B) (x y : RealName B) :
    realEq x y ⊓ sectionValue x c ≤ sectionValue y c :=
  ((realEq_rep x y).inf (section_rep x c)).le (section_rep y c)
    (Eventually.of_forall fun _ h => h.1 ▸ h.2)

end MeagreCode

namespace Code

variable {c : Point B → Code} (h : Named c) (hd : ∀ᶠ w in evaluations B, (c w).Dense)

/-- A represented sequence that is dense on the evaluation filter gives
a Boolean code. -/
def toBoolean : MeagreCode B where
  val n s := (h n s).value
  dense n s := by
    refine Rep.eq (Rep.iSup fun t => Rep.iSup fun _ : s <+: t => (h n t).rep)
      (Rep.top.congr ?_)
    filter_upwards [hd] with w hw
    obtain ⟨t, ht, he⟩ := hw n s
    exact iff_of_true trivial ⟨t, ht, he⟩

theorem atPoint_toBoolean :
    ∀ᶠ w in evaluations B, (toBoolean h hd).atPoint w = c w := by
  have he : ∀ᶠ w in evaluations B, ∀ n s, w ((h n s).value) ↔ c w n s :=
    eventually_countable_forall.mpr fun n => eventually_countable_forall.mpr fun s => (h n s).rep
  exact he.mono fun _ hw => funext fun n => funext fun s => propext (hw n s)

end Code

/-- The section of eventual difference at y is meagre. -/
def disagreement (y : RealName B) : MeagreCode B :=
  Code.toBoolean (Code.represented_agree y) (Eventually.of_forall fun _ => Code.dense_agree _)

theorem section_disagreement (x y : RealName B) :
    sectionValue x (disagreement y) = rel 3 x y := by
  refine Rep.eq (MeagreCode.section_rep x _) ((rel_three_rep x y).congr ?_)
  have h : ∀ᶠ w in evaluations B, (disagreement y).atPoint w = Code.agree (real w y) :=
    Code.atPoint_toBoolean (Code.represented_agree y) _
  filter_upwards [h] with w hw
  rw [hw, Code.misses_agree]

end TopologyByExample.Forcing.BooleanCategory
