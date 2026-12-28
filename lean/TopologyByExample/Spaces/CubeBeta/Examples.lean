/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CubeBeta.Algebra
public import TopologyByExample.Spaces.CubeBeta.Cover
public import TopologyByExample.Spaces.CubeBeta.Transfer
public import TopologyByExample.Spaces.CubeBeta.Weight

/-!
# A nonpseudoradial example when 𝔰 < 𝔟

The two remaining tests have exact thresholds for this construction.
At the splitting number the marked space always fails pseudoradiality,
satisfies α₄ precisely below the bounding number, and contains βℕ
precisely when the splitting number is the continuum.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Filter Set Topology Function Cardinal

namespace TopologyByExample.CubeBeta

/-! ## The connected marked space and its properties

Apart from α₄, pseudoradiality and the existence of a copy of βℕ,
the properties in the proposed family follow uniformly. Three hypotheses
on the core then give an existence criterion.
-/

section

open CWComplexes

/-- Connectedness and the thirty properties of the product independent
of the three remaining tests on the core. -/
structure Background (X : Type) [TopologicalSpace X] : Prop where
  /-- Connected. -/
  connected : ConnectedSpace X
  /-- Baire. -/
  baire : BaireSpace X
  /-- Cardinality at most two to the continuum. -/
  cardinal : #X ≤ 2 ^ 𝔠
  /-- Coherent. -/
  coherent : CoherentSpace X
  /-- Collectionwise Hausdorff. -/
  collectionwise : CollectionwiseHausdorffSpace X
  /-- Inversion and composition are continuous. -/
  group : CompactOpenHomeoGroup X
  /-- Countable dimensional. -/
  countableDim : CountableDimensionalSpace X
  /-- Countable extent. -/
  extent : ∀ s : Set X, ¬s.Countable → ∃ x, AccPt x (𝓟 s)
  /-- Countable π-character. -/
  piCharacter : CountablePiCharacter X
  /-- Countably metacompact. -/
  countablyMeta : CountablyMetacompactSpace X
  /-- Cozero complemented. -/
  cozero : CozeroComplementedSpace X
  /-- Density at most the continuum. -/
  density : Cardinals.density X ≤ 𝔠
  /-- Finite covering dimension. -/
  dimension : FiniteDimensionalSpace X
  /-- Finitely generated fundamental group. -/
  fgFundamental : FinitelyGeneratedFundamentalGroupSpace X
  /-- Finitely generated homology. -/
  fgHomology : FinitelyGeneratedHomologySpace X
  /-- Finitely many homeomorphism orbits. -/
  orbits : FinitelyManyOrbitsSpace X
  /-- No H-space structure. -/
  notHSpace : ¬AdmitsHSpaceStructure X
  /-- No isolated point. -/
  noIsolated : ¬HasIsolatedPoint X
  /-- Compactly generated. -/
  generated : CompactlyGeneratedSpace X
  /-- Locally connected. -/
  locallyConnected : LocallyConnectedSpace X
  /-- Meta-Lindelöf. -/
  metaLindelof : MetaLindelofSpace X
  /-- Pseudocompact. -/
  pseudocompact : PseudocompactSpace X
  /-- Quasi-sober. -/
  quasiSober : QuasiSober X
  /-- Semilocally contractible. -/
  semiContractible : LocalHomotopy.SemiContractible X
  /-- Semiregular. -/
  semiregular : SemiregularSpace X
  /-- Torsion-free fundamental group. -/
  tfFundamental : TorsionFreeFundamentalGroupSpace X
  /-- Torsion-free homology. -/
  tfHomology : TorsionFreeHomologySpace X
  /-- Trivial first homology. -/
  firstHomology : TrivialFirstHomologySpace X
  /-- Weakly Lindelöf. -/
  weakLindelof : WeaklyLindelofSpace X
  /-- Weakly locally compact. -/
  weakLocalCompact : WeaklyLocallyCompactSpace X
  /-- Weakly locally simply connected. -/
  weakLocalSimple : LocalHomotopy.WeakLocalSimple X

/-- The required conjunction for the nonpseudoradial example. -/
def Profile (X : Type) [TopologicalSpace X] : Prop :=
  Background X ∧ Alpha.Space .four X ∧ ¬RadialMore.Pseudo X ∧ ¬ContainsBetaNat X

attribute [local instance] MarkedSheet.finite MarkedSheet.simplyConnected

variable {K L : Type} [TopologicalSpace K] [CompactSpace K] [Infinite L]
  (D : Diagram K L)

