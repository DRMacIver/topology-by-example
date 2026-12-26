/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PartitionForcing.Poset
public import TopologyByExample.Forcing.SouslinFree.Countable.Requirements

/-!
# Posets meeting countably many dense sets are row preserving

Suppose that countably many sets which are dense in a countable elementary submodel, but whose
sequence need not belong to it, are predense below some condition. These sets may come from tables
of the submodel, so the poset is row preserving. All finitely decisive posets have the property.

* `TrivialGluing.Meeting`, `TrivialGluing.Meeting.meetsTraces`: the property and its first
  consequence.
* `PartitionPromise.rowPreserving_of_finitelyDecisive`: finitely decisive posets are row preserving.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.TrivialGluing

open Forcing Forcing.TransitiveModel Forcing.PartitionForcing Forcing.RowHitting
open Forcing.PPointLimit

/-- Countably many sets which are dense in a countable elementary submodel are predense below some
condition. The sequence of these sets need not belong to the submodel. -/
@[expose] def Meeting (V : Set ZFSet.{u}) [TransitiveModel V] (Q : ForcingPoset V) : Prop :=
  ∀ θ N, Model V θ N → Q.P ∈ N → Q.le ∈ N → ∀ D ∈ V,
    (∀ n a, ZFSet.pair n a ∈ D → a ∈ N ∧ a ∈ Q.P) →
    (∀ n ∈ ZFSet.omega, ∀ r ∈ N, r ∈ Q.P → ∃ a, ZFSet.pair n a ∈ D ∧ Q.Le a r) →
    ∀ p ∈ N, p ∈ Q.P → ∃ q, Q.Le q p ∧
      ∀ n : ℕ, ∀ r, Q.Le r q → ∃ a, ZFSet.pair (zfNat n) a ∈ D ∧ Q.Compat r a

/-- Finitely decisive posets have the property. -/
theorem _root_.TopologyByExample.Forcing.PartitionForcing.FinitelyDecisive.meeting
    {V : Set ZFSet.{u}} [TransitiveModel V] {Q : ForcingPoset V} (hQ : FinitelyDecisive V Q) :
    Meeting V Q := fun θ N hm hP hl D hD hDN hd p hpN hp ↦ by
  obtain ⟨q, hq, A, -, hA, h⟩ := hQ θ N hm hP hl D hD hDN hd p hpN hp
  refine ⟨q, hq, fun n r hr ↦ ?_⟩
  obtain ⟨a, ha, h1⟩ := (h n).2 r hr
  exact ⟨a, hA ha, h1⟩

/-- Such posets meet countably many traces. -/
theorem Meeting.meetsTraces {V : Set ZFSet.{u}} [TransitiveModel V] {Q : ForcingPoset V}
    (hQ : Meeting V Q) : MeetsTraces V Q := by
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

end TopologyByExample.TrivialGluing

namespace TopologyByExample.Forcing.PartitionPromise

open TransitiveModel PartitionForcing RowHitting

variable {V : Set ZFSet.{u}} [TransitiveModel V] {Q : ForcingPoset V}

/-- **Finitely decisive posets meet countably many traces.** -/
theorem meetsTraces_of_finitelyDecisive (hQ : FinitelyDecisive V Q) : MeetsTraces V Q :=
  hQ.meeting.meetsTraces

/-- **Finitely decisive posets are row preserving.** -/
theorem rowPreserving_of_finitelyDecisive (hQ : FinitelyDecisive V Q) : RowPreserving V Q :=
  MeetsTraces.rowPreserving (meetsTraces_of_finitelyDecisive hQ)

end TopologyByExample.Forcing.PartitionPromise
