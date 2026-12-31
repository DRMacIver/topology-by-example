/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.DiagonalQ.Labels
public import TopologyByExample.Forcing.HechlerIteration.Centring
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Ignoring inactive promises

The ordering compares two labels after discarding the negative promises outside a set
`Y` which may vary from row to row. Classes of labels with identical positive part
are directed, even before discarding the inactive promises.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.DiagonalQ

open TransitiveModel FSFrame Hechler

/-- Compare projected conditions by reverse inclusion. -/
structure Order (W e Y R : ZFSet.{u}) : Prop where
  sub : R ⊆ ZFSet.prod W W
  le : ∀ i ∈ W, ∀ j ∈ W, ZFSet.pair i j ∈ R ↔ pos e j ⊆ pos e i ∧ neg e j ∩ Y ⊆ neg e i

/-- Keep only those negative promises lying in the active set. -/
@[expose] def project (e Y i : ZFSet.{u}) := ZFSet.pair (pos e i) (neg e i ∩ Y)

variable {V : Set ZFSet.{u}} [TransitiveModel V] {X e Y R i j a : ZFSet.{u}}

local notation "W" => aleph1In V

theorem Order.pre (h : Order W e Y R) (he : Labels V X e) : IsPre W R := by
  have h0 : ∅ ∈ W := omega_subset_aleph1In ZFSet.omega_zero
  refine ⟨h.sub, h0, fun i hi ↦ (h.le _ hi _ hi).mpr ⟨fun _ hz ↦ hz,
    fun _ hz ↦ (ZFSet.mem_inter.mp hz).1⟩, fun i hi ↦ (h.le _ hi _ h0).mpr ?_, ?_⟩
  · rw [pos, neg, he.top, pairFst_pair, pairSnd_pair]
    simp
  intro i j k hij hjk
  obtain ⟨hi, hj⟩ := ZFSet.pair_mem_prod.mp (h.sub hij)
  have hk := (ZFSet.pair_mem_prod.mp (h.sub hjk)).2
  obtain ⟨h₁, h₂⟩ := (h.le _ hi _ hj).mp hij
  obtain ⟨h₃, h₄⟩ := (h.le _ hj _ hk).mp hjk
  exact (h.le _ hi _ hk).mpr ⟨fun _ hz ↦ h₁ (h₃ hz), fun _ hz ↦
    h₂ (ZFSet.mem_inter.mpr ⟨h₄ hz, (ZFSet.mem_inter.mp hz).2⟩)⟩

theorem Labels.project_mem (he : Labels V X e) (Y : ZFSet.{u}) (hi : i ∈ W) :
    project e Y i ∈ sepP V X := by
  obtain ⟨ha, hE, hc⟩ := he.parts hi
  exact mem_sepP.mpr ⟨ha, mem_finSubsetsIn_of_subset (prod_mem omega_mem he.points) hE
    fun _ hz ↦ (ZFSet.mem_inter.mp hz).1,
    fun _ hn _ hs hns _ hx ↦ hc _ hn _ hs hns _ (ZFSet.mem_inter.mp hx).1⟩

theorem Order.proj_le (h : Order W e Y R) (he : Labels V X e)
    (hi : i ∈ W) (hj : j ∈ W) (hij : ZFSet.pair i j ∈ R) :
    (sepPoset V X he.points).Le (project e Y i) (project e Y j) := by
  obtain ⟨h₁, h₂⟩ := (h.le _ hi _ hj).mp hij
  exact sepLe_iff.mpr ⟨he.project_mem Y hi, he.project_mem Y hj, h₁,
    fun _ hz ↦ ZFSet.mem_inter.mpr ⟨h₂ hz, (ZFSet.mem_inter.mp hz).2⟩⟩

theorem Order.compat (h : Order W e Y R) (he : Labels V X e)
    (hi : i ∈ W) (hj : j ∈ W)
    (hc : (sepPoset V X he.points).Compat (project e Y i) (project e Y j)) :
    ∃ k ∈ W, ZFSet.pair k i ∈ R ∧ ZFSet.pair k j ∈ R := by
  obtain ⟨p, hpm, hpi, hpj⟩ := hc
  obtain ⟨k, hk, hkp⟩ := he.bij.2.2 _ hpm
  have hp := (he.code hk).symm.trans (apply_eq_of_mem (isFunction_of_isFunc he.bij.1.1) hkp)
  rw [← hp] at hpi hpj
  exact ⟨k, hk, (h.le _ hk _ hi).mpr (sepLe_iff.mp hpi).2.2,
    (h.le _ hk _ hj).mpr (sepLe_iff.mp hpj).2.2⟩

private theorem union_promise (he : Labels V X e) (hi : i ∈ W) (hj : j ∈ W)
    (hf : pos e i = a) (hg : pos e j = a) :
    ∃ k ∈ W, pos e k = a ∧ neg e k = neg e i ∪ neg e j := by
  obtain ⟨ha, hE, h₁⟩ := he.parts hi
  obtain ⟨_, hD, h₂⟩ := he.parts hj
  rw [hf] at ha h₁
  rw [hg] at h₂
  exact he.realize ha (union_mem_finSubsetsIn (prod_mem omega_mem he.points) hE hD)
    fun n hn s hs hns x hx ↦ (ZFSet.mem_union.mp hx).elim (h₁ n hn s hs hns x)
      (h₂ n hn s hs hns x)

theorem Order.centred (h : Order W e Y R) (he : Labels V X e)
    (Q : ForcingPoset V) (hQ : Q.P = W) (hR : Q.le = R) : IsSigmaCentredIn V Q := by
  have he' := he.mem
  have hd : Definable2 V fun a i ↦ pos e i = a := by unfold pos pairFst; zfdef
  suffices H : IsCentring V W R (sepA V) (ZFSet.pairSep (fun a i ↦ pos e i = a) (sepA V) W)
    from H.isSigmaCentredIn hQ hR
  refine ⟨sepA_mem, pairSep_mem hd sepA_mem aleph1In_mem, countable_sepA, fun i hi ↦ ?_,
    fun a ha ↦ ?_, ?_⟩
  · exact ⟨_, (he.parts hi).1, pair_mem_pairSep.mpr ⟨(he.parts hi).1, hi, rfl⟩⟩
  · obtain ⟨i, hi, hp, _⟩ := he.realize ha (empty_mem_finSubsetsIn (prod_mem omega_mem he.points))
      (fun _ _ _ _ _ _ hx ↦ (ZFSet.notMem_empty _ hx).elim)
    exact ⟨i, hi, pair_mem_pairSep.mpr ⟨ha, hi, hp⟩⟩
  intro a ha i hi j hj h₁ h₂
  have hf := (pair_mem_pairSep.mp h₁).2.2
  have hg := (pair_mem_pairSep.mp h₂).2.2
  obtain ⟨k, hk, hp, hn⟩ := union_promise he hi hj hf hg
  refine ⟨k, hk, pair_mem_pairSep.mpr ⟨ha, hk, hp⟩, (h.le _ hk _ hi).mpr ?_,
    (h.le _ hk _ hj).mpr ?_⟩
  · rw [hf, hp, hn]
    exact ⟨fun _ hz ↦ hz, fun _ hz ↦ ZFSet.mem_union.mpr (.inl (ZFSet.mem_inter.mp hz).1)⟩
  · rw [hg, hp, hn]
    exact ⟨fun _ hz ↦ hz, fun _ hz ↦ ZFSet.mem_union.mpr (.inr (ZFSet.mem_inter.mp hz).1)⟩

end TopologyByExample.Forcing.DiagonalQ
