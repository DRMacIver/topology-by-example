/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.LetterTable

/-!
# Assigning one column to each countable subset of the first uncountable ordinal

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

open TreeTrace IdealRead StationaryIdeal
namespace IdealCase
variable {J v s F Z : ZFSet.{u}} {K : Set ZFSet.{u}}

/-- A numbering in the last model of the iteration. -/
structure Numbers (W : Set ZFSet.{u}) [TransitiveModel W] where
  /-- The function graph. -/
  f : ZFSet.{u}
  /-- The graph belongs to the last model. -/
  mem : f ∈ W
  /-- No two sets get the same label. -/
  inj : IsInjection (pool W) (aleph2In W) f

/-- The power bound supplies a numbering. -/
theorem numbers (h : PowBound W) : Nonempty (Numbers W) := by
  have hs : pool W ⊆ powersetIn W (aleph1In W) := by
    intro A ha
    obtain ⟨hm, hs, _⟩ := (mem_cntSubsetsIn aleph1In_mem).mp ha
    exact (mem_powersetIn aleph1In_mem).mpr ⟨hm, hs⟩
  obtain ⟨f, hf, hi⟩ := hasInjectionIn_trans pool_mem (powersetIn_mem aleph1In_mem)
    aleph2In_mem (hasInjectionIn_of_subset pool_mem hs) h
  exact ⟨f, hf, hi⟩

namespace Numbers

variable (n : Numbers W) (E : Data W)

/-- Read the number of a countable set. -/
abbrev num (A : ZFSet.{u}) := apply n.f A

/-- Each number is below the second uncountable cardinal. -/
theorem lt (ha : A ∈ pool W) : n.num A ∈ aleph2In W :=
  apply_mem_codomain n.inj.1 ha

/-- Distinct sets have distinct numbers. -/
theorem unique (ha : A ∈ pool W) (hb : B ∈ pool W) (h : n.num A = n.num B) : A = B :=
  n.inj.2 _ ha _ hb _ (n.lt hb) (h ▸ (show ZFSet.pair A (n.num A) ∈ n.f from edge n.inj.1 ha))
    (edge n.inj.1 hb)

/-- The three kinds of labels, for the domain, assignments and membership. -/
def writes (a i t : ZFSet.{u}) :=
  (a = ∅ ∧ i ∈ aleph1In W ∧ t ∈ E.T ∧ ZFSet.pair t i ∈ E.X) ∨
  ∃ A ∈ pool W, n.num A = a ∧
    ((i = aleph1In W ∧ t ∈ E.T ∧ ZFSet.pair t A ∈ E.Y) ∨ (t = E.T ∧ i ∈ A))

/-- Writing the table is first order. -/
theorem writes_def : Definable3 W (n.writes E) := by
  have ht := E.tree
  have hx := E.points
  have hy := E.sets
  have hf := n.mem
  have hp : pool W ∈ W := pool_mem
  have ho : aleph1In W ∈ W := aleph1In_mem
  unfold writes num
  zfdef [Deck.def_apply (V := W)]
  exact fun _ ha _ hb ↦ apply_mem ha hb

/-- The restriction to δ correctly describes all its columns. -/
abbrev Reads (δ x : ZFSet.{u}) :=
  ReadAt (aleph2In W) (aleph1In W) E.T δ x True (n.writes E)

variable {n E}

/-- The domain is recorded completely in column zero. -/
theorem domain (d : n.Reads E δ x) (hi : i ∈ aleph1In W) (ht : t ∈ E.T) :
    bit x ∅ i t ↔ ZFSet.pair t i ∈ E.X := by
  rw [d.at_bit _ (ZFSet.mem_insert_of_mem _ hi) (ZFSet.mem_insert_of_mem _ ht),
    and_iff_right d.zero]
  refine ⟨?_, fun h ↦ .inl ⟨rfl, hi, ht, h⟩⟩
  rintro (⟨_, _, _, h⟩ | ⟨A, _, _, ⟨he, _⟩ | ⟨he, _⟩⟩)
  · exact h
  · exact (ZFSet.mem_irrefl _ (he ▸ hi)).elim
  exact (ZFSet.mem_irrefl _ (he ▸ ht)).elim

/-- Assigned columns are exactly the recorded labels before the cut. -/
theorem assignment (d : n.Reads E δ x) (ht : t ∈ E.T) :
    bit x a (aleph1In W) t ↔ a ∈ δ ∧ ∃ A ∈ pool W, n.num A = a ∧ ZFSet.pair t A ∈ E.Y := by
  rw [d.at_bit _ (ZFSet.mem_insert _ _) (ZFSet.mem_insert_of_mem _ ht)]
  refine and_congr_right fun _ ↦ ⟨?_, ?_⟩
  · rintro (⟨_, h, _⟩ | ⟨A, ha, he, ⟨_, _, h⟩ | ⟨h, _⟩⟩)
    · exact (ZFSet.mem_irrefl _ h).elim
    · exact ⟨_, ha, he, h⟩
    exact (ZFSet.mem_irrefl _ (h ▸ ht)).elim
  rintro ⟨A, ha, he, h⟩
  exact .inr ⟨_, ha, he, .inl ⟨rfl, ht, h⟩⟩

/-- A retained column gives all elements of the countable set. -/
theorem column (d : n.Reads E δ x) (ha : A ∈ pool W) (hd : n.num A ∈ δ) :
    Column x E.T (aleph1In W) (n.num A) A := by
  intro i hi
  rw [d.at_bit _ (ZFSet.mem_insert_of_mem _ hi) (ZFSet.mem_insert _ _), and_iff_right hd]
  refine ⟨?_, fun h ↦ .inr ⟨_, ha, rfl, .inr ⟨rfl, h⟩⟩⟩
  rintro (⟨_, _, h, _⟩ | ⟨B, hb, he, ⟨_, h, _⟩ | ⟨_, h⟩⟩)
  · exact (ZFSet.mem_irrefl _ h).elim
  · exact (ZFSet.mem_irrefl _ h).elim
  exact n.unique hb ha he ▸ h

end Numbers

end IdealCase

end TopologyByExample.Forcing.TightIteration
