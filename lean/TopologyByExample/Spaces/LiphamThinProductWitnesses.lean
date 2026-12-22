/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.ThinProductSigma
public import TopologyByExample.Theorems.SigmaCompactDispersion
public import TopologyByExample.Spaces.LiphamMultipliedWitnesses
public import TopologyByExample.Spaces.LiphamDoubledWitnesses
public import TopologyByExample.Spaces.LiphamRefinedWitnesses

/-!
# Point operations on the thin bridge product over the σ-product

The thin bridge product `X₀ = ThinProductSigma.PlainSigma ℝ` is a Hausdorff, normal, Lindelöf,
meagre Lipham space that is neither first countable nor separable. Its biconnectedness comes from
the projection to the thin bridge tree, whose port set is a core: any two nondegenerate connected
sets meet in a port. The projection has totally disconnected fibres and singleton fibres over the
ports, so the preimage of the ports, a countable set, is a core of `X₀`.

Doubling a point of `X₀` outside the core, or multiplying it by `ℕ`, therefore gives Lipham spaces
that are Lindelöf but not separable:

* `DoubledThin` (the point doubled): row `0000000000110100001`, paracompact;
* `MultipliedThin` (the point multiplied by `ℕ`): row `0000000000100100001`, not paracompact.

Refining the topology at the same point, by removing from its neighbourhoods a sequence that
converges to it, gives a Hausdorff Lipham space that is not regular:

* `ThinRefinement`: row `1000000000100100001`.

The sequence lies in the fibre over a non-port point of the tree and converges in the σ-product.
Refining along a convergent sequence keeps a non-first-countable space non-first-countable, and a
meagre space without isolated points meagre.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample.LiphamThin

open ThinProductSigma BaireMiller OpenProblems.Solutions.SigmaProductCantorCube

/-! ### The base space -/

/-- The thin bridge product over the σ-product of `ℝ` copies of `2`. -/
abbrev Base := PlainSigma ℝ

theorem t1Space : T1Space Base := plain_t1 ℝ

theorem normalSpace : NormalSpace Base := plain_normal ℝ

theorem lindelofSpace : LindelofSpace Base := plain_lindelof ℝ

theorem biconnectedSpace : BiconnectedSpace Base := plain_biconnected ℝ

attribute [local instance] t1Space normalSpace lindelofSpace biconnectedSpace

theorem t2Space : T2Space Base := inferInstance

theorem regularSpace : RegularSpace Base := inferInstance

theorem paracompactSpace : ParacompactSpace Base :=
  paracompactSpace_of_regularSpace_of_lindelofSpace

theorem carrier_nontrivial : Nontrivial ThinBridgeTree.carrier :=
  ThinProduct.nt ThinBridgeTree.carrier ThinBridgeTree.size

attribute [local instance] carrier_nontrivial

theorem surjective_proj :
    Function.Surjective (PortProduct.proj (ThinProduct.ports ThinBridgeTree.carrier)
      (SigmaProduct ℝ)) := fun y ↦
  ⟨PortProduct.glue _ _ (y, Classical.arbitrary _), PortProduct.proj_glue _ _ _⟩

theorem nontrivial : Nontrivial Base := surjective_proj.nontrivial

attribute [local instance] t2Space paracompactSpace nontrivial

theorem hasCountableDispersionSet : HasCountableDispersionSet Base := plain_cdisp ℝ

theorem not_firstCountableTopology : ¬FirstCountableTopology Base := fun _ ↦
  plain_not_seq ℝ inferInstance

theorem not_separableSpace : ¬SeparableSpace Base := plain_not_sep

theorem not_sigmaCompactSpace : ¬SigmaCompactSpace Base := fun _ ↦
  haveI := hasCountableDispersionSet
  not_separableSpace separable_of_sigmaCompact_connected_dispersion

theorem not_locallyConnectedSpace : ¬LocallyConnectedSpace Base :=
  not_locallyConnectedSpace_of_t2Space_of_biconnectedSpace

