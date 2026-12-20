/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.Dispersion.Sine
import all TopologyByExample.Slices.Dispersion.Sine
import TopologyByExample.Slices.Dispersion.BridgeLocal
import TopologyByExample.Theorems.PolishSpacesOperators

/-!
# The shrinking bouquet of closed sine curves

In the countable product of based sine curves, take the closed union of the
coordinate axes. Each axis retracts onto a single sine curve by projection.
Outside the origin of that curve the projection has singleton fibres.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology Function

namespace TopologyByExample.PilotFan

open ClosedTopologistsSineCurve PolishSpaces

/-- The individual closed sine curve, based at the origin of the plane. -/
abbrev S := ClosedTopologistsSineCurve

/-- At most one coordinate is different from the origin. -/
def axes : Set (ℕ → S) := {x | ∀ i j, x i ≠ origin → x j ≠ origin → i = j}

/-- The shrinking bouquet with the topology induced from the countable product. -/
abbrev Space := ↥axes

/-- The common vertex of the bouquet. -/
def vertex : Space := ⟨fun _ ↦ origin, fun _ _ h ↦ (h rfl).elim⟩

instance : Nonempty Space := ⟨vertex⟩

/-- The support restriction is closed because it can be tested two coordinates
at a time. -/
theorem isClosed_axes : IsClosed axes := by
  have he : axes = ⋂ i : ℕ, ⋂ j : ℕ, ⋂ _ : i ≠ j,
      {x : ℕ → S | x i = origin} ∪ {x : ℕ → S | x j = origin} := by
    ext x
    simp only [axes, mem_ofPred, mem_iInter, mem_union]
    exact ⟨fun h i j hn ↦ or_iff_not_imp_left.mpr fun hi ↦
      by_contra fun hj ↦ hn (h i j hi hj), fun h i j hi hj ↦
      by_contra fun hn ↦ (h i j hn).elim hi hj⟩
  rw [he]
  exact isClosed_iInter fun i ↦ isClosed_iInter fun j ↦ isClosed_iInter fun _ ↦
    (isClosed_eq (continuous_apply i) continuous_const).union
      (isClosed_eq (continuous_apply j) continuous_const)

instance : CompactSpace Space := isCompact_iff_compactSpace.mp isClosed_axes.isCompact

/-- Projection to a sine curve. -/
def project (i : ℕ) : C(Space, S) :=
  ⟨fun x ↦ x.val i, (continuous_apply i).comp continuous_subtypeVal⟩

/-- Insertion in the specified coordinate. -/
def axis (i : ℕ) : C(S, Space) where
  toFun x := ⟨fun j ↦ if j = i then x else origin, by
    intro j k hj hk
    by_cases e : j = i
    · by_cases d : k = i
      · exact e.trans d.symm
      exact (hk (ite_eq_right d)).elim
    exact (hj (ite_eq_right e)).elim⟩
  continuous_toFun := by
    apply Continuous.subtype_mk
    apply continuous_pi
    intro j
    by_cases he : j = i
    · simp only [ite_eq_left he]; exact continuous_id
    · simp only [ite_eq_right he]; exact continuous_const

/-- Projection splits insertion. -/
@[simp] theorem project_axis (i : ℕ) (x : S) : project i (axis i x) = x := by
  change (if i = i then x else origin) = x
  exact ite_eq_left rfl

/-- Every other projection sends the whole copy to the origin. -/
theorem project_other {i j : ℕ} (h : i ≠ j) (x : S) : project i (axis j x) = origin :=
  ite_eq_right h

/-- All the origins coincide. -/
@[simp] theorem axis_origin (i : ℕ) : axis i origin = vertex := by
  apply Subtype.ext
  funext j
  change (if j = i then origin else origin) = origin; split <;> rfl

/-- Each axis is a copy of the original space. -/
theorem embedding_axis (i : ℕ) : IsEmbedding (axis i) :=
  .of_leftInverse (f := project i) (project_axis i) (project i).continuous (axis i).continuous

/-- A nonzero coordinate determines the entire tuple. -/
theorem axis_project {x : Space} {i : ℕ} (hi : project i x ≠ origin) :
    axis i (project i x) = x := by
  apply Subtype.ext
  funext j
  change (if j = i then x.val i else origin) = x.val j
  by_cases e : j = i
  · rw [e, ite_eq_left rfl]
  rw [ite_eq_right e]
  exact Eq.symm (by_contra fun h ↦ e (x.property j i h hi))

