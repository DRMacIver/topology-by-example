/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ExceptionalClosedPoints
public import TopologyByExample.Theorems.MetaLindelofPoints
import all TopologyByExample.Theorems.DoubleRecognition
import all TopologyByExample.Theorems.ExceptionalClosedPoints
import Mathlib.Topology.Compactness.NhdsKer
import Mathlib.Tactic.TypeStar

/-!
# Exceptional points for abelian homeomorphism groups

In an abelian homeomorphism group the transposition of two indistinguishable points
is central, so the pair forms an orbit. With finitely many orbits, only finitely
many points can have indistinguishable partners. A compact point closure therefore
contains a closed point or meets this finite exceptional set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology

namespace TopologyByExample.AbelianExceptionalPoints

variable {X : Type*} [TopologicalSpace X] [AbelianHomeomorphismGroup X]

/-- Two distinct indistinguishable points form a homeomorphism orbit. -/
theorem orbit_eq_pair {x y : X} (hy : y ≠ x) (hxy : Inseparable x y) :
    {z : X | ∃ e : X ≃ₜ X, e x = z} = {x, y} := by
  classical
  apply Subset.antisymm
  · rintro _ ⟨e, rfl⟩
    exact DoubleRecognition.support hy hxy e
  · obtain ⟨e, he⟩ := DoubleRecognition.swap hxy
    exact insert_subset ⟨Homeomorph.refl X, rfl⟩
      (singleton_subset_iff.mpr ⟨e, by rw [he, Equiv.swap_apply_left]⟩)

variable [FinitelyManyOrbitsSpace X]

/-- Only finitely many points have a topologically indistinguishable partner. -/
theorem finite_inseparable_points : {x : X | ∃ y ≠ x, Inseparable x y}.Finite := by
  have := FinitelyManyOrbitsSpace.out (X := X)
  let q := Quotient.mk (homeoOrbitSetoid X)
  refine Set.Finite.of_finite_fibers q (Set.toFinite _) ?_
  rintro _ ⟨x, ⟨y, hy, hxy⟩, rfl⟩
  have hf : {z : X | ∃ e : X ≃ₜ X, e x = z}.Finite := by
    rw [orbit_eq_pair hy hxy]
    exact (finite_singleton y).insert x
  exact hf.subset fun z hz ↦ Quotient.exact (show q z = q x from hz.2).symm

private theorem countablyCompact_of_compact_closures
    (hc : ∀ x : X, IsCompact (closure ({x} : Set X)))
    (hl : ∀ s : Set X, s.Infinite → ∃ x, AccPt x (𝓟 s)) : CountablyCompactSpace X :=
  countablyCompact_of_limitPointCompact_closedPoints finite_inseparable_points
    (fun x ↦ ExceptionalClosedPoints.testHomeo x (hc x)) hl

/-- Submetacompactness promotes limit point compactness to compactness. -/
theorem compact_of_submetacompact [SubmetacompactSpace X]
    (hl : ∀ s : Set X, s.Infinite → ∃ x, AccPt x (𝓟 s)) : CompactSpace X := by
  have := countablyCompact_of_compact_closures isCompact_closure_singleton_of_submetacompact hl
  exact compactSpace_of_submeta

/-- In a countably metacompact meta-Lindelöf space, limit point compactness suffices
for compactness. -/
theorem compact_of_meta_countablyMetacompact [MetaLindelofSpace X] [CountablyMetacompactSpace X]
    (hl : ∀ s : Set X, s.Infinite → ∃ x, AccPt x (𝓟 s)) : CompactSpace X := by
  have := countablyCompact_of_compact_closures
    isCompact_closure_singleton_of_meta_countablyMetacompact hl
  exact compactSpace_of_meta

/-- In an R₀ space, point closures are indiscrete and hence compact. -/
theorem countablyCompact_of_r0 [R0Space X]
    (hl : ∀ s : Set X, s.Infinite → ∃ x, AccPt x (𝓟 s)) : CountablyCompactSpace X :=
  countablyCompact_of_compact_closures (fun _ ↦ isCompact_closure_singleton) hl

