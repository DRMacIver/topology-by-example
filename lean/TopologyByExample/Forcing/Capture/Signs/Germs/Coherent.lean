/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Germs.Maps

/-!
# Coherence of maps realizing the simultaneous relation

Through a proper intermediate cut, use a graph for the projected
variable there as an everywhere true premise of the composition
rule. This also proves that two possible choices of representatives
give the same answer without any joint selection of their names.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureIteration.Plan.LabelPlan.Projection

open TransitiveModel ForcingPoset CaptureEvents Filter

variable {M : CTM.{u}} {wide : Bool} {C : Plan M.carrier wide}
  {o i j k f δ Y E : ZFSet.{u}} {K : C.Iter f δ} {L : LabelPlan K o Y E}
  {I : C.Iter f i} {J : C.Iter f j} {N : C.Iter f k}
  {ho : o ⊆ i} {h : i ⊆ j} {hj : j ⊆ δ}

/-- The projection is independent of the choice of realizing names. -/
theorem unique (P Q : L.Projection I J ho h hj) (a : Variable Y J) (x : I.augmented.Generics) :
    (P.map.label a).eval x = (Q.map.label a).eval x := by
  obtain ⟨A, ha⟩ := a.exists_realizes (L.alphabet J)
  exact (P.realizes _ _ ha).eq (Q.realizes _ _ ha) x

/-- A projection at the same cut keeps the variable unchanged. -/
theorem self {hj' : i ⊆ δ} (P : L.Projection I I ho (fun _ e ↦ e) hj') (a : Variable Y I)
    (x : I.augmented.Generics) : (P.map.label a).eval x = a.eval x :=
  P.unique (L.refl I ho hj') a x

/-- Realizations on three nested intervals commute, pointwise. -/
theorem coherent {hik : i ⊆ k} {hkj : k ⊆ j}
    (P : L.Projection I N ho hik (fun _ e ↦ hj (hkj e)))
    (Q : L.Projection N J (fun _ e ↦ hik (ho e)) hkj hj)
    (R : L.Projection I J ho (fun _ e ↦ hkj (hik e)) hj)
    (a : Variable Y J) (x : I.augmented.Generics) :
    (P.map.label (Q.map.label a)).eval x = (R.map.label a).eval x := by
  rcases N.ord.eq_or_mem_of_subset J.ord hkj with rfl | hk
  · exact (P.map.label_congr (Q.self a) x).trans (P.unique R a x)
  obtain ⟨A, ha⟩ := a.exists_realizes (L.alphabet J)
  obtain ⟨H, hb⟩ := (Q.map.label a).exists_realizes (L.alphabet N)
  exact ((R.realizes _ _ ha).iff x _).mp (L.compose ho hik hk hj ha hb x
    (((P.realizes _ _ hb).iff x _).mpr rfl)
    (.of_forall fun y ↦ ((Q.realizes _ _ ha).iff y _).mpr rfl)) |>.symm

end TopologyByExample.Forcing.CaptureIteration.Plan.LabelPlan.Projection
