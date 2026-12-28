/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DenseSets
public import TopologyByExample.Theorems.SeparationMore
public import TopologyByExample.Theorems.SigmaLocallyFinitePiBase
import TopologyByExample.Theorems.NetworkValues

/-!
# A π-base of isolated singletons

The open set of isolated points in a Gδ space decomposes into countably
many closed discrete sets. The singletons in each layer are locally finite.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X] [GDeltaSpace X]

/-- The isolated singletons in a Gδ space form a σ-locally finite π-base
if the isolated points are dense. -/
theorem DenseIsolatedPoints.sigmaLocallyFinitePiBase (h : DenseIsolatedPoints X) :
    SigmaLocallyFinitePiBase X := by
  let D := {x : X | IsOpen ({x} : Set X)}
  have ho : IsOpen D :=
    isOpen_iff_forall_mem_open.mpr fun x hx ↦ ⟨{x}, singleton_subset_iff.mpr hx, hx, rfl⟩
  obtain ⟨U, hu, he⟩ := (GDeltaSpace.out ho.isClosed_compl).eq_iInter_nat
  let F (n : ℕ) := (U n)ᶜ
  have hd : D = ⋃ n, F n := by
    unfold F
    rw [← compl_iInter, ← he, compl_compl]
  have hi (n : ℕ) (x : X) (hx : x ∈ F n) : IsOpen ({x} : Set X) := by
    change x ∈ D
    rw [hd]
    exact mem_iUnion.mpr ⟨n, hx⟩
  have hdis (n : ℕ) : IsDiscrete (F n) :=
    isDiscrete_iff_forall_mem_exists_isOpen.mpr fun x hx ↦
      ⟨{x}, hi n x hx, inter_eq_left.mpr (singleton_subset_iff.mpr hx)⟩
  refine SigmaLocallyFinitePiBase.of_indexed (F := fun n (x : F n) ↦ {x.val})
    (fun n x ↦ hi n _ x.property)
    (fun n ↦ locallyFinite_closed_discrete (hu n).isClosed_compl (hdis n)) ?_
  intro V hv hn
  obtain ⟨x, hx, hi⟩ := DenseIsolatedPoints.iff.mp h V hv hn
  change x ∈ D at hi
  rw [hd] at hi
  obtain ⟨n, hi⟩ := mem_iUnion.mp hi
  exact ⟨n, ⟨x, hi⟩, singleton_nonempty _, singleton_subset_iff.mpr hx⟩

end TopologyByExample