/-- The points over the ports of the thin bridge tree. -/
def core : Set Base :=
  PortProduct.proj (ThinProduct.ports ThinBridgeTree.carrier) (SigmaProduct ℝ) ⁻¹'
    ThinProduct.ports ThinBridgeTree.carrier

theorem coreIntersection : CoreIntersection Base core :=
  coreIntersection_of_light (PortProduct.cont_proj _ _)
    (PortProduct.td _ _ (ThinProduct.closed ThinBridgeTree.carrier))
    (fun m hm ↦ PortProduct.one _ _ m hm) (ThinProduct.meet ThinBridgeTree.carrier)

theorem core_countable : core.Countable := by
  refine Set.Countable.mono (s₂ := ⋃ k ∈ ThinProduct.ports ThinBridgeTree.carrier,
    PortProduct.proj _ (SigmaProduct ℝ) ⁻¹' {k}) (fun z hz ↦ mem_biUnion hz rfl) ?_
  exact (ThinProduct.count ThinBridgeTree.carrier).biUnion fun k hk ↦
    (PortProduct.one _ _ k hk).countable

theorem exists_notMem_ports : ∃ y, y ∉ ThinProduct.ports ThinBridgeTree.carrier :=
  exists_notMem_of_forall_isClosed (ThinProduct.closed ThinBridgeTree.carrier)

/-- The point of the σ-product with empty support. -/
def zero : SigmaProduct ℝ := ⟨fun _ ↦ false, by simp [SigmaProduct]⟩

/-- A point of the thin bridge tree that is not a port. -/
def base : ThinBridgeTree.carrier := exists_notMem_ports.choose

theorem base_notMem : base ∉ ThinProduct.ports ThinBridgeTree.carrier :=
  exists_notMem_ports.choose_spec

/-- A point of `X₀` outside the core. -/
def point : Base := PortProduct.glue _ _ (base, zero)

theorem point_notMem : point ∉ core := by
  simpa [core, point] using base_notMem

theorem not_isOpen_singleton : ¬IsOpen ({point} : Set Base) :=
  not_isOpen_singleton_of_preconnectedSpace _

theorem point_neBot : (𝓝[≠] point).NeBot := neBot_of_not_isOpen not_isOpen_singleton

attribute [local instance] point_neBot

/-- A continuous surjection reflects σ-compactness failures. -/
theorem not_sigmaCompactSpace_of_surjective {Z : Type*} [TopologicalSpace Z] {f : Z → Base}
    (hf : Continuous f) (hs : Function.Surjective f) : ¬SigmaCompactSpace Z := fun _ ↦
  not_sigmaCompactSpace (isSigmaCompact_univ_iff.mp (by
    simpa [hs.range_eq] using (isSigmaCompact_univ (X := Z)).image hf))

/-! ### The doubled point -/

/-- The thin bridge product with a point outside the core doubled. -/
abbrev DoubledThin := DoubledPoint Base point

theorem doubled_lindelofSpace : LindelofSpace DoubledThin := by
  refine ⟨?_⟩
  have h : (univ : Set DoubledThin) = range DoubledPoint.of ∪ {DoubledPoint.twin} := by
    ext z
    cases z <;> simp
  rw [h, ← image_univ]
  exact (isLindelof_univ.image LiphamDoubled.isOpenEmbedding_of.continuous).union
    isLindelof_singleton

namespace DoubledThin

theorem nontrivial : Nontrivial DoubledThin := LiphamDoubled.nontrivial

theorem t1Space : T1Space DoubledThin := DoubledPoint.t1Space

theorem biconnectedSpace : BiconnectedSpace DoubledThin :=
  LiphamDoubled.biconnectedSpace not_isOpen_singleton point_notMem coreIntersection

theorem not_hasDispersionPoint : ¬HasDispersionPoint DoubledThin :=
  LiphamDoubled.not_hasDispersionPoint (plain_noDisp ℝ)

theorem not_t2Space : ¬T2Space DoubledThin := DoubledPoint.not_t2Space not_isOpen_singleton

theorem not_regularSpace : ¬RegularSpace DoubledThin :=
  have := t1Space
  not_regularSpace_of_not_t2Space not_t2Space

theorem not_completelyRegularSpace : ¬CompletelyRegularSpace DoubledThin :=
  have := t1Space
  not_completelyRegularSpace_of_not_t2Space not_t2Space

theorem not_normalSpace : ¬NormalSpace DoubledThin :=
  have := t1Space
  not_normalSpace_of_not_t2Space not_t2Space

theorem not_perfectlyNormalSpace : ¬PerfectlyNormalSpace DoubledThin :=
  have := t1Space
  not_perfectlyNormalSpace_of_not_t2Space not_t2Space

theorem not_metrizableSpace : ¬MetrizableSpace DoubledThin :=
  not_metrizableSpace_of_not_t2Space not_t2Space

theorem not_isCompletelyMetrizableSpace : ¬IsCompletelyMetrizableSpace DoubledThin :=
  not_isCompletelyMetrizableSpace_of_not_t2Space not_t2Space

theorem paracompactSpace : ParacompactSpace DoubledThin := DoubledPoint.paracompactSpace

theorem not_homogeneousSpace : ¬HomogeneousSpace DoubledThin :=
  DoubledPoint.not_homogeneousSpace not_isOpen_singleton (exists_ne point).choose_spec

theorem not_locallyConnectedSpace : ¬LocallyConnectedSpace DoubledThin :=
  LiphamDoubled.not_locallyConnectedSpace LiphamThin.not_locallyConnectedSpace

theorem not_firstCountableTopology : ¬FirstCountableTopology DoubledThin :=
  LiphamDoubled.not_firstCountableTopology LiphamThin.not_firstCountableTopology

theorem not_separableSpace : ¬SeparableSpace DoubledThin :=
  LiphamDoubled.not_separableSpace LiphamThin.not_separableSpace

theorem not_secondCountableTopology : ¬SecondCountableTopology DoubledThin := fun _ ↦
  not_separableSpace inferInstance

theorem lindelofSpace : LindelofSpace DoubledThin := doubled_lindelofSpace

theorem not_sigmaCompactSpace : ¬SigmaCompactSpace DoubledThin :=
  not_sigmaCompactSpace_of_surjective DoubledPoint.continuous_proj LiphamDoubled.surjective_proj

theorem not_compactSpace : ¬CompactSpace DoubledThin := fun _ ↦
  not_sigmaCompactSpace inferInstance

theorem not_baireSpace : ¬BaireSpace DoubledThin := LiphamDoubled.not_baireSpace (plain_meagre ℝ)

theorem hasCountableDispersionSet : HasCountableDispersionSet DoubledThin :=
  LiphamDoubled.hasCountableDispersionSet LiphamThin.hasCountableDispersionSet

theorem countableDenseHomogeneousSpace : CountableDenseHomogeneousSpace DoubledThin :=
  not_separable_countableDenseHomogeneous not_separableSpace

end DoubledThin

/-! ### The point multiplied by `ℕ` -/

/-- The thin bridge product with a point outside the core replaced by countably many copies. -/
abbrev MultipliedThin := MultipliedPoint Base point ℕ

theorem multiplied_lindelofSpace : LindelofSpace MultipliedThin := by
  refine ⟨?_⟩
  rw [← MultipliedPoint.iUnion_range_sigma]
  exact isLindelof_iUnion fun i ↦ by
    simpa [image_univ] using isLindelof_univ.image (MultipliedPoint.continuous_sigma i)

namespace MultipliedThin

theorem nontrivial : Nontrivial MultipliedThin := MultipliedPoint.nontrivial

theorem t1Space : T1Space MultipliedThin := MultipliedPoint.t1Space

theorem biconnectedSpace : BiconnectedSpace MultipliedThin :=
  MultipliedPoint.biconnectedSpace point_notMem coreIntersection

theorem not_hasDispersionPoint : ¬HasDispersionPoint MultipliedThin :=
  MultipliedPoint.not_hasDispersionPoint (zero_ne_one (α := ℕ)) (plain_noDisp ℝ)

theorem not_t2Space : ¬T2Space MultipliedThin := MultipliedPoint.not_t2Space (zero_ne_one (α := ℕ))

theorem not_regularSpace : ¬RegularSpace MultipliedThin :=
  have := t1Space
  not_regularSpace_of_not_t2Space not_t2Space

theorem not_completelyRegularSpace : ¬CompletelyRegularSpace MultipliedThin :=
  have := t1Space
  not_completelyRegularSpace_of_not_t2Space not_t2Space

theorem not_normalSpace : ¬NormalSpace MultipliedThin :=
  have := t1Space
  not_normalSpace_of_not_t2Space not_t2Space

theorem not_perfectlyNormalSpace : ¬PerfectlyNormalSpace MultipliedThin :=
  have := t1Space
  not_perfectlyNormalSpace_of_not_t2Space not_t2Space

theorem not_metrizableSpace : ¬MetrizableSpace MultipliedThin :=
  not_metrizableSpace_of_not_t2Space not_t2Space

theorem not_isCompletelyMetrizableSpace : ¬IsCompletelyMetrizableSpace MultipliedThin :=
  not_isCompletelyMetrizableSpace_of_not_t2Space not_t2Space

theorem not_paracompactSpace : ¬ParacompactSpace MultipliedThin :=
  MultipliedPoint.not_paracompactSpace

theorem not_homogeneousSpace : ¬HomogeneousSpace MultipliedThin :=
  MultipliedPoint.not_homogeneousSpace (zero_ne_one (α := ℕ)) (exists_ne point).choose_spec

theorem not_locallyConnectedSpace : ¬LocallyConnectedSpace MultipliedThin :=
  MultipliedPoint.not_locallyConnectedSpace LiphamThin.not_locallyConnectedSpace

theorem not_firstCountableTopology : ¬FirstCountableTopology MultipliedThin := fun _ ↦
  LiphamThin.not_firstCountableTopology
    (MultipliedPoint.isOpenEmbedding_sigma (I := ℕ) (p := point) 0).firstCountableTopology

theorem not_separableSpace : ¬SeparableSpace MultipliedThin :=
  MultipliedPoint.not_separableSpace LiphamThin.not_separableSpace

theorem not_secondCountableTopology : ¬SecondCountableTopology MultipliedThin := fun _ ↦
  not_separableSpace inferInstance

theorem lindelofSpace : LindelofSpace MultipliedThin := multiplied_lindelofSpace

theorem not_sigmaCompactSpace : ¬SigmaCompactSpace MultipliedThin :=
  not_sigmaCompactSpace_of_surjective MultipliedPoint.continuous_proj
    MultipliedPoint.surjective_proj

theorem not_compactSpace : ¬CompactSpace MultipliedThin := fun _ ↦
  not_sigmaCompactSpace inferInstance

theorem not_baireSpace : ¬BaireSpace MultipliedThin :=
  MultipliedPoint.not_baireSpace (plain_meagre ℝ)

theorem hasCountableDispersionSet : HasCountableDispersionSet MultipliedThin :=
  MultipliedPoint.hasCountableDispersionSet core_countable point_notMem coreIntersection

theorem countableDenseHomogeneousSpace : CountableDenseHomogeneousSpace MultipliedThin :=
  not_separable_countableDenseHomogeneous not_separableSpace

end MultipliedThin

/-! ### Refining along a convergent sequence -/

section Refine

open LiphamRefined Refined

variable {X : Type*} [TopologicalSpace X] [T1Space X] {p : X} {S : Set X}

/-- If the refinement of `X` at `p` along a sequence converging to `p` is first countable, so
is `X`: away from `p` the neighbourhoods agree, and at `p` the neighbourhood filter is the join of
the refined one and the trace of the sequence's tail filter. -/
theorem firstCountableTopology_of_refined (h : IsRefiner p S (𝓟 Sᶜ)) {s : ℕ → X}
    (hs : Tendsto s atTop (𝓝 p)) (hS : S ⊆ range s)
    [FirstCountableTopology (Refined X p (𝓟 Sᶜ))] : FirstCountableTopology X := by
  refine ⟨fun x ↦ ?_⟩
  by_cases hx : x = p
  · subst hx
    have hsplit : 𝓝 x = (𝓝 x ⊓ 𝓟 Sᶜ) ⊔ (map s atTop ⊓ 𝓟 S) := by
      have htail : 𝓝 x ⊓ 𝓟 S = map s atTop ⊓ 𝓟 S := by
        refine le_antisymm (fun U hU ↦ ?_) (inf_le_inf_right _ hs)
        rw [mem_inf_principal] at hU ⊢
        have hF : {n | ¬(s n ∈ S → s n ∈ U)}.Finite := by
          have : s ⁻¹' {y | y ∈ S → y ∈ U} ∈ cofinite := by
            rw [Nat.cofinite_eq_atTop]
            exact hU
          exact mem_cofinite.1 this
        have hB : x ∉ s '' {n | ¬(s n ∈ S → s n ∈ U)} := by
          rintro ⟨n, hn, hnx⟩
          exact h.notMem (hnx ▸ (not_imp.1 hn).1)
        refine mem_of_superset ((hF.image s).isClosed.isOpen_compl.mem_nhds hB) ?_
        intro y hy hyS
        obtain ⟨n, rfl⟩ := hS hyS
        by_contra hn
        exact hy ⟨n, fun h' ↦ hn (h' hyS), rfl⟩
      rw [← htail, ← inf_sup_left, sup_principal, compl_union_self, principal_univ, inf_top_eq]
    have hmap : 𝓝 x ⊓ 𝓟 Sᶜ = map toX (𝓝 (ofX x : Refined X x (𝓟 Sᶜ))) := by
      rw [nhds_ofX_self h, map_map]
      exact map_id'.symm
    rw [hsplit, hmap]
    infer_instance
  · have : 𝓝 x = map toX (𝓝 (ofX x : Refined X p (𝓟 Sᶜ))) := by
      rw [nhds_ofX_of_ne h hx, map_map]
      exact map_id'.symm
    rw [this]
    infer_instance

