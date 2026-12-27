/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CubeBeta.Layers.MarkedTransfer
public import TopologyByExample.Spaces.CubeBeta.Layers.CoherentExample
public import TopologyByExample.Spaces.CubeBeta.Layers.FiveExample

/-!
# Two marked layered spaces

Marking removes the isolated points and prohibits an H-space structure.
It also gives compact spaces with the stated covering and dimension
properties. The obstruction to coherence persists in one example, while
the coherent example still has infinitely many orbits.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Filter Set Topology Function Cardinal

namespace TopologyByExample.CubeBeta.Layers

open CWComplexes Cardinals

/-- Common properties of the marked examples. -/
structure MarkedProfile (X : Type) [TopologicalSpace X] : Prop where
  /-- Connectedness. -/
  connected : ConnectedSpace X
  /-- A subspace homeomorphic to βℕ. -/
  beta : ContainsBetaNat X
  /-- Pseudoradiality. -/
  pseudo : RadialMore.Pseudo X
  /-- Arhangelʹskiĭ's fourth α-property. -/
  alpha : Alpha.Space .four X
  /-- Compactness. -/
  compact : CompactSpace X
  /-- The Baire property. -/
  baire : BaireSpace X
  /-- Cardinality at most two to the continuum. -/
  cardinal : #X ≤ 2 ^ 𝔠
  /-- Collectionwise Hausdorffness. -/
  collectionwise : CollectionwiseHausdorffSpace X
  /-- Countable dimension. -/
  countableDim : CountableDimensionalSpace X
  /-- Countable extent. -/
  extent : ∀ s : Set X, ¬s.Countable → ∃ x, AccPt x (𝓟 s)
  /-- Countable π-character. -/
  piCharacter : CountablePiCharacter X
  /-- Countable metacompactness. -/
  countablyMeta : CountablyMetacompactSpace X
  /-- Complementation of cozero sets. -/
  cozero : CozeroComplementedSpace X
  /-- Density at most the continuum. -/
  density : Cardinals.density X ≤ 𝔠
  /-- Finite covering dimension. -/
  dimension : FiniteDimensionalSpace X
  /-- Finitely generated fundamental group. -/
  fgFundamental : FinitelyGeneratedFundamentalGroupSpace X
  /-- Finitely generated homology. -/
  fgHomology : FinitelyGeneratedHomologySpace X
  /-- No multiplication with a homotopy unit. -/
  notHSpace : ¬AdmitsHSpaceStructure X
  /-- No isolated point. -/
  noIsolated : ¬HasIsolatedPoint X
  /-- Compact generation by compact Hausdorff test spaces. -/
  generated : CompactlyGeneratedSpace X
  /-- Local connectedness. -/
  locallyConnected : LocallyConnectedSpace X
  /-- The meta-Lindelöf property. -/
  metaLindelof : MetaLindelofSpace X
  /-- Pseudocompactness. -/
  pseudocompact : PseudocompactSpace X
  /-- Quasi-sobriety. -/
  quasiSober : QuasiSober X
  /-- Semilocal contractibility. -/
  semiContractible : LocalHomotopy.SemiContractible X
  /-- Semiregularity. -/
  semiregular : SemiregularSpace X
  /-- Torsion-free fundamental group. -/
  tfFundamental : TorsionFreeFundamentalGroupSpace X
  /-- Torsion-free homology. -/
  tfHomology : TorsionFreeHomologySpace X
  /-- Trivial first homology. -/
  firstHomology : TrivialFirstHomologySpace X
  /-- The weak Lindelöf property. -/
  weakLindelof : WeaklyLindelofSpace X
  /-- Weak local compactness. -/
  weakLocalCompact : WeaklyLocallyCompactSpace X
  /-- Weak local simple connectedness. -/
  weakLocalSimple : LocalHomotopy.WeakLocalSimple X

attribute [local instance] MarkedSheet.finite MarkedSheet.simplyConnected

