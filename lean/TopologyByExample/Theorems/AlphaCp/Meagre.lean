/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaCp.Hulls
public import TopologyByExample.Theorems.PiBases
public import Mathlib.Topology.Perfect
public import Mathlib.Topology.Baire.Lemmas
import all TopologyByExample.Cardinals.Basic

/-!
# Meagreness in many subspaces at once

A continuous image of a wQN space in a second countable Tychonoff
space is countably perfectly meagre. More generally we can prescribe
a countable collection of continuous maps into the ambient space,
with domains of countable π-weight. An Fσ hull has meagre preimage
under all of them at once, provided the maps take infinitely many
values on every nonempty open set.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.SelectionPrinciples

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] [T2Space Y]
  [CompletelyRegularSpace Y] {f : X → Y}

/-- A simultaneous meagreness test in spaces of countable π-weight. -/
theorem wQN.meagre_preimages (h : wQN X) (hf : Continuous f)
    {ι : Type*} [Countable ι] {Z : ι → Type*}
    [∀ i, TopologicalSpace (Z i)] [∀ i, CountablePiWeight (Z i)]
    (e : ∀ i, Z i → Y) (he : ∀ i, Continuous (e i))
    (hi : ∀ i (U : Set (Z i)), IsOpen U → U.Nonempty → (e i '' U).Infinite) :
    ∃ K : ℕ → Set Y, (∀ j, IsClosed (K j)) ∧ Monotone K ∧ range f ⊆ ⋃ j, K j ∧
      ∀ i, IsMeagre (e i ⁻¹' ⋃ j, K j) := by
  choose B hb hc using fun i ↦ CountablePiWeight.out (X := Z i)
  let P := ⋃ i, (fun U ↦ e i '' U) '' B i
  have hpc : P.Countable := countable_iUnion fun i ↦ (hc i).image _
  have hpi : ∀ S ∈ P, S.Infinite := by
    intro S hs
    obtain ⟨i, U, hu, rfl⟩ := mem_iUnion.mp hs
    exact hi i U ((hb i).1 U hu).1 ((hb i).1 U hu).2
  obtain ⟨K, hk, hm, ha, hK⟩ := h.sparse_hull hf hpc hpi
  refine ⟨K, hk, hm, ha, fun i ↦ ?_⟩
  rw [preimage_iUnion]
  refine isMeagre_iUnion fun j ↦ IsNowhereDense.isMeagre
    (((hk j).preimage (he i)).isNowhereDense_iff.mpr ?_)
  apply eq_empty_of_forall_notMem
  intro x hx
  obtain ⟨U, hu, hs⟩ := (hb i).2 _ isOpen_interior ⟨x, hx⟩
  obtain ⟨_, ⟨y, hy, rfl⟩, hn⟩ :=
    (hK _ (mem_iUnion.mpr ⟨i, U, hu, rfl⟩) j).nonempty
  exact hn (interior_subset (s := e i ⁻¹' K j) (hs hy))

/-- A single Fσ hull works on any prescribed countable collection
of subspaces without isolated points, even if they are not closed. -/
theorem wQN.countably_perfectly_meagre [SecondCountableTopology Y]
    (h : wQN X) (hf : Continuous f) {ι : Type*} [Countable ι]
    (P : ι → Set Y) (hp : ∀ i, Preperfect (P i)) :
    ∃ K : ℕ → Set Y, (∀ j, IsClosed (K j)) ∧ Monotone K ∧ range f ⊆ ⋃ j, K j ∧
      ∀ i, IsMeagre ((Subtype.val : P i → Y) ⁻¹' ⋃ j, K j) := by
  have : ∀ i, CountablePiWeight (P i) := fun _ ↦ CountablePiWeight.of_second
  refine h.meagre_preimages hf (Z := fun i ↦ P i) (fun _ ↦ Subtype.val)
    (fun _ ↦ continuous_subtypeVal) ?_
  rintro i U hu ⟨x, hx⟩
  obtain ⟨V, hv, rfl⟩ := isOpen_induced_iff.mp hu
  have hinf : (V ∩ P i).Infinite :=
    Set.Infinite.of_accPt ((hp i _ x.property).nhds_inter (hv.mem_nhds hx))
  apply hinf.mono
  exact fun y hy ↦ ⟨⟨y, hy.2⟩, hy.1, rfl⟩

/-- In a crowded Tychonoff space of countable π-weight every
continuous wQN image is meagre. -/
theorem wQN.meagre_image [CountablePiWeight Y] [∀ y : Y, NeBot (𝓝[≠] y)]
    (h : wQN X) (hf : Continuous f) : IsMeagre (range f) := by
  obtain ⟨K, -, -, hs, hm⟩ := h.meagre_preimages hf (Z := fun _ : Unit ↦ Y)
    (fun _ ↦ id) (fun _ ↦ continuous_id) (by
      rintro _ U hu ⟨x, hx⟩
      rw [image_id]
      exact infinite_of_mem_nhds x (hu.mem_nhds hx))
  exact (hm ()).mono hs

end TopologyByExample.SelectionPrinciples