/-- A refinement without isolated points of `X` reflects the Baire property. -/
theorem baireSpace_of_refined {G : Filter X} (h : IsRefiner p S G) [∀ x : X, (𝓝[≠] x).NeBot]
    [BaireSpace (Refined X p G)] : BaireSpace X := by
  refine ⟨fun f hfo hfd ↦ ?_⟩
  let E : ℕ → Set X := fun n ↦ f n \ insert p S
  have hO : ∀ n, IsOpen (ofX '' E n : Set (Refined X p G)) := fun n ↦ by
    refine isOpen_iff_mem_nhds.2 ?_
    rintro _ ⟨v, hv, rfl⟩
    rw [nhds_ofX_of_ne h fun e ↦ hv.2 (e ▸ mem_insert _ _)]
    exact image_mem_map (((hfo n).sdiff (isClosed_insert h)).mem_nhds hv)
  have hD : ∀ n, Dense (ofX '' E n : Set (Refined X p G)) := fun n ↦
    dense_image_ofX h (dense_diff h (hfd n)) (disjoint_left.2 fun _ hz hzS ↦ hz.2 (Or.inr hzS))
  have hI := dense_iInter_of_isOpen_nat hO hD
  have himage : toX '' ⋂ n, (ofX '' E n : Set (Refined X p G)) = ⋂ n, E n := by
    rw [image_iInter ⟨injective_toX, surjective_toX⟩]
    simp [image_image]
  have := (surjective_toX.denseRange).dense_image (continuous_toX h) hI
  rw [himage] at this
  exact this.mono (iInter_mono fun n ↦ sdiff_subset)

