/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PartitionForcing.Meeting
public import TopologyByExample.Forcing.SouslinFree.Countable.Requirements
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Posets meeting countably many dense sets are row preserving

Suppose that countably many sets which are dense in a countable elementary submodel, but whose
sequence need not belong to it, are predense below some condition. These sets may come from tables
of the submodel, so the poset is row preserving. All finitely decisive posets have the property.

* `Meeting.meetsTraces`, `MeetsTraces.meeting`: the property for sequences of sets and that for
  countable sets of sets are equivalent.
* `rowPreserving_of_finitelyDecisive`: finitely decisive posets are row preserving.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.PartitionPromise

open TransitiveModel PartitionForcing PPointLimit RowHitting

variable {V : Set ZFSet.{u}} [TransitiveModel V] {Q : ForcingPoset V}

/-- The property for sequences of dense sets gives that for countable sets. -/
theorem _root_.TopologyByExample.Forcing.PartitionForcing.Meeting.meetsTraces (hQ : Meeting V Q) :
    MeetsTraces V Q := by
  intro θ N A p hθ hr hw hn hP hl hA hc hd hp hpP
  by_cases h1 : aleph1In V ∈ θ
  swap
  · -- If `θ` is at most `ℵ₁` then the poset is countable, so it is contained in the submodel.
    obtain ⟨κ, hκ, hi⟩ :=
      exists_mem_hasInjectionIn_of_mem_heredCardLtIn hθ hr.1 (hn.2.2.1 hP)
    have hκ1 : κ ∈ aleph1In V := by
      rcases hr.1.1.mem_trichotomous (isOrdinal_aleph1In (M := V)) with h | h | h
      · exact (isOrdinal_aleph1In (M := V)).isTransitive.mem_trans hκ h
      · exact h ▸ hκ
      · exact (h1 h).elim
    have hPc : IsCountableIn V Q.P := hasInjectionIn_trans Q.P_mem (trans hθ hκ) omega_mem hi
      (isCountableIn_of_mem_aleph1In hκ1)
    have hsub := elemSubmodel_countable_subset hθ hr hw hn.2.2 hP hPc
    refine ⟨p, .refl hpP, fun E hE r hr ↦ ?_⟩
    obtain ⟨X, -, hXE, hXr⟩ := hd E hE r (hsub hr.mem_left) hr.mem_left
    exact ⟨X, hXE, X, hXr.mem_left, hXr, .refl hXr.mem_left⟩
  rcases (isCountableIn_iff_empty_or_surj hA).mp hc with rfl | ⟨g, hg, hgf, hgs⟩
  · exact ⟨p, .refl hpP, fun E hE ↦ (ZFSet.notMem_empty E hE).elim⟩
  have hPV := Q.P_mem
  have hNV := hn.1
  have hgF := isFunction_of_isFunc hgf
  let D := ZFSet.pairSep (fun n a ↦ a ∈ N ∧ ∃ E ∈ A, ZFSet.pair n E ∈ g ∧ a ∈ E) ZFSet.omega Q.P
  have hD : D ∈ V := pairSep_mem (by zfdef) omega_mem hPV
  have hi {n a} : ZFSet.pair n a ∈ D ↔ n ∈ ZFSet.omega ∧ a ∈ Q.P ∧ a ∈ N ∧
      ∃ E ∈ A, ZFSet.pair n E ∈ g ∧ a ∈ E := by
    constructor
    · intro h
      obtain ⟨_, hn, _, ha, he, h⟩ := ZFSet.mem_pairSep.mp h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact ⟨hn, ha, h⟩
    · exact fun ⟨hn, ha, h⟩ ↦ ZFSet.mem_pairSep.mpr ⟨_, hn, _, ha, rfl, h⟩
  obtain ⟨q, hq, hB⟩ := hQ θ N ⟨hθ, hr, h1, hn⟩ hP hl D hD
    (fun n a h ↦ ⟨(hi.mp h).2.2.1, (hi.mp h).2.1⟩) (fun n hn r hrN hr ↦ by
      obtain ⟨E, hE, -⟩ := hgf.2 n hn
      have hEA := (ZFSet.pair_mem_prod.mp (hgf.1 hE)).2
      obtain ⟨X, hX, hXE, hXr⟩ := hd E hEA r hrN hr
      exact ⟨X, hi.mpr ⟨hn, hXr.mem_left, hX, E, hEA, hE, hXE⟩, hXr⟩) p hp hpP
  refine ⟨q, hq, fun E hE r hr ↦ ?_⟩
  obtain ⟨n, -, hn⟩ := hgs E hE
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp (ZFSet.pair_mem_prod.mp (hgf.1 hn)).1
  obtain ⟨a, ha, hra⟩ := hB n r hr
  obtain ⟨-, -, -, E', -, hE', haE⟩ := hi.mp ha
  obtain rfl := hgF.2 _ _ _ hn hE'
  exact ⟨a, haE, hra⟩

