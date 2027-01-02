/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.CompactTests.KelleySeparation
public import TopologyByExample.Theorems.Condensed.EpiPoints
public import TopologyByExample.Theorems.Condensed.CompactRepresentables
public import TopologyByExample.Theorems.Condensed.SingleCover

/-!
# Recognizing compact condensed sets from spaces

A single compact Hausdorff cover of a weak Hausdorff space forces it to be compact
Hausdorff. Applied to the Kelleyfication, this also recognizes the compact condensed
sets among those coming from k₂-Hausdorff spaces.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

public section

open CategoryTheory

namespace TopologyByExample.CondensedTopology.Ordinary

open CompactTests

universe u

/-- For a weak Hausdorff space a quasicompact condensation forces compactness and
Hausdorff separation in the original topology. -/
theorem Quasicompact.compactSpace_t2Space {X : Type u} [TopologicalSpace X]
    [WeakHausdorffSpace X] (h : Quasicompact (obj X)) : CompactSpace X ∧ T2Space X := by
  obtain ⟨K, f, hf⟩ := h.exists_epi
  have : CompactlyGeneratedSpace K :=
    compactlyGeneratedSpace_of_isOpen fun _ h ↦ h K id continuous_id
  obtain ⟨g, hg⟩ := exists_continuous_surjection_of_epi f
  exact compactSpace_t2Space_of_surjective g.continuous hg

variable (X : Type u) [TopologicalSpace X]

/-- Recognition of quasicompactness for a weak Hausdorff space. -/
theorem quasicompact_obj_iff [WeakHausdorffSpace X] :
    Quasicompact (obj X) ↔ CompactSpace X ∧ T2Space X := by
  refine ⟨Quasicompact.compactSpace_t2Space, ?_⟩
  rintro ⟨_, _⟩
  exact quasicompact_obj X

/-- Recognition of categorical compactness for a weak Hausdorff space. -/
theorem isFinitelyPresentable_obj_iff [WeakHausdorffSpace X] :
    IsFinitelyPresentable.{u + 1} (obj X) ↔ CompactSpace X ∧ T2Space X := by
  constructor
  · intro _
    exact (quasicompact_obj_iff X).mp quasicompact_of_isFinitelyPresentable
  · rintro ⟨_, _⟩
    exact isFinitelyPresentable_obj X

variable [KTwoHausdorff X]

/-- A k₂-Hausdorff space gives a quasicompact condensed set exactly when the recovered
topology is compact Hausdorff. -/
theorem quasicompact_obj_iff_of_kTwoHausdorff :
    Quasicompact (obj X) ↔ CompactSpace (Kelleyfication X) ∧ T2Space (Kelleyfication X) := by
  have := (weakHausdorffSpace_kelleyfication_iff X).mpr inferInstance
  rw [← quasicompact_obj_iff (Kelleyfication X)]
  exact ⟨fun h ↦ h.of_iso (kelleyIso X).symm, fun h ↦ h.of_iso (kelleyIso X)⟩

/-- A k₂-Hausdorff space gives a categorically compact condensed set exactly when the
recovered topology is compact Hausdorff. -/
theorem isFinitelyPresentable_obj_iff_of_kTwoHausdorff :
    IsFinitelyPresentable.{u + 1} (obj X) ↔
      CompactSpace (Kelleyfication X) ∧ T2Space (Kelleyfication X) := by
  constructor
  · intro _
    exact (quasicompact_obj_iff_of_kTwoHausdorff X).mp quasicompact_of_isFinitelyPresentable
  · rintro ⟨_, _⟩
    have := isFinitelyPresentable_obj (Kelleyfication X)
    exact isCardinalPresentable_of_iso (kelleyIso X) _

/-- Categorical compactness and quasicompactness agree for condensations of
k₂-Hausdorff spaces. -/
theorem isFinitelyPresentable_obj_iff_quasicompact :
    IsFinitelyPresentable.{u + 1} (obj X) ↔ Quasicompact (obj X) :=
  (isFinitelyPresentable_obj_iff_of_kTwoHausdorff X).trans
    (quasicompact_obj_iff_of_kTwoHausdorff X).symm

end TopologyByExample.CondensedTopology.Ordinary
