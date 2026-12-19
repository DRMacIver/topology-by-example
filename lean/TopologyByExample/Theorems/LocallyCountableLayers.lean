/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Refinements
import Mathlib.Data.Nat.Pairing

/-!
# Locally finite layers of closed sets

In a submetacompact space one can split each member of a locally countable
closed family into countably many closed pieces, locally finite at each
stage. For a para-Lindelöf space with open refinements subordinate by their
closures this gives a σ-locally finite closed refinement of every open cover.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.Burke

universe u

/-- Each open cover has a σ-locally finite closed refinement, with each layer
indexed by the original cover. -/
def ClosedLayers (X : Type u) [TopologicalSpace X] : Prop :=
  ∀ {ι : Type u} (U : ι → Set X), (∀ i, IsOpen (U i)) → (∀ x, ∃ i, x ∈ U i) →
    ∃ F : ℕ → ι → Set X, (∀ n i, IsClosed (F n i)) ∧ (∀ n i, F n i ⊆ U i) ∧
      (∀ n, LocallyFinite (F n)) ∧ ∀ x : X, ∃ n i, x ∈ F n i

variable {X : Type u} [TopologicalSpace X]

/-- Number the members meeting each refining open set. Keeping only the
first few numbers everywhere gives a locally finite family. At any point,
one cover has finite order, so some finite bound works for all its
members containing that point. -/
private theorem splitClosed [SubmetacompactSpace X] {ι : Type*} (K : ι → Set X)
    (hk : ∀ i, IsClosed (K i))
    (hl : ∀ x, ∃ t ∈ 𝓝 x, {i | (K i ∩ t).Nonempty}.Countable) :
    ∃ F : ℕ → ι → Set X, (∀ n i, IsClosed (F n i)) ∧ (∀ n i, F n i ⊆ K i) ∧
      (∀ n, LocallyFinite (F n)) ∧ ∀ i, ∀ x ∈ K i, ∃ n, x ∈ F n i := by
  classical
  let B := {g : Set X | IsOpen g ∧ {i | (K i ∩ g).Nonempty}.Countable}
  have hb : ⋃₀ B = univ := by
    refine eq_univ_of_forall fun x ↦ ?_
    obtain ⟨t, ht, hc⟩ := hl x
    refine mem_sUnion.mpr ⟨interior t, ⟨isOpen_interior, hc.mono ?_⟩,
      mem_interior_iff_mem_nhds.mpr ht⟩
    exact fun _ hi ↦ hi.mono (inter_subset_inter_right _ interior_subset)
  obtain ⟨V, hv, hfin⟩ := (‹SubmetacompactSpace X›).refineCover B (fun _ h ↦ h.1) hb
  have number (n : ℕ) (g : Set X) (hg : g ∈ V n) :
      ∃ r : ι → ℕ, InjOn r {i | (K i ∩ g).Nonempty} := by
    obtain ⟨t, ht, hgt⟩ := (hv n).refines g hg
    exact countable_iff_exists_injOn.mp
      (ht.2.mono fun _ hi ↦ hi.mono (inter_subset_inter_right _ hgt))
  choose! r hr using number
  let A (n m : ℕ) (i : ι) := K i \ ⋃₀ {g ∈ V n | m < r n g i}
  have hlf (n m : ℕ) : LocallyFinite (A n m) := by
    intro x
    obtain ⟨g, hg, hxg⟩ := Refinements.member (hv n).cover x
    refine ⟨g, ((hv n).isOpen g hg).mem_nhds hxg,
      (finite_le_nat m).of_injOn ?_ ((hr n g hg).mono ?_)⟩
    · rintro i ⟨y, hy, hyg⟩
      exact le_of_not_gt fun h ↦ hy.2 (mem_sUnion.mpr ⟨g, ⟨hg, h⟩, hyg⟩)
    · rintro i ⟨y, hy, hyg⟩
      exact ⟨y, hy.1, hyg⟩
  refine ⟨fun k ↦ A k.unpair.1 k.unpair.2, fun k i ↦ (hk i).sdiff ?_,
    fun _ _ ↦ sdiff_subset, fun _ ↦ hlf _ _, ?_⟩
  · exact isOpen_sUnion fun g hg ↦ (hv _).isOpen g hg.1
  intro i x hx
  obtain ⟨n, hn⟩ := hfin x
  obtain ⟨m, hm⟩ := (hn.image fun g ↦ r n g i).bddAbove
  refine ⟨n.pair m, ?_⟩
  simp only [Nat.unpair_pair]
  refine ⟨hx, fun h ↦ ?_⟩
  obtain ⟨g, ⟨hg, hgt⟩, hxg⟩ := mem_sUnion.mp h
  exact hgt.not_ge (hm (mem_image_of_mem _ ⟨hg, hxg⟩))

