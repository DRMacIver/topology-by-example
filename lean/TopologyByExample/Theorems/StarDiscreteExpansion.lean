/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.StarDiscreteClosures
public import TopologyByExample.Theorems.StarLocalFiniteness
public import TopologyByExample.Theorems.CollectionwiseNormal
public import TopologyByExample.Theorems.ClosedPointBumps
import all TopologyByExample.Theorems.ClosedPointBumps
import TopologyByExample.Theorems.TinyBundle018

/-!
# Discrete expansions and star selections

Discrete open expansions of singleton closures allow a family star to
bound a maximal separated set. For limit point compactness only the
expansion of a countable closed discrete set is needed.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology

namespace TopologyByExample.StarCover

variable {X : Type*} [TopologicalSpace X]

/-- In a collectionwise normal space a finite or countable family star gives a
point star with the same bound. -/
theorem FamilyStar.pointStar [CollectionwiseNormalSpace X] {b : ClosureCoverSize}
    (h : FamilyStar b X) : PointStar b X := by
  intro 𝒰 ho hu
  obtain ⟨D, hd, hs⟩ := exists_separated_star hu
  obtain ⟨W, hw, hsub, -, hl⟩ := CollectionwiseNormalSpace.discrete_open_expansion
    _ (fun _ ↦ univ) (fun _ ↦ isClosed_closure) (discrete_closures_of_separated ho hu hd)
    (fun _ ↦ isOpen_univ) (fun _ ↦ subset_univ _)
  have hb := h.small_univ_of_pointClosure hl.locallyFinite hw fun d ↦ ⟨d.val, hsub d⟩
  refine ⟨D, ?_, hs⟩
  simpa only [image_univ, Subtype.range_coe] using hb.image Subtype.val

/-- A collectionwise normal star-Lindelöf space is strongly star-Lindelöf. -/
theorem StarLindelof.strong_of_collectionwiseNormal [CollectionwiseNormalSpace X]
    (h : StarLindelof X) : StronglyStarLindelof X :=
  FamilyStar.pointStar (b := .countable) h

/-- In a pseudonormal star-compact space an infinite set must have a limit point. -/
theorem StarCompact.limitPointCompact_of_pseudonormal [PseudonormalSpace X]
    (h : StarCompact X) : ∀ s : Set X, s.Infinite → ∃ x, AccPt x (𝓟 s) := by
  classical
  intro s hs
  by_contra hno
  let e := hs.natEmbedding s
  let x (n) := (e n).val
  have he : Function.Injective x := Subtype.val_injective.comp e.injective
  have hc (t : Set X) (ht : t ⊆ range x) : IsClosed t := by
    have hts : t ⊆ s := ht.trans (range_subset_iff.mpr fun n ↦ (e n).property)
    exact isClosed_iff_accPt.mpr fun y hy ↦ (hno ⟨y, hy.mono (principal_mono.mpr hts)⟩).elim
  obtain ⟨U, ho, hx, hl⟩ := PseudonormalSpace.expand he hc
  apply infinite_univ (α := ℕ)
  refine FamilyStar.small_univ_of_pointClosure (b := .finite) h hl ho fun n ↦ ⟨x n, ?_⟩
  rw [(hc _ (singleton_subset_iff.mpr (mem_range_self n))).closure_eq]
  exact singleton_subset_iff.mpr (hx n)

end TopologyByExample.StarCover