/-- Every nonvertex point lies on a single axis. -/
theorem exists_project {x : Space} (h : x ≠ vertex) : ∃ i, project i x ≠ origin := by
  by_contra! h'
  exact h (Subtype.ext (funext h'))

/-- The axes cover the bouquet. -/
theorem cover (x : Space) : ∃ i, x ∈ range (axis i) := by
  rcases eq_or_ne x vertex with rfl | h
  · exact ⟨0, origin, axis_origin _⟩
  obtain ⟨i, hi⟩ := exists_project h
  exact ⟨i, _, axis_project hi⟩

/-- The connected copies all share the vertex. -/
instance : PreconnectedSpace Space := by
  constructor
  apply isPreconnected_of_forall vertex
  intro x _
  obtain ⟨i, hi⟩ := cover x
  exact ⟨range (axis i), subset_univ _, ⟨origin, axis_origin _⟩, hi,
    isPreconnected_range (axis i).continuous⟩

/-- If a map moves the vertex then the projection to the axis containing
its image has a fixed point away from the origin. -/
theorem fixedPointProperty : FixedPointProperty Space := by
  refine ⟨fun f hf ↦ ?_⟩
  rcases eq_or_ne (f vertex) vertex with h | h
  · exact ⟨vertex, h⟩
  obtain ⟨i, hi⟩ := exists_project h
  obtain ⟨x, hx⟩ := closedSineCurve_fixedPointProperty.out (project i ∘ f ∘ axis i)
    ((project i).continuous.comp (hf.comp (axis i).continuous))
  change project i (f (axis i x)) = x at hx
  have hn : project i (f (axis i x)) ≠ origin := by
    rw [hx]
    rintro rfl
    rw [axis_origin] at hx
    exact hi hx
  exact ⟨axis i x, (axis_project hn).symm.trans (congrArg (axis i) hx)⟩

/-- The copy in the first coordinate is a retract. -/
theorem not_semiContractible : ¬ LocalHomotopy.SemiContractible Space :=
  fun h ↦ Pilot.no_semi (PilotBridge.semiContractible_retract (axis 0).continuous
    (project 0).continuous (project_axis 0) h)

/-- A connected subset missing the vertex stays on a single axis. -/
theorem same_axis {U : Set Space} (hu : IsPreconnected U) (hv : vertex ∉ U)
    {x : Space} (hx : x ∈ U) {i : ℕ} (hi : project i x ≠ origin) :
    ∀ z ∈ U, project i z ≠ origin := by
  let A := project i ⁻¹' ({origin}ᶜ : Set S)
  have ho : IsOpen A := isOpen_compl_singleton.preimage (project i).continuous
  have hc : IsClosed (range (axis i)) := (isCompact_range (axis i).continuous).isClosed
  have hd : Disjoint A (range (axis i))ᶜ :=
    disjoint_left.mpr fun z hz h ↦ h ⟨_, axis_project hz⟩
  have hs : U ⊆ A ∪ (range (axis i))ᶜ := by
    intro z hz
    by_cases he : z ∈ range (axis i)
    · obtain ⟨s, rfl⟩ := he
      left
      change project i (axis i s) ≠ origin
      rw [project_axis]
      rintro rfl
      exact hv ((axis_origin i) ▸ hz)
    exact Or.inr he
  exact fun _ h ↦ hu.subset_left_of_subset_union ho hc.isOpen_compl hd hs ⟨x, hx, hi⟩ h

/-- Delete a countable dispersion set on each copy, together with the vertex. -/
theorem hasCountableDispersionSet : HasCountableDispersionSet Space := by
  obtain ⟨D, hd, ht⟩ := closedSineCurve_hasCountableDispersionSet.exists_set
  let E := insert vertex (⋃ i, axis i '' D)
  refine ⟨E, (countable_iUnion fun i ↦ hd.image (axis i)).insert _, ?_⟩
  intro U hu hc x hx y hy
  have hv : vertex ∉ U := fun he ↦ hu he (Or.inl rfl)
  obtain ⟨i, hi⟩ := exists_project (x := x) fun he ↦ hv (he ▸ hx)
  have hs := same_axis hc hv hx hi
  have hsub : project i '' U ⊆ Dᶜ := by
    rintro _ ⟨z, hz, rfl⟩ hm
    exact hu hz (Or.inr (mem_iUnion.mpr ⟨i, _, hm, axis_project (hs z hz)⟩))
  have he := ht _ hsub (hc.image _ (project i).continuous.continuousOn)
    (mem_image_of_mem _ hx) (mem_image_of_mem _ hy)
  exact (axis_project hi).symm.trans ((congrArg (axis i) he).trans (axis_project (hs y hy)))

/-- Interleave the countably many planar covers by zero-dimensional subspaces. -/
theorem countableDimensionalSpace : CountableDimensionalSpace Space := by
  obtain ⟨A, ha, hz⟩ := Pilot.sine_dimension.out
  let B (k : ℕ × ℕ) := axis k.1 '' A k.2
  refine ⟨fun n ↦ B (Nat.unpair n), eq_univ_of_forall fun x ↦ ?_, fun n ↦ ?_⟩
  · obtain ⟨i, y, rfl⟩ := cover x
    obtain ⟨m, hm⟩ := mem_iUnion.mp (ha.symm.subset (mem_univ y))
    refine mem_iUnion.mpr ⟨Nat.pair i m, ?_⟩
    rw [Nat.unpair_pair]
    exact mem_image_of_mem (axis i) hm
  exact (Homeomorph.zeroDimensionalSpace_iff
    ((embedding_axis _).homeomorphImage (A _))).mp (hz _)

end TopologyByExample.PilotFan