theorem background (h : #L ≤ 𝔠) (ho : Few D) : Background (Marked (Space D)) := by
  have := marked_simply (Space D)
  exact {
    connected := inferInstance
    baire := marked_baire D
    cardinal := marked_card D h
    coherent := marked_coherent D
    collectionwise := marked_collectionwise D MarkedSheet.not_hasClosedPoint
    group := marked_group D MarkedSheet.distinct
    countableDim := marked_countable_dimension D
    extent := countableExtent_of_lindelofSpace
    piCharacter := marked_pi D
    countablyMeta := inferInstance
    cozero := marked_cozero D
    density := marked_density D h
    dimension := marked_small_dimension D
    fgFundamental := simplyConnected_finitelyGeneratedFundamentalGroup
    fgHomology := marked_fg_homology _
    orbits := marked_orbits D ho
    notHSpace := marked_not_hSpace _
    noIsolated := fun he ↦ MarkedSheet.not_hasIsolatedPoint
      (PolishSpaces.prod_hasIsolatedPoint_iff.mp he).2
    generated := marked_generated D
    locallyConnected := marked_lc D
    metaLindelof := meta_of_metacompact
    pseudocompact := inferInstance
    quasiSober := marked_quasi D
    semiContractible := marked_semilocally_contractible _
    semiregular := marked_semi D MarkedSheet.semiregular
    tfFundamental := simplyConnected_torsionFreeFundamentalGroup
    tfHomology := marked_torsion_homology _
    firstHomology := simplyConnected_trivialFirstHomology
    weakLindelof := WeaklyLindelofSpace.of_lindelof
    weakLocalCompact := inferInstance
    weakLocalSimple := LocalHomotopy.weak_of_simple
  }

/-- It suffices to find a compact core with a small, symmetric, separating
family of clopens and the three indicated convergence and embedding properties. -/
theorem criterion (h : #L ≤ 𝔠) (ho : Few D) (ha : Alpha.Space .four K)
    (hp : ¬RadialMore.Pseudo K) (hb : ¬ContainsBetaNat K) : Profile (Marked (Space D)) :=
  ⟨background D h ho, (marked_alpha D).mpr ha, fun he ↦ hp (marked_pseudo D he),
    fun he ↦ hb ((beta_marked_iff D _).mp he)⟩

end

open CardinalCharacteristics

attribute [local instance] MarkedSheet.nonempty MarkedSheet.finite

/-- The example associated to a coordinate set. -/
abbrev Example (J : Type) := Marked (Space (cube J))

variable {J : Type}

/-- The profile at any size between the splitting number and the continuum. -/
theorem cube_profile (hs : splittingNumber ≤ #J) (hc : #J ≤ 𝔠) :
    Background (Example J) ∧ ¬RadialMore.Pseudo (Example J) ∧
    (Alpha.Space .four (Example J) ↔ #J < boundingNumber) ∧
    (ContainsBetaNat (Example J) ↔ 𝔠 ≤ #J) := by
  have : Infinite J := aleph0_le_mk_iff.mp (aleph0_lt_splittingNumber.le.trans hs)
  exact ⟨background (cube J) (labels_card_le aleph0_le_continuum hc) (cube_few J),
    fun h ↦ cube_not_pseudo hs (marked_pseudo (cube J) h),
    (marked_alpha (cube J)).trans (cube_alpha_four_iff J),
    (beta_marked_iff (cube J) _).trans (cube_beta_iff J)⟩

/-- For this construction the conjunction holds precisely below 𝔟. -/
theorem cube_profile_iff (hs : splittingNumber ≤ #J) :
    Profile (Example J) ↔ #J < boundingNumber := by
  have : Infinite J := aleph0_le_mk_iff.mp (aleph0_lt_splittingNumber.le.trans hs)
  refine ⟨fun h ↦ (cube_alpha_four_iff J).mp ((marked_alpha (cube J)).mp h.2.1), fun hb ↦ ?_⟩
  have hc := hb.trans_le boundingNumber_le_continuum
  obtain ⟨h, hp, ha, he⟩ := cube_profile hs hc.le
  exact ⟨h, ha.mpr hb, hp, fun h ↦ hc.not_ge (he.mp h)⟩

/-- Taking a splitting family as the index set realizes all thirty-three
conditions and connectedness when 𝔰 < 𝔟. -/
theorem exists_profile (h : splittingNumber < boundingNumber) :
    ∃ (X : Type) (_ : TopologicalSpace X), Profile X := by
  obtain ⟨S, _, hs⟩ := exists_splitting_cardinal_eq
  exact ⟨Example S, inferInstance, (cube_profile_iff hs.ge).mpr (hs.trans_lt h)⟩

end TopologyByExample.CubeBeta
