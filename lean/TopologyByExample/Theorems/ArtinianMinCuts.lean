/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianMinActions
public import TopologyByExample.Theorems.ArtinianAttachmentMarks
import TopologyByExample.Theorems.LeafBundle025
import Mathlib.Tactic.TypeStar

/-!
# Removing isolated cut points by extending minimal points

Putting finite chains below the isolated points of an Artinian T₀ space
leaves only closed cut points. The projection is open and its fibres have
least elements, so extremal disconnectedness is unchanged.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.MinChains

open ChainAttachment

variable {X : Type*} [TopologicalSpace X] {k : ℕ}

/-- The projection sends open sets to open sets. -/
theorem open_project : IsOpenMap (project : Extension X k → X) := by
  intro U hu
  apply isOpen_iff_forall_mem_open.mpr
  rintro _ ⟨(x | ⟨i, j⟩), hz, rfl⟩
  · exact ⟨old ⁻¹' U, fun y hy ↦ ⟨old y, hy, rfl⟩, hu.preimage old_closed.continuous, hz⟩
  exact ⟨{i.val}, singleton_subset_iff.mpr ⟨arm i j, hz, rfl⟩, i.property, rfl⟩

private theorem closure_eq {U : Set (Extension X k)} (hu : IsOpen U) :
    closure U = project ⁻¹' closure (project '' U) := by
  rw [open_project.preimage_closure_eq_closure_preimage continuous_project]
  refine (closure_mono (subset_preimage_image _ _)).antisymm
    (closure_minimal ?_ isClosed_closure)
  rintro z ⟨w, hw, he⟩
  have h : w ⤳ old (project z) := he ▸ spec_project rfl w
  cases z with
  | old x => exact h.mem_closed isClosed_closure (subset_closure hw)
  | arm i j =>
    have h' : (arm i 0 : Extension X k) ⤳ w := by
      cases w with
      | old x =>
        change x = i.val at he
        subst x
        exact across.mpr ⟨le_top, specializes_rfl⟩
      | arm l t =>
        have hl : l = i := Subtype.ext he
        exact arm_spec.mpr ⟨hl.symm, Fin.zero_le _⟩
    exact (arm_spec.mpr ⟨rfl, Fin.zero_le j⟩).mem_closed isClosed_closure
      (subset_closure (h'.mem_open hu hw))

/-- Extending the minimal points preserves and reflects extremal disconnectedness. -/
theorem extremal_iff : ExtremallyDisconnected (Extension X k) ↔ ExtremallyDisconnected X := by
  constructor
  · intro h
    refine ⟨fun U hu ↦ ?_⟩
    have ho := h.open_closure _ (hu.preimage (continuous_project (a := (Subtype.val : Marks X → X))
      (m := (⊤ : Fin (k + 1)))))
    rw [← open_project.preimage_closure_eq_closure_preimage continuous_project] at ho
    exact ho.preimage old_closed.continuous
  intro h
  refine ⟨fun U hu ↦ ?_⟩
  rw [closure_eq hu]
  exact (h.open_closure _ (open_project _ hu)).preimage continuous_project

variable [ArtinianSpace X] [T0Space X] [PreconnectedSpace X] [Nontrivial X]

omit [ArtinianSpace X] [T0Space X] in
private theorem different {x : X} (hc : IsClosed ({x} : Set X)) (i : Marks X) : i.val ≠ x := by
  rintro rfl
  obtain ⟨y, hy⟩ := exists_ne i.val
  exact hy (show y ∈ ({i.val} : Set X) from
    (IsClopen.eq_univ ⟨hc, i.property⟩ (singleton_nonempty _)).symm ▸ mem_univ y)

/-- The extension has a cut point exactly when the original space has a closed one. -/
theorem cut_iff :
    HasCutPoint (Extension X k) ↔ ∃ x : X, IsClosed ({x} : Set X) ∧ ¬IsPreconnected {x}ᶜ := by
  have : PreconnectedSpace (Extension X k) := preconnected
  constructor
  · rintro ⟨(x | ⟨i, j⟩), hd⟩
    · have hc : IsClosed ({x} : Set X) := by
        apply (old_isClosed (a := (Subtype.val : Marks X → X)) (m := (⊤ : Fin (k + 1)))).mp
        apply (isClosed_or_isOpen_of_cut hd).resolve_right
        intro ho
        obtain ⟨l, hl⟩ := below_old (k := k) x
        have he : arm l 0 = (old x : Extension X k) := (hl 0).mem_open ho (mem_singleton _)
        contradiction
      refine ⟨x, hc, fun hp ↦ hd (preconnected_of_links ?_
        (hp.image _ old_closed.continuous.continuousOn) ?_)⟩
      · rintro _ ⟨y, hy, rfl⟩ he
        exact hy (old.inj he)
      rintro (y | ⟨l, t⟩) hz
      · exact ⟨_, hz, _, mem_image_of_mem _ (show y ∈ {x}ᶜ from fun he ↦ hz (congrArg old he)),
          specializes_rfl, specializes_rfl⟩
      exact ⟨_, hz, _, mem_image_of_mem _ (show l.val ∈ {x}ᶜ from different hc l),
        specializes_rfl, below l le_top⟩
    exfalso
    refine hd (preconnected_of_links ?_
      (isPreconnected_univ.image _ old_closed.continuous.continuousOn) ?_)
    · rintro _ ⟨y, _, rfl⟩
      simp
    exact fun z hz ↦ ⟨_, hz, _, mem_image_of_mem _ (mem_univ (project z)),
      specializes_rfl, spec_project rfl z⟩
  rintro ⟨x, hc, hd⟩
  refine ⟨old x, fun hp ↦ hd ?_⟩
  have he : project '' ({old x}ᶜ : Set (Extension X k)) = {x}ᶜ := by
    ext y
    constructor
    · rintro ⟨(z | ⟨l, t⟩), hz, rfl⟩
      · exact fun h ↦ hz (congrArg old h)
      exact different hc l
    exact fun h ↦ ⟨old y, fun h' ↦ h (old.inj h'), rfl⟩
  rw [← he]
  exact hp.image _ continuous_project.continuousOn

end TopologyByExample.MinChains
