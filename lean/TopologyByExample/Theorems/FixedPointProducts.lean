/-
Copyright (c) 2026 David R. MacIver, Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Evgenii Pavlov
-/
module

public import Mathlib.Topology.Order
public import Mathlib.Topology.Order.UpperLowerSetTopology
public import Mathlib.Topology.ContinuousMap.T0Sierpinski
public import Mathlib.Order.FixedPoints
public import TopologyByExample.Theorems.ColumnRefinementProperties
public import TopologyByExample.Spaces.ColumnRefinement
public import TopologyByExample.Operators.Product
public import TopologyByExample.Theorems.CompactHausdorffOperatorTransfers
public import TopologyByExample.Theorems.CompactHausdorffTransfers
public import TopologyByExample.Theorems.AntiSequential
public import TopologyByExample.Theorems.Compactness
public import Mathlib.Topology.Separation.AlexandrovDiscrete
public import TopologyByExample.Theorems.CWComplexExclusions
public import TopologyByExample.Theorems.DomainTheoryLandmarks
public import Mathlib.Topology.Baire.BaireMeasurable
public import TopologyByExample.Theorems.Connectedness
public import TopologyByExample.Theorems.CWComplexProperties
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.KCSquare
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.PolishSpacesSphereRP2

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

/-- Existence of a space with `ProductProperties`, given non-asphericity and fundamental group
torsion of the real projective plane. -/
theorem product_properties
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

/-- Failure of regularity. -/
theorem regular : ¬RegularSpace A := fun _ ↦ h.semi inferInstance

/-- Failure of normality. -/
theorem normal : ¬NormalSpace A := by
  have := h.hausdorff
  exact fun _ ↦ h.regular inferInstance

/-- Failure of compactness. -/
theorem compact : ¬CompactSpace A := fun _ ↦ h.lindelof inferInstance

/-- Failure of the Baire property. -/
theorem not_baire : ¬BaireSpace A := by
  have := h.nonempty
  exact fun _ ↦ not_isMeagre_of_isOpen isOpen_univ univ_nonempty h.meagre

/-- Failure of separability. -/
theorem not_separable : ¬SeparableSpace A := by
  intro _
  apply h.ccc
  intro S ho hp
  exact hp.countable_of_isOpen (fun s hs ↦ (ho s hs).1) (fun s hs ↦ (ho s hs).2)

/-- Failure of hereditary separability. -/
theorem not_hereditarilySeparable : ¬HereditarilySeparableSpace A := by
  intro hs
  have := hs.out Set.univ
  exact h.not_separable ((Homeomorph.Set.univ A).surjective.denseRange.separableSpace
    (Homeomorph.Set.univ A).continuous)

/-- Failure of hereditary paracompactness. -/
theorem not_hereditarilyParacompact : ¬HereditarilyParacompactSpace A := by
  intro hp
  have := (Homeomorph.Set.univ A).paracompactSpace_iff.mp (hp.out Set.univ)
  exact h.countMeta inferInstance

/-- Failure of core-compactness. -/
theorem not_coreCompact : ¬CoreCompactSpace A := by
  intro hc
  have := h.hausdorff
  have : SoberSpace A := soberSpace_of_t2Space
  have : WellFilteredSpace A := wellFilteredSpace_of_soberSpace
  have : LocallyCompactSpace A := locallyCompactSpace_of_wellFiltered_of_coreCompact
  exact h.weak inferInstance

/-- Failure of countable compactness. -/
theorem not_countablyCompact : ¬CountablyCompactSpace A :=
  fun _ ↦ h.countMeta inferInstance

/-- Failure of limit-point compactness. -/
theorem not_limitPointCompact :
    ¬∀ s : Set A, s.Infinite → ∃ x, AccPt x (Filter.principal s) := by
  have := h.hausdorff
  exact fun hlim ↦ h.not_countablyCompact (countablyCompactSpace_of_limitPointCompact hlim)

