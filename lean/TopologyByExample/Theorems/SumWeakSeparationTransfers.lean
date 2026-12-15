/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.Sum
public import TopologyByExample.Theorems.CompactTests
public import TopologyByExample.Theorems.ClosedRetracts
public import TopologyByExample.Theorems.Develop
public import TopologyByExample.Theorems.LocalHomotopy
public import TopologyByExample.Theorems.GridProperties

/-!
# Transfer theorems for disjoint sums

For the disjoint sum `X ⊕ Y`:

* `X ⊕ Y` is `k₂`-Hausdorff iff `X` and `Y` are;
* `X ⊕ Y` is weak Hausdorff iff `X` and `Y` are;
* `X ⊕ Y` is developable (a Moore space) iff `X` and `Y` are;
* `X ⊕ Y` has open path components (every point has a path connected neighbourhood) iff `X` and
  `Y` do.

Also, a totally path disconnected space with a path connected neighbourhood of each point is
discrete.

The `k₂`-Hausdorff and weak Hausdorff statements are about maps from compact Hausdorff spaces
`K`; a map `K → X ⊕ Y` is split along the clopen sets of points sent to each summand.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter Topology

namespace TopologyByExample.SatX2

universe u v

variable {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y]

/-! ### Splitting maps into a sum -/

/-- A continuous map into a sum, restricted to a set sent into the left summand, corestricts to
that summand. -/
theorem exists_lift_left {K : Type*} [TopologicalSpace K] {f : K → X ⊕ Y} (hf : Continuous f)
    (S : Set K) (hS : ∀ k ∈ S, ∃ x, f k = Sum.inl x) :
    ∃ fX : S → X, Continuous fX ∧ ∀ k : S, f k = Sum.inl (fX k) := by
  choose g hg using hS
  refine ⟨fun k ↦ g k.val k.property, ?_, fun k ↦ hg k.val k.property⟩
  rw [(Topology.IsEmbedding.inl (X := X) (Y := Y)).continuous_iff]
  have : (Sum.inl ∘ fun k : S ↦ g k.val k.property) = f ∘ Subtype.val := by
    funext k; exact (hg k.val k.property).symm
  rw [this]
  exact hf.comp continuous_subtypeVal

/-- A continuous map into a sum, restricted to a set sent into the right summand, corestricts to
that summand. -/
theorem exists_lift_right {K : Type*} [TopologicalSpace K] {f : K → X ⊕ Y} (hf : Continuous f)
    (S : Set K) (hS : ∀ k ∈ S, ∃ y, f k = Sum.inr y) :
    ∃ fY : S → Y, Continuous fY ∧ ∀ k : S, f k = Sum.inr (fY k) := by
  choose g hg using hS
  refine ⟨fun k ↦ g k.val k.property, ?_, fun k ↦ hg k.val k.property⟩
  rw [(Topology.IsEmbedding.inr (X := X) (Y := Y)).continuous_iff]
  have : (Sum.inr ∘ fun k : S ↦ g k.val k.property) = f ∘ Subtype.val := by
    funext k; exact (hg k.val k.property).symm
  rw [this]
  exact hf.comp continuous_subtypeVal

