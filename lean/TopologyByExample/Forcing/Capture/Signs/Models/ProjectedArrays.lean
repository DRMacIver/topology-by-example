/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Germs.BorelIntervals
public import TopologyByExample.Forcing.Capture.Signs.Models.ProjectedLists

/-!
# Simultaneous Borel projection of coded arrays

At any earlier cut the open graph of the list is read by one Borel
test. The same holds for a parameterized scalar event using the
ordinary Boolean projection.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureIteration.Plan.LabelPlan

open TransitiveModel ForcingPoset CaptureEvents CaptureFrame CaptureLocate CaptureSmall.Germ

variable {M : CTM.{u}} {C : Plan M.carrier true}
  {o i j f δ Y E X S A F T : ZFSet.{u}} {K : C.Iter f δ} {J : C.Iter f j}
  {L : LabelPlan K o Y E} (B : BorelSteps L X S)

include B

/-- An array of labels projects to arrays of labels at all earlier cuts. -/
theorem BorelSteps.arrays (hoj : o ⊆ j) (hj : j ⊆ δ)
    (hT : EventTable K S (L.ReadsLabel S) T)
    (ha : ArrayCode J.augmented X S (apply Y j) A) :
    let W := apply T (ZFSet.pair j A)
    W ∈ C.eventLists δ S ∧ ∀ i, ∀ I : C.Iter f i, ∀ ho : o ⊆ i, ∀ h : i ⊆ j,
      ∀ P : L.Projection I J ho h hj,
      ArrayCode I.augmented X S (apply Y i) (apply W i) ∧
        ∀ t ∈ S, ∀ n, ∃ a : Variable Y J,
          (∀ y : J.augmented.Generics, a.eval y = seq (eval S A y.val) t n) ∧
          ∀ x : I.augmented.Generics,
            (P.map.label a).eval x = seq (eval S (apply W i) x.val) t n := by
  obtain ⟨v, hv, hg, he⟩ := ha.names B.base (L.alphabet J) (B.pool _ J hoj hj)
    (fun y ↦ ((B.kept _ J hj).augmented y.property).sections)
  have hj' := ZFSet.mem_insert_iff.mpr (J.ord.eq_or_mem_of_subset K.ord hj)
  obtain ⟨hw, hW⟩ := hT _ hj' _ (J.in_eventSpace B.base.mem_S ha.code)
  refine ⟨hw, fun i I ho h P ↦ ?_⟩
  have hi : i ⊆ δ := fun _ e ↦ hj (h e)
  have hi' := ZFSet.mem_insert_iff.mpr (I.ord.eq_or_mem_of_subset K.ord hi)
  have hG := P.listGraph B.base.mem_S ha he
    (apply_mem (trans (K.eventLists_mem B.base.mem_S) hw) I.mem) (hW i hi')
  obtain ⟨ha, hn⟩ := hG.array B.base (B.pool _ I ho hi)
    (fun x ↦ ((B.kept _ I hi).augmented x.property).sections) (B.interval P v hv hg)
  exact ⟨ha, fun t ht n ↦ ⟨_, fun y ↦ he y t ht n, fun x ↦ (hn x t ht n).symm⟩⟩

/-- All projected scalar events are again names for Borel tests. -/
theorem BorelSteps.events (hj : j ⊆ δ) (hT : EventTable K S (C.CanMatch f) T)
    (hf : Named J.augmented S (tests M.carrier X S) F) :
    let W := apply T (ZFSet.pair j F)
    W ∈ C.eventLists δ S ∧ ∀ i, ∀ I : C.Iter f i, i ⊆ j →
      Named I.augmented S (tests M.carrier X S) (apply W i) ∧ apply W i = C.rho f i j S F := by
  have hj' := ZFSet.mem_insert_iff.mpr (J.ord.eq_or_mem_of_subset K.ord hj)
  obtain ⟨hw, hW⟩ := hT _ hj' _ (J.in_eventSpace B.base.mem_S hf.toCode)
  refine ⟨hw, fun i I h ↦ ?_⟩
  have hi : i ⊆ δ := fun _ e ↦ hj (h e)
  have hi' := ZFSet.mem_insert_iff.mpr (I.ord.eq_or_mem_of_subset K.ord hi)
  refine ⟨?_, hW i hi'⟩
  rw [hW i hi']
  exact project_configuration h B.base B.sections ((B.kept _ J hj).below _ I h) hf

end TopologyByExample.Forcing.CaptureIteration.Plan.LabelPlan
