/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.TournamentFilter.Space
public import TopologyByExample.OpenProblems.RecentProgress3Part2

/-!
# A zero-selection on the two arms

Choose the first member of each arm that meets a given closed set. If both
exist, choose the lower candidate exactly when it belongs to the label of the
higher candidate. The first member of a present arm is locally constant. If
just one arm is present, its candidate wins against every point in a large
set of the other arm.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.TournamentFilter

open X RecentProgress3Part2

/-- One point with the two arms attached. -/
public abbrev Z := X (Fin 1)

private abbrev H := VietorisHyperspace Z

private theorem inside {W : Set Z} (hw : IsOpen W) {F : H} (hf : F.val ⊆ W) :
    ∀ᶠ G in 𝓝 F, G.val ⊆ W := by
  have ho : IsOpen {G : H | G.val ⊆ W} :=
    isOpen_generateFrom_of_mem (Or.inl ⟨W, hw, rfl⟩)
  exact ho.mem_nhds hf

private theorem hit {x : Z} (hx : IsOpen {x}) {F : H} (hf : x ∈ F.val) :
    ∀ᶠ G in 𝓝 F, x ∈ G.val := by
  have ho : IsOpen {G : H | (G.val ∩ {x}).Nonempty} :=
    isOpen_generateFrom_of_mem (Or.inr ⟨{x}, hx, rfl⟩)
  filter_upwards [ho.mem_nhds (show (F.val ∩ {x}).Nonempty from ⟨x, hf, rfl⟩)]
    with G h
  obtain ⟨_, h, rfl⟩ := h
  exact h

section First

variable {J : Type} [LinearOrder J] [WellFoundedLT J] (e : J → Z)

