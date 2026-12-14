/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.SetTheory.Cardinal.Arithmetic
public import Mathlib.Topology.Baire.Lemmas
public import Mathlib.Topology.Compactness.Paracompact
public import Mathlib.Topology.Connected.LocallyConnected
public import Mathlib.Topology.NoetherianSpace
public import TopologyByExample.Spaces.DiscreteReals
public import TopologyByExample.Spaces.StoneCechNaturals
public import TopologyByExample.Theorems.ClosedDiscreteContinuum
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.CountableChainCondition
public import TopologyByExample.Theorems.CountableExtent
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.HasClosedPoint
public import TopologyByExample.Theorems.SmallClasses
public import TopologyByExample.Theorems.Submetrizable

/-!
# Resolutions of elementary size-2 frontier gaps

Elementary implication theorems (finite ⇒ Baire, regular ⇒ coherent, almost discrete ⇒
hereditarily paracompact, Noetherian ⇒ hereditarily Lindelöf / CCC / locally connected,
totally disconnected ⇒ sober, hereditarily separable ⇒ countable extent, cardinality `< 𝔠` ⇒ no
closed discrete subset of size `𝔠`, closed discrete subset of size `𝔠` ⇒ has a closed point,
and obstructions from containing `βℕ`) together with concrete space witnesses (`discrete-reals`,
`discrete-supercontinuum`, `indiscrete-supercontinuum`).

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.SizeTwoGapResolutions

universe u

variable {X : Type u} [TopologicalSpace X]

/-! ### Elementary implication theorems -/

private theorem dense_sInter_of_finite {S : Set (Set X)} (hfin : S.Finite)
    (hS : ∀ U ∈ S, IsOpen U ∧ Dense U) : Dense (⋂₀ S) := by
  obtain ⟨T, rfl⟩ := hfin.exists_finset_coe
  induction T using Finset.induction_on with
  | empty => simp [dense_univ]
  | @insert U T _ ih =>
    rw [Finset.coe_insert, sInter_insert]
    have hU := hS U (by simp)
    have hT := ih T.finite_toSet fun V hV ↦ hS V (by simp [hV])
    exact hU.2.inter_of_isOpen_left hT hU.1

/-- Every finite topological space is a Baire space: any countable family of dense open sets has
only finitely many distinct members, so its intersection is a finite intersection of dense open
sets, hence dense. -/
theorem baireSpace_of_finite [Finite X] : BaireSpace X where
  baire_property f hopen hdense := by
    have hfin : (range f).Finite := Set.toFinite (range f)
    have heq : (⋂ n : ℕ, f n) = ⋂₀ (range f) := (sInter_range f).symm
    rw [heq]
    refine dense_sInter_of_finite hfin ?_
    rintro U ⟨n, rfl⟩
    exact ⟨hopen n, hdense n⟩

