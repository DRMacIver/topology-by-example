/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.IdealRefinement
import TopologyByExample.Theorems.SparseTwin044

/-!
# Small sets and open covers in ideal refinements

Every member of the ideal `J` is closed and discrete in the refinement of a space by `J`. This
decides many properties of the refinement. If `J` contains all countable sets, then the refinement
is anticompact, and it is neither separable nor countably tight. If `J` has a countable subfamily
that covers the space, then the refinement is countably metacompact. In the other direction, a
dense sequence whose range is in `J` contradicts countable paracompactness, and in a second
countable Baire space also countable metacompactness if `J` is an ideal of meagre sets.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology Filter TopologicalSpace

namespace TopologyByExample

namespace IdealRefinement

universe u

variable {X : Type u} [TopologicalSpace X] {J : Order.Ideal (Set X)}

/-! ### Ideals containing the countable sets -/

/-- If all countable sets are in the ideal, then compact sets are finite. -/
theorem anticompactSpace (hc : ∀ C : Set X, C.Countable → C ∈ J) :
    AnticompactSpace (IdealRefinement J) := by
  refine ⟨fun K hK ↦ not_infinite.1 fun hi ↦ ?_⟩
  obtain ⟨N, hNK, hN⟩ := hi.exists_subset_countable_infinite
  obtain ⟨x, -, hx⟩ := hN.2.exists_accPt_of_subset_isCompact hK hNK
  have h : IsClosed (N \ {x}) := by
    have := isClosed_of_mem (hc (toBase (J := J) '' (N \ {x})) ((hN.1.mono sdiff_subset).image _))
    rwa [toBase.injective.preimage_image] at this
  have hx' := accPt_principal_iff_clusterPt.1 hx
  rw [← mem_closure_iff_clusterPt, h.closure_eq] at hx'
  exact hx'.2 rfl

namespace Codense

variable (hJ : Codense J) (hc : ∀ C : Set X, C.Countable → C ∈ J)
include hJ hc

/-- If all countable sets are in the ideal, then the refinement is not separable. -/
theorem not_separableSpace [Nonempty X] : ¬SeparableSpace (IdealRefinement J) := by
  rintro ⟨D, hD, hd⟩
  have h := hc (toBase '' D) (hD.image _)
  have := isClosed_of_mem h
  rw [toBase.injective.preimage_image] at this
  obtain ⟨x, -, hx⟩ := hJ _ h univ isOpen_univ univ_nonempty
  exact hx ⟨toBase.symm x, this.closure_eq ▸ hd _, rfl⟩

/-- If all countable sets are in the ideal, the refinement is not countably tight. -/
theorem not_countablyTightSpace [Nonempty X] : ¬CountablyTightSpace (IdealRefinement J) := by
  refine fun h ↦ ?_
  let x : IdealRefinement J := toBase.symm (Classical.arbitrary X)
  obtain ⟨C, hCx, hC, hx⟩ := h.out {x}ᶜ x (mem_closure_iff_nhds.2 fun W hW ↦ by
    obtain ⟨U, hU, hxU, E, hE, -, h⟩ := mem_nhds_iff.1 hW
    obtain ⟨y, hy, hyE⟩ := hJ _ (union_mem hE (hc {toBase x} (countable_singleton _))) U hU ⟨_, hxU⟩
    exact ⟨toBase.symm y, h ⟨hy, fun e ↦ hyE (.inl e)⟩, fun e ↦ hyE (.inr (congrArg toBase e))⟩)
  have := isClosed_of_mem (hc (toBase '' C) (hC.image _))
  rw [toBase.injective.preimage_image] at this
  exact hCx (this.closure_eq ▸ hx) rfl

end Codense

/-! ### Covers -/