end Refine

/-! ### The refinement of `X₀` -/

open LiphamRefined Refined

theorem neBot (x : Base) : (𝓝[≠] x).NeBot :=
  neBot_of_not_isOpen (not_isOpen_singleton_of_preconnectedSpace x)

attribute [local instance] neBot

open Classical in
/-- Points of the fibre over `base` with one-point supports. -/
def seq (n : ℕ) : Base := PortProduct.glue _ _ (base, single (n : ℝ))

open Classical in
theorem tendsto_single : Tendsto (fun n : ℕ ↦ single (n : ℝ)) atTop (𝓝 zero) := by
  rw [tendsto_subtype_rng, tendsto_pi_nhds]
  intro j
  refine tendsto_const_nhds.congr' ?_
  filter_upwards [tendsto_natCast_atTop_atTop.eventually_gt_atTop j] with n hn
  simp [zero, single_apply, hn.ne]

theorem tendsto_seq : Tendsto seq atTop (𝓝[≠] point) := by
  refine tendsto_nhdsWithin_iff.2 ⟨((PortProduct.cont _ _).tendsto _).comp
    (tendsto_const_nhds.prodMk_nhds tendsto_single), Eventually.of_forall fun n hn ↦ ?_⟩
  have := congrArg Prod.snd (PortProduct.inj _ _ (a := (base, _)) base_notMem hn)
  have hv := congrArg (fun z : SigmaProduct ℝ ↦ z.val (n : ℝ)) this
  classical
  simp [zero, single_apply] at hv

