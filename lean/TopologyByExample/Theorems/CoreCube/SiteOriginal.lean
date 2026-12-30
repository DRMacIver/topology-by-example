/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CoreCube.SiteExtension

/-!
# The original two attachments as a site extension

Deleting the two closed attachments leaves an open copy of the bare row
space. Sending their points to their sites gives a continuous retraction
onto this copy.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Function Topology

namespace TopologyByExample.CoreCube.Space

variable {A : Design} {S T : Type}

/-- Inclusion of the original base and its rows. -/
def includeBare : Bare A → Space A S T
  | base b => base b
  | row r i => row r i
  | left s => nomatch s
  | right t => nomatch t

/-- Drop both attachments by mapping their points to their sites. -/
def projectBare : Space A S T → Bare A
  | base b => base b
  | row r i => row r i
  | left _ => base A.p.val
  | right _ => base A.q.val

/-- Dropping the attachments leaves the old copy unchanged. -/
theorem projectBare_leftInverse : LeftInverse projectBare (includeBare : Bare A → Space A S T) := by
  intro x
  cases x with
  | base _ | row _ _ => rfl
  | left s => exact s.elim
  | right t => exact t.elim

variable [TopologicalSpace S] [TopologicalSpace T]

/-- The bare row space includes continuously. -/
theorem continuous_includeBare : Continuous (includeBare : Bare A → Space A S T) := by
  refine continuous_def.mpr fun U h ↦ ?_
  have ho := open_iff.mp h
  refine open_iff.mpr ⟨ho.trace, isOpen_discrete _, isOpen_discrete _, ?_, ho.lower, ho.tails⟩
  intro x hx
  cases x with
  | base b => exact hx
  | row r i => exact ho.site (row r i) hx
  | left s => exact s.elim
  | right t => exact t.elim

/-- The retraction onto the bare row space is continuous. -/
theorem continuous_projectBare : Continuous (projectBare : Space A S T → Bare A) := by
  refine continuous_def.mpr fun U h ↦ ?_
  have ho := open_iff.mp h
  refine open_iff.mpr ⟨ho.trace, h.preimage (continuous_const (y := base A.p.val)),
    h.preimage (continuous_const (y := base A.q.val)), ?_, ho.lower, ho.tails⟩
  intro x hx
  cases x with
  | base _ | left _ | right _ => exact hx
  | row r i => exact ho.site (row r i) hx

/-- The old copy is open. -/
theorem open_range_includeBare :
    IsOpen (range (includeBare : Bare A → Space A S T)) := by
  refine open_of_all_rows (fun b ↦ ⟨base b, rfl⟩) (fun r i ↦ ⟨row r i, rfl⟩) ?_ ?_
  all_goals
    convert isOpen_empty using 1
    apply eq_empty_of_forall_notMem
    rintro _ ⟨x, h⟩
    cases x with
    | base _ | row _ _ => cases h
    | left s => exact s.elim
    | right t => exact t.elim

omit [TopologicalSpace S] [TopologicalSpace T] in
theorem attached_site {x : Space A S T} (h : x ∉ range includeBare) :
    ∃ b ∈ A.D, projectBare x = base b := by
  cases x with
  | base b => exact (h ⟨base b, rfl⟩).elim
  | row r i => exact (h ⟨row r i, rfl⟩).elim
  | left _ => exact ⟨_, A.p.property, rfl⟩
  | right _ => exact ⟨_, A.q.property, rfl⟩

omit [TopologicalSpace S] [TopologicalSpace T] in
theorem projected_subset (K : Set (Space A S T)) :
    (foot ∘ projectBare) '' (K \ range includeBare) ⊆ A.D := by
  rintro _ ⟨x, hx, rfl⟩
  obtain ⟨b, hb, he⟩ := attached_site hx.2
  rw [comp_apply, he]
  exact hb

/-- The construction with two attachments is a site extension, also if
both attachments were placed at the same mark. -/
def asSiteExtension : SiteExtension A (Space A S T) where
  i := includeBare
  r := projectBare
  emb := ⟨projectBare_leftInverse.isEmbedding continuous_projectBare continuous_includeBare,
    open_range_includeBare⟩
  cont := continuous_projectBare
  left := projectBare_leftInverse
  gen x := by
    cases x with
    | base _ | row _ _ => exact specializes_rfl
    | left s => exact foot_specializes (left s)
    | right t => exact foot_specializes (right t)
  over x hx := by
    obtain ⟨b, _, he⟩ := attached_site hx
    exact ⟨b, he⟩
  small K _ := A.count.mono (projected_subset K)

theorem countable_sites :
    (asSiteExtension.sites (univ : Set (Space A S T))).Countable :=
  A.count.union (A.count.mono (projected_subset _))

end TopologyByExample.CoreCube.Space
