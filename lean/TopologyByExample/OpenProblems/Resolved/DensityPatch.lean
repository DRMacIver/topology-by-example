/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import Mathlib.Topology.Baire.LocallyCompactRegular
import Mathlib.Topology.ExtremallyDisconnected
import all TopologyByExample.Theorems.CompactHausdorffBatch9Exclusions

/-!
# Irreducible compact lifts of open parts of a continuous image

Suppose an open set U has closure covered by the image of a compact
piece. Take a minimal compact lift M of the closure. Each nonempty open
part V of M then contains all the lifts of a nonempty open subset of U.
The countable chain condition downstairs gives countably many tests
with dense union upstairs in V, and we can allow each test some room
to grow while keeping the lifts inside V.

The minimality argument uses Gleason, *Projective topological spaces*,
Lemma 2.4, via Mathlib's `exists_compact_surjective_zorn_subset`.

This file was written by Codex (OpenAI's GPT-6 model) working under the
direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Resolved.DensityReduction

variable {X M G : Type} [TopologicalSpace X] [TopologicalSpace M]

/-- A test is a nonempty open set. -/
def Valid (W : Set X) : Prop := IsOpen W ∧ W.Nonempty

/-- Every nonempty open subset of M contains all lifts of an open test in X. -/
def Fine (j : M → X) : Prop :=
  ∀ V : Set M, Valid V → ∃ W : Set X,
    Valid W ∧ W ⊆ range j ∧ j ⁻¹' W ⊆ V

theorem compact_lift [TopologicalSpace G] [T2Space G] [T2Space X]
    {f : G → X} (hf : Continuous f) {K : Set G} (hk : IsCompact K)
    {U : Set X} (hu : IsOpen U) (hsub : closure U ⊆ f '' K) :
    ∃ (M : Type) (_ : TopologicalSpace M) (_ : CompactSpace M) (_ : T2Space M)
      (m : M → G), Continuous m ∧ range (f ∘ m) = closure U ∧ Fine (f ∘ m) := by
  let D := K ∩ f ⁻¹' closure U
  have : CompactSpace D :=
    isCompact_iff_compactSpace.mp (hk.inter_right (isClosed_closure.preimage hf))
  let q : D → closure U := fun x => ⟨f x.val, x.property.2⟩
  have hq : Continuous q := (hf.comp continuous_subtypeVal).subtype_mk _
  have hs : Function.Surjective q := by
    rintro ⟨y, hy⟩
    obtain ⟨x, hx, rfl⟩ := hsub hy
    exact ⟨⟨x, hx, hy⟩, rfl⟩
  obtain ⟨E, hc, he, hmin⟩ := exists_compact_surjective_zorn_subset hq hs
  let m : E → G := fun x => x.val.val
  let j := f ∘ m
  have hm : Continuous m := continuous_subtypeVal.comp continuous_subtypeVal
  have hr : range j = closure U := by
    apply Subset.antisymm
    · rintro _ ⟨x, rfl⟩
      exact x.val.property.2
    intro y hy
    obtain ⟨x, hx, hx'⟩ := (show (⟨y, hy⟩ : closure U) ∈ q '' E by rw [he]; trivial)
    exact ⟨⟨x, hx⟩, congrArg Subtype.val hx'⟩
  refine ⟨E, inferInstance, hc, inferInstance, m, hm, hr, ?_⟩
  intro V hv
  have hne := hmin Vᶜ (compl_ne_univ.mpr hv.2) hv.1.isClosed_compl
  let B := j '' Vᶜ
  have hb : IsClosed B := (hv.1.isClosed_compl.isCompact.image (hf.comp hm)).isClosed
  have hn : ¬ closure U ⊆ B := by
    intro h
    apply hne
    apply eq_univ_of_forall
    intro y
    obtain ⟨x, hx, hxy⟩ := h y.property
    exact ⟨x, hx, Subtype.ext hxy⟩
  obtain ⟨y, hy, hy'⟩ := not_subset.mp hn
  obtain ⟨x, hx, hU⟩ := mem_closure_iff.mp hy _ hb.isOpen_compl hy'
  refine ⟨U ∩ Bᶜ, ⟨hu.inter hb.isOpen_compl, x, hU, hx⟩, ?_, ?_⟩
  · change U ∩ Bᶜ ⊆ range j
    rw [hr]
    exact inter_subset_left.trans subset_closure
  intro z hz
  by_contra hn
  exact hz.2 ⟨z, hn, rfl⟩

/-- A test in M can be monitored on a dense open subset by countably
many tests downstairs, with a margin in each for perturbing the point. -/
theorem Fine.countable [RegularSpace X] (j : M → X) (hj : Continuous j)
    (h : Fine j)
    (hc : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable)
    (V : Set M) :
    ∃ C : Set (Set X), C.Countable ∧
      (∀ B ∈ C, ∃ W : Set X, IsOpen W ∧ closure B ⊆ W ∧ j ⁻¹' W ⊆ V) ∧
      IsOpen (j ⁻¹' ⋃₀ C) ∧
      ∀ L : Set M, Valid L → L ⊆ V → (L ∩ j ⁻¹' ⋃₀ C).Nonempty := by
  let A := {B : Set X | IsOpen B ∧ ∃ W : Set X, IsOpen W ∧ closure B ⊆ W ∧ j ⁻¹' W ⊆ V}
  obtain ⟨C, hca, hC, hd⟩ := CompactHausdorff.ccc_exists_countable_dense_subfamily_b9 hc
    (show ∀ B ∈ A, IsOpen B from fun _ hb => hb.1)
  refine ⟨C, hC, fun _ hb => (hca hb).2,
    (isOpen_sUnion (fun _ hb => (hca hb).1)).preimage hj, ?_⟩
  intro L hL hs
  obtain ⟨W, hw, hm, hl⟩ := h L hL
  obtain ⟨x, hx⟩ := hw.2
  obtain ⟨F, hf, hcl, hfw⟩ := exists_mem_nhds_isClosed_subset (hw.1.mem_nhds hx)
  have hA : interior F ∈ A :=
    ⟨isOpen_interior, W, hw.1, (closure_minimal interior_subset hcl).trans hfw, hl.trans hs⟩
  have hx' := hd (mem_sUnion.mpr ⟨interior F, hA, mem_interior_iff_mem_nhds.mpr hf⟩)
  obtain ⟨y, hy, hC⟩ := mem_closure_iff.mp hx' _ hw.1 hx
  obtain ⟨z, rfl⟩ := hm hy
  exact ⟨z, hl hy, hC⟩

end TopologyByExample.OpenProblems.Resolved.DensityReduction

end
