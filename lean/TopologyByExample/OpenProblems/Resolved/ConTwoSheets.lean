/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.PearlTopologyProceedings2
import TopologyByExample.OpenProblems.Resolved.LeavingComponents
import TopologyByExample.OpenProblems.Resolved.MinimalRoots
import TopologyByExample.OpenProblems.Resolved.SquareRootCovers
import Mathlib.Tactic
import Mathlib.Topology.Separation.Connected

/-!
# Local homeomorphisms on hereditarily indecomposable continua

We construct a double covering `p : C → Z` of metrizable continua with `C` hereditarily
indecomposable. The covering `C ⊔ {∞} → Z ⊔ {∞}` is a local homeomorphism of a compact metrizable
space all of whose nondegenerate subcontinua are hereditarily indecomposable, and it is not
injective on the proper subcontinuum `C`. This answers a question of Eberhart (Problem 123 of
Lewis's list) as it is stated there, for spaces which need not be connected.

The continuum `Z` and the map `θ` from `Z` to the circle are those of `MinimalRoots`: two
subcontinua of `Z` which meet are nested, `θ` has no square root, but it has a square root on every
proper closed subset. Let `C` be the double cover given by the square roots of `θ`. Let `L` be a
subcontinuum of `C`. If `p(L) ≠ Z`, then `L` lies in one of the two sheets over `p(L)`. We show that
`L = C` if `p(L) = Z`. Otherwise the set `S` of points of `Z` with two preimages in `L` is a proper
closed subset, and it is not empty as `C` is connected. Let `O` be a neighbourhood of `S` with
closure different from `Z`. The components of `L ∩ p⁻¹(cl O)` of the two preimages of a point of `S`
lie in different sheets, and each of them leaves `p⁻¹(O)`. One of their images contains the other,
and so there is a point outside `O` with two preimages in `L`, a contradiction.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Function Topology

namespace TopologyByExample.OpenProblems.Resolved.CoversOfHereditarilyIndecomposables

open PearlTopologyProceedings2 OpenImagesOfIndecomposables LeavingComponents

/-- Any two subcontinua which meet are nested. -/
private def Nested (X : Type*) [TopologicalSpace X] : Prop :=
  ∀ K L : Set X, IsCompact K → IsCompact L → IsPreconnected K → IsPreconnected L →
    (K ∩ L).Nonempty → K ⊆ L ∨ L ⊆ K

section Cover

variable {Z : Type*} [TopologicalSpace Z] {θ : C(Z, Circle)}

/-- A connected set over a set with a square root lies in one of the two sheets. -/
private theorem sheets {S : Set Z} {b : Z → Circle} (hb : ContinuousOn b S)
    (h : ∀ z ∈ S, b z ^ 2 = θ z) {K : Set (Cover θ)} (hK : IsPreconnected K)
    (hKS : ∀ k ∈ K, k.val.1 ∈ S) :
    ∃ s : Circle, s ^ 2 = 1 ∧ ∀ k ∈ K, k.val.2 = s * b k.val.1 := by
  have h1 : ContinuousOn (fun k : Cover θ ↦ k.val.2 * (b k.val.1)⁻¹) K := by
    have h2 : ContinuousOn (fun k : Cover θ ↦ b k.val.1) K :=
      hb.comp (f := fun k : Cover θ ↦ k.val.1) (by fun_prop) hKS
    exact ContinuousOn.mul (by fun_prop) h2.inv
  have h3 (k) (hk : k ∈ K) : (k.val.2 * (b k.val.1)⁻¹) ^ 2 = 1 := by
    have h4 : k.val.2 ^ 2 = θ k.val.1 := k.property
    rw [mul_pow, h4, inv_pow, h _ (hKS k hk), mul_inv_cancel]
  rcases K.eq_empty_or_nonempty with rfl | ⟨k₀, hk₀⟩
  · exact ⟨1, one_pow 2, fun k hk ↦ hk.elim⟩
  refine ⟨_, h3 k₀ hk₀, fun k hk ↦ ?_⟩
  have h5 : k₀.val.2 * (b k₀.val.1)⁻¹ = k.val.2 * (b k.val.1)⁻¹ := by
    by_contra h6
    refine IsPreconnected.infinite_of_nontrivial (hK.image _ h1)
      ⟨_, ⟨k₀, hk₀, rfl⟩, _, ⟨k, hk, rfl⟩, h6⟩ ?_
    refine (toFinite ({1, -1} : Set Circle)).subset ?_
    rintro _ ⟨k, hk, rfl⟩
    exact eq_or_eq_neg (by rw [h3 k hk, one_pow])
  rw [h5, inv_mul_cancel_right]

/-- The involution of the cover. -/
private noncomputable def flip (p : Cover θ) : Cover θ := ⟨(p.val.1, -p.val.2), by
  change (-p.val.2) ^ 2 = _
  rw [neg_sq]
  exact p.property⟩

private theorem continuous_flip : Continuous (flip (θ := θ)) := by
  refine Continuous.subtype_mk ?_ _
  fun_prop

private theorem flip_flip (p : Cover θ) : flip (flip p) = p :=
  Subtype.ext (Prod.ext rfl (neg_neg _))

private theorem eq_or_eq_flip {p q : Cover θ} (h : p.val.1 = q.val.1) : p = q ∨ p = flip q := by
  have hp : p.val.2 ^ 2 = θ p.val.1 := p.property
  have hq : q.val.2 ^ 2 = θ q.val.1 := q.property
  rcases eq_or_eq_neg (show p.val.2 ^ 2 = q.val.2 ^ 2 by rw [hp, hq, h]) with h1 | h1
  · exact Or.inl (Subtype.ext (Prod.ext h h1))
  · exact Or.inr (Subtype.ext (Prod.ext h h1))

private theorem flip_ne (p : Cover θ) : flip p ≠ p := fun h ↦
  neg_ne_self p.val.2 (congrArg (fun k : Cover θ ↦ k.val.2) h)

private theorem compactSpace_cover [CompactSpace Z] : CompactSpace (Cover θ) :=
  isCompact_iff_compactSpace.1 (isClosed_cover θ).isCompact

variable [CompactSpace Z] [T2Space Z]

/-- A subcontinuum which is mapped onto the base is the whole cover. -/
private theorem eq_univ_of_image [ConnectedSpace (Cover θ)] (hN : Nested Z)
    (hr : ∀ S : Set Z, IsClosed S → S ≠ univ → HasRoot θ S) {L : Set (Cover θ)}
    (hL : IsClosed L) (hLc : IsPreconnected L) (hLs : (fun k : Cover θ ↦ k.val.1) '' L = univ) :
    L = univ := by
  have := compactSpace_cover (θ := θ)
  have hp : Continuous fun k : Cover θ ↦ k.val.1 := by fun_prop
  by_contra hne
  obtain ⟨q, hq⟩ := (ne_univ_iff_exists_notMem L).1 hne
  have hfc : IsClosed (flip ⁻¹' L) := hL.preimage continuous_flip
  -- the points with two preimages
  let S : Set Z := (fun k : Cover θ ↦ k.val.1) '' (L ∩ flip ⁻¹' L)
  have hS : IsClosed S := hp.isClosedMap _ (hL.inter hfc)
  have hmem {e e' : Cover θ} (he : e ∈ L) (he' : e' ∈ L) (h : e.val.1 = e'.val.1) (hee : e ≠ e') :
      e.val.1 ∈ S := by
    refine ⟨e, ⟨he, ?_⟩, rfl⟩
    have h1 := (eq_or_eq_flip h.symm).resolve_left hee.symm
    change flip e ∈ L
    rwa [← h1]
  have hqS : q.val.1 ∉ S := by
    rintro ⟨k, ⟨hk, hk'⟩, h⟩
    rcases eq_or_eq_flip (show q.val.1 = k.val.1 from h.symm) with h1 | h1
    · exact hq (h1 ▸ hk)
    · exact hq (h1 ▸ hk')
  obtain ⟨O, hO, hSO, hqO⟩ : ∃ O : Set Z, IsOpen O ∧ S ⊆ O ∧ q.val.1 ∉ closure O := by
    obtain ⟨O, O', hO, hO', hSO, hqO, hd⟩ := SeparatedNhds.of_isCompact_isCompact hS.isCompact
      isCompact_singleton (disjoint_singleton_right.2 hqS)
    exact ⟨O, hO, hSO, fun h ↦ disjoint_left.1 (hd.closure_left hO') h (hqO rfl)⟩
  obtain ⟨b, hb, hbr⟩ := hr (closure O) isClosed_closure fun h ↦ hqO (h ▸ mem_univ _)
  obtain ⟨q', hq', hqq'⟩ : q.val.1 ∈ (fun k : Cover θ ↦ k.val.1) '' L := hLs ▸ mem_univ _
  -- a point with two preimages
  obtain ⟨d, hdL, hdL'⟩ : (L ∩ flip ⁻¹' L).Nonempty := by
    have h1 := isPreconnected_closed_iff.1 (isPreconnected_univ (α := Cover θ)) L _ hL hfc
      (fun k _ ↦ ?_) ⟨q', mem_univ _, hq'⟩ ⟨flip q', mem_univ _, ?_⟩
    · exact h1.imp fun k hk ↦ hk.2
    · obtain ⟨k', hk, h⟩ : k.val.1 ∈ (fun k : Cover θ ↦ k.val.1) '' L := hLs ▸ mem_univ _
      rcases eq_or_eq_flip h with h1 | h1
      · exact Or.inl (h1 ▸ hk)
      · refine Or.inr ?_
        change flip k ∈ L
        rwa [← h1]
    · change flip (flip q') ∈ L
      rwa [flip_flip]
  have hdS : d.val.1 ∈ S := ⟨d, ⟨hdL, hdL'⟩, rfl⟩
  have hU : IsOpen ((fun k : Cover θ ↦ k.val.1) ⁻¹' O) := hO.preimage hp
  have hLU : ¬ L ⊆ (fun k : Cover θ ↦ k.val.1) ⁻¹' O := fun h ↦
    hqO (subset_closure (by rw [← hqq']; exact h hq'))
  obtain ⟨C, hC, hCc, hCp, hdC, hCO⟩ := exists_leaving hL hLc hU hLU ⟨hdL, hSO hdS⟩
  obtain ⟨C', hC', hCc', hCp', hdC', hCO'⟩ := exists_leaving hL hLc hU hLU (d := flip d)
    ⟨hdL', hSO hdS⟩
  have hcl {D : Set (Cover θ)} (hD : D ⊆ L ∩ closure ((fun k : Cover θ ↦ k.val.1) ⁻¹' O))
      (k) (hk : k ∈ D) : k.val.1 ∈ closure O := hp.closure_preimage_subset O (hD hk).2
  obtain ⟨s, -, hs⟩ := sheets hb hbr hCp (hcl hC)
  obtain ⟨s', -, hs'⟩ := sheets hb hbr hCp' (hcl hC')
  have hss : s ≠ s' := by
    rintro rfl
    exact neg_ne_self d.val.2 ((hs' _ hdC').trans (hs _ hdC).symm)
  have key {D D' : Set (Cover θ)} (hD : D ⊆ L) (hD' : D' ⊆ L)
      (hDO : ¬ D ⊆ (fun k : Cover θ ↦ k.val.1) ⁻¹' O)
      (hne : ∀ e ∈ D, ∀ e' ∈ D', e.val.1 = e'.val.1 → e ≠ e')
      (h : (fun k : Cover θ ↦ k.val.1) '' D ⊆ (fun k : Cover θ ↦ k.val.1) '' D') : False := by
    obtain ⟨e, he, heO⟩ := not_subset.1 hDO
    obtain ⟨e', he', h1⟩ := h ⟨e, he, rfl⟩
    exact heO (hSO (hmem (hD he) (hD' he') h1.symm (hne e he e' he' h1.symm)))
  have hne (e) (he : e ∈ C) (e') (he' : e' ∈ C') (h : e.val.1 = e'.val.1) : e ≠ e' := by
    rintro rfl
    exact hss (mul_right_cancel ((hs _ he).symm.trans (hs' _ he')))
  rcases hN _ _ (hCc.image hp) (hCc'.image hp) (hCp.image _ hp.continuousOn)
    (hCp'.image _ hp.continuousOn) ⟨d.val.1, ⟨d, hdC, rfl⟩, ⟨flip d, hdC', rfl⟩⟩ with h | h
  · exact key (hC.trans inter_subset_left) (hC'.trans inter_subset_left) hCO hne h
  · exact key (hC'.trans inter_subset_left) (hC.trans inter_subset_left) hCO'
      (fun e he e' he' h h1 ↦ hne e' he' e he h.symm h1.symm) h

/-- Subcontinua of the cover which meet are nested. -/
private theorem nested_cover [ConnectedSpace (Cover θ)] (hN : Nested Z)
    (hr : ∀ S : Set Z, IsClosed S → S ≠ univ → HasRoot θ S) : Nested (Cover θ) := by
  have hp : Continuous fun k : Cover θ ↦ k.val.1 := by fun_prop
  have key {K L : Set (Cover θ)} (hL : IsCompact L) (hKc : IsPreconnected K)
      (hLc : IsPreconnected L) (h : (K ∩ L).Nonempty)
      (hKL : (fun k : Cover θ ↦ k.val.1) '' K ⊆ (fun k : Cover θ ↦ k.val.1) '' L) : K ⊆ L := by
    by_cases hu : (fun k : Cover θ ↦ k.val.1) '' L = univ
    · rw [eq_univ_of_image hN hr hL.isClosed hLc hu]
      exact subset_univ K
    · obtain ⟨b, hb, hbr⟩ := hr _ (hL.image hp).isClosed hu
      obtain ⟨s, -, hs⟩ := sheets hb hbr hKc fun k hk ↦ hKL ⟨k, hk, rfl⟩
      obtain ⟨s', -, hs'⟩ := sheets hb hbr hLc fun k hk ↦ ⟨k, hk, rfl⟩
      obtain ⟨c, hcK, hcL⟩ := h
      obtain rfl : s = s' := mul_right_cancel ((hs _ hcK).symm.trans (hs' _ hcL))
      intro k hk
      obtain ⟨l, hl, hlk⟩ := hKL ⟨k, hk, rfl⟩
      have hlk : l.val.1 = k.val.1 := hlk
      have h1 : l = k := Subtype.ext (Prod.ext hlk (by rw [hs k hk, hs' l hl, hlk]))
      exact h1 ▸ hl
  intro K L hK hL hKc hLc h
  have h1 : ((fun k : Cover θ ↦ k.val.1) '' K ∩ (fun k : Cover θ ↦ k.val.1) '' L).Nonempty := by
    obtain ⟨c, hcK, hcL⟩ := h
    exact ⟨_, ⟨c, hcK, rfl⟩, ⟨c, hcL, rfl⟩⟩
  exact (hN _ _ (hK.image hp) (hL.image hp) (hKc.image _ hp.continuousOn)
    (hLc.image _ hp.continuousOn) h1).imp
    (key hL hKc hLc h) (key hK hLc hKc (inter_comm K L ▸ h))

omit [CompactSpace Z] [T2Space Z] in
/-- The projection is locally injective. -/
private theorem exists_injOn (c : Cover θ) : ∃ V : Set (Cover θ), IsOpen V ∧ c ∈ V ∧
    InjOn (fun k : Cover θ ↦ k.val.1) V := by
  refine ⟨{k | 0 < ((k.val.2 * c.val.2⁻¹ : Circle) : ℂ).re},
    isOpen_lt continuous_const (by fun_prop), ?_, fun k hk k' hk' h ↦ ?_⟩
  · change 0 < ((c.val.2 * c.val.2⁻¹ : Circle) : ℂ).re
    rw [mul_inv_cancel]
    exact zero_lt_one
  · refine (eq_or_eq_flip h).resolve_right ?_
    rintro rfl
    have h1 : 0 < ((-k'.val.2 * c.val.2⁻¹ : Circle) : ℂ).re := hk
    have h2 : 0 < ((k'.val.2 * c.val.2⁻¹ : Circle) : ℂ).re := hk'
    rw [neg_mul, Circle.coe_neg, Complex.neg_re] at h1
    linarith

end Cover

/-! ### Hereditary indecomposability -/

private theorem Nested.of_injective {X X' : Type*} [TopologicalSpace X] [TopologicalSpace X']
    (h : Nested X) {f : X' → X} (hf : Continuous f) (hi : Injective f) : Nested X' :=
  fun K L hK hL hKc hLc ⟨c, hcK, hcL⟩ ↦ (h (f '' K) (f '' L) (hK.image hf) (hL.image hf)
    (hKc.image _ hf.continuousOn) (hLc.image _ hf.continuousOn)
    ⟨f c, ⟨c, hcK, rfl⟩, ⟨c, hcL, rfl⟩⟩).imp
    (image_subset_image_iff hi).1 (image_subset_image_iff hi).1

private theorem Nested.hereditarilyIndecomposable {X : Type*} [TopologicalSpace X]
    (h : Nested X) (hX : IsContinuum X) : IsHereditarilyIndecomposable X := by
  have := hX.2.2.2
  refine ⟨hX, fun K hK hKc hKn ↦ ⟨⟨nontrivial_coe_sort.2 hKn, isCompact_iff_compactSpace.1 hK,
    isConnected_iff_connectedSpace.1 hKc, inferInstance⟩, ?_⟩⟩
  rintro ⟨⟨-, -, hc, -⟩, A, B, hA, hAc, hAn, hB, hBc, hBn, hAB⟩
  have h1 := isPreconnected_closed_iff.1 (isPreconnected_univ (α := K)) A B hA.isClosed
    hB.isClosed hAB.ge (by rw [univ_inter]; exact hAc.nonempty)
    (by rw [univ_inter]; exact hBc.nonempty)
  rcases h.of_injective continuous_subtypeVal Subtype.val_injective A B hA hB hAc.isPreconnected
    hBc.isPreconnected (h1.imp fun c hc ↦ hc.2) with h2 | h2
  · exact hBn (by rwa [union_eq_right.2 h2] at hAB)
  · exact hAn (by rwa [union_eq_left.2 h2] at hAB)

private theorem Nested.sum {X : Type*} [TopologicalSpace X] (h : Nested X) : Nested (X ⊕ Unit) := by
  intro K L hK hL hKc hLc ⟨c, hcK, hcL⟩
  have key {M : Set (X ⊕ Unit)} (hM : IsPreconnected M) {x : X} (hx : Sum.inl x ∈ M) :
      M ⊆ range Sum.inl :=
    hM.subset_isClopen isClopen_range_inl ⟨_, hx, mem_range_self x⟩
  have key' {M : Set (X ⊕ Unit)} (hM : IsPreconnected M) (hx : Sum.inr () ∈ M) :
      M = {Sum.inr ()} := by
    have h1 := hM.subset_isClopen isClopen_range_inr ⟨_, hx, mem_range_self ()⟩
    refine subset_antisymm (fun m hm ↦ ?_) (singleton_subset_iff.2 hx)
    obtain ⟨⟨⟩, rfl⟩ := h1 hm
    rfl
  rcases c with c | ⟨⟩
  · have h1 := key hKc hcK
    have h2 := key hLc hcL
    have h3 := h (Sum.inl ⁻¹' K) (Sum.inl ⁻¹' L)
      (IsClosedEmbedding.inl.isCompact_preimage hK) (IsClosedEmbedding.inl.isCompact_preimage hL)
      (hKc.preimage_of_isOpenMap Sum.inl_injective isOpenMap_inl h1)
      (hLc.preimage_of_isOpenMap Sum.inl_injective isOpenMap_inl h2) ⟨c, hcK, hcL⟩
    exact h3.imp (preimage_subset_preimage_iff h1).1 (preimage_subset_preimage_iff h2).1
  · rw [key' hKc hcK, key' hLc hcL]
    exact Or.inl subset_rfl

/-- An open continuous map is a local homeomorphism near the points where it is injective. -/
private theorem exists_homeomorph {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    {f : X → Y} (hf : Continuous f) (ho : IsOpenMap f) {U : Set X} (hU : IsOpen U)
    (hi : InjOn f U) : ∃ h : U ≃ₜ f '' U, ∀ u : U, (h u).val = f u.val := by
  let e : U ≃ f '' U := Equiv.Set.imageOfInjOn f U hi
  have he (u : U) : (e u).val = f u.val := rfl
  refine ⟨e.toHomeomorphOfContinuousOpen ?_ fun W hW ↦ ?_, fun u ↦ rfl⟩
  · exact Continuous.subtype_mk (hf.comp continuous_subtypeVal) _
  · refine isOpen_induced_iff.2 ⟨f '' (Subtype.val '' W), ho _ (hU.isOpenMap_subtypeVal _ hW), ?_⟩
    ext y
    constructor
    · rintro ⟨_, ⟨u, hu, rfl⟩, h⟩
      exact ⟨u, hu, Subtype.ext h⟩
    · rintro ⟨u, hu, rfl⟩
      exact ⟨u.val, ⟨u, hu, rfl⟩, rfl⟩

/-- TBE-OP-4229: a local homeomorphism on a locally compact metrizable space with hereditarily
indecomposable proper subcontinua need not be injective on proper subcontinua. -/
public theorem op4229 : ¬ Lewis123EberhartLocalHomeoInjectiveOnHiSubcontinua := by
  intro H
  obtain ⟨Z, θ, hZ, hZc, hn, hr, hN⟩ := exists_minimal_continuum
  have hc : CompactSpace Z := isCompact_iff_compactSpace.1 hZ.isCompact
  have hcc : CompactSpace (Cover θ) := compactSpace_cover
  have hconn : ConnectedSpace (Cover θ) := connectedSpace_cover fun ⟨b, hb⟩ ↦
    hn ⟨b, b.continuous.continuousOn, fun z _ ↦ hb z⟩
  have hNC : Nested (Cover θ ⊕ Unit) := (nested_cover hN hr).sum
  let p (k : Cover θ) : Z := k.val.1
  have hp : Continuous p := by fun_prop
  have hf : Continuous (Sum.map p id : Cover θ ⊕ Unit → Z ⊕ Unit) := hp.sumMap continuous_id
  have ho : IsOpenMap (Sum.map p id : Cover θ ⊕ Unit → Z ⊕ Unit) :=
    (isOpenMap_fst θ).sumMap IsOpenMap.id
  have hm : TopologicalSpace.MetrizableSpace (Cover θ ⊕ Unit) :=
    TopologicalSpace.metrizableSpace_of_t3_secondCountable _
  have h1 := H (Cover θ ⊕ Unit) (Z ⊕ Unit) (Sum.map p id) inferInstance hm inferInstance
    (fun K hK hKc hKn _ ↦ (hNC.of_injective continuous_subtypeVal
      Subtype.val_injective).hereditarilyIndecomposable ⟨nontrivial_coe_sort.2 hKn,
        isCompact_iff_compactSpace.1 hK, isConnected_iff_connectedSpace.1 hKc, inferInstance⟩)
    hf (fun x ↦ ?_) (range Sum.inl) (isCompact_range continuous_inl)
    (isConnected_range continuous_inl) fun h ↦ ?_
  · obtain ⟨c⟩ := hconn.toNonempty
    have h2 := h1 (mem_range_self c) (mem_range_self (flip c)) rfl
    exact flip_ne c (Sum.inl_injective h2).symm
  · obtain ⟨U, hU, hxU, hi⟩ : ∃ U, IsOpen U ∧ x ∈ U ∧
        InjOn (Sum.map p id : Cover θ ⊕ Unit → Z ⊕ Unit) U := by
      rcases x with c | ⟨⟩
      · obtain ⟨V, hV, hcV, hi⟩ := exists_injOn c
        refine ⟨_, isOpenMap_inl _ hV, ⟨c, hcV, rfl⟩, ?_⟩
        rintro _ ⟨k, hk, rfl⟩ _ ⟨k', hk', rfl⟩ h
        exact congrArg _ (hi hk hk' (Sum.inl_injective h))
      · refine ⟨_, isOpen_range_inr, mem_range_self (), ?_⟩
        rintro _ ⟨⟨⟩, rfl⟩ _ ⟨⟨⟩, rfl⟩ -
        rfl
    exact ⟨U, hU, hxU, ho _ hU, exists_homeomorph hf ho hU hi⟩
  · have h2 : (Sum.inr () : Cover θ ⊕ Unit) ∈ range Sum.inl := h ▸ mem_univ _
    obtain ⟨c, hc⟩ := h2
    exact Sum.inl_ne_inr hc

end TopologyByExample.OpenProblems.Resolved.CoversOfHereditarilyIndecomposables
