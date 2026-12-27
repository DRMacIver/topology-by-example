/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Iteration.Basic.Segments
public import TopologyByExample.Forcing.Capture.Iteration.Pure.Seen
public import TopologyByExample.Forcing.Capture.Iteration.Pure.Spanning
public import TopologyByExample.Forcing.Capture.Iteration.Pure.Tasks

/-!
# Following a mixed continuation through one segment

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureIteration

open TransitiveModel

namespace Plan

variable {M : CTM.{u}} {wide : Bool} {C : Plan M.carrier wide} {R : Requirement.{u}}
variable {i j k ℓ f p q r a b u w s t T E F Z d δ n m A X Y W L y z v c : ZFSet.{u}}

open CaptureEvents CapturePatterns

namespace Route

variable {Q : C.Route f i δ T} {G : Set ZFSet.{u}}

/-- The simultaneous mixture makes all the comparisons on a selected segment. -/
theorem comparison (D : Q.Decisions t A) (S : Q.Choices t L) (hp : C.Valid δ p)
    (hg : guide p C.indices = restrict y δ)
    (hf : C.Fulfils f (restrict y δ) p (Q.Tasks t A L y))
    (hn : n ∈ Q.N) (hu : ZFSet.pair u w ∈ apply A n) (hw : w ⊆ y)
    (ha : At (Q.projected n) (ZFSet.pair u w) t) :
    ∀ k ∈ dom (pick L n u w), k ∉ Q.lo n → k ∈ dom (restrict p (Q.hi n)) ∧
      Test f k u (apply (restrict p (Q.hi n)) k) (apply (pick L n u w) k) := by
  intro k hk hk'
  obtain ⟨ha', -, hm, -⟩ := (S.valid n hn u w ha).spec hn
  have hv := (Q.stop n hn).mem_iff.mp ha'
  have hkj := hv.bound hk
  have hkδ := Q.upper n hn hkj
  have hki : Q.lo n ⊆ k :=
    (((Q.stop n hn).ord.mem hkj).mem_or_subset (Q.start n hn).ord).resolve_left hk'
  obtain ⟨hu', hw'⟩ := ZFSet.pair_mem_prod.mp ((D.row n hn).max.1.1 hu)
  obtain ⟨m, -, -, -, hkm, -⟩ := hv.parts hk
  have hkd : k ∈ dom (restrict y δ) := mem_dom.mpr
    ⟨m, pair_mem_restrict.mpr ⟨hw (hm.entry hkj hk' hkm), hkδ⟩⟩
  have hkp : k ∈ dom p := by rw [← hp.dom_eq, hg]; exact hkd
  rw [dom_restrict, apply_restrict hp.fn hkp hkj]
  refine ⟨ZFSet.mem_inter.mpr ⟨hkp, hkj⟩, (hf k hkd u
    (mem_pool.mpr (((Q.start n hn).mem_iff.mp hu').mono hki)) _ (hv.entry hk) ?_).1⟩
  exact ⟨n, hn, ZFSet.mem_sdiff.mpr ⟨hkj, hk'⟩, w, hw', hu, hw, ha, pair_apply_mem hv.fn hk⟩

/-- A selected piece puts its witness into the actual projected filter. -/
theorem witness_mem (D : Q.Decisions t A) (S : Q.Choices t L) (K : C.Iter f δ)
    (hG : IsGeneric K.poset G) (hp : p ∈ G)
    (hg : guide p C.indices = restrict y δ)
    (hf : C.Fulfils f (restrict y δ) p (Q.Tasks t A L y))
    (hn : n ∈ Q.N) (hu : ZFSet.pair u w ∈ apply A n) (hw : w ⊆ y)
    (ha : At (Q.projected n) (ZFSet.pair u w) t) (hug : u ∈ C.project (Q.lo n) G) :
    pick L n u w ∈ C.project (Q.hi n) G := by
  let I := Q.start n hn
  let J := Q.stop n hn
  have h := Q.upper n hn
  have h' := Q.segment n hn
  have hG' := K.project_generic J h hG
  have hu' : u ∈ C.project (Q.lo n) (C.project (Q.hi n) G) := by
    rw [C.project_project h']
    exact hug
  obtain ⟨ha', hl, -⟩ := (S.valid n hn u w ha).spec hn
  have hc := (J.project_generic I h' hG').upward hu' hl.mem_right hl
  exact J.mem_by_segment I hG' (J.mem_iff.mp ha')
    (comparison D S (K.mem_iff.mp (hG.subset hp)) hg hf hn hu hw ha)
    (K.cut_mem_project J h hG hp) hu' hc.2

/-- A family of projected truths passes to its requested events on actual prefixes. -/
def Advances (Q : C.Route f i δ T) (s t : ZFSet.{u}) (G : Set ZFSet.{u}) : Prop :=
  ∀ n, ∀ hn : n ∈ Q.N,
    (Q.start n hn).Seen s (Q.projected n) (C.project (Q.lo n) G) t →
    (Q.stop n hn).Seen s (Q.event n) (C.project (Q.hi n) G) t

/-- A mixture fulfilling all tasks advances simultaneous projected truths. -/
theorem advances (D : Q.Decisions t A) (S : Q.Choices t L) (K : C.Iter f δ)
    (hi : i ∈ M.carrier) (hs : IsFunction s) (hy : y ∈ C.tails i) (hys : y ⊆ s)
    (hd : ∀ n ∈ Q.N, Spans (ran (apply A n)) y)
    (hG : IsGeneric K.poset G) (hp : p ∈ G)
    (hg : guide p C.indices = restrict y δ)
    (hf : C.Fulfils f (restrict y δ) p (Q.Tasks t A L y)) :
    Q.Advances s t G := by
  rintro n hn ⟨v, hv, hv'⟩
  have h : Q.lo n ⊆ δ := fun _ h ↦ Q.upper n hn (Q.segment n hn h)
  have hG' := K.project_generic (Q.start n hn) h hG
  obtain ⟨u, hug, w, hu, hw⟩ := D.hit hi hy hn (hd n hn) hG'
  have hws : w ⊆ s := fun _ h ↦ hys (hw h)
  have ha := (D.row n hn).positive hs hv' (hG'.toIsFilter.compat hv hug) hu hws
  have hmem := witness_mem D S K hG hp hg hf hn hu hw ha hug
  obtain ⟨ha', -, -, hf'⟩ := (S.valid n hn u w ha).spec hn
  exact ⟨_, hmem, hf'.mono (.refl ha') hws⟩

end Route

end Plan

end TopologyByExample.Forcing.CaptureIteration
