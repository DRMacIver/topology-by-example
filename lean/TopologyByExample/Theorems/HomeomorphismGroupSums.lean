/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.HomeomorphismGroupOperators
public import TopologyByExample.Theorems.TinyBundle024
public import TopologyByExample.Theorems.TinyBundle055
public import TopologyByExample.Theorems.PolishSpacesOperators

/-!
# Disjoint sums with an invariant summand

Call the summands of `X ⊕ Y` *invariant* when every autohomeomorphism of `X ⊕ Y` maps
`range Sum.inl` onto itself (the hypothesis `hinv` of the invariant-summand lemmas of
`Theorems/HomeomorphismGroupOperators.lean`). This file gives

* a certificate for invariance: if `Y` is preconnected and admits no embedding onto a clopen
  subset of `X`, every autohomeomorphism maps `range Sum.inr` into itself, hence preserves both
  summands (`sum_preserves_inl_of_preconnected_right`, and `..._left` with the roles exchanged);
* its instances for properties inherited by clopen subspaces: if one summand is preconnected and
  lacks one of T₁, Hausdorff, compactness, metrizability, finiteness or separability while the
  other summand has it, the summands are invariant (`sum_preserves_inl_of_t1_right`, ...);
* the homeomorphism-group table of a sum with invariant summands, beyond what the library
  already has: homogeneity, bihomogeneity, strong 2-homogeneity, unique homogeneity and
  admitting a topological group structure all fail when both summands are nonempty; the
  homeomorphism fixed-point property of the sum is the disjunction of that of the summands;
  for separable summands, countable dense homogeneity of the sum is the conjunction; and a sum
  with a non-separable summand is countable dense homogeneous.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology TopologicalSpace Function

namespace TopologyByExample.HomeoGroups

universe u v

variable {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y]

/-! ### Certificates for invariant summands -/

/-- If every autohomeomorphism of `X ⊕ Y` maps `range Sum.inr` into itself, every
autohomeomorphism maps `range Sum.inl` onto itself. -/
theorem sum_preserves_inl_of_image_inr_subset
    (hsub : ∀ h : (X ⊕ Y) ≃ₜ (X ⊕ Y), h '' range Sum.inr ⊆ range Sum.inr)
    (h : (X ⊕ Y) ≃ₜ (X ⊕ Y)) : h '' range Sum.inl = range Sum.inl := by
  have heq : h '' range Sum.inr = range Sum.inr :=
    (hsub h).antisymm fun z hz ↦
      ⟨h.symm z, hsub h.symm ⟨z, hz, rfl⟩, h.apply_symm_apply z⟩
  rw [← compl_range_inr, image_compl_eq h.bijective, heq]

/-- If every autohomeomorphism of `X ⊕ Y` maps `range Sum.inl` into itself, every
autohomeomorphism maps `range Sum.inl` onto itself. -/
theorem sum_preserves_inl_of_image_inl_subset
    (hsub : ∀ h : (X ⊕ Y) ≃ₜ (X ⊕ Y), h '' range Sum.inl ⊆ range Sum.inl)
    (h : (X ⊕ Y) ≃ₜ (X ⊕ Y)) : h '' range Sum.inl = range Sum.inl :=
  (hsub h).antisymm fun z hz ↦ ⟨h.symm z, hsub h.symm ⟨z, hz, rfl⟩, h.apply_symm_apply z⟩

