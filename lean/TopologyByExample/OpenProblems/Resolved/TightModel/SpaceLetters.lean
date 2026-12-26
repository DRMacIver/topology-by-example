/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.SubBasis

/-!
# Reading the smaller space directly from the guessed bits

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

variable {T α β γ δ Ω μ a b e t u x y z l g D S R : ZFSet.{u}}
  {I : CSIterSpec M (aleph2In M.carrier)} {W : Set ZFSet.{u}} [TransitiveModel W]
  {hg : FinalGeneric I G} {H : Set ZFSet.{u}}

open SmallCompact CohenSymmetry

namespace SpaceCase

variable {U U' D' F Z m n w k s v : ZFSet.{u}} {K : Set ZFSet.{u}}

/-- Reserve the pair of marker values for active points. -/
def writes (E : Reading W) (a i t : ZFSet.{u}) :=
  (i = E.I ∧ t = E.T) ∨ (i ∈ E.I ∧ t ∈ E.T ∧ ZFSet.pair t (ZFSet.pair i a) ∈ E.R)

/-- Definability of the table. -/
theorem writes_def (E : Reading W) : Definable3 W (writes E) := by
  have hi := E.opens
  have ht := E.tree
  have hr := E.table
  unfold writes
  zfdef

/-- The guessed part of the space table. -/
structure Cut (V : Set ZFSet.{u}) [TransitiveModel V] (E : Reading W) (δ x : ZFSet.{u}) :
    Prop where
  /-- The tree in the smaller model. -/
  tree : E.T ∈ V
  /-- The tree is Souslin there. -/
  souslin : IsBinarySouslinTreeIn V E.T
  /-- The labels of opens are countable ordinals. -/
  indices : E.I = aleph1In V
  /-- The point labels in the restriction. -/
  points : δ ∈ V
  /-- Membership of the argument. -/
  mem : x ∈ V
  /-- Correctness of the tag. -/
  tag : Marked x E.T
  /-- Correctness of all data entries. -/
  reads : ReadAt E.X E.I E.T δ x False (writes E)

namespace Cut

variable {E : Reading W} (d : Cut V E δ x)

include d in
/-- The relevant part of the final relation belongs to the smaller model. -/
theorem table_mem : E.R ∩ ZFSet.prod E.T (ZFSet.prod E.I δ) ∈ V := by
  have hi : E.I ∈ V := d.indices.symm ▸ aleph1In_mem
  have ht := d.tree
  have hd := d.points
  have hx := d.mem
  let Q (z : ZFSet.{u}) := ∃ t ∈ E.T, ∃ i ∈ E.I, ∃ a ∈ δ,
    z = ZFSet.pair t (ZFSet.pair i a) ∧ bit x a i t
  have hq : Definable1 V Q := by unfold Q bit letter; zfdef
  let C := ZFSet.prod E.T (ZFSet.prod E.I δ)
  have he (a i t) (ha : a ∈ δ) (hi : i ∈ E.I) (ht : t ∈ E.T) :
      bit x a i t ↔ ZFSet.pair t (ZFSet.pair i a) ∈ E.R := by
    rw [d.reads.at_bit _ (ZFSet.mem_insert_of_mem _ hi) (ZFSet.mem_insert_of_mem _ ht),
      and_iff_right ha]
    refine ⟨?_, fun h ↦ .inr ⟨hi, ht, h⟩⟩
    rintro (⟨h, _⟩ | ⟨_, _, h⟩)
    · exact (ZFSet.mem_irrefl _ (h ▸ hi)).elim
    exact h
  suffices heq : E.R ∩ C = ZFSet.sep Q C by
    exact heq.symm ▸ sep_mem_of_definable hq (prod_mem ht (prod_mem hi hd))
  ext z
  rw [ZFSet.mem_inter, ZFSet.mem_sep]
  constructor
  · rintro ⟨h, hz⟩
    refine ⟨hz, ?_⟩
    obtain ⟨t, ht, y, hy, rfl⟩ := ZFSet.mem_prod.mp hz
    obtain ⟨i, hi, a, ha, rfl⟩ := ZFSet.mem_prod.mp hy
    exact ⟨_, ht, _, hi, _, ha, rfl, (he _ _ _ ha hi ht).mpr h⟩
  rintro ⟨hz, t, ht, i, hi, a, ha, rfl, h⟩
  exact ⟨(he _ _ _ ha hi ht).mp h, hz⟩

/-- The smaller model's reading. -/
def earlier : Reading V :=
  ⟨E.T, δ, E.I, _, d.tree, d.points, d.indices.symm ▸ aleph1In_mem, d.table_mem, d.souslin⟩

/-- The incidences computed from this reading agree on every generic branch. -/
theorem agrees (hh : ∀ t ∈ H, t ∈ E.T) : Agrees d.earlier E H := by
  refine ⟨d.reads.sub, rfl, fun a ha i hi ↦ ⟨?_, ?_⟩⟩
  · rintro ⟨t, ht, h⟩
    exact ⟨_, ht, (ZFSet.mem_inter.mp h).1⟩
  rintro ⟨t, ht, h⟩
  exact ⟨_, ht, ZFSet.mem_inter.mpr ⟨h, ZFSet.pair_mem_prod.mpr
    ⟨hh _ ht, ZFSet.pair_mem_prod.mpr ⟨hi, ha⟩⟩⟩⟩

/-- This is exactly the space requested by the guess. -/
theorem guess : SpaceGuess d.earlier x := by
  refine ⟨d.mem, d.tag, d.reads.mode_eq.mp, ?_, ?_⟩
  · intro a
    rw [← d.indices]
    change bit x a E.I E.T ↔ a ∈ δ
    rw [d.reads.at_bit _ (ZFSet.mem_insert _ _) (ZFSet.mem_insert _ _),
      and_iff_left (show writes E a E.I E.T from .inl ⟨rfl, rfl⟩)]
  intro a ha i hi t ht
  have hi' : i ∈ E.I := d.indices.symm ▸ hi
  change t ∈ E.T at ht
  rw [d.reads.at_bit _ (ZFSet.mem_insert_of_mem _ hi') (ZFSet.mem_insert_of_mem _ ht)]
  constructor
  · rintro ⟨_, ⟨h, _⟩ | ⟨_, _, h⟩⟩
    · exact (ZFSet.mem_irrefl _ (h ▸ hi')).elim
    exact ⟨hi', ZFSet.mem_inter.mpr ⟨h, ZFSet.pair_mem_prod.mpr
      ⟨ht, ZFSet.pair_mem_prod.mpr ⟨hi', ha⟩⟩⟩⟩
  exact fun h ↦ ⟨ha, .inr ⟨hi', ht, (ZFSet.mem_inter.mp h.2).1⟩⟩

end Cut

end SpaceCase

end TopologyByExample.Forcing.TightIteration
