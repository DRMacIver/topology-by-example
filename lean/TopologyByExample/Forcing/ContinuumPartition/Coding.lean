/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ContinuumPartition.Statement
public import TopologyByExample.Forcing.Principles.Coding

/-!
# Coding a well-order and its partition property

A bijection between a well-ordered type and a von Neumann ordinal which
identifies order with membership also identifies their initial segments,
countable sets and binary relations.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.ContinuumPartitionIn

open TransitiveModel Set
open Cardinal hiding univ

variable {I : Type} [LinearOrder I] {κ : ZFSet.{0}}

/-- The ordinal code of a well-ordered type. -/
def code (I : Type) [LinearOrder I] [WellFoundedLT I] :
    UniverseCode I (Ordinal.type (α := I) (· < ·)).toZFSet where
  enc i := (Ordinal.typein (α := I) (· < ·) i).toZFSet
  inj := Ordinal.toZFSet_injective.comp (Ordinal.typein (α := I) (· < ·)).injective
  mem_iff x := by
    rw [Ordinal.mem_toZFSet_iff]
    refine ⟨?_, fun ⟨i, hi⟩ ↦ ⟨_, Ordinal.typein_lt_type _ i, hi⟩⟩
    rintro ⟨a, ha, rfl⟩
    exact ⟨Ordinal.enum (α := I) (· < ·) ⟨a, ha⟩, congrArg Ordinal.toZFSet
      (Ordinal.typein_enum (α := I) (· < ·) ha)⟩

theorem mem_code [WellFoundedLT I] (i j : I) :
    (code I).enc i ∈ (code I).enc j ↔ i < j :=
  Ordinal.toZFSet_mem_toZFSet_iff.trans (Ordinal.typein_lt_typein _)

theorem predecessors (c : UniverseCode I κ) (ho : ZFSet.IsOrdinal κ)
    (hm : ∀ i j, c.enc i ∈ c.enc j ↔ i < j) (i : I) : c.subsetCode (Iio i) = c.enc i := by
  ext x
  constructor
  · intro hx
    obtain ⟨j, hj, rfl⟩ := c.mem_subsetCode.mp hx
    exact (hm j i).mpr hj
  intro hx
  obtain ⟨j, rfl⟩ := (c.mem_iff x).mp (ho.isTransitive _ (c.mem i) hx)
  exact c.enc_mem.mpr ((hm j i).mp hx)

omit [LinearOrder I] in
theorem all_countable (c : UniverseCode I κ) {S : Set I} {P : ZFSet.{0} → Prop} :
    (∀ D ∈ (univ : Set ZFSet.{0}), D ⊆ c.subsetCode S → IsCountableIn univ D → P D) ↔
      ∀ D ⊆ S, D.Countable → P (c.subsetCode D) := by
  refine ⟨fun h D hd hc ↦ h _ (mem_univ _) (c.subsetCode_subset_iff.mpr hd)
    (c.countable_iff.mpr hc), fun h D _ hd hc ↦ ?_⟩
  have hs : D ⊆ κ := fun _ hx ↦ c.subsetCode_subset S (hd hx)
  obtain ⟨D, rfl⟩ := (c.pow.mem_iff D).mp (mem_powersetIn_univ.mpr hs)
  exact h D (c.subsetCode_subset_iff.mp hd) (c.countable_iff.mp hc)

/-- The partition property written for a linear order. -/
def On (I : Type) [LinearOrder I] : Prop :=
  ∀ U : I → Set I,
    (∃ S : Set I, ¬ S.Countable ∧ ∀ i ∈ S, ∀ j ∈ S, i < j → j ∉ U i) ∨
    ∃ S : Set I, (∀ i, ∃ j ∈ S, i < j) ∧ ∀ D ⊆ S, D.Countable →
      ∃ j : I, ∀ i ∈ D, i < j ∧ j ∈ U i

theorem on_iff (c : UniverseCode I κ) (hm : ∀ i j, c.enc i ∈ c.enc j ↔ i < j) :
    PartitionAtIn (univ : Set ZFSet.{0}) κ ↔ On I := by
  unfold PartitionAtIn On
  refine c.all_rel_iff c fun T ↦ or_congr ?_ ?_
  · refine c.ex_sub_iff.trans (exists_congr fun S ↦ and_congr (not_congr c.countable_iff) ?_)
    exact c.all_subset_iff.trans (forall₂_congr fun i _ ↦
      c.all_subset_iff.trans (forall₂_congr fun j _ ↦ imp_congr (hm i j) Iff.rfl))
  simp only [StrictlyCofinalIn, and_assoc]
  refine c.ex_sub_iff.trans (exists_congr fun S ↦ and_congr ?_ ?_)
  · exact c.all_iff.trans (forall_congr' fun i ↦ c.ex_subset_iff.trans
      (exists_congr fun j ↦ and_congr_right fun _ ↦ hm i j))
  exact (all_countable c).trans (forall₂_congr fun D _ ↦ imp_congr_right fun _ ↦
    c.ex_iff.trans (exists_congr fun j ↦ c.all_subset_iff.trans
      (forall₂_congr fun i _ ↦ and_congr (hm i j) Iff.rfl)))

end TopologyByExample.Forcing.ContinuumPartitionIn