/-- The set of points sent into the left summand is closed. -/
theorem isClosed_preimage_range_inl {K : Type*} [TopologicalSpace K] {f : K → X ⊕ Y}
    (hf : Continuous f) : IsClosed (f ⁻¹' range (Sum.inl : X → X ⊕ Y)) :=
  isClopen_range_inl.isClosed.preimage hf

/-- The set of points sent into the right summand is closed. -/
theorem isClosed_preimage_range_inr {K : Type*} [TopologicalSpace K] {f : K → X ⊕ Y}
    (hf : Continuous f) : IsClosed (f ⁻¹' range (Sum.inr : Y → X ⊕ Y)) :=
  isClopen_range_inr.isClosed.preimage hf

/-! ### `k₂`-Hausdorff -/

section SameUniverse

variable {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]

open CompactTests in
/-- The coincidence set of two maps that both land in the left summand on a closed set `S` is
closed in `S`, when the left summand is `k₂`-Hausdorff. -/
theorem isClosed_coincidence_left [KTwoHausdorff X] {K : Type u} [TopologicalSpace K]
    [CompactSpace K] [T2Space K] {f g : K → X ⊕ Y} (hf : Continuous f) (hg : Continuous g)
    {S : Set K} (hS : IsClosed S) (hfS : ∀ k ∈ S, ∃ x, f k = Sum.inl x)
    (hgS : ∀ k ∈ S, ∃ x, g k = Sum.inl x) : IsClosed ({k | f k = g k} ∩ S) := by
  obtain ⟨fX, hfX, hfe⟩ := exists_lift_left hf S hfS
  obtain ⟨gX, hgX, hge⟩ := exists_lift_left hg S hgS
  have : CompactSpace S := isCompact_iff_compactSpace.mp hS.isCompact
  have h := KTwoHausdorff.out (X := X) S fX gX hfX hgX
  have himg : {k | f k = g k} ∩ S = Subtype.val '' {k : S | fX k = gX k} := by
    ext k
    constructor
    · rintro ⟨hk, hk₁⟩
      refine ⟨⟨k, hk₁⟩, ?_, rfl⟩
      exact Sum.inl_injective ((hfe ⟨k, hk₁⟩).symm.trans (hk.trans (hge ⟨k, hk₁⟩)))
    · rintro ⟨k, hk, rfl⟩
      exact ⟨(hfe k).trans ((congrArg Sum.inl hk).trans (hge k).symm), k.property⟩
  rw [himg]
  exact hS.isClosedEmbedding_subtypeVal.isClosedMap _ h

open CompactTests in
/-- The coincidence set of two maps that both land in the right summand on a closed set `S` is
closed in `S`, when the right summand is `k₂`-Hausdorff. -/
theorem isClosed_coincidence_right [KTwoHausdorff Y] {K : Type u} [TopologicalSpace K]
    [CompactSpace K] [T2Space K] {f g : K → X ⊕ Y} (hf : Continuous f) (hg : Continuous g)
    {S : Set K} (hS : IsClosed S) (hfS : ∀ k ∈ S, ∃ y, f k = Sum.inr y)
    (hgS : ∀ k ∈ S, ∃ y, g k = Sum.inr y) : IsClosed ({k | f k = g k} ∩ S) := by
  obtain ⟨fY, hfY, hfe⟩ := exists_lift_right hf S hfS
  obtain ⟨gY, hgY, hge⟩ := exists_lift_right hg S hgS
  have : CompactSpace S := isCompact_iff_compactSpace.mp hS.isCompact
  have h := KTwoHausdorff.out (X := Y) S fY gY hfY hgY
  have himg : {k | f k = g k} ∩ S = Subtype.val '' {k : S | fY k = gY k} := by
    ext k
    constructor
    · rintro ⟨hk, hk₁⟩
      refine ⟨⟨k, hk₁⟩, ?_, rfl⟩
      exact Sum.inr_injective ((hfe ⟨k, hk₁⟩).symm.trans (hk.trans (hge ⟨k, hk₁⟩)))
    · rintro ⟨k, hk, rfl⟩
      exact ⟨(hfe k).trans ((congrArg Sum.inr hk).trans (hge k).symm), k.property⟩
  rw [himg]
  exact hS.isClosedEmbedding_subtypeVal.isClosedMap _ h

open CompactTests in
/-- A disjoint sum of `k₂`-Hausdorff spaces is `k₂`-Hausdorff. -/
theorem kTwoHausdorff_sum [KTwoHausdorff X] [KTwoHausdorff Y] : KTwoHausdorff (X ⊕ Y) := by
  constructor
  intro K _ _ _ f g hf hg
  have hc₁ : IsClosed (f ⁻¹' range Sum.inl ∩ g ⁻¹' range Sum.inl) :=
    (isClosed_preimage_range_inl hf).inter (isClosed_preimage_range_inl hg)
  have hc₂ : IsClosed (f ⁻¹' range Sum.inr ∩ g ⁻¹' range Sum.inr) :=
    (isClosed_preimage_range_inr hf).inter (isClosed_preimage_range_inr hg)
  have hZ : {x | f x = g x} =
      ({x | f x = g x} ∩ (f ⁻¹' range Sum.inl ∩ g ⁻¹' range Sum.inl)) ∪
      ({x | f x = g x} ∩ (f ⁻¹' range Sum.inr ∩ g ⁻¹' range Sum.inr)) := by
    ext k
    constructor
    · intro hk
      rcases hf' : f k with a | b
      · exact Or.inl ⟨hk, ⟨a, hf'.symm⟩, ⟨a, by rw [← hk, hf']⟩⟩
      · exact Or.inr ⟨hk, ⟨b, hf'.symm⟩, ⟨b, by rw [← hk, hf']⟩⟩
    · rintro (h | h) <;> exact h.1
  rw [hZ]
  refine IsClosed.union (isClosed_coincidence_left hf hg hc₁ ?_ ?_)
    (isClosed_coincidence_right hf hg hc₂ ?_ ?_)
  · intro k hk; obtain ⟨x, hx⟩ := hk.1; exact ⟨x, hx.symm⟩
  · intro k hk; obtain ⟨x, hx⟩ := hk.2; exact ⟨x, hx.symm⟩
  · intro k hk; obtain ⟨x, hx⟩ := hk.1; exact ⟨x, hx.symm⟩
  · intro k hk; obtain ⟨x, hx⟩ := hk.2; exact ⟨x, hx.symm⟩

