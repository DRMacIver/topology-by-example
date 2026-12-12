/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ1
public import Mathlib.Topology.UrysohnsLemma

/-!
# Finite-coordinate maps on partitions

A finite family of continuous real functions on a compact Hausdorff space can
distinguish points up to any prescribed open cover. Restricting to a closed
partition and taking the image gives an ω-map onto a compact subspace of a
finite product of real lines. This works even when the cover depends on the
two massive sets to be separated.

Consequently a class containing all such compacta cannot have a nondegenerate
compact Hausdorff Alexandroff manifold in the sense of Todorov and Valov,
*Generalized Cantor manifolds and indecomposable continua*, Definition 1.1.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.OpenProblems.Solutions.AlexMap

open QagtPartQ1

variable {X : Type} [TopologicalSpace X]

/-- For closed partitions of compact spaces and Hausdorff targets, the fiber
condition gives the open cover of the target in the definition on p. 94 of
Todorov and Valov. Each fiber has a neighborhood whose entire inverse image
still lies in the chosen member of the original cover. -/
theorem target_cover [CompactSpace X] {Y : Type} [TopologicalSpace Y] [T2Space Y]
    {ω : Set (Set X)} (ho : ∀ U ∈ ω, IsOpen U) {P : Set X} (hp : IsClosed P)
    {g : P → Y} (hg : IsOmegaMap ω P g) :
    ∃ γ : Set (Set Y), (∀ V ∈ γ, IsOpen V) ∧ ⋃₀ γ = univ ∧
      ∀ V ∈ γ, ∃ U ∈ ω, Subtype.val '' (g ⁻¹' V) ⊆ U := by
  let : CompactSpace ↥P := isCompact_iff_compactSpace.mp hp.isCompact
  let V (U : Set X) := (g '' (Subtype.val ⁻¹' U)ᶜ)ᶜ
  refine ⟨V '' ω, ?_, eq_univ_of_forall fun y ↦ ?_, ?_⟩
  · rintro _ ⟨U, hu, rfl⟩
    have hc : IsClosed ((Subtype.val : P → X) ⁻¹' U)ᶜ :=
      ((ho U hu).preimage continuous_subtypeVal).isClosed_compl
    exact (hg.1.isClosedMap _ hc).isOpen_compl
  · obtain ⟨U, hu, hsub⟩ := hg.2.2 y
    refine mem_sUnion.mpr ⟨V U, mem_image_of_mem _ hu, ?_⟩
    rintro ⟨x, hx, rfl⟩
    exact hx (hsub ⟨x, rfl, rfl⟩)
  · rintro _ ⟨U, hu, rfl⟩
    refine ⟨U, hu, ?_⟩
    rintro _ ⟨x, hx, rfl⟩
    exact by_contra fun hn ↦ hx ⟨x, hn, rfl⟩

/-- For each point, choose a continuous coordinate vanishing outside some cover member.
Finitely many of the nonzero sets still cover the space. -/
theorem exists_omegaMap [CompactSpace X] [T2Space X] {ω : Set (Set X)}
    (ho : ∀ U ∈ ω, IsOpen U) (hc : ⋃₀ ω = univ) {P : Set X} (hp : IsClosed P) :
    ∃ (ι : Type) (_ : Fintype ι) (Y : Set (ι → ℝ)) (g : P → Y),
      CompactSpace ↥Y ∧ IsOmegaMap ω P g := by
  classical
  have sep (x : X) : ∃ (U : Set X) (f : C(X, ℝ)), U ∈ ω ∧ f x ≠ 0 ∧
      ∀ z, f z ≠ 0 → z ∈ U := by
    obtain ⟨U, hu, hx⟩ := mem_sUnion.mp (show x ∈ ⋃₀ ω by rw [hc]; exact mem_univ _)
    obtain ⟨f, hz, hone, _⟩ := exists_continuous_zero_one_of_isClosed
      (ho U hu).isClosed_compl isClosed_singleton
      (disjoint_singleton_right.mpr (not_not.mpr hx))
    have hfx : f x = 1 := hone (mem_singleton x)
    exact ⟨U, f, hu, hfx ▸ one_ne_zero, fun z h ↦ by_contra fun hz' ↦ h (hz hz')⟩
  choose U f hu hx hs using sep
  obtain ⟨s, hcov⟩ := isCompact_univ.elim_finite_subcover (fun x ↦ {z | f x z ≠ 0})
    (fun x ↦ isOpen_ne_fun (f x).continuous continuous_const)
    (fun x _ ↦ mem_iUnion.mpr ⟨x, hx x⟩)
  let F : P → (↥s → ℝ) := fun z i ↦ f i.val z.val
  have hF : Continuous F := continuous_pi fun i ↦ (f i.val).continuous.comp continuous_subtypeVal
  let : CompactSpace ↥P := isCompact_iff_compactSpace.mp hp.isCompact
  refine ⟨↥s, inferInstance, range F, rangeFactorization F,
    isCompact_iff_compactSpace.mp (isCompact_range hF), hF.rangeFactorization,
    rangeFactorization_surjective, ?_⟩
  rintro ⟨_, z, rfl⟩
  obtain ⟨i, hi, hn⟩ := mem_iUnion₂.mp (hcov (mem_univ z.val))
  refine ⟨U i, hu i, ?_⟩
  rintro _ ⟨w, hw, rfl⟩
  have he : f i w.val = f i z.val := congrFun (congrArg Subtype.val
    (show rangeFactorization F w = rangeFactorization F z from hw)) ⟨i, hi⟩
  exact hs i w.val (he.symm ▸ (show f i z.val ≠ 0 from hn))

/-- Every nondegenerate compact Hausdorff space has a partition between two
disjoint closed sets with nonempty interiors. -/
theorem exists_partition [CompactSpace X] [T2Space X] [Nontrivial X] :
    ∃ A B P : Set X, IsClosed A ∧ IsClosed B ∧ Disjoint A B ∧
      (interior A).Nonempty ∧ (interior B).Nonempty ∧ QagtPartQ1.IsPartitionBetween A B P := by
  obtain ⟨x, y, hxy⟩ := exists_pair_ne X
  obtain ⟨U, V, hu, hv, hx, hy, hd⟩ := t2_separation hxy
  obtain ⟨S, hs, hxs, hsu, _⟩ := exists_open_between_and_isCompact_closure
    isCompact_singleton hu (singleton_subset_iff.mpr hx)
  obtain ⟨T, ht, hyt, htv, _⟩ := exists_open_between_and_isCompact_closure
    isCompact_singleton hv (singleton_subset_iff.mpr hy)
  refine ⟨closure S, closure T, (U ∪ V)ᶜ, isClosed_closure, isClosed_closure, hd.mono hsu htv,
    ⟨x, interior_maximal subset_closure hs (hxs (mem_singleton x))⟩,
    ⟨y, interior_maximal subset_closure ht (hyt (mem_singleton y))⟩,
    (hu.union hv).isClosed_compl, disjoint_compl_left_iff_subset.mpr (union_subset_union hsu htv),
    U, V, hu, hv, hd, hsu, htv, (compl_compl _).symm⟩

/-- When the target class contains the compact Euclidean subspaces, the only
compact Alexandroff manifolds have at most one point. -/
theorem subsingleton_of_alexandroff {𝒞 : ∀ Y : Type, TopologicalSpace Y → Prop}
    (h : IsAlexandroffManifoldFor 𝒞 X)
    (h𝒞 : ∀ (ι : Type) [Fintype ι] (Y : Set (ι → ℝ)) [CompactSpace Y], 𝒞 Y inferInstance) :
    Subsingleton X := by
  obtain ⟨hcomp, ht, h⟩ := h
  refine subsingleton_iff.mpr fun x y ↦ ?_
  by_contra hxy
  let : Nontrivial X := ⟨x, y, hxy⟩
  obtain ⟨A, B, P, ha, hb, hd, hai, hbi, hp⟩ := exists_partition (X := X)
  obtain ⟨ω, ho, hc, hn⟩ := h A B ha hb hd hai hbi
  obtain ⟨ι, fi, Y, g, hy, hg⟩ := exists_omegaMap ho hc hp.1
  exact hn P hp Y _ g hy inferInstance (h𝒞 ι Y) hg

/-- A space with at most one point satisfies the Mazurkiewicz condition for every class. -/
theorem mazurkiewicz_of_subsingleton [CompactSpace X] [T2Space X] [Subsingleton X]
    (𝒞 : ∀ Y : Type, TopologicalSpace Y → Prop) : IsMazurkiewiczManifoldFor 𝒞 X := by
  refine ⟨inferInstance, inferInstance, ?_⟩
  rintro A B _ _ hd ⟨x, hx⟩ ⟨y, hy⟩
  exact (disjoint_left.mp hd (interior_subset hx)
    ((Subsingleton.elim y x) ▸ (show y ∈ B from interior_subset hy))).elim

end TopologyByExample.OpenProblems.Solutions.AlexMap
