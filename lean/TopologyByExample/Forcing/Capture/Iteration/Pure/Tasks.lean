/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Iteration.Basic.MixGuide
public import TopologyByExample.Forcing.Capture.Iteration.Basic.Projection
public import TopologyByExample.Forcing.Capture.Iteration.Pure.Choice
public import TopologyByExample.Forcing.Capture.Iteration.Pure.ProjectedDecision

/-!
# Mixing instructions for the chosen continuations

A positive piece of a projected antichain contributes its chosen entries
on its own segment. Choices on a common guide obey the consistency condition
needed for simultaneous mixing.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureIteration

open TransitiveModel

namespace Plan

variable {M : CTM.{u}} {wide : Bool} {C : Plan M.carrier wide} {R : Requirement.{u}}
variable {i j k ℓ f p q r a b u w s t T E F Z d δ n m A X Y W L y z v c e e' : ZFSet.{u}}

open CaptureEvents CapturePatterns

namespace Route

/-- At a coordinate in the segment, place the corresponding entry of the selected
witness under the prefix of each positive piece whose pattern lies in `y`. -/
def Tasks (Q : C.Route f i δ T) (t A L y k u e : ZFSet.{u}) :=
  ∃ n ∈ Q.N, k ∈ Q.hi n \ Q.lo n ∧ ∃ w ∈ C.tails (Q.lo n),
    ZFSet.pair u w ∈ apply A n ∧ w ⊆ y ∧ At (Q.projected n) (ZFSet.pair u w) t ∧
      ZFSet.pair k e ∈ pick L n u w

variable {Q : C.Route f i δ T}

/-- The instructions are internal. -/
theorem tasks_def (D : Q.Decisions t A) (S : Q.Choices t L) (hf : f ∈ M.carrier)
    (hT : T ∈ M.carrier) (ht : t ∈ T) (hy : y ∈ M.carrier) :
    Definable3 M.carrier (Q.Tasks t A L y) := by
  have hN := Q.index
  have hL := S.mem
  have hA := D.mem
  have ht' := trans hT ht
  unfold Tasks pick
  zfdef [Q.lo_def, Q.lo_mem, Q.hi_def, Q.hi_mem, Q.projected_def hf hT, Q.projected_mem hf hT,
    C.tails_def, C.tails_internal, def_at, apply_def (V := M.carrier),
    apply_internal (V := M.carrier), diff_def (V := M.carrier), diff_internal (V := M.carrier)]

/-- All requested entries agree with the guide. -/
theorem Tasks.label (h : Q.Tasks t A L y k u e) (S : Q.Choices t L) (hy : IsFunction y)
    (hm : ZFSet.pair k m ∈ y) : ∃ ξ ∈ aleph1In M.carrier, e = ZFSet.pair m ξ := by
  obtain ⟨n, hn, hk, w, -, -, hw, ha, he⟩ := h
  obtain ⟨hp, -, hg, -⟩ := (S.valid n hn u w ha).spec hn
  have hv := (Q.stop n hn).mem_iff.mp hp
  obtain ⟨b, -, ξ, hξ, hkm, hb⟩ := hv.parts (mem_dom.mpr ⟨_, he⟩)
  have h' := hy.2 k b m (hw (hg (pair_mem_restrict.mpr ⟨hkm, hk⟩))) hm
  exact ⟨ξ, hξ, h' ▸ (apply_eq_of_mem hv.fn he).symm.trans hb⟩

/-- Compatible prefixes cannot request different entries at the same coordinate. -/
theorem Tasks.unique (h : Q.Tasks t A L y k u e) (h' : Q.Tasks t A L y k v e')
    (D : Q.Decisions t A) (S : Q.Choices t L) (hy : IsFunction y)
    (K : C.Iter f k) (hc : K.poset.Compat u v) : e = e' := by
  obtain ⟨n, hn, hk, w, -, hu, hw, ha, he⟩ := h
  obtain ⟨m, hm, hk', z, -, hv, hz, -, he'⟩ := h'
  obtain rfl := Q.apart n hn m hm k hk hk'
  have I := Q.start n hn
  have hu' := I.mem_iff.mp (ZFSet.pair_mem_prod.mp ((D.row n hn).max.1.1 hu)).1
  have hv' := I.mem_iff.mp (ZFSet.pair_mem_prod.mp ((D.row n hn).max.1.1 hv)).1
  obtain hpair := (D.row n hn).unique hy hu hv hw hz (K.compat_of_lift I hu' hv' hc)
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpair
  exact ((Q.stop n hn).mem_iff.mp ((S.valid n hn u w ha).spec hn).1).fn.2 k e e' he he'

/-- Chosen entries can be mixed along the entire common pattern. -/
theorem instructions (D : Q.Decisions t A) (S : Q.Choices t L) (K : C.Iter f δ)
    (hT : T ∈ M.carrier) (ht : t ∈ T) (hy : y ∈ C.tails i) :
    Instructions K (restrict y δ) (Q.Tasks t A L y) := by
  have hy' := (mem_onSet.mp hy).1
  have hf := C.sys.function hy'
  refine ⟨tasks_def D S K.book hT ht (C.sys.internal hy'), ?_, ?_⟩
  · exact fun _ _ h _ _ _ _ he ↦ he.label S hf (pair_mem_restrict.mp h).1
  exact fun k hk _ _ _ _ _ hc _ _ _ _ h h' ↦ h.unique h' D S hf (K.stage k hk) hc

end Route

end Plan

end TopologyByExample.Forcing.CaptureIteration