/-- The points of the sequence. -/
def seqSet : Set Base := range seq \ {point}

theorem point_notMem_seqSet : point ∉ seqSet := fun h ↦ h.2 rfl

theorem seqSet_diff_finite : ∀ U ∈ 𝓝 point, (seqSet \ U).Finite := by
  intro U hU
  have hev : ∀ᶠ n in cofinite, seq n ∈ U := by
    rw [Nat.cofinite_eq_atTop]
    exact (tendsto_seq.mono_right nhdsWithin_le_nhds) hU
  refine (hev.image seq).subset ?_
  rintro _ ⟨⟨⟨n, rfl⟩, -⟩, hn⟩
  exact ⟨n, hn, rfl⟩

theorem seqSet_countable : seqSet.Countable := (countable_range _).mono sdiff_subset

theorem seqSet_infinite : seqSet.Infinite := by
  intro hfin
  have hmem : seqSetᶜ ∩ {point}ᶜ ∈ 𝓝[≠] point :=
    inter_mem (mem_nhdsWithin_of_mem_nhds
      (hfin.isClosed.isOpen_compl.mem_nhds point_notMem_seqSet)) self_mem_nhdsWithin
  obtain ⟨n, hnS, hnp⟩ := (tendsto_seq.eventually_mem hmem).exists
  exact hnS ⟨mem_range_self n, hnp⟩

