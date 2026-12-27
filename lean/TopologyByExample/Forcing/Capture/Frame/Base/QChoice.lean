/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Base.Ordinary
public import TopologyByExample.Forcing.Capture.Frame.Base.QPieces

/-!
# Choosing one large piece measurably

A test on triples of a configuration, a cutoff and a piece specifies extra
restrictions, for example agreement on finitely many columns of an array.
For a fixed finite set of indices we take the first eligible piece in an
internal numbering.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Capture

open TransitiveModel


open Trace CreatureQSet CreatureQSet.Params PartitionForcing
open Filter (atTop)

namespace Coding

variable {M V : Set ZFSet.{u}} [TransitiveModel M] [TransitiveModel V]
  {S X B Y a δ z q i j l d e O : ZFSet.{u}} {D : Params M}
  {R T U : ZFSet.{u} → Prop}

open Filling

variable {w H A C : ZFSet.{u}} {P : ZFSet.{u} → ZFSet.{u} → Prop}

/-- Any definable relation restricted to two countable sets of configurations
is a test. -/
theorem count_test (h : Algebra S B) (hs : Stored V S B)
    (ha : A ∈ V) (hc : C ∈ V) (ha' : IsCountableIn V A) (hc' : IsCountableIn V C)
    (has : A ⊆ S) (hcs : C ⊆ S) (hp : Definable2 V P) :
    Binary S B (fun x y ↦ x ∈ A ∧ y ∈ C ∧ P x y) := by
  have hsub : ZFSet.prod A C ⊆ S := by
    intro w hw
    obtain ⟨a, ha, c, hc, rfl⟩ := ZFSet.mem_prod.mp hw
    exact h.pair (has ha) (hcs hc)
  have hm := pairSep_mem hp ha hc
  have ht := hs.countable h hm (isCountableIn_of_subset hm (prod_mem ha hc)
    pairSep_subset (isCountableIn_prod ha hc ha' hc')) (fun _ he ↦ hsub (pairSep_subset he))
  exact Read.of_iff h.toDomain (binary_row h ht) fun _ _ ↦ pair_mem_pairSep

/-- The level and label constraints, without the extra restrictions. -/
def Accept (V : Set ZFSet.{u}) [TransitiveModel V] (D : Params M)
    (Y a q w : ZFSet.{u}) : Prop :=
  q ∈ ZFSet.omega ∧ w ∈ pool V ∧ ∃ j ∈ ZFSet.omega, ∃ O ∈ b3FinSubsetsIn V ZFSet.omega,
    w = ZFSet.pair j O ∧ Piece D Y a q j O

/-- The constraint is definable with the finite set of indices as a variable. -/
theorem accept_def (hmv : M ⊆ V) (D : Params M) (hy : Y ∈ V) :
    Definable3 V (Accept V D Y) := by
  have hω := omega_mem (M := V)
  have ho := b3FinSubsetsIn_mem hω
  have hβ := hmv D.β_mem
  have he := hmv D.E_mem
  have hw := pool_mem (V := V)
  unfold Accept Piece
  zfdef

/-- The constraint is measurable for any fixed set of indices in the model. -/
theorem accept_test (hmv : M ⊆ V) (h : Algebra S B) (hs : Stored V S B)
    (D : Params M) (hy : Y ∈ V) (ha : a ∈ V) : Binary S B (Accept V D Y a) := by
  have hω := omega_mem (M := V)
  have ho := b3FinSubsetsIn_mem hω
  have hβ := hmv D.β_mem
  have he := hmv D.E_mem
  unfold Accept Piece
  exact count_test h hs hω pool_mem isCountableIn_omega pool_countable h.nat
    (pool_sub V h.toDomain) (by zfdef)

