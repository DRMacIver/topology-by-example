/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Topology.Compactification.OnePoint.Basic
public import Mathlib.Topology.Separation.Regular

/-!
# Attaching compact blocks to a compact space

Let `B` be a compact Hausdorff space and let `g i : P i → B` be a family of continuous maps defined
on compact Hausdorff spaces. The disjoint union of `B` and the blocks `P i` is a compact Hausdorff
space, in which the blocks are clopen and a point `b` of `B` has the neighbourhoods consisting of an
open set `O` of `B` containing `b` together with the preimages of `O` in all but finitely many
blocks. It is realized as a closed subspace of the product of `B` and the one-point
compactification of the sum of the blocks.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.OpenProblems.Resolved.Attach

variable {B : Type} [TopologicalSpace B] {ι : Type} {P : ι → Type} [∀ i, TopologicalSpace (P i)]

/-- The union of `B` and the blocks, as a subset of a product. -/
def carrier (g : ∀ i, P i → B) : Set (B × OnePoint (Σ i, P i)) :=
  {z | ∀ i p, z.2 = ((⟨i, p⟩ : Σ i, P i) : OnePoint (Σ i, P i)) → g i p = z.1}

/-- The space obtained by attaching the blocks `P i` to `B` along the maps `g i`. -/
abbrev Space (g : ∀ i, P i → B) : Type := carrier g

variable (g : ∀ i, P i → B)

/-- The points of `B`. -/
def base (b : B) : Space g := ⟨(b, OnePoint.infty), fun _ _ h ↦ (OnePoint.infty_ne_coe _ h).elim⟩

/-- The points of the block `P i`. -/
def block (i : ι) (p : P i) : Space g :=
  ⟨(g i p, ((⟨i, p⟩ : Σ i, P i) : OnePoint (Σ i, P i))), fun j q h ↦ by
    have := OnePoint.coe_injective h
    cases this
    rfl⟩

/-- The projection to `B`. -/
def proj (z : Space g) : B := z.val.1

omit [TopologicalSpace B] [∀ i, TopologicalSpace (P i)] in
@[simp] theorem proj_base (b : B) : proj g (base g b) = b := rfl

omit [TopologicalSpace B] [∀ i, TopologicalSpace (P i)] in
@[simp] theorem proj_block (i : ι) (p : P i) : proj g (block g i p) = g i p := rfl

omit [TopologicalSpace B] [∀ i, TopologicalSpace (P i)] in
theorem cases (z : Space g) : (∃ b, z = base g b) ∨ ∃ i p, z = block g i p := by
  obtain ⟨⟨b, q⟩, hz⟩ := z
  induction q using OnePoint.rec with
  | infty => exact Or.inl ⟨b, rfl⟩
  | coe p =>
    obtain ⟨i, p⟩ := p
    have : g i p = b := hz i p rfl
    subst this
    exact Or.inr ⟨i, p, rfl⟩

omit [TopologicalSpace B] [∀ i, TopologicalSpace (P i)] in
theorem base_injective : Function.Injective (base g) := fun _ _ h ↦ congrArg (proj g) h

omit [TopologicalSpace B] [∀ i, TopologicalSpace (P i)] in
theorem block_injective (i : ι) : Function.Injective (block g i) := fun p q h ↦ by
  have h1 := OnePoint.coe_injective (congrArg (fun z : Space g ↦ z.val.2) h)
  cases h1
  rfl

omit [TopologicalSpace B] [∀ i, TopologicalSpace (P i)] in
theorem block_ne_base (i : ι) (p : P i) (b : B) : block g i p ≠ base g b := fun h ↦
  OnePoint.coe_ne_infty _ (congrArg (fun z : Space g ↦ z.val.2) h)

omit [TopologicalSpace B] [∀ i, TopologicalSpace (P i)] in
theorem block_index {i j : ι} {p : P i} {q : P j} (h : block g i p = block g j q) : i = j :=
  congrArg Sigma.fst (OnePoint.coe_injective (congrArg (fun z : Space g ↦ z.val.2) h))

theorem continuous_proj : Continuous (proj g) := continuous_subtypeVal.fst

theorem continuous_base : Continuous (base g) :=
  (continuous_id.prodMk continuous_const).subtype_mk _

variable {g}

theorem continuous_block (hg : ∀ i, Continuous (g i)) (i : ι) : Continuous (block g i) :=
  ((hg i).prodMk (OnePoint.continuous_coe.comp continuous_sigmaMk)).subtype_mk _

theorem isOpenMap_block (i : ι) : IsOpenMap (block g i) := by
  intro O hO
  have h : IsOpen (((↑) : (Σ i, P i) → OnePoint (Σ i, P i)) '' (Sigma.mk i '' O)) :=
    OnePoint.isOpenEmbedding_coe.isOpenMap _ (isOpenMap_sigmaMk _ hO)
  have hs : Continuous fun z : Space g ↦ z.val.2 := continuous_subtypeVal.snd
  convert h.preimage hs using 1
  ext z
  constructor
  · rintro ⟨p, hp, rfl⟩
    exact mem_image_of_mem _ (mem_image_of_mem _ hp)
  · rintro ⟨_, ⟨p, hp, rfl⟩, h⟩
    refine ⟨p, hp, Subtype.ext (Prod.ext ?_ h)⟩
    exact z.property i p h.symm

