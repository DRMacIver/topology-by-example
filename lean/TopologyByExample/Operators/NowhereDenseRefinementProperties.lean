/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.NowhereDenseRefinement
public import TopologyByExample.Theorems.NodecCompactSets
public import TopologyByExample.Theorems.CompleteProperties
import TopologyByExample.Theorems.HomeomorphInvariance
import Mathlib.Tactic.TypeStar

/-!
# Separation and connectedness for the nowhere dense refinement

The α-topology retains the original isolated points and the same clopens.
The continuous real functions do not change, so neither does strong
zero-dimensionality.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.NowhereDenseRefinement

variable {X : Type*} [TopologicalSpace X]

/-- The same points are isolated before and after refinement. -/
theorem isolated_iff (x : NowhereDenseRefinement X) :
    IsOpen ({x} : Set _) ↔ IsOpen ({forget x} : Set X) := by
  have he : forget ⁻¹' ({forget x} : Set X) = {x} := by
    rw [← image_singleton, preimage_image_eq _ forget.injective]
  rw [← he]
  refine ⟨fun h ↦ ?_, fun h ↦ h.preimage continuous_forget⟩
  have hn := subset_interior_closure h (mem_singleton _)
  obtain ⟨y, hy⟩ := closure_nonempty_iff.mp ⟨forget x, interior_subset hn⟩
  exact interior_eq_iff_isOpen.mp (Subset.antisymm interior_subset
    (singleton_subset_iff.mpr ((mem_singleton_iff.mp (interior_subset hy)) ▸ hy)))

/-- Existence of an isolated point is preserved and reflected. -/
theorem hasIsolated_iff : HasIsolatedPoint (NowhereDenseRefinement X) ↔ HasIsolatedPoint X := by
  constructor
  · rintro ⟨x, h⟩
    exact ⟨forget x, (isolated_iff x).mp h⟩
  rintro ⟨x, h⟩
  exact ⟨forget.symm x, (isolated_iff _).mpr h⟩

/-- Density of isolated points is preserved and reflected. -/
theorem denseIsolated_iff : DenseIsolatedPoints (NowhereDenseRefinement X) ↔
    DenseIsolatedPoints X := by
  unfold DenseIsolatedPoints
  rw [← dense_iff (A := {x : X | IsOpen ({x} : Set X)})]
  exact iff_of_eq (congrArg Dense (Set.ext fun x ↦ isolated_iff x))

/-- Resolvability is preserved and reflected. -/
theorem resolvable_iff : ResolvableSpace (NowhereDenseRefinement X) ↔ ResolvableSpace X := by
  constructor
  · rintro ⟨A, B, ha, hb, hd⟩
    exact ⟨forget.symm ⁻¹' A, forget.symm ⁻¹' B, dense_iff.mp ha, dense_iff.mp hb,
      hd.preimage forget.symm⟩
  rintro ⟨A, B, ha, hb, hd⟩
  exact ⟨_, _, dense_iff.mpr ha, dense_iff.mpr hb, hd.preimage forget⟩

