/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.IdealGroups.Ranks
public import Mathlib.Topology.CantorBendixson

/-!
# The ideal of sets with scattered closure

A rank precludes nonempty preperfect subsets. Conversely, when the
perfect kernel is empty the last derivative containing each point gives
a rank. These characterizations give the ideal and invariance properties.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology Filter TopologicalSpace Function

namespace TopologyByExample.OpenProblems.Resolved.IdealGroups

open scoped CantorBendixson

variable {X : Type} [TopologicalSpace X] {A B Y : Set X}

private theorem leaves {x : X} (hx : x ∈ A) {a : Ordinal.{0}} (ha : x ∉ Aᵈ[a]) :
    ∃ b : Ordinal.{0}, x ∈ Aᵈ[b] ∧ x ∉ Aᵈ[b + 1] := by
  induction a using Ordinal.limitRecOn with
  | zero => exact (ha (iteratedDerivedSet_zero.symm.subset hx)).elim
  | add_one a ih =>
    by_cases h : x ∈ Aᵈ[a]
    · exact ⟨a, h, ha⟩
    · exact ih h
  | limit a hl ih =>
    by_contra hn
    rw [iteratedDerivedSet_limit hl] at ha
    exact ha (mem_iInter₂.mpr fun b hb ↦ by_contra fun h ↦ hn (ih b hb h))

private theorem rank_of_empty (h : perfectKernel A = ∅) :
    ∃ r : X → Ordinal.{0}, Ranked A r := by
  have aux (x : X) (hx : x ∈ A) : ∃ b : Ordinal.{0}, x ∈ Aᵈ[b] ∧ x ∉ Aᵈ[b + 1] := by
    by_contra hn
    have hs : x ∈ perfectKernel A := mem_iInter.mpr fun a ↦
      by_contra fun ha ↦ hn (leaves hx (a := a) ha)
    exact h.subset hs
  choose! r hr hl using aux
  refine ⟨r, fun x hx ↦ ?_⟩
  by_contra hn
  apply hl x hx
  rw [iteratedDerivedSet_succ, relDerivedSet_apply]
  refine ⟨accPt_iff_nhds.mpr ?_, hr x hx⟩
  intro U hu
  by_contra h'
  apply hn
  filter_upwards [hu] with y hy hya hyx
  exact lt_of_not_ge fun hle ↦ h' ⟨y, ⟨hy, iteratedDerivedSet_antitone A hle (hr y hya)⟩, hyx⟩

/-- Every positive set has a nonempty perfect set in its closure. -/
theorem positive_perfect (h : ¬ ScatteredClosure A) :
    ∃ Y ⊆ closure A, Y.Nonempty ∧ Perfect Y := by
  refine ⟨perfectKernel (closure A), perfectKernel_subset _, ?_,
    perfect_perfectKernel isClosed_closure⟩
  exact ne_empty_iff_nonempty.mp fun he ↦ h (rank_of_empty he)

/-- Any nonempty preperfect subset of the closure obstructs a rank. -/
theorem not_scattered (hy : Y.Nonempty) (hp : Preperfect Y) (hs : Y ⊆ closure A) :
    ¬ ScatteredClosure A := by
  rintro ⟨r, hr⟩
  obtain ⟨x, hx, he⟩ := wellFounded_lt.min_mem (r '' Y) (hy.image _)
  have hu : {y | y ∈ closure A → y ≠ x → r y < r x} ∈ 𝓝 x := hr x (hs hx)
  obtain ⟨y, ⟨h1, h2⟩, h3⟩ := preperfect_iff_nhds.mp hp x hx _ hu
  have hlt := h1 (hs h2) h3
  rw [he] at hlt
  exact wellFounded_lt.not_lt_min _ (mem_image_of_mem _ h2) hlt

/-- Finite sets belong to the ideal. -/
theorem scattered_finite [T1Space X] (h : A.Finite) : ScatteredClosure A := by
  refine ⟨fun _ ↦ 0, ?_⟩
  rw [h.isClosed.closure_eq]
  intro x _
  have hu : (A \ {x})ᶜ ∈ 𝓝 x := h.sdiff.isClosed.isOpen_compl.mem_nhds
    fun hx ↦ hx.2 rfl
  filter_upwards [hu] with y hy ha hne
  exact (hy ⟨ha, hne⟩).elim

/-- The ideal is hereditary. -/
theorem ScatteredClosure.mono (h : ScatteredClosure A) (hs : B ⊆ A) : ScatteredClosure B := by
  obtain ⟨r, hr⟩ := h
  exact ⟨r, hr.mono (closure_mono hs)⟩

/-- Closing an ideal member preserves membership. -/
theorem ScatteredClosure.closed (h : ScatteredClosure A) : ScatteredClosure (closure A) := by
  simpa only [ScatteredClosure, closure_closure] using h

/-- Restrict to an open set outside the closure of the first summand.
A perfect witness there would obstruct the second summand. -/
theorem ScatteredClosure.union (ha : ScatteredClosure A) (hb : ScatteredClosure B) :
    ScatteredClosure (A ∪ B) := by
  by_contra hn
  obtain ⟨Y, hs, hy, hp⟩ := positive_perfect hn
  rw [closure_union] at hs
  obtain ⟨y, hy', hn'⟩ := not_subset.mp fun h ↦ not_scattered hy hp.preperfect h ha
  exact not_scattered (Y := (closure A)ᶜ ∩ Y) ⟨y, hn', hy'⟩
    (hp.preperfect.open_inter isClosed_closure.isOpen_compl)
    (fun _ h ↦ (hs h.2).resolve_left h.1) hb

/-- A homeomorphism transports a rank on a closure. -/
theorem ScatteredClosure.image (h : ScatteredClosure A) (e : X ≃ₜ X) :
    ScatteredClosure (e '' A) := by
  obtain ⟨r, hr⟩ := h
  have he (x : X) (hx : x ∈ closure (e '' A)) : e.symm x ∈ closure A := by
    rw [← e.image_closure] at hx
    obtain ⟨y, hy, rfl⟩ := hx
    simpa only [Homeomorph.symm_apply_apply]
  refine ⟨r ∘ e.symm, fun x hx ↦ ?_⟩
  filter_upwards [(e.symm.continuous.tendsto x).eventually (hr _ (he x hx))] with y hy hya hne
  exact hy (he _ hya) (fun h' ↦ hne (e.symm.injective h'))

end TopologyByExample.OpenProblems.Resolved.IdealGroups