theorem isOpenEmbedding_block (hg : ∀ i, Continuous (g i)) (i : ι) : IsOpenEmbedding (block g i) :=
  .of_continuous_injective_isOpenMap (continuous_block hg i) (block_injective g i)
    (isOpenMap_block i)

theorem isClosed_carrier [T2Space B] (hg : ∀ i, Continuous (g i)) : IsClosed (carrier g) := by
  have h : carrier g = ⋂ i, {z | ∀ p, z.2 = ((⟨i, p⟩ : Σ i, P i) : OnePoint (Σ i, P i)) →
      g i p = z.1} := by
    ext z
    simp [carrier]
  rw [← isOpen_compl_iff]
  let D : Set (B × (Σ i, P i)) := {z | g z.2.1 z.2.2 ≠ z.1}
  have hc : Continuous fun z : Σ i, P i ↦ g z.1 z.2 := continuous_sigma hg
  have hD : IsOpen D := isOpen_ne_fun (hc.comp continuous_snd) continuous_fst
  have hm : IsOpenMap (Prod.map id ((↑) : (Σ i, P i) → OnePoint (Σ i, P i)) :
      B × (Σ i, P i) → _) := IsOpenMap.id.prodMap OnePoint.isOpenEmbedding_coe.isOpenMap
  convert hm D hD using 1
  ext ⟨b, q⟩
  constructor
  · intro hz
    change ¬ ∀ i p, q = _ → g i p = b at hz
    push Not at hz
    obtain ⟨i, p, rfl, hz⟩ := hz
    exact ⟨(b, ⟨i, p⟩), hz, rfl⟩
  · rintro ⟨⟨b', ⟨i, p⟩⟩, hz, h⟩ h'
    obtain ⟨rfl, rfl⟩ := Prod.ext_iff.1 h
    exact hz (h' i p rfl)

section Compact

variable [CompactSpace B] [T2Space B] [∀ i, CompactSpace (P i)] [∀ i, T2Space (P i)]

omit [∀ i, CompactSpace (P i)] [∀ i, T2Space (P i)] in
theorem compactSpace (hg : ∀ i, Continuous (g i)) : CompactSpace (Space g) :=
  isCompact_iff_compactSpace.1 (isClosed_carrier hg).isCompact

omit [CompactSpace B] in
theorem t2Space : T2Space (Space g) := by
  have : WeaklyLocallyCompactSpace (Σ i, P i) := by
    refine ⟨fun z ↦ ⟨range (Sigma.mk z.1), isCompact_range continuous_sigmaMk,
      isOpen_range_sigmaMk.mem_nhds ⟨z.2, rfl⟩⟩⟩
  infer_instance

attribute [instance] t2Space

theorem isClosedEmbedding_base : IsClosedEmbedding (base g) :=
  (continuous_base g).isClosedEmbedding (base_injective g)

omit [CompactSpace B] in
theorem isClosedEmbedding_block (hg : ∀ i, Continuous (g i)) (i : ι) :
    IsClosedEmbedding (block g i) :=
  (continuous_block hg i).isClosedEmbedding (block_injective g i)

omit [CompactSpace B] in
theorem isClopen_range_block (hg : ∀ i, Continuous (g i)) (i : ι) :
    IsClopen (range (block g i)) :=
  ⟨(isClosedEmbedding_block hg i).isClosed_range, (isOpenEmbedding_block hg i).isOpen_range⟩

omit [CompactSpace B] [T2Space B] [∀ i, CompactSpace (P i)] [∀ i, T2Space (P i)] in
/-- Basic neighbourhoods of the points of `B`. -/
theorem exists_nhds {G : Set (Space g)} (hG : IsOpen G) {b : B} (hb : base g b ∈ G) :
    ∃ (O : Set B) (E : Finset ι), IsOpen O ∧ b ∈ O ∧ (∀ c ∈ O, base g c ∈ G) ∧
      ∀ i ∉ E, ∀ p, g i p ∈ O → block g i p ∈ G := by
  classical
  obtain ⟨G', hG', rfl⟩ := isOpen_induced_iff.1 hG
  obtain ⟨O, T, hO, hT, hbO, hT', hOT⟩ := isOpen_prod_iff.1 hG' b OnePoint.infty hb
  have hK := ((OnePoint.isOpen_iff_of_mem hT').1 hT).2
  obtain ⟨E, hE⟩ := hK.elim_finite_subcover (fun i ↦ range (Sigma.mk i))
    (fun i ↦ isOpen_range_sigmaMk) fun z _ ↦ mem_iUnion.2 ⟨z.1, z.2, rfl⟩
  refine ⟨O, E, hO, hbO, fun c hc ↦ hOT ⟨hc, hT'⟩, fun i hi p hp ↦ hOT ⟨hp, ?_⟩⟩
  by_contra h
  obtain ⟨j, hj, q, hq⟩ := mem_iUnion₂.1 (hE (show (⟨i, p⟩ : Σ i, P i) ∈ _ from h))
  cases hq
  exact hi hj

omit [CompactSpace B] in
/-- The open sets of the space. -/
theorem isOpen_iff (hg : ∀ i, Continuous (g i)) {G : Set (Space g)} :
    IsOpen G ↔ (∀ i, IsOpen (block g i ⁻¹' G)) ∧ ∀ b, base g b ∈ G →
      ∃ (O : Set B) (E : Finset ι), IsOpen O ∧ b ∈ O ∧ (∀ c ∈ O, base g c ∈ G) ∧
        ∀ i ∉ E, ∀ p, g i p ∈ O → block g i p ∈ G := by
  constructor
  · exact fun h ↦ ⟨fun i ↦ h.preimage (continuous_block hg i), fun b hb ↦ exists_nhds h hb⟩
  rintro ⟨h1, h2⟩
  refine isOpen_iff_mem_nhds.2 fun z hz ↦ ?_
  rcases cases g z with ⟨b, rfl⟩ | ⟨i, p, rfl⟩
  · obtain ⟨O, E, hO, hbO, hOG, hE⟩ := h2 b hz
    have hC : IsClosed (⋃ i ∈ E, range (block g i)) :=
      isClosed_biUnion_finset fun i _ ↦ (isClopen_range_block hg i).1
    refine Filter.mem_of_superset (((hO.preimage (continuous_proj g)).sdiff hC).mem_nhds
      ⟨hbO, fun h ↦ ?_⟩) ?_
    · obtain ⟨i, -, p, hp⟩ := mem_iUnion₂.1 h
      exact block_ne_base g i p b hp
    · rintro z ⟨hzO, hz⟩
      rcases cases g z with ⟨c, rfl⟩ | ⟨i, p, rfl⟩
      · exact hOG c hzO
      · exact hE i (fun hi ↦ hz (mem_biUnion hi ⟨p, rfl⟩)) p hzO
  · refine Filter.mem_of_superset ((isOpenMap_block i _ (h1 i)).mem_nhds ⟨p, hz, rfl⟩) ?_
    exact image_preimage_subset _ _

omit [T2Space B] [∀ i, CompactSpace (P i)] [∀ i, T2Space (P i)] in
/-- A neighbourhood of a closed subset of `B` contains a neighbourhood which is uniform for all but
finitely many blocks. -/
theorem exists_uniform_nhds {G : Set (Space g)} (hG : IsOpen G) {K : Set B} (hK : IsClosed K)
    (hKG : ∀ b ∈ K, base g b ∈ G) :
    ∃ (O : Set B) (E : Finset ι), IsOpen O ∧ K ⊆ O ∧ (∀ c ∈ O, base g c ∈ G) ∧
      ∀ i ∉ E, ∀ p, g i p ∈ O → block g i p ∈ G := by
  classical
  refine hK.isCompact.induction_on (p := fun K ↦ ∃ (O : Set B) (E : Finset ι), IsOpen O ∧ K ⊆ O ∧
    (∀ c ∈ O, base g c ∈ G) ∧ ∀ i ∉ E, ∀ p, g i p ∈ O → block g i p ∈ G) ?_ ?_ ?_ ?_
  · exact ⟨∅, ∅, isOpen_empty, Subset.rfl, by simp, by simp⟩
  · rintro s t hst ⟨O, E, hO, htO, h⟩
    exact ⟨O, E, hO, hst.trans htO, h⟩
  · rintro s t ⟨O, E, hO, hs, h1, h2⟩ ⟨O', E', hO', ht, h1', h2'⟩
    refine ⟨O ∪ O', E ∪ E', hO.union hO', union_subset_union hs ht,
      fun c hc ↦ hc.elim (h1 c) (h1' c), fun i hi p hp ↦ ?_⟩
    rw [Finset.mem_union, not_or] at hi
    exact hp.elim (h2 i hi.1 p) (h2' i hi.2 p)
  · intro b hb
    obtain ⟨O, E, hO, hbO, h⟩ := exists_nhds hG (hKG b hb)
    exact ⟨O, mem_nhdsWithin_of_mem_nhds (hO.mem_nhds hbO), O, E, hO, Subset.rfl, h⟩

omit [T2Space B] [∀ i, CompactSpace (P i)] [∀ i, T2Space (P i)] in
/-- An open set containing `B` contains all but finitely many blocks. -/
theorem exists_finset_of_base_subset {G : Set (Space g)} (hG : IsOpen G)
    (h : ∀ b, base g b ∈ G) : ∃ E : Finset ι, ∀ i ∉ E, ∀ p, block g i p ∈ G := by
  obtain ⟨O, E, -, hO, -, hE⟩ := exists_uniform_nhds hG isClosed_univ fun b _ ↦ h b
  exact ⟨E, fun i hi p ↦ hE i hi p (hO (mem_univ _))⟩

end Compact

end TopologyByExample.OpenProblems.Resolved.Attach
