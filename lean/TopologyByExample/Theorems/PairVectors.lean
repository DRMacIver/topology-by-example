/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.OrderExtra
public import TopologyByExample.Theorems.ArcJoining
public import TopologyByExample.Theorems.EuclideanCharts
public import TopologyByExample.Theorems.LocalHomotopy
import all TopologyByExample.Theorems.LocalHomotopy
import all TopologyByExample.Theorems.EuclideanCharts
public import TopologyByExample.Theorems.Door
public import TopologyByExample.Theorems.PiBases
public import TopologyByExample.Theorems.OrderCountablyMetacompact
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.Refinements
public import TopologyByExample.Theorems.SeparatedSets
public import TopologyByExample.Theorems.SeparationMore
public import TopologyByExample.Theorems.SizeThreeGapResolutions
public import TopologyByExample.Theorems.CompactHausdorffExamples
public import TopologyByExample.Spaces.RealsContinuumPower
public import Mathlib.Analysis.LocallyConvex.BalancedCoreHull
public import Mathlib.Analysis.SpecialFunctions.Exp
public import Mathlib.Topology.Algebra.Module.FiniteDimension

/-!
# Neighbourhoods and examples of real topological vector spaces

We use balanced neighbourhoods for the local contraction and differences of
open sets for the countability criterion in topological groups. A countable
set of distance codes witnesses failure of pseudonormality in two powers.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter Cardinal

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- Every one-point space carries the zero vector space structure. -/
theorem vectorTopology_of_singleton [Subsingleton X] (h : ¬ IsEmpty X) :
    RealVectorTopologySpace X := by
  let : Unique X := uniqueOfSubsingleton (Classical.choice (not_isEmpty_iff.mp h))
  exact (Homeomorph.vectorTopology_iff
    (_root_.Homeomorph.homeomorphOfUnique X (Fin 0 → ℝ))).mpr vectorTopology

/-- The ordering of a singleton is a compatible well order. -/
theorem point_ordinalTopology : OrdinalTopologySpace Unit :=
  ⟨inferInstance, inferInstance, ⟨Subsingleton.elim _ _⟩⟩

/-- The linear operations on the indiscrete real line are continuous. -/
theorem indiscreteReals_vectorTopology : RealVectorTopologySpace (WithTopology ℝ ⊤) := by
  let e := WithTopology.equiv ℝ ⊤
  let : AddCommGroup (WithTopology ℝ ⊤) := e.addCommGroup
  let : Module ℝ (WithTopology ℝ ⊤) := e.addEquiv.module ℝ
  have : ContinuousAdd (WithTopology ℝ ⊤) := ⟨continuous_of_indiscreteTopology⟩
  have : ContinuousNeg (WithTopology ℝ ⊤) := ⟨continuous_of_indiscreteTopology⟩
  exact ⟨‹_›, ‹_›, ⟨⟩, ⟨continuous_of_indiscreteTopology⟩⟩

/-- The copy of the continuum cube inside the real power contains a copy of βℕ. -/
theorem RealsContinuumPower.containsBetaNat : ContainsBetaNat RealsContinuumPower := by
  obtain ⟨⟨f, hf⟩⟩ := CompactHausdorff.continuumCube_containsBetaNat
  have he : IsEmbedding (fun x : ContinuumCube ↦ fun i ↦ (x i : ℝ)) :=
    IsEmbedding.piMap fun _ ↦ IsEmbedding.subtypeVal
  exact ⟨⟨_, he.comp hf⟩⟩

section Balanced

variable [AddCommGroup X] [Module ℝ X] [IsTopologicalAddGroup X] [ContinuousSMul ℝ X]

private theorem balanced_basis (x : X) {U : Set X} (hU : U ∈ 𝓝 x) :
    ∃ V : Set X, (0 : X) ∈ V ∧ IsOpen V ∧ Balanced ℝ V ∧
      _root_.Homeomorph.addLeft x '' V ⊆ U := by
  let e := _root_.Homeomorph.addLeft x
  have he : e 0 = x := add_zero _
  have hU' : e ⁻¹' U ∈ 𝓝 0 :=
    e.continuous.continuousAt.preimage_mem_nhds (by rwa [he])
  obtain ⟨V, ⟨hv, ho, hb⟩, hsub⟩ := (nhds_basis_open_balanced ℝ X).mem_iff.mp hU'
  exact ⟨V, mem_of_mem_nhds hv, ho, hb, image_subset_iff.mpr hsub⟩