/-- A space covered by countably many members of the ideal is countably metacompact. -/
theorem countablyMetacompactSpace_of_cover {E : ℕ → Set X} (hE : ∀ n, E n ∈ J)
    (hc : ⋃ n, E n = univ) : CountablyMetacompactSpace (IdealRefinement J) := by
  refine countablyMetacompactSpace_of_closed_gdelta fun F hF ↦ ?_
  have h : F = ⋂ n, (toBase ⁻¹' (E n \ toBase '' F))ᶜ := by
    ext x
    simp only [mem_iInter, mem_compl_iff, mem_preimage, Set.mem_sdiff, not_and, not_not]
    refine ⟨fun hx _ _ ↦ mem_image_of_mem _ hx, fun h ↦ ?_⟩
    obtain ⟨n, hn⟩ := mem_iUnion.1 (hc ▸ mem_univ (toBase x) : toBase x ∈ ⋃ n, E n)
    obtain ⟨y, hy, hyx⟩ := h n hn
    exact toBase.injective hyx ▸ hy
  rw [h]
  exact .iInter fun n ↦ (isClosed_of_mem (mem_mono (hE n) sdiff_subset)).isOpen_compl.isGδ

/-- The refinement of a Lindelöf space by an ideal of countable sets is Lindelöf. -/
theorem lindelofSpace [LindelofSpace X] (hJ : ∀ E ∈ J, E.Countable) :
    LindelofSpace (IdealRefinement J) := by
  refine ⟨isLindelof_of_countable_subcover fun {ι} W hW hcov ↦ ?_⟩
  choose i hi using fun x : X ↦ mem_iUnion.1 (hcov (mem_univ (toBase.symm x)))
  choose U hU hxU E hE hxE h using fun x ↦ mem_nhds_iff.1 ((hW (i x)).mem_nhds (hi x))
  obtain ⟨t, ht, htU⟩ := isLindelof_univ.elim_countable_subcover U hU
    fun x _ ↦ mem_iUnion.2 ⟨x, hxU x⟩
  refine ⟨i '' (t ∪ ⋃ x ∈ t, E x), ((ht.union (ht.biUnion fun x _ ↦ hJ _ (hE x))).image i),
    fun y _ ↦ ?_⟩
  rw [biUnion_image]
  obtain ⟨x, hx, hyU⟩ := mem_iUnion₂.1 (htU (mem_univ (toBase y)))
  by_cases hyE : toBase y ∈ E x
  · exact mem_biUnion (.inr (mem_biUnion hx hyE)) (hi (toBase y))
  · exact mem_biUnion (.inl hx) (h x ⟨hyU, hyE⟩)

/-- An uncountable member of the ideal is an uncountable closed discrete set. -/
theorem not_lindelofSpace {D : Set X} (hD : D ∈ J) (hu : ¬D.Countable) :
    ¬LindelofSpace (IdealRefinement J) := by
  refine fun h ↦ hu ?_
  have hcl : ∀ S ⊆ D, IsClosed (toBase (J := J) ⁻¹' S) :=
    fun S hS ↦ isClosed_of_mem (mem_mono hD hS)
  have hd : IsDiscrete (toBase (J := J) ⁻¹' D) := by
    refine ⟨discreteTopology_subtype_iff'.2 fun x hx ↦
      ⟨(toBase ⁻¹' (D \ {toBase x}))ᶜ, (hcl _ sdiff_subset).isOpen_compl, ?_⟩⟩
    ext y
    simp only [mem_inter_iff, mem_compl_iff, mem_preimage, Set.mem_sdiff, mem_singleton_iff,
      not_and, not_not]
    exact ⟨fun h ↦ toBase.injective (h.1 h.2), fun h ↦ by subst h; exact ⟨fun _ ↦ rfl, hx⟩⟩
  have := ((hcl D subset_rfl).isLindelof.countable_of_isDiscrete hd).image toBase
  rwa [toBase.surjective.image_preimage] at this

/-- A sequence whose range is in the ideal, and all of whose tails accumulate at one point of the
original space. -/
theorem Codense.not_countablyParacompactSpace (hJ : Codense J) {q : ℕ → X}
    (hq : Function.Injective q) (hr : range q ∈ J) {x : X} (hx : ∀ n, x ∈ closure (q '' Ici n)) :
    ¬CountablyParacompactSpace (IdealRefinement J) := by
  intro h
  obtain ⟨G, hG, hFG, -, hd⟩ := h.exists_open_iInter_closure_eq_empty
    (F := fun n ↦ toBase (J := J) ⁻¹' (q '' Ici n))
    (fun n ↦ isClosed_of_mem (mem_mono hr (image_subset_range _ _)))
    (fun m n hmn ↦ preimage_mono (image_mono (Ici_subset_Ici.2 hmn))) (by
      refine eq_empty_of_forall_notMem fun y hy ↦ ?_
      obtain ⟨k, -, hk⟩ := mem_iInter.1 hy 0
      obtain ⟨m, hm, hmk⟩ := mem_iInter.1 hy (k + 1)
      exact absurd (hq (hmk.trans hk.symm)) (Nat.ne_of_gt hm))
  refine eq_empty_iff_forall_notMem.1 hd (toBase.symm x) (mem_iInter.2 fun n ↦ ?_)
  rw [hJ.closure_eq (hG n)]
  exact closure_mono (fun y hy ↦ hFG n (a := toBase.symm y) hy) (hx n)

/-- A dense sequence whose range is in an ideal of meagre sets. -/
theorem not_countablyMetacompactSpace [BaireSpace X] [SecondCountableTopology X] [Nonempty X]
    (hm : ∀ E ∈ J, IsMeagre E) {q : ℕ → X}
    (hq : Function.Injective q) (hr : range q ∈ J) (hd : ∀ n, Dense (q '' Ici n)) :
    ¬CountablyMetacompactSpace (IdealRefinement J) := by
  intro h
  obtain ⟨G, hG, hFG, he⟩ := exists_open_supersets_of_countablyMetacompactSpace
    (fun n ↦ toBase (J := J) ⁻¹' (q '' Ici n))
    (fun n ↦ isClosed_of_mem (mem_mono hr (image_subset_range _ _)))
    (fun m n hmn ↦ preimage_mono (image_mono (Ici_subset_Ici.2 hmn))) (by
      refine eq_empty_of_forall_notMem fun y hy ↦ ?_
      obtain ⟨k, -, hk⟩ := mem_iInter.1 hy 0
      obtain ⟨m, hm, hmk⟩ := mem_iInter.1 hy (k + 1)
      exact absurd (hq (hmk.trans hk.symm)) (Nat.ne_of_gt hm))
  have key : ∀ n, IsMeagre (toBase.symm ⁻¹' (G n)ᶜ : Set X) := fun n ↦ by
    let 𝒰 := {U ∈ countableBasis X | ∃ E ∈ J, U \ E ⊆ toBase.symm ⁻¹' G n}
    have h𝒰 : 𝒰.Countable := (countable_countableBasis X).mono fun _ h ↦ h.1
    choose! E hE hUE using fun U (hU : U ∈ 𝒰) ↦ hU.2
    have hsub : q '' Ici n ⊆ ⋃₀ 𝒰 := fun x hx ↦ by
      obtain ⟨U, hU, hxU, E, hE, h⟩ := isOpen_iff.1 (hG n) (toBase.symm x) (hFG n hx)
      obtain ⟨V, hV, hxV, hVU⟩ := (isBasis_countableBasis X).mem_nhds_iff.1 (hU.mem_nhds hxU)
      exact ⟨V, ⟨hV, E, hE, (sdiff_subset_sdiff_left hVU).trans h⟩, hxV⟩
    have ho : IsOpen (⋃₀ 𝒰) := isOpen_sUnion fun U hU ↦ isOpen_of_mem_countableBasis hU.1
    have h1 : IsMeagre (⋃₀ 𝒰)ᶜ := IsNowhereDense.isMeagre (by
      rw [ho.isClosed_compl.isNowhereDense_iff, interior_compl, ((hd n).mono hsub).closure_eq,
        compl_univ])
    refine (h1.union (isMeagre_biUnion h𝒰 fun U hU ↦ hm _ (hE U hU))).mono fun x hx ↦ ?_
    by_cases hxU : x ∈ ⋃₀ 𝒰
    · obtain ⟨U, hU, hxU⟩ := hxU
      exact .inr (mem_biUnion hU (by_contra fun e ↦ hx (hUE U hU ⟨hxU, e⟩)))
    · exact .inl hxU
  refine not_isMeagre_of_isOpen (isOpen_univ (X := X)) univ_nonempty
    ((isMeagre_iUnion key).mono fun x _ ↦ ?_)
  by_contra hx
  refine eq_empty_iff_forall_notMem.1 he (toBase.symm x) (mem_iInter.2 fun n ↦
    by_contra fun hn ↦ ?_)
  exact hx (mem_iUnion.2 ⟨n, hn⟩)

/-- If the ideal is the union of a sequence of `σ`-ideals and has an uncountable member, then the
refinement of a second countable space is not metacompact. -/
theorem Codense.not_metacompactSpace [SecondCountableTopology X] (hJ : Codense J)
    {I : ℕ → Order.Ideal (Set X)} (hI : ∀ E, E ∈ J ↔ ∃ n, E ∈ I n)
    (hσ : ∀ n, ∀ E : ℕ → Set X, (∀ k, E k ∈ I n) → ⋃ k, E k ∈ I n) {D : Set X} (hD : D ∈ J)
    (hu : ¬D.Countable) : ¬MetacompactSpace (IdealRefinement J) := by
  intro hM
  let W : X → Set (IdealRefinement J) := fun x ↦ (toBase ⁻¹' (D \ {x}))ᶜ
  have hW : ∀ x, IsOpen (W x) := fun x ↦
    (isClosed_of_mem (mem_mono hD sdiff_subset)).isOpen_compl
  obtain ⟨𝒱, hVo, hVc, hVf, hVr⟩ := hM.pointFinite_refinement (W '' D ∪ {(toBase ⁻¹' D)ᶜ})
    (by
      rintro _ (⟨x, -, rfl⟩ | rfl)
      · exact hW x
      · exact (isClosed_of_mem hD).isOpen_compl)
    (eq_univ_of_forall fun y ↦ by
      by_cases hy : toBase y ∈ D
      · exact ⟨_, .inl ⟨_, hy, rfl⟩, fun h ↦ h.2 rfl⟩
      · exact ⟨_, .inr rfl, hy⟩)
  choose V hV hxV using fun x : X ↦ mem_sUnion.1 (hVc ▸ mem_univ (toBase.symm x) :
    toBase.symm x ∈ ⋃₀ 𝒱)
  have huniq : ∀ x ∈ D, ∀ y ∈ D, V x = V y → x = y := by
    intro x hx y hy hxy
    obtain ⟨w, hw, hVw⟩ := hVr _ (hV x)
    rcases hw with ⟨z, hz, rfl⟩ | rfl
    · have h1 : ∀ t ∈ D, toBase.symm t ∈ V x → t = z := fun t ht hh ↦
        by_contra fun e ↦ hVw hh ⟨ht, e⟩
      exact (h1 x hx (hxV x)).trans (h1 y hy (hxy ▸ hxV y)).symm
    · exact absurd hx (hVw (hxV x))
  have hbas : ∀ x : X, ∃ U ∈ countableBasis X, ∃ n, ∃ E ∈ I n,
      x ∈ U ∧ U \ E ⊆ toBase.symm ⁻¹' V x := fun x ↦ by
      obtain ⟨U, hU, hxU, E, hE, h⟩ := isOpen_iff.1 (hVo _ (hV x)) _ (hxV x)
      obtain ⟨B, hB, hxB, hBU⟩ := (isBasis_countableBasis X).mem_nhds_iff.1 (hU.mem_nhds hxU)
      obtain ⟨n, hn⟩ := (hI E).1 hE
      exact ⟨B, hB, n, E, hn, hxB, (sdiff_subset_sdiff_left hBU).trans h⟩
  choose U hU n E hE hxU hUE using hbas
  have : Countable (countableBasis X) := countable_countableBasis X
  obtain ⟨p, hp⟩ : ∃ p : countableBasis X × ℕ, ¬{x ∈ D | (⟨U x, hU x⟩, n x) = p}.Countable := by
    by_contra! h
    refine hu ((countable_iUnion h).mono fun x hx ↦ ?_)
    exact mem_iUnion.2 ⟨(⟨U x, hU x⟩, n x), hx, rfl⟩
  have hinf : {x ∈ D | (⟨U x, hU x⟩, n x) = p}.Infinite := fun h ↦ hp h.countable
  let e := hinf.natEmbedding
  have he : ∀ k, (e k).val ∈ D ∧ U (e k) = p.1 ∧ n (e k) = p.2 := fun k ↦
    ⟨(e k).property.1, congrArg (fun z ↦ (z.1 : Set X)) (e k).property.2,
      congrArg Prod.snd (e k).property.2⟩
  have hE' : ⋃ k, E (e k) ∈ J := (hI _).2 ⟨p.2, hσ _ _ fun k ↦ (he k).2.2 ▸ hE _⟩
  obtain ⟨y, hy, hyE⟩ := hJ _ hE' p.1 (isOpen_of_mem_countableBasis p.1.property)
    ⟨_, (he 0).2.1 ▸ hxU _⟩
  have hyV : ∀ k, toBase.symm y ∈ V (e k) := fun k ↦
    hUE (e k) ⟨(he k).2.1.symm ▸ hy, fun h ↦ hyE (mem_iUnion.2 ⟨k, h⟩)⟩
  have := (hVf (toBase.symm y)).to_subtype
  let g : ℕ → {v : 𝒱 | toBase.symm y ∈ (v : Set (IdealRefinement J))} :=
    fun k ↦ ⟨⟨V (e k), hV _⟩, hyV k⟩
  refine not_injective_infinite_finite g fun i j hij ↦ e.injective (Subtype.ext ?_)
  exact huniq _ (he i).1 _ (he j).1 (congrArg (fun z ↦ (z.val : Set (IdealRefinement J))) hij)

/-! ### Subspaces -/

/-- A closed embedding that is compatible with the ideals. -/
theorem isClosedEmbedding_map {Y : Type*} [TopologicalSpace Y] {I : Order.Ideal (Set Y)}
    {f : Y → X} (hf : IsClosedEmbedding f) (h1 : ∀ E ∈ J, f ⁻¹' E ∈ I) (h2 : ∀ E ∈ I, f '' E ∈ J) :
    IsClosedEmbedding fun y : IdealRefinement I ↦ (toBase.symm (f (toBase y)) :
      IdealRefinement J) := by
  refine ⟨⟨⟨le_antisymm ?_ ?_⟩, fun a b h ↦ toBase.injective (hf.injective
    (toBase.symm.injective h))⟩, ?_⟩
  · refine continuous_iff_le_induced.1 ⟨fun W hW ↦ isOpen_iff.2 fun y hy ↦ ?_⟩
    obtain ⟨U, hU, hxU, E, hE, h⟩ := isOpen_iff.1 hW _ hy
    exact ⟨_, hU.preimage hf.continuous, hxU, _, h1 E hE, fun z hz ↦ h hz⟩
  · intro W hW
    refine isOpen_induced_iff.2 ⟨⋃ y ∈ W, ⋃ S ∈ {S : Set (IdealRefinement J) | IsOpen S ∧
      (fun y : IdealRefinement I ↦ (toBase.symm (f (toBase y)) : IdealRefinement J)) ⁻¹' S ⊆ W},
      S, isOpen_iUnion fun _ ↦ isOpen_iUnion fun _ ↦ isOpen_biUnion fun S hS ↦ hS.1, ?_⟩
    refine subset_antisymm (fun z hz ↦ ?_) fun z hz ↦ ?_
    · obtain ⟨y, hy, S, hS, hzS⟩ := by simpa only [mem_preimage, mem_iUnion, exists_prop] using hz
      exact hS.2 hzS
    · obtain ⟨U, hU, hxU, E, hE, hzE, h⟩ := mem_nhds_iff.1 (hW.mem_nhds hz)
      obtain ⟨V, hV, rfl⟩ := hf.isInducing.isOpen_iff.1 hU
      refine mem_biUnion hz (mem_biUnion ⟨isOpen_diff hV (h2 E hE), fun w hw ↦ h ⟨hw.1, fun e ↦
        hw.2 (mem_image_of_mem f e)⟩⟩ ⟨hxU, ?_⟩)
      rintro ⟨w, hw, hwz⟩
      exact hzE (hf.injective hwz ▸ hw)
  · convert hf.isClosed_range.preimage (continuous_toBase (J := J)) using 1
    ext z
    exact ⟨fun ⟨y, hy⟩ ↦ ⟨toBase y, congrArg toBase hy⟩, fun ⟨y, hy⟩ ↦
      ⟨toBase.symm y, congrArg toBase.symm hy⟩⟩

end IdealRefinement

end TopologyByExample
