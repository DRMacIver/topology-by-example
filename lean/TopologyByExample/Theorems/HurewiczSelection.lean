/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HurewiczGroupable
public import TopologyByExample.Theorems.TinyBundle006
import TopologyByExample.Theorems.CpFanIndexed
import TopologyByExample.Theorems.TinyBundle005
import all TopologyByExample.Theorems.CoverGames
import all TopologyByExample.Theorems.HurewiczGroupable

/-!
# Hurewicz selection with indexed covers

The definition of Hurewicz selection speaks about the *family* of finite unions.
The indexed form below chooses finite sets of labels covering every point in all
sufficiently late innings, even with repetitions or whole spaces among the input sets.
This gives closed heredity, preservation by continuous images and disjoint sums, and
products with σ-compact factors.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Function TopologicalSpace Topology

namespace TopologyByExample.SelectionPrinciples

open CoverGames

universe u

variable {X : Type u} {Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- Repetition of a cover without a finite subcover gives a countable subcover. -/
theorem Hurewicz.lindelof (h : Hurewicz X) : LindelofSpace X := by
  classical
  refine ⟨isLindelof_of_countable_subcover fun U ho hc ↦ ?_⟩
  rcases isEmpty_or_nonempty X with he | he
  · exact ⟨∅, countable_empty, fun x _ ↦ (he.false x).elim⟩
  obtain ⟨x⟩ := he
  have hcov (x : X) := mem_iUnion.mp (hc (mem_univ x))
  obtain ⟨i, -⟩ := hcov x
  by_cases hu : univ ∈ range U
  · obtain ⟨j, hj⟩ := hu
    exact ⟨{j}, countable_singleton _, fun x _ ↦ mem_iUnion₂.mpr ⟨j, rfl, hj.symm ▸ mem_univ x⟩⟩
  have hop : IsOpenCover (range U) := by
    refine ⟨⟨⟨_, mem_range_self i⟩, fun x ↦ ?_, hu⟩, forall_mem_range.mpr ho⟩
    obtain ⟨j, hj⟩ := hcov x
    exact ⟨_, mem_range_self j, hj⟩
  obtain ⟨V, hv, hm⟩ := h.menger (fun _ ↦ range U) fun _ ↦ hop
  have ht := countable_iUnion fun n ↦ (V n).countable_toSet
  have := Nonempty.intro i
  choose! f hf using fun A (hA : A ∈ ⋃ n, (V n : Set (Set X))) ↦
    (iUnion_subset hv : (⋃ n, (V n : Set (Set X))) ⊆ range U) hA
  refine ⟨_, ht.image f, fun x _ ↦ ?_⟩
  obtain ⟨A, hA, hx⟩ := (show IsOpenCover _ from hm).covers x
  exact mem_iUnion₂.mpr ⟨_, mem_image_of_mem _ hA, (hf A hA).symm ▸ hx⟩

/-- Finite selections of labels from arbitrary indexed open covers, with eventual coverage. -/
theorem BoundedCovers.select [LindelofSpace X] (h : BoundedCovers X)
    {ι : ℕ → Type*} (U : ∀ n, ι n → Set X) (ho : ∀ n i, IsOpen (U n i))
    (hc : ∀ n x, ∃ i, x ∈ U n i) :
    ∃ F : ∀ n, Finset (ι n), ∀ x, ∀ᶠ n in atTop, ∃ i ∈ F n, x ∈ U n i := by
  classical
  rcases isEmpty_or_nonempty X with he | he
  · exact ⟨fun _ ↦ ∅, fun x ↦ (he.false x).elim⟩
  obtain ⟨x⟩ := he
  have inst (n : ℕ) : Nonempty (ι n) := (hc n x).nonempty
  choose v hv using fun n ↦ isLindelof_univ.indexed_countable_subcover (U n) (ho n)
    (fun y _ ↦ mem_iUnion.mpr (hc n y))
  obtain ⟨b, hb⟩ := h (fun n j ↦ U n (v n j)) (fun n j ↦ ho n _)
    fun n y ↦ mem_iUnion.mp (hv n (mem_univ y))
  refine ⟨fun n ↦ (Finset.range (b n + 1)).image (v n), fun y ↦ ?_⟩
  filter_upwards [hb y] with n ⟨j, hj, hy⟩
  exact ⟨_, Finset.mem_image_of_mem _ (Finset.mem_range.mpr (Nat.lt_succ_of_le hj)), hy⟩

/-- The indexed form of the Hurewicz property. -/
theorem Hurewicz.select (h : Hurewicz X) {ι : ℕ → Type*} (U : ∀ n, ι n → Set X)
    (ho : ∀ n i, IsOpen (U n i)) (hc : ∀ n x, ∃ i, x ∈ U n i) :
    ∃ F : ∀ n, Finset (ι n), ∀ x, ∀ᶠ n in atTop, ∃ i ∈ F n, x ∈ U n i := by
  have := h.lindelof
  exact BoundedCovers.select h.exists_bound U ho hc

/-- To verify Hurewicz selection it suffices to make eventually covering finite selections
from open covers by proper sets. -/
theorem Hurewicz.of_select (h : ∀ U : ℕ → Set (Set X), (∀ n, IsOpenCover (U n)) →
    ∃ F : ∀ n, Finset (U n), ∀ x, ∀ᶠ n in atTop, ∃ i ∈ F n, x ∈ (i : Set X)) :
    Hurewicz X := by
  classical
  intro U hu hn
  obtain ⟨F, hF⟩ := h U hu
  let V n := (F n).image Subtype.val
  have hv (n) : (V n : Set (Set X)) ⊆ U n := by
    intro A hA
    obtain ⟨i, -, rfl⟩ := Finset.mem_image.mp hA
    exact i.property
  refine ⟨V, hv, gammaCovers_of_eventual_finite_selections hu hn V hv fun x ↦ ?_⟩
  filter_upwards [hF x] with n ⟨i, hi, hx⟩
  exact ⟨_, Finset.mem_image_of_mem _ hi, hx⟩

/-- The indexed selection criterion, permitting whole spaces and repeated labels. -/
theorem hurewicz_iff_indexed :
    Hurewicz X ↔ ∀ {ι : ℕ → Type u} (U : ∀ n, ι n → Set X),
      (∀ n i, IsOpen (U n i)) → (∀ n x, ∃ i, x ∈ U n i) →
      ∃ F : ∀ n, Finset (ι n), ∀ x, ∀ᶠ n in atTop, ∃ i ∈ F n, x ∈ U n i := by
  refine ⟨fun h ↦ h.select, fun h ↦ .of_select fun U hu ↦ ?_⟩
  exact h (fun n (i : U n) ↦ i.val) (fun n i ↦ (hu n).isOpen _ i.property)
    fun n x ↦ (hu n).covers x |>.elim fun A ⟨hA, hx⟩ ↦ ⟨⟨A, hA⟩, hx⟩

/-- Hurewicz selection amounts to Lindelöfness plus eventual bounds on countable covers. -/
theorem hurewicz_iff_lindelof_boundedCovers :
    Hurewicz X ↔ LindelofSpace X ∧ BoundedCovers X := by
  refine ⟨fun h ↦ ⟨h.lindelof, h.exists_bound⟩, fun ⟨_, hb⟩ ↦ .of_select fun U hu ↦ ?_⟩
  exact hb.select (fun n (i : U n) ↦ i.val) (fun n i ↦ (hu n).isOpen _ i.property)
    fun n x ↦ (hu n).covers x |>.elim fun A ⟨hA, hx⟩ ↦ ⟨⟨A, hA⟩, hx⟩

/-- The Hurewicz property implies Menger selection, with the whole space allowed as a move. -/
theorem Hurewicz.mengerSelection (h : Hurewicz X) : Wins .point .fin .sequence X := by
  classical
  apply Wins.of_selections
  intro U hu
  obtain ⟨F, hF⟩ := h.select (fun n (i : U n) ↦ i.val)
    (fun n i ↦ (hu n).2.1 _ i.property) (fun n x ↦ by
      obtain ⟨A, hA, hx⟩ := (hu n).2.2.2 {x} ⟨x, rfl⟩
      exact ⟨⟨A, hA⟩, hx (mem_singleton x)⟩)
  refine ⟨fun n ↦ Subtype.val '' (F n : Set (U n)), fun n ↦
    ⟨image_subset_iff.mpr fun i _ ↦ i.property, (F n).finite_toSet.image _⟩, ?_⟩
  rintro _ ⟨x, rfl⟩
  obtain ⟨n, i, hi, hx⟩ := (hF x).exists
  exact ⟨_, mem_iUnion.mpr ⟨n, mem_image_of_mem _ hi⟩, singleton_subset_iff.mpr hx⟩

private theorem Hurewicz.on_image (h : Hurewicz X) {f : X → Y} (hf : Continuous f)
    {U : ℕ → Set (Set Y)} (hu : ∀ n, IsOpenCover (U n)) :
    ∃ F : ∀ n, Finset (U n), ∀ x, ∀ᶠ n in atTop, ∃ i ∈ F n, f x ∈ i.val := by
  refine h.select (fun n (i : U n) ↦ f ⁻¹' i.val)
    (fun n i ↦ ((hu n).isOpen _ i.property).preimage hf) fun n x ↦ ?_
  obtain ⟨A, hA, hx⟩ := (hu n).covers (f x)
  exact ⟨⟨A, hA⟩, hx⟩

/-- Continuous images of Hurewicz spaces are Hurewicz. -/
theorem Hurewicz.image (h : Hurewicz X) {f : X → Y} (hf : Continuous f)
    (hs : Surjective f) : Hurewicz Y := by
  apply Hurewicz.of_select
  intro U hu
  obtain ⟨F, hF⟩ := h.on_image hf hu
  refine ⟨F, fun y ↦ ?_⟩
  obtain ⟨x, rfl⟩ := hs y
  exact hF x

/-- The Hurewicz property is invariant under homeomorphisms. -/
theorem Hurewicz.invariant (e : X ≃ₜ Y) : Hurewicz X ↔ Hurewicz Y :=
  ⟨fun h ↦ h.image e.continuous e.surjective, fun h ↦ h.image e.symm.continuous e.symm.surjective⟩

/-- The Hurewicz property pulls back along inducing maps with closed range. -/
theorem Hurewicz.of_isInducing (h : Hurewicz Y) {f : X → Y}
    (hf : IsInducing f) (hrange : IsClosed (range f)) : Hurewicz X := by
  apply Hurewicz.of_select
  intro U hu
  let V (n) (i : U n) := (f '' i.valᶜ)ᶜ
  have hv (n) (i : U n) : IsOpen (V n i) :=
    (hf.isClosedMap hrange _ ((hu n).isOpen _ i.property).isClosed_compl).isOpen_compl
  have hc (n) (y : Y) : ∃ i : U n, y ∈ V n i := by
    by_cases hr : y ∈ range f
    · obtain ⟨x, rfl⟩ := hr
      obtain ⟨A, hA, hx⟩ := (hu n).covers x
      obtain ⟨W, _, hw⟩ := hf.isOpen_iff.mp ((hu n).isOpen _ hA)
      refine ⟨⟨A, hA⟩, fun ⟨x', hx', he⟩ ↦ hx' ?_⟩
      change x' ∈ A
      rwa [← hw, mem_preimage, he, ← mem_preimage, hw]
    obtain ⟨A, hA⟩ := (hu n).nonempty
    exact ⟨⟨A, hA⟩, fun ⟨x, _, he⟩ ↦ hr ⟨x, he⟩⟩
  obtain ⟨F, hF⟩ := h.select V hv hc
  refine ⟨F, fun x ↦ ?_⟩
  filter_upwards [hF (f x)] with n ⟨i, hi, hx⟩
  exact ⟨i, hi, by_contra fun hxi ↦ hx ⟨x, hxi, rfl⟩⟩

/-- Closed subspaces inherit the Hurewicz property. -/
theorem Hurewicz.of_closedEmbedding (h : Hurewicz Y) {f : X → Y}
    (hf : IsClosedEmbedding f) : Hurewicz X :=
  h.of_isInducing hf.isEmbedding.isInducing hf.isClosed_range

/-- A disjoint sum is Hurewicz exactly when each summand is. -/
theorem Hurewicz.sum_iff : Hurewicz (X ⊕ Y) ↔ Hurewicz X ∧ Hurewicz Y := by
  classical
  refine ⟨fun h ↦ ⟨h.of_closedEmbedding IsClosedEmbedding.inl,
    h.of_closedEmbedding IsClosedEmbedding.inr⟩, ?_⟩
  rintro ⟨hx, hy⟩
  apply Hurewicz.of_select
  intro U hu
  obtain ⟨F, hF⟩ := hx.on_image continuous_inl hu
  obtain ⟨G, hG⟩ := hy.on_image continuous_inr hu
  refine ⟨fun n ↦ F n ∪ G n, ?_⟩
  rintro (x | y)
  · filter_upwards [hF x] with n ⟨i, hi, hx⟩
    exact ⟨i, Finset.mem_union_left _ hi, hx⟩
  · filter_upwards [hG y] with n ⟨i, hi, hy⟩
    exact ⟨i, Finset.mem_union_right _ hi, hy⟩

/-- A product with a σ-compact factor preserves the Hurewicz property. -/
theorem Hurewicz.prod_sigmaCompact (h : Hurewicz X) [SigmaCompactSpace Y] :
    Hurewicz (X × Y) := by
  classical
  apply Hurewicz.of_select
  intro U hu
  obtain ⟨K, hk, hc⟩ := SigmaCompactSpace.exists_compact_covering (X := Y)
  let L (n : ℕ) := ⋃ j ∈ Finset.range (n + 1), K j
  have hL (n : ℕ) : IsCompact (L n) :=
    (Finset.range (n + 1)).finite_toSet.isCompact_biUnion fun _ _ ↦ hk _
  have ht (n : ℕ) (x : X) : ∃ (W : Set X) (F : Finset (U n)),
      IsOpen W ∧ x ∈ W ∧ W ×ˢ L n ⊆ ⋃ i ∈ F, i.val := by
    have hx := isCompact_singleton (x := x)
    obtain ⟨F, hF⟩ := (hx.prod (hL n)).elim_finite_subcover (fun i : U n ↦ i.val)
      (fun i ↦ (hu n).isOpen _ i.property) (fun z _ ↦ by
        obtain ⟨A, hA, hz⟩ := (hu n).covers z
        exact mem_iUnion.mpr ⟨⟨A, hA⟩, hz⟩)
    obtain ⟨W, V, hw, _, hxw, hv, hsub⟩ := generalized_tube_lemma hx (hL n)
      (isOpen_biUnion fun i _ ↦ (hu n).isOpen _ i.property) hF
    exact ⟨W, F, hw, hxw (mem_singleton _), fun _ hz ↦ hsub ⟨hz.1, hv hz.2⟩⟩
  choose W F hw hx hsub using ht
  obtain ⟨I, hI⟩ := h.select W hw fun n x ↦ ⟨x, hx n x⟩
  refine ⟨fun n ↦ (I n).biUnion (F n), fun ⟨x, y⟩ ↦ ?_⟩
  obtain ⟨k, hy⟩ := mem_iUnion.mp (hc.symm ▸ mem_univ y)
  filter_upwards [hI x, eventually_ge_atTop k] with n ⟨a, ha, hx⟩ hn
  have hxy : (x, y) ∈ W n a ×ˢ L n :=
    ⟨hx, mem_iUnion₂.mpr ⟨k, Finset.mem_range.mpr (Nat.lt_succ_of_le hn), hy⟩⟩
  obtain ⟨i, hi, hz⟩ := mem_iUnion₂.mp (hsub n a hxy)
  exact ⟨i, Finset.mem_biUnion.mpr ⟨a, ha, hi⟩, hz⟩

end TopologyByExample.SelectionPrinciples
