/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DenseSets
public import TopologyByExample.Theorems.SeparationMore
public import TopologyByExample.Theorems.CozeroComplements
import all TopologyByExample.Theorems.CozeroComplements

/-!
# Isolated points and cozero sets in Gδ spaces

Every set of isolated points is a countable union of clopen sets.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X] [GDeltaSpace X]

/-- A set of isolated points has a decomposition into clopen sets. -/
theorem GDeltaSpace.cozero_of_isolated {D : Set X} (hi : ∀ x ∈ D, IsOpen ({x} : Set X)) :
    IsCozero D := by
  have ho {A : Set X} (ha : A ⊆ D) : IsOpen A :=
    isOpen_iff_forall_mem_open.mpr fun x hx ↦
      ⟨{x}, singleton_subset_iff.mpr hx, hi x (ha hx), rfl⟩
  obtain ⟨U, hu, he⟩ := (GDeltaSpace.out (ho Subset.rfl).isClosed_compl).eq_iInter_nat
  have hd : D = ⋃₀ range fun n ↦ (U n)ᶜ := by
    rw [sUnion_range, ← compl_iInter, ← he, compl_compl]
  rw [hd]
  refine isCozero_sUnion (countable_range _) (forall_mem_range.mpr fun n ↦ ?_)
  have hn : (U n)ᶜ ⊆ D := by
    rw [hd]
    exact subset_sUnion_of_mem (mem_range_self (f := fun m ↦ (U m)ᶜ) n)
  exact clopen_zero (IsClopen.compl ⟨(hu n).isClosed_compl, ho hn⟩)

/-- In a Gδ space with dense isolated points, every cozero set can be complemented
by an open subset of the isolated points. -/
theorem DenseIsolatedPoints.cozeroComplemented (h : DenseIsolatedPoints X) :
    CozeroComplementedSpace X := by
  refine ⟨fun U _ ↦ ?_⟩
  let D := {x : X | IsOpen ({x} : Set X)}
  refine ⟨D \ U, GDeltaSpace.cozero_of_isolated (fun _ hx ↦ hx.1),
    disjoint_left.mpr fun _ hu hv ↦ hv.2 hu, (show Dense D from h).mono ?_⟩
  exact fun x hx ↦ (em (x ∈ U)).imp_right fun hn ↦ ⟨hx, hn⟩

end TopologyByExample
