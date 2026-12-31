/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.AlphaProductsNoethLabels
public import TopologyByExample.Theorems.AlphaProductsNoethTransfer
public import TopologyByExample.Theorems.CoreCompactStrongFan
public import TopologyByExample.Theorems.FrechetAlpha

/-!
# The labelled Noetherian space is Fréchet, has α₄ and fails α₃

A set with infinitely many infinite traces on either side has infinite
intersection with a member of the other family. On a single side the
convergence test at the apex detects the failure of the third property.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set TopologicalSpace Topology Function

namespace TopologyByExample.Alpha.NoethLabels

open Crossed.Labels

private theorem infinite_side (A : Set Point) (h : {i | (A ∩ piece i).Infinite}.Infinite) :
    ∃ i, (Orthogonal.trace (side i) (cell i ⁻¹' A)).Infinite := by
  by_contra! hn
  let J (i : Bool) (a : side i) : Index := .inl ⟨i, a⟩
  have hf i := ((hn i).preimage
    (Subtype.val_injective : Injective (Subtype.val : side i → Set ℕ)).injOn).image (J i)
  apply h
  refine ((finite_univ : (univ : Set Bool).Finite).biUnion fun i _ ↦ hf i).subset ?_
  rintro (⟨i, a⟩ | p) hi
  · refine mem_iUnion₂.mpr ⟨i, mem_univ _, a, ⟨a.property, ?_⟩, rfl⟩
    apply Set.Infinite.of_image (cell i)
    rw [image_inter_preimage, inter_comm]
    exact hi
  exact (hi ((finite_singleton _).subset inter_subset_right)).elim

/-- The labelled family passes the trace test. -/
theorem escape : ClosedBlocks.Presentation.Escape piece := by
  intro A h
  obtain ⟨i, hi⟩ := infinite_side A h
  have hn : ¬ Orthogonal.Avoids (side (!i)) (cell i ⁻¹' A) :=
    fun he ↦ hi ((pair i).left _ he)
  unfold Orthogonal.Avoids at hn
  push Not at hn
  obtain ⟨b, hb, hinf⟩ := hn
  exact ⟨_, image_subset_iff.mpr inter_subset_left, hinf.image (cell_inj i).injOn,
    finite_traces (fun a ha ↦ ((pair i).orthogonal b hb a ha).subset
      (inter_subset_inter inter_subset_right Subset.rfl))⟩

instance : FrechetUrysohnSpace Point := presentation.frechet escape

/-- Noetherianity and countability supply strong fan tightness. -/
theorem four : Space .four Point := by
  have : LocallyCompactSpace Point :=
    ⟨fun _ U hu ↦ ⟨U, hu, Subset.rfl, NoetherianSpace.isCompact U⟩⟩
  have : CoreCompactSpace Point := coreCompactSpace_of_locallyCompactSpace
  have : CountablyTightSpace Point := ⟨fun A _ h ↦ ⟨A, Subset.rfl, to_countable _, h⟩⟩
  exact (StronglyFrechetUrysohn.of_strongFan CoreCompactSpace.strongFanTightness).alphaFour

/-- One side already supplies the obstruction to the third property. -/
theorem not_three : ¬Space .three Point := by
  intro h
  let := Orthogonal.topology (side false)
  apply Orthogonal.not_three (pair false)
  refine of_convergence_test h (x := (0 : ℕ)) (y := apex)
    (fun z hz ho ↦ (hz (mem_singleton_iff.mp ho).symm).elim) (cell_inj false) ?_
  exact fun A ↦ (Orthogonal.converges_iff _ A).trans (converges_iff false A).symm

end TopologyByExample.Alpha.NoethLabels
