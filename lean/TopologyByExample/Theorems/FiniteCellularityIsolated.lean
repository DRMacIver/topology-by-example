/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FiniteCellularity
public import TopologyByExample.Theorems.StarCoverBasics
public import TopologyByExample.Theorems.VolterraSpaces
public import TopologyByExample.Theorems.DenseSets
public import TopologyByExample.Theorems.PointGames
public import Mathlib.Topology.Connected.LocallyPathConnected
import Mathlib.Tactic.TypeStar

/-!
# Dense isolated points and finite cellularity

Under finite cellularity the isolated points form a finite set. When they
are dense, their singleton closures cover the space and give explicit
paths in small neighbourhoods.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology

namespace TopologyByExample.CountablyManyRegularOpenSets

variable {X : Type*} [TopologicalSpace X] [CountablyManyRegularOpenSets X]

private def points (X : Type*) [TopologicalSpace X] := {x : X | IsOpen ({x} : Set X)}

/-- The isolated singletons form a disjoint family of nonempty opens. -/
theorem finite_isolated : {x : X | IsOpen ({x} : Set X)}.Finite := by
  have hi : Function.Injective (fun x : X ↦ ({x} : Set X)) :=
    fun _ _ h ↦ singleton_eq_singleton_iff.mp h
  apply Set.Finite.of_finite_image _ hi.injOn
  refine finite_cellular _ ?_ ?_
  · rintro _ ⟨x, hx, rfl⟩
    exact ⟨hx, singleton_nonempty _⟩
  rintro _ ⟨x, _, rfl⟩ _ ⟨y, _, rfl⟩ hn
  exact disjoint_singleton.mpr fun he ↦ hn (congrArg singleton he)

private theorem supports (hd : DenseIsolatedPoints X) (x : X) : ∃ d ∈ points X, d ⤳ x := by
  have hc : IsClosed (⋃ d ∈ points X, closure {d}) :=
    finite_isolated.isClosed_biUnion fun _ _ ↦ isClosed_closure
  have hs : points X ⊆ ⋃ d ∈ points X, closure {d} :=
    fun d he ↦ mem_iUnion₂.mpr ⟨d, he, subset_closure rfl⟩
  obtain ⟨d, he, hm⟩ := mem_iUnion₂.mp (closure_minimal hs hc (hd x))
  exact ⟨d, he, specializes_iff_mem_closure.mpr hm⟩

/-- The finite dense set of isolated points works for every open cover. -/
theorem stronglyStarCompact (hd : DenseIsolatedPoints X) : StarCover.StronglyStarCompact X :=
  StarCover.StronglyStarCompact.of_dense finite_isolated hd

/-- Nested nonempty neighbourhoods always have a common isolated point. -/
theorem stronglyChoquet (hd : DenseIsolatedPoints X) : StronglyChoquetSpace X := by
  refine ⟨fun _ _ p ↦ p.2, fun _ _ _ h ↦ ⟨h, Subset.rfl⟩, fun p hp hn ↦ ?_⟩
  have hm : Antitone fun n ↦ (p n).2 := antitone_nat_of_succ_le hn
  have hf : ∃ᶠ n in atTop, ∃ d ∈ points X, d ∈ (p n).2 := by
    refine (Eventually.of_forall fun n ↦ ?_).frequently
    obtain ⟨d, h, he⟩ := mem_closure_iff_nhds.mp (hd (p n).1) _ (hp n)
    exact ⟨d, he, h⟩
  obtain ⟨d, _, hh⟩ := (show (points X).Finite from finite_isolated).frequently_exists.mp hf
  refine ⟨d, fun n ↦ ?_⟩
  obtain ⟨k, hk, he⟩ := frequently_atTop.mp hh n
  exact hm hk he

/-- Every nonempty Gδ set contains an isolated point. -/
theorem almostP (hd : DenseIsolatedPoints X) : AlmostPSpace X := by
  rintro A ha ⟨x, hx⟩
  obtain ⟨d, he, hs⟩ := supports hd x
  refine ⟨d, interior_maximal (singleton_subset_iff.mpr ?_) he rfl⟩
  obtain ⟨U, hu, rfl⟩ := ha.eq_iInter_nat
  exact mem_iInter.mpr fun n ↦ hs.mem_open (hu n) (mem_iInter.mp hx n)

/-- Neighbouring points can be joined through a common isolated point. -/
theorem locallyPathConnected (hd : DenseIsolatedPoints X) : LocallyPathConnectedSpace X := by
  refine locallyPathConnectedSpace_iff_isOpen_pathComponentIn.mpr fun z U ho ↦
    isOpen_iff_mem_nhds.mpr fun x hx ↦ ?_
  let D := {d ∈ points X | ¬ d ⤳ x}
  have hf : D.Finite := finite_isolated.subset (sep_subset _ _)
  have hc : IsClosed (⋃ d ∈ D, closure {d}) := hf.isClosed_biUnion fun _ _ ↦ isClosed_closure
  have hn : x ∈ (⋃ d ∈ D, closure {d})ᶜ := by
    intro h
    obtain ⟨d, he, hm⟩ := mem_iUnion₂.mp h
    exact he.2 (specializes_iff_mem_closure.mpr hm)
  have hxu : x ∈ U := pathComponentIn_subset hx
  refine mem_of_superset (inter_mem (ho.mem_nhds hxu) (hc.isOpen_compl.mem_nhds hn)) ?_
  rintro y ⟨hy, hy'⟩
  obtain ⟨d, he, hs⟩ := supports hd y
  have hdx : d ⤳ x := by
    by_contra hbad
    exact hy' (mem_iUnion₂.mpr ⟨d, ⟨he, hbad⟩, specializes_iff_mem_closure.mp hs⟩)
  have hdu := hs.mem_open ho hy
  exact JoinedIn.trans hx ((hdx.joinedIn hdu hxu).symm.trans (hs.joinedIn hdu hy))

end TopologyByExample.CountablyManyRegularOpenSets