/-- Numbering the pool by natural numbers gives a test. -/
theorem numbering_test (h : Algebra S B) (hs : Stored V S B)
    (he : e ∈ V) (hi : IsInjection (pool V) ZFSet.omega e) : e ∈ B := by
  refine hs.countable h he (isCountableIn_of_subset he (prod_mem pool_mem omega_mem)
    hi.1.1 (isCountableIn_prod pool_mem omega_mem pool_countable isCountableIn_omega)) ?_
  intro p hp
  obtain ⟨w, hw, l, hl, rfl⟩ := ZFSet.mem_prod.mp (hi.1.1 hp)
  exact h.pair (pool_sub V h.toDomain hw) (h.nat hl)

/-- The candidate of index `i` meets both kinds of constraints. -/
def OptionAt (V : Set ZFSet.{u}) [TransitiveModel V] (D : Params M)
    (Y e H a z q i : ZFSet.{u}) : Prop :=
  ∃ w ∈ pool V, row e w i ∧ Accept V D Y a q w ∧ row H z (ZFSet.pair q w)

/-- The first candidate that works. -/
def Chosen (V : Set ZFSet.{u}) [TransitiveModel V] (D : Params M)
    (Y e H a z q w : ZFSet.{u}) : Prop :=
  Accept V D Y a q w ∧ row H z (ZFSet.pair q w) ∧
    ∃ i ∈ ZFSet.omega, row e w i ∧ first (OptionAt V D Y e H a) z q i

/-- The choice uses only countable data in addition to the given test. -/
theorem chosen_test (hmv : M ⊆ V) (F : Frame V S X B) (hs : Stored V S B)
    (D : Params M) (hy : Y ∈ V) (he : e ∈ V) (hi : IsInjection (pool V) ZFSet.omega e)
    (hH : H ∈ B) (ha : a ∈ V) : Ternary S B (Chosen V D Y e H a) := by
  have h := F.alg
  have hω := F.naturals
  have hw := hs.countable h pool_mem pool_countable (pool_sub V h.toDomain)
  have he' := binary_row h (numbering_test h hs he hi)
  have hh := binary_row h hH
  have hc := accept_test hmv h hs D hy ha
  have ht : Ternary S B (OptionAt V D Y e H a) := by
    unfold OptionAt
    trace_def h [he', hc, hh]
  unfold Chosen
  trace_def h [he', hh, hc, first_test h ht]

/-- There is a first candidate if any candidate works. -/
theorem choose (hi : IsInjection (pool V) ZFSet.omega e)
    (ha : Accept V D Y a q w) (hh : row H z (ZFSet.pair q w)) :
    ∃ w, Chosen V D Y e H a z q w := by
  obtain ⟨i, he, -⟩ := hi.1.2 w ha.2.1
  have ht : Trace.inhabited (OptionAt V D Y e H a z q) :=
    ⟨i, (ZFSet.pair_mem_prod.mp (hi.1.1 he)).2, w, ha.2.1, he, ha, hh⟩
  obtain ⟨i, hi, hf⟩ := exists_first ht
  obtain ⟨w, -, he, ha, hh⟩ := hf.1
  exact ⟨w, ha, hh, i, hi, he, hf⟩

/-- At most one piece is chosen. -/
theorem Chosen.unique {w' : ZFSet.{u}} (hw : Chosen V D Y e H a z q w)
    (hw' : Chosen V D Y e H a z q w') (hi : IsInjection (pool V) ZFSet.omega e) : w = w' := by
  obtain ⟨i, hi', he, hf⟩ := hw.2.2
  obtain ⟨i', hi'', he', hf'⟩ := hw'.2.2
  obtain rfl := first_unique hi' hi'' hf hf'
  exact hi.2 w hw.1.2.1 w' hw'.1.2.1 i hi' he he'

/-- The components of a chosen piece. -/
theorem Chosen.piece (hw : Chosen V D Y e H a z q (ZFSet.pair j O)) :
    j ∈ ZFSet.omega ∧ O ∈ b3FinSubsetsIn V ZFSet.omega ∧ Piece D Y a q j O := by
  obtain ⟨j', hj, O', ho, hh, hp⟩ := hw.1.2.2
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hh
  exact ⟨hj, ho, hp⟩

end Coding

end TopologyByExample.Forcing.Capture
