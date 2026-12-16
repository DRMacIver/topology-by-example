/-
Copyright (c) 2026 Lucas Wiman, David R. MacIver, Evgenii Pavlov,
  Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman, David R. MacIver, Evgenii Pavlov, Deklan Webster
-/
module

public import Mathlib.Order.FixedPoints
public import Mathlib.Topology.Baire.BaireMeasurable
public import Mathlib.Topology.ContinuousMap.T0Sierpinski
public import Mathlib.Topology.Order
public import Mathlib.Topology.Order.UpperLowerSetTopology
public import Mathlib.Topology.Separation.AlexandrovDiscrete
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard03
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard04
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard05
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
public import TopologyByExample.OpenProblems.FrontierMined.Homeomorphisms
public import TopologyByExample.OpenProblems.Resolved.FrontierMinedNamedABC
public import TopologyByExample.OpenProblems.Resolved.FrontierMinedNamedJKLM
public import TopologyByExample.OpenProblems.Resolved.FrontierMinedNamedRS
public import TopologyByExample.OpenProblems.Resolved.FrontierMinedPolish
public import TopologyByExample.Operators.Product
import TopologyByExample.Spaces.CWManifoldLandmarks
public import TopologyByExample.Spaces.ColumnRefinement
public import TopologyByExample.Spaces.CountableUltrafilterGroup
public import TopologyByExample.Spaces.Sierpinski
public import TopologyByExample.Theorems.CWComplexExclusions
public import TopologyByExample.Theorems.CWComplexProperties
public import TopologyByExample.Theorems.CompactHausdorffClasses
public import TopologyByExample.Theorems.CompactHausdorffOperatorTransfers
public import TopologyByExample.Theorems.CompactHausdorffTransfers
public import TopologyByExample.Theorems.Compactness
public import TopologyByExample.Theorems.Connectedness
public import TopologyByExample.Theorems.Consolidated.GeneralLayer025
public import TopologyByExample.Theorems.Consolidated.Sweep30
public import TopologyByExample.Theorems.EngelkingIntegration
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.HewittBaseCondensation
public import TopologyByExample.Theorems.HomeomorphismGroupOperators
public import TopologyByExample.Theorems.KCSquare
public import TopologyByExample.Theorems.PSpaces
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.PolishSpacesSphereRP2
public import TopologyByExample.Theorems.SparseTwin016
public import TopologyByExample.Theorems.SparseTwin047
public import TopologyByExample.Theorems.TightnessNetworkBounds

/-!
# `TopologyByExample.OpenProblems.Resolved.MultiCatLayer013`

DAG-level domain-clustered bundle of 8 module(s) for parallel build speed.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: CuratedHewittGroupKinoshita.lean
section _Consolidated_001

/-!
# Three curated existence questions settled by library spaces

* TBE-OP-11108: the Hewitt condensation of the space of ultrafilters on `ℕ` is regular, strongly
  connected and contains a closed copy of `β ℕ`.
* TBE-OP-10910: the countable ultrafilter group is a countable Hausdorff nondiscrete topological
  group with no nontrivial convergent sequence. Being countable it is hereditarily Lindelöf, hence
  anticompact; being countable, T₁ and nondiscrete it is not a P-space.
* TBE-OP-11110: the contractible compact metric continuum without the fixed-point property from
  TBE-OP-5386 is dyadic, since every compact metrizable space is a continuous image of the Cantor
  set.

None of these uses a set-theoretic hypothesis beyond ZFC.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open TopologyByExample
open TopologyByExample.OpenProblems.FrontierMined

namespace TopologyByExample.OpenProblems.Solutions.CuratedHewittGroupKinoshita

/-- TBE-OP-11108. The Hewitt condensation of the ultrafilters on `ℕ` is regular, strongly
connected and contains `β ℕ`. -/
theorem curated100Frontier11108 : Curated100Frontier11108 :=
  ⟨HewittBaseCondensation (Ultrafilter ℕ), inferInstance,
    ⟨⟨_, HewittBaseCondensation.isClosedEmbedding_base.isEmbedding⟩⟩,
    HewittBaseCondensation.regularSpace, inferInstance⟩

/-- TBE-OP-10910. The countable ultrafilter group is an anticompact topological group that is
not a P-space. -/
theorem curated100Frontier10910 : Curated100Frontier10910 := by
  have hL : HereditarilyLindelofSpace CountableUltrafilterGroup :=
    hereditarilyLindelofSpace_of_countable
  have anti : AnticompactSpace CountableUltrafilterGroup :=
    SatN.anticompactSpace_of_hereditarilyLindelofSpace
      CountableUltrafilterGroup.not_hasNontrivialConvergentSequence
  have notP : ¬ PSpace CountableUltrafilterGroup := fun hP ↦ by
    have := CountableUltrafilterGroup.t2Space
    have := hP
    exact CountableUltrafilterGroup.not_discreteTopology PSpace.discreteTopology_of_countable
  exact ⟨CountableUltrafilterGroup, inferInstance,
    CountableUltrafilterGroup.admitsTopologicalGroupStructure, anti, notP⟩

/-- TBE-OP-11110. A contractible compact metric continuum without the fixed-point property is
dyadic. -/
theorem curated100Frontier11110 : Curated100Frontier11110 := by
  obtain ⟨X, t, hc, hcm, hcon, hnf, _⟩ :=
    TopologyByExample.OpenProblems.Solutions.TbeOp5386.solution
  have := hc
  have := hcm
  exact ⟨X, t, hcon, CompactHausdorff.compact_metrizable_dyadic, hnf⟩

end TopologyByExample.OpenProblems.Solutions.CuratedHewittGroupKinoshita

end

end _Consolidated_001

-- Source: FixedPointProducts.lean
section _Consolidated_002

/-!
# Fixed points on products with homotopy obstructions

A retraction preserves asphericity and torsion freeness of the fundamental
group. The arguments use the same homotopy constructions as the proofs for
stick spaces in `Spaces.CWCompactLandmarks` and the retraction argument of
`FiniteT0FullAsphericalCertRetract` in this library.

For products of two spaces with the fixed point property, it suffices for the
second coordinate of a self-map to be constant on each copy of the first
factor. This occurs for a path connected first factor and a totally path
disconnected second factor. The corresponding argument for the Sierpiński
factor uses specialization and the least fixed point of a monotone map. A
large index set gives the cardinality witnesses. Indexing by the open subsets
of the ultrafilter space gives an embedding of βℕ.

The retraction proofs adapt arguments by Gemini and Claude under the direction of
David R. MacIver. Codex (OpenAI GPT-6) wrote this file under the direction of
Evgenii Pavlov.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.FixedPointProducts

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- A retract of an aspherical space is aspherical. -/
theorem aspherical_of_retract (s : C(X, Y)) (r : C(Y, X)) (h : ∀ x, r (s x) = x)
    (ha : AsphericalSpace Y) : AsphericalSpace X := by
  refine ⟨fun x n hn ↦ ⟨fun a b ↦ ?_⟩⟩
  refine Quotient.inductionOn₂ a b fun p q ↦ ?_
  let lift (g : GenLoop (Fin n) X x) : GenLoop (Fin n) Y (s x) :=
    ⟨s.comp g.val, fun u hu ↦ congrArg s (g.property u hu)⟩
  have he (g : GenLoop (Fin n) X x) : r.comp (lift g).val = g.val :=
    ContinuousMap.ext fun t ↦ h (g t)
  obtain ⟨H⟩ := Quotient.exact ((ha.out (s x) n hn).elim ⟦lift p⟧ ⟦lift q⟧)
  exact Quotient.sound ⟨(H.compContinuousMap r).cast (he p) (he q)⟩

/-- The maps induced by a section and its retraction split on each fundamental group. -/
theorem fundamentalGroup_leftInverse (s : C(X, Y)) (r : C(Y, X))
    (h : ∀ x, r (s x) = x) (x : X) :
    Function.LeftInverse (FundamentalGroup.mapOfEq r (h x))
      (FundamentalGroup.mapOfEq s (x := x) rfl) := by
  intro g
  rw [FundamentalGroup.mapOfEq_apply, FundamentalGroup.mapOfEq_apply]
  rcases g with ⟨p⟩
  refine Quotient.inductionOn p fun γ ↦ ?_
  apply congrArg CategoryTheory.End.of
  apply Quotient.sound
  exact ⟨(Path.Homotopy.refl γ).cast (by ext t; exact (h (γ t)).symm) rfl⟩

