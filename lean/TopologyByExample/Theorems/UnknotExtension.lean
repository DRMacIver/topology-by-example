/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.UnknotApproximation
public import TopologyByExample.Theorems.UnknotNeighborhood
public import TopologyByExample.Theorems.UnknotCoincidence
public import TopologyByExample.Theorems.UnknotGroup
import Mathlib.Tactic.Linarith

/-!
# Controlled Z-set unknotting in the Hilbert cube

For two sufficiently close Z-embeddings of a compact space into the Hilbert cube,
one ambient homeomorphism close to the identity carries the first embedding to
the second point by point. The closeness requirement is uniform in the two
embeddings. We first show that the images of small neighbourhoods in the
homeomorphism group are dense near the given embedding, then obtain exact
agreement by alternate approximations in a complete metric on the group.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology Filter TopologicalSpace Metric

namespace TopologyByExample.Unknot

/-- A closed embedding with Z-set image. -/
def IsZEmbedding {K : Type*} [TopologicalSpace K] (f : C(K, Cube)) : Prop :=
  IsClosedEmbedding f ∧ IsZSet (range f)

/-- The postcomposition action on a map to the cube. -/
def orbit {K : Type*} [TopologicalSpace K] (f : C(K, Cube)) (h : Cube ≃ₜ Cube) : C(K, Cube) :=
  h.toContinuousMap.comp f

variable {K : Type*} [TopologicalSpace K] {f : C(K, Cube)}

theorem IsZEmbedding.orbit (hf : IsZEmbedding f) (h : Cube ≃ₜ Cube) :
    IsZEmbedding (orbit f h) := by
  refine ⟨h.isClosedEmbedding.comp hf.1, ?_⟩
  change IsZSet (range (h ∘ f))
  rw [Set.range_comp]
  exact hf.2.image h

theorem continuous_orbit (f : C(K, Cube)) : Continuous (orbit f) :=
  (ContinuousMap.continuous_precomp f).comp continuous_forward

/-- Finite-coordinate control on the forward map suffices at the identity, since
the inverse has the same displacement bounds. -/
theorem control_identity {U : Set (Cube ≃ₜ Cube)} (hU : U ∈ 𝓝 (Homeomorph.refl Cube)) :
    ∃ D : Finset ℕ, ∃ δ : ℝ, 0 < δ ∧
      ∀ h : Cube ≃ₜ Cube, (∀ x, Close D δ (h x) x) → h ∈ U := by
  rw [inducing_directions.nhds_eq_comap, mem_comap] at hU
  obtain ⟨V, hV, hv⟩ := hU
  rw [nhds_prod_eq] at hV
  obtain ⟨S, hS, T, hT, h⟩ := mem_prod_iff.mp hV
  obtain ⟨D, δ, hδ, hs⟩ := exists_close_of_nhds hS
  obtain ⟨E, ε, hε, ht⟩ := exists_close_of_nhds hT
  refine ⟨D ∪ E, min δ ε, lt_min hδ hε, fun g hg ↦ hv (h ?_)⟩
  refine ⟨hs _ fun x ↦ (hg x).mono Finset.subset_union_left (min_le_left _ _),
    ht _ fun x ↦ ?_⟩
  have h' := ((hg (g.symm x)).mono Finset.subset_union_right (min_le_right _ _)).symm
  rw [Homeomorph.apply_symm_apply] at h'
  exact h'

variable [CompactSpace K]

private theorem orbit_closure (hf : IsZEmbedding f) {D : Finset ℕ} {δ : ℝ} (hδ : 0 < δ)
    {g : C(K, Cube)} (hm : ∀ x, Close D (δ / 4) (g x) (f x)) {U : Set (Cube ≃ₜ Cube)}
    (hU : ∀ h : Cube ≃ₜ Cube, (∀ x, Close D δ (h x) x) → h ∈ U) :
    g ∈ closure (orbit f '' U) := by
  rw [_root_.mem_closure_iff]
  intro V ho hg
  obtain ⟨E, ε, hε, hv⟩ := exists_close_of_nhds (ho.mem_nhds hg)
  obtain ⟨h, hh, hh'⟩ := approximate_extension hf.1 hf.2 g.continuous hδ hm E hε
  exact ⟨orbit f h, hv _ hh', h, hU h hh, rfl⟩

