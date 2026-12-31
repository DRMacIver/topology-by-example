/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ThinSets.Promises

/-!
# The order for a P-ideal

A condition consists of a member of the ideal and a countable set of promises.
Stronger conditions enlarge both components and still keep all their promises.
The ideal and the collection of finite subsets of the underlying space are stored
in every condition so that elementary submodels containing one also contain them.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.ThinSets

open TransitiveModel TreePoset
open FarRelationRows (fst snd fst_pair snd_pair definable_fst definable_snd fst_mem snd_mem)

variable {V : Set ZFSet.{u}} [TransitiveModel V] {X I H T a p q r Y : ZFSet.{u}}

local notation "𝒯" => finSubsetsIn V X

/-- The pair of components and the fixed parameters. -/
def cond (I T a Y : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.pair a (ZFSet.pair Y (ZFSet.pair I T))

/-- The promises of a condition. Its points are just `fst p`. -/
def promises (p : ZFSet.{u}) := fst (snd p)

/-- The possible promises, pairing an initial set of points with a family. -/
def base (V : Set ZFSet.{u}) [TransitiveModel V] (I : ZFSet.{u}) :=
  ZFSet.prod I (powersetIn V I)

/-- Conditions for adding a set whose countable subsets belong to the ideal. -/
def conds (V : Set ZFSet.{u}) [TransitiveModel V] (X I : ZFSet.{u}) :=
  ZFSet.sep (fun p ↦ ∀ z ∈ promises p, Keeps I (finSubsetsIn V X) z (fst p) ∅)
    (ZFSet.prod I (ZFSet.prod (ctbl V (base V I)) {ZFSet.pair I (finSubsetsIn V X)}))

/-- Both the set of points and the set of promises increase. -/
def CondLe (q p : ZFSet.{u}) : Prop := fst p ⊆ fst q ∧ promises p ⊆ promises q

@[simp] theorem fst_cond : fst (cond I T a Y) = a := fst_pair
@[simp] theorem promises_cond : promises (cond I T a Y) = Y := by simp [promises, cond]

theorem cond_mem : cond I 𝒯 a Y ∈ conds V X I ↔ a ∈ I ∧ Y ∈ ctbl V (base V I) ∧
    ∀ z ∈ Y, Keeps I 𝒯 z a ∅ := by
  rw [conds, ZFSet.mem_sep, promises_cond, fst_cond, cond,
    ZFSet.pair_mem_prod, ZFSet.pair_mem_prod, ZFSet.mem_singleton]
  tauto

theorem eq_cond (hp : p ∈ conds V X I) : p = cond I 𝒯 (fst p) (promises p) := by
  obtain ⟨a, -, y, hy, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.mem_sep.mp hp).1
  obtain ⟨Y, -, z, hz, rfl⟩ := ZFSet.mem_prod.mp hy
  obtain rfl := ZFSet.mem_singleton.mp hz
  simp [promises, cond]

theorem mem_conds (hp : p ∈ conds V X I) : fst p ∈ I ∧ promises p ∈ ctbl V (base V I) ∧
    ∀ z ∈ promises p, Keeps I 𝒯 z (fst p) ∅ :=
  cond_mem.mp ((eq_cond hp) ▸ hp : cond I 𝒯 (fst p) (promises p) ∈ conds V X I)

theorem CondLe.refl : CondLe p p := ⟨fun _ h ↦ h, fun _ h ↦ h⟩

