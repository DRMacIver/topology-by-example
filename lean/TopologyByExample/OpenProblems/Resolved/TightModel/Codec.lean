/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.Portion

/-!
# A uniform numbering of pieces of a name

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.TightIteration

open TransitiveModel ProperIteration

variable {V : Set ZFSet.{u}} [TransitiveModel V] {M : CTM.{u}} {P : ForcingPoset M.carrier}
  {A B C L f κ σ τ r p q i j X Y : ZFSet.{u}} {G : Set ZFSet.{u}}

open StageReflection HighDiamond

variable {α β γ δ Ω μ a b d e t u x y z l g D S R : ZFSet.{u}}
  {I : CSIterSpec M (aleph2In M.carrier)} {W : Set ZFSet.{u}} [TransitiveModel W]

namespace Guessing

variable {T : ZFSet.{u}}

/-- Pool of all possible tags and data letters. -/
def rangeSet (κ T L : ZFSet.{u}) :=
  insert (ZFSet.pair ∅ T) (ZFSet.prod (ZFSet.prod {∅} κ) L)

/-- The pool is in the model. -/
theorem range_mem (hk : κ ∈ V) (ht : T ∈ V) (hl : L ∈ V) : rangeSet κ T L ∈ V :=
  insert_mem (pair_mem (empty_mem _) ht)
    (prod_mem (prod_mem (singleton_mem (empty_mem _)) hk) hl)

/-- A ground dictionary and a diamond relation. -/
structure Codec (M : CTM.{u}) (D T L : ZFSet.{u}) where
  /-- Oracle at high limits. -/
  O : Oracle M.carrier
  /-- The tree. -/
  tree : T ∈ M.carrier
  /-- A small alphabet. -/
  small : Sized M.carrier 1 L
  /-- Numberings of carriers in D. -/
  J : Directory M.carrier D
  /-- Numbering of pairs of indices together with a column and a letter. -/
  e : ZFSet.{u}
  /-- Ground membership. -/
  mem : e ∈ M.carrier
  /-- Different data have different codes. -/
  inj : IsInjection
    (ZFSet.prod (ZFSet.prod (aleph2In M.carrier) (aleph2In M.carrier))
      (ZFSet.prod (aleph2In M.carrier) L)) (aleph2In M.carrier) e

/-- A codec exists for each transitive bound. -/
theorem codec (hl : Satisfies M.carrier axL.{u}) (hd : D ∈ M.carrier) (hD : D.IsTransitive)
    (ht : T ∈ M.carrier) (hs : Sized M.carrier 1 L) : Nonempty (Codec M D T L) := by
  obtain ⟨o⟩ := oracle hl
  obtain ⟨j⟩ := directory hd hD
  have hk := Sized.initial M.carrier 2
  obtain ⟨e, he, hi⟩ := ((hk.prod hk).prod (hk.prod hs.up)).inj
  exact ⟨o, ht, hs, j, e, he, hi⟩

namespace Codec

variable (c : Codec M D T L)

/-- A positive piece of information numbered y. Use the carrier at
β as recovered inside the carrier C at the cut. -/
def link (C β p z y : ZFSet.{u}) :=
  p ∈ portion C β ∧ ∃ i ∈ aleph2In M.carrier,
    ZFSet.pair p i ∈ apply c.J.f (portion C β) ∧
    ZFSet.pair (ZFSet.pair (ZFSet.pair β i) z) y ∈ c.e

/-- The link relation is definable in any larger model. -/
theorem link_def (h : M.carrier ⊆ W) : DefinablePred W fun ρ ↦
    c.link (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4) := by
  have hj := h c.J.mem
  have he := h c.mem
  have hk := h aleph2In_mem
  unfold link
  zfdef [portion_def (V := W), LevelSelection.Deck.def_apply (V := W)]
  all_goals first
    | exact fun _ ha _ hb ↦ portion_mem ha hb
    | exact fun _ ha _ hb ↦ apply_mem ha hb

/-- Ground subset of ω₂ for a particular relation name. -/
def encoded (C R : ZFSet.{u}) := ZFSet.sep (fun y ↦
  ∃ β ∈ aleph2In M.carrier, ∃ p ∈ C, ∃ z ∈ ZFSet.prod (aleph2In M.carrier) L,
    c.link C β p z y ∧ ZFSet.pair p z ∈ R) (aleph2In M.carrier)

/-- Ground membership of the input for diamond. -/
theorem encoded_mem (hc : C ∈ M.carrier) (hr : R ∈ M.carrier) :
    c.encoded C R ∈ M.carrier := by
  have hk : aleph2In M.carrier ∈ M.carrier := aleph2In_mem
  have hz := prod_mem hk c.small.mem
  have hd : DefinablePred M.carrier fun ρ ↦ c.link C (ρ 0) (ρ 1) (ρ 2) (ρ 3) := by
    have h := c.link_def (Set.Subset.refl _)
    unfold link
    have hj := c.J.mem
    have he := c.mem
    zfdef [portion_def (V := M.carrier), LevelSelection.Deck.def_apply (V := M.carrier)]
    all_goals first
      | exact fun _ ha _ hb ↦ portion_mem ha hb
      | exact fun _ ha _ hb ↦ apply_mem ha hb
  refine sep_mem_of_definable ?_ hk
  zfdef
  exact hd.reindex fun | 0 => 2 | 1 => 1 | 2 => 0 | _ => 3

end Codec

end Guessing

end TopologyByExample.Forcing.TightIteration
