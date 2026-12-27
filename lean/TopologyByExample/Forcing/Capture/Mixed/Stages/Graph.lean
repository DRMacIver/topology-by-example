/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Iteration.Cuts.Generic
public import TopologyByExample.Forcing.Capture.Mixed.Stages.Pairs
public import TopologyByExample.Forcing.Capture.Mixed.Stages.Record

/-!
# Presenting an earlier sequence in a later extension

A name for an earlier forcing remains a name at each later cut.
In particular no choice of translations of names enters the recursion.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureStages

open TransitiveModel TreePoset CaptureFormula CaptureIteration

open CaptureCanonical CaptureCuts CaptureThreads

variable {V : Set ZFSet.{u}} [TransitiveModel V] {M : CTM.{u}}
  {P : ForcingPoset V} {Q : ForcingPoset V} {Φ : Recipe.{u}} {G : Set ZFSet.{u}}
  {A B C D E F H I K L S T X Y Z a b c d e f i j k l m n p q r t u v w x y z α β γ δ : ZFSet.{u}}

/-- A literal inclusion preserves names and their evaluations. -/
theorem lift {a : ZFSet.{u}} (h : Cut P Q) (ha : IsName P.P a) :
    IsName Q.P a ∧ val (part P G) a = val G a := by
  have ih (b p) (hp : ZFSet.pair b p ∈ a) (hb : IsName P.P b) :
      IsName Q.P b ∧ val (part P G) b = val G b := lift h hb
  constructor
  · refine isName_iff.mpr fun z hz ↦ ?_
    obtain ⟨b, p, rfl, hp, hb⟩ := isName_iff.mp ha _ hz
    exact ⟨b, p, rfl, h.sub hp, (ih b p hz hb).1⟩
  ext x
  rw [mem_val, mem_val]
  refine exists_congr fun b ↦ exists_congr fun p ↦ and_congr_right fun hv ↦ ?_
  obtain ⟨_, _, he, hp, hb⟩ := isName_iff.mp ha _ hv
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
  rw [mem_part, and_iff_right hp, (ih _ _ hv hb).2]
termination_by a.rank
decreasing_by exact rank_lt_of_pair_mem_left hp

/-- The name for the sequence of interpretations of the entries of a table. -/
def pack (i f : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.range fun j : i ↦ ZFSet.pair (opairName ∅ (check ∅ j.val) (apply f j.val)) ∅

/-- Enumerating the members of the sequence name. -/
theorem mem_pack : z ∈ pack i f ↔
    ∃ j ∈ i, z = ZFSet.pair (opairName ∅ (check ∅ j) (apply f j)) ∅ := by
  rw [pack, ZFSet.mem_range]
  exact ⟨fun ⟨j, h⟩ ↦ ⟨_, j.property, h.symm⟩, fun ⟨_, hj, h⟩ ↦ ⟨⟨_, hj⟩, h.symm⟩⟩

/-- The sequence name belongs to the model. -/
theorem pack_mem (hi : i ∈ V) (hf : f ∈ V) : pack i f ∈ V := by
  have h : Uniform.{u} fun _ _ ρ ↦
      ρ 2 = ZFSet.pair (opairName ∅ (check ∅ (ρ 1)) (apply (ρ 0) (ρ 1))) ∅ := by
    uform [opTerm, checkTerm, Term.value]
  have hd : Definable2 V fun j z ↦
      z = ZFSet.pair (opairName ∅ (check ∅ j) (apply f j)) ∅ := (definable h).spec hf
  have hm (j) (hj : j ∈ i) := pair_mem (opairName_mem (empty_mem V)
    (check_mem (empty_mem _) (trans hi hj)) (apply_mem hf (trans hi hj))) (empty_mem V)
  obtain ⟨Y, hy, he⟩ := replacement_of_definable hd hi
    fun j hj ↦ ⟨_, ⟨hm j hj, rfl⟩, fun _ h ↦ h.2⟩
  have hY : Y = pack i f := by
    ext z
    rw [he, mem_pack]
    exact ⟨And.right, fun ⟨j, hj, e⟩ ↦ ⟨e.symm ▸ hm j hj, _, hj, e⟩⟩
  exact hY ▸ hy

/-- The operation forming the sequence name is uniform. -/
theorem pack_formula : Uniform.{u} fun _ _ ρ ↦ ρ 0 = pack (ρ 1) (ρ 2) := by
  refine by_members₂ (f := fun _ _ ↦ pack) (fun _ _ _ hi _ hf ↦ pack_mem hi hf) ?_
  simp only [mem_pack]
  uform [opTerm, checkTerm, Term.value]

/-- The sequence is a name for the current order. -/
theorem pack_name (ho : P.one = ∅) (hi : i ∈ V) (hf : f ∈ V)
    (hn : ∀ j ∈ i, IsName P.P (apply f j)) : Name P (pack i f) := by
  have hp : ∅ ∈ P.P := ho ▸ P.one_mem_P
  refine ⟨pack_mem hi hf, isName_iff.mpr fun z hz ↦ ?_⟩
  obtain ⟨j, hj, rfl⟩ := mem_pack.mp hz
  exact ⟨_, _, rfl, hp, isName_opairName hp (isName_check hp _) (hn _ hj)⟩

/-- The interpreted table, in terms of the interpreted individual entries. -/
theorem mem_values (ho : ∅ ∈ G) : z ∈ val G (pack i f) ↔
    ∃ j ∈ i, z = ZFSet.pair j (val G (apply f j)) := by
  rw [mem_val]
  constructor
  · rintro ⟨b, p, hp, -, rfl⟩
    obtain ⟨j, hj, he⟩ := mem_pack.mp hp
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact ⟨_, hj, by rw [val_opairName ho, val_check ho]⟩
  rintro ⟨_, hj, rfl⟩
  exact ⟨_, _, mem_pack.mpr ⟨_, hj, rfl⟩, ho, by rw [val_opairName ho, val_check ho]⟩

/-- The interpreted table is single valued. -/
theorem values_fn (ho : ∅ ∈ G) : IsFunction (val G (pack i f)) := by
  constructor
  · intro z hz
    obtain ⟨_, _, he⟩ := (mem_values ho).mp hz
    exact ⟨_, _, he⟩
  intro j a b ha hb
  obtain ⟨_, -, he⟩ := (mem_values ho).mp ha
  obtain ⟨_, -, he'⟩ := (mem_values ho).mp hb
  simp only [ZFSet.pair_inj] at he he'
  rw [he.2, he'.2, ← he.1, ← he'.1]

/-- Domain of the interpreted table. -/
theorem values_dom (ho : ∅ ∈ G) : dom (val G (pack i f)) = i := by
  ext j
  rw [mem_dom]
  constructor
  · rintro ⟨_, h⟩
    obtain ⟨_, hj, he⟩ := (mem_values ho).mp h
    exact (ZFSet.pair_inj.mp he).1.symm ▸ hj
  exact fun hj ↦ ⟨_, (mem_values ho).mpr ⟨_, hj, rfl⟩⟩

/-- Evaluation commutes with taking an entry. -/
theorem values_apply (ho : ∅ ∈ G) (hj : j ∈ i) :
    apply (val G (pack i f)) j = val G (apply f j) :=
  apply_eq_of_mem (values_fn ho) ((mem_values ho).mpr ⟨_, hj, rfl⟩)

end TopologyByExample.Forcing.CaptureStages
