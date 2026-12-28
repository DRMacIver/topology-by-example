/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FanGuides.Record
import TopologyByExample.Forcing.Definability.ChoiceTables
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.Model.FunctionValues

/-!
# Choosing paths from the diamond table

The requirements at a height use only ordinal codes, the words and the possible
readings. Choose one path and its sets of alternatives whenever these requirements
can be met. At other heights the value chosen is immaterial.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.FanIteration

open TransitiveModel PartitionForcing PPointLimit PartitionPromise

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {A B D γ W w u d p b v : ZFSet.{u}}

/-- The local requirements on a path and its finite sets of alternatives. -/
@[expose] def MeetsTable (A B D γ W w u d p δ b v : ZFSet.{u}) : Prop :=
  ZFSet.IsFunc ZFSet.omega (finSeqs A) b ∧ ZFSet.IsFunc ZFSet.omega B v ∧
    (∀ n ∈ ZFSet.omega, dom (apply b n) = n ∧ apply w (apply b n) ∈ δ ∧
      ZFSet.pair (insert (apply γ (apply b n)) (apply γ (apply b n)))
        (ZFSet.pair (apply b n) (apply v n)) ∈ W) ∧
    (∀ m ∈ ZFSet.omega, ∀ n ∈ ZFSet.omega, m ⊆ n → apply b m ⊆ apply b n) ∧
    (∀ α ∈ δ, ∃ n ∈ ZFSet.omega, DiamondTable.entry d p δ ∅ α (apply w (apply b n))) ∧
    ∀ α ∈ δ, ∃ m ∈ ZFSet.omega, ∀ n ∈ ZFSet.omega, m ⊆ n → ∀ x ∈ D,
      DiamondTable.entry d p δ (insert (apply u x) (apply u x)) α (apply w (apply b n)) →
        x ∈ apply v n

/-- One internal choice for each possible height. -/
theorem choose_paths (hA : A ∈ V) (hB : B ∈ V) (hD : D ∈ V) (hγ : γ ∈ V)
    (hW : W ∈ V) (hw : w ∈ V) (hu : u ∈ V) (hd : DiamondTable V d p) :
    ∃ T ∈ V, ∀ δ ∈ aleph1In V,
      (∃ b ∈ V, ∃ v ∈ V, MeetsTable A B D γ W w u d p δ b v) →
        ∃ b ∈ V, ∃ v ∈ V, apply T δ = ZFSet.pair b v ∧ MeetsTable A B D γ W w u d p δ b v := by
  have hf := finSeqs_mem_of_mem hA
  have hds := hd.sequence
  have hdp := hd.pairing
  let R := MeetsTable A B D γ W w u d p
  have hr : Definable3 V R := by
    unfold R MeetsTable DiamondTable.entry DiamondTable.code
    zfdef
  let P (δ y : ZFSet.{u}) := (∃ b ∈ V, ∃ v ∈ V, R δ b v) →
    ∃ b ∈ V, ∃ v ∈ V, y = ZFSet.pair b v ∧ R δ b v
  have hp : Definable2 V P := by unfold P; zfdef [hr]
  obtain ⟨T, hT, _, _, _, h⟩ := exists_selector_in_model aleph1In_mem hp fun δ _ ↦ by
    by_cases he : ∃ b ∈ V, ∃ v ∈ V, R δ b v
    · obtain ⟨b, hb, v, hv, h⟩ := he
      exact ⟨_, pair_mem hb hv, fun _ ↦ ⟨b, hb, v, hv, rfl, h⟩⟩
    exact ⟨∅, empty_mem _, fun h ↦ (he h).elim⟩
  exact ⟨T, hT, h⟩

/-- The pair representation used by guides gives a function in the model. -/
theorem graph_of_pairs {s : ℕ → ZFSet.{u}} (hB : B ∈ V) (hs : ∀ n, s n ∈ B)
    (hp : ∃ β ∈ V, ∀ n x, ZFSet.pair n x ∈ β ↔ ∃ m : ℕ, n = zfNat m ∧ x = s m) :
    ∃ b ∈ V, ZFSet.IsFunc ZFSet.omega B b ∧ ∀ n, apply b (zfNat n) = s n := by
  obtain ⟨β, hβ, he⟩ := hp
  obtain ⟨b, hb, hf, h⟩ := exists_selector_of_definable omega_mem hB
    (P := fun n x ↦ ZFSet.pair n x ∈ β) (by zfdef) fun n hn ↦ by
      obtain ⟨m, rfl⟩ := mem_omega_iff.mp hn
      exact ⟨_, hs m, (he _ _).mpr ⟨_, rfl, rfl⟩⟩
  refine ⟨b, hb, hf, fun n ↦ ?_⟩
  obtain ⟨k, hk, hx⟩ := (he _ _).mp (h _ (zfNat_mem_omega n))
  exact zfNat_injective hk ▸ hx

omit [TransitiveModel V] in
/-- Reading a function as a sequence gives the pair representation used by guides. -/
theorem pairs_of_graph (hb : b ∈ V) (hf : ZFSet.IsFunc ZFSet.omega B b) :
    ∃ β ∈ V, ∀ n x, ZFSet.pair n x ∈ β ↔ ∃ m : ℕ, n = zfNat m ∧ x = apply b (zfNat m) := by
  refine ⟨b, hb, fun n x ↦ ⟨fun hn ↦ ?_, ?_⟩⟩
  · obtain ⟨m, rfl⟩ := mem_omega_iff.mp (ZFSet.pair_mem_prod.mp (hf.1 hn)).1
    exact ⟨m, rfl, (pair_mem_iff_eq_apply hf (zfNat_mem_omega _)).mp hn⟩
  rintro ⟨m, rfl, rfl⟩
  exact pair_apply_mem_of_isFunc hf (zfNat_mem_omega _)

end TopologyByExample.Forcing.FanIteration
