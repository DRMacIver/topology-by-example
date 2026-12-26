/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.IndexedTests

/-!
# Coding ternary relations as labelled tables

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.TightIteration

open TransitiveModel ProperIteration

variable {V : Set ZFSet.{u}} [TransitiveModel V] {M : CTM.{u}} {P : ForcingPoset M.carrier}
  {A B C L f κ σ τ r p q i j X Y : ZFSet.{u}} {G : Set ZFSet.{u}}

open StageReflection TreePromises LevelSelection CoherentTree

variable {T α β γ δ Ω μ a b d e t u x y z l g D S R : ZFSet.{u}}
  {I : CSIterSpec M (aleph2In M.carrier)} {W : Set ZFSet.{u}} [TransitiveModel W]
  {hg : FinalGeneric I G} {H : Set ZFSet.{u}}

/-- Write a table with a mode flag and one bit for each triple. -/
def tab (κ Ω T : ZFSet.{u}) (mode : Prop)
    (P : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop) :=
  ZFSet.pairSep (fun a l ↦ (mode ∧ a = ∅ ∧ l = ∅) ∨
    ∃ i ∈ insert Ω Ω, ∃ t ∈ insert T T, l = ZFSet.pair i t ∧ P a i t)
    κ (letters Ω T)

variable {mode : Prop} {Q : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}

/-- The table is internal whenever its bit test is. -/
theorem tab_mem (hk : κ ∈ V) (ho : Ω ∈ V) (ht : T ∈ V) (hd : Definable3 V Q) :
    tab κ Ω T mode Q ∈ V := by
  have h₁ := insert_mem ho ho
  have h₂ := insert_mem ht ht
  have hm : DefinablePred V (fun _ ↦ mode) := by
    by_cases h : mode
    · exact (PureDelta0.eq 0 0).toDefinablePred.of_iff fun _ _ ↦ iff_of_true rfl h
    exact (PureDelta0.eq 0 0).toDefinablePred.not.of_iff fun _ _ ↦ iff_of_false
      (fun h ↦ h rfl) h
  refine pairSep_mem ?_ hk (insert_mem (empty_mem _) (prod_mem h₁ h₂))
  zfdef [hd, hm]

/-- Correct type of the table. -/
theorem tab_sub : tab κ Ω T mode Q ⊆ ZFSet.prod κ (letters Ω T) := by
  intro z hz
  obtain ⟨_, ha, _, hl, rfl, _⟩ := ZFSet.mem_pairSep.mp hz
  exact ZFSet.pair_mem_prod.mpr ⟨ha, hl⟩

/-- The tag is distinguishable from any pair of indices. -/
theorem pair_nonzero (i t : ZFSet.{u}) : ZFSet.pair i t ≠ ∅ := by
  have hm : ({i} : ZFSet.{u}) ∈ ZFSet.pair i t := ZFSet.mem_insert _ _
  exact fun he ↦ ZFSet.notMem_empty _ (he ▸ hm)

/-- Reading the mode flag. -/
theorem tab_flag (hk : ∅ ∈ κ) : ZFSet.pair ∅ ∅ ∈ tab κ Ω T mode Q ↔ mode := by
  rw [tab, TreePoset.pair_mem_sep]
  refine ⟨?_, fun h ↦ ⟨hk, ZFSet.mem_insert _ _, .inl ⟨h, rfl, rfl⟩⟩⟩
  rintro ⟨_, _, ⟨h, _⟩ | ⟨i, _, t, _, he, _⟩⟩
  · exact h
  exact (pair_nonzero i t he.symm).elim

/-- Reading an ordinary bit. -/
theorem tab_bit (ha : a ∈ κ) (hi : i ∈ insert Ω Ω) (ht : t ∈ insert T T) :
    ZFSet.pair a (ZFSet.pair i t) ∈ tab κ Ω T mode Q ↔ Q a i t := by
  rw [tab, TreePoset.pair_mem_sep]
  refine ⟨?_, fun h ↦ ⟨ha, ZFSet.mem_insert_of_mem _ (ZFSet.pair_mem_prod.mpr ⟨hi, ht⟩),
    .inr ⟨_, hi, _, ht, rfl, h⟩⟩⟩
  rintro ⟨_, _, ⟨_, _, he⟩ | ⟨j, _, s, _, he, h⟩⟩
  · exact (pair_nonzero i t he).elim
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
  exact h

/-- A cut of a table. -/
structure ReadAt (κ Ω T δ x : ZFSet.{u}) (mode : Prop)
    (Q : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop) : Prop where
  /-- The cut lies below the length. -/
  sub : δ ⊆ κ
  /-- Column zero is retained. -/
  zero : ∅ ∈ δ
  /-- All labels agree up to the cut. -/
  eq : ∀ a l, letter x a l ↔ a ∈ δ ∧ ZFSet.pair a l ∈ tab κ Ω T mode Q

/-- The mode is read correctly. -/
theorem ReadAt.mode_eq (d : ReadAt κ Ω T δ x mode Q) : flag x ↔ mode :=
  (d.eq _ _).trans ((and_iff_right d.zero).trans (tab_flag (d.sub d.zero)))

/-- The bits are read correctly. -/
theorem ReadAt.at_bit (d : ReadAt κ Ω T δ x mode Q) (a : ZFSet.{u})
    (hi : i ∈ insert Ω Ω) (ht : t ∈ insert T T) : bit x a i t ↔ a ∈ δ ∧ Q a i t :=
  (d.eq _ _).trans (and_congr_right fun ha ↦ tab_bit (d.sub ha) hi ht)

end TopologyByExample.Forcing.TightIteration
