/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Patterns.Fixed
public import TopologyByExample.Forcing.Capture.Iteration.Schedule.Stage
import TopologyByExample.Forcing.Boolean.ChainCondition
import TopologyByExample.Forcing.Capture.Frame.Patterns.Joint
import TopologyByExample.Forcing.Capture.Frame.Start.FixedAfter
import TopologyByExample.Forcing.Capture.Iteration.Basic.Size

/-!
# An iteration in a larger model with the same countable sets

Let `W` be a larger model in which every countable subset of a set of `V` belongs to `V`. A plan
in `V` is one in `W` (`Plan.lift`), with the same conditions (`Plan.pool_lift`), and an iteration
along the plan is one in `W` (`Iter.lift`), with the same poset (`Iter.poset_lift`).

If the poset has the countable chain condition in `W`, then its extensions of the two models, by
a whole generic filter or by an earlier part of it, again have the same countable subsets of the
sets of the smaller one (`Iter.lift_fixed`, `Iter.before_fixed`).

This file was written by Gemini (Google's AI model) and Claude (Anthropic's AI model) working
under the direction of David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.CaptureIteration.Plan

open TransitiveModel CapturePatterns CaptureStart

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W] {wide : Bool}
variable {f i j p : ZFSet.{u}}

/-- A plan is one in any larger model with the same countable sets. -/
def lift (h : FixedCounts V W) (C : Plan V wide) : Plan W wide where
  κ := C.κ
  B := C.B
  sys := C.sys.lift h
  ord := C.ord

/-- The two models have the same letters. -/
theorem letters_fixed (h : FixedCounts V W) : letters W wide = letters V wide := by
  cases wide <;> [rfl; exact h.aleph1]

/-- The two models have the same entries. -/
theorem entries_fixed (h : FixedCounts V W) : entries W wide = entries V wide := by
  rw [entries, entries, letters_fixed h, h.aleph1]

variable (h : FixedCounts V W) (C : Plan V wide)

/-- The two plans have the same conditions. -/
theorem pool_lift : (C.lift h).pool i = C.pool i := by
  have hs : ∀ p, (guide p (letters W wide) ∈ patterns W C.κ C.B wide ↔
      guide p (letters V wide) ∈ patterns V C.κ C.B wide) := fun p ↦ by
    rw [same_patterns h C.sys, letters_fixed h]
  ext p
  rw [mem_pool, mem_pool]
  constructor
  · intro hp
    have hm := h.old _ (prod_mem C.sys.coords (entries_mem wide)) p hp.mem
      (entries_fixed h ▸ hp.sub) hp.graph_countable
    exact ⟨hm, entries_fixed h ▸ hp.sub, hp.fn, hp.bound, (hs p).mp hp.pattern⟩
  · exact fun hp ↦ ⟨h.sub hp.mem, (entries_fixed h).symm ▸ hp.sub, hp.fn, hp.bound,
      (hs p).mpr hp.pattern⟩

/-- The two plans have the same conditions. -/
theorem valid_lift : (C.lift h).Valid i p ↔ C.Valid i p := by
  rw [← mem_pool, ← mem_pool, pool_lift]

variable {h C}

/-- An iteration along a plan is one in the larger model. -/
theorem Iter.lift (h : FixedCounts V W) (I : C.Iter f i) : (C.lift h).Iter f i := by
  have he := entries_fixed (wide := wide) h
  refine ⟨h.sub I.mem, I.ord, I.sub, h.sub I.book, I.fn, I.domain, fun j hj ↦ ?_⟩
  have L := I.laws j hj
  refine ⟨fun u e hu ha ↦ L.refl ((valid_lift h C).mp hu) (he ▸ ha),
    fun u e₁ e₂ e₃ hu ha hb hc ↦
      L.trans ((valid_lift h C).mp hu) (he ▸ ha) (he ▸ hb) (he ▸ hc),
    fun u v e₁ e₂ hu hv huv ha hb ↦
      L.mono ((valid_lift h C).mp hu) ((valid_lift h C).mp hv) huv (he ▸ ha) (he ▸ hb),
    fun n ξ η hn hξ hη ↦ ?_⟩
  have hn' : n ∈ letters V wide := letters_fixed h ▸ (show n ∈ letters W wide from hn)
  obtain ⟨ζ, hζ, hh⟩ := L.meet hn' (h.aleph1 ▸ hξ) (h.aleph1 ▸ hη)
  exact ⟨ζ, h.aleph1.symm ▸ hζ, fun u hu ↦ hh u (pool_lift h C ▸ hu)⟩

