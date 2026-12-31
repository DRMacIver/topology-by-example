/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PromiseSeparation.Swaps
public import TopologyByExample.Forcing.PromiseSeparation.Table
import TopologyByExample.Forcing.Iteration.CS.ExtendGeneric
import TopologyByExample.Forcing.Unpredictable.Limit
import TopologyByExample.Forcing.Unpredictable.Translate

/-!
# Single-coordinate changes in a promise iteration

At coordinate `v(e)` exchange the first values of all nodes, in both the tree and the promised
closed sets. The resulting generic filter flips the answer to the zero-cone test there. At every
other coordinate the coordinate filter stays fixed. At each initial stage the new and old
extensions agree, and the family of restrictions is internal to that extension.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.PromiseSeparation

open TransitiveModel PPointLimit Unpredictable ProperIteration PartitionPromise

variable {M : CTM.{u}} {κ W v b d t : ZFSet.{u}} {S : CSIterSpec M κ}
  {G : Set ZFSet.{u}} {K : ZFSet.{u} → Set ZFSet.{u}}
  {R : ZFSet.{u} → ZFSet.{u} → Prop}

/-- The filters indexed by `W` flip the test condition `t` at their respective stages and leave
the other coordinate filters unchanged. -/
structure Family (S : CSIterSpec M κ) (G : Set ZFSet.{u}) (W v t : ZFSet.{u})
    (K : ZFSet.{u} → Set ZFSet.{u}) (R : ZFSet.{u} → ZFSet.{u} → Prop) : Prop where
  generic : IsGeneric (P S (ZFSet.mem_insert κ κ)) G
  filters : ∀ e ∈ W, IsGeneric (P S (ZFSet.mem_insert κ κ)) (K e)
  absolute : ∀ (V : Set ZFSet.{u}) [TransitiveModel V], Definable2 V R
  changes : ∀ e ∈ W, Changes G (K e) κ (apply v e) R
  flips : ∀ e ∈ W, t ∈ coord (K e) (apply v e) ↔ t ∉ coord G (apply v e)
  same : ∀ e ∈ W, ∀ b (hb : b ∈ insert κ κ),
    carrier S hb (upTo S hb G) = carrier S hb (upTo S hb (K e))

theorem Family.table (h : Family S G W v t K R) (hW : W ∈ M.carrier) (hv : v ∈ M.carrier)
    (hb : b ∈ insert κ κ) :
    HasTable (carrier S hb (upTo S hb G)) W (fun e ↦ upTo S hb (K e)) := by
  have hsub := csIter_subset_kappa S hb
  have hg := upTo_generic hb hsub h.generic
  have hMV := subset_genericExtension (P S hb) hg.one_mem
  have := transitiveModel_genericExtension hg
  have hk (e) (he : e ∈ W) := upTo_generic hb hsub (h.filters e he)
  refine hasTable_of_changes hg hMV (hMV hW) (hMV hv) (h.absolute _)
    (genericSet_mem_genericExtension _ hg.toIsFilter) hk (fun e he ↦ ?_) fun e he c hc ↦ ?_
  · rw [h.same e he b hb]
    exact genericSet_mem_genericExtension _ (hk _ he).toIsFilter
  · rw [coord_upTo hsub h.generic hc, coord_upTo hsub (h.filters _ he) hc]
    exact h.changes e he c (hsub hc)

