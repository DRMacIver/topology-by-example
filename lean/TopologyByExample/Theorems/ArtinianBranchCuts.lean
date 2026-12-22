/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianBranches
public import TopologyByExample.Theorems.ArtinianAttachmentCuts
public import TopologyByExample.Theorems.ArtinianOrdinal
import Mathlib.Tactic.TypeStar

/-!
# Recognising the original space by cut points

Joining points are cut points. If the original space has neither cut
points nor closed points, deleting one of its points leaves the whole
extension preconnected. A homeomorphism must then carry the original
space entirely into one closed piece. Incomparability distinguishes it
from the branches when those are hereditarily connected.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.Branches

variable {X ι T : Type*} {a : ι → X} [TopologicalSpace X] [TopologicalSpace T]

/-- Joining branches preserves preconnectedness. -/
theorem preconnected [PreconnectedSpace X] : PreconnectedSpace (Branches a T) := by
  have hp : IsPreconnected (range (old : X → Branches a T)) := by
    rw [← image_univ]
    exact isPreconnected_univ.image _ old_closed.continuous.continuousOn
  refine ⟨ChainAttachment.preconnected_of_links (subset_univ _) hp ?_⟩
  rintro (x | i | ⟨i, t⟩) _
  · exact ⟨_, mem_univ _, _, mem_range_self x, specializes_rfl, specializes_rfl⟩
  · exact ⟨joint i, mem_univ _, _, mem_range_self (a i), specializes_rfl, to_mark _⟩
  exact ⟨joint i, mem_univ _, _, mem_range_self (a i), to_tip _ _, to_mark _⟩

private theorem whole_tip {D : Set (Branches a T)} (hp : IsPreconnected D)
    (i : ι) (hn : joint i ∉ D) (t : T) (ht : tip i t ∈ D) :
    D ⊆ range (tip i) := by
  intro z hz
  by_contra hx
  obtain ⟨w, hw, hu, hv⟩ := hp _ _ (open_branch i)
    (tip_closed i).isClosed_range.isOpen_compl
    (fun y _ ↦ or_iff_not_imp_right.mpr fun h ↦ Or.inr (not_not.mp h))
    ⟨_, ht, Or.inr (mem_range_self _)⟩ ⟨z, hz, hx⟩
  exact hn ((hu.resolve_right hv) ▸ hw)

/-- Removing a joining point detaches its whole nonempty branch. -/
theorem joint_cut [Nonempty T] (i : ι) :
    ¬IsPreconnected ({joint i}ᶜ : Set (Branches a T)) := by
  intro hp
  obtain ⟨t⟩ := ‹Nonempty T›
  have h := whole_tip hp i (by simp) t (by simp)
  obtain ⟨y, he⟩ := h (show old (a i) ∈ ({joint i}ᶜ : Set (Branches a T)) by simp)
  contradiction

/-- A joining point supplies a cut point. -/
theorem hasCutPoint [PreconnectedSpace X] [Nonempty ι] [Nonempty T] :
    HasCutPoint (Branches a T) := by
  have : PreconnectedSpace (Branches a T) := preconnected
  exact ⟨joint (Classical.arbitrary ι), joint_cut _⟩

/-- An original point is not a cut point when the original space has
neither cut points nor closed points. -/
theorem old_no_cut [PreconnectedSpace X] (hn : ¬HasClosedPoint X) (hc : ¬HasCutPoint X)
    (p : X) : IsPreconnected ({old p}ᶜ : Set (Branches a T)) := by
  let D := ({p}ᶜ : Set X)
  have hd : IsPreconnected D := by_contra fun h ↦ hc ⟨p, h⟩
  have good (i : ι) : ∃ x ∈ D, a i ⤳ x := by
    by_cases ha : a i ∈ D
    · exact ⟨_, ha, specializes_rfl⟩
    have he : a i = p := not_not.mp ha
    by_contra! hh
    refine hn ⟨a i, isClosed_of_closure_subset fun x hx ↦ ?_⟩
    have hx' : x ∉ D := fun ht ↦ hh x ht (specializes_iff_mem_closure.mpr hx)
    exact (show x = p from not_not.mp hx').trans he.symm
  refine ChainAttachment.preconnected_of_links ?_
    (hd.image old old_closed.continuous.continuousOn) ?_
  · rintro _ ⟨x, hx, rfl⟩ he
    exact hx (old.inj he)
  rintro (x | i | ⟨i, t⟩) hz
  · exact ⟨_, hz, _, mem_image_of_mem _ (show x ∈ D from fun h ↦ hz (congrArg old h)),
      specializes_rfl, specializes_rfl⟩
  · obtain ⟨x, hx, hs⟩ := good i
    exact ⟨_, hz, _, mem_image_of_mem _ hx, specializes_rfl,
      (to_mark _).trans (hs.map old_closed.continuous)⟩
  obtain ⟨x, hx, hs⟩ := good i
  exact ⟨joint i, by simp, _, mem_image_of_mem _ hx, to_tip _ _,
    (to_mark _).trans (hs.map old_closed.continuous)⟩

/-- The subspace of original points is invariant. -/
abbrev PreservesOld (a : ι → X) (T : Type*) [TopologicalSpace T] : Prop :=
  ∀ e : Branches a T ≃ₜ Branches a T, ∀ x, ∃ y, e (old x) = old y

/-- The original space is recognised by its lack of cut points, its
preconnectedness and an incomparable pair. -/
theorem preserves [PreconnectedSpace X] [Nonempty T] [HereditarilyConnectedSpace T]
    (hn : ¬HasClosedPoint X) (hc : ¬HasCutPoint X) (hu : ∃ x y : X, ¬x ⤳ y ∧ ¬y ⤳ x) :
    PreservesOld a T := by
  intro e
  let D := e '' range old
  have hd : IsPreconnected D := by
    suffices h : IsPreconnected (range (old : X → Branches a T)) from
      h.image _ e.continuous.continuousOn
    rw [← image_univ]
    exact isPreconnected_univ.image _ old_closed.continuous.continuousOn
  have hj (i : ι) : joint i ∉ D := by
    rintro ⟨_, ⟨x, rfl⟩, he⟩
    have hp := (old_no_cut (a := a) hn hc x).image _ e.continuous.continuousOn
    rw [image_compl_eq e.bijective, image_singleton, he] at hp
    exact joint_cut i hp
  have hm (x : X) : e (old x) ∈ D := mem_image_of_mem _ (mem_range_self x)
  intro x
  cases he : e (old x) with
  | old y => exact ⟨y, rfl⟩
  | joint i => exact (hj i (he ▸ hm x)).elim
  | tip i t =>
    have h := whole_tip hd i (hj i) t (he ▸ hm x)
    obtain ⟨p, q, hp, hq⟩ := hu
    obtain ⟨u, hu⟩ := h (hm p)
    obtain ⟨v, hv⟩ := h (hm q)
    have hc := (old_closed (a := a) (T := T)).isEmbedding.isInducing
    rcases HereditarilyConnectedSpace.specializes_or_specializes u v with hs | hs
    · have he' := hs.map (tip_closed (a := a) i).continuous
      rw [hu, hv] at he'
      exact (hp (hc.specializes_iff.mp (e.isInducing.specializes_iff.mp he'))).elim
    have he' := hs.map (tip_closed (a := a) i).continuous
    rw [hu, hv] at he'
    exact (hq (hc.specializes_iff.mp (e.isInducing.specializes_iff.mp he'))).elim

end TopologyByExample.Branches
