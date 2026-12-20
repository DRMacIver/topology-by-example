/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.Dispersion.Replacement
public import TopologyByExample.Slices.Dispersion.TailCover
import all TopologyByExample.Slices.Dispersion.BridgeCover
import Mathlib.Tactic.TypeStar

/-!
# Open refinements for point replacements

Star-finite refinements lift through a closed projection with compact fibres. At a
nonisolated site, strong paracompactness also forces compactness of the fibre.
For subparacompactness, a Gδ site lets us split the exterior into countably many
closed sets on which the projection is a closed embedding.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.Pilot

open Refinements

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- Strong paracompactness lifts through a closed continuous map with compact fibres. -/
theorem strong_of_compact_fibres {p : X → Y} (hp : Continuous p) (hcl : IsClosedMap p)
    (hk : ∀ y, IsCompact (p ⁻¹' {y})) (hy : StronglyParacompactSpace Y) :
    StronglyParacompactSpace X := by
  constructor
  intro U ho hc
  have finiteCover (y : Y) : ∃ A ⊆ U, A.Finite ∧ p ⁻¹' {y} ⊆ ⋃₀ A := by
    simp only [sUnion_eq_biUnion] at hc ⊢
    exact (hk y).elim_finite_subcover_image (c := fun u ↦ u) ho (hc ▸ subset_univ _)
  choose A ha hf hcov using finiteCover
  let W (y : Y) := (p '' (⋃₀ A y)ᶜ)ᶜ
  have hw (y : Y) : IsOpen (W y) :=
    (hcl _ (isOpen_sUnion (fun u hu ↦ ho u (ha y hu))).isClosed_compl).isOpen_compl
  have hwc : ⋃₀ range W = univ := by
    refine eq_univ_of_forall fun y ↦ mem_sUnion.mpr ⟨W y, mem_range_self y, ?_⟩
    rintro ⟨x, hx, h⟩
    exact hx (hcov y h)
  obtain ⟨V, hv, hs⟩ := hy.refineCover (range W) (by rintro _ ⟨y, rfl⟩; exact hw y) hwc
  have assign (v : V 0) : ∃ y, v.val ⊆ W y := by
    obtain ⟨_, ⟨y, rfl⟩, h⟩ := (hv 0).refines _ v.property
    exact ⟨y, h⟩
  choose y hy' using assign
  let pieces (v : V 0) := (fun u ↦ u ∩ p ⁻¹' v.val) '' A (y v)
  refine ⟨fun _ ↦ ⋃ v, pieces v, fun _ ↦ ⟨?_, ?_, ?_⟩, ?_⟩
  · intro t ht
    obtain ⟨v, u, hu, rfl⟩ := mem_iUnion.mp ht
    exact (ho u (ha _ hu)).inter (((hv 0).isOpen _ v.property).preimage hp)
  · refine eq_univ_of_forall fun x ↦ mem_sUnion.mpr ?_
    obtain ⟨t, ht, hx⟩ := member (hv 0).cover (p x)
    let v : V 0 := ⟨t, ht⟩
    have h : x ∈ ⋃₀ A (y v) := by
      by_contra hn
      exact hy' v hx ⟨x, hn, rfl⟩
    obtain ⟨u, hu, hxu⟩ := mem_sUnion.mp h
    exact ⟨_, mem_iUnion.mpr ⟨v, mem_image_of_mem _ hu⟩, hxu, hx⟩
  · intro t ht
    obtain ⟨v, u, hu, rfl⟩ := mem_iUnion.mp ht
    exact ⟨u, ha _ hu, inter_subset_left⟩
  · intro t ht
    obtain ⟨v, u, _, rfl⟩ := mem_iUnion.mp ht
    have hstar : {w : V 0 | (w.val ∩ v.val).Nonempty}.Finite := by
      refine ((hs v.val v.property).preimage
        (Subtype.val_injective (p := fun s ↦ s ∈ V 0)).injOn).subset ?_
      exact fun w hw ↦ ⟨w.property, hw⟩
    refine (hstar.biUnion (t := pieces) fun w _ ↦ (hf _).image _).subset ?_
    rintro s ⟨hs', x, hx, hx'⟩
    obtain ⟨w, a, ha', rfl⟩ := mem_iUnion.mp hs'
    exact mem_iUnion₂.mpr ⟨w, ⟨p x, hx.2, hx'.2⟩, mem_image_of_mem _ ha'⟩

private theorem extend_closed_cover [Nonempty X] {i : X → Y} (hi : IsClosedEmbedding i)
    {ι : Type*} (U : ι → Set X) (ho : ∀ j, IsOpen (U j)) (hc : ∀ x, ∃ j, x ∈ U j) :
    ∃ E : ι → Set Y, (∀ t ∈ range E, IsOpen t) ∧ ⋃₀ range E = univ ∧
      ∀ j, i ⁻¹' E j = U j := by
  let E (j : ι) := (i '' (U j)ᶜ)ᶜ
  have he (j : ι) : i ⁻¹' E j = U j := by
    simp only [E, preimage_compl, hi.injective.preimage_image, compl_compl]
  refine ⟨E, ?_, ?_, he⟩
  · rintro _ ⟨j, rfl⟩
    exact (hi.isClosedMap _ (ho j).isClosed_compl).isOpen_compl
  refine eq_univ_of_forall fun y ↦ mem_sUnion.mpr ?_
  by_cases h : y ∈ range i
  · obtain ⟨x, rfl⟩ := h
    obtain ⟨j, hx⟩ := hc x
    exact ⟨E j, mem_range_self j, show x ∈ i ⁻¹' E j by rw [he]; exact hx⟩
  obtain ⟨j, _⟩ := hc (Classical.choice inferInstance)
  exact ⟨E j, mem_range_self j, fun hm ↦ h (image_subset_range _ _ hm)⟩

/-- A closed subspace whose points have pairwise intersecting ambient neighbourhoods
is compact in a strongly paracompact space. -/
theorem compact_of_intersecting_neighbourhoods [Nonempty X] {i : X → Y}
    (hi : IsClosedEmbedding i)
    (hm : ∀ x y : X, ∀ U V, IsOpen U → IsOpen V → i x ∈ U → i y ∈ V → (U ∩ V).Nonempty)
    (h : StronglyParacompactSpace Y) : CompactSpace X := by
  classical
  constructor
  apply isCompact_of_finite_subcover
  intro ι U ho hc
  obtain ⟨E, he, hcov, ht⟩ := extend_closed_cover hi U ho
    (fun x ↦ mem_iUnion.mp (hc (mem_univ x)))
  obtain ⟨V, hv, hs⟩ := h.refineCover _ he hcov
  let a : X := Classical.choice inferInstance
  obtain ⟨w, hw, ha⟩ := member (hv 0).cover (i a)
  let S := {v ∈ V 0 | (v ∩ w).Nonempty}
  let : Fintype S := (hs w hw).fintype
  have assign (v : S) : ∃ j, v.val ⊆ E j := by
    obtain ⟨_, ⟨j, rfl⟩, hv'⟩ := (hv 0).refines _ v.property.1
    exact ⟨j, hv'⟩
  choose j hj using assign
  refine ⟨Finset.univ.image j, fun x _ ↦ mem_iUnion₂.mpr ?_⟩
  obtain ⟨v, hv', hx⟩ := member (hv 0).cover (i x)
  let t : S := ⟨v, hv', hm x a v w ((hv 0).isOpen _ hv') ((hv 0).isOpen _ hw) hx ha⟩
  refine ⟨j t, Finset.mem_image_of_mem _ (Finset.mem_univ t), ?_⟩
  rw [← ht]
  exact hj t hx

/-- Restrict open refinements to a closed subspace after extending its cover. -/
theorem subpara_of_closed_embedding {i : X → Y} (hi : IsClosedEmbedding i)
    (h : SubparacompactSpace Y) : SubparacompactSpace X := by
  constructor
  intro U ho hc
  cases isEmpty_or_nonempty X with
  | inl hX =>
    exact ⟨fun _ ↦ U, fun _ ↦ ⟨ho, hc, fun u hu ↦ ⟨u, hu, Subset.rfl⟩⟩, fun x ↦ isEmptyElim x⟩
  | inr hX =>
    obtain ⟨E, he, hcov, ht⟩ := extend_closed_cover hi (fun u : U ↦ u.val)
      (fun u ↦ ho _ u.property) (by
        intro x
        obtain ⟨u, hu, hx⟩ := member hc x
        exact ⟨⟨u, hu⟩, hx⟩)
    obtain ⟨V, hv, hs⟩ := h.refineCover _ he hcov
    refine ⟨fun n ↦ preimage i '' V n, fun n ↦ ⟨?_, ?_, ?_⟩, ?_⟩
    · rintro _ ⟨v, hv', rfl⟩
      exact ((hv n).isOpen v hv').preimage hi.continuous
    · rw [sUnion_image, ← preimage_sUnion, (hv n).cover, preimage_univ]
    · rintro _ ⟨v, hv', rfl⟩
      obtain ⟨_, ⟨u, rfl⟩, hsub⟩ := (hv n).refines v hv'
      exact ⟨u.val, u.property, (preimage_mono hsub).trans (ht u).subset⟩
    · intro x
      obtain ⟨n, hn⟩ := hs (i x)
      refine ⟨n, (hn.image (preimage i)).anti ?_⟩
      rintro _ ⟨⟨v, hv', rfl⟩, hx⟩
      exact ⟨v, ⟨hv', hx⟩, rfl⟩

namespace Replacement

variable {B : Type*} {F : B → Type*} [TopologicalSpace B] [∀ b, TopologicalSpace (F b)]
  [∀ b, Nonempty (F b)]

/-- Strong paracompactness descends along the projection using a section. -/
theorem strong_base (h : StronglyParacompactSpace (Replacement F)) :
    StronglyParacompactSpace B :=
  PilotBridge.restrict_strong
    (continuous_select (fun b ↦ Classical.choice (inferInstance : Nonempty (F b))))
    continuous_base (fun _ ↦ rfl) h

/-- Inserting one compact fibre preserves and reflects strong paracompactness. -/
theorem strong_iff (o : B) (outside : ∀ b, b ≠ o → Subsingleton (F b))
    (h : CompactSpace (F o)) :
    StronglyParacompactSpace (Replacement F) ↔ StronglyParacompactSpace B := by
  refine ⟨strong_base, fun hb ↦ strong_of_compact_fibres continuous_base closed_base ?_ hb⟩
  intro b
  have : CompactSpace (F b) := by
    rcases eq_or_ne b o with rfl | hn
    · exact h
    have := outside b hn
    infer_instance
  change IsCompact {x : Replacement F | x.base = b}
  rw [← range_mk]
  exact isCompact_range (continuous_mk _)

variable [T1Space B]

omit [∀ b, Nonempty (F b)] in
/-- The prescribed space over any closed point is a closed subspace. -/
theorem closedEmbedding_mk (o : B) : IsClosedEmbedding (mk (F := F) o) := by
  refine ⟨embedding_mk o, ?_⟩
  rw [range_mk]
  exact isClosed_singleton.preimage continuous_base

/-- Over a nonisolated site, every fibre of a strongly paracompact replacement
is compact. -/
theorem compact_fibre_of_strong (o : B) (hn : ¬ IsOpen ({o} : Set B))
    (h : StronglyParacompactSpace (Replacement F)) : CompactSpace (F o) := by
  refine compact_of_intersecting_neighbourhoods (closedEmbedding_mk o) ?_ h
  intro x y U V hu hv hx hy
  exact meet (x := mk o x) (y := mk o y) rfl hn hu hv hx hy

/-- A noncompact fibre at a nonisolated site obstructs strong paracompactness. -/
theorem not_strong (o : B) (hn : ¬ IsOpen ({o} : Set B)) (hk : ¬ CompactSpace (F o)) :
    ¬ StronglyParacompactSpace (Replacement F) :=
  fun h ↦ hk (compact_fibre_of_strong o hn h)

omit [T1Space B] in
/-- Subparacompactness descends to the base via a section. -/
theorem subpara_base (h : SubparacompactSpace (Replacement F)) : SubparacompactSpace B :=
  PilotBridge.restrict_subpara
    (continuous_select (fun b ↦ Classical.choice (inferInstance : Nonempty (F b))))
    continuous_base (fun _ ↦ rfl) h

omit [T1Space B] in
private theorem subpara_exterior (o : B) (outside : ∀ b, b ≠ o → Subsingleton (F b))
    (hb : SubparacompactSpace B) {U : Set B} (hu : IsOpen U) (ho : o ∈ U) :
    SubparacompactSpace ↥(base (F := F) ⁻¹' Uᶜ) := by
  have hc := hu.isClosed_compl.preimage (continuous_base (F := F))
  apply subpara_of_closed_embedding (i := base ∘ Subtype.val) _ hb
  refine IsClosedEmbedding.of_continuous_injective_isClosedMap
    (continuous_base.comp continuous_subtypeVal) ?_
    (closed_base.comp hc.isClosedEmbedding_subtypeVal.isClosedMap)
  rintro ⟨⟨b, x⟩, hx⟩ ⟨⟨a, y⟩, _⟩ (he : b = a)
  subst a
  have hn : b ≠ o := fun h ↦ hx (h.symm ▸ ho)
  exact Subtype.ext (congrArg (mk b) ((outside b hn).elim x y))

/-- Replacing a Gδ point preserves subparacompactness exactly when the base and
the inserted fibre are subparacompact. -/
theorem subpara_iff (o : B) (ho : IsGδ ({o} : Set B))
    (outside : ∀ b, b ≠ o → Subsingleton (F b)) :
    SubparacompactSpace (Replacement F) ↔ SubparacompactSpace B ∧
      SubparacompactSpace (F o) := by
  refine ⟨fun h ↦ ⟨subpara_base h, subpara_of_closed_embedding (closedEmbedding_mk o) h⟩, ?_⟩
  rintro ⟨hb, hf⟩
  obtain ⟨W, hw, he⟩ := ho.eq_iInter_nat
  let A : ℕ → Set (Replacement F)
    | 0 => range (mk o)
    | n + 1 => base ⁻¹' (W n)ᶜ
  have hc : ∀ n, IsClosed (A n)
    | 0 => (closedEmbedding_mk o).isClosed_range
    | n + 1 => (hw n).isClosed_compl.preimage continuous_base
  refine subparacompact_of_closed_cover (fun n ↦ (Subtype.val : A n → Replacement F))
    (fun n ↦ (hc n).isClosedEmbedding_subtypeVal) ?_ ?_
  · intro x
    by_cases h : x.base = o
    · refine ⟨0, ⟨x, ?_⟩, rfl⟩
      change x ∈ range (mk o)
      rw [range_mk]
      exact h
    have hn : x.base ∉ ⋂ n, W n := by rw [← he]; exact h
    obtain ⟨n, hn⟩ := not_forall.mp (mt mem_iInter.mpr hn)
    exact ⟨n + 1, ⟨x, hn⟩, rfl⟩
  rintro (_ | n)
  · exact (TopologyByExample.Homeomorph.subpara_iff
      (embedding_mk (F := F) o).toHomeomorph).mp hf
  · apply subpara_exterior o outside hb (hw n)
    exact mem_iInter.mp (he.subset (mem_singleton o)) n

end Replacement

end TopologyByExample.Pilot
