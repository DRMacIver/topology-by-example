/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LocalLindelofCovers
public import Mathlib.Topology.LocallyConstant.Basic
import all TopologyByExample.Theorems.StarCountableCovers
import Mathlib.Logic.Relation
import Mathlib.Tactic.TypeStar

/-!
# Clopen decompositions into Lindelöf spaces

Partition the space using the components of a star-countable cover.
The pieces are closed subsets of countable unions of Lindelöf sets.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace Relation

namespace TopologyByExample.LocallyLindelofSpace

open StarCountableCover

variable {X : Type*} [TopologicalSpace X]

/-- Partition the space into clopen Lindelöf sets. -/
theorem clopen_partition [LocallyLindelofSpace X] [ParaLindelofSpace X] :
    ∃ P : Set (Set X), ⋃₀ P = univ ∧ P.PairwiseDisjoint id ∧
      ∀ s ∈ P, IsClopen s ∧ IsLindelof s := by
  obtain ⟨V, hv, hb⟩ := exists_starCountable (X := X)
  choose S hs hL using hb
  let U := fun v : V ↦ v.val
  choose r hr using fun x : X ↦ mem_iUnion.mp (hv.cover.ge (mem_univ x))
  let f (x : X) := component U (r x)
  have hf : IsLocallyConstant f := by
    refine (IsLocallyConstant.iff_eventually_eq _).mpr fun x ↦ ?_
    filter_upwards [(hv.isOpen (r x)).mem_nhds (hr x)] with y hy
    exact Subset.antisymm
      (fun _ h ↦ ReflTransGen.head ⟨y, hr y, hy⟩ h)
      (fun _ h ↦ ReflTransGen.head ⟨y, hy, hr y⟩ h)
  let C (x : X) := {y | f y = f x}
  refine ⟨range C, eq_univ_of_forall fun x ↦ mem_sUnion.mpr ⟨C x, mem_range_self _, rfl⟩,
    ?_, ?_⟩
  · rintro _ ⟨x, rfl⟩ _ ⟨y, rfl⟩ h
    refine disjoint_left.mpr fun z hz hz' ↦ h ?_
    exact congrArg (fun b ↦ {a | f a = b}) ((show f z = f x from hz).symm.trans hz')
  rintro _ ⟨x, rfl⟩
  have hc : IsClopen (C x) := hf.isClopen_fiber _
  have hm : (f x).Countable := hv.component_countable (r x)
  have hl : IsLindelof (⋃ v ∈ f x, S v) := hm.isLindelof_biUnion fun v _ ↦ hL v
  refine ⟨hc, hl.of_isClosed_subset hc.isClosed fun y hy ↦ ?_⟩
  have he : f y = f x := hy
  exact mem_iUnion₂.mpr ⟨r y, he ▸ (show r y ∈ f y from ReflTransGen.refl), hs _ (hr y)⟩

/-- Clopen Lindelöf pieces give a locally countable open refinement. -/
theorem of_clopen_partition {P : Set (Set X)} (hp : ⋃₀ P = univ)
    (hd : P.PairwiseDisjoint id) (hc : ∀ s ∈ P, IsClopen s ∧ IsLindelof s) :
    LocallyLindelofSpace X ∧ ParaLindelofSpace X := by
  have piece (x : X) : ∃ s : P, x ∈ s.val := by
    obtain ⟨s, hs, hx⟩ := mem_sUnion.mp (hp.ge (mem_univ x))
    exact ⟨⟨s, hs⟩, hx⟩
  constructor
  · constructor
    intro x
    obtain ⟨s, hx⟩ := piece x
    exact ⟨s.val, (hc _ s.property).1.isOpen.mem_nhds hx, (hc _ s.property).2⟩
  constructor
  intro U ho hu
  choose I hi hm hI using fun s : P ↦ (hc _ s.property).2.elim_countable_subcover_image
    (c := id) ho (by simp only [id, ← sUnion_eq_biUnion, hu, subset_univ])
  let V (s : P) := (s.val ∩ ·) '' I s
  refine ⟨fun _ ↦ ⋃ s, V s, fun _ ↦ ⟨?_, ?_, ?_⟩, ?_⟩
  · intro t ht
    obtain ⟨s, u, hiu, rfl⟩ := mem_iUnion.mp ht
    exact (hc _ s.property).1.isOpen.inter (ho _ (hi s hiu))
  · refine eq_univ_of_forall fun x ↦ ?_
    obtain ⟨s, hx⟩ := piece x
    obtain ⟨u, hiu, hxu⟩ := mem_iUnion₂.mp (hI s hx)
    exact mem_sUnion.mpr ⟨_, mem_iUnion.mpr ⟨s, u, hiu, rfl⟩, hx, hxu⟩
  · intro t ht
    obtain ⟨s, u, hiu, rfl⟩ := mem_iUnion.mp ht
    exact ⟨u, hi s hiu, inter_subset_right⟩
  intro x
  obtain ⟨s, hx⟩ := piece x
  refine ⟨s.val, (hc _ s.property).1.isOpen.mem_nhds hx, ((hm s).image (s.val ∩ ·)).mono ?_⟩
  rintro t ⟨ht, y, hy, hys⟩
  obtain ⟨q, u, hiu, rfl⟩ := mem_iUnion.mp ht
  have heq : q = s := Subtype.ext (by
    by_contra hn
    exact disjoint_left.mp (hd q.property s.property hn) hy.1 hys)
  exact heq ▸ (show q.val ∩ u ∈ V q from ⟨u, hiu, rfl⟩)

end TopologyByExample.LocallyLindelofSpace