private def first (F : H) : Option J := by
  classical
  exact if h : (e ⁻¹' F.val).Nonempty then some (wellFounded_lt.min _ h) else none

private theorem first_some {F : H} {j : J} :
    first e F = some j ↔ IsLeast (e ⁻¹' F.val) j := by
  unfold first
  split
  · rename_i h
    have hl : IsLeast (e ⁻¹' F.val) (wellFounded_lt.min _ h) :=
      ⟨wellFounded_lt.min_mem _ h, fun k hk ↦
        le_of_not_gt (wellFounded_lt.not_lt_min _ hk)⟩
    rw [Option.some.injEq]
    exact ⟨fun h ↦ h ▸ hl, fun h ↦ hl.unique h⟩
  · rename_i h
    exact ⟨fun he ↦ (nomatch he), fun hl ↦ (h ⟨j, hl.1⟩).elim⟩

private theorem first_none {F : H} (h : first e F = none) (j : J) : e j ∉ F.val := by
  intro hj
  simp [first, show (e ⁻¹' F.val).Nonempty from ⟨j, hj⟩] at h

private theorem stable (ho : ∀ j, IsOpen {e j})
    (hc : ∀ j, IsOpen (e '' Iio j)ᶜ) {F : H} {j : J} (h : first e F = some j) :
    ∀ᶠ G in 𝓝 F, first e G = some j := by
  obtain ⟨hj, hm⟩ := (first_some e).mp h
  have hs : F.val ⊆ (e '' Iio j)ᶜ := by
    rintro _ hx ⟨k, hk, rfl⟩
    exact (hm hx).not_gt hk
  filter_upwards [inside (hc j) hs, hit (ho j) hj] with G hg he
  exact (first_some e).mpr ⟨he, fun k hk ↦
    le_of_not_gt fun hkj ↦ hg hk (mem_image_of_mem e hkj)⟩

private theorem absent {F : H} (h : first e F = none) {S : Set J}
    (hs : IsOpen (e '' Sᶜ)ᶜ) :
    ∀ᶠ G in 𝓝 F, ∀ j, first e G = some j → j ∈ S := by
  have hf : F.val ⊆ (e '' Sᶜ)ᶜ := by
    rintro _ hx ⟨j, -, rfl⟩
    exact first_none e h j hx
  filter_upwards [inside hs hf] with G hg j hj
  exact by_contra fun hn ↦ hg ((first_some e).mp hj).1 (mem_image_of_mem e hn)

end First

private theorem allow_low {S : Set Y} (hs : S ∈ U) : IsOpen ((low '' Sᶜ)ᶜ : Set Z) := by
  refine open_iff.mpr ⟨?_, fun _ ↦ ⟨?_, ?_⟩⟩
  · simp [preimage]
  · filter_upwards [hs] with y hy
    simpa using hy
  exact Eventually.of_forall fun b ↦ by simp

private theorem allow_high {S : Set B} (hs : S ∈ V) : IsOpen ((high '' Sᶜ)ᶜ : Set Z) := by
  refine open_iff.mpr ⟨?_, fun _ ↦ ⟨?_, ?_⟩⟩
  · simp [preimage]
  · exact Eventually.of_forall fun y ↦ by simp
  filter_upwards [hs] with b hb
  simpa using hb

private theorem fixed_low {F : H} {y : Y} (h : first low F = some y) :
    ∀ᶠ G in 𝓝 F, first low G = some y :=
  stable low open_low (fun a ↦ by
    simpa using allow_low (S := (Iio a)ᶜ) ((tail a).mono fun _ h ↦ h.not_gt)) h

private theorem fixed_high {F : H} {b : B} (h : first high F = some b) :
    ∀ᶠ G in 𝓝 F, first high G = some b :=
  stable high open_high (fun a ↦ by
    simpa using allow_high (S := (Iio a)ᶜ) ((above a).mono fun _ h ↦ h.not_gt)) h

open scoped Classical in
private def decidePair : Option Y → Option B → Z
  | none, none => base 0
  | some y, none => low y
  | none, some b => high b
  | some y, some b => if y ∈ labels b then low y else high b

private def select (F : H) : Z := decidePair (first low F) (first high F)

private theorem alone {F : H} (hl : first low F = none) (hh : first high F = none) :
    F.val = {base 0} := by
  apply eq_singleton_iff_nonempty_unique_mem.mpr
  refine ⟨F.property.2, ?_⟩
  rintro (i | y | b) h
  · exact congrArg base (Subsingleton.elim _ _)
  · exact (first_none low hl y h).elim
  exact (first_none high hh b h).elim

private theorem zero (F : H) : select F ∈ F.val ∧
    ∃ W : Set Z, IsOpen W ∧ F.val ∩ W = {select F} := by
  have single (x : Z) (hx : x ∈ F.val) (ho : IsOpen {x}) :
      x ∈ F.val ∧ ∃ W : Set Z, IsOpen W ∧ F.val ∩ W = {x} :=
    ⟨hx, {x}, ho, inter_eq_self_of_subset_right (singleton_subset_iff.mpr hx)⟩
  unfold select
  cases hl : first low F <;> cases hh : first high F
  · exact ⟨(alone hl hh).symm ▸ mem_singleton _, univ, isOpen_univ,
      (inter_univ _).trans (alone hl hh)⟩
  · exact single _ ((first_some high).mp hh).1 (open_high _)
  · exact single _ ((first_some low).mp hl).1 (open_low _)
  simp only [decidePair]
  split
  · exact single _ ((first_some low).mp hl).1 (open_low _)
  exact single _ ((first_some high).mp hh).1 (open_high _)

private theorem continuous_select : Continuous select := by
  apply continuous_def.mpr
  intro W hw
  apply isOpen_iff_mem_nhds.mpr
  intro F h
  change select F ∈ W at h
  unfold select at h
  cases hl : first low F <;> cases hh : first high F
  · have hf : F.val ⊆ W := by
      rw [alone hl hh]
      rw [hl, hh] at h
      exact singleton_subset_iff.mpr h
    filter_upwards [inside hw hf] with G hg
    exact hg (zero G).1
  · rename_i b
    rw [hl, hh] at h
    filter_upwards [fixed_high hh, absent low hl (allow_low (small b))] with G hg ha
    change select G ∈ W
    unfold select
    rw [hg]
    cases h' : first low G with
    | none => exact h
    | some y =>
      have hy : y ∉ labels b := ha y h'
      simpa only [decidePair, ite_eq_right hy] using h
  · rename_i y
    rw [hl, hh] at h
    filter_upwards [fixed_low hl,
      absent high hh (allow_high (S := {b | y ∈ labels b}) (includes y))] with G hg ha
    change select G ∈ W
    unfold select
    rw [hg]
    cases h' : first high G with
    | none => exact h
    | some b =>
      have hy : y ∈ labels b := ha b h'
      simpa only [decidePair, ite_eq_left hy] using h
  rw [hl, hh] at h
  filter_upwards [fixed_low hl, fixed_high hh] with G hg hg'
  change select G ∈ W
  rwa [select, hg, hg']

/-- The isolated arms admit a continuous zero-selection. -/
public theorem selection : HasZeroSelection Z := ⟨select, continuous_select, zero⟩

end TopologyByExample.OpenProblems.Resolved.TournamentFilter
