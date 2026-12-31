/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.JointPoints.Bad

/-!
# Data for the order adding free sequences

The conditions carry parameters for the elementary submodel argument. These
include the topology on each finite set of coordinates and the functions
which enlarge a member of the ideal on those coordinates.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CompactPoints.Joint

open TransitiveModel TreePoset FarRelationRows

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {I J P T U W x y v A B C p u' δ a Φ : ZFSet.{u}}

/-- All promises, regardless of the support. -/
def promises (V : Set ZFSet.{u}) [TransitiveModel V] (I J : ZFSet.{u}) :=
  ZFSet.sep (fun P ↦ ZFSet.sUnion P ∉ J ∧ ∃ v ∈ finSubsetsIn V I, ∀ W ∈ P, W ∈ opens V I v)
    (powersetIn V (basis V I))

theorem mem_promises (hI : I ∈ V) :
    P ∈ promises V I J ↔ ∃ v, Promises V I J v P := by
  rw [promises, ZFSet.mem_sep, mem_powersetIn (basis_mem hI)]
  constructor
  · rintro ⟨⟨hp, -⟩, hn, v, hv, hs⟩
    exact ⟨v, hv, hp, fun _ h ↦ hs _ h, hn⟩
  · rintro ⟨v, hv, hp, hs, hn⟩
    exact ⟨⟨hp, fun _ h ↦ (mem_basis hI).mpr ⟨_, hv, hs h⟩⟩, hn, v, hv, fun _ h ↦ hs h⟩

theorem promises_mem (hI : I ∈ V) (hj : J ∈ V) : promises V I J ∈ V := by
  have hf := finSubsetsIn_mem hI
  exact sep_mem_of_definable (by zfdef [definable_opens hI]) (powersetIn_mem (basis_mem hI))

/-- The open sets on each finite set of coordinates. -/
def topologies (V : Set ZFSet.{u}) [TransitiveModel V] (I : ZFSet.{u}) :=
  ZFSet.pairSep (fun v O ↦ (∀ W ∈ O, W ∈ opens V I v) ∧
    ∀ W ∈ basis V I, W ∈ opens V I v → W ∈ O) (finSubsetsIn V I) (powersetIn V (basis V I))

theorem topologies_mem (hI : I ∈ V) : topologies V I ∈ V := by
  have hB := basis_mem hI
  exact pairSep_mem (by zfdef [definable_opens hI]) (finSubsetsIn_mem hI) (powersetIn_mem hB)

theorem mem_topologies (hI : I ∈ V) :
    ZFSet.pair v U ∈ topologies V I ↔ v ∈ finSubsetsIn V I ∧ U = opens V I v := by
  unfold topologies
  rw [pair_mem_pairSep]
  refine and_congr_right fun hv ↦ ?_
  have hs : opens V I v ⊆ basis V I := fun _ h ↦ (mem_basis hI).mpr ⟨_, hv, h⟩
  constructor
  · rintro ⟨-, h, h'⟩
    exact ZFSet.ext fun W ↦ ⟨h W, fun hw ↦ h' W (hs hw) hw⟩
  · rintro rfl
    exact ⟨(mem_powersetIn (basis_mem hI)).mpr ⟨opens_mem hI
      (mem_of_mem_finSubsetsIn hI hv), hs⟩, fun _ h ↦ h, fun _ _ h ↦ h⟩

/-- The ambient set of functions which may be used in requests. -/
def maps (V : Set ZFSet.{u}) [TransitiveModel V] (I J : ZFSet.{u}) :=
  funsIn V (ZFSet.prod (finSubsetsIn V I) J) J

theorem maps_mem (hI : I ∈ V) (hj : J ∈ V) : maps V I J ∈ V :=
  funsIn_mem (prod_mem (finSubsetsIn_mem hI) hj) hj

/-- The shared parameters, included with each condition. -/
def pars (V : Set ZFSet.{u}) [TransitiveModel V] (I J : ZFSet.{u}) :=
  ZFSet.pair (ZFSet.pair (ZFSet.pair I J) (ZFSet.pair (tuples V I) (topologies V I)))
    (ZFSet.pair (ZFSet.pair (finSubsetsIn V I) (maps V I J))
      (ZFSet.pair (ctbl V J) (ctbl V (basis V I))))

theorem pars_mem (hI : I ∈ V) (hj : J ∈ V) : pars V I J ∈ V :=
  pair_mem (pair_mem (pair_mem hI hj) (pair_mem (tuples_mem hI) (topologies_mem hI)))
    (pair_mem (pair_mem (finSubsetsIn_mem hI) (maps_mem hI hj))
      (pair_mem (ctbl_mem hj) (ctbl_mem (basis_mem hI))))

/-- Assemble a condition from its active coordinates, length, sequence of
tuples, commitments and promises. -/
def pack (V : Set ZFSet.{u}) [TransitiveModel V] (I J u δ a C Φ : ZFSet.{u}) :=
  ZFSet.pair (ZFSet.pair (ZFSet.pair u (ZFSet.pair δ a)) (ZFSet.pair C Φ)) (pars V I J)

/-- Active coordinates. -/
def active (p : ZFSet.{u}) := fst (fst (fst p))

/-- Length of the sequence. -/
def len (p : ZFSet.{u}) := fst (snd (fst (fst p)))

/-- Sequence of tuples. -/
def seq (p : ZFSet.{u}) := snd (snd (fst (fst p)))

/-- Commitments. -/
def commits (p : ZFSet.{u}) := fst (snd (fst p))

/-- Promises. -/
def keep (p : ZFSet.{u}) := snd (snd (fst p))

@[simp] theorem active_pack : active (pack V I J u' δ a C Φ) = u' := by simp [active, pack]
@[simp] theorem len_pack : len (pack V I J u' δ a C Φ) = δ := by simp [len, pack]
@[simp] theorem seq_pack : seq (pack V I J u' δ a C Φ) = a := by simp [seq, pack]
@[simp] theorem commits_pack : commits (pack V I J u' δ a C Φ) = C := by simp [commits, pack]
@[simp] theorem keep_pack : keep (pack V I J u' δ a C Φ) = Φ := by simp [keep, pack]

theorem active_mem (hp : p ∈ V) : active p ∈ V := fst_mem (fst_mem (fst_mem hp))
theorem len_mem (hp : p ∈ V) : len p ∈ V := fst_mem (snd_mem (fst_mem (fst_mem hp)))
theorem seq_mem (hp : p ∈ V) : seq p ∈ V := snd_mem (snd_mem (fst_mem (fst_mem hp)))
theorem commits_mem (hp : p ∈ V) : commits p ∈ V := fst_mem (snd_mem (fst_mem hp))
theorem keep_mem (hp : p ∈ V) : keep p ∈ V := snd_mem (snd_mem (fst_mem hp))

theorem def_active : Definable2 V fun y p ↦ y = active p :=
  .eq' (.var 0) (defTerm_fst (defTerm_fst (defTerm_fst (.var 1))))

theorem def_len : Definable2 V fun y p ↦ y = len p :=
  .eq' (.var 0) (defTerm_fst (defTerm_snd (defTerm_fst (defTerm_fst (.var 1)))))

theorem def_seq : Definable2 V fun y p ↦ y = seq p :=
  .eq' (.var 0) (defTerm_snd (defTerm_snd (defTerm_fst (defTerm_fst (.var 1)))))

theorem def_commits : Definable2 V fun y p ↦ y = commits p :=
  .eq' (.var 0) (defTerm_fst (defTerm_snd (defTerm_fst (.var 1))))

theorem def_keep : Definable2 V fun y p ↦ y = keep p :=
  .eq' (.var 0) (defTerm_snd (defTerm_snd (defTerm_fst (.var 1))))

end TopologyByExample.Forcing.CompactPoints.Joint
