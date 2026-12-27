/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BetterQuasiOrder.Basic
import Mathlib.Data.Set.Finite.Powerset
import Mathlib.Order.Preorder.Finite

/-!
# Reducing a bad array while keeping finitely many indices

For each finite set of retained indices, maximize the collection of intersection
patterns on which a strict improvement has already been made. A further strict
reduction on a subcone can be combined with the improved array by taking their
respective values inside and outside that subcone.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.BetterQuasiOrder

open Ellentuck

variable {Q : Type*} {r s : Q → Q → Prop}

/-- A transitive well-founded auxiliary relation compatible with the tested relation. -/
structure Descent (r s : Q → Q → Prop) : Prop where
  wf : WellFounded s
  trans : ∀ ⦃x y z⦄, s x y → s y z → s x z
  back : ∀ ⦃x y z⦄, r x y → s y z → r x z

/-- Weak descent, permitting unchanged values. -/
def Weak (s : Q → Q → Prop) (x y : Q) : Prop := x = y ∨ s x y

namespace Descent

variable (h : Descent r s) {x y z : Q}

include h

/-- Weak descent following strict descent is still strict. -/
theorem strict_weak (h₁ : s x y) (h₂ : Weak s y z) : s x z :=
  h₂.elim (fun e ↦ e ▸ h₁) (h.trans h₁)

/-- Strict descent following weak descent is still strict. -/
theorem weak_strict (h₁ : Weak s x y) (h₂ : s y z) : s x z :=
  h₁.elim (fun e ↦ e.symm ▸ h₂) (fun h' ↦ h.trans h' h₂)

/-- Weak descent is transitive. -/
theorem weak_trans (h₁ : Weak s x y) (h₂ : Weak s y z) : Weak s x z :=
  h₁.elim (fun e ↦ e.symm ▸ h₂) (fun h' ↦ .inr (h.strict_weak h' h₂))

end Descent

namespace Bad

/-- Pass to a subcone and weakly decrease all values. -/
def Refines (s : Q → Q → Prop) (b a : Bad r) : Prop :=
  b.root ≤ a.root ∧ ∀ X ≤ b.root, Weak s (b.lab X) (a.lab X)

/-- Pass to a subcone and strictly decrease all values. -/
def Reduces (s : Q → Q → Prop) (b a : Bad r) : Prop :=
  b.root ≤ a.root ∧ ∀ X ≤ b.root, s (b.lab X) (a.lab X)

variable {a b c : Bad r} (h : Descent r s)

/-- Reflexivity of weak refinement. -/
theorem self_refines (a : Bad r) : a.Refines s a := ⟨le_rfl, fun _ _ ↦ .inl rfl⟩

/-- Transitivity of weak refinement. -/
theorem Refines.trans (hab : a.Refines s b) (hbc : b.Refines s c) (hd : Descent r s) :
    a.Refines s c :=
  ⟨hab.1.trans hbc.1, fun X hx ↦ hd.weak_trans (hab.2 X hx) (hbc.2 X (hx.trans hab.1))⟩

private theorem splice {F : Set ℕ} (hF : F ⊆ val a.root) (hb : b.Reduces s a)
    (hd : Descent r s) :
    ∃ c : Bad r, c.Refines s a ∧ F ⊆ val c.root ∧
      ∀ X ≤ c.root, val X ∩ F = val b.root ∩ F → c.lab X = b.lab X ∧ X ≤ b.root := by
  classical
  let A : Ellentuck := ⟨val b.root ∪ F, (infinite_val b.root).mono subset_union_left⟩
  have ha : A ≤ a.root := union_subset (le_iff.mp hb.1) hF
  let g (X : Ellentuck) := if X ≤ b.root then b.lab X else a.lab X
  have hg (X : Ellentuck) (hx : X ≤ A) : ¬r (g X) (g (shift X)) := by
    by_cases hX : X ≤ b.root
    · simpa only [g, ite_eq_left hX, ite_eq_left ((shift_le X).trans hX)] using b.bad X hX
    intro hr
    have hn := a.bad X (hx.trans ha)
    simp only [g, ite_eq_right hX] at hr
    split at hr
    · rename_i h'
      exact hn (hd.back hr (hb.2 _ h'))
    · exact hn hr
  refine ⟨⟨A, g, a.arr.replace b.arr b.root, hg⟩, ⟨ha, ?_⟩, subset_union_right, ?_⟩
  · intro X _
    change Weak s (g X) _
    unfold g
    split
    · rename_i h'
      exact .inr (hb.2 _ h')
    · exact .inl rfl
  · intro X hx he
    have hX : X ≤ b.root := by
      intro i hi
      exact (show i ∈ val b.root ∪ F from le_iff.mp hx hi).elim id
        fun h' ↦ (he.subset ⟨hi, h'⟩).1
    exact ⟨ite_eq_left hX, hX⟩

/-- At a fixed finite stage choose a weak improvement for which every subcone
still admitting a strict reduction has already seen strict progress at its index. -/
theorem improve (a : Bad r) {F : Set ℕ} (hF : F.Finite) (ha : F ⊆ val a.root)
    (hd : Descent r s) :
    ∃ b : Bad r, b.Refines s a ∧ F ⊆ val b.root ∧
      ∀ c : Bad r, c.Reduces s b → s (b.lab c.root) (a.lab c.root) := by
  let D : Set (Bad r) := {b | b.Refines s a ∧ F ⊆ val b.root}
  let score (b : Bad r) := {u : Set ℕ | u ⊆ F ∧
    ∀ X ≤ b.root, val X ∩ F = u → s (b.lab X) (a.lab X)}
  have hf : (score '' D).Finite := hF.powerset.powerset.subset (by
    rintro _ ⟨b, _, rfl⟩ _ h
    exact h.1)
  obtain ⟨b, ⟨hb, hb'⟩, hmax⟩ :=
    Set.Finite.exists_maximalFor' score D hf ⟨a, a.self_refines, ha⟩
  refine ⟨b, hb, hb', fun c hc ↦ ?_⟩
  obtain ⟨d, hd', hf', hs⟩ := splice hb' hc hd
  have hs' : score b ⊆ score d := by
    rintro u ⟨hu, h⟩
    exact ⟨hu, fun X hx he ↦ hd.weak_strict (hd'.2 X hx) (h X (hx.trans hd'.1) he)⟩
  have hmem : val c.root ∩ F ∈ score d := by
    refine ⟨inter_subset_right, ?_⟩
    intro X hx he
    obtain ⟨he', hx'⟩ := hs X hx he
    rw [he']
    exact hd.strict_weak (hc.2 X hx') (hb.2 X (hx.trans hd'.1))
  exact (hmax ⟨hd'.trans hb hd, hf'⟩ hs' hmem).2 _ hc.1 rfl

end Bad

end TopologyByExample.BetterQuasiOrder