/-- Taking unions along the fibres of a labelling preserves local finiteness. -/
private theorem groupLocallyFinite {ι κ : Type*} {A : ι → Set X} (p : ι → κ)
    (h : LocallyFinite A) :
    LocallyFinite (fun j ↦ ⋃ i : {i // p i = j}, A i.val) := by
  intro x
  obtain ⟨t, ht, hf⟩ := h x
  refine ⟨t, ht, (hf.image p).subset ?_⟩
  rintro j ⟨y, hy, hyt⟩
  obtain ⟨i, hi⟩ := mem_iUnion.mp hy
  exact ⟨i.val, ⟨y, hi, hyt⟩, i.property⟩

/-- An open refinement subordinate by closures, followed by a locally countable
open refinement, gives a locally countable closed cover. Split this into
locally finite layers and group each layer by the original labels. -/
theorem closedLayers [ParaLindelofSpace X] [SubmetacompactSpace X]
    (h : ∀ U : Set (Set X), (∀ u ∈ U, IsOpen u) → ⋃₀ U = univ →
      ∃ W : Set (Set X), (∀ w ∈ W, IsOpen w) ∧ ⋃₀ W = univ ∧
        ∀ w ∈ W, ∃ u ∈ U, closure w ⊆ u) : ClosedLayers X := by
  intro ι U ho hc
  have hcov : ⋃₀ range U = univ := by
    rw [sUnion_range]
    exact eq_univ_of_forall fun x ↦ mem_iUnion.mpr (hc x)
  obtain ⟨W, hwo, hwc, hwr⟩ := h (range U) (forall_mem_range.mpr ho) hcov
  obtain ⟨D, hd, hl⟩ := (‹ParaLindelofSpace X›).refineCover W hwo hwc
  let K (i : D 0) := closure i.val
  have parent (i : D 0) : ∃ j, K i ⊆ U j := by
    obtain ⟨w, hw, hiw⟩ := (hd 0).refines _ i.property
    obtain ⟨_, ⟨j, rfl⟩, hj⟩ := hwr w hw
    exact ⟨j, (closure_mono hiw).trans hj⟩
  choose p hp using parent
  have hloc (x : X) : ∃ t ∈ 𝓝 x, {i | (K i ∩ t).Nonempty}.Countable := by
    obtain ⟨t, ht, hf⟩ := hl x
    refine ⟨interior t, interior_mem_nhds.mpr ht,
      (hf.preimage (f := ((↑) : D 0 → Set X)) Subtype.val_injective).mono ?_⟩
    intro i hi
    exact ⟨i.property, (hi.mono isOpen_interior.closure_inter).of_closure.mono
      (inter_subset_inter_right _ interior_subset)⟩
  obtain ⟨A, ha, hs, hlf, hcover⟩ := splitClosed K (fun _ ↦ isClosed_closure) hloc
  refine ⟨fun n j ↦ ⋃ i : {i // p i = j}, A n i.val, ?_, ?_,
    fun n ↦ groupLocallyFinite p (hlf n), ?_⟩
  · intro n j
    exact ((hlf n).comp_injective (g := fun i : {i // p i = j} ↦ i.val)
      Subtype.val_injective).isClosed_iUnion fun _ ↦ ha _ _
  · intro n j
    refine iUnion_subset fun i ↦ (hs n i.val).trans ?_
    exact (hp i.val).trans (subset_of_eq (congrArg U i.property))
  · intro x
    obtain ⟨d, hd', hxd⟩ := Refinements.member (hd 0).cover x
    let i : D 0 := ⟨d, hd'⟩
    obtain ⟨n, hn⟩ := hcover i x (subset_closure hxd)
    exact ⟨n, p i, mem_iUnion.mpr ⟨⟨i, rfl⟩, hn⟩⟩

end TopologyByExample.Burke
