/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Miller.Stem
public import TopologyByExample.Forcing.Miller.Definable

/-!
# Miller forcing inside a transitive model

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- The set of Miller trees of the model. -/
def millerP (M : Set ZFSet.{u}) [TransitiveModel M] : ZFSet.{u} :=
  ZFSet.sep MillerShape (powersetIn M (finSeqs ZFSet.omega))

theorem millerP_mem : millerP M ∈ M :=
  sep_mem_of_definable definable_millerShape (powersetIn_mem (finSeqs_mem_of_mem omega_mem))

theorem mem_millerP {T : ZFSet.{u}} : T ∈ millerP M ↔ IsMillerTree M T := by
  rw [millerP, ZFSet.mem_sep, mem_powersetIn (finSeqs_mem_of_mem omega_mem)]
  exact and_assoc

/-- The Miller order is inclusion of trees. -/
def millerLe (M : Set ZFSet.{u}) [TransitiveModel M] : ZFSet.{u} :=
  ZFSet.sep (fun p ↦ ∃ S T, p = ZFSet.pair S T ∧ S ⊆ T) (ZFSet.prod (millerP M) (millerP M))

theorem millerLe_mem : millerLe M ∈ M :=
  sep_mem_of_definable
    ((PureDelta0.bex_pair 0 (PureDelta0.subset 1 0)).toDefinable1 [] (by simp))
    (prod_mem millerP_mem millerP_mem)

theorem mem_millerLe {S T : ZFSet.{u}} :
    ZFSet.pair S T ∈ millerLe M ↔ IsMillerTree M S ∧ IsMillerTree M T ∧ S ⊆ T := by
  rw [millerLe, ZFSet.mem_sep, ZFSet.pair_mem_prod, mem_millerP, mem_millerP]
  constructor
  · rintro ⟨⟨hS, hT⟩, U, V, hp, h⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
    exact ⟨hS, hT, h⟩
  · rintro ⟨hS, hT, h⟩
    exact ⟨⟨hS, hT⟩, _, _, rfl, h⟩

theorem millerSplit_full {t : ZFSet.{u}} (ht : t ∈ finSeqs ZFSet.omega) :
    MillerSplit (finSeqs ZFSet.omega) t :=
  fun n hn ↦ ⟨insert n n, ZFSet.omega_succ hn, ZFSet.mem_insert _ _,
    snoc_mem_finSeqs ht (ZFSet.omega_succ hn)⟩

theorem finSeqs_omega_isMillerTree : IsMillerTree M (finSeqs ZFSet.omega) :=
  ⟨finSeqs_mem_of_mem omega_mem, fun _ h ↦ h, empty_mem_finSeqs_omega, fun _ _ _ h _ ↦ h,
    fun t ht ↦ ⟨t, ht, fun _ h ↦ h, millerSplit_full ht⟩,
    fun _ ht _ _ _ _ _ _ _ ↦ millerSplit_full ht⟩

/-- Miller forcing, with the full tree as weakest condition. -/
def millerPoset (M : Set ZFSet.{u}) [TransitiveModel M] : ForcingPoset M where
  P := millerP M
  le := millerLe M
  one := finSeqs ZFSet.omega
  P_mem := millerP_mem
  le_mem := millerLe_mem
  one_mem := finSeqs_mem_of_mem omega_mem
  one_mem_P := mem_millerP.mpr finSeqs_omega_isMillerTree
  le_subset := ZFSet.sep_subset
  le_refl := fun _ h ↦ mem_millerLe.mpr ⟨mem_millerP.mp h, mem_millerP.mp h, fun _ hx ↦ hx⟩
  le_trans := fun _ _ _ h k ↦ by
    obtain ⟨hp, -, hpq⟩ := mem_millerLe.mp h
    obtain ⟨-, hr, hqr⟩ := mem_millerLe.mp k
    exact mem_millerLe.mpr ⟨hp, hr, fun _ hx ↦ hqr (hpq hx)⟩
  le_one := fun _ h ↦ mem_millerLe.mpr
    ⟨mem_millerP.mp h, finSeqs_omega_isMillerTree, (mem_millerP.mp h).2.1⟩

theorem millerPoset_le_iff {S T : ZFSet.{u}} :
    (millerPoset M).Le S T ↔ IsMillerTree M S ∧ IsMillerTree M T ∧ S ⊆ T :=
  mem_millerLe

theorem millerSubtree_le {t T : ZFSet.{u}} (hT : IsMillerTree M T) (ht : t ∈ T) :
    (millerPoset M).Le (millerSubtree T t) T :=
  mem_millerLe.mpr ⟨hT.subtree ht, hT, ZFSet.sep_subset⟩

end TopologyByExample.Forcing
