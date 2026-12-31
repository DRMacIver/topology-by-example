/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.StarUltrafilters.Disjoint
public import TopologyByExample.Theorems.StarUltrafilters.Dense
public import TopologyByExample.Theorems.StarCovering
public import TopologyByExample.Theorems.StarUltrafilters.Regular

/-!
# A star-compactness criterion using limits along disjoint supports

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.StarUltrafilters

noncomputable section

open Cardinal hiding univ
open Function WeakPPoints LinkedFilters

variable {t : Scale}

open StarCover

variable {X A : Type} [TopologicalSpace X] [Nonempty X] {u : X → Ultrafilter A}

omit [Nonempty X] in
/-- A convergent family cannot eventually avoid the stars of all
members of a dense subfamily of a cover. -/
theorem hit_star {U : Set (Set X)} (ho : ∀ V ∈ U, IsOpen V) (hc : ⋃₀ U = Set.univ)
    {V : t.Stage → Set X} (hv : ∀ W ∈ U, W.Nonempty → ∃ i, (W ∩ V i).Nonempty)
    {p : Ultrafilter t.Stage} {H : t.Stage → Finset t.Stage} (hh : ∀ i, {j | i ∈ H j} ∈ p)
    {q : t.Stage → X} {x : X} (ht : Tendsto q (p : Filter t.Stage) (𝓝 x)) :
    ∃ j, q j ∈ star (⋃₀ (V '' (H j : Set t.Stage))) U := by
  obtain ⟨W, hw, hx⟩ := covered hc x
  obtain ⟨i, hi⟩ := hv W hw ⟨x, hx⟩
  obtain ⟨j, hj, hj'⟩ := Filter.nonempty_of_mem (inter_mem (f := (p : Filter t.Stage))
    (hh i) (ht ((ho _ hw).mem_nhds hx)))
  exact ⟨j, mem_family_star.mpr ⟨W, hw, hj', V i, ⟨i, hj, rfl⟩, hi⟩⟩

/-- It suffices to find finite stars on points carried by any one
small set of atoms, provided disjointly supported families admit the
prescribed ultrafilter limits. -/
theorem criterion (t : Scale) (small : ∀ x, ∃ S : Set A, #S ≤ t.κ ∧ S ∈ u x)
    (cell : ∀ D : Set (Set X), (∀ V ∈ D, IsOpen V ∧ V.Nonempty) →
      D.PairwiseDisjoint id → #D ≤ t.κ)
    (localStar : ∀ U : Set (Set X), (∀ V ∈ U, IsOpen V) → ⋃₀ U = Set.univ →
      ∀ S : Set A, #S ≤ t.κ → ∃ W ⊆ U, W.Finite ∧ {x | S ∈ u x} ⊆ star (⋃₀ W) U)
    (limits : ∀ p : Ultrafilter t.Stage, Good p t.Stage → ∀ (q : t.Stage → X) (S : t.Stage → Set A),
      (∀ i, S i ∈ u (q i)) → (∀ i, #(S i) ≤ t.κ) → Pairwise (Function.onFun Disjoint S) →
      ∃ x, Tendsto q (p : Filter t.Stage) (𝓝 x)) : StarCompact X := by
  intro U ho hc
  obtain ⟨p, hp, H, hh⟩ := regular_good t.Stage
  obtain ⟨V, hv, hit⟩ := dense_list (I := t.Stage)
    (fun D hd he ↦ (cell D hd he).trans_eq t.mk_stage.symm) ho hc
  let W (i : t.Stage) := V '' (H i : Set t.Stage)
  by_contra hn
  have ex (i : t.Stage) (S : Set A) (hs : #S ≤ t.κ) :
      ∃ x, x ∉ star (⋃₀ W i) U ∧ S ∉ u x := by
    obtain ⟨R, hr, hf, hy⟩ := localStar U ho hc S hs
    by_contra! h
    have hw : W i ⊆ U := image_subset_iff.mpr fun j _ ↦ hv j
    apply hn
    refine ⟨R ∪ W i, union_subset hr hw, hf.union ((H i).finite_toSet.image V),
      eq_univ_of_forall fun x ↦ ?_⟩
    by_cases hx : x ∈ star (⋃₀ W i) U
    · exact star_mono (sUnion_mono subset_union_right) hx
    exact star_mono (sUnion_mono subset_union_left) (hy (h x hx))
  obtain ⟨q, S, hq, hs, hsize, hd⟩ := disjoint_choices small ex
  obtain ⟨x, ht⟩ := limits p hp q S hs hsize hd
  obtain ⟨j, hj⟩ := hit_star ho hc hit hh ht
  exact hq j hj

end

end TopologyByExample.StarUltrafilters