private theorem dense_orbit (hf : IsZEmbedding f) (a : Cube ≃ₜ Cube)
    {U : Set (Cube ≃ₜ Cube)} (hU : U ∈ 𝓝 a) :
    ∃ V : Set C(K, Cube), IsOpen V ∧ orbit f a ∈ V ∧ V ⊆ closure (orbit f '' U) := by
  have hc : Continuous (fun h : Cube ≃ₜ Cube ↦ a.trans h) :=
    continuous_trans.comp (continuous_const.prodMk continuous_id)
  have hu : (fun h ↦ a.trans h) ⁻¹' U ∈ 𝓝 (Homeomorph.refl Cube) :=
    hc.continuousAt.preimage_mem_nhds (by
      rw [show a.trans (Homeomorph.refl Cube) = a from Homeomorph.ext fun _ ↦ rfl]
      exact hU)
  obtain ⟨D, δ, hδ, ht⟩ := control_identity hu
  have hv := mem_nhds_close (f := orbit f a) (D := D) (show 0 < δ / 4 by positivity)
  obtain ⟨V, hV, ho, ha⟩ := mem_nhds_iff.mp hv
  refine ⟨V, ho, ha, fun g hg ↦ ?_⟩
  apply closure_mono _ (orbit_closure (hf.orbit a) hδ (hV hg) ht)
  rintro _ ⟨t, ht', rfl⟩
  exact ⟨a.trans t, ht', rfl⟩