/-- A preconnected right summand that admits no embedding onto a clopen subset of the left
summand is mapped into itself by every autohomeomorphism of the sum. -/
theorem image_range_inr_subset_of_preconnected [PreconnectedSpace Y]
    (hY : ∀ g : Y → X, IsClosedEmbedding g → IsOpenEmbedding g → False)
    (h : (X ⊕ Y) ≃ₜ (X ⊕ Y)) : h '' range Sum.inr ⊆ range Sum.inr := by
  have hconn : IsPreconnected (h '' range (Sum.inr : Y → X ⊕ Y)) :=
    (isPreconnected_range continuous_inr).image h h.continuous.continuousOn
  rintro _ ⟨_, ⟨y₀, rfl⟩, rfl⟩
  cases hz : h (Sum.inr y₀) with
  | inr y₁ => exact ⟨y₁, rfl⟩
  | inl x₀ =>
    exfalso
    have hsub : h '' range (Sum.inr : Y → X ⊕ Y) ⊆ range Sum.inl :=
      hconn.subset_isClopen isClopen_range_inl ⟨_, ⟨_, ⟨y₀, rfl⟩, rfl⟩, x₀, hz.symm⟩
    choose g hg using fun y ↦ hsub ⟨_, ⟨y, rfl⟩, rfl⟩
    have hcomp : (Sum.inl : X → X ⊕ Y) ∘ g = h ∘ Sum.inr := funext hg
    refine hY g ?_ ?_
    · have hce : IsClosedEmbedding ((Sum.inl : X → X ⊕ Y) ∘ g) :=
        hcomp ▸ h.isClosedEmbedding.comp IsClosedEmbedding.inr
      have hi : IsEmbedding (Sum.inl : X → X ⊕ Y) := IsEmbedding.inl
      exact ⟨hi.of_comp_iff.1 hce.isEmbedding,
        by
          rw [← hi.injective.preimage_image (range g), ← range_comp]
          exact hce.isClosed_range.preimage continuous_inl⟩
    · exact (IsOpenEmbedding.of_comp_iff g IsOpenEmbedding.inl).1
        (hcomp ▸ h.isOpenEmbedding.comp IsOpenEmbedding.inr)

/-- A preconnected left summand that admits no embedding onto a clopen subset of the right
summand is mapped into itself by every autohomeomorphism of the sum. -/
theorem image_range_inl_subset_of_preconnected [PreconnectedSpace X]
    (hX : ∀ g : X → Y, IsClosedEmbedding g → IsOpenEmbedding g → False)
    (h : (X ⊕ Y) ≃ₜ (X ⊕ Y)) : h '' range Sum.inl ⊆ range Sum.inl := by
  have hconn : IsPreconnected (h '' range (Sum.inl : X → X ⊕ Y)) :=
    (isPreconnected_range continuous_inl).image h h.continuous.continuousOn
  rintro _ ⟨_, ⟨x₀, rfl⟩, rfl⟩
  cases hz : h (Sum.inl x₀) with
  | inl x₁ => exact ⟨x₁, rfl⟩
  | inr y₀ =>
    exfalso
    have hsub : h '' range (Sum.inl : X → X ⊕ Y) ⊆ range Sum.inr :=
      hconn.subset_isClopen isClopen_range_inr ⟨_, ⟨_, ⟨x₀, rfl⟩, rfl⟩, y₀, hz.symm⟩
    choose g hg using fun x ↦ hsub ⟨_, ⟨x, rfl⟩, rfl⟩
    have hcomp : (Sum.inr : Y → X ⊕ Y) ∘ g = h ∘ Sum.inl := funext hg
    refine hX g ?_ ?_
    · have hce : IsClosedEmbedding ((Sum.inr : Y → X ⊕ Y) ∘ g) :=
        hcomp ▸ h.isClosedEmbedding.comp IsClosedEmbedding.inl
      have hi : IsEmbedding (Sum.inr : Y → X ⊕ Y) := IsEmbedding.inr
      exact ⟨hi.of_comp_iff.1 hce.isEmbedding,
        by
          rw [← hi.injective.preimage_image (range g), ← range_comp]
          exact hce.isClosed_range.preimage continuous_inr⟩
    · exact (IsOpenEmbedding.of_comp_iff g IsOpenEmbedding.inr).1
        (hcomp ▸ h.isOpenEmbedding.comp IsOpenEmbedding.inl)

/-- If `Y` is preconnected and admits no embedding onto a clopen subset of `X`, every
autohomeomorphism of `X ⊕ Y` preserves both summands. -/
theorem sum_preserves_inl_of_preconnected_right [PreconnectedSpace Y]
    (hY : ∀ g : Y → X, IsClosedEmbedding g → IsOpenEmbedding g → False)
    (h : (X ⊕ Y) ≃ₜ (X ⊕ Y)) : h '' range Sum.inl = range Sum.inl :=
  sum_preserves_inl_of_image_inr_subset (image_range_inr_subset_of_preconnected hY) h

/-- If `X` is preconnected and admits no embedding onto a clopen subset of `Y`, every
autohomeomorphism of `X ⊕ Y` preserves both summands. -/
theorem sum_preserves_inl_of_preconnected_left [PreconnectedSpace X]
    (hX : ∀ g : X → Y, IsClosedEmbedding g → IsOpenEmbedding g → False)
    (h : (X ⊕ Y) ≃ₜ (X ⊕ Y)) : h '' range Sum.inl = range Sum.inl :=
  sum_preserves_inl_of_image_inl_subset (image_range_inl_subset_of_preconnected hX) h

