/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.Subspaces
public import TopologyByExample.Spaces.NovakCofiniteExtension
import all TopologyByExample.Spaces.NovakCofiniteExtension
public import Mathlib.Topology.Maps.Proper.Basic
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Extent and the cofinite extension

The original space embeds as a closed subspace of its cofinite extension.
Conversely the extension is a continuous image of the product of the space
with a compact T₁ factor. This gives equality of extent, including for
corresponding powers.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Cardinal Topology

namespace TopologyByExample.Cardinals.Standard

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]

/-- One lift of each point of a closed discrete set is closed discrete in a T₁ domain. -/
theorem extent_le_of_surjective [T1Space X] {f : X → Y}
    (hf : Continuous f) (hs : Function.Surjective f) : extent Y ≤ extent X := by
  choose g hg using hs
  have hi : Function.Injective g := Function.RightInverse.injective hg
  rw [extent_le_iff (aleph0_le_extent X)]
  intro D hc hd
  have h (E : Set Y) (he : E ⊆ D) : IsClosed (g '' E) := by
    rw [← isOpen_compl_iff, isOpen_iff_forall_mem_open]
    intro x hx
    have hE := isClosed_of_subset_discrete_closed he hd hc
    by_cases hm : f x ∈ E
    · have hF := isClosed_of_subset_discrete_closed
        ((sdiff_subset (s := E) (t := {f x})).trans he) hd hc
      refine ⟨(f ⁻¹' (E \ {f x})ᶜ) ∩ {g (f x)}ᶜ, ?_,
        (hF.isOpen_compl.preimage hf).inter isClosed_singleton.isOpen_compl,
        fun h ↦ h.2 rfl, fun heq ↦ hx ⟨_, hm, heq.symm⟩⟩
      rintro _ ⟨hu, hn⟩ ⟨y, hy, rfl⟩
      have heq : y = f x := by_contra fun h ↦ hu (by
        rw [hg]
        exact ⟨hy, h⟩)
      exact hn (congrArg g heq)
    refine ⟨f ⁻¹' Eᶜ, ?_, hE.isOpen_compl.preimage hf, hm⟩
    rintro _ hu ⟨y, hy, rfl⟩
    exact hu (by rwa [hg])
  rw [← mk_image_eq (s := D) hi]
  refine mk_le_extent (h D (Subset.refl _)) (isDiscrete_iff_forall_mem_exists_isClosed.mpr ?_)
  intro E he
  have him := image_preimage_eq_of_subset (he.trans (image_subset_range g D))
  refine ⟨E, ?_, inter_eq_left.mpr he⟩
  rw [← him]
  apply h
  rintro y hy
  obtain ⟨z, hz, hz'⟩ := he hy
  exact hi hz' ▸ hz

/-- Projection of a closed discrete set along a compact factor is closed discrete
with finite fibres. -/
theorem extent_prod_compact_le [CompactSpace Y] : extent (X × Y) ≤ extent X := by
  rw [extent_le_iff (aleph0_le_extent X)]
  intro D hc hd
  let E := Prod.fst '' D
  have hE : IsClosed E := isClosedMap_fst_of_compactSpace _ hc
  have he : IsDiscrete E := by
    rw [isDiscrete_iff_forall_mem_exists_isClosed]
    intro A ha
    have hA : IsClosed A := by
      have eq : Prod.fst '' (D ∩ Prod.fst ⁻¹' A) = A := by
        rw [image_inter_preimage, inter_eq_right.mpr ha]
      rw [← eq]
      exact isClosedMap_fst_of_compactSpace _
        (isClosed_of_subset_discrete_closed inter_subset_left hd hc)
    exact ⟨A, hA, inter_eq_left.mpr ha⟩
  let F (e : E) := D ∩ Prod.fst ⁻¹' {e.val}
  have hF (e : E) : (F e).Finite := by
    have hk : IsCompact ((Prod.fst : X × Y → X) ⁻¹' {e.val}) := by
      rw [← prod_univ]
      exact isCompact_singleton.prod isCompact_univ
    exact (hk.inter_left hc).finite (hd.mono inter_subset_left)
  have hs : D ⊆ ⋃ e, F e :=
    fun z hz ↦ mem_iUnion.mpr ⟨⟨_, mem_image_of_mem _ hz⟩, hz, rfl⟩
  have hk := aleph0_le_extent X
  exact (mk_le_mk_of_subset hs).trans ((mk_iUnion_le F).trans
    ((mul_le_mul' (mk_le_extent hE he) (ciSup_le' fun e ↦
      (le_aleph0_iff_set_countable.mpr (hF e).countable).trans hk)).trans_eq (mul_eq_self hk)))

open Spaces.NovakCofiniteExtension

/-- The cofinite extension contains a closed copy of the base. -/
theorem cofiniteExtension_embedding : IsClosedEmbedding (base (X := X)) :=
  closedEmbedding_base

private abbrev K := A ⊕ Unit

private theorem t1K : T1Space K := by
  constructor
  rintro (a|u)
  · rw [← image_singleton]
    exact isClosedMap_inl _ isClosed_singleton
  · rw [← image_singleton]
    exact isClosedMap_inr _ isClosed_singleton

private def extend (z : X × K) : Extension X :=
  Sum.elim extra (fun _ ↦ base z.1) z.2

private theorem extend_continuous : Continuous (extend (X := X)) := by
  have hc := continuous_extra (X := X)
  have he : extend (X := X) = Sum.elim (fun y : X × A ↦ extra y.2)
      (fun y : X × Unit ↦ base y.1) ∘ Homeomorph.prodSumDistrib := by
    funext z
    rcases z with ⟨x, _|_⟩ <;> rfl
  rw [he]
  exact ((hc.comp continuous_snd).sumElim
    (cofiniteExtension_embedding.continuous.comp continuous_fst)).comp
      Homeomorph.prodSumDistrib.continuous

omit [TopologicalSpace X] in
private theorem extend_surjective [Nonempty X] : Function.Surjective (extend (X := X)) := by
  obtain ⟨x⟩ := ‹Nonempty X›
  rintro (y|a)
  · exact ⟨(y, .inr ()), rfl⟩
  · exact ⟨(x, .inl a), rfl⟩

theorem cofiniteExtension_extent_square [Nonempty X] [T1Space X] :
    extent (Extension X × Extension X) = extent (X × X) := by
  refine le_antisymm ?_ (extent_le_of_isClosedEmbedding
    (cofiniteExtension_embedding.prodMap cofiniteExtension_embedding))
  let f := fun z : (X × X) × (K × K) ↦ (extend (z.1.1, z.2.1), extend (z.1.2, z.2.2))
  have hc : Continuous f := (extend_continuous.comp
    (continuous_fst.fst.prodMk continuous_snd.fst)).prodMk
      (extend_continuous.comp (continuous_fst.snd.prodMk continuous_snd.snd))
  have := t1K
  refine (extent_le_of_surjective hc ?_).trans extent_prod_compact_le
  rintro ⟨x, y⟩
  obtain ⟨⟨a, b⟩, ha⟩ := extend_surjective x
  obtain ⟨⟨c, d⟩, hc⟩ := extend_surjective y
  exact ⟨((a, c), (b, d)), Prod.ext ha hc⟩

theorem cofiniteExtension_extent_power [Nonempty X] [T1Space X] (I : Type) :
    extent (I → Extension X) = extent (I → X) := by
  refine le_antisymm ?_ (extent_le_of_isClosedEmbedding
    (IsClosedEmbedding.piMap fun _ : I ↦ cofiniteExtension_embedding))
  let f := fun z : (I → X) × (I → K) ↦ fun i ↦ extend (z.1 i, z.2 i)
  have hc : Continuous f := continuous_pi fun i ↦ extend_continuous.comp
    (((continuous_apply i).comp continuous_fst).prodMk ((continuous_apply i).comp continuous_snd))
  have := t1K
  refine (extent_le_of_surjective hc ?_).trans extent_prod_compact_le
  intro x
  choose y hy using fun i ↦ extend_surjective (x i)
  exact ⟨(fun i ↦ (y i).1, fun i ↦ (y i).2), funext hy⟩

assert_standard_axioms cofiniteExtension_extent_power
assert_standard_axioms cofiniteExtension_extent_square

end TopologyByExample.Cardinals.Standard