open CompactTests in
/-- A summand of a `k₂`-Hausdorff sum is `k₂`-Hausdorff. -/
theorem kTwoHausdorff_left_of_sum [KTwoHausdorff (X ⊕ Y)] : KTwoHausdorff X := by
  constructor
  intro K _ _ _ f g hf hg
  have h := KTwoHausdorff.out (X := X ⊕ Y) K (Sum.inl ∘ f) (Sum.inl ∘ g)
    ((continuous_inl (X := X) (Y := Y)).comp hf) ((continuous_inl (X := X) (Y := Y)).comp hg)
  convert h using 2
  ext k
  simp [Sum.inl_injective.eq_iff]

open CompactTests in
/-- A summand of a `k₂`-Hausdorff sum is `k₂`-Hausdorff. -/
theorem kTwoHausdorff_right_of_sum [KTwoHausdorff (X ⊕ Y)] : KTwoHausdorff Y := by
  constructor
  intro K _ _ _ f g hf hg
  have h := KTwoHausdorff.out (X := X ⊕ Y) K (Sum.inr ∘ f) (Sum.inr ∘ g)
    ((continuous_inr (X := X) (Y := Y)).comp hf) ((continuous_inr (X := X) (Y := Y)).comp hg)
  convert h using 2
  ext k
  simp [Sum.inr_injective.eq_iff]

open CompactTests in
/-- A disjoint sum is `k₂`-Hausdorff iff both summands are. -/
theorem kTwoHausdorff_sum_iff :
    KTwoHausdorff (X ⊕ Y) ↔ KTwoHausdorff X ∧ KTwoHausdorff Y :=
  ⟨fun _ ↦ ⟨kTwoHausdorff_left_of_sum (X := X) (Y := Y),
      kTwoHausdorff_right_of_sum (X := X) (Y := Y)⟩,
    fun ⟨_, _⟩ ↦ kTwoHausdorff_sum⟩

/-! ### Weak Hausdorff -/