/-- The refinement is submaximal precisely when every dense set has dense interior. -/
theorem submaximal_iff : SubmaximalSpace (NowhereDenseRefinement X) ↔
    ∀ A : Set X, Dense A → Dense (interior A) := by
  refine ⟨fun h A ha ↦ dense_interior (h _ (dense_iff.mpr ha)) (dense_iff.mpr ha), ?_⟩
  intro h A ha
  apply (isOpen_iff (A := forget.symm ⁻¹' A)).mpr
  rw [(h (forget.symm ⁻¹' A) (dense_iff.mp ha)).closure_eq, interior_univ]
  exact subset_univ _

/-- Separation by open sets is retained. -/
theorem t0 [T0Space X] : T0Space (NowhereDenseRefinement X) :=
  t0Space_of_injective_of_continuous forget.injective continuous_forget

/-- Closed singletons remain closed. -/
theorem t1 [T1Space X] : T1Space (NowhereDenseRefinement X) :=
  t1Space_of_injective_of_continuous forget.injective continuous_forget

/-- Locally closed singletons become open or closed. -/
theorem tHalf [TDSpace X] : THalfSpace (NowhereDenseRefinement X) := by
  intro x
  by_cases hx : IsOpen ({forget x} : Set X)
  · exact Or.inl ((isolated_iff x).mpr hx)
  have hn : IsNowhereDense ({forget x} : Set X) :=
    TDSpace.nowhereDense_of_discrete subsingleton_singleton.isDiscrete (by
      rintro _ rfl
      exact hx)
  right
  rw [← preimage_image_eq {x} forget.injective, image_singleton]
  exact nodec _ (nowhereDense_iff.mpr hn)

/-- Hausdorffness is unchanged. -/
theorem t2_iff : T2Space (NowhereDenseRefinement X) ↔ T2Space X :=
  codense.t2Space_iff

/-- The Urysohn property is unchanged. -/
theorem urysohn_iff : T25Space (NowhereDenseRefinement X) ↔ T25Space X :=
  codense.t25Space_iff

/-- Functional Hausdorffness is unchanged. -/
theorem functionallyHausdorff_iff : FunctionallyHausdorffSpace (NowhereDenseRefinement X) ↔
    FunctionallyHausdorffSpace X :=
  codense.functionallyHausdorffSpace_iff

/-- Total separation is unchanged. -/
theorem totallySeparated_iff : TotallySeparatedSpace (NowhereDenseRefinement X) ↔
    TotallySeparatedSpace X :=
  codense.totallySeparatedSpace_iff

/-- Pseudocompactness is unchanged. -/
theorem pseudocompact_iff : PseudocompactSpace (NowhereDenseRefinement X) ↔
    PseudocompactSpace X :=
  codense.pseudocompactSpace_iff

/-- Strong connectedness is unchanged. -/
theorem stronglyConnected_iff : StronglyConnectedSpace (NowhereDenseRefinement X) ↔
    StronglyConnectedSpace X :=
  codense.stronglyConnectedSpace_iff

/-- Preconnectedness is preserved and reflected, including the empty case. -/
theorem preconnected_iff : PreconnectedSpace (NowhereDenseRefinement X) ↔
    PreconnectedSpace X := by
  constructor
  · intro h
    exact forget.surjective.denseRange.preconnectedSpace continuous_forget
  intro h
  have hp := IdealRefinement.isPreconnected isPreconnected_univ (codense (X := X)).codenseOn_univ
  exact ⟨by simpa only [preimage_univ] using hp⟩

/-- Extremal disconnectedness is unchanged. -/
theorem extremallyDisconnected_iff : ExtremallyDisconnected (NowhereDenseRefinement X) ↔
    ExtremallyDisconnected X := by
  refine ⟨fun _ ↦ codense.extremallyDisconnected_of, fun _ ↦ ⟨fun W hw ↦ ?_⟩⟩
  obtain ⟨U, E, hu, he, heq⟩ := (isOpen_iff_diff (A := forget.symm ⁻¹' W)).mp hw
  have hw' : W = forget ⁻¹' (U \ E) := congrArg (preimage forget) heq
  rw [hw', codense.closure_diff hu he]
  exact (ExtremallyDisconnected.open_closure U hu).preimage continuous_forget

/-- Semiregularity occurs just for semiregular spaces that were already nodec. -/
theorem semiregular_iff : SemiregularSpace (NowhereDenseRefinement X) ↔
    SemiregularSpace X ∧ NodecSpace X := by
  constructor
  · intro h
    have hn : NodecSpace X := fun _ he ↦
      by_contra fun hc ↦ codense.not_semiregularSpace he hc h
    exact ⟨(Homeomorph.semiregularSpace_iff (homeomorph hn)).mp h, hn⟩
  rintro ⟨hs, hn⟩
  exact (Homeomorph.semiregularSpace_iff (homeomorph hn)).mpr hs

open ZeroSets

/-- A zero set of the refinement was already a zero set. -/
theorem zeroSet {A : Set (NowhereDenseRefinement X)} (h : IsZeroSet A) :
    IsZeroSet (forget.symm ⁻¹' A) := by
  obtain ⟨f, hf, rfl⟩ := h
  exact ⟨f ∘ forget.symm, codense.continuous_of_regularSpace hf, rfl⟩

/-- Strong zero-dimensionality is unchanged. -/
theorem stronglyZeroDimensional_iff : StronglyZeroDimensionalSpace (NowhereDenseRefinement X) ↔
    StronglyZeroDimensionalSpace X := by
  constructor
  · intro h
    constructor
    intro A B ha hb hd
    obtain ⟨U, hu, ua, ub⟩ := h.out _ _ (ha.preimage continuous_forget)
      (hb.preimage continuous_forget) (hd.preimage forget)
    exact ⟨_, codense.isClopen hu, preimage_mono ua, preimage_mono ub⟩
  intro h
  constructor
  intro A B ha hb hd
  obtain ⟨U, hu, ua, ub⟩ := h.out _ _ (zeroSet ha) (zeroSet hb) (hd.preimage forget.symm)
  exact ⟨_, hu.preimage continuous_forget, preimage_mono ua, preimage_mono ub⟩

end TopologyByExample.NowhereDenseRefinement
