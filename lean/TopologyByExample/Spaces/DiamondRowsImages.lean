/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.DiamondRowsClosures
public import TopologyByExample.Spaces.DiamondRowsPowers

/-!
# Images of first countable Lindelöf spaces in the row space

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.DiamondRows

open Tsaban

namespace Construction

variable (C : Construction) {X : Type} [TopologicalSpace X]

/-- A point with a countable local base has a neighbourhood taking only
countably many values under any continuous map to the row space. -/
theorem small_neighbourhood {f : X → C.Space} (hf : Continuous f) (x : X)
    [(𝓝 x).IsCountablyGenerated] : ∃ U ∈ 𝓝 x, (f '' U).Countable := by
  by_contra! h
  obtain ⟨U, hu⟩ := (𝓝 x).exists_antitone_basis
  have hm := countable_iUnion fun n ↦
    (C.missing (h _ (hu.mem n)) false).union (C.missing (h _ (hu.mem n)) true)
  obtain ⟨i, -, hi⟩ := not_subset.mp (fun hh ↦ not_countable_univ (hm.mono hh))
  have hc : Continuous fun y ↦ (f y).val i :=
    (continuous_apply i).comp (continuous_subtypeVal.comp hf)
  have ho : IsOpen {y | (f y).val i = (f x).val i} :=
    (isOpen_discrete {(f x).val i}).preimage hc
  obtain ⟨n, hn⟩ := hu.mem_iff.mp (ho.mem_nhds (show x ∈ _ from rfl))
  apply hi
  refine mem_iUnion.mpr ⟨n, ?_⟩
  cases e : (f x).val i
  · right
    rintro _ ⟨y, hy, rfl⟩
    exact Bool.false_ne_true ∘ ((show (f y).val i = _ from hn hy).trans e).symm.trans
  · left
    rintro _ ⟨y, hy, rfl⟩
    exact Ne.symm Bool.false_ne_true ∘ ((show (f y).val i = _ from hn hy).trans e).symm.trans

/-- Every continuous map from a first countable Lindelöf space into the
row space has countable image. -/
theorem small_range [LindelofSpace X] [FirstCountableTopology X] {f : X → C.Space}
    (hf : Continuous f) : (range f).Countable := by
  choose U hu hc using fun x : X ↦ C.small_neighbourhood hf x
  have hl : IsLindelof (univ : Set X) := isLindelof_univ
  obtain ⟨D, hd, -, hs⟩ := hl.elim_nhds_subcover U (fun x _ ↦ hu x)
  refine (hd.biUnion fun x _ ↦ hc x).mono ?_
  rintro _ ⟨x, rfl⟩
  obtain ⟨y, hy, hx⟩ := mem_iUnion₂.mp (hs (mem_univ x))
  exact mem_biUnion hy (mem_image_of_mem _ hx)

/-- First countable subspaces of finite powers are countable. -/
theorem finite_first {J : Type} [Finite J] (A : Set (J → C.Space))
    [FirstCountableTopology A] : A.Countable := by
  have := C.power J
  let p (j : J) := fun a : A ↦ a.val j
  have (j : J) : Countable (range (p j)) :=
    (C.small_range (f := p j) ((continuous_apply j).comp continuous_subtypeVal)).to_subtype
  refine (countable_range (fun u : ∀ j, range (p j) ↦ fun j ↦ (u j).val)).mono ?_
  exact fun x hx ↦ ⟨fun j ↦ ⟨x j, ⟨⟨x, hx⟩, rfl⟩⟩, rfl⟩

end Construction

end TopologyByExample.DiamondRows
