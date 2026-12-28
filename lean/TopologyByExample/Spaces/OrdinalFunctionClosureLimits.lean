/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OrdinalFunctionClosureFamily
public import TopologyByExample.Theorems.SparseTwin085

/-!
# Large closures obstruct realcompactness

Real functions are constant off a countable part of the family. The
tuple of constants then belongs to the closure of the image of every
cocountable subfamily under a map into a real power.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OrdinalFunction

namespace ClosureFamily

variable {A X : Type} [TopologicalSpace X] [Uncountable A] (F : ClosureFamily A X)

theorem outside {E : Set A} (he : E.Countable) : ∃ i, i ∉ E := by
  apply (ne_univ_iff_exists_notMem E).mp
  intro h
  exact not_countable (α := A) (countable_univ_iff.mp (h ▸ he))

/-- A continuous map to a second countable Hausdorff space has a single
value on all but countably many members of the family. -/
theorem constant {Y : Type*} [TopologicalSpace Y] [SecondCountableTopology Y] [T2Space Y]
    (f : X → Y) (hf : Continuous f) : ∃ y, {i | f (F.p i) ≠ y}.Countable := by
  obtain ⟨B, hc, -, hb⟩ := exists_countable_basis Y
  let D := {U ∈ B | (F.p ⁻¹' (f ⁻¹' U)).Countable}
  let E := ⋃ U ∈ D, F.p ⁻¹' (f ⁻¹' U)
  have he : E.Countable := (hc.mono (sep_subset _ _)).biUnion fun _ h ↦ h.2
  obtain ⟨i, hi⟩ := outside he
  refine ⟨f (F.p i), he.mono ?_⟩
  intro j hj
  obtain ⟨U, V, ho, hv, hu, hw, hd⟩ := t2_separation (show f (F.p j) ≠ f (F.p i) from hj)
  obtain ⟨W, hW, hWj, hWU⟩ := hb.exists_subset_of_mem_open hu ho
  obtain ⟨Z, hZ, hZi, hZV⟩ := hb.exists_subset_of_mem_open hw hv
  have hne : ¬ (F.p ⁻¹' (f ⁻¹' Z)).Countable := fun h ↦
    hi (mem_biUnion (show Z ∈ D from ⟨hZ, h⟩) hZi)
  have ht := F.disjoint ((hb.isOpen hZ).preimage hf) ((hb.isOpen hW).preimage hf)
    (Disjoint.preimage f (hd.mono hWU hZV).symm) hne
  exact mem_biUnion (show W ∈ D from ⟨hW, ht⟩) hWj

include F in
theorem not_realcompact : ¬ RealcompactSpace X := by
  intro h
  obtain ⟨J, f, hf⟩ := realcompactSpace_iff_exists_closedEmbedding.mp h
  choose r hr using fun j : J ↦
    F.constant (fun x ↦ f x j) ((continuous_apply j).comp hf.continuous)
  have hit (E : Set A) (he : E.Countable) : r ∈ f '' (F.p '' Eᶜ) := by
    by_contra hm
    have ho := (hf.isClosedMap _ (F.closed Eᶜ)).isOpen_compl
    obtain ⟨D, hd, hs⟩ := finite_agreement IsInducing.id (ho.mem_nhds hm)
    obtain ⟨i, hi⟩ := outside (he.union (hd.countable.biUnion fun j _ ↦ hr j))
    obtain ⟨hi', hn⟩ := not_or.mp hi
    have heq : EqOn (f (F.p i)) r D := fun j hj ↦
      Classical.byContradiction fun he ↦ hn (mem_biUnion hj he)
    exact hs _ heq (mem_image_of_mem _ (mem_image_of_mem _ hi'))
  obtain ⟨_, ⟨i, -, rfl⟩, hi⟩ := hit ∅ countable_empty
  obtain ⟨_, ⟨j, hj, rfl⟩, he⟩ := hit {i} (countable_singleton _)
  exact hj (F.inj (hf.injective (he.trans hi.symm)))

end ClosureFamily

end TopologyByExample.OrdinalFunction