theorem marked_profile {P : Setup} (hch : Cardinal.continuum.{0} = aleph 1)
    (hb : ContainsBetaNat P.T) : MarkedProfile (Marked (Space P)) := by
  have h := profile hch hb
  have : Nonempty P.T := by
    obtain ⟨f, _⟩ := hb.out
    exact ⟨f (pure 0)⟩
  have := h.t0
  have := h.quasiSober
  have := marked_simply (Space P)
  have : BaireSpace (OpenExtension (Space P)) := OpenExtension.baireSpace_iff.mpr h.baire
  have : CountableDimensionalSpace (OpenExtension (Space P)) :=
    OpenExtension.countableDimensional_iff.mpr h.countableDim
  have : CountableDimensionalSpace MarkedSheet.Space := countableDimensionalSpace_of_countable
  have : DimAtMostOneSpace (OpenExtension (Space P)) := PolishSpaces.dimAtMostOne_of_ultraconnected
  have : LocallyConnectedSpace (OpenExtension (Space P)) :=
    OpenExtension.locallyConnectedSpace_iff.mpr h.localConnected
  have : BSpace MarkedSheet.Space := bSpace_of_alexandrovDiscrete
  have : CSpace MarkedSheet.Space := cSpace_of_bSpace
  have : LocallyConnectedSpace MarkedSheet.Space := SatF.locallyConnectedSpace_of_cSpace
  have : StronglyConnectedSpace MarkedSheet.Space :=
    stronglyConnectedSpace_of_preconnectedSpace_of_countable
  have : BasicallyDisconnectedSpace (Marked (Space P)) := stronglyConnected_basicallyDisconnected
  have := OpenExtension.soberSpace_iff.mpr (sober_of_quasiSober (X := Space P))
  have : LocallyFiniteSpace MarkedSheet.Space := LocallyFiniteSpace.of_finite
  have : QuasiSober MarkedSheet.Space := LocallyFiniteSpace.quasiSober
  have := OpenExtension.semiregularSpace_iff.mpr ⟨h.semiregular, not_focal P⟩
  have := MarkedSheet.semiregular
  have ht : OrdinalTests (Marked (Space P)) :=
    (Leaves.ordinal_tests (Core.ordinal_tests hch)).extension.prod
  obtain ⟨m⟩ : Nonempty MarkedSheet.Space := inferInstance
  obtain ⟨_, hf⟩ := h.beta.out
  exact {
    connected := inferInstance
    beta := ⟨_, (isEmbedding_prodMkLeft m).comp (OpenExtension.isEmbedding_some.comp hf)⟩
    pseudo := ht.pseudo
    alpha := Alpha.four_prod_finite (Alpha.openExtension_iff.mpr h.alphaFour)
    compact := inferInstance
    baire := baireSpace_prod_of_finite_right
    cardinal := cardinalityAtMostTwoToContinuum_prod
      (GapTransfers.cardinalityAtMostTwoToContinuum_openExtension_iff.mpr h.cardinal)
      (mk_le_aleph0.trans (aleph0_le_continuum.trans (cantor _).le))
    collectionwise := .of_noClosedPoint (fun he ↦ MarkedSheet.not_hasClosedPoint
      (GapTransfers.hasClosedPoint_prod_iff.mp he).2)
    countableDim := PolishSpaces.prod_countableDimensional
    extent := countableExtent_of_lindelofSpace
    piCharacter := CountablePiCharacter.prod (CountablePiCharacter.openExtension.mpr h.pi)
      CountablePiCharacter.of_first
    countablyMeta := inferInstance
    cozero := basicallyDisconnected_cozeroComplemented
    density := (density_prod_le _ _).trans <| max_le (SmallDensity.openExtension.mpr h.density)
      (density_eq_aleph0_iff.mpr inferInstance |>.trans_le aleph0_le_continuum)
    dimension := finiteDimensionalSpace_prod_of_finite_right
      PolishSpaces.dimAtMostOne_finiteDimensional inferInstance
    fgFundamental := simplyConnected_finitelyGeneratedFundamentalGroup
    fgHomology := marked_fg_homology _
    notHSpace := marked_not_hSpace _
    noIsolated := fun he ↦ MarkedSheet.not_hasIsolatedPoint
      (PolishSpaces.prod_hasIsolatedPoint_iff.mp he).2
    generated := ht.generated
    locallyConnected := inferInstance
    metaLindelof := meta_of_metacompact
    pseudocompact := inferInstance
    quasiSober := quasiSober_prod
    semiContractible := marked_semilocally_contractible _
    semiregular := inferInstance
    tfFundamental := simplyConnected_torsionFreeFundamentalGroup
    tfHomology := marked_torsion_homology _
    firstHomology := simplyConnected_trivialFirstHomology
    weakLindelof := WeaklyLindelofSpace.of_lindelof
    weakLocalCompact := inferInstance
    weakLocalSimple := LocalHomotopy.weak_of_simple
  }

theorem marked_five (hch : Cardinal.continuum.{0} = aleph 1) :
    MarkedProfile (Marked FiveExample) ∧ ¬CoherentSpace (Marked FiveExample) ∧
      FinitelyManyOrbitsSpace (Marked FiveExample) := by
  obtain ⟨h, hn, _, ho⟩ := five_example hch
  have := h.t0
  exact ⟨marked_profile hch five_beta, mt marked_coherent_iff.mp hn, marked_orbits_iff.mpr ho⟩

theorem marked_coherent (hch : Cardinal.continuum.{0} = aleph 1) :
    MarkedProfile (Marked CoherentExample) ∧ CoherentSpace (Marked CoherentExample) ∧
      ¬FinitelyManyOrbitsSpace (Marked CoherentExample) := by
  obtain ⟨h, hc, ho⟩ := coherent_example hch
  have := h.t0
  exact ⟨marked_profile hch ⟨_, basic_embedding.toHomeomorph.isEmbedding⟩,
    marked_coherent_iff.mpr hc, mt marked_orbits_iff.mp ho⟩

end TopologyByExample.CubeBeta.Layers
