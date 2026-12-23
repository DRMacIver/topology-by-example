/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactHausdorffCore
public import TopologyByExample.Theorems.TinyBundle014
public import TopologyByExample.Theorems.KnasterDowkerBouquet
public import TopologyByExample.Theorems.PSpaces
public import TopologyByExample.Theorems.PolishSpacesBrouwerDim
public import TopologyByExample.Theorems.PolishSpacesOperators
import Mathlib.Tactic.TypeStar

/-!
# `TopologyByExample.Theorems.BouquetClassical`

Sparse DAG bundle of 2 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.CountableDimension
section _Consolidated_001

/-!
# Countable spaces are countable-dimensional

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set

namespace TopologyByExample

/-- Singletons give a countable cover by zero-dimensional subspaces. -/
theorem countableDimensionalSpace_of_countable {X : Type*} [TopologicalSpace X] [Countable X] :
    CountableDimensionalSpace X := by
  cases isEmpty_or_nonempty X with
  | inl h => exact PolishSpaces.countableDimensional_of_isEmpty
  | inr h =>
    obtain ⟨f, hf⟩ := exists_surjective_nat X
    refine ⟨fun n ↦ {f n}, eq_univ_of_forall fun x ↦ ?_, fun _ ↦ inferInstance⟩
    obtain ⟨n, rfl⟩ := hf x
    exact mem_iUnion.mpr ⟨n, rfl⟩

end TopologyByExample

end
end _Consolidated_001

-- Source: TopologyByExample.Theorems.BouquetClassical
section _Consolidated_002

/-!
# Category, sequences and size in Knaster–Kuratowski bouquets

The open petals have dense union. A point selected at the same height and
position in each petal forms a closed discrete copy of the index set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public noncomputable section

open Set Filter TopologicalSpace Topology Cardinal

namespace TopologyByExample.KnasterDowkerBouquet

variable {D : Type*} [TopologicalSpace D]