/-- Controlled Z-set unknotting. Given any two-sided neighbourhood of the identity,
a uniform closeness condition on the embeddings suffices to realize their
correspondence by a homeomorphism in the prescribed neighbourhood. -/
theorem controlled_unknotting {U : Set (Cube ≃ₜ Cube)}
    (hU : U ∈ 𝓝 (Homeomorph.refl Cube)) :
    ∃ D : Finset ℕ, ∃ δ : ℝ, 0 < δ ∧
      ∀ f g : C(K, Cube), IsZEmbedding f → IsZEmbedding g →
        (∀ x, Close D δ (g x) (f x)) →
        ∃ h ∈ U, ∀ x, h (f x) = g x := by
  let := upgradeIsCompletelyMetrizable (Cube ≃ₜ Cube)
  let := metrizableSpaceMetric C(K, Cube)
  let e := Homeomorph.refl Cube
  let m := fun p : (Cube ≃ₜ Cube) × (Cube ≃ₜ Cube) ↦ p.1.trans p.2.symm
  have hc : Continuous m :=
    continuous_trans.comp (continuous_fst.prodMk (continuous_inverse.comp continuous_snd))
  have hm : m ⁻¹' U ∈ 𝓝 (e, e) := hc.continuousAt.preimage_mem_nhds (by simpa [m, e] using hU)
  obtain ⟨r, hr, hmr⟩ := Metric.mem_nhds_iff.mp hm
  have hr' : 0 < r / 2 := half_pos hr
  obtain ⟨D, δ, hδ, ht⟩ := control_identity (Metric.ball_mem_nhds e (half_pos hr'))
  refine ⟨D, δ / 4, by positivity, fun f g hf hg hfg ↦ ?_⟩
  have hap (f g : C(K, Cube)) (hf : IsZEmbedding f) : Approximates (orbit f) (orbit g) := by
    intro a s hs
    obtain ⟨V, ho, ha, hV⟩ := dense_orbit hf a (Metric.ball_mem_nhds a hs)
    exact ⟨V, ho, ha, fun _ hv ↦ hV hv⟩
  have he : orbit g e ∈ closure (orbit f '' ball e (r / 2 / 2)) :=
    orbit_closure hf hδ hfg ht
  obtain ⟨a, b, ha, hb, hab⟩ := exists_coincidence (continuous_orbit f) (continuous_orbit g)
    (hap f g hf) (hap g f hg) hr' he
  refine ⟨m (a, b), hmr ?_, fun x ↦ ?_⟩
  · rw [Metric.mem_ball, dist_comm, Prod.dist_eq, max_lt_iff]
    exact ⟨ha.trans_lt (half_lt_self hr), hb.trans_lt (half_lt_self hr)⟩
  · change b.symm (a (f x)) = g x
    rw [show a (f x) = b (g x) from DFunLike.congr_fun hab x, b.symm_apply_apply]

/-- Any two Z-embeddings of a compact space into the cube are carried to
one another by an ambient homeomorphism. -/
theorem unknotting {g : C(K, Cube)} (hf : IsZEmbedding f) (hg : IsZEmbedding g) :
    ∃ h : Cube ≃ₜ Cube, ∀ x, h (f x) = g x := by
  obtain ⟨D, δ, hδ, he⟩ := controlled_unknotting (K := K) univ_mem
  obtain ⟨a, -, ha⟩ := approximate_extension hf.1 hf.2 g.continuous zero_lt_one
    (D := ∅) (by simp [Close]) D hδ
  obtain ⟨b, -, hb⟩ := he _ _ (hf.orbit a) hg (fun x ↦ (ha x).symm)
  exact ⟨a.trans b, hb⟩

/-- The Z-set unknotting theorem for the Hilbert cube. Any homeomorphism of
two Z-sets extends to a homeomorphism of the whole cube. -/
theorem extend_homeomorph {A B : Set Cube} (hA : IsZSet A) (hB : IsZSet B) (e : A ≃ₜ B) :
    ∃ h : Cube ≃ₜ Cube, ∀ x : A, h x = e x := by
  have : CompactSpace A := isCompact_iff_compactSpace.mp hA.1.isCompact
  let f : C(A, Cube) := ⟨Subtype.val, continuous_subtypeVal⟩
  let g : C(A, Cube) := ⟨Subtype.val ∘ e, continuous_subtypeVal.comp e.continuous⟩
  have hf : IsZEmbedding f := ⟨hA.1.isClosedEmbedding_subtypeVal, by
    change IsZSet (range (Subtype.val : A → Cube))
    rwa [Subtype.range_coe]⟩
  have hg : IsZEmbedding g := ⟨hB.1.isClosedEmbedding_subtypeVal.comp e.isClosedEmbedding, by
    change IsZSet (range (Subtype.val ∘ e))
    rwa [Set.range_comp, e.surjective.range_eq, image_univ, Subtype.range_coe]⟩
  exact unknotting hf hg

private def fixSet (f : C(K, Cube)) (A : Set Cube) : C(K ⊕ A, Cube) :=
  ⟨Sum.elim f Subtype.val, continuous_sum_dom.mpr ⟨f.continuous, continuous_subtypeVal⟩⟩

private theorem embedding_fixSet (hf : IsZEmbedding f) {A : Set Cube}
    (hA : IsZSet A) (hd : Disjoint (range f) A) : IsZEmbedding (fixSet f A) := by
  have : CompactSpace A := isCompact_iff_compactSpace.mp hA.1.isCompact
  constructor
  · apply (fixSet f A).continuous.isClosedEmbedding
    rintro (x | x) (y | y) he
    · exact congrArg Sum.inl (hf.1.isEmbedding.injective he)
    · exact False.elim (Set.disjoint_left.mp hd (show (y : Cube) ∈ range f from ⟨x, he⟩) y.property)
    · exact False.elim (Set.disjoint_left.mp hd (show (x : Cube) ∈ range f from ⟨y, he.symm⟩)
        x.property)
    · exact congrArg Sum.inr (Subtype.ext he)
  · have he : range (fixSet f A) = range f ∪ A := by
      ext x
      constructor
      · rintro ⟨y | y, rfl⟩
        · exact Or.inl (mem_range_self y)
        · exact Or.inr y.property
      · rintro (⟨y, rfl⟩ | hx)
        · exact ⟨Sum.inl y, rfl⟩
        · exact ⟨Sum.inr ⟨x, hx⟩, rfl⟩
    rw [he]
    exact hf.2.union hA

/-- Relative controlled unknotting. A common disjoint Z-set may be fixed pointwise. -/
theorem relative_unknotting {A : Set Cube} (hA : IsZSet A) {U : Set (Cube ≃ₜ Cube)}
    (hU : U ∈ 𝓝 (Homeomorph.refl Cube)) :
    ∃ D : Finset ℕ, ∃ δ : ℝ, 0 < δ ∧
      ∀ f g : C(K, Cube), IsZEmbedding f → IsZEmbedding g →
        Disjoint (range f) A → Disjoint (range g) A →
        (∀ x, Close D δ (g x) (f x)) →
        ∃ h ∈ U, (∀ x, h (f x) = g x) ∧ ∀ x ∈ A, h x = x := by
  have : CompactSpace A := isCompact_iff_compactSpace.mp hA.1.isCompact
  obtain ⟨D, δ, hδ, he⟩ := controlled_unknotting (K := K ⊕ A) hU
  refine ⟨D, δ, hδ, fun f g hf hg hfA hgA hm ↦ ?_⟩
  obtain ⟨h, hu, hh⟩ := he _ _ (embedding_fixSet hf hA hfA) (embedding_fixSet hg hA hgA)
    (fun x ↦ by cases x with
      | inl y => exact hm y
      | inr y => exact Close.refl D hδ y)
  exact ⟨h, hu, fun x ↦ hh (Sum.inl x), fun x hx ↦ hh (Sum.inr ⟨x, hx⟩)⟩

end TopologyByExample.Unknot
