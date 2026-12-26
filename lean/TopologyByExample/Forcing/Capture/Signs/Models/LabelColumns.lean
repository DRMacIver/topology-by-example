/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Models.ListGraph
public import TopologyByExample.Forcing.Capture.Signs.Models.CollectArrays
public import TopologyByExample.Forcing.Capture.Signs.Germs.BorelIntervals

/-!
# The individual columns of a coded array

Restrict an open graph to one configuration and test any value in
the pool. This is a canonical code for the corresponding variable,
independently of how the family of variables was obtained.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureIteration.Plan

open TransitiveModel ForcingPoset CaptureVertices CaptureEvents Capture.Trace CaptureSmall.Germ

variable {M : CTM.{u}} {wide : Bool} {C : Plan M.carrier wide}
  {o i j f δ Y E X S A u t n : ZFSet.{u}} {K : C.Iter f δ} {J : C.Iter f j}

/-- An internal bound for open codes over any augmented stage. -/
def eventSpace (C : Plan M.carrier wide) (S : ZFSet.{u}) :=
  powersetIn M.carrier (ZFSet.prod C.pairs S)

theorem eventSpace_mem (C : Plan M.carrier wide) (hs : S ∈ M.carrier) :
    C.eventSpace S ∈ M.carrier :=
  powersetIn_mem (prod_mem C.pairs_mem hs)

theorem Iter.in_eventSpace (J : C.Iter f j) (hs : S ∈ M.carrier)
    (h : Code J.augmented S A) : A ∈ C.eventSpace S := by
  refine (mem_powersetIn (prod_mem C.pairs_mem hs)).mpr ⟨h.mem, fun z hz ↦ ?_⟩
  obtain ⟨p, hp, t, ht, rfl⟩ := ZFSet.mem_prod.mp (h.sub hz)
  exact ZFSet.pair_mem_prod.mpr ⟨J.sub_pairs hp, ht⟩

namespace LabelPlan

variable (L : LabelPlan K o Y E)

/-- Open graph of the label at a fixed address. -/
def column (_L : LabelPlan K o Y E) (j A u : ZFSet.{u}) :=
  ZFSet.pairSep (fun p z ↦ At A p (ZFSet.pair u z)) (C.augmentedP j) (apply Y j)

theorem column_mem (hj : j ∈ M.carrier) (ha : A ∈ M.carrier) (hu : u ∈ M.carrier) :
    L.column j A u ∈ M.carrier :=
  pairSep_mem (by zfdef [def_at]) (C.augmentedP_internal _ hj) (apply_mem L.alphabets hj)

theorem def_column : Def4 M.carrier fun H j A u ↦ H = L.column j A u := by
  have hy := L.alphabets
  have h : Def4 M.carrier fun H j A u ↦ ∀ x ∈ M.carrier, x ∈ H ↔
      ∃ p ∈ C.augmentedP j, ∃ z ∈ apply Y j, x = ZFSet.pair p z ∧ At A p (ZFSet.pair u z) := by
    bookdef [C.augmentedP_def, C.augmentedP_internal, def_app, app_mem, def_at]
  unfold Def4 at h ⊢
  refine h.of_iff fun ρ hρ ↦ ?_
  change _ ↔ ρ 0 = L.column (ρ 1) (ρ 2) (ρ 3)
  rw [internal_ext (hρ 0) (L.column_mem (hρ 1) (hρ 2) (hρ 3))]
  exact forall₂_congr fun _ _ ↦ iff_congr Iff.rfl ZFSet.mem_pairSep.symm

/-- The column is a realization of the specified entry. -/
theorem realizes_column (h : ArrayCode J.augmented X S (apply Y j) A)
    (hs : S ∈ M.carrier) (ht : t ∈ S) (hn : n ∈ ZFSet.omega) {a : Variable Y J}
    (he : ∀ y : J.augmented.Generics, a.eval y = atLetter (eval S A y.val) t n) :
    a.Realizes (L.column j A (ZFSet.pair t n)) := by
  have hu := pair_mem (trans hs ht) (trans (omega_mem (M := M.carrier)) hn)
  have hc : Code J.augmented (apply Y j) (L.column j A (ZFSet.pair t n)) := by
    have ha := h.code.mem
    exact .of_pred (L.alphabet J) (by zfdef [def_at]) (fun _ _ _ _ hl _ _ ↦ h.code.down hl)
  refine ⟨hc, fun y z ↦ ?_⟩
  by_cases hz : z ∈ apply Y j
  · rw [he y, ← (h.array y).at_iff ht hn]
    refine Iff.trans ?_ h.code.eval_iff.symm
    exact exists_congr fun p ↦ and_congr_right fun hp ↦ Filling.pair_mem_pairSep.trans
      ((and_iff_right (y.property.subset hp)).trans (and_iff_right hz))
  exact iff_of_false (fun ⟨_, _, h⟩ ↦ hz (hc.parts h).2) (fun h ↦ hz (h ▸ a.mem y))

end LabelPlan

end TopologyByExample.Forcing.CaptureIteration.Plan
