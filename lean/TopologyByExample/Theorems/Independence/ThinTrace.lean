/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Independence.Captures
public import TopologyByExample.Theorems.Disconnectedness
public import TopologyByExample.Theorems.LocalProperties

/-!
# One point for each first exit from a closed family

Select a single point at every stage which first omits some point.
The complements of these closed sets isolate selected points from
all later points. Each member still contains a tail of the trace.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.Independence

open Cardinal hiding univ

variable {X : Type*} [TopologicalSpace X] [T1Space X] {p : X} {E : Stage → Set X}

open OrdinalCombinatorics

private theorem exits_unbounded (h : Captures p E) (a : Stage) :
    ∃ i > a, ∃ y : X, y ∉ E i ∧ ∀ j < i, y ∈ E j := by
  obtain ⟨y, hy, hn⟩ := h.other a
  obtain ⟨j, hj⟩ := h.inside {y}ᶜ isClosed_singleton.isOpen_compl hn.symm
  let T := {i : Stage | y ∉ E i}
  have ht : T.Nonempty := ⟨j, fun he ↦ hj he rfl⟩
  let i := wellFounded_lt.min T ht
  have hi : y ∉ E i := wellFounded_lt.min_mem _ ht
  refine ⟨i, lt_of_not_ge fun he ↦ hi (h.decreasing he hy), y, hi, ?_⟩
  exact fun k hk ↦ Classical.byContradiction fun he ↦
    hk.not_ge (WellFoundedLT.min_le (show k ∈ T from he))

/-- One point at each possible first exit from the given family. -/
def IsExitTrace {Y : Type*} (F : Stage → Set Y) (S : Set Y) : Prop :=
  ∃ f : {i : Stage | ∃ y : Y, y ∉ F i ∧ ∀ j < i, y ∈ F j} → Y,
    S = range f ∧ ∀ i, f i ∉ F i.val ∧ ∀ j < i.val, f i ∈ F j

/-- A trace of size ℵ₁ carrying the right-separated order of first exits.
Every closed set in it is countable or has countable complement. -/
theorem Captures.trace {Y : Type*} [TopologicalSpace Y] [T1Space Y]
    {q : Y} {F : Stage → Set Y} (h : Captures q F) :
    ∃ S : Set Y, #S = ℵ₁ ∧ q ∉ S ∧ LocallyCountableSpace S ∧ ScatteredSpace S ∧
      IsExitTrace F S ∧ ∀ A : Set S, IsClosed A → A.Countable ∨ Aᶜ.Countable := by
  classical
  let J := {i : Stage | ∃ y : Y, y ∉ F i ∧ ∀ j < i, y ∈ F j}
  have hj : #J = ℵ₁ := by
    have he : #Stage = ℵ₁ := by
      simpa only [Stage, OrdinalCombinatorics.OmegaOne, Nat.cast_zero, zero_add] using
        RudinDowker.cardinal_index 0
    refine le_antisymm ((mk_set_le _).trans_eq he) (aleph_one_le_iff.mpr ?_)
    by_contra! hc
    obtain ⟨a, ha⟩ := exists_bound_of_countable
      (countable_coe_iff.mp (mk_le_aleph0_iff.mp hc))
    obtain ⟨i, hi, hmem⟩ := exits_unbounded h a
    exact hi.not_ge (le_of_lt (ha (show i ∈ J from hmem)))
  choose f hout hin using fun i : J ↦ i.property
  have hf : Injective f := by
    intro i j e
    rcases lt_trichotomy i j with hlt | he | hgt
    · exact (hout i (e.symm ▸ hin j i.val hlt)).elim
    · exact he
    · exact (hout j (e ▸ hin i j.val hgt)).elim
  let S := range f
  have hsize : #S = ℵ₁ := by
    have he := mk_range_eq_of_injective hf
    rw [hj, lift_uzero, lift_aleph, Ordinal.lift_one] at he
    exact he
  have hn : q ∉ S := by
    rintro ⟨i, hi⟩
    exact hout i (hi.symm ▸ h.mem _)
  have small (i : Stage) : (S \ F i).Countable := by
    have hc : (Iic i).Countable := by
      refine ((Set.to_countable (Iio i)).insert i).mono ?_
      intro j hj
      exact (le_iff_eq_or_lt.mp (show j ≤ i from hj))
    refine ((hc.preimage (Subtype.val_injective (p := (· ∈ J)))).image f).mono ?_
    rintro _ ⟨⟨j, rfl⟩, hh⟩
    exact ⟨j, le_of_not_gt fun hlt ↦ hh (hin j _ hlt), rfl⟩
  let W (i : Stage) := (Subtype.val : S → Y) ⁻¹' (F i)ᶜ
  have ho (i : Stage) : IsOpen (W i) :=
    (h.closed i).isOpen_compl.preimage continuous_subtypeVal
  have hc (i : Stage) : (W i).Countable := by
    have hs : ((Subtype.val : S → Y) ⁻¹' (S \ F i)).Countable :=
      (small i).preimage Subtype.val_injective
    refine hs.mono ?_
    intro y hy
    change y.val ∈ S \ F i
    exact ⟨y.property, hy⟩
  let g (i : J) : S := ⟨f i, mem_range_self i⟩
  have hg : Surjective g := by
    rintro ⟨_, i, rfl⟩
    exact ⟨i, rfl⟩
  refine ⟨S, hsize, hn, ⟨?_⟩,
    scatteredSpace_iff_exists_isolated.mpr ?_, ⟨f, rfl, fun i ↦ ⟨hout i, hin i⟩⟩, ?_⟩
  · intro y
    obtain ⟨i, rfl⟩ := hg y
    exact ⟨W i.val, (ho _).mem_nhds (hout i), hc _⟩
  · intro A ha
    have ht := ha.preimage hg
    let i := wellFounded_lt.min (g ⁻¹' A) ht
    have hi : g i ∈ A := wellFounded_lt.min_mem _ ht
    refine ⟨g i, hi, W i.val, (ho _).mem_nhds (hout i), ?_⟩
    rintro y ⟨hy, hya⟩
    obtain ⟨j, rfl⟩ := hg y
    have hle : i ≤ j := WellFoundedLT.min_le (show j ∈ g ⁻¹' A from hya)
    exact congrArg g (le_antisymm (le_of_not_gt fun hlt ↦ hy (hin j _ hlt)) hle)
  intro A ha
  by_cases hq : q ∈ closure (Subtype.val '' A)
  · obtain ⟨i, hi⟩ := h.capture _ hq (fun he ↦ hn (Subtype.coe_image_subset S A he))
    refine Or.inr ((hc i).mono ?_)
    intro y hy he
    exact hy (ha.closure_subset (closure_subtype.mpr (hi he)))
  obtain ⟨i, hi⟩ := h.inside _ isClosed_closure.isOpen_compl hq
  refine Or.inl ((hc i).mono ?_)
  intro y hy he
  exact hi he (subset_closure (mem_image_of_mem _ hy))

end TopologyByExample.Independence
