/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Miller.GroupingRecord
public import TopologyByExample.Forcing.Miller.Real

/-!
# The unbounded set of records of a Miller real

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.MillerGrouping

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M]
    {G : Set ZFSet.{u}} {x n i : ZFSet.{u}}

/-- The values that occur as strict records. -/
def records (x : ZFSet.{u}) :=
  ZFSet.sep (fun v ↦ ∃ i ∈ ZFSet.omega, Record x i v) ZFSet.omega

theorem records_mem (hx : x ∈ M) : records x ∈ M := by
  have hd : Definable1 M (fun v ↦ ∃ i ∈ ZFSet.omega, Record x i v) :=
    DefinablePred.bex_const trans omega_mem ((record_def 0 1 2).spec hx)
  exact sep_mem_of_definable hd omega_mem

private theorem exists_record (hx : ZFSet.IsFunc ZFSet.omega ZFSet.omega x)
    (hi : i ∈ ZFSet.omega) (hn : n ∈ apply x i) :
    ∃ v ∈ records x, n ∈ v := by
  induction i using ZFSet.inductionOn with
  | h i ih =>
    have hv := apply_mem_codomain hx hi
    by_cases he : ∃ j ∈ i, n ∈ apply x j
    · obtain ⟨j, hj, hnj⟩ := he
      exact ih j hj (isOrdinal_omega.isTransitive _ hi hj) hnj
    refine ⟨_, ZFSet.mem_sep.mpr ⟨hv, i, hi, pair_apply_mem (isFunction_of_isFunc hx)
      ((dom_eq_of_isFunc hx).symm ▸ hi), fun j hj w hw hpair ↦ ?_⟩, hn⟩
    have hne : n ∉ w :=
      fun h ↦ he ⟨j, hj, (apply_eq_of_mem (isFunction_of_isFunc hx) hpair).symm ▸ h⟩
    rcases (isOrdinal_omega.mem hw).mem_trichotomous (isOrdinal_omega.mem hv) with h | h | h
    · exact h
    · exact (hne (h.symm ▸ hn)).elim
    · exact (hne ((isOrdinal_omega.mem hw).isTransitive _ h hn)).elim

/-- The record set of the generic Miller real is infinite. -/
theorem records_infinite (hG : IsGeneric (millerPoset M) G) :
    IsInfiniteSubOmega (records (val G (millerRealName M))) := by
  refine ⟨ZFSet.sep_subset, fun n hn ↦ ?_⟩
  have hff := (isBijection_idFunc ZFSet.omega.{u}).1.1
  have hf : idFunc ZFSet.omega ∈ omegaFunsIn M :=
    mem_omegaFunsIn.mpr ⟨idFunc_mem omega_mem, hff⟩
  obtain ⟨i, hi, hni, hv⟩ := millerReal_frequently_gt hG hf (ZFSet.omega_succ hn)
  rw [apply_eq_of_mem (isFunction_of_isFunc hff) (pair_mem_idFunc.mpr ⟨hi, rfl⟩)] at hv
  exact exists_record (isFunc_millerReal hG) hi
    (isOrdinal_omega.mem (apply_mem_codomain (isFunc_millerReal hG) hi) |>.isTransitive _
      hv (hni (ZFSet.mem_insert _ _)))


/-- Good nodes in a member of the generic filter control all records
of the resulting real above the prescribed bound. -/
theorem records_almost (hG : IsGeneric (millerPoset M) G)
    {T a k : ZFSet.{u}} (ht : T ∈ G) (hk : k ∈ ZFSet.omega)
    (h : ∀ t ∈ T, Good a k t) :
    AlmostSubset (records (val G (millerRealName M))) a := by
  refine ⟨k, hk, fun v hv hvk ↦ ?_⟩
  obtain ⟨hv, i, hi, hp, hr⟩ := ZFSet.mem_sep.mp hv
  obtain ⟨S, hs, s, hstem, hps⟩ := (mem_val_millerRealName hG).mp hp
  obtain ⟨R, hrG, hrt, hrs⟩ := hG.directed ht hs
  obtain ⟨hR, _, hrt⟩ := millerPoset_le_iff.mp hrt
  obtain ⟨_, hS, hrs⟩ := millerPoset_le_iff.mp hrs
  obtain ⟨t, ht⟩ := hR.exists_stem
  have hpt := ht.subset_of_tree_subset hS.2.1 hrs hstem hps
  exact h t (hrt ht.1) i hi v hv hvk
    ⟨hpt, fun j hj w hw he ↦ hr j hj w hw (ht.subset_real hG hrG he)⟩

end TopologyByExample.Forcing.MillerGrouping