theorem CondLe.trans (h : CondLe r q) (h' : CondLe q p) : CondLe r p :=
  ⟨fun _ hx ↦ h.1 (h'.1 hx), fun _ hx ↦ h.2 (h'.2 hx)⟩

theorem definable_condLe : Definable2 V CondLe := by
  unfold CondLe promises
  zfdef [definable_fst, definable_snd] <;> first | exact fun _ ↦ fst_mem | exact fun _ ↦ snd_mem

namespace IsPIdeal

variable (S : IsPIdeal V X I)

include S

theorem base_mem : base V I ∈ V := prod_mem S.mem (powersetIn_mem S.mem)

theorem conds_mem : conds V X I ∈ V := by
  have hI := S.mem
  have ht := finSubsetsIn_mem S.space
  have he := empty_mem V
  refine sep_mem_of_definable ?_ (prod_mem hI (prod_mem (ctbl_mem S.base_mem)
    (singleton_mem (pair_mem hI ht))))
  unfold Keeps Almost promises
  zfdef [definable_fst, definable_snd] <;> first | exact fun _ ↦ fst_mem | exact fun _ ↦ snd_mem

theorem one_mem : cond I 𝒯 ∅ ∅ ∈ conds V X I :=
  cond_mem.mpr ⟨S.empty, (mem_ctbl S.base_mem).mpr ⟨empty_mem _, ZFSet.empty_subset _,
    isCountableIn_empty⟩, fun _ h ↦ (ZFSet.notMem_empty _ h).elim⟩

/-- The P-ideal forcing with cofinal promises. -/
def poset : ForcingPoset V where
  P := conds V X I
  le := ZFSet.pairSep CondLe (conds V X I) (conds V X I)
  one := cond I 𝒯 ∅ ∅
  P_mem := S.conds_mem
  le_mem := pairSep_mem definable_condLe S.conds_mem S.conds_mem
  one_mem := trans S.conds_mem S.one_mem
  one_mem_P := S.one_mem
  le_subset := fun z hz ↦ by
    obtain ⟨a, ha, b, hb, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩
  le_refl := fun p hp ↦ pair_mem_pairSep.mpr ⟨hp, hp, .refl⟩
  le_trans := fun p q r h h' ↦ by
    obtain ⟨hp, -, ha⟩ := pair_mem_pairSep.mp h
    obtain ⟨-, hr, hb⟩ := pair_mem_pairSep.mp h'
    exact pair_mem_pairSep.mpr ⟨hp, hr, ha.trans hb⟩
  le_one := fun p hp ↦ pair_mem_pairSep.mpr ⟨hp, S.one_mem,
    by rw [fst_cond]; exact ZFSet.empty_subset _,
    by rw [promises_cond]; exact ZFSet.empty_subset _⟩

theorem le_iff : S.poset.Le q p ↔ q ∈ conds V X I ∧ p ∈ conds V X I ∧ CondLe q p :=
  pair_mem_pairSep

/-- A promise for any cofinal family can be inserted below a condition. -/
theorem add_promise (hp : p ∈ conds V X I) (hH : H ∈ V) (hs : H ⊆ I) (hc : Cofinal I 𝒯 H) :
    ∃ q, S.poset.Le q p ∧ ZFSet.pair (fst p) H ∈ promises q := by
  obtain ⟨ha, hY, h⟩ := mem_conds hp
  obtain ⟨hv, hsub, hcnt⟩ := (mem_ctbl S.base_mem).mp hY
  let z := ZFSet.pair (fst p) H
  have hz : z ∈ base V I := ZFSet.pair_mem_prod.mpr ⟨ha, (mem_powersetIn S.mem).mpr ⟨hH, hs⟩⟩
  have hzV := trans S.base_mem hz
  have hi : insert z (promises p) ∈ ctbl V (base V I) :=
    (mem_ctbl S.base_mem).mpr ⟨insert_mem hzV hv, fun _ hx ↦
      (ZFSet.mem_insert_iff.mp hx).elim (· ▸ hz) (fun h ↦ hsub h),
      isCountableIn_insert hzV hv hcnt⟩
  refine ⟨cond I 𝒯 (fst p) (insert z (promises p)), S.le_iff.mpr ⟨cond_mem.mpr
    ⟨ha, hi, ?_⟩, hp, by rw [fst_cond],
    by rw [promises_cond]; exact fun _ ↦ ZFSet.mem_insert_of_mem _⟩,
    by rw [promises_cond]; exact ZFSet.mem_insert _ _⟩
  intro w hw
  rcases ZFSet.mem_insert_iff.mp hw with rfl | hw
  · unfold z
    rw [Keeps, snd_pair, fst_pair]
    intro d hd
    obtain ⟨e, he, hde⟩ := hc d hd
    exact ⟨e, he, hde, fun _ h h' ↦ (h' h).elim, ZFSet.empty_subset _⟩
  · exact h w hw

end IsPIdeal

end TopologyByExample.Forcing.ThinSets
