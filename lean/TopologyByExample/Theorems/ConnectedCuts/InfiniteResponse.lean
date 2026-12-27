/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ConnectedCuts.ExhaustionPackets
import TopologyByExample.Theorems.ConnectedCuts.MomentProduct

/-!
# An evaluation limit that needs infinitely many coordinates

Exhaust the even subspace. Its limiting responses distinguish a test
inside that subspace from one inside the odd subspace. The two tests
can be made equal on any prescribed finite support.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.ConnectedCuts.Boolean

open Conj5PolishCutSubgroup

open Filter Topology
open scoped Pointwise

theorem avoiding_packet {W : Flat} (hw : (W : Set V).Infinite) (f : Packet) :
    ∃ L : Flat, L ≤ W ∧ (L : Set V).Infinite ∧ pairing (fullCode L) f = f 0 := by
  classical
  obtain ⟨L, hl, hd, hi⟩ := infinite_avoiding hw
    (show ((f.support : Set V) \ {0}).Finite from f.support.finite_toSet.sdiff)
    (fun h ↦ h.2 rfl)
  have he := pairing_shift L 0 f {0} (by simp) (by
    intro x hx hm
    rw [add_zero] at hm ⊢
    exact Finset.mem_singleton.mpr (by_contra fun hn ↦ disjoint_left.mp hd hm ⟨hx, hn⟩))
  rw [show shift 0 (fullCode L) = fullCode L from funext fun x ↦ by
    simp [shift], Finset.sum_singleton, zero_add] at he
  exact ⟨L, hl, hi, he⟩

theorem exhaust_not_finite {W U : Flat} (hw : (W : Set V).Infinite) (hu : (U : Set V).Infinite)
    (hd : ∀ v ∈ W, v ∈ U → v = 0) {c : Responses}
    (hc : ∀ g, ∀ᶠ n in atTop, reply (exhaust W n) g = c g) :
    c ∉ range reply := by
  classical
  rintro ⟨f, rfl⟩
  obtain ⟨L, hl, hi, he⟩ := avoiding_packet hw f
  obtain ⟨M, hm, hj, he'⟩ := avoiding_packet hu f
  obtain ⟨v, hv, hv'⟩ := hi.exists_notMem_finite (finite_singleton 0)
  have h₁ : ∃ v ∈ W, v ≠ 0 ∧ v ∈ L := ⟨v, hl hv, hv', hv⟩
  have h₂ : ¬∃ v ∈ W, v ≠ 0 ∧ v ∈ M :=
    fun ⟨v, hv, hn, hm'⟩ ↦ hn (hd v hv (hm hm'))
  obtain ⟨_, hx, hx'⟩ := ((hc ⟨_, fullCode_mem hi⟩).and (exhaust_test W L)).exists
  obtain ⟨_, hy, hy'⟩ := ((hc ⟨_, fullCode_mem hj⟩).and (exhaust_test W M)).exists
  rw [ite_eq_left h₁] at hx'
  rw [ite_eq_right h₂] at hy'
  have hx₁ : pairing (fullCode L) f = 1 := hx.symm.trans hx'
  have hy₁ : pairing (fullCode M) f = 0 := hy.symm.trans hy'
  exact one_ne_zero (hx₁.symm.trans (he.trans (he'.symm.trans hy₁)))

theorem exists_infinite_response : ∃ (A : Full) (c : Responses), Represents A c ∧
    c ∉ range reply := by
  let W := masked ∅
  choose c hc using fun g : ↥(fullSubgroup V) ↦ exhaust_stabilizes W g.property
  exact ⟨_, c, ⟨_, exhaust_limit W, hc⟩,
    exhaust_not_finite (masked_infinite ∅) Moment.odd_infinite (fun _ ↦ Moment.even_odd) hc⟩

end TopologyByExample.ConnectedCuts.Boolean