-- Pull back to a Euclidean space even when the topology of the span is not Hausdorff.
private theorem arc_of_balanced {V : Set X} (hb : Balanced ℝ V) :
    InjectivelyPathConnectedSpace V := by
  classical
  refine ⟨fun x y ↦ ?_⟩
  let N := Submodule.span ℝ ({x.val, y.val} : Set X)
  have : FiniteDimensional ℝ N := FiniteDimensional.span_of_finite ℝ (Set.toFinite _)
  let e := (Module.finBasis ℝ N).equivFun.symm
  let f := N.subtype.comp e.toLinearMap
  have hi : Function.Injective f := Subtype.val_injective.comp e.injective
  have hf : Continuous f := f.continuous_of_finiteDimensional
  have hs := injectivelyPathConnectedSpace_of_starConvex (StarConvex.linear_preimage f
    (show StarConvex ℝ (f 0) V by rw [map_zero]; exact hb.starConvex))
  let g : (f ⁻¹' V) → V := fun a ↦ ⟨f a, a.property⟩
  have hg : Continuous g := (hf.comp continuous_subtypeVal).subtype_mk _
  have hgi : Function.Injective g :=
    fun _ _ he ↦ Subtype.ext (hi (congrArg (fun a : V ↦ a.val) he))
  have lift (a : V) (ha : a.val ∈ N) : ∃ b, g b = a := by
    obtain ⟨b, he⟩ := e.surjective ⟨a.val, ha⟩
    have hfa : f b = a.val := congrArg Subtype.val he
    exact ⟨⟨b, show f b ∈ V by rw [hfa]; exact a.property⟩, Subtype.ext hfa⟩
  obtain ⟨a, ha⟩ := lift x (Submodule.subset_span (by simp))
  obtain ⟨b, hb'⟩ := lift y (Submodule.subset_span (by simp))
  rw [← ha, ← hb']
  exact ArcJoined.map (hs.exists_injective_path a b) hg hgi

end Balanced

/-- The translates of open balanced neighbourhoods of zero contract to their centres. -/
theorem locallyContractible_of_vector [h : RealVectorTopologySpace X] :
    LocalHomotopy.LocalContractible X := by
  obtain ⟨g, m, ht, hs⟩ := h.out
  intro x U hU
  let e := _root_.Homeomorph.addLeft x
  obtain ⟨V, hv, ho, hb, hsub⟩ := balanced_basis x hU
  refine ⟨e '' V, (e.isOpenMap V ho).mem_nhds ⟨0, hv, add_zero _⟩, e.isOpenMap V ho,
    hsub, ?_⟩
  exact (e.isEmbedding.homeomorphImage V).contractibleSpace_iff.mp
    (hb.starConvex.contractibleSpace ⟨0, hv⟩)

/-- Open balanced neighbourhoods and their translates are injectively path connected. -/
theorem locallyInjectivelyPathConnected_of_vector [h : RealVectorTopologySpace X] :
    LocallyInjectivelyPathConnectedSpace X := by
  obtain ⟨g, m, ht, hs⟩ := h.out
  refine ⟨fun x U hU hx ↦ ?_⟩
  let e := _root_.Homeomorph.addLeft x
  obtain ⟨V, hv, ho, hb, hsub⟩ := balanced_basis x (hU.mem_nhds hx)
  exact ⟨e '' V, e.isOpenMap V ho, ⟨0, hv, add_zero _⟩, hsub,
    (Homeomorph.injectivelyPathConnectedSpace_iff (e.isEmbedding.homeomorphImage V)).mp
      (arc_of_balanced hb)⟩

/-- The exponential chart takes values in the open positive ray of the half-line. -/
theorem halfLineCharts_of_line (h : LocalModels.Charts X ℝ) :
    LocalModels.Charts X (Ici (0 : ℝ)) := by
  have hi := IsOpenEmbedding.inclusion (Ioi_subset_Ici_self (a := (0 : ℝ)))
    (isOpen_Ioi.preimage continuous_subtypeVal)
  have he := hi.comp Real.expOrderIso.toHomeomorph.isOpenEmbedding
  refine ⟨fun x ↦ ?_⟩
  obtain ⟨e, hx⟩ := h.out x
  exact ⟨e.trans (he.toOpenPartialHomeomorph _), by simpa using hx⟩

/-- The punctured line has full size and fails to be connected. -/
theorem real_not_toronto : ¬ TorontoSpace ℝ := by
  intro h
  let s := ({0} : Set ℝ)ᶜ
  let f : ℝ → s := fun t ↦ ⟨Real.exp t, Real.exp_ne_zero t⟩
  have hi : Function.Injective f := fun _ _ he ↦ Real.exp_injective (congrArg Subtype.val he)
  obtain ⟨e⟩ := h.out s (Cardinal.eq.mp
    (le_antisymm (Cardinal.mk_le_of_injective hi) (Cardinal.mk_set_le _)))
  have hc : IsPreconnected s := isPreconnected_iff_preconnectedSpace.mpr
    (e.surjective.denseRange.preconnectedSpace e.continuous)
  have hm : (-1 : ℝ) ∈ s := neg_ne_zero.mpr one_ne_zero
  have hp : (1 : ℝ) ∈ s := one_ne_zero
  exact hc.ordConnected.out hm hp (show (0 : ℝ) ∈ Icc (-1) 1 by norm_num) rfl

/-- In an R₁ space every point of an irreducible closed set is generic. -/
theorem quasiSober_of_r1 [R1Space X] : QuasiSober X := by
  refine ⟨fun {F} hf hc ↦ ?_⟩
  obtain ⟨x, hx⟩ := hf.1
  refine ⟨x, Set.Subset.antisymm (closure_minimal (singleton_subset_iff.mpr hx) hc) ?_⟩
  intro y hy
  rcases specializes_or_disjoint_nhds x y with h | h
  · exact specializes_iff_mem_closure.mp h
  obtain ⟨U, hu, V, hv, hd⟩ := Filter.disjoint_iff.mp h
  obtain ⟨z, _, hzu, hzv⟩ := hf.2 _ _ isOpen_interior isOpen_interior
    ⟨x, hx, mem_interior_iff_mem_nhds.mpr hu⟩ ⟨y, hy, mem_interior_iff_mem_nhds.mpr hv⟩
  exact (Set.disjoint_left.mp hd (interior_subset hzu) (interior_subset hzv)).elim

/-- Right translates of a local π-base produce a countable neighbourhood basis. -/
theorem firstCountable_of_group_piCharacter [h : AdmitsTopologicalGroupStructure X]
    [hp : CountablePiCharacter X] : FirstCountableTopology X := by
  obtain ⟨g, ht⟩ := h.out
  refine ⟨fun x ↦ ?_⟩
  obtain ⟨B, hB, hc⟩ := hp.out x
  let f : X × X → X := fun p ↦ p.1 * p.2⁻¹ * x
  have hf : Continuous f := (continuous_fst.mul continuous_snd.inv).mul continuous_const
  have he (a : X) : f (a, a) = x := by simp [f]
  have hb : (𝓝 x).HasBasis (fun V ↦ V ∈ B) (fun V ↦ f '' (V ×ˢ V)) := by
    refine ⟨fun U ↦ ⟨fun hu ↦ ?_, ?_⟩⟩
    · have hu' : f ⁻¹' U ∈ 𝓝 (x, x) :=
        hf.continuousAt.preimage_mem_nhds (by rwa [he])
      rw [nhds_prod_eq] at hu'
      obtain ⟨s, hs, t, ht', hst⟩ := Filter.mem_prod_iff.mp hu'
      obtain ⟨W, hw, hw', hx⟩ := mem_nhds_iff.mp (inter_mem hs ht')
      obtain ⟨V, hv, hV⟩ := hB.2 W hw' hx
      exact ⟨V, hv, image_subset_iff.mpr ((prod_mono ((hV.trans hw).trans inter_subset_left)
        ((hV.trans hw).trans inter_subset_right)).trans hst)⟩
    · rintro ⟨V, hv, hsub⟩
      obtain ⟨ho, a, ha⟩ := hB.1 V hv
      let e := _root_.Homeomorph.mulRight (a⁻¹ * x)
      have hea : e a = x := by simp [e]
      refine mem_of_superset ((e.isOpenMap V ho).mem_nhds ⟨a, ha, hea⟩) ?_
      rintro _ ⟨b, hb, rfl⟩
      exact hsub ⟨(b, a), ⟨hb, ha⟩, mul_assoc _ _ _⟩
  exact Filter.HasCountableBasis.isCountablyGenerated ⟨hb, hc⟩

/-- A closed copy of the power of the naturals supplies a closed discrete continuum. -/
theorem RealsContinuumPower.closedDiscreteContinuum :
    ∃ s : Set RealsContinuumPower, IsClosed s ∧ IsDiscrete s ∧ 𝔠 ≤ #s := by
  have he := isClosedEmbedding_naturals
  obtain ⟨s, hc, hd, hm⟩ := NaturalsContinuumPower.closedDiscreteContinuum
  refine ⟨_, he.isClosedMap s hc, hd.image he.isInducing, ?_⟩
  rwa [mk_image_eq he.injective]

open SizeThreeGapResolutions in
/-- Coordinate vectors indexed by the reals are uniformly separated in ℓ¹. -/
theorem l1SuperContinuum_closedDiscreteContinuum :
    ∃ s : Set L1SuperContinuum, IsClosed s ∧ IsDiscrete s ∧ 𝔠 ≤ #s := by
  classical
  let i (r : ℝ) : SizeTwoGapResolutions.SuperContinuum := {{r}}
  let f (r : ℝ) : L1SuperContinuum := lp.single (p := 1) (i r) 1
  have hd (r t : ℝ) (hrt : r ≠ t) : 1 ≤ dist (f r) (f t) := by
    have hne : i t ≠ i r := by simp [i, hrt.symm]
    rw [dist_eq_norm]
    simpa [f, lp.single_apply, hne, hne.symm] using
      lp.norm_apply_le_norm one_ne_zero (f r - f t) (i r)
  have hi : Function.Injective f := fun r t he ↦ by
    by_contra hrt
    have h := hd r t hrt
    rw [he, dist_self] at h
    exact one_pos.not_ge h
  exact exists_closed_discrete_continuum_le_of_pairwise_le_dist zero_lt_one hi hd

/-- Point-countable open refinements on a separable space have countably many
nonempty members. -/
theorem lindelof_of_separable_metaLindelof [SeparableSpace X] [h : MetaLindelofSpace X] :
    LindelofSpace X := by
  classical
  refine ⟨isLindelof_of_countable_subcover fun U ho hu ↦ ?_⟩
  obtain ⟨V, hv, hpt⟩ := h.refineCover (range U) (forall_mem_range.mpr ho)
    (by rw [sUnion_range]; exact univ_subset_iff.mp hu)
  obtain ⟨D, hD, hd⟩ := exists_countable_dense X
  let W := {v ∈ V 0 | v.Nonempty}
  have hw : W.Countable := by
    apply (hD.biUnion (fun x _ ↦ hpt x)).mono
    rintro v ⟨hv', hn⟩
    obtain ⟨x, hx, hx'⟩ := hd.inter_open_nonempty _ ((hv 0).isOpen v hv') hn
    exact mem_iUnion₂.mpr ⟨x, hx', hv', hx⟩
  have hr (v : W) : ∃ i, v.val ⊆ U i := by
    obtain ⟨_, ⟨i, rfl⟩, hi⟩ := (hv 0).refines v v.property.1
    exact ⟨i, hi⟩
  choose f hf using hr
  have : Countable W := hw
  refine ⟨range f, countable_range _, fun x _ ↦ ?_⟩
  obtain ⟨v, hv', hx⟩ := Refinements.member (hv 0).cover x
  let w : W := ⟨v, hv', x, hx⟩
  exact mem_iUnion₂.mpr ⟨f w, mem_range_self _, hf w hx⟩

