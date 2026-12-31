/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.OrdinalCopies.Limits

/-!
# Selection along the first uncountable ordinal

The marked points of a generic chain form a right-separated family.
Its images under a suitable map are continuous from below in the
order of the chain. In particular the images of all bounded closed
initial segments are compact.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Order

namespace TopologyByExample.OrdinalCopies

open SetTheory

universe u v

variable {X : Type u} [TopologicalSpace X]

/-- Continuity from below on a well-ordered index set. At each index
the images of all sufficiently late predecessors are in the given
neighbourhood. At a successor index this imposes no condition. -/
def FromBelow {I : Type*} [LinearOrder I] (u : I → X) : Prop :=
  ∀ i, ∀ V : Set X, IsOpen V → u i ∈ V →
    ∃ B ⊆ Iio i, B.Finite ∧ ∀ j < i, (∀ k ∈ B, k < j) → u j ∈ V

theorem FromBelow.isCompact_image {I : Type*} [LinearOrder I] [WellFoundedLT I]
    {u : I → X} (h : FromBelow u) (i : I) : IsCompact (u '' Iic i) := by
  induction i using WellFoundedLT.induction with
  | ind i ih =>
    rw [isCompact_iff_finite_subcover]
    intro ι V hv hcov
    obtain ⟨a, ha⟩ := mem_iUnion.mp (hcov (mem_image_of_mem u self_mem_Iic))
    obtain ⟨B, hb, hf, hm⟩ := h i (V a) (hv a) ha
    have hk : IsCompact (⋃ j ∈ B, u '' Iic j) :=
      hf.isCompact_biUnion fun j hj ↦ ih j (hb hj)
    have hsub : (⋃ j ∈ B, u '' Iic j) ⊆ u '' Iic i :=
      iUnion₂_subset fun _ hj ↦ image_mono (Iic_subset_Iic.mpr (hb hj).le)
    obtain ⟨s, hs⟩ := hk.elim_finite_subcover V hv (hsub.trans hcov)
    classical
    refine ⟨insert a s, ?_⟩
    rintro _ ⟨j, hj, rfl⟩
    rcases (show j ≤ i from hj).eq_or_lt with rfl | hji
    · exact mem_iUnion₂.mpr ⟨a, Finset.mem_insert_self a _, ha⟩
    by_cases hh : ∀ k ∈ B, k < j
    · exact mem_iUnion₂.mpr ⟨a, Finset.mem_insert_self a _, hm j hji hh⟩
    push Not at hh
    obtain ⟨k, hk, hjk⟩ := hh
    obtain ⟨b, hb, hbj⟩ := mem_iUnion₂.mp (hs
      (mem_iUnion₂.mpr ⟨k, hk, mem_image_of_mem u hjk⟩))
    exact mem_iUnion₂.mpr ⟨b, Finset.mem_insert_of_mem hb, hbj⟩

namespace Guide

variable {Y : Type} [TopologicalSpace Y] [CountablyCompactSpace Y]

/-- The generic chain meets every prescribed large test eventually.
Its points are separated from their respective tails, and the images
under `g` are continuous from below. -/
theorem selection (hp : PFA) (D : Guide Y) {F : OmegaOne → Set Y}
    (hF : ∀ i, F i ∈ D.large) {g : Y → X} (h : Continuous g)
    (hr : ∀ x y, D.rel x y → Inseparable (g x) (g y)) :
    ∃ E : Set OmegaOne, IsCofinal E ∧ ∃ u : E → Y, FromBelow (g ∘ u) ∧
      (∀ i, ∀ j > i, u j ∈ closure (D.away (u i))) ∧
      ∀ δ, ∃ i, ∀ j > i, u j ∈ closure (F δ) := by
  obtain ⟨G, hg⟩ := Chain.exists_generic hp D F
  have hg' : Generic D F G := hg
  let E := Label.ht '' labels G
  choose f hf he using fun i : E ↦ i.property
  have hfe {a : D.Label} (ha : a ∈ labels G) : f ⟨a.ht, mem_image_of_mem _ ha⟩ = a :=
    hg'.uniq (hf _) ha (he _)
  have hlt {i j : E} : (f i).ht < (f j).ht ↔ i < j := by
    rw [he, he]
    rfl
  refine ⟨E, ?_, fun i ↦ (f i).x, ?_, ?_, ?_⟩
  · intro δ
    obtain ⟨b, hb, hl, _⟩ := hg'.high δ
    exact ⟨b.ht, mem_image_of_mem _ hb, hl.le⟩
  · intro i V hv hm
    obtain ⟨B, hb, hfin, hnear⟩ := hg'.neighborhood (hf i) h hr hv hm
    let A := f ⁻¹' B
    have hi : Function.Injective f := by
      intro i j hij
      exact Subtype.ext ((he i).symm.trans ((congrArg Label.ht hij).trans (he j)))
    refine ⟨A, fun j hj ↦ hlt.mp (hb hj).2, hfin.preimage hi.injOn, ?_⟩
    intro j hji hprev
    refine hnear _ (hf j) (hlt.mpr hji) ?_
    intro b hB
    have hbG := (hb hB).1
    have hh := hprev ⟨b.ht, mem_image_of_mem _ hbG⟩ (show f _ ∈ B from
      (hfe hbG).symm ▸ hB)
    exact (hfe hbG) ▸ hlt.mpr hh
  · intro i j hij
    exact Label.sep (hg'.nested (hf i) (hf j) (hlt.mpr hij))
  · intro δ
    obtain ⟨a, ha, _, ht⟩ := hg'.high δ
    let i : E := ⟨a.ht, mem_image_of_mem _ ha⟩
    refine ⟨i, ?_⟩
    intro j hj
    have hl : a.ht < (f j).ht := by rw [he]; exact hj
    have hm := hg'.nested ha (hf j) hl
    exact closure_mono inter_subset_left (mem_iInter₂.mp (f j).base.point_mem _
      ⟨hF δ, hm (mem_insert_of_mem _ (mem_insert_of_mem _ (mem_insert_of_mem _ ht)))⟩)

end Guide

end TopologyByExample.OrdinalCopies
