/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.StarUltrafilters.Cylinders

/-!
# Small sets of coordinates determining disjointness from an open set

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.StarUltrafilters

noncomputable section

open Cardinal hiding univ
open Function WeakPPoints

variable {X Y K J : Type} [TopologicalSpace X] [TopologicalSpace Y]
    [TopologicalSpace K] {e : X → K × (J → Bool)} {κ θ : Cardinal.{0}}

/-- An open set is separated from every disjoint open set by
a single small collection of Boolean coordinates and the K coordinate. -/
theorem open_support (ht : ℵ₀ ≤ θ) (hc : #K ≤ θ) {U : Set (K × (J → Bool))}
    (hu : IsOpen U) :
    ∃ F : Set J, #F ≤ θ ∧ ∀ V, IsOpen V → Disjoint U V → Disjoint U (saturate F V) := by
  classical
  let G : Set (Set (K × (J → Bool))) := {V | IsOpen V ∧ V.Nonempty ∧ V ⊆ U ∧
    ∃ F : Set J, F.Finite ∧ saturate F V ⊆ V}
  obtain ⟨D, hd⟩ := zorn_subset {D : Set (Set (K × (J → Bool))) |
      D ⊆ G ∧ D.PairwiseDisjoint id}
    fun c h hchain ↦ ⟨⋃₀ c, ⟨sUnion_subset fun _ h' ↦ (h h').1,
      (pairwiseDisjoint_sUnion hchain.directedOn).mpr fun _ h' ↦ (h h').2⟩,
      fun _ h' ↦ subset_sUnion_of_mem h'⟩
  have hit (W) (hw : W ∈ G) : ∃ d ∈ D, (W ∩ d).Nonempty := by
    by_contra he
    have hdis (d) (hd : d ∈ D) : Disjoint W d :=
      disjoint_left.mpr fun x hx hy ↦ he ⟨d, hd, x, hx, hy⟩
    have ha : insert W D ⊆ G ∧ (insert W D).PairwiseDisjoint id :=
      ⟨insert_subset hw hd.prop.1, hd.prop.2.insert fun d h _ ↦ hdis _ h⟩
    have hm := hd.2 ha (subset_insert _ _) (mem_insert W D)
    exact hw.2.1.ne_empty (disjoint_self.mp (hdis W hm))
  have hD := ambient_bound ht hc D
    (fun _ h ↦ ⟨(hd.prop.1 h).1, (hd.prop.1 h).2.1⟩) hd.prop.2
  choose F hf hs using fun d : D ↦ (hd.prop.1 d.property).2.2.2
  refine ⟨⋃ d, F d, small_union ht hD fun d ↦
    (le_aleph0_iff_set_countable.mpr (hf d).countable).trans ht,
    fun V hv h ↦ disjoint_left.mpr fun x hx hx' ↦ ?_⟩
  obtain ⟨W, R, hw, hm, he, hr, hw'⟩ :=
    cylinder (hu.inter (open_saturate _ hv)) (show x ∈ U ∩ saturate (⋃ d, F d) V from ⟨hx, hx'⟩)
  obtain ⟨B, hb, z, hz, hz'⟩ := hit W ⟨hw, ⟨x, hm⟩, he.trans inter_subset_left, R, hr, hw'⟩
  obtain ⟨y, hy, hyz, hyf⟩ := (he hz).2
  have hy' : y ∈ B := hs ⟨B, hb⟩ ⟨z, hz', hyz.symm,
    fun j hj ↦ (hyf j (subset_iUnion F ⟨B, hb⟩ hj)).symm⟩
  exact disjoint_left.mp h ((hd.prop.1 hb).2.2.1 hy') hy

end

end TopologyByExample.StarUltrafilters