/-- The finite order at a point bounds the indices of cover members needed there. -/
theorem countablyMetacompact_of_submeta [h : SubmetacompactSpace X] :
    CountablyMetacompactSpace X := by
  classical
  apply countablyMetacompactSpace_of_exists_closed_shrinking
  intro G hm ho hc
  obtain ⟨V, hv, hfin⟩ := h.refineCover (range G) (forall_mem_range.mpr ho)
    (by rwa [sUnion_range])
  let A (n i : ℕ) : Set X := (⋃₀ {v ∈ V i | ¬ v ⊆ G n})ᶜ
  let C (n : ℕ) := ⋃ i ∈ Iic n, A n i
  refine ⟨C, fun n ↦ (finite_Iic n).isClosed_biUnion (fun i _ ↦ ?_), ?_, ?_⟩
  · apply IsOpen.isClosed_compl
    exact isOpen_sUnion fun v hv' ↦ (hv i).isOpen v hv'.1
  · intro n x hx
    obtain ⟨i, _, hi⟩ := mem_iUnion₂.mp hx
    obtain ⟨v, hv', hxv⟩ := Refinements.member (hv i).cover x
    exact (show v ⊆ G n from Classical.byContradiction fun hn ↦ hi (mem_sUnion.mpr
      ⟨v, ⟨hv', hn⟩, hxv⟩)) hxv
  · apply eq_univ_of_forall
    intro x
    obtain ⟨i, hi⟩ := hfin x
    have hr (v : {v ∈ V i | x ∈ v}) : ∃ j, v.val ⊆ G j := by
      obtain ⟨_, ⟨j, rfl⟩, hj⟩ := (hv i).refines v v.property.1
      exact ⟨j, hj⟩
    choose k hk using hr
    have : Finite {v ∈ V i | x ∈ v} := hi
    obtain ⟨m, hm'⟩ := (finite_range k).bddAbove
    refine mem_iUnion.mpr ⟨max m i, mem_iUnion₂.mpr ⟨i, mem_Iic.mpr (le_max_right m i), ?_⟩⟩
    intro hx
    obtain ⟨v, ⟨hv', hn⟩, hxv⟩ := mem_sUnion.mp hx
    let w : {v ∈ V i | x ∈ v} := ⟨v, hv', hxv⟩
    exact hn ((hk w).trans (hm ((hm' (mem_range_self (f := k) w)).trans (le_max_left _ _))))

/-- A proper specialization spreads to every ordered pair by double transitivity. -/
theorem indiscrete_of_stronglyTwo_not_t1 [h : StronglyTwoHomogeneousSpace X]
    (ht : ¬ T1Space X) : IndiscreteTopology X := by
  rw [t1Space_iff_specializes_imp_eq] at ht
  push Not at ht
  obtain ⟨a, b, hab, hne⟩ := ht
  have hs (x y : X) : x ⤳ y := by
    by_cases hxy : x = y
    · exact hxy ▸ specializes_refl _
    obtain ⟨e, hx, hy⟩ := h.out a b x y hne hxy
    rw [← hx, ← hy]
    exact hab.map e.continuous
  exact IndiscreteTopology.of_forall_inseparable fun x y ↦
    inseparable_iff_specializes_and.mpr ⟨hs x y, hs y x⟩

namespace NaturalsContinuumPower

private theorem modified_codes {b : unitInterval} {a : ℕ → unitInterval}
    (ha : Tendsto a atTop (𝓝 b)) (i : unitInterval) :
    ∃ k : ℕ, (∀ n, Function.update (distanceCode (a n)) b 1 i ≤ k) ∧
      ∀ᶠ n in atTop, Function.update (distanceCode (a n)) b 1 i ≠ 0 := by
  by_cases h : i = b
  · subst i
    exact ⟨1, by simp, by simp⟩
  have hne : b ≠ i := Ne.symm h
  have ht : Tendsto (fun n ↦ 1 / dist (a n) i) atTop (𝓝 (1 / dist b i)) :=
    tendsto_const_nhds.div (ha.dist tendsto_const_nhds) (dist_ne_zero.mpr hne)
  obtain ⟨r, hr⟩ := ht.bddAbove_range
  refine ⟨⌈r⌉₊ + 1, fun n ↦ ?_, ?_⟩
  · rw [Function.update_of_ne h, distanceCode]
    split
    · exact Nat.zero_le _
    exact Nat.add_le_add_right (Nat.ceil_mono (hr (mem_range_self n))) _
  · have hop : IsOpen {x : unitInterval | x ≠ i} := isClosed_singleton.isOpen_compl
    filter_upwards [ha.eventually (hop.mem_nhds hne)] with n hn
    rw [Function.update_of_ne h, Ne, distanceCode_eq_zero_iff]
    exact hn

/-- The distance codes of a countable dense set cannot be separated from
the functions with no zero coordinate. -/
theorem not_pseudonormal : ¬ PseudonormalSpace NaturalsContinuumPower := by
  classical
  intro h
  obtain ⟨D, hD, hd⟩ := exists_countable_dense unitInterval
  let F := distanceCode '' D
  let G := {f : NaturalsContinuumPower | ∀ i, f i ≠ 0}
  have hF : IsClosed F := isClosed_of_subset_discrete_closed (image_subset_range _ _)
    isDiscrete_range_distanceCode isClosed_range_distanceCode
  have hc0 (i : unitInterval) : IsClosed {f : NaturalsContinuumPower | f i ≠ 0} :=
    (isClosed_discrete {n : ℕ | n ≠ 0}).preimage
      (show Continuous (fun f : NaturalsContinuumPower ↦ f i) from continuous_apply i)
  have hG : IsClosed G := by
    simp only [G, ofPred_forall]
    exact isClosed_iInter hc0
  have hdis : Disjoint F G := by
    apply disjoint_left.mpr
    rintro _ ⟨a, _, rfl⟩ hg
    exact hg a ((distanceCode_eq_zero_iff a a).mpr rfl)
  obtain ⟨U, V, ho, hv, hfu, hgv, huv⟩ := h.out (hD.image _) hF hG hdis
  have cover (a : D) := isOpen_pi_iff.mp ho (distanceCode a) (hfu (mem_image_of_mem _ a.property))
  choose I A hA hU using cover
  have : Countable D := hD
  have hc : (⋃ a, (I a : Set unitInterval)).Countable :=
    countable_iUnion fun a ↦ (I a).finite_toSet.countable
  obtain ⟨b, hb⟩ : ∃ b, b ∉ ⋃ a, (I a : Set unitInterval) := by
    by_contra! hn
    have : Countable unitInterval :=
      countable_univ_iff.mp ((eq_univ_of_forall hn) ▸ hc)
    have hle := Cardinal.mk_le_aleph0 (α := unitInterval)
    rw [mk_unitInterval] at hle
    exact aleph0_lt_continuum.not_ge hle
  obtain ⟨a, ha, ht⟩ := mem_closure_iff_seq_limit.mp (hd b)
  let x (n : ℕ) := Function.update (distanceCode (a n)) b 1
  have hu (n) : x n ∈ U := by
    let d : D := ⟨a n, ha n⟩
    apply hU d
    intro i hi
    have hi' : i ≠ b := fun he ↦ hb (mem_iUnion.mpr ⟨d, he ▸ hi⟩)
    rw [show x n i = distanceCode d i from Function.update_of_ne hi' ..]
    exact (hA d i hi).2
  choose k hk hp using modified_codes ht
  have hK : IsCompact (univ.pi fun i ↦ Iic (k i)) :=
    isCompact_univ_pi fun i ↦ (finite_Iic _).isCompact
  obtain ⟨p, _, hcl⟩ := hK.exists_clusterPt (f := map x atTop)
    (le_principal_iff.mpr (eventually_map.mpr (Eventually.of_forall fun n i _ ↦ hk i n)))
  have hg : p ∈ G := by
    intro i
    have hm : {f : NaturalsContinuumPower | f i ≠ 0} ∈ map x atTop := eventually_map.mpr (hp i)
    have hp' := hcl.mem_closure_of_mem _ hm
    rw [(hc0 i).closure_eq] at hp'
    exact hp'
  obtain ⟨z, hz, hz'⟩ := mem_closure_iff.mp (hcl.mem_closure_of_mem U
    (eventually_map.mpr (Eventually.of_forall hu))) V hv (hgv hg)
  exact disjoint_left.mp huv hz' hz

end NaturalsContinuumPower

/-- A closed copy of the natural-number power obstructs pseudonormality. -/
theorem RealsContinuumPower.not_pseudonormal : ¬ PseudonormalSpace RealsContinuumPower := by
  intro h
  exact NaturalsContinuumPower.not_pseudonormal
    (PseudonormalSpace.of_isClosedEmbedding isClosedEmbedding_naturals)

end TopologyByExample
