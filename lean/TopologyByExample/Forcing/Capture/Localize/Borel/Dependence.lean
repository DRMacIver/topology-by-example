/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Iteration.Basic.Splice
public import TopologyByExample.Forcing.Capture.Iteration.Pure.Augment
public import TopologyByExample.Forcing.Capture.Iteration.Pure.Limit
public import TopologyByExample.Forcing.Capture.Localize.Recurrence.Solution

/-!
# Dependence on an initial segment

A parameterised event can depend on uncountably many Boolean values.
We record the stronger fact that one initial segment suffices for all
of them, as soon as the segment contains a suitable countable set.
The unused pattern factor is retained throughout.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureBorel

open TransitiveModel CaptureTraces

open CaptureIteration CaptureIteration.Plan CaptureEvents CapturePatterns CaptureRecurrence

variable {M : CTM.{u}} {C : Plan M.carrier} {R : Requirement.{u}}
  {i j k δ f p q r a b u w s t T E F Z d n m A D X Y W L y z v c x U : ZFSet.{u}}
  {G H : Set ZFSet.{u}} {K : C.Iter f δ} {I : C.Iter f i}

/-- At every cut covering the support, one may discard the rest of
the iteration component of a forcing pair. -/
def Depends (K : C.Iter f δ) (T E U : ZFSet.{u}) : Prop :=
  ∀ j ∈ δ, U ⊆ j → ∀ p ∈ K.poset.P, ∀ b ∈ (C.sys.tail K.mem).P, ∀ t ∈ T,
    CaptureEvents.Forces K.augmented E (ZFSet.pair p b) t →
    CaptureEvents.Forces K.augmented E (ZFSet.pair (restrict p j) b) t

/-- The choice of support is first-order. -/
theorem def_depends (K : C.Iter f δ) (ht : T ∈ M.carrier) :
    Definable2 M.carrier (Depends K T) := by
  have hδ := K.mem
  have hp := K.poset.P_mem
  have hb := (C.sys.tail K.mem).P_mem
  unfold Depends
  zfdef [def_forces K.augmented]

/-- Two projected conditions have a common extension whenever one
extends the projection of the other. Restore the first tail, and
keep track of the relation between the two projections. -/
theorem restore (K : C.Iter f δ) (hj : j ∈ δ) (hp : p ∈ K.poset.P)
    (h : K.augmented.Le (ZFSet.pair q w) (ZFSet.pair (restrict p j) b)) :
    ∃ a, K.augmented.Le (ZFSet.pair a w) (ZFSet.pair p b) ∧
      restrict a j = restrict q j := by
  have J := K.stage _ hj
  have hs := K.ord.isTransitive _ hj
  obtain ⟨hl, hw⟩ := prodPoset_le_iff.mp h
  have hq := K.cut_le J hl
  rw [restrict_twice (fun _ h ↦ h)] at hq
  exact ⟨_, prodPoset_le_iff.mpr
    ⟨K.splice_le J hs (K.mem_iff.mp hp) hq, hw⟩, splice_cut (J.mem_iff.mp hq.mem_left)⟩

/-- The order of the projections is preserved. -/
theorem cut_comparison (K : C.Iter f δ) (hj : j ∈ δ)
    (h : K.augmented.Le (ZFSet.pair q w) (ZFSet.pair p b)) :
    K.augmented.Le (ZFSet.pair (restrict q j) w) (ZFSet.pair (restrict p j) b) := by
  obtain ⟨hl, hw⟩ := prodPoset_le_iff.mp h
  have J := K.stage _ hj
  exact prodPoset_le_iff.mpr ⟨K.lift_le J (K.ord.isTransitive _ hj) (K.cut_le J hl), hw⟩

/-- Every pair extends its projection. -/
theorem cut_weaker (K : C.Iter f δ) (hj : j ∈ δ)
    (hp : p ∈ K.poset.P) (hb : b ∈ (C.sys.tail K.mem).P) :
    K.augmented.Le (ZFSet.pair p b) (ZFSet.pair (restrict p j) b) :=
  prodPoset_le_iff.mpr ⟨K.le_cut (K.stage _ hj) (K.ord.isTransitive _ hj)
    (K.mem_iff.mp hp), (C.sys.tail K.mem).le_refl _ hb⟩

/-- Projecting all direct witnesses suffices to project every forcing pair. -/
theorem depends_of_at (K : C.Iter f δ)
    (h : ∀ j ∈ δ, U ⊆ j → ∀ p ∈ K.poset.P, ∀ b ∈ (C.sys.tail K.mem).P, ∀ t ∈ T,
      At E (ZFSet.pair p b) t →
      CaptureEvents.Forces K.augmented E (ZFSet.pair (restrict p j) b) t) :
    Depends K T E U := by
  intro j hj hu p hp b _ t ht hf z hz hl
  obtain ⟨q, hq, w, hw, rfl⟩ := ZFSet.mem_prod.mp hz
  obtain ⟨a, ha, he⟩ := restore K hj hp hl
  obtain ⟨r, hr, hra, ha'⟩ := hf _ ha.mem_left ha
  obtain ⟨v, hv, y, hy, rfl⟩ := ZFSet.mem_prod.mp hr
  have hc := cut_comparison K hj hra
  rw [he] at hc
  obtain ⟨u, hul, hu'⟩ := restore K hj hq hc
  rw [restrict_twice (fun _ h ↦ h)] at hu'
  obtain ⟨r, hr, hru, hr'⟩ := h j hj hu v hv y hy t ht ha' _ hul.mem_left
    (by rw [← hu']; exact cut_weaker K hj (ZFSet.pair_mem_prod.mp hul.mem_left).1 hy)
  exact ⟨_, hr, hru.trans hul, hr'⟩

/-- Refutation also projects at a cut containing the support. -/
theorem Depends.refutes (h : Depends K T E U) (hj : j ∈ δ) (hu : U ⊆ j)
    (hp : p ∈ K.poset.P) (ht : t ∈ T) (he : Code K.augmented T E)
    (hf : Refutes K.augmented E (ZFSet.pair p b) t) :
    Refutes K.augmented E (ZFSet.pair (restrict p j) b) t := by
  intro z hz hl ha
  obtain ⟨q, hq, w, hw, rfl⟩ := ZFSet.mem_prod.mp hz
  obtain ⟨a, ha', he'⟩ := restore K hj hp hl
  have hv := h j hj hu q hq w hw t ht (he.forces ha)
  rw [← he'] at hv
  have hc := cut_weaker K hj (ZFSet.pair_mem_prod.mp ha'.mem_left).1 hw
  obtain ⟨r, hr, hrl, hr'⟩ := hv _ hc.mem_left hc
  exact hf _ hr (hrl.trans ha') hr'

end TopologyByExample.Forcing.CaptureBorel
