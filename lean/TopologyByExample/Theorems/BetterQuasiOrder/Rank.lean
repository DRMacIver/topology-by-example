/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BetterQuasiOrder.Minimal
public import Mathlib.SetTheory.Ordinal.Family

/-!
# Ranks for constructions by decomposition

Rules specify which sets of pieces can be used in forming an object.
The least possible height of a well-founded construction gives a descent
for the minimal bad array argument.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.BetterQuasiOrder

universe u
variable {Q : Type u}

/-- A construction of height at most α by rules R. -/
def AtStage (R : Q → Set Q → Prop) (α : Ordinal.{u}) (x : Q) : Prop :=
  ∃ C, R x C ∧ ∀ y ∈ C, ∃ β, ∃ _ : β < α, AtStage R β y
termination_by α

/-- Constructibility by well-founded iteration of the rules R. -/
def Built (R : Q → Set Q → Prop) (x : Q) : Prop := ∃ α, AtStage R α x

namespace Built

variable {R : Q → Set Q → Prop} {x : Q}

/-- Least possible height, defined arbitrarily for objects without a construction. -/
def rank (R : Q → Set Q → Prop) (x : Q) : Ordinal.{u} := sInf {α | AtStage R α x}

/-- Attainment of the least height. -/
theorem at_rank (h : Built R x) : AtStage R (rank R x) x := csInf_mem (s := {α | AtStage R α x}) h

/-- Close under one more application of the construction rules. -/
theorem make {C : Set Q} (h : R x C) (hc : ∀ y ∈ C, Built R y) : Built R x := by
  let f (y : C) := rank R y.val
  refine ⟨Order.succ (⨆ y, f y), ?_⟩
  rw [AtStage]
  exact ⟨C, h, fun y hy ↦ ⟨_, lt_of_le_of_lt (Ordinal.le_iSup f ⟨y, hy⟩)
    (Order.lt_succ _), (hc y hy).at_rank⟩⟩

/-- Each object can be constructed from ones of strictly lower rank. -/
theorem pieces (h : Built R x) :
    ∃ C, R x C ∧ ∀ y ∈ C, Built R y ∧ rank R y < rank R x := by
  have hh := h.at_rank
  rw [AtStage] at hh
  obtain ⟨C, hc, hf⟩ := hh
  refine ⟨C, hc, fun y hy ↦ ?_⟩
  obtain ⟨β, hβ, he⟩ := hf y hy
  exact ⟨⟨β, he⟩, lt_of_le_of_lt (csInf_le (OrderBot.bddBelow _)
    (show β ∈ {α | AtStage R α y} from he)) hβ⟩

/-- A lower-rank constructed object related to the original by s. -/
def Smaller (R : Q → Set Q → Prop) (s : Q → Q → Prop) (y x : Q) : Prop :=
  Built R y ∧ rank R y < rank R x ∧ s y x

/-- Rank descent combined with any transitive auxiliary relation. -/
theorem descent (R : Q → Set Q → Prop) {r s : Q → Q → Prop}
    (ht : ∀ ⦃x y z⦄, s x y → s y z → s x z)
    (hr : ∀ ⦃x y z⦄, r x y → s y z → r x z) : Descent r (Smaller R s) where
  wf := Subrelation.wf (fun h ↦ h.2.1) (InvImage.wf (rank R) wellFounded_lt)
  trans := fun _ _ _ h g ↦ ⟨h.1, h.2.1.trans g.2.1, ht h.2.2 g.2.2⟩
  back := fun _ _ _ h g ↦ hr h g.2.2

end Built

/-- A nonempty family of permissible values contains a minimal one for
any transitive better quasi order. -/
theorem Good.exists_minimal {r : Q → Q → Prop} {S T : Set Q}
    (h : Good r (fun _ ↦ S)) (ht : ∀ ⦃x y z⦄, r x y → r y z → r x z)
    (hs : T ⊆ S) (hne : T.Nonempty) :
    ∃ x ∈ T, ∀ y ∈ T, r y x → r x y := by
  by_contra! hn
  choose! g hg hle hnot using hn
  obtain ⟨a, ha⟩ := hne
  let f (n : ℕ) := g^[n] a
  have hsucc (n) : f (n+1) = g (f n) := iterate_succ_apply' _ _ _
  have hf (n) : f n ∈ T := by
    induction n with
    | zero => exact ha
    | succ n ih => exact (hsucc n).symm ▸ hg _ ih
  obtain ⟨i, j, hij, hgood⟩ := h.pair f fun n ↦ hs (hf n)
  have hdesc (n) (hn : i + 1 ≤ n) (he : r (f i) (f n)) : r (f i) (g (f i)) := by
    induction n, hn using Nat.le_induction with
    | base => rwa [← hsucc]
    | succ n _ ih =>
      apply ih
      rw [hsucc] at he
      exact ht he (hle _ (hf n))
  exact hnot _ (hf i) (hdesc j hij hgood)

end TopologyByExample.BetterQuasiOrder
