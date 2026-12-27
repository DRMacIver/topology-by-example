/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.StarDegrees
public import TopologyByExample.Cardinals.CoverReduction
import Mathlib.Tactic.TypeStar

/-!
# Locally countable families and the star-Lindelöf degree

Mark one point of each of a family of pairwise disjoint open sets.
If the marks form a closed set and the family is locally countable,
its size is bounded by the star-Lindelöf degree.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Cardinal hiding univ
open Set Topology TopologicalSpace

namespace TopologyByExample.Cardinals

open StarCover

universe u

/-- A locally countable disjoint open expansion gives a lower bound
for the star-Lindelöf degree. -/
theorem mk_le_starLindelofDegree_of_markers {X I : Type u} [TopologicalSpace X]
    (p : I → X) (hc : IsClosed (range p)) (U : I → Set X)
    (ho : ∀ i, IsOpen (U i)) (hp : ∀ i, p i ∈ U i)
    (hd : ∀ i j, (U i ∩ U j).Nonempty → i = j)
    (hl : ∀ x : X, ∃ V : Set X, IsOpen V ∧ x ∈ V ∧ {i | (U i ∩ V).Nonempty}.Countable) :
    #I ≤ starLindelofDegree X := by
  let hits (V : Set X) := {i | (U i ∩ V).Nonempty}
  let C := {V : Set X | IsOpen V ∧ (hits V).Countable ∧ ∀ i, p i ∈ V → V = U i}
  have hU (i : I) : U i ∈ C := by
    refine ⟨ho i, (countable_singleton i).mono (fun j hj ↦ hd j i hj), fun j hj ↦ ?_⟩
    exact congrArg U (hd i j ⟨_, hj, hp j⟩)
  have hC : ⋃₀ C = univ := by
    refine eq_univ_of_forall fun x ↦ ?_
    by_cases hx : x ∈ range p
    · obtain ⟨i, rfl⟩ := hx
      exact mem_sUnion.mpr ⟨_, hU i, hp i⟩
    obtain ⟨V, hv, he, hn⟩ := hl x
    refine mem_sUnion.mpr ⟨V ∩ (range p)ᶜ,
      ⟨hv.inter hc.isOpen_compl, hn.mono ?_, ?_⟩, he, hx⟩
    · rintro i ⟨z, hz, hv, -⟩
      exact ⟨z, hz, hv⟩
    exact fun i hi ↦ (hi.2 (mem_range_self i)).elim
  have h := aleph0_le_starLindelofDegree X
  obtain ⟨S, hm, hs, he⟩ :=
    (starLindelofDegree_le_iff h).mp le_rfl C (fun _ hv ↦ hv.1) hC
  have hall : ⋃ V : S, hits V.val = univ := by
    refine eq_univ_of_forall fun i ↦ ?_
    obtain ⟨v, hv, hi, w, hw, hn⟩ :=
      mem_family_star.mp (show p i ∈ star (⋃₀ S) C by rw [he]; trivial)
    obtain rfl := hv.2.2 i hi
    exact mem_iUnion.mpr ⟨⟨w, hw⟩, hn⟩
  have hb := mk_iUnion_le_of_bounds h hm (s := fun V : S ↦ hits V.val)
    (fun V ↦ (hs V.property).2.1.le_aleph0.trans h)
  rwa [hall, mk_univ] at hb

end TopologyByExample.Cardinals