/-- Local relative compactness gives compact point closures. -/
theorem countablyCompact_of_local [LocallyRelativelyCompactSpace X]
    (hl : ∀ s : Set X, s.Infinite → ∃ x, AccPt x (𝓟 s)) : CountablyCompactSpace X :=
  countablyCompact_of_compact_closures isCompact_closure_singleton_of_locallyRelativelyCompact hl

/-- Submetacompactness and countable extent give the Lindelöf property. -/
theorem lindelof_of_submetacompact [SubmetacompactSpace X]
    (hl : ∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) : LindelofSpace X :=
  lindelof_of_submetacompact_countableExtent_closedPoints finite_inseparable_points.countable
    (fun x ↦ ExceptionalClosedPoints.testHomeo x
      (isCompact_closure_singleton_of_submetacompact x)) hl

private theorem lindelof_of_meta_compact_closures [MetaLindelofSpace X]
    (hc : ∀ x : X, IsCompact (closure ({x} : Set X)))
    (hl : ∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) : LindelofSpace X :=
  lindelof_of_meta_countableExtent_closedPoints finite_inseparable_points.countable
    (fun x ↦ ExceptionalClosedPoints.testHomeo x (hc x)) hl

/-- Countably metacompact meta-Lindelöf spaces of countable extent are Lindelöf
under the orbit hypotheses. -/
theorem lindelof_of_meta_countablyMetacompact [MetaLindelofSpace X] [CountablyMetacompactSpace X]
    (hl : ∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) : LindelofSpace X :=
  lindelof_of_meta_compact_closures isCompact_closure_singleton_of_meta_countablyMetacompact hl

/-- Local relative compactness suffices for the meta-Lindelöf countable extent test. -/
theorem lindelof_of_meta_local [MetaLindelofSpace X] [LocallyRelativelyCompactSpace X]
    (hl : ∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) : LindelofSpace X :=
  lindelof_of_meta_compact_closures isCompact_closure_singleton_of_locallyRelativelyCompact hl

/-- The R₀ axiom suffices for the meta-Lindelöf countable extent test. -/
theorem lindelof_of_meta_r0 [MetaLindelofSpace X] [R0Space X]
    (hl : ∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) : LindelofSpace X :=
  lindelof_of_meta_compact_closures (fun _ ↦ isCompact_closure_singleton) hl

private theorem compact_of_no_closed_point (hc : ∀ x : X, IsCompact (closure ({x} : Set X)))
    (hn : ¬ HasClosedPoint X) : CompactSpace X := by
  have he : nhdsKer {x : X | ∃ y ≠ x, Inseparable x y} = univ := by
    apply eq_univ_of_forall
    intro x
    obtain ⟨y, hy, h⟩ := ExceptionalClosedPoints.testHomeo x (hc x)
    exact mem_nhdsKer_iff_specializes.mpr
      ⟨y, h.resolve_left (fun h' ↦ hn ⟨y, h'⟩), specializes_iff_mem_closure.mpr hy⟩
  exact isCompact_univ_iff.mp (he ▸ finite_inseparable_points.isCompact.nhdsKer)

/-- Without closed points, submetacompactness implies compactness. -/
theorem compact_of_submetacompact_no_closed_point [SubmetacompactSpace X]
    (hn : ¬ HasClosedPoint X) : CompactSpace X :=
  compact_of_no_closed_point isCompact_closure_singleton_of_submetacompact hn

/-- Without closed points, countable metacompactness and the meta-Lindelöf property
imply compactness. -/
theorem compact_of_meta_countablyMetacompact_no_closed_point [MetaLindelofSpace X]
    [CountablyMetacompactSpace X] (hn : ¬ HasClosedPoint X) : CompactSpace X :=
  compact_of_no_closed_point isCompact_closure_singleton_of_meta_countablyMetacompact hn

/-- Without closed points, local relative compactness implies compactness. -/
theorem compact_of_local_no_closed_point [LocallyRelativelyCompactSpace X]
    (hn : ¬ HasClosedPoint X) : CompactSpace X :=
  compact_of_no_closed_point isCompact_closure_singleton_of_locallyRelativelyCompact hn

end TopologyByExample.AbelianExceptionalPoints
