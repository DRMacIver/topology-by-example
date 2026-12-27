/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Iteration.Pure.Matches
public import TopologyByExample.Forcing.Capture.Iteration.Pure.Route

/-!
# Choosing a matching continuation on every positive piece

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureIteration

open TransitiveModel

namespace Plan

variable {V : Set ZFSet.{u}} [TransitiveModel V] {wide : Bool} {C : Plan V wide}
variable {i j k ℓ f p q r a b u w s t T E F Z d δ n m A X Y W L y z v c : ZFSet.{u}}

open CaptureEvents CapturePatterns

namespace Route

/-- The witness chosen for a specified pair and index. -/
def pick (L n u w : ZFSet.{u}) := apply L (ZFSet.pair n (ZFSet.pair u w))

/-- The required properties of the prefix component of a matching witness. -/
def Selects (Q : C.Route f i δ T) (t n u w a : ZFSet.{u}) :=
  a ∈ C.pool (Q.hi n) ∧ ∃ b ∈ C.tails (Q.hi n),
    C.AugForces f (Q.hi n) (Q.event n) (ZFSet.pair a b) t ∧
    ZFSet.pair u (restrict a (Q.lo n)) ∈ C.rel f (Q.lo n) ∧ b ⊆ w ∧
    Matches (Q.lo n) (Q.hi n) w a C.indices

variable {Q : C.Route f i δ T}

/-- The predicate for choosing a witness is uniform in the segment and piece. -/
theorem selects_def (Q : C.Route f i δ T) (hf : f ∈ V) (ht : t ∈ V) :
    Def4 V (Q.Selects t) := by
  unfold Selects Matches
  bookdef [Q.lo_def, Q.lo_mem, Q.hi_def, Q.hi_mem, Q.event_def, Q.event_mem, C.pool_def,
    C.pool_internal, C.tails_def, C.tails_internal, C.augForces_def hf,
    C.rel_def, C.rel_internal, diff_def (V := V), diff_internal (V := V),
    guideOn_def C.indices_mem, guideOn_internal C.indices_mem]

/-- A chosen witness has the specified support and comparison properties. -/
theorem Selects.spec (h : Q.Selects t n u w a) (hn : n ∈ Q.N) :
    a ∈ (Q.stop n hn).poset.P ∧
    (Q.start n hn).poset.Le u (restrict a (Q.lo n)) ∧
    Matches (Q.lo n) (Q.hi n) w a C.indices ∧ (Q.stop n hn).Supported w (Q.event n) a t := by
  obtain ⟨ha, b, hb, hf, hl, hw, hm⟩ := h
  exact ⟨ha, hl, hm, b, hb, hw, (Q.stop n hn).augForces_iff.mp hf⟩

/-- One table of choices for all the projections. -/
structure Choices (Q : C.Route f i δ T) (t L : ZFSet.{u}) : Prop where
  mem : L ∈ V
  valid : ∀ n ∈ Q.N, ∀ u w, At (Q.projected n) (ZFSet.pair u w) t →
    Q.Selects t n u w (pick L n u w)

/-- Make all the choices in the ground model. -/
theorem choices (Q : C.Route f i δ T) (hf : f ∈ V) (hT : T ∈ V) (ht : t ∈ T) :
    ∃ L, Q.Choices t L := by
  let Good (z a : ZFSet.{u}) := ∃ n ∈ Q.N, ∃ u ∈ C.reservoir, ∃ w ∈ patterns V C.κ C.B wide,
    z = ZFSet.pair n (ZFSet.pair u w) ∧
      (At (Q.projected n) (ZFSet.pair u w) t → Q.Selects t n u w a)
  have hN := Q.index
  have hr := C.reservoir_mem
  have hp := patterns_mem C.sys.coords C.sys.mem wide
  have ht' := trans hT ht
  have hd : Definable2 V Good := by
    unfold Good
    bookdef [Q.projected_def hf hT, Q.projected_mem hf hT, def_at, Q.selects_def hf ht']
  have h (z) (hz : z ∈ ZFSet.prod Q.N C.pairs) : ∃ a ∈ C.reservoir, Good z a := by
    obtain ⟨n, hn, p, hp, rfl⟩ := ZFSet.mem_prod.mp hz
    obtain ⟨u, hu, w, hw, rfl⟩ := ZFSet.mem_prod.mp hp
    by_cases h : At (Q.projected n) (ZFSet.pair u w) t
    · have h' := ((Q.projected_code hT hn).parts h).1
      obtain ⟨a, ha, b, hb, hf, hl, hw', hm⟩ :=
        ((Q.start n hn).at_rho (Q.stop n hn) h' ht).mp h
      have ha' : a ∈ C.pool (Q.hi n) := ha
      exact ⟨a, ZFSet.sep_subset ha', n, hn, u, hu, w, hw, rfl,
        fun _ ↦ ⟨ha, b, hb, (Q.stop n hn).augForces_iff.mpr hf, hl, hw', hm⟩⟩
    exact ⟨u, hu, n, hn, u, hu, w, hw, rfl, fun he ↦ (h he).elim⟩
  obtain ⟨L, hL, -, h⟩ := exists_selector_of_definable (prod_mem hN C.pairs_mem) hr hd h
  refine ⟨L, hL, fun n hn u w he ↦ ?_⟩
  have hp := (Q.start n hn).sub_pairs ((Q.projected_code hT hn).parts he).1
  obtain ⟨m, -, v, -, z, -, hpair, hc⟩ := h _ (ZFSet.pair_mem_prod.mpr ⟨hn, hp⟩)
  obtain ⟨rfl, hv⟩ := ZFSet.pair_inj.mp hpair
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hv
  exact hc he

end Route

end Plan

end TopologyByExample.Forcing.CaptureIteration
