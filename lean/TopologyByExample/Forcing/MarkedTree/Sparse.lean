/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.MarkedTree.Reflection
public import TopologyByExample.Forcing.Combinatorics.InfiniteSets

/-!
# An auxiliary order for choosing labels

An ordinary row of a condition specifies at most one value of a partial injection.
The last row reserves finitely many additional values. The range together with
the reserve must still omit infinitely many natural numbers.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.MarkedTree

open TransitiveModel

namespace Sparse

variable {V : Set ZFSet.{u}} [TransitiveModel V] {p q κ i n : ZFSet.{u}}

/-- Functionality off the last row, disjointness of all rows, unbounded gaps and
a bounded reserve. -/
def Good (κ p : ZFSet.{u}) : Prop :=
  (∀ i ∈ κ, ∀ n ∈ ZFSet.omega, ∀ m ∈ ZFSet.omega, ZFSet.pair i n ∈ p →
    ZFSet.pair i m ∈ p → n = m) ∧
  (∀ i ∈ insert κ κ, ∀ j ∈ insert κ κ, ∀ n ∈ ZFSet.omega,
    ZFSet.pair i n ∈ p → ZFSet.pair j n ∈ p → i = j) ∧
  (∀ n ∈ ZFSet.omega, ∃ m ∈ ZFSet.omega, n ∈ m ∧ ∀ i ∈ insert κ κ, ZFSet.pair i m ∉ p) ∧
  (∃ k ∈ ZFSet.omega, ∀ m ∈ ZFSet.omega, k ∈ m → ZFSet.pair κ m ∉ p)

/-- Conditions in the auxiliary order. -/
def conds (V : Set ZFSet.{u}) [TransitiveModel V] :=
  let κ := aleph1In V
  ZFSet.sep (Good κ) (powersetIn V (ZFSet.prod (insert κ κ) ZFSet.omega))

local notation "κ₁" => aleph1In V
local notation "ι" => insert κ₁ κ₁

theorem mem_conds : p ∈ conds V ↔
    (p ∈ V ∧ p ⊆ ZFSet.prod ι ZFSet.omega) ∧ Good κ₁ p :=
  ZFSet.mem_sep.trans (and_congr_left' (mem_powersetIn
    (prod_mem (insert_mem aleph1In_mem aleph1In_mem) omega_mem)))

theorem conds_mem : conds V ∈ V := by
  have hk : κ₁ ∈ V := aleph1In_mem
  have hi := insert_mem hk hk
  have hw : ZFSet.omega ∈ V := omega_mem
  exact sep_mem_of_definable (by unfold Good; zfdef) (powersetIn_mem (prod_mem hi hw))

theorem empty_conds : ∅ ∈ conds V := by
  refine mem_conds.mpr ⟨⟨empty_mem _, ZFSet.empty_subset _⟩, ?_, ?_, ?_, ?_⟩
  · exact fun _ _ _ _ _ _ h ↦ (ZFSet.notMem_empty _ h).elim
  · exact fun _ _ _ _ _ _ h ↦ (ZFSet.notMem_empty _ h).elim
  · exact fun n hn ↦ ⟨_, ZFSet.omega_succ hn, ZFSet.mem_insert _ _, fun _ _ ↦ ZFSet.notMem_empty _⟩
  · exact ⟨_, ZFSet.omega_zero, fun _ _ _ ↦ ZFSet.notMem_empty _⟩