/-- Torsion freeness of the fundamental group passes to retracts. -/
theorem torsionFree_of_retract (s : C(X, Y)) (r : C(Y, X)) (h : ∀ x, r (s x) = x)
    (ht : TorsionFreeFundamentalGroupSpace Y) : TorsionFreeFundamentalGroupSpace X := by
  refine ⟨fun x g n hn hg ↦ ?_⟩
  apply (fundamentalGroup_leftInverse s r h x).injective
  rw [map_one]
  apply ht.out (s x) _ n hn
  rw [← map_pow, hg, map_one]

/-- Any nonaspherical first factor obstructs asphericity of the product. -/
theorem not_aspherical_prod (h : ¬AsphericalSpace X) [Nonempty Y] :
    ¬AsphericalSpace (X × Y) :=
  let y := Classical.choice (inferInstance : Nonempty Y)
  fun hp ↦ h (aspherical_of_retract ⟨fun x ↦ (x, y), continuous_id.prodMk continuous_const⟩
    ⟨Prod.fst, continuous_fst⟩ (fun _ ↦ rfl) hp)

/-- Fundamental group torsion in a factor persists in the product. -/
theorem not_torsionFree_prod (h : ¬TorsionFreeFundamentalGroupSpace X) [Nonempty Y] :
    ¬TorsionFreeFundamentalGroupSpace (X × Y) :=
  let y := Classical.choice (inferInstance : Nonempty Y)
  fun hp ↦ h (torsionFree_of_retract ⟨fun x ↦ (x, y), continuous_id.prodMk continuous_const⟩
    ⟨Prod.fst, continuous_fst⟩ (fun _ ↦ rfl) hp)