/-- The iteration has the same poset in the larger model. -/
theorem Iter.poset_lift (h : FixedCounts V W) (I : C.Iter f i) :
    (I.lift h).poset = I.poset.lift h.sub := by
  have hP : (C.lift h).pool i = C.pool i := pool_lift h C
  have hL : (C.lift h).rel f i = C.rel f i := by
    change ZFSet.pairSep (Extends f) ((C.lift h).pool i) ((C.lift h).pool i) =
      ZFSet.pairSep (Extends f) (C.pool i) (C.pool i)
    rw [hP]
  simp only [Iter.poset, ForcingPoset.lift, hP, hL]

end Plan

namespace Plan.Iter

open TransitiveModel CapturePatterns CaptureStart

variable {M N : CTM.{u}} {wide : Bool} {C : Plan M.carrier wide} {f i j : ZFSet.{u}}
  {h : FixedCounts M.carrier N.carrier} {G : Set ZFSet.{u}} (I : C.Iter f i)

/-- A generic filter over the larger model is one over the smaller model. -/
theorem generic_of_lift (hG : IsGeneric (I.lift h).poset G) : IsGeneric I.poset G := by
  rw [I.poset_lift h] at hG
  exact IsGeneric.of_lift hG

variable (hc : HasCCC N.carrier (I.lift h).poset) (hG : IsGeneric (I.lift h).poset G)
  (hG' : IsGeneric I.poset G)
include hc

/-- The two extensions have the same countable sets if the poset has the countable chain
condition in the larger model. -/
theorem lift_fixed : FixedCounts (M.extend _ hG').carrier (N.extend _ hG).carrier := by
  have key : ∀ P : ForcingPoset N.carrier, P = I.poset.lift h.sub → HasCCC N.carrier P →
      ∀ hP : IsGeneric P G, FixedCounts (M.extend _ hG').carrier (N.extend P hP).carrier := by
    rintro _ rfl hc hP
    exact h.after_ccc hc hP
  exact key _ (I.poset_lift h) hc hG

omit hc in
/-- The two extensions by an earlier part of the generic filter also have the same countable
sets. -/
theorem before_fixed {C : Plan M.carrier} (I : C.Iter f i)
    (hc : HasCCC N.carrier (I.lift h).poset) (hG : IsGeneric (I.lift h).poset G)
    (hG' : IsGeneric I.poset G) (hj : j ∈ i) :
    FixedCounts (I.before hG' hj).carrier ((I.lift h).before hG hj).carrier := by
  have hs := I.ord.isTransitive j hj
  have hc' := ((I.lift h).inclusion ((I.stage j hj).lift h) hs).hasCCC hc
  have hg := (I.lift h).project_generic ((I.stage j hj).lift h) hs hG
  have hg' := I.project_generic (I.stage j hj) hs hG'
  have key : ∀ K, C.project j G = K → ∀ hK : IsGeneric ((I.stage j hj).lift h).poset K,
      FixedCounts (I.before hG' hj).carrier (N.extend _ hK).carrier := by
    rintro _ rfl hK
    exact (I.stage j hj).lift_fixed hc' hK hg'
  exact key _ (by simp only [project, pool_lift]) hg

end Plan.Iter

end TopologyByExample.Forcing.CaptureIteration
