/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DiscreteCoversNetwork
public import TopologyByExample.Theorems.ClosedRetracts

/-!
# Networks when countable sets are closed

Each point must have a singleton among the countably many network members
containing it. A σ-locally finite network therefore gives closed discrete layers.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.CountableSetsClosed

variable {X : Type*} [TopologicalSpace X] [CountableSetsClosed X]

/-- A σ-locally finite network yields a countable cover by closed discrete
subspaces when all countable subsets are closed. -/
theorem sigmaClosedDiscrete [SigmaLocallyFiniteNetwork X] : SigmaClosedDiscreteSpace X := by
  classical
  have : T1Space X := ⟨fun x ↦ out _ (countable_singleton x)⟩
  obtain ⟨B, hb, hl⟩ := SigmaLocallyFiniteNetwork.out (X := X)
  let D (n : ℕ) := {x : X | ({x} : Set X) ∈ B n}
  refine ⟨D, eq_univ_iff_forall.mpr fun x ↦ ?_, fun n ↦ ?_⟩
  · let S := {V ∈ ⋃ n, B n | x ∈ V}
    have hs : S.Countable := by
      refine (countable_iUnion fun n ↦
        (((hl n).point_finite x).image Subtype.val).countable).mono ?_
      intro V hv
      obtain ⟨n, hn⟩ := mem_iUnion.mp hv.1
      exact mem_iUnion.mpr ⟨n, ⟨V, hn⟩, hv.2, rfl⟩
    by_contra hx
    have other (V : S) : ∃ y ∈ V.val, y ≠ x := by
      by_contra! he
      have hv : V.val = {x} := Subset.antisymm (fun _ hy ↦ he _ hy)
        (singleton_subset_iff.mpr V.property.2)
      obtain ⟨n, hn⟩ := mem_iUnion.mp V.property.1
      exact hx (mem_iUnion.mpr ⟨n, show ({x} : Set X) ∈ B n from hv ▸ hn⟩)
    choose y hy hne using other
    have := hs.to_subtype
    have hc : IsClosed (range y) := out _ (countable_range y)
    have hmiss : x ∉ range y := by
      rintro ⟨V, h⟩
      exact hne V h
    obtain ⟨V, hV, hxv, hsub⟩ := hb x _ hc.isOpen_compl hmiss
    let i : S := ⟨V, hV, hxv⟩
    exact hsub (hy i) (mem_range_self i)
  · let f (x : D n) : B n := ⟨{x.val}, x.property⟩
    have hi : Function.Injective f := fun x y he ↦
      Subtype.ext (singleton_injective (congrArg Subtype.val he))
    exact closed_discrete_of_locallyFinite ((hl n).comp_injective hi)

end TopologyByExample.CountableSetsClosed
