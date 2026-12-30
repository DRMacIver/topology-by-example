/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SchreierSelectors
public import TopologyByExample.Theorems.CpFan
public import TopologyByExample.Theorems.DeltaPytkeev
import all TopologyByExample.Theorems.CoverGames

/-!
# Countable strong fan tightness and the Pytkeev property

At an external closure point, enumerate a countable witness and take
the ideal of sets whose images do not approach the point. Strong fan
tightness supplies positive selectors. Failure of the Pytkeev property
would make the ideal ω-hitting.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.Schreier

open Set


variable {X : Type*} [TopologicalSpace X]

private theorem select (h : FanTightness .one X) (x : X) (A : ℕ → Set X)
    (ha : ∀ n, x ∈ closure (A n)) :
    ∃ g, (∀ i, g i ∈ A i) ∧ x ∈ closure (range g) := by
  obtain ⟨B, hb, hs, he⟩ := h.out x A ha
  choose g hg using (show ∀ n, ∃ a, B n = {a} from hs)
  refine ⟨g, fun n ↦ hb n (by rw [hg]; exact mem_singleton _), closure_mono ?_ he⟩
  intro a ha
  obtain ⟨n, hn⟩ := mem_iUnion.mp ha
  rw [hg] at hn
  exact ⟨n, (mem_singleton_iff.mp hn).symm⟩

private theorem not_hitting_at [T1Space X] (h : Principles) (hs : FanTightness .one X)
    {x : X} {f : ℕ → X} (hx : x ∈ closure (range f)) (hn : x ∉ range f) :
    ¬Alpha.OmegaHitting {B | x ∉ closure (f '' B)} := by
  refine h.not_hitting ?_ (by simpa only [mem_ofPred, image_univ, not_not]) ?_
  · intro A ha
    obtain ⟨g, hg, hc⟩ := select hs x (fun n ↦ f '' A n)
      (fun i ↦ not_not.mp (ha i))
    choose b hb he using hg
    refine ⟨b, hb, fun hm ↦ hm (closure_mono ?_ hc)⟩
    rintro _ ⟨i, rfl⟩
    exact ⟨b i, mem_range_self i, he i⟩
  intro B hb F hf A ha hc
  have he := closure_mono (image_mono (f := f) ha) hc
  rw [image_union, closure_union, (hf.image f).isClosed.closure_eq] at he
  exact hn (image_subset_range _ _ (he.resolve_left hb))

/-- The finite block principles imply the Pytkeev property for every
T₁ space of countable strong fan tightness. -/
theorem Principles.pytkeev (h : Principles) [T1Space X] (hs : FanTightness .one X) :
    PytkeevSpace X := by
  constructor
  intro A x hx hn
  obtain ⟨g, hg, he⟩ := select hs x (fun _ ↦ A) (fun _ ↦ hx)
  let D := range g
  have hd : D ⊆ A := range_subset_iff.mpr hg
  have : Countable D := (countable_range g).to_subtype
  have : Infinite D := (show D.Infinite from fun hf ↦
    hn (hd (hf.isClosed.closure_eq ▸ (show x ∈ closure D from he)))).to_subtype
  obtain ⟨e⟩ : Nonempty (ℕ ≃ D) := nonempty_equiv_of_countable
  let f : ℕ → X := fun i ↦ (e i).val
  have hf : Function.Injective f := Subtype.val_injective.comp e.injective
  have hr : D ⊆ range f := fun y hy ↦
    ⟨e.symm ⟨y, hy⟩, congrArg Subtype.val (e.apply_symm_apply _)⟩
  have ha : range f ⊆ A := range_subset_iff.mpr fun n ↦ hd (e n).property
  have hj := not_hitting_at h hs (closure_mono hr he) (fun he ↦ hn (ha he))
  unfold Alpha.OmegaHitting at hj
  push Not at hj
  obtain ⟨W, hw, hh⟩ := hj
  let T (k : ℕ) := W (Nat.unpair k).1 \ Iic (Nat.unpair k).2
  refine ⟨fun k ↦ f '' T k, fun k ↦ ⟨(image_subset_range ..).trans ha,
    ((hw _).sdiff (finite_Iic _)).image hf.injOn⟩, fun U hu hxu ↦ ?_⟩
  have hb : x ∉ closure (f '' (f ⁻¹' Uᶜ)) := fun hm ↦
    (hu.isClosed_compl.closure_subset_iff.mpr (image_preimage_subset _ _) hm) hxu
  obtain ⟨i, hi⟩ := hh _ hb
  obtain ⟨m, hm⟩ := hi.bddAbove
  refine ⟨Nat.pair i m, ?_⟩
  simp only [T, Nat.unpair_pair]
  exact image_subset_iff.mpr fun j hj ↦ by_contra fun hn ↦ hj.2 (hm ⟨hj.1, hn⟩)

end TopologyByExample.Schreier
