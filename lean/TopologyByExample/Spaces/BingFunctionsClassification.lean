/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BingFunctionsRegularization
public import TopologyByExample.Spaces.BingFunctionsMotion
public import Mathlib.Topology.Homotopy.Contractible
import Mathlib.Tactic.TypeStar

/-!
# Homotopy classification by principal values

Two maps are homotopic exactly when both sets of lost principal values
are countable. The obstruction and the regularisation apply to arbitrary
sets of input and output labels.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter TopologicalSpace Topology

namespace TopologyByExample.BingFunctions

variable {A B : Type*}

open scoped unitInterval

private theorem countable_lost {f g : C(Space A, Space B)} (h : f.Homotopic g) :
    (lost f g).Countable := by
  obtain ⟨H⟩ := h
  apply (countable_departures H.toContinuousMap).mono
  rintro b ⟨a, he, hn⟩
  exact ⟨a, ⟨0, (H.map_zero_left _).trans he⟩, 1,
    fun e ↦ hn ((H.map_one_left _).symm.trans e)⟩

private theorem compare {f g : C(Space A, Space B)} (hf : (lost f g).Countable)
    (hg : (lost g f).Countable) : f.Homotopic g := by
  obtain ⟨k, hk, he, hc⟩ := regularize_lost hf
  obtain ⟨l, hl, he', hc'⟩ := regularize_lost hg
  refine hk.trans (ContinuousMap.Homotopic.trans ?_ hl.symm)
  refine ⟨{ toFun := fun p ↦ segment p.1 (k p.2) (l p.2)
            continuous_toFun := ?_
            map_zero_left := fun _ ↦ segment_zero _ _
            map_one_left := fun _ ↦ segment_one _ _ }⟩
  apply continuous_iff_continuousAt.mpr
  intro p
  refine continuousAt_segment continuous_fst.continuousAt
    (k.continuous.comp continuous_snd).continuousAt
    (l.continuous.comp continuous_snd).continuousAt ?_
  rcases p with ⟨t, x⟩
  by_cases h : x ∈ range point ∧ f x ∈ range point ∧ g x = f x
  · obtain ⟨⟨a, rfl⟩, ⟨b, hb⟩, h⟩ := h
    left
    exact ⟨⟨b, (he a b hb.symm).symm⟩,
      (he' a b (h.trans hb.symm)).trans (he a b hb.symm).symm⟩
  right
  have h₁ : x ∉ range point ∨ f x ∉ range point ∨ g x ≠ f x := by tauto
  have h₂ : x ∉ range point ∨ g x ∉ range point ∨ f x ≠ g x := by
    by_contra! hn
    exact h ⟨hn.1, hn.2.2.symm ▸ hn.2.1, hn.2.2.symm⟩
  have aux (u : C(Space A, Space B)) (hu : ContinuousAt (fun y ↦ (u y).val) x) :
      ContinuousAt (fun y : I × Space A ↦ (u y.2).val) (t, x) :=
    ContinuousAt.comp (g := fun y ↦ (u y).val) (f := Prod.snd) (x := (t, x)) hu
      continuous_snd.continuousAt
  exact ⟨aux k (hc x h₁), aux l (hc' x h₂)⟩

/-- Two maps are homotopic if and only if they lose only countably
many principal values in each direction. -/
theorem homotopic_iff (f g : C(Space A, Space B)) :
    f.Homotopic g ↔ (lost f g).Countable ∧ (lost g f).Countable :=
  ⟨fun h ↦ ⟨countable_lost h, countable_lost h.symm⟩, fun h ↦ compare h.1 h.2⟩

/-- Nullhomotopy is detected by counting principal values on the evaluations. -/
theorem nullhomotopic_iff (f : C(Space A, Space B)) :
    f.Nullhomotopic ↔ {b : B | ∃ a, f (point a) = point b}.Countable := by
  constructor
  · rintro ⟨y, hy⟩
    have hs : {b : B | point b = y}.Subsingleton :=
      fun _ hb _ hc ↦ point_injective (hb.trans hc.symm)
    apply ((countable_lost hy).union hs.countable).mono
    rintro b ⟨a, ha⟩
    by_cases h : y = point b
    · exact Or.inr h.symm
    exact Or.inl ⟨a, ha, h⟩
  · intro h
    let y : Space B := binary ∅
    refine ⟨y, compare (h.mono ?_) ?_⟩
    · rintro b ⟨a, ha, -⟩
      exact ⟨a, ha⟩
    apply Set.Subsingleton.countable
    rintro b ⟨a, h₁, -⟩ c ⟨a', h₂, -⟩
    exact point_injective (h₁.symm.trans h₂)

/-- Contractibility is equivalent to countability of the set of labels. -/
theorem contractible_iff : ContractibleSpace (Space A) ↔ Countable A := by
  rw [contractible_iff_id_nullhomotopic, nullhomotopic_iff]
  have he : {b : A | ∃ a, ContinuousMap.id _ (point a) = point b} = univ :=
    eq_univ_of_forall fun a ↦ ⟨a, rfl⟩
  rw [he, countable_univ_iff]

/-- With uncountably many labels, some principal evaluation is fixed
throughout any deformation of the identity. -/
theorem stationary_of_uncountable [Uncountable A] (f : C(Space A, Space A))
    (H : (ContinuousMap.id _).Homotopy f) :
    ∃ a, ∀ t, H (t, point a) = point a := by
  by_contra! h
  have ht := countable_moved H.toContinuousMap 0 H.map_zero_left
  exact not_countable_univ (ht.mono fun a _ ↦ h a)

end TopologyByExample.BingFunctions
