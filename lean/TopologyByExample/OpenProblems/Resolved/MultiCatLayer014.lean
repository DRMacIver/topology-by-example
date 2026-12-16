/-
Copyright (c) 2026 Lucas Wiman, Evgenii Pavlov, David R. MacIver,
  Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman, Evgenii Pavlov, David R. MacIver, Deklan Webster
-/
module

import Mathlib.Order.Filter.Ultrafilter.Cardinality
public import TopologyByExample.Axioms.TowerNumber
public import TopologyByExample.OpenProblems.CompactaAndHomogeneity
public import TopologyByExample.OpenProblems.CpTheoryAndFunctionSpaces
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard03
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard05
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
public import TopologyByExample.OpenProblems.FrontierMined.Homeomorphisms
public import TopologyByExample.OpenProblems.FrontierMined.NamedDEF
public import TopologyByExample.OpenProblems.FrontierMined.NamedJKLM
public import TopologyByExample.OpenProblems.FrontierMined.NamedRS
public import TopologyByExample.OpenProblems.FrontierMined.NamedTUVWXYZ
public import TopologyByExample.OpenProblems.FrontierMined.Polish
public import TopologyByExample.OpenProblems.Opit1GeneralContinuaAlgCp
public import TopologyByExample.OpenProblems.Opit1MobiOrderedCpMauldin
public import TopologyByExample.OpenProblems.PearlTopologyProceedings1
public import TopologyByExample.OpenProblems.PearlTopologyProceedings2
public import TopologyByExample.OpenProblems.Resolved.FrontierMinedNamedABC
public import TopologyByExample.OpenProblems.Resolved.FrontierMinedNamedDEF
public import TopologyByExample.OpenProblems.Resolved.FrontierMinedNamedJKLM
public import TopologyByExample.OpenProblems.Resolved.FrontierMinedNamedRS
public import TopologyByExample.OpenProblems.Resolved.Helpers.GeneralLayer001
public import TopologyByExample.OpenProblems.Resolved.Helpers.GeneralLayer013
public import TopologyByExample.OpenProblems.Resolved.Helpers.TbeOp0172
public import TopologyByExample.OpenProblems.Resolved.MultiCatLayer002
public import TopologyByExample.OpenProblems.Resolved.MultiCatLayer009
public import TopologyByExample.OpenProblems.Resolved.Opit1GeneralContinuaAlgCpPart02
import TopologyByExample.OpenProblems.Resolved.TkachukCpVol4
public import TopologyByExample.Operators.CountablePower
public import TopologyByExample.Operators.OnePoint
public import TopologyByExample.Operators.PointwiseFunctionSpace
public import TopologyByExample.Operators.Product
public import TopologyByExample.Operators.ProductTransfers
public import TopologyByExample.Operators.SmythPowerdomain.Basic
public import TopologyByExample.Operators.SparseTwin001
public import TopologyByExample.Operators.SparseTwin002
public import TopologyByExample.Operators.Sum
public import TopologyByExample.Spaces.LongLine
public import TopologyByExample.Spaces.LongOrderBounds
import TopologyByExample.Spaces.LongSpaceCardinalities
public import TopologyByExample.Spaces.MisraPart03
public import TopologyByExample.Spaces.SolomonVariantDouble
public import TopologyByExample.Theorems.ArcConnectedness
public import TopologyByExample.Theorems.CWComplexProperties
public import TopologyByExample.Theorems.CofiniteTopology
public import TopologyByExample.Theorems.CollectionwiseNormal
public import TopologyByExample.Theorems.CompactHausdorffCore
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.CompactPathlessCone
public import TopologyByExample.Theorems.CompactnessVariants
public import TopologyByExample.Theorems.Connectedness
public import TopologyByExample.Theorems.ConnectednessExtremes
public import TopologyByExample.Theorems.Consolidated.CantorOrbit
public import TopologyByExample.Theorems.Consolidated.Sweep29
public import TopologyByExample.Theorems.Consolidated.Sweep30
public import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.CountableSpread
public import TopologyByExample.Theorems.DenseFilterExpansion
public import TopologyByExample.Theorems.DiamondScatteredQuotient
public import TopologyByExample.Theorems.Disconnectedness
public import TopologyByExample.Theorems.DiscreteCompactExtensionTopology
public import TopologyByExample.Theorems.DispersionPoint
public import TopologyByExample.Theorems.DomainTheoryOperatorTransfers
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.ExcludedPointTopologies
public import TopologyByExample.Theorems.FilterAttachment
public import TopologyByExample.Theorems.FixedMore
public import TopologyByExample.Theorems.FortSpaces
public import TopologyByExample.Theorems.FullNormality
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.HewittRealcompactification
public import TopologyByExample.Theorems.HomeomorphismGroupCore
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.Indiscrete
public import TopologyByExample.Theorems.KappaDowker.Normal
public import TopologyByExample.Theorems.LinesWithOrigins
public import TopologyByExample.Theorems.Metacompactness
public import TopologyByExample.Theorems.Morita.Balogh.Omega1Top
public import TopologyByExample.Theorems.OpenNatExtension
import TopologyByExample.Theorems.OpenProblemTheorems
public import TopologyByExample.Theorems.PSpaces
public import TopologyByExample.Theorems.Paracompactness
import TopologyByExample.Theorems.PathToArc
public import TopologyByExample.Theorems.PolishBiconnectedDispersion
public import TopologyByExample.Theorems.PolishBiconnectedVL.JumpStrip
public import TopologyByExample.Theorems.PolishBiconnectedVL.MarkedPoints
public import TopologyByExample.Theorems.PolishSpacesBrouwerDim
public import TopologyByExample.Theorems.PolishSpacesClassic1
public import TopologyByExample.Theorems.PolishSpacesCore
public import TopologyByExample.Theorems.PolishSpacesOperators
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.RayExtensions
public import TopologyByExample.Theorems.RearrangementNumber.Riemann
public import TopologyByExample.Theorems.Separation
public import TopologyByExample.Theorems.SeparationVariants
public import TopologyByExample.Theorems.SequentialInverseLimit
public import TopologyByExample.Theorems.SigmaDiscreteBase
public import TopologyByExample.Theorems.SigmaLocallyFiniteBase
public import TopologyByExample.Theorems.SingularHomologyMayerVietoris
public import TopologyByExample.Theorems.SlitCompletion
public import TopologyByExample.Theorems.SmallClasses
public import TopologyByExample.Theorems.SparseTwin003
public import TopologyByExample.Theorems.SparseTwin004
public import TopologyByExample.Theorems.SparseTwin005
public import TopologyByExample.Theorems.SparseTwin006
public import TopologyByExample.Theorems.SparseTwin007
public import TopologyByExample.Theorems.SparseTwin008
public import TopologyByExample.Theorems.SparseTwin009
public import TopologyByExample.Theorems.SparseTwin010
public import TopologyByExample.Theorems.SparseTwin012
public import TopologyByExample.Theorems.SparseTwin013
public import TopologyByExample.Theorems.SparseTwin014
public import TopologyByExample.Theorems.SparseTwin015
public import TopologyByExample.Theorems.SparseTwin023
public import TopologyByExample.Theorems.SparseTwin045
public import TopologyByExample.Theorems.SparseTwin046
public import TopologyByExample.Theorems.SparseTwin048
public import TopologyByExample.Theorems.SparseTwin058
public import TopologyByExample.Theorems.SparseTwin059
public import TopologyByExample.Theorems.SparseTwin061
public import TopologyByExample.Theorems.SparseTwin064
public import TopologyByExample.Theorems.SparseTwin070
public import TopologyByExample.Theorems.SparseTwin076
public import TopologyByExample.Theorems.SparseTwin077
public import TopologyByExample.Theorems.SparseTwin078
public import TopologyByExample.Theorems.SparseTwin083
public import TopologyByExample.Theorems.SparseTwin085
import TopologyByExample.Theorems.SparseTwin091
public import TopologyByExample.Theorems.StationaryGraphTail
public import TopologyByExample.Theorems.StationaryGraphTopology
public import TopologyByExample.Theorems.StationaryOrdinal
public import TopologyByExample.Theorems.StoneCechZeroSetConstruction
public import TopologyByExample.Theorems.StoneFiniteCode
public import TopologyByExample.Theorems.Submetrizable
public import TopologyByExample.Theorems.SuslinCarrier
public import TopologyByExample.Theorems.TwinPoints
public import TopologyByExample.Theorems.UltraconnectedMetacompact
public import TopologyByExample.Theorems.WeaklyLindelof
public import TopologyByExample.Theorems.ZeroSetCompactness

/-!
# `TopologyByExample.OpenProblems.Resolved.MultiCatLayer014`

DAG-level domain-clustered bundle of 13 module(s) for parallel build speed.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: CantorOrbit/Bula.lean
section _Consolidated_001

/-!
# An open map with Cantor fibers and no two disjoint closed sections

Take the product of the antipodal projections on spheres of dimensions
`1, 2, 4, 8, …`. For each real function on the domain, some fiber is a set
of constancy. Thus a single function cannot map every fiber onto the interval.
Also two disjoint closed sets meeting every fiber would admit a continuous
function with values zero and one on the two sets.

On a finite block the nonconstant Walsh coefficients of a function on a sign
orbit transform by the corresponding characters. At some point these
coefficients all vanish simultaneously. Compactness then gives constancy
on an infinite orbit from the closed conditions for the finite blocks.

