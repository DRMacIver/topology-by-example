/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.DerivedSet
public import Mathlib.Topology.UnitInterval
import TopologyByExample.Theorems.BernsteinGraph

/-!
# Leaves and markers over a Bernstein partition

Assign tags to points of the interval so that each tag occurs infinitely often in
the derived set of every uncountable set. A marker at a point sees the nearby leaves,
each leaf sees the markers carrying its tag, and a further point sees all markers
with finitely many tags excepted. Every nonempty open set then misses at most
countably many leaves.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample.BernsteinCell

/-- The label and tag set, with its usual topology. -/
abbrev D : Type := ↥unitInterval

private theorem uncountable_derived {E : Set D} (he : ¬ E.Countable) :
    ¬ (derivedSet E).Countable := by
  obtain ⟨V, P, hv, hp, h⟩ := exists_countable_union_perfect_of_isClosed
    (isClosed_closure : IsClosed (closure E))
  have hsub : P ⊆ derivedSet E := by
    rw [← derivedSet_closure]
    exact (preperfect_iff_subset_derivedSet.mp hp.preperfect).trans
      (derivedSet_mono P (closure E) (h.symm ▸ subset_union_right))
  intro hc
  apply he
  exact (hv.union (hc.mono hsub)).mono (h ▸ subset_closure)

/-- Every tag can be made to occur infinitely often among the accumulation points of
each uncountable label set. Use the extra natural number in the Bernstein graph to
distinguish the occurrences. -/
theorem exists_tags : ∃ t : D → D, ∀ E : Set D, ¬ E.Countable →
    ∀ d, {y ∈ derivedSet E | t y = d}.Infinite := by
  classical
  let G := BernsteinGraph.graph (D × ℕ)
  let p (x : D) := if h : ∃ z, (x.val, z) ∈ G then h.choose else (0, 0)
  have hp (x : D) (z) (hz : (x.val, z) ∈ G) : p x = z := by
    have hx : ∃ w, (x.val, w) ∈ G := ⟨z, hz⟩
    unfold p
    rw [dite_eq_left hx]
    exact congrArg Prod.snd (BernsteinGraph.graph_injOn hx.choose_spec hz rfl)
  refine ⟨fun x ↦ (p x).1, fun E he d ↦ ?_⟩
  have hc := ((isClosed_derivedSet E).isCompact.image continuous_subtypeVal).isClosed
  have hu : ¬ (Subtype.val '' derivedSet E).Countable :=
    fun h ↦ uncountable_derived he ((mapsTo_image Subtype.val _).countable_of_injOn
      Subtype.val_injective.injOn h)
  have hm (n : ℕ) : ∃ y ∈ derivedSet E, p y = (d, n) := by
    obtain ⟨_, ⟨y, hy, rfl⟩, h⟩ := BernsteinGraph.meets (d, n) _ hc hu
    exact ⟨y, hy, hp _ _ h⟩
  choose f hf hfp using hm
  have hi : Function.Injective f := fun i j hij ↦
    congrArg Prod.snd ((hfp i).symm.trans ((congrArg p hij).trans (hfp j)))
  refine (infinite_range_of_injective hi).mono ?_
  rintro _ ⟨n, rfl⟩
  exact ⟨hf n, congrArg Prod.fst (hfp n)⟩

/-- A fixed assignment of tags given by the Bernstein graph. -/
def tag : D → D := exists_tags.choose

/-- The compact cell over the interval. -/
inductive Space where
  /-- The point whose neighbourhoods can miss only finitely many tags. -/
  | top
  /-- A labelled leaf. -/
  | leaf (d : D)
  /-- A marker with label `y` and tag `tag y`. -/
  | mark (y : D)

export Space (top leaf mark)

/-- The leaves have distinct labels. -/
theorem leaf_injective : Function.Injective leaf := fun _ _ h ↦ Space.leaf.inj h

/-- The markers have distinct labels. -/
theorem mark_injective : Function.Injective mark := fun _ _ h ↦ Space.mark.inj h

