/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Definitions
public import TopologyByExample.OpenProblems.Solutions.TbeOp4715.DenseWitness

/-!
# `π`-weight and density: attainment lemmas

The `π`-weight `topPiWeight X` and the density `topDensity X` of the open-problem catalogue are
infima of cardinals; since cardinals are well-ordered, both are attained. This file records the
attainment and the comparison lemmas used by the Juhász–Shelah theorem: a dense subset of a dense
subspace is dense in the whole space, and a dense subspace `Y` has density at most the `π`-weight.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4715

open Set Cardinal TopologyByExample.OpenProblems

universe u

variable {X : Type u} [TopologicalSpace X]

/-- The `π`-weight is attained by some `π`-base. -/
theorem exists_isPiBase_mk_eq_topPiWeight :
    ∃ P : Set (Set X), IsPiBase P ∧ #P = topPiWeight X := by
  have hne : {κ : Cardinal.{u} | ∃ P : Set (Set X), (∀ U ∈ P, IsOpen U ∧ U.Nonempty) ∧
      (∀ V, IsOpen V → V.Nonempty → ∃ U ∈ P, U ⊆ V) ∧ #P = κ}.Nonempty :=
    ⟨_, openNonempty X, fun U hU ↦ hU, fun V hV hVne ↦ ⟨V, ⟨hV, hVne⟩, le_rfl⟩, rfl⟩
  obtain ⟨P, h1, h2, h3⟩ := csInf_mem hne
  exact ⟨P, ⟨h1, h2⟩, h3⟩

/-- Every `π`-base has at least `topPiWeight X` members. -/
theorem topPiWeight_le_mk {P : Set (Set X)} (hP : IsPiBase P) : topPiWeight X ≤ #P :=
  csInf_le' ⟨P, hP.1, hP.2, rfl⟩

/-- The density is attained by some dense subset. -/
theorem exists_dense_mk_eq_topDensity (Y : Type u) [TopologicalSpace Y] :
    ∃ D : Set Y, Dense D ∧ #D = topDensity Y := by
  have hne : {κ : Cardinal.{u} | ∃ D : Set Y, Dense D ∧ #D = κ}.Nonempty :=
    ⟨_, univ, dense_univ, rfl⟩
  exact csInf_mem hne

/-- A dense subset has at least `topDensity` members. -/
theorem topDensity_le_mk {Y : Type u} [TopologicalSpace Y] {D : Set Y} (hD : Dense D) :
    topDensity Y ≤ #D :=
  csInf_le' ⟨D, hD, rfl⟩

/-- A dense subset of a dense subspace is dense in the whole space. -/
theorem Dense.dense_image_subtypeVal {Y : Set X} (hY : Dense Y) {D : Set Y} (hD : Dense D) :
    Dense (Subtype.val '' D) :=
  hY.denseRange_subtypeVal.dense_image continuous_subtypeVal hD

/-- A dense subspace has density at most the `π`-weight. -/
theorem topDensity_le_topPiWeight {Y : Set X} (hY : Dense Y) : topDensity Y ≤ topPiWeight X := by
  obtain ⟨P, hP, hPc⟩ := exists_isPiBase_mk_eq_topPiWeight (X := X)
  have hpick : ∀ U : P, ∃ y : Y, (y : X) ∈ (U : Set X) := fun U ↦ by
    obtain ⟨y, hyU, hyY⟩ := hY.inter_open_nonempty _ (hP.1 _ U.property).1
      (hP.1 _ U.property).2
    exact ⟨⟨y, hyY⟩, hyU⟩
  choose pick hpick using hpick
  have hD : Dense (range pick) := by
    rw [dense_iff_inter_open]
    rintro V hV ⟨v, hv⟩
    obtain ⟨W, hW, rfl⟩ := isOpen_induced_iff.1 hV
    obtain ⟨U, hU, hUW⟩ := hP.2 W hW ⟨v, hv⟩
    exact ⟨pick ⟨U, hU⟩, hUW (hpick ⟨U, hU⟩), mem_range_self _⟩
  exact (topDensity_le_mk hD).trans (mk_range_le.trans hPc.le)

end TopologyByExample.OpenProblems.Solutions.TbeOp4715
