/-
Copyright (c) 2026 David R. MacIver, Evgenii Pavlov, Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Evgenii Pavlov, Lucas Wiman
-/
module

public import Mathlib.Analysis.SpecialFunctions.Complex.Arg
public import Mathlib.Analysis.SpecialFunctions.Complex.Circle
public import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
public import Mathlib.NumberTheory.Real.Irrational
public import Mathlib.Topology.Homotopy.Contractible
public import Mathlib.Topology.MetricSpace.Polish
public import Mathlib.Topology.Metrizable.Urysohn
public import Mathlib.Topology.TietzeExtension
public import TopologyByExample.OpenProblems.FrontierMined.Polish
public import TopologyByExample.Spaces.ClopenTransversalSeed
public import TopologyByExample.Spaces.CompleteQBranchingTree.Noncompact
public import TopologyByExample.Spaces.DyadicL2Group
public import TopologyByExample.Spaces.RSWPol
public import TopologyByExample.Theorems.Consolidated.Deep
public import TopologyByExample.Theorems.PolishSpacesClassic2
public import TopologyByExample.Theorems.PolishSpacesOperators2
public import TopologyByExample.Theorems.SolenoidProducts
import TopologyByExample.Spaces.CompleteQBranchingTree.FixedPoint
import TopologyByExample.Spaces.RigidCompactCombAttachment
import TopologyByExample.Theorems.SparseTwin045

/-!
# Consolidated module `TopologyByExample.OpenProblems.Resolved.FrontierMinedPolish`

Consolidated from 16 open-problem solution module(s).

This file was consolidated by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: DispersionSweep.lean
section _Consolidated_001

/-!
# Large dimension with a dispersion point, and punctiform squares

Following Lucas Wiman's solution of TBE-OP-4922, collapse the product of a clopen
transversal with a totally disconnected Polish space. The complement of the apex
still contains a copy of the second factor. For the Rubin–Schori–Walsh space this
alone rules out countable dimension. Squaring the resulting connected punctiform
space retains punctiformity while ruling out every countable dispersion set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.DispersionSweep

open PolishSpaces FrontierMined

open ClosedSetMetricCollapse in
private theorem embedInCollapse {Y Z : Type} [TopologicalSpace Y]
    [PolishSpace Y] [TotallyDisconnectedSpace Y] [TopologicalSpace Z] [PolishSpace Z]
    [TotallyDisconnectedSpace Z] (z : Z) {T : Set Y} (hT : IsClosed T)
    {b : Y} (hb : b ∉ T) (hit : ∀ U : Set Y, IsClopen U → U.Nonempty → (U ∩ T).Nonempty) :
    ∃ (X : Type) (_ : TopologicalSpace X), PolishSpace X ∧ HasDispersionPoint X ∧
      ∃ f : Z → X, IsEmbedding f := by
  let : MetricSpace Y := completelyMetrizableMetric Y
  let : CompleteSpace Y := complete_completelyMetrizableMetric Y
  let : MetricSpace Z := completelyMetrizableMetric Z
  let : CompleteSpace Z := complete_completelyMetrizableMetric Z
  let S : Set (Y × Z) := Prod.fst ⁻¹' T
  obtain ⟨t, -, ht⟩ := hit univ isClopen_univ ⟨b, trivial⟩
  have hS : S.Nonempty := ⟨(t, z), ht⟩
  have hc : IsClosed S := hT.preimage continuous_fst
  refine ⟨Space S, inferInstance, polishSpace S hS,
    hasDispersionPoint_of_transversal S hc hS ?_, ?_⟩
  · rintro U hU ⟨⟨y, w⟩, hy⟩
    have hw : Continuous (fun x : Y ↦ (x, w)) := continuous_id.prodMk continuous_const
    obtain ⟨a, ha, haT⟩ := hit _ (hU.preimage hw) ⟨y, hy⟩
    exact ⟨(a, w), ha, haT⟩
  · let f : Z → (Sᶜ : Set (Y × Z)) := fun w ↦ ⟨(b, w), hb⟩
    have hf : IsEmbedding f := IsEmbedding.subtypeVal.of_comp_iff.mp (isEmbedding_prodMkRight b)
    exact ⟨_, IsEmbedding.subtypeVal.comp ((punctureHomeomorph S hc hS).isEmbedding.comp hf)⟩

/-- Every nonempty totally disconnected Polish space embeds in a Polish space
with a dispersion point. -/
public theorem exists_embedding_dispersion {Z : Type} [TopologicalSpace Z] [PolishSpace Z]
    [TotallyDisconnectedSpace Z] [Nonempty Z] :
    ∃ (X : Type) (_ : TopologicalSpace X), PolishSpace X ∧ HasDispersionPoint X ∧
      ∃ f : Z → X, IsEmbedding f := by
  obtain ⟨z⟩ := ‹Nonempty Z›
  exact embedInCollapse z ClopenTransversalSeed.isCompact_transversal.isClosed
    ClopenTransversalSeed.boundary_notMem_transversal
    (fun _ ↦ ClopenTransversalSeed.clopen_meets_transversal)

private theorem large :
    ∃ (X : Type) (_ : TopologicalSpace X), PolishSpace X ∧ HasDispersionPoint X ∧
      ¬CountableDimensionalSpace X := by
  let := rswSpace_completelyMetrizable
  let := rswSpace_totallyDisconnected
  obtain ⟨z, -⟩ := rswSpace_hasIsolatedPoint.exists_isOpen_singleton
  let : Nonempty RSWSpace := ⟨z⟩
  obtain ⟨X, t, hp, hd, f, hf⟩ := exists_embedding_dispersion (Z := RSWSpace)
  exact ⟨X, t, hp, hd, fun _ ↦
    rswSpace_not_countableDimensional (countableDimensionalSpace_of_isEmbedding hf)⟩

variable {X : Type} [TopologicalSpace X]

private theorem notFinite [PolishSpace X] (h : ¬CountableDimensionalSpace X) :
    ¬FiniteDimensionalSpace X :=
  fun _ ↦ h finiteDimensional_secondCountable_regular_countableDimensional

private theorem noIsolated [T1Space X] [PreconnectedSpace X] (h : ¬CountableDimensionalSpace X) :
    ¬HasIsolatedPoint X := by
  intro hi
  have : Subsingleton X := connected_t1_hasIsolatedPoint_subsingleton
  exact h countableDimensional_of_subsingleton

private theorem punctiform [T2Space X] [BiconnectedSpace X] : PunctiformSpace X :=
  ⟨fun _ hc ↦ isTotallyDisconnected_of_isCompact_of_biconnectedSpace hc _ (Subset.rfl)⟩

private theorem notDisconnected [PreconnectedSpace X] (h : ¬CountableDimensionalSpace X) :
    ¬TotallyDisconnectedSpace X := by
  intro hd
  have : Subsingleton X := subsingleton_of_preconnected_totallyDisconnected
  exact h countableDimensional_of_subsingleton

public section

/-- TBE-OP-5367. A crowded infinite-dimensional example with a countable dispersion set. -/
theorem op5367 :
    PolishSpacesRowMUA3x012HasCountableDispersionSetAndNotHasIsolatedPointAndH32937D := by
  obtain ⟨X, t, hp, hd, h⟩ := large
  exact ⟨X, t, inferInstance, notFinite h, hasDispersionPoint_hasCountableDispersionSet,
    noIsolated h, inferInstance⟩

/-- TBE-OP-5384. The collapse is biconnected and infinite-dimensional. -/
theorem op5384 : PolishSpacesRowMUA2x031BiconnectedAndNotFiniteDimensional := by
  obtain ⟨X, t, hp, hd, h⟩ := large
  exact ⟨X, t, inferInstance, inferInstance, notFinite h, inferInstance⟩

/-- TBE-OP-5391. The biconnected collapse is not countable-dimensional. -/
theorem op5391 : PolishSpacesRowMUA2x038BiconnectedAndNotCountableDimensional := by
  obtain ⟨X, t, hp, hd, h⟩ := large
  exact ⟨X, t, inferInstance, inferInstance, h, inferInstance⟩

/-- TBE-OP-5402. The crowded collapse is not countable-dimensional. -/
theorem op5402 :
    PolishSpacesRowMUA3x050HasCountableDispersionSetAndNotHasIsolatedPointAndH619B8F := by
  obtain ⟨X, t, hp, hd, h⟩ := large
  exact ⟨X, t, inferInstance, h, hasDispersionPoint_hasCountableDispersionSet,
    noIsolated h, inferInstance⟩

/-- TBE-OP-5459. The punctiform square is connected but cannot be biconnected. -/
theorem op5459 : PolishSpacesRowMUA3x108ConnectedAndNotBiconnectedAndPunctiform := by
  obtain ⟨X, t, hp, hd, h⟩ := large
  have : Nontrivial X := not_subsingleton_iff_nontrivial.mp fun _ ↦
    h countableDimensional_of_subsingleton
  have : PunctiformSpace X := punctiform
  refine ⟨X × X, inferInstance, ?_, inferInstance, inferInstance, prod_punctiform, inferInstance⟩
  intro hb
  exact (subsingleton_or_subsingleton_of_biconnected_prod (X := X) (Y := X)).elim
    (not_subsingleton X) (not_subsingleton X)

/-- TBE-OP-5471. The collapse has a dispersion point and infinite dimension. -/
theorem op5471 : PolishSpacesRowMUA2x120HasDispersionPointAndNotFiniteDimensional := by
  obtain ⟨X, t, hp, hd, h⟩ := large
  exact ⟨X, t, inferInstance, notFinite h, hd, inferInstance⟩

/-- TBE-OP-5488. The collapse is totally path disconnected but not totally disconnected. -/
theorem op5488 :
    PolishSpacesRowMUA4x137TotallyPathDisconnectedAndNotTotallyDisconnectedAnHCD7A06 := by
  obtain ⟨X, t, hp, hd, h⟩ := large
  exact ⟨X, t, inferInstance, notFinite h, hasDispersionPoint_hasCountableDispersionSet,
    inferInstance, notDisconnected h, BiconnectedSpace.totallyPathDisconnectedSpace⟩

/-- TBE-OP-5495. A punctiform example with a countable dispersion set but no countable dimension. -/
theorem op5495 :
    PolishSpacesRowMUA4x144NotTotallySeparatedAndPunctiformAndHasCountableDisHE69F99 := by
  obtain ⟨X, t, hp, hd, h⟩ := large
  exact ⟨X, t, inferInstance, h, hasDispersionPoint_hasCountableDispersionSet, punctiform,
    inferInstance, fun _ ↦ notDisconnected h inferInstance⟩

/-- TBE-OP-5514. The punctiform square admits no countable dispersion set. -/
theorem op5514 : PolishSpacesRowMUA3x163ConnectedAndPunctiformAndNotHasCountableDispersionSet := by
  obtain ⟨X, t, hp, hd, h⟩ := large
  have : Nontrivial X := not_subsingleton_iff_nontrivial.mp fun _ ↦
    h countableDimensional_of_subsingleton
  have : PunctiformSpace X := punctiform
  exact ⟨X × X, inferInstance, inferInstance, inferInstance,
    prod_not_hasCountableDispersionSet_of_baire_noIsolatedPoint_not_td
      (noIsolated h) (notDisconnected h), prod_punctiform, inferInstance⟩

end

end TopologyByExample.OpenProblems.Solutions.DispersionSweep

end _Consolidated_001

-- Source: SumSweep.lean
section _Consolidated_002

/-!
# Distinguishing points in disjoint sums of Polish spaces

Three sums distinguish points by isolation, local compactness or the existence of a clopen
neighbourhood basis. In the last case, both summands are totally separated and nowhere locally
compact. Only one admits a clopen basis.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.SumSweep

open PolishSpaces FrontierMined

/-- A homogeneous sum with a nonempty zero-dimensional summand is zero-dimensional
on the other summand as well. Transport clopen neighbourhoods by homeomorphisms. -/
theorem zeroDimensional_of_homogeneous_sum {X Y : Type*} [TopologicalSpace X]
    [TopologicalSpace Y] [Nonempty Y] [ZeroDimensionalSpace Y] [HomogeneousSpace (X ⊕ Y)] :
    ZeroDimensionalSpace X := by
  obtain ⟨y⟩ := ‹Nonempty Y›
  rw [zeroDimensionalSpace_iff_isTopologicalBasis_isClopen]
  refine isTopologicalBasis_of_isOpen_of_nhds (fun _ ↦ IsClopen.isOpen) ?_
  intro x U hx hU
  obtain ⟨h, he⟩ := HomogeneousSpace.out (Sum.inl x : X ⊕ Y) (Sum.inr y)
  have hy : y ∈ Sum.inr ⁻¹' (h '' (Sum.inl '' U)) := ⟨_, mem_image_of_mem _ hx, he⟩
  obtain ⟨V, hV, hyV, hsub⟩ := isTopologicalBasis_isClopen.exists_subset_of_mem_open hy
    ((h.isOpenMap _ (isOpenMap_inl _ hU)).preimage continuous_inr)
  refine ⟨Sum.inl ⁻¹' (h ⁻¹' (Sum.inr '' V)),
    ((isClopen_image_inr hV).preimage h.continuous).preimage continuous_inl,
    ⟨y, hyV, he.symm⟩, ?_⟩
  rintro z ⟨w, hw, hwz⟩
  obtain ⟨_, ⟨a, ha, rfl⟩, heq⟩ := hsub hw
  exact Sum.inl_injective (h.injective (heq.trans hwz)) ▸ ha

private theorem seed_sum_not_homogeneous :
    ¬HomogeneousSpace (ClopenTransversalSeed.Space ⊕ Unit) := by
  have : HasIsolatedPoint Unit := ⟨(), isOpen_discrete _⟩
  exact sum_not_homogeneous_of_not_discrete_hasIsolatedPoint fun _ ↦
    ClopenTransversalSeed.not_totallySeparatedSpace inferInstance

/-- TBE-OP-5430. Adjoin an isolated point to the clopen transversal seed. -/
theorem op5430 :
    PolishSpacesRowMUA3x078TotallyDisconnectedAndNotTotallySeparatedAndNotHomHE4BAD9 :=
  ⟨ClopenTransversalSeed.Space ⊕ Unit, inferInstance, inferInstance, seed_sum_not_homogeneous,
    inferInstance, inferInstance, fun h ↦
      ClopenTransversalSeed.not_totallySeparatedSpace (totallySeparatedSpace_sum_iff.mp h).1⟩

/-- TBE-OP-5440. The same sum fails bihomogeneity. -/
theorem op5440 :
    PolishSpacesRowMUA3x088TotallyDisconnectedAndNotTotallySeparatedAndNotBihH2AB7AF := by
  obtain ⟨X, t, hc, hn, hs, hd, ht⟩ := op5430
  exact ⟨X, t, fun _ ↦ hn bihomogeneous_homogeneous, hc, hs, hd, ht⟩

private theorem erdos_baire_nowhere :
    NowhereLocallyCompactSpace (CompleteErdos ⊕ (ℕ → ℕ)) :=
  sum_nowhereLocallyCompact_iff.mpr ⟨completeErdos_nowhereLocallyCompact,
    piNat_nowhereLocallyCompact (fun _ ↦
      Infinite.not_finite (finite_of_compact_of_discrete (X := ℕ)))⟩

private theorem erdos_baire_not_homogeneous :
    ¬HomogeneousSpace (CompleteErdos ⊕ (ℕ → ℕ)) := fun _ ↦
  CompleteErdos.not_zeroDimensionalSpace (zeroDimensional_of_homogeneous_sum (Y := ℕ → ℕ))

/-- TBE-OP-5487. Complete Erdős space and Baire space differ in zero-dimensionality. -/
theorem op5487 :
    PolishSpacesRowMUA3x136TotallyDisconnectedAndNowhereLocallyCompactAndNotHH6D7F01 :=
  ⟨CompleteErdos ⊕ (ℕ → ℕ), inferInstance, inferInstance, erdos_baire_not_homogeneous,
    erdos_baire_nowhere, inferInstance, inferInstance⟩

/-- TBE-OP-5501. The same sum is totally separated. -/
theorem op5501 :
    PolishSpacesRowMUA3x150TotallySeparatedAndNowhereLocallyCompactAndNotBihoH31F8DB :=
  ⟨CompleteErdos ⊕ (ℕ → ℕ), inferInstance, fun _ ↦
    erdos_baire_not_homogeneous bihomogeneous_homogeneous, inferInstance,
    erdos_baire_nowhere, inferInstance, inferInstance⟩

private theorem cantor_erdos_no_isolated : ¬HasIsolatedPoint ((ℕ → Bool) ⊕ CompleteErdos) :=
  fun h ↦ (sum_hasIsolatedPoint_iff.mp h).elim piNat_not_hasIsolatedPoint
    completeErdos_not_hasIsolatedPoint

/-- TBE-OP-5489. The Cantor summand is compact open and the other has positive dimension. -/
theorem op5489 :
    PolishSpacesRowMUA4x138TotallyDisconnectedAndNotZeroDimensionalAndNotNowhHEB808C := by
  refine ⟨(ℕ → Bool) ⊕ CompleteErdos, inferInstance, inferInstance, cantor_erdos_no_isolated,
    ?_, inferInstance, inferInstance, fun h ↦
      CompleteErdos.not_zeroDimensionalSpace (zeroDimensionalSpace_sum_iff.mp h).2⟩
  intro h
  have := (sum_nowhereLocallyCompact_iff.mp h).1
  exact (locallyCompact_nowhereLocallyCompact_isEmpty (X := ℕ → Bool)).false (fun _ ↦ false)

/-- TBE-OP-5496. The summands differ in local compactness and an order would embed complete
Erdős space in the real line. -/
theorem op5496 :
    PolishSpacesRowMUA4x145TotallySeparatedAndNotHasIsolatedPointAndNotHomogeH471DCD := by
  have := completeErdos_nowhereLocallyCompact
  refine ⟨(ℕ → Bool) ⊕ CompleteErdos, inferInstance, inferInstance, cantor_erdos_no_isolated,
    sum_not_homogeneous_of_locallyCompact_nowhereLocallyCompact, ?_, inferInstance,
    inferInstance⟩
  intro h
  exact completeErdos_not_embeddableInRealLine (sum_embeddableInRealLine_iff.mp
    (secondCountable_linearlyOrderable_embeddableInRealLine h)).2

end TopologyByExample.OpenProblems.Solutions.SumSweep

end
end _Consolidated_002

-- Source: TbeOp4905.lean
section _Consolidated_003

/-!
# Solution wrapper for `TbeOp4905`

The space construction and property proofs live in
`TopologyByExample.Spaces.RigidCompactCombAttachment`.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4905

open TopologyByExample.Spaces.RigidCompactCombAttachment in
/-- A Polish space can be rigid and fail to be locally connected. -/
theorem proved : FrontierMined.PolishFrontierNotLocallyConnectedRigid := by
  obtain ⟨Y, t, _, hp, _, hr, hl⟩ := exists_rigid_compact_contractible_not_locallyConnected
  exact ⟨Y, t, inferInstance, inferInstance, hl, hr⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp4905

end
end _Consolidated_003

-- Source: TbeOp5363.lean
section _Consolidated_004

/-!
# TBE-OP-5363: a non-compact homogeneous Polish space that is not countable dense homogeneous

We prove
`PolishSpacesRowMUA3x008NotCompactAndHomogeneousAndNotCountableDenseHomogeneous`
(in `FrontierMined`). The witness is the product of the dyadic solenoid `S` and the real line: it is
not compact, it is bihomogeneous as a product of bihomogeneous spaces, and it is not countable dense
homogeneous by Ungar's theorem, since it is connected and locally compact but not locally connected
(its open continuous image `S` is not). The facts used are proved in
`Solutions/SolenoidProducts.lean`. A short argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5363

open TopologyByExample TopologyByExample.OpenProblems FrontierMined PolishSpaces
  Solutions.SolenoidProducts

/-- TBE-OP-5363 holds: the product of the dyadic solenoid and the real line is a non-compact
homogeneous Polish space that is not countable dense homogeneous. -/
theorem proved :
    PolishSpacesRowMUA3x008NotCompactAndHomogeneousAndNotCountableDenseHomogeneous :=
  ⟨S × ℝ, inferInstance, solenoidReal_not_compact, inferInstance, solenoidReal_not_cdh,
    have := solenoidReal_bihomogeneous; bihomogeneous_homogeneous, inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5363

end
end _Consolidated_004

-- Source: TbeOp5369.lean
section _Consolidated_005

/-!
# TBE-OP-5369: a totally path-disconnected, countable dense homogeneous, non-orderable Polish space

We prove
`FrontierMined.PolishSpacesRowMUA3x014TotallyPathDisconnectedAndCountableDenseHomogeneouH493E7D`.
The witness is the dyadic `ℓ²`-group
`G = {x : ℓ²(ℕ, ℝ) | ∀ n : ℕ, ∃ k : ℤ, x n = (k : ℝ) / 2 ^ n}`
(`TopologyByExample.DyadicL2Group`, where the proofs now live):

* **Polish**: each coordinate slice `{r : ℝ | ∃ k : ℤ, r = k / 2 ^ n}` is closed in `ℝ`, so `G` is
  a closed additive subgroup of `ℓ²(ℕ, ℝ)`, hence completely metrizable. The finitely supported
  elements form a countable dense subset, so `G` is separable.
* **Totally path-disconnected**: each coordinate projects continuously into a countable subset of
  `ℝ`, so `G` is totally disconnected and hence totally path-disconnected.
* **Not linearly orderable**: an Erdős-type orthogonal walk shows that no clopen neighbourhood of
  `0` lies inside the open unit ball, so `G` is not zero-dimensional. Since every second-countable
  linearly orderable punctiform space is zero-dimensional, `G` is not linearly orderable.