/-- The tags of the markers in a set. -/
def tags (S : Set Space) : Set D := tag '' (mark ⁻¹' S)

private theorem tags_mono {S T : Set Space} (h : S ⊆ T) : tags S ⊆ tags T :=
  image_mono (preimage_mono h)

instance : TopologicalSpace Space where
  IsOpen U := (top ∈ U → (tags Uᶜ).Finite) ∧
    (∀ d, leaf d ∈ U → {y | tag y = d ∧ mark y ∉ U}.Finite) ∧
    (∀ y, mark y ∈ U → leaf ⁻¹' U ∈ 𝓝[≠] y)
  isOpen_univ := by
    refine ⟨fun _ ↦ ?_, fun d _ ↦ finite_empty.subset fun _ h ↦ (h.2 trivial).elim,
      fun _ _ ↦ univ_mem⟩
    exact finite_empty.subset fun _ ⟨_, h, _⟩ ↦ (h trivial).elim
  isOpen_inter U V hu hv := by
    refine ⟨fun hx ↦ ?_, fun d hx ↦ ?_, fun y hx ↦
      inter_mem (hu.2.2 y hx.1) (hv.2.2 y hx.2)⟩
    · rw [compl_inter, tags, preimage_union, image_union]
      exact (hu.1 hx.1).union (hv.1 hx.2)
    · refine ((hu.2.1 d hx.1).union (hv.2.1 d hx.2)).subset fun y hy ↦ ?_
      by_cases h : mark y ∈ U
      · exact Or.inr ⟨hy.1, fun h' ↦ hy.2 ⟨h, h'⟩⟩
      · exact Or.inl ⟨hy.1, h⟩
  isOpen_sUnion S hs := by
    refine ⟨fun ⟨U, hu, hx⟩ ↦ ?_, fun d ⟨U, hu, hx⟩ ↦ ?_, fun y ⟨U, hu, hx⟩ ↦ ?_⟩
    · exact ((hs U hu).1 hx).subset
        (tags_mono (compl_subset_compl.mpr (subset_sUnion_of_mem hu)))
    · exact ((hs U hu).2.1 d hx).subset fun _ h ↦
        ⟨h.1, fun h' ↦ h.2 (mem_sUnion_of_mem h' hu)⟩
    · exact mem_of_superset ((hs U hu).2.2 y hx) (preimage_mono (subset_sUnion_of_mem hu))

/-- The neighbourhood tests at the compactifying point, leaves and markers. -/
theorem isOpen_iff {U : Set Space} : IsOpen U ↔
    (top ∈ U → (tags Uᶜ).Finite) ∧
    (∀ d, leaf d ∈ U → {y | tag y = d ∧ mark y ∉ U}.Finite) ∧
    (∀ y, mark y ∈ U → leaf ⁻¹' U ∈ 𝓝[≠] y) := Iff.rfl

instance : T1Space Space where
  t1 x := by
    have hm : (mark ⁻¹' {x}).Finite := (finite_singleton x).preimage mark_injective.injOn
    have hl : (leaf ⁻¹' {x}).Finite := (finite_singleton x).preimage leaf_injective.injOn
    refine isOpen_compl_iff.mp ⟨fun _ ↦ ?_, fun _ _ ↦ hm.subset fun _ h ↦ not_not.mp h.2,
      fun y _ ↦ nhdsNE_le_cofinite y ?_⟩
    · rw [compl_compl]
      exact hm.image tag
    · rw [preimage_compl]
      exact hl.compl_mem_cofinite

/-- A nonempty open set misses at most countably many leaves. -/
theorem open_leaf {U : Set Space} (hu : IsOpen U) (hne : U.Nonempty) :
    (leaf ⁻¹' U)ᶜ.Countable := by
  by_contra he
  have hmiss (y) (hy : y ∈ derivedSet (leaf ⁻¹' U)ᶜ) : mark y ∉ U := fun h ↦
    (accPt_iff_frequently_nhdsNE.mp hy)
      (eventually_of_mem (hu.2.2 y h) fun _ hx hn ↦ hn hx)
  have hleaf (d) : leaf d ∉ U := fun h ↦ exists_tags.choose_spec _ he d
    ((hu.2.1 d h).subset fun y hy ↦ ⟨hy.2, hmiss y hy.1⟩)
  obtain ⟨x, hx⟩ := hne
  cases x with
  | top =>
    obtain ⟨d, hd⟩ := (hu.1 hx).exists_notMem
    obtain ⟨y, hy, htag⟩ := (exists_tags.choose_spec _ he d).nonempty
    exact hd ⟨y, hmiss y hy, htag⟩
  | leaf d => exact hleaf d hx
  | mark y =>
    obtain ⟨d, hd⟩ := Filter.nonempty_of_mem (hu.2.2 y hx)
    exact hleaf d hd

end TopologyByExample.BernsteinCell