theorem inter_nonempty {U : Set Base} (hU : U ∈ 𝓝 point) : (seqSet ∩ U).Nonempty := by
  obtain ⟨z, hzA, hz⟩ := (seqSet_infinite.sdiff (seqSet_diff_finite U hU)).nonempty
  exact ⟨z, hzA, by_contra fun hzU ↦ hz ⟨hzA, hzU⟩⟩

/-- The thin bridge product with a convergent sequence removed from the neighbourhoods of
`point`. -/
abbrev ThinRefinement := Refined Base point (𝓟 seqSetᶜ)

namespace ThinRefinement

theorem isRefiner : IsRefiner point seqSet (𝓟 seqSetᶜ) :=
  isRefiner_of_finite point_notMem_seqSet seqSet_diff_finite le_rfl

/-- The refinement is not regular at `point`. -/
theorem not_closedNhdsBasisAt : ¬ClosedNhdsBasisAt (ofX point : ThinRefinement) :=
  not_closedNhdsBasisAt_self isRefiner Subset.rfl (mem_principal_self _)
    fun _ hU ↦ inter_nonempty hU

theorem nontrivial : Nontrivial ThinRefinement := LiphamRefined.nontrivial

theorem t2Space : T2Space ThinRefinement := LiphamRefined.t2Space isRefiner