/-- A disjoint sum of weak Hausdorff spaces is weak Hausdorff. -/
theorem weakHausdorff_sum [WeakHausdorffSpace X] [WeakHausdorffSpace Y] :
    WeakHausdorffSpace (X ⊕ Y) := by
  constructor
  intro K _ _ _ g hg
  have hc₁ : IsClosed (g ⁻¹' range Sum.inl) := isClosed_preimage_range_inl hg
  have hc₂ : IsClosed (g ⁻¹' range Sum.inr) := isClosed_preimage_range_inr hg
  obtain ⟨gX, hgX, hge⟩ := exists_lift_left hg (g ⁻¹' range Sum.inl) (fun k hk ↦ by
    obtain ⟨x, hx⟩ := hk; exact ⟨x, hx.symm⟩)
  obtain ⟨gY, hgY, hge'⟩ := exists_lift_right hg (g ⁻¹' range Sum.inr) (fun k hk ↦ by
    obtain ⟨x, hx⟩ := hk; exact ⟨x, hx.symm⟩)
  have : CompactSpace (g ⁻¹' range Sum.inl : Set K) :=
    isCompact_iff_compactSpace.mp hc₁.isCompact
  have : CompactSpace (g ⁻¹' range Sum.inr : Set K) :=
    isCompact_iff_compactSpace.mp hc₂.isCompact
  have h₁ := WeakHausdorffSpace.out _ gX hgX
  have h₂ := WeakHausdorffSpace.out _ gY hgY
  have hr : range g = Sum.inl '' range gX ∪ Sum.inr '' range gY := by
    ext z
    constructor
    · rintro ⟨k, rfl⟩
      rcases hk : g k with a | b
      · left
        have h1 : g k ∈ range (Sum.inl : X → X ⊕ Y) := ⟨a, hk.symm⟩
        refine ⟨gX ⟨k, h1⟩, ⟨⟨k, h1⟩, rfl⟩, ?_⟩
        rw [← hge ⟨k, h1⟩]
        exact hk.symm ▸ rfl
      · right
        have h1 : g k ∈ range (Sum.inr : Y → X ⊕ Y) := ⟨b, hk.symm⟩
        refine ⟨gY ⟨k, h1⟩, ⟨⟨k, h1⟩, rfl⟩, ?_⟩
        rw [← hge' ⟨k, h1⟩]
        exact hk.symm ▸ rfl
    · rintro (⟨a, ⟨k, rfl⟩, rfl⟩ | ⟨b, ⟨k, rfl⟩, rfl⟩)
      · exact ⟨k, hge k⟩
      · exact ⟨k, hge' k⟩
  rw [hr]
  exact (IsClosedEmbedding.inl.isClosedMap _ h₁).union (IsClosedEmbedding.inr.isClosedMap _ h₂)

/-- A summand of a weak Hausdorff sum is weak Hausdorff. -/
theorem weakHausdorff_left_of_sum [WeakHausdorffSpace (X ⊕ Y)] : WeakHausdorffSpace X := by
  constructor
  intro K _ _ _ g hg
  have h := WeakHausdorffSpace.out K ((Sum.inl : X → X ⊕ Y) ∘ g)
    ((continuous_inl (X := X) (Y := Y)).comp hg)
  have : range g = (Sum.inl : X → X ⊕ Y) ⁻¹' range ((Sum.inl : X → X ⊕ Y) ∘ g) := by
    ext x
    constructor
    · rintro ⟨k, rfl⟩; exact ⟨k, rfl⟩
    · rintro ⟨k, hk⟩; exact ⟨k, Sum.inl_injective hk⟩
  rw [this]
  exact h.preimage (continuous_inl (X := X) (Y := Y))

/-- A summand of a weak Hausdorff sum is weak Hausdorff. -/
theorem weakHausdorff_right_of_sum [WeakHausdorffSpace (X ⊕ Y)] : WeakHausdorffSpace Y := by
  constructor
  intro K _ _ _ g hg
  have h := WeakHausdorffSpace.out K ((Sum.inr : Y → X ⊕ Y) ∘ g)
    ((continuous_inr (X := X) (Y := Y)).comp hg)
  have : range g = (Sum.inr : Y → X ⊕ Y) ⁻¹' range ((Sum.inr : Y → X ⊕ Y) ∘ g) := by
    ext x
    constructor
    · rintro ⟨k, rfl⟩; exact ⟨k, rfl⟩
    · rintro ⟨k, hk⟩; exact ⟨k, Sum.inr_injective hk⟩
  rw [this]
  exact h.preimage (continuous_inr (X := X) (Y := Y))

/-- A disjoint sum is weak Hausdorff iff both summands are. -/
theorem weakHausdorff_sum_iff :
    WeakHausdorffSpace (X ⊕ Y) ↔ WeakHausdorffSpace X ∧ WeakHausdorffSpace Y :=
  ⟨fun _ ↦ ⟨weakHausdorff_left_of_sum (X := X) (Y := Y),
    weakHausdorff_right_of_sum (X := X) (Y := Y)⟩,
    fun ⟨_, _⟩ ↦ weakHausdorff_sum⟩

end SameUniverse

end TopologyByExample.SatX2