This is Dranishnikov's example from *A fibration that does not accept two disjoint
many-valued sections* (1990), Theorem 1, as described by Gutev in *Selections and
Higher Separation Axioms* (2020), §6.5. The argument here uses ordered simplices
and a count of sign changes modulo two.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.CantorOrbit

open Set

/-- Each continuous real function on the finite product is constant on a sign orbit. -/
theorem finite_orbit : FiniteOrbitProperty :=
  finite_of_zero (commonZero_of_fine fine_chains)

/-- Every continuous real function on the countable product is constant on
one entire fiber of the same open map. -/
theorem constant_fiber {u : SphereProduct → ℝ} (hu : Continuous u) :
    ∃ y : OrbitSpace, ∀ a b : SphereProduct, orbitProjection a = y →
      orbitProjection b = y → u a = u b := by
  obtain ⟨x, hx⟩ := exists_constant_sign_orbit finite_orbit hu
  refine ⟨orbitProjection x, ?_⟩
  intro a b ha hb
  obtain ⟨e, rfl⟩ := orbitProjection_eq_iff.mp ha.symm
  obtain ⟨e', rfl⟩ := orbitProjection_eq_iff.mp hb.symm
  exact (hx e).trans (hx e').symm

/-- Buła's interval question has a negative answer, even for a product of double covers. -/
theorem not_1605 : ¬ Opit1GeneralContinuaAlgCp.BulaOpenCantorFiberMapSurjectiveIntervalFunction :=
  not_bula finite_orbit

/-- There need not exist two disjoint closed sets mapping onto the target, even when
every fiber is a Cantor space. -/
theorem not_2239 :
    ¬ PearlTopologyProceedings2.Lewis166BulaOpenMapInfiniteFibersDisjointClosedOntoSubsets := by
  intro h
  have hinf (y : OrbitSpace) : (orbitProjection ⁻¹' {y}).Infinite := by
    obtain ⟨e⟩ := orbitProjection_fiber_cantor y
    exact infinite_coe_iff.mp (Infinite.of_injective e.symm e.symm.injective)
  obtain ⟨F, H, hF, hH, hd, hf, hh⟩ := h SphereProduct OrbitSpace orbitProjection
    inferInstance inferInstance inferInstance inferInstance continuous_orbitProjection
    isOpenMap_orbitProjection orbitProjection_surjective hinf
  obtain ⟨u, h₀, h₁, _⟩ := exists_continuous_zero_one_of_isClosed hF hH hd
  obtain ⟨y, hy⟩ := constant_fiber u.continuous
  obtain ⟨a, ha, ea⟩ := show y ∈ orbitProjection '' F from hf.symm ▸ mem_univ _
  obtain ⟨b, hb, eb⟩ := show y ∈ orbitProjection '' H from hh.symm ▸ mem_univ _
  exact zero_ne_one ((h₀ ha).symm.trans ((hy a b ea eb).trans (h₁ hb)))

end TopologyByExample.OpenProblems.Solutions.CantorOrbit

end

end _Consolidated_001

-- Source: CocompactOrders.lean
section _Consolidated_002

/-!
# The cocompact topology on the long line and the first uncountable ordinal

On an ω-bounded Hausdorff space, the cocompact topology does not change
convergent sequences. Thus if the original space is first countable, every
self-map continuous in the coarser topology was continuous originally.
Moreover, every originally closed subset becomes compact. In a noncompact
locally compact ordered example the closed tails witness failure of
well-filteredness.

The long line gives a homogeneous example with the fixed point property.
The ordinal space gives a totally path disconnected example.

This file was written by Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

open Set Topology TopologicalSpace Filter
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Solutions.CocompactOrders

open FrontierMined

private def Co (A : Type) := A

variable {A : Type} [TopologicalSpace A] [T2Space A]

private def e : A ≃ Co A := Equiv.refl _

private instance : TopologicalSpace (Co A) where
  IsOpen U := U.Nonempty → IsCompact (e ⁻¹' Uᶜ)
  isOpen_univ := by simp
  isOpen_inter U V hu hv h := by
    rw [compl_inter,preimage_union]
    exact (hu (h.mono inter_subset_left)).union (hv (h.mono inter_subset_right))
  isOpen_sUnion F hF h := by
    obtain ⟨x,U,hu,hx⟩ := h
    refine (hF U hu ⟨x,hx⟩).of_isClosed_subset ?_
      (preimage_mono (compl_subset_compl.mpr (subset_sUnion_of_mem hu)))
    rw [sUnion_eq_biUnion,compl_iUnion₂,preimage_iInter₂]
    apply isClosed_biInter
    intro V hv
    rcases V.eq_empty_or_nonempty with rfl|hn
    · simp
    exact (hF V hv hn).isClosed

private theorem co_open {K : Set A} (hk : IsCompact K) : IsOpen (e '' K)ᶜ := by
  intro _
  simpa only [compl_compl,preimage_image_eq _ e.injective] using hk

private instance : T1Space (Co A) := by
  constructor
  intro x
  obtain ⟨y,rfl⟩ := e.surjective x
  exact isOpen_compl_iff.mp (by simpa using (co_open (isCompact_singleton (x := y))))

private theorem cont : Continuous (e : A → Co A) := by
  apply continuous_def.mpr
  intro U hu
  rcases U.eq_empty_or_nonempty with rfl|hn
  · simp
  rw [← isClosed_compl_iff,← preimage_compl]
  exact (hu hn).isClosed

private theorem compact {S : Set A} (hs : IsClosed S) : IsCompact (e '' S) := by
  classical
  rcases S.eq_empty_or_nonempty with rfl|⟨x,hx⟩
  · simp
  apply isCompact_of_finite_subcover
  intro ι U ho hU
  obtain ⟨i,hi⟩ := mem_iUnion.mp (hU (mem_image_of_mem e hx))
  have hk := ((ho i ⟨_,hi⟩).inter_right hs).image cont
  obtain ⟨s,hs⟩ := hk.elim_finite_subcover U ho ((image_mono inter_subset_right).trans hU)
  refine ⟨insert i s,?_⟩
  rintro _ ⟨y,hy,rfl⟩
  by_cases h : e y ∈ U i
  · exact mem_iUnion₂.mpr ⟨i,Finset.mem_insert_self _ _,h⟩
  obtain ⟨j,hj,hj'⟩ := mem_iUnion₂.mp (hs ⟨y,⟨h,hy⟩,rfl⟩)
  exact mem_iUnion₂.mpr ⟨j,Finset.mem_insert_of_mem hj,hj'⟩

private theorem obstruction [LinearOrder A] [OrderTopology A] [NoMaxOrder A] [Nonempty A]
    {Y : Type} [TopologicalSpace Y] [T1Space Y]
    {i : Co A → Y} (hi : Function.Injective i) (hc : Continuous i) :
    ¬WellFilteredSpace Y := by
  intro h
  let T (x : A) := i '' (e '' Ici x)
  have hd : DirectedOn (· ⊇ ·) (range T) := by
    rintro _ ⟨x,rfl⟩ _ ⟨y,rfl⟩
    exact ⟨_,mem_range_self (max x y),
      image_mono (image_mono (Ici_subset_Ici.mpr (le_max_left _ _))),
      image_mono (image_mono (Ici_subset_Ici.mpr (le_max_right _ _)))⟩
  have hk : ∀ S ∈ range T, IsCompact S ∧ IsSaturated S := by
    rintro _ ⟨a,rfl⟩
    exact ⟨(compact isClosed_Ici).image hc,SmythPowerdomain.isSaturated_of_t1Space _⟩
  have he : ⋂₀ range T ⊆ (∅ : Set Y) := by
    intro y hy
    obtain ⟨a⟩ := (inferInstance : Nonempty A)
    obtain ⟨_,⟨x,_,rfl⟩,rfl⟩ := hy _ (mem_range_self a)
    obtain ⟨b,hb⟩ := exists_gt x
    exact hb.not_ge (e.injective.mem_set_image.mp
      (hi.mem_set_image.mp (hy _ (mem_range_self b))))
  obtain ⟨_,⟨x,rfl⟩,hempty⟩ := h.exists_subset_of_sInter_subset (range T)
    (range_nonempty _) hd hk ∅ isOpen_empty he
  exact hempty (mem_image_of_mem i (mem_image_of_mem e (self_mem_Ici (a := x))))

private def Bounded (A : Type) [TopologicalSpace A] : Prop :=
  ∀ S : Set A, S.Countable → IsCompact (closure S)

private theorem restore {ι : Type} {l : Filter ι} {u : ι → Co A} {x : Co A}
    (hk : IsCompact (closure (range (e.symm ∘ u))))
    (h : Tendsto u l (𝓝 x)) : Tendsto (e.symm ∘ u) l (𝓝 (e.symm x)) := by
  apply tendsto_nhds.mpr
  intro U hu hx
  let K := closure (range (e.symm ∘ u))
  have ho := co_open (hk.inter_right hu.isClosed_compl)
  have hmem : x ∈ (e '' (K ∩ Uᶜ))ᶜ := by
    rintro ⟨y,⟨_,hy⟩,rfl⟩
    exact hy (by simpa only [Equiv.symm_apply_apply] using hx)
  filter_upwards [h.eventually (ho.mem_nhds hmem)] with n hn
  by_contra h'
  exact hn ⟨_,⟨subset_closure (mem_range_self n),h'⟩,e.apply_symm_apply (u n)⟩

private theorem original (hb : Bounded A) {u : ℕ → Co A} {x : Co A}
    (h : Tendsto u atTop (𝓝 x)) : Tendsto (e.symm ∘ u) atTop (𝓝 (e.symm x)) :=
  restore (hb _ (countable_range _)) h

private theorem us (hb : Bounded A) : UniqueSequentialLimitsSpace (Co A) :=
  ⟨fun h k ↦ e.symm.injective (tendsto_nhds_unique (original hb h) (original hb k))⟩

private theorem recover (hb : Bounded A) {Y : Type} [TopologicalSpace Y] [SequentialSpace Y]
    {f : Y → Co A} (hf : Continuous f) : Continuous (e.symm ∘ f) :=
  continuous_iff_seqContinuous.mpr fun _ _ hu ↦ original hb ((hf.tendsto _).comp hu)

private theorem move {f : A → A} (hf : IsClosedEmbedding f) :
    Continuous (e ∘ f ∘ e.symm : Co A → Co A) := by
  apply continuous_def.mpr
  intro U hu h
  have hn : U.Nonempty := ⟨_,h.choose_spec⟩
  exact hf.isCompact_preimage (hu hn)

private abbrev L := Co LongLine

private theorem bounded_line : Bounded LongLine := by
  intro S hs
  obtain ⟨⟨b,hb⟩,⟨a,ha⟩⟩ := LongLine.bddAbove_bddBelow_of_countable hs
  exact isCompact_Icc.of_isClosed_subset isClosed_closure
    (closure_minimal (show S ⊆ Icc a b from fun x hx ↦ ⟨ha hx,hb hx⟩) isClosed_Icc)

private instance : UniqueSequentialLimitsSpace L := us bounded_line

private theorem bad : ¬WellFilteredSpace L :=
  obstruction (i := id) Function.injective_id continuous_id

private instance : HomogeneousSpace L := by
  constructor
  intro x y
  obtain ⟨x',hx'⟩ := exists_gt (e.symm x : LongLine)
  obtain ⟨y',hy'⟩ := exists_gt (e.symm y : LongLine)
  obtain ⟨f,hf,-⟩ := TbeOp5650.exists_homeomorph_pair hx' hy'
  let g : L ≃ L := (e.symm.trans f.toEquiv).trans e
  exact ⟨⟨g,move f.isClosedEmbedding,move f.symm.isClosedEmbedding⟩,
    (congrArg e hf).trans (e.apply_symm_apply y)⟩

private instance : FixedPointProperty L := by
  constructor
  intro f hf
  obtain ⟨x,hx⟩ := LongLine.fixedPointProperty.out _ (recover bounded_line (hf.comp cont))
  exact ⟨e x,e.symm.injective (hx.trans (e.symm_apply_apply x).symm)⟩

private instance : InjectivelyPathConnectedSpace L := by
  constructor
  intro x y h
  obtain ⟨p,hp⟩ := (injectivelyPathConnectedSpace_of_t2_pathPreconnected (X
      := LongLine)).exists_injective_path
    _ _ (e.symm.injective.ne h)
  exact ⟨(p.map cont).cast (e.apply_symm_apply x).symm (e.apply_symm_apply y).symm,
    e.injective.comp hp⟩

private theorem card : Cardinal.mk L = Cardinal.continuum := LongSpaceCardinalities.longLine

private theorem no_beta : ¬ContainsBetaNat L := by
  rintro ⟨f,hf⟩
  have h := Cardinal.mk_le_of_injective hf.injective
  rw [card,Cardinal.mk_ultrafilter_of_infinite,Cardinal.mk_nat,Cardinal.two_power_aleph0] at h
  exact (Cardinal.cantor _).not_ge h


private abbrev W := Co OmegaOne

private instance : UniqueSequentialLimitsSpace W := us OmegaOne.omegaBounded

private theorem bad_w : ¬WellFilteredSpace W :=
  obstruction (i := id) Function.injective_id continuous_id

private instance : TotallyPathDisconnectedSpace W := by
  have := OmegaOne.scatteredSpace
  refine ⟨fun x y ⟨p⟩ ↦ e.symm.injective ?_⟩
  have h := (isPreconnected_range (recover OmegaOne.omegaBounded p.continuous)).subsingleton
  simpa using h (mem_range_self 0) (mem_range_self 1)

private theorem escape (x : W) : Tendsto (e : OmegaOne → W) atTop (𝓝 x) := by
  apply tendsto_nhds.mpr
  intro U hu hx
  obtain ⟨b,hb⟩ := (hu ⟨x,hx⟩).bddAbove
  filter_upwards [eventually_gt_atTop b] with n hn
  exact by_contra fun h ↦ hn.not_ge (hb h)

private instance : RadialSpace W := by
  apply RadialSpace.of_net
  intro S x hx
  by_cases h : BddAbove (e ⁻¹' S)
  · obtain ⟨b,hb⟩ := h
    have h' : e.symm x ∈ closure (e ⁻¹' S : Set OmegaOne) := by
      by_contra h'
      have hk := (OmegaOne.isCompact_Iic b).of_isClosed_subset isClosed_closure
        (closure_minimal (show e ⁻¹' S ⊆ Iic b from fun _ hy ↦ hb hy) isClosed_Iic)
      have ho := co_open hk
      have hn : x ∈ (e '' closure (e ⁻¹' S))ᶜ := by
        rintro ⟨a,ha,rfl⟩
        exact h' (by simpa using ha)
      obtain ⟨y,hy,hs⟩ := mem_closure_iff.mp hx _ ho hn
      exact hy ⟨e.symm y,subset_closure (by simpa),e.apply_symm_apply y⟩
    obtain ⟨u,hu,ht⟩ := mem_closure_iff_seq_limit.mp h'
    refine ⟨ℕ,inferInstance,inferInstance,inferInstance,e ∘ u,hu,?_⟩
    simpa only [Equiv.apply_symm_apply] using (cont.tendsto _).comp ht
  have h' (a : OmegaOne) : ∃ b : OmegaOne, b ∈ e ⁻¹' S ∧ a < b := by
    by_contra! hn
    exact h ⟨a,fun _ hy ↦ hn _ hy⟩
  choose g hg hgt using h'
  exact ⟨OmegaOne,inferInstance,inferInstance,inferInstance,e ∘ g,hg,
    (escape x).comp (tendsto_atTop_mono (fun n ↦ (hgt n).le) tendsto_id)⟩

private instance : FixedPointProperty W := by
  constructor
  intro f hf
  let g : OmegaOne → OmegaOne := e.symm ∘ f ∘ e
  have hg : Continuous g := recover OmegaOne.omegaBounded (hf.comp cont)
  suffices ∃ x, g x = x by
    obtain ⟨x,hx⟩ := this
    exact ⟨e x,e.symm.injective (hx.trans (e.symm_apply_apply x).symm)⟩
  by_cases h : BddAbove (range g)
  · obtain ⟨b,hb⟩ := h
    have hk : IsCompact (closure (range g)) :=
      (OmegaOne.isCompact_Iic b).of_isClosed_subset isClosed_closure
        (closure_minimal (fun _ hy ↦ hb hy) isClosed_Iic)
    have ht (a) : Tendsto g atTop (𝓝 (g a)) :=
      restore (u := f ∘ e) hk ((hf.tendsto _).comp (escape (e a)))
    exact ⟨g ⊥,tendsto_nhds_unique (ht _) (ht ⊥)⟩
  have aux (a : OmegaOne) : ∃ b, a < b ∧ g a ≤ b ∧ a ≤ g b := by
    let m := max a (g a)
    obtain ⟨c,hc⟩ := ((OmegaOne.isCompact_Iic m).image hg).bddAbove
    by_contra! hn
    refine h ⟨max a c,?_⟩
    rintro _ ⟨b,rfl⟩
    rcases le_or_gt b m with hb|hb
    · exact le_max_of_le_right (hc (mem_image_of_mem g hb))
    exact le_max_of_le_left (hn b ((le_max_left _ _).trans_lt hb)
      ((le_max_right _ _).trans hb.le)).le
  choose step hs h₁ h₂ using aux
  let u (n : ℕ) := step^[n] ⊥
  have he (n) : u (n+1) = step (u n) := Function.iterate_succ_apply' _ _ _
  have hm : Monotone u := monotone_nat_of_le_succ fun n ↦ by rw [he]; exact (hs _).le
  have ht := tendsto_atTop_ciSup hm (OmegaOne.bddAbove_of_countable (countable_range u))
  have ht' := ht.comp (tendsto_add_atTop_nat 1)
  refine ⟨_,le_antisymm (le_of_tendsto_of_tendsto' ((hg.tendsto _).comp ht) ht'
    (fun n ↦ ?_)) (le_of_tendsto_of_tendsto' ht ((hg.tendsto _).comp ht') (fun n ↦ ?_))⟩
  · change g (u n) ≤ u (n+1)
    rw [he]; exact h₁ _
  · change u n ≤ g (u (n+1))
    rw [he]; exact h₂ _


private instance : SimplyConnectedSpace L := by
  have : Nonempty L := inferInstanceAs (Nonempty LongLine)
  refine simply_connected_iff_loops_nullhomotopic.mpr
    ⟨⟨inferInstance,PathPreconnectedSpace.joined⟩,fun x p ↦ ?_⟩
  have hp := recover bounded_line p.continuous
  obtain ⟨a,ha⟩ := (isCompact_range hp).bddBelow
  obtain ⟨b,hb⟩ := (isCompact_range hp).bddAbove
  obtain ⟨c,hc⟩ := exists_gt b
  have hsub (t) : e.symm (p t) ∈ Icc a c :=
    ⟨ha (mem_range_self t),(hb (mem_range_self t)).trans hc.le⟩
  obtain ⟨g⟩ := LongLine.nonempty_homeomorph_Icc
    (lt_of_le_of_lt ((ha (mem_range_self 0)).trans (hb (mem_range_self 0))) hc)
  have : ContractibleSpace (Icc a c) :=
    g.contractibleSpace_iff.mpr ((convex_Icc (0 : ℝ) 1).contractibleSpace ⟨0,by simp⟩)
  let y : Icc a c := ⟨e.symm x,by simpa using hsub 0⟩
  let q : Path y y := {
    toFun := fun t ↦ ⟨e.symm (p t),hsub t⟩
    continuous_toFun := hp.subtype_mk hsub
    source' := Subtype.ext (congrArg e.symm p.source)
    target' := Subtype.ext (congrArg e.symm p.target) }
  let m : C(Icc a c,L) := ⟨e ∘ Subtype.val,cont.comp continuous_subtypeVal⟩
  exact (SimplyConnectedSpace.paths_homotopic q (Path.refl y)).map m

/-- TBE-OP-8130. Cardinality excludes βℕ. -/
public theorem op8130 : Curated100Frontier8130 :=
  ⟨L,inferInstance,inferInstance,no_beta,bad⟩

/-- TBE-OP-9098. The cocompact long line has cardinality continuum. -/
public theorem op9098 : Curated100Frontier9098 :=
  ⟨L,inferInstance,card,inferInstance,bad⟩

/-- TBE-OP-9571. Every loop lifts to an ordinary compact interval. -/
public theorem op9571 : Curated100Frontier9571 :=
  ⟨L,inferInstance,inferInstance,inferInstance,bad⟩

/-- TBE-OP-10098. Ordinary homeomorphisms preserve the cocompact topology. -/
public theorem op10098 : Curated100Frontier10098 :=
  ⟨L,inferInstance,inferInstance,inferInstance,bad⟩

/-- TBE-OP-10110. Ordinary paths remain continuous. -/
public theorem op10110 : Curated100Frontier10110 :=
  ⟨L,inferInstance,inferInstance,inferInstance,bad⟩

/-- TBE-OP-10424. Ordinary injective paths remain continuous. -/
public theorem op10424 : Curated100Frontier10424 :=
  ⟨L,inferInstance,inferInstance,inferInstance,bad⟩

/-- TBE-OP-10481. Homogeneity and the fixed point property hold together. -/
public theorem op10481 : Curated100Frontier10481 :=
  ⟨L,inferInstance,inferInstance,inferInstance,bad⟩

/-- TBE-OP-10490. Unbounded subsets of ω₁ converge along the ordinal order. -/
public theorem op10490 : Curated100Frontier10490 :=
  ⟨W,inferInstance,inferInstance,inferInstance,bad_w⟩

/-- TBE-OP-10586. The cocompact long line is T₁ with the fixed point property. -/
public theorem op10586 : Curated100Frontier10586 :=
  ⟨L,inferInstance,inferInstance,inferInstance,bad⟩

/-- TBE-OP-10672. Unique sequential limits and the fixed point property hold together. -/
public theorem op10672 : Curated100Frontier10672 :=
  ⟨L,inferInstance,inferInstance,inferInstance,bad⟩

/-- TBE-OP-10848. The ordinal version has the fixed point property and no nonconstant paths. -/
public theorem op10848 : Curated100Frontier10848 :=
  ⟨W,inferInstance,inferInstance,inferInstance,bad_w⟩

end TopologyByExample.OpenProblems.Solutions.CocompactOrders

end _Consolidated_002

-- Source: ExploitAudit/CuratedWitnessLongLine.lean
section _Consolidated_003

/-!
# Curated frontier rows witnessed by the long line

Each row below asks for a space with three listed properties. The long line has them: it is strongly
2-homogeneous (hence homogeneous), every continuous self-map has a fixed point, it is sequentially
compact and it fails the countable chain condition; the remaining properties follow by the library's
implication theorems.

Found by the leaderboard-exploit audit: the facts were already in the library, outside the content
layer.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

universe u

open Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.ExploitAudit.CuratedWitnessLongLine

open TopologyByExample.OpenProblems.FrontierMined

theorem derive10986Rule0 (X : Type u) [TopologicalSpace X] [TopologyByExample.BihomogeneousSpace X]
    :
    TopologyByExample.HomogeneousSpace X :=
    TopologyByExample.PolishSpaces.bihomogeneous_homogeneous
theorem derive10986Rule1 (X : Type u) [TopologicalSpace X]
    [TopologyByExample.StronglyTwoHomogeneousSpace X] :
    TopologyByExample.BihomogeneousSpace X :=
    TopologyByExample.HomeoGroups.stronglyTwoHomogeneous_bihomogeneous
theorem derive10986Rule2 (X : Type u) [TopologicalSpace X] [LindelofSpace X] :
    TopologyByExample.WeaklyLindelofSpace X :=
    TopologyByExample.WeaklyLindelofSpace.of_lindelof
theorem derive10986 (X : Type) [t : TopologicalSpace X] (h0 :
    ¬(TopologyByExample.WeaklyLindelofSpace X)) (h1 : TopologyByExample.FixedPointProperty X) (h2 :
    TopologyByExample.StronglyTwoHomogeneousSpace X) :
    (TopologyByExample.FixedPointProperty X) ∧
    (TopologyByExample.HomogeneousSpace X) ∧
    (¬(LindelofSpace X)) := by
  have h3 : TopologyByExample.BihomogeneousSpace X := (@derive10986Rule1 X t h2)
  have h4 : TopologyByExample.HomogeneousSpace X := (@derive10986Rule0 X t h3)
  have h5 : ¬(LindelofSpace X) := (fun hx ↦ h0 (@derive10986Rule2 X t hx))
  exact ⟨h1, h4, h5⟩

/-- TBE-OP-10986: witnessed by the long line. -/
theorem op10986 : Curated100Frontier10986 :=
  ⟨TopologyByExample.LongLine, inferInstance,
    derive10986 TopologyByExample.LongLine
      (TopologyByExample.WeaklyLindelofSpace.not_of_bounded (fun hs ↦
          (TopologyByExample.LongLine.bddAbove_bddBelow_of_countable hs).1))
      TopologyByExample.LongLine.fixedPointProperty
      TopologyByExample.OpenProblems.Solutions.TbeOp5650.proved⟩

theorem derive10987Rule0 (X : Type u) [TopologicalSpace X] [TopologyByExample.BihomogeneousSpace X]
    :
    TopologyByExample.HomogeneousSpace X :=
    TopologyByExample.PolishSpaces.bihomogeneous_homogeneous
theorem derive10987Rule1 (X : Type u) [TopologicalSpace X]
    [TopologyByExample.StronglyTwoHomogeneousSpace X] :
    TopologyByExample.BihomogeneousSpace X :=
    TopologyByExample.HomeoGroups.stronglyTwoHomogeneous_bihomogeneous
theorem derive10987Rule2 (X : Type u) [TopologicalSpace X] [TopologyByExample.MetacompactSpace X]
    [CountablyCompactSpace X] :
    CompactSpace X :=
    TopologyByExample.compactSpace_of_metacompactSpace_of_countablyCompactSpace
theorem derive10987Rule3 (X : Type u) [TopologicalSpace X] (h1 : ∀ s : Set X, s.Countable →
    IsCompact (closure s)) :
    CountablyCompactSpace X :=
    TopologyByExample.countablyCompactSpace_of_omegaBounded h1
theorem derive10987 (X : Type) [t : TopologicalSpace X] (h0 : ¬(CompactSpace X)) (h1 : ∀ s : Set X,
    s.Countable → IsCompact (closure s)) (h2 : TopologyByExample.FixedPointProperty X) (h3 :
    TopologyByExample.StronglyTwoHomogeneousSpace X) :
    (TopologyByExample.FixedPointProperty X) ∧
    (TopologyByExample.HomogeneousSpace X) ∧
    (¬(TopologyByExample.MetacompactSpace X)) := by
  have h4 : TopologyByExample.BihomogeneousSpace X := (@derive10987Rule1 X t h3)
  have h5 : TopologyByExample.HomogeneousSpace X := (@derive10987Rule0 X t h4)
  have h6 : CountablyCompactSpace X := (@derive10987Rule3 X t h1)
  have h7 : ¬(TopologyByExample.MetacompactSpace X) := (fun hx ↦ h0 (@derive10987Rule2 X t hx h6))
  exact ⟨h2, h5, h7⟩

/-- TBE-OP-10987: witnessed by the long line. -/
theorem op10987 : Curated100Frontier10987 :=
  ⟨TopologyByExample.LongLine, inferInstance,
    derive10987 TopologyByExample.LongLine
      TopologyByExample.LongLine.not_compactSpace
      TopologyByExample.LongLine.omegaBounded
      TopologyByExample.LongLine.fixedPointProperty
      TopologyByExample.OpenProblems.Solutions.TbeOp5650.proved⟩

theorem derive10988Rule0 (X : Type u) [TopologicalSpace X] [TopologyByExample.BihomogeneousSpace X]
    :
    TopologyByExample.HomogeneousSpace X :=
    TopologyByExample.PolishSpaces.bihomogeneous_homogeneous
theorem derive10988Rule1 (X : Type u) [TopologicalSpace X]
    [TopologyByExample.StronglyTwoHomogeneousSpace X] :
    TopologyByExample.BihomogeneousSpace X :=
    TopologyByExample.HomeoGroups.stronglyTwoHomogeneous_bihomogeneous
theorem derive10988Rule2 (X : Type u) [TopologicalSpace X] (h1 : ∃ o : LinearOrder X,
    @OrderTopology X _ o.toPreorder) [TopologicalSpace.SeparableSpace X] :
    TopologyByExample.HereditarilySeparableSpace X :=
    TopologyByExample.CompactHausdorff.linearlyOrderable_separable_hereditarilySeparable h1
theorem derive10988Rule3 (X : Type u) [TopologicalSpace X]
    [TopologyByExample.HereditarilySeparableSpace X] :
    TopologyByExample.CountableSpread X :=
    TopologyByExample.countableSpread_of_hereditarilySeparable
theorem derive10988Rule4 (X : Type u) [TopologicalSpace X] [TopologyByExample.CountableSpread X] :
    ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
    TopologyByExample.ccc_of_countableSpread
theorem derive10988 (X : Type) [t : TopologicalSpace X] (h0 : ¬(∀ S : Set (Set X), (∀ s ∈ S, IsOpen
    s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) (h1 : ∃ o : LinearOrder X,
    @OrderTopology X _ o.toPreorder) (h2 : TopologyByExample.FixedPointProperty X) (h3 :
    TopologyByExample.StronglyTwoHomogeneousSpace X) :
    (TopologyByExample.FixedPointProperty X) ∧
    (TopologyByExample.HomogeneousSpace X) ∧
    (¬(TopologicalSpace.SeparableSpace X)) := by
  have h4 : TopologyByExample.BihomogeneousSpace X := (@derive10988Rule1 X t h3)
  have h5 : TopologyByExample.HomogeneousSpace X := (@derive10988Rule0 X t h4)
  have h6 : ¬(TopologyByExample.CountableSpread X) := (fun hx ↦ h0 (@derive10988Rule4 X t hx))
  have h7 : ¬(TopologyByExample.HereditarilySeparableSpace X) := (fun hx ↦ h6 (@derive10988Rule3 X
      t hx))
  have h8 : ¬(TopologicalSpace.SeparableSpace X) := (fun hx ↦ h7 (@derive10988Rule2 X t h1 hx))
  exact ⟨h2, h5, h8⟩

/-- TBE-OP-10988: witnessed by the long line. -/
theorem op10988 : Curated100Frontier10988 :=
  ⟨TopologyByExample.LongLine, inferInstance,
    derive10988 TopologyByExample.LongLine
      TopologyByExample.LongLine.not_countableChainCondition
      TopologyByExample.LongLine.exists_linearOrder_orderTopology
      TopologyByExample.LongLine.fixedPointProperty
      TopologyByExample.OpenProblems.Solutions.TbeOp5650.proved⟩

theorem derive10989Rule0 (X : Type u) [TopologicalSpace X] [TopologyByExample.BihomogeneousSpace X]
    :
    TopologyByExample.HomogeneousSpace X :=
    TopologyByExample.PolishSpaces.bihomogeneous_homogeneous
theorem derive10989Rule1 (X : Type u) [TopologicalSpace X]
    [TopologyByExample.StronglyTwoHomogeneousSpace X] :
    TopologyByExample.BihomogeneousSpace X :=
    TopologyByExample.HomeoGroups.stronglyTwoHomogeneous_bihomogeneous
theorem derive10989Rule2 (X : Type u) [TopologicalSpace X] [SigmaCompactSpace X] :
    LindelofSpace X :=
    inferInstance
theorem derive10989Rule3 (X : Type u) [TopologicalSpace X] [LindelofSpace X] :
    TopologyByExample.WeaklyLindelofSpace X :=
    TopologyByExample.WeaklyLindelofSpace.of_lindelof
theorem derive10989 (X : Type) [t : TopologicalSpace X] (h0 :
    ¬(TopologyByExample.WeaklyLindelofSpace X)) (h1 : TopologyByExample.FixedPointProperty X) (h2 :
    TopologyByExample.StronglyTwoHomogeneousSpace X) :
    (TopologyByExample.FixedPointProperty X) ∧
    (TopologyByExample.HomogeneousSpace X) ∧
    (¬(SigmaCompactSpace X)) := by
  have h3 : TopologyByExample.BihomogeneousSpace X := (@derive10989Rule1 X t h2)
  have h4 : TopologyByExample.HomogeneousSpace X := (@derive10989Rule0 X t h3)
  have h5 : ¬(LindelofSpace X) := (fun hx ↦ h0 (@derive10989Rule3 X t hx))
  have h6 : ¬(SigmaCompactSpace X) := (fun hx ↦ h5 (@derive10989Rule2 X t hx))
  exact ⟨h1, h4, h6⟩

/-- TBE-OP-10989: witnessed by the long line. -/
theorem op10989 : Curated100Frontier10989 :=
  ⟨TopologyByExample.LongLine, inferInstance,
    derive10989 TopologyByExample.LongLine
      (TopologyByExample.WeaklyLindelofSpace.not_of_bounded (fun hs ↦
          (TopologyByExample.LongLine.bddAbove_bddBelow_of_countable hs).1))
      TopologyByExample.LongLine.fixedPointProperty
      TopologyByExample.OpenProblems.Solutions.TbeOp5650.proved⟩

theorem derive11043Rule0 (X : Type u) [TopologicalSpace X] [TopologyByExample.BihomogeneousSpace X]
    :
    TopologyByExample.HomogeneousSpace X :=
    TopologyByExample.PolishSpaces.bihomogeneous_homogeneous
theorem derive11043Rule1 (X : Type u) [TopologicalSpace X]
    [TopologyByExample.StronglyTwoHomogeneousSpace X] :
    TopologyByExample.BihomogeneousSpace X :=
    TopologyByExample.HomeoGroups.stronglyTwoHomogeneous_bihomogeneous
theorem derive11043 (X : Type) [t : TopologicalSpace X] (h0 : ¬(∀ S : Set (Set X), (∀ s ∈ S, IsOpen
    s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) (h1 :
    TopologyByExample.FixedPointProperty X) (h2 : TopologyByExample.StronglyTwoHomogeneousSpace X) :
    (TopologyByExample.FixedPointProperty X) ∧
    (TopologyByExample.HomogeneousSpace X) ∧
    (¬(∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable))
        := by
  have h3 : TopologyByExample.BihomogeneousSpace X := (@derive11043Rule1 X t h2)
  have h4 : TopologyByExample.HomogeneousSpace X := (@derive11043Rule0 X t h3)
  exact ⟨h1, h4, h0⟩

/-- TBE-OP-11043: witnessed by the long line. -/
theorem op11043 : Curated100Frontier11043 :=
  ⟨TopologyByExample.LongLine, inferInstance,
    derive11043 TopologyByExample.LongLine
      TopologyByExample.LongLine.not_countableChainCondition
      TopologyByExample.LongLine.fixedPointProperty
      TopologyByExample.OpenProblems.Solutions.TbeOp5650.proved⟩

theorem derive8930Rule0 (X : Type u) [TopologicalSpace X] [TopologyByExample.BihomogeneousSpace X] :
    TopologyByExample.HomogeneousSpace X :=
    TopologyByExample.PolishSpaces.bihomogeneous_homogeneous
theorem derive8930Rule1 (X : Type u) [TopologicalSpace X]
    [TopologyByExample.StronglyTwoHomogeneousSpace X] :
    TopologyByExample.BihomogeneousSpace X :=
    TopologyByExample.HomeoGroups.stronglyTwoHomogeneous_bihomogeneous
theorem derive8930 (X : Type) [t : TopologicalSpace X] (h0 : ¬(∀ S : Set (Set X), (∀ s ∈ S, IsOpen
    s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) (h1 : SeqCompactSpace X) (h2 :
    TopologyByExample.StronglyTwoHomogeneousSpace X) :
    (TopologyByExample.HomogeneousSpace X) ∧
    (SeqCompactSpace X) ∧
    (¬(∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable))
        := by
  have h3 : TopologyByExample.BihomogeneousSpace X := (@derive8930Rule1 X t h2)
  have h4 : TopologyByExample.HomogeneousSpace X := (@derive8930Rule0 X t h3)
  exact ⟨h4, h1, h0⟩

/-- TBE-OP-8930: witnessed by the long line. -/
theorem op8930 : Curated100Frontier8930 :=
  ⟨TopologyByExample.LongLine, inferInstance,
    derive8930 TopologyByExample.LongLine
      TopologyByExample.LongLine.not_countableChainCondition
      TopologyByExample.LongLine.instSeqCompactSpace
      TopologyByExample.OpenProblems.Solutions.TbeOp5650.proved⟩

end TopologyByExample.OpenProblems.Solutions.ExploitAudit.CuratedWitnessLongLine

end

end _Consolidated_003

-- Source: HSpaceObstruction/Products.lean
section _Consolidated_004

/-!
# Consequences of the H-space obstruction for the two-sphere

The two-sphere is compact and simply connected. Its product with the circle is a homogeneous
compact connected CW complex with infinite abelian fundamental group and nontrivial first
integral homology. Each factor of an H-space product inherits an H-space structure by holding
the other coordinate at its component of the homotopy unit. Thus the obstruction for the
two-sphere also rules out an H-space or topological group structure on this product.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.HSpaceObstruction

open CWComplexes CWManifolds FrontierMined

/-- If the right factor has no H-space structure, the product has none. -/
theorem prod_not_admitsHSpaceStructure_of_right {X : Type*} {Y : Type*}
    [TopologicalSpace X] [TopologicalSpace Y] (hY : ¬AdmitsHSpaceStructure Y) :
    ¬AdmitsHSpaceStructure (X × Y) :=
  fun h ↦ hY (prod_admitsHSpaceStructure_iff.mp h).2

local notation "S²" => EuclSphere 2
local notation "W" => Circle × S²

local instance : SimplyConnectedSpace S² := sphere_simplyConnected

private theorem circleSphere_cwComplexSpace : CWComplexSpace W := by
  have : CWComplexSpace Circle := circle_cwComplexSpace
  have : CWComplexSpace S² := sphere_cwComplexSpace
  exact prod_cwComplex_of_locallyCompact_left

private theorem circleSphere_abelianFundamentalGroup : AbelianFundamentalGroupSpace W :=
  prod_abelianFundamentalGroup_iff.mpr
    ⟨circle_abelianFundamentalGroup, simplyConnected_abelianFundamentalGroup⟩

private theorem circleSphere_not_finiteFundamentalGroup : ¬FiniteFundamentalGroupSpace W :=
  fun h ↦ circle_not_finiteFundamentalGroup (prod_finiteFundamentalGroup_iff.mp h).1

private theorem circleSphere_not_trivialFirstHomology : ¬TrivialFirstHomologySpace W := by
  intro h
  have : AbelianFundamentalGroupSpace W := circleSphere_abelianFundamentalGroup
  have : SimplyConnectedSpace W :=
    pathConnected_abelianFundamentalGroup_trivialFirstHomology_simplyConnected
  exact circleSphere_not_finiteFundamentalGroup simplyConnected_finiteFundamentalGroup

private theorem circleSphere_homogeneous : HomogeneousSpace W := by
  have : HomogeneousSpace Circle := topologicalGroup_homogeneous Circle
  have : HomogeneousSpace S² := PolishSpaces.sphere_homogeneous
  exact PolishSpaces.prod_homogeneous

/-- TBE-OP-4979 follows from the H-space obstruction by taking the two-sphere. -/
theorem solve4979 :
    CompactConnectedCwComplexesRowMUA2x018SimplyConnectedAndNotHSpace :=
  ⟨S², inferInstance, inferInstance, inferInstance, sphere_cwComplexSpace,
    sphere_obstruction, sphere_simplyConnected⟩

/-- TBE-OP-4982 follows from the H-space obstruction by taking the product with the circle. -/
theorem solve4982 :
    CompactConnectedCwComplexesRowMUA3x021AbelianFundamentalGroupAndNotFiniteH1F3BC7 :=
  ⟨W, inferInstance, circleSphere_abelianFundamentalGroup, inferInstance, inferInstance,
    circleSphere_cwComplexSpace, circleSphere_not_finiteFundamentalGroup,
    prod_not_admitsHSpaceStructure_of_right sphere_obstruction⟩

/-- TBE-OP-4985 follows from the H-space obstruction by taking the product with the circle. -/
theorem solve4985 :
    CompactConnectedCwComplexesRowMUA3x024AbelianFundamentalGroupAndNotHSpaceH4F6701 :=
  ⟨W, inferInstance, circleSphere_abelianFundamentalGroup, inferInstance, inferInstance,
    circleSphere_cwComplexSpace, prod_not_admitsHSpaceStructure_of_right sphere_obstruction,
    circleSphere_not_trivialFirstHomology⟩

/-- TBE-OP-4996 follows from the H-space obstruction by taking the product with the circle. -/
theorem solve4996 :
    CompactConnectedCwComplexesRowMUA3x035NotFiniteFundamentalGroupAndHomogenH8D8AF4 :=
  ⟨W, inferInstance,
    fun _ ↦ prod_not_admitsHSpaceStructure_of_right (X := Circle) sphere_obstruction
      admitsTopologicalGroupStructure_admitsHSpaceStructure,
    inferInstance, inferInstance, circleSphere_cwComplexSpace,
    circleSphere_not_finiteFundamentalGroup, circleSphere_homogeneous⟩

end TopologyByExample.OpenProblems.Solutions.HSpaceObstruction

end

end _Consolidated_004

-- Source: HomogeneityImplications.lean
section _Consolidated_005

/-!
# Consequences of function-space and homogeneity counterexamples

One connected nonhomogeneous open subspace in a connected CDH metrizable space answers
three catalogue questions. A separate pair compares linear and uniform equivalence of
pointwise function spaces.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

open Set Topology TopologicalSpace TopologyByExample TopologyByExample.OpenProblems
namespace TopologyByExample.OpenProblems.Solutions.HomogeneityImplications

/-- A uniform obstruction to the square also rules out a linear homeomorphism. -/
public theorem pol_pair (h : ¬ Opit1MobiOrderedCpMauldin.CpSquareUniformHomeoCompactMetrizable) :
    ¬ CpTheoryAndFunctionSpaces.CpSquareLinearHomeoCompactMetrizable :=
  fun hh ↦ h fun X _ hSep hI hc hm ↦ Solutions.TbeOp3216.areUEquivalent_of_areLEquivalent
    (hh X hSep hI hc hm)

/-- A connected nonhomogeneous open subset refutes heredity of CDH for open subspaces. -/
public theorem cdh_open
    (h : ¬ Opit1GeneralContinuaAlgCp.FitzpatrickZhouOpenConnectedInCdhMetricHomogeneous) :
    ¬ CompactaAndHomogeneity.FitzpatrickZhouOpenSubsetCdhMetric := by
  intro hopen
  apply h
  intro X _ hm _ hd U hU hc
  let : ConnectedSpace U := isConnected_iff_connectedSpace.mp hc
  have h := hopen X hm hd U hU hc.nonempty
  let : SeparableSpace U := h.1
  let : CountableDenseHomogeneousSpace U := ⟨h.2⟩
  let : MetricSpace X := TopologicalSpace.metrizableSpaceMetric X
  let : SecondCountableTopology U := UniformSpace.secondCountable_of_separable U
  let : OpenOrbitsSpace U := OpenProblemTheorems.openOrbitsSpace_of_secondCountable_cdh
  exact (HomeoGroups.openOrbits_connected_homogeneous (X := U)).out

/-- A connected nonhomogeneous open subset also rules out strong local homogeneity. -/
public theorem slh_open
    (h : ¬ Opit1GeneralContinuaAlgCp.FitzpatrickZhouOpenConnectedInCdhMetricHomogeneous) :
    ¬ CompactaAndHomogeneity.FitzpatrickZhouConnectedCdhMetricSlh := by
  intro hslh
  apply h
  intro X _ hm hc hd U hU hcU x y
  obtain ⟨B, hB, hs⟩ := hslh X hm hc hd
  let : StronglyLocallyHomogeneousSpace X := ⟨fun z W hW hzW ↦ by
    obtain ⟨V, hV, hz, hVW⟩ := hB.exists_subset_of_mem_open hzW hW
    exact ⟨V, hB.isOpen hV, hz, hVW, hs V hV⟩⟩
  obtain ⟨g, hxy, hfix⟩ := Solutions.Sweep29HTwoHomogeneous.exists_supported_of_isPreconnected
    Solutions.Sweep29HTwoHomogeneous.localBump_of_stronglyLocallyHomogeneous hU
    hcU.isPreconnected x.property y.property
  have hg (z : X) : z ∈ U ↔ g z ∈ U := by
    constructor
    · intro hz
      by_contra hn
      exact hn ((g.injective (hfix (g z) hn)).symm ▸ hz)
    · contrapose
      intro hz
      simpa [hfix z hz] using hz
  exact ⟨g.subtype hg, Subtype.ext hxy⟩

end TopologyByExample.OpenProblems.Solutions.HomogeneityImplications

end _Consolidated_005

-- Source: PolishReuse.lean
section _Consolidated_006

/-!
# Polish witnesses from rigid spaces and products

The rigid punctured product projects onto Baire space. Its disconnection rules out
contractibility and the fixed-point property. The rigid comb attachment supplies finite
dimension and a square obstructing countable dispersion sets. Products with the plane
and with the countable power of the line supply dimension bounds independently of the
other factor.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.PolishReuse

open PolishSpaces FrontierMined

section PuncturedProduct

open Spaces.RigidNowhereLocallyCompactPolish

/-- TBE-OP-5729. The punctured product is disconnected. -/
theorem op5729 : ¬PartialMatchRigidNowhereLocallyCompactPolishHasConnected :=
  not_preconnectedSpace

/-- TBE-OP-5731. Its disconnection rules out path connectedness. -/
theorem op5731 : ¬PartialMatchRigidNowhereLocallyCompactPolishHasPathConnected := by
  intro h
  have : PathPreconnectedSpace Space := h
  exact not_preconnectedSpace inferInstance

private theorem no_isolated : ¬HasIsolatedPoint Space := fun _ ↦
  hasIsolatedPoint_not_nowhereLocallyCompact nowhereLocallyCompactSpace

/-- TBE-OP-5361. The punctured product is rigid and fails contractibility. -/
theorem op5361 :
    PolishSpacesRowMUA3x006NotLocallyConnectedAndNotContractibleAndRigid :=
  ⟨Space, inferInstance, isCompletelyMetrizableSpace, fun _ ↦ op5731 contractible_pathPreconnected,
    Sweep29CRigidPolish.not_locallyConnectedSpace, rigidSpace, separableSpace⟩

/-- TBE-OP-5365. Disconnectedness precludes the fixed-point property. -/
theorem op5365 :
    PolishSpacesRowMUA3x010NotLocallyConnectedAndNotFixedPointPropertyAndRigid :=
  ⟨Space, inferInstance, isCompletelyMetrizableSpace,
    fun _ ↦ not_preconnectedSpace fixedPointProperty_preconnected,
    Sweep29CRigidPolish.not_locallyConnectedSpace, rigidSpace, separableSpace⟩

/-- TBE-OP-5388. The punctured product is crowded and fails path connectedness. -/
theorem op5388 :
    PolishSpacesRowMUA3x035NotPathConnectedAndNotHasIsolatedPointAndRigid :=
  ⟨Space, inferInstance, isCompletelyMetrizableSpace, no_isolated, op5731,
    rigidSpace, separableSpace⟩

/-- TBE-OP-5406. The punctured product is crowded and disconnected. -/
theorem op5406 :
    PolishSpacesRowMUA3x054NotConnectedAndNotHasIsolatedPointAndRigid :=
  ⟨Space, inferInstance, isCompletelyMetrizableSpace, not_preconnectedSpace, no_isolated,
    rigidSpace, separableSpace⟩

end PuncturedProduct

section Comb

open Spaces.RigidCompactCombAttachment

/-- TBE-OP-5412. The rigid comb attachment is weakly infinite-dimensional. -/
theorem op5412 :
    PolishSpacesRowMUA3x060NotLocallyConnectedAndRigidAndWeaklyInfiniteDimensional :=
  ⟨Space, inferInstance, isCompletelyMetrizableSpace, not_locallyConnectedSpace,
    rigidSpace, separableSpace, Sweep29CComb.weaklyInfiniteDimensionalSpace⟩

/-- TBE-OP-5453. No countable set disperses the rigid comb attachment. -/
theorem op5453 :
    PolishSpacesRowMUA3x102NotLocallyConnectedAndNotHasCountableDispersionSetH78D32E :=
  ⟨Space, inferInstance, isCompletelyMetrizableSpace, Sweep29CComb.not_hasCountableDispersionSet,
    not_locallyConnectedSpace, rigidSpace, separableSpace⟩

/-- TBE-OP-5507. The rigid comb attachment is countable-dimensional. -/
theorem op5507 :
    PolishSpacesRowMUA3x156NotLocallyConnectedAndRigidAndCountableDimensional :=
  ⟨Space, inferInstance, isCompletelyMetrizableSpace, Sweep29CComb.countableDimensionalSpace,
    not_locallyConnectedSpace, rigidSpace, separableSpace⟩

end Comb

/-- TBE-OP-5419. The plane supplies dimension above one and the comb obstructs
local connectedness. -/
theorem op5419 :
    PolishSpacesRowMUA4x067ConnectedAndNotLocallyConnectedAndNotDimAtMostOneAH98DBEE := by
  have := plane_finiteDimensional
  have := Sweep29CComb.finiteDimensionalSpace_combSpace
  have : CountableDimensionalSpace (ℝ × ℝ) :=
    finiteDimensional_secondCountable_regular_countableDimensional
  have : CountableDimensionalSpace CombSpace :=
    finiteDimensional_secondCountable_regular_countableDimensional
  exact ⟨(ℝ × ℝ) × CombSpace, inferInstance, inferInstance, inferInstance,
    prod_countableDimensional, prod_not_dimAtMostOne_of_left not_dimAtMostOneSpace_plane,
    fun _ ↦ CombSpace.not_locallyConnectedSpace (locallyConnectedSpace_of_prod_right (X := ℝ × ℝ)),
    inferInstance⟩

/-- TBE-OP-5485. The circle retracts from the product, which also contains a closed copy
of the countable power of the line. -/
theorem op5485 :
    PolishSpacesRowMUA4x134ConnectedAndNotContractibleAndNowhereLocallyCompacH26C540 := by
  have := realPower_nowhereLocallyCompact
  refine ⟨Circle × (ℕ → ℝ), inferInstance, inferInstance, inferInstance,
    fun h ↦ circle_not_contractible (prod_contractible_iff.mp h).1,
    prod_not_countableDimensional_of_right ?_, prod_nowhereLocallyCompact_of_right,
    inferInstance⟩
  intro h
  exact not_weaklyInfiniteDimensionalSpace_realPower
    countableDimensional_secondCountable_completelyNormal_weaklyInfiniteDimensional

/-- TBE-OP-5463. The same product has infinite dimension. -/
theorem op5463 :
    PolishSpacesRowMUA4x112ConnectedAndNotContractibleAndNowhereLocallyCompacH330CBF := by
  have := realPower_nowhereLocallyCompact
  exact ⟨Circle × (ℕ → ℝ), inferInstance, inferInstance, inferInstance,
    fun h ↦ circle_not_contractible (prod_contractible_iff.mp h).1,
    prod_not_finiteDimensional_of_right not_finiteDimensionalSpace_realPower,
    prod_nowhereLocallyCompact_of_right, inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.PolishReuse

end

end _Consolidated_006

-- Source: TbeOp0172/Obstructions.lean
section _Consolidated_007

/-!
# Obstructions from two independent circle maps

Dependence of all pairs of circle maps passes from a quotient to its domain
when every map on the domain is a pullback up to a continuous real angle.
In particular the graph quotient cannot map in this way to a solenoid.
A circle map without a continuous real angle is essential by homotopy lifting.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0172

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]

/-- Every pair of circle maps satisfies a nonzero integral relation modulo
exponentials of continuous real functions. -/
def DependentPairs (X : Type) [TopologicalSpace X] : Prop :=
  ∀ f g : X → Circle, Continuous f → Continuous g →
    ∃ (a b : ℤ) (F : X → ℝ), (a ≠ 0 ∨ b ≠ 0) ∧ Continuous F ∧
      ∀ x, Circle.exp (F x) = f x ^ a * g x ^ b

theorem dependent_of_solenoid (h : PearlTopologyProceedings1.IsSolenoid X) :
    DependentPairs X := by
  obtain ⟨m, hm, ⟨e⟩⟩ := h
  intro f g hf hg
  obtain ⟨a, b, F, hab, hF, he⟩ := Solenoid.relation m hm (f ∘ e.symm) (g ∘ e.symm)
    (hf.comp e.symm.continuous) (hg.comp e.symm.continuous)
  exact ⟨a, b, F ∘ e, hab, hF.comp e.continuous, fun x ↦ by simpa using he (e x)⟩

theorem dependent_of_pullback (p : X → Y) (hp : Continuous p)
    (h : ∀ f : X → Circle, Continuous f →
      ∃ (g : Y → Circle) (F : X → ℝ), Continuous g ∧ Continuous F ∧
        ∀ x, f x = g (p x) * Circle.exp (F x)) (hy : DependentPairs Y) :
    DependentPairs X := by
  intro f g hf hg
  obtain ⟨u, U, hu, hU, heu⟩ := h f hf
  obtain ⟨v, V, hv, hV, hev⟩ := h g hg
  obtain ⟨a, b, F, hab, hF, he⟩ := hy u v hu hv
  refine ⟨a, b, fun x ↦ F (p x) + (a • U x + b • V x), hab,
    (hF.comp hp).add ((hU.const_smul a).add (hV.const_smul b)), fun x ↦ ?_⟩
  simp only [heu, hev, Circle.exp_add, he, Circle.exp_zsmul, mul_zpow]
  ac_rfl

/-- Lift a reversed contraction, starting at a constant real angle. -/
theorem angle_of_null {f : X → Circle} (h : PearlTopologyProceedings2.IsNullHomotopic f) :
    ∃ F : X → ℝ, Continuous F ∧ ∀ x, Circle.exp (F x) = f x := by
  obtain ⟨c, H, hH, h₀, h₁⟩ := h
  let K : C(unitInterval × X, Circle) :=
    ⟨fun p ↦ H (p.2, unitInterval.symm p.1),
      hH.comp (continuous_snd.prodMk (unitInterval.continuous_symm.comp continuous_fst))⟩
  let u : C(X, ℝ) := ContinuousMap.const _ (Complex.arg c)
  have hu (x : X) : K (0, x) = Circle.exp (u x) := by
    change H (x, unitInterval.symm 0) = Circle.exp (Complex.arg c)
    rw [unitInterval.symm_zero, h₁, Circle.exp_arg]
  let L := Circle.isCoveringMap_exp.liftHomotopy K u hu
  refine ⟨fun x ↦ L (1, x), L.continuous.comp (continuous_const.prodMk continuous_id), ?_⟩
  intro x
  have he := congrFun (Circle.isCoveringMap_exp.liftHomotopy_lifts K u hu) (1, x)
  change Circle.exp (L (1, x)) = H (x, unitInterval.symm 1) at he
  rw [unitInterval.symm_one, h₀] at he
  exact he

namespace CoverTower

variable {T : Tower} (C : CoverTower T) [T2Space X] [NormalSpace X]
  (hT : T.Generic) (h0 : Subsingleton (T.obj 0).V) (q : C.seq.Point → X)
  (hq : IsQuotientMap q) (he : ∀ x y, q x = q y ↔ C.seq.Adj x y)

include hT h0 hq he

theorem not_dependent : ¬DependentPairs X := by
  intro h
  obtain ⟨f, g, hf, hg, hi⟩ := C.exists_independent hT h0 q hq he
  obtain ⟨a, b, F, hab, hF, hr⟩ := h f g hf hg
  exact hab.elim (fun h ↦ h (hi a b F hF hr).1) (fun h ↦ h (hi a b F hF hr).2)

theorem not_solenoid : ¬PearlTopologyProceedings1.IsSolenoid X :=
  mt dependent_of_solenoid (C.not_dependent hT h0 q hq he)

theorem without_angle :
    ∃ f : X → Circle, Continuous f ∧ ¬∃ F : X → ℝ, Continuous F ∧ ∀ x, Circle.exp (F x) = f x := by
  obtain ⟨f, g, hf, -, hi⟩ := C.exists_independent hT h0 q hq he
  refine ⟨f, hf, ?_⟩
  rintro ⟨F, hF, he⟩
  exact one_ne_zero (hi 1 0 F hF fun x ↦ by simp [he]).1

theorem essential :
    ∃ f : X → Circle, Continuous f ∧ ¬PearlTopologyProceedings2.IsNullHomotopic f := by
  obtain ⟨f, hf, h⟩ := C.without_angle hT h0 q hq he
  exact ⟨f, hf, mt angle_of_null h⟩

end CoverTower

end TopologyByExample.OpenProblems.Solutions.TbeOp0172

end

end _Consolidated_007

-- Source: TbeOp5072.lean
section _Consolidated_008

/-!
# TBE-OP-5072: a T₁ non-Hausdorff, non-bihomogeneous space, non-abelian homeomorphisms

We prove the homeomorphism-groups frontier row
`FrontierMined.HomeomorphismGroupsRowMUA4x059NotAbelianHomeomorphismGroupAndNotBihomogenHBE116B`.
The witness is the modified Fort space on `ℝ`. Its homeomorphism group is not abelian
(`TbeOp5666.disproved`). It is $T_1$ and not Hausdorff: any two open sets containing the two new
points meet (library facts). It is not bihomogeneous: a bihomogeneous space is homogeneous, and a
homogeneous scattered space is discrete (library theorems), while the modified Fort space is
scattered and not extremally disconnected, hence not discrete.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5072

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined

/-- TBE-OP-5072 holds, witnessed by the modified Fort space on `ℝ`. -/
theorem proved :
    HomeomorphismGroupsRowMUA4x059NotAbelianHomeomorphismGroupAndNotBihomogenHBE116B := by
  refine ⟨ModifiedFort ℝ, inferInstance, TbeOp5666.disproved, fun _ ↦ ?_, inferInstance,
    inferInstance, fun _ ↦ ?_⟩
  · have : HomogeneousSpace (ModifiedFort ℝ) := PolishSpaces.bihomogeneous_homogeneous
    have : DiscreteTopology (ModifiedFort ℝ) := PolishSpaces.homogeneous_scattered_discrete
    exact ModifiedFort.not_extremallyDisconnected (X := ℝ) inferInstance
  · obtain ⟨U, V, hU, hV, h0, h1, hUV⟩ :=
      t2_separation (fun h ↦ Bool.false_ne_true
        ((ModifiedFort.infty_inj (X := ℝ) (b := false) (c := true)).1 h))
    exact Set.disjoint_iff.1 hUV (ModifiedFort.nonempty_inter_of_infty_mem hU hV h0 h1).some_mem

end TopologyByExample.OpenProblems.Solutions.TbeOp5072

end

end _Consolidated_008

-- Source: TbeOp5112.lean
section _Consolidated_009

/-!
# TBE-OP-5112: a non-metrizable topological group with non-abelian homeomorphism group

We prove the homeomorphism-groups frontier row
`FrontierMined.HomeomorphismGroupsRowMUA3x099NotAbelianHomeomorphismGroupAndAdmitsTopoloHF94D1C`:
there is a $T_0$ space admitting a topological group structure, not metrizable, whose
homeomorphism group is not abelian. The witness is the countable direct sum `RealDirectSum` of
real lines with the inductive-limit topology. It is a topological group and strongly locally
homogeneous (library facts), it is not metrizable (`TbeOp5708.disproved`), and it is not discrete
(a discrete space would have a compact-open topological homeomorphism group, which the library
shows fails here); a strongly locally homogeneous $T_0$ space with abelian homeomorphism group is
discrete (`HomeoGroups.slh_abelian_t0_discrete`), so the homeomorphism group is not abelian.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5112

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined

/-- TBE-OP-5112 holds, witnessed by the countable direct sum of real lines. -/
theorem proved :
    HomeomorphismGroupsRowMUA3x099NotAbelianHomeomorphismGroupAndAdmitsTopoloHF94D1C := by
  refine ⟨RealDirectSum, inferInstance, ?_, RealDirectSum.admitsTopologicalGroupStructure,
    TbeOp5708.disproved, inferInstance⟩
  intro habel
  have : StronglyLocallyHomogeneousSpace RealDirectSum :=
    RealDirectSum.stronglyLocallyHomogeneousSpace
  have : DiscreteTopology RealDirectSum := HomeoGroups.slh_abelian_t0_discrete
  exact RealDirectSum.not_compactOpenHomeoGroup HomeoGroups.discrete_compactOpenHomeoGroup

end TopologyByExample.OpenProblems.Solutions.TbeOp5112

end

end _Consolidated_009

-- Source: TbeOp5523.lean
section _Consolidated_010

/-!
# TBE-OP-5523: the iterated sine continuum admits no compatible group structure

Translations make a topological group homogeneous, whereas the sine continuum has both
cut points and non-cut points.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5523

open PolishSpaces SineInsertionConstruction FrontierMined

/-- No topological group has the iterated sine continuum as its underlying space. -/
theorem disproved :
    ¬PartialMatchArclessHereditarilyDecomposableContinuumHasAdmitsTopologicalGH5A1093 :=
  fun h ↦ by
    have : AdmitsTopologicalGroupStructure Space := h
    have : BihomogeneousSpace Space := admitsTopologicalGroupStructure_bihomogeneous
    exact TbeOp5525.disproved (bihomogeneous_homogeneous (X := Space))

end TopologyByExample.OpenProblems.Solutions.TbeOp5523

end

end _Consolidated_010

-- Source: TbeOp5596.lean
section _Consolidated_011

/-!
# TBE-OP-5596: Double of the Solomon space with repeated isolated levels is not countably compact

`SolomonVariant.Space` embeds as a closed subspace of `SolomonVariantDouble.Space` via
`DoubleGraph.isClosedEmbedding_lower`. Since `SolomonVariant.Space` is not countably compact
(TBE-OP-5753), neither is `SolomonVariantDouble.Space`. This is a short argument; not claimed as
new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5596

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Solutions.Sweep30BCompactness

/-- TBE-OP-5596: `SolomonVariantDouble.Space` is not countably compact. -/
theorem disproved :
    ¬ FrontierMined.PartialMatchDoubleSolomonRepeatedIsolatedLevelsHasCountablyCompact := by
  intro h
  have : CountablyCompactSpace SolomonVariantDouble.Space := h
  exact TbeOp5753.disproved (countablyCompactSpace_of_isClosedEmbedding
    (DoubleGraph.isClosedEmbedding_lower SolomonVariantDouble.displacement))

end TopologyByExample.OpenProblems.Solutions.TbeOp5596

end

end _Consolidated_011

-- Source: TbeOp5665.lean
section _Consolidated_012

/-!
# Local homogeneity of Misra's E₀

A strongly locally homogeneous space has open homeomorphism orbits. In a scattered space
this makes every point isolated. Misra's E₀ is scattered and fails the Urysohn separation
axiom, whereas a discrete space satisfies it.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5665

/-- Misra's E₀ is not strongly locally homogeneous. -/
theorem disproved : ¬ FrontierMined.PartialMatchMisraE0HasStronglyLocallyHomogeneous := by
  intro h
  let _ : StronglyLocallyHomogeneousSpace MisraE0 := h
  let _ : OpenOrbitsSpace MisraE0 := HomeoGroups.slh_openOrbits
  let _ : DiscreteTopology MisraE0 := TbeOp5591.discrete_of_scattered_open_orbits
  exact MisraE0.not_t25Space inferInstance

end TopologyByExample.OpenProblems.Solutions.TbeOp5665

end

end _Consolidated_012

-- Source: TbeOp5788.lean
section _Consolidated_013

/-!
# TBE-OP-5788: the uncountable star is not Lindelöf

We prove `¬ FrontierMined.PartialMatchUncountableStarHasLindelof`. In the wedge of `ω₁` unit
intervals with the weak topology, every set of tips of spokes meets each spoke in at most one
point, so it is closed (TBE-OP-5588). The tips thus form an uncountable closed discrete set, which
cannot exist in a Lindelöf space. A short argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5788

open Set Filter Topology
open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.Solutions
  CWStar

/-- TBE-OP-5788: the uncountable star is not Lindelöf. -/
theorem disproved : ¬ FrontierMined.PartialMatchUncountableStarHasLindelof :=
  fun h ↦ not_countable_univ (by
    simpa using (@Sweep29BDiscrete.countable_of_forall_isClosed _ _ h _ fun _ ht ↦
      TbeOp5588.isClosed_of_subset_range_tip ht).preimage
        (TbeOp5588.tip_injective (ι := OmegaOne)))

end TopologyByExample.OpenProblems.Solutions.TbeOp5788

end

end _Consolidated_013