/-- Reverse inclusion of partial graphs with reserves. -/
def order (V : Set ZFSet.{u}) [TransitiveModel V] : ForcingPoset V where
  P := conds V
  le := ZFSet.pairSep (fun q p ↦ p ⊆ q) (conds V) (conds V)
  one := ∅
  P_mem := conds_mem
  le_mem := pairSep_mem (by zfdef) conds_mem conds_mem
  one_mem := empty_mem _
  one_mem_P := empty_conds
  le_subset := fun z hz ↦ by
    obtain ⟨a, ha, b, hb, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩
  le_refl := fun p hp ↦ pair_mem_pairSep.mpr ⟨hp, hp, fun _ h ↦ h⟩
  le_trans := fun p q r h h' ↦ by
    obtain ⟨hp, -, ha⟩ := pair_mem_pairSep.mp h
    obtain ⟨-, hr, hb⟩ := pair_mem_pairSep.mp h'
    exact pair_mem_pairSep.mpr ⟨hp, hr, fun _ hx ↦ ha (hb hx)⟩
  le_one := fun p hp ↦ pair_mem_pairSep.mpr ⟨hp, empty_conds, ZFSet.empty_subset _⟩

theorem le_iff : (order V).Le q p ↔ q ∈ conds V ∧ p ∈ conds V ∧ p ⊆ q :=
  pair_mem_pairSep

theorem add (hp : p ∈ conds V) (hi : i ∈ ι)
    (hnew : i ∈ κ₁ → ∀ m ∈ ZFSet.omega, ZFSet.pair i m ∉ p) (hn : n ∈ ZFSet.omega)
    (hf : ∀ j ∈ ι, ZFSet.pair j n ∉ p) :
    (order V).Le (insert (ZFSet.pair i n) p) p := by
  obtain ⟨⟨hv, hs⟩, hrow, hinj, hg, k, hk, hr⟩ := mem_conds.mp hp
  have hiV : i ∈ V := trans (insert_mem aleph1In_mem aleph1In_mem) hi
  refine le_iff.mpr ⟨mem_conds.mpr ⟨⟨insert_mem (pair_mem hiV (trans omega_mem hn)) hv, ?_⟩,
    ?_, ?_, ?_, ?_⟩, hp, fun _ hx ↦ ZFSet.mem_insert_iff.mpr (.inr hx)⟩
  · intro x hx
    rcases ZFSet.mem_insert_iff.mp hx with rfl | hx
    · exact ZFSet.pair_mem_prod.mpr ⟨hi, hn⟩
    · exact hs hx
  · intro j hj a ha b hb h h'
    simp only [ZFSet.mem_insert_iff, ZFSet.pair_inj] at h h'
    rcases h with ⟨rfl, rfl⟩ | h <;> rcases h' with ⟨e, rfl⟩ | h'
    · rfl
    · exact (hnew hj b hb h').elim
    · subst i
      exact (hnew hj a ha h).elim
    · exact hrow j hj a ha b hb h h'
  · intro j hj l hl a ha h h'
    simp only [ZFSet.mem_insert_iff, ZFSet.pair_inj] at h h'
    rcases h with ⟨rfl, rfl⟩ | h <;> rcases h' with ⟨rfl, e⟩ | h'
    · rfl
    · exact (hf l hl h').elim
    · subst n
      exact (hf j hj h).elim
    · exact hinj j hj l hl a ha h h'
  · intro m hm
    obtain ⟨b, hb, hu⟩ := omega_max hm hn
    obtain ⟨a, ha, hba, hp'⟩ := hg b hb
    obtain ⟨hma, hna⟩ := hu a ha hba
    refine ⟨a, ha, hma, fun j hj h ↦ ?_⟩
    rcases ZFSet.mem_insert_iff.mp h with e | h
    · exact ZFSet.mem_irrefl _ ((ZFSet.pair_inj.mp e).2 ▸ hna)
    · exact hp' j hj h
  · obtain ⟨b, hb, hu⟩ := omega_max hk hn
    refine ⟨b, hb, fun a ha hba h ↦ ?_⟩
    obtain ⟨hka, hna⟩ := hu a ha hba
    rcases ZFSet.mem_insert_iff.mp h with e | h
    · exact ZFSet.mem_irrefl _ ((ZFSet.pair_inj.mp e).2 ▸ hna)
    · exact hr a ha hka h

end Sparse

end TopologyByExample.Forcing.MarkedTree
