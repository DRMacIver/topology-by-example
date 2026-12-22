/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianLineActions
public import TopologyByExample.Theorems.LocalProperties
public import Mathlib.Topology.Compactness.CountablyCompact
import TopologyByExample.Theorems.ArtinianChains
import Mathlib.Tactic.TypeStar

/-!
# Distinguishing a chain factor by failure of a retraction

An automorphism taking a vertical line to a horizontal one would induce
a retraction from the base onto a copy of the second factor. This is
impossible if only the base is countably compact or locally finite, or
if the chain is too large.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.RigidChainProduct

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- A product has a nonempty countable closed set exactly when both
factors do. The two sections at any one point suffice. -/
theorem countable_closed_iff :
    (∃ S : Set (X × Y), IsClosed S ∧ S.Nonempty ∧ S.Countable) ↔
      (∃ S : Set X, IsClosed S ∧ S.Nonempty ∧ S.Countable) ∧
      (∃ S : Set Y, IsClosed S ∧ S.Nonempty ∧ S.Countable) := by
  constructor
  · rintro ⟨S, h, ⟨⟨x, y⟩, hp⟩, hc⟩
    let i : X → X × Y := fun z ↦ (z, y)
    let j : Y → X × Y := fun z ↦ (x, z)
    exact ⟨⟨i ⁻¹' S, h.preimage (continuous_id.prodMk continuous_const), ⟨x, hp⟩,
      hc.preimage (show Function.Injective i from fun _ _ e ↦ congrArg Prod.fst e)⟩,
      ⟨j ⁻¹' S, h.preimage (continuous_const.prodMk continuous_id), ⟨y, hp⟩,
      hc.preimage (show Function.Injective j from fun _ _ e ↦ congrArg Prod.snd e)⟩⟩
  rintro ⟨⟨S, hs, hn, hc⟩, ⟨T, ht, hm, hd⟩⟩
  exact ⟨S ×ˢ T, hs.prod ht, hn.prod hm, hc.prod hd⟩

section

variable [T0Space X] [T0Space Y] [HereditarilyConnectedSpace Y]

/-- Turning a vertical line into a horizontal one would exhibit the
second factor as a retract of the first. -/
theorem lines_of_no_retract (h : ∀ (f : X → Y) (g : Y → X), Continuous f → Continuous g →
    ¬Function.LeftInverse f g) :
    PreservesLines X Y := by
  intro e x y z
  have share (s t : Y) : (e (x, s)).1 = (e (x, t)).1 ∨ (e (x, s)).2 = (e (x, t)).2 := by
    rcases HereditarilyConnectedSpace.specializes_or_specializes s t with hs | hs
    · exact share_coordinate_of_specializes e x hs
        fun p q _ _ ↦ HereditarilyConnectedSpace.specializes_or_specializes p q
    · exact (share_coordinate_of_specializes e x hs
        fun p q _ _ ↦ HereditarilyConnectedSpace.specializes_or_specializes p q).imp Eq.symm Eq.symm
  by_contra hn
  have hyz := (share y z).resolve_left hn
  have same (t : Y) : (e (x, t)).2 = (e (x, z)).2 := by
    rcases share t z with ht | ht
    · exact ((share t y).resolve_left fun hu ↦ hn (hu.symm.trans ht)).trans hyz
    exact ht
  refine h (fun u ↦ (e.symm (u, (e (x, z)).2)).2) (fun t ↦ (e (x, t)).1)
    (e.symm.continuous.comp (continuous_id.prodMk continuous_const)).snd
    (e.continuous.comp (continuous_const.prodMk continuous_id)).fst ?_
  intro t
  change (e.symm ((e (x, t)).1, (e (x, z)).2)).2 = t
  rw [← same t]
  exact congrArg Prod.snd (e.symm_apply_apply (x, t))

/-- The absence of a continuous surjection also suffices. -/
theorem lines_of_no_surjection (h : ∀ f : X → Y, Continuous f → ¬Function.Surjective f) :
    PreservesLines X Y :=
  lines_of_no_retract fun f _ hf _ inv ↦ h f hf inv.surjective

/-- A second factor failing local finiteness cannot embed into a
locally finite first factor. -/
theorem lines_of_locallyFinite [LocallyFiniteSpace X] (h : ¬LocallyFiniteSpace Y) :
    PreservesLines X Y := by
  refine lines_of_no_retract fun _ g _ hg inv ↦ h ⟨fun y ↦ ?_⟩
  obtain ⟨S, hs, hf⟩ := LocallyFiniteSpace.out (g y)
  exact ⟨g ⁻¹' S, hg.continuousAt hs, hf.preimage inv.injective.injOn⟩

/-- Countable compactness distinguishes the factors even if their cardinalities
coincide. -/
theorem lines_of_countablyCompact [CountablyCompactSpace X] (h : ¬CountablyCompactSpace Y) :
    PreservesLines X Y := by
  refine lines_of_no_surjection fun f hf hs ↦ h ?_
  have hm := CountablyCompactSpace.isCountablyCompact_univ.image hf
  rw [image_univ, hs.range_eq] at hm
  exact isCountablyCompact_univ_iff.mp hm

end

namespace PreservesLines

/-- When the second factor is rigid, preservation of lines identifies
the group action with the original action on first coordinates. -/
theorem action (s : PreservesLines X Y) [Nonempty Y] [RigidSpace Y] :
    ∃ F : (X ≃ₜ X) ≃* (X × Y ≃ₜ X × Y), ∀ f x y, F f (x, y) = (f x, y) := by
  let G : (X ≃ₜ X) →* (X × Y ≃ₜ X × Y) :=
    { toFun f := f.prodCongr (Homeomorph.refl Y)
      map_one' := rfl
      map_mul' := fun _ _ ↦ rfl }
  have hi : Function.Injective G := by
    intro f g he
    exact Homeomorph.ext fun x ↦ congrArg Prod.fst
      (DFunLike.congr_fun he (x, Classical.arbitrary Y))
  have hs : Function.Surjective G := by
    intro e
    obtain ⟨f, hf⟩ := s.split_of_rigid e
    exact ⟨f, hf.symm⟩
  exact ⟨MulEquiv.ofBijective G ⟨hi, hs⟩, fun _ _ _ ↦ rfl⟩

end PreservesLines

/-- Three cardinal and covering obstructions to the existence of a retraction. -/
theorem action_of_bounds [T0Space X] [T0Space Y] [HereditarilyConnectedSpace Y]
    [ArtinianSpace Y] [Nonempty Y]
    (h : (Countable X ∧ Uncountable Y) ∨ (CountablyCompactSpace X ∧ ¬CountablyCompactSpace Y) ∨
      (LocallyFiniteSpace X ∧ ¬LocallyFiniteSpace Y)) :
    ∃ F : (X ≃ₜ X) ≃* (X × Y ≃ₜ X × Y), ∀ f x y, F f (x, y) = (f x, y) := by
  have : RigidSpace Y := ArtinianSpace.rigid
  apply PreservesLines.action
  rcases h with ⟨_, hu⟩ | ⟨_, hn⟩ | ⟨_, hn⟩
  · exact lines_of_no_surjection fun _ _ hs ↦ not_countable (Function.Surjective.countable hs)
  · exact lines_of_countablyCompact hn
  exact lines_of_locallyFinite hn

end TopologyByExample.RigidChainProduct
