/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.Wip.Conj5SeparatorPacking
public import TopologyByExample.Theorems.ConnectedCuts.Conj5ClosedCoreObstruction

/-!
# Compact sets meeting every countable dispersion set

In a Polish biconnected space, a compact set meeting every countable
dispersion set contains a point that belongs to all of them. There is at
most one such point. Deleting it from a candidate for Lipham's question
if it exists gives a candidate with the following hereditary property.
In every subspace, for each compact set there is a
countable dispersion set of that subspace disjoint from the compact set.

The least component closure argument gives a connected Polish subspace
which stays connected after countable deletions off the compact set.
This property passes to its closure by density. In the closure the compact
set must meet every countable closed separator, so the compact transversal
theorem gives a single point protecting the closure from countable deletions.
Two countable sets meeting all countable dispersion sets must intersect.
Otherwise one could remove each from the other witness and apply the
Polish intersection theorem. This gives uniqueness for singletons.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.Conj5CompactDispersion

open Conj5ClosedCoreObstruction Conj5IntersectionDispersion Conj5OrderedCuts

variable {X : Type*} [TopologicalSpace X] [PolishSpace X] [BiconnectedSpace X]

/-- A point that belongs to every countable dispersion set. -/
def Required (p : X) : Prop :=
  ∀ D : Set X, D.Countable → IsTotallyDisconnected Dᶜ → p ∈ D

omit [PolishSpace X] [BiconnectedSpace X] [TopologicalSpace X] in
private theorem image_compl {Y B : Set X} :
    (Subtype.val : Y → X) '' (Subtype.val ⁻¹' B)ᶜ = Y \ B := by
  rw [← preimage_compl, image_preimage_eq_inter_range, Subtype.range_coe,
    inter_comm, sdiff_eq]

omit [PolishSpace X] [BiconnectedSpace X] in
private theorem closure_diff {Y : Set X} [PolishSpace Y] (hc : IsPreconnected Y)
    (hn : Y.Nontrivial) {B : Set X} (hb : B.Countable) :
    closure (Y \ B) = closure Y := by
  let : PreconnectedSpace Y := isPreconnected_iff_preconnectedSpace.mp hc
  let : Nontrivial Y := hn.coe_sort
  have hd := dense_compl_of_countable (hb.preimage (f := (Subtype.val : Y → X))
    Subtype.val_injective)
  refine Subset.antisymm (closure_mono sdiff_subset) (closure_minimal ?_ isClosed_closure)
  intro x hx
  have hm := hd (⟨x, hx⟩ : Y)
  rw [IsInducing.subtypeVal.closure_eq_preimage_closure_image, image_compl] at hm
  exact hm

/-- When no countable dispersion set misses K, there is a nontrivial closed
connected subspace which stays connected after any countable deletion off K. -/
theorem exists_closed_robust {K : Set X}
    (hh : ∀ D : Set X, D.Countable → IsTotallyDisconnected Dᶜ → (D ∩ K).Nonempty) :
    ∃ Z : Set X, IsClosed Z ∧ IsPreconnected Z ∧ Z.Nontrivial ∧
      ∀ B : Set X, B.Countable → Disjoint B K → IsPreconnected (Z \ B) := by
  have hno (A : Set X) (ha : A ⊆ Kᶜ) (hac : A.Countable) : ¬IsTotallyDisconnected Aᶜ := by
    intro ht
    obtain ⟨_, hx, hxk⟩ := hh A hac ht
    exact ha hx hxk
  obtain ⟨Y, hg, hc, hn, hrob⟩ := exists_robust_subspace Kᶜ hno
  let : PolishSpace Y := hg.polishSpace
  refine ⟨closure Y, isClosed_closure, hc.closure, hn.mono subset_closure, ?_⟩
  intro B hb hd
  have h := (hrob B (fun _ hx ↦ disjoint_left.mp hd hx) hb).1
  apply h.subset_closure (sdiff_subset_sdiff_left subset_closure)
  rw [closure_diff hc hn hb]
  exact sdiff_subset

omit [PolishSpace X] [BiconnectedSpace X] in
private theorem hits_in_subspace {K Z : Set X}
    (hr : ∀ B : Set X, B.Countable → Disjoint B K → IsPreconnected (Z \ B))
    (R : Set Z) (hR : ClosedSeparator R) (hc : R.Countable) :
    (R ∩ Subtype.val ⁻¹' K).Nonempty := by
  by_contra hm
  have hd : Disjoint (Subtype.val '' R) K := by
    apply disjoint_left.mpr
    rintro _ ⟨z, hz, rfl⟩ hzk
    exact hm ⟨z, hz, hzk⟩
  have hp : IsPreconnected Rᶜ := by
    rw [← IsInducing.subtypeVal.isPreconnected_image,
      image_compl_eq_range_sdiff_image Subtype.val_injective, Subtype.range_coe]
    exact hr _ (hc.image _) hd
  obtain ⟨_, U, V, hu, hv, hd, ⟨x, hx⟩, ⟨y, hy⟩, he⟩ := hR
  rw [← he] at hp
  rcases hp.subset_or_subset hu hv hd Subset.rfl with h | h
  · exact disjoint_left.mp hd (h (.inr hy)) hy
  · exact disjoint_left.mp hd hx (h (.inl hx))

/-- A compact set meeting all countable dispersion sets contains a point with
a closed connected witness surviving countable deletions that miss the point. -/
theorem exists_point_witness {K : Set X} (hk : IsCompact K)
    (hh : ∀ D : Set X, D.Countable → IsTotallyDisconnected Dᶜ → (D ∩ K).Nonempty) :
    ∃ p ∈ K, ∃ Z : Set X, IsClosed Z ∧ IsPreconnected Z ∧ Z.Nontrivial ∧ p ∈ Z ∧
      ∀ B : Set X, B.Countable → p ∉ B → IsPreconnected (Z \ B) ∧ (Z \ B).Nontrivial := by
  obtain ⟨Z, hz, hc, hn, hr⟩ := exists_closed_robust hh
  let : Nontrivial Z := hn.coe_sort
  let : BiconnectedSpace Z := biconnectedSpace_of_isPreconnected hc
  let : PolishSpace Z := hz.isGδ.polishSpace
  obtain ⟨p, hp, hhit⟩ := compact_transversal
    (hz.isClosedEmbedding_subtypeVal.isCompact_preimage hk) (hits_in_subspace hr)
  refine ⟨p.val, hp, Z, hz, hc, hn, p.property, ?_⟩
  intro B hb hpb
  have hp' : IsPreconnected ((Subtype.val : Z → X) ⁻¹' B)ᶜ := by
    apply isPreconnected_of_forall_closedSeparator_inter_nonempty
    intro R hs
    by_contra hm
    have hs' : R ⊆ Subtype.val ⁻¹' B :=
      fun z hz ↦ by_contra fun hn ↦ hm ⟨z, hn, hz⟩
    exact hpb (hs' (hhit R hs ((hb.preimage Subtype.val_injective).mono hs')))
  refine ⟨?_, ?_⟩
  · rw [← image_compl]
    exact hp'.image _ continuous_subtypeVal.continuousOn
  by_contra! hs
  have hs' := hs.closure
  rw [closure_diff hc hn hb, hz.closure_eq] at hs'
  exact hn.not_subsingleton hs'

