/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Iteration.Wide.Coverage
public import TopologyByExample.Forcing.Capture.Iteration.Wide.ProjectThin

/-!
# The chain condition at limits

A pattern at a cut bounds the part of an antichain agreeing with it by
one old countable set. The countable family of suffix patterns covers
all antichain elements. This works at limits of arbitrary cofinality.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWide

open TransitiveModel

open CapturePatterns

variable {M : CTM.{u}} {G H H' : Set ZFSet.{u}}
variable {i j k f g p q r s t A X Y B E D Z : ZFSet.{u}}

open CaptureIteration CaptureStart

variable {C : Plan M.carrier true} {I : C.Iter f i} {J : C.Iter f j}

open TreePoset (ctbl ctbl_mem mem_ctbl)

/-- One member of the generic filter suffices to bound the matching part. -/
theorem project_bound (I : C.Iter f i) (J : C.Iter f j) (h : j ⊆ i)
    (hj : Safe J) (hH : IsGeneric (C.sys.tail J.mem) H)
    (ha : A ∈ M.carrier) (ht : I.poset.IsAntichain A) :
    ∃ t ∈ H, ∃ B ∈ ctbl M.carrier A, ∀ p ∈ A, Agree (guide p C.indices) t → p ∈ B := by
  obtain ⟨B, hb, hba, hbc, hh⟩ := project_thin I J h hj hH ha ht
  have he := sdiff_mem C.sys.coords J.mem
  have hd : Definable1 M.carrier fun t ↦
      ∀ p ∈ A, restrict (guide p C.indices) (C.κ \ j) ⊆ t → p ∈ B := by
    zfdef [guideOn_def C.indices_mem, guideOn_internal C.indices_mem]
  obtain ⟨t, ht', h⟩ := eventually_below hH hd fun t ht' p hp hp' ↦ hh p hp (by
    intro k a b ha hb
    have hk := (ZFSet.pair_mem_prod.mp
      ((System.total_func hH fun _ h ↦ (ZFSet.mem_sdiff.mp h).1).1 hb)).1
    exact (System.total_function hH).2 k a b
      (System.sub_total hH ht' (hp' (pair_mem_restrict.mpr ⟨ha, hk⟩))) hb)
  refine ⟨t, ht', B, (mem_ctbl ha).mpr ⟨hb, hba, hbc⟩, fun p hp hpt ↦ ?_⟩
  have hs := System.restriction he ((I.mem_iff.mp (ht.1 hp)).guide_mem I.mem)
  have hc := (System.compat_iff hs (hH.subset ht')).mpr
    (fun _ _ _ ha ↦ hpt _ _ _ (pair_mem_restrict.mp ha).1)
  obtain ⟨u, hu, hus, hut⟩ := hc
  exact h u hu hut p hp (System.le_iff.mp hus).2.2

/-- An antichain at the limit of a chain of safe prefixes is countable. -/
theorem limit_ccc (I : C.Iter f i) (h0 : ∅ ∈ i) (hl : ∀ k ∈ i, insert k k ∈ i)
    (hs : ∀ j, ∀ h : j ∈ i, Safe (I.stage j h)) : HasCCC M.carrier I.poset := by
  intro A ha ht
  let D (t B : ZFSet.{u}) := ∀ p ∈ A, Agree (guide p C.indices) t → p ∈ B
  have hd : Definable2 M.carrier D := by
    unfold D
    zfdef [agree_def (V := M.carrier), guideOn_def C.indices_mem, guideOn_internal C.indices_mem]
  have hb := ctbl_mem ha
  have hr : Definable2 M.carrier fun _ t ↦ ∃ B ∈ ctbl M.carrier A, D t B := by zfdef [hd]
  obtain ⟨X, F, hx⟩ := coverage I h0 hl (hs _ h0).prepared hr fun j hj _ hH ↦
    project_bound I (I.stage j hj) (I.ord.isTransitive j hj) (hs _ hj) hH ha ht
  have hm := hx.mem
  have he : Definable2 M.carrier fun j B ↦ D (apply F j) B := by
    zfdef [hd, apply_def (V := M.carrier), apply_internal (V := M.carrier)]
  obtain ⟨g, hg, hgg, hh⟩ := exists_selector_of_definable hx.cuts hb he hx.good
  have hc := isCountableIn_sUnion_of_isCountableIn (ran_mem hg)
    (values_countable hx.cuts hx.count hg hgg)
    (fun B h ↦ ((mem_ctbl ha).mp (ZFSet.pair_mem_prod.mp
      (hgg.1 (mem_ran.mp h).choose_spec)).2).2.2)
  refine isCountableIn_of_subset ha (sUnion_mem (ran_mem hg)) ?_ hc
  intro p hp
  have h := I.mem_iff.mp (ht.1 hp)
  obtain ⟨j, hj, hag⟩ := hx.cover _ h.pattern (h.dom_eq.symm ▸ h.bound)
  exact ZFSet.mem_sUnion.mpr ⟨_, mem_ran.mpr ⟨_, pair_apply_mem (isFunction_of_isFunc hgg)
    ((dom_eq_of_isFunc hgg).symm ▸ hj)⟩, hh _ hj _ hp hag⟩

end TopologyByExample.Forcing.CaptureWide
