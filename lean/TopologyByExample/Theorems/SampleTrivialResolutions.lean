/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Convex.Contractible
public import Mathlib.Topology.NoetherianSpace
public import Mathlib.Topology.Spectral.Prespectral
public import TopologyByExample.Operators.ConsolidatedPart01
public import TopologyByExample.Operators.ConsolidatedPart02
public import TopologyByExample.Theorems.CocountableTopology
public import TopologyByExample.Theorems.DispersionPoint
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.HasClosedPoint
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.Indiscrete
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.PSpaces
public import TopologyByExample.Theorems.SizeThreeGapResolutions
public import TopologyByExample.Theorems.SmallClasses
public import TopologyByExample.Theorems.Submetrizable
public import TopologyByExample.Theorems.UniqueSequentialLimits

/-!
# Elementary resolutions from the 1,000-triple size-3 sample audit

Elementary implication theorems:
* `noetherian ∧ unique-sequential-limits ⇒ finite`
* `t0 ∧ has-dispersion-point ⇒ has-closed-point`
* `noetherian ∧ scattered ⇒ finite`
* `strongly-2-homogeneous ∧ uniquely-homogeneous ⇒ finite`
* `strongly-locally-homogeneous ∧ uniquely-homogeneous ⇒ finite`
* `uniquely-homogeneous ∧ homeomorphism-fixed-point-property ⇒ finite`
* `homogeneous ∧ abelian-homeomorphism-group ⇒ uniquely-homogeneous`
* `compact-open-basis ∧ regular ⇒ zero-dimensional`
* `scattered ⇒ t-d`
* `almost-discrete ⇒ scattered`

Plus elementary space witnesses on `L1SuperContinuum` (`contractible`,
`admits-topological-group-structure`, `¬abelian-homeomorphism-group`,
`¬torsion-homeomorphism-group`) and `CocountableTopology` (`p-space`).

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.SampleTrivialResolutions

universe u

/-! ### 1. Noetherian + unique sequential limits ⇒ finite -/

