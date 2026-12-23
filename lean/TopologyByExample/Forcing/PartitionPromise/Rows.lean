/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PartitionForcing.Poset
public import TopologyByExample.Forcing.SouslinFree.Countable.Requirements
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.Internal.ElementarySeparation
import all TopologyByExample.Forcing.LaverHitting.Master
import all TopologyByExample.Forcing.SouslinFree.Countable.Requirements

/-!
# Finitely decisive posets are row preserving

Below some condition, a finitely decisive poset meets countably many sets which are dense in a
countable elementary submodel. These sets may come from tables of the submodel, so the poset is
row preserving.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.PartitionPromise

open TransitiveModel PartitionForcing RowHitting PPointLimit

variable {V : Set ZFSet.{u}} [TransitiveModel V] {Q : ForcingPoset V} {θ N A p : ZFSet.{u}}

/-- Countably many sets which are dense in a countable elementary submodel are predense below some
condition. -/
theorem exists_meets (hQ : FinitelyDecisive V Q) (hm : Model V θ N) (hP : Q.P ∈ N) (hl : Q.le ∈ N)
    (hA : A ∈ V) (hc : IsCountableIn V A)
    (hd : ∀ E ∈ A, ∀ W ∈ N, W ∈ Q.P → ∃ X ∈ N, X ∈ E ∧ Q.Le X W) (hp : p ∈ N) (hpP : p ∈ Q.P) :
    ∃ q, Q.Le q p ∧ ∀ E ∈ A, IsPredenseBelow Q E q := by
  rcases (isCountableIn_iff_empty_or_surj hA).mp hc with rfl | ⟨g, hg, hgf, hgs⟩
  · exact ⟨p, .refl hpP, fun E hE ↦ (ZFSet.notMem_empty E hE).elim⟩
  have hPV := Q.P_mem
  have hNV := hm.elem.1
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
  obtain ⟨q, hq, B, -, hBD, hB⟩ := hQ θ N hm hP hl D hD
    (fun n a h ↦ ⟨(hi.mp h).2.2.1, (hi.mp h).2.1⟩) (fun n hn r hrN hr ↦ by
      obtain ⟨E, hE, -⟩ := hgf.2 n hn
      have hEA := (ZFSet.pair_mem_prod.mp (hgf.1 hE)).2
      obtain ⟨X, hX, hXE, hXr⟩ := hd E hEA r hrN hr
      exact ⟨X, hi.mpr ⟨hn, hXr.mem_left, hX, E, hEA, hE, hXE⟩, hXr⟩) p hp hpP
  refine ⟨q, hq, fun E hE r hr ↦ ?_⟩
  obtain ⟨n, -, hn⟩ := hgs E hE
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp (ZFSet.pair_mem_prod.mp (hgf.1 hn)).1
  obtain ⟨a, ha, hra⟩ := (hB n).2 r hr
  obtain ⟨-, -, -, E', -, hE', haE⟩ := hi.mp (hBD ha)
  obtain rfl := hgF.2 _ _ _ hn hE'
  exact ⟨a, haE, hra⟩

/-- **Finitely decisive posets are row preserving.** -/
theorem rowPreserving_of_finitelyDecisive (hQ : FinitelyDecisive V Q) : RowPreserving V Q := by
  intro e θ N H T hθ hr h1 _ hn hP hl he _ hH hit hT hTP
  have hw := hr.1.1.isTransitive.mem_trans omega_mem_aleph1In h1
  have heV := trans hn.1 he
  obtain ⟨A, ha, hca, hA⟩ := LaverHitting.collect_dense Q hn.1 hn.2.1
  obtain ⟨B, hb, hcb, hB⟩ := collect_setTables (Q := Q) hn.1 hn.2.1 heV hH
  obtain ⟨S, hs, hp⟩ := exists_meets hQ ⟨hθ, hr, h1, hn⟩ hP hl (union_mem ha hb)
    (isCountableIn_union ha hb hca hcb) (fun E hE W hW hWP ↦ by
      rcases ZFSet.mem_union.mp hE with hE | hE
      · obtain ⟨D, hd, ⟨-, hden⟩, rfl⟩ := (hA _).mp hE
        obtain ⟨X, hX, hXN, hXW⟩ := elemSubmodel_dense_witness hθ hr hn.2.2 Q hP hl hd hden hWP hW
        exact ⟨X, hXN, ZFSet.mem_inter.mpr ⟨hX, hXN⟩, hXW⟩
      obtain ⟨D, hd, ht, rfl⟩ := (hB _).mp hE
      obtain ⟨X, hX, i, -, hi, hXD, hXW⟩ := choice_below hθ hr hw hn hP hl hit hd ht hW hWP
      exact ⟨X, hX, ZFSet.mem_sep.mpr ⟨hXW.mem_left, i, hi, hXD⟩, hXW⟩) hT hTP
  exact ⟨S, hs, ⟨hs.mem_left, fun D hd hsub hden ↦ hp _
    (ZFSet.mem_union.mpr (.inl ((hA _).mpr ⟨D, hd, ⟨hsub, hden⟩, rfl⟩)))⟩,
    fun D hd hu ↦ hp _ (ZFSet.mem_union.mpr (.inr ((hB _).mpr ⟨D, hd, hu, rfl⟩)))⟩

end TopologyByExample.Forcing.PartitionPromise