* **Countable dense homogeneous**: for any point `x₀ ∈ G` and any finite set `B ⊆ G` avoiding `x₀`,
  the clopen cylinder `U = {z : G | ∀ i ≤ M, z i = x₀ i}` (for `M` large enough to separate `x₀`
  from `B`) is `2⁻ᴹ`-separated from `Uᶜ`. Translating `U` by `b - x₀` (for a nearby `b ∈ D ∩ U`)
  and fixing `Uᶜ` yields a uniformly continuous autohomeomorphism `h` (with uniformly continuous
  inverse) moving every point by `‖b - x₀‖`, fixing `B`, and sending `x₀ ↦ b`. Maintaining uniform
  continuity of `H_k` and `H_k.symm` allows a standard complete-metric back-and-forth construction
  converging to an autohomeomorphism mapping `D₁` onto `D₂`.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman). Codex (OpenAI's AI model)
generalized and extracted the back-and-forth proof under his direction.
-/

public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5369

open TopologyByExample TopologyByExample.OpenProblems FrontierMined

/-- TBE-OP-5369 holds: the dyadic `ℓ²`-group is a totally path-disconnected, countable dense
homogeneous, non-linearly-orderable Polish space. -/
theorem proved :
    PolishSpacesRowMUA3x014TotallyPathDisconnectedAndCountableDenseHomogeneouH493E7D :=
  ⟨DyadicL2Group, inferInstance, inferInstance, DyadicL2Group.countableDenseHomogeneous,
    DyadicL2Group.not_linearlyOrderable, inferInstance, inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5369

end
end _Consolidated_005

-- Source: TbeOp5386.lean
section _Consolidated_006

/-!
# Solution to TBE-OP-5386

We prove `FrontierMined.PolishSpacesRowMUA3x033ContractibleAndNotFixedPointPropertyAndCompact`:
there exists a compact, contractible Polish space failing the fixed-point property.

## Construction (Kinoshita, 1953)

We construct Kinoshita's compactum `K = D ∪ C ∪ S ⊆ ℝ × ℝ × ℝ`:
- the base disk `D = {(x, y, 0) | x^2 + y^2 ≤ 1}`,
- the outer cylinder `C = {(x, y, z) | x^2 + y^2 = 1, 0 ≤ z ≤ 1}`,
- the vertical spiral wall `S = {(ρ t * cos t, ρ t * sin t, z) | 0 ≤ t, 0 ≤ z ≤ 1}`,
  where `ρ t = t / (t + 1)`.

`K` is compact (closed and bounded in `ℝ³`, hence Polish) and contractible (first deform `z ↦ 0`
onto `D`, then contract `D` radially to `(0, 0, 0)`). The composite continuous self-map `g ∘ h`:
- `h` rotates/pulls the annulus `r ≥ ρ π` inward by `π` along the spiral (and rotates `C` by
  `-π`) while collapsing the inner disk `r ≤ ρ π` onto the vertical axis `{(0, 0, z)}` and
  lifting height by `1 - r / ρ π`,
- `g` fixes `D`, stretches height by `z ↦ min (2 * z) 1`, and advances the spiral/cylinder angle
  by `+3 * π * min z (1 / 2)`,
has no fixed points on `K`.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5386

open Set Topology TopologicalSpace unitInterval Real

noncomputable section

/-! ### Part 1: Kinoshita's compactum `K = D ∪ C ∪ S ⊆ ℝ³` -/

/-- Ambient Euclidean 3-space `ℝ × ℝ × ℝ`. -/
private abbrev R3 : Type := ℝ × ℝ × ℝ

/-- Planar radius `√(x² + y²)`. -/
private def rad (p : R3) : ℝ := Real.sqrt (p.1 ^ 2 + p.2.1 ^ 2)

private lemma rad_nonneg (p : R3) : 0 ≤ rad p := Real.sqrt_nonneg _

private lemma continuous_rad : Continuous rad :=
  ((continuous_fst.pow 2).add ((continuous_fst.comp continuous_snd).pow 2)).sqrt

private lemma rad_sq (p : R3) : rad p ^ 2 = p.1 ^ 2 + p.2.1 ^ 2 :=
  Real.sq_sqrt (by positivity)

/-- Spiral radius profile `ρ(t) = t / (t + 1)` on `[0, ∞)`. -/
private def rho (t : ℝ) : ℝ := t / (t + 1)

private lemma rho_nonneg {t : ℝ} (ht : 0 ≤ t) : 0 ≤ rho t :=
  div_nonneg ht (by linarith)

private lemma rho_lt_one {t : ℝ} (ht : 0 ≤ t) : rho t < 1 := by
  rw [rho, div_lt_one (by linarith)]
  linarith

private lemma rho_strictMono : StrictMonoOn rho (Ici 0) := by
  intro a ha b hb hab
  rw [rho, rho, div_lt_div_iff₀ (by linarith [mem_Ici.1 ha]) (by linarith [mem_Ici.1 hb])]
  nlinarith

/-- Point on the spiral wall at parameter `t ≥ 0` and height `z`. -/
private def spiralPt (t z : ℝ) : R3 := (rho t * Real.cos t, rho t * Real.sin t, z)

private lemma rad_spiralPt {t : ℝ} (ht : 0 ≤ t) (z : ℝ) : rad (spiralPt t z) = rho t := by
  rw [rad, spiralPt]
  have hsq : (rho t * Real.cos t) ^ 2 + (rho t * Real.sin t) ^ 2 = rho t ^ 2 := by
    calc (rho t * Real.cos t) ^ 2 + (rho t * Real.sin t) ^ 2
        = rho t ^ 2 * (Real.cos t ^ 2 + Real.sin t ^ 2) := by ring
      _ = rho t ^ 2 * 1 := by rw [Real.cos_sq_add_sin_sq]
      _ = rho t ^ 2 := mul_one _
  rw [hsq, Real.sqrt_sq (rho_nonneg ht)]

private lemma spiralPt_inj {t₁ t₂ z₁ z₂ : ℝ} (ht₁ : 0 ≤ t₁) (ht₂ : 0 ≤ t₂)
    (h : spiralPt t₁ z₁ = spiralPt t₂ z₂) : t₁ = t₂ ∧ z₁ = z₂ := by
  have hz : z₁ = z₂ := congrArg (fun p : R3 ↦ p.2.2) h
  have hr : rho t₁ = rho t₂ := by
    rw [← rad_spiralPt ht₁ z₁, ← rad_spiralPt ht₂ z₂, h]
  exact ⟨rho_strictMono.injOn ht₁ ht₂ hr, hz⟩

/-- Base disk `D = {(x, y, 0) | rad(x, y, 0) ≤ 1}`. -/
private def diskSet : Set R3 := {p | rad p ≤ 1 ∧ p.2.2 = 0}

/-- Outer cylinder `C = {(x, y, z) | rad(x, y, z) = 1, 0 ≤ z ≤ 1}`. -/
private def cylSet : Set R3 := {p | rad p = 1 ∧ p.2.2 ∈ Icc (0 : ℝ) 1}

/-- Vertical spiral wall `S`. -/
private def spiralSet : Set R3 := {p | ∃ t ≥ 0, ∃ z ∈ Icc (0 : ℝ) 1, p = spiralPt t z}

/-- The closed wall `W = C ∪ S`. -/
private def wallSet : Set R3 := cylSet ∪ spiralSet

/-- Kinoshita's compactum `K = D ∪ C ∪ S`. -/
private def kinSet : Set R3 := diskSet ∪ wallSet

private lemma isClosed_diskSet : IsClosed diskSet :=
  (isClosed_le continuous_rad continuous_const).inter
    (isClosed_eq (continuous_snd.comp continuous_snd) continuous_const)

private lemma isClosed_wallSet : IsClosed wallSet := by
  rw [← isSeqClosed_iff_isClosed]
  intro u p hu htend
  have hz_mem : p.2.2 ∈ Icc (0 : ℝ) 1 := by
    have hzu : ∀ n, (u n).2.2 ∈ Icc (0 : ℝ) 1 := fun n ↦ by
      rcases hu n with ⟨_, hz⟩ | ⟨t, _, z, hz, hun⟩
      · exact hz
      · rw [hun]; exact hz
    exact isClosed_Icc.mem_of_tendsto
      ((continuous_snd.comp continuous_snd).continuousAt.tendsto.comp htend)
      (Filter.Eventually.of_forall hzu)
  have hrad_le : rad p ≤ 1 := by
    have hru : ∀ n, rad (u n) ≤ 1 := fun n ↦ by
      rcases hu n with ⟨hr, _⟩ | ⟨t, ht, z, _, hun⟩
      · exact hr.le
      · rw [hun, rad_spiralPt ht z]; exact (rho_lt_one ht).le
    exact isClosed_Iic.mem_of_tendsto (continuous_rad.continuousAt.tendsto.comp htend)
      (Filter.Eventually.of_forall hru)
  by_cases hr1 : rad p = 1
  · exact Or.inl ⟨hr1, hz_mem⟩
  · have hrlt : rad p < 1 := lt_of_le_of_ne hrad_le hr1
    have hrad_tend : Filter.Tendsto (fun n ↦ rad (u n)) Filter.atTop (𝓝 (rad p)) :=
      continuous_rad.continuousAt.tendsto.comp htend
    have hev : ∀ᶠ n in Filter.atTop, rad (u n) < 1 :=
      hrad_tend.eventually (isOpen_Iio.mem_nhds hrlt)
    let t0 : ℝ := rad p / (1 - rad p)
    have ht0 : 0 ≤ t0 := div_nonneg (rad_nonneg p) (by linarith)
    have hrho_t0 : rho t0 = rad p := by
      rw [rho]; dsimp only [t0]; field_simp [show 1 - rad p ≠ 0 by linarith]; ring
    have ht_tend : Filter.Tendsto (fun n ↦ rad (u n) / (1 - rad (u n))) Filter.atTop (𝓝 t0) :=
      hrad_tend.div (tendsto_const_nhds.sub hrad_tend) (by linarith)
    have hsp_tend : Filter.Tendsto
        (fun n ↦ spiralPt (rad (u n) / (1 - rad (u n))) (u n).2.2) Filter.atTop
        (𝓝 (spiralPt t0 p.2.2)) := by
      have hrt : Filter.Tendsto (fun n ↦ rho (rad (u n) / (1 - rad (u n)))) Filter.atTop
          (𝓝 (rho t0)) := by
        have hcont : ContinuousAt rho t0 :=
          continuousAt_id.div (continuousAt_id.add continuousAt_const) (by linarith)
        exact hcont.tendsto.comp ht_tend
      exact ((hrt.mul (Real.continuous_cos.continuousAt.tendsto.comp ht_tend)).prodMk_nhds
        ((hrt.mul (Real.continuous_sin.continuousAt.tendsto.comp ht_tend)).prodMk_nhds
          ((continuous_snd.comp continuous_snd).continuousAt.tendsto.comp htend)))
    have hev_eq : ∀ᶠ n in Filter.atTop,
        spiralPt (rad (u n) / (1 - rad (u n))) (u n).2.2 = u n := by
      refine hev.mono fun n hn ↦ ?_
      rcases hu n with ⟨hr, _⟩ | ⟨t, ht, z, _, hun⟩
      · exact (ne_of_lt hn hr).elim
      · rw [hun, rad_spiralPt ht z]
        have hteq : rho t / (1 - rho t) = t := by
          rw [rho]
          have h1 : t + 1 ≠ 0 := by linarith
          field_simp [h1]
          ring
        rw [hteq]
        rfl
    have hpeq : p = spiralPt t0 p.2.2 := tendsto_nhds_unique htend (hsp_tend.congr' hev_eq)
    exact Or.inr ⟨t0, ht0, p.2.2, hz_mem, hpeq⟩

private lemma isCompact_kinSet : IsCompact kinSet := by
  have hcl : IsClosed kinSet := isClosed_diskSet.union isClosed_wallSet
  have hsub : kinSet ⊆ Icc (-1 : ℝ) 1 ×ˢ (Icc (-1 : ℝ) 1 ×ˢ Icc (0 : ℝ) 1) := by
    intro p hp
    have hrad : rad p ≤ 1 := by
      rcases hp with ⟨hr, _⟩ | (⟨hr, _⟩ | ⟨t, ht, z, _, rfl⟩)
      · exact hr
      · exact hr.le
      · rw [rad_spiralPt ht z]; exact (rho_lt_one ht).le
    have hsq : p.1 ^ 2 + p.2.1 ^ 2 ≤ 1 := by
      rw [← rad_sq p]
      nlinarith [rad_nonneg p]
    have hx : p.1 ∈ Icc (-1 : ℝ) 1 := ⟨by nlinarith, by nlinarith⟩
    have hy : p.2.1 ∈ Icc (-1 : ℝ) 1 := ⟨by nlinarith, by nlinarith⟩
    have hz : p.2.2 ∈ Icc (0 : ℝ) 1 := by
      rcases hp with ⟨_, hz⟩ | (⟨_, hz⟩ | ⟨_, _, _, hz, rfl⟩)
      · rw [hz]; exact ⟨le_rfl, zero_le_one⟩
      · exact hz
      · exact hz
    exact ⟨hx, hy, hz⟩
  exact (isCompact_Icc.prod (isCompact_Icc.prod isCompact_Icc)).of_isClosed_subset hcl hsub

/-- Kinoshita's compactum as a subtype of `ℝ³`. -/
private abbrev KinSpace : Type := {p : R3 // p ∈ kinSet}

private theorem kinSpace_compact : CompactSpace KinSpace :=
  isCompact_iff_compactSpace.1 isCompact_kinSet

private theorem kinSpace_completelyMetrizable : IsCompletelyMetrizableSpace KinSpace := by
  have _ : CompactSpace KinSpace := kinSpace_compact
  exact isCompletelyMetrizableSpace_of_metrizableSpace_of_weaklyLocallyCompactSpace

private theorem kinSpace_separable : SeparableSpace KinSpace := inferInstance

/-! ### Part 2: Contractibility of `KinSpace` -/

private theorem kinSpace_contractible : ContractibleSpace KinSpace := by
  have h0_mem : ((0 : ℝ), (0 : ℝ), (0 : ℝ)) ∈ kinSet :=
    Or.inl ⟨by simp [rad], rfl⟩
  let basePt : KinSpace := ⟨(0, 0, 0), h0_mem⟩
  let Hfun : I × KinSpace → R3 := fun ⟨s, p⟩ ↦
    if (s : ℝ) ≤ 1 / 2 then
      (p.val.1, p.val.2.1, (1 - 2 * (s : ℝ)) * p.val.2.2)
    else
      ((2 - 2 * (s : ℝ)) * p.val.1, (2 - 2 * (s : ℝ)) * p.val.2.1, 0)
  have hH_mem : ∀ w : I × KinSpace, Hfun w ∈ kinSet := by
    rintro ⟨s, ⟨p, hp⟩⟩
    dsimp only [Hfun]
    split_ifs with hs
    · have hmul : 1 - 2 * (s : ℝ) ∈ Icc (0 : ℝ) 1 := ⟨by linarith, by linarith [s.property.1]⟩
      rcases hp with ⟨hr, hz⟩ | (⟨hr, hz⟩ | ⟨t, ht, z, hz, rfl⟩)
      · exact Or.inl ⟨by simpa only [rad, sqrt_le_one] using hr, by simp only [hz, mul_zero]⟩
      · exact Or.inr (Or.inl ⟨by simpa only [rad, sqrt_eq_one] using hr,
          mul_nonneg hmul.1 hz.1, by nlinarith [hmul.2, hz.2]⟩)
      · exact Or.inr (Or.inr ⟨t, ht, (1 - 2 * (s : ℝ)) * z,
          ⟨mul_nonneg hmul.1 hz.1, by nlinarith [hmul.2, hz.2]⟩, rfl⟩)
    · have hc : 0 ≤ 2 - 2 * (s : ℝ) ∧ 2 - 2 * (s : ℝ) ≤ 1 :=
        ⟨by linarith [s.property.2], by linarith⟩
      refine Or.inl ⟨?_, rfl⟩
      have hrad : rad p ≤ 1 := by
        rcases hp with ⟨hr, _⟩ | (⟨hr, _⟩ | ⟨t, ht, z, _, rfl⟩)
        · exact hr
        · exact hr.le
        · rw [rad_spiralPt ht z]; exact (rho_lt_one ht).le
      have hscale : rad ((2 - 2 * (s : ℝ)) * p.1, (2 - 2 * (s : ℝ)) * p.2.1, 0) =
          (2 - 2 * (s : ℝ)) * rad p := by
        rw [rad, rad]
        have heq : ((2 - 2 * (s : ℝ)) * p.1) ^ 2 + ((2 - 2 * (s : ℝ)) * p.2.1) ^ 2 =
            (2 - 2 * (s : ℝ)) ^ 2 * (p.1 ^ 2 + p.2.1 ^ 2) := by ring
        rw [heq, Real.sqrt_mul (by positivity), Real.sqrt_sq hc.1]
      rw [hscale]
      nlinarith [rad_nonneg p]
  have hH_cont : Continuous Hfun := by
    refine continuous_if_le (continuous_subtypeVal.comp continuous_fst) continuous_const ?_ ?_ ?_
    · exact ((continuous_fst.comp (continuous_subtypeVal.comp continuous_snd)).prodMk <|
        ((continuous_fst.comp (continuous_snd.comp
          (continuous_subtypeVal.comp continuous_snd))).prodMk
          ((continuous_const.sub (continuous_const.mul
            (continuous_subtypeVal.comp continuous_fst))).mul
            (continuous_snd.comp (continuous_snd.comp
              (continuous_subtypeVal.comp continuous_snd)))))).continuousOn
    · exact (((continuous_const.sub
          (continuous_const.mul (continuous_subtypeVal.comp continuous_fst))).mul
          (continuous_fst.comp (continuous_subtypeVal.comp continuous_snd))).prodMk <|
        (((continuous_const.sub
          (continuous_const.mul (continuous_subtypeVal.comp continuous_fst))).mul
          (continuous_fst.comp (continuous_snd.comp
            (continuous_subtypeVal.comp continuous_snd)))).prodMk continuous_const)).continuousOn
    · rintro ⟨s, p⟩ hs
      have hse : (s : ℝ) = 1 / 2 := hs
      simp [hse]; norm_num
  rw [contractible_iff_id_nullhomotopic]
  refine ⟨basePt, ⟨⟨⟨fun w ↦ ⟨Hfun w, hH_mem w⟩, hH_cont.subtype_mk _⟩, ?_, ?_⟩⟩⟩
  · intro p
    apply Subtype.ext
    change Hfun (0, p) = p.val
    simp only [one_div, Icc.coe_zero, inv_nonneg, Nat.ofNat_nonneg, ↓reduceIte, mul_zero, sub_zero,
        one_mul, Prod.mk.eta, Hfun]
  · intro p
    apply Subtype.ext
    change Hfun (1, p) = basePt.val
    simp only [Hfun, basePt, Set.Icc.coe_one]
    split_ifs with h
    · exfalso; norm_num at h
    · norm_num

/-! ### Part 3: First map `h : KinSpace → KinSpace` -/

/-- Threshold radius `r₀ = ρ(π) = π / (π + 1)`. -/
private def r0 : ℝ := rho Real.pi

private lemma r0_pos : 0 < r0 := div_pos Real.pi_pos (by linarith [Real.pi_pos])

private lemma r0_lt_one : r0 < 1 := rho_lt_one Real.pi_pos.le

/-- Pull-in radius function `Q_π(r)` on `[r₀, 1]`, corresponding to `t ↦ t - π` on the spiral. -/
private def qRad (r : ℝ) : ℝ := ((Real.pi + 1) * r - Real.pi) / (Real.pi * r + 1 - Real.pi)

private lemma qRad_denom_pos {r : ℝ} (hr : r0 ≤ r) : 0 < Real.pi * r + 1 - Real.pi := by
  have h1 : Real.pi * r0 + 1 - Real.pi = 1 / (Real.pi + 1) := by
    rw [r0, rho]
    have hne : Real.pi + 1 ≠ 0 := by linarith [Real.pi_pos]
    field_simp [hne]
    ring
  have hpos : (0 : ℝ) < 1 / (Real.pi + 1) := by positivity
  nlinarith [Real.pi_pos]

private lemma qRad_r0 : qRad r0 = 0 := by
  rw [qRad, r0, rho]
  have hne : Real.pi + 1 ≠ 0 := by linarith [Real.pi_pos]
  have hnum : (Real.pi + 1) * (Real.pi / (Real.pi + 1)) - Real.pi = 0 := by
    field_simp [hne]; ring
  rw [hnum, zero_div]

private lemma qRad_one : qRad 1 = 1 := by
  rw [qRad]
  ring_nf

private lemma qRad_nonneg {r : ℝ} (hr : r0 ≤ r) : 0 ≤ qRad r := by
  have hnum : 0 ≤ (Real.pi + 1) * r - Real.pi := by
    have h0 : (Real.pi + 1) * r0 = Real.pi := by
      rw [r0, rho]; field_simp [show Real.pi + 1 ≠ 0 by linarith [Real.pi_pos]]
    nlinarith [Real.pi_pos]
  exact div_nonneg hnum (qRad_denom_pos hr).le

private lemma qRad_lt_self {r : ℝ} (hr : r0 ≤ r) (hr1 : r < 1) : qRad r < r := by
  rw [qRad, div_lt_iff₀ (qRad_denom_pos hr)]
  have hsq : 0 < (1 - r) ^ 2 := sq_pos_of_pos (by linarith)
  nlinarith [Real.pi_pos]

private lemma qRad_rho {t : ℝ} (ht : Real.pi ≤ t) : qRad (rho t) = rho (t - Real.pi) := by
  rw [qRad, rho, rho]
  have h1 : t + 1 ≠ 0 := by linarith [Real.pi_pos]
  have h2 : t - Real.pi + 1 ≠ 0 := by linarith [Real.pi_pos]
  have h3 : Real.pi * (t / (t + 1)) + 1 - Real.pi ≠ 0 :=
    ne_of_gt (qRad_denom_pos (by
      rcases eq_or_lt_of_le ht with rfl | hlt
      · exact le_rfl
      · exact (rho_strictMono (mem_Ici.2 Real.pi_pos.le)
          (mem_Ici.2 (by linarith [Real.pi_pos])) hlt).le))
  rw [div_eq_div_iff h3 h2]
  field_simp [h1]
  ring

/-- Scalar multiplier `-qRad r / r` for `r ≥ r₀`, and `0` for `r ≤ r₀`. -/
private def hScale (r : ℝ) : ℝ := if r ≤ r0 then 0 else -(qRad r / r)

private lemma continuous_hScale : Continuous hScale := by
  refine continuous_if_le continuous_id continuous_const continuous_const.continuousOn ?_ ?_
  · have hcont : ContinuousOn (fun r : ℝ ↦ -(qRad r / r)) (Ici r0) := by
      refine ContinuousOn.neg (ContinuousOn.div ?_ continuousOn_id fun r hr ↦
        ne_of_gt (lt_of_lt_of_le r0_pos (mem_Ici.1 hr)))
      exact ((continuousOn_const.mul continuousOn_id).sub continuousOn_const).div
        (((continuousOn_const.mul continuousOn_id).add continuousOn_const).sub continuousOn_const)
        fun r hr ↦ ne_of_gt (qRad_denom_pos (mem_Ici.1 hr))
    exact hcont.mono fun r hr ↦ hr
  · intro r hr
    have hre : r = r0 := hr
    rw [hre, qRad_r0, zero_div, neg_zero]

/-- Ambient formula for the first map `h : R3 → R3`. -/
private def hAmb (p : R3) : R3 :=
  (hScale (rad p) * p.1, hScale (rad p) * p.2.1, min 1 (p.2.2 + max 0 (1 - rad p / r0)))

private lemma continuous_hAmb : Continuous hAmb := by
  have hs : Continuous fun p : R3 ↦ hScale (rad p) := continuous_hScale.comp continuous_rad
  refine (hs.mul continuous_fst).prodMk <|
    (hs.mul (continuous_fst.comp continuous_snd)).prodMk <|
    continuous_const.min <|
      (continuous_snd.comp continuous_snd).add <|
        continuous_const.max (continuous_const.sub (continuous_rad.div_const r0))

private lemma hAmb_mem_kinSet {p : R3} (hp : p ∈ kinSet) : hAmb p ∈ kinSet := by
  rcases hp with ⟨hr, hz⟩ | (⟨hr, hz⟩ | ⟨t, ht, z, hz, rfl⟩)
  · by_cases hle : rad p ≤ r0
    · refine Or.inr (Or.inr ⟨0, le_rfl, min 1 (0 + max 0 (1 - rad p / r0)), ?_, ?_⟩)
      · refine ⟨le_min zero_le_one (by linarith [le_max_left (0 : ℝ) (1 - rad p / r0)]),
          min_le_left _ _⟩
      · simp only [hAmb, hScale, hle, ↓reduceIte, zero_mul, hz, zero_add, spiralPt, rho, div_one,
          cos_zero, mul_one, sin_zero, mul_zero]
    · push Not at hle
      have hmax : max (0 : ℝ) (1 - rad p / r0) = 0 :=
        max_eq_left (by rw [sub_nonpos, one_le_div r0_pos]; exact hle.le)
      have hz0 : min (1 : ℝ) (p.2.2 + max 0 (1 - rad p / r0)) = 0 := by
        rw [hz, hmax, add_zero, min_eq_right zero_le_one]
      have hrad' : rad (hAmb p) = qRad (rad p) := by
        rw [rad, hAmb]
        have hsc : hScale (rad p) = -(qRad (rad p) / rad p) := by
          simp only [hScale, not_le_of_gt hle, ↓reduceIte]
        rw [hsc]
        have hrpos : 0 < rad p := lt_trans r0_pos hle
        have hsq : (-(qRad (rad p) / rad p) * p.1) ^ 2 +
            (-(qRad (rad p) / rad p) * p.2.1) ^ 2 = qRad (rad p) ^ 2 := by
          calc (-(qRad (rad p) / rad p) * p.1) ^ 2 + (-(qRad (rad p) / rad p) * p.2.1) ^ 2
              = (qRad (rad p) / rad p) ^ 2 * (p.1 ^ 2 + p.2.1 ^ 2) := by ring
            _ = (qRad (rad p) / rad p) ^ 2 * rad p ^ 2 := by rw [← rad_sq p]
            _ = qRad (rad p) ^ 2 := by field_simp [ne_of_gt hrpos]
        rw [hsq, Real.sqrt_sq (qRad_nonneg hle.le)]
      refine Or.inl ⟨?_, hz0⟩
      rw [hrad']
      rcases eq_or_lt_of_le hr with heq | hlt
      · rw [heq, qRad_one]
      · exact (qRad_lt_self hle.le hlt).le.trans hr
  · have hnotle : ¬(rad p ≤ r0) := by rw [hr]; exact not_le_of_gt r0_lt_one
    have hmax : max (0 : ℝ) (1 - rad p / r0) = 0 :=
      max_eq_left (by rw [hr, sub_nonpos, one_le_div r0_pos]; exact r0_lt_one.le)
    have hsc : hScale (rad p) = -1 := by
      rw [hScale, hr]
      simp only [not_le_of_gt r0_lt_one, ↓reduceIte, qRad_one, div_one]
    have heq : hAmb p = (-p.1, -p.2.1, p.2.2) := by
      simp only [hAmb, hsc, neg_mul, one_mul, hmax, add_zero, min_eq_right hz.2]
    refine Or.inr (Or.inl ⟨?_, by rw [heq]; exact hz⟩)
    rw [heq, rad]
    have : (-p.1) ^ 2 + (-p.2.1) ^ 2 = p.1 ^ 2 + p.2.1 ^ 2 := by ring
    rw [this]; exact hr
  · by_cases hle : t ≤ Real.pi
    · have hrle : rad (spiralPt t z) ≤ r0 := by
        rw [rad_spiralPt ht z, r0]
        rcases eq_or_lt_of_le hle with rfl | hlt
        · exact le_rfl
        · exact (rho_strictMono ht Real.pi_pos.le hlt).le
      refine Or.inr (Or.inr ⟨0, le_rfl,
        min 1 (z + max 0 (1 - rad (spiralPt t z) / r0)), ?_, ?_⟩)
      · exact ⟨le_min zero_le_one (add_nonneg hz.1 (le_max_left _ _)), min_le_left _ _⟩
      · have hsc0 : hScale (rad (spiralPt t z)) = 0 := by simp only [hScale, hrle, ↓reduceIte]
        rw [hAmb, hsc0]
        simp only [spiralPt, rho, zero_mul, zero_add, div_one, cos_zero, mul_one, sin_zero,
            mul_zero]
    · push Not at hle
      have hrgt : r0 < rad (spiralPt t z) := by
        rw [rad_spiralPt ht z, r0]
        exact rho_strictMono Real.pi_pos.le ht hle
      have hmax : max (0 : ℝ) (1 - rad (spiralPt t z) / r0) = 0 :=
        max_eq_left (by rw [sub_nonpos, one_le_div r0_pos]; exact hrgt.le)
      have hsc : hScale (rad (spiralPt t z)) = -(rho (t - Real.pi) / rho t) := by
        rw [hScale]
        simp only [not_le_of_gt hrgt, ↓reduceIte]
        rw [rad_spiralPt ht z, qRad_rho hle.le]
      have hrhopos : 0 < rho t := by
        rw [← rad_spiralPt ht z]; exact lt_trans r0_pos hrgt
      refine Or.inr (Or.inr ⟨t - Real.pi, by linarith, z, hz, ?_⟩)
      have hx : -(rho (t - Real.pi) / rho t) * (rho t * Real.cos t) =
          rho (t - Real.pi) * Real.cos (t - Real.pi) := by
        rw [Real.cos_sub_pi]; field_simp [ne_of_gt hrhopos]
      have hy : -(rho (t - Real.pi) / rho t) * (rho t * Real.sin t) =
          rho (t - Real.pi) * Real.sin (t - Real.pi) := by
        rw [Real.sin_sub_pi]; field_simp [ne_of_gt hrhopos]
      rw [hAmb, hsc, hmax]
      simp only [spiralPt, add_zero, min_eq_right hz.2, hx, hy]

/-- First continuous self-map `h : KinSpace → KinSpace`. -/
private def hMap (p : KinSpace) : KinSpace := ⟨hAmb p.val, hAmb_mem_kinSet p.property⟩

private lemma continuous_hMap : Continuous hMap :=
  (continuous_hAmb.comp continuous_subtypeVal).subtype_mk _

/-! ### Part 4: Second map `g : KinSpace → KinSpace` -/

/-- Angle advance `α(z) = 3 * π * min z (1 / 2)`. -/
private def alpha (z : ℝ) : ℝ := 3 * Real.pi * min z (1 / 2)

/-- Height stretch `ζ(z) = min (2 * z) 1`. -/
private def zeta (z : ℝ) : ℝ := min (2 * z) 1

private lemma alpha_nonneg {z : ℝ} (hz : 0 ≤ z) : 0 ≤ alpha z :=
  mul_nonneg (by positivity) (le_min hz (by norm_num))

private lemma continuous_alpha : Continuous alpha :=
  continuous_const.mul (continuous_id.min continuous_const)

private lemma continuous_zeta : Continuous zeta :=
  (continuous_const.mul continuous_id).min continuous_const

/-- Radial advance `R(r, α) = (r + α * (1 - r)) / (1 + α * (1 - r))` corresponding to
`t ↦ t + α`. -/
private def advRad (r a : ℝ) : ℝ := (r + a * (1 - r)) / (1 + a * (1 - r))

private lemma advRad_denom_pos {r a : ℝ} (hr : r ≤ 1) (ha : 0 ≤ a) :
    0 < 1 + a * (1 - r) := by
  have : 0 ≤ a * (1 - r) := mul_nonneg ha (by linarith)
  linarith

private lemma advRad_rho {t a : ℝ} (ht : 0 ≤ t) (ha : 0 ≤ a) :
    advRad (rho t) a = rho (t + a) := by
  rw [advRad, rho, rho]
  have h1 : t + 1 ≠ 0 := by linarith
  have h2 : t + a + 1 ≠ 0 := by linarith
  have h3 : 1 + a * (1 - t / (t + 1)) ≠ 0 :=
    ne_of_gt (advRad_denom_pos (rho_lt_one ht).le ha)
  rw [div_eq_div_iff h3 h2]
  field_simp [h1]
  ring

private lemma advRad_one (a : ℝ) : advRad 1 a = 1 := by
  simp only [advRad, sub_self, mul_zero, add_zero, ne_eq, one_ne_zero, not_false_eq_true, div_self]

/-- Outer chart formula for `g` on `wallSet ∩ {rad > 0}`. -/
private def gOuter (p : R3) : R3 :=
  let r := rad p
  let a := alpha p.2.2
  let k := advRad r a / r
  (k * (p.1 * Real.cos a - p.2.1 * Real.sin a),
   k * (p.1 * Real.sin a + p.2.1 * Real.cos a),
   zeta p.2.2)

/-- Inner chart formula for `g` on `wallSet ∩ {rad < 1/2}`. -/
private def gInner (p : R3) : R3 :=
  spiralPt (rad p / (1 - rad p) + alpha p.2.2) (zeta p.2.2)

private lemma gOuter_eq_spiralPt {t z : ℝ} (ht : 0 < t) (hz : 0 ≤ z) :
    gOuter (spiralPt t z) = spiralPt (t + alpha z) (zeta z) := by
  have hrad : rad (spiralPt t z) = rho t := rad_spiralPt ht.le z
  have hrhopos : 0 < rho t := div_pos ht (by linarith)
  have hadv : advRad (rho t) (alpha z) = rho (t + alpha z) := advRad_rho ht.le (alpha_nonneg hz)
  have hz2 : (spiralPt t z).2.2 = z := rfl
  dsimp only [gOuter]
  rw [hrad, hz2, hadv]
  simp only [spiralPt]
  refine Prod.ext ?_ (Prod.ext ?_ rfl)
  · rw [Real.cos_add]
    field_simp [ne_of_gt hrhopos]
  · rw [Real.sin_add]
    field_simp [ne_of_gt hrhopos]
    ring

private lemma gInner_eq_spiralPt {t z : ℝ} (ht : 0 ≤ t) :
    gInner (spiralPt t z) = spiralPt (t + alpha z) (zeta z) := by
  have hrad : rad (spiralPt t z) = rho t := rad_spiralPt ht z
  have hteq : rho t / (1 - rho t) = t := by
    rw [rho]
    have h1 : t + 1 ≠ 0 := by linarith
    field_simp [h1]
    ring
  have hz2 : (spiralPt t z).2.2 = z := rfl
  rw [gInner, hrad, hz2, hteq]

/-- Second map `g` on `R3` (defined piecewise on `wallSet` and `diskSet`). -/
private def gAmb (p : R3) : R3 :=
  if p.2.2 = 0 then p
  else if rad p < 1 / 2 then gInner p
  else gOuter p

private lemma gAmb_eq_on_disk {p : R3} (hp : p ∈ diskSet) : gAmb p = p := by
  simp only [gAmb, hp.2, ↓reduceIte]

private lemma gAmb_eq_on_spiral {t z : ℝ} (ht : 0 ≤ t) (hz : z ∈ Icc (0 : ℝ) 1) :
    gAmb (spiralPt t z) = spiralPt (t + alpha z) (zeta z) := by
  dsimp only [gAmb]
  split_ifs with hz0 hr
  · have hze : z = 0 := hz0
    subst hze
    simp only [alpha, one_div, inv_nonneg, Nat.ofNat_nonneg, inf_of_le_left, mul_zero, add_zero,
        zeta, zero_le_one]
  · exact gInner_eq_spiralPt ht
  · push Not at hr
    have htpos : 0 < t := by
      by_contra hle
      push Not at hle
      have ht0 : t = 0 := le_antisymm hle ht
      subst ht0
      rw [rad_spiralPt le_rfl z, rho, zero_div] at hr
      linarith
    exact gOuter_eq_spiralPt htpos hz.1

private lemma gAmb_eq_on_cyl {p : R3} (hp : p ∈ cylSet) :
    gAmb p = (p.1 * Real.cos (alpha p.2.2) - p.2.1 * Real.sin (alpha p.2.2),
      p.1 * Real.sin (alpha p.2.2) + p.2.1 * Real.cos (alpha p.2.2), zeta p.2.2) := by
  dsimp only [gAmb]
  split_ifs with hz0 hr
  · simp only [hz0, alpha, zeta, min_eq_left (by norm_num : (0 : ℝ) ≤ 1 / 2), mul_zero,
      Real.cos_zero, Real.sin_zero, mul_one, sub_zero, zero_add, min_eq_left zero_le_one]
    exact Prod.ext rfl (Prod.ext rfl hz0)
  · rw [hp.1] at hr; linarith
  · simp only [gOuter, hp.1, advRad_one, ne_eq, one_ne_zero, not_false_eq_true, div_self, one_mul]

private lemma gAmb_mem_kinSet {p : R3} (hp : p ∈ kinSet) : gAmb p ∈ kinSet := by
  rcases hp with hD | (hC | ⟨t, ht, z, hz, rfl⟩)
  · rw [gAmb_eq_on_disk hD]; exact Or.inl hD
  · rw [gAmb_eq_on_cyl hC]
    refine Or.inr (Or.inl ⟨?_, le_min (by linarith [hC.2.1]) zero_le_one, min_le_right _ _⟩)
    rw [rad]
    have hsq : (p.1 * Real.cos (alpha p.2.2) - p.2.1 * Real.sin (alpha p.2.2)) ^ 2 +
        (p.1 * Real.sin (alpha p.2.2) + p.2.1 * Real.cos (alpha p.2.2)) ^ 2 =
        p.1 ^ 2 + p.2.1 ^ 2 := by
      calc _ = (p.1 ^ 2 + p.2.1 ^ 2) * (Real.cos (alpha p.2.2) ^ 2 +
                Real.sin (alpha p.2.2) ^ 2) := by ring
        _ = (p.1 ^ 2 + p.2.1 ^ 2) * 1 := by rw [Real.cos_sq_add_sin_sq]
        _ = p.1 ^ 2 + p.2.1 ^ 2 := mul_one _
    rw [hsq, ← rad_sq p, Real.sqrt_sq (rad_nonneg p), hC.1]
  · rw [gAmb_eq_on_spiral ht hz]
    exact Or.inr (Or.inr ⟨t + alpha z, add_nonneg ht (alpha_nonneg hz.1), zeta z,
      ⟨le_min (by linarith [hz.1]) zero_le_one, min_le_right _ _⟩, rfl⟩)

private lemma continuousOn_gAmb_wallSet : ContinuousOn gAmb wallSet := by
  rw [continuousOn_iff_continuous_domRestrict]
  rw [continuous_iff_continuousAt]
  intro ⟨p, hp⟩
  by_cases hr_lt : rad p < 1 / 2
  · have hopen : IsOpen {q : wallSet | rad q.val < 1 / 2} :=
      isOpen_lt (continuous_rad.comp continuous_subtypeVal) continuous_const
    have hcont_inner : ContinuousOn (fun q : wallSet ↦ gInner q.val)
        {q : wallSet | rad q.val < 1 / 2} := by
      have ht_cont : ContinuousOn (fun q : wallSet ↦ rad q.val / (1 - rad q.val) + alpha q.val.2.2)
          {q : wallSet | rad q.val < 1 / 2} := by
        refine ContinuousOn.add ?_ (continuous_alpha.comp
          (continuous_snd.comp (continuous_snd.comp continuous_subtypeVal))).continuousOn
        refine (continuous_rad.comp continuous_subtypeVal).continuousOn.div
          (continuousOn_const.sub (continuous_rad.comp continuous_subtypeVal).continuousOn) ?_
        intro q hq; linarith [show rad q.val < 1 / 2 from hq]
      have hrho_cont : ContinuousOn
          (fun q : wallSet ↦ rho (rad q.val / (1 - rad q.val) + alpha q.val.2.2))
          {q : wallSet | rad q.val < 1 / 2} := by
        refine ht_cont.div (ht_cont.add continuousOn_const) fun q hq ↦ ?_
        have hqrad : rad q.val < 1 / 2 := hq
        have hqnonneg : 0 ≤ rad q.val / (1 - rad q.val) :=
          div_nonneg (rad_nonneg _) (by linarith)
        have hqz : 0 ≤ q.val.2.2 := by
          rcases q.property with ⟨_, hz⟩ | ⟨_, _, _, hz, h⟩
          · exact hz.1
          · rw [h]; exact hz.1
        linarith [alpha_nonneg hqz]
      have hcos : ContinuousOn
          (fun q : wallSet ↦ Real.cos (rad q.val / (1 - rad q.val) + alpha q.val.2.2))
          {q : wallSet | rad q.val < 1 / 2} :=
        Real.continuous_cos.comp_continuousOn ht_cont
      have hsin : ContinuousOn
          (fun q : wallSet ↦ Real.sin (rad q.val / (1 - rad q.val) + alpha q.val.2.2))
          {q : wallSet | rad q.val < 1 / 2} :=
        Real.continuous_sin.comp_continuousOn ht_cont
      have hz : ContinuousOn (fun q : wallSet ↦ zeta q.val.2.2)
          {q : wallSet | rad q.val < 1 / 2} :=
        (continuous_zeta.comp
          (continuous_snd.comp (continuous_snd.comp continuous_subtypeVal))).continuousOn
      exact (hrho_cont.mul hcos).prodMk ((hrho_cont.mul hsin).prodMk hz)
    have heq : ∀ q : wallSet, rad q.val < 1 / 2 → gAmb q.val = gInner q.val := by
      intro q hq
      rcases q.property with ⟨hr1, _⟩ | ⟨t, ht, z, hz, hqeq⟩
      · rw [hr1] at hq; linarith
      · rw [hqeq, gAmb_eq_on_spiral ht hz, gInner_eq_spiralPt ht]
    have hca : ContinuousAt (fun q : wallSet ↦ gInner q.val) ⟨p, hp⟩ :=
      hcont_inner.continuousAt (hopen.mem_nhds hr_lt)
    refine hca.congr ?_
    exact Filter.mem_of_superset (hopen.mem_nhds hr_lt) fun q hq ↦ (heq q hq).symm
  · push Not at hr_lt
    have hr_pos : 0 < rad p := by linarith
    have hopen : IsOpen {q : wallSet | 0 < rad q.val} :=
      isOpen_lt continuous_const (continuous_rad.comp continuous_subtypeVal)
    have hcont_outer : ContinuousOn (fun q : wallSet ↦ gOuter q.val)
        {q : wallSet | 0 < rad q.val} := by
      have hrad_c : ContinuousOn (fun q : wallSet ↦ rad q.val) {q : wallSet | 0 < rad q.val} :=
        (continuous_rad.comp continuous_subtypeVal).continuousOn
      have halp_c : ContinuousOn (fun q : wallSet ↦ alpha q.val.2.2)
          {q : wallSet | 0 < rad q.val} :=
        (continuous_alpha.comp
          (continuous_snd.comp (continuous_snd.comp continuous_subtypeVal))).continuousOn
      have hadv_c : ContinuousOn (fun q : wallSet ↦ advRad (rad q.val) (alpha q.val.2.2))
          {q : wallSet | 0 < rad q.val} := by
        refine (hrad_c.add (halp_c.mul (continuousOn_const.sub hrad_c))).div
          (continuousOn_const.add (halp_c.mul (continuousOn_const.sub hrad_c))) fun q _ ↦ ?_
        have hqrad : rad q.val ≤ 1 := by
          rcases q.property with ⟨hr, _⟩ | ⟨t, ht, z, _, hqeq⟩
          · exact hr.le
          · rw [hqeq, rad_spiralPt ht z]; exact (rho_lt_one ht).le
        have hqz : 0 ≤ q.val.2.2 := by
          rcases q.property with ⟨_, hz⟩ | ⟨_, _, _, hz, hqeq⟩
          · exact hz.1
          · rw [hqeq]; exact hz.1
        exact ne_of_gt (advRad_denom_pos hqrad (alpha_nonneg hqz))
      have hk_c : ContinuousOn (fun q : wallSet ↦ advRad (rad q.val) (alpha q.val.2.2) / rad q.val)
          {q : wallSet | 0 < rad q.val} :=
        hadv_c.div hrad_c fun q hq ↦ ne_of_gt hq
      have hx_c : ContinuousOn (fun q : wallSet ↦ q.val.1) {q : wallSet | 0 < rad q.val} :=
        (continuous_fst.comp continuous_subtypeVal).continuousOn
      have hy_c : ContinuousOn (fun q : wallSet ↦ q.val.2.1) {q : wallSet | 0 < rad q.val} :=
        (continuous_fst.comp (continuous_snd.comp continuous_subtypeVal)).continuousOn
      have hcos_c : ContinuousOn (fun q : wallSet ↦ Real.cos (alpha q.val.2.2))
          {q : wallSet | 0 < rad q.val} := Real.continuous_cos.comp_continuousOn halp_c
      have hsin_c : ContinuousOn (fun q : wallSet ↦ Real.sin (alpha q.val.2.2))
          {q : wallSet | 0 < rad q.val} := Real.continuous_sin.comp_continuousOn halp_c
      have hz_c : ContinuousOn (fun q : wallSet ↦ zeta q.val.2.2) {q : wallSet | 0 < rad q.val} :=
        (continuous_zeta.comp
          (continuous_snd.comp (continuous_snd.comp continuous_subtypeVal))).continuousOn
      exact (hk_c.mul ((hx_c.mul hcos_c).sub (hy_c.mul hsin_c))).prodMk <|
        (hk_c.mul ((hx_c.mul hsin_c).add (hy_c.mul hcos_c))).prodMk hz_c
    have heq : ∀ q : wallSet, 0 < rad q.val → gAmb q.val = gOuter q.val := by
      intro q hq
      rcases q.property with hC | ⟨t, ht, z, hz, hqeq⟩
      · rw [gAmb_eq_on_cyl hC]; simp only [gOuter, hC.1, advRad_one, ne_eq, one_ne_zero,
          not_false_eq_true, div_self, one_mul]
      · have htpos : 0 < t := by
          by_contra hle
          push Not at hle
          have ht0 : t = 0 := le_antisymm hle ht
          subst ht0
          rw [hqeq, rad_spiralPt le_rfl z, rho, zero_div] at hq
          exact lt_irrefl 0 hq
        rw [hqeq, gAmb_eq_on_spiral ht hz, gOuter_eq_spiralPt htpos hz.1]
    have hca : ContinuousAt (fun q : wallSet ↦ gOuter q.val) ⟨p, hp⟩ :=
      hcont_outer.continuousAt (hopen.mem_nhds hr_pos)
    refine hca.congr ?_
    exact Filter.mem_of_superset (hopen.mem_nhds hr_pos) fun q hq ↦ (heq q hq).symm

private lemma continuousOn_gAmb_kinSet : ContinuousOn gAmb kinSet := by
  have hD : ContinuousOn gAmb diskSet :=
    continuousOn_id.congr fun p hp ↦ gAmb_eq_on_disk hp
  exact hD.union_of_isClosed continuousOn_gAmb_wallSet isClosed_diskSet isClosed_wallSet

/-- Second continuous self-map `g : KinSpace → KinSpace`. -/
private def gMap (p : KinSpace) : KinSpace := ⟨gAmb p.val, gAmb_mem_kinSet p.property⟩

private lemma continuous_gMap : Continuous gMap :=
  (continuousOn_iff_continuous_domRestrict.1 continuousOn_gAmb_kinSet).subtype_mk _

/-! ### Part 5: `gMap ∘ hMap` has no fixed points -/

private lemma zeta_eq_self_iff {z : ℝ} (hz : z ∈ Icc (0 : ℝ) 1) :
    zeta z = z ↔ z = 0 ∨ z = 1 := by
  constructor
  · intro h
    by_cases h1 : 2 * z ≤ 1
    · rw [zeta, min_eq_left h1] at h; exact Or.inl (by linarith)
    · rw [zeta, min_eq_right (le_of_not_ge h1)] at h; exact Or.inr h.symm
  · rintro (rfl | rfl) <;> simp [zeta]

private theorem kinSpace_not_fixedPointProperty : ¬FixedPointProperty KinSpace := by
  intro hFPP
  obtain ⟨⟨p, hp⟩, hfix⟩ := hFPP.out (gMap ∘ hMap) (continuous_gMap.comp continuous_hMap)
  have hpeq : gAmb (hAmb p) = p := congrArg Subtype.val hfix
  rcases hp with hD | (hC | ⟨t, ht, z, hz, rfl⟩)
  · by_cases hle : rad p ≤ r0
    · have hh : hAmb p = spiralPt 0 (1 - rad p / r0) := by
        have h1 : 1 - rad p / r0 ≤ 1 := by linarith [div_nonneg (rad_nonneg p) r0_pos.le]
        have h0 : 0 ≤ 1 - rad p / r0 := by
          rw [sub_nonneg, div_le_one r0_pos]; exact hle
        simp only [hAmb, hScale, hle, ↓reduceIte, zero_mul, hD.2, max_eq_right h0, zero_add,
            min_eq_right h1, spiralPt, rho, div_one, cos_zero, mul_one, sin_zero, mul_zero]
      have hz_in : 1 - rad p / r0 ∈ Icc (0 : ℝ) 1 :=
        ⟨by rw [sub_nonneg, div_le_one r0_pos]; exact hle,
         by linarith [div_nonneg (rad_nonneg p) r0_pos.le]⟩
      rw [hh, gAmb_eq_on_spiral le_rfl hz_in] at hpeq
      rcases eq_or_lt_of_le hle with hr0 | hlt
      · have hz0 : 1 - rad p / r0 = 0 := by rw [hr0, div_self (ne_of_gt r0_pos), sub_self]
        rw [hz0] at hpeq
        simp only [alpha, zeta, min_eq_left (by norm_num : (0 : ℝ) ≤ 1 / 2), mul_zero, add_zero,
          min_eq_left zero_le_one, spiralPt, rho, zero_div, zero_mul] at hpeq
        have hrp : rad p = 0 := by rw [← hpeq]; simp only [rad, ne_eq, OfNat.ofNat_ne_zero,
            not_false_eq_true, zero_pow, add_zero, sqrt_zero]
        linarith [r0_pos]
      · have hpos : 0 < 1 - rad p / r0 := by rw [sub_pos, div_lt_one r0_pos]; exact hlt
        have hz' : zeta (1 - rad p / r0) = 0 := (congrArg (fun q : R3 ↦ q.2.2) hpeq).trans hD.2
        have hzp : 0 < zeta (1 - rad p / r0) := lt_min (by linarith) zero_lt_one
        linarith
    · push Not at hle
      have hhD : hAmb p ∈ diskSet := by
        have hmax : max (0 : ℝ) (1 - rad p / r0) = 0 :=
          max_eq_left (by rw [sub_nonpos, one_le_div r0_pos]; exact hle.le)
        have hz0 : min (1 : ℝ) (p.2.2 + max 0 (1 - rad p / r0)) = 0 := by
          rw [hD.2, hmax, add_zero, min_eq_right zero_le_one]
        have hsc : hScale (rad p) = -(qRad (rad p) / rad p) := by
          simp only [hScale, not_le_of_gt hle, ↓reduceIte]
        have hrpos : 0 < rad p := lt_trans r0_pos hle
        have hrad' : rad (hAmb p) = qRad (rad p) := by
          rw [rad, hAmb, hsc]
          have hsq : (-(qRad (rad p) / rad p) * p.1) ^ 2 +
              (-(qRad (rad p) / rad p) * p.2.1) ^ 2 = qRad (rad p) ^ 2 := by
            calc _ = (qRad (rad p) / rad p) ^ 2 * (p.1 ^ 2 + p.2.1 ^ 2) := by ring
              _ = (qRad (rad p) / rad p) ^ 2 * rad p ^ 2 := by rw [← rad_sq p]
              _ = qRad (rad p) ^ 2 := by field_simp [ne_of_gt hrpos]
          rw [hsq, Real.sqrt_sq (qRad_nonneg hle.le)]
        refine ⟨?_, hz0⟩
        rw [hrad']
        rcases eq_or_lt_of_le hD.1 with hr1 | hrlt
        · rw [hr1, qRad_one]
        · exact (qRad_lt_self hle.le hrlt).le.trans hD.1
      rw [gAmb_eq_on_disk hhD] at hpeq
      have hsc : hScale (rad p) = -(qRad (rad p) / rad p) := by
        simp only [hScale, not_le_of_gt hle, ↓reduceIte]
      rcases eq_or_lt_of_le hD.1 with hr1 | hrlt
      · have hsc1 : hScale (rad p) = -1 := by rw [hsc, hr1, qRad_one, div_one]
        have hx : -p.1 = p.1 := by simpa [hAmb, hsc1] using congrArg Prod.fst hpeq
        have hy : -p.2.1 = p.2.1 := by simpa [hAmb, hsc1] using congrArg (fun q : R3 ↦ q.2.1) hpeq
        have hx0 : p.1 = 0 := by linarith
        have hy0 : p.2.1 = 0 := by linarith
        have hr0' : rad p = 0 := by simp only [rad, hx0, ne_eq, OfNat.ofNat_ne_zero,
            not_false_eq_true, zero_pow, hy0, add_zero, sqrt_zero]
        linarith
      · have hrpos : 0 < rad p := lt_trans r0_pos hle
        have hrad' : rad (hAmb p) = qRad (rad p) := by
          rw [rad, hAmb, hsc]
          have hsq : (-(qRad (rad p) / rad p) * p.1) ^ 2 +
              (-(qRad (rad p) / rad p) * p.2.1) ^ 2 = qRad (rad p) ^ 2 := by
            calc _ = (qRad (rad p) / rad p) ^ 2 * (p.1 ^ 2 + p.2.1 ^ 2) := by ring
              _ = (qRad (rad p) / rad p) ^ 2 * rad p ^ 2 := by rw [← rad_sq p]
              _ = qRad (rad p) ^ 2 := by field_simp [ne_of_gt hrpos]
          rw [hsq, Real.sqrt_sq (qRad_nonneg hle.le)]
        have hqeq : qRad (rad p) = rad p := by rw [← hrad', hpeq]
        exact ne_of_lt (qRad_lt_self hle.le hrlt) hqeq
  · have hnotle : ¬(rad p ≤ r0) := by rw [hC.1]; exact not_le_of_gt r0_lt_one
    have hmax : max (0 : ℝ) (1 - rad p / r0) = 0 :=
      max_eq_left (by rw [hC.1, sub_nonpos, one_le_div r0_pos]; exact r0_lt_one.le)
    have hsc : hScale (rad p) = -1 := by
      rw [hScale, hC.1]
      simp only [not_le_of_gt r0_lt_one, ↓reduceIte, qRad_one, div_one]
    have hhC : hAmb p = (-p.1, -p.2.1, p.2.2) := by
      simp only [hAmb, hsc, neg_mul, one_mul, hmax, add_zero, min_eq_right hC.2.2]
    have hmemC : (-p.1, -p.2.1, p.2.2) ∈ cylSet := by
      refine ⟨?_, hC.2⟩
      rw [rad]
      have : (-p.1) ^ 2 + (-p.2.1) ^ 2 = p.1 ^ 2 + p.2.1 ^ 2 := by ring
      rw [this]; exact hC.1
    rw [hhC, gAmb_eq_on_cyl hmemC] at hpeq
    have hzfix : zeta p.2.2 = p.2.2 := congrArg (fun q : R3 ↦ q.2.2) hpeq
    rcases (zeta_eq_self_iff hC.2).1 hzfix with hz0 | hz1
    · have halp : alpha p.2.2 = 0 := by simp [alpha, hz0]
      have hx : -p.1 = p.1 := by simpa [halp] using congrArg Prod.fst hpeq
      have hy : -p.2.1 = p.2.1 := by simpa [halp] using congrArg (fun q : R3 ↦ q.2.1) hpeq
      have hr0' : rad p = 0 := by simp [rad, show p.1 = 0 by linarith, show p.2.1 = 0 by linarith]
      linarith [hC.1]
    · have halp : alpha p.2.2 = 3 * Real.pi / 2 := by
        rw [alpha, hz1, min_eq_right (by norm_num : (1 / 2 : ℝ) ≤ 1)]; ring
      have hcos : Real.cos (3 * Real.pi / 2) = 0 := by
        rw [show (3 * Real.pi / 2 : ℝ) = Real.pi / 2 + Real.pi by ring, Real.cos_add_pi,
          Real.cos_pi_div_two, neg_zero]
      have hsin : Real.sin (3 * Real.pi / 2) = -1 := by
        rw [show (3 * Real.pi / 2 : ℝ) = Real.pi / 2 + Real.pi by ring, Real.sin_add_pi,
          Real.sin_pi_div_two]
      have hx : -p.2.1 = p.1 := by simpa only [halp, hcos, mul_zero, hsin, mul_neg, mul_one,
          neg_neg, zero_sub] using congrArg Prod.fst hpeq
      have hy : p.1 = p.2.1 := by
        simpa only [halp, hsin, mul_neg, mul_one, neg_neg, hcos, mul_zero,
            add_zero] using congrArg (fun q : R3 ↦ q.2.1) hpeq
      have hr0' : rad p = 0 := by simp only [rad, show p.1 = 0 by linarith, ne_eq,
          OfNat.ofNat_ne_zero, not_false_eq_true, zero_pow, show p.2.1 = 0 by linarith, add_zero,
          sqrt_zero]
      linarith [hC.1]
  · by_cases hlt : t < Real.pi
    · have hrlt : rad (spiralPt t z) < r0 := by
        rw [rad_spiralPt ht z, r0]; exact rho_strictMono ht Real.pi_pos.le hlt
      set zh := min 1 (z + max 0 (1 - rad (spiralPt t z) / r0))
      have hh : hAmb (spiralPt t z) = spiralPt 0 zh := by
        have hsc0 : hScale (rad (spiralPt t z)) = 0 := by simp only [hScale, hrlt.le, ↓reduceIte]
        rw [hAmb, hsc0]
        simp only [spiralPt, rho, zero_mul, zero_add, div_one, cos_zero, mul_one, sin_zero,
            mul_zero, zh]
      have hzh_in : zh ∈ Icc (0 : ℝ) 1 :=
        ⟨le_min zero_le_one (add_nonneg hz.1 (le_max_left _ _)), min_le_left _ _⟩
      rw [hh, gAmb_eq_on_spiral le_rfl hzh_in] at hpeq
      obtain ⟨hteq, hzeq⟩ := spiralPt_inj (add_nonneg le_rfl (alpha_nonneg hzh_in.1)) ht hpeq
      rcases eq_or_lt_of_le hz.2 with rfl | hzlt
      · have hzh1 : zh = 1 :=
          min_eq_left (by linarith [le_max_left (0 : ℝ) (1 - rad (spiralPt t 1) / r0)])
        rw [hzh1, zero_add, alpha, min_eq_right (by norm_num : (1 / 2 : ℝ) ≤ 1)] at hteq
        linarith [Real.pi_pos]
      · have hgap : 0 < 1 - rad (spiralPt t z) / r0 := by
          rw [sub_pos, div_lt_one r0_pos]; exact hrlt
        have hzh_gt : z < zh :=
          lt_min hzlt (by linarith [le_max_right (0 : ℝ) (1 - rad (spiralPt t z) / r0)])
        have hzeta_ge : zh ≤ zeta zh := by
          rw [zeta]; exact le_min (by linarith [hzh_in.1]) hzh_in.2
        linarith
    · push Not at hlt
      have hrge : r0 ≤ rad (spiralPt t z) := by
        rw [rad_spiralPt ht z, r0]
        rcases eq_or_lt_of_le hlt with rfl | hgt
        · exact le_rfl
        · exact (rho_strictMono Real.pi_pos.le ht hgt).le
      have hmax : max (0 : ℝ) (1 - rad (spiralPt t z) / r0) = 0 :=
        max_eq_left (by rw [sub_nonpos, one_le_div r0_pos]; exact hrge)
      have hh : hAmb (spiralPt t z) = spiralPt (t - Real.pi) z := by
        rcases eq_or_lt_of_le hlt with rfl | hgt
        · have hsc0 : hScale (rad (spiralPt Real.pi z)) = 0 := by
            simp only [hScale, le_refl, rad_spiralPt Real.pi_pos.le z, r0, ↓reduceIte]
          rw [hAmb, hsc0, hmax]
          simp only [spiralPt, rho, cos_pi, mul_neg, mul_one, sin_pi, mul_zero, zero_mul, neg_zero,
              add_zero, min_eq_right hz.2, sub_self, zero_add, div_one, cos_zero, sin_zero]
        · have hrgt : r0 < rad (spiralPt t z) := by
            rw [rad_spiralPt ht z, r0]; exact rho_strictMono Real.pi_pos.le ht hgt
          have hsc : hScale (rad (spiralPt t z)) = -(rho (t - Real.pi) / rho t) := by
            rw [hScale]
            simp only [not_le_of_gt hrgt, ↓reduceIte]
            rw [rad_spiralPt ht z, qRad_rho hlt]
          have hrhopos : 0 < rho t := by
            rw [← rad_spiralPt ht z]; exact lt_trans r0_pos hrgt
          have hx : -(rho (t - Real.pi) / rho t) * (rho t * Real.cos t) =
              rho (t - Real.pi) * Real.cos (t - Real.pi) := by
            rw [Real.cos_sub_pi]; field_simp [ne_of_gt hrhopos]
          have hy : -(rho (t - Real.pi) / rho t) * (rho t * Real.sin t) =
              rho (t - Real.pi) * Real.sin (t - Real.pi) := by
            rw [Real.sin_sub_pi]; field_simp [ne_of_gt hrhopos]
          rw [hAmb, hsc, hmax]
          simp only [spiralPt, add_zero, min_eq_right hz.2, hx, hy]
      rw [hh, gAmb_eq_on_spiral (by linarith) hz] at hpeq
      obtain ⟨hteq, hzeq⟩ :=
        spiralPt_inj (add_nonneg (by linarith) (alpha_nonneg hz.1)) ht hpeq
      rcases (zeta_eq_self_iff hz).1 hzeq with rfl | rfl
      · simp only [alpha, min_eq_left (by norm_num : (0 : ℝ) ≤ 1 / 2), mul_zero, add_zero] at hteq
        linarith [Real.pi_pos]
      · simp only [alpha, min_eq_right (by norm_num : (1 / 2 : ℝ) ≤ 1)] at hteq
        linarith [Real.pi_pos]

open FrontierMined in
/-- There exists a compact, contractible Polish space failing the fixed-point property. -/
theorem solution :
    PolishSpacesRowMUA3x033ContractibleAndNotFixedPointPropertyAndCompact :=
  ⟨KinSpace, inferInstance, kinSpace_compact, kinSpace_completelyMetrizable,
    kinSpace_contractible, kinSpace_not_fixedPointProperty, kinSpace_separable⟩

end

end TopologyByExample.OpenProblems.Solutions.TbeOp5386

end
end _Consolidated_006

-- Source: TbeOp5392.lean
section _Consolidated_007

/-!
# Solution to TBE-OP-5392

We prove
`FrontierMined.PolishSpacesRowMUA3x039LocallyConnectedAndNotCountableDimensionalAndWeaklH2D1F34`:
there exists a locally connected, weakly infinite-dimensional Polish space that is not
countable-dimensional.

## Construction

Let `f : (ℕ → Bool) → PolCompactum` be a continuous surjection from the Cantor space onto Pol's
weakly infinite-dimensional non-countable-dimensional compactum (by the Hausdorff–Alexandroff
theorem `exists_nat_bool_continuous_surjective_of_compact`). On `(ℕ → Bool) × unitInterval`,
consider the closed equivalence relation identifying `(c₁, t₁)` and `(c₂, t₂)` iff `t₁ = t₂` and:
- at `t₁ = 0`: `f c₁ = f c₂`,
- at `t₁ > 0`: `c₁ n = c₂ n` for all `n` with `(t₁ : ℝ) < (1 / 2) ^ n`.

The quotient `TreePol` is a compact metrizable (hence Polish) locally connected space (a Cantor
tree attached to `PolCompactum`). It contains a closed copy of `PolCompactum`, so it is not
countable-dimensional. For weak infinite-dimensionality, even-indexed partitions eliminate the
closed copy of `PolCompactum`, leaving a compact subset of a finite union of closed intervals
`T_N`, which is countable-dimensional and eliminated by the odd-indexed partitions.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5392

open Set Topology TopologicalSpace unitInterval PolishSpaces

noncomputable section

/-! ### Part 1: Cantor surjection onto `PolCompactum` and the tree quotient -/

/-- The Cantor space `ℕ → Bool`. -/
private abbrev Cantor : Type := ℕ → Bool

private lemma polCompactum_nonempty : Nonempty PolCompactum := by
  rcases polCompactum_hasIsolatedPoint with ⟨x, _⟩
  exact ⟨x⟩

private lemma exists_cantor_surj_pol :
    ∃ f : Cantor → PolCompactum, Continuous f ∧ Function.Surjective f := by
  have _ : CompactSpace PolCompactum := polCompactum_compact
  have _ : Nonempty PolCompactum := polCompactum_nonempty
  let _ : MetricSpace PolCompactum := metrizableSpaceMetric PolCompactum
  exact exists_nat_bool_continuous_surjective_of_compact PolCompactum

/-- A fixed continuous surjection from `Cantor` onto `PolCompactum`. -/
private def surjPol : Cantor → PolCompactum := exists_cantor_surj_pol.choose

private lemma continuous_surjPol : Continuous surjPol := exists_cantor_surj_pol.choose_spec.1

private lemma surjective_surjPol : Function.Surjective surjPol :=
  exists_cantor_surj_pol.choose_spec.2

/-- Equivalence relation on `Cantor × I` building a Cantor tree over `PolCompactum`. -/
private def treeRel (p q : Cantor × I) : Prop :=
  p.2 = q.2 ∧
    if p.2 = 0 then surjPol p.1 = surjPol q.1
    else ∀ n : ℕ, (p.2 : ℝ) < (1 / 2 : ℝ) ^ n → p.1 n = q.1 n

private lemma treeRel_refl (p : Cantor × I) : treeRel p p := by
  refine ⟨rfl, ?_⟩
  split_ifs
  · rfl
  · intro _ _; rfl

private lemma treeRel_symm {p q : Cantor × I} (h : treeRel p q) : treeRel q p := by
  rcases h with ⟨ht, hbody⟩
  refine ⟨ht.symm, ?_⟩
  rw [← ht]
  split_ifs with h0
  · simp only [h0, ↓reduceIte] at hbody; exact hbody.symm
  · simp only [h0, ↓reduceIte] at hbody; exact fun n hn ↦ (hbody n hn).symm

private lemma treeRel_trans {p q r : Cantor × I} (hpq : treeRel p q) (hqr : treeRel q r) :
    treeRel p r := by
  rcases hpq with ⟨ht1, hb1⟩
  rcases hqr with ⟨ht2, hb2⟩
  refine ⟨ht1.trans ht2, ?_⟩
  rw [← ht1] at hb2
  split_ifs with h0
  · simp only [h0, ↓reduceIte] at hb1 hb2; exact hb1.trans hb2
  · simp only [h0, ↓reduceIte] at hb1 hb2; exact fun n hn ↦ (hb1 n hn).trans (hb2 n hn)

private def treeSetoid : Setoid (Cantor × I) where
  r := treeRel
  iseqv := ⟨treeRel_refl, treeRel_symm, treeRel_trans⟩

/-- The locally connected Cantor-tree compactification over `PolCompactum`. -/
private def TreePol : Type := Quotient treeSetoid

private instance : TopologicalSpace TreePol := instTopologicalSpaceQuotient

/-- Quotient projection `Cantor × I → TreePol`. -/
private def qMap : Cantor × I → TreePol := Quotient.mk treeSetoid

private lemma continuous_qMap : Continuous qMap := continuous_quotient_mk'

private lemma surjective_qMap : Function.Surjective qMap := Quotient.mk_surjective

private lemma isQuotientMap_qMap : IsQuotientMap qMap := isQuotientMap_quotient_mk'

private lemma qMap_eq_iff (p q : Cantor × I) : qMap p = qMap q ↔ treeRel p q :=
  Quotient.eq (r := treeSetoid)

/-! ### Part 2: Closedness of `treeRel` and Polishness of `TreePol` -/

private lemma isClosed_treeRel :
    IsClosed {z : (Cantor × I) × (Cantor × I) | treeRel z.1 z.2} := by
  rw [← isOpen_compl_iff, isOpen_iff_mem_nhds]
  rintro ⟨⟨c₁, t₁⟩, ⟨c₂, t₂⟩⟩ hnot
  simp only [mem_compl_iff, mem_ofPred_eq, treeRel] at hnot
  by_cases ht : t₁ = t₂
  · subst ht
    by_cases h0 : t₁ = 0
    · subst h0
      have hne : surjPol c₁ ≠ surjPol c₂ := fun h ↦ hnot ⟨rfl, by simp only [↓reduceIte, h]⟩
      have hcne : c₁ ≠ c₂ := fun h ↦ hne (congrArg surjPol h)
      obtain ⟨N, hN⟩ : ∃ N : ℕ, c₁ N ≠ c₂ N := Function.ne_iff.1 hcne
      let U : Set ((Cantor × I) × (Cantor × I)) :=
        {z | z.1.1 N = c₁ N ∧ z.2.1 N = c₂ N ∧ (z.1.2 : ℝ) < (1 / 2 : ℝ) ^ N ∧
          (z.2.2 : ℝ) < (1 / 2 : ℝ) ^ N ∧ surjPol z.1.1 ≠ surjPol z.2.1}
      have hUo : IsOpen U := by
        have h1 : IsOpen {z : (Cantor × I) × (Cantor × I) | z.1.1 N = c₁ N} := by
          change IsOpen ((fun z : (Cantor × I) × (Cantor × I) ↦ z.1.1 N) ⁻¹' {c₁ N})
          exact (isOpen_discrete _).preimage
            ((continuous_apply N).comp (continuous_fst.comp continuous_fst))
        have h2 : IsOpen {z : (Cantor × I) × (Cantor × I) | z.2.1 N = c₂ N} := by
          change IsOpen ((fun z : (Cantor × I) × (Cantor × I) ↦ z.2.1 N) ⁻¹' {c₂ N})
          exact (isOpen_discrete _).preimage
            ((continuous_apply N).comp (continuous_fst.comp continuous_snd))
        have h3 : IsOpen {z : (Cantor × I) × (Cantor × I) | (z.1.2 : ℝ) < (1 / 2 : ℝ) ^ N} :=
          isOpen_lt (continuous_subtypeVal.comp (continuous_snd.comp continuous_fst))
            continuous_const
        have h4 : IsOpen {z : (Cantor × I) × (Cantor × I) | (z.2.2 : ℝ) < (1 / 2 : ℝ) ^ N} :=
          isOpen_lt (continuous_subtypeVal.comp (continuous_snd.comp continuous_snd))
            continuous_const
        have h5 : IsOpen {z : (Cantor × I) × (Cantor × I) | surjPol z.1.1 ≠ surjPol z.2.1} :=
          isOpen_ne_fun (continuous_surjPol.comp (continuous_fst.comp continuous_fst))
            (continuous_surjPol.comp (continuous_fst.comp continuous_snd))
        exact h1.inter (h2.inter (h3.inter (h4.inter h5)))
      have hmem : ((c₁, (0 : I)), (c₂, (0 : I))) ∈ U :=
        ⟨rfl, rfl, by positivity, by positivity, hne⟩
      refine Filter.mem_of_superset (hUo.mem_nhds hmem) ?_
      rintro ⟨⟨a, s⟩, ⟨b, u⟩⟩ ⟨haN, hbN, hsN, _, hfab⟩ hrel
      rcases hrel with ⟨hsu, hbody⟩
      by_cases hs0 : s = 0
      · simp only [hs0, ↓reduceIte] at hbody; exact hfab hbody
      · simp only [hs0, ↓reduceIte] at hbody; exact hN (haN.symm.trans ((hbody N hsN).trans hbN))
    · have hex : ∃ N : ℕ, (t₁ : ℝ) < (1 / 2 : ℝ) ^ N ∧ c₁ N ≠ c₂ N := by
        by_contra hall
        push Not at hall
        exact hnot ⟨rfl, by simp only [h0, ↓reduceIte]; exact hall⟩
      obtain ⟨N, htN, hN⟩ := hex
      have ht_pos : (0 : ℝ) < t₁ :=
        lt_of_le_of_ne t₁.property.1 (Ne.symm (Subtype.coe_ne_coe.2 h0))
      let U : Set ((Cantor × I) × (Cantor × I)) :=
        {z | z.1.1 N = c₁ N ∧ z.2.1 N = c₂ N ∧ (z.1.2 : ℝ) < (1 / 2 : ℝ) ^ N ∧
          (0 : ℝ) < z.1.2}
      have hUo : IsOpen U := by
        have h1 : IsOpen {z : (Cantor × I) × (Cantor × I) | z.1.1 N = c₁ N} := by
          change IsOpen ((fun z : (Cantor × I) × (Cantor × I) ↦ z.1.1 N) ⁻¹' {c₁ N})
          exact (isOpen_discrete _).preimage
            ((continuous_apply N).comp (continuous_fst.comp continuous_fst))
        have h2 : IsOpen {z : (Cantor × I) × (Cantor × I) | z.2.1 N = c₂ N} := by
          change IsOpen ((fun z : (Cantor × I) × (Cantor × I) ↦ z.2.1 N) ⁻¹' {c₂ N})
          exact (isOpen_discrete _).preimage
            ((continuous_apply N).comp (continuous_fst.comp continuous_snd))
        have h3 : IsOpen {z : (Cantor × I) × (Cantor × I) | (z.1.2 : ℝ) < (1 / 2 : ℝ) ^ N} :=
          isOpen_lt (continuous_subtypeVal.comp (continuous_snd.comp continuous_fst))
            continuous_const
        have h4 : IsOpen {z : (Cantor × I) × (Cantor × I) | (0 : ℝ) < z.1.2} :=
          isOpen_lt continuous_const
            (continuous_subtypeVal.comp (continuous_snd.comp continuous_fst))
        exact h1.inter (h2.inter (h3.inter h4))
      refine Filter.mem_of_superset (hUo.mem_nhds ⟨rfl, rfl, htN, ht_pos⟩) ?_
      rintro ⟨⟨a, s⟩, ⟨b, u⟩⟩ ⟨haN, hbN, hsN, hspos⟩ hrel
      rcases hrel with ⟨hsu, hbody⟩
      have hs0 : s ≠ 0 := fun h ↦ by rw [h] at hspos; exact lt_irrefl 0 hspos
      simp only [hs0, ↓reduceIte] at hbody
      exact hN (haN.symm.trans ((hbody N hsN).trans hbN))
  · let U : Set ((Cantor × I) × (Cantor × I)) := {z | z.1.2 ≠ z.2.2}
    have hUo : IsOpen U :=
      isOpen_ne_fun (continuous_snd.comp continuous_fst) (continuous_snd.comp continuous_snd)
    refine Filter.mem_of_superset (hUo.mem_nhds ht) ?_
    rintro ⟨⟨a, s⟩, ⟨b, u⟩⟩ hne hrel
    exact hne hrel.1

private lemma isClosedMap_qMap : IsClosedMap qMap := by
  intro K hKc
  rw [← isQuotientMap_qMap.isClosed_preimage]
  have heq : qMap ⁻¹' (qMap '' K) =
      Prod.snd '' ({z : (Cantor × I) × (Cantor × I) | treeRel z.1 z.2} ∩ (K ×ˢ univ)) := by
    ext x
    constructor
    · rintro ⟨y, hyK, hyx⟩
      exact ⟨(y, x), ⟨(qMap_eq_iff y x).1 hyx, ⟨hyK, trivial⟩⟩, rfl⟩
    · rintro ⟨⟨y, x'⟩, ⟨hyx, ⟨hyK, _⟩⟩, rfl⟩
      exact ⟨y, hyK, (qMap_eq_iff y x').2 hyx⟩
  rw [heq]
  have hcl : IsClosed ({z : (Cantor × I) × (Cantor × I) | treeRel z.1 z.2} ∩ (K ×ˢ univ)) :=
    isClosed_treeRel.inter (hKc.prod isClosed_univ)
  exact (hcl.isCompact.image continuous_snd).isClosed

private instance : CompactSpace TreePol := Quotient.compactSpace

private lemma isClosed_qMap_fiber (x : TreePol) : IsClosed (qMap ⁻¹' {x}) := by
  obtain ⟨p, rfl⟩ := surjective_qMap x
  have heq : qMap ⁻¹' {qMap p} =
      Prod.snd '' ({z : (Cantor × I) × (Cantor × I) | treeRel z.1 z.2} ∩ ({p} ×ˢ univ)) := by
    ext w
    constructor
    · intro h
      exact ⟨(p, w), ⟨(qMap_eq_iff p w).1 h.symm, ⟨rfl, trivial⟩⟩, rfl⟩
    · rintro ⟨⟨a, w'⟩, ⟨haw, ⟨rfl, _⟩⟩, rfl⟩
      exact ((qMap_eq_iff a w').2 haw).symm
  rw [heq]
  exact ((isClosed_treeRel.inter (isClosed_singleton.prod isClosed_univ)).isCompact.image
    continuous_snd).isClosed

private instance : T2Space TreePol := by
  refine ⟨fun x y hxy ↦ ?_⟩
  have hFx_cl : IsClosed (qMap ⁻¹' {x}) := isClosed_qMap_fiber x
  have hFy_cl : IsClosed (qMap ⁻¹' {y}) := isClosed_qMap_fiber y
  have hdisj : Disjoint (qMap ⁻¹' {x}) (qMap ⁻¹' {y}) :=
    (disjoint_singleton.2 hxy).preimage qMap
  obtain ⟨U, V, hUo, hVo, hFxU, hFyV, hUV⟩ := normal_separation hFx_cl hFy_cl hdisj
  let U' : Set TreePol := (qMap '' Uᶜ)ᶜ
  let V' : Set TreePol := (qMap '' Vᶜ)ᶜ
  have hU'o : IsOpen U' := (isClosedMap_qMap _ hUo.isClosed_compl).isOpen_compl
  have hV'o : IsOpen V' := (isClosedMap_qMap _ hVo.isClosed_compl).isOpen_compl
  have hxU' : x ∈ U' := by
    rintro ⟨p, hpUc, rfl⟩
    exact hpUc (hFxU rfl)
  have hyV' : y ∈ V' := by
    rintro ⟨p, hpVc, rfl⟩
    exact hpVc (hFyV rfl)
  refine ⟨U', V', hU'o, hV'o, hxU', hyV', Set.disjoint_left.2 fun z hzU' hzV' ↦ ?_⟩
  obtain ⟨p, rfl⟩ := surjective_qMap z
  have hpU : p ∈ U := by_contra fun hpUc ↦ hzU' ⟨p, hpUc, rfl⟩
  have hpV : p ∈ V := by_contra fun hpVc ↦ hzV' ⟨p, hpVc, rfl⟩
  exact Set.disjoint_left.1 hUV hpU hpV

private instance : SecondCountableTopology TreePol := by
  obtain ⟨B, hBc, -, hBbas⟩ := TopologicalSpace.exists_countable_basis (Cantor × I)
  have _ : Countable B := hBc.to_subtype
  let W : Finset B → Set TreePol := fun s ↦ (qMap '' (⋃ u ∈ s, u.val)ᶜ)ᶜ
  refine ⟨⟨range W, countable_range W,
    (isTopologicalBasis_of_isOpen_of_nhds ?_ ?_).eq_generateFrom⟩⟩
  · rintro _ ⟨s, rfl⟩
    have hUo : IsOpen (⋃ u ∈ s, u.val) :=
      isOpen_biUnion fun u _ ↦ hBbas.isOpen u.property
    exact (isClosedMap_qMap _ hUo.isClosed_compl).isOpen_compl
  · intro y O hyO hOo
    have hFcmp : IsCompact (qMap ⁻¹' {y}) := (isClosed_singleton.preimage continuous_qMap).isCompact
    have hpre_o : IsOpen (qMap ⁻¹' O) := hOo.preimage continuous_qMap
    let S : Set B := {u : B | u.val ⊆ qMap ⁻¹' O}
    have hcov : qMap ⁻¹' {y} ⊆ ⋃ u ∈ S, u.val := by
      intro p hp
      have hpO : p ∈ qMap ⁻¹' O := by
        have hpy : qMap p = y := hp
        simp only [mem_preimage, hpy, hyO]
      obtain ⟨U, hUB, hpU, hUO⟩ := hBbas.exists_subset_of_mem_open hpO hpre_o
      exact mem_iUnion₂.2 ⟨⟨U, hUB⟩, hUO, hpU⟩
    obtain ⟨t, htS, htfin, ht⟩ := hFcmp.elim_finite_subcover_image
      (fun u _ ↦ hBbas.isOpen u.property) hcov
    let s : Finset B := htfin.toFinset
    refine ⟨W s, mem_range_self s, ?_, ?_⟩
    · rintro ⟨p, hpnot, rfl⟩
      apply hpnot
      obtain ⟨u, hut, hpu⟩ := mem_iUnion₂.1 (ht rfl)
      exact mem_iUnion₂.2 ⟨u, htfin.mem_toFinset.2 hut, hpu⟩
    · intro z hzW
      obtain ⟨p, rfl⟩ := surjective_qMap z
      have hpU : p ∈ ⋃ u ∈ s, u.val := by_contra fun hnot ↦ hzW ⟨p, hnot, rfl⟩
      obtain ⟨u, hus, hpu⟩ := mem_iUnion₂.1 hpU
      exact htS (htfin.mem_toFinset.1 hus) hpu

private theorem treePol_metrizable : MetrizableSpace TreePol :=
  metrizableSpace_of_t3_secondCountable TreePol

private theorem treePol_completelyMetrizable : IsCompletelyMetrizableSpace TreePol := by
  have _ : MetrizableSpace TreePol := treePol_metrizable
  exact isCompletelyMetrizableSpace_of_metrizableSpace_of_weaklyLocallyCompactSpace

private theorem treePol_separable : SeparableSpace TreePol := inferInstance

/-! ### Part 3: Local connectedness of `TreePol` -/

/-- Cylinder in `Cantor` determined by a prefix of length `N`. -/
private def cyl (N : ℕ) (p : Fin N → Bool) : Set Cantor :=
  {a : Cantor | ∀ i : Fin N, a i.val = p i}

private lemma isOpen_cyl (N : ℕ) (p : Fin N → Bool) : IsOpen (cyl N p) := by
  have heq : cyl N p = ⋂ i : Fin N, (fun a : Cantor ↦ a i.val) ⁻¹' {p i} := by
    ext a; simp only [cyl, mem_ofPred_eq, mem_iInter, mem_preimage, mem_singleton_iff]
  rw [heq]
  exact isOpen_iInter_of_finite fun i ↦
    (isOpen_discrete _).preimage (continuous_apply i.val)

private lemma isClosed_cyl (N : ℕ) (p : Fin N → Bool) : IsClosed (cyl N p) := by
  have heq : cyl N p = ⋂ i : Fin N, (fun a : Cantor ↦ a i.val) ⁻¹' {p i} := by
    ext a; simp only [cyl, mem_ofPred_eq, mem_iInter, mem_preimage, mem_singleton_iff]
  rw [heq]
  exact isClosed_iInter fun i ↦
    (isClosed_discrete _).preimage (continuous_apply i.val)

private lemma mem_cyl_prefix (N : ℕ) (a : Cantor) : a ∈ cyl N (fun i : Fin N ↦ a i.val) :=
  fun _ ↦ rfl

private lemma locallyConnected_at_pos {c : Cantor} {t : I} (ht0 : t ≠ 0)
    {U : Set TreePol} (hUo : IsOpen U) (hyU : qMap (c, t) ∈ U) :
    ∃ V : Set TreePol, V ∈ 𝓝 (qMap (c, t)) ∧ V ⊆ U ∧ IsPreconnected V := by
  classical
  have ht_pos : (0 : ℝ) < t := lt_of_le_of_ne t.property.1 (Ne.symm (Subtype.coe_ne_coe.2 ht0))
  have hexN : ∃ n : ℕ, (1 / 2 : ℝ) ^ n ≤ t := by
    obtain ⟨n, hn⟩ := exists_pow_lt_of_lt_one ht_pos (by norm_num : (1 / 2 : ℝ) < 1)
    exact ⟨n, hn.le⟩
  let N₀ : ℕ := Nat.find hexN
  have hN₀_le : (1 / 2 : ℝ) ^ N₀ ≤ t := Nat.find_spec hexN
  have hlt_iff : ∀ n : ℕ, (t : ℝ) < (1 / 2 : ℝ) ^ n ↔ n < N₀ := fun n ↦ by
    constructor
    · intro hlt
      by_contra hge
      push Not at hge
      have hpow : (1 / 2 : ℝ) ^ n ≤ (1 / 2 : ℝ) ^ N₀ :=
        pow_le_pow_of_le_one (by positivity) (by norm_num) hge
      linarith
    · intro hlt
      exact lt_of_not_ge (Nat.find_min hexN hlt)
  let S : Set Cantor := cyl N₀ (fun i : Fin N₀ ↦ c i.val)
  have hSo : IsOpen S := isOpen_cyl N₀ _
  have hSc : IsCompact S := (isClosed_cyl N₀ _).isCompact
  have hSt_sub : S ×ˢ ({t} : Set I) ⊆ qMap ⁻¹' U := by
    rintro ⟨a, s⟩ ⟨haS, hs⟩
    dsimp only at hs
    rw [mem_singleton_iff] at hs
    subst s
    have hrel : treeRel (a, t) (c, t) := by
      refine ⟨rfl, ?_⟩
      simp only [ht0, ↓reduceIte]
      intro n hn
      exact haS ⟨n, (hlt_iff n).1 hn⟩
    have hqeq : qMap (a, t) = qMap (c, t) := (qMap_eq_iff _ _).2 hrel
    change qMap (a, t) ∈ U
    rw [hqeq]
    exact hyU
  have hpre_o : IsOpen (qMap ⁻¹' U) := hUo.preimage continuous_qMap
  have hex_tube : ∃ J : Set I, IsOpen J ∧ t ∈ J ∧ S ×ˢ J ⊆ qMap ⁻¹' U := by
    have hsub : S ×ˢ ({t} : Set I) ⊆ qMap ⁻¹' U := hSt_sub
    obtain ⟨A, B, hAo, hBo, hSA, htB, hABU⟩ :=
      generalized_tube_lemma hSc isCompact_singleton hpre_o hsub
    exact ⟨B, hBo, htB rfl, (Set.prod_mono hSA Subset.rfl).trans hABU⟩
  obtain ⟨J, hJo, htJ, hSJU⟩ := hex_tube
  obtain ⟨ε₁, hε₁, hballJ⟩ := Metric.isOpen_iff.1 hJo t htJ
  let gap : ℝ := if h : 0 < N₀ then (1 / 2 : ℝ) ^ (N₀ - 1) - (t : ℝ) else 1
  have hgap_pos : 0 < gap := by
    dsimp only [gap]
    split_ifs with h
    · have hlt : (t : ℝ) < (1 / 2 : ℝ) ^ (N₀ - 1) := (hlt_iff (N₀ - 1)).2 (by omega)
      linarith
    · norm_num
  set δ := min (min ε₁ (t : ℝ)) gap
  have hδ : 0 < δ := lt_min (lt_min hε₁ ht_pos) hgap_pos
  let K : Set I := {s : I | |(s : ℝ) - (t : ℝ)| < δ}
  have hKo : IsOpen K :=
    isOpen_lt ((continuous_subtypeVal.sub continuous_const).abs) continuous_const
  have htK : t ∈ K := by simp only [mem_ofPred_eq, sub_self, abs_zero, hδ, K]
  have hKJ : K ⊆ J := fun s hs ↦ hballJ (by
    rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq]
    exact lt_of_lt_of_le hs ((min_le_left _ _).trans (min_le_left _ _)))
  have hKpos : ∀ s ∈ K, (0 : ℝ) < s := fun s hs ↦ by
    have h1 : |(s : ℝ) - (t : ℝ)| < t :=
      lt_of_lt_of_le hs ((min_le_left _ _).trans (min_le_right _ _))
    linarith [(abs_lt.1 h1).1]
  have hKlt : ∀ s ∈ K, ∀ n : ℕ, n < N₀ → (s : ℝ) < (1 / 2 : ℝ) ^ n := fun s hs n hn ↦ by
    have hNpos : 0 < N₀ := by omega
    have h1 : |(s : ℝ) - (t : ℝ)| < (1 / 2 : ℝ) ^ (N₀ - 1) - (t : ℝ) := by
      have hle : δ ≤ gap := min_le_right _ _
      simp only [gap, hNpos, ↓reduceDIte] at hle
      exact lt_of_lt_of_le hs hle
    have hs_lt : (s : ℝ) < (1 / 2 : ℝ) ^ (N₀ - 1) := by linarith [(abs_lt.1 h1).2]
    have hpow : (1 / 2 : ℝ) ^ (N₀ - 1) ≤ (1 / 2 : ℝ) ^ n :=
      pow_le_pow_of_le_one (by positivity) (by norm_num) (by omega)
    exact lt_of_lt_of_le hs_lt hpow
  let V : Set TreePol := qMap '' (S ×ˢ K)
  have hVpre : qMap ⁻¹' V = S ×ˢ K := by
    ext ⟨a, s⟩
    simp only [mem_preimage, mem_image, Prod.exists, mem_prod, V]
    constructor
    · rintro ⟨b, u, ⟨hbS, huK⟩, hq⟩
      have hrel := (qMap_eq_iff (b, u) (a, s)).1 hq
      rcases hrel with ⟨hsu, hbody⟩
      subst hsu
      have hu0 : u ≠ 0 := fun h ↦ by
        have := hKpos u huK; rw [h] at this; exact lt_irrefl 0 this
      simp only [hu0, ↓reduceIte] at hbody
      refine ⟨fun i ↦ ?_, huK⟩
      exact (hbody i.val (hKlt u huK i.val i.isLt)).symm.trans (hbS i)
    · intro h
      exact ⟨a, s, h, rfl⟩
  have hVo : IsOpen V := isQuotientMap_qMap.isOpen_preimage.1 (hVpre ▸ hSo.prod hKo)
  have hyV : qMap (c, t) ∈ V := ⟨(c, t), ⟨mem_cyl_prefix N₀ c, htK⟩, rfl⟩
  have hVU : V ⊆ U := by
    rintro _ ⟨⟨a, s⟩, ⟨haS, hsK⟩, rfl⟩
    exact hSJU ⟨haS, hKJ hsK⟩
  have hVconn : IsPreconnected V := by
    have hKconv : Convex ℝ ((Subtype.val : I → ℝ) '' K) := by
      intro x hx y hy u v hu hv huv
      obtain ⟨sx, hsx, rfl⟩ := hx
      obtain ⟨sy, hsy, rfl⟩ := hy
      have hval_in : u * (sx : ℝ) + v * (sy : ℝ) ∈ I :=
        (convex_Icc (0 : ℝ) 1) sx.property sy.property hu hv huv
      refine ⟨⟨_, hval_in⟩, ?_, rfl⟩
      change |u * (sx : ℝ) + v * (sy : ℝ) - (t : ℝ)| < δ
      have heq : u * (sx : ℝ) + v * (sy : ℝ) - (t : ℝ) =
          u * ((sx : ℝ) - (t : ℝ)) + v * ((sy : ℝ) - (t : ℝ)) := by
        calc u * (sx : ℝ) + v * (sy : ℝ) - (t : ℝ)
            = u * (sx : ℝ) + v * (sy : ℝ) - (u + v) * (t : ℝ) := by rw [huv, one_mul]
          _ = u * ((sx : ℝ) - (t : ℝ)) + v * ((sy : ℝ) - (t : ℝ)) := by ring
      rw [heq]
      have h1 : |u * ((sx : ℝ) - (t : ℝ)) + v * ((sy : ℝ) - (t : ℝ))| ≤
          u * |(sx : ℝ) - (t : ℝ)| + v * |(sy : ℝ) - (t : ℝ)| := by
        calc |u * ((sx : ℝ) - (t : ℝ)) + v * ((sy : ℝ) - (t : ℝ))|
            ≤ |u * ((sx : ℝ) - (t : ℝ))| + |v * ((sy : ℝ) - (t : ℝ))| := abs_add_le _ _
          _ = u * |(sx : ℝ) - (t : ℝ)| + v * |(sy : ℝ) - (t : ℝ)| := by
              rw [abs_mul, abs_mul, abs_of_nonneg hu, abs_of_nonneg hv]
      rcases eq_or_lt_of_le hu with rfl | hupos
      · have hv1 : v = 1 := by linarith
        subst hv1
        have hsy' : |(sy : ℝ) - (t : ℝ)| < δ := hsy
        simpa only [zero_mul, one_mul, zero_add] using hsy'
      · have hlt1 : u * |(sx : ℝ) - (t : ℝ)| < u * δ := mul_lt_mul_of_pos_left hsx hupos
        have hle2 : v * |(sy : ℝ) - (t : ℝ)| ≤ v * δ := mul_le_mul_of_nonneg_left hsy.le hv
        nlinarith
    have hKconn : IsPreconnected K :=
      Topology.IsInducing.subtypeVal.isPreconnected_image.1 hKconv.isPreconnected
    have hVeq : V = ⋃₀ ((fun a : Cantor ↦ qMap '' (({a} : Set Cantor) ×ˢ K)) '' S) := by
      ext z
      simp only [V, mem_image, mem_prod, Prod.exists, mem_sUnion, exists_exists_and_eq_and,
        mem_singleton_iff]
      constructor
      · rintro ⟨a, s, ⟨haS, hsK⟩, rfl⟩
        exact ⟨a, haS, a, s, ⟨rfl, hsK⟩, rfl⟩
      · rintro ⟨a, haS, a', s, ⟨rfl, hsK⟩, rfl⟩
        exact ⟨a', s, ⟨haS, hsK⟩, rfl⟩
    rw [hVeq]
    refine isPreconnected_sUnion (qMap (c, t)) _ ?_ ?_
    · rintro _ ⟨a, haS, rfl⟩
      have hrel : treeRel (a, t) (c, t) := by
        refine ⟨rfl, ?_⟩
        simp only [ht0, ↓reduceIte]
        intro n hn
        exact haS ⟨n, (hlt_iff n).1 hn⟩
      exact ⟨(a, t), ⟨rfl, htK⟩, (qMap_eq_iff _ _).2 hrel⟩
    · rintro _ ⟨a, _, rfl⟩
      exact (isPreconnected_singleton.prod hKconn).image qMap continuous_qMap.continuousOn
  exact ⟨V, hVo.mem_nhds hyV, hVU, hVconn⟩

private lemma locallyConnected_at_zero {c : Cantor}
    {U : Set TreePol} (hUo : IsOpen U) (hyU : qMap (c, 0) ∈ U) :
    ∃ V : Set TreePol, V ∈ 𝓝 (qMap (c, 0)) ∧ V ⊆ U ∧ IsPreconnected V := by
  classical
  let F : Set Cantor := {a : Cantor | surjPol a = surjPol c}
  have hFc : IsCompact F :=
    (isClosed_eq continuous_surjPol continuous_const).isCompact
  have hpre_o : IsOpen (qMap ⁻¹' U) := hUo.preimage continuous_qMap
  have hF_sub : ∀ a ∈ F, ∃ n : ℕ,
      cyl n (fun i : Fin n ↦ a i.val) ×ˢ Icc (0 : I) ⟨(1 / 2 : ℝ) ^ n, by positivity,
        pow_le_one₀ (by positivity) (by norm_num)⟩ ⊆ qMap ⁻¹' U := by
    intro a ha
    have haF : surjPol a = surjPol c := ha
    have haU : (a, (0 : I)) ∈ qMap ⁻¹' U := by
      change qMap (a, 0) ∈ U
      have hqeq : qMap (a, 0) = qMap (c, 0) :=
        (qMap_eq_iff _ _).2 ⟨rfl, by simp only [↓reduceIte, haF]⟩
      rwa [hqeq]
    obtain ⟨A, B, hAo, hBo, haA, h0B, hABU⟩ := isOpen_prod_iff.1 hpre_o a 0 haU
    have hA_nhds : A ∈ 𝓝 a := hAo.mem_nhds haA
    rw [nhds_pi] at hA_nhds
    obtain ⟨s, hsfin, tS, htS, hsubA⟩ := Filter.mem_pi.1 hA_nhds
    obtain ⟨ε, hε, hballB⟩ := Metric.isOpen_iff.1 hBo 0 h0B
    obtain ⟨n₁, hn₁⟩ := exists_pow_lt_of_lt_one hε (by norm_num : (1 / 2 : ℝ) < 1)
    let Nmax : ℕ := hsfin.toFinset.sup id + 1
    let n := max n₁ Nmax
    refine ⟨n, fun ⟨b, r⟩ ⟨hb, hr⟩ ↦ hABU ⟨hsubA ?_, hballB ?_⟩⟩
    · intro k hk
      have hkfin : k ∈ hsfin.toFinset := hsfin.mem_toFinset.2 hk
      have hkn : k < n := lt_of_lt_of_le (Nat.lt_succ_of_le (Finset.le_sup (f := id) hkfin))
        (le_max_right _ _)
      have hbk : b k = a k := hb ⟨k, hkn⟩
      dsimp only
      rw [hbk]
      exact mem_of_mem_nhds (htS k)
    · rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq]
      have h0 : ((0 : I) : ℝ) = 0 := rfl
      rw [h0, sub_zero, abs_of_nonneg r.property.1]
      have hrle : (r : ℝ) ≤ (1 / 2 : ℝ) ^ n := hr.2
      have hpow : (1 / 2 : ℝ) ^ n ≤ (1 / 2 : ℝ) ^ n₁ :=
        pow_le_pow_of_le_one (by positivity) (by norm_num) (le_max_left _ _)
      linarith
  let nOf : Cantor → ℕ := fun a ↦ if ha : a ∈ F then (hF_sub a ha).choose else 0
  have hnOf : ∀ a ∈ F, cyl (nOf a) (fun i : Fin (nOf a) ↦ a i.val) ×ˢ
      Icc (0 : I) ⟨(1 / 2 : ℝ) ^ (nOf a), by positivity,
        pow_le_one₀ (by positivity) (by norm_num)⟩ ⊆ qMap ⁻¹' U := by
    intro a ha
    rintro ⟨d, r⟩ ⟨hd, hr⟩
    refine (hF_sub a ha).choose_spec ⟨fun i ↦ ?_, hr.1, ?_⟩
    · exact hd ⟨i.val, by simpa only [nOf, ha, ↓reduceDIte] using i.isLt⟩
    · have hr2 : (r : ℝ) ≤ (1 / 2 : ℝ) ^ (nOf a) := hr.2
      change (r : ℝ) ≤ (1 / 2 : ℝ) ^ (hF_sub a ha).choose
      simpa only [nOf, ha, ↓reduceDIte] using hr2
  have hFcov : F ⊆ ⋃ a ∈ F, cyl (nOf a) (fun i ↦ a i.val) := fun a ha ↦
    mem_iUnion₂.2 ⟨a, ha, mem_cyl_prefix _ a⟩
  obtain ⟨T0, hT0F, hT0fin, hT0cov⟩ := hFc.elim_finite_subcover_image
    (fun a _ ↦ isOpen_cyl (nOf a) _) hFcov
  let T : Finset Cantor := hT0fin.toFinset
  have hTF : ∀ a ∈ T, a ∈ F := fun a ha ↦ hT0F (hT0fin.mem_toFinset.1 ha)
  have hTcov : F ⊆ ⋃ a ∈ T, cyl (nOf a) (fun i ↦ a i.val) := fun a ha ↦ by
    obtain ⟨b, hbT0, hab⟩ := mem_iUnion₂.1 (hT0cov ha)
    exact mem_iUnion₂.2 ⟨b, hT0fin.mem_toFinset.2 hbT0, hab⟩
  let N : ℕ := T.sup nOf
  have hN_ge : ∀ a ∈ T, nOf a ≤ N := fun a ha ↦ Finset.le_sup (f := nOf) ha
  let tN : I := ⟨(1 / 2 : ℝ) ^ N, by positivity, pow_le_one₀ (by positivity) (by norm_num)⟩
  let P : Finset (Fin N → Bool) := Finset.univ.filter fun p ↦ ∃ a ∈ F, a ∈ cyl N p
  have hP_sub : ∀ p ∈ P, cyl N p ×ˢ Icc (0 : I) tN ⊆ qMap ⁻¹' U := by
    intro p hp
    obtain ⟨a, haF, haCyl⟩ := (Finset.mem_filter.1 hp).2
    obtain ⟨b, hbT, hab⟩ := mem_iUnion₂.1 (hTcov haF)
    have hnb : nOf b ≤ N := hN_ge b hbT
    rintro ⟨d, r⟩ ⟨hd, hr⟩
    refine hnOf b (hTF b hbT) ⟨fun i ↦ ?_, hr.1, ?_⟩
    · have hiN : i.val < N := lt_of_lt_of_le i.isLt hnb
      exact (hd ⟨i.val, hiN⟩).trans ((haCyl ⟨i.val, hiN⟩).symm.trans (hab i))
    · have hrle : (r : ℝ) ≤ (1 / 2 : ℝ) ^ N := hr.2
      exact hrle.trans (pow_le_pow_of_le_one (by positivity) (by norm_num) hnb)
  let C_P : Set Cantor := ⋃ p ∈ P, cyl N p
  have hCP_open : IsOpen C_P := isOpen_biUnion fun p _ ↦ isOpen_cyl N p
  have hCP_closed : IsClosed C_P := P.finite_toSet.isClosed_biUnion fun p _ ↦ isClosed_cyl N p
  have hF_sub_CP : F ⊆ C_P := fun a haF ↦ by
    let p : Fin N → Bool := fun i ↦ a i.val
    have hpP : p ∈ P := Finset.mem_filter.2 ⟨Finset.mem_univ p, a, haF, mem_cyl_prefix N a⟩
    exact mem_iUnion₂.2 ⟨p, hpP, mem_cyl_prefix N a⟩
  let V : Set TreePol := qMap '' (C_P ×ˢ Icc (0 : I) tN)
  have hVU : V ⊆ U := by
    rintro _ ⟨⟨a, r⟩, ⟨ha, hr⟩, rfl⟩
    obtain ⟨p, hpP, hap⟩ := mem_iUnion₂.1 ha
    exact hP_sub p hpP ⟨hap, hr⟩
  have hVconn : IsPreconnected V := by
    have hVeq : V = ⋃₀ ((fun p : Fin N → Bool ↦ qMap '' (cyl N p ×ˢ Icc (0 : I) tN)) ''
        (P : Set (Fin N → Bool))) := by
      ext z
      simp only [V, C_P, mem_image, mem_prod, Prod.exists, mem_sUnion, exists_exists_and_eq_and,
        mem_iUnion, Finset.mem_coe]
      constructor
      · rintro ⟨a, r, ⟨⟨p, hpP, hap⟩, hr⟩, rfl⟩
        exact ⟨p, hpP, a, r, ⟨hap, hr⟩, rfl⟩
      · rintro ⟨p, hpP, a, r, ⟨hap, hr⟩, rfl⟩
        exact ⟨a, r, ⟨⟨p, hpP, hap⟩, hr⟩, rfl⟩
    rw [hVeq]
    refine isPreconnected_sUnion (qMap (c, 0)) _ ?_ ?_
    · rintro _ ⟨p, hpP, rfl⟩
      obtain ⟨a, haF, hap⟩ := (Finset.mem_filter.1 hpP).2
      have hfa : surjPol a = surjPol c := haF
      have hqeq : qMap (a, 0) = qMap (c, 0) :=
        (qMap_eq_iff _ _).2 ⟨rfl, by simp only [↓reduceIte, hfa]⟩
      exact ⟨(a, 0), ⟨hap, left_mem_Icc.2 bot_le⟩, hqeq⟩
    · rintro _ ⟨p, _, rfl⟩
      have hpiece : qMap '' (cyl N p ×ˢ Icc (0 : I) tN) =
          ⋃₀ ((fun a : Cantor ↦ qMap '' (({a} : Set Cantor) ×ˢ Icc (0 : I) tN)) '' cyl N p) := by
        ext z
        simp only [mem_image, mem_prod, Prod.exists, mem_sUnion, exists_exists_and_eq_and,
          mem_singleton_iff]
        constructor
        · rintro ⟨a, r, ⟨hap, hr⟩, rfl⟩
          exact ⟨a, hap, a, r, ⟨rfl, hr⟩, rfl⟩
        · rintro ⟨a, hap, a', r, ⟨rfl, hr⟩, rfl⟩
          exact ⟨a', r, ⟨hap, hr⟩, rfl⟩
      dsimp only
      rw [hpiece]
      let a₀ : Cantor := fun k ↦ if h : k < N then p ⟨k, h⟩ else false
      refine isPreconnected_sUnion (qMap (a₀, tN)) _ ?_ ?_
      · rintro _ ⟨a, hap, rfl⟩
        have htN0 : tN ≠ 0 := by
          intro h
          have : (tN : ℝ) = 0 := congrArg Subtype.val h
          exact ne_of_gt (by positivity : (0 : ℝ) < (1 / 2 : ℝ) ^ N) this
        have hrel : treeRel (a, tN) (a₀, tN) := by
          refine ⟨rfl, ?_⟩
          simp only [htN0, ↓reduceIte]
          intro n hn
          have hnN : n < N := by
            by_contra hge
            push Not at hge
            have hpow : (1 / 2 : ℝ) ^ n ≤ (1 / 2 : ℝ) ^ N :=
              pow_le_pow_of_le_one (by positivity) (by norm_num) hge
            exact not_lt_of_ge hpow hn
          simp only [a₀, hnN, ↓reduceDIte]
          exact hap ⟨n, hnN⟩
        exact ⟨(a, tN), ⟨rfl, right_mem_Icc.2 bot_le⟩, (qMap_eq_iff _ _).2 hrel⟩
      · rintro _ ⟨a, _, rfl⟩
        exact (isPreconnected_singleton.prod isPreconnected_Icc).image qMap
          continuous_qMap.continuousOn
  let O_K : Set PolCompactum := (surjPol '' C_Pᶜ)ᶜ
  have hOK_open : IsOpen O_K :=
    (hCP_open.isClosed_compl.isCompact.image continuous_surjPol).isClosed.isOpen_compl
  have hfc_OK : surjPol c ∈ O_K := by
    rintro ⟨a, haCPc, hfa⟩
    exact haCPc (hF_sub_CP hfa)
  have hOK_sub_CP : surjPol ⁻¹' O_K ⊆ C_P := fun a ha ↦ by
    by_contra haCPc
    exact ha ⟨a, haCPc, rfl⟩
  let Wpre : Set (Cantor × I) :=
    ((surjPol ⁻¹' O_K) ×ˢ Iio tN) ∪ (C_P ×ˢ Ioo (0 : I) tN)
  have hWpre_open : IsOpen Wpre :=
    ((hOK_open.preimage continuous_surjPol).prod isOpen_Iio).union (hCP_open.prod isOpen_Ioo)
  let W : Set TreePol := qMap '' Wpre
  have hWpre_eq : qMap ⁻¹' W = Wpre := by
    ext ⟨a, r⟩
    constructor
    · rintro ⟨⟨b, s⟩, hbs, hq⟩
      have hrel := (qMap_eq_iff (b, s) (a, r)).1 hq
      rcases hrel with ⟨hsu, hbody⟩
      subst hsu
      by_cases hs0 : s = 0
      · subst hs0
        simp only [↓reduceIte] at hbody
        rcases hbs with ⟨hbOK, hsIio⟩ | ⟨_, hsIoo⟩
        · exact Or.inl ⟨by change surjPol a ∈ O_K; rw [← hbody]; exact hbOK, hsIio⟩
        · exact (lt_irrefl (0 : I) hsIoo.1).elim
      · simp only [hs0, ↓reduceIte] at hbody
        have hs_lt : s < tN := hbs.elim (fun h ↦ h.2) (fun h ↦ h.2.2)
        have hbCP : b ∈ C_P := hbs.elim (fun h ↦ hOK_sub_CP h.1) (fun h ↦ h.1)
        obtain ⟨p, hpP, hbp⟩ := mem_iUnion₂.1 hbCP
        have haCP : a ∈ C_P := by
          refine mem_iUnion₂.2 ⟨p, hpP, fun i ↦ ?_⟩
          have hpow : (1 / 2 : ℝ) ^ N ≤ (1 / 2 : ℝ) ^ i.val :=
            pow_le_pow_of_le_one (by positivity) (by norm_num) i.isLt.le
          have hs_i : (s : ℝ) < (1 / 2 : ℝ) ^ i.val := lt_of_lt_of_le hs_lt hpow
          exact (hbody i.val hs_i).symm.trans (hbp i)
        have hs_pos : (0 : I) < s := lt_of_le_of_ne bot_le (Ne.symm hs0)
        exact Or.inr ⟨haCP, hs_pos, hs_lt⟩
    · intro h
      exact ⟨(a, r), h, rfl⟩
  have hWo : IsOpen W := isQuotientMap_qMap.isOpen_preimage.1 (hWpre_eq ▸ hWpre_open)
  have hyW : qMap (c, 0) ∈ W := by
    refine ⟨(c, 0), Or.inl ⟨hfc_OK, ?_⟩, rfl⟩
    change (0 : ℝ) < (1 / 2 : ℝ) ^ N
    positivity
  have hWV : W ⊆ V := by
    rintro _ ⟨⟨a, r⟩, h, rfl⟩
    rcases h with ⟨haOK, hr⟩ | ⟨haCP, hr⟩
    · exact ⟨(a, r), ⟨hOK_sub_CP haOK, bot_le, hr.le⟩, rfl⟩
    · exact ⟨(a, r), ⟨haCP, bot_le, hr.2.le⟩, rfl⟩
  exact ⟨V, Filter.mem_of_superset (hWo.mem_nhds hyW) hWV, hVU, hVconn⟩

private theorem treePol_locallyConnected : LocallyConnectedSpace TreePol := by
  rw [locallyConnectedSpace_iff_connected_subsets]
  intro y U hU
  obtain ⟨O, hOU, hOo, hyO⟩ := mem_nhds_iff.1 hU
  obtain ⟨⟨c, t⟩, rfl⟩ := surjective_qMap y
  by_cases ht0 : t = 0
  · subst ht0
    obtain ⟨V, hVnhds, hVO, hVconn⟩ := locallyConnected_at_zero hOo hyO
    exact ⟨V, hVnhds, hVconn, hVO.trans hOU⟩
  · obtain ⟨V, hVnhds, hVO, hVconn⟩ := locallyConnected_at_pos ht0 hOo hyO
    exact ⟨V, hVnhds, hVconn, hVO.trans hOU⟩

/-! ### Part 4: Closed embedding of `PolCompactum` and non-countable-dimensionality -/

/-- Canonical embedding of `PolCompactum` as the `t = 0` boundary of `TreePol`. -/
private def embPol (x : PolCompactum) : TreePol :=
  qMap ((surjective_surjPol x).choose, 0)

private lemma embPol_comp_surjPol (c : Cantor) : embPol (surjPol c) = qMap (c, 0) := by
  apply (qMap_eq_iff _ _).2
  refine ⟨rfl, ?_⟩
  simp only [↓reduceIte]
  exact (surjective_surjPol (surjPol c)).choose_spec

private lemma continuous_embPol : Continuous embPol := by
  have hq_surj : IsQuotientMap surjPol :=
    continuous_surjPol.isClosedMap.isQuotientMap continuous_surjPol surjective_surjPol
  rw [hq_surj.continuous_iff]
  have heq : embPol ∘ surjPol = fun c : Cantor ↦ qMap (c, 0) := funext embPol_comp_surjPol
  rw [heq]
  exact continuous_qMap.comp (continuous_id.prodMk continuous_const)

private lemma injective_embPol : Function.Injective embPol := by
  intro x y hxy
  have hrel := (qMap_eq_iff _ _).1 hxy
  have hbody := hrel.2
  simp only [↓reduceIte] at hbody
  rw [← (surjective_surjPol x).choose_spec, ← (surjective_surjPol y).choose_spec]
  exact hbody

private lemma isClosedEmbedding_embPol : IsClosedEmbedding embPol := by
  have _ : CompactSpace PolCompactum := polCompactum_compact
  exact continuous_embPol.isClosedEmbedding injective_embPol

private theorem treePol_not_countableDimensional : ¬CountableDimensionalSpace TreePol := fun _ ↦
  polCompactum_not_countableDimensional
    (countableDimensionalSpace_of_isEmbedding isClosedEmbedding_embPol.isEmbedding)

/-! ### Part 5: Weak infinite-dimensionality of `TreePol` -/

/-- Extending a partition on a closed subspace `K` of a completely normal space to the ambient
space while keeping its intersection with `K` inside the original partition. -/
private lemma exists_partitionBetween_extend_closed {X : Type*} [TopologicalSpace X]
    [CompletelyNormalSpace X] {K A B : Set X} (hKc : IsClosed K)
    (hAc : IsClosed A) (hBc : IsClosed B) (hAB : Disjoint A B)
    {P : Set K} (hP : IsPartitionBetween P (Subtype.val ⁻¹' A) (Subtype.val ⁻¹' B)) :
    ∃ L : Set X, IsPartitionBetween L A B ∧ L ∩ K ⊆ Subtype.val '' P := by
  obtain ⟨_, U', V', hU'o, hV'o, hU'V', hAU', hBV', hUV'⟩ := hP
  let U₁ : Set X := Subtype.val '' U'
  let V₁ : Set X := Subtype.val '' V'
  have hU₁V₁ : Disjoint U₁ V₁ := Set.disjoint_image_of_injective Subtype.val_injective hU'V'
  have hclU₁_V₁ : Disjoint (closure U₁) V₁ := by
    refine Set.disjoint_left.2 fun x hxcl hxV₁ ↦ ?_
    obtain ⟨z, hzV', rfl⟩ := hxV₁
    obtain ⟨W, hWo, hWpre⟩ := isOpen_induced_iff.1 hV'o
    have hzW : z.val ∈ W := by
      have : z ∈ Subtype.val ⁻¹' W := hWpre.symm ▸ hzV'
      exact this
    obtain ⟨y, hyW, hyU₁⟩ := mem_closure_iff.1 hxcl W hWo hzW
    obtain ⟨w, hwU', rfl⟩ := hyU₁
    have hwV' : w ∈ V' := hWpre ▸ hyW
    exact Set.disjoint_left.1 hU'V' hwU' hwV'
  have hclV₁_U₁ : Disjoint (closure V₁) U₁ := by
    refine Set.disjoint_left.2 fun x hxcl hxU₁ ↦ ?_
    obtain ⟨z, hzU', rfl⟩ := hxU₁
    obtain ⟨W, hWo, hWpre⟩ := isOpen_induced_iff.1 hU'o
    have hzW : z.val ∈ W := by
      have : z ∈ Subtype.val ⁻¹' W := hWpre.symm ▸ hzU'
      exact this
    obtain ⟨y, hyW, hyV₁⟩ := mem_closure_iff.1 hxcl W hWo hzW
    obtain ⟨w, hwV', rfl⟩ := hyV₁
    have hwU' : w ∈ U' := hWpre ▸ hyW
    exact Set.disjoint_left.1 hU'V' hwU' hwV'
  have hA_V₁ : Disjoint A V₁ := by
    refine Set.disjoint_left.2 fun x hxA hxV₁ ↦ ?_
    obtain ⟨z, hzV', rfl⟩ := hxV₁
    exact Set.disjoint_left.1 hU'V' (hAU' hxA) hzV'
  have hB_U₁ : Disjoint B U₁ := by
    refine Set.disjoint_left.2 fun x hxB hxU₁ ↦ ?_
    obtain ⟨z, hzU', rfl⟩ := hxU₁
    exact Set.disjoint_left.1 hU'V' hzU' (hBV' hxB)
  have hclU₁_B : Disjoint (closure U₁) B := by
    refine Set.disjoint_left.2 fun x hxcl hxB ↦ ?_
    have hxK : x ∈ K := closure_minimal (by rintro _ ⟨z, _, rfl⟩; exact z.property) hKc hxcl
    have hxV₁ : x ∈ V₁ := ⟨⟨x, hxK⟩, hBV' hxB, rfl⟩
    exact Set.disjoint_left.1 hclU₁_V₁ hxcl hxV₁
  have hclV₁_A : Disjoint (closure V₁) A := by
    refine Set.disjoint_left.2 fun x hxcl hxA ↦ ?_
    have hxK : x ∈ K := closure_minimal (by rintro _ ⟨z, _, rfl⟩; exact z.property) hKc hxcl
    have hxU₁ : x ∈ U₁ := ⟨⟨x, hxK⟩, hAU' hxA, rfl⟩
    exact Set.disjoint_left.1 hclV₁_U₁ hxcl hxU₁
  have hsep1 : Disjoint (closure (A ∪ U₁)) (B ∪ V₁) := by
    rw [closure_union, hAc.closure_eq]
    exact (hAB.union_right hA_V₁).union_left (hclU₁_B.union_right hclU₁_V₁)
  have hsep2 : Disjoint (A ∪ U₁) (closure (B ∪ V₁)) := by
    rw [closure_union, hBc.closure_eq]
    exact (hAB.union_right hclV₁_A.symm).union_left (hB_U₁.symm.union_right hclV₁_U₁.symm)
  obtain ⟨U, V, hUo, hVo, hAU, hBV, hUV⟩ :=
    separatedNhds_iff_disjoint.2 (completely_normal hsep1 hsep2)
  refine ⟨(U ∪ V)ᶜ, ⟨(hUo.union hVo).isClosed_compl, U, V, hUo, hVo, hUV,
    subset_union_left.trans hAU, subset_union_left.trans hBV, (compl_compl (U ∪ V)).symm⟩, ?_⟩
  rintro x ⟨hxL, hxK⟩
  have hnotUV : (⟨x, hxK⟩ : K) ∉ U' ∪ V' := by
    rintro (hU' | hV')
    · exact hxL (Or.inl (hAU (Or.inr ⟨⟨x, hxK⟩, hU', rfl⟩)))
    · exact hxL (Or.inr (hBV (Or.inr ⟨⟨x, hxK⟩, hV', rfl⟩)))
  rw [hUV', mem_compl_iff, not_not] at hnotUV
  exact ⟨⟨x, hxK⟩, hnotUV, rfl⟩

/-- The upper tree `T_N = q '' (Cantor × [(1/2)^N, 1])` is countable-dimensional. -/
private lemma countableDimensional_upperTree (N : ℕ) :
    CountableDimensionalSpace
      (qMap '' (univ ×ˢ Icc (⟨(1 / 2 : ℝ) ^ N, by positivity,
        pow_le_one₀ (by positivity) (by norm_num)⟩ : I) 1)) := by
  let tN : I := ⟨(1 / 2 : ℝ) ^ N, by positivity, pow_le_one₀ (by positivity) (by norm_num)⟩
  let T : Set TreePol := qMap '' (univ ×ˢ Icc tN 1)
  let cOf : (Fin N → Bool) → Cantor := fun p k ↦ if h : k < N then p ⟨k, h⟩ else false
  let seg : (Fin N → Bool) → Icc tN 1 → TreePol := fun p s ↦ qMap (cOf p, s.val)
  have hseg_emb : ∀ p : Fin N → Bool, IsEmbedding (seg p) := fun p ↦ by
    have hcont : Continuous (seg p) :=
      continuous_qMap.comp (continuous_const.prodMk continuous_subtypeVal)
    have hinj : Function.Injective (seg p) := fun s₁ s₂ h ↦ Subtype.ext ((qMap_eq_iff _ _).1 h).1
    exact (hcont.isClosedEmbedding hinj).isEmbedding
  have hseg_cd : ∀ p : Fin N → Bool, CountableDimensionalSpace (range (seg p)) := fun p ↦ by
    have _ : EmbeddableInRealLine (Icc tN 1) :=
      ⟨fun s ↦ (s.val : ℝ), Topology.IsEmbedding.subtypeVal.comp Topology.IsEmbedding.subtypeVal⟩
    have _ : CountableDimensionalSpace (Icc tN 1) := embeddableInRealLine_countableDimensional
    exact (Homeomorph.countableDimensionalSpace_iff (hseg_emb p).toHomeomorph).1 inferInstance
  choose Z hZcov hZzd using fun p : Fin N → Bool ↦ (hseg_cd p).out
  have hTcov : T = ⋃ p : Fin N → Bool, range (seg p) := by
    ext y
    simp only [T, mem_image, mem_prod, mem_univ, true_and, Prod.exists, mem_iUnion, mem_range]
    constructor
    · rintro ⟨a, s, hs, rfl⟩
      refine ⟨fun i ↦ a i.val, ⟨s, hs⟩, ?_⟩
      apply (qMap_eq_iff _ _).2
      have hs0 : s ≠ 0 := by
        intro h
        have hle : (1 / 2 : ℝ) ^ N ≤ (s : ℝ) := hs.1
        rw [h] at hle
        exact not_lt_of_ge hle (by positivity : (0 : ℝ) < (1 / 2 : ℝ) ^ N)
      refine ⟨rfl, ?_⟩
      simp only [hs0, ↓reduceIte]
      intro n hn
      have hnN : n < N := by
        by_contra hge
        push Not at hge
        have hpow : (1 / 2 : ℝ) ^ n ≤ (1 / 2 : ℝ) ^ N :=
          pow_le_pow_of_le_one (by positivity) (by norm_num) hge
        have hle : (1 / 2 : ℝ) ^ N ≤ (s : ℝ) := hs.1
        linarith
      simp only [hnN, ↓reduceDIte, cOf]
    · rintro ⟨p, ⟨s, hs⟩, rfl⟩
      exact ⟨cOf p, s, hs, rfl⟩
  let eFin : (Fin N → Bool) ≃ Fin (Fintype.card (Fin N → Bool)) := Fintype.equivFin _
  let W : ℕ → Set T := fun m ↦
    if h : (Nat.unpair m).1 < Fintype.card (Fin N → Bool) then
      Subtype.val ⁻¹' (Subtype.val '' (Z (eFin.symm ⟨(Nat.unpair m).1, h⟩) (Nat.unpair m).2))
    else ∅
  refine ⟨W, eq_univ_of_forall fun ⟨y, hyT⟩ ↦ ?_, fun m ↦ ?_⟩
  · have hyU : y ∈ ⋃ p : Fin N → Bool, range (seg p) := hTcov ▸ hyT
    obtain ⟨p, hp⟩ := mem_iUnion.1 hyU
    have hpZ : (⟨y, hp⟩ : range (seg p)) ∈ ⋃ k, Z p k := (hZcov p) ▸ mem_univ _
    obtain ⟨k, hk⟩ := mem_iUnion.1 hpZ
    refine mem_iUnion.2 ⟨Nat.pair (eFin p).val k, ?_⟩
    dsimp only [W]
    simp only [Nat.unpair_pair, (eFin p).isLt, ↓reduceDIte]
    have hmem : ∀ q j, q = p → j = k → y ∈ Subtype.val '' Z q j := by
      rintro _ _ rfl rfl
      exact ⟨⟨y, hp⟩, hk, rfl⟩
    exact hmem _ _ (by simp only [Nat.unpair_pair, Fin.eta, Equiv.symm_apply_apply]) (by simp only)
  · have hW : ∀ S : Set T, (∃ p k, S = Subtype.val ⁻¹' (Subtype.val '' Z p k)) ∨ S = ∅ →
        ZeroDimensionalSpace S := by
      rintro S (⟨p, k, rfl⟩ | rfl)
      · have _ : ZeroDimensionalSpace (Z p k) := hZzd p k
        have hsub : range (seg p) ⊆ T := hTcov ▸ subset_iUnion (fun p ↦ range (seg p)) p
        let toW : Z p k → {x : T // x ∈ Subtype.val ⁻¹' (Subtype.val '' Z p k)} := fun z ↦
          ⟨⟨z.val.val, hsub z.val.property⟩, ⟨z.val, z.property, rfl⟩⟩
        have htoW_ind : IsInducing toW := by
          have h1 : IsInducing ((Subtype.val : T → TreePol) ∘
              (Subtype.val : {x : T // x ∈ Subtype.val ⁻¹' (Subtype.val '' Z p k)} → T)) :=
            IsInducing.subtypeVal.comp IsInducing.subtypeVal
          rw [← h1.of_comp_iff]
          change IsInducing ((Subtype.val : range (seg p) → TreePol) ∘
            (Subtype.val : Z p k → range (seg p)))
          exact IsInducing.subtypeVal.comp IsInducing.subtypeVal
        have htoW_bij : Function.Bijective toW := by
          refine ⟨fun z₁ z₂ h ↦ Subtype.ext (Subtype.ext (congrArg (fun u ↦ u.val.val) h)), ?_⟩
          rintro ⟨⟨y, hyT⟩, ⟨⟨y', hy'⟩, hz, hy_eq⟩⟩
          dsimp only at hy_eq
          subst hy_eq
          exact ⟨⟨⟨y', hy'⟩, hz⟩, rfl⟩
        let emb : Z p k ≃ₜ {x : T // x ∈ Subtype.val ⁻¹' (Subtype.val '' Z p k)} :=
          (Equiv.ofBijective toW htoW_bij).toHomeomorphOfIsInducing htoW_ind
        exact (Homeomorph.zeroDimensionalSpace_iff emb).1 inferInstance
      · infer_instance
    refine hW (W m) ?_
    dsimp only [W]
    split_ifs with h
    · exact Or.inl ⟨eFin.symm ⟨(Nat.unpair m).1, h⟩, (Nat.unpair m).2, rfl⟩
    · exact Or.inr rfl

private theorem treePol_weaklyInfiniteDimensional : WeaklyInfiniteDimensionalSpace TreePol := by
  have _ : MetrizableSpace TreePol := treePol_metrizable
  let _ : MetricSpace TreePol := metrizableSpaceMetric TreePol
  refine ⟨fun A B hAB ↦ ?_⟩
  let K : Set TreePol := range embPol
  have hKc : IsClosed K := isClosedEmbedding_embPol.isClosed_range
  let eK : PolCompactum ≃ₜ K := isClosedEmbedding_embPol.toHomeomorph
  have _ : WeaklyInfiniteDimensionalSpace K :=
    (Homeomorph.weaklyInfiniteDimensionalSpace_iff eK).1 polCompactum_weaklyInfiniteDimensional
  obtain ⟨P, hPpart, hPempty⟩ := WeaklyInfiniteDimensionalSpace.out
    (fun k : ℕ ↦ (Subtype.val : K → TreePol) ⁻¹' A (2 * k))
    (fun k : ℕ ↦ (Subtype.val : K → TreePol) ⁻¹' B (2 * k))
    (fun k ↦ ⟨(hAB (2 * k)).1.preimage continuous_subtypeVal,
      (hAB (2 * k)).2.1.preimage continuous_subtypeVal, (hAB (2 * k)).2.2.preimage Subtype.val⟩)
  have hexEven : ∀ k : ℕ, ∃ L : Set TreePol,
      IsPartitionBetween L (A (2 * k)) (B (2 * k)) ∧ L ∩ K ⊆ Subtype.val '' P k := fun k ↦
    exists_partitionBetween_extend_closed hKc (hAB (2 * k)).1 (hAB (2 * k)).2.1 (hAB (2 * k)).2.2
      (hPpart k)
  choose Leven hLeven_part hLeven_K using hexEven
  let M : Set TreePol := ⋂ k : ℕ, Leven k
  have hMcl : IsClosed M := isClosed_iInter fun k ↦ (hLeven_part k).1
  have hM_disj_K : Disjoint M K := by
    refine Set.disjoint_left.2 fun x hxM hxK ↦ ?_
    have hxP : (⟨x, hxK⟩ : K) ∈ ⋂ k : ℕ, P k := mem_iInter.2 fun k ↦ by
      obtain ⟨z, hzPk, hzx⟩ := hLeven_K k ⟨mem_iInter.1 hxM k, hxK⟩
      have : z = ⟨x, hxK⟩ := Subtype.ext hzx
      exact this ▸ hzPk
    rw [hPempty] at hxP
    exact hxP
  have hexN : ∃ N : ℕ, M ⊆ qMap '' (univ ×ˢ Icc (⟨(1 / 2 : ℝ) ^ N, by positivity,
      pow_le_one₀ (by positivity) (by norm_num)⟩ : I) 1) := by
    by_cases hMne : M.Nonempty
    · have hpre_ne : (qMap ⁻¹' M).Nonempty := by
        obtain ⟨y, hyM⟩ := hMne
        obtain ⟨p, rfl⟩ := surjective_qMap y
        exact ⟨p, hyM⟩
      have hpre_cmp : IsCompact (qMap ⁻¹' M) := (hMcl.preimage continuous_qMap).isCompact
      obtain ⟨p₀, hp₀M, hp₀min⟩ := hpre_cmp.exists_isMinOn hpre_ne
        (continuous_subtypeVal.comp continuous_snd).continuousOn
      have hp₀_pos : (0 : ℝ) < p₀.2 := by
        have hp₀0 : p₀.2 ≠ 0 := fun h ↦ by
          have hmemK : qMap p₀ ∈ K := by
            refine ⟨surjPol p₀.1, ?_⟩
            rw [embPol_comp_surjPol]
            exact congrArg qMap (Prod.ext rfl h.symm)
          exact Set.disjoint_left.1 hM_disj_K hp₀M hmemK
        exact lt_of_le_of_ne p₀.2.property.1 (Ne.symm (Subtype.coe_ne_coe.2 hp₀0))
      obtain ⟨N, hN⟩ := exists_pow_lt_of_lt_one hp₀_pos (by norm_num : (1 / 2 : ℝ) < 1)
      refine ⟨N, fun y hyM ↦ ?_⟩
      obtain ⟨p, rfl⟩ := surjective_qMap y
      have hle : (p₀.2 : ℝ) ≤ (p.2 : ℝ) := hp₀min hyM
      exact ⟨p, ⟨trivial, le_trans hN.le hle, p.2.property.2⟩, rfl⟩
    · refine ⟨0, fun y hyM ↦ (hMne ⟨y, hyM⟩).elim⟩
  obtain ⟨N, hMN⟩ := hexN
  let T : Set TreePol := qMap '' (univ ×ˢ Icc (⟨(1 / 2 : ℝ) ^ N, by positivity,
    pow_le_one₀ (by positivity) (by norm_num)⟩ : I) 1)
  obtain ⟨Z, hZcov, hZzd⟩ := (countableDimensional_upperTree N).out
  have hexOdd : ∀ m : ℕ, ∃ L : Set TreePol,
      IsPartitionBetween L (A (2 * m + 1)) (B (2 * m + 1)) ∧ Disjoint L (Subtype.val '' Z m) := by
    intro m
    have hZemb : ZeroDimensionalSpace (Subtype.val '' Z m : Set TreePol) := by
      have _ : ZeroDimensionalSpace (Z m) := hZzd m
      let f : Z m → (Subtype.val '' Z m : Set TreePol) := fun z ↦
        ⟨z.val.val, ⟨z.val, z.property, rfl⟩⟩
      have hf_ind : IsInducing f := by
        have h1 : IsInducing (Subtype.val : (Subtype.val '' Z m : Set TreePol) → TreePol) :=
          IsInducing.subtypeVal
        rw [← h1.of_comp_iff]
        change IsInducing ((Subtype.val : T → TreePol) ∘ (Subtype.val : Z m → T))
        exact IsInducing.subtypeVal.comp IsInducing.subtypeVal
      have hf_bij : Function.Bijective f :=
        ⟨fun a b h ↦ Subtype.ext (Subtype.ext
            (congrArg (fun u : (Subtype.val '' Z m : Set TreePol) ↦ u.val) h)),
          fun ⟨_, ⟨z, hz, rfl⟩⟩ ↦ ⟨⟨z, hz⟩, rfl⟩⟩
      exact (Homeomorph.zeroDimensionalSpace_iff
        ((Equiv.ofBijective f hf_bij).toHomeomorphOfIsInducing hf_ind)).1 inferInstance
    exact exists_partitionBetween_disjoint_of_zeroDimensional hZemb
      (hAB (2 * m + 1)).1 (hAB (2 * m + 1)).2.1 (hAB (2 * m + 1)).2.2
  choose Lodd hLodd_part hLodd_disj using hexOdd
  let L : ℕ → Set TreePol := fun n ↦ if n % 2 = 0 then Leven (n / 2) else Lodd (n / 2)
  refine ⟨L, fun n ↦ ?_, eq_empty_iff_forall_notMem.2 fun x hx ↦ ?_⟩
  · dsimp only [L]
    split_ifs with h
    · have heq : 2 * (n / 2) = n := by omega
      simpa only [heq] using hLeven_part (n / 2)
    · have heq : 2 * (n / 2) + 1 = n := by omega
      simpa only [heq] using hLodd_part (n / 2)
  · have hxM : x ∈ M := mem_iInter.2 fun k ↦ by
      have hxk := mem_iInter.1 hx (2 * k)
      have hev : (2 * k) % 2 = 0 := by omega
      have hdiv : (2 * k) / 2 = k := by omega
      simpa only [L, hev, ↓reduceIte, hdiv] using hxk
    have hxT : x ∈ T := hMN hxM
    have hxZ : (⟨x, hxT⟩ : T) ∈ ⋃ m, Z m := hZcov ▸ mem_univ _
    obtain ⟨m, hm⟩ := mem_iUnion.1 hxZ
    have hxm := mem_iInter.1 hx (2 * m + 1)
    have hodd : (2 * m + 1) % 2 ≠ 0 := by omega
    have hdiv : (2 * m + 1) / 2 = m := by omega
    simp only [L, hodd, ↓reduceIte, hdiv] at hxm
    exact Set.disjoint_left.1 (hLodd_disj m) hxm ⟨⟨x, hxT⟩, hm, rfl⟩

open FrontierMined in
/-- There exists a locally connected, weakly infinite-dimensional Polish space that is not
countable-dimensional. -/
theorem solution :
    PolishSpacesRowMUA3x039LocallyConnectedAndNotCountableDimensionalAndWeaklH2D1F34 :=
  ⟨TreePol, inferInstance, treePol_completelyMetrizable, treePol_not_countableDimensional,
    treePol_locallyConnected, treePol_separable, treePol_weaklyInfiniteDimensional⟩

end

end TopologyByExample.OpenProblems.Solutions.TbeOp5392

end
end _Consolidated_007

-- Source: TbeOp5393.lean
section _Consolidated_008

/-!
# TBE-OP-5393: a disconnected bihomogeneous Polish space that is not countable dense homogeneous

We prove
`PolishSpacesRowMUA3x040NotConnectedAndBihomogeneousAndNotCountableDenseHoH54448E`
(in `FrontierMined`). The witness is `S × Bool`, two disjoint copies of the dyadic solenoid `S`: it
is disconnected, bihomogeneous as a product of bihomogeneous spaces, and not countable dense
homogeneous, because countable dense homogeneity would pass to the connected factor `S`, which is
not countable dense homogeneous by Ungar's theorem (it is connected, compact and not locally
connected). The facts used are proved in `Solutions/SolenoidProducts.lean`. A short argument; not
claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5393

open TopologyByExample TopologyByExample.OpenProblems FrontierMined PolishSpaces
  Solutions.SolenoidProducts

/-- TBE-OP-5393 holds: the sum of two copies of the dyadic solenoid is a disconnected bihomogeneous
Polish space that is not countable dense homogeneous. -/
theorem proved :
    PolishSpacesRowMUA3x040NotConnectedAndBihomogeneousAndNotCountableDenseHoH54448E :=
  ⟨S × Bool, inferInstance, solenoidBool_bihomogeneous, inferInstance,
    solenoidBool_not_preconnected, solenoidBool_not_cdh, inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5393

end
end _Consolidated_008

-- Source: TbeOp5431.lean
section _Consolidated_009

/-!
# Solution to TBE-OP-5431

We prove `FrontierMined.PolishSpacesRowMUA3x079NotPathConnectedAndBiconnectedAndFixedPointProperty`:
there exists a non-path-connected, biconnected Polish space with the fixed-point property.

## Witness

`CompleteErdosInfinity` (the one-point connectification `E_c ∪ {∞}` of complete dyadic Erdős space)
is Polish and has a dispersion point `point` (hence is biconnected and not path-preconnected).
We prove `FixedPointProperty CompleteErdosInfinity`: any continuous map `f` without fixed points
must satisfy `f point = q ≠ point`, so `F = (f ∘ ofErdos) ⁻¹' {point}` is closed, nonempty, and
bounded in `ℓ²`. Using the connected prefix-replacement cones `replacePrefix N x`, `f ∘ ofErdos`
equals `q` on `U = {x | ∃ N, P(x, N) ∩ F = ∅}` and hence on `closure U`, giving
`Disjoint F (closure U)`. A greedy norm-maximizing sequence `(a_j, N_j)` in `F` converges in `ℓ²`
to a limit `a_∞ ∈ F`, whose neighborhood avoids `U`; perturbing a tail coordinate of `a_j` to a
small power of `1 / 2` yields a point `y ∈ P(a_{j-1}, N_j) ∩ F` whose squared norm strictly
exceeds `sup {‖z‖² | z ∈ P(a_{j-1}, N_j) ∩ F}`, a contradiction.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5431

open Set Filter Topology TopologicalSpace
open scoped lp

private theorem summable_sq (x : ℓ²(ℕ, ℝ)) : Summable (fun i : ℕ ↦ (x i) ^ 2) := by
  have h := (lp.memℓp x).summable (by norm_num : (0 : ℝ) < (2 : ENNReal).toReal)
  refine h.congr fun i ↦ ?_
  have h2 : (2 : ENNReal).toReal = (2 : ℝ) := by norm_num
  rw [h2, Real.rpow_two, Real.norm_eq_abs, sq_abs]

private theorem sq_norm_eq_tsum (x : ℓ²(ℕ, ℝ)) : ‖x‖ ^ 2 = ∑' i : ℕ, (x i) ^ 2 := by
  have h := lp.norm_rpow_eq_tsum (by norm_num : (0 : ℝ) < (2 : ENNReal).toReal) x
  have h2 : (2 : ENNReal).toReal = (2 : ℝ) := by norm_num
  rw [h2, Real.rpow_two] at h
  rw [h]
  refine tsum_congr fun i ↦ ?_
  rw [Real.rpow_two, Real.norm_eq_abs, sq_abs]

private theorem sq_norm_truncate (N : ℕ) (x : CompleteErdosSpace) :
    ‖(CompleteErdosSpace.truncate N x).val‖ ^ 2 = ∑ i ∈ Finset.range N, (x.val i) ^ 2 := by
  rw [sq_norm_eq_tsum]
  rw [tsum_eq_sum (s := Finset.range N) (fun i hi ↦ by
    have hge : ¬ i < N := by simpa only [not_lt, Finset.mem_range] using hi
    rw [CompleteErdosSpace.truncate_apply]
    simp only [hge, ↓reduceIte, ne_eq, OfNat.ofNat_ne_zero, not_false_eq_true, zero_pow])]
  refine Finset.sum_congr rfl fun i hi ↦ ?_
  have hlt : i < N := Finset.mem_range.mp hi
  rw [CompleteErdosSpace.truncate_apply]
  simp only [hlt, ↓reduceIte]

private theorem sq_norm_eq_add_tail (N : ℕ) (x : CompleteErdosSpace) :
    ‖x.val‖ ^ 2 = ‖(CompleteErdosSpace.truncate N x).val‖ ^ 2 +
      ‖x.val - (CompleteErdosSpace.truncate N x).val‖ ^ 2 := by
  rw [sq_norm_eq_tsum x.val, sq_norm_eq_tsum (CompleteErdosSpace.truncate N x).val,
    sq_norm_eq_tsum (x.val - (CompleteErdosSpace.truncate N x).val)]
  rw [← (summable_sq _).tsum_add (summable_sq _)]
  refine tsum_congr fun i ↦ ?_
  change (x.val i) ^ 2 = ((CompleteErdosSpace.truncate N x).val i) ^ 2 +
    (x.val i - (CompleteErdosSpace.truncate N x).val i) ^ 2
  rw [CompleteErdosSpace.truncate_apply]
  split_ifs <;> ring

private theorem truncate_eq_of_eq_prefix {N : ℕ} {x y : CompleteErdosSpace}
    (h : ∀ i < N, y.val i = x.val i) :
    CompleteErdosSpace.truncate N y = CompleteErdosSpace.truncate N x := by
  apply Subtype.ext
  apply lp.ext
  funext i
  rw [CompleteErdosSpace.truncate_apply, CompleteErdosSpace.truncate_apply]
  split_ifs with hi
  · exact h i hi
  · rfl

open Classical in
private def prefixCone (N : ℕ) (x : CompleteErdosSpace) :
    CompleteErdosInfinity → CompleteErdosInfinity := fun z ↦
  if hz : z = CompleteErdosInfinity.point then CompleteErdosInfinity.point
  else CompleteErdosInfinity.ofErdos
    (CompleteErdosSpace.replacePrefix N x (CompleteErdosInfinity.punctureRecover ⟨z, hz⟩))

private theorem prefixCone_continuous (N : ℕ) (x : CompleteErdosSpace) :
    Continuous (prefixCone N x) := by
  rw [continuous_iff_continuousAt]
  intro z
  by_cases hz : z = CompleteErdosInfinity.point
  · subst hz
    rw [Metric.continuousAt_iff]
    intro ε hε
    let R : ℝ := ε⁻¹ + ‖(CompleteErdosSpace.truncate N x).val‖ + (N : ℝ)
    have hR : 0 < 1 + R := by dsimp only [R]; positivity
    refine ⟨(1 + R)⁻¹, inv_pos.mpr hR, fun w hw ↦ ?_⟩
    by_cases hwp : w = CompleteErdosInfinity.point
    · subst hwp
      simpa only [prefixCone, ↓reduceDIte, dist_self, gt_iff_lt] using hε
    · have hcone_p : prefixCone N x CompleteErdosInfinity.point = CompleteErdosInfinity.point := by
        simp only [prefixCone, ↓reduceDIte]
      have hcone_w : prefixCone N x w = CompleteErdosInfinity.ofErdos
          (CompleteErdosSpace.replacePrefix N x
            (CompleteErdosInfinity.punctureRecover ⟨w, hwp⟩)) := by
        simp only [prefixCone, hwp, ↓reduceDIte, ne_eq]
      rw [hcone_p, hcone_w, CompleteErdosInfinity.dist_ofErdos_point]
      let u := CompleteErdosInfinity.punctureRecover ⟨w, hwp⟩
      have hwu : CompleteErdosInfinity.ofErdos u = w :=
        CompleteErdosInfinity.ofErdos_punctureRecover ⟨w, hwp⟩
      have hdist_w : dist w CompleteErdosInfinity.point = (1 + ‖u.val‖)⁻¹ := by
        rw [← hwu, CompleteErdosInfinity.dist_ofErdos_point]
      rw [hdist_w] at hw
      have hu_pos : 0 < 1 + ‖u.val‖ := by positivity
      have hlt : 1 + R < 1 + ‖u.val‖ := (inv_lt_inv₀ hu_pos hR).mp hw
      have hrep := CompleteErdosSpace.norm_le_replacePrefix N x u
      have hnorm : ε⁻¹ < ‖(CompleteErdosSpace.replacePrefix N x u).val‖ := by
        dsimp only [R] at hlt
        linarith
      have hpos1 : 0 < 1 + ‖(CompleteErdosSpace.replacePrefix N x u).val‖ := by positivity
      have hinv : (1 + ‖(CompleteErdosSpace.replacePrefix N x u).val‖)⁻¹ < (ε⁻¹)⁻¹ :=
        (inv_lt_inv₀ hpos1 (inv_pos.mpr hε)).mpr (by linarith)
      simpa only [ne_eq, gt_iff_lt, inv_inv] using hinv
  · let U : Set CompleteErdosInfinity := {CompleteErdosInfinity.point}ᶜ
    have hU : IsOpen U := isClosed_singleton.isOpen_compl
    have hzU : z ∈ U := hz
    let g : U → CompleteErdosInfinity := fun w ↦
      CompleteErdosInfinity.ofErdos
        (CompleteErdosSpace.replacePrefix N x (CompleteErdosInfinity.punctureRecover w))
    have hg : Continuous g :=
      CompleteErdosInfinity.continuous_ofErdos.comp
        ((CompleteErdosSpace.continuous_replacePrefix N x).comp
          CompleteErdosInfinity.continuous_punctureRecover)
    have hcon_on : ContinuousOn (prefixCone N x) U := by
      rw [continuousOn_iff_continuous_domRestrict]
      have heq : U.domRestrict (prefixCone N x) = g := by
        funext ⟨w, hw⟩
        have hwp : w ≠ CompleteErdosInfinity.point := hw
        simp only [Set.domRestrict, prefixCone, g, hwp, ↓reduceDIte]
        rfl
      rw [heq]
      exact hg
    exact hcon_on.continuousAt (hU.mem_nhds hzU)

private theorem eq_q_of_prefix_disjoint {f : CompleteErdosInfinity → CompleteErdosInfinity}
    (hf : Continuous f) (hq : f CompleteErdosInfinity.point ≠ CompleteErdosInfinity.point)
    {x : CompleteErdosSpace} {N : ℕ}
    (hdisj : ∀ y : CompleteErdosSpace, (∀ i < N, y.val i = x.val i) →
      f (CompleteErdosInfinity.ofErdos y) ≠ CompleteErdosInfinity.point) :
    f (CompleteErdosInfinity.ofErdos x) = f CompleteErdosInfinity.point := by
  have hcone_cont : Continuous (prefixCone N x) := prefixCone_continuous N x
  have hsub : range (f ∘ prefixCone N x) ⊆
      ({CompleteErdosInfinity.point}ᶜ : Set CompleteErdosInfinity) := by
    rintro _ ⟨z, rfl⟩
    by_cases hz : z = CompleteErdosInfinity.point
    · subst hz
      simpa only [Function.comp_apply, prefixCone, ↓reduceDIte, mem_compl_iff, mem_singleton_iff,
          ne_eq] using hq
    · simp only [Function.comp_apply, prefixCone, hz, ↓reduceDIte, mem_compl_iff,
        mem_singleton_iff]
      apply hdisj
      intro i hi
      change (CompleteErdosSpace.truncate N x).val i +
          (CompleteErdosInfinity.punctureRecover ⟨z, hz⟩).val i -
          (CompleteErdosSpace.truncate N (CompleteErdosInfinity.punctureRecover ⟨z, hz⟩)).val i =
        x.val i
      rw [CompleteErdosSpace.truncate_apply, CompleteErdosSpace.truncate_apply]
      simp only [hi, ↓reduceIte, ne_eq, add_sub_cancel_right]
  have hpre : IsPreconnected (range (f ∘ prefixCone N x)) :=
    isPreconnected_range (hf.comp hcone_cont)
  have hsing : (range (f ∘ prefixCone N x)).Subsingleton :=
    CompleteErdosInfinity.isTotallyDisconnected_compl_point _ hsub hpre
  have hmem_x : f (CompleteErdosInfinity.ofErdos x) ∈ range (f ∘ prefixCone N x) := by
    refine ⟨CompleteErdosInfinity.ofErdos x, ?_⟩
    simp only [Function.comp_apply, prefixCone, CompleteErdosInfinity.ofErdos_ne_point, ↓reduceDIte]
    congr 1
    have hrec : CompleteErdosInfinity.punctureRecover
        ⟨CompleteErdosInfinity.ofErdos x, CompleteErdosInfinity.ofErdos_ne_point x⟩ = x := by
      apply CompleteErdosInfinity.ofErdos_injective
      exact CompleteErdosInfinity.ofErdos_punctureRecover _
    rw [hrec]
    congr 1
    apply Subtype.ext
    apply lp.ext
    funext i
    change (CompleteErdosSpace.truncate N x).val i + x.val i -
        (CompleteErdosSpace.truncate N x).val i = x.val i
    ring
  have hmem_p : f CompleteErdosInfinity.point ∈ range (f ∘ prefixCone N x) :=
    ⟨CompleteErdosInfinity.point, by simp only [Function.comp_apply, prefixCone, ↓reduceDIte]⟩
  exact hsing hmem_x hmem_p

private def prefixSet (F : Set CompleteErdosSpace) (a : CompleteErdosSpace) (N : ℕ) :
    Set CompleteErdosSpace :=
  {y ∈ F | ∀ i < N, y.val i = a.val i}

private def maxSq (F : Set CompleteErdosSpace) (a : CompleteErdosSpace) (N : ℕ) : ℝ :=
  sSup ((fun y : CompleteErdosSpace ↦ ‖y.val‖ ^ 2) '' prefixSet F a N)

private theorem bddAbove_sq_of_bounded {F : Set CompleteErdosSpace} {R : ℝ}
    (hR : ∀ y ∈ F, ‖y.val‖ ≤ R) (a : CompleteErdosSpace) (N : ℕ) :
    BddAbove ((fun y : CompleteErdosSpace ↦ ‖y.val‖ ^ 2) '' prefixSet F a N) := by
  refine ⟨R ^ 2, ?_⟩
  rintro _ ⟨y, ⟨hyF, _⟩, rfl⟩
  exact sq_le_sq' (by linarith [norm_nonneg y.val, hR y hyF]) (hR y hyF)

private theorem sq_le_maxSq {F : Set CompleteErdosSpace} {R : ℝ}
    (hR : ∀ y ∈ F, ‖y.val‖ ≤ R) {a y : CompleteErdosSpace} {N : ℕ}
    (hy : y ∈ prefixSet F a N) :
    ‖y.val‖ ^ 2 ≤ maxSq F a N :=
  le_csSup (bddAbove_sq_of_bounded hR a N) ⟨y, hy, rfl⟩

private structure GreedyState (F : Set CompleteErdosSpace) (j : ℕ) where
  pt : CompleteErdosSpace
  cut : ℕ
  memF : pt ∈ F
  prevPt : CompleteErdosSpace
  prevCut : ℕ
  inPrev : pt ∈ prefixSet F prevPt prevCut
  nearMax : maxSq F prevPt prevCut - (1 / 4 : ℝ) ^ j < ‖pt.val‖ ^ 2

private theorem exists_greedy_step {F : Set CompleteErdosSpace}
    {j : ℕ} (s : GreedyState F j) :
    ∃ s' : GreedyState F (j + 1),
      s.cut < s'.cut ∧
      s'.prevPt = s.pt ∧
      s'.prevCut = s'.cut ∧
      ‖s.pt.val - (CompleteErdosSpace.truncate s'.cut s.pt).val‖ < (1 / 2 : ℝ) ^ (j + 1) := by
  have hrad : (0 : ℝ) < (1 / 2 : ℝ) ^ (j + 1) := by positivity
  have htend := CompleteErdosSpace.tendsto_truncate s.pt
  rw [Metric.tendsto_atTop] at htend
  obtain ⟨N₀, hN₀⟩ := htend ((1 / 2 : ℝ) ^ (j + 1)) hrad
  let N : ℕ := max N₀ (s.cut + 1)
  have hN_gt : s.cut < N := by dsimp only [N]; omega
  have htail : ‖s.pt.val - (CompleteErdosSpace.truncate N s.pt).val‖ < (1 / 2 : ℝ) ^ (j + 1) := by
    have hd := hN₀ N (le_max_left _ _)
    change dist (CompleteErdosSpace.truncate N s.pt).val s.pt.val < _ at hd
    rw [dist_comm, dist_eq_norm] at hd
    exact hd
  have hne : ((fun y : CompleteErdosSpace ↦ ‖y.val‖ ^ 2) '' prefixSet F s.pt N).Nonempty :=
    ⟨‖s.pt.val‖ ^ 2, s.pt, ⟨s.memF, fun _ _ ↦ rfl⟩, rfl⟩
  have hgap : (0 : ℝ) < (1 / 4 : ℝ) ^ (j + 1) := by positivity
  obtain ⟨_, ⟨y, hy, rfl⟩, hy_gt⟩ :=
    exists_lt_of_lt_csSup hne (sub_lt_self (maxSq F s.pt N) hgap)
  exact ⟨⟨y, N, hy.1, s.pt, N, hy, hy_gt⟩, hN_gt, rfl, rfl, htail⟩

private theorem greedy_step_dist {F : Set CompleteErdosSpace} {R : ℝ}
    (hR : ∀ y ∈ F, ‖y.val‖ ≤ R) (seq : ∀ j, GreedyState F j)
    (hstep : ∀ j,
      (seq j).cut < (seq (j + 1)).cut ∧
      (seq (j + 1)).prevPt = (seq j).pt ∧
      (seq (j + 1)).prevCut = (seq (j + 1)).cut ∧
      ‖(seq j).pt.val - (CompleteErdosSpace.truncate (seq (j + 1)).cut (seq j).pt).val‖ <
        (1 / 2 : ℝ) ^ (j + 1))
    (hcut0 : (seq 0).prevCut = 0) (j : ℕ) :
    dist (seq j).pt (seq (j + 1)).pt ≤ 3 * (1 / 2 : ℝ) ^ j := by
  have hprev_le : ‖(seq (j + 1)).pt.val‖ ^ 2 ≤ maxSq F (seq j).prevPt (seq j).prevCut := by
    apply sq_le_maxSq hR
    refine ⟨(seq (j + 1)).memF, fun i hi ↦ ?_⟩
    have h1 : (seq (j + 1)).pt ∈ prefixSet F (seq j).pt (seq (j + 1)).cut := by
      have h := (seq (j + 1)).inPrev
      rwa [(hstep j).2.1, (hstep j).2.2.1] at h
    have hi' : i < (seq (j + 1)).cut := by
      cases j with
      | zero => rw [hcut0] at hi; exact (Nat.not_lt_zero i hi).elim
      | succ k =>
        have hpc := (hstep k).2.2.1
        have hlt := (hstep (k + 1)).1
        omega
    exact (h1.2 i hi').trans ((seq j).inPrev.2 i hi)
  let N := (seq (j + 1)).cut
  have htr : CompleteErdosSpace.truncate N (seq (j + 1)).pt =
      CompleteErdosSpace.truncate N (seq j).pt := by
    apply truncate_eq_of_eq_prefix
    have h := (seq (j + 1)).inPrev
    rw [(hstep j).2.1, (hstep j).2.2.1] at h
    exact h.2
  have hsq1 := sq_norm_eq_add_tail N (seq (j + 1)).pt
  have hsq2 := sq_norm_eq_add_tail N (seq j).pt
  rw [htr] at hsq1
  have hlt_sq : ‖(seq (j + 1)).pt.val‖ ^ 2 < ‖(seq j).pt.val‖ ^ 2 + (1 / 4 : ℝ) ^ j := by
    linarith [hprev_le, (seq j).nearMax]
  have htail_j : ‖(seq j).pt.val - (CompleteErdosSpace.truncate N (seq j).pt).val‖ <
      (1 / 2 : ℝ) ^ (j + 1) := (hstep j).2.2.2
  have htail_j_sq : ‖(seq j).pt.val - (CompleteErdosSpace.truncate N (seq j).pt).val‖ ^ 2 <
      (1 / 4 : ℝ) ^ (j + 1) := by
    have hnn := norm_nonneg ((seq j).pt.val - (CompleteErdosSpace.truncate N (seq j).pt).val)
    calc ‖(seq j).pt.val - (CompleteErdosSpace.truncate N (seq j).pt).val‖ ^ 2
        < ((1 / 2 : ℝ) ^ (j + 1)) ^ 2 := by nlinarith
      _ = (1 / 4 : ℝ) ^ (j + 1) := by rw [← pow_mul, mul_comm, pow_mul]; norm_num
  have htail_succ_sq :
      ‖(seq (j + 1)).pt.val - (CompleteErdosSpace.truncate N (seq j).pt).val‖ ^ 2 <
        (2 * (1 / 2 : ℝ) ^ j) ^ 2 := by
    have h1 : ‖(seq (j + 1)).pt.val - (CompleteErdosSpace.truncate N (seq j).pt).val‖ ^ 2 <
        (1 / 4 : ℝ) ^ (j + 1) + (1 / 4 : ℝ) ^ j := by linarith
    have h2 : (1 / 4 : ℝ) ^ (j + 1) ≤ (1 / 4 : ℝ) ^ j :=
      pow_le_pow_of_le_one (by norm_num) (by norm_num) (Nat.le_succ j)
    have h3 : (2 * (1 / 2 : ℝ) ^ j) ^ 2 = 4 * (1 / 4 : ℝ) ^ j := by
      rw [mul_pow, ← pow_mul, mul_comm j 2, pow_mul]; norm_num
    have h4 : (0 : ℝ) < (1 / 4 : ℝ) ^ j := by positivity
    linarith
  have htail_succ :
      ‖(seq (j + 1)).pt.val - (CompleteErdosSpace.truncate N (seq j).pt).val‖ <
        2 * (1 / 2 : ℝ) ^ j := by
    have hnn :=
      norm_nonneg ((seq (j + 1)).pt.val - (CompleteErdosSpace.truncate N (seq j).pt).val)
    have hp : (0 : ℝ) < 2 * (1 / 2 : ℝ) ^ j := by positivity
    nlinarith
  have htri : dist (seq j).pt (seq (j + 1)).pt ≤
      ‖(seq j).pt.val - (CompleteErdosSpace.truncate N (seq j).pt).val‖ +
      ‖(seq (j + 1)).pt.val - (CompleteErdosSpace.truncate N (seq j).pt).val‖ := by
    change dist (seq j).pt.val (seq (j + 1)).pt.val ≤ _
    rw [dist_eq_norm]
    have heq : (seq j).pt.val - (seq (j + 1)).pt.val =
        ((seq j).pt.val - (CompleteErdosSpace.truncate N (seq j).pt).val) -
        ((seq (j + 1)).pt.val - (CompleteErdosSpace.truncate N (seq j).pt).val) := by abel
    rw [heq]
    exact norm_sub_le _ _
  have hhalf : (1 / 2 : ℝ) ^ (j + 1) ≤ (1 / 2 : ℝ) ^ j :=
    pow_le_pow_of_le_one (by norm_num) (by norm_num) (Nat.le_succ j)
  linarith

private theorem no_closed_bounded_avoiding_prefix {F : Set CompleteErdosSpace}
    (hFclosed : IsClosed F) (hFne : F.Nonempty) {R : ℝ} (hR : ∀ y ∈ F, ‖y.val‖ ≤ R)
    (havoid : Disjoint F (closure {x : CompleteErdosSpace | ∃ N, prefixSet F x N = ∅})) :
    False := by
  let U : Set CompleteErdosSpace := {x : CompleteErdosSpace | ∃ N, prefixSet F x N = ∅}
  obtain ⟨x₀, hx₀⟩ := hFne
  have hne0 : ((fun y : CompleteErdosSpace ↦ ‖y.val‖ ^ 2) '' prefixSet F x₀ 0).Nonempty :=
    ⟨‖x₀.val‖ ^ 2, x₀, ⟨hx₀, fun i hi ↦ (Nat.not_lt_zero i hi).elim⟩, rfl⟩
  obtain ⟨_, ⟨a₀, ha₀, rfl⟩, ha₀_gt⟩ :=
    exists_lt_of_lt_csSup hne0 (sub_lt_self (maxSq F x₀ 0) (by norm_num : (0 : ℝ) < 1))
  let s₀ : GreedyState F 0 :=
    ⟨a₀, 0, ha₀.1, x₀, 0, ha₀, by simpa only [one_div, pow_zero] using ha₀_gt⟩
  let step : ∀ j, GreedyState F j → GreedyState F (j + 1) :=
    fun _ s ↦ Classical.choose (exists_greedy_step s)
  let seq : ∀ j, GreedyState F j := Nat.rec s₀ step
  have hstep : ∀ j,
      (seq j).cut < (seq (j + 1)).cut ∧
      (seq (j + 1)).prevPt = (seq j).pt ∧
      (seq (j + 1)).prevCut = (seq (j + 1)).cut ∧
      ‖(seq j).pt.val - (CompleteErdosSpace.truncate (seq (j + 1)).cut (seq j).pt).val‖ <
        (1 / 2 : ℝ) ^ (j + 1) := fun j ↦
    Classical.choose_spec (exists_greedy_step (seq j))
  have hcauchy : CauchySeq (fun j ↦ (seq j).pt) :=
    cauchySeq_of_le_geometric (1 / 2) 3 (by norm_num) (greedy_step_dist hR seq hstep rfl)
  obtain ⟨a_inf, hlim⟩ := cauchySeq_tendsto_of_complete hcauchy
  have ha_inf_F : a_inf ∈ F :=
    hFclosed.mem_of_tendsto hlim (Eventually.of_forall fun j ↦ (seq j).memF)
  have hnot_cl : a_inf ∉ closure U := Set.disjoint_left.mp havoid ha_inf_F
  obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.mp isClosed_closure.isOpen_compl a_inf hnot_cl
  obtain ⟨k, hk⟩ := exists_pow_lt_of_lt_one (by linarith : (0 : ℝ) < ε / 4)
    (by norm_num : (1 / 2 : ℝ) < 1)
  rw [Metric.tendsto_atTop] at hlim
  obtain ⟨J₀, hJ₀⟩ := hlim (ε / 4) (by linarith)
  let j : ℕ := max J₀ (k + 2)
  have hj_lim : dist (seq j).pt a_inf < ε / 4 := hJ₀ j (le_max_left _ _)
  let L : ℕ := (seq (j + 1)).cut
  have htail_j : ‖(seq j).pt.val - (CompleteErdosSpace.truncate L (seq j).pt).val‖ <
      (1 / 2 : ℝ) ^ (j + 1) := (hstep j).2.2.2
  have h4j_strict : (1 / 4 : ℝ) ^ j < (1 / 4 : ℝ) * (1 / 4 : ℝ) ^ k := by
    have hk2 : k + 2 ≤ j := le_max_right _ _
    have hle := pow_le_pow_of_le_one (by norm_num : (0 : ℝ) ≤ 1 / 4)
      (by norm_num : (1 / 4 : ℝ) ≤ 1) hk2
    have hpow : (1 / 4 : ℝ) ^ (k + 2) = (1 / 16 : ℝ) * (1 / 4 : ℝ) ^ k := by
      rw [pow_add]; ring
    have hpos4k : (0 : ℝ) < (1 / 4 : ℝ) ^ k := by positivity
    linarith
  have htail_sq : ‖(seq j).pt.val - (CompleteErdosSpace.truncate L (seq j).pt).val‖ ^ 2 <
      (1 / 4 : ℝ) * (1 / 4 : ℝ) ^ k := by
    have hnn := norm_nonneg ((seq j).pt.val - (CompleteErdosSpace.truncate L (seq j).pt).val)
    have h1 : ‖(seq j).pt.val - (CompleteErdosSpace.truncate L (seq j).pt).val‖ ^ 2 <
        (1 / 4 : ℝ) ^ (j + 1) := by
      calc ‖(seq j).pt.val - (CompleteErdosSpace.truncate L (seq j).pt).val‖ ^ 2
          < ((1 / 2 : ℝ) ^ (j + 1)) ^ 2 := by nlinarith
        _ = (1 / 4 : ℝ) ^ (j + 1) := by rw [← pow_mul, mul_comm, pow_mul]; norm_num
    have h2 : (1 / 4 : ℝ) ^ (j + 1) ≤ (1 / 4 : ℝ) ^ j :=
      pow_le_pow_of_le_one (by norm_num) (by norm_num) (Nat.le_succ j)
    linarith
  have haL_nonneg : 0 ≤ (seq j).pt.val L := by
    rcases (seq j).pt.property L with h | ⟨m, hm⟩
    · linarith
    · rw [← hm]; positivity
  have haL_le : (seq j).pt.val L ≤ (1 / 2 : ℝ) ^ k := by
    have hterm : ((seq j).pt.val L) ^ 2 ≤
        ‖(seq j).pt.val - (CompleteErdosSpace.truncate L (seq j).pt).val‖ ^ 2 := by
      rw [sq_norm_eq_tsum]
      have hL : (((seq j).pt.val - (CompleteErdosSpace.truncate L (seq j).pt).val) L) ^ 2 =
          ((seq j).pt.val L) ^ 2 := by
        change ((seq j).pt.val L - (CompleteErdosSpace.truncate L (seq j).pt).val L) ^ 2 = _
        rw [CompleteErdosSpace.truncate_apply]
        simp only [lt_self_iff_false, ↓reduceIte, sub_zero]
      rw [← hL]
      exact (summable_sq _).le_tsum L (fun i _ ↦ sq_nonneg _)
    have hsq_lt : ((seq j).pt.val L) ^ 2 < ((1 / 2 : ℝ) ^ k) ^ 2 := by
      have hpow : ((1 / 2 : ℝ) ^ k) ^ 2 = (1 / 4 : ℝ) ^ k := by
        rw [← pow_mul, mul_comm, pow_mul]; norm_num
      have hpos4k : (0 : ℝ) < (1 / 4 : ℝ) ^ k := by positivity
      linarith
    have hpos2k : (0 : ℝ) < (1 / 2 : ℝ) ^ k := by positivity
    nlinarith
  let x : CompleteErdosSpace :=
    ⟨(seq j).pt.val + lp.single 2 L ((1 / 2 : ℝ) ^ k - (seq j).pt.val L), fun i ↦ by
      by_cases hi : i = L
      · subst hi
        simp only [lp.coeFn_add, Pi.add_apply, lp.single_apply, Pi.single_eq_same,
          add_sub_cancel]
        exact Or.inr ⟨k, rfl⟩
      · simpa [lp.single_apply, hi] using (seq j).pt.property i⟩
  have hdist_x : dist x (seq j).pt < ε / 4 := by
    change dist x.val (seq j).pt.val < ε / 4
    rw [dist_eq_norm]
    have hsub : x.val - (seq j).pt.val = lp.single 2 L ((1 / 2 : ℝ) ^ k - (seq j).pt.val L) := by
      dsimp only [x]; abel
    rw [hsub, lp.norm_single (by norm_num), Real.norm_eq_abs, abs_of_nonneg (by linarith)]
    linarith
  have hx_notU : x ∉ U := by
    intro hxU
    have hx_ball : dist x a_inf < ε := lt_of_le_of_lt (dist_triangle x (seq j).pt a_inf)
      (by linarith)
    exact hball hx_ball (subset_closure hxU)
  obtain ⟨y, hy⟩ : (prefixSet F x (L + 1)).Nonempty :=
    Set.ne_empty_iff_nonempty.mp fun hempty ↦ hx_notU ⟨L + 1, hempty⟩
  have hy_prev : y ∈ prefixSet F (seq j).prevPt (seq j).prevCut := by
    refine ⟨hy.1, fun i hi ↦ ?_⟩
    have hj_ne : j ≠ 0 := by dsimp only [ne_eq, j]; omega
    obtain ⟨m, hm⟩ := Nat.exists_eq_succ_of_ne_zero hj_ne
    have hpc : (seq j).prevCut = (seq j).cut := by rw [hm]; exact (hstep m).2.2.1
    have hlt : (seq j).cut < L := (hstep j).1
    have hiL : i < L := by omega
    have h1 : y.val i = x.val i := hy.2 i (by omega)
    have h2 : x.val i = (seq j).pt.val i := by
      have hne : i ≠ L := by omega
      change (seq j).pt.val i + lp.single (E := fun _ : ℕ ↦ ℝ) 2 L _ i = _
      simp only [one_div, inv_pow, lp.single_sub, AddSubgroupClass.coe_sub, PreLp.sub_apply,
          lp.single_apply, ne_eq, hne, not_false_eq_true, Pi.single_eq_of_ne, sub_self, add_zero]
    exact h1.trans (h2.trans ((seq j).inPrev.2 i hi))
  have hy_le : ‖y.val‖ ^ 2 ≤ maxSq F (seq j).prevPt (seq j).prevCut :=
    sq_le_maxSq hR hy_prev
  have hy_ge : ‖(CompleteErdosSpace.truncate L (seq j).pt).val‖ ^ 2 + (1 / 4 : ℝ) ^ k ≤
      ‖y.val‖ ^ 2 := by
    rw [sq_norm_truncate, sq_norm_eq_tsum y.val]
    have hsum_le : ∑ i ∈ Finset.range (L + 1), (y.val i) ^ 2 ≤ ∑' i, (y.val i) ^ 2 :=
      (summable_sq y.val).sum_le_tsum (Finset.range (L + 1)) (fun i _ ↦ sq_nonneg _)
    rw [Finset.sum_range_succ] at hsum_le
    have hpref_sum : ∑ i ∈ Finset.range L, (y.val i) ^ 2 =
        ∑ i ∈ Finset.range L, ((seq j).pt.val i) ^ 2 := by
      refine Finset.sum_congr rfl fun i hi ↦ ?_
      have hiL : i < L := Finset.mem_range.mp hi
      have h1 : y.val i = x.val i := hy.2 i (by omega)
      have h2 : x.val i = (seq j).pt.val i := by
        have hne : i ≠ L := by omega
        change (seq j).pt.val i + lp.single (E := fun _ : ℕ ↦ ℝ) 2 L _ i = _
        simp only [one_div, inv_pow, lp.single_sub, AddSubgroupClass.coe_sub, PreLp.sub_apply,
            lp.single_apply, ne_eq, hne, not_false_eq_true, Pi.single_eq_of_ne, sub_self, add_zero]
      rw [h1, h2]
    have hyL : (y.val L) ^ 2 = (1 / 4 : ℝ) ^ k := by
      have h1 : y.val L = x.val L := hy.2 L (Nat.lt_succ_self L)
      have h2 : x.val L = (1 / 2 : ℝ) ^ k := by
        change (seq j).pt.val L + lp.single (E := fun _ : ℕ ↦ ℝ) 2 L _ L = _
        simp only [one_div, inv_pow, lp.single_sub, AddSubgroupClass.coe_sub, PreLp.sub_apply,
            lp.single_apply, Pi.single_eq_same, add_sub_cancel]
      rw [h1, h2, ← pow_mul, mul_comm, pow_mul]; norm_num
    linarith
  have hsq_j := sq_norm_eq_add_tail L (seq j).pt
  have hpos4k : (0 : ℝ) < (1 / 4 : ℝ) ^ k := by positivity
  linarith [(seq j).nearMax]

/-- `CompleteErdosInfinity` has the fixed-point property. -/
theorem completeErdosInfinity_fixedPointProperty : FixedPointProperty CompleteErdosInfinity := by
  refine ⟨fun f hf ↦ ?_⟩
  by_contra hnofix
  push Not at hnofix
  have hq : f CompleteErdosInfinity.point ≠ CompleteErdosInfinity.point :=
    hnofix CompleteErdosInfinity.point
  let F : Set CompleteErdosSpace :=
    (f ∘ CompleteErdosInfinity.ofErdos) ⁻¹' {CompleteErdosInfinity.point}
  have hFclosed : IsClosed F :=
    isClosed_singleton.preimage (hf.comp CompleteErdosInfinity.continuous_ofErdos)
  have hFne : F.Nonempty := by
    by_contra hempty
    rw [Set.not_nonempty_iff_eq_empty] at hempty
    have hsub : range f ⊆ ({CompleteErdosInfinity.point}ᶜ : Set CompleteErdosInfinity) := by
      rintro _ ⟨z, rfl⟩
      rcases CompleteErdosInfinity.eq_point_or_mem_range z with rfl | ⟨x, rfl⟩
      · exact hq
      · intro hfx
        have hxF : x ∈ F := hfx
        rw [hempty] at hxF
        exact hxF
    have hsing : (range f).Subsingleton :=
      CompleteErdosInfinity.isTotallyDisconnected_compl_point _ hsub (isPreconnected_range hf)
    have heq : f (f CompleteErdosInfinity.point) = f CompleteErdosInfinity.point :=
      hsing ⟨f CompleteErdosInfinity.point, rfl⟩ ⟨CompleteErdosInfinity.point, rfl⟩
    exact hnofix (f CompleteErdosInfinity.point) heq
  obtain ⟨r, hr, hball⟩ := Metric.isOpen_iff.mp
    ((isClosed_singleton.isOpen_compl).preimage hf) CompleteErdosInfinity.point hq
  have hR : ∀ y ∈ F, ‖y.val‖ ≤ r⁻¹ := by
    intro y hy
    by_contra hgt
    push Not at hgt
    have hd : dist (CompleteErdosInfinity.ofErdos y) CompleteErdosInfinity.point < r := by
      rw [CompleteErdosInfinity.dist_ofErdos_point]
      have hpos : 0 < 1 + ‖y.val‖ := by positivity
      have hinv : (1 + ‖y.val‖)⁻¹ < (r⁻¹)⁻¹ :=
        (inv_lt_inv₀ hpos (inv_pos.mpr hr)).mpr (by linarith)
      simpa only [gt_iff_lt, inv_inv] using hinv
    exact hball hd hy
  let U : Set CompleteErdosSpace := {x : CompleteErdosSpace | ∃ N, prefixSet F x N = ∅}
  have hU_eq : ∀ x ∈ U,
      f (CompleteErdosInfinity.ofErdos x) = f CompleteErdosInfinity.point := by
    rintro x ⟨N, hN⟩
    exact eq_q_of_prefix_disjoint hf hq (N := N) fun y hy hfy ↦ by
      have hy_mem : y ∈ prefixSet F x N := ⟨hfy, hy⟩
      rw [hN] at hy_mem
      exact hy_mem
  have hcl_eq : ∀ x ∈ closure U,
      f (CompleteErdosInfinity.ofErdos x) = f CompleteErdosInfinity.point := by
    have hcl_sub : closure U ⊆
        (f ∘ CompleteErdosInfinity.ofErdos) ⁻¹' {f CompleteErdosInfinity.point} :=
      closure_minimal hU_eq
        (isClosed_singleton.preimage (hf.comp CompleteErdosInfinity.continuous_ofErdos))
    exact fun x hx ↦ hcl_sub hx
  have havoid : Disjoint F (closure U) := by
    refine Set.disjoint_left.mpr fun x hxF hxcl ↦ ?_
    have h1 : f (CompleteErdosInfinity.ofErdos x) = CompleteErdosInfinity.point := hxF
    have h2 : f (CompleteErdosInfinity.ofErdos x) = f CompleteErdosInfinity.point := hcl_eq x hxcl
    exact hq (h2.symm.trans h1)
  exact no_closed_bounded_avoiding_prefix hFclosed hFne hR havoid

/-- `CompleteErdosInfinity` is not path-preconnected. -/
theorem completeErdosInfinity_not_pathPreconnected :
    ¬ PathPreconnectedSpace CompleteErdosInfinity := by
  intro hpath
  let p := CompleteErdosInfinity.point
  let q := CompleteErdosInfinity.ofErdos 0
  have hpq : q ≠ p := CompleteErdosInfinity.ofErdos_ne_point 0
  obtain ⟨γ⟩ := hpath.joined p q
  let K : Set ℝ := {t : ℝ | ∃ ht : t ∈ Icc (0 : ℝ) 1, γ ⟨t, ht⟩ = p}
  have hK_ne : K.Nonempty := ⟨0, ⟨le_rfl, zero_le_one⟩, γ.source⟩
  have hK_bdd : BddAbove K := ⟨1, fun _ ⟨ht, _⟩ ↦ ht.2⟩
  let t₀ : ℝ := sSup K
  have ht₀_ge : 0 ≤ t₀ := le_csSup hK_bdd ⟨⟨le_rfl, zero_le_one⟩, γ.source⟩
  have ht₀_le : t₀ ≤ 1 := csSup_le hK_ne fun _ ⟨ht, _⟩ ↦ ht.2
  have hK_closed : IsClosed K := by
    have hsub : K = ((↑) : unitInterval → ℝ) '' (γ ⁻¹' {p}) := by
      ext t
      simp only [K, mem_ofPred_eq, mem_image, mem_preimage, mem_singleton_iff, Subtype.exists]
      exact ⟨fun ⟨ht, h⟩ ↦ ⟨t, ht, h, rfl⟩, fun ⟨s, hs, h, hst⟩ ↦ hst ▸ ⟨hs, h⟩⟩
    rw [hsub]
    exact ((isClosed_singleton.preimage γ.continuous).isCompact).image continuous_subtypeVal
      |>.isClosed
  have ht₀_K : t₀ ∈ K := hK_closed.csSup_mem hK_ne hK_bdd
  have hγt₀ : γ ⟨t₀, ⟨ht₀_ge, ht₀_le⟩⟩ = p := ht₀_K.2
  have ht₀_lt : t₀ < 1 := lt_of_le_of_ne ht₀_le fun h1 ↦ by
    have : γ ⟨1, ⟨zero_le_one, le_rfl⟩⟩ = p := by
      have heq : (⟨t₀, ⟨ht₀_ge, ht₀_le⟩⟩ : unitInterval) = ⟨1, ⟨zero_le_one, le_rfl⟩⟩ :=
        Subtype.ext h1
      rwa [heq] at hγt₀
    exact hpq (γ.target.symm.trans this)
  let S : Set unitInterval := {u : unitInterval | t₀ < (u : ℝ)}
  have hS_pre : IsPreconnected S := by
    have himg : ((↑) : unitInterval → ℝ) '' S = Ioc t₀ 1 := by
      ext x
      simp only [S, mem_image, mem_ofPred_eq, Subtype.exists, mem_Ioc]
      exact ⟨fun ⟨a, ha, hgt, hax⟩ ↦ hax ▸ ⟨hgt, ha.2⟩,
        fun ⟨hgt, hle⟩ ↦ ⟨x, ⟨by linarith, hle⟩, hgt, rfl⟩⟩
    exact (IsInducing.subtypeVal.isPreconnected_image (s := S)).mp (himg ▸ isPreconnected_Ioc)
  have hγS_sub : γ '' S ⊆ ({p}ᶜ : Set CompleteErdosInfinity) := by
    rintro _ ⟨u, hu, rfl⟩ hup
    have huK : (u : ℝ) ∈ K := ⟨u.property, hup⟩
    exact not_lt_of_ge (le_csSup hK_bdd huK) hu
  have hsing : (γ '' S).Subsingleton :=
    CompleteErdosInfinity.isTotallyDisconnected_compl_point _ hγS_sub
      (hS_pre.image γ γ.continuous.continuousOn)
  have hconst : ∀ u ∈ S, γ u = q := fun u hu ↦ by
    have h1 : γ ⟨1, ⟨zero_le_one, le_rfl⟩⟩ ∈ γ '' S := ⟨⟨1, ⟨zero_le_one, le_rfl⟩⟩, ht₀_lt, rfl⟩
    have h2 : γ u ∈ γ '' S := ⟨u, hu, rfl⟩
    exact (hsing h2 h1).trans γ.target
  have hcl : (⟨t₀, ⟨ht₀_ge, ht₀_le⟩⟩ : unitInterval) ∈ closure S := by
    rw [Metric.mem_closure_iff]
    intro ε hε
    let t' := min 1 (t₀ + ε / 2)
    have ht'_gt : t₀ < t' := lt_min ht₀_lt (by linarith)
    have ht'_mem : t' ∈ Icc (0 : ℝ) 1 := ⟨by linarith, min_le_left _ _⟩
    refine ⟨⟨t', ht'_mem⟩, ht'_gt, ?_⟩
    change |t₀ - t'| < ε
    rw [abs_of_neg (by linarith)]
    have : t' ≤ t₀ + ε / 2 := min_le_right _ _
    linarith
  have hcl_sub : closure S ⊆ γ ⁻¹' {q} :=
    closure_minimal hconst (isClosed_singleton.preimage γ.continuous)
  exact hpq ((hcl_sub hcl).symm.trans hγt₀)

/-- Solution to `TBE-OP-5431`: `CompleteErdosInfinity` is a non-path-connected, biconnected Polish
space with the fixed-point property. -/
theorem solution :
    FrontierMined.PolishSpacesRowMUA3x079NotPathConnectedAndBiconnectedAndFixedPointProperty :=
  ⟨CompleteErdosInfinity, inferInstance, inferInstance, inferInstance,
    completeErdosInfinity_fixedPointProperty, completeErdosInfinity_not_pathPreconnected,
    inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5431

end
end _Consolidated_009

-- Source: TbeOp5439.lean
section _Consolidated_010

/-!
# TBE-OP-5439: a non-compact bihomogeneous Polish space that is not countable dense homogeneous

We prove
`PolishSpacesRowMUA3x087NotCompactAndBihomogeneousAndNotCountableDenseHomogeneous`
(in `FrontierMined`). The witness is the product of the dyadic solenoid `S` and the real line: it is
not compact, it is bihomogeneous as a product of bihomogeneous spaces, and it is not countable dense
homogeneous by Ungar's theorem, since it is connected and locally compact but not locally connected
(its open continuous image `S` is not). The facts used are proved in
`Solutions/SolenoidProducts.lean`. A short argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5439

open TopologyByExample TopologyByExample.OpenProblems FrontierMined PolishSpaces
  Solutions.SolenoidProducts

/-- TBE-OP-5439 holds: the product of the dyadic solenoid and the real line is a non-compact
bihomogeneous Polish space that is not countable dense homogeneous. -/
theorem proved :
    PolishSpacesRowMUA3x087NotCompactAndBihomogeneousAndNotCountableDenseHomogeneous :=
  ⟨S × ℝ, inferInstance, solenoidReal_bihomogeneous, solenoidReal_not_compact, inferInstance,
    solenoidReal_not_cdh, inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5439

end
end _Consolidated_010

-- Source: TbeOp5455.lean
section _Consolidated_011

/-!
# TBE-OP-5455: a disconnected homogeneous Polish space that is not countable dense homogeneous

We prove
`PolishSpacesRowMUA3x104NotConnectedAndHomogeneousAndNotCountableDenseHomogeneous`
(in `FrontierMined`). The witness is `S × Bool`, two disjoint copies of the dyadic solenoid `S`: it
is disconnected, bihomogeneous as a product of bihomogeneous spaces, and not countable dense
homogeneous, because countable dense homogeneity would pass to the connected factor `S`, which is
not countable dense homogeneous by Ungar's theorem (it is connected, compact and not locally
connected). The facts used are proved in `Solutions/SolenoidProducts.lean`. A short argument; not
claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5455

open TopologyByExample TopologyByExample.OpenProblems FrontierMined PolishSpaces
  Solutions.SolenoidProducts

/-- TBE-OP-5455 holds: the sum of two copies of the dyadic solenoid is a disconnected homogeneous
Polish space that is not countable dense homogeneous. -/
theorem proved :
    PolishSpacesRowMUA3x104NotConnectedAndHomogeneousAndNotCountableDenseHomogeneous :=
  ⟨S × Bool, inferInstance, inferInstance, solenoidBool_not_preconnected, solenoidBool_not_cdh,
    have := solenoidBool_bihomogeneous; bihomogeneous_homogeneous, inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5455

end
end _Consolidated_011

-- Source: TbeOp5456.lean
section _Consolidated_012

/-!
# TBE-OP-5456: locally connected, countable dispersion set, not `σ`-compact Polish space

We prove
`FrontierMined.PolishSpacesRowMUA3x105LocallyConnectedAndHasCountableDispersionSetAndNotHD1C4D4`
using `BranchingTree.Space` (from `Spaces/CompleteQBranchingTree`). It is already proved Polish
and non-`σ`-compact. We prove:
1. It has a countable dispersion set `D = {point w r | w : Word, r ∈ (ℚ + √2) ∩ [0, 1]}`: since
   all branch attachments occur at rational positions, no point of `Space` can branch at an
   irrational edge position `q + √2`, so `D` separates any two distinct points.
2. It is locally connected: for any skeleton point `p₀` and `ρ > 0`, every skeleton point in
   `Metric.ball p₀ ρ` is joined to `p₀` by finitely many edge segments inside `Metric.ball p₀ ρ`;
   since `skeleton` is dense, `Metric.ball p₀ ρ` is connected, giving a basis of connected open
   neighborhoods at every point of `Space`.
A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5456

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.PolishSpaces
open TopologyByExample.OpenProblems.Solutions.BranchingTree
open Set Filter Topology Metric

/-! ### Helper lemmas on `BranchingTree.Space` -/

private theorem active_at_depth (x : Space) (j : Word) (hj : x.val j ≠ 0) (n : ℕ)
    (hn : n ≤ j.length) : ∃ w : Word, w.length = n ∧ x.val w ≠ 0 := by
  induction j with
  | nil => exact ⟨[], Nat.le_antisymm (Nat.zero_le _) hn, hj⟩
  | cons k u ih =>
    by_cases he : (k :: u).length = n
    · exact ⟨_, he, hj⟩
    have hu : x.val u ≠ 0 := (parent_eq x hj).trans_ne (mul_pos (scale_pos _) (attach_pos _)).ne'
    exact ih hu (by simp only [List.length_cons] at hn he; omega)

private theorem root_active {x : Space} (h : x ≠ point [] 0) : x.val [] ≠ 0 := by
  have hact : ∃ j, x.val j ≠ 0 := by
    by_contra! hzero
    apply h; apply Subtype.ext; ext j
    change x.val j = edge [] 0 j
    rw [edge_zero]; exact hzero j
  obtain ⟨j, hj⟩ := hact
  obtain ⟨w, hw, hxw⟩ := active_at_depth x j hj 0 (Nat.zero_le _)
  simpa only [ne_eq, List.length_eq_zero_iff.mp hw] using hxw

private noncomputable def posOn (w : Word) (x : Space) : unitInterval :=
  ⟨x.val w / scale w, div_nonneg (bounds x w).1 (scale_pos _).le,
    (div_le_one (scale_pos _)).2 (bounds x w).2⟩

private theorem exists_child {x : Space} {w : Word} (hw : x.val w ≠ 0)
    (h : x ≠ point w (posOn w x)) :
    ∃ k : Label, x.val (k :: w) ≠ 0 ∧ attach k = (posOn w x : ℝ) := by
  have hact : ∃ j : Word, w.length < j.length ∧ x.val j ≠ 0 := by
    by_contra! hn
    apply h; apply Subtype.ext; ext j
    by_cases hl : j.length ≤ w.length
    · exact low_match x hw hl
    · exact (hn j (by omega)).trans
        (edge_coord_zero _ (by omega) (by rintro rfl; simp at hl)).symm
  obtain ⟨j, hj, hxj⟩ := hact
  obtain ⟨v, hv, hxv⟩ := active_at_depth x j hxj (w.length + 1) hj
  cases v with
  | nil => simp only [List.length_nil, Nat.right_eq_add, Nat.add_eq_zero_iff,
      List.length_eq_zero_iff, one_ne_zero, and_false] at hv
  | cons k u =>
    have hl : u.length = w.length := by simpa only [List.length_cons,
        Nat.add_right_cancel_iff] using hv
    have heu : u = w := by
      by_contra hne
      have he := low_match (j := u) x hw hl.le
      rw [edge_coord_zero _ hl.ge hne, parent_eq x hxv] at he
      exact (mul_pos (scale_pos _) (attach_pos _)).ne' he
    subst u
    refine ⟨k, hxv, ?_⟩
    change attach k = x.val w / scale w
    rw [parent_eq x hxv, mul_div_cancel_left₀ _ (scale_pos _).ne']

/-! ### Part 1: Countable dispersion set -/

private theorem irrational_rat_add_sqrt_two (q : ℚ) : Irrational ((q : ℝ) + Real.sqrt 2) :=
  irrational_sqrt_two.ratCast_add q

private theorem branchTree_hasCountableDispersionSet : HasCountableDispersionSet Space := by
  let D : Set Space :=
    {z : Space | ∃ (w : Word) (q : ℚ) (h0 : 0 ≤ (q : ℝ) + Real.sqrt 2)
      (h1 : (q : ℝ) + Real.sqrt 2 ≤ 1), z = point w ⟨(q : ℝ) + Real.sqrt 2, h0, h1⟩}
  have hDc : D.Countable := by
    let f : Word × ℚ → Set Space := fun p ↦
      if h : 0 ≤ (p.2 : ℝ) + Real.sqrt 2 ∧ (p.2 : ℝ) + Real.sqrt 2 ≤ 1 then
        {point p.1 ⟨(p.2 : ℝ) + Real.sqrt 2, h.1, h.2⟩}
      else ∅
    have hsub : D ⊆ ⋃ p : Word × ℚ, f p := by
      rintro z ⟨w, q, h0, h1, rfl⟩
      refine mem_iUnion.2 ⟨(w, q), ?_⟩
      simp only [h0, h1, and_self, ↓reduceDIte, mem_singleton_iff, f]
    have huc : (⋃ p : Word × ℚ, f p).Countable := by
      refine countable_iUnion fun p ↦ ?_
      dsimp only [f]
      split_ifs
      · exact countable_singleton _
      · exact countable_empty
    exact huc.mono hsub
  refine ⟨D, hDc, fun S hSD hSconn x hxS y hyS ↦ ?_⟩
  by_contra hxy
  have hdiff : ∃ j : Word, x.val j ≠ y.val j := by
    by_contra! hall
    exact hxy (Subtype.ext (by ext j; exact hall j))
  obtain ⟨w, hwne⟩ := hdiff
  wlog hlt : x.val w < y.val w generalizing x y
  · exact this y hyS x hxS (Ne.symm hxy) (Ne.symm hwne)
      (lt_of_le_of_ne (not_lt.1 hlt) hwne.symm)
  have hdiv_lt : x.val w / scale w < y.val w / scale w :=
    div_lt_div_of_pos_right hlt (scale_pos w)
  obtain ⟨q, hq1, hq2⟩ := exists_rat_btwn (sub_lt_sub_right hdiv_lt (Real.sqrt 2))
  let r : ℝ := (q : ℝ) + Real.sqrt 2
  have hr1 : x.val w / scale w < r := by dsimp only [r]; linarith
  have hr2 : r < y.val w / scale w := by dsimp only [r]; linarith
  have hr0 : 0 < r := lt_of_le_of_lt (div_nonneg (bounds x w).1 (scale_pos w).le) hr1
  have hrle1 : r ≤ 1 := hr2.le.trans ((div_le_one (scale_pos w)).2 (bounds y w).2)
  let c : ℝ := scale w * r
  have hxc : x.val w < c := by
    have := (div_lt_iff₀ (scale_pos w)).1 hr1
    dsimp only [c]; linarith
  have hcy : c < y.val w := by
    have := (lt_div_iff₀ (scale_pos w)).1 hr2
    dsimp only [c]; linarith
  let U : Set Space := {z : Space | z.val w < c}
  let V : Set Space := {z : Space | c < z.val w}
  have hUo : IsOpen U := isOpen_lt ((coordinate_continuous w).comp continuous_subtypeVal)
    continuous_const
  have hVo : IsOpen V := isOpen_lt continuous_const
    ((coordinate_continuous w).comp continuous_subtypeVal)
  have hcov : S ⊆ U ∪ V := by
    intro z hzS
    rcases lt_trichotomy (z.val w) c with h1 | heq | h2
    · exact Or.inl h1
    · exfalso
      have hzw : z.val w ≠ 0 := by rw [heq]; exact (mul_pos (scale_pos w) hr0).ne'
      have hposOn : (posOn w z : ℝ) = r := by
        change z.val w / scale w = r
        rw [heq, mul_div_cancel_left₀ _ (scale_pos w).ne']
      have hz_eq : z = point w ⟨r, hr0.le, hrle1⟩ := by
        by_contra hz_ne
        have hz_ne' : z ≠ point w (posOn w z) := fun h ↦
          hz_ne (h.trans (congrArg (point w) (Subtype.ext hposOn)))
        obtain ⟨k, _, hk⟩ := exists_child hzw hz_ne'
        have hrat : ((k.1.val : ℚ) : ℝ) = r := by
          have : attach k = r := hk.trans hposOn
          exact this
        exact irrational_rat_add_sqrt_two q ⟨k.1.val, hrat⟩
      exact hSD hzS ⟨w, q, hr0.le, hrle1, hz_eq⟩
    · exact Or.inr h2
  obtain ⟨z, _, hzU, hzV⟩ := hSconn U V hUo hVo hcov ⟨x, hxS, hxc⟩ ⟨y, hyS, hcy⟩
  exact lt_asymm (show z.val w < c from hzU) (show c < z.val w from hzV)

/-! ### Part 2: Local connectedness -/

private theorem dist_lt_iff_forall {x y : Space} {ρ : ℝ} (hρ : 0 < ρ) :
    dist x y < ρ ↔ ∃ δ < ρ, ∀ j : Word, |x.val j - y.val j| ≤ δ := by
  constructor
  · intro h
    refine ⟨dist x y, h, fun j ↦ ?_⟩
    rw [Subtype.dist_eq, dist_eq_norm]
    exact lp.norm_apply_le_norm (p := ⊤) (by norm_num) (x.val - y.val) j
  · rintro ⟨δ, hδ, h⟩
    have hle : dist x y ≤ max δ 0 := by
      rw [Subtype.dist_eq, dist_eq_norm]
      exact lp.norm_le_of_forall_le (le_max_right _ _) fun j ↦ (h j).trans (le_max_left _ _)
    exact hle.trans_lt (max_lt hδ hρ)

private theorem edge_segment_in_ball_of_zero {p₀ : Space} {ρ : ℝ} {u : Word} {s : unitInterval}
    (hp : point u s ∈ Metric.ball p₀ ρ) (hz : p₀.val u = 0) (τ : unitInterval) (hτ : τ ≤ s) :
    point u τ ∈ Metric.ball p₀ ρ := by
  have hρ : 0 < ρ := lt_of_le_of_lt dist_nonneg (Metric.mem_ball.1 hp)
  obtain ⟨δ, hδ, hle⟩ := (dist_lt_iff_forall hρ).1 (Metric.mem_ball.1 hp)
  rw [Metric.mem_ball, dist_lt_iff_forall hρ]
  refine ⟨δ, hδ, fun j ↦ ?_⟩
  by_cases hju : j = u
  · subst j
    have h1 := hle u
    change |edge u τ u - p₀.val u| ≤ δ
    change |edge u s u - p₀.val u| ≤ δ at h1
    rw [edge_self, hz, sub_zero, abs_of_nonneg (mul_nonneg (scale_pos u).le τ.property.1)]
    rw [edge_self, hz, sub_zero, abs_of_nonneg (mul_nonneg (scale_pos u).le s.property.1)] at h1
    exact (mul_le_mul_of_nonneg_left (show (τ : ℝ) ≤ (s : ℝ) from hτ) (scale_pos u).le).trans h1
  · have h1 := hle j
    change |edge u τ j - p₀.val j| ≤ δ
    change |edge u s j - p₀.val j| ≤ δ at h1
    rwa [edge_other _ _ hju, ← edge_other u s hju]

private theorem edge_segment_in_ball_of_between {p₀ : Space} {ρ : ℝ} {u : Word}
    {s : unitInterval} (hp : point u s ∈ Metric.ball p₀ ρ)
    (τ : unitInterval) (hτ : |(τ : ℝ) - (posOn u p₀ : ℝ)| ≤ |(s : ℝ) - (posOn u p₀ : ℝ)|) :
    point u τ ∈ Metric.ball p₀ ρ := by
  have hρ : 0 < ρ := lt_of_le_of_lt dist_nonneg (Metric.mem_ball.1 hp)
  obtain ⟨δ, hδ, hle⟩ := (dist_lt_iff_forall hρ).1 (Metric.mem_ball.1 hp)
  rw [Metric.mem_ball, dist_lt_iff_forall hρ]
  refine ⟨δ, hδ, fun j ↦ ?_⟩
  by_cases hju : j = u
  · subst j
    have h1 := hle u
    change |edge u τ u - p₀.val u| ≤ δ
    change |edge u s u - p₀.val u| ≤ δ at h1
    have hp0u : p₀.val u = scale u * (posOn u p₀ : ℝ) := by
      change p₀.val u = scale u * (p₀.val u / scale u)
      rw [mul_div_cancel₀ _ (scale_pos u).ne']
    rw [edge_self, hp0u, ← mul_sub, abs_mul, abs_of_pos (scale_pos u)] at h1 ⊢
    exact (mul_le_mul_of_nonneg_left hτ (scale_pos u).le).trans h1
  · have h1 := hle j
    change |edge u τ j - p₀.val j| ≤ δ
    change |edge u s j - p₀.val j| ≤ δ at h1
    rwa [edge_other _ _ hju, ← edge_other u s hju]

private theorem joinedIn_edge_segment {U : Set Space} {u : Word} {a b : unitInterval}
    (hseg : ∀ τ : unitInterval, (a ≤ τ ∧ τ ≤ b) ∨ (b ≤ τ ∧ τ ≤ a) → point u τ ∈ U) :
    JoinedIn U (point u a) (point u b) := by
  let f : unitInterval → unitInterval := fun t ↦
    ⟨(1 - (t : ℝ)) * (a : ℝ) + (t : ℝ) * (b : ℝ), by
      nlinarith [t.property.1, t.property.2, a.property.1, b.property.1],
      by nlinarith [t.property.1, t.property.2, a.property.2, b.property.2]⟩
  have hf : Continuous f := by
    refine Continuous.subtype_mk ?_ _
    exact ((continuous_const.sub continuous_subtypeVal).mul continuous_const).add
      (continuous_subtypeVal.mul continuous_const)
  refine ⟨{
    toFun := fun t ↦ point u (f t)
    continuous_toFun := (continuous_point u).comp hf
    source' := by congr 1; ext; simp only [Icc.coe_zero, sub_zero, one_mul, zero_mul, add_zero, f]
    target' := by congr 1; ext; simp [f] }, fun t ↦ ?_⟩
  apply hseg (f t)
  by_cases hab : (a : ℝ) ≤ (b : ℝ)
  · left
    exact ⟨by change (a : ℝ) ≤ _; nlinarith [t.property.1, t.property.2],
           by change _ ≤ (b : ℝ); nlinarith [t.property.1, t.property.2]⟩
  · right
    push Not at hab
    exact ⟨by change (b : ℝ) ≤ _; nlinarith [t.property.1, t.property.2],
           by change _ ≤ (a : ℝ); nlinarith [t.property.1, t.property.2]⟩

private theorem joinedIn_ball_of_active_ancestor {w₀ : Word} {t₀ : unitInterval} {ρ : ℝ}
    (hρ : 0 < ρ) :
    ∀ n : ℕ, ∀ u : Word, w₀.length - u.length ≤ n → (point w₀ t₀).val u ≠ 0 →
      point u (posOn u (point w₀ t₀)) ∈ Metric.ball (point w₀ t₀) ρ →
      JoinedIn (Metric.ball (point w₀ t₀) ρ) (point u (posOn u (point w₀ t₀))) (point w₀ t₀) := by
  intro n
  induction n with
  | zero =>
    intro u hle hu hin
    by_cases heq : point u (posOn u (point w₀ t₀)) = point w₀ t₀
    · rw [heq]; exact JoinedIn.refl (Metric.mem_ball_self hρ)
    · obtain ⟨k, hk, _⟩ := exists_child hu (Ne.symm heq)
      have hlen : (k :: u).length ≤ w₀.length := by
        by_contra hgt
        push Not at hgt
        have hne : k :: u ≠ w₀ := fun h ↦ by subst h; omega
        exact hk (edge_coord_zero _ (by omega) hne)
      simp only [List.length_cons, Order.add_one_le_iff] at hlen
      omega
  | succ m ih =>
    intro u hle hu hin
    by_cases heq : point u (posOn u (point w₀ t₀)) = point w₀ t₀
    · rw [heq]; exact JoinedIn.refl (Metric.mem_ball_self hρ)
    · obtain ⟨k, hk, hat⟩ := exists_child hu (Ne.symm heq)
      have hbase : point (k :: u) 0 = point u (posOn u (point w₀ t₀)) := by
        apply Subtype.ext
        change edge (k :: u) 0 = edge u (posOn u (point w₀ t₀))
        rw [edge_zero, base_cons, hat]
      have h0in : point (k :: u) 0 ∈ Metric.ball (point w₀ t₀) ρ := hbase.symm ▸ hin
      have hstep : JoinedIn (Metric.ball (point w₀ t₀) ρ)
          (point (k :: u) 0) (point (k :: u) (posOn (k :: u) (point w₀ t₀))) := by
        refine joinedIn_edge_segment fun τ hτ ↦
          edge_segment_in_ball_of_between h0in τ ?_
        have h0le : (0 : ℝ) ≤ (τ : ℝ) := τ.property.1
        have hposle : (τ : ℝ) ≤ (posOn (k :: u) (point w₀ t₀) : ℝ) := by
          rcases hτ with ⟨_, h2⟩ | ⟨_, h2⟩
          · exact h2
          · exact (show (τ : ℝ) ≤ 0 from h2).trans (posOn (k :: u) (point w₀ t₀)).property.1
        change |(τ : ℝ) - (posOn (k :: u) (point w₀ t₀) : ℝ)| ≤
          |(0 : ℝ) - (posOn (k :: u) (point w₀ t₀) : ℝ)|
        rw [abs_of_nonpos (sub_nonpos.2 hposle),
          abs_of_nonpos (sub_nonpos.2 (posOn (k :: u) (point w₀ t₀)).property.1)]
        linarith
      have hnext_in : point (k :: u) (posOn (k :: u) (point w₀ t₀)) ∈
          Metric.ball (point w₀ t₀) ρ := hstep.target_mem
      have hlen : (k :: u).length ≤ w₀.length := by
        by_contra hgt
        push Not at hgt
        have hne : k :: u ≠ w₀ := fun h ↦ by subst h; omega
        exact hk (edge_coord_zero _ (by omega) hne)
      have hdiff : w₀.length - (k :: u).length ≤ m := by simp at hlen ⊢; omega
      exact (hbase ▸ hstep).trans (ih (k :: u) hdiff hk hnext_in)

private theorem joinedIn_ball_of_skeleton {w₀ : Word} {t₀ : unitInterval} {ρ : ℝ} (hρ : 0 < ρ) :
    ∀ u : Word, ∀ s : unitInterval, point u s ∈ Metric.ball (point w₀ t₀) ρ →
      JoinedIn (Metric.ball (point w₀ t₀) ρ) (point u s) (point w₀ t₀) := by
  intro u
  induction u with
  | nil =>
    intro s hs
    by_cases hz : (point w₀ t₀).val [] = 0
    · have hp0 : point w₀ t₀ = point [] 0 := by
        by_contra hne
        exact root_active hne hz
      rw [hp0]
      refine joinedIn_edge_segment fun τ hτ ↦
        edge_segment_in_ball_of_zero (hp0 ▸ hs) (hp0 ▸ hz) τ ?_
      rcases hτ with ⟨h1, h2⟩ | ⟨_, h2⟩
      · exact h2.trans (show (0 : unitInterval) ≤ s from s.property.1)
      · exact h2
    · have hseg : JoinedIn (Metric.ball (point w₀ t₀) ρ)
          (point [] s) (point [] (posOn [] (point w₀ t₀))) := by
        refine joinedIn_edge_segment fun τ hτ ↦
          edge_segment_in_ball_of_between hs τ ?_
        rcases hτ with ⟨h1, h2⟩ | ⟨h1, h2⟩
        · have h1' : (s : ℝ) ≤ (τ : ℝ) := h1
          have h2' : (τ : ℝ) ≤ (posOn [] (point w₀ t₀) : ℝ) := h2
          rw [abs_of_nonpos (sub_nonpos.2 h2'),
            abs_of_nonpos (sub_nonpos.2 (le_trans h1' h2'))]
          linarith
        · have h1' : (posOn [] (point w₀ t₀) : ℝ) ≤ (τ : ℝ) := h1
          have h2' : (τ : ℝ) ≤ (s : ℝ) := h2
          rw [abs_of_nonneg (sub_nonneg.2 h1'),
            abs_of_nonneg (sub_nonneg.2 (le_trans h1' h2'))]
          linarith
      exact hseg.trans
        (joinedIn_ball_of_active_ancestor hρ w₀.length [] (by omega) hz hseg.target_mem)
  | cons k v ih =>
    intro s hs
    by_cases hz : (point w₀ t₀).val (k :: v) = 0
    · have hseg : JoinedIn (Metric.ball (point w₀ t₀) ρ)
          (point (k :: v) s) (point (k :: v) 0) := by
        refine joinedIn_edge_segment fun τ hτ ↦
          edge_segment_in_ball_of_zero hs hz τ ?_
        rcases hτ with ⟨_, h2⟩ | ⟨_, h2⟩
        · exact h2.trans (show (0 : unitInterval) ≤ s from s.property.1)
        · exact h2
      have hbase : point (k :: v) 0 =
          point v ⟨attach k, (attach_pos k).le, (attach_lt_one k).le⟩ := by
        apply Subtype.ext
        change edge (k :: v) 0 = edge v (attach k)
        rw [edge_zero, base_cons]
      have hvin : point v ⟨attach k, (attach_pos k).le, (attach_lt_one k).le⟩ ∈
          Metric.ball (point w₀ t₀) ρ := hbase ▸ hseg.target_mem
      exact hseg.trans (hbase ▸ ih _ hvin)
    · have hseg : JoinedIn (Metric.ball (point w₀ t₀) ρ)
          (point (k :: v) s) (point (k :: v) (posOn (k :: v) (point w₀ t₀))) := by
        refine joinedIn_edge_segment fun τ hτ ↦
          edge_segment_in_ball_of_between hs τ ?_
        rcases hτ with ⟨h1, h2⟩ | ⟨h1, h2⟩
        · have h1' : (s : ℝ) ≤ (τ : ℝ) := h1
          have h2' : (τ : ℝ) ≤ (posOn (k :: v) (point w₀ t₀) : ℝ) := h2
          rw [abs_of_nonpos (sub_nonpos.2 h2'),
            abs_of_nonpos (sub_nonpos.2 (le_trans h1' h2'))]
          linarith
        · have h1' : (posOn (k :: v) (point w₀ t₀) : ℝ) ≤ (τ : ℝ) := h1
          have h2' : (τ : ℝ) ≤ (s : ℝ) := h2
          rw [abs_of_nonneg (sub_nonneg.2 h1'),
            abs_of_nonneg (sub_nonneg.2 (le_trans h1' h2'))]
          linarith
      exact hseg.trans
        (joinedIn_ball_of_active_ancestor hρ w₀.length (k :: v) (by omega) hz hseg.target_mem)

private theorem isConnected_ball_of_skeleton (w₀ : Word) (t₀ : unitInterval) {ρ : ℝ} (hρ : 0 < ρ) :
    IsConnected (Metric.ball (point w₀ t₀) ρ) := by
  let p₀ := point w₀ t₀
  let B : Set Space := Metric.ball p₀ ρ
  let S : Set Space := {x : Space | x.val ∈ skeleton} ∩ B
  let C : Set Space := connectedComponentIn B p₀
  have hSC : S ⊆ C := by
    intro x hx
    rcases mem_iUnion.1 hx.1 with ⟨u, t, ht⟩
    have hx_eq : x = point u t := Subtype.ext ht.symm
    obtain ⟨γ, hγ⟩ := joinedIn_ball_of_skeleton hρ u t (hx_eq ▸ hx.2)
    have hpre : IsPreconnected (range γ) := isPreconnected_range γ.continuous
    have hsub : range γ ⊆ B := by rintro z ⟨s, rfl⟩; exact hγ s
    have hmem : range γ ⊆ C := hpre.subset_connectedComponentIn ⟨1, γ.target⟩ hsub
    exact hmem ⟨0, hx_eq ▸ γ.source⟩
  have hC_pre : IsPreconnected C := isPreconnected_connectedComponentIn
  have hBS : B ⊆ closure C := by
    intro y hyB
    rw [Metric.mem_closure_iff]
    intro ε hε
    let r' := min ε (ρ - dist y p₀)
    have hr' : 0 < r' := lt_min hε (sub_pos.2 (Metric.mem_ball.1 hyB))
    have hycl : y.val ∈ closure skeleton := y.property
    obtain ⟨e, he_skel, he_dist⟩ := Metric.mem_closure_iff.1 hycl r' hr'
    let z : Space := ⟨e, subset_closure he_skel⟩
    have hzy : dist y z < r' := he_dist
    have hzB : z ∈ B := by
      rw [Metric.mem_ball]
      have htri := dist_triangle z y p₀
      rw [dist_comm z y] at htri
      linarith [min_le_right ε (ρ - dist y p₀)]
    exact ⟨z, hSC ⟨he_skel, hzB⟩, hzy.trans_le (min_le_left _ _)⟩
  have hB_pre : IsPreconnected B := hC_pre.subset_closure (connectedComponentIn_subset B p₀) hBS
  exact ⟨⟨p₀, Metric.mem_ball_self hρ⟩, hB_pre⟩

private theorem branchTree_locallyConnected : LocallyConnectedSpace Space := by
  refine ⟨fun x ↦ ⟨fun s ↦ ⟨fun hs ↦ ?_, fun ⟨U, ⟨hUo, hxU, _⟩, hUs⟩ ↦
    Filter.mem_of_superset (hUo.mem_nhds hxU) hUs⟩⟩⟩
  obtain ⟨r, hr, hball⟩ := Metric.mem_nhds_iff.1 hs
  obtain ⟨e, he_skel, he_dist⟩ := Metric.mem_closure_iff.1 x.property (r / 2) (half_pos hr)
  rcases mem_iUnion.1 he_skel with ⟨w₀, t₀, ht₀⟩
  let p₀ : Space := point w₀ t₀
  have hdist : dist x p₀ < r / 2 := by
    change dist x.val (edge w₀ t₀) < r / 2
    have hEq : edge w₀ t₀ = e := ht₀
    rwa [hEq]
  refine ⟨Metric.ball p₀ (r / 2), ⟨Metric.isOpen_ball, hdist,
    isConnected_ball_of_skeleton w₀ t₀ (half_pos hr)⟩, fun y hy ↦ hball ?_⟩
  change dist y p₀ < r / 2 at hy
  rw [Metric.mem_ball]
  have htri := dist_triangle y p₀ x
  rw [dist_comm p₀ x] at htri
  linarith

/-- TBE-OP-5456: `BranchingTree.Space` is a locally connected, non-`σ`-compact Polish space with a
countable dispersion set. -/
theorem proved :
  FrontierMined.PolishSpacesRowMUA3x105LocallyConnectedAndHasCountableDispersionSetAndNotHD1C4D4 :=
  by
  exact ⟨Space, inferInstance, inferInstance, branchTree_hasCountableDispersionSet,
    branchTree_locallyConnected, inferInstance, not_sigmaCompact⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5456

end
end _Consolidated_012

-- Source: TbeOp5473.lean
section _Consolidated_013

/-!
# Solution to TBE-OP-5473

We disprove
`FrontierMined.PolishSpacesRowMUA4x122LocallyConnectedAndNotContractibleAndFixedPointProH9F4910`:
every locally connected Polish space of covering dimension at most `1` with the fixed-point
property is contractible.

The proof has two halves:
1. **No simple closed curve**: For any metric space `X` with `CoveringDimLe X 1`, every continuous
   map from a closed subset `A ⊆ X` into `Circle` extends continuously to `X` (using a 3-set open
   cover of `Circle` by open half-planes centered at the cube roots of unity, shrinking via
   `CoveringDimLe X 1`, a metric partition of unity, `Complex.arg` on the right half-plane, and
   Tietze extension). Composing an extension with the antipodal map on `Circle` shows that a space
   with `FixedPointProperty` and `DimAtMostOneSpace` contains no simple closed curve.
2. **Dendrite contraction**: By `CompleteLocallyConnected` and `PathToArc`, `X` is locally path
   connected and arc connected with unique arcs `arcHull x₀ x`. Fixing a basepoint `x₀` and a
   countable dense sequence `q`, the functional
   `L x = ∑' n, (2 : ℝ)⁻¹ ^ n * sSup ((fun z ↦ 1 / (1 + dist z (q n))) '' arcHull x₀ x)`
   is continuous on `X` and strictly increasing along every arc `arcHull x₀ x`. Sending `(t, x)`
   to the unique `z ∈ arcHull x₀ x` with `L z = (1 - t) * L x + t * L x₀` yields a continuous
   contraction of `X` to `x₀`.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5473

open Set Topology TopologicalSpace Filter unitInterval DendriteTheory

noncomputable section

/-! ### Part 1: Extension of circle-valued maps on 1-dimensional metric spaces -/

/-- The three cube roots of unity in `ℂ`. -/
private def cubeRoot : Fin 3 → ℂ
  | ⟨0, _⟩ => 1
  | ⟨1, _⟩ => ⟨-(1 / 2), Real.sqrt 3 / 2⟩
  | ⟨2, _⟩ => ⟨-(1 / 2), -(Real.sqrt 3 / 2)⟩

/-- Real inner product `(z * star w).re` on `ℂ`. -/
private def cDot (z w : ℂ) : ℝ := z.re * w.re + z.im * w.im

private lemma cDot_eq_mul_star_re (z w : ℂ) : cDot z w = (z * star w).re := by
  simp only [cDot, RCLike.star_def, Complex.mul_re, Complex.conj_re, Complex.conj_im, mul_neg,
      sub_neg_eq_add]

private lemma cubeRoot_sum_zero : ∑ i : Fin 3, cubeRoot i = 0 := by
  rw [Fin.sum_univ_three]
  apply Complex.ext
  · simp only [cubeRoot, one_div, Complex.add_re, Complex.one_re, Complex.zero_re]; ring
  · simp only [cubeRoot, one_div, Complex.add_im, Complex.one_im, zero_add, add_neg_cancel,
      Complex.zero_im]

private lemma cDot_cubeRoot_pos (z : Circle) : ∃ i : Fin 3, 0 < cDot (z : ℂ) (cubeRoot i) := by
  by_contra h
  push Not at h
  have hsum : cDot (z : ℂ) (cubeRoot 0) + cDot (z : ℂ) (cubeRoot 1) +
      cDot (z : ℂ) (cubeRoot 2) = 0 := by
    simp only [cDot, cubeRoot, Complex.one_re, Complex.one_im]
    ring
  have h0 : cDot (z : ℂ) (cubeRoot 0) = 0 := by linarith [h 0, h 1, h 2]
  have h1 : cDot (z : ℂ) (cubeRoot 1) = 0 := by linarith [h 0, h 1, h 2]
  have hre : (z : ℂ).re = 0 := by
    simp only [cDot, cubeRoot, Complex.one_re, Complex.one_im, mul_one, mul_zero, add_zero] at h0
    exact h0
  have him : (z : ℂ).im = 0 := by
    simp only [cDot, cubeRoot, hre, zero_mul, zero_add] at h1
    have hsq : Real.sqrt 3 / 2 ≠ 0 := by positivity
    exact (mul_eq_zero.mp h1).resolve_right hsq
  have hz0 : (z : ℂ) = 0 := Complex.ext hre him
  have hnorm : ‖(z : ℂ)‖ = 1 := Circle.norm_coe z
  rw [hz0, norm_zero] at hnorm
  exact zero_ne_one hnorm

private lemma cubeRoot_combo_ne_zero (ρ : Fin 3 → ℝ)
    (hsum : ∑ i : Fin 3, ρ i = 1) (hzero : ∃ i : Fin 3, ρ i = 0) :
    ∑ i : Fin 3, (ρ i : ℂ) * cubeRoot i ≠ 0 := by
  intro heq
  have hre := congrArg Complex.re heq
  have him := congrArg Complex.im heq
  rw [Fin.sum_univ_three] at hsum hre him
  simp only [Complex.add_re, Complex.add_im, Complex.mul_re, Complex.mul_im, Complex.ofReal_re,
    Complex.ofReal_im, Complex.zero_re, Complex.zero_im, cubeRoot, Complex.one_re,
    Complex.one_im] at hre him
  have hsq : Real.sqrt 3 ≠ 0 := ne_of_gt (Real.sqrt_pos.2 (by norm_num))
  have h12 : ρ 1 = ρ 2 := by
    have : (ρ 1 - ρ 2) * (Real.sqrt 3 / 2) = 0 := by linarith
    have hdiv : Real.sqrt 3 / 2 ≠ 0 := div_ne_zero hsq (by norm_num)
    linarith [(mul_eq_zero.mp this).resolve_right hdiv]
  have h01 : ρ 0 = ρ 1 := by linarith
  obtain ⟨i, hi⟩ := hzero
  fin_cases i <;> (dsimp at hi; linarith)

/-- Every continuous map from a closed subset of a metric space with `CoveringDimLe X 1` into
`Circle` extends continuously to all of `X`. -/
private theorem exists_continuous_extend_circle {X : Type*} [MetricSpace X]
    (hdim : TopologyByExample.CoveringDimLe X 1) {A : Set X} (hA : IsClosed A)
    {g₀ : A → Circle} (hg₀ : Continuous g₀) :
    ∃ g : X → Circle, Continuous g ∧ ∀ a : A, g a = g₀ a := by
  classical
  let W : Fin 3 → Set Circle := fun i ↦ {z : Circle | 0 < cDot (z : ℂ) (cubeRoot i)}
  have hWo : ∀ i, IsOpen (W i) := fun i ↦
    isOpen_lt continuous_const <|
      ((Complex.continuous_re.comp continuous_subtypeVal).mul continuous_const).add
        ((Complex.continuous_im.comp continuous_subtypeVal).mul continuous_const)
  have hO : ∀ i : Fin 3, ∃ O : Set X, IsOpen O ∧ Subtype.val ⁻¹' O = g₀ ⁻¹' W i := fun i ↦
    isOpen_induced_iff.1 ((hWo i).preimage hg₀)
  choose O hOo hOeq using hO
  let U : Fin 3 → Set X := fun i ↦ O i ∪ Aᶜ
  have hUo : ∀ i, IsOpen (U i) := fun i ↦ (hOo i).union hA.isOpen_compl
  have hUcov : (⋃ i, U i) = univ := eq_univ_of_forall fun x ↦ by
    by_cases hx : x ∈ A
    · obtain ⟨i, hi⟩ := cDot_cubeRoot_pos (g₀ ⟨x, hx⟩)
      have hmem : (⟨x, hx⟩ : A) ∈ Subtype.val ⁻¹' O i := by rw [hOeq i]; exact hi
      exact mem_iUnion.2 ⟨i, Or.inl hmem⟩
    · exact mem_iUnion.2 ⟨0, Or.inr hx⟩
  obtain ⟨V, hVo, hVU, hVcov, hVord⟩ := hdim 3 U hUo hUcov
  let d : Fin 3 → X → ℝ := fun i x ↦
    if (V i)ᶜ = ∅ then 1 else min 1 (Metric.infDist x (V i)ᶜ)
  have hd_cont : ∀ i, Continuous (d i) := fun i ↦ by
    dsimp only [d]
    split_ifs
    · exact continuous_const
    · exact continuous_const.min (Metric.continuous_infDist_pt _)
  have hd_nonneg : ∀ i x, 0 ≤ d i x := fun i x ↦ by
    dsimp only [d]
    split_ifs
    · norm_num
    · exact le_min zero_le_one Metric.infDist_nonneg
  have hd_pos_iff : ∀ i x, 0 < d i x ↔ x ∈ V i := fun i x ↦ by
    dsimp only [d]
    split_ifs with hne
    · have hVu : V i = univ := compl_empty_iff.1 hne
      simp only [zero_lt_one, hVu, mem_univ]
    · rw [lt_min_iff]
      have hne' : (V i)ᶜ.Nonempty := Set.ne_empty_iff_nonempty.1 hne
      rw [← (hVo i).isClosed_compl.notMem_iff_infDist_pos hne', mem_compl_iff, not_not]
      exact ⟨fun h ↦ h.2, fun h ↦ ⟨zero_lt_one, h⟩⟩
  let S : X → ℝ := fun x ↦ ∑ i : Fin 3, d i x
  have hS_cont : Continuous S := by
    have hEq : S = fun x ↦ d 0 x + d 1 x + d 2 x := funext fun x ↦ by
      simp only [Fin.sum_univ_three, Fin.isValue, S]
    rw [hEq]
    exact ((hd_cont 0).add (hd_cont 1)).add (hd_cont 2)
  have hS_pos : ∀ x, 0 < S x := fun x ↦ by
    have hx : x ∈ ⋃ i, V i := hVcov ▸ mem_univ x
    obtain ⟨i, hi⟩ := mem_iUnion.1 hx
    exact Finset.sum_pos' (fun j _ ↦ hd_nonneg j x) ⟨i, Finset.mem_univ i, (hd_pos_iff i x).2 hi⟩
  let ρ : Fin 3 → X → ℝ := fun i x ↦ d i x / S x
  have hρ_cont : ∀ i, Continuous (ρ i) := fun i ↦
    (hd_cont i).div hS_cont fun x ↦ ne_of_gt (hS_pos x)
  have hρ_nonneg : ∀ i x, 0 ≤ ρ i x := fun i x ↦ div_nonneg (hd_nonneg i x) (hS_pos x).le
  have hρ_sum : ∀ x, ∑ i : Fin 3, ρ i x = 1 := fun x ↦ by
    simp only [ρ, ← Finset.sum_div]
    exact div_self (ne_of_gt (hS_pos x))
  have hρ_zero : ∀ x, ∃ i : Fin 3, ρ i x = 0 := fun x ↦ by
    by_contra hall
    push Not at hall
    have hmem : ∀ i : Fin 3, x ∈ V i := fun i ↦ by
      rw [← hd_pos_iff]
      exact (div_pos_iff_of_pos_right (hS_pos x)).1
        (lt_of_le_of_ne (hρ_nonneg i x) (Ne.symm (hall i)))
    have hset : {i : Fin 3 | x ∈ V i} = univ := eq_univ_of_forall hmem
    have hcard := hVord x
    rw [hset, ncard_univ, Nat.card_fin] at hcard
    omega
  let v : X → ℂ := fun x ↦ ∑ i : Fin 3, (ρ i x : ℂ) * cubeRoot i
  have hv_cont : Continuous v := by
    have hEq : v = fun x ↦ (ρ 0 x : ℂ) * cubeRoot 0 + (ρ 1 x : ℂ) * cubeRoot 1 +
        (ρ 2 x : ℂ) * cubeRoot 2 := funext fun x ↦ by simp only [Fin.sum_univ_three, Fin.isValue, v]
    rw [hEq]
    exact (((Complex.continuous_ofReal.comp (hρ_cont 0)).mul continuous_const).add
      ((Complex.continuous_ofReal.comp (hρ_cont 1)).mul continuous_const)).add
      ((Complex.continuous_ofReal.comp (hρ_cont 2)).mul continuous_const)
  have hv_ne : ∀ x, v x ≠ 0 := fun x ↦
    cubeRoot_combo_ne_zero (fun i ↦ ρ i x) (hρ_sum x) (hρ_zero x)
  let h : X → Circle := fun x ↦
    ⟨v x / (‖v x‖ : ℂ), by
      change v x / (‖v x‖ : ℂ) ∈ Metric.sphere 0 1
      rw [mem_sphere_zero_iff_norm, norm_div, Complex.norm_real,
        Real.norm_of_nonneg (norm_nonneg _), div_self (norm_ne_zero_iff.2 (hv_ne x))]⟩
  have hh_cont : Continuous h :=
    (hv_cont.div (Complex.continuous_ofReal.comp hv_cont.norm) fun x ↦
      Complex.ofReal_ne_zero.2 (norm_ne_zero_iff.2 (hv_ne x))).subtype_mk _
  have hdot_pos : ∀ a : A, 0 < ((g₀ a : ℂ) * star (h a : ℂ)).re := fun a ↦ by
    rw [← cDot_eq_mul_star_re]
    have hnorm_pos : 0 < ‖v a‖ := norm_pos_iff.2 (hv_ne a)
    have hscale : cDot (g₀ a : ℂ) (h a : ℂ) = cDot (g₀ a : ℂ) (v a) / ‖v a‖ := by
      simp only [cDot, h, Complex.div_ofReal_re, Complex.div_ofReal_im]
      ring
    rw [hscale]
    apply div_pos _ hnorm_pos
    have hexpand : cDot (g₀ a : ℂ) (v a) = ∑ i : Fin 3, ρ i a * cDot (g₀ a : ℂ) (cubeRoot i) := by
      simp only [cDot, v, Fin.sum_univ_three, Complex.add_re, Complex.add_im, Complex.mul_re,
        Complex.mul_im, Complex.ofReal_re, Complex.ofReal_im]
      ring
    rw [hexpand]
    have hsum1 := hρ_sum a
    have hex : ∃ i : Fin 3, 0 < ρ i a := by
      by_contra hle
      push Not at hle
      have h0 : ∑ i : Fin 3, ρ i a ≤ 0 := Finset.sum_nonpos fun i _ ↦ hle i
      linarith
    obtain ⟨i₀, hi₀⟩ := hex
    have hmem_W : ∀ i : Fin 3, 0 < ρ i a → 0 < cDot (g₀ a : ℂ) (cubeRoot i) := fun i hi ↦ by
      have hdpos : 0 < d i a := (div_pos_iff_of_pos_right (hS_pos a)).1 hi
      have hVa : a.val ∈ V i := (hd_pos_iff i a).1 hdpos
      have hUa : a.val ∈ O i ∪ Aᶜ := hVU i hVa
      have hOa : a.val ∈ O i := hUa.resolve_right (not_not.2 a.property)
      have haW : a ∈ g₀ ⁻¹' W i := by rw [← hOeq i]; exact hOa
      exact haW
    refine Finset.sum_pos' (fun i _ ↦ ?_) ⟨i₀, Finset.mem_univ i₀, mul_pos hi₀ (hmem_W i₀ hi₀)⟩
    rcases eq_or_lt_of_le (hρ_nonneg i a) with heq | hpos
    · rw [← heq, zero_mul]
    · exact (mul_pos hpos (hmem_W i hpos)).le
  let ratio : A → ℂ := fun a ↦ (g₀ a : ℂ) * star (h a : ℂ)
  have hratio_cont : Continuous ratio :=
    (continuous_subtypeVal.comp hg₀).mul
      (continuous_star.comp (continuous_subtypeVal.comp (hh_cont.comp continuous_subtypeVal)))
  let α : C(A, ℝ) :=
    ⟨fun a ↦ Complex.arg (ratio a), continuous_iff_continuousAt.2 fun a ↦
      (Complex.continuousAt_arg (Or.inl (hdot_pos a))).comp (f := ratio) hratio_cont.continuousAt⟩
  obtain ⟨β, hβ⟩ := α.exists_restrict_eq hA
  refine ⟨fun x ↦ h x * Circle.exp (β x), hh_cont.mul (Circle.exp.continuous.comp β.continuous),
    fun a ↦ ?_⟩
  apply Subtype.ext
  have hβa : β a = Complex.arg (ratio a) := by
    have := congrArg (fun f : C(A, ℝ) ↦ f a) hβ
    exact this
  have hratio_norm : ‖ratio a‖ = 1 := by
    simp only [RCLike.star_def, Complex.norm_mul, Circle.norm_coe, RCLike.norm_conj, mul_one, ratio]
  have hexp : (Circle.exp (β a) : ℂ) = ratio a := by
    rw [Circle.coe_exp, hβa]
    have := Complex.norm_mul_exp_arg_mul_I (ratio a)
    rw [hratio_norm, Complex.ofReal_one, one_mul] at this
    exact this
  change (h a : ℂ) * (Circle.exp (β a) : ℂ) = (g₀ a : ℂ)
  rw [hexp]
  simp only [ratio]
  have hhh : (h a : ℂ) * star (h a : ℂ) = 1 := by
    rw [Complex.star_def, Complex.mul_conj', Circle.norm_coe]
    norm_num
  calc (h a : ℂ) * ((g₀ a : ℂ) * star (h a : ℂ))
      = (g₀ a : ℂ) * ((h a : ℂ) * star (h a : ℂ)) := by ring
    _ = (g₀ a : ℂ) := by rw [hhh, mul_one]

/-- A metric space of covering dimension at most `1` with the fixed-point property contains no
simple closed curve. -/
private theorem noSimpleClosedCurve_of_dimAtMostOne_fixedPointProperty
    {X : Type*} [MetricSpace X] [DimAtMostOneSpace X] [FixedPointProperty X] :
    NoSimpleClosedCurve X := by
  intro f hf_inj
  have hcl : IsClosedEmbedding f := f.continuous.isClosedEmbedding hf_inj
  let e : Circle ≃ₜ range f := hcl.toHomeomorph
  obtain ⟨g, hg_cont, hg_ext⟩ :=
    exists_continuous_extend_circle DimAtMostOneSpace.out hcl.isClosed_range e.symm.continuous
  let F : X → X := fun x ↦ f (-(g x))
  have hF_cont : Continuous F := f.continuous.comp (continuous_neg.comp hg_cont)
  obtain ⟨x, hx⟩ := FixedPointProperty.out F hF_cont
  have hxA : x ∈ range f := ⟨-(g x), hx⟩
  have hgx : g x = e.symm ⟨x, hxA⟩ := hg_ext ⟨x, hxA⟩
  have hfgx : f (g x) = x := by
    rw [hgx]
    exact congrArg Subtype.val (e.apply_symm_apply ⟨x, hxA⟩)
  have hneg : -(g x) = g x := hf_inj (hx.trans hfgx.symm)
  exact Circle.neg_ne_self (g x) hneg

/-! ### Part 2: Continuous strictly arc-monotone functional `arcMeasure` -/

section PhiHelpers

variable {X : Type*} [MetricSpace X] (q : ℕ → X)

/-- Weight function `1 / (1 + dist z (q n))`, which is bounded in `(0, 1]` and `1`-Lipschitz. -/
private def phi (n : ℕ) (z : X) : ℝ := 1 / (1 + dist z (q n))

private lemma phi_pos (n : ℕ) (z : X) : 0 < phi q n z :=
  one_div_pos.2 (add_pos_of_pos_of_nonneg zero_lt_one dist_nonneg)

private lemma phi_le_one (n : ℕ) (z : X) : phi q n z ≤ 1 := by
  rw [phi, div_le_one (add_pos_of_pos_of_nonneg zero_lt_one dist_nonneg)]
  linarith [dist_nonneg (x := z) (y := q n)]

private lemma phi_sub_le (n : ℕ) (z w : X) : phi q n z - phi q n w ≤ dist z w := by
  have ha : 0 < 1 + dist z (q n) := add_pos_of_pos_of_nonneg zero_lt_one dist_nonneg
  have hb : 0 < 1 + dist w (q n) := add_pos_of_pos_of_nonneg zero_lt_one dist_nonneg
  have htri : dist w (q n) - dist z (q n) ≤ dist z w := by
    have h := dist_triangle w z (q n)
    rw [dist_comm w z] at h
    linarith
  have h1 : (1 : ℝ) ≤ (1 + dist z (q n)) * (1 + dist w (q n)) := by
    nlinarith [dist_nonneg (x := z) (y := q n), dist_nonneg (x := w) (y := q n)]
  rw [phi, phi, div_sub_div _ _ (ne_of_gt ha) (ne_of_gt hb), one_mul, mul_one,
    div_le_iff₀ (mul_pos ha hb)]
  nlinarith [dist_nonneg (x := z) (y := w)]

/-- Supremum of `phi q n` over the unique arc `arcHull x₀ x`. -/
private def arcMax (x₀ : X) (n : ℕ) (x : X) : ℝ := sSup (phi q n '' arcHull x₀ x)

private lemma arcMax_nonneg (x₀ : X) (n : ℕ) (x : X) : 0 ≤ arcMax q x₀ n x := by
  have hbdd : BddAbove (phi q n '' arcHull x₀ x) :=
    ⟨1, by rintro _ ⟨z, _, rfl⟩; exact phi_le_one q n z⟩
  exact le_trans (phi_pos q n x₀).le
    (le_csSup hbdd ⟨x₀, left_mem_arcHull x₀ x, rfl⟩)

private lemma arcMax_le_one (x₀ : X) (n : ℕ) (x : X) : arcMax q x₀ n x ≤ 1 := by
  have hne : (phi q n '' arcHull x₀ x).Nonempty := ⟨phi q n x₀, x₀, left_mem_arcHull x₀ x, rfl⟩
  exact csSup_le hne (by rintro _ ⟨z, _, rfl⟩; exact phi_le_one q n z)

private lemma le_arcMax {x₀ : X} {n : ℕ} {x z : X} (hz : z ∈ arcHull x₀ x) :
    phi q n z ≤ arcMax q x₀ n x :=
  le_csSup ⟨1, by rintro _ ⟨w, _, rfl⟩; exact phi_le_one q n w⟩ ⟨z, hz, rfl⟩

private lemma arcMax_le_of_forall {x₀ : X} {n : ℕ} {x : X} {c : ℝ}
    (hc : ∀ z ∈ arcHull x₀ x, phi q n z ≤ c) : arcMax q x₀ n x ≤ c :=
  csSup_le ⟨phi q n x₀, x₀, left_mem_arcHull x₀ x, rfl⟩ (by rintro _ ⟨z, hz, rfl⟩; exact hc z hz)

/-- Continuous strictly arc-monotone functional `L : X → ℝ`. -/
private def arcMeasure (x₀ : X) (x : X) : ℝ := ∑' n : ℕ, (1 / 2 : ℝ) ^ n * arcMax q x₀ n x

private lemma summable_arcMeasure (x₀ : X) (x : X) :
    Summable fun n : ℕ ↦ (1 / 2 : ℝ) ^ n * arcMax q x₀ n x := by
  refine Summable.of_nonneg_of_le (fun n ↦ mul_nonneg (by positivity) (arcMax_nonneg q x₀ n x))
    (fun n ↦ ?_) summable_geometric_two
  calc (1 / 2 : ℝ) ^ n * arcMax q x₀ n x ≤ (1 / 2 : ℝ) ^ n * 1 :=
        mul_le_mul_of_nonneg_left (arcMax_le_one q x₀ n x) (by positivity)
    _ = (1 / 2 : ℝ) ^ n := mul_one _

end PhiHelpers

section ArcContraction

variable {X : Type*} [MetricSpace X] [LocallyConnectedSpace X] [LocallyPathConnectedSpace X]
  [InjectivelyPathConnectedSpace X] (hX : NoSimpleClosedCurve X) (x₀ : X) (q : ℕ → X)

omit [LocallyConnectedSpace X] in
include hX in
private lemma arcMeasure_mono {x y : X} (hy : y ∈ arcHull x₀ x) :
    arcMeasure q x₀ y ≤ arcMeasure q x₀ x := by
  apply Summable.tsum_le_tsum (fun n ↦ ?_)
    (summable_arcMeasure q x₀ y) (summable_arcMeasure q x₀ x)
  apply mul_le_mul_of_nonneg_left _ (by positivity)
  exact arcMax_le_of_forall q fun z hz ↦
    le_arcMax q (arcHull_subset_arcHull hX (left_mem_arcHull x₀ x) hy hz)

omit [LocallyConnectedSpace X] [InjectivelyPathConnectedSpace X] in
include hX in
private lemma arcHull_prefix_of_injective_path {a b : X} (p : Path a b) (hp : Function.Injective p)
    (t : I) : arcHull a (p t) = p '' Icc 0 t := by
  by_cases ht : t = 0
  · subst ht
    rw [p.source, arcHull_self, Icc_self, image_singleton, p.source]
  · have hsub := injective_arcSubpath p hp 0 t (Ne.symm ht)
    have hrange : range (arcSubpath p 0 t) = arcHull a (p t) :=
      (range_eq_arcHull hX (arcSubpath p 0 t) hsub).trans (by rw [p.source])
    rw [← hrange]
    ext z
    simp only [mem_range, mem_image, mem_Icc, arcSubpath, Path.coe_mk_mk]
    constructor
    · rintro ⟨u, rfl⟩
      have hu : Path.segment (0 : ℝ) (t : ℝ) u ∈ Icc (0 : ℝ) t := by
        rw [← segment_eq_Icc t.property.1, ← Path.range_segment]
        exact mem_range_self u
      have huI : Path.segment (0 : ℝ) (t : ℝ) u ∈ I := ⟨hu.1, hu.2.trans t.property.2⟩
      refine ⟨⟨_, huI⟩, ⟨by exact_mod_cast hu.1, by exact_mod_cast hu.2⟩, ?_⟩
      exact (p.extend_apply huI).symm
    · rintro ⟨u, ⟨_, hut⟩, rfl⟩
      have htpos : (0 : ℝ) < t :=
        lt_of_le_of_ne t.property.1 (Ne.symm (Subtype.coe_ne_coe.2 ht))
      let s : I := ⟨(u : ℝ) / (t : ℝ), div_nonneg u.property.1 htpos.le,
        (div_le_one htpos).2 (by exact_mod_cast hut)⟩
      refine ⟨s, ?_⟩
      have hseg : Path.segment ((0 : I) : ℝ) (t : ℝ) s = (u : ℝ) := by
        change AffineMap.lineMap (0 : ℝ) (t : ℝ) ((u : ℝ) / (t : ℝ)) = (u : ℝ)
        rw [AffineMap.lineMap_apply_module]
        simp only [smul_eq_mul, mul_zero, isUnit_iff_ne_zero, ne_eq, ne_of_gt htpos,
            not_false_eq_true, IsUnit.div_mul_cancel, zero_add]
      rw [hseg, p.extend_extends']

omit [LocallyConnectedSpace X] in
include hX in
private lemma arcMeasure_strictMono (hq : DenseRange q) {x y : X}
    (hy : y ∈ arcHull x₀ x) (hyx : y ≠ x) : arcMeasure q x₀ y < arcMeasure q x₀ x := by
  have hx0 : x₀ ≠ x := fun h ↦ by
    subst h; rw [arcHull_self] at hy; exact hyx hy
  obtain ⟨p, hp⟩ := InjectivelyPathConnectedSpace.exists_injective_path x₀ x hx0
  have hy_range : y ∈ range p := (range_eq_arcHull hX p hp).symm ▸ hy
  obtain ⟨t, rfl⟩ := hy_range
  have ht1 : t ≠ 1 := fun h ↦ hyx (by rw [h, p.target])
  have hxnot : x ∉ arcHull x₀ (p t) := by
    rw [arcHull_prefix_of_injective_path hX p hp t]
    rintro ⟨u, ⟨_, hut⟩, hux⟩
    have hu1 : u = 1 := hp (hux.trans p.target.symm)
    subst hu1
    exact ht1 (le_antisymm t.property.2 hut)
  have hKcl : IsClosed (arcHull x₀ (p t)) := (isCompact_arcHull hX x₀ (p t)).isClosed
  have hKne : (arcHull x₀ (p t)).Nonempty := ⟨x₀, left_mem_arcHull x₀ (p t)⟩
  set δ := Metric.infDist x (arcHull x₀ (p t))
  have hδ : 0 < δ := (hKcl.notMem_iff_infDist_pos hKne).1 hxnot
  obtain ⟨n, hn⟩ := Metric.denseRange_iff.1 hq x (δ / 3) (by positivity)
  have hstrict : arcMax q x₀ n (p t) < arcMax q x₀ n x := by
    have hbd : arcMax q x₀ n (p t) ≤ 1 / (1 + 2 * δ / 3) := by
      refine arcMax_le_of_forall q fun z hz ↦ ?_
      have hxz : δ ≤ dist x z := Metric.infDist_le_dist_of_mem hz
      have hzq : 2 * δ / 3 ≤ dist z (q n) := by
        have := dist_triangle x (q n) z
        rw [dist_comm (q n) z] at this
        linarith
      exact one_div_le_one_div_of_le (by positivity) (by linarith)
    have hlt : 1 / (1 + 2 * δ / 3) < phi q n x := by
      rw [phi]
      exact one_div_lt_one_div_of_lt
        (add_pos_of_pos_of_nonneg zero_lt_one dist_nonneg) (by linarith)
    exact lt_of_le_of_lt hbd (lt_of_lt_of_le hlt (le_arcMax q (right_mem_arcHull x₀ x)))
  refine Summable.tsum_lt_tsum (i := n) (fun k ↦ ?_) ?_
    (summable_arcMeasure q x₀ (p t)) (summable_arcMeasure q x₀ x)
  · apply mul_le_mul_of_nonneg_left _ (by positivity)
    exact arcMax_le_of_forall q fun z hz ↦
      le_arcMax q (arcHull_subset_arcHull hX (left_mem_arcHull x₀ x) hy hz)
  · exact mul_lt_mul_of_pos_left hstrict (by positivity)

include hX in
private lemma continuous_arcMeasure : Continuous (arcMeasure q x₀) := by
  rw [Metric.continuous_iff]
  intro x ε hε
  set δ := ε / 5
  have hδ : 0 < δ := by positivity
  obtain ⟨V, ⟨hVo, hxV, hVc⟩, hVball⟩ :=
    (LocallyConnectedSpace.open_connected_basis x).mem_iff.mp (Metric.ball_mem_nhds x hδ)
  obtain ⟨r, hr, hrV⟩ := Metric.isOpen_iff.1 hVo x hxV
  refine ⟨r, hr, fun y hy ↦ ?_⟩
  have hyV : y ∈ V := hrV hy
  have hxy_sub : arcHull x y ⊆ Metric.ball x δ :=
    (arcHull_subset hVc.isPreconnected hxV hyV).trans hVball
  have hdist_xy : dist x y < δ := by
    have := hVball hyV
    rwa [Metric.mem_ball, dist_comm] at this
  have hdiff : ∀ n : ℕ, |arcMax q x₀ n y - arcMax q x₀ n x| ≤ 2 * δ := fun n ↦ by
    rw [abs_sub_le_iff]
    constructor
    · have hle : arcMax q x₀ n y ≤ arcMax q x₀ n x + 2 * δ := by
        refine arcMax_le_of_forall q fun z hz ↦ ?_
        rcases arcHull_triangle_subset hX x₀ x y hz with hzx | hzy
        · linarith [le_arcMax q (x₀ := x₀) (n := n) hzx]
        · have hdz : dist z x < δ := hxy_sub hzy
          linarith [phi_sub_le q n z x, le_arcMax q (x₀ := x₀) (n := n) (right_mem_arcHull x₀ x)]
      linarith
    · have hle : arcMax q x₀ n x ≤ arcMax q x₀ n y + 2 * δ := by
        refine arcMax_le_of_forall q fun z hz ↦ ?_
        rcases arcHull_triangle_subset hX x₀ y x hz with hzy | hzx
        · linarith [le_arcMax q (x₀ := x₀) (n := n) hzy]
        · rw [arcHull_comm] at hzx
          have hdz : dist z x < δ := hxy_sub hzx
          have hdzy : dist z y < 2 * δ := lt_of_le_of_lt (dist_triangle z x y) (by linarith)
          linarith [phi_sub_le q n z y, le_arcMax q (x₀ := x₀) (n := n) (right_mem_arcHull x₀ y)]
      linarith
  have htsum_eq : arcMeasure q x₀ y - arcMeasure q x₀ x =
      ∑' n : ℕ, (1 / 2 : ℝ) ^ n * (arcMax q x₀ n y - arcMax q x₀ n x) := by
    rw [arcMeasure, arcMeasure, ← (summable_arcMeasure q x₀ y).tsum_sub
      (summable_arcMeasure q x₀ x)]
    congr 1; ext n; ring
  rw [Real.dist_eq, htsum_eq]
  have habs_sum :
      Summable fun n : ℕ ↦ ‖(1 / 2 : ℝ) ^ n * (arcMax q x₀ n y - arcMax q x₀ n x)‖ := by
    refine Summable.of_nonneg_of_le (fun _ ↦ norm_nonneg _) (fun n ↦ ?_)
      (summable_geometric_two.mul_right (2 * δ))
    rw [Real.norm_eq_abs, abs_mul, abs_of_nonneg (by positivity : (0 : ℝ) ≤ (1 / 2 : ℝ) ^ n)]
    exact mul_le_mul_of_nonneg_left (hdiff n) (by positivity)
  have hle : |∑' n : ℕ, (1 / 2 : ℝ) ^ n * (arcMax q x₀ n y - arcMax q x₀ n x)| ≤
      ∑' n : ℕ, (1 / 2 : ℝ) ^ n * (2 * δ) := by
    calc |∑' n : ℕ, (1 / 2 : ℝ) ^ n * (arcMax q x₀ n y - arcMax q x₀ n x)|
        ≤ ∑' n : ℕ, ‖(1 / 2 : ℝ) ^ n * (arcMax q x₀ n y - arcMax q x₀ n x)‖ :=
          norm_tsum_le_tsum_norm habs_sum
      _ ≤ ∑' n : ℕ, (1 / 2 : ℝ) ^ n * (2 * δ) := by
          refine Summable.tsum_le_tsum (fun n ↦ ?_) habs_sum
            (summable_geometric_two.mul_right (2 * δ))
          rw [Real.norm_eq_abs, abs_mul,
            abs_of_nonneg (by positivity : (0 : ℝ) ≤ (1 / 2 : ℝ) ^ n)]
          exact mul_le_mul_of_nonneg_left (hdiff n) (by positivity)
  rw [tsum_mul_right, tsum_geometric_two] at hle
  have h4δ : 2 * (2 * δ) < ε := by dsimp only [δ]; linarith
  linarith

/-! ### Part 3: Contraction along `arcHull x₀ x` -/

include hX in
private lemma exists_unique_arcPoint (hq : DenseRange q) (t : I) (x : X) :
    ∃! z : X, z ∈ arcHull x₀ x ∧
      arcMeasure q x₀ z = (1 - (t : ℝ)) * arcMeasure q x₀ x + (t : ℝ) * arcMeasure q x₀ x₀ := by
  set target := (1 - (t : ℝ)) * arcMeasure q x₀ x + (t : ℝ) * arcMeasure q x₀ x₀
  by_cases hx : x₀ = x
  · subst hx
    refine ⟨x₀, ⟨left_mem_arcHull x₀ x₀, by ring⟩, fun z hz ↦ ?_⟩
    rw [arcHull_self] at hz
    exact hz.1
  · obtain ⟨p, hp⟩ := InjectivelyPathConnectedSpace.exists_injective_path x₀ x hx
    have hrange : range p = arcHull x₀ x := range_eq_arcHull hX p hp
    have hmono : StrictMono (arcMeasure q x₀ ∘ p) := fun a b hab ↦ by
      have ha_mem : p a ∈ arcHull x₀ (p b) := by
        rw [arcHull_prefix_of_injective_path hX p hp b]
        exact ⟨a, ⟨bot_le, hab.le⟩, rfl⟩
      exact arcMeasure_strictMono hX x₀ q hq ha_mem (hp.ne hab.ne)
    have hcont : Continuous (arcMeasure q x₀ ∘ p) :=
      (continuous_arcMeasure hX x₀ q).comp p.continuous
    have hLle : arcMeasure q x₀ x₀ ≤ arcMeasure q x₀ x :=
      arcMeasure_mono hX x₀ q (left_mem_arcHull x₀ x)
    have ht_mem : target ∈ Icc (arcMeasure q x₀ (p 0)) (arcMeasure q x₀ (p 1)) := by
      rw [p.source, p.target]
      exact ⟨by nlinarith [t.property.1, t.property.2], by nlinarith [t.property.1, t.property.2]⟩
    have hIVT := intermediate_value_Icc (zero_le_one : (0 : I) ≤ 1) hcont.continuousOn ht_mem
    obtain ⟨s, -, hs⟩ := hIVT
    refine ⟨p s, ⟨hrange ▸ mem_range_self s, hs⟩, fun z ⟨hz_mem, hz_eq⟩ ↦ ?_⟩
    obtain ⟨u, rfl⟩ := hrange ▸ hz_mem
    have hu : u = s := hmono.injective (hz_eq.trans hs.symm)
    rw [hu]

/-- Contraction map sending `(t, x)` to the unique point on `arcHull x₀ x` with interpolated
`arcMeasure`. -/
private def contractFun (hq : DenseRange q) (p : I × X) : X :=
  (exists_unique_arcPoint hX x₀ q hq p.1 p.2).choose

include hX in
private lemma contractFun_spec (hq : DenseRange q) (t : I) (x : X) :
    contractFun hX x₀ q hq (t, x) ∈ arcHull x₀ x ∧
      arcMeasure q x₀ (contractFun hX x₀ q hq (t, x)) =
        (1 - (t : ℝ)) * arcMeasure q x₀ x + (t : ℝ) * arcMeasure q x₀ x₀ :=
  (exists_unique_arcPoint hX x₀ q hq t x).choose_spec.1

include hX in
private lemma contractFun_zero (hq : DenseRange q) (x : X) :
    contractFun hX x₀ q hq (0, x) = x :=
  ((exists_unique_arcPoint hX x₀ q hq 0 x).choose_spec.2 x
    ⟨right_mem_arcHull x₀ x, by simp⟩).symm

include hX in
private lemma contractFun_one (hq : DenseRange q) (x : X) :
    contractFun hX x₀ q hq (1, x) = x₀ :=
  ((exists_unique_arcPoint hX x₀ q hq 1 x).choose_spec.2 x₀
    ⟨left_mem_arcHull x₀ x, by simp only [Icc.coe_one, sub_self, zero_mul, one_mul, zero_add]⟩).symm

include hX in
private lemma continuousAt_contractFun_base (hq : DenseRange q) (t : I) :
    ContinuousAt (contractFun hX x₀ q hq) (t, x₀) := by
  rw [ContinuousAt, tendsto_nhds]
  intro U hUo hzU
  have hz0 : contractFun hX x₀ q hq (t, x₀) = x₀ := by
    have hmem := (contractFun_spec hX x₀ q hq t x₀).1
    rwa [arcHull_self] at hmem
  rw [hz0] at hzU
  obtain ⟨V, ⟨hVo, hxV, hVc⟩, hVU⟩ :=
    (LocallyConnectedSpace.open_connected_basis x₀).mem_iff.mp (hUo.mem_nhds hzU)
  rw [nhds_prod_eq]
  refine Filter.mem_of_superset (Filter.prod_mem_prod Filter.univ_mem (hVo.mem_nhds hxV)) ?_
  rintro ⟨t', x'⟩ ⟨_, hx'V⟩
  exact hVU (arcHull_subset hVc.isPreconnected hxV hx'V (contractFun_spec hX x₀ q hq t' x').1)

include hX in
private lemma continuousAt_contractFun_ne (hq : DenseRange q) (t : I) {x : X} (hx0 : x₀ ≠ x) :
    ContinuousAt (contractFun hX x₀ q hq) (t, x) := by
  rw [ContinuousAt, tendsto_nhds]
  intro U hUo hzU
  set H := contractFun hX x₀ q hq
  set L := arcMeasure q x₀
  set z := H (t, x)
  have hz_spec := contractFun_spec hX x₀ q hq t x
  obtain ⟨p, hp⟩ := InjectivelyPathConnectedSpace.exists_injective_path x₀ x hx0
  have hrange : range p = arcHull x₀ x := range_eq_arcHull hX p hp
  have hLmono : StrictMono (L ∘ p) := fun a b hab ↦ by
    have ha_mem : p a ∈ arcHull x₀ (p b) := by
      rw [arcHull_prefix_of_injective_path hX p hp b]
      exact ⟨a, ⟨bot_le, hab.le⟩, rfl⟩
    exact arcMeasure_strictMono hX x₀ q hq ha_mem (hp.ne hab.ne)
  obtain ⟨s, hs⟩ : z ∈ range p := hrange.symm ▸ hz_spec.1
  let target : I × X → ℝ := fun w ↦ (1 - (w.1 : ℝ)) * L w.2 + (w.1 : ℝ) * L x₀
  have htarget_cont : Continuous target :=
    ((continuous_const.sub (continuous_subtypeVal.comp continuous_fst)).mul
      ((continuous_arcMeasure hX x₀ q).comp continuous_snd)).add
      ((continuous_subtypeVal.comp continuous_fst).mul continuous_const)
  have htarget_tx : target (t, x) = L (p s) := by
    rw [hs]; exact hz_spec.2.symm
  obtain ⟨V, ⟨hVo, hzV, hVc⟩, hVU⟩ :=
    (LocallyConnectedSpace.open_connected_basis z).mem_iff.mp (hUo.mem_nhds hzU)
  by_cases hs1 : s = 1
  · have hzx : z = x := hs.symm.trans (by rw [hs1, p.target])
    have hxV : x ∈ V := hzx ▸ hzV
    have hpre_nhds : p ⁻¹' V ∈ 𝓝 (1 : I) :=
      p.continuous.continuousAt (by rw [p.target]; exact hVo.mem_nhds hxV)
    obtain ⟨ε, hε, hball⟩ := Metric.mem_nhds_iff.1 hpre_nhds
    let a : I := ⟨max 0 (1 - ε / 2), le_max_left _ _, max_le zero_le_one (by linarith)⟩
    have ha1 : a < 1 := by
      change (a : ℝ) < 1
      simp only [a, max_lt_iff]
      exact ⟨zero_lt_one, by linarith⟩
    have hp_sub : p '' Icc a 1 ⊆ V := by
      rintro _ ⟨u, ⟨hau, _⟩, rfl⟩
      apply hball
      have h1 : ((1 : I) : ℝ) = 1 := rfl
      rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq, h1]
      have ha_ge : 1 - ε / 2 ≤ (a : ℝ) := le_max_right _ _
      have hu_ge : (a : ℝ) ≤ u := hau
      have hu_le : (u : ℝ) ≤ 1 := u.property.2
      rw [abs_lt]
      constructor <;> linarith
    have hLa : L (p a) < target (t, x) := by
      rw [htarget_tx, hs1]; exact hLmono ha1
    have hTmem : target ⁻¹' Ioi (L (p a)) ∈ 𝓝 (t, x) :=
      htarget_cont.continuousAt (isOpen_Ioi.mem_nhds hLa)
    have hVmem : Prod.snd ⁻¹' V ∈ 𝓝 (t, x) :=
      continuous_snd.continuousAt (hVo.mem_nhds hxV)
    refine Filter.mem_of_superset (Filter.inter_mem hTmem hVmem) ?_
    rintro ⟨t', x'⟩ ⟨hgt, hx'V⟩
    set z' := H (t', x')
    have hz'_spec := contractFun_spec hX x₀ q hq t' x'
    have hz'L : L z' = target (t', x') := hz'_spec.2
    have htri : z' ∈ arcHull x₀ x ∪ arcHull x x' :=
      arcHull_triangle_subset hX x₀ x x' hz'_spec.1
    rcases htri with hz'p | hz'V
    · obtain ⟨u, hu⟩ : z' ∈ range p := hrange.symm ▸ hz'p
      have hLu : L (p a) < L (p u) := by
        rw [hu, hz'L]; exact hgt
      have hau : a ≤ u := (hLmono.lt_iff_lt.1 hLu).le
      exact hVU (hp_sub ⟨u, ⟨hau, u.property.2⟩, hu⟩)
    · exact hVU (arcHull_subset hVc.isPreconnected hxV hx'V hz'V)
  · have hs_lt : s < 1 := lt_of_le_of_ne s.property.2 hs1
    have hpre_nhds : p ⁻¹' V ∈ 𝓝 s := p.continuous.continuousAt (by rw [hs]; exact hVo.mem_nhds hzV)
    obtain ⟨ε, hε, hball⟩ := Metric.mem_nhds_iff.1 hpre_nhds
    let δ := min (ε / 2) ((1 - (s : ℝ)) / 2)
    have hδ : 0 < δ := lt_min (by positivity) (by
      have : (s : ℝ) < 1 := hs_lt
      linarith)
    let a : I :=
      ⟨max 0 ((s : ℝ) - δ), le_max_left _ _, max_le zero_le_one (by linarith [s.property.2])⟩
    let b : I := ⟨(s : ℝ) + δ, by linarith [s.property.1], by
      have : δ ≤ (1 - (s : ℝ)) / 2 := min_le_right _ _
      have : (s : ℝ) < 1 := hs_lt
      linarith⟩
    have hsb : s < b := by
      change (s : ℝ) < (s : ℝ) + δ; linarith
    have hb1 : b < 1 := by
      change (s : ℝ) + δ < 1
      have : δ ≤ (1 - (s : ℝ)) / 2 := min_le_right _ _
      have : (s : ℝ) < 1 := hs_lt
      linarith
    have hp_sub : p '' Icc a b ⊆ V := by
      rintro _ ⟨u, ⟨hau, hub⟩, rfl⟩
      apply hball
      rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq]
      have hδe : δ ≤ ε / 2 := min_le_left _ _
      have ha_ge : (s : ℝ) - δ ≤ (a : ℝ) := le_max_right _ _
      have hu_ge : (a : ℝ) ≤ u := hau
      have hu_le : (u : ℝ) ≤ (s : ℝ) + δ := hub
      rw [abs_lt]
      constructor <;> linarith
    set K := arcHull x₀ (p b)
    have hKeq : K = p '' Icc 0 b := arcHull_prefix_of_injective_path hX p hp b
    have hxK : x ∉ K := by
      rw [hKeq]
      rintro ⟨u, ⟨_, hub⟩, hux⟩
      have hu1 : u = 1 := hp (hux.trans p.target.symm)
      subst hu1
      exact not_lt_of_ge hub hb1
    have hKcl : IsClosed K := (isCompact_arcHull hX x₀ (p b)).isClosed
    obtain ⟨W, ⟨hWo, hxW, hWc⟩, hWK⟩ :=
      (LocallyConnectedSpace.open_connected_basis x).mem_iff.mp
        (hKcl.isOpen_compl.mem_nhds hxK)
    have hLb : target (t, x) < L (p b) := by
      rw [htarget_tx]; exact hLmono hsb
    have hT_upper : target ⁻¹' Iio (L (p b)) ∈ 𝓝 (t, x) :=
      htarget_cont.continuousAt (isOpen_Iio.mem_nhds hLb)
    have hWmem : Prod.snd ⁻¹' W ∈ 𝓝 (t, x) :=
      continuous_snd.continuousAt (hWo.mem_nhds hxW)
    have hT_lower : ∀ᶠ w : I × X in 𝓝 (t, x), s = 0 ∨ L (p a) < target w := by
      by_cases hs0 : s = 0
      · exact Filter.Eventually.of_forall fun _ ↦ Or.inl hs0
      · have hs_pos : (0 : ℝ) < s :=
          lt_of_le_of_ne s.property.1 (Ne.symm (Subtype.coe_ne_coe.2 hs0))
        have has : a < s := by
          change max 0 ((s : ℝ) - δ) < (s : ℝ)
          exact max_lt hs_pos (by linarith)
        have hLa : L (p a) < target (t, x) := by
          rw [htarget_tx]; exact hLmono has
        exact Filter.mem_of_superset (htarget_cont.continuousAt (isOpen_Ioi.mem_nhds hLa))
          fun _ h ↦ Or.inr h
    refine Filter.mem_of_superset
      (Filter.inter_mem (Filter.inter_mem hT_upper hWmem) hT_lower) ?_
    rintro ⟨t', x'⟩ ⟨⟨hlt, hx'W⟩, hlow⟩
    set z' := H (t', x')
    have hz'_spec := contractFun_spec hX x₀ q hq t' x'
    have hz'L : L z' = target (t', x') := hz'_spec.2
    have hK_sub : K ⊆ arcHull x₀ x' := by
      intro w hw
      have hw_arc : w ∈ arcHull x₀ x := by
        rw [hKeq] at hw
        obtain ⟨u, -, rfl⟩ := hw
        exact hrange ▸ mem_range_self u
      rcases arcHull_triangle_subset hX x₀ x' x hw_arc with hwx' | hwx'x
      · exact hwx'
      · rw [arcHull_comm] at hwx'x
        have hwW : w ∈ W := arcHull_subset hWc.isPreconnected hxW hx'W hwx'x
        exact (hWK hwW hw).elim
    have hx'0 : x₀ ≠ x' := fun h ↦ hWK hx'W (h ▸ left_mem_arcHull x₀ (p b))
    obtain ⟨r, hr⟩ := InjectivelyPathConnectedSpace.exists_injective_path x₀ x' hx'0
    have hrrange : range r = arcHull x₀ x' := range_eq_arcHull hX r hr
    obtain ⟨u₀, hu₀⟩ : p b ∈ range r := hrrange.symm ▸ hK_sub (right_mem_arcHull x₀ (p b))
    obtain ⟨u, hu⟩ : z' ∈ range r := hrrange.symm ▸ hz'_spec.1
    have hu_lt : u < u₀ := by
      by_contra hge
      push Not at hge
      have hpb_mem : p b ∈ arcHull x₀ z' := by
        rw [← hu, arcHull_prefix_of_injective_path hX r hr u]
        exact ⟨u₀, ⟨bot_le, hge⟩, hu₀⟩
      have hle : L (p b) ≤ L z' := arcMeasure_mono hX x₀ q hpb_mem
      rw [hz'L] at hle
      exact not_lt_of_ge hle hlt
    have hz'K : z' ∈ K := by
      rw [show K = arcHull x₀ (r u₀) by rw [hu₀], arcHull_prefix_of_injective_path hX r hr u₀]
      exact ⟨u, ⟨bot_le, hu_lt.le⟩, hu⟩
    rw [hKeq] at hz'K
    obtain ⟨v, ⟨_, hvb⟩, hv⟩ := hz'K
    rcases hlow with rfl | hgt
    · have ha0 : a = 0 := Subtype.ext (by
        change max (0 : ℝ) (0 - δ) = 0
        exact max_eq_left (by linarith))
      rw [ha0] at hp_sub
      exact hVU (hp_sub ⟨v, ⟨bot_le, hvb⟩, hv⟩)
    · have hLv : L (p a) < L (p v) := by
        rw [hv, hz'L]; exact hgt
      have hav : a ≤ v := (hLmono.lt_iff_lt.1 hLv).le
      exact hVU (hp_sub ⟨v, ⟨hav, hvb⟩, hv⟩)

include hX in
private lemma continuous_contractFun (hq : DenseRange q) :
    Continuous (contractFun hX x₀ q hq) := by
  rw [continuous_iff_continuousAt]
  rintro ⟨t, x⟩
  by_cases hx0 : x₀ = x
  · subst hx0; exact continuousAt_contractFun_base hX x₀ q hq t
  · exact continuousAt_contractFun_ne hX x₀ q hq t hx0

end ArcContraction

/-- Every locally connected Polish space of covering dimension at most `1` with the fixed-point
property is contractible. -/
private theorem contractible_of_polish_locallyConnected_dimAtMostOne_fpp
    {X : Type*} [TopologicalSpace X] [IsCompletelyMetrizableSpace X] [SeparableSpace X]
    [LocallyConnectedSpace X] [DimAtMostOneSpace X] [FixedPointProperty X] :
    ContractibleSpace X := by
  let _ : MetricSpace X := metrizableSpaceMetric X
  have hne : Nonempty X := by
    obtain ⟨x, _⟩ := FixedPointProperty.out (id : X → X) continuous_id
    exact ⟨x⟩
  have _ : PreconnectedSpace X := PolishSpaces.fixedPointProperty_preconnected
  have _ : ConnectedSpace X := ⟨hne⟩
  have _ : LocallyPathConnectedSpace X :=
    locallyPathConnectedSpace_of_completelyMetrizable_locallyConnected
  have _ : PathConnectedSpace X := by
    rw [pathConnectedSpace_iff_univ]
    exact isOpen_univ.isConnected_iff_isPathConnected.1 isConnected_univ
  have _ : InjectivelyPathConnectedSpace X := by
    refine ⟨fun a b hab ↦ ?_⟩
    obtain ⟨p⟩ := PathConnectedSpace.joined a b
    obtain ⟨r, hr, _⟩ := PathLoopErasure.path_contains_injective p hab
    exact ⟨r, hr⟩
  have hNoCirc : NoSimpleClosedCurve X :=
    noSimpleClosedCurve_of_dimAtMostOne_fixedPointProperty
  obtain ⟨x₀⟩ := hne
  obtain ⟨q, hq⟩ := TopologicalSpace.exists_dense_seq X
  rw [contractible_iff_id_nullhomotopic]
  refine ⟨x₀, ⟨⟨⟨contractFun hNoCirc x₀ q hq, continuous_contractFun hNoCirc x₀ q hq⟩, ?_, ?_⟩⟩⟩
  · intro x; exact contractFun_zero hNoCirc x₀ q hq x
  · intro x; exact contractFun_one hNoCirc x₀ q hq x

open FrontierMined in
/-- There is no non-contractible locally connected Polish space of covering dimension at most `1`
with the fixed-point property. -/
theorem solution :
    ¬PolishSpacesRowMUA4x122LocallyConnectedAndNotContractibleAndFixedPointProH9F4910 := by
  rintro ⟨X, _, hCM, hNotContr, hDim1, hFPP, hLC, hSep⟩
  exact hNotContr contractible_of_polish_locallyConnected_dimAtMostOne_fpp

end

end TopologyByExample.OpenProblems.Solutions.TbeOp5473

end
end _Consolidated_013

-- Source: TbeOp4904.lean
section _Consolidated_014

/-!
# A non-σ-compact Polish space with the fixed-point property

The complete tree with infinite branching at rational positions is nowhere
locally compact and nonempty, so the Baire category theorem rules out
σ-compactness. Its geometrically decreasing edge lengths force every
continuous self-map to have a fixed point.

This file was written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4904

/-- The complete branching tree realizes the required Polish example. -/
theorem proved : FrontierMined.PolishFrontierFppNotSigmaCompact :=
  ⟨BranchingTree.Space, inferInstance, inferInstance, inferInstance,
    BranchingTree.fixedPointProperty, BranchingTree.not_sigmaCompact⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp4904

end
end _Consolidated_014

-- Source: TbeOp4906.lean
section _Consolidated_015

/-!
# A nowhere locally compact Polish space with the fixed-point property

Each open ball contains infinitely many uniformly separated points, since
each rational position along each finite edge supports infinitely many children.
Geometrically decreasing edge lengths give the fixed-point property.

This file was written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4906

/-- The complete branching tree realizes the required Polish example. -/
theorem proved : FrontierMined.PolishFrontierFppNowhereLocallyCompact :=
  ⟨BranchingTree.Space, inferInstance, inferInstance, inferInstance,
    BranchingTree.fixedPointProperty, BranchingTree.nowhereLocallyCompact⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp4906

end
end _Consolidated_015

-- Source: TbeOp5394.lean
section _Consolidated_016

/-!
# Solution to TBE-OP-5394

We prove
`FrontierMined.PolishSpacesRowMUA3x041HasCountableDispersionSetAndNotDimAtMostOneAndWeakH659DB0`:
there exists a weakly infinite-dimensional Polish space with a countable dispersion set whose
covering dimension is not at most `1`.

The witness is the countable disjoint sum `HighDimTDSum = Σ n : ℕ, FinRSW (n + 1)` constructed in
`Deep1PolishHighDimTD`.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5394

open FrontierMined in
/-- There exists a weakly infinite-dimensional Polish space with a countable dispersion set
that does not have covering dimension at most `1`. -/
theorem solution :
    PolishSpacesRowMUA3x041HasCountableDispersionSetAndNotDimAtMostOneAndWeakH659DB0 := by
  obtain ⟨X, hT, hCM, hSep, hDisp, _, hWID, _, hNotDim1⟩ := Deep1PolishHighDimTD.exists_space
  exact ⟨X, hT, hCM, hNotDim1, hDisp, hSep, hWID⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5394

end
end _Consolidated_016