/-- In the product under consideration a continuous self-map descends to
the space of path components by the second projection. -/
theorem snd_eq [PathPreconnectedSpace X] [TotallyPathDisconnectedSpace Y]
    {f : X × Y → X × Y} (hf : Continuous f) (x x' : X) (y : Y) :
    (f (x, y)).2 = (f (x', y)).2 :=
  TotallyPathDisconnectedSpace.eq_of_joined _ _
    ((PathPreconnectedSpace.joined x x').map
      (hf.snd.comp (continuous_id.prodMk continuous_const)))

/-- Fix the second coordinate first, then restrict to its invariant fiber. -/
theorem fixedPoint_prod [Nonempty X] [PathPreconnectedSpace X]
    [TotallyPathDisconnectedSpace Y] (hx : FixedPointProperty X) (hy : FixedPointProperty Y) :
    FixedPointProperty (X × Y) := by
  refine ⟨fun f hf ↦ ?_⟩
  let x₀ := Classical.choice (inferInstance : Nonempty X)
  obtain ⟨y, hy'⟩ := hy.out (fun y ↦ (f (x₀, y)).2)
    (hf.snd.comp (continuous_const.prodMk continuous_id))
  obtain ⟨x, hx'⟩ := hx.out (fun x ↦ (f (x, y)).1)
    (hf.fst.comp (continuous_id.prodMk continuous_const))
  exact ⟨(x, y), Prod.ext hx' ((snd_eq hf x x₀ y).trans hy')⟩

/-- Rigidity of the second factor forces every homeomorphism of the product
to preserve its second coordinate. -/
theorem snd_homeomorph [PathPreconnectedSpace X] [TotallyPathDisconnectedSpace Y]
    (hr : RigidSpace Y) (e : X × Y ≃ₜ X × Y) (x : X) (y : Y) : (e (x, y)).2 = y := by
  let g : Y ≃ₜ Y := {
    toFun := fun z ↦ (e (x, z)).2
    invFun := fun z ↦ (e.symm (x, z)).2
    left_inv := fun z ↦ (snd_eq e.symm.continuous x (e (x, z)).1 (e (x, z)).2).trans
      (congrArg Prod.snd (e.symm_apply_apply (x, z)))
    right_inv := fun z ↦ (snd_eq e.continuous x (e.symm (x, z)).1 (e.symm (x, z)).2).trans
      (congrArg Prod.snd (e.apply_symm_apply (x, z)))
    continuous_toFun := e.continuous.snd.comp (continuous_const.prodMk continuous_id)
    continuous_invFun := e.symm.continuous.snd.comp (continuous_const.prodMk continuous_id) }
  exact DFunLike.congr_fun (hr.out g) y

/-- Distinct path components of the product cannot be interchanged. -/
theorem not_homogeneous_prod [Nonempty X] [PathPreconnectedSpace X] [Nontrivial Y]
    [TotallyPathDisconnectedSpace Y] (hr : RigidSpace Y) : ¬HomogeneousSpace (X × Y) := by
  intro h
  let x := Classical.choice (inferInstance : Nonempty X)
  obtain ⟨y, z, hyz⟩ := exists_pair_ne Y
  obtain ⟨e, he⟩ := h.out (x, y) (x, z)
  exact hyz ((snd_homeomorph hr e x y).symm.trans (congrArg Prod.snd he))

/-- Specialization on a Sierpiński power is reverse pointwise implication. -/
theorem power_specializes {ι : Type*} {u v : ι → Prop} : u ⤳ v ↔ v ≤ u :=
  specializes_pi.trans (forall_congr' fun _ ↦ Topology.IsUpperSet.specializes_iff_le)

/-- Every continuous map of a power of the Sierpiński space is monotone
for the pointwise order, so its least fixed point supplies a witness. -/
theorem fixedPoint_sierpinski (ι : Type*) : FixedPointProperty (ι → Prop) := by
  refine ⟨fun f hf ↦ ?_⟩
  let g : (ι → Prop) →o (ι → Prop) := ⟨f, fun _ _ hu ↦
    power_specializes.mp ((power_specializes.mpr hu).map hf)⟩
  exact ⟨g.lfp, g.map_lfp⟩

/-- The top element specializes to every point of a Sierpiński power. The
first coordinate of a self-map is constant on each such fiber when the
first factor is T₁. -/
theorem fixedPoint_prod_sierpinski [T1Space X] (ι : Type*) (h : FixedPointProperty X) :
    FixedPointProperty (X × (ι → Prop)) := by
  refine ⟨fun f hf ↦ ?_⟩
  obtain ⟨x, hx⟩ := h.out (fun x ↦ (f (x, ⊤)).1)
    (hf.fst.comp (continuous_id.prodMk continuous_const))
  obtain ⟨z, hz⟩ := (fixedPoint_sierpinski ι).out (fun z ↦ (f (x, z)).2)
    (hf.snd.comp (continuous_const.prodMk continuous_id))
  have hs : ⊤ ⤳ z := power_specializes.mpr le_top
  have he := hs.map (hf.fst.comp (continuous_const (y := x) |>.prodMk continuous_id))
  exact ⟨(x, z), Prod.ext (he.eq.symm.trans hx) hz⟩

/-- Distinct comparable points in one fiber disprove the T₁ property. -/
theorem not_t1_prod_sierpinski [Nonempty X] (ι : Type*) [Nonempty ι] :
    ¬T1Space (X × (ι → Prop)) := by
  intro _
  let x := Classical.choice (inferInstance : Nonempty X)
  have hs : (⊤ : ι → Prop) ⤳ ⊥ := power_specializes.mpr le_top
  exact top_ne_bot (congrArg Prod.snd ((specializes_refl x).prod hs).eq)

open TopologicalSpace ColumnRefinement

private theorem no_connected_nhds {A : Type} [TopologicalSpace A] (U : Set A)
    (hu : IsOpen U) (hne : U.Nonempty) (ht : IsTotallyDisconnected U)
    (hc : ∀ V : Set A, IsOpen V → V.Nonempty → ¬V.Countable) : ¬LocallyConnectedSpace A := by
  intro h
  obtain ⟨x, hx⟩ := hne
  obtain ⟨V, hsub, hv, hxv, hconn⟩ :=
    locallyConnectedSpace_iff_subsets_isOpen_isConnected.mp h x U (hu.mem_nhds hx)
  exact hc V hv ⟨x, hxv⟩ (ht V hsub hconn.isPreconnected).countable

/-- An open column in the complement of the old dispersion set has no connected
open neighborhoods. -/
theorem not_locallyConnected {A : Type} [τ : TopologicalSpace A] (p : Frame A)
    (ht : IsTotallyDisconnected p.Rᶜ) : ¬@LocallyConnectedSpace A p.topology := by
  refine @no_connected_nhds A p.topology _ (p.isOpen_column default)
    ⟨p.e (0, default, default), 0, default, rfl⟩ ?_ ?_
  · intro V hsub hV
    apply ht V
    · intro x hx
      obtain ⟨j, t, rfl⟩ := hsub hx
      exact p.avoid _
    intro u v hu hv
    exact hV u v (p.finer _ hu) (p.finer _ hv)
  rintro V hV ⟨x, hx⟩ hc
  obtain ⟨U, hU, hxU, h⟩ := p.spread hV hx
  obtain ⟨y, hy, -, hn⟩ := h U V hU ⟨x, hxU, hxU⟩ (p.small_of_countable hc)
  exact hn hy

private theorem column_factor :
    ∃ (A : Type) (_ : TopologicalSpace A),
      Properties A ∧ FixedPointProperty A ∧ RigidSpace A ∧ ¬LocallyConnectedSpace A := by
  have := RigidDendrite.compactSpace
  have := RigidDendrite.metrizableSpace
  have := RigidDendrite.nontrivial
  have := RigidDendrite.connectedSpace
  have := RigidDendrite.secondCountableTopology
  have := RigidDendrite.fixedPointProperty
  have := RigidDendrite.rigidSpace
  obtain ⟨p, ht⟩ := Frame.rigidDendrite_frame
  exact ⟨_, p.topology, @Properties.mk _ p.topology p.cardinal_eq_continuum p.submetrizableSpace
    p.pseudocompactSpace p.anticompact p.meagre p.not_countablyTight p.not_semiregular
    p.not_weightAtMostContinuum p.not_lindelof p.not_countablyMetacompact p.not_ccc,
    p.fixedPointProperty, p.rigidSpace, not_locallyConnected p ht⟩

private theorem slice (x : X) [T1Space X] : IsClosedEmbedding (Prod.mk x : Y → X × Y) := by
  refine ⟨isEmbedding_prodMkRight x, ?_⟩
  have he : range (Prod.mk x : Y → X × Y) = Prod.fst ⁻¹' {x} := by
    ext ⟨a, b⟩
    simp [eq_comm]
  rw [he]
  exact isClosed_singleton.preimage continuous_fst

private theorem semi_factor [Nonempty X] (h : SemiregularSpace (X × Y)) :
    SemiregularSpace Y := by
  obtain ⟨x⟩ := ‹Nonempty X›
  refine ⟨isTopologicalBasis_of_isOpen_of_nhds (fun s hs ↦ ?_) ?_⟩
  · rw [← hs]
    exact isOpen_interior
  intro y U hy hu
  obtain ⟨W, hw, hxy, hsub⟩ := h.isTopologicalBasis.exists_subset_of_mem_open
    (show (x, y) ∈ Prod.snd ⁻¹' U from hy) (hu.preimage continuous_snd)
  obtain ⟨A, B, ha, hb, hxa, hyb, hab⟩ := isOpen_prod_iff.mp (h.isTopologicalBasis.isOpen hw)
    x y hxy
  refine ⟨interior (closure B), ?_, interior_maximal subset_closure hb hyb, ?_⟩
  · exact subset_antisymm (interior_mono (closure_minimal interior_subset isClosed_closure))
      (interior_maximal subset_closure isOpen_interior)
  intro z hz
  have hrect : (x, z) ∈ interior (closure (A ×ˢ B)) := by
    rw [closure_prod_eq, interior_prod_eq]
    exact ⟨interior_maximal subset_closure ha hxa, hz⟩
  exact hsub (show (x, z) ∈ W by
    rw [← hw]
    exact interior_mono (closure_mono hab) hrect)

/-- Properties of the product with the refined rigid dendrite. -/
structure ProductProperties (A : Type) [TopologicalSpace A] : Prop where
  /-- A fixed point exists for every endomorphism. -/
  fixed : FixedPointProperty A
  /-- Higher homotopy survives from the projective plane. -/
  asph : ¬AsphericalSpace A
  /-- Fundamental group torsion survives from the projective plane. -/
  torsion : ¬TorsionFreeFundamentalGroupSpace A
  /-- The product is Hausdorff. -/
  hausdorff : T2Space A
  /-- It is nonempty. -/
  nonempty : Nonempty A
  /-- Path components are preserved by all homeomorphisms. -/
  homogeneous : ¬HomogeneousSpace A
  /-- There is more than one path component. -/
  path : ¬PathPreconnectedSpace A
  /-- An open column obstructs local connectedness. -/
  localConn : ¬LocallyConnectedSpace A
  /-- Projection pulls back the meagre cover of the second factor. -/
  meagre : IsMeagre (univ : Set A)
  /-- The columns give an uncountable cellular family. -/
  ccc : ¬∀ S : Set (Set A), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable
  /-- The countable cover on a closed slice has no point-finite open refinement. -/
  countMeta : ¬CountablyMetacompactSpace A
  /-- No countable subcover in general. -/
  lindelof : ¬LindelofSpace A
  /-- The second factor has no compact neighborhoods. -/
  weak : ¬WeaklyLocallyCompactSpace A
  /-- Semiregularity fails in the second factor. -/
  semi : ¬SemiregularSpace A
  /-- Large weight is witnessed by the second factor. -/
  weight : ¬WeightAtMostContinuum A
  /-- Closure is not determined by countable subsets. -/
  tight : ¬CountablyTightSpace A
  /-- Radiality would descend to the second factor. -/
  radial : ¬RadialSpace A
  /-- Sequentiality would descend by the second projection. -/
  sequential : ¬SequentialSpace A

private theorem product_properties
    (ha : ¬AsphericalSpace RealProjectivePlane)
    (ht : ¬TorsionFreeFundamentalGroupSpace RealProjectivePlane) :
    ∃ (X : Type) (_ : TopologicalSpace X), ProductProperties X := by
  obtain ⟨A, t, h, fixed, rigid, hl⟩ := column_factor
  have := h.infinite
  have := h.submetric
  have := h.anti
  have := RealProjectivePlane.nonempty
  have := RealProjectivePlane.t2Space
  have := RealProjectivePlane.pathPreconnectedSpace
  let x := Classical.choice RealProjectivePlane.nonempty
  have he := slice (Y := A) x
  have hweak : ¬WeaklyLocallyCompactSpace A := by
    intro _
    have : AlexandrovDiscrete A :=
      alexandrovDiscrete_of_anticompactSpace_of_weaklyLocallyCompactSpace
    exact h.semi inferInstance
  refine ⟨RealProjectivePlane × A, inferInstance, ?_⟩
  refine {
    fixed := fixedPoint_prod PolishSpaces.realProjectivePlane_fixedPointProperty fixed
    asph := not_aspherical_prod ha
    torsion := not_torsionFree_prod ht
    hausdorff := inferInstance
    nonempty := inferInstance
    homogeneous := not_homogeneous_prod rigid
    path := ?_
    localConn := fun _ ↦ hl (locallyConnectedSpace_of_prod_right (X := RealProjectivePlane))
    meagre := ?_
    ccc := fun hc ↦ h.ccc (ccc_of_ccc_prod_right hc)
    countMeta := fun _ ↦ h.countMeta he.countablyMetacompactSpace
    lindelof := fun _ ↦ h.lindelof he.LindelofSpace
    weak := fun hw ↦ hweak (weaklyLocallyCompactSpace_prod_iff.mp hw).2
    semi := fun hs ↦ h.semi (semi_factor hs)
    weight := fun hw ↦ h.weight (CompactHausdorff.weightAtMostContinuum_prod_iff.mp hw).2
    tight := fun _ ↦ h.tight (CompactHausdorff.product_countablyTight_right
      (X := RealProjectivePlane))
    radial := fun _ ↦ h.not_radial
      (CompactHausdorff.product_radial_right (X := RealProjectivePlane))
    sequential := fun _ ↦ h.not_sequential
      (isQuotientMap_snd (X := RealProjectivePlane)).sequentialSpace }
  · intro hp
    obtain ⟨y, z, hyz⟩ := exists_pair_ne A
    have hpath := pathPreconnectedSpace_of_prod_right (X := RealProjectivePlane) (Y := A)
    exact hyz (TotallyPathDisconnectedSpace.eq_of_joined _ _ (hpath.joined y z))
  · simpa using h.meagre.preimage_of_isOpenMap
      (continuous_snd (X := RealProjectivePlane)) isOpenMap_snd

namespace ProductProperties

variable {A : Type} [TopologicalSpace A] (h : ProductProperties A)

include h

private theorem regular : ¬RegularSpace A := fun _ ↦ h.semi inferInstance

private theorem normal : ¬NormalSpace A := by
  have := h.hausdorff
  exact fun _ ↦ h.regular inferInstance

private theorem compact : ¬CompactSpace A := fun _ ↦ h.lindelof inferInstance

private theorem not_baire : ¬BaireSpace A := by
  have := h.nonempty
  exact fun _ ↦ not_isMeagre_of_isOpen isOpen_univ univ_nonempty h.meagre

private theorem not_separable : ¬SeparableSpace A := by
  intro _
  apply h.ccc
  intro S ho hp
  exact hp.countable_of_isOpen (fun s hs ↦ (ho s hs).1) (fun s hs ↦ (ho s hs).2)

private theorem not_hereditarilySeparable : ¬HereditarilySeparableSpace A := by
  intro hs
  have := hs.out Set.univ
  exact h.not_separable ((Homeomorph.Set.univ A).surjective.denseRange.separableSpace
    (Homeomorph.Set.univ A).continuous)

private theorem not_hereditarilyParacompact : ¬HereditarilyParacompactSpace A := by
  intro hp
  have := (Homeomorph.Set.univ A).paracompactSpace_iff.mp (hp.out Set.univ)
  exact h.countMeta inferInstance

private theorem not_coreCompact : ¬CoreCompactSpace A := by
  intro hc
  have := h.hausdorff
  have : SoberSpace A := soberSpace_of_t2Space
  have : WellFilteredSpace A := wellFilteredSpace_of_soberSpace
  have : LocallyCompactSpace A := locallyCompactSpace_of_wellFiltered_of_coreCompact
  exact h.weak inferInstance

private theorem not_countablyCompact : ¬CountablyCompactSpace A :=
  fun _ ↦ h.countMeta inferInstance

private theorem not_limitPointCompact :
    ¬∀ s : Set A, s.Infinite → ∃ x, AccPt x (Filter.principal s) := by
  have := h.hausdorff
  exact fun hlim ↦ h.not_countablyCompact (countablyCompactSpace_of_limitPointCompact hlim)

private theorem not_frechet : ¬FrechetUrysohnSpace A := fun _ ↦ h.sequential inferInstance

private theorem not_first : ¬FirstCountableTopology A := fun _ ↦ h.not_frechet inferInstance

end ProductProperties

private abbrev S := RealProjectivePlane × (Set (Set ℕ) → Prop)

private theorem sierpinski_fixed : FixedPointProperty S := by
  have := RealProjectivePlane.t2Space
  exact fixedPoint_prod_sierpinski _ PolishSpaces.realProjectivePlane_fixedPointProperty

private theorem sierpinski_not_t1 : ¬T1Space S := by
  have := RealProjectivePlane.nonempty
  exact not_t1_prod_sierpinski _

private theorem sierpinski_not_unique : ¬UniqueSequentialLimitsSpace S :=
  fun _ ↦ sierpinski_not_t1 t1Space_of_uniqueSequentialLimitsSpace

private theorem sierpinski_not_kc : ¬KCSpace S :=
  fun _ ↦ sierpinski_not_unique uniqueSequentialLimitsSpace_of_kcSpace

private theorem sierpinski_not_square : ¬KCSquare S :=
  fun _ ↦ sierpinski_not_kc kcSpace_of_kcSquare

private theorem large : ¬ Cardinal.mk S ≤ 2 ^ Cardinal.continuum := by
  let x := Classical.choice RealProjectivePlane.nonempty
  let f : Set (Set (Set ℕ)) → S := fun t ↦ (x, fun b ↦ b ∈ t)
  have hi : Function.Injective f := by
    intro a b h
    exact Set.ext fun t ↦ Iff.of_eq (congrFun (congrArg Prod.snd h) t)
  have hle := Cardinal.mk_le_of_injective hi
  rw [Cardinal.mk_set, Cardinal.mk_set, Cardinal.mk_set, Cardinal.mk_nat, Cardinal.two_power_aleph0]
    at hle
  exact (lt_of_lt_of_le (Cardinal.cantor _) hle).not_ge

private theorem not_continuum : ¬ Cardinal.mk S = Cardinal.continuum :=
  fun h ↦ large (h.le.trans (Cardinal.cantor _).le)

private abbrev B := RealProjectivePlane × (Opens (Ultrafilter ℕ) → Prop)

private theorem beta_fixed : FixedPointProperty B := by
  have := RealProjectivePlane.t2Space
  exact fixedPoint_prod_sierpinski _ PolishSpaces.realProjectivePlane_fixedPointProperty

private theorem beta_contains : ContainsBetaNat B := by
  let x := Classical.choice RealProjectivePlane.nonempty
  exact ⟨⟨_, (isEmbedding_prodMkRight x).comp (productOfMemOpens_isEmbedding (Ultrafilter ℕ))⟩⟩

end TopologyByExample.FixedPointProducts

namespace TopologyByExample.OpenProblems.Solutions.FixedPointProducts

open TopologyByExample.FixedPointProducts FrontierMined

private theorem ha : ¬AsphericalSpace RealProjectivePlane :=
  CWManifolds.realProjectivePlane_not_aspherical

private theorem ht : ¬TorsionFreeFundamentalGroupSpace RealProjectivePlane :=
  CWManifolds.realProjectivePlane_not_torsionFreeFundamentalGroup

/-- TBE-OP-7800. Fixed-point property, not metrizable, fundamental group with torsion. -/
theorem op7800 : Curated100Frontier7800 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, fun _ ↦ h.regular inferInstance, h.torsion⟩

/-- TBE-OP-7801. Fixed-point property, not aspherical, not metrizable. -/
theorem op7801 : Curated100Frontier7801 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, h.asph, fun _ ↦ h.regular inferInstance⟩

/-- TBE-OP-7924. Fixed-point property, not aspherical, not Corson compact. -/
theorem op7924 : Curated100Frontier7924 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, h.asph, fun hc ↦ h.compact hc.out.1⟩

/-- TBE-OP-7925. Fixed-point property, not Corson compact, fundamental group with torsion. -/
theorem op7925 : Curated100Frontier7925 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, fun hc ↦ h.compact hc.out.1, h.torsion⟩

/-- TBE-OP-7929. Fixed-point property, not aspherical, not completely metrizable. -/
theorem op7929 : Curated100Frontier7929 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, h.asph, fun _ ↦ h.regular inferInstance⟩

/-- TBE-OP-7931. Fixed-point property, not completely metrizable, fundamental group with
torsion. -/
theorem op7931 : Curated100Frontier7931 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, fun _ ↦ h.regular inferInstance, h.torsion⟩

/-- TBE-OP-7991. Fixed-point property, not perfectly normal, fundamental group with torsion. -/
theorem op7991 : Curated100Frontier7991 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, fun _ ↦ h.normal inferInstance, h.torsion⟩

/-- TBE-OP-7994. Fixed-point property, not aspherical, not perfectly normal. -/
theorem op7994 : Curated100Frontier7994 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, h.asph, fun _ ↦ h.normal inferInstance⟩

/-- TBE-OP-8016. Fixed-point property, not KC, fundamental group with torsion. -/
theorem op8016 : Curated100Frontier8016 := by
  exact ⟨S, inferInstance, sierpinski_fixed, sierpinski_not_kc, not_torsionFree_prod ht⟩

/-- TBE-OP-8020. Fixed-point property, not aspherical, not KC. -/
theorem op8020 : Curated100Frontier8020 := by
  exact ⟨S, inferInstance, sierpinski_fixed, not_aspherical_prod ha, sierpinski_not_kc⟩

/-- TBE-OP-8028. Fixed-point property, not KC square, fundamental group with torsion. -/
theorem op8028 : Curated100Frontier8028 := by
  exact ⟨S, inferInstance, sierpinski_fixed, sierpinski_not_square, not_torsionFree_prod ht⟩

/-- TBE-OP-8031. Fixed-point property, not aspherical, not KC square. -/
theorem op8031 : Curated100Frontier8031 := by
  exact ⟨S, inferInstance, sierpinski_fixed, not_aspherical_prod ha, sierpinski_not_square⟩

/-- TBE-OP-8037. Fixed-point property, not Hausdorff, fundamental group with torsion. -/
theorem op8037 : Curated100Frontier8037 := by
  exact ⟨S, inferInstance, sierpinski_fixed,
    fun _ ↦ sierpinski_not_t1 inferInstance, not_torsionFree_prod ht⟩

/-- TBE-OP-8040. Fixed-point property, not aspherical, not Hausdorff. -/
theorem op8040 : Curated100Frontier8040 := by
  exact ⟨S, inferInstance, sierpinski_fixed,
    not_aspherical_prod ha, fun _ ↦ sierpinski_not_t1 inferInstance⟩

/-- TBE-OP-8041. Fixed-point property, not aspherical, not completely regular. -/
theorem op8041 : Curated100Frontier8041 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, h.asph, fun _ ↦ h.regular inferInstance⟩

/-- TBE-OP-8045. Fixed-point property, not completely regular, fundamental group with torsion.
-/
theorem op8045 : Curated100Frontier8045 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, fun _ ↦ h.regular inferInstance, h.torsion⟩

/-- TBE-OP-8054. Fixed-point property, fundamental group with torsion, not Urysohn. -/
theorem op8054 : Curated100Frontier8054 := by
  exact ⟨S, inferInstance, sierpinski_fixed,
    not_torsionFree_prod ht, fun _ ↦ sierpinski_not_t1 inferInstance⟩

/-- TBE-OP-8058. Fixed-point property, not aspherical, not Urysohn. -/
theorem op8058 : Curated100Frontier8058 := by
  exact ⟨S, inferInstance, sierpinski_fixed,
    not_aspherical_prod ha, fun _ ↦ sierpinski_not_t1 inferInstance⟩

/-- TBE-OP-8091. Fixed-point property, not aspherical, not dyadic. -/
theorem op8091 : Curated100Frontier8091 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, h.asph, fun hc ↦ h.compact hc.out.1⟩

/-- TBE-OP-8092. Fixed-point property, not dyadic, fundamental group with torsion. -/
theorem op8092 : Curated100Frontier8092 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, fun hc ↦ h.compact hc.out.1, h.torsion⟩

/-- TBE-OP-8117. Fixed-point property, not aspherical, not CW-complex. -/
theorem op8117 : Curated100Frontier8117 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, h.asph, fun _ ↦ h.localConn CWComplexes.cw_locallyConnected⟩

/-- TBE-OP-8121. Fixed-point property, not CW-complex, fundamental group with torsion. -/
theorem op8121 : Curated100Frontier8121 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, fun _ ↦ h.localConn CWComplexes.cw_locallyConnected, h.torsion⟩

/-- TBE-OP-8150. Fixed-point property, not fully normal, fundamental group with torsion. -/
theorem op8150 : Curated100Frontier8150 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, fun hf ↦ h.normal hf.1.normalSpace, h.torsion⟩

/-- TBE-OP-8151. Fixed-point property, not aspherical, not fully normal. -/
theorem op8151 : Curated100Frontier8151 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, h.asph, fun hf ↦ h.normal hf.1.normalSpace⟩

/-- TBE-OP-8246. Fixed-point property, not regular, fundamental group with torsion. -/
theorem op8246 : Curated100Frontier8246 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, h.regular, h.torsion⟩

/-- TBE-OP-8249. Fixed-point property, not aspherical, not regular. -/
theorem op8249 : Curated100Frontier8249 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, h.asph, h.regular⟩

/-- TBE-OP-8255. Fixed-point property, not functionally Hausdorff, fundamental group with
torsion. -/
theorem op8255 : Curated100Frontier8255 := by
  exact ⟨S, inferInstance, sierpinski_fixed,
    fun _ ↦ sierpinski_not_t1 inferInstance, not_torsionFree_prod ht⟩

/-- TBE-OP-8258. Fixed-point property, not aspherical, not functionally Hausdorff. -/
theorem op8258 : Curated100Frontier8258 := by
  exact ⟨S, inferInstance, sierpinski_fixed,
    not_aspherical_prod ha, fun _ ↦ sierpinski_not_t1 inferInstance⟩

/-- TBE-OP-8359. Fixed-point property, not T₁, fundamental group with torsion. -/
theorem op8359 : Curated100Frontier8359 := by
  exact ⟨S, inferInstance, sierpinski_fixed, sierpinski_not_t1, not_torsionFree_prod ht⟩

/-- TBE-OP-8363. Fixed-point property, not aspherical, not T₁. -/
theorem op8363 : Curated100Frontier8363 := by
  exact ⟨S, inferInstance, sierpinski_fixed, not_aspherical_prod ha, sierpinski_not_t1⟩

/-- TBE-OP-8370. Fixed-point property, fundamental group with torsion, nonunique sequential
limits. -/
theorem op8370 : Curated100Frontier8370 := by
  exact ⟨S, inferInstance, sierpinski_fixed, not_torsionFree_prod ht, sierpinski_not_unique⟩

/-- TBE-OP-8372. Fixed-point property, not aspherical, nonunique sequential limits. -/
theorem op8372 : Curated100Frontier8372 := by
  exact ⟨S, inferInstance, sierpinski_fixed, not_aspherical_prod ha, sierpinski_not_unique⟩

/-- TBE-OP-8574. Fixed-point property, not submetrizable, fundamental group with torsion. -/
theorem op8574 : Curated100Frontier8574 := by
  exact ⟨S, inferInstance, sierpinski_fixed,
    fun _ ↦ sierpinski_not_t1 inferInstance, not_torsionFree_prod ht⟩

/-- TBE-OP-8578. Fixed-point property, not aspherical, not submetrizable. -/
theorem op8578 : Curated100Frontier8578 := by
  exact ⟨S, inferInstance, sierpinski_fixed,
    not_aspherical_prod ha, fun _ ↦ sierpinski_not_t1 inferInstance⟩

/-- TBE-OP-8579. Fixed-point property, not aspherical, not compact. -/
theorem op8579 : Curated100Frontier8579 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, h.asph, h.compact⟩

/-- TBE-OP-8583. Fixed-point property, not compact, fundamental group with torsion. -/
theorem op8583 : Curated100Frontier8583 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, h.compact, h.torsion⟩

/-- TBE-OP-8701. Contains a copy of $\beta\mathbb{N}$, fixed-point property, fundamental group
with torsion. -/
theorem op8701 : Curated100Frontier8701 := by
  exact ⟨B, inferInstance, beta_contains, beta_fixed, not_torsionFree_prod ht⟩

/-- TBE-OP-8704. Contains a copy of $\beta\mathbb{N}$, fixed-point property, not aspherical. -/
theorem op8704 : Curated100Frontier8704 := by
  exact ⟨B, inferInstance, beta_contains, beta_fixed, not_aspherical_prod ha⟩

/-- TBE-OP-8752. Fixed-point property, not aspherical, not countably paracompact. -/
theorem op8752 : Curated100Frontier8752 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, h.asph, fun _ ↦ h.countMeta inferInstance⟩

/-- TBE-OP-8756. Fixed-point property, not countably paracompact, fundamental group with
torsion. -/
theorem op8756 : Curated100Frontier8756 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, fun _ ↦ h.countMeta inferInstance, h.torsion⟩

/-- TBE-OP-8857. Fixed-point property, not paracompact, fundamental group with torsion. -/
theorem op8857 : Curated100Frontier8857 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, fun _ ↦ h.countMeta inferInstance, h.torsion⟩

/-- TBE-OP-8861. Fixed-point property, not aspherical, not paracompact. -/
theorem op8861 : Curated100Frontier8861 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, h.asph, fun _ ↦ h.countMeta inferInstance⟩

/-- TBE-OP-8979. Fixed-point property, not aspherical, not countably metacompact. -/
theorem op8979 : Curated100Frontier8979 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, h.asph, h.countMeta⟩

/-- TBE-OP-8988. Fixed-point property, not countably metacompact, fundamental group with
torsion. -/
theorem op8988 : Curated100Frontier8988 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, h.countMeta, h.torsion⟩

/-- TBE-OP-8999. Fixed-point property, not realcompact, fundamental group with torsion. -/
theorem op8999 : Curated100Frontier8999 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, fun _ ↦ h.regular inferInstance, h.torsion⟩

/-- TBE-OP-9000. Fixed-point property, not second countable, fundamental group with torsion. -/
theorem op9000 : Curated100Frontier9000 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, fun _ ↦ h.not_first inferInstance, h.torsion⟩

/-- TBE-OP-9004. Fixed-point property, not aspherical, not realcompact. -/
theorem op9004 : Curated100Frontier9004 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, h.asph, fun _ ↦ h.regular inferInstance⟩

/-- TBE-OP-9005. Fixed-point property, not aspherical, not second countable. -/
theorem op9005 : Curated100Frontier9005 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, h.asph, fun _ ↦ h.not_first inferInstance⟩

/-- TBE-OP-9033. Fixed-point property, not metacompact, fundamental group with torsion. -/
theorem op9033 : Curated100Frontier9033 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, fun _ ↦ h.countMeta inferInstance, h.torsion⟩

/-- TBE-OP-9037. Fixed-point property, not aspherical, not metacompact. -/
theorem op9037 : Curated100Frontier9037 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, h.asph, fun _ ↦ h.countMeta inferInstance⟩

/-- TBE-OP-9038. Fixed-point property, not aspherical, uncountable tightness. -/
theorem op9038 : Curated100Frontier9038 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, h.asph, h.tight⟩

/-- TBE-OP-9041. Fixed-point property, uncountable tightness, fundamental group with torsion.
-/
theorem op9041 : Curated100Frontier9041 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, h.tight, h.torsion⟩

/-- TBE-OP-9102. Fixed-point property, not sequential, fundamental group with torsion. -/
theorem op9102 : Curated100Frontier9102 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, h.sequential, h.torsion⟩

/-- TBE-OP-9105. Fixed-point property, not aspherical, not sequential. -/
theorem op9105 : Curated100Frontier9105 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, h.asph, h.sequential⟩

/-- TBE-OP-9151. Fixed-point property, not Fréchet–Urysohn, fundamental group with torsion. -/
theorem op9151 : Curated100Frontier9151 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, h.not_frechet, h.torsion⟩

/-- TBE-OP-9158. Fixed-point property, not aspherical, not Fréchet–Urysohn. -/
theorem op9158 : Curated100Frontier9158 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, h.asph, h.not_frechet⟩

/-- TBE-OP-9331. Fixed-point property, no σ-locally finite base, fundamental group with
torsion. -/
theorem op9331 : Curated100Frontier9331 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, fun _ ↦ h.not_first inferInstance, h.torsion⟩

/-- TBE-OP-9342. Fixed-point property, not aspherical, no σ-locally finite base. -/
theorem op9342 : Curated100Frontier9342 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, h.asph, fun _ ↦ h.not_first inferInstance⟩

/-- TBE-OP-9399. Fixed-point property, not fully T₄, fundamental group with torsion. -/
theorem op9399 : Curated100Frontier9399 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, fun _ ↦ h.normal inferInstance, h.torsion⟩

/-- TBE-OP-9432. Fixed-point property, not aspherical, not fully T₄. -/
theorem op9432 : Curated100Frontier9432 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, h.asph, fun _ ↦ h.normal inferInstance⟩

/-- TBE-OP-9433. Fixed-point property, not aspherical, not first countable. -/
theorem op9433 : Curated100Frontier9433 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, h.asph, h.not_first⟩

/-- TBE-OP-9452. Fixed-point property, not first countable, fundamental group with torsion. -/
theorem op9452 : Curated100Frontier9452 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, h.not_first, h.torsion⟩

/-- TBE-OP-9490. Fixed-point property, not semiregular, fundamental group with torsion. -/
theorem op9490 : Curated100Frontier9490 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, h.semi, h.torsion⟩

/-- TBE-OP-9495. Fixed-point property, not aspherical, not semiregular. -/
theorem op9495 : Curated100Frontier9495 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, h.asph, h.semi⟩

/-- TBE-OP-9560. Fixed-point property, not radial, fundamental group with torsion. -/
theorem op9560 : Curated100Frontier9560 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, h.radial, h.torsion⟩

/-- TBE-OP-9574. Fixed-point property, not aspherical, not radial. -/
theorem op9574 : Curated100Frontier9574 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, h.asph, h.radial⟩

/-- TBE-OP-9646. Fixed-point property, not hereditarily paracompact, fundamental group with
torsion. -/
theorem op9646 : Curated100Frontier9646 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, h.not_hereditarilyParacompact, h.torsion⟩

/-- TBE-OP-9657. Fixed-point property, not aspherical, not hereditarily paracompact. -/
theorem op9657 : Curated100Frontier9657 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, h.asph, h.not_hereditarilyParacompact⟩

/-- TBE-OP-9702. Fixed-point property, not aspherical, not countably compact. -/
theorem op9702 : Curated100Frontier9702 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, h.asph, h.not_countablyCompact⟩

/-- TBE-OP-9720. Fixed-point property, not countably compact, fundamental group with torsion.
-/
theorem op9720 : Curated100Frontier9720 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, h.not_countablyCompact, h.torsion⟩

/-- TBE-OP-9795. Fixed-point property, not Lindelöf, fundamental group with torsion. -/
theorem op9795 : Curated100Frontier9795 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, h.lindelof, h.torsion⟩

/-- TBE-OP-9796. Fixed-point property, not normal, fundamental group with torsion. -/
theorem op9796 : Curated100Frontier9796 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, h.normal, h.torsion⟩

/-- TBE-OP-9806. Fixed-point property, not aspherical, not Lindelöf. -/
theorem op9806 : Curated100Frontier9806 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, h.asph, h.lindelof⟩

/-- TBE-OP-9807. Fixed-point property, not aspherical, not normal. -/
theorem op9807 : Curated100Frontier9807 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, h.asph, h.normal⟩

/-- TBE-OP-9913. Fixed-point property, not aspherical, not completely normal. -/
theorem op9913 : Curated100Frontier9913 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, h.asph, fun _ ↦ h.normal inferInstance⟩

/-- TBE-OP-9917. Fixed-point property, not completely normal, fundamental group with torsion.
-/
theorem op9917 : Curated100Frontier9917 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, fun _ ↦ h.normal inferInstance, h.torsion⟩

/-- TBE-OP-9978. Fixed-point property, fundamental group with torsion, not weakly locally
compact. -/
theorem op9978 : Curated100Frontier9978 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, h.torsion, h.weak⟩

/-- TBE-OP-9987. Fixed-point property, not aspherical, not weakly locally compact. -/
theorem op9987 : Curated100Frontier9987 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, h.asph, h.weak⟩

/-- TBE-OP-10022. Fixed-point property, not hereditarily separable, fundamental group with
torsion. -/
theorem op10022 : Curated100Frontier10022 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, h.not_hereditarilySeparable, h.torsion⟩

/-- TBE-OP-10024. Fixed-point property, not σ-compact, fundamental group with torsion. -/
theorem op10024 : Curated100Frontier10024 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, fun _ ↦ h.lindelof inferInstance, h.torsion⟩

/-- TBE-OP-10036. Fixed-point property, not aspherical, not hereditarily separable. -/
theorem op10036 : Curated100Frontier10036 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, h.asph, h.not_hereditarilySeparable⟩

/-- TBE-OP-10037. Fixed-point property, not aspherical, not σ-compact. -/
theorem op10037 : Curated100Frontier10037 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, h.asph, fun _ ↦ h.lindelof inferInstance⟩

/-- TBE-OP-10089. Fixed-point property, not σ-locally compact, fundamental group with torsion.
-/
theorem op10089 : Curated100Frontier10089 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, fun hc ↦ h.weak hc.2, h.torsion⟩

/-- TBE-OP-10117. Fixed-point property, not aspherical, not σ-locally compact. -/
theorem op10117 : Curated100Frontier10117 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, h.asph, fun hc ↦ h.weak hc.2⟩

/-- TBE-OP-10220. Fixed-point property, not limit point compact, fundamental group with
torsion. -/
theorem op10220 : Curated100Frontier10220 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, h.not_limitPointCompact, h.torsion⟩

/-- TBE-OP-10225. Fixed-point property, not sequentially compact, fundamental group with
torsion. -/
theorem op10225 : Curated100Frontier10225 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, fun _ ↦ h.not_countablyCompact inferInstance, h.torsion⟩

/-- TBE-OP-10231. Fixed-point property, not aspherical, not limit point compact. -/
theorem op10231 : Curated100Frontier10231 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, h.asph, h.not_limitPointCompact⟩

/-- TBE-OP-10233. Fixed-point property, not aspherical, not sequentially compact. -/
theorem op10233 : Curated100Frontier10233 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, h.asph, fun _ ↦ h.not_countablyCompact inferInstance⟩

/-- TBE-OP-10234. Fixed-point property, not aspherical, uncountably many disjoint nonempty
opens. -/
theorem op10234 : Curated100Frontier10234 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, h.asph, h.ccc⟩

/-- TBE-OP-10247. Fixed-point property, uncountably many disjoint nonempty opens, fundamental
group with torsion. -/
theorem op10247 : Curated100Frontier10247 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, h.ccc, h.torsion⟩

/-- TBE-OP-10317. Fixed-point property, not hereditarily Lindelöf, fundamental group with
torsion. -/
theorem op10317 : Curated100Frontier10317 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, fun _ ↦ h.lindelof inferInstance, h.torsion⟩

/-- TBE-OP-10318. Fixed-point property, not locally arc connected, fundamental group with
torsion. -/
theorem op10318 : Curated100Frontier10318 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, fun _ ↦ h.localConn inferInstance, h.torsion⟩

/-- TBE-OP-10319. Fixed-point property, not locally relatively compact, fundamental group with
torsion. -/
theorem op10319 : Curated100Frontier10319 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, fun _ ↦ h.weak inferInstance, h.torsion⟩

/-- TBE-OP-10349. Fixed-point property, not aspherical, not hereditarily Lindelöf. -/
theorem op10349 : Curated100Frontier10349 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, h.asph, fun _ ↦ h.lindelof inferInstance⟩

/-- TBE-OP-10350. Fixed-point property, not aspherical, not locally arc connected. -/
theorem op10350 : Curated100Frontier10350 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, h.asph, fun _ ↦ h.localConn inferInstance⟩

/-- TBE-OP-10351. Fixed-point property, not aspherical, not locally relatively compact. -/
theorem op10351 : Curated100Frontier10351 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, h.asph, fun _ ↦ h.weak inferInstance⟩

/-- TBE-OP-10352. Fixed-point property, not aspherical, not Baire. -/
theorem op10352 : Curated100Frontier10352 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, h.asph, h.not_baire⟩

/-- TBE-OP-10356. Fixed-point property, not Baire, fundamental group with torsion. -/
theorem op10356 : Curated100Frontier10356 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, h.not_baire, h.torsion⟩

/-- TBE-OP-10439. Fixed-point property, not path connected, fundamental group with torsion. -/
theorem op10439 : Curated100Frontier10439 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, h.path, h.torsion⟩

/-- TBE-OP-10440. Fixed-point property, meagre, fundamental group with torsion. -/
theorem op10440 : Curated100Frontier10440 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, fun hn ↦ hn h.meagre, h.torsion⟩

/-- TBE-OP-10449. Fixed-point property, not aspherical, not path connected. -/
theorem op10449 : Curated100Frontier10449 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, h.asph, h.path⟩

/-- TBE-OP-10450. Fixed-point property, not aspherical, meagre. -/
theorem op10450 : Curated100Frontier10450 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, h.asph, fun hn ↦ hn h.meagre⟩

/-- TBE-OP-10482. Fixed-point property, not locally compact, fundamental group with torsion. -/
theorem op10482 : Curated100Frontier10482 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, fun _ ↦ h.weak inferInstance, h.torsion⟩

/-- TBE-OP-10483. Fixed-point property, not locally path connected, fundamental group with
torsion. -/
theorem op10483 : Curated100Frontier10483 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, fun _ ↦ h.localConn inferInstance, h.torsion⟩

/-- TBE-OP-10491. Fixed-point property, not aspherical, not locally compact. -/
theorem op10491 : Curated100Frontier10491 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, h.asph, fun _ ↦ h.weak inferInstance⟩

/-- TBE-OP-10492. Fixed-point property, not aspherical, not locally path connected. -/
theorem op10492 : Curated100Frontier10492 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, h.asph, fun _ ↦ h.localConn inferInstance⟩

/-- TBE-OP-10590. Fixed-point property, not locally connected, fundamental group with torsion.
-/
theorem op10590 : Curated100Frontier10590 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, h.localConn, h.torsion⟩

/-- TBE-OP-10611. Fixed-point property, not aspherical, not locally connected. -/
theorem op10611 : Curated100Frontier10611 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, h.asph, h.localConn⟩

/-- TBE-OP-10612. Fixed-point property, not aspherical, cardinality above $2^{\mathfrak{c}}$.
-/
theorem op10612 : Curated100Frontier10612 := by
  exact ⟨S, inferInstance, sierpinski_fixed, not_aspherical_prod ha, large⟩

/-- TBE-OP-10613. Fixed-point property, not aspherical, not core-compact. -/
theorem op10613 : Curated100Frontier10613 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, h.asph, h.not_coreCompact⟩

/-- TBE-OP-10621. Fixed-point property, cardinality above $2^{\mathfrak{c}}$, fundamental group
with torsion. -/
theorem op10621 : Curated100Frontier10621 := by
  exact ⟨S, inferInstance, sierpinski_fixed, large, not_torsionFree_prod ht⟩

/-- TBE-OP-10631. Fixed-point property, not core-compact, fundamental group with torsion. -/
theorem op10631 : Curated100Frontier10631 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, h.not_coreCompact, h.torsion⟩

/-- TBE-OP-10674. Fixed-point property, not separable, fundamental group with torsion. -/
theorem op10674 : Curated100Frontier10674 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, h.not_separable, h.torsion⟩

/-- TBE-OP-10681. Fixed-point property, not aspherical, not separable. -/
theorem op10681 : Curated100Frontier10681 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, h.asph, h.not_separable⟩

/-- TBE-OP-10768. Fixed-point property, not aspherical, cardinality different from
$\mathfrak{c}$. -/
theorem op10768 : Curated100Frontier10768 := by
  exact ⟨S, inferInstance, sierpinski_fixed, not_aspherical_prod ha, not_continuum⟩

/-- TBE-OP-10773. Fixed-point property, cardinality different from $\mathfrak{c}$, fundamental
group with torsion. -/
theorem op10773 : Curated100Frontier10773 := by
  exact ⟨S, inferInstance, sierpinski_fixed, not_continuum, not_torsionFree_prod ht⟩

/-- TBE-OP-10851. Fixed-point property, fundamental group with torsion, weight above
$\mathfrak{c}$. -/
theorem op10851 : Curated100Frontier10851 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, h.torsion, h.weight⟩

/-- TBE-OP-10871. Fixed-point property, not arc connected, fundamental group with torsion. -/
theorem op10871 : Curated100Frontier10871 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, fun _ ↦ h.path inferInstance, h.torsion⟩

/-- TBE-OP-10872. Fixed-point property, not arc connected, not aspherical. -/
theorem op10872 : Curated100Frontier10872 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, fun _ ↦ h.path inferInstance, h.asph⟩

/-- TBE-OP-10873. Fixed-point property, not aspherical, weight above $\mathfrak{c}$. -/
theorem op10873 : Curated100Frontier10873 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, h.asph, h.weight⟩

/-- TBE-OP-11116. Fixed-point property, not homogeneous, fundamental group with torsion. -/
theorem op11116 : Curated100Frontier11116 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, h.homogeneous, h.torsion⟩

/-- TBE-OP-11131. Fixed-point property, not aspherical, not homogeneous. -/
theorem op11131 : Curated100Frontier11131 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, h.asph, h.homogeneous⟩

end TopologyByExample.OpenProblems.Solutions.FixedPointProducts

end

end _Consolidated_002

-- Source: TbeOp11109.lean
section _Consolidated_003

/-!
# A contractible Corson compact space without the fixed-point property (TBE-OP-11109)

The solution of TBE-OP-5386 gives a compact, contractible, separable, completely metrizable space
(Kinoshita's continuum) failing the fixed-point property. Every compact metrizable separable space
is Eberlein compact, hence Corson compact.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp11109

/-- TBE-OP-11109 has a positive answer: Kinoshita's continuum is contractible and Corson compact
and fails the fixed-point property. -/
theorem curated100Frontier11109 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier11109 := by
  obtain ⟨X, _, hc, hm, hcon, hfp, hsep⟩ :=
    TopologyByExample.OpenProblems.Solutions.TbeOp5386.solution
  let := TopologicalSpace.upgradeIsCompletelyMetrizable X
  exact ⟨X, inferInstance, hcon, CompactHausdorff.eberleinCompact_corsonCompact
    (h := CompactHausdorff.compact_metrizable_eberleinCompact), hfp⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp11109

end

end _Consolidated_003

-- Source: TbeOp5037.lean
section _Consolidated_004

/-!
# TBE-OP-5037: a uniquely homogeneous space with uncountable, non-torsion homeomorphism group

We prove the homeomorphism-groups frontier row
`FrontierMined.HomeomorphismGroupsRowMUA3x024NotCountableHomeomorphismGroupAndNotTorsionHDF11B9`.
The witness is the library's real layered space `Spaces.RealLayeredSpace.X`: it is $T_0$, uniquely
homogeneous and has an uncountable homeomorphism group (library facts), and its homeomorphism
group is not torsion (`TbeOp5713.disproved`).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5037

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined

/-- TBE-OP-5037 holds, witnessed by the real layered space. -/
theorem proved :
    HomeomorphismGroupsRowMUA3x024NotCountableHomeomorphismGroupAndNotTorsionHDF11B9 :=
  ⟨Spaces.RealLayeredSpace.X, inferInstance,
    Spaces.RealLayeredSpace.not_countableHomeomorphismGroup, Spaces.RealLayeredSpace.t0Space,
    TbeOp5713.disproved, Spaces.RealLayeredSpace.unique⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5037

end

end _Consolidated_004

-- Source: TbeOp5048.lean
section _Consolidated_005

/-!
# TBE-OP-5048: a T₁ non-metrizable, non-SLH space with uncountable homeomorphism group

We prove the homeomorphism-groups frontier row
`FrontierMined.HomeomorphismGroupsRowMUA4x035NotCountableHomeomorphismGroupAndNotStronglH3810D5`,
witnessed by the K-topology `KTopology` (the real line with the topology generated by the usual
open sets and the complement of `K = {1/n}`). It is Hausdorff and not regular (library facts),
hence not metrizable.
Its homeomorphism group is uncountable (`TbeOp5646.disproved`). It is not strongly locally
homogeneous: a strongly locally homogeneous connected T₁ space that is not totally path
disconnected is path connected (a library theorem), and the K-topology is connected, not totally
path disconnected and not path connected (library facts).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5048

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined

/-- TBE-OP-5048 holds, witnessed by the K-topology. -/
theorem proved :
    HomeomorphismGroupsRowMUA4x035NotCountableHomeomorphismGroupAndNotStronglH3810D5 := by
  have : PreconnectedSpace KTopology := KTopology.preconnectedSpace
  refine ⟨KTopology, inferInstance, TbeOp5646.disproved,
    fun _ ↦ KTopology.not_regularSpace inferInstance, fun _ ↦ ?_, inferInstance, inferInstance⟩
  exact KTopology.not_pathPreconnectedSpace
    (HomeoGroups.slh_t1_connected_not_totallyPathDisconnected_pathPreconnected
      KTopology.not_totallyPathDisconnectedSpace)

end TopologyByExample.OpenProblems.Solutions.TbeOp5048

end

end _Consolidated_005

-- Source: TbeOp5074.lean
section _Consolidated_006

/-!
# TBE-OP-5074: bihomogeneous, not compact-open homeomorphism group, not strongly 2-homogeneous

We prove
`HomeomorphismGroupsRowMUA3x061NotCompactOpenHomeoGroupAndBihomogeneousAndHBB2BE5`.
The witness is `RealDirectSum ⊕ RealDirectSum`. Since `RealDirectSum` is strongly 2-homogeneous
(`TbeOp5709.proved`), it is bihomogeneous, so its self-sum is bihomogeneous. It is connected and
nontrivial, so its self-sum is not strongly 2-homogeneous; and its homeomorphism group is not
compact-open topological, which reflects to the self-sum. A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5074

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Sweep30DHomeo

/-- TBE-OP-5074 holds, witnessed by `RealDirectSum ⊕ RealDirectSum`. -/
theorem proved :
    HomeomorphismGroupsRowMUA3x061NotCompactOpenHomeoGroupAndBihomogeneousAndHBB2BE5 :=
  have : StronglyTwoHomogeneousSpace RealDirectSum := TbeOp5709.proved
  have : BihomogeneousSpace RealDirectSum := HomeoGroups.stronglyTwoHomogeneous_bihomogeneous
  have : PreconnectedSpace RealDirectSum := RealDirectSum.connectedSpace.toPreconnectedSpace
  have : Nontrivial RealDirectSum := RealDirectSum.nontrivial
  have : Nonempty RealDirectSum := RealDirectSum.nonempty
  ⟨RealDirectSum ⊕ RealDirectSum, inferInstance, bihomogeneous_sum_self,
    not_compactOpenHomeoGroup_sum_left RealDirectSum.not_compactOpenHomeoGroup,
    not_s2h_sum_of_connected_nontrivial, inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5074

end

end _Consolidated_006

-- Source: TbeOp5078.lean
section _Consolidated_007

/-!
# TBE-OP-5078: a connected strongly 2-homogeneous space, homeomorphism group not compact-open

We prove the homeomorphism-groups frontier row
`FrontierMined.HomeomorphismGroupsRowMUA4x065NotCompactOpenHomeoGroupAndStrongly2HomogenH9C1694`.
The witness is the countable direct sum `RealDirectSum` of real lines with the inductive-limit
topology: it is Hausdorff and contractible (hence connected), its homeomorphism group is not a
topological group in the compact-open topology (library facts), and it is strongly
2-homogeneous (`TbeOp5709.proved`).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5078

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined

/-- TBE-OP-5078 holds, witnessed by the countable direct sum of real lines. -/
theorem proved :
    HomeomorphismGroupsRowMUA4x065NotCompactOpenHomeoGroupAndStrongly2HomogenH9C1694 := by
  have : ContractibleSpace RealDirectSum := RealDirectSum.contractibleSpace
  exact ⟨RealDirectSum, inferInstance, RealDirectSum.not_compactOpenHomeoGroup, inferInstance,
    TbeOp5709.proved, inferInstance, inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5078

end

end _Consolidated_007

-- Source: TbeOp5103.lean
section _Consolidated_008

/-!
# TBE-OP-5103: a non-Hausdorff space without open orbits, fixed points or abelian homeomorphisms

We prove the homeomorphism-groups frontier row
`FrontierMined.HomeomorphismGroupsRowMUA4x090NotAbelianHomeomorphismGroupAndNotOpenOrbitH537D2E`.
The witness is `ℕ × Prop`, a countable sum of Sierpiński spaces. It is $T_0$ and not Hausdorff
(the Sierpiński factor is not $T_1$), it does not have open orbits (`TbeOp5590.disproved`), and
by library theorems an abelian homeomorphism group, or the homeomorphism fixed-point property, of
the product would pass to the discrete factor `ℕ`, where both fail (a discrete space with abelian
homeomorphism group is finite; one with the fixed-point property has at most one point).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5103

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined

/-- TBE-OP-5103 holds, witnessed by `ℕ × Prop`. -/
theorem proved :
    HomeomorphismGroupsRowMUA4x090NotAbelianHomeomorphismGroupAndNotOpenOrbitH537D2E := by
  refine ⟨ℕ × Prop, inferInstance, fun _ ↦ ?_, fun _ ↦ ?_, TbeOp5590.disproved, inferInstance,
    fun h ↦ ?_⟩
  · have : AbelianHomeomorphismGroup ℕ := (HomeoGroups.prod_abelian_reflects (X := ℕ) (Y := Prop)).1
    have : Finite ℕ := HomeoGroups.discrete_abelianHomeo_finite
    exact not_finite ℕ
  · have : HomeomorphismFixedPointProperty ℕ :=
      (HomeoGroups.prod_hfpp_reflects (X := ℕ) (Y := Prop)).1
    have : Subsingleton ℕ := HomeoGroups.discrete_hfpp_subsingleton
    exact zero_ne_one (Subsingleton.elim (0 : ℕ) 1)
  · exact Sierpinski.not_t1Space (t2Space_prod_iff.1 h).2.t1Space

end TopologyByExample.OpenProblems.Solutions.TbeOp5103

end

end _Consolidated_008
