/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LuzinResolution.Anchor
public import TopologyByExample.Theorems.LuzinResolution.ObservationMaps

/-!
# Deforming compact families of maps out of resolved prisms

A family of maps into a target with Gδ diagonal observes only
countably many exceptional coordinates per factor. Correcting
these coordinates gives a common contraction of the maps.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.LuzinResolution

namespace Products

open scoped unitInterval

variable {ι : Type*} {E : ι → Set ℝ}

variable {K Y : Type*} [TopologicalSpace K] [CompactSpace K] [T2Space K]
  [TopologicalSpace Y]

/-- The set where the contraction is stationary. It contains all
already constant slices and the centre in every slice. -/
def stationary (f : C(K × Family E, Y)) : Set (K × Family E) :=
  {a | a.2 = anchor E ∨ ∀ q, f (a.1, q) = f a}

/-- Evaluate at the centre and extend constantly over each slice. -/
noncomputable def evaluate (f : C(K × Family E, Y)) : C(K × Family E, Y) :=
  ⟨fun a ↦ f (a.1, anchor E), f.continuous.comp (continuous_fst.prodMk continuous_const)⟩

private theorem observed_family (h : IsGδ (diagonal Y)) (f : C(K × Family E, Y)) :
    ∃ (S : ∀ i, Set (E i)) (A : ∀ i, Correction (S i)),
      Continuous fun a : I × (K × Family E) ↦ f (a.2.1, push A a.1 a.2.2) := by
  obtain ⟨S, hs, he⟩ := countable_observation h f
  let A (i) := Classical.choice (correction (hs i))
  let P (a : K × Family E) := (a.1, observe S a.2)
  have hp : Continuous P := continuous_fst.prodMk ((continuous_observe S).comp continuous_snd)
  refine ⟨S, A, continuous_from_projection hp f.continuous ?_
    (g := fun a : I × (K × Family E) ↦ (a.2.1, push A a.1 a.2.2)) ?_⟩
  · rintro ⟨k, p⟩ ⟨l, q⟩ h'
    obtain ⟨hk, hq⟩ := Prod.mk.inj h'
    change k = l at hk
    subst l
    exact he _ _ _ hq
  exact (continuous_fst.comp continuous_snd).prodMk
    ((continuous_observed_push A).comp
      (continuous_fst.prodMk (continuous_snd.comp continuous_snd)))

/-- Any compact Hausdorff family of maps into a space with Gδ
diagonal deforms to the corresponding family of constant maps.
The deformation fixes the value at the centre and leaves all
already constant maps unchanged. -/
theorem deformation (h : IsGδ (diagonal Y)) (f : C(K × Family E, Y)) :
    f.HomotopicRel (evaluate f) (stationary f) := by
  obtain ⟨S, A, hc⟩ := observed_family h f
  let g : C(K × Family E, Y) :=
    ⟨fun a ↦ f (a.1, push A 1 a.2), hc.comp (continuous_const.prodMk continuous_id)⟩
  have h₁ : f.HomotopicRel g (stationary f) := by
    refine ⟨⟨⟨⟨_, hc⟩, fun a ↦ ?_, fun _ ↦ rfl⟩, ?_⟩⟩
    · change f (a.1, push A 0 a.2) = f a
      rw [push_zero]
    intro s a ha
    change f (a.1, push A s a.2) = f a
    rcases ha with ha|ha
    · rw [ha, push_anchor, ← ha]
    exact ha _
  let H (a : I × (K × Family E)) := f (a.2.1, topScale a.1 (push A 1 a.2.2))
  have hH : Continuous H := f.continuous.comp ((continuous_fst.comp continuous_snd).prodMk
    (continuous_topScale.comp (continuous_fst.prodMk
      ((continuous_push A (s := 1) zero_lt_one).comp (continuous_snd.comp continuous_snd)))))
  refine h₁.trans ⟨⟨⟨⟨H, hH⟩, ?_, ?_⟩, ?_⟩⟩
  · intro a
    exact congrArg (fun q ↦ f (a.1, q)) (scale_start A a.2)
  · intro a
    exact congrArg (fun q ↦ f (a.1, q)) (scale_end _)
  intro s a ha
  change f (a.1, topScale s (push A 1 a.2)) = f (a.1, push A 1 a.2)
  rcases ha with ha|ha
  · rw [ha, push_anchor, scale_anchor]
  exact (ha _).trans (ha _).symm

/-- In particular every map out of the product into a space with
Gδ diagonal is nullhomotopic. -/
theorem null (h : IsGδ (diagonal Y)) (f : C(Family E, Y)) : f.Nullhomotopic := by
  let F : C(Unit × Family E, Y) := ⟨fun a ↦ f a.2, f.continuous.comp continuous_snd⟩
  let j : C(Family E, Unit × Family E) := ⟨fun p ↦ ((), p), continuous_const.prodMk continuous_id⟩
  exact ⟨f (anchor E), (deformation h F).homotopic.comp (.refl j)⟩

end Products

end TopologyByExample.LuzinResolution