private theorem meets_petal [Nonempty D] {U : Set (KnasterDowkerBouquet D)}
    (ho : IsOpen U) (hu : U.Nonempty) : ∃ d : D, (petal d ⁻¹' U).Nonempty := by
  obtain ⟨d, hm⟩ : ∃ d : D, (iota d ⁻¹' U).Nonempty := by
    obtain ⟨x,hx⟩ := hu
    cases x with
    | apex => exact ⟨Classical.ofNonempty,kApex,by simpa only [mem_preimage,iota_kApex]⟩
    | base d => exact ⟨d,kBase,by simpa only [mem_preimage,iota_kBase]⟩
    | petal d z => exact ⟨d,z.val,by simpa only [mem_preimage,iota_of_inner]⟩
  refine ⟨d,?_⟩
  by_contra hn
  have sub : iota d ⁻¹' U ⊆ {kApex,kBase} := by
    intro z hz
    by_contra h
    simp only [mem_insert_iff,mem_singleton_iff,not_or] at h
    exact hn ⟨⟨z,h⟩,by rwa [mem_preimage, ← iota_of_inner]⟩
  have : PreconnectedSpace K := KnasterKuratowskiFan.preconnectedSpace
  have hc : IsClopen (iota d ⁻¹' U) :=
    ⟨(((finite_singleton _).insert _).subset sub).isClosed,ho.preimage (continuous_iota d)⟩
  have he := (preconnectedSpace_iff_clopen.mp this _ hc).resolve_left hm.ne_empty
  exact hn ⟨witnessInner, by rw [mem_preimage, ← iota_of_inner]; exact
    (show witnessInner.val ∈ iota d ⁻¹' U from he.symm ▸ mem_univ _)⟩

/-- The open petals are Baire spaces and have dense union. -/
theorem baire [Nonempty D] : BaireSpace (KnasterDowkerBouquet D) := by
  have : BaireSpace K := KnasterKuratowskiFan.baireSpace
  have ho : IsOpen {z : K | z ≠ kApex ∧ z ≠ kBase} :=
    isClosed_singleton.isOpen_compl.inter isClosed_singleton.isOpen_compl
  have : BaireSpace KInner := ho.baireSpace
  refine ⟨fun f h hd ↦ dense_iff_inter_open.mpr ?_⟩
  intro U hU hu
  obtain ⟨d,hm⟩ := meets_petal hU hu
  have hi := dense_iInter_of_isOpen (fun n ↦ (h n).preimage (continuous_petal d))
    (fun n ↦ (hd n).preimage (isOpenEmbedding_petal d).isOpenMap)
  obtain ⟨z,hz,he⟩ := dense_iff_inter_open.mp hi _ (hU.preimage (continuous_petal d)) hm
  exact ⟨petal d z,hz,mem_iInter.mpr fun n ↦ mem_iInter.mp he n⟩

/-- An ordinary open petal contains an injective convergent sequence. -/
theorem sequence [Nonempty D] :
    HasNontrivialConvergentSequence (KnasterDowkerBouquet D) := by
  have h : HasNontrivialConvergentSequence KInner := by
    by_contra hn
    have := CompactHausdorff.not_hasNontrivialConvergentSequence_t1_sequentiallyDiscrete hn
    exact not_discreteTopology_kInner SequentiallyDiscreteSpace.discreteTopology
  obtain ⟨f,x,hi,ht⟩ := h.out
  let d : D := Classical.ofNonempty
  exact ⟨petal d ∘ f,petal d x,(petal_injective d).comp hi,
    ((continuous_petal d).tendsto x).comp ht⟩

private def mark (d : D) : KnasterDowkerBouquet D := petal d witnessInner

omit [TopologicalSpace D] in
private theorem inj : Function.Injective (mark (D := D)) :=
  fun _ _ h ↦ (petal.inj h).1

private theorem closed_marks {S : Set (KnasterDowkerBouquet D)} (hs : S ⊆ range mark) :
    IsClosed S := by
  rw [← isOpen_compl_iff]
  refine isOpen_iff.mpr ⟨fun _ ↦ ⟨_,dist_kApex_pos witnessInner,?_⟩,
    fun d _ ↦ ⟨univ,isOpen_univ,trivial,_,dist_kBase_pos witnessInner,?_,?_⟩,fun d ↦ ?_⟩
  · intro d z hz he
    obtain ⟨x,hx⟩ := hs he
    exact hz.ne (congrArg (fun t : KInner ↦ dist t.val kApex) (petal.inj hx).2.symm)
  · intro x _ h
    obtain ⟨a,ha⟩ := hs h
    cases ha
  · intro d _ z hz he
    obtain ⟨x,hx⟩ := hs he
    exact hz.ne (congrArg (fun t : KInner ↦ dist t.val kBase) (petal.inj hx).2.symm)
  · rw [preimage_compl, isOpen_compl_iff]
    apply ((finite_singleton witnessInner).subset ?_).isClosed
    intro z hz
    obtain ⟨x,hx⟩ := hs hz
    exact (petal.inj hx).2.symm

/-- For an uncountable index set, the marked points have no accumulation point. -/
theorem not_extent [Uncountable D] : ¬ ∀ S : Set (KnasterDowkerBouquet D),
    ¬ S.Countable → ∃ x, AccPt x (𝓟 S) := by
  intro h
  obtain ⟨x,hx⟩ := h (range mark) (fun hc ↦ not_countable_univ
    (by simpa only [preimage_range] using hc.preimage inj))
  have ho := (closed_marks (D := D) (S := range mark \ {x}) sdiff_subset).isOpen_compl
  obtain ⟨y,⟨hy,hz⟩,hne⟩ := accPt_iff_nhds.mp hx _ (ho.mem_nhds (by simp))
  exact hy ⟨hz,hne⟩

/-- Petal interiors are pairwise disjoint nonempty open sets. -/
theorem not_ccc [Uncountable D] : ¬ ∀ S : Set (Set (KnasterDowkerBouquet D)),
    (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable := by
  intro h
  let f : D → Set (KnasterDowkerBouquet D) := fun d ↦ range (petal d)
  have hc := h (range f) (by
    rintro _ ⟨d,rfl⟩
    exact ⟨(isOpenEmbedding_petal d).isOpen_range,mark d,mem_range_self _⟩) (by
    rintro _ ⟨d,rfl⟩ _ ⟨e,rfl⟩ hn
    apply disjoint_left.mpr
    rintro _ ⟨z,rfl⟩ ⟨w,hw⟩
    exact hn (congrArg f (petal.inj hw).1.symm))
  have hi : Function.Injective f := by
    intro d e he
    obtain ⟨w,hw⟩ := (show mark d ∈ f e from he ▸ (show mark d ∈ f d from mem_range_self _))
    exact (petal.inj hw).1.symm
  exact not_countable_univ (α := D) (by simpa only [preimage_range] using hc.preimage hi)

/-- A closed discrete set, with one point per petal. -/
theorem closed_discrete (h : 𝔠 ≤ #D) :
    ∃ s : Set (KnasterDowkerBouquet D), IsClosed s ∧ IsDiscrete s ∧ 𝔠 ≤ #s := by
  refine ⟨range mark,closed_marks subset_rfl,?_,h.trans_eq (mk_congr (Equiv.ofInjective _ inj))⟩
  apply isDiscrete_iff_forall_mem_exists_isOpen.mpr
  rintro _ ⟨d,rfl⟩
  refine ⟨range (petal d),(isOpenEmbedding_petal d).isOpen_range,Subset.antisymm ?_
    (singleton_subset_iff.mpr ⟨mem_range_self _,mem_range_self _⟩)⟩
  rintro _ ⟨⟨z,rfl⟩,e,he⟩
  rw [← he]
  exact congrArg mark (petal.inj he).1

private theorem inner_card : #KInner = 𝔠 := by
  have h : #K = 𝔠 := by
    refine le_antisymm ((mk_set_le _).trans_eq (by simp [mk_prod,mk_real,continuum_mul_self])) ?_
    exact (show #PuncturedKnasterKuratowskiFan = 𝔠 from FanCardinality.punctured).ge.trans
      (mk_le_mk_of_subset (subset_insert _ _))
  have hfin : ({kApex,kBase} : Set K).Finite := (finite_singleton _).insert _
  have hInf : (univ : Set K).Infinite :=
    aleph0_le_mk_set.mp (by rw [mk_univ,h];exact aleph0_le_continuum)
  have e : {z : K | z ≠ kApex ∧ z ≠ kBase} = Set.univ \ {kApex,kBase} := by
    ext; simp
  change #({z : K | z ≠ kApex ∧ z ≠ kBase} : Set K) = 𝔠
  rw [e,mk_sdiff_eq_left_of_finite hInf hfin,mk_univ,h]

omit [TopologicalSpace D] in
/-- The size is the larger of the size of the base and the continuum. -/
theorem card {D : Type*} [Nonempty D] :
    #(KnasterDowkerBouquet D) = max #D 𝔠 := by
  let d : D := Classical.ofNonempty
  refine le_antisymm ?_ (max_le (mk_le_of_injective base_injective)
    (by simpa [inner_card] using (lift_mk_le'.mpr ⟨⟨_, petal_injective d⟩⟩)))
  let a := max #D 𝔠
  have ha : ℵ₀ ≤ a := aleph0_le_continuum.trans (le_max_right _ _)
  let f : Unit ⊕ D ⊕ (D × KInner) → KnasterDowkerBouquet D :=
    Sum.elim (fun _ ↦ apex) (Sum.elim base fun p ↦ petal p.1 p.2)
  have hf : Function.Surjective f := by
    intro y
    cases y with
    | apex => exact ⟨.inl (),rfl⟩
    | base x => exact ⟨.inr (.inl x),rfl⟩
    | petal x z => exact ⟨.inr (.inr (x,z)),rfl⟩
  apply (mk_le_of_surjective hf).trans
  simp only [mk_sum,mk_prod,lift_id,inner_card,mk_unit,lift_continuum,lift_one,lift_uzero]
  have hd : #D ≤ a := le_max_left _ _
  have hp := (mul_le_mul' hd (show 𝔠 ≤ a from le_max_right _ _)).trans_eq (mul_eq_self ha)
  exact (add_le_add (one_le_aleph0.trans ha)
    ((add_le_add hd hp).trans_eq (Cardinal.add_eq_self ha))).trans_eq (Cardinal.add_eq_self ha)

/-- Countable collar and apex bases suffice whenever the index space is first countable. -/
theorem first {D : Type*} [TopologicalSpace D] [FirstCountableTopology D] :
    FirstCountableTopology (KnasterDowkerBouquet D) := by
  constructor
  intro x
  cases x with
  | petal d z =>
    rw [← (isOpenEmbedding_petal d).map_nhds_eq]
    infer_instance
  | apex =>
    suffices h : (𝓝 (apex : KnasterDowkerBouquet D)).HasBasis (fun _ ↦ True)
        (fun n : ℕ ↦ apexBall (1 / (n + 1 : ℝ))) from h.isCountablyGenerated
    constructor
    intro U
    constructor
    · intro hu
      obtain ⟨W, hw, ho, hx⟩ := mem_nhds_iff.mp hu
      obtain ⟨r, hr, h⟩ := (isOpen_iff.mp ho).1 hx
      obtain ⟨n,hn⟩ := exists_nat_one_div_lt hr
      refine ⟨n,trivial,?_⟩
      intro y hz
      cases y
      · exact hw hx
      · exact False.elim hz
      · rename_i d z
        exact hw (h d z (lt_trans hz hn))
    · rintro ⟨n,_,hn⟩
      exact mem_of_superset ((isOpen_apexBall (by positivity)).mem_nhds trivial) hn
  | base d =>
    obtain ⟨V,hv,hb⟩ := (nhds_basis_opens d).exists_antitone_subbasis
    suffices h : (𝓝 (base d)).HasBasis (fun _ ↦ True)
        (fun i : ℕ × ℕ ↦ baseNbhd (V i.1) (1 / (i.2 + 1 : ℝ))) from h.isCountablyGenerated
    constructor
    intro U
    constructor
    · intro hu
      obtain ⟨W, hw, ho, hx⟩ := mem_nhds_iff.mp hu
      obtain ⟨A, ha, hd, r, hr, h, h'⟩ := (isOpen_iff.mp ho).2.1 d hx
      obtain ⟨n,hn⟩ := exists_nat_one_div_lt hr
      obtain ⟨m,_,hm⟩ := hb.toHasBasis.mem_iff.mp (ha.mem_nhds hd)
      refine ⟨(m,n),trivial,?_⟩
      intro y hz
      cases y with
      | apex => exact False.elim hz
      | base e => exact hw (h e (hm hz))
      | petal e z => exact hw (h' e (hm hz.1) z (lt_trans hz.2 hn))
    · rintro ⟨⟨m,n⟩,_,hn⟩
      exact mem_of_superset ((isOpen_baseNbhd (hv m).2 (by positivity)).mem_nhds (hv m).1) hn

end TopologyByExample.KnasterDowkerBouquet

/-- Countable subsets of a T₁ P-space are closed, so countable tightness implies discreteness. -/
theorem TopologyByExample.PSpace.discrete_of_countablyTight {X : Type*} [TopologicalSpace X]
    [T1Space X] [PSpace X] [h : TopologyByExample.CountablyTightSpace X] : DiscreteTopology X := by
  apply discreteTopology_iff_forall_isClosed.mpr
  intro S
  apply isClosed_of_closure_subset
  intro x hx
  obtain ⟨T, hs, hc, ht⟩ := h.out _ _ hx
  exact hs ((PSpace.isClosed_of_countable hc).closure_eq ▸ ht)

namespace TopologyByExample.KnasterDowkerBouquet

variable {D : Type*} [TopologicalSpace D]

private theorem by_parts {X Y Z : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    [TopologicalSpace Z] [hx : CountableDimensionalSpace X] [hy : CountableDimensionalSpace Y]
    {f : X → Z} {g : Y → Z} (hf : IsEmbedding f) (hg : IsEmbedding g) (p : Z)
    (h : ∀ z, z = p ∨ z ∈ range f ∨ z ∈ range g) : CountableDimensionalSpace Z := by
  obtain ⟨A,ha,za⟩ := hx.out
  obtain ⟨B,hb,zb⟩ := hy.out
  let G : ℕ ⊕ ℕ → Set Z := Sum.elim (fun i ↦ f '' A i) (fun i ↦ g '' B i)
  have hz : ∀ i, ZeroDimensionalSpace (G i) := by
    rintro (i|i)
    · exact (Homeomorph.zeroDimensionalSpace_iff (hf.homeomorphImage (A i))).mp (za i)
    · exact (Homeomorph.zeroDimensionalSpace_iff (hg.homeomorphImage (B i))).mp (zb i)
  obtain ⟨e,he⟩ := exists_surjective_nat (ℕ ⊕ ℕ)
  let C : ℕ → Set Z
    | 0 => {p}
    | n + 1 => G (e n)
  refine ⟨C,eq_univ_of_forall fun z ↦ mem_iUnion.mpr ?_,?_⟩
  · rcases h z with rfl | ⟨x,rfl⟩ | ⟨y,rfl⟩
    · exact ⟨0,rfl⟩
    · obtain ⟨i,hi⟩ := mem_iUnion.mp (show x ∈ ⋃ i, A i from ha.symm ▸ mem_univ _)
      obtain ⟨n,hn⟩ := he (.inl i)
      exact ⟨n+1,show f x ∈ G (e n) by rw [hn]; exact mem_image_of_mem _ hi⟩
    · obtain ⟨i,hi⟩ := mem_iUnion.mp (show y ∈ ⋃ i, B i from hb.symm ▸ mem_univ _)
      obtain ⟨n,hn⟩ := he (.inr i)
      exact ⟨n+1,show g y ∈ G (e n) by rw [hn]; exact mem_image_of_mem _ hi⟩
  · rintro (_|i)
    · exact inferInstanceAs (ZeroDimensionalSpace ({p} : Set Z))
    exact hz _

/-- The plane containing the fan provides a countable-dimensional model. -/
theorem fan_dimension : CountableDimensionalSpace K := by
  have : EmbeddableInRealLine ℝ := ⟨id, IsEmbedding.id⟩
  have : CountableDimensionalSpace ℝ := PolishSpaces.embeddableInRealLine_countableDimensional
  have : CountableDimensionalSpace (ℝ × ℝ) := PolishSpaces.prod_countableDimensional
  exact PolishSpaces.countableDimensionalSpace_of_isEmbedding IsEmbedding.subtypeVal

/-- Taking all petals in parallel preserves countable dimension. -/
theorem dim [CountableDimensionalSpace D] : CountableDimensionalSpace (KnasterDowkerBouquet D) := by
  have := fan_dimension
  have : CountableDimensionalSpace KInner :=
    PolishSpaces.countableDimensionalSpace_of_isEmbedding IsEmbedding.subtypeVal
  let E := WithTopology D ⊥
  let _ : TopologicalSpace E := ⊥
  have : DiscreteTopology E := ⟨rfl⟩
  have : CountableDimensionalSpace E := PolishSpaces.zeroDimensional_countableDimensional
  have : CountableDimensionalSpace (E × KInner) := PolishSpaces.prod_countableDimensional
  let f : E × KInner → KnasterDowkerBouquet D := fun p ↦ petal p.1.ofTopology p.2
  have he : IsOpenEmbedding f := by
    apply IsOpenEmbedding.of_continuous_injective_isOpenMap
    · exact continuous_prod_of_discrete_left.mpr fun d ↦ continuous_petal d.ofTopology
    · rintro ⟨⟨d⟩,z⟩ ⟨⟨d'⟩,z'⟩ h
      obtain ⟨rfl,rfl⟩ := petal.inj h
      rfl
    intro U hu
    apply isOpen_iff_forall_mem_open.mpr
    rintro _ ⟨⟨d,z⟩,hz,rfl⟩
    let V := (Prod.mk d : KInner → E × KInner) ⁻¹' U
    refine ⟨petal d.ofTopology '' V,?_,(isOpenEmbedding_petal d.ofTopology).isOpenMap _
      (hu.preimage (continuous_const.prodMk continuous_id)),z,hz,rfl⟩
    rintro _ ⟨w,hw,rfl⟩
    exact ⟨(d,w),hw,rfl⟩
  apply by_parts isClosedEmbedding_base.isEmbedding he.isEmbedding apex
  intro x
  cases x with
  | apex => exact Or.inl rfl
  | base d => exact Or.inr (Or.inl (mem_range_self _))
  | petal d z => exact Or.inr (Or.inr ⟨(WithTopology.toTopology ⊥ d,z),rfl⟩)

/-- In particular zero-dimensional bases suffice. -/
theorem dim_zero [ZeroDimensionalSpace D] : CountableDimensionalSpace (KnasterDowkerBouquet D) := by
  have : CountableDimensionalSpace D := PolishSpaces.zeroDimensional_countableDimensional
  exact dim

end TopologyByExample.KnasterDowkerBouquet

namespace TopologyByExample.KnasterDowkerBouquet

variable {D : Type*} [TopologicalSpace D]

/-- An ordered net of petal points tending to a foot has countable cofinality.
Hence radiality of the bouquet forces countable tightness of the base. -/
theorem tight_of_radial [hr : RadialSpace (KnasterDowkerBouquet D)] : CountablyTightSpace D := by
  refine ⟨fun A x hx ↦ ?_⟩
  let S := ⋃ y ∈ A, range (petal y)
  have hc : base x ∈ closure S := by
    apply mem_closure_iff.mpr
    intro U hu hU
    obtain ⟨V,hv,hxv,_,_,hb,_⟩ := (isOpen_iff.mp hu).2.1 x hU
    obtain ⟨y,hy,ha⟩ := mem_closure_iff.mp hx V hv hxv
    by_contra hn
    have sub : iota y ⁻¹' U ⊆ {kApex,kBase} := by
      intro z hz
      by_contra he
      simp only [mem_insert_iff,mem_singleton_iff,not_or] at he
      let w : KInner := ⟨z,he⟩
      exact hn ⟨petal y w,by rw [← iota_of_inner]; exact hz,
        mem_iUnion₂.mpr ⟨y,ha,mem_range_self _⟩⟩
    have : PreconnectedSpace K := KnasterKuratowskiFan.preconnectedSpace
    have hcl : IsClopen (iota y ⁻¹' U) :=
      ⟨(((finite_singleton _).insert _).subset sub).isClosed,hu.preimage (continuous_iota y)⟩
    have ne : (iota y ⁻¹' U).Nonempty := ⟨kBase, by
      rw [mem_preimage, iota_kBase]; exact hb y hy⟩
    have he := (preconnectedSpace_iff_clopen.mp this _ hcl).resolve_left ne.ne_empty
    have hm := sub (show witnessInner.val ∈ iota y ⁻¹' U from he.symm ▸ mem_univ _)
    exact hm.elim witnessInner.property.1 witnessInner.property.2
  obtain ⟨T,_,_,_,hs,ht⟩ := hr.out S _ hc
  choose y hy z hz using fun t : T ↦ mem_iUnion₂.mp (hs t.property)
  have step (n : ℕ) : ∃ b : T, ∀ t ≥ b, dist (z t).val kBase < 1 / (n + 1 : ℝ) := by
    have hm : baseNbhd Set.univ (1 / (n + 1 : ℝ)) ∈ 𝓝 (base x) :=
      (isOpen_baseNbhd isOpen_univ (by positivity)).mem_nhds trivial
    obtain ⟨b,hb⟩ := eventually_atTop.mp (ht hm)
    refine ⟨b,fun t h ↦ ?_⟩
    have hw := hb t h
    rw [← hz t] at hw
    exact hw.2
  choose b hb using step
  refine ⟨range (y ∘ b),range_subset_iff.mpr fun n ↦ hy _,countable_range _,?_⟩
  apply mem_closure_iff.mpr
  intro U hu hU
  obtain ⟨t,ht'⟩ := eventually_atTop.mp
    (ht ((isOpen_strip hu).mem_nhds (x := base x) hU))
  obtain ⟨n,hn⟩ := exists_nat_one_div_lt (dist_kBase_pos (z t))
  have hle : t ≤ b n := le_of_not_ge fun h ↦ hn.not_ge (hb n t h).le
  have hw := ht' (b n) hle
  rw [← hz] at hw
  exact ⟨y (b n),hw,⟨n,rfl⟩⟩

end TopologyByExample.KnasterDowkerBouquet

end
end _Consolidated_002
