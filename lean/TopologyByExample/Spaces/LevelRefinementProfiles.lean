/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LevelRefinementBaire
import TopologyByExample.Theorems.Disconnectedness

/-!
# Three profiles for the level ideal on βℕ

Two splitting refinements respectively keep the natural numbers dense
or make them clopen. A third example has a clopen compact remainder.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.LevelRefinement.Beta

open NovakAccumulation

variable {h : Ultrafilter ℕ → ℕ}

/-- A principal ultrafilter is always isolated. -/
theorem hasIsolatedPoint : HasIsolatedPoint (Space h) :=
  ⟨⟨pure 0⟩, isolated (mem_range_self 0)⟩

/-- Original clopens still separate the ultrafilters. -/
theorem totallySeparatedSpace : TotallySeparatedSpace (Space h) := by
  have := StoneCechNaturals.extremallyDisconnected
  exact totallySeparated

/-- The finer topology cannot introduce nontrivial convergent sequences. -/
theorem sequentiallyDiscrete : SequentiallyDiscreteSpace (Space h) := by
  have := StoneCechNaturals.extremallyDisconnected
  have := SequentiallyDiscreteSpace.of_extremallyDisconnected (X := Ultrafilter ℕ)
  constructor
  intro u p hu
  exact (SequentiallyDiscreteSpace.eventually_eq_of_tendsto _ _
    ((continuous_val.tendsto p).comp hu)).mono fun _ he ↦ Space.ext he

/-- Distinct principal heights force noncompactness. -/
theorem not_compact (hp : InjOn h principals) : ¬CompactSpace (Space h) := by
  intro hc
  have hf := (compact_iff.mp (isCompact_univ (X := Space h))).2
  exact principals_infinite (Finite.of_finite_image (hf.subset (image_mono fun p _ ↦
    ⟨⟨p⟩, trivial, rfl⟩)) hp)

/-- The free part is compact as soon as its heights are bounded. -/
theorem compact_free (hf : (h '' principalsᶜ).Finite) : IsCompact (free h) := by
  have he : Space.val '' free h = principalsᶜ :=
    image_preimage_eq _ (equiv h).surjective
  rw [compact_iff, he]
  exact ⟨StoneCechRemainder.isOpen_range_pure.isClosed_compl.isCompact, hf⟩

/-- Every point has a compact open neighbourhood. -/
theorem weaklyLocallyCompact (hp : InjOn h principals) (hf : (h '' principalsᶜ).Finite) :
    WeaklyLocallyCompactSpace (Space h) := by
  constructor
  intro p
  by_cases hx : p.val ∈ principals
  · exact ⟨{p}, isCompact_singleton, (isolated hx).mem_nhds rfl⟩
  exact ⟨free h, compact_free hf, (open_free hp).mem_nhds hx⟩

/-- Constant initial values put all principal points at one level. -/
theorem dense_height : (height (fun _ ↦ 0) '' principals).Finite := by
  apply (finite_singleton 0).subset
  rintro _ ⟨_, ⟨n, rfl⟩, rfl⟩
  exact height_pure _ n

/-- Taking the identity as the initial prescription separates the principal heights. -/
theorem distinct_height : InjOn (height id) principals := by
  rintro _ ⟨m, rfl⟩ _ ⟨n, rfl⟩ he
  rw [height_pure, height_pure] at he
  exact congrArg pure he

/-- Put principal n at level n and every free ultrafilter at level zero. -/
noncomputable def principalHeight (p : Ultrafilter ℕ) : ℕ := by
  classical
  exact if p ∈ principals then invFun pure p else 0

/-- The principal points have distinct heights in the third refinement. -/
theorem principalHeight_injective : InjOn principalHeight principals := by
  classical
  have hm (n : ℕ) : principalHeight (pure n) = n := by
    rw [principalHeight, ite_eq_left (show pure n ∈ principals from mem_range_self n),
      leftInverse_invFun Ultrafilter.pure_injective n]
  rintro _ ⟨m, rfl⟩ _ ⟨n, rfl⟩ he
  rw [hm, hm] at he
  exact congrArg pure he

/-- The remainder has bounded height in the third refinement. -/
theorem principalHeight_bounded : (principalHeight '' principalsᶜ).Finite := by
  classical
  apply (finite_singleton 0).subset
  rintro _ ⟨p, hp, rfl⟩
  exact ite_eq_right hp

end TopologyByExample.LevelRefinement.Beta