/-! ### Properties inherited by clopen subspaces

Each of the following properties passes from a space to its clopen subspaces. If one summand is
preconnected and lacks such a property while the other summand has it, the preconnected summand
cannot be carried onto a clopen part of the other one, so the summands are invariant. -/

/-- A preconnected right summand without the `T₁` axiom, beside a left summand with it, is
invariant. -/
theorem sum_preserves_inl_of_t1_right [PreconnectedSpace Y] [T1Space X]
    (hY : ¬T1Space Y)
    (h : (X ⊕ Y) ≃ₜ (X ⊕ Y)) : h '' range Sum.inl = range Sum.inl :=
  sum_preserves_inl_of_preconnected_right (fun _ hc _ ↦ hY (hc.isEmbedding.t1Space)) h

/-- A preconnected left summand without the `T₁` axiom, beside a right summand with it, is
invariant. -/
theorem sum_preserves_inl_of_t1_left [PreconnectedSpace X] [T1Space Y]
    (hX : ¬T1Space X)
    (h : (X ⊕ Y) ≃ₜ (X ⊕ Y)) : h '' range Sum.inl = range Sum.inl :=
  sum_preserves_inl_of_preconnected_left (fun _ hc _ ↦ hX (hc.isEmbedding.t1Space)) h

/-- A preconnected right summand without the Hausdorff property, beside a left summand with it, is
invariant. -/
theorem sum_preserves_inl_of_t2_right [PreconnectedSpace Y] [T2Space X]
    (hY : ¬T2Space Y)
    (h : (X ⊕ Y) ≃ₜ (X ⊕ Y)) : h '' range Sum.inl = range Sum.inl :=
  sum_preserves_inl_of_preconnected_right (fun _ hc _ ↦ hY (hc.isEmbedding.t2Space)) h

/-- A preconnected left summand without the Hausdorff property, beside a right summand with it, is
invariant. -/
theorem sum_preserves_inl_of_t2_left [PreconnectedSpace X] [T2Space Y]
    (hX : ¬T2Space X)
    (h : (X ⊕ Y) ≃ₜ (X ⊕ Y)) : h '' range Sum.inl = range Sum.inl :=
  sum_preserves_inl_of_preconnected_left (fun _ hc _ ↦ hX (hc.isEmbedding.t2Space)) h

/-- A preconnected right summand without metrizability, beside a left summand with it, is
invariant. -/
theorem sum_preserves_inl_of_metrizable_right [PreconnectedSpace Y] [MetrizableSpace X]
    (hY : ¬MetrizableSpace Y)
    (h : (X ⊕ Y) ≃ₜ (X ⊕ Y)) : h '' range Sum.inl = range Sum.inl :=
  sum_preserves_inl_of_preconnected_right (fun _ hc _ ↦ hY (hc.isEmbedding.metrizableSpace)) h

/-- A preconnected left summand without metrizability, beside a right summand with it, is
invariant. -/
theorem sum_preserves_inl_of_metrizable_left [PreconnectedSpace X] [MetrizableSpace Y]
    (hX : ¬MetrizableSpace X)
    (h : (X ⊕ Y) ≃ₜ (X ⊕ Y)) : h '' range Sum.inl = range Sum.inl :=
  sum_preserves_inl_of_preconnected_left (fun _ hc _ ↦ hX (hc.isEmbedding.metrizableSpace)) h

/-- A preconnected right summand without compactness, beside a left summand with it, is
invariant. -/
theorem sum_preserves_inl_of_compact_right [PreconnectedSpace Y] [CompactSpace X]
    (hY : ¬CompactSpace Y)
    (h : (X ⊕ Y) ≃ₜ (X ⊕ Y)) : h '' range Sum.inl = range Sum.inl :=
  sum_preserves_inl_of_preconnected_right (fun _ hc _ ↦ hY (hc.compactSpace)) h

/-- A preconnected left summand without compactness, beside a right summand with it, is
invariant. -/
theorem sum_preserves_inl_of_compact_left [PreconnectedSpace X] [CompactSpace Y]
    (hX : ¬CompactSpace X)
    (h : (X ⊕ Y) ≃ₜ (X ⊕ Y)) : h '' range Sum.inl = range Sum.inl :=
  sum_preserves_inl_of_preconnected_left (fun _ hc _ ↦ hX (hc.compactSpace)) h