theorem t1Space : T1Space ThinRefinement := have := t2Space; inferInstance

theorem biconnectedSpace : BiconnectedSpace ThinRefinement :=
  LiphamRefined.biconnectedSpace isRefiner

theorem not_hasDispersionPoint : ¬HasDispersionPoint ThinRefinement :=
  LiphamRefined.not_hasDispersionPoint isRefiner (plain_noDisp ℝ)

theorem not_regularSpace : ¬RegularSpace ThinRefinement :=
  not_regularSpace_of not_closedNhdsBasisAt

theorem not_completelyRegularSpace : ¬CompletelyRegularSpace ThinRefinement :=
  fun _ ↦ not_regularSpace inferInstance

theorem not_normalSpace : ¬NormalSpace ThinRefinement :=
  have := t1Space
  fun _ ↦ not_regularSpace inferInstance

theorem not_perfectlyNormalSpace : ¬PerfectlyNormalSpace ThinRefinement :=
  have := t1Space
  fun _ ↦ not_regularSpace inferInstance

theorem not_metrizableSpace : ¬MetrizableSpace ThinRefinement :=
  fun _ ↦ not_regularSpace inferInstance

theorem not_isCompletelyMetrizableSpace : ¬IsCompletelyMetrizableSpace ThinRefinement :=
  fun _ ↦ not_regularSpace inferInstance

theorem not_paracompactSpace : ¬ParacompactSpace ThinRefinement :=
  have := t2Space
  fun _ ↦ not_regularSpace inferInstance

theorem not_firstCountableTopology : ¬FirstCountableTopology ThinRefinement := fun _ ↦
  LiphamThin.not_firstCountableTopology
    (firstCountableTopology_of_refined isRefiner (tendsto_seq.mono_right nhdsWithin_le_nhds)
      sdiff_subset)

theorem not_separableSpace : ¬SeparableSpace ThinRefinement := fun _ ↦
  LiphamThin.not_separableSpace
    ((surjective_toX.denseRange).separableSpace (continuous_toX isRefiner))

theorem not_secondCountableTopology : ¬SecondCountableTopology ThinRefinement := fun _ ↦
  not_separableSpace inferInstance

theorem lindelofSpace : LindelofSpace ThinRefinement :=
  LiphamRefined.lindelofSpace isRefiner seqSet_countable

theorem not_sigmaCompactSpace : ¬SigmaCompactSpace ThinRefinement :=
  not_sigmaCompactSpace_of_surjective (continuous_toX isRefiner) surjective_toX

theorem not_compactSpace : ¬CompactSpace ThinRefinement :=
  fun _ ↦ not_sigmaCompactSpace inferInstance

theorem not_baireSpace : ¬BaireSpace ThinRefinement := fun _ ↦
  haveI := baireSpace_of_refined isRefiner
  not_isMeagre_of_isOpen isOpen_univ univ_nonempty (plain_meagre ℝ)

theorem hasCountableDispersionSet : HasCountableDispersionSet ThinRefinement :=
  LiphamRefined.hasCountableDispersionSet isRefiner LiphamThin.hasCountableDispersionSet

theorem not_locallyConnectedSpace : ¬LocallyConnectedSpace ThinRefinement :=
  have := t2Space
  have := nontrivial
  have := biconnectedSpace
  not_locallyConnectedSpace_of_t2Space_of_biconnectedSpace

theorem not_homogeneousSpace : ¬HomogeneousSpace ThinRefinement :=
  not_homogeneousSpace_of isRefiner (exists_ne point).choose_spec not_closedNhdsBasisAt

theorem countableDenseHomogeneousSpace : CountableDenseHomogeneousSpace ThinRefinement :=
  not_separable_countableDenseHomogeneous not_separableSpace

end ThinRefinement

end TopologyByExample.LiphamThin
