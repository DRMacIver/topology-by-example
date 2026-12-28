/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.Decoded

/-!
# Reading the tag and letters of a decoded name

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.TightIteration

open TransitiveModel ProperIteration
open Iterand (mem_checkN)

variable {V : Set ZFSet.{u}} [TransitiveModel V] {M : CTM.{u}} {P : ForcingPoset M.carrier}
  {A B C L f κ σ τ r p q i j X Y : ZFSet.{u}} {G : Set ZFSet.{u}}

open StageReflection HighDiamond

variable {α β γ δ Ω μ a b d e t u x y z l g D S R : ZFSet.{u}}
  {I : CSIterSpec M (aleph2In M.carrier)} {W : Set ZFSet.{u}} [TransitiveModel W]

namespace Guessing

open TreePoset StageChoice

variable {T : ZFSet.{u}}

namespace Codec

variable (c : Codec M D T L)

/-- Every target bears the prescribed literal tag. -/
theorem tag (α : ZFSet.{u}) (h0 : ∅ ∈ C) :
    ZFSet.pair (check ∅ (ZFSet.pair ∅ T)) ∅ ∈ c.target.pick α C :=
  ZFSet.mem_pairSep.mpr ⟨_, mem_checkN.mpr ⟨_, ZFSet.mem_insert _ _, rfl⟩, _, h0, rfl,
    .inl ⟨rfl, rfl⟩⟩

private theorem nonempty_pair (a : ZFSet.{u}) : ZFSet.pair ∅ a ≠ ∅ := by
  intro h
  have hn : ({∅} : ZFSet.{u}) ∈ ZFSet.pair ∅ a := ZFSet.mem_insert _ _
  exact ZFSet.notMem_empty _ (h ▸ hn)

/-- A guessed letter present in the generic filter. -/
def Seen (G : Set ZFSet.{u}) (α C a l : ZFSet.{u}) :=
  ∃ p ∈ G, ∃ y ∈ α, ZFSet.pair α y ∈ c.O.guesses ∧ ∃ β ∈ α, c.link C β p (ZFSet.pair a l) y

private theorem value (hg : ∅ ∈ G) (hx : x ∈ val G (c.target.pick α C)) :
    x = ZFSet.pair ∅ T ∨ ∃ a ∈ α, ∃ l ∈ L,
      x = ZFSet.pair (ZFSet.pair ∅ a) l ∧ c.Seen G α C a l := by
  obtain ⟨σ, p, hp, hpg, rfl⟩ := mem_val.mp hx
  obtain ⟨τ, _, q, _, he, h⟩ := ZFSet.mem_pairSep.mp hp
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
  rcases h with ⟨rfl, _⟩ | ⟨a, ha, l, hl, rfl, h⟩
  · exact .inl (val_check hg _)
  exact .inr ⟨_, ha, _, hl, val_check hg _, p, hpg, h⟩

/-- The only tag in the interpretation names T. -/
theorem marked (h0 : ∅ ∈ C) (hg : ∅ ∈ G) : Marked (val G (c.target.pick α C)) T := by
  intro U
  refine ⟨fun hu ↦ ?_, ?_⟩
  · rcases c.value hg hu with h | ⟨a, _, l, _, h, _⟩
    · exact (ZFSet.pair_inj.mp h).2
    exact (nonempty_pair a (ZFSet.pair_inj.mp h).1.symm).elim
  rintro rfl
  exact mem_val.mpr ⟨_, _, c.tag α h0, hg, val_check hg _⟩

/-- Exact criterion for one letter in the interpretation. -/
theorem read (hs : α ⊆ aleph2In M.carrier) (hg : ∅ ∈ G) (hG : G ⊆ C) :
    letter (val G (c.target.pick α C)) a l ↔ a ∈ α ∧ l ∈ L ∧ c.Seen G α C a l := by
  constructor
  · intro h
    rcases c.value hg h with h | ⟨b, hb, j, hj, h, he⟩
    · exact (nonempty_pair _ (ZFSet.pair_inj.mp h).1).elim
    obtain ⟨heq, rfl⟩ := ZFSet.pair_inj.mp h
    obtain ⟨_, rfl⟩ := ZFSet.pair_inj.mp heq
    exact ⟨hb, hj, he⟩
  rintro ⟨ha, hl, p, hp, hy⟩
  have hm : ZFSet.pair (ZFSet.pair ∅ a) l ∈ space M T L :=
    ZFSet.mem_insert_of_mem _ (ZFSet.pair_mem_prod.mpr
      ⟨ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_singleton.mpr rfl, hs ha⟩, hl⟩)
  exact mem_val.mpr ⟨_, p, ZFSet.mem_pairSep.mpr ⟨_, mem_checkN.mpr ⟨_, hm, rfl⟩, _,
    hG hp, rfl, .inr ⟨_, ha, _, hl, rfl, hy⟩⟩, hp, val_check hg _⟩

end Codec

end Guessing

end TopologyByExample.Forcing.TightIteration
