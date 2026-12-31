/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module


public import TopologyByExample.Forcing.LongMixedTower.SortedOrders
import TopologyByExample.Forcing.EfimovSpace.Cohen
import TopologyByExample.Forcing.Preservation.SigmaCentred
import TopologyByExample.Forcing.Sorted.Encoding

/-!
# The Cohen steps of the wide mixed iteration

A countable centring for the coded finite partial functions remains a centring in every
larger model. Thus the order still has a ccc product with the tree when the tree remains
ccc. Its sorting and countable traces ensure that the iteration accepts this proposal.
The retraction of the wide labels gives a Cohen code for the padded order.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.LongMixedTower

open TransitiveModel HechlerSouslin IndependentSplitting Sorted

variable {M : CTM.{u}} {S : Setup M} {R : ZFSet.{u}}

/-- A fixed Cohen proposal passes the sorting and tree tests. -/
theorem cohen_accepted (hR : R ∈ M.carrier)
    (hRs : R ⊆ ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier))
    (hr : IsCohenOrder M S.c R) {N : Set ZFSet.{u}} [TransitiveModel N]
    (hN : M.carrier ⊆ N) (h1 : aleph1In N = aleph1In M.carrier)
    (T : ForcingPoset N) (hT : HasCCC N T)
    (ht : ∀ s ∈ T.P, ∀ s' ∈ T.P, T.Compat s s' → ∃ t ∈ T.P, s ⊆ t ∧ s' ⊆ t) :
    Admission.sorted.accepts N T.P (aleph1In M.carrier) R := by
  have hstage : IsStage S M.carrier ∅ ∅ R :=
    .inl ⟨fun a h ↦ (ZFSet.notMem_empty a h).elim, hr⟩
  obtain ⟨href, htop, htrans⟩ := hstage.preorder hRs
  let Q : ForcingPoset N := ⟨aleph1In M.carrier, R, ∅, hN aleph1In_mem, hN hR, empty_mem _,
    omega_subset_aleph1In ZFSet.omega_zero, hRs, href, fun _ _ _ ↦ htrans _ _ _, htop⟩
  obtain ⟨I, W, h⟩ := isCentring_cohen S.codes S.code.mem S.code.total S.code.surj hr
  have hc := h.up hN
  have hprod := prod_hasCCC_of_sigmaCentred Q T (hc.isSigmaCentredIn rfl rfl) hT
  have hπ := idFunc_mem (aleph1In_mem (M := N))
  have hf : ZFSet.IsFunc (aleph1In N) Q.P (idFunc (aleph1In N)) := by
    rw [h1]
    exact (isBijection_idFunc _).1.1
  have hs : ∀ p ∈ Q.P, ∃ ξ ∈ aleph1In N, apply (idFunc (aleph1In N)) ξ = p := by
    rw [h1]
    exact fun p hp ↦ ⟨p, hp, apply_idFunc hp⟩
  have hl : ∀ ξ ∈ aleph1In N, ∀ η ∈ aleph1In N, ZFSet.pair ξ η ∈ R ↔
      Q.Le (apply (idFunc (aleph1In N)) ξ) (apply (idFunc (aleph1In N)) η) := by
    intro ξ hξ η hη
    rw [apply_idFunc hξ, apply_idFunc hη]
    rfl
  have ha : Admissible N T.P (aleph1In N) R :=
    ⟨boundedPreorder_of_map (hasCCC_of_prod hprod) hπ hf
        (apply_idFunc (omega_subset_aleph1In ZFSet.omega_zero)) hs hl,
      linked_of_prod hprod rfl ht hπ hf hs hl, h1.symm ▸ EfimovSpace.countableTraces_cohen hr⟩
  obtain ⟨c, hc', ht', hl'⟩ := hc.exists_map Q.P_mem
  obtain ⟨C, Cl, Bd, hsort⟩ := exists_isSorted_of_linked hc' ht' hl'
  rw [← h1] at hsort ⊢
  obtain ⟨Y, hY, -, hcode⟩ := hsort.exists_sortCode
  exact ⟨Y, hY, ha, _, omega_mem_aleph1In, rfl, ∅, ZFSet.omega_zero, rfl, hcode⟩

/-- Pull a fixed coding of finite functions back along the retraction of `ω₂` onto `ω₁`. -/
theorem exists_wide_code (S : Setup M) :
    ∃ c, IsCohenCode M c (aleph2In M.carrier) ∧
      ∀ ξ ∈ aleph2In M.carrier, ∀ p ∈ cohen M.carrier, ZFSet.pair ξ p ∈ c ↔
        ZFSet.pair (ret (aleph1In M.carrier) ξ) p ∈ S.c := by
  have hO := aleph1In_mem (M := M.carrier)
  have hW := aleph2In_mem (M := M.carrier)
  have hP := cohen_mem (N := M.carrier)
  have h0 : ∅ ∈ aleph1In M.carrier := omega_subset_aleph1In ZFSet.omega_zero
  obtain ⟨r, hr, hm⟩ := exists_retraction hW hO
  let c := ZFSet.pairSep (fun ξ p ↦ ∃ i ∈ aleph1In M.carrier,
    ZFSet.pair ξ i ∈ r ∧ ZFSet.pair i p ∈ S.c) (aleph2In M.carrier) (cohen M.carrier)
  have hc : c ∈ M.carrier := pairSep_mem (by have := S.code.mem; tvdef) hW hP
  have h {ξ p : ZFSet.{u}} (hξ : ξ ∈ aleph2In M.carrier) (hp : p ∈ cohen M.carrier) :
      ZFSet.pair ξ p ∈ c ↔ ZFSet.pair (ret (aleph1In M.carrier) ξ) p ∈ S.c :=
    pair_mem_pairSep.trans ⟨fun ⟨_, _, i, hi, h, h'⟩ ↦ (hm _ hξ _ hi).mp h ▸ h',
      fun h ↦ ⟨hξ, hp, _, ret_mem h0, (hm _ hξ _ (ret_mem h0)).mpr rfl, h⟩⟩
  refine ⟨c, ⟨hc, fun ξ hξ ↦ ?_, fun p hp ↦ ?_⟩, fun _ hξ _ hp ↦ h hξ hp⟩
  · obtain ⟨p, hp, h'⟩ := S.code.total (ret (aleph1In M.carrier) ξ) (ret_mem h0)
    exact ⟨p, hp, (h hξ hp).mpr h'⟩
  · obtain ⟨i, hi, h'⟩ := S.code.surj _ hp
    have hi' := isOrdinal_aleph2In.isTransitive _ aleph1In_mem_aleph2In hi
    exact ⟨i, hi', (h hi' hp).mpr (by rwa [ret_of_mem hi])⟩

end TopologyByExample.Forcing.LongMixedTower
