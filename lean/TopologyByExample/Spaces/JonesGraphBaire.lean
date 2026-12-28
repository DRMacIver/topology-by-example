/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.JonesGraphAnalytic
public import Mathlib.Topology.DenseEmbedding

/-!
# Small projections of the remainder and hereditary Baireness

In a Polish completion the missing points can form large vertical
fibres. Their boundaries are nowhere dense, and no interior point of
a fibre can be missing when the projection separates the dense set.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.JonesGraph

open MeasureTheory

variable {Y Z : Type} [TopologicalSpace Z] [T1Space Z]

/-- An open set of constancy of a projection separating a dense set
is contained in that dense set. -/
theorem constant_fiber {f : Y → Z} (hf : DenseRange f) {g : Z → ℝ}
    (hi : Injective (g ∘ f)) {t : ℝ} :
    interior (g ⁻¹' {t}) ⊆ range f := by
  intro x hx
  have hd : Dense (range f) := hf
  obtain ⟨_, ⟨y, rfl⟩, hy⟩ := hd.inter_nhds_nonempty (isOpen_interior.mem_nhds hx)
  by_contra hn
  have hne : x ≠ f y := fun he ↦ hn ⟨y, he.symm⟩
  have hu := inter_mem (isOpen_interior.mem_nhds hx) (isOpen_compl_singleton.mem_nhds hne)
  obtain ⟨_, ⟨z, rfl⟩, hz, ht⟩ := hd.inter_nhds_nonempty hu
  have he : z = y := hi (Eq.trans (show g (f z) = t from interior_subset hz)
    (Eq.symm (show g (f y) = t from interior_subset hy)))
  exact ht (congrArg f he)

/-- A dense subspace of a Baire space is Baire if all Gδ subsets of
the remainder project to countable sets under a continuous map
separating the dense subspace. -/
theorem baire_of_small_projection [TopologicalSpace Y] [BaireSpace Z]
    {f : Y → Z} (hf : IsDenseEmbedding f)
    {g : Z → ℝ} (hg : Continuous g) (hi : Injective (g ∘ f))
    (hs : ∀ S : Set Z, IsGδ S → S ⊆ (range f)ᶜ → (g '' S).Countable) : BaireSpace Y := by
  constructor
  intro U ho hd
  choose W hw he using fun n ↦ hf.isEmbedding.isInducing.isOpen_iff.mp (ho n)
  have hwd (n : ℕ) : Dense (W n) :=
    (hf.dense_image.mpr (hd n)).mono (image_subset_iff.mpr (he n).ge)
  let G := ⋂ n, W n
  have hg' : Dense G := dense_iInter_of_isOpen hw hwd
  have hgd : IsGδ G := IsGδ.iInter_of_isOpen hw
  refine dense_iff_inter_open.mpr fun O hO hn ↦ ?_
  obtain ⟨B, hb, rfl⟩ := hf.isEmbedding.isInducing.isOpen_iff.mp hO
  obtain ⟨x, hx⟩ := hn
  by_contra he'
  have hsub : B ∩ G ⊆ (range f)ᶜ := by
    rintro _ ⟨hy, hy'⟩ ⟨y, rfl⟩
    exact he' ⟨y, hy, mem_iInter.mpr fun n ↦ (he n).symm ▸ mem_iInter.mp hy' n⟩
  have hc := hs _ (hb.isGδ.inter hgd) hsub
  let T := g '' (B ∩ G)
  have : Countable T := hc.to_subtype
  let V (t : T) := (frontier (g ⁻¹' {t.val}))ᶜ
  have hv (t : T) : IsOpen (V t) := isClosed_frontier.isOpen_compl
  have hvd (t : T) : Dense (V t) := by
    dsimp only [V]
    rw [dense_iff_closure_eq, closure_compl,
      interior_frontier (isClosed_singleton.preimage hg), compl_empty]
  have ht := Dense.inter_of_Gδ hgd (IsGδ.iInter_of_isOpen hv) hg' (dense_iInter_of_isOpen hv hvd)
  obtain ⟨z, hz, hzg, hzv⟩ := ht.inter_open_nonempty _ hb ⟨f x, hx⟩
  let t : T := ⟨g z, mem_image_of_mem _ (show z ∈ B ∩ G from ⟨hz, hzg⟩)⟩
  apply hsub ⟨hz, hzg⟩
  apply constant_fiber hf.dense hi (t := t.val)
  exact (self_sdiff_frontier _).subset ⟨rfl, mem_iInter.mp hzv t⟩

end TopologyByExample.JonesGraph