/-- A space of cardinality strictly less than `𝔠` cannot contain a closed discrete subset of
cardinality at least `𝔠`. -/
theorem not_closedDiscreteContinuum_of_cardinalityLessThanContinuum (h : #X < (𝔠 : Cardinal.{u})) :
    ¬∃ s : Set X, IsClosed s ∧ IsDiscrete s ∧ (𝔠 : Cardinal.{u}) ≤ #s := by
  rintro ⟨s, -, -, hmk⟩
  exact (hmk.trans (mk_set_le s)).not_gt h

/-- A space containing a closed discrete subset of cardinality at least `𝔠` has a closed point. -/
theorem hasClosedPoint_of_closedDiscreteContinuum
    (h : ∃ s : Set X, IsClosed s ∧ IsDiscrete s ∧ (𝔠 : Cardinal.{u}) ≤ #s) :
    HasClosedPoint X := by
  obtain ⟨s, hs, hd, hmk⟩ := h
  have hne : s.Nonempty := by
    by_contra hempty
    rw [not_nonempty_iff_eq_empty] at hempty
    subst hempty
    simp only [mk_eq_zero] at hmk
    exact (zero_lt_one.trans (one_lt_aleph0.trans aleph0_lt_continuum)).not_ge hmk
  obtain ⟨x, hx⟩ := hne
  refine ⟨x, ?_⟩
  have hdisc : DiscreteTopology s := hd.to_subtype
  have hcl_sub : IsClosed ({(⟨x, hx⟩ : s)} : Set s) := isClosed_discrete _
  have himg : Subtype.val '' ({(⟨x, hx⟩ : s)} : Set s) = {x} := by ext; simp
  rw [← himg]
  exact hs.isClosedEmbedding_subtypeVal.isClosedMap _ hcl_sub

/-- Every hereditarily separable space has countable extent: any closed discrete subset is
separable and discrete, hence countable. -/
theorem countableExtent_of_hereditarilySeparable [hX : HereditarilySeparableSpace X] :
    ∀ s : Set X, ¬s.Countable → ∃ x, AccPt x (𝓟 s) := by
  rw [countableExtent_iff]
  intro s _ hd
  have : SeparableSpace s := hX.out s
  have : DiscreteTopology s := hd.to_subtype
  obtain ⟨d, hd_cnt, hd_dense⟩ := exists_countable_dense s
  have huniv : (Set.univ : Set s) ⊆ d := fun x _ ↦ by
    obtain ⟨y, hy1, hy2⟩ := dense_iff_inter_open.1 hd_dense {x} (isOpen_discrete _) ⟨x, rfl⟩
    exact hy1 ▸ hy2
  exact Set.countable_coe_iff.mp (Set.countable_univ_iff.1 (hd_cnt.mono huniv))

/-- Every Noetherian space is hereditarily Lindelöf (every subspace is compact). -/
theorem hereditarilyLindelofSpace_of_noetherian [NoetherianSpace X] :
    HereditarilyLindelofSpace X where
  isHereditarilyLindelof_univ s _ := (NoetherianSpace.isCompact s).isLindelof

/-- Every Noetherian space satisfies the countable chain condition: any pairwise disjoint family of
nonempty open sets is finite, hence countable. -/
theorem countableChainCondition_of_noetherian [NoetherianSpace X] :
    ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable := by
  intro S hS hdisj
  have hcomp : IsCompact (⋃₀ S) := NoetherianSpace.isCompact (⋃₀ S)
  obtain ⟨t, htS, ht_fin, hcov⟩ := hcomp.elim_finite_subcover_image (fun U hU ↦ (hS U hU).1)
    (fun x hx ↦ let ⟨U, hUS, hxU⟩ := mem_sUnion.1 hx; mem_iUnion₂.2 ⟨U, hUS, hxU⟩)
  have hsub : S ⊆ t := by
    intro U hUS
    obtain ⟨x, hxU⟩ := (hS U hUS).2
    have hx : x ∈ ⋃ V ∈ t, V := hcov (mem_sUnion.2 ⟨U, hUS, hxU⟩)
    obtain ⟨V, hVt, hxV⟩ := mem_iUnion₂.1 hx
    by_contra hUt
    have hne : U ≠ V := fun h ↦ hUt (h ▸ hVt)
    exact Set.disjoint_left.1 (hdisj hUS (htS hVt) hne) hxU hxV
  exact (ht_fin.subset hsub).countable

/-- Every Noetherian space is locally connected: every open subset is Noetherian, hence a finite
union of irreducible closed components, so each connected component of an open subset is open. -/
theorem locallyConnectedSpace_of_noetherian [NoetherianSpace X] : LocallyConnectedSpace X := by
  rw [locallyConnectedSpace_iff_connectedComponentIn_open]
  intro U hU x hxU
  have : NoetherianSpace U := inferInstance
  let S : Set (Set U) := irreducibleComponents U
  have hfin : S.Finite := NoetherianSpace.finite_irreducibleComponents
  let K : Set U := connectedComponent ⟨x, hxU⟩
  let T : Set (Set U) := {C ∈ S | Disjoint C K}
  have hT_fin : T.Finite := hfin.subset fun _ h ↦ h.1
  have hT_closed : IsClosed (⋃₀ T) :=
    hT_fin.isClosed_sUnion fun C hC ↦ isClosed_of_mem_irreducibleComponents C hC.1
  have hK_compl : Kᶜ = ⋃₀ T := by
    ext y
    constructor
    · intro hyK
      have hyU : y ∈ ⋃₀ irreducibleComponents U := by
        rw [sUnion_irreducibleComponents]
        exact mem_univ y
      obtain ⟨C, hCS, hyC⟩ := mem_sUnion.1 hyU
      refine mem_sUnion.2 ⟨C, ⟨hCS, ?_⟩, hyC⟩
      rw [Set.disjoint_left]
      intro z hzC hzK
      have hconnC : IsConnected C := hCS.1.isConnected
      have hsub : C ⊆ connectedComponent z := hconnC.subset_connectedComponent hzC
      have hcz : connectedComponent z = K := (connectedComponent_eq hzK).symm
      exact hyK (hcz ▸ hsub hyC)
    · rintro ⟨C, ⟨_, hdisj⟩, hyC⟩
      exact Set.disjoint_left.1 hdisj hyC
  have hK_open_U : IsOpen K := by
    rw [← isClosed_compl_iff, hK_compl]
    exact hT_closed
  have himg : Subtype.val '' K = connectedComponentIn U x := by
    rw [connectedComponentIn_eq_image hxU]
  rw [← himg]
  exact hU.isOpenEmbedding_subtypeVal.isOpenMap _ hK_open_U

/-- Every totally disconnected space is sober: every irreducible closed set is connected, hence a
singleton, and two inseparable points form a connected pair, so the space is `T₀`. -/
theorem soberSpace_of_totallyDisconnected [TotallyDisconnectedSpace X] : SoberSpace X :=
  { sober := fun {S} hSirr hS ↦ by
      have hsub : S.Subsingleton :=
        TotallyDisconnectedSpace.isTotallyDisconnected_univ S (subset_univ S)
          hSirr.isConnected.isPreconnected
      obtain ⟨x, hx⟩ := hSirr.nonempty
      have hSeq : S = {x} := Subset.antisymm (fun y hy ↦ hsub hy hx) (singleton_subset_iff.2 hx)
      refine ⟨x, ?_⟩
      rw [isGenericPoint_def, ← hSeq]
      exact hS.closure_eq
    t0 := fun x y hxy ↦ by
      have hconn : IsPreconnected ({x, y} : Set X) := by
        intro u v hu hv hcov ⟨a, ha, hau⟩ ⟨b, hb, hbv⟩
        have hmem : ∀ z ∈ ({x, y} : Set X), (z ∈ u ↔ x ∈ u) ∧ (z ∈ v ↔ x ∈ v) := by
          rintro z (rfl | rfl)
          · exact ⟨Iff.rfl, Iff.rfl⟩
          · exact ⟨(hxy.mem_open_iff hu).symm, (hxy.mem_open_iff hv).symm⟩
        exact ⟨x, mem_insert x {y}, (hmem a ha).1.1 hau, (hmem b hb).2.1 hbv⟩
      exact TotallyDisconnectedSpace.isTotallyDisconnected_univ {x, y} (subset_univ _) hconn
        (mem_insert x {y}) (mem_insert_of_mem x rfl) }

/-- Every almost discrete space is hereditarily paracompact: every subspace has at most one
non-isolated point, so any open cover admits a pairwise disjoint open refinement. -/
theorem hereditarilyParacompactSpace_of_almostDiscrete [hX : AlmostDiscreteSpace X] :
    HereditarilyParacompactSpace X where
  out S := by
    classical
    obtain ⟨p, -, hiso⟩ := hX.exists_not_isOpen_singleton
    have hisoS : ∀ x : S, x.val ≠ p → IsOpen ({x} : Set S) := fun x hx ↦ by
      have hopen : IsOpen ({x.val} : Set X) := hiso x.val hx
      have heq : ({x} : Set S) = Subtype.val ⁻¹' {x.val} := by ext y; simp [Subtype.ext_iff]
      rw [heq]
      exact hopen.preimage continuous_subtypeVal
    refine ⟨fun ι u hu hcov ↦ ?_⟩
    by_cases hp : p ∈ S
    · have hp_cov : (⟨p, hp⟩ : S) ∈ ⋃ i, u i := hcov ▸ mem_univ _
      obtain ⟨i₀, hi₀⟩ := mem_iUnion.1 hp_cov
      let J := Option {x : S // x ∉ u i₀}
      let v : J → Set S := fun j ↦ match j with
        | none => u i₀
        | some x => {x.val}
      refine ⟨J, v, ?_, ?_, ?_, ?_⟩
      · rintro (_ | ⟨x, hx⟩)
        · exact hu i₀
        · exact hisoS x fun hxp ↦ hx (by
            have : x = ⟨p, hp⟩ := Subtype.ext hxp
            rwa [this])
      · ext x
        simp only [mem_iUnion, mem_univ, iff_true]
        by_cases hx : x ∈ u i₀
        · exact ⟨none, hx⟩
        · exact ⟨some ⟨x, hx⟩, rfl⟩
      · intro x
        by_cases hx : x ∈ u i₀
        · refine ⟨u i₀, (hu i₀).mem_nhds hx, ?_⟩
          have hsub : {j : J | (v j ∩ u i₀).Nonempty} ⊆ {none} := by
            rintro (_ | ⟨y, hy⟩) hne
            · rfl
            · obtain ⟨z, hz1, hz2⟩ := hne
              have hzy : z = y := hz1
              exact (hy (hzy ▸ hz2)).elim
          exact (finite_singleton none).subset hsub
        · have hxp : x.val ≠ p := fun h ↦ hx (by
            have : x = ⟨p, hp⟩ := Subtype.ext h
            rwa [this])
          refine ⟨{x}, (hisoS x hxp).mem_nhds rfl, ?_⟩
          have hsub : {j : J | (v j ∩ {x}).Nonempty} ⊆ {some ⟨x, hx⟩} := by
            rintro (_ | ⟨y, hy⟩) hne
            · obtain ⟨z, hz1, hz2⟩ := hne
              have hzx : z = x := hz2
              exact (hx (hzx ▸ hz1)).elim
            · obtain ⟨z, hz1, hz2⟩ := hne
              have hyx : y = x := hz1.symm.trans hz2
              simp only [mem_singleton_iff]
              congr 1
              exact Subtype.ext hyx
          exact (finite_singleton _).subset hsub
      · rintro (_ | ⟨x, hx⟩)
        · exact ⟨i₀, subset_rfl⟩
        · have hx_cov : x ∈ ⋃ i, u i := hcov ▸ mem_univ _
          obtain ⟨i, hi⟩ := mem_iUnion.1 hx_cov
          exact ⟨i, singleton_subset_iff.2 hi⟩
    · refine ⟨S, fun x ↦ {x}, fun x ↦ hisoS x fun h ↦ hp (h ▸ x.property),
        by ext x; simp, fun x ↦ ⟨{x}, (hisoS x fun h ↦ hp (h ▸ x.property)).mem_nhds rfl,
          (finite_singleton x).subset fun y ⟨z, hz1, hz2⟩ ↦ hz1.symm.trans hz2⟩,
        fun x ↦ let ⟨i, hi⟩ := mem_iUnion.1 (hcov ▸ mem_univ x); ⟨i, singleton_subset_iff.2 hi⟩⟩

/-- Every regular space is coherent: every compact saturated subset of a regular space is closed,
so the intersection of two compact saturated subsets is closed in a compact set, hence compact. -/
theorem coherentSpace_of_regular [RegularSpace X] : CoherentSpace X where
  isCompact_inter K₁ K₂ hK₁ _ hK₂ hS₂ := by
    have isClosed_of_compact_saturated :
        ∀ K : Set X, IsCompact K → IsSaturated K → IsClosed K := fun K hK hS ↦ by
      rw [← isOpen_compl_iff, isOpen_iff_mem_nhds]
      intro x hxK
      have hnot : x ∉ saturation K := by rwa [hS]
      simp only [saturation, mem_sInter, mem_ofPred_eq] at hnot
      push Not at hnot
      obtain ⟨U, ⟨hUo, hKU⟩, hxU⟩ := hnot
      have hsep : ∀ y ∈ K, ∃ V W : Set X,
          IsOpen V ∧ IsOpen W ∧ y ∈ V ∧ Uᶜ ⊆ W ∧ Disjoint V W := by
        intro y hyK
        have hyU : y ∉ Uᶜ := fun h ↦ h (hKU hyK)
        have hdisj : Disjoint (𝓝ˢ Uᶜ) (𝓝 y) := RegularSpace.regular hUo.isClosed_compl hyU
        obtain ⟨W₀, hW₀, V₀, hV₀, hdisj₀⟩ := Filter.disjoint_iff.1 hdisj
        obtain ⟨W, hWo, hUcW, hWW₀⟩ := mem_nhdsSet_iff_exists.1 hW₀
        obtain ⟨V, hVV₀, hVo, hyV⟩ := mem_nhds_iff.1 hV₀
        exact ⟨V, W, hVo, hWo, hyV, hUcW, hdisj₀.symm.mono hVV₀ hWW₀⟩
      choose V W hVo hWo hyV hUcW hVW using fun y : K ↦ hsep y.val y.property
      obtain ⟨t, ht⟩ := hK.elim_finite_subcover V hVo fun y hy ↦
        mem_iUnion.2 ⟨⟨y, hy⟩, hyV ⟨y, hy⟩⟩
      let O : Set X := ⋂ y ∈ t, W y
      have hOo : IsOpen O := t.finite_toSet.isOpen_biInter fun y _ ↦ hWo y
      have hxO : x ∈ O := mem_iInter₂.2 fun y _ ↦ hUcW y hxU
      refine Filter.mem_of_superset (hOo.mem_nhds hxO) fun z hzO hzK ↦ ?_
      obtain ⟨y, hyt, hzVy⟩ := mem_iUnion₂.1 (ht hzK)
      exact Set.disjoint_left.1 (hVW y) hzVy (mem_iInter₂.1 hzO y hyt)
    exact hK₁.inter_right (isClosed_of_compact_saturated K₂ hK₂ hS₂)

/-! ### Obstructions from containing `βℕ` -/

/-- A space containing a copy of `βℕ` is not anticompact. -/
theorem not_anticompactSpace_of_containsBetaNat [hX : ContainsBetaNat X] :
    ¬AnticompactSpace X := by
  intro hA
  obtain ⟨f, hf⟩ := hX.out
  have : Infinite (Ultrafilter ℕ) := Infinite.of_injective pure Ultrafilter.pure_injective
  have hcomp : IsCompact (range f) := isCompact_range hf.continuous
  have hfin : (range f).Finite := hA.finite_of_isCompact (range f) hcomp
  have hinf : (range f).Infinite := infinite_range_of_injective hf.injective
  exact hinf hfin

/-- A space containing a copy of `βℕ` is not Noetherian. -/
theorem not_noetherianSpace_of_containsBetaNat [hX : ContainsBetaNat X] :
    ¬NoetherianSpace X := by
  intro hN
  obtain ⟨f, hf⟩ := hX.out
  let s : Set X := range (f ∘ (pure : ℕ → Ultrafilter ℕ))
  have hcomp : IsCompact s := NoetherianSpace.isCompact s
  have hopen_nat : ∀ n : ℕ, IsOpen ({(pure n : Ultrafilter ℕ)} : Set (Ultrafilter ℕ)) := fun n ↦ by
    have : ({(pure n : Ultrafilter ℕ)} : Set (Ultrafilter ℕ)) =
        {u : Ultrafilter ℕ | ({n} : Set ℕ) ∈ u} := by
      ext u
      simp only [mem_singleton_iff, mem_ofPred_eq]
      constructor
      · rintro rfl; exact rfl
      · intro h
        exact Ultrafilter.eq_of_le (le_pure_iff.2 h)
    rw [this]
    exact ultrafilter_isOpen_basic {n}
  have hopen_s : ∀ n : ℕ, ∃ U : Set X, IsOpen U ∧ U ∩ s = {f (pure n)} := fun n ↦ by
    have h1 := hopen_nat n
    rw [hf.isInducing.isOpen_iff] at h1
    obtain ⟨U, hU, hpre⟩ := h1
    refine ⟨U, hU, ?_⟩
    ext y
    constructor
    · rintro ⟨hyU, ⟨m, rfl⟩⟩
      have hm : (pure m : Ultrafilter ℕ) ∈ f ⁻¹' U := hyU
      rw [hpre] at hm
      simp only [mem_singleton_iff] at hm
      exact congrArg f hm
    · rintro rfl
      refine ⟨?_, ⟨n, rfl⟩⟩
      change (pure n : Ultrafilter ℕ) ∈ f ⁻¹' U
      rw [hpre]; rfl
  choose U hUo hUi using hopen_s
  obtain ⟨t, ht⟩ := hcomp.elim_finite_subcover U hUo fun y hy ↦ by
    obtain ⟨n, rfl⟩ := hy
    exact mem_iUnion.2 ⟨n, (hUi n ▸ mem_singleton (f (pure n))).1⟩
  have hsub : (Set.univ : Set ℕ) ⊆ (t : Set ℕ) := fun n _ ↦ by
    obtain ⟨m, hmt, hm⟩ := mem_iUnion₂.1 (ht ⟨n, rfl⟩)
    have hmem : f (pure n) ∈ U m ∩ s := ⟨hm, ⟨n, rfl⟩⟩
    rw [hUi m] at hmem
    have heq : n = m := Ultrafilter.pure_injective (hf.injective hmem)
    exact heq ▸ hmt
  exact Set.infinite_univ (t.finite_toSet.subset hsub)

/-- A space containing a copy of `βℕ` is not scattered. -/
theorem not_scatteredSpace_of_containsBetaNat [hX : ContainsBetaNat X] :
    ¬ScatteredSpace X := by
  intro hSc
  obtain ⟨f, hf⟩ := hX.out
  apply StoneCechNaturals.not_scatteredSpace
  refine ⟨fun s hs ↦ ?_⟩
  have hf_img : f '' s = ∅ := hSc.eq_empty_of_preperfect (f '' s) fun y hy ↦ by
    obtain ⟨x, hxs, rfl⟩ := hy
    have hx := hs x hxs
    rw [accPt_iff_nhds] at hx ⊢
    intro U hU
    obtain ⟨z, ⟨hzU, hzs⟩, hzx⟩ := hx (f ⁻¹' U) (hf.continuous.continuousAt.preimage_mem_nhds hU)
    exact ⟨f z, ⟨hzU, ⟨z, hzs, rfl⟩⟩, fun h ↦ hzx (hf.injective h)⟩
  simpa using hf_img

private theorem metrizableSpace_betaNat_of_continuous {Z : Type u} [TopologicalSpace Z]
    [MetrizableSpace Z] (f : Ultrafilter ℕ → Z) (hcont : Continuous f)
    (hinj : Function.Injective f) : MetrizableSpace (Ultrafilter ℕ) :=
  (hcont.isClosedEmbedding hinj).isEmbedding.metrizableSpace

/-- A space containing a copy of `βℕ` is not submetrizable (a compact subspace of a submetrizable
space is metrizable, hence sequentially compact, contradicting
`¬SeqCompactSpace (Ultrafilter ℕ)`). -/
theorem not_submetrizableSpace_of_containsBetaNat [hX : ContainsBetaNat X] :
    ¬SubmetrizableSpace X := by
  intro hSub
  obtain ⟨f, hf⟩ := hX.out
  have hopen : ∀ U : Set X, IsOpen U → IsOpen (f ⁻¹' U) :=
    fun U hU ↦ hf.continuous.isOpen_preimage U hU
  have hfi := hf.injective
  obtain ⟨t, hle, hmet⟩ := hSub.exists_metrizable_le
  have hcont : @Continuous (Ultrafilter ℕ) X _ t f :=
    (@continuous_def (Ultrafilter ℕ) X _ t f).2 fun U hU ↦ hopen U (hle U hU)
  have hmet_beta : MetrizableSpace (Ultrafilter ℕ) :=
    @metrizableSpace_betaNat_of_continuous X t hmet f hcont hfi
  have hseq : SeqCompactSpace (Ultrafilter ℕ) := inferInstance
  exact StoneCechNaturals.not_seqCompactSpace hseq

/-- A space containing a copy of `βℕ` is not hereditarily Lindelöf (since `βℕ` contains a discrete
subspace of cardinality `𝔠`). -/
theorem not_hereditarilyLindelofSpace_of_containsBetaNat [hX : ContainsBetaNat X] :
    ¬HereditarilyLindelofSpace X := by
  intro hHL
  obtain ⟨f, hf⟩ := hX.out
  obtain ⟨s, hds, hcard⟩ := StoneCechNaturals.exists_discreteTopology_continuum_le_mk
  have hL : IsLindelof (f '' s) := hHL.isLindelof (f '' s)
  have hopen_s : ∀ x : s, ∃ U : Set X, IsOpen U ∧ U ∩ (f '' s) = {f x.val} := fun x ↦ by
    have h1 : IsOpen ({x} : Set s) := @isOpen_discrete s _ hds {x}
    rw [isOpen_induced_iff] at h1
    obtain ⟨V, hV, hVs⟩ := h1
    rw [hf.isInducing.isOpen_iff] at hV
    obtain ⟨U, hU, hpre⟩ := hV
    refine ⟨U, hU, ?_⟩
    ext y
    constructor
    · rintro ⟨hyU, ⟨z, hzs, rfl⟩⟩
      have hzV : z ∈ V := hpre ▸ hyU
      have hzx : (⟨z, hzs⟩ : s) ∈ ({x} : Set s) := hVs ▸ hzV
      rw [mem_singleton_iff] at hzx
      exact congrArg (fun w : s ↦ f w.val) hzx
    · rintro rfl
      have hxV : x.val ∈ V := by
        have : x ∈ Subtype.val ⁻¹' V := by rw [hVs]; rfl
        exact this
      exact ⟨by rw [← mem_preimage, hpre]; exact hxV, ⟨x.val, x.property, rfl⟩⟩
  choose U hUo hUi using hopen_s
  obtain ⟨t, ht_cnt, ht_cov⟩ := hL.elim_countable_subcover U hUo fun y hy ↦ by
    obtain ⟨z, hzs, rfl⟩ := hy
    exact mem_iUnion.2 ⟨⟨z, hzs⟩, (hUi ⟨z, hzs⟩ ▸ mem_singleton (f z)).1⟩
  have hsub : (Set.univ : Set s) ⊆ t := fun x _ ↦ by
    obtain ⟨z, hzt, hzU⟩ := mem_iUnion₂.1 (ht_cov ⟨x.val, x.property, rfl⟩)
    have hmem : f x.val ∈ U z ∩ (f '' s) := ⟨hzU, ⟨x.val, x.property, rfl⟩⟩
    rw [hUi z] at hmem
    have hxz : x = z := Subtype.ext (hf.injective hmem)
    exact hxz ▸ hzt
  have hcnt : Countable s := Set.countable_univ_iff.1 (ht_cnt.mono hsub)
  have hle : #s ≤ ℵ₀ := mk_le_aleph0
  exact (aleph0_lt_continuum.trans_le hcard).not_ge hle

/-! ### Concrete space witnesses -/

/-- The discrete real line has a closed discrete subset of cardinality `𝔠` (namely `univ`). -/
theorem discreteReals_closedDiscreteContinuum :
    ∃ s : Set (WithDiscreteTopology ℝ), IsClosed s ∧ IsDiscrete s ∧ (𝔠 : Cardinal.{0}) ≤ #s := by
  refine ⟨Set.univ, isClosed_univ, isDiscrete_iff_discreteTopology.2 inferInstance, ?_⟩
  rw [mk_univ, mk_congr (WithTopology.equiv ℝ ⊥), mk_real]

/-- The set `Set (Set ℝ)` of cardinality `2 ^ (2 ^ 𝔠) > 2 ^ 𝔠`. -/
abbrev SuperContinuum : Type := Set (Set ℝ)

/-- `SuperContinuum` has cardinality strictly greater than `2 ^ 𝔠`. -/
theorem superContinuum_not_cardinalityAtMostTwoToContinuum :
    ¬(#SuperContinuum ≤ (2 : Cardinal.{0}) ^ 𝔠) := by
  have hmk : #SuperContinuum = (2 : Cardinal.{0}) ^ ((2 : Cardinal.{0}) ^ 𝔠) := by
    simp [SuperContinuum, mk_set, mk_real]
  rw [hmk]
  exact (cantor ((2 : Cardinal.{0}) ^ 𝔠)).not_ge

/-- `SuperContinuum` is uncountable. -/
theorem superContinuum_uncountable : Uncountable SuperContinuum := by
  rw [← aleph0_lt_mk_iff]
  exact (aleph0_lt_continuum.trans (cantor 𝔠)).trans (by
    have : #SuperContinuum = (2 : Cardinal.{0}) ^ ((2 : Cardinal.{0}) ^ 𝔠) := by
      simp [SuperContinuum, mk_set, mk_real]
    rw [this]
    exact cantor ((2 : Cardinal.{0}) ^ 𝔠))

/-- The discrete double power set of the reals, of cardinality `2 ^ (2 ^ 𝔠) > 2 ^ 𝔠`. -/
abbrev DiscreteSuperContinuum : Type := WithDiscreteTopology SuperContinuum

/-- `DiscreteSuperContinuum` is uncountable. -/
theorem discreteSuperContinuum_uncountable : Uncountable DiscreteSuperContinuum := by
  have : Uncountable SuperContinuum := superContinuum_uncountable
  exact (WithTopology.equiv SuperContinuum ⊥).symm.injective.uncountable

/-- `DiscreteSuperContinuum` has cardinality strictly greater than `2 ^ 𝔠`. -/
theorem discreteSuperContinuum_not_cardinalityAtMostTwoToContinuum :
    ¬(#DiscreteSuperContinuum ≤ (2 : Cardinal.{0}) ^ 𝔠) := by
  rw [mk_congr (WithTopology.equiv SuperContinuum ⊥)]
  exact superContinuum_not_cardinalityAtMostTwoToContinuum

/-- `SuperContinuum` with the indiscrete topology is nontrivial. -/
theorem indiscreteSuperContinuum_nontrivial : Nontrivial (WithTopology SuperContinuum ⊤) := by
  have : Uncountable SuperContinuum := superContinuum_uncountable
  have : Uncountable (WithTopology SuperContinuum ⊤) :=
    (WithTopology.equiv SuperContinuum ⊤).symm.injective.uncountable
  infer_instance

/-- `SuperContinuum` with the indiscrete topology has cardinality strictly greater than `2 ^ 𝔠`. -/
theorem indiscreteSuperContinuum_not_cardinalityAtMostTwoToContinuum :
    ¬(#(WithTopology SuperContinuum ⊤) ≤ (2 : Cardinal.{0}) ^ 𝔠) := by
  rw [mk_congr (WithTopology.equiv SuperContinuum ⊤)]
  exact superContinuum_not_cardinalityAtMostTwoToContinuum

end TopologyByExample.SizeTwoGapResolutions
