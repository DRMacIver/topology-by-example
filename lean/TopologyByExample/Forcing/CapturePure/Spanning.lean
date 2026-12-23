/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CapturePure.Route

/-!
# One pattern covering every deciding antichain in a family

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureIteration

open TransitiveModel

namespace Plan

variable {V : Set ZFSet.{u}} [TransitiveModel V] {C : Plan V}
variable {i j k ℓ f p q r a b u w s t T E F Z d δ n m A X Y W L y z v c : ZFSet.{u}}

open CaptureEvents CapturePatterns

namespace Route.Decisions

variable {Q : C.Route f i δ T} (D : Q.Decisions t A)
include D

/-- The values of the sequence of antichains all come from its indices. -/
theorem range (h : a ∈ ran A) : ∃ n ∈ Q.N, a = apply A n := by
  obtain ⟨n, hn⟩ := mem_ran.mp h
  exact ⟨n, (ZFSet.pair_mem_prod.mp (D.fn.1 hn)).1,
    (apply_eq_of_mem (isFunction_of_isFunc D.fn) hn).symm⟩

/-- All patterns occurring anywhere in the family form a countable set. -/
theorem countable (hc : HasCCC V (C.sys.poset C.sys.coords)) :
    IsCountableIn V (ran (ZFSet.sUnion (ran A))) := by
  refine ran_countable (sUnion_mem (ran_mem D.mem)) (isCountableIn_sUnion_of_isCountableIn
    (ran_mem D.mem) (values_countable Q.index Q.count D.mem D.fn) ?_)
  intro a ha
  obtain ⟨n, hn, rfl⟩ := D.range ha
  exact (D.row n hn).countable hc

/-- All the patterns are on the initial suffix. -/
theorem pattern (h : w ∈ ran (ZFSet.sUnion (ran A))) : w ∈ C.tails i := by
  obtain ⟨u, h⟩ := mem_ran.mp h
  obtain ⟨a, ha, hu⟩ := ZFSet.mem_sUnion.mp h
  obtain ⟨n, hn, rfl⟩ := D.range ha
  obtain ⟨hw, hd⟩ := System.mem_poset.mp
    (ZFSet.pair_mem_prod.mp ((D.row n hn).max.1.1 hu)).2
  exact mem_onSet.mpr ⟨hw, fun _ h ↦ interval_sub (Q.lower n hn)
    (fun _ h ↦ h : C.κ ⊆ C.κ) (hd h)⟩

/-- Cover the assigned patterns simultaneously, optionally requiring extra coordinates. -/
theorem cover (hs : C.Pattern i s) (hc : HasCCC V (C.sys.poset C.sys.coords))
    (hx : X ∈ V) (hsub : X ⊆ C.κ \ i) (hcnt : IsCountableIn V X) :
    ∃ y ∈ C.tails i, y ⊆ s ∧ X ⊆ dom y ∧ ∀ n ∈ Q.N, support (ran (apply A n)) ⊆ dom y := by
  let L := ran (ZFSet.sUnion (ran A))
  have hL : L ∈ V := ran_mem (sUnion_mem (ran_mem D.mem))
  have hL' : IsCountableIn V (support L) :=
    hasInjectionIn_dom_sUnion omega_mem (isCardinalIn_alephNatIn 0) (fun _ h ↦ h)
      hL (D.countable hc) (fun _ h ↦ C.sys.countable (mem_onSet.mp (D.pattern h)).1)
  have hsub' : support L ⊆ C.κ \ i := by
    intro k hk
    obtain ⟨w, hw, hk⟩ := mem_support.mp hk
    exact (mem_onSet.mp (D.pattern hw)).2 hk
  obtain ⟨y, hy, hys, hd⟩ := hs.covers _ (union_mem hx (support_mem hL))
    (fun _ h ↦ (ZFSet.mem_union.mp h).elim (fun h ↦ hsub h) (fun h ↦ hsub' h))
    (isCountableIn_union hx (support_mem hL) hcnt hL')
  refine ⟨y, hy, hys, fun _ h ↦ hd (ZFSet.mem_union.mpr (.inl h)), ?_⟩
  intro n hn k hk
  obtain ⟨w, hw, hk⟩ := mem_support.mp hk
  obtain ⟨u, hu⟩ := mem_ran.mp hw
  have ha : apply A n ∈ ran A := mem_ran.mpr ⟨n, pair_apply_mem (isFunction_of_isFunc D.fn)
    ((dom_eq_of_isFunc D.fn).symm ▸ hn)⟩
  exact hd (ZFSet.mem_union.mpr (.inr (mem_support.mpr ⟨w, mem_ran.mpr
    ⟨u, ZFSet.mem_sUnion.mpr ⟨_, ha, hu⟩⟩, hk⟩)))

/-- Any prefix generic at a lower endpoint meets the corresponding projected antichain. -/
theorem hit (hi : i ∈ V) (hy : y ∈ C.tails i) (hn : n ∈ Q.N)
    (hd : support (ran (apply A n)) ⊆ dom y)
    {G : Set ZFSet.{u}} (hG : IsGeneric (Q.start n hn).poset G) :
    ∃ u ∈ G, ∃ w, ZFSet.pair u w ∈ apply A n ∧ w ⊆ y := by
  have h := System.restriction (sdiff_mem C.sys.coords (Q.start n hn).mem)
    (show y ∈ (C.sys.tail hi).P from hy)
  obtain ⟨u, hu, w, ha, hw⟩ := (D.row n hn).hit h (by
    rw [dom_restrict]
    exact fun _ h ↦ ZFSet.mem_inter.mpr ⟨hd h, (D.row n hn).tail_sub h⟩) hG
  exact ⟨u, hu, w, ha, fun _ h ↦ (mem_restrict.mp (hw h)).1⟩

end Route.Decisions

end Plan

end TopologyByExample.Forcing.CaptureIteration