/-- A compact set meets every countable dispersion set if and only if a single
point of the compact set belongs to every countable dispersion set. -/
theorem compact_iff {K : Set X} (hk : IsCompact K) :
    (∀ D : Set X, D.Countable → IsTotallyDisconnected Dᶜ → (D ∩ K).Nonempty) ↔
      ∃ p ∈ K, Required p := by
  refine ⟨?_, fun ⟨p, hp, h⟩ D hc ht ↦ ⟨p, h D hc ht, hp⟩⟩
  intro h
  obtain ⟨p, hp, Z, _, _, _, _, hr⟩ := exists_point_witness hk h
  refine ⟨p, hp, fun D hc ht ↦ ?_⟩
  by_contra hm
  obtain ⟨hp', hn⟩ := hr D hc hm
  exact hn.not_subsingleton (ht _ (fun _ hx ↦ hx.2) hp')

private theorem trim {K L : Set X} (hl : L.Countable) (hd : Disjoint L K)
    (hh : ∀ D : Set X, D.Countable → IsTotallyDisconnected Dᶜ → (D ∩ K).Nonempty) :
    ∃ C : Set X, IsGδ C ∧ IsPreconnected C ∧ Disjoint C L ∧
      ∀ D : Set X, D.Countable → Disjoint D K → ¬IsTotallyDisconnected (C \ D) := by
  obtain ⟨Z, hz, hc, hn, hr⟩ := exists_closed_robust hh
  let : PolishSpace Z := hz.isGδ.polishSpace
  refine ⟨Z \ L, hz.isGδ.inter hl.isGδ_compl, hr _ hl hd,
    disjoint_left.mpr fun _ hx ↦ hx.2, ?_⟩
  intro D hdc hdk ht
  have hu := hl.union hdc
  have hconn := hr _ hu (hd.union_left hdk)
  have hs := ht (Z \ (L ∪ D)) (fun _ hx ↦
    ⟨⟨hx.1, fun h ↦ hx.2 (.inl h)⟩, fun h ↦ hx.2 (.inr h)⟩) hconn
  have hs' := hs.closure
  rw [closure_diff hc hn hu, hz.closure_eq] at hs'
  exact hn.not_subsingleton hs'

/-- Two countable sets each meeting every countable dispersion set must intersect. -/
theorem inter_nonempty {K L : Set X} (hk : K.Countable) (hl : L.Countable)
    (hK : ∀ D : Set X, D.Countable → IsTotallyDisconnected Dᶜ → (D ∩ K).Nonempty)
    (hL : ∀ D : Set X, D.Countable → IsTotallyDisconnected Dᶜ → (D ∩ L).Nonempty) :
    (K ∩ L).Nonempty := by
  by_contra hm
  have hd := disjoint_iff_inter_eq_empty.mpr (not_nonempty_iff_eq_empty.mp hm)
  obtain ⟨U, hu, huc, hul, hU⟩ := trim hl hd.symm hK
  obtain ⟨V, hv, hvc, hvk, hV⟩ := trim hk hd hL
  let : PolishSpace U := hu.polishSpace
  let : PolishSpace V := hv.polishSpace
  obtain ⟨D, hc, hs, ht | ht⟩ :=
    exists_countable_dispersion_subset_inter_of_polish_biconnected huc hvc
  · exact hU D hc (hvk.mono_left (hs.trans inter_subset_right)) ht
  · exact hV D hc (hul.mono_left (hs.trans inter_subset_left)) ht

/-- If p belongs to all countable dispersion sets, for any countable K
missing p there is a countable dispersion set disjoint from K. -/
theorem Required.avoid_countable {p : X} (hp : Required p) {K : Set X}
    (hk : K.Countable) (hm : p ∉ K) :
    ∃ D : Set X, D.Countable ∧ IsTotallyDisconnected Dᶜ ∧ Disjoint D K := by
  by_contra hn
  have hh (D : Set X) (hc : D.Countable) (ht : IsTotallyDisconnected Dᶜ) :
      (D ∩ K).Nonempty := by
    by_contra hm
    exact hn ⟨D, hc, ht, disjoint_iff_inter_eq_empty.mpr (not_nonempty_iff_eq_empty.mp hm)⟩
  obtain ⟨x, hx, hxk⟩ := inter_nonempty (countable_singleton p) hk
    (fun D hc ht ↦ ⟨p, hp D hc ht, rfl⟩) hh
  exact hm (mem_singleton_iff.mp hx ▸ hxk)

omit [PolishSpace X] [BiconnectedSpace X] in
private theorem restrict_avoidance {Y : Set X} {K : Set Y} {D : Set X} (hc : D.Countable)
    (ht : IsTotallyDisconnected Dᶜ) (hd : Disjoint D (Subtype.val '' K)) :
    ∃ E : Set Y, E.Countable ∧ IsTotallyDisconnected Eᶜ ∧ Disjoint E K := by
  refine ⟨Subtype.val ⁻¹' D, hc.preimage Subtype.val_injective, ?_,
    disjoint_left.mpr fun y hD hK ↦ disjoint_left.mp hd hD ⟨y, hK, rfl⟩⟩
  rw [← IsEmbedding.subtypeVal.isTotallyDisconnected_image, image_compl]
  exact fun s hs ↦ ht s (fun _ hx ↦ (hs hx).2)

/-- In an arbitrary subspace, a compact set can be avoided by some countable
dispersion set of that subspace if it contains no ambient required point. -/
theorem avoid_compact {Y : Set X} {K : Set Y} (hk : IsCompact K)
    (h : ∀ p ∈ K, ¬Required p.val) :
    ∃ D : Set Y, D.Countable ∧ IsTotallyDisconnected Dᶜ ∧ Disjoint D K := by
  have hn : ¬ ∃ p ∈ Subtype.val '' K, Required p := by
    rintro ⟨_, ⟨p, hp, rfl⟩, hr⟩
    exact h p hp hr
  have hm := mt (compact_iff (hk.image continuous_subtypeVal)).mp hn
  push Not at hm
  obtain ⟨D, hc, ht, hd⟩ := hm
  exact restrict_avoidance hc ht (disjoint_iff_inter_eq_empty.mpr hd)

/-- In every subspace missing a required point, each prescribed countable set
can be avoided by some countable dispersion set of the subspace. -/
theorem Required.avoid_in_subspace {p : X} (hp : Required p) {Y : Set X} (hy : p ∉ Y)
    {K : Set Y} (hk : K.Countable) :
    ∃ D : Set Y, D.Countable ∧ IsTotallyDisconnected Dᶜ ∧ Disjoint D K := by
  obtain ⟨D, hc, ht, hd⟩ := hp.avoid_countable (hk.image Subtype.val)
    (by rintro ⟨q, _, rfl⟩; exact hy q.property)
  exact restrict_avoidance hc ht hd

/-- At most one point belongs to all countable dispersion sets. -/
theorem required_subsingleton : {p : X | Required p}.Subsingleton := by
  intro p hp q hq
  by_contra h
  obtain ⟨D, hc, ht, hd⟩ := Required.avoid_countable hp (countable_singleton q) h
  exact disjoint_singleton_right.mp hd (hq D hc ht)

omit [PolishSpace X] [BiconnectedSpace X] in
private theorem required_of_subspace {Y : Set X} {p : Y} (hp : Required p) :
    Required p.val := by
  intro D hc ht
  apply hp (Subtype.val ⁻¹' D) (hc.preimage Subtype.val_injective)
  rw [← IsEmbedding.subtypeVal.isTotallyDisconnected_image, image_compl]
  exact fun s hs ↦ ht s (fun _ hx ↦ (hs hx).2)

/-- If every countable closed separator contains a given point, so does
every countable dispersion set. -/
theorem required_of_separators [Nontrivial X] {p : X}
    (h : ∀ R : Set X, ClosedSeparator R → R.Countable → p ∈ R) : Required p := by
  intro D hc ht
  by_contra hm
  have hp : IsPreconnected Dᶜ := by
    apply isPreconnected_of_forall_closedSeparator_inter_nonempty
    intro R hR
    by_contra hn
    have hs : R ⊆ D := fun x hx ↦ by_contra fun he ↦ hn ⟨x, he, hx⟩
    exact hm (hs (h R hR (hc.mono hs)))
  have hs := (ht _ Subset.rfl hp).closure
  rw [(dense_compl_of_countable hc).closure_eq] at hs
  exact nontrivial_univ.not_subsingleton hs

/-- One puncture suffices simultaneously for all subspaces.
In each of them, for every compact K some countable dispersion set misses K.
Each subspace which is itself a candidate also has a locally finite sequence
of disjoint infinite closed separators in a single closed countable set. -/
theorem exists_puncture [Nontrivial X] (hnd : ¬HasDispersionPoint X) :
    ∃ F : Set X, F.Subsingleton ∧ Conj5Restoration.Good Fᶜ ∧
      ∀ Y : Set X, Y ⊆ Fᶜ →
        (∀ K : Set Y, IsCompact K →
          ∃ D, D.Countable ∧ IsTotallyDisconnected Dᶜ ∧ Disjoint D K) ∧
        (IsGδ Y → IsPreconnected Y → Y.Nontrivial → ¬HasDispersionPoint Y →
          Spread (univ : Set Y) ∅) := by
  let F : Set X := {p | Required p}
  have hf : F.Subsingleton := required_subsingleton
  have hg : Conj5Restoration.Good (univ : Set X) := by
    refine ⟨IsGδ.univ, isPreconnected_univ, ?_⟩
    rintro ⟨E, he, h⟩
    exact not_isTotallyDisconnected_compl_finite_of_t1_nontrivial_biconnected_not_dispersion
      hnd he (by simpa only [← compl_eq_univ_sdiff] using h)
  have hy : Conj5Restoration.Good Fᶜ := by
    simpa only [compl_eq_univ_sdiff] using hg.diff_finite hf.finite
  refine ⟨F, hf, hy, ?_⟩
  intro Y hY
  refine ⟨fun _ hk ↦ avoid_compact hk (fun p _ ↦ hY p.property), ?_⟩
  intro hG hc hn hnd'
  let : PolishSpace Y := hG.polishSpace
  let : BiconnectedSpace Y := biconnectedSpace_of_isPreconnected hc
  let : Nontrivial Y := hn.coe_sort
  refine (disjoint_or_common_point hnd').resolve_right ?_
  rintro ⟨p, hp⟩
  have hr : Required p := required_of_separators fun R hR hr ↦ (hp R hR hr).1
  exact hY p.property (required_of_subspace hr)

end TopologyByExample.Conj5CompactDispersion