/-- A preconnected right summand without finiteness, beside a left summand with it, is
invariant. -/
theorem sum_preserves_inl_of_finite_right [PreconnectedSpace Y] [Finite X]
    (hY : ¬Finite Y)
    (h : (X ⊕ Y) ≃ₜ (X ⊕ Y)) : h '' range Sum.inl = range Sum.inl :=
  sum_preserves_inl_of_preconnected_right (fun _ hc _ ↦ hY (Finite.of_injective _ hc.injective)) h

/-- A preconnected left summand without finiteness, beside a right summand with it, is
invariant. -/
theorem sum_preserves_inl_of_finite_left [PreconnectedSpace X] [Finite Y]
    (hX : ¬Finite X)
    (h : (X ⊕ Y) ≃ₜ (X ⊕ Y)) : h '' range Sum.inl = range Sum.inl :=
  sum_preserves_inl_of_preconnected_left (fun _ hc _ ↦ hX (Finite.of_injective _ hc.injective)) h

/-- A preconnected right summand without separability, beside a left summand with it, is
invariant. -/
theorem sum_preserves_inl_of_separable_right [PreconnectedSpace Y] [SeparableSpace X]
    (hY : ¬SeparableSpace Y)
    (h : (X ⊕ Y) ≃ₜ (X ⊕ Y)) : h '' range Sum.inl = range Sum.inl :=
  sum_preserves_inl_of_preconnected_right (fun _ _ ho ↦ hY (ho.separableSpace)) h

/-- A preconnected left summand without separability, beside a right summand with it, is
invariant. -/
theorem sum_preserves_inl_of_separable_left [PreconnectedSpace X] [SeparableSpace Y]
    (hX : ¬SeparableSpace X)
    (h : (X ⊕ Y) ≃ₜ (X ⊕ Y)) : h '' range Sum.inl = range Sum.inl :=
  sum_preserves_inl_of_preconnected_left (fun _ _ ho ↦ hX (ho.separableSpace)) h

/-! ### The homeomorphism-group table of a sum with invariant summands -/

section Table

variable (hinv : ∀ h : (X ⊕ Y) ≃ₜ (X ⊕ Y), h '' range Sum.inl = range Sum.inl)
include hinv

