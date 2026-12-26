/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module


public import TopologyByExample.OpenProblems.Resolved.CccIncidence.RecordCode

/-!
# An ordinal enumeration of all space records

Within each model choose a single surjective enumeration of all
records before choosing a safe family. This keeps the order fixed
once its step in the iteration has been specified.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.ENS

open TransitiveModel ProperIteration

variable {V : Set ZFSet.{u}} [TransitiveModel V]
namespace Catalogue

open BasicSpace SpaceData TreePoset StageChoice

variable {I J g i j x y u z t n β α γ D F H U W A B r s c : ZFSet.{u}}

/-- The bounding set for record codes. -/
def pool (V : Set ZFSet.{u}) [TransitiveModel V] :=
  ZFSet.prod (bases V) (ZFSet.prod (filters V) (choices V))

/-- The bounding set is internal. -/
theorem pool_mem : pool V ∈ V := prod_mem bases_mem (prod_mem filters_mem choices_mem)

/-- A labelling by good records, with every record attained. -/
def Full (V : Set ZFSet.{u}) [TransitiveModel V] (I g : ZFSet.{u}) : Prop :=
  ZFSet.IsOrdinal I ∧ ZFSet.IsFunc I (pool V) g ∧
  (∀ i ∈ I, ∀ r ∈ pool V, ZFSet.pair i r ∈ g → Record V r) ∧
  ∀ r ∈ pool V, Record V r → ∃ i ∈ I, ZFSet.pair i r ∈ g

/-- A uniform definition of the enumeration. -/
theorem uniform_full (i j : ℕ) : Uniform.{u} fun V _ ρ ↦ Full V (ρ i) (ρ j) := by
  unfold Full pool bases filters choices sequences sections
  udef [uniform_record 0]

/-- Existence of the full enumeration without assuming CH. -/
theorem full (V : Set ZFSet.{u}) [TransitiveModel V] : ∃ I ∈ V, ∃ g ∈ V, Full V I g := by
  have hv : ZFSet.sep (Record V) (pool V) ∈ V :=
    sep_mem_of_definable (definable_of_uniform (uniform_record 0)) pool_mem
  obtain ⟨I, hi, ho, g, hg, hf, hs⟩ := TransitiveModel.choice hv
  refine ⟨I, hi, g, hg, ho, ⟨fun t ht ↦ ?_, hf.2⟩,
    fun _ _ _ _ hm ↦ (ZFSet.mem_sep.mp (ZFSet.pair_mem_prod.mp (hf.1 hm)).2).2,
    fun _ hr hr' ↦ hs _ (ZFSet.mem_sep.mpr ⟨hr, hr'⟩)⟩
  obtain ⟨i, hi', r, hr, rfl⟩ := ZFSet.mem_prod.mp (hf.1 ht)
  exact ZFSet.pair_mem_prod.mpr ⟨hi', (ZFSet.mem_sep.mp hr).1⟩

/-- A fixed record at label i. -/
structure Entry (V : Set ZFSet.{u}) [TransitiveModel V] (g i D F H : ZFSet.{u}) : Prop where
  /-- Bound for the basic sets. -/
  base : D ∈ bases V
  /-- Bound for the closed rows. -/
  core : F ∈ filters V
  /-- Bound for the sequences. -/
  inner : H ∈ choices V
  /-- The fields correspond to the label. -/
  graph : ZFSet.pair i (ZFSet.pair D (ZFSet.pair F H)) ∈ g
  /-- All local laws hold. -/
  good : Good V D F H

/-- Every label has an entry. -/
theorem Full.entry (h : Full V I g) (hi : i ∈ I) : ∃ D F H, Entry V g i D F H := by
  obtain ⟨D, hd, F, hf, H, hh, he, ht⟩ :=
    h.2.2.1 i hi _ (apply_mem_codomain h.2.1 hi) (edge h.2.1 hi)
  exact ⟨D, F, H, hd, hf, hh, he ▸ edge h.2.1 hi, ht⟩

/-- Under CH every basic space occurs. -/
theorem Full.covers (h : Full V I g) (hc : CHIn V) (hd : D ∈ V) (hb : BasicSpace V D) :
    ∃ i ∈ I, ∃ F H, Entry V g i D F H := by
  obtain ⟨hd, F, hf, H, hh, ht⟩ := hb.record hd hc
  obtain ⟨i, hi, he⟩ := h.2.2.2 _ (ZFSet.pair_mem_prod.mpr
    ⟨hd, ZFSet.pair_mem_prod.mpr ⟨hf, hh⟩⟩) ⟨D, hd, F, hf, H, hh, rfl, ht⟩
  exact ⟨i, hi, F, H, hd, hf, hh, he, ht⟩

/-- Evaluate a predicate on the fields stored at i. -/
def Read (V : Set ZFSet.{u}) [TransitiveModel V] (g i : ZFSet.{u})
    (P : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop) : Prop :=
  ∃ D ∈ bases V, ∃ F ∈ filters V, ∃ H ∈ choices V,
    ZFSet.pair i (ZFSet.pair D (ZFSet.pair F H)) ∈ g ∧ P D F H

/-- The graph determines all three fields. -/
theorem Entry.read (e : Entry V g i D F H) (h : Full V I g)
    {P : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop} :
    Read V g i P ↔ P D F H := by
  refine ⟨?_, fun ht ↦ ⟨D, e.base, F, e.core, H, e.inner, e.graph, ht⟩⟩
  rintro ⟨D', _, F', _, H', _, h', ht⟩
  obtain ⟨rfl, he⟩ := ZFSet.pair_inj.mp ((isFunction_of_isFunc h.2.1).2 _ _ _ e.graph h')
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
  exact ht

end Catalogue

end TopologyByExample.Forcing.ENS