/-- A Noetherian space with unique sequential limits is finite: any minimal infinite closed set
would carry the cofinite topology, so any injective sequence in it would converge to every point. -/
theorem finite_of_noetherian_uniqueSequentialLimits {X : Type u} [TopologicalSpace X]
    [NoetherianSpace X] [UniqueSequentialLimitsSpace X] : Finite X := by
  classical
  by_contra hinf
  have : Infinite X := not_finite_iff_infinite.mp hinf
  let S : Set (Closeds X) := {F : Closeds X | (F : Set X).Infinite}
  have hSne : S.Nonempty := ⟨⊤, Set.infinite_univ⟩
  obtain ⟨K, hKinf, hKmin⟩ := (wellFounded_lt (α := Closeds X)).has_min S hSne
  have hprop_fin : ∀ F : Closeds X, (F : Set X) ⊂ (K : Set X) → (F : Set X).Finite := by
    intro F hFK
    by_contra hFinf
    exact hKmin F hFinf hFK
  have : Infinite (K : Set X) := Set.infinite_coe_iff.mpr hKinf
  let emb : ℕ ↪ (K : Set X) := Infinite.natEmbedding (K : Set X)
  let f : ℕ → X := fun n ↦ (emb n).val
  have hf_inj : Function.Injective f := Subtype.val_injective.comp emb.injective
  have hf_mem : ∀ n, f n ∈ (K : Set X) := fun n ↦ (emb n).property
  have ha_ne_b : f 0 ≠ f 1 := fun h ↦ by
    have := hf_inj h; omega
  have htend : ∀ y ∈ (K : Set X), Tendsto f atTop (𝓝 y) := by
    intro y hy
    rw [tendsto_nhds]
    intro U hUo hyU
    let F : Closeds X := ⟨(K : Set X) \ U, K.isClosed.sdiff hUo⟩
    have hFsub : (F : Set X) ⊂ (K : Set X) :=
      ssubset_iff_subset_ne.mpr ⟨sdiff_subset, fun heq ↦ by
        have hmem : y ∈ (F : Set X) := heq.symm ▸ hy
        exact hmem.2 hyU⟩
    have hFfin : (F : Set X).Finite := hprop_fin F hFsub
    have hpre_fin : (f ⁻¹' (F : Set X)).Finite := hFfin.preimage hf_inj.injOn
    have hev : ∀ᶠ n in (atTop : Filter ℕ), n ∉ f ⁻¹' (F : Set X) := by
      rw [← Nat.cofinite_eq_atTop, eventually_cofinite]
      convert hpre_fin using 1
      ext n; simp
    filter_upwards [hev] with n hn
    by_contra hnotU
    exact hn ⟨hf_mem n, hnotU⟩
  exact ha_ne_b (UniqueSequentialLimitsSpace.eq_of_tendsto
    (htend (f 0) (hf_mem 0)) (htend (f 1) (hf_mem 1)))

/-! ### 2. T₀ + dispersion point ⇒ has closed point -/

/-- Every T₀ space with a dispersion point has a closed point. -/
theorem hasClosedPoint_of_t0_hasDispersionPoint {X : Type u} [TopologicalSpace X]
    [T0Space X] [HasDispersionPoint X] : HasClosedPoint X := by
  obtain ⟨p, hp⟩ := HasDispersionPoint.exists_point (X := X)
  by_cases hpc : IsClosed ({p} : Set X)
  · exact ⟨p, hpc⟩
  · have hne : (closure ({p} : Set X) \ {p}).Nonempty := by
      by_contra hempty
      rw [Set.not_nonempty_iff_eq_empty, Set.sdiff_eq_empty] at hempty
      have heq : closure ({p} : Set X) = {p} :=
        Subset.antisymm hempty subset_closure
      exact hpc (heq ▸ isClosed_closure)
    obtain ⟨y, hyp, hyp_ne⟩ := hne
    have hpy : p ∉ closure ({y} : Set X) := by
      intro hmem
      have h_insep : Inseparable y p := by
        rw [inseparable_iff_closure_eq]
        exact Subset.antisymm
          (closure_minimal (singleton_subset_iff.mpr hyp) isClosed_closure)
          (closure_minimal (singleton_subset_iff.mpr hmem) isClosed_closure)
      exact hyp_ne (h_insep.eq)
    have hsub : closure ({y} : Set X) ⊆ ({p} : Set X)ᶜ := fun z hz hzp ↦ by
      subst hzp; exact hpy hz
    have hpre : IsPreconnected (closure ({y} : Set X)) :=
      isPreconnected_singleton.closure
    have hss : (closure ({y} : Set X)).Subsingleton := hp _ hsub hpre
    have hcl : closure ({y} : Set X) = {y} :=
      Subset.antisymm (fun z hz ↦ hss hz (subset_closure rfl)) subset_closure
    exact ⟨y, hcl ▸ isClosed_closure⟩

/-! ### 3. Noetherian + scattered ⇒ finite -/

/-- Every Noetherian scattered space is finite (without any separation axiom). -/
theorem finite_of_noetherian_scattered {X : Type u} [TopologicalSpace X]
    [NoetherianSpace X] [ScatteredSpace X] : Finite X := by
  classical
  by_contra hinf
  have : Infinite X := not_finite_iff_infinite.mp hinf
  let S : Set (Closeds X) := {F : Closeds X | (F : Set X).Infinite}
  obtain ⟨K, hKinf, hKmin⟩ :=
    (wellFounded_lt (α := Closeds X)).has_min S ⟨⊤, Set.infinite_univ⟩
  have hnotpp : ¬Preperfect (K : Set X) := fun hpp ↦
    hKinf.nonempty.ne_empty (ScatteredSpace.eq_empty_of_preperfect (K : Set X) hpp)
  rw [Preperfect] at hnotpp
  push Not at hnotpp
  obtain ⟨x, hxK, hxnot⟩ := hnotpp
  rw [accPt_iff_nhds] at hxnot
  push Not at hxnot
  obtain ⟨U, hUmem, hUdisj⟩ := hxnot
  obtain ⟨V, hVU, hVo, hxV⟩ := mem_nhds_iff.mp hUmem
  let K' : Closeds X := ⟨(K : Set X) \ V, K.isClosed.sdiff hVo⟩
  have hK'sub : (K' : Set X) ⊂ (K : Set X) :=
    ssubset_iff_subset_ne.mpr ⟨sdiff_subset, fun heq ↦ by
      have hmem : x ∈ (K' : Set X) := heq.symm ▸ hxK
      exact hmem.2 hxV⟩
  have hK'eq : (K' : Set X) = (K : Set X) \ {x} := by
    ext z
    simp only [K', Closeds.coe_mk, Set.mem_sdiff]
    constructor
    · rintro ⟨hzK, hzV⟩
      exact ⟨hzK, fun hzx ↦ hzV (hzx ▸ hxV)⟩
    · rintro ⟨hzK, hzx⟩
      exact ⟨hzK, fun hzV ↦ hzx (hUdisj z ⟨hVU hzV, hzK⟩)⟩
  have hK'inf : (K' : Set X).Infinite := by
    rw [hK'eq]
    exact hKinf.sdiff (finite_singleton x)
  exact hKmin K' hK'inf hK'sub

/-! ### 4. Strongly 2-homogeneous + uniquely homogeneous ⇒ finite -/

/-- Every strongly 2-homogeneous, uniquely homogeneous space has at most 2 points (hence is
finite). -/
theorem finite_of_stronglyTwoHomogeneous_uniquelyHomogeneous {X : Type u} [TopologicalSpace X]
    [StronglyTwoHomogeneousSpace X] [UniquelyHomogeneousSpace X] : Finite X := by
  classical
  by_contra hinf
  have : Infinite X := not_finite_iff_infinite.mp hinf
  obtain ⟨a, b, hab⟩ := exists_pair_ne X
  obtain ⟨c, hc⟩ := Infinite.exists_notMem_finset ({a, b} : Finset X)
  simp only [Finset.mem_insert, Finset.mem_singleton, not_or] at hc
  obtain ⟨h, ha, hb⟩ := StronglyTwoHomogeneousSpace.out a b a c hab (Ne.symm hc.1)
  have heq : h = Homeomorph.refl X :=
    (UniquelyHomogeneousSpace.out a a).unique ha rfl
  rw [heq] at hb
  exact hc.2 hb.symm

/-! ### 5. Strongly locally homogeneous + uniquely homogeneous ⇒ finite -/

/-- Helper: a space where every bijection is a homeomorphism and that is uniquely homogeneous
has at most 2 points. -/
private lemma finite_of_all_equiv_homeo_uniquelyHomogeneous {X : Type u} [TopologicalSpace X]
    [UniquelyHomogeneousSpace X] (hall : ∀ e : X ≃ X, Continuous e ∧ Continuous e.symm) :
    Finite X := by
  classical
  by_contra hinf
  have : Infinite X := not_finite_iff_infinite.mp hinf
  obtain ⟨a, b, hab⟩ := exists_pair_ne X
  obtain ⟨c, hc⟩ := Infinite.exists_notMem_finset ({a, b} : Finset X)
  simp only [Finset.mem_insert, Finset.mem_singleton, not_or] at hc
  let e : X ≃ X := Equiv.swap b c
  let h : X ≃ₜ X := ⟨e, (hall e).1, (hall e).2⟩
  have ha : h a = a := Equiv.swap_apply_of_ne_of_ne hab (Ne.symm hc.1)
  have heq : h = Homeomorph.refl X := (UniquelyHomogeneousSpace.out a a).unique ha rfl
  have hb : h b = c := Equiv.swap_apply_left b c
  rw [heq] at hb
  exact hc.2 hb.symm

/-- Every strongly locally homogeneous, uniquely homogeneous space is finite. -/
theorem finite_of_stronglyLocallyHomogeneous_uniquelyHomogeneous {X : Type u} [TopologicalSpace X]
    [StronglyLocallyHomogeneousSpace X] [UniquelyHomogeneousSpace X] : Finite X := by
  classical
  by_cases hproper : ∃ (U : Set X) (x y z : X),
      IsOpen U ∧ x ∈ U ∧ y ∈ U ∧ x ≠ y ∧ z ∉ U ∧
      (∀ a ∈ U, ∀ b ∈ U, ∃ h : X ≃ₜ X, h a = b ∧ ∀ w, w ∉ U → h w = w)
  · obtain ⟨U, x, y, z, _, hxU, hyU, hxy, hzU, htrans⟩ := hproper
    obtain ⟨h, hxy', hfix⟩ := htrans x hxU y hyU
    have hz : h z = z := hfix z hzU
    have heq : h = Homeomorph.refl X := (UniquelyHomogeneousSpace.out z z).unique hz rfl
    rw [heq] at hxy'
    exact (hxy hxy').elim
  · by_cases hsing : ∃ x : X, IsOpen ({x} : Set X)
    · obtain ⟨x₀, hx₀⟩ := hsing
      have : DiscreteTopology X := by
        rw [discreteTopology_iff_isOpen_singleton]
        intro x
        obtain ⟨h, hh, _⟩ := UniquelyHomogeneousSpace.out x₀ x
        have heq : ({x} : Set X) = h '' {x₀} := by simp [hh]
        rw [heq]
        exact h.isOpenMap _ hx₀
      exact finite_of_all_equiv_homeo_uniquelyHomogeneous fun e ↦
        ⟨continuous_of_discreteTopology, continuous_of_discreteTopology⟩
    · have hind : ∀ W : Set X, IsOpen W → W.Nonempty → W = Set.univ := by
        intro W hWo ⟨x, hxW⟩
        obtain ⟨U, hUo, hxU, hUW, htrans⟩ := StronglyLocallyHomogeneousSpace.out x W hWo hxW
        by_contra hWne
        have hUne : U ≠ Set.univ := fun h ↦
          hWne (Set.eq_univ_of_subset hUW (by rw [h]))
        obtain ⟨z, hzU⟩ : ∃ z, z ∉ U := by
          by_contra hall; push Not at hall; exact hUne (Set.eq_univ_of_forall hall)
        have hUnotSing : ∃ y ∈ U, x ≠ y := by
          by_contra hall; push Not at hall
          have hUeq : U = {x} := Set.Subset.antisymm (fun y hy ↦ (hall y hy).symm)
            (singleton_subset_iff.mpr hxU)
          exact hsing ⟨x, hUeq ▸ hUo⟩
        obtain ⟨y, hyU, hxy⟩ := hUnotSing
        exact hproper ⟨U, x, y, z, hUo, hxU, hyU, hxy, hzU, htrans⟩
      exact finite_of_all_equiv_homeo_uniquelyHomogeneous fun e ↦
        ⟨continuous_def.mpr fun s hs ↦ by
            rcases s.eq_empty_or_nonempty with rfl | hne
            · simp
            · rw [hind s hs hne]; exact isOpen_univ,
         continuous_def.mpr fun s hs ↦ by
            rcases s.eq_empty_or_nonempty with rfl | hne
            · simp
            · rw [hind s hs hne]; exact isOpen_univ⟩

/-! ### 6. Uniquely homogeneous + homeomorphism fixed-point property ⇒ finite -/

/-- A uniquely homogeneous space with the homeomorphism fixed-point property has at most one
point, hence is finite. -/
theorem finite_of_uniquelyHomogeneous_homeomorphismFixedPointProperty {X : Type u}
    [TopologicalSpace X] [UniquelyHomogeneousSpace X] [HomeomorphismFixedPointProperty X] :
    Finite X := by
  have : Subsingleton X := ⟨fun x y ↦ by
    obtain ⟨h, hxy, _⟩ := UniquelyHomogeneousSpace.out x y
    obtain ⟨z, hz⟩ := HomeomorphismFixedPointProperty.out h
    have heq : h = Homeomorph.refl X := (UniquelyHomogeneousSpace.out z z).unique hz rfl
    rw [heq] at hxy
    exact hxy⟩
  infer_instance

/-! ### 7. Homogeneous + abelian homeomorphism group ⇒ uniquely homogeneous -/

/-- If `Homeo(X)` is abelian and acts transitively on `X`, then it acts sharply transitively:
every homogeneous space with an abelian homeomorphism group is uniquely homogeneous. -/
theorem uniquelyHomogeneous_of_homogeneous_abelianHomeo {X : Type u} [TopologicalSpace X]
    [HomogeneousSpace X] [AbelianHomeomorphismGroup X] : UniquelyHomogeneousSpace X := by
  refine ⟨fun x y ↦ ?_⟩
  obtain ⟨h, hxy⟩ := HomogeneousSpace.out x y
  refine ⟨h, hxy, fun g hgy ↦ ?_⟩
  ext z
  obtain ⟨k, hkz⟩ := HomogeneousSpace.out x z
  have hgk : k.trans g = g.trans k := AbelianHomeomorphismGroup.out k g
  have hhk : k.trans h = h.trans k := AbelianHomeomorphismGroup.out k h
  have h1 : g z = k (g x) := by
    have := congrArg (fun f : X ≃ₜ X ↦ f x) hgk
    simpa [Homeomorph.trans_apply, hkz] using this
  have h2 : h z = k (h x) := by
    have := congrArg (fun f : X ≃ₜ X ↦ f x) hhk
    simpa [Homeomorph.trans_apply, hkz] using this
  rw [h1, h2, hgy, hxy]

/-! ### 8. Compact open basis + regular ⇒ zero-dimensional -/

/-- In a regular space, every compact open set is clopen, so a basis of compact open sets is a
basis of clopen sets. -/
theorem zeroDimensional_of_prespectral_regular {X : Type u} [TopologicalSpace X]
    [PrespectralSpace X] [RegularSpace X] : ZeroDimensionalSpace X := by
  have hclopen : ∀ K : Set X, IsOpen K → IsCompact K → IsClopen K := by
    intro K hKo hKc
    refine ⟨?_, hKo⟩
    rw [← isOpen_compl_iff, isOpen_iff_mem_nhds]
    intro y hy
    have hsep : ∀ x : K, ∃ U V : Set X,
        IsOpen U ∧ IsOpen V ∧ (x : X) ∈ U ∧ y ∈ V ∧ Disjoint U V := by
      intro ⟨x, hx⟩
      have hKcl : IsClosed Kᶜ := hKo.isClosed_compl
      have hxnot : x ∉ Kᶜ := fun h ↦ h hx
      have hdisj := RegularSpace.regular hKcl hxnot
      rw [((hasBasis_nhdsSet Kᶜ).disjoint_iff (nhds_basis_opens x))] at hdisj
      obtain ⟨V, ⟨hVo, hKV⟩, U, ⟨hxU, hUo⟩, hUV⟩ := hdisj
      exact ⟨U, V, hUo, hVo, hxU, hKV hy, hUV.symm⟩
    choose U V hUo hVo hxU hyV hdisj using hsep
    obtain ⟨t, ht⟩ := hKc.elim_finite_subcover U hUo fun x hx ↦
      mem_iUnion.mpr ⟨⟨x, hx⟩, hxU ⟨x, hx⟩⟩
    refine mem_nhds_iff.mpr ⟨⋂ x ∈ t, V x, ?_, isOpen_biInter_finset fun x _ ↦ hVo x,
      mem_iInter₂.mpr fun x _ ↦ hyV x⟩
    intro z hz hzK
    obtain ⟨x, hxt, hzx⟩ := mem_iUnion₂.mp (ht hzK)
    exact Set.disjoint_left.mp (hdisj x) hzx (mem_iInter₂.mp hz x hxt)
  rw [zeroDimensionalSpace_iff_isTopologicalBasis_isClopen]
  refine isTopologicalBasis_of_isOpen_of_nhds (fun s hs ↦ hs.2) fun x U hxU hUo ↦ ?_
  obtain ⟨K, ⟨hKo, hKc⟩, hxK, hKU⟩ :=
    PrespectralSpace.isTopologicalBasis.exists_subset_of_mem_open hxU hUo
  exact ⟨K, hclopen K hKo hKc, hxK, hKU⟩

/-! ### 9. Scattered ⇒ T_D -/

/-- Every scattered space is T_D (every singleton is locally closed, without any separation
axiom). -/
theorem tdSpace_of_scattered {X : Type u} [TopologicalSpace X] [ScatteredSpace X] :
    TDSpace X := by
  refine ⟨fun x ↦ ?_⟩
  let F : Set X := closure ({x} : Set X)
  have hFne : F.Nonempty := ⟨x, subset_closure rfl⟩
  have hnotpp : ¬Preperfect F := fun hpp ↦
    hFne.ne_empty (ScatteredSpace.eq_empty_of_preperfect F hpp)
  rw [Preperfect] at hnotpp
  push Not at hnotpp
  obtain ⟨y, hyF, hynot⟩ := hnotpp
  rw [accPt_iff_nhds] at hynot
  push Not at hynot
  obtain ⟨U, hUmem, hUdisj⟩ := hynot
  obtain ⟨V, hVU, hVo, hyV⟩ := mem_nhds_iff.mp hUmem
  have hxV : x ∈ V := by
    have hne := mem_closure_iff.mp hyF V hVo hyV
    obtain ⟨z, hzV, hzx⟩ := hne
    rwa [mem_singleton_iff.mp hzx] at hzV
  have hxy : x = y := hUdisj x ⟨hVU hxV, subset_closure rfl⟩
  subst hxy
  have heq : ({x} : Set X) = V ∩ F := by
    ext z
    simp only [mem_singleton_iff, mem_inter_iff]
    constructor
    · rintro rfl; exact ⟨hxV, subset_closure rfl⟩
    · rintro ⟨hzV, hzF⟩
      exact hUdisj z ⟨hVU hzV, hzF⟩
  rw [heq]
  exact hVo.isLocallyClosed.inter isClosed_closure.isLocallyClosed

/-! ### 10. Almost discrete ⇒ scattered -/

/-- Every almost discrete space is scattered: any nonempty subset either contains an isolated
point of the space, or is the singleton of the unique non-isolated point. -/
theorem scattered_of_almostDiscrete {X : Type u} [TopologicalSpace X] [AlmostDiscreteSpace X] :
    ScatteredSpace X := by
  obtain ⟨p, _, hiso⟩ := AlmostDiscreteSpace.exists_not_isOpen_singleton (X := X)
  refine ⟨fun s hs ↦ ?_⟩
  by_contra hne
  obtain ⟨x, hx⟩ := Set.ne_empty_iff_nonempty.mp hne
  by_cases hxp : x = p
  · subst hxp
    have hacc : AccPt x (𝓟 s) := hs x hx
    rw [accPt_iff_nhds] at hacc
    obtain ⟨y, ⟨_, hyS⟩, hyp⟩ := hacc univ univ_mem
    have hyacc : AccPt y (𝓟 s) := hs y hyS
    rw [accPt_iff_nhds] at hyacc
    obtain ⟨z, ⟨hzy, _⟩, hzne⟩ := hyacc {y} ((hiso y hyp).mem_nhds rfl)
    exact hzne (mem_singleton_iff.mp hzy)
  · have hxacc : AccPt x (𝓟 s) := hs x hx
    rw [accPt_iff_nhds] at hxacc
    obtain ⟨z, ⟨hzx, _⟩, hzne⟩ := hxacc {x} ((hiso x hxp).mem_nhds rfl)
    exact hzne (mem_singleton_iff.mp hzx)

/-! ### 11. Space witnesses on `L1SuperContinuum` and `CocountableTopology` -/

/-- `L1SuperContinuum` is contractible (as a real normed vector space). -/
theorem l1SuperContinuum_contractible :
    ContractibleSpace SizeThreeGapResolutions.L1SuperContinuum := inferInstance

/-- `L1SuperContinuum` admits a topological group structure (under vector addition). -/
theorem l1SuperContinuum_admitsTopologicalGroupStructure :
    AdmitsTopologicalGroupStructure SizeThreeGapResolutions.L1SuperContinuum := by
  let g : Group SizeThreeGapResolutions.L1SuperContinuum := {
    mul := (· + ·)
    one := 0
    inv := Neg.neg
    mul_assoc := add_assoc
    one_mul := zero_add
    mul_one := add_zero
    inv_mul_cancel := neg_add_cancel
  }
  exact ⟨g, @IsTopologicalGroup.mk _ _ g { continuous_mul := continuous_add }
    { continuous_inv := continuous_neg }⟩

/-- `L1SuperContinuum` does not have an abelian homeomorphism group: scaling by `2` does not
commute with translation by a nonzero vector. -/
theorem l1SuperContinuum_not_abelianHomeo :
    ¬AbelianHomeomorphismGroup SizeThreeGapResolutions.L1SuperContinuum := by
  intro ⟨hcomm⟩
  let e : SizeThreeGapResolutions.L1SuperContinuum :=
    lp.single (p := 1) (E := fun _ : SizeTwoGapResolutions.SuperContinuum ↦ ℝ) ∅ (1 : ℝ)
  have he0 : e ≠ 0 := by
    intro h
    have h1 := congrArg (fun f : SizeThreeGapResolutions.L1SuperContinuum ↦ f ∅) h
    simp [e, lp.single_apply] at h1
  let h1 : SizeThreeGapResolutions.L1SuperContinuum ≃ₜ SizeThreeGapResolutions.L1SuperContinuum :=
    Homeomorph.addRight e
  let h2 : SizeThreeGapResolutions.L1SuperContinuum ≃ₜ SizeThreeGapResolutions.L1SuperContinuum :=
    Homeomorph.smulOfNeZero (2 : ℝ) two_ne_zero
  have h := congrArg (fun f ↦ f 0) (hcomm h1 h2)
  change (2 : ℝ) • (0 + e) = (2 : ℝ) • 0 + e at h
  rw [zero_add, smul_zero, zero_add] at h
  have h2e : (2 : ℝ) • e = e + e := two_smul ℝ e
  rw [h2e] at h
  have : e = 0 := by
    have := congrArg (fun x ↦ x - e) h
    simpa using this
  exact he0 this

/-- `L1SuperContinuum` does not have a torsion homeomorphism group: scaling by `2` has infinite
order. -/
theorem l1SuperContinuum_not_torsionHomeo :
    ¬TorsionHomeomorphismGroup SizeThreeGapResolutions.L1SuperContinuum := by
  intro ⟨htors⟩
  let e : SizeThreeGapResolutions.L1SuperContinuum :=
    lp.single (p := 1) (E := fun _ : SizeTwoGapResolutions.SuperContinuum ↦ ℝ) ∅ (1 : ℝ)
  let h : SizeThreeGapResolutions.L1SuperContinuum ≃ₜ SizeThreeGapResolutions.L1SuperContinuum :=
    Homeomorph.smulOfNeZero (2 : ℝ) two_ne_zero
  obtain ⟨n, hn, hpow⟩ := htors h
  have hiter : ∀ k : ℕ, (⇑h)^[k] e = ((2 : ℝ) ^ k) • e := by
    intro k
    induction k with
    | zero => simp
    | succ k ih =>
      rw [Function.iterate_succ_apply', ih, pow_succ', mul_smul]
      rfl
  have heq : ((2 : ℝ) ^ n) • e = e := by
    rw [← hiter n, hpow]
    rfl
  have hval := congrArg (fun f : SizeThreeGapResolutions.L1SuperContinuum ↦ f ∅) heq
  simp only [lp.coeFn_smul, Pi.smul_apply, smul_eq_mul, e, lp.single_apply,
    Pi.single_eq_same, mul_one] at hval
  have hgt : (1 : ℝ) < (2 : ℝ) ^ n := one_lt_pow₀ (by norm_num) (Nat.pos_iff_ne_zero.mp hn)
  exact hgt.ne' hval

/-- Every cocountable topology is a P-space: a countable intersection of open sets is either empty
or has a countable union of countable complements. -/
theorem cocountableTopology_pSpace {X : Type u} :
    PSpace (CocountableTopology X) := by
  refine ⟨fun s hs ↦ ?_⟩
  obtain ⟨U, hUo, hUc, rfl⟩ := hs
  rw [CocountableTopology.isOpen_iff]
  intro hne
  rw [Set.compl_sInter, Set.sUnion_image]
  refine hUc.biUnion fun u hu ↦ ?_
  have hune : u.Nonempty := hne.mono (Set.sInter_subset_of_mem hu)
  exact (CocountableTopology.isOpen_iff.mp (hUo u hu)) hune

/-! ### 12. Elementary operator transfers (`submetrizable`, `p-space`) and `TwoPointIndiscrete` -/

/-- A product of two submetrizable spaces is submetrizable. -/
theorem submetrizableSpace_prod {X Y : Type u} [tX : TopologicalSpace X] [tY : TopologicalSpace Y]
    [SubmetrizableSpace X] [SubmetrizableSpace Y] : SubmetrizableSpace (X × Y) := by
  obtain ⟨mX, hleX, hmetX⟩ := SubmetrizableSpace.exists_metrizable_le (X := X)
  obtain ⟨mY, hleY, hmetY⟩ := SubmetrizableSpace.exists_metrizable_le (X := Y)
  have hmetProd : @MetrizableSpace (X × Y) (@instTopologicalSpaceProd X Y mX mY) := by
    let : TopologicalSpace X := mX
    let : TopologicalSpace Y := mY
    infer_instance
  refine @SubmetrizableSpace.mk (X × Y) (@instTopologicalSpaceProd X Y tX tY)
    ⟨@instTopologicalSpaceProd X Y mX mY, ?_, hmetProd⟩
  intro s hs
  rw [@isOpen_prod_iff X Y tX tY]
  intro x y hxy
  obtain ⟨u, v, hu, hv, hxu, hyv, huv⟩ := (@isOpen_prod_iff X Y mX mY s).mp hs x y hxy
  exact ⟨u, v, hleX u hu, hleY v hv, hxu, hyv, huv⟩

/-- If `X × Y` is submetrizable and `Y` is nonempty, then `X` is submetrizable. -/
theorem submetrizableSpace_of_prod_left {X Y : Type u} [tX : TopologicalSpace X]
    [tY : TopologicalSpace Y] [Nonempty Y] [SubmetrizableSpace (X × Y)] :
    SubmetrizableSpace X := by
  obtain ⟨y₀⟩ := ‹Nonempty Y›
  obtain ⟨m, hle, hmet⟩ := SubmetrizableSpace.exists_metrizable_le (X := X × Y)
  let f : X → X × Y := fun x ↦ (x, y₀)
  refine @SubmetrizableSpace.mk X tX ⟨TopologicalSpace.induced f m, ?_, ?_⟩
  · intro s ⟨u, hu, hsu⟩
    rw [← hsu]
    have hu' : @IsOpen (X × Y) (@instTopologicalSpaceProd X Y tX tY) u := hle u hu
    rw [@isOpen_iff_mem_nhds X tX]
    intro x hx
    obtain ⟨a, b, ha, hb, hxa, hyb, hab⟩ := (@isOpen_prod_iff X Y tX tY u).mp hu' x y₀ hx
    exact Filter.mem_of_superset (IsOpen.mem_nhds ha hxa) fun x' hx' ↦ hab ⟨hx', hyb⟩
  · let : TopologicalSpace (X × Y) := m
    let : TopologicalSpace X := TopologicalSpace.induced f m
    have hfinj : Function.Injective f := fun _ _ h ↦ (Prod.mk.inj h).1
    exact (Topology.IsEmbedding.mk ⟨rfl⟩ hfinj).metrizableSpace

/-- If `X × Y` is submetrizable and `X` is nonempty, then `Y` is submetrizable. -/
theorem submetrizableSpace_of_prod_right {X Y : Type u} [tX : TopologicalSpace X]
    [tY : TopologicalSpace Y] [Nonempty X] [SubmetrizableSpace (X × Y)] :
    SubmetrizableSpace Y := by
  have : SubmetrizableSpace (Y × X) :=
    (TopologyByExample.Homeomorph.submetrizableSpace_iff (Homeomorph.prodComm X Y)).mp inferInstance
  exact submetrizableSpace_of_prod_left (X := Y) (Y := X)

/-- A disjoint union `X ⊕ Y` is submetrizable iff both `X` and `Y` are submetrizable. -/
theorem sum_submetrizableSpace_iff {X Y : Type u} [tX : TopologicalSpace X]
    [tY : TopologicalSpace Y] :
    SubmetrizableSpace (X ⊕ Y) ↔ SubmetrizableSpace X ∧ SubmetrizableSpace Y := by
  constructor
  · intro h
    obtain ⟨m, hle, hmet⟩ := h.exists_metrizable_le
    constructor
    · refine @SubmetrizableSpace.mk X tX ⟨TopologicalSpace.induced Sum.inl m, ?_, ?_⟩
      · intro s ⟨u, hu, hsu⟩
        rw [← hsu]
        exact ((@isOpen_sum_iff X Y tX tY u).mp (hle u hu)).1
      · let : TopologicalSpace (X ⊕ Y) := m
        let : TopologicalSpace X := TopologicalSpace.induced Sum.inl m
        exact (Topology.IsEmbedding.mk ⟨rfl⟩ Sum.inl_injective).metrizableSpace
    · refine @SubmetrizableSpace.mk Y tY ⟨TopologicalSpace.induced Sum.inr m, ?_, ?_⟩
      · intro s ⟨u, hu, hsu⟩
        rw [← hsu]
        exact ((@isOpen_sum_iff X Y tX tY u).mp (hle u hu)).2
      · let : TopologicalSpace (X ⊕ Y) := m
        let : TopologicalSpace Y := TopologicalSpace.induced Sum.inr m
        exact (Topology.IsEmbedding.mk ⟨rfl⟩ Sum.inr_injective).metrizableSpace
  · rintro ⟨hX, hY⟩
    obtain ⟨mX, hleX, hmetX⟩ := hX.exists_metrizable_le
    obtain ⟨mY, hleY, hmetY⟩ := hY.exists_metrizable_le
    have hmetSum : @MetrizableSpace (X ⊕ Y) (@instTopologicalSpaceSum X Y mX mY) := by
      let : TopologicalSpace X := mX
      let : TopologicalSpace Y := mY
      infer_instance
    refine @SubmetrizableSpace.mk (X ⊕ Y) (@instTopologicalSpaceSum X Y tX tY)
      ⟨@instTopologicalSpaceSum X Y mX mY, ?_, hmetSum⟩
    intro s hs
    exact (@isOpen_sum_iff X Y tX tY s).mpr
      ⟨hleX _ ((@isOpen_sum_iff X Y mX mY s).mp hs).1,
       hleY _ ((@isOpen_sum_iff X Y mX mY s).mp hs).2⟩

/-- The closed extension of `X` is a P-space iff `X` is a P-space. -/
theorem closedExtension_pSpace_iff {X : Type u} [TopologicalSpace X] :
    PSpace (ClosedExtension X) ↔ PSpace X := by
  constructor
  · intro h
    refine ⟨fun s hs ↦ ?_⟩
    obtain ⟨U, hUo, hUc, rfl⟩ := hs
    let V : Set (Set (ClosedExtension X)) :=
      (fun u : Set X ↦ insert ClosedExtension.point (ClosedExtension.some '' u)) '' U
    have hVo : ∀ v ∈ V, IsOpen v := by
      rintro _ ⟨u, huU, rfl⟩
      rw [ClosedExtension.isOpen_iff]
      refine ⟨?_, fun _ ↦ mem_insert _ _⟩
      have hpre : ClosedExtension.some ⁻¹'
          insert ClosedExtension.point (ClosedExtension.some '' u) = u := by
        ext x
        constructor
        · rintro (h | ⟨y, hyu, hyx⟩)
          · exact absurd h (Option.some_ne_none x)
          · exact Option.some.inj hyx ▸ hyu
        · intro hx; exact Or.inr ⟨x, hx, rfl⟩
      rw [hpre]
      exact hUo u huU
    have hVopen : IsOpen (⋂₀ V) := h.isOpen_of_isGδ (⋂₀ V) ⟨V, hVo, hUc.image _, rfl⟩
    have hpre : ClosedExtension.some ⁻¹' (⋂₀ V) = ⋂₀ U := by
      ext x
      simp only [mem_preimage, mem_sInter, V, mem_image, forall_exists_index, and_imp,
        forall_apply_eq_imp_iff₂]
      constructor
      · intro h u hu
        rcases h u hu with hpt | ⟨y, hyu, hyx⟩
        · exact absurd hpt (Option.some_ne_none x)
        · exact Option.some.inj hyx ▸ hyu
      · intro h u hu
        exact Or.inr ⟨x, h u hu, rfl⟩
    rw [← hpre]
    exact (ClosedExtension.isOpen_iff.mp hVopen).1
  · intro h
    refine ⟨fun s hs ↦ ?_⟩
    obtain ⟨U, hUo, hUc, rfl⟩ := hs
    rw [ClosedExtension.isOpen_iff]
    constructor
    · have hG : IsGδ (ClosedExtension.some ⁻¹' (⋂₀ U)) := by
        refine ⟨(fun u ↦ ClosedExtension.some ⁻¹' u) '' U, ?_, hUc.image _, ?_⟩
        · rintro _ ⟨u, huU, rfl⟩
          exact (ClosedExtension.isOpen_iff.mp (hUo u huU)).1
        · ext x; simp
      exact h.isOpen_of_isGδ _ hG
    · intro hne u huU
      exact (ClosedExtension.isOpen_iff.mp (hUo u huU)).2
        (hne.mono (Set.sInter_subset_of_mem huU))

/-- The two-point indiscrete space `WithTopology Bool ⊤`. -/
abbrev TwoPointIndiscrete : Type := WithTopology Bool ⊤

/-- The two-point indiscrete space is uniquely homogeneous. -/
theorem twoPointIndiscrete_uniquelyHomogeneous :
    UniquelyHomogeneousSpace TwoPointIndiscrete := by
  refine ⟨fun x y ↦ ?_⟩
  let e : TwoPointIndiscrete ≃ Bool := WithTopology.equiv Bool ⊤
  let bnot : Bool ≃ Bool := ⟨Bool.not, Bool.not, Bool.not_not, Bool.not_not⟩
  let f : TwoPointIndiscrete ≃ TwoPointIndiscrete :=
    if x = y then Equiv.refl _ else (e.trans bnot).trans e.symm
  have hcont : ∀ g : TwoPointIndiscrete ≃ TwoPointIndiscrete, Continuous g := fun g ↦
    IndiscreteTopology.continuous g
  refine ⟨⟨f, hcont f, hcont f.symm⟩, ?_, fun g hg ↦ ?_⟩
  · change f x = y
    by_cases hxy : x = y
    · simp [f, hxy]
    · simp only [f, hxy, ↓reduceIte, Equiv.trans_apply, bnot, Equiv.coe_fn_mk]
      apply e.injective
      rw [e.apply_symm_apply]
      have hne : e x ≠ e y := fun h ↦ hxy (e.injective h)
      cases hx : e x <;> cases hy : e y <;> simp_all
  · apply Homeomorph.ext; intro z
    have hxy_eq : g x = f x := by
      rw [hg]
      by_cases hxy : x = y
      · simp [f, hxy]
      · simp only [f, hxy, ↓reduceIte, Equiv.trans_apply, bnot, Equiv.coe_fn_mk]
        apply e.injective
        rw [e.apply_symm_apply]
        have hne : e x ≠ e y := fun h ↦ hxy (e.injective h)
        cases hx : e x <;> cases hy : e y <;> simp_all
    by_cases hzx : z = x
    · subst hzx; exact hxy_eq
    · apply e.injective
      have hgz : e (g z) ≠ e (g x) := fun h ↦ hzx (g.injective (e.injective h))
      have hfz : e (f z) ≠ e (f x) := fun h ↦ hzx (f.injective (e.injective h))
      rw [hxy_eq] at hgz
      cases h1 : e (g z) <;> cases h2 : e (f z) <;> cases h3 : e (f x) <;> simp_all

/-- The two-point indiscrete space has an abelian homeomorphism group. -/
theorem twoPointIndiscrete_abelianHomeo :
    AbelianHomeomorphismGroup TwoPointIndiscrete := by
  let e : TwoPointIndiscrete ≃ Bool := WithTopology.equiv Bool ⊤
  refine ⟨fun f g ↦ ?_⟩
  apply Homeomorph.ext; intro x
  have hcase : ∀ h : TwoPointIndiscrete ≃ₜ TwoPointIndiscrete,
      (∀ z, e (h z) = e z) ∨ (∀ z, e (h z) = !(e z)) := by
    intro h
    by_cases h0 : e (h (e.symm false)) = false
    · left
      intro z
      cases hz : e z
      · have hze : z = e.symm false := e.injective (by simpa using hz)
        subst hze; exact h0
      · have hze : z = e.symm true := e.injective (by simpa using hz)
        subst hze
        cases h1 : e (h (e.symm true))
        · exfalso
          have := h.injective (e.injective (h0.trans h1.symm))
          have := congrArg e this
          simp at this
        · rfl
    · right
      have h0' : e (h (e.symm false)) = true := by
        cases hv : e (h (e.symm false))
        · exact (h0 hv).elim
        · rfl
      intro z
      cases hz : e z
      · have hze : z = e.symm false := e.injective (by simpa using hz)
        subst hze; exact h0'
      · have hze : z = e.symm true := e.injective (by simpa using hz)
        subst hze
        cases h1 : e (h (e.symm true))
        · rfl
        · exfalso
          have := h.injective (e.injective (h0'.trans h1.symm))
          have := congrArg e this
          simp at this
  apply e.injective
  rcases hcase f with hf | hf <;> rcases hcase g with hg | hg <;>
    simp [Homeomorph.trans_apply, hf, hg]

end TopologyByExample.SampleTrivialResolutions