/-- Under invariant summands, no autohomeomorphism maps a point of the left summand to a point
of the right summand. -/
theorem sum_apply_inl_ne_inr_of_inv (h : (X ⊕ Y) ≃ₜ (X ⊕ Y)) (x : X) (y : Y) :
    h (Sum.inl x) ≠ Sum.inr y := by
  intro hxy
  have hmem : h (Sum.inl x) ∈ range (Sum.inl : X → X ⊕ Y) := hinv h ▸ ⟨Sum.inl x, ⟨x, rfl⟩, rfl⟩
  obtain ⟨x', hx'⟩ := hmem
  exact Sum.inl_ne_inr (hx'.trans hxy)

/-- Under invariant summands with both summands nonempty, `X ⊕ Y` is not bihomogeneous. -/
theorem sum_not_bihomogeneous_of_inv [Nonempty X] [Nonempty Y] :
    ¬BihomogeneousSpace (X ⊕ Y) := fun _ ↦ by
  obtain ⟨x⟩ := ‹Nonempty X›
  obtain ⟨y⟩ := ‹Nonempty Y›
  obtain ⟨h, hh, -⟩ := BihomogeneousSpace.out (Sum.inl x : X ⊕ Y) (Sum.inr y)
  exact sum_apply_inl_ne_inr_of_inv hinv h x y hh

/-- Under invariant summands with both summands nonempty, `X ⊕ Y` is not strongly
2-homogeneous. -/
theorem sum_not_stronglyTwoHomogeneous_of_inv [Nonempty X] [Nonempty Y] :
    ¬StronglyTwoHomogeneousSpace (X ⊕ Y) := fun _ ↦ by
  obtain ⟨x⟩ := ‹Nonempty X›
  obtain ⟨y⟩ := ‹Nonempty Y›
  obtain ⟨h, hh, -⟩ := StronglyTwoHomogeneousSpace.out (Sum.inl x : X ⊕ Y) (Sum.inr y)
    (Sum.inr y) (Sum.inl x) Sum.inl_ne_inr Sum.inr_ne_inl
  exact sum_apply_inl_ne_inr_of_inv hinv h x y hh

/-- Under invariant summands with both summands nonempty, `X ⊕ Y` is not uniquely
homogeneous. -/
theorem sum_not_uniquelyHomogeneous_of_inv [Nonempty X] [Nonempty Y] :
    ¬UniquelyHomogeneousSpace (X ⊕ Y) := fun _ ↦ by
  obtain ⟨x⟩ := ‹Nonempty X›
  obtain ⟨y⟩ := ‹Nonempty Y›
  obtain ⟨h, hh, -⟩ := UniquelyHomogeneousSpace.out (Sum.inl x : X ⊕ Y) (Sum.inr y)
  exact sum_apply_inl_ne_inr_of_inv hinv h x y hh

/-- Under invariant summands with both summands nonempty, `X ⊕ Y` admits no topological group
structure. -/
theorem sum_not_admitsTopologicalGroupStructure_of_inv [Nonempty X] [Nonempty Y] :
    ¬AdmitsTopologicalGroupStructure (X ⊕ Y) := fun ⟨⟨G, hG⟩⟩ ↦ by
  obtain ⟨x⟩ := ‹Nonempty X›
  obtain ⟨y⟩ := ‹Nonempty Y›
  let h : (X ⊕ Y) ≃ₜ (X ⊕ Y) := Homeomorph.mulLeft (Sum.inr y * (Sum.inl x)⁻¹)
  exact sum_apply_inl_ne_inr_of_inv hinv h x y (by simp [h])

/-- Under invariant summands, `X ⊕ Y` has the homeomorphism fixed-point property exactly when
one of the summands has it. -/
theorem sum_hfpp_iff_of_inv :
    HomeomorphismFixedPointProperty (X ⊕ Y) ↔
      HomeomorphismFixedPointProperty X ∨ HomeomorphismFixedPointProperty Y := by
  refine ⟨fun h ↦ ?_, fun h ↦ h.elim (fun _ ↦ sum_hfpp_of_left_of_inv hinv)
    fun _ ↦ sum_hfpp_of_right_of_inv hinv⟩
  by_contra hXY
  push Not at hXY
  exact sum_not_hfpp_of_both hXY.1 hXY.2 h

omit hinv in
/-- A subset of `X ⊕ Y` assembled from dense subsets of the summands is dense. -/
private theorem dense_image_union {D : Set X} {E : Set Y} (hD : Dense D) (hE : Dense E) :
    Dense (Sum.inl '' D ∪ Sum.inr '' E) := by
  rw [dense_iff_inter_open]
  rintro U hUo ⟨z, hz⟩
  cases z with
  | inl x =>
    obtain ⟨x', hx'U, hx'D⟩ := hD.inter_open_nonempty (Sum.inl ⁻¹' U)
      (hUo.preimage continuous_inl) ⟨x, hz⟩
    exact ⟨Sum.inl x', hx'U, Or.inl ⟨x', hx'D, rfl⟩⟩
  | inr y =>
    obtain ⟨y', hy'U, hy'E⟩ := hE.inter_open_nonempty (Sum.inr ⁻¹' U)
      (hUo.preimage continuous_inr) ⟨y, hz⟩
    exact ⟨Sum.inr y', hy'U, Or.inr ⟨y', hy'E, rfl⟩⟩

