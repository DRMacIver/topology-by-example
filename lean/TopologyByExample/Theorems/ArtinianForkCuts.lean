/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianForkArms
public import TopologyByExample.Theorems.ArtinianMarkedCutBase
import Mathlib.Tactic.TypeStar

/-!
# The cut points of a two-stage attachment

Deleting the second mark leaves the tip of the first arm above it.
After deleting a point on a second arm, the only way to lose all
links to the first extension is to remove the sole connecting point.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.ForkArms

open ChainAttachment

variable {X ι : Type*} [TopologicalSpace X] {a : ι → X} {m : Fin 3}

private theorem cut_zero (i : ι) : ¬IsPreconnected ({arm i 0}ᶜ : Set (Space a 0)) := by
  let U := range (arm i : _ → Space a 0)
  let V := Uᶜ ∪ {arm i 0}
  have hv : IsOpen V := by
    refine ⟨?_, ?_, ?_⟩
    · rw [show old ⁻¹' V = univ by ext; simp [V, U]]
      exact isOpen_univ
    · intro l j k hj hk
      by_cases hl : l = i
      · subst l
        have he := (show arm i k ∉ U ∨ arm i k = arm i 0 from hk).resolve_left
          (not_not.mpr (mem_range_self _))
        exact Or.inr (congrArg _ ((hj.trans_eq (arm.inj he).2).antisymm (Fin.zero_le _)))
      exact Or.inl (by simp [U, Ne.symm hl])
    intro l _
    by_cases hl : l = i
    · subst l; exact Or.inr rfl
    exact Or.inl (by simp [U, Ne.symm hl])
  intro hp
  obtain ⟨z, hz, hu, ht⟩ := hp U V (open_arm _) hv
    (fun z _ ↦ or_iff_not_imp_left.mpr fun h ↦ Or.inl h)
    ⟨arm i 2, by simp, mem_range_self _⟩ ⟨old (second a i), by simp, Or.inl (by simp [U])⟩
  exact hz (ht.resolve_left (not_not.mpr hu))

variable [PreconnectedSpace X]

/-- Deletion disconnects the space exactly at the first points of the
second arms, and only in the single-link construction. -/
theorem cut_iff (hn : ¬HasClosedPoint X) (hc : ¬HasCutPoint X) (z : Space a m) :
    ¬IsPreconnected ({z}ᶜ : Set (Space a m)) ↔ m = 0 ∧ ∃ i, z = arm i 0 := by
  have : PreconnectedSpace (First a) := preconnected
  have hk : ¬HasCutPoint (First a) := no_cut (by decide) hn hc
  refine ⟨fun hz ↦ by_contra fun h ↦ hz ?_, ?_⟩
  · let D := (old : First a → Space a m) ⁻¹' {z}ᶜ
    have hd : IsPreconnected D := by
      cases z with
      | old x =>
        rw [show D = {x}ᶜ by ext; simp [D]]
        exact by_contra fun h' ↦ hk ⟨x, h'⟩
      | arm i j =>
        rw [show D = univ by ext; simp [D]]
        exact isPreconnected_univ
    refine preconnected_of_links (image_preimage_subset _ _)
      (hd.image _ old_closed.continuous.continuousOn) ?_
    rintro (x | ⟨i, j⟩) hp
    · exact ⟨_, hp, _, mem_image_of_mem _ (show x ∈ D from hp), specializes_rfl, specializes_rfl⟩
    have ha : ∃ x ∈ D, second a i ⤳ x := by
      by_cases he : old (second a i) = z
      · exact ⟨arm i 3, by simp [D, ← he, second], arm_spec.mpr ⟨rfl, by decide⟩⟩
      exact ⟨_, he, specializes_rfl⟩
    obtain ⟨x, hx, hs⟩ := ha
    have hb : ∃ k, arm i k ≠ z ∧ k ≤ m ∧ k ≤ j := by
      by_cases he : z = arm i 0
      · have hm : m ≠ 0 := fun he' ↦ h ⟨he', i, he⟩
        have hj : j ≠ 0 := fun he' ↦ hp ((congrArg (arm i) he').trans he.symm)
        have hh : ∀ k : Fin 3, k ≠ 0 → 1 ≤ k := by decide
        exact ⟨1, by simp [he], hh m hm, hh j hj⟩
      exact ⟨0, Ne.symm he, Fin.zero_le _, Fin.zero_le _⟩
    obtain ⟨k, hne, hkm, hkj⟩ := hb
    exact ⟨arm i k, hne, _, mem_image_of_mem _ hx,
      arm_spec.mpr ⟨rfl, hkj⟩, across.mpr ⟨hkm, hs⟩⟩
  rintro ⟨rfl, i, rfl⟩
  exact cut_zero i

/-- Every cut is at an isolated nonclosed point. -/
theorem isolated (hn : ¬HasClosedPoint X) (hc : ¬HasCutPoint X) :
    MarkedFibres.InfiniteBase.IsolatedCuts (Space a m) := by
  intro z hz
  obtain ⟨rfl, i, rfl⟩ := (cut_iff hn hc z).mp hz
  refine ⟨?_, fun h ↦ (show (0 : Fin 3) ≠ ⊤ by decide) (arm_isClosed.mp h).1⟩
  simpa only [show Iic (0 : Fin 3) = {0} by ext; simp, image_singleton] using
    open_segment (a := second a) (m := (0 : Fin 3)) i 0

/-- The choice of a single link controls the existence of a cut. -/
theorem has_cut_iff [Nonempty ι] (hn : ¬HasClosedPoint X) (hc : ¬HasCutPoint X) :
    HasCutPoint (Space a m) ↔ m = 0 := by
  constructor
  · intro h
    obtain ⟨z, hz⟩ := h.exists_point
    exact ((cut_iff hn hc z).mp hz).1
  have : PreconnectedSpace (First a) := preconnected
  have : PreconnectedSpace (Space a m) := preconnected
  intro h
  obtain ⟨i⟩ := ‹Nonempty ι›
  exact ⟨arm i 0, (cut_iff hn hc _).mpr ⟨h, i, rfl⟩⟩

end TopologyByExample.ForkArms