private theorem exists_change (hp : Supplies S fun N Q ↦ Q = promisePoset N.carrier)
    (hG : IsGeneric (P S (ZFSet.mem_insert κ κ)) G)
    {A : Set ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop} {a : ZFSet.{u}}
    (hA : PureFormula fun V ρ ↦ A V (ρ 0) (ρ 1) (ρ 2)) (ha : a ∈ M.carrier)
    (hsw : ∀ N : CTM.{u}, letI := N.model; let Q := promisePoset N.carrier
      HasSwap A a t N Q ∧ ∀ H, IsGeneric Q H →
        (∀ p, p ∈ moved A a N Q H ↔ ∃ q ∈ H, R q p) ∧ (t ∈ moved A a N Q H ↔ t ∉ H))
    (hd : d ∈ κ) :
    ∃ H, IsGeneric (P S (ZFSet.mem_insert κ κ)) H ∧ Changes G H κ d R ∧
      (t ∈ coord H d ↔ t ∉ coord G d) ∧ ∀ b (hb : b ∈ insert κ κ),
        carrier S hb (upTo S hb G) = carrier S hb (upTo S hb H) := by
  have hs := csIter_succ_mem_insert S hd
  have hdi := ZFSet.mem_insert_of_mem κ hd
  have hsk := csIter_subset_kappa S hs
  have hI := (isDetermined_of_eq promisePoset hp).invariant (insert d d)
  obtain ⟨F, hf⟩ := exists_swap_flip_coord (S := S) (e := t) hA ha hd hs fun B hB ↦ by
    rw [hp.stage d hd B hB]
    exact (hsw _).1
  obtain ⟨H, ht⟩ := exists_twin hI hs F κ (ZFSet.mem_insert κ κ) hsk G hG
  have hg := upTo_generic hs hsk hG
  obtain ⟨he, hc⟩ := hf _ hg
  rw [← ht.base, upTo_upTo subset_succ, upTo_upTo subset_succ] at he
  have hk := upTo_generic hdi subset_succ hg
  have hq := hp.stage d hd _ hk
  have hco := coord_generic hd hg
  rw [← ht.base, hq] at hc
  rw [hq] at hco
  have hm := (hsw (M.extend _ hk)).2 _ hco
  rw [← hc, coord_upTo hsk ht.right (ZFSet.mem_insert d d),
    coord_upTo hsk hG (ZFSet.mem_insert d d)] at hm
  refine ⟨H, ht.right, fun c hc ↦ ⟨fun h ↦ h ▸ hm.1, fun h ↦ ?_⟩, hm.2, fun b hb ↦ ?_⟩
  · by_cases hcd : c ∈ d
    · rw [← coord_upTo (hc := hdi) (S.κ_ord.isTransitive d hd) ht.right hcd, he,
        coord_upTo (S.κ_ord.isTransitive d hd) hG hcd]
    · exact (ht.coord c hc (fun h' ↦ (ZFSet.mem_insert_iff.mp h').elim h hcd)).symm
  · have hbk := csIter_subset_kappa S hb
    by_cases hdb : d ∈ b
    · have hsb : insert d d ⊆ b := fun c hc ↦ (ZFSet.mem_insert_iff.mp hc).elim
        (fun h ↦ h ▸ hdb) (fun h ↦ (csIter_isOrdinal S hb).isTransitive _ hdb h)
      obtain ⟨B, hB⟩ := exists_twin hI hs F b hb hsb _ (upTo_generic hb hbk hG)
      rw [← ht.restrict_eq hsb hbk hB]
      exact hB.carrier
    · have hbd := subset_of_notMem hb hdi S hdb
      have h : upTo S hb H = upTo S hb G := by
        rw [← upTo_upTo (hb := hdi) hbd, he, upTo_upTo hbd]
      rw [h]

/-- The single-coordinate changes can all be made in the pure promise iteration. -/
theorem exists_family (hp : Supplies S fun N Q ↦ Q = promisePoset N.carrier)
    (hG : IsGeneric (P S (ZFSet.mem_insert κ κ)) G) (hv : ∀ e ∈ W, apply v e ∈ κ) :
    ∃ t ∈ M.carrier, ∃ K R, Family S G W v t K R := by
  classical
  obtain ⟨A, a, t, R, ha, hc, hs⟩ := exists_hasSwap_promise_exact.{u}
  have hx (e) (he : e ∈ W) := exists_change hp hG ha (hc M.carrier).1 hs (hv _ he)
  let K (e) := if he : e ∈ W then (hx e he).choose else G
  have hk (e) (he : e ∈ W) : IsGeneric (P S (ZFSet.mem_insert κ κ)) (K e) ∧
      Changes G (K e) κ (apply v e) R ∧ (t ∈ coord (K e) (apply v e) ↔ t ∉ coord G (apply v e)) ∧
      ∀ b (hb : b ∈ insert κ κ), carrier S hb (upTo S hb G) = carrier S hb (upTo S hb (K e)) := by
    rw [show K e = _ from dite_eq_left he]
    exact (hx _ he).choose_spec
  exact ⟨t, (hc M.carrier).2.1, K, R, hG, fun e he ↦ (hk e he).1, fun V _ ↦ (hc V).2.2,
    fun e he ↦ (hk e he).2.1, fun e he ↦ (hk e he).2.2.1, fun e he ↦ (hk e he).2.2.2⟩

end TopologyByExample.Forcing.PromiseSeparation
