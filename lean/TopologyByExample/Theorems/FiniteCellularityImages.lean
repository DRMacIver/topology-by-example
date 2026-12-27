/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FiniteCellularity
public import TopologyByExample.Theorems.OpenFamilyCriteria
public import TopologyByExample.Theorems.FunctionallyCountable
import Mathlib.Tactic.TypeStar

/-!
# Finite cellularity, components and separated images

Each connected component is a finite union of irreducible components.
The same observation on open subspaces yields local connectedness.
Hausdorff images have only finitely many points.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- A set without accumulation points is closed and discrete. -/
theorem NoInfiniteDiscreteSubspace.limitPointCompact [h : NoInfiniteDiscreteSubspace X] :
    ∀ S : Set X, S.Infinite → ∃ x, AccPt x (𝓟 S) := by
  intro S hi
  by_contra! hn
  exact hi (h.out S (isClosed_and_isDiscrete_iff_forall_not_accPt.mpr hn).2)

namespace CountablyManyRegularOpenSets

variable [h : CountablyManyRegularOpenSets X]

/-- A connected component is open if there are only finitely many irreducible components. -/
theorem open_component (x : X) : IsOpen (connectedComponent x) := by
  let S := {Z ∈ irreducibleComponents X | Disjoint Z (connectedComponent x)}
  have hf : S.Finite :=
    (countablyManyRegularOpenSets_iff_components.mp h).subset (fun _ hz ↦ hz.1)
  have he : (connectedComponent x)ᶜ = ⋃ Z ∈ S, Z := by
    ext y
    refine ⟨fun hy ↦ mem_iUnion₂.mpr ⟨irreducibleComponent y, ?_, mem_irreducibleComponent⟩,
      fun hy ↦ ?_⟩
    · refine ⟨irreducibleComponent_mem_irreducibleComponents y, disjoint_left.mpr ?_⟩
      intro z hz hz'
      have hzy := (irreducibleComponent_mem_irreducibleComponents y).1.2.isPreconnected
        |>.subset_connectedComponent hz
      exact hy ((connectedComponent_eq hz').symm ▸ hzy mem_irreducibleComponent)
    · obtain ⟨Z, hz, hyz⟩ := mem_iUnion₂.mp hy
      exact fun hy' ↦ disjoint_left.mp hz.2 hyz hy'
  rw [← isClosed_compl_iff, he]
  exact hf.isClosed_biUnion fun Z hz ↦ isClosed_of_mem_irreducibleComponents Z hz.1

/-- Open subspaces have finitely many irreducible components as well. -/
theorem locallyConnected : LocallyConnectedSpace X := by
  refine locallyConnectedSpace_iff_connectedComponentIn_open.mpr fun U hu x hx ↦ ?_
  rw [connectedComponentIn_eq_image hx]
  have : CountablyManyRegularOpenSets U := of_open hu.isOpenEmbedding_subtypeVal
  exact hu.isOpenEmbedding_subtypeVal.isOpenMap _ (open_component _)

/-- Every continuous map into a Hausdorff space has finite range. -/
theorem finite_range [T2Space Y] {f : X → Y} (hf : Continuous f) : (range f).Finite := by
  have : CountablyManyRegularOpenSets (range f) :=
    dense_image hf.rangeFactorization rangeFactorization_surjective.denseRange
  have : Finite (range f) := finite_of_t2
  exact Set.toFinite _

/-- In particular every continuous real image is countable. -/
theorem functionallyCountable : FunctionallyCountable X :=
  fun _ hf ↦ (finite_range hf).countable

end CountablyManyRegularOpenSets

end TopologyByExample
