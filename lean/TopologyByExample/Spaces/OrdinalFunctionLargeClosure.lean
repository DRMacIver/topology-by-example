/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OrdinalFunctionClosureFamily
public import TopologyByExample.Spaces.OrdinalFunctionCuts

/-!
# Large closures from finite interpolation

A finite set of coordinates cannot meet uncountably many pairwise
disjoint petals. This gives the closure test for ordinal functions
whose values are constant outside countably many exceptional indices
at each point of the domain.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OrdinalFunction

open Cardinal

variable {α : Ordinal.{0}} {G A : Type} [TopologicalSpace G]

/-- The closure of an open set containing uncountably many functions
from such a family contains all but countably many of them. -/
theorem large_closure (p : A → Space α G) (v : Domain α → G)
    (hv : ∀ x, {i | (p i).toFun x ≠ v x}.Countable) (U : Set (Space α G)) (ho : IsOpen U)
    (hu : ¬ (p ⁻¹' U).Countable) : {i | p i ∉ closure U}.Countable := by
  classical
  have h (i : A) : ∃ F : Finset (Domain α), p i ∈ U →
      ∀ f : Space α G, EqOn f.toFun (p i).toFun (F : Set (Domain α)) → f ∈ U := by
    by_cases hi : p i ∈ U
    · obtain ⟨D, hd, hs⟩ := finite_agreement
        PointwiseFunctionSpace.isEmbedding_toFun.isInducing (ho.mem_nhds hi)
      exact ⟨hd.toFinset, fun _ ↦ by simpa using hs⟩
    exact ⟨∅, fun hm ↦ (hi hm).elim⟩
  choose F hF using h
  obtain ⟨T, ht, hc, R, -, hd⟩ := Morita.exists_deltaSystem isRegular_aleph_one
    aleph0_lt_aleph_one (S := p ⁻¹' U)
    (aleph_one_le_iff.mpr (lt_of_not_ge fun h ↦ hu (le_aleph0_iff_set_countable.mp h))) F
  let E := ⋃ x ∈ (R : Set (Domain α)), {i | (p i).toFun x ≠ v x}
  have he : E.Countable := R.countable_toSet.biUnion fun x _ ↦ hv x
  have agree (i : A) (hi : i ∉ E) (x : Domain α) (hx : x ∈ R) :
      (p i).toFun x = v x := Classical.byContradiction fun hn ↦ hi (mem_biUnion hx hn)
  refine he.mono ?_
  intro i hi
  by_contra hn
  apply hi
  refine mem_closure_iff.mpr fun W hw hwi ↦ ?_
  obtain ⟨D, hD, hW⟩ := finite_agreement PointwiseFunctionSpace.isEmbedding_toFun.isInducing
    (hw.mem_nhds hwi)
  have hbad := he.union (countable_hits _ hd hD.countable)
  obtain ⟨k, hk, hne⟩ := not_subset.mp fun h ↦
    aleph0_lt_aleph_one.not_ge (hc.trans (hbad.mono h).le_aleph0)
  obtain ⟨hke, hkm⟩ := not_or.mp hne
  let w (x : Domain α) := if x ∈ D then (p i).toFun x else (p k).toFun x
  obtain ⟨f, hf⟩ := interpolate (hD.union (F k).finite_toSet) w
  refine ⟨f, hW _ (fun _ hx ↦ (hf (Or.inl hx)).trans (ite_eq_left hx)), hF k (ht hk) f ?_⟩
  intro x hx
  refine (hf (Or.inr hx)).trans ?_
  by_cases hxD : x ∈ D
  · have hxr : x ∈ R := Classical.byContradiction fun hr ↦
      hkm ⟨hk, x, Finset.mem_sdiff.mpr ⟨hx, hr⟩, hxD⟩
    exact (ite_eq_left hxD).trans ((agree i hn _ hxr).trans (agree k hke _ hxr).symm)
  exact ite_eq_right hxD

end TopologyByExample.OrdinalFunction
