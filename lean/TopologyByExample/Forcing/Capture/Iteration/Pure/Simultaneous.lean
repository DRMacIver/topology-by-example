/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Iteration.Pure.Pattern
public import TopologyByExample.Forcing.Capture.Iteration.Pure.Stable
public import TopologyByExample.Forcing.Cardinals.AlephOneBounds
public import TopologyByExample.Forcing.Model.FunctionValues

/-!
# Simultaneous choice of suffix patterns

The extension by the remaining pattern adds no new countable tables.
Hence choices made for a countable family of dense requirements can
be covered by one condition in the filter.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureIteration

open TransitiveModel

namespace Plan

variable {V : Set ZFSet.{u}} [TransitiveModel V] {wide : Bool} {C : Plan V wide}
variable {i k f p q y s X N : ZFSet.{u}}

open CaptureEvents CapturePatterns CaptureStart

/-- One pattern in the filter meets all requirements in an old countable
family of persistent requirements, and can also cover a given support. -/
theorem Pattern.simultaneous (hs : C.Pattern i s) (hw : wide = true) (I : C.Iter f i)
    (hc : C.Sound f i) (hN : N ∈ V) (hcnt : IsCountableIn V N)
    (hx : X ∈ V) (hsub : X ⊆ C.κ \ i) (hxc : IsCountableIn V X)
    {R : ZFSet.{u} → ZFSet.{u} → Prop} (hr : Definable2 V R)
    (hm : ∀ n ∈ N, ∀ p q, p ⊆ q → R n p → R n q)
    (he : ∀ n ∈ N, ∃ y ∈ C.tails i, y ⊆ s ∧ R n y) :
    ∃ y ∈ C.tails i, y ⊆ s ∧ X ⊆ dom y ∧ ∀ n ∈ N, R n y := by
  have hH := hs.generic hw I.mem
  have h := (hc.stable hw I _ hH).1
  let W := genericExtension V (C.tails i) (C.follows i s)
  let : TransitiveModel W := transitiveModel_genericExtension hH
  have ht := C.tails_internal i I.mem
  let B := ZFSet.pairSep R N (C.tails i)
  have hb : B ∈ W := h.sub (pairSep_mem hr hN ht)
  let S := genericSet (C.sys.tail I.mem) (C.follows i s)
  have hS : S ∈ W := genericSet_mem_genericExtension _ hH.toIsFilter
  have hd : Definable2 W fun n y ↦ y ∈ S ∧ ZFSet.pair n y ∈ B := by zfdef
  obtain ⟨g, hg, hgg, hh⟩ := exists_selector_of_definable (h.sub hN) (h.sub ht) hd fun n hn ↦ by
    obtain ⟨y, hy, hys, hR⟩ := he n hn
    exact ⟨_, hy, (mem_genericSet hH.subset).mpr ⟨hy, hys⟩,
      pair_mem_pairSep.mpr ⟨hn, hy, hR⟩⟩
  have hgv := h.func hN (h.up hcnt) ht hg hgg
  have hr' {p} (hp : p ∈ ran g) : p ∈ C.tails i :=
    (ZFSet.pair_mem_prod.mp (hgg.1 (mem_ran.mp hp).choose_spec)).2
  have hcnt' : IsCountableIn V (support (ran g)) := by
    refine hasInjectionIn_dom_sUnion omega_mem (isCardinalIn_alephNatIn 0) (fun _ h ↦ h)
      (ran_mem hgv) (isCountableIn_ran hN hcnt hgv hgg) ?_
    exact fun _ h ↦ C.sys.countable (mem_onSet.mp (hr' h)).1
  have hsub' : support (ran g) ⊆ C.κ \ i := by
    intro k hk
    obtain ⟨_, hp, hk⟩ := mem_support.mp hk
    exact (mem_onSet.mp (hr' hp)).2 hk
  have hu := support_mem (ran_mem hgv)
  obtain ⟨y, hy, hys, hy'⟩ := hs.covers _ (union_mem hx hu)
    (fun _ h ↦ (ZFSet.mem_union.mp h).elim (fun h ↦ hsub h) (fun h ↦ hsub' h))
    (isCountableIn_union hx hu hxc hcnt')
  refine ⟨_, hy, hys, fun _ h ↦ hy' (ZFSet.mem_union.mpr (.inl h)), fun n hn ↦ ?_⟩
  have hgs := ((mem_genericSet hH.subset).mp (hh n hn).1).2
  refine hm n hn _ y (subset_of_dom_subset hs.fn hgs hys ?_)
    (pair_mem_pairSep.mp (hh n hn).2).2.2
  exact fun _ h ↦ hy' (ZFSet.mem_union.mpr (.inr (mem_support.mpr
    ⟨_, mem_ran.mpr ⟨n, pair_apply_mem (isFunction_of_isFunc hgg)
      ((dom_eq_of_isFunc hgg).symm ▸ hn)⟩, h⟩)))

end Plan

end TopologyByExample.Forcing.CaptureIteration
