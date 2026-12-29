/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FreeBranches.Tests
public import TopologyByExample.Forcing.ProperModels.BigFamilyRows
public import TopologyByExample.Forcing.ProperPreservation.Intervals
import TopologyByExample.Forcing.Cardinals.FiniteSubsetOperations
import TopologyByExample.Forcing.Model.Elements
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.Combinatorics.Often
import TopologyByExample.Forcing.CantorSpace.Basic

/-!
# Tests for directed rows and for intervals

On a directed row take a common predecessor of finitely many answers. For intervals,
first fix a colour for which every family of promises admits answers arbitrarily
far out. Then bound their right endpoints for lists of each given length.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.FreeBranches

open TransitiveModel FreePoset ProperPreservation Hechler PartitionForcing

variable {V : Set ZFSet.{u}} [TransitiveModel V] {S e rows r p : ZFSet.{u}}
  {Q : ForcingPoset V} (hQ : Q.P = aleph1In V)
  (h : IsCopy (freeParts V S) (promises V S) Q.le Q.P e) (ht : Thin V S) (he : e ∈ V)

include hQ h ht he in
/-- A copy of the free set order has tests on directed rows. -/
theorem directedTests (hr : rows ∈ V) (hr' : r ∈ V) (hd : FilterMiller.DirectedRows rows r) :
    HasTests V Q rows r := by
  classical
  refine tests_of_choices hQ h ht he hr hr' ?_
  intro D hD δ hδ s hs hall w hw m hm
  have hmV := trans (omega_mem (M := V)) hm
  obtain ⟨n, hn, hn'⟩ := finite_choices ht.mem Q.P_mem he hD (trans aleph1In_mem hδ) hs hw
    (R := fun k j ↦ k = j ∧ ZFSet.pair m j ∈ rows) (by zfdef) (by
      intro F hF
      obtain ⟨j, hj, hmj, ho⟩ := hall F hF m hm
      exact ⟨j, hj, j, hj, ⟨rfl, hmj⟩, ho⟩)
  obtain ⟨a, ha, hma, -⟩ := hall _ (empty_mem_promises ht.mem) m hm
  have hf := (finite_of_mem_omega hn).sep (fun j ↦ ZFSet.pair m j ∈ rows)
  obtain ⟨i, hi, hmi, hl⟩ := FilterMiller.exists_common hd hm ⟨a, ha, hma⟩ hf.toFinset
    (fun j l ↦ ZFSet.pair l j ∈ r) (by
      intro j hj
      obtain ⟨hjn, hmj⟩ := hf.mem_toFinset.mp hj
      exact ⟨j, isOrdinal_omega.isTransitive _ hn hjn, hmj, fun _ _ h ↦ h⟩)
  obtain ⟨l, hlw, hml, hli, -⟩ := hd.2 m hm i hi i hi hmi hmi
  refine ⟨l, hlw, hml, fun t ht hw ↦ ?_⟩
  obtain ⟨_, hkn, j, hj, ⟨rfl, hmj⟩, ho⟩ := hn' t ht hw
  exact ⟨_, hj, hl _ (hf.mem_toFinset.mpr ⟨hkn, hmj⟩) _ hlw hli, ho⟩

private theorem exists_colour {P D δ s : ZFSet.{u}} (hS : S ∈ V)
    (hall : ∀ F ∈ promises V S, ∀ m ∈ ZFSet.omega, ∃ j ∈ ZFSet.omega,
      ZFSet.pair m j ∈ intervalRows p ∧ Offers V S P e D δ s F j) :
    ∃ c ∈ zfNat.{u} 2, ∀ F ∈ promises V S, ∀ m ∈ ZFSet.omega, ∃ k ∈ ZFSet.omega,
      ∃ j ∈ ZFSet.omega, (∃ l ∈ ZFSet.omega, m ∈ l ∧ Codes p l k c j) ∧
        Offers V S P e D δ s F j := by
  by_contra! hno
  obtain ⟨F, hF, m, hm, h0⟩ := hno _ empty_mem_zfNat_two
  obtain ⟨G, hG, n, hn, h1⟩ := hno _ zfNat_one_mem_two
  obtain ⟨j, hj, hmj, ho⟩ := hall _ (union_mem_finSubsetsIn (boundedSets_mem hS) hF hG) _
    (omega_union hm hn)
  obtain ⟨-, -, l, hl, k, hk, c, hc, hml, hjc⟩ := mem_intervalRows.mp hmj
  rcases eq_zero_or_one_of_mem_two hc with rfl | rfl
  · exact h0 k hk j hj ⟨l, hl,
      mem_of_subset_of_mem hm hl (fun _ h ↦ ZFSet.mem_union.mpr (.inl h)) hml, hjc⟩
      (ho.mono fun _ h ↦ ZFSet.mem_union.mpr (.inl h))
  · exact h1 k hk j hj ⟨l, hl,
      mem_of_subset_of_mem hn hl (fun _ h ↦ ZFSet.mem_union.mpr (.inr h)) hml, hjc⟩
      (ho.mono fun _ h ↦ ZFSet.mem_union.mpr (.inr h))

include hQ h ht he in
/-- A copy of the free set order has tests on shrinking intervals. -/
theorem intervalTests (hpV : p ∈ V) (hp : IsTripleCode p) :
    HasTests V Q (intervalRows p) (shrinking p) := by
  refine tests_of_choices hQ h ht he (intervalRows_mem hpV) (shrinking_mem hpV) ?_
  intro D hD δ hδ s hs hall w hw m hm
  obtain ⟨c, hc, hg⟩ := exists_colour ht.mem hall
  have hcV := trans (trans (omega_mem (M := V)) (zfNat_mem_omega 2)) hc
  have hmV := trans (omega_mem (M := V)) hm
  obtain ⟨n, hn, hn'⟩ := finite_choices ht.mem Q.P_mem he hD (trans aleph1In_mem hδ) hs hw
    (R := fun k j ↦ ∃ l ∈ ZFSet.omega, m ∈ l ∧ Codes p l k c j) (by unfold Codes; zfdef)
      (fun F hF ↦ hg F hF m hm)
  have hm' := ZFSet.omega_succ hm
  obtain ⟨i, hi, hci⟩ := hp.exists_code hm' hn hc
  refine ⟨i, hi, mem_intervalRows.mpr ⟨hm, hi, _, hm', n, hn, c, hc, ZFSet.mem_insert _ _, hci⟩,
    fun t ht hw ↦ ?_⟩
  obtain ⟨k, hkn, j, hj, ⟨l, hl, hml, hcj⟩, ho⟩ := hn' t ht hw
  refine ⟨j, hj, mem_shrinking.mpr ⟨hi, hj, _, hm', n, hn, l, hl, k,
    isOrdinal_omega.isTransitive _ hn hkn, c, hc, fun x hx ↦ ?_,
    (isOrdinal_omega.mem hn).isTransitive _ hkn, hci, hcj⟩, ho⟩
  rcases ZFSet.mem_insert_iff.mp hx with rfl | hx
  exacts [hml, (isOrdinal_omega.mem hl).isTransitive _ hml hx]

end TopologyByExample.Forcing.FreeBranches
