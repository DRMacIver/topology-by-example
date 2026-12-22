/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianAttachmentSeparation
public import TopologyByExample.Theorems.CutPoints
import Mathlib.Tactic.TypeStar

/-!
# Cut points controlled by attachment positions

A single point joining the end of a chain to the original space is a cut
point. Two such links prevent the appearance of any cut points when the
original space has neither cut points nor closed points. A single new point
below a closed mark also makes the mark a cut point.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.ChainAttachment

variable {X ι : Type*} {a : ι → X} {n : ℕ} {m : Fin (n + 1)} [TopologicalSpace X]

/-- A preconnected subspace controls a larger subspace if each point shares
a generalisation in the larger subspace with a point of the smaller one. -/
theorem preconnected_of_links {D S : Set X} (hd : D ⊆ S) (hp : IsPreconnected D)
    (h : ∀ z ∈ S, ∃ w ∈ S, ∃ d ∈ D, w ⤳ z ∧ w ⤳ d) : IsPreconnected S := by
  rintro U V ho hv hc ⟨x, hx, hu⟩ ⟨y, hy, hv'⟩
  obtain ⟨u, hs, p, hp', hux, hup⟩ := h x hx
  obtain ⟨v, ht, q, hq, hvy, hvq⟩ := h y hy
  by_cases hpu : p ∈ U
  · by_cases hqv : q ∈ V
    · obtain ⟨d, hd', hh⟩ := hp U V ho hv (hd.trans hc) ⟨p, hp', hpu⟩ ⟨q, hq, hqv⟩
      exact ⟨d, hd hd', hh⟩
    exact ⟨v, ht, hvq.mem_open ho ((hc (hd hq)).resolve_right hqv), hvy.mem_open hv hv'⟩
  exact ⟨u, hs, hux.mem_open ho hu, hup.mem_open hv ((hc (hd hp')).resolve_left hpu)⟩

/-- Attaching chains preserves preconnectedness. -/
theorem preconnected [PreconnectedSpace X] : PreconnectedSpace (ChainAttachment a m) := by
  have hp : IsPreconnected (range (old : X → ChainAttachment a m)) := by
    rw [← image_univ]
    exact isPreconnected_univ.image _ old_closed.continuous.continuousOn
  refine ⟨preconnected_of_links (subset_univ _) hp ?_⟩
  rintro (x | ⟨i, j⟩) _
  · exact ⟨_, mem_univ _, _, mem_range_self x, specializes_rfl, specializes_rfl⟩
  exact ⟨arm i 0, mem_univ _, _, mem_range_self (a i),
    arm_spec.mpr ⟨rfl, Fin.zero_le _⟩, below i (Fin.zero_le _)⟩

/-- An arm joined at its first position has a disconnected puncture there. -/
theorem puncture_arm (i : ι) (hm : m = 0) (hn : m < ⊤) :
    ¬IsPreconnected ({arm i m}ᶜ : Set (ChainAttachment a m)) := by
  let U := range (arm i : _ → ChainAttachment a m)
  let V := Uᶜ ∪ {arm i m}
  have hv : IsOpen V := by
    refine ⟨?_, ?_, ?_⟩
    · rw [show old ⁻¹' V = univ by ext; simp [V, U]]
      exact isOpen_univ
    · intro l j k hj hk
      by_cases hl : l = i
      · subst l
        have he := (show arm i k ∉ U ∨ arm i k = arm i m from hk).resolve_left
          (not_not.mpr (mem_range_self _))
        have hjm : j = m := (hj.trans_eq (arm.inj he).2).antisymm (hm ▸ Fin.zero_le _)
        exact Or.inr (congrArg _ hjm)
      exact Or.inl (by simp [U, Ne.symm hl])
    intro l _
    by_cases hl : l = i
    · subst l; exact Or.inr rfl
    exact Or.inl (by simp [U, Ne.symm hl])
  intro hp
  obtain ⟨z, hz, hu, ht⟩ := hp U V (open_arm _) hv
    (fun z _ ↦ or_iff_not_imp_left.mpr fun h ↦ Or.inl h)
    ⟨arm i ⊤, fun he ↦ hn.ne (arm.inj he).2.symm, mem_range_self _⟩
    ⟨old (a i), by simp, Or.inl (by simp [U])⟩
  exact hz (ht.resolve_left (not_not.mpr hu))

/-- A single connecting position and at least one further position supply
a cut point. -/
theorem hasCutPoint [PreconnectedSpace X] [Nonempty ι] (hm : m = 0) (hn : m < ⊤) :
    HasCutPoint (ChainAttachment a m) := by
  obtain ⟨i⟩ := ‹Nonempty ι›
  have : PreconnectedSpace (ChainAttachment a m) := preconnected
  exact ⟨arm i m, puncture_arm i hm hn⟩

/-- A single new predecessor of a closed point makes that point a cut point
as long as the original space is connected and nontrivial. -/
theorem hasCutPoint_of_closed [PreconnectedSpace X] [Nontrivial X] (i : ι)
    (hi : IsClosed ({a i} : Set X)) : HasCutPoint (ChainAttachment a (0 : Fin 1)) := by
  obtain ⟨x, hx⟩ := exists_ne (a i)
  let U := range (arm i : _ → ChainAttachment a (0 : Fin 1))
  let V := Uᶜ ∩ ({old (a i)} : Set (ChainAttachment a (0 : Fin 1)))ᶜ
  have hv : IsOpen V := by
    refine ⟨?_, ?_, ?_⟩
    · rw [show old ⁻¹' V = {a i}ᶜ by ext; simp [V, U]]
      exact hi.isOpen_compl
    · intro l j k _ hk
      exact (show k = j by omega) ▸ hk
    intro l hl
    have hn : i ≠ l := fun h ↦ hl.2 (h ▸ rfl)
    simp [V, U, hn]
  have : PreconnectedSpace (ChainAttachment a (0 : Fin 1)) := preconnected
  refine ⟨old (a i), fun hp ↦ ?_⟩
  obtain ⟨z, _, hu, ht⟩ := hp U V (open_arm _) hv
    (fun z hz ↦ or_iff_not_imp_left.mpr fun h ↦ ⟨h, hz⟩)
    ⟨arm i 0, by simp, mem_range_self _⟩ ⟨old x, by simp [hx], by simp [V, U, hx]⟩
  exact ht.1 hu

/-- Two or more connecting positions on every arm preserve the absence
of cut points if the original space has no closed point. -/
theorem no_cut (hm : 0 < m) (hn : ¬HasClosedPoint X) (hc : ¬HasCutPoint X) :
    ¬HasCutPoint (ChainAttachment a m) := by
  intro h
  have hp : PreconnectedSpace X := by
    have surj : Function.Surjective (project : ChainAttachment a m → X) := fun x ↦ ⟨old x, rfl⟩
    exact preconnectedSpace_iff_univ.mpr (by
      rw [← surj.range_eq, ← image_univ]
      exact isPreconnected_univ.image _ continuous_project.continuousOn)
  obtain ⟨p, hdis⟩ := h.exists_point
  let D := (old : X → ChainAttachment a m) ⁻¹' {p}ᶜ
  have hd : IsPreconnected D := by
    cases p with
    | old x =>
      rw [show D = {x}ᶜ by ext; simp [D]]
      exact by_contra fun h' ↦ hc ⟨x, h'⟩
    | arm i j =>
      rw [show D = univ by ext; simp [D]]
      exact isPreconnected_univ
  have good (i : ι) : ∃ x ∈ D, a i ⤳ x := by
    by_cases ha : a i ∈ D
    · exact ⟨_, ha, specializes_rfl⟩
    have he : old (a i) = p := not_not.mp ha
    by_contra! hh
    refine hn ⟨a i, isClosed_of_closure_subset fun x hx ↦ ?_⟩
    have hx' : x ∉ D := fun ht ↦ hh x ht (specializes_iff_mem_closure.mpr hx)
    exact old.inj ((show old x = p from not_not.mp hx').trans he.symm)
  refine hdis (preconnected_of_links (image_preimage_subset _ _)
    (hd.image _ old_closed.continuous.continuousOn) ?_)
  rintro (x | ⟨i, j⟩) hz
  · exact ⟨_, hz, _, mem_image_of_mem _ (show x ∈ D from hz), specializes_rfl, specializes_rfl⟩
  obtain ⟨x, hx, hs⟩ := good i
  have aux : ∃ k, arm i k ≠ p ∧ k ≤ m ∧ k ≤ j := by
    by_cases he : arm i 0 = p
    · have hj : j ≠ 0 := fun he' ↦ hz ((congrArg (arm i) he').trans he)
      refine ⟨min m j, fun h' ↦ ?_, min_le_left _ _, min_le_right _ _⟩
      exact (lt_min hm (lt_of_le_of_ne (Fin.zero_le _) (Ne.symm hj))).ne
        (arm.inj (he.trans h'.symm)).2
    exact ⟨0, he, Fin.zero_le _, Fin.zero_le _⟩
  obtain ⟨k, hk, hkm, hkj⟩ := aux
  exact ⟨arm i k, hk, _, mem_image_of_mem _ hx, arm_spec.mpr ⟨rfl, hkj⟩,
    across.mpr ⟨hkm, hs⟩⟩

end TopologyByExample.ChainAttachment
