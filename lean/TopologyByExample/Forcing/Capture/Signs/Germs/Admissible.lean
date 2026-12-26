/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Germs.Plan
public import TopologyByExample.Forcing.Capture.Frame.Events.GraphCodes

/-!
# Testing codes uniformly on all augmented orders

Both the graph test and equality of represented variables have a
definition with the cut as a free argument. Disjointness of different
columns on a common condition suffices for the equality test.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureIteration.Plan.LabelPlan

open TransitiveModel ForcingPoset CaptureEvents

variable {M : CTM.{u}} {wide : Bool} {C : Plan M.carrier wide}
  {o i f δ Y E A B : ZFSet.{u}} {K : C.Iter f δ}
  (L : LabelPlan K o Y E)

include L in
/-- The alphabets at actual cuts belong to the model. -/
theorem alphabet (I : C.Iter f i) : apply Y i ∈ M.carrier :=
  apply_mem L.alphabets I.mem

/-- No condition assigns different labels to the two codes. -/
def Agree (_L : LabelPlan K o Y E) (i A B : ZFSet.{u}) : Prop :=
  ∀ p ∈ C.augmentedP i, ∀ t ∈ apply Y i, ∀ r ∈ apply Y i, At A p t → At B p r → t = r

theorem def_agree : Definable3 M.carrier L.Agree := by
  have hy := L.alphabets
  unfold Agree
  zfdef [C.augmentedP_def, C.augmentedP_internal, apply_def (V := M.carrier),
    apply_internal (V := M.carrier), def_at]

theorem agree_iff {I : C.Iter f i} {a b : Variable Y I} (ha : a.Realizes A) (hb : b.Realizes B) :
    L.Agree i A B ↔ ∀ x, a.eval x = b.eval x := by
  constructor
  · intro h x
    obtain ⟨p, hp, hpa⟩ := (ha.iff x _).mpr rfl
    obtain ⟨q, hq, hqp, hqb⟩ := hb.code.meet x.property.toIsFilter hp ((hb.iff x _).mpr rfl)
    exact h _ (x.property.subset hq) _ (a.mem x) _ (b.mem x) (ha.code.down hqp hpa) hqb
  intro h p hp t _ r _ ht hr
  obtain ⟨G, hg, hpg⟩ := exists_generic M I.augmented hp
  let x : I.augmented.Generics := ⟨G, hg⟩
  exact ((ha.iff x _).mp ⟨_, hpg, ht⟩).symm.trans ((h x).trans
    ((hb.iff x _).mp ⟨_, hpg, hr⟩))

/-- The uniform version of the graph test. -/
def Valid (i A : ZFSet.{u}) : Prop :=
  (∀ z ∈ A, ∃ p ∈ C.augmentedP i, ∃ t ∈ apply Y i, z = ZFSet.pair p t) ∧
    (∀ p ∈ C.augmentedP i, ∀ q ∈ C.augmentedP i, ∀ t ∈ apply Y i,
      C.AugLe f i q p → At A p t → At A q t) ∧
    (∀ p ∈ C.augmentedP i, ∃ q ∈ C.augmentedP i, C.AugLe f i q p ∧ ∃ t ∈ apply Y i, At A q t) ∧
    L.Agree i A A

theorem def_valid : Definable2 M.carrier L.Valid := by
  have hy := L.alphabets
  unfold Valid
  zfdef [C.augmentedP_def, C.augmentedP_internal, apply_def (V := M.carrier),
    apply_internal (V := M.carrier), C.augLe_def K.book, def_at, L.def_agree]

theorem valid_iff (I : C.Iter f i) (ha : A ∈ M.carrier) :
    L.Valid i A ↔ ∃ a : Variable Y I, a.Realizes A := by
  rw [← ElementName.graph_iff (L.alphabet I)]
  unfold Valid
  simp only [I.augLe_iff]
  constructor
  · rintro ⟨hs, hd, he, hu⟩
    have hsub : A ⊆ ZFSet.prod I.augmented.P (apply Y i) :=
      fun z hz ↦ ZFSet.mem_prod.mpr (hs z hz)
    exact ⟨⟨ha, hsub, fun _ _ _ h he ↦ hd _ h.mem_right _ h.mem_left _
      (ZFSet.pair_mem_prod.mp (hsub he)).2 h he⟩, he, hu⟩
  rintro ⟨hc, he, hu⟩
  exact ⟨fun _ h ↦ ZFSet.mem_prod.mp (hc.sub h), fun _ _ _ _ _ _ h ↦ hc.down h, he, hu⟩

end TopologyByExample.Forcing.CaptureIteration.Plan.LabelPlan