/-- Under invariant summands with separable summands, `X ⊕ Y` is countable dense homogeneous
exactly when both summands are. -/
theorem sum_cdh_iff_of_inv [SeparableSpace X] [SeparableSpace Y] :
    CountableDenseHomogeneousSpace (X ⊕ Y) ↔
      CountableDenseHomogeneousSpace X ∧ CountableDenseHomogeneousSpace Y := by
  refine ⟨fun _ ↦ ⟨⟨fun D₁ D₂ hD₁c hD₁d hD₂c hD₂d ↦ ?_⟩, ⟨fun E₁ E₂ hE₁c hE₁d hE₂c hE₂d ↦ ?_⟩⟩,
    fun ⟨_, _⟩ ↦ PolishSpaces.sum_countableDenseHomogeneous⟩
  · obtain ⟨E, hEc, hEd⟩ := exists_countable_dense Y
    obtain ⟨h, hh⟩ := CountableDenseHomogeneousSpace.out
      (Sum.inl '' D₁ ∪ Sum.inr '' E) (Sum.inl '' D₂ ∪ Sum.inr '' E)
      ((hD₁c.image _).union (hEc.image _)) (dense_image_union hD₁d hEd)
      ((hD₂c.image _).union (hEc.image _)) (dense_image_union hD₂d hEd)
    obtain ⟨f, g, rfl⟩ := sum_exists_sumCongr_of_inv hinv h
    refine ⟨f, Set.ext fun x ↦ ?_⟩
    have hmem : Sum.inl x ∈ (f.sumCongr g) '' (Sum.inl '' D₁ ∪ Sum.inr '' E) ↔
        Sum.inl x ∈ Sum.inl '' D₂ ∪ Sum.inr '' E := Set.ext_iff.1 hh (Sum.inl x)
    simp only [mem_image, mem_union] at hmem ⊢
    constructor
    · rintro ⟨a, ha, rfl⟩
      rcases hmem.1 ⟨Sum.inl a, Or.inl ⟨a, ha, rfl⟩, rfl⟩ with ⟨b, hb, hba⟩ | ⟨y, _, hy⟩
      · exact Sum.inl_injective hba ▸ hb
      · exact absurd hy Sum.inr_ne_inl
    · intro hx
      obtain ⟨z, hz, hzx⟩ := hmem.2 (Or.inl ⟨x, hx, rfl⟩)
      rcases hz with ⟨a, ha, rfl⟩ | ⟨y, _, rfl⟩
      · exact ⟨a, ha, Sum.inl_injective hzx⟩
      · exact absurd hzx Sum.inr_ne_inl
  · obtain ⟨D, hDc, hDd⟩ := exists_countable_dense X
    obtain ⟨h, hh⟩ := CountableDenseHomogeneousSpace.out
      (Sum.inl '' D ∪ Sum.inr '' E₁) (Sum.inl '' D ∪ Sum.inr '' E₂)
      ((hDc.image _).union (hE₁c.image _)) (dense_image_union hDd hE₁d)
      ((hDc.image _).union (hE₂c.image _)) (dense_image_union hDd hE₂d)
    obtain ⟨f, g, rfl⟩ := sum_exists_sumCongr_of_inv hinv h
    refine ⟨g, Set.ext fun y ↦ ?_⟩
    have hmem : Sum.inr y ∈ (f.sumCongr g) '' (Sum.inl '' D ∪ Sum.inr '' E₁) ↔
        Sum.inr y ∈ Sum.inl '' D ∪ Sum.inr '' E₂ := Set.ext_iff.1 hh (Sum.inr y)
    simp only [mem_image, mem_union] at hmem ⊢
    constructor
    · rintro ⟨a, ha, rfl⟩
      rcases hmem.1 ⟨Sum.inr a, Or.inr ⟨a, ha, rfl⟩, rfl⟩ with ⟨x, _, hx⟩ | ⟨b, hb, hba⟩
      · exact absurd hx Sum.inl_ne_inr
      · exact Sum.inr_injective hba ▸ hb
    · intro hy
      obtain ⟨z, hz, hzy⟩ := hmem.2 (Or.inr ⟨y, hy, rfl⟩)
      rcases hz with ⟨x, _, rfl⟩ | ⟨a, ha, rfl⟩
      · exact absurd hzy Sum.inl_ne_inr
      · exact ⟨a, ha, Sum.inr_injective hzy⟩

end Table

omit [TopologicalSpace Y] in
/-- A sum with a non-separable left summand is (vacuously) countable dense homogeneous. -/
theorem sum_cdh_of_not_separable_left [TopologicalSpace Y] (hX : ¬SeparableSpace X) :
    CountableDenseHomogeneousSpace (X ⊕ Y) :=
  not_separable_countableDenseHomogeneous fun h ↦
    hX (separableSpace_sum_iff (α := X) (β := Y) |>.1 h).1

/-- A sum with a non-separable right summand is (vacuously) countable dense homogeneous. -/
theorem sum_cdh_of_not_separable_right (hY : ¬SeparableSpace Y) :
    CountableDenseHomogeneousSpace (X ⊕ Y) :=
  not_separable_countableDenseHomogeneous fun h ↦
    hY (separableSpace_sum_iff (α := X) (β := Y) |>.1 h).2

end TopologyByExample.HomeoGroups