/-- Failure of the Fréchet–Urysohn property. -/
theorem not_frechet : ¬FrechetUrysohnSpace A := fun _ ↦ h.sequential inferInstance

/-- Failure of first countability. -/
theorem not_first : ¬FirstCountableTopology A := fun _ ↦ h.not_frechet inferInstance

end ProductProperties

/-- Product of `ℝP²` with the Sierpiński power indexed by `Set (Set ℕ)`. -/
abbrev sierpinskiProduct := RealProjectivePlane × (Set (Set ℕ) → Prop)

/-- `sierpinskiProduct` has the fixed-point property. -/
theorem sierpinski_fixed : FixedPointProperty sierpinskiProduct := by
  have := RealProjectivePlane.t2Space
  exact fixedPoint_prod_sierpinski _ PolishSpaces.realProjectivePlane_fixedPointProperty

/-- `sierpinskiProduct` is not T₁. -/
theorem sierpinski_not_t1 : ¬T1Space sierpinskiProduct := by
  have := RealProjectivePlane.nonempty
  exact not_t1_prod_sierpinski _

/-- `sierpinskiProduct` does not have unique sequential limits. -/
theorem sierpinski_not_unique : ¬UniqueSequentialLimitsSpace sierpinskiProduct :=
  fun _ ↦ sierpinski_not_t1 t1Space_of_uniqueSequentialLimitsSpace

/-- `sierpinskiProduct` is not a KC-space. -/
theorem sierpinski_not_kc : ¬KCSpace sierpinskiProduct :=
  fun _ ↦ sierpinski_not_unique uniqueSequentialLimitsSpace_of_kcSpace

/-- `sierpinskiProduct` does not have a KC square. -/
theorem sierpinski_not_square : ¬KCSquare sierpinskiProduct :=
  fun _ ↦ sierpinski_not_kc kcSpace_of_kcSquare

/-- Cardinality of `sierpinskiProduct` exceeds `2 ^ 𝔠`. -/
theorem large : ¬ Cardinal.mk sierpinskiProduct ≤ 2 ^ Cardinal.continuum := by
  let x := Classical.choice RealProjectivePlane.nonempty
  let f : Set (Set (Set ℕ)) → sierpinskiProduct := fun t ↦ (x, fun b ↦ b ∈ t)
  have hi : Function.Injective f := by
    intro a b h
    exact Set.ext fun t ↦ Iff.of_eq (congrFun (congrArg Prod.snd h) t)
  have hle := Cardinal.mk_le_of_injective hi
  rw [Cardinal.mk_set, Cardinal.mk_set, Cardinal.mk_set, Cardinal.mk_nat, Cardinal.two_power_aleph0]
    at hle
  exact (lt_of_lt_of_le (Cardinal.cantor _) hle).not_ge

/-- Cardinality of `sierpinskiProduct` differs from `𝔠`. -/
theorem not_continuum : ¬ Cardinal.mk sierpinskiProduct = Cardinal.continuum :=
  fun h ↦ large (h.le.trans (Cardinal.cantor _).le)

/-- Product of `ℝP²` with the Sierpiński power indexed by opens of `Ultrafilter ℕ`. -/
abbrev betaNatProduct := RealProjectivePlane × (Opens (Ultrafilter ℕ) → Prop)

/-- `betaNatProduct` has the fixed-point property. -/
theorem beta_fixed : FixedPointProperty betaNatProduct := by
  have := RealProjectivePlane.t2Space
  exact fixedPoint_prod_sierpinski _ PolishSpaces.realProjectivePlane_fixedPointProperty

/-- `betaNatProduct` contains a copy of `βℕ`. -/
theorem beta_contains : ContainsBetaNat betaNatProduct := by
  let x := Classical.choice RealProjectivePlane.nonempty
  exact ⟨⟨_, (isEmbedding_prodMkRight x).comp (productOfMemOpens_isEmbedding (Ultrafilter ℕ))⟩⟩

end TopologyByExample.FixedPointProducts