/-- The property for countable sets gives that for sequences. -/
theorem _root_.TopologyByExample.Forcing.RowHitting.MeetsTraces.meeting (hQ : MeetsTraces V Q) :
    Meeting V Q := by
  intro θ N hN hP hL D hD hDN hd p hpN hp
  have hω := omega_mem (M := V)
  have hPV := Q.P_mem
  let c (n : ZFSet.{u}) := ZFSet.sep (fun a ↦ ZFSet.pair n a ∈ D) Q.P
  let F := ZFSet.pairSep (fun n X ↦ ∀ a ∈ Q.P, a ∈ X ↔ ZFSet.pair n a ∈ D) ZFSet.omega
    (powersetIn V Q.P)
  have hF : F ∈ V := pairSep_mem (by zfdef) hω (powersetIn_mem hPV)
  have hFi {n X : ZFSet.{u}} : ZFSet.pair n X ∈ F ↔ n ∈ ZFSet.omega ∧ X = c n := by
    refine pair_mem_pairSep.trans (and_congr_right fun _ ↦ ⟨fun ⟨hX, h⟩ ↦ ?_, ?_⟩)
    · refine ZFSet.ext fun a ↦ ⟨fun ha ↦ ?_, fun ha ↦ ?_⟩
      · have := ((mem_powersetIn hPV).mp hX).2 ha
        exact ZFSet.mem_sep.mpr ⟨this, (h a this).1 ha⟩
      · exact (h a (ZFSet.mem_sep.mp ha).1).2 (ZFSet.mem_sep.mp ha).2
    · rintro rfl
      have hcV : c n ∈ V := sep_mem_of_definable (by
        have := TransitiveModel.trans hω ‹n ∈ ZFSet.omega›
        zfdef) hPV
      exact ⟨(mem_powersetIn hPV).mpr ⟨hcV, ZFSet.sep_subset⟩, fun a ha ↦
        ZFSet.mem_sep.trans (and_iff_right ha)⟩
  have hfun : ZFSet.IsFunc ZFSet.omega (ran F) F := by
    refine ⟨fun z hz ↦ ?_, fun n hn ↦ ⟨c n, hFi.mpr ⟨hn, rfl⟩, fun X hX ↦ (hFi.mp hX).2⟩⟩
    obtain ⟨n, hn, X, -, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hn, mem_ran.mpr ⟨n, hz⟩⟩
  have hA : ran F ∈ V := ran_mem hF
  have hAc : IsCountableIn V (ran F) := (isCountableIn_iff_empty_or_surj hA).mpr
    (.inr ⟨F, hF, hfun, fun X hX ↦ by
      obtain ⟨n, hn⟩ := mem_ran.mp hX
      exact ⟨n, (hFi.mp hn).1, hn⟩⟩)
  obtain ⟨S, hS, h⟩ := hQ hN.mem hN.regular hN.omega hN.elem hP hL hA hAc (fun E hE W hW hWP ↦ by
    obtain ⟨n, hn⟩ := mem_ran.mp hE
    obtain ⟨hnω, rfl⟩ := hFi.mp hn
    obtain ⟨a, ha, haW⟩ := hd n hnω W hW hWP
    exact ⟨a, (hDN n a ha).1, ZFSet.mem_sep.mpr ⟨haW.mem_left, ha⟩, haW⟩) hpN hp
  refine ⟨S, hS, fun n r hr ↦ ?_⟩
  obtain ⟨a, ha, har⟩ := h _ (mem_ran.mpr ⟨_, hFi.mpr ⟨zfNat_mem_omega n, rfl⟩⟩) r hr
  exact ⟨a, (ZFSet.mem_sep.mp ha).2, har⟩

/-- **Finitely decisive posets meet countably many traces.** -/
theorem meetsTraces_of_finitelyDecisive (hQ : FinitelyDecisive V Q) : MeetsTraces V Q :=
  hQ.meeting.meetsTraces

/-- **Finitely decisive posets are row preserving.** -/
theorem rowPreserving_of_finitelyDecisive (hQ : FinitelyDecisive V Q) : RowPreserving V Q :=
  MeetsTraces.rowPreserving (meetsTraces_of_finitelyDecisive hQ)

end TopologyByExample.Forcing.PartitionPromise
