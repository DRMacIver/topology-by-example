/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Iteration.Pure.Frozen
public import TopologyByExample.Forcing.Capture.Iteration.Pure.Route
public import TopologyByExample.Forcing.Capture.Iteration.Pure.Simultaneous
public import TopologyByExample.Forcing.Cardinals.AlephOneBounds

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

variable {V : Set ZFSet.{u}} [TransitiveModel V] {wide : Bool} {C : Plan V wide}
variable {i k f p a b u w s t T δ n A X L y z : ZFSet.{u}}

open CaptureEvents CapturePatterns

namespace Route.Decisions

section
variable {Q : C.Route f i δ T} (D : Q.Decisions t A)
include D

/-- The values of the sequence of antichains all come from its indices. -/
theorem range (h : a ∈ ran A) : ∃ n ∈ Q.N, a = apply A n := by
  obtain ⟨n, hn⟩ := mem_ran.mp h
  exact ⟨n, (ZFSet.pair_mem_prod.mp (D.fn.1 hn)).1,
    (apply_eq_of_mem (isFunction_of_isFunc D.fn) hn).symm⟩

end

section
variable {C : Plan V} {Q : C.Route f i δ T} (D : Q.Decisions t A)
include D

/-- All patterns occurring anywhere in the family form a countable set. -/
theorem countable (hc : HasCCC V (C.sys.poset C.sys.coords)) :
    IsCountableIn V (ran (ZFSet.sUnion (ran A))) := by
  refine isCountableIn_ran_of_isCountableIn (sUnion_mem (ran_mem D.mem))
    (isCountableIn_sUnion_of_isCountableIn
    (ran_mem D.mem) (isCountableIn_ran Q.index Q.count D.mem D.fn) ?_)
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

end

private theorem spansRan_def : Definable2 V fun A y ↦ Spans (ran A) y := by
  have hd : Definable2 V fun A y ↦ ∀ p ∈ V, ∀ w ∈ V,
      ZFSet.pair p w ∈ A → Agree y w → w ⊆ y := by zfdef [agree_def (V := V)]
  refine hd.of_iff fun ρ hρ ↦ ⟨fun h w hw ↦ ?_,
    fun h p _ w _ hp ↦ h w (mem_ran.mpr ⟨p, hp⟩)⟩
  obtain ⟨p, hp⟩ := mem_ran.mp hw
  exact h p (trans (dom_mem (hρ 0)) (mem_dom.mpr ⟨w, hp⟩)) w (trans (ran_mem (hρ 0)) hw) hp

variable {Q : C.Route f i δ T} (D : Q.Decisions t A)
include D

/-- Simultaneously decide all projected antichains along the given pattern. -/
theorem span (I : C.Iter f i) (h : i ⊆ δ) (hs : C.Pattern i s) (hc : C.Sound f δ)
    (hx : X ∈ V) (hsub : X ⊆ C.κ \ i) (hcnt : IsCountableIn V X) :
    ∃ y ∈ C.tails i, y ⊆ s ∧ X ⊆ dom y ∧ ∀ n ∈ Q.N, Spans (ran (apply A n)) y := by
  cases wide
  · obtain ⟨y, hy, hys, hx, hd⟩ := D.cover hs hc hx hsub hcnt
    exact ⟨_, hy, hys, hx, fun n hn ↦ (D.row n hn).spans (hd n hn)⟩
  have ha := D.mem
  refine hs.simultaneous rfl I (hc.cut h) Q.index Q.count hx hsub hcnt
    (R := fun n t ↦ Spans (ran (apply A n)) t) ?_
    (fun _ _ _ _ h hd ↦ hd.mono h) ?_
  · zfdef [spansRan_def (V := V)]
  intro n hn
  have J := Q.start n hn
  obtain ⟨y, hy, hys, hy'⟩ := (hs.tail I.mem J.mem (Q.lower n hn)).spans
    (D.row n hn) (hc.cut fun _ h ↦ Q.upper n hn (Q.segment n hn h))
  exact ⟨y, System.mono (sdiff_mem C.sys.coords I.mem)
    (interval_sub (Q.lower n hn) (fun _ h ↦ h : C.κ ⊆ C.κ)) hy, hys, hy'⟩

/-- Any prefix generic at a lower endpoint meets the corresponding projected antichain. -/
theorem hit (hi : i ∈ V) (hy : y ∈ C.tails i) (hn : n ∈ Q.N)
    (hd : Spans (ran (apply A n)) y)
    {G : Set ZFSet.{u}} (hG : IsGeneric (Q.start n hn).poset G) :
    ∃ u ∈ G, ∃ w, ZFSet.pair u w ∈ apply A n ∧ w ⊆ y := by
  have h := System.restriction (sdiff_mem C.sys.coords (Q.start n hn).mem)
    (show y ∈ (C.sys.tail hi).P from hy)
  obtain ⟨u, hu, w, ha, hw⟩ := (D.row n hn).hit_span h (by
    intro w hw ha
    have hw' := (ZFSet.pair_mem_prod.mp ((D.row n hn).max.1.1 (mem_ran.mp hw).choose_spec)).2
    have hb := (System.mem_poset.mp hw').2
    have hw'' := hd w hw fun k a b ha' hb' ↦
      ha k a b (pair_mem_restrict.mpr ⟨ha', hb (mem_dom.mpr ⟨b, hb'⟩)⟩) hb'
    intro z hz
    obtain ⟨k, a, rfl⟩ := (C.sys.function (System.mem_poset.mp hw').1).1 z hz
    exact pair_mem_restrict.mpr ⟨hw'' hz, hb (mem_dom.mpr ⟨a, hz⟩)⟩) hG
  exact ⟨u, hu, w, ha, fun _ h ↦ (mem_restrict.mp (hw h)).1⟩

end Route.Decisions

end Plan

end TopologyByExample.Forcing.CaptureIteration
