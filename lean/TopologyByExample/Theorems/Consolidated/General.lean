/-
Copyright (c) 2026 David R. MacIver and contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov, Deklan Webster, David R. MacIver, Lucas Wiman
-/
module

public import Mathlib.Algebra.CharP.Algebra
public import Mathlib.Algebra.MvPolynomial.CommRing
public import Mathlib.Analysis.Complex.Circle
public import Mathlib.Analysis.Complex.OperatorNorm
public import Mathlib.Analysis.InnerProductSpace.Adjoint
import Mathlib.Analysis.Normed.Group.Quotient
public import Mathlib.Analysis.Normed.Lp.lpSpace
import Mathlib.Analysis.Normed.Module.HahnBanach
public import Mathlib.Analysis.Normed.Module.WeakDual
public import Mathlib.Analysis.Normed.Operator.Banach
public import Mathlib.Analysis.Normed.Operator.BoundedLinearMaps
public import Mathlib.Analysis.Normed.Ring.Units
public import Mathlib.Analysis.Real.Cardinality
public import Mathlib.Data.Fintype.Basic
public import Mathlib.Data.Fintype.Card
public import Mathlib.Data.Fintype.EquivFin
public import Mathlib.Data.Rat.Encodable
public import Mathlib.Data.ZMod.Basic
public import Mathlib.GroupTheory.Perm.Basic
public import Mathlib.LinearAlgebra.Finsupp.LinearCombination
public import Mathlib.LinearAlgebra.Projectivization.PSL.PSL2
public import Mathlib.MeasureTheory.Constructions.Polish.Basic
public import Mathlib.Order.Filter.AtTopBot.Archimedean
public import Mathlib.Order.Interval.Finset.Fin
public import Mathlib.Order.Interval.Set.Infinite
import Mathlib.Order.Interval.Set.IsoIoo
public import Mathlib.Order.Sigma
public import Mathlib.RingTheory.Localization.FractionRing
public import Mathlib.SetTheory.Cardinal.Arithmetic
public import Mathlib.SetTheory.Cardinal.Continuum
import Mathlib.Tactic
public import Mathlib.Tactic.Abel
public import Mathlib.Topology.Algebra.Group.Basic
import Mathlib.Topology.Algebra.Group.ClosedSubgroup
public import Mathlib.Topology.Algebra.Group.Pointwise
public import Mathlib.Topology.Algebra.Group.Units
public import Mathlib.Topology.Algebra.IsUniformGroup.Defs
import Mathlib.Topology.Algebra.Module.ContinuousLinearMap.Quotient
import Mathlib.Topology.Algebra.Module.FiniteDimension
public import Mathlib.Topology.Algebra.Order.Floor
public import Mathlib.Topology.Baire.BaireMeasurable
public import Mathlib.Topology.Baire.CompleteMetrizable
import Mathlib.Topology.Baire.Lemmas
import Mathlib.Topology.Baire.LocallyCompactRegular
public import Mathlib.Topology.Bases
public import Mathlib.Topology.CompactOpen
public import Mathlib.Topology.Compactness.Compact
public import Mathlib.Topology.Compactness.CountablyCompact
public import Mathlib.Topology.Connected.PathConnected
public import Mathlib.Topology.Constructions
public import Mathlib.Topology.EMetricSpace.Paracompact
public import Mathlib.Topology.GDelta.Basic
public import Mathlib.Topology.Homeomorph.Defs
public import Mathlib.Topology.Instances.Matrix
public import Mathlib.Topology.Maps.Proper.Basic
public import Mathlib.Topology.Metrizable.Uniformity
public import Mathlib.Topology.Order.AtTopBotIxx
public import Mathlib.Topology.Order.IntermediateValue
public import Mathlib.Topology.Order.UpperLowerSetTopology
public import Mathlib.Topology.PartitionOfUnity
import Mathlib.Topology.Separation.AlexandrovDiscrete
public import Mathlib.Topology.UniformSpace.Uniformizable
public import Mathlib.Topology.UnitInterval
import TopologyByExample.Cardinals.ConsolidatedPart01
import TopologyByExample.Spaces.CantorSet
public import TopologyByExample.Spaces.ColumnRefinement
public import TopologyByExample.Spaces.CompleteQBranchingTree.Basic
public import TopologyByExample.Spaces.CompleteQBranchingTree.FixedPoint
public import TopologyByExample.Spaces.CompleteQBranchingTree.Noncompact
import TopologyByExample.Spaces.ContinuumCube
public import TopologyByExample.Spaces.CountableCofinalityOrdinals
public import TopologyByExample.Spaces.DowVanMillEDDowker.CantorCube
public import TopologyByExample.Spaces.DowVanMillEDDowker.Main
public import TopologyByExample.Spaces.FilippovDisk
public import TopologyByExample.Spaces.Kulesza.Defs
public import TopologyByExample.Spaces.Kulesza.Metrizable
public import TopologyByExample.Spaces.Kulesza.NotClopenSeparated
public import TopologyByExample.Spaces.Kulesza.Orderable
public import TopologyByExample.Spaces.LongRay
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Spaces.OmegaOneInitialCantor
public import TopologyByExample.Spaces.SeqCompactNonUrysohn
public import TopologyByExample.Spaces.SeqCompactTychonoffCorkscrew
public import TopologyByExample.Spaces.SigmaProductCantorCube
public import TopologyByExample.Spaces.VanMillPolBaire.BaireStationary
public import TopologyByExample.Spaces.VanMillPolBaire.Basic
public import TopologyByExample.Spaces.VanMillPolBaire.Product
import TopologyByExample.Theorems.AntiSequential
import TopologyByExample.Theorems.CccSigmaLocallyFiniteBase
public import TopologyByExample.Theorems.CompactHausdorffCore
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.CompactTightPiWeight
public import TopologyByExample.Theorems.Connectedness
public import TopologyByExample.Theorems.ConnectednessExtremes
import TopologyByExample.Theorems.CountableChainCondition
public import TopologyByExample.Theorems.DeLaVega.ClosingOff
public import TopologyByExample.Theorems.DeLaVega.GdeltaDensity
public import TopologyByExample.Theorems.DeLaVega.Pseudobase
public import TopologyByExample.Theorems.DeLaVega.Traces
public import TopologyByExample.Theorems.DowkerAlephTwo.Combinatorics
public import TopologyByExample.Theorems.DowkerAlephTwo.Ordinals
public import TopologyByExample.Theorems.DowkerAlephTwo.Space
public import TopologyByExample.Theorems.DowkerAlephTwo.Topology
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
import TopologyByExample.Theorems.MetricSigmaBasis
public import TopologyByExample.Theorems.MonotoneMapsAndLimits
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.ScottBoolBridge
public import TopologyByExample.Theorems.ScottBridge
public import TopologyByExample.Theorems.Submetrizable
import TopologyByExample.Theorems.SubmetrizableRadial
import all TopologyByExample.Theorems.CompactHausdorffBatch4ZfcTheorems
import all TopologyByExample.Theorems.Consolidated.TbeOp0322

/-!
# Consolidated module `TopologyByExample.Theorems.Consolidated.General`

Consolidated from 53 open-problem solution module(s).

This file was consolidated by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: AffineMinimality/Motion.lean
section _Consolidated_001

/-!
# Norm topology on the real affine group

This file was written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Function Topology
namespace TopologyByExample.OpenProblems.Solutions.AffineMinimality
variable (H : Type*) [NormedAddCommGroup H] [NormedSpace ℝ H]
/-- The affine group with coordinates its translation and its invertible linear part. -/
def Motion := H × (H →L[ℝ] H)ˣ
variable {H}
namespace Motion
/-- The translation part. -/
abbrev shift (x : Motion H) : H := x.1
/-- The invertible linear part. -/
abbrev operator (x : Motion H) : (H →L[ℝ] H)ˣ := x.2
/-- Apply just the linear part to a vector. -/
abbrev act (x : Motion H) (v : H) : H := (x.operator : H →L[ℝ] H) v
lemma motion_ext {x y : Motion H} (ha : x.shift = y.shift)
    (hb : x.operator = y.operator) : x = y :=
  Prod.ext ha hb
noncomputable instance : Group (Motion H) where
  one := (0,1)
  mul x y := (x.shift + x.act y.shift, x.operator * y.operator)
  inv x := (-(x.operator⁻¹.val : H →L[ℝ] H) x.shift, x.operator⁻¹)
  mul_assoc x y z := by
    apply motion_ext
    · change (x.shift + x.act y.shift) + x.act (y.act z.shift) =
          x.shift + x.act (y.shift + y.act z.shift)
      simp only [act, map_add, add_assoc]
    · exact mul_assoc ..
  one_mul x := motion_ext (zero_add _) (one_mul _)
  mul_one x := motion_ext (by change x.shift + x.operator.val 0 = x.shift; simp) (mul_one _)
  inv_mul_cancel x := motion_ext (neg_add_cancel _) (inv_mul_cancel _)
noncomputable instance : TopologicalSpace (Motion H) :=
  inferInstanceAs (TopologicalSpace (H × (H →L[ℝ] H)ˣ))
lemma continuous_shift : Continuous (shift : Motion H → H) := continuous_fst
lemma continuous_operator : Continuous (operator : Motion H → _) := continuous_snd
lemma continuous_linear : Continuous (fun x : Motion H => x.operator.val) :=
  Units.continuous_val.comp continuous_operator
noncomputable instance : IsTopologicalGroup (Motion H) where
  continuous_mul := by
    change Continuous (fun p : Motion H × Motion H =>
      (p.1.shift + p.1.act p.2.shift, p.1.operator * p.2.operator))
    refine Continuous.prodMk ?_ ((continuous_operator.comp continuous_fst).mul
      (continuous_operator.comp continuous_snd))
    exact (continuous_shift.comp continuous_fst).add
      ((continuous_linear.comp continuous_fst).clm_apply (continuous_shift.comp continuous_snd))
  continuous_inv := by
    change Continuous (fun x : Motion H =>
      (-((x.operator⁻¹.val : H →L[ℝ] H) x.shift), x.operator⁻¹))
    refine Continuous.prodMk ?_ continuous_operator.inv
    exact ((Units.continuous_val.comp continuous_operator.inv).clm_apply continuous_shift).neg
variable [CompleteSpace H]
/-- The affine coordinates, with the invertible maps given the operator-norm subspace topology. -/
noncomputable def coordinates : Motion H ≃ₜ H × {A : H →L[ℝ] H // Bijective A} :=
  (Homeomorph.refl H).prodCongr <|
    ((Units.isOpenEmbedding_val (R := H →L[ℝ] H)).toIsEmbedding.toHomeomorph).trans <|
    Homeomorph.setCongr (show Set.range (Units.val : (H →L[ℝ] H)ˣ → _) =
        {A : H →L[ℝ] H | Bijective A} by
      ext A
      exact ContinuousLinearMap.isUnit_iff_bijective (f := A))
@[simp] lemma coordinates_shift (x : Motion H) : (coordinates x).1 = x.shift := rfl
@[simp] lemma coordinates_operator (x : Motion H) : (coordinates x).2.val = x.operator.val := rfl
end Motion
end TopologyByExample.OpenProblems.Solutions.AffineMinimality

end
end _Consolidated_001

-- Source: BranchingTree/Basic.lean
section _Consolidated_002

/-!
# Thin compatibility shim re-exporting `TopologyByExample.Spaces.CompleteQBranchingTree.Basic`
-/

end _Consolidated_002

-- Source: BranchingTree/FixedPoint.lean
section _Consolidated_003

/-!
# Thin compatibility shim re-exporting `TopologyByExample.Spaces.CompleteQBranchingTree.FixedPoint`
-/

end _Consolidated_003

-- Source: BranchingTree/Noncompact.lean
section _Consolidated_004

/-!
# Thin compatibility shim re-exporting `TopologyByExample.Spaces.CompleteQBranchingTree.Noncompact`
-/

end _Consolidated_004

-- Source: ClosedEmbedding/UnitaryDetector.lean
section _Consolidated_005


/-!
# Finite unitary representations separating points

Use Deklan Webster's Peter–Weyl argument from TBE-OP-0322 up to the invariant
finite-dimensional subspace. In an orthonormal basis of this space, the
restrictions of the left translations are unitary matrices whose coefficients
depend continuously on the group element.

This adaptation was written by Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

namespace TopologyByExample.OpenProblems.Solutions.ClosedEmbedding

open TbeOp0322 MeasureTheory Module ContinuousLinearMap
open scoped ComplexInnerProductSpace

private theorem restrict_unitary {K E : Type} [Group K] [TopologicalSpace K]
    [NormedAddCommGroup E] [InnerProductSpace ℂ E]
    (π : K →* (E →L[ℂ] E)) (hc : ∀ v, Continuous fun a ↦ π a v)
    (hn : ∀ a v, ‖π a v‖ = ‖v‖) (V : Submodule ℂ E) [FiniteDimensional ℂ V]
    (hi : ∀ a, ∀ u ∈ V, π a u ∈ V)
    (x : K) {u : E} (hu : u ∈ V) (hm : π x u ≠ u) :
    ∃ (n : ℕ) (ρ : K →* Matrix.unitaryGroup (Fin n) ℂ), Continuous ρ ∧ ρ x ≠ 1 := by
  let f : K →* (V →ₗ[ℂ] V) :=
    { toFun := fun a ↦ ((π a).restrict (hi a)).toLinearMap
      map_one' := by
        ext v : 1
        apply Subtype.ext
        change π 1 v.val = v.val
        rw [map_one, one_apply_eq_self]
      map_mul' := by
        intro a b
        ext v : 1
        apply Subtype.ext
        change π (a * b) v.val = π a (π b v.val)
        rw [map_mul, mul_apply_eq_comp] }
  let b := stdOrthonormalBasis ℂ V
  let M := LinearMap.toMatrixOrthonormal b
  have unit (a : K) : M (f a) ∈ Matrix.unitaryGroup (Fin (finrank ℂ V)) ℂ := by
    let e : V ≃ₗᵢ[ℂ] V :=
      { toLinearMap := f a
        invFun := f a⁻¹
        left_inv := fun v ↦ by simp [← mul_apply_eq_comp, ← map_mul]
        right_inv := fun v ↦ by simp [← mul_apply_eq_comp, ← map_mul]
        norm_map' := fun v ↦ hn a v.val }
    exact e.toMatrix_mem_unitaryGroup b b
  let ρ : K →* Matrix.unitaryGroup (Fin (finrank ℂ V)) ℂ :=
    { toFun := fun a ↦ ⟨M (f a), unit a⟩
      map_one' := Subtype.ext (by change M (f 1) = 1; rw [map_one, map_one])
      map_mul' := fun a c ↦ Subtype.ext (by
        change M (f (a * c)) = M (f a) * M (f c)
        rw [map_mul, map_mul]) }
  refine ⟨_, ρ, Continuous.subtype_mk (continuous_matrix fun i j ↦ ?_) _, ?_⟩
  · change Continuous fun a ↦ LinearMap.toMatrixOrthonormal b (f a) i j
    simp only [LinearMap.toMatrixOrthonormal_apply_apply]
    exact continuous_const.inner ((hc (b j).val).subtype_mk _)
  intro he
  have h : M (f x) = 1 := congrArg Subtype.val he
  have hf := M.injective (h.trans (map_one M).symm)
  exact hm (congrArg Subtype.val (DFunLike.congr_fun hf (⟨u, hu⟩ : V)))

/-- Every nonidentity element of a compact Hausdorff group is detected by
a finite-dimensional continuous unitary representation. -/
public theorem unitary_detector {K : Type} [Group K] [TopologicalSpace K]
    [IsTopologicalGroup K] [CompactSpace K] [T2Space K] (x : K) (hx : x ≠ 1) :
    ∃ (n : ℕ) (ρ : K →* Matrix.unitaryGroup (Fin n) ℂ), Continuous ρ ∧ ρ x ≠ 1 := by
  let : MeasurableSpace K := borel K
  have : BorelSpace K := ⟨rfl⟩
  let μ : Measure K := Measure.haar
  obtain ⟨v, hv⟩ := moved_regular μ x hx
  obtain ⟨T, hc, hs, hn, ht⟩ := compact_commutant μ _ (sub_ne_zero.mpr hv)
  obtain ⟨V, _, hi, u, hu, hm⟩ := moved_space (translation μ) (translation_star μ)
    T hc hs ht x v hn
  exact restrict_unitary (translation μ) (continuous_translation μ) (translation_norm μ)
    V hi x hu hm

end TopologyByExample.OpenProblems.Solutions.ClosedEmbedding

end _Consolidated_005

-- Source: ColumnProperties.lean
section _Consolidated_006

/-!
# Consequences of the column refinement

Refining the rigid dendrite preserves its fixed point property and rigidity.
Refining the Cantor set preserves total separation. Both refinements give
submetrizable pseudocompact spaces of high weight with only finite compact sets.

This file was written by Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

open Set TopologicalSpace Cardinal

namespace TopologyByExample.ColumnRefinement

/-- Properties common to both refinements. -/
public structure Properties (X : Type) [TopologicalSpace X] : Prop where
  card : #X = 𝔠
  submetric : SubmetrizableSpace X
  pseudo : PseudocompactSpace X
  anti : AnticompactSpace X
  meagre : IsMeagre (univ : Set X)
  tight : ¬CountablyTightSpace X
  semi : ¬SemiregularSpace X
  weight : ¬WeightAtMostContinuum X
  lindelof : ¬LindelofSpace X
  countMeta : ¬CountablyMetacompactSpace X
  ccc : ¬∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable

private theorem properties {X : Type} [TopologicalSpace X] [CompactSpace X]
    [MetrizableSpace X] [SecondCountableTopology X] [PerfectSpace X] (p : Frame X) :
    @Properties X p.topology :=
  @Properties.mk X p.topology p.cardinal_eq_continuum p.submetrizableSpace p.pseudocompactSpace
    p.anticompact p.meagre p.not_countablyTight p.not_semiregular p.not_weightAtMostContinuum
    p.not_lindelof p.not_countablyMetacompact p.not_ccc

/-- The column refinement of the rigid dendrite. -/
public theorem dendrite :
    ∃ (X : Type) (_ : TopologicalSpace X), Properties X ∧ FixedPointProperty X ∧ RigidSpace X := by
  have := RigidDendrite.compactSpace
  have := RigidDendrite.metrizableSpace
  have := RigidDendrite.nontrivial
  have := RigidDendrite.connectedSpace
  have := RigidDendrite.secondCountableTopology
  have := RigidDendrite.fixedPointProperty
  have := RigidDendrite.rigidSpace
  obtain ⟨p, -⟩ := Frame.rigidDendrite_frame
  exact ⟨_, p.topology, properties p, p.fixedPointProperty, p.rigidSpace⟩

/-- The column refinement of the Cantor set. -/
public theorem cantor :
    ∃ (X : Type) (_ : TopologicalSpace X), Properties X ∧ TotallySeparatedSpace X := by
  obtain ⟨p⟩ := Frame.cantor_frame
  have hid : @Continuous C C p.topology _ id := continuous_id_of_le p.finer
  exact ⟨_, p.topology, properties p,
    @totallySeparatedSpace_of_injective C C p.topology _ _ _ hid Function.injective_id⟩

namespace Properties

variable {X : Type} [TopologicalSpace X] (h : Properties X)

include h

public theorem infinite : Infinite X :=
  Cardinal.infinite_iff.mpr (h.card.symm ▸ Cardinal.aleph0_lt_continuum.le)

public theorem not_baire : ¬BaireSpace X := by
  have := h.infinite
  exact fun _ ↦ not_isMeagre_of_isOpen isOpen_univ univ_nonempty h.meagre

public theorem seqDiscrete : SequentiallyDiscreteSpace X := by
  have := h.submetric
  have := h.anti
  exact AnticompactSpace.sequentiallyDiscreteSpace

public theorem not_strong : ¬StronglyConnectedSpace X := by
  have := h.submetric
  have := h.infinite
  intro hs
  exact not_subsingleton X subsingleton_of_stronglyConnectedSpace_of_functionallyHausdorffSpace

public theorem not_separable : ¬SeparableSpace X := by
  intro hs
  apply h.ccc
  intro S ho hp
  exact hp.countable_of_isOpen (fun s hs ↦ (ho s hs).1) (fun s hs ↦ (ho s hs).2)

private theorem not_alex : ¬AlexandrovDiscrete X := by
  have := h.submetric
  intro _
  exact h.semi inferInstance

public theorem not_sequential : ¬SequentialSpace X := by
  have := h.anti
  exact fun _ ↦ h.not_alex alexandrovDiscrete_of_anticompactSpace_of_sequentialSpace

public theorem not_frechet : ¬FrechetUrysohnSpace X :=
  fun _ ↦ h.not_sequential inferInstance

public theorem not_first : ¬FirstCountableTopology X :=
  fun _ ↦ h.not_frechet inferInstance

public theorem not_radial : ¬RadialSpace X := by
  have := h.submetric
  exact fun _ ↦ h.not_frechet RadialSpace.frechetUrysohn_of_submetrizable

end Properties

end TopologyByExample.ColumnRefinement

end _Consolidated_006

-- Source: CompactCohen.lean
section _Consolidated_007


/-!
# Dow's obstruction for large separable compacta

We follow Juhász, Soukup and Szentmiklóssy, *Combinatorial principles from
adding Cohen reals*, Lemma 4.9 and Theorem 4.11. The external model supplies
the cardinal arithmetic and a two-column restriction of D(𝔠). We code small
neighbourhood traces, extract independent closed pairs and embed βℕ.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.CompactHausdorff.Cohen

/-- Two columns of the matrix principle. The sets containing some entry
cofinally often are centred, here witnessed by a proper filter. -/
def TwoColumns (I : Type) [LinearOrder I] : Prop :=
  ∀ (A B : I → Set ℕ) (L : Filter ℕ), L.NeBot →
    (∀ E : Set ℕ, (∀ i, ∃ j ≥ i, A j ⊆ E ∨ B j ⊆ E) → E ∈ L) →
    ∃ u : Set ℕ → I, ∀ F G : Finset (Set ℕ), Disjoint F G →
      ∃ n : ℕ, (∀ S ∈ F, n ∈ A (u S)) ∧ (∀ S ∈ G, n ∈ B (u S))

/-- In the Cohen model take I to be ω₂. An initial segment of an
enumeration of the reals has at most ℵ₁ entries, so its subsets, even
tagged with their stage, can all be coded by reals. -/
def Hypothesis : Prop :=
  ∃ (I : Type) (_ : LinearOrder I) (C : I → Set (Set ℕ)),
    (∀ E, ∃ i, ∀ j ≥ i, E ∈ C j) ∧
    Nonempty ((Σ i, Set (C i)) ↪ Set ℕ) ∧ TwoColumns I

private theorem similar {I X : Type} (C : I → Set (Set ℕ))
    (e : (Σ i, Set (C i)) ↪ Set ℕ) (L : X → Filter ℕ) (hb : ¬ #X ≤ 𝔠) :
    ∃ x : X, ∀ i, ∃ y : X, x ≠ y ∧ ∀ E ∈ C i, E ∈ L x ↔ E ∈ L y := by
  classical
  by_contra! h
  choose i hi using h
  let code (x : X) : Σ j, Set (C j) := ⟨i x, {s | s.val ∈ L x}⟩
  have hinj : Function.Injective code := by
    intro x y he
    by_contra hne
    obtain ⟨E, hE, hd⟩ := hi x y hne
    have he' : ∀ p : Σ j, Set (C j), p = code y →
        ∀ h : E ∈ C p.1, (⟨E, h⟩ ∈ p.2 ↔ E ∈ L y) := by
      rintro _ rfl _
      exact Iff.rfl
    have hiff : E ∈ L x ↔ E ∈ L y := he' _ he hE
    exact hd.elim (fun h ↦ h.2 (hiff.mp h.1)) (fun h ↦ h.1 (hiff.mpr h.2))
  apply hb
  refine (Cardinal.mk_le_of_injective (e.injective.comp hinj)).trans ?_
  simp

/-- The topological conclusion in the Cohen model. -/
theorem containsBetaNat (h : Hypothesis) {X : Type} [TopologicalSpace X]
    [CompactSpace X] [T2Space X] [SeparableSpace X]
    (hb : ¬ CardinalityAtMostContinuum X) : ContainsBetaNat X := by
  classical
  obtain ⟨I, _, C, hc, ⟨e⟩, hd⟩ := h
  have : Nonempty X := by
    by_contra hem
    have := not_nonempty_iff.mp hem
    apply hb
    simp [CardinalityAtMostContinuum]
  let d := denseSeq X
  let L := fun x : X ↦ comap d (𝓝 x)
  obtain ⟨x, hx⟩ := similar C e L hb
  have hn : (L x).NeBot := by
    apply comap_neBot_iff.mpr
    intro U hU
    obtain ⟨_, hy, n, rfl⟩ := mem_closure_iff_nhds.mp (denseRange_denseSeq X x) U hU
    exact ⟨n, hy⟩
  choose y hxy hy using hx
  have hp (i : I) : ∃ A B : Set X, IsClosed A ∧ IsClosed B ∧ Disjoint A B ∧
      A ∈ 𝓝 x ∧ B ∈ 𝓝 (y i) := by
    obtain ⟨U, V, hu, hv, xu, yv, huv⟩ := t2_separation (hxy i)
    obtain ⟨A, ha, ca, au⟩ := exists_mem_nhds_isClosed_subset (hu.mem_nhds xu)
    obtain ⟨B, hb, cb, bv⟩ := exists_mem_nhds_isClosed_subset (hv.mem_nhds yv)
    exact ⟨A, B, ca, cb, huv.mono au bv, ha, hb⟩
  choose A B ca cb disj ha hB using hp
  have hm (E : Set ℕ) (he : ∀ i, ∃ j ≥ i, d ⁻¹' A j ⊆ E ∨ d ⁻¹' B j ⊆ E) : E ∈ L x := by
    obtain ⟨i, hi⟩ := hc E
    obtain ⟨j, hj, hj'⟩ := he i
    rcases hj' with h | h
    · exact ⟨A j, ha j, h⟩
    exact (hy j E (hi j hj)).mpr ⟨B j, hB j, h⟩
  obtain ⟨u, hu⟩ := hd (fun i ↦ d ⁻¹' A i) (fun i ↦ d ⁻¹' B i) (L x) hn hm
  apply containsBetaNat_of_independent_closed_pairs (A := A ∘ u) (B := B ∘ u)
    (fun S ↦ ca _) (fun S ↦ cb _) (fun S ↦ disj _)
  intro F G hfg
  obtain ⟨n, hf, hg⟩ := hu F G hfg
  exact ⟨d n, mem_iInter₂.mpr hf, mem_iInter₂.mpr hg⟩

end TopologyByExample.CompactHausdorff.Cohen

end
end _Consolidated_007

-- Source: CompactCover/SmallHull.lean
section _Consolidated_008

/-!
# Closing a small family under ultrafilter limits

Work inside a compact group with one fixed free ultrafilter. Terms in the generators
under division and ultrafilter limits form a subgroup. Each term has at most countably
many nodes indexed by finite strings of naturals. Thus continuum many generators
suffice to keep the subgroup of size at most continuum. Adjoining the centre preserves
closure under these limits.

This proof was written by Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

namespace TopologyByExample.OpenProblems.Solutions.CompactCover

open Set Filter Topology Cardinal
noncomputable section

private inductive Expr (L : Type) where
  | leaf : L → Expr L
  | div : Expr L → Expr L → Expr L
  | limit : (ℕ → Expr L) → Expr L

variable {L K : Type}

private def code : Expr L → List ℕ → Option (Option L)
  | .leaf a, _ => some (some a)
  | .div _ _, [] => some none
  | .div a _, 0 :: p => code a p
  | .div _ b, (_ + 1) :: p => code b p
  | .limit _, [] => none
  | .limit f, i :: p => code (f i) p

private theorem code_inj : Function.Injective (code (L := L)) := by
  intro a b h
  induction a generalizing b with
  | leaf a =>
    have he := congrFun h []
    cases b <;> simp_all [code]
  | div a b ia ib =>
    have he := congrFun h []
    cases ‹Expr L› with
    | div c d =>
      exact congrArg₂ Expr.div (ia (funext fun p ↦ congrFun h (0 :: p)))
        (ib (funext fun p ↦ congrFun h (1 :: p)))
    | _ => simp [code] at he
  | limit f ih =>
    have he := congrFun h []
    cases b with
    | limit g =>
      exact congrArg Expr.limit (funext fun i ↦ ih i (funext fun p ↦ congrFun h (i :: p)))
    | _ => simp [code] at he

private theorem small_expr (hl : #L ≤ 𝔠) : #(Expr L) ≤ 𝔠 := by
  apply (mk_le_of_injective code_inj).trans
  rw [mk_arrow, mk_option, mk_option, lift_id, lift_id]
  have h : #L + 1 + 1 ≤ 𝔠 := by
    have h1 : (1 : Cardinal) ≤ 𝔠 := one_le_aleph0.trans aleph0_le_continuum
    exact (add_le_add (add_le_add hl h1) h1).trans_eq (by simp)
  apply (power_le_power_right h).trans
  exact (power_le_power_left (aleph0_pos.trans_le aleph0_le_continuum).ne'
    mk_le_aleph0).trans_eq (by simp)

private def p : Ultrafilter ℕ := Ultrafilter.of atTop

variable [Group K] [TopologicalSpace K] [CompactSpace K]

private def eval (a : L → K) : Expr L → K
  | .leaf l => a l
  | .div x y => eval a x / eval a y
  | .limit f => (p.map fun i ↦ eval a (f i)).lim

private def hull [Nonempty L] (a : L → K) : Subgroup K where
  carrier := range (eval a)
  one_mem' := by
    let w := Expr.leaf (Classical.arbitrary L)
    exact ⟨.div w w, by simp [eval]⟩
  inv_mem' := by
    rintro _ ⟨w, rfl⟩
    exact ⟨.div (.div w w) w, by simp [eval]⟩
  mul_mem' := by
    rintro _ _ ⟨v, rfl⟩ ⟨w, rfl⟩
    exact ⟨.div v (.div (.div w w) w), by simp [eval]⟩

/-- Add the centre to a small subgroup closed under limits along a fixed ultrafilter.
Every element of the result is a product of a small-subgroup element and a central one. -/
public theorem small_hull [IsTopologicalGroup K] [T2Space K] [Nonempty L]
    (hl : #L ≤ 𝔠) (a : L → K) :
    ∃ (G : Subgroup K) (S : Set K), CountablyCompactSpace G ∧ #S ≤ 𝔠 ∧
      (∀ l, a l ∈ G) ∧ Subgroup.center K ≤ G ∧
      ∀ g ∈ G, ∃ s ∈ S, ∃ z ∈ Subgroup.center K, s * z = g := by
  let H := hull a
  let Z := Subgroup.center K
  let G := H ⊔ Z
  have split (g : K) (hg : g ∈ G) : ∃ s ∈ H, ∃ z ∈ Z, s * z = g :=
    Subgroup.mem_sup_of_normal_right.mp hg
  refine ⟨G, H, ?_, mk_range_le.trans (small_expr hl), fun l ↦
    show a l ∈ H ⊔ Z from (show H ≤ H ⊔ Z from le_sup_left)
      (show a l ∈ H from ⟨.leaf l, rfl⟩), le_sup_right, split⟩
  refine isCountablyCompact_univ_iff.mp (.of_seq_clusterPt fun x _ ↦ ?_)
  choose s hs z hz he using fun n ↦ split _ (x n).property
  choose f hf using fun n ↦ (show s n ∈ range (eval a) from hs n)
  let u := (p.map s).lim
  let v := (p.map z).lim
  have hu : Tendsto s p (𝓝 u) := (p.map s).le_nhds_lim
  have hv : Tendsto z p (𝓝 v) := (p.map z).le_nhds_lim
  have huH : u ∈ H := by
    refine ⟨.limit f, ?_⟩
    simp only [eval, hf, u]
  have closed : IsClosed (Z : Set K) := by
    have heq : (Z : Set K) = ⋂ y : K, {x : K | y * x = x * y} := by
      ext x
      rw [SetLike.mem_coe, Subgroup.mem_center_iff, mem_iInter]
      rfl
    rw [heq]
    exact isClosed_iInter fun y ↦ isClosed_eq (continuous_const.mul continuous_id)
      (continuous_id.mul continuous_const)
  have hvZ : v ∈ Z := closed.mem_of_tendsto hv (Eventually.of_forall hz)
  have huv : u * v ∈ G := Subgroup.mem_sup_of_normal_right.mpr ⟨u, huH, v, hvZ, rfl⟩
  refine ⟨⟨_, huv⟩, trivial, mapClusterPt_iff_ultrafilter.mpr ⟨p, Ultrafilter.of_le atTop, ?_⟩⟩
  exact IsEmbedding.subtypeVal.toIsInducing.tendsto_nhds_iff.mpr ((hu.mul hv).congr he)

end
end TopologyByExample.OpenProblems.Solutions.CompactCover

end _Consolidated_008

-- Source: CompactModelReductions.lean
section _Consolidated_009

/-!
# Topological consequences of two published model properties

The constructions of the models in Dow (1997) and Dow and Tall (2018) are
external to the forcing library. We use their conclusions as explicit hypotheses.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.CompactHausdorff

/-- The model property in Dow, *On compact separable radial spaces* (1997). -/
def DowRadial : Prop :=
  ∀ (Y : Type) [TopologicalSpace Y] [CompactSpace Y] [T2Space Y] [SeparableSpace Y]
    [RadialSpace Y], FrechetUrysohnSpace Y

/-- The sufficient direction of Dow and Tall (2018), Theorem 2.4. -/
def DowTall : Prop :=
  ∀ (Y : Type) [TopologicalSpace Y] [LocallyCompactSpace Y] [T2Space Y]
    [CompletelyNormalSpace Y], (¬ ∃ e : OmegaOne → Y, IsEmbedding e) →
      HereditarilyParacompactSpace Y

variable {X : Type} [TopologicalSpace X] [CompactSpace X] [T2Space X]

/-- The negative side for the separable radial profiles of uncountable tightness. -/
theorem tight_of_dowRadial [SeparableSpace X] [RadialSpace X] (h : DowRadial) :
    CountablyTightSpace X := by
  have := h X
  exact sequential_countablyTight

/-- No countably tight compact Hausdorff space contains the open first uncountable ordinal. -/
theorem no_omegaOne_of_tight [ht : CountablyTightSpace X] :
    ¬ ∃ e : OmegaOne → X, IsEmbedding e := by
  rintro ⟨e, he⟩
  have hclosed : IsClosed (range e) := by
    apply isClosed_of_closure_subset
    intro x hx
    obtain ⟨A, hA, hc, ha⟩ := ht.out (range e) x hx
    have hk := (OmegaOne.omegaBounded _ (hc.preimage he.injective)).image he.continuous
    have hsub : A ⊆ e '' closure (e ⁻¹' A) := by
      intro y hy
      obtain ⟨z, rfl⟩ := hA hy
      exact ⟨z, subset_closure hy, rfl⟩
    exact image_subset_range _ _ (closure_minimal hsub hk.isClosed ha)
  apply OmegaOne.not_compactSpace
  apply isCompact_univ_iff.mp
  exact he.isCompact_iff.mpr (by rw [image_univ]; exact hclosed.isCompact)

/-- In the Dow–Tall model countably tight, completely normal compacta are
hereditarily paracompact. -/
theorem hereditary_of_dowTall [CompletelyNormalSpace X] [CountablyTightSpace X]
    (h : DowTall) : HereditarilyParacompactSpace X :=
  h X no_omegaOne_of_tight

end TopologyByExample.CompactHausdorff

end
end _Consolidated_009

-- Source: CompactOscillation.lean
section _Consolidated_010

/-!
# Oscillating graph extensions of compact connected spaces

Use a fresh interval coordinate to retain a connected dense graph in each
finite projection while adding functions with prescribed oscillations.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

public noncomputable section

open Set Filter Topology TopologicalSpace Function
open scoped unitInterval

namespace TopologyByExample.Oscillation

variable {X : Type} [TopologicalSpace X] [CompactSpace X] [T2Space X]

/-- An observable continuous away from a thin subset of one horizontal slice. -/
structure Test (X : Type) [TopologicalSpace X] where
  /-- The function before taking its ultrafilter limit. -/
  f : X × I → I
  /-- Open dense set over which all vertical values are continuous. -/
  good : Set X
  isOpen : IsOpen good
  dense : Dense good
  /-- Only this horizontal slice may contain discontinuities. -/
  level : I
  cont : ∀ p, p.1 ∈ good ∨ p.2 ≠ level → ContinuousAt f p

private theorem exists_probe (x : X) :
    ∃ u : Ultrafilter X, (u : Filter X) ≤ 𝓝 x ⊓ residual X := by
  have : (𝓝 x ⊓ residual X).NeBot := inf_neBot_iff.mpr fun _ hs _ ht ↦
    mem_closure_iff_nhds.mp (dense_of_mem_residual ht x) _ hs
  exact ⟨Ultrafilter.of _, Ultrafilter.of_le _⟩

private def probe (x : X) : Ultrafilter X := (exists_probe x).choose

private theorem probe_le (x : X) : (probe x : Filter X) ≤ 𝓝 x ⊓ residual X :=
  (exists_probe x).choose_spec

/-- Take all limits in a single ultrafilter at each point. -/
def lift (g : Test X) (p : X × I) : I :=
  (Ultrafilter.map (fun y ↦ g.f (y, p.2)) (probe p.1)).lim

private theorem tendsto_lift (g : Test X) (p : X × I) :
    Tendsto (fun y ↦ g.f (y, p.2)) (probe p.1 : Filter X) (𝓝 (lift g p)) := by
  rw [Tendsto, ← Ultrafilter.coe_map]
  exact Ultrafilter.le_nhds_lim _

theorem lift_eq (g : Test X) (p : X × I) (h : p.1 ∈ g.good ∨ p.2 ≠ g.level) :
    lift g p = g.f p := by
  apply tendsto_nhds_unique (tendsto_lift g p)
  have hh : Tendsto (fun y ↦ (y, p.2)) (probe p.1 : Filter X) (𝓝 p) :=
    (continuous_id.prodMk (continuous_const (y := p.2))).continuousAt.tendsto.mono_left
      ((probe_le p.1).trans inf_le_left)
  exact (g.cont p h).tendsto.comp hh

variable {J : Type} [Finite J]

omit [CompactSpace X] [T2Space X] in
private theorem common (g : J → Test X) :
    (⋂ i, (g i).good) ∈ residual X := by
  rw [countable_iInter_mem]
  exact fun i ↦ residual_of_dense_open (g i).isOpen (g i).dense

/-- The finite lifted graph evaluated on a dense set has the same closure as
the graph on the common vertical strips and a single safe horizontal slice. -/
theorem finite_graph (g : J → Test X) {S : Set (X × I)} (hs : Dense S)
    {r : I} (hr : ∀ i, r ≠ (g i).level) :
    closure ((fun p ↦ (p, fun i ↦ lift (g i) p)) '' S) =
      closure ((fun p ↦ (p, fun i ↦ (g i).f p)) ''
        {p : X × I | p.1 ∈ ⋂ i, (g i).good ∨ p.2 = r}) := by
  let G (p : X × I) := (p, fun i ↦ (g i).f p)
  let L (p : X × I) := (p, fun i ↦ lift (g i) p)
  let D := ⋂ i, (g i).good
  have hdo : IsOpen D := isOpen_iInter_of_finite fun i ↦ (g i).isOpen
  have hd : Dense D := dense_of_mem_residual (common g)
  apply le_antisymm
  · apply closure_minimal _ isClosed_closure
    rintro _ ⟨p, _, rfl⟩
    have ht : Tendsto (fun y ↦ G (y, p.2)) (probe p.1 : Filter X) (𝓝 (L p)) :=
      ((continuous_id.prodMk (continuous_const (y := p.2))).continuousAt.tendsto.mono_left
        ((probe_le p.1).trans inf_le_left)).prodMk_nhds
          (tendsto_pi_nhds.mpr fun i ↦ tendsto_lift (g i) p)
    apply mem_closure_of_tendsto ht
    filter_upwards [(probe_le p.1) (inter_mem_inf (univ_mem : univ ∈ 𝓝 p.1) (common g))]
      with y hy
    exact ⟨(y, p.2), Or.inl hy.2, rfl⟩
  · apply closure_minimal _ isClosed_closure
    rintro _ ⟨p, hp, rfl⟩
    have hc : ContinuousAt G p := continuousAt_id.prodMk
      (continuousAt_pi.mpr fun i ↦ (g i).cont p (by
        rcases hp with hp | hp
        · exact Or.inl (mem_iInter.mp hp i)
        · exact Or.inr (hp ▸ hr i)))
    rw [mem_closure_iff]
    intro U ho hu
    obtain ⟨V, hv, hvo, hpv⟩ := mem_nhds_iff.mp (hc (ho.mem_nhds hu))
    obtain ⟨q, hq, hqd⟩ := (hd.prod dense_univ).inter_open_nonempty V hvo ⟨p, hpv⟩
    obtain ⟨z, ⟨hz, hzd⟩, hzs⟩ := hs.inter_open_nonempty _
      (hvo.inter (hdo.prod isOpen_univ)) ⟨q, hq, hqd⟩
    have heq : L z = G z := Prod.ext rfl (funext fun i ↦
      lift_eq (g i) z (.inl (mem_iInter.mp hzd.1 i)))
    exact ⟨G z, hv hz, z, hzs, heq⟩


/-- Connectedness and preservation of density for every finite list of tests. -/
theorem connected_graph [ConnectedSpace X] (g : J → Test X) {S : Set (X × I)}
    (hs : Dense S) :
    IsPreconnected (closure (range (fun p ↦ (p, fun i ↦ lift (g i) p)))) ∧
    closure ((fun p ↦ (p, fun i ↦ lift (g i) p)) '' S) =
      closure (range (fun p ↦ (p, fun i ↦ lift (g i) p))) := by
  have : Infinite I := Set.infinite_coe_iff.mpr (Set.Icc_infinite zero_lt_one)
  obtain ⟨r, hr⟩ := (finite_range (fun i ↦ (g i).level)).exists_notMem
  have hr' : ∀ i, r ≠ (g i).level := fun i he ↦ hr ⟨i, he.symm⟩
  have hu := finite_graph g dense_univ hr'
  rw [image_univ] at hu
  rw [hu, finite_graph g hs hr']
  refine ⟨IsPreconnected.closure ?_, rfl⟩
  let D := ⋂ i, (g i).good
  let A := {p : X × I | p.1 ∈ D ∨ p.2 = r}
  have ha : IsPreconnected A := by
    let H := range (fun x : X ↦ (x, r))
    let V (x : D) := range (fun t : I ↦ (x.val, t))
    have : Nonempty D := (dense_of_mem_residual (common g)).nonempty.to_subtype
    have he : A = ⋃ x : D, H ∪ V x := by
      ext ⟨x, t⟩
      constructor
      · rintro (h | h)
        · exact mem_iUnion.mpr ⟨⟨x, h⟩, .inr ⟨t, rfl⟩⟩
        · exact mem_iUnion.mpr ⟨Classical.arbitrary D, .inl ⟨x, Prod.ext rfl h.symm⟩⟩
      · intro h
        obtain ⟨y, ⟨z, hz⟩ | ⟨s, hs⟩⟩ := mem_iUnion.mp h
        · exact .inr (congrArg Prod.snd hz).symm
        · exact .inl (show x ∈ D from (show y.val = x from congrArg Prod.fst hs) ▸ y.property)
    rw [he]
    refine isPreconnected_iUnion ⟨(Classical.arbitrary X, r),
      mem_iInter.mpr fun i ↦ .inl (mem_range_self _)⟩ fun x ↦ ?_
    exact IsPreconnected.union (x.val, r) (mem_range_self _) (mem_range_self _)
      (isPreconnected_range (continuous_id.prodMk continuous_const))
      (isPreconnected_range (continuous_const.prodMk continuous_id))
  apply ha.image
  intro p hp
  apply ContinuousAt.continuousWithinAt
  exact continuousAt_id.prodMk (continuousAt_pi.mpr fun i ↦ (g i).cont p (by
    rcases hp with hp | hp
    · exact Or.inl (mem_iInter.mp hp i)
    · exact Or.inr (hp ▸ hr' i)))

/-- Fixed source of the fresh interval coordinates. -/
abbrev Cube := OmegaOne → I

/-- The closure of the image is connected and unchanged on every dense subset. -/
def Good {Y : Type} [TopologicalSpace Y] (e : Cube → Y) : Prop :=
  IsPreconnected (closure (range e)) ∧
    ∀ S : Set Cube, Dense S → closure (e '' S) = closure (range e)

omit [T2Space X] in
theorem Good.post {e : Cube → X} (h : Good e) {Y : Type} [TopologicalSpace Y]
    [T2Space Y] {f : X → Y} (hf : Continuous f) : Good (f ∘ e) := by
  have hh := hf.isClosedMap.closure_image_eq_of_continuous hf
  unfold Good
  rw [range_comp, hh]
  refine ⟨h.1.image _ hf.continuousOn, fun S hs ↦ ?_⟩
  rw [image_comp, hh, h.2 S hs]

private def cut {L : Type} (s : Finset L) (p : L → I) : s → I := fun i ↦ p i

private theorem cut_cont {L : Type} (s : Finset L) : Continuous (cut s) :=
  continuous_pi fun _ ↦ continuous_apply _

/-- Test both invariants on finite projections. -/
private theorem good_of_finite {L : Type} (e : Cube → L → I)
    (h : ∀ s : Finset L, Good (cut s ∘ e)) : Good e := by
  classical
  let K := closure (range e)
  have hc : IsClosed K := isClosed_closure
  have he (s : Finset L) : closure (range (cut s ∘ e)) = cut s '' K := by
    rw [range_comp, (cut_cont s).isClosedMap.closure_image_eq_of_continuous (cut_cont s)]
  constructor
  · apply isPreconnected_closed_iff.mpr
    intro U V hu hv hsub hu' hv'
    have hk := (hc.inter hu).isCompact.prod (hc.inter hv).isCompact
    have hex (s : Finset L) :
        ((K ∩ U) ×ˢ (K ∩ V) ∩ ⋂ i ∈ s, {p : (L → I) × (L → I) | p.1 i = p.2 i}).Nonempty := by
      have hp := (h s).1
      rw [he s] at hp
      have hcov : cut s '' K ⊆ cut s '' (K ∩ U) ∪ cut s '' (K ∩ V) := by
        rintro _ ⟨y, hy, rfl⟩
        exact (hsub hy).imp (fun hyu ↦ ⟨y, ⟨hy, hyu⟩, rfl⟩) fun hyv ↦ ⟨y, ⟨hy, hyv⟩, rfl⟩
      obtain ⟨u, huk, huu⟩ := hu'
      obtain ⟨v, hvk, hvv⟩ := hv'
      obtain ⟨_, _, ⟨a, ha, rfl⟩, b, hb, hab⟩ := isPreconnected_closed_iff.mp hp _ _
        ((cut_cont s).isClosedMap _ (hc.inter hu)) ((cut_cont s).isClosedMap _ (hc.inter hv))
        hcov ⟨_, ⟨u, huk, rfl⟩, u, ⟨huk, huu⟩, rfl⟩ ⟨_, ⟨v, hvk, rfl⟩, v, ⟨hvk, hvv⟩, rfl⟩
      exact ⟨(a,b), ⟨ha,hb⟩, mem_iInter₂.mpr fun i hi ↦ congrFun hab.symm ⟨i,hi⟩⟩
    obtain ⟨⟨a,b⟩, ⟨ha,hb⟩, hab⟩ := hk.inter_iInter_nonempty
      (fun i ↦ {p : (L → I) × (L → I) | p.1 i = p.2 i})
      (fun i ↦ isClosed_eq ((continuous_apply i).comp continuous_fst)
        ((continuous_apply i).comp continuous_snd)) hex
    have heq : a = b := funext fun i ↦ mem_iInter.mp hab i
    exact ⟨a, ha.1, ha.2, heq.symm ▸ hb.2⟩
  · intro S hs
    refine Subset.antisymm (closure_mono (image_subset_range _ _)) ?_
    intro z hz
    have hk := (isClosed_closure (s := e '' S)).isCompact
    obtain ⟨y, hy, hyz⟩ := hk.inter_iInter_nonempty (fun i ↦ {y | y i = z i})
      (fun i ↦ isClosed_eq (continuous_apply i) continuous_const) (by
        intro s
        have hm := (h s).2 S hs
        rw [image_comp, (cut_cont s).isClosedMap.closure_image_eq_of_continuous
          (cut_cont s), he] at hm
        obtain ⟨a, ha, heq⟩ := hm.symm.subset (mem_image_of_mem (cut s) hz)
        exact ⟨a, ha, mem_iInter₂.mpr fun i hi ↦ congrFun heq ⟨i,hi⟩⟩)
    exact (show y = z from funext fun i ↦ mem_iInter.mp hyz i) ▸ hy

/-- Families of interval-valued coordinates on the fixed cube. -/
abbrev Family := Set (Cube → I)

/-- Simultaneous evaluation of the given coordinate family. -/
def ev (F : Family) (d : Cube) : F → I := fun f ↦ f.val d

/-- Compact closure of the evaluation image. -/
abbrev Space (F : Family) := ↥(closure (range (ev F)))

/-- Evaluation with codomain restricted to the closure. -/
def point (F : Family) (d : Cube) : Space F := ⟨ev F d, subset_closure (mem_range_self _)⟩

instance (F : Family) : CompactSpace (Space F) :=
  isCompact_iff_compactSpace.mp isClosed_closure.isCompact

theorem space_connected {F : Family} (h : Good (ev F)) : ConnectedSpace (Space F) :=
  isConnected_iff_connectedSpace.mp ⟨⟨_, (point F 0).property⟩, h.1⟩

theorem dense_point {F : Family} (h : Good (ev F)) {S : Set Cube} (hs : Dense S) :
    Dense (point F '' S) := by
  intro y
  rw [IsInducing.subtypeVal.closure_eq_preimage_closure_image, ← image_comp]
  change y.val ∈ closure (ev F '' S)
  rw [h.2 S hs]
  exact y.property

/-- Pair the earlier evaluation with a fresh parameter. -/
def base (F : Family) (a : OmegaOne) (d : Cube) : Space F × I := (point F d, d a)

/-- Every function in the family ignores coordinates from the given stage onward. -/
def Before (F : Family) (a : OmegaOne) : Prop :=
  ∀ f ∈ F, ∀ d e : Cube, (∀ b < a, d b = e b) → f d = f e

theorem dense_base {F : Family} {a : OmegaOne} (h : Good (ev F)) (hb : Before F a)
    {S : Set Cube} (hs : Dense S) : Dense (base F a '' S) := by
  classical
  rintro ⟨x,t⟩
  rw [mem_closure_iff_nhds]
  intro W hw
  obtain ⟨U,V,hu,hx,hv,ht,hsu⟩ := mem_nhds_prod_iff'.mp hw
  let R := {d : Cube | ∃ r ∈ V, update d a r ∈ S}
  have hr : Dense R := by
    intro d
    rw [mem_closure_iff]
    intro O ho hd
    have hc : Continuous (fun e : Cube ↦ update e a (d a)) :=
      continuous_id.update a continuous_const
    obtain ⟨e, ⟨he,hev⟩, hes⟩ := hs.inter_open_nonempty _
      ((ho.preimage hc).inter (hv.preimage (continuous_apply a)))
      ⟨update d a t, by simpa using hd, by simpa using ht⟩
    exact ⟨_, he, e a, hev, by simpa using hes⟩
  obtain ⟨_, hy, d, ⟨r, hrv, hdr⟩, rfl⟩ := (dense_point h hr).inter_open_nonempty U hu ⟨x,hx⟩
  have heq : point F (update d a r) = point F d :=
    Subtype.ext (funext fun f ↦ hb f f.property _ _ fun b hba ↦ update_of_ne hba.ne _ _)
  exact ⟨_, hsu ⟨show point F (update d a r) ∈ U from heq.symm ▸ hy,
    by simpa [base] using hrv⟩, _, hdr, rfl⟩

/-- All lifted observations on a single extension. -/
def add (F : Family) (a : OmegaOne) : Family :=
  range (fun g : Test (Space F) ↦ lift g ∘ base F a)

theorem good_add {F : Family} {a : OmegaOne} (h : Good (ev F)) (hb : Before F a) :
    Good (ev (add F a)) := by
  classical
  have := space_connected h
  apply good_of_finite
  intro s
  choose g hg using fun i : s ↦ i.val.property
  let G (p : Space F × I) := (p, fun i : s ↦ lift (g i) p)
  have eq (S : Set Cube) (hs : Dense S) :
        closure ((G ∘ base F a) '' S) = closure (range G) := by
    rw [image_comp]
    exact (connected_graph g (dense_base h hb hs)).2
  have he := eq univ dense_univ
  rw [image_univ] at he
  have hp : Good (G ∘ base F a) := by
    refine ⟨he.symm ▸ (connected_graph g dense_univ).1, fun S hs ↦ (eq S hs).trans he.symm⟩
  have hid : cut s ∘ ev (add F a) = Prod.snd ∘ (G ∘ base F a) := by
    funext d i
    exact (congrFun (hg i) d).symm
  rw [hid]
  exact hp.post continuous_snd

/-- A continuous function as a test with no exceptional points. -/
def plain (f : X × I → I) (hf : Continuous f) : Test X where
  f := f
  good := univ
  isOpen := isOpen_univ
  dense := dense_univ
  level := 0
  cont _ _ := hf.continuousAt

theorem plain_mem (F : Family) (a : OmegaOne) (f : Space F × I → I)
    (hf : Continuous f) : f ∘ base F a ∈ add F a := by
  exact ⟨plain f hf, funext fun d ↦ lift_eq _ _ (.inl trivial)⟩

theorem le_add (F : Family) (a : OmegaOne) : F ⊆ add F a := by
  intro f hf
  exact plain_mem F a (fun p ↦ p.1.val ⟨f,hf⟩)
    ((continuous_apply _).comp (continuous_subtypeVal.comp continuous_fst))

theorem coord_mem (F : Family) (a : OmegaOne) : (fun d ↦ d a) ∈ add F a :=
  plain_mem F a Prod.snd continuous_snd

/-- The coordinates available after processing a countable ordinal. -/
def stage : OmegaOne → Family :=
  wellFounded_lt.fix fun a recF ↦ add (⋃ b, ⋃ h : b < a, recF b h) a

/-- The coordinates available before a stage. -/
def past (a : OmegaOne) : Family := ⋃ b < a, stage b

/-- The union of the coordinate families over the countable ordinals. -/
def allStages : Family := ⋃ a, stage a

theorem stage_eq (a : OmegaOne) : stage a = add (past a) a := by
  rw [stage, WellFounded.fix_eq]
  rfl

theorem stage_mono : Monotone stage := by
  intro a b hab
  rcases hab.eq_or_lt with rfl | h
  · exact le_rfl
  rw [stage_eq b]
  exact Subset.trans (subset_iUnion₂_of_subset a h Subset.rfl) (le_add _ _)

theorem before_past (a : OmegaOne) : Before (past a) a := by
  induction a using WellFoundedLT.induction with
  | ind a ih =>
    intro f hf d e he
    obtain ⟨b, hba, hbf⟩ := mem_iUnion₂.mp hf
    rw [stage_eq] at hbf
    obtain ⟨g, rfl⟩ := hbf
    have hb : base (past b) b d = base (past b) b e := Prod.ext
      (Subtype.ext (funext fun i ↦ ih b hba i i.property d e fun c hc ↦ he c (hc.trans hba)))
      (he b hba)
    exact congrArg (lift g) hb

private theorem good_union (T : Set OmegaOne) (h : ∀ a ∈ T, Good (ev (stage a))) :
    Good (ev (⋃ a ∈ T, stage a)) := by
  classical
  apply good_of_finite
  intro s
  by_cases hem : IsEmpty ↥s
  · let f := cut s ∘ ev (⋃ a ∈ T, stage a)
    have hu (S : Set Cube) (hs : Dense S) : f '' S = univ := by
      obtain ⟨z,hz⟩ := hs.nonempty
      exact eq_univ_of_forall fun _ ↦ ⟨z,hz,Subsingleton.elim _ _⟩
    have hr := hu univ dense_univ
    rw [image_univ] at hr
    change Good f
    unfold Good
    rw [hr]
    exact ⟨isPreconnected_univ.closure, fun S hs ↦ by rw [hu S hs]⟩
  have := not_isEmpty_iff.mp hem
  choose a ha hf using fun i : s ↦ mem_iUnion₂.mp i.val.property
  obtain ⟨i, _, hi⟩ := Finset.exists_max_image Finset.univ a Finset.univ_nonempty
  let k : s → stage (a i) := fun j ↦ ⟨j.val.val, stage_mono (hi j (Finset.mem_univ _)) (hf j)⟩
  exact (h _ (ha i)).post (f := fun y j ↦ y (k j)) (continuous_pi fun j ↦ continuous_apply _)

theorem good_stage (a : OmegaOne) : Good (ev (stage a)) := by
  induction a using WellFoundedLT.induction with
  | ind a ih =>
    rw [stage_eq]
    exact good_add (good_union (Iio a) ih) (before_past a)

theorem good_all : Good (ev allStages) := by
  have he : allStages = ⋃ a ∈ (univ : Set OmegaOne), stage a := by
    ext f
    simp [allStages]
  rw [he]
  exact good_union univ (fun i _ ↦ good_stage i)

/-- Countable cube for separating the terms of a sequence. -/
abbrev Hilbert := ℕ → I

/-- On the punctured metric product, separate the two subsequences while
keeping value zero on the punctured vertical through the limit. -/
private theorem alternating (w : ℕ → Hilbert × I) (z : Hilbert × I)
    (hw : Tendsto w atTop (𝓝 z)) (hin : Injective w) (hne : ∀ n, (w n).1 ≠ z.1) :
    ∃ f : Hilbert × I → I, ContinuousOn f {z}ᶜ ∧ (∀ t, f (z.1, t) = 0) ∧
      (∀ n, f (w (2*n)) = 0) ∧ ∀ n, f (w (2*n+1)) = 1 := by
  classical
  let P := ({z} : Set (Hilbert × I))ᶜ
  let A := insert z (range fun n ↦ w (2*n)) ∪ {y : Hilbert × I | y.1 = z.1}
  let B := insert z (range fun n ↦ w (2*n+1))
  have he : StrictMono (fun n : ℕ ↦ 2*n) := by intro i j hij; dsimp; omega
  have ho : StrictMono (fun n : ℕ ↦ 2*n+1) := by intro i j hij; dsimp; omega
  have ha : IsClosed A := (hw.comp he.tendsto_atTop).isCompact_insert_range.isClosed.union
    (isClosed_eq continuous_fst continuous_const)
  have hb : IsClosed B := (hw.comp ho.tendsto_atTop).isCompact_insert_range.isClosed
  have hd : Disjoint ((Subtype.val : P → Hilbert × I) ⁻¹' A) (Subtype.val ⁻¹' B) := by
    apply disjoint_left.mpr
    rintro ⟨y,hy⟩ ha' (hz | ⟨n, hn⟩)
    · exact hy hz
    rcases ha' with (hz | ⟨m,hm⟩) | h
    · exact hy hz
    · have := hin (hm.trans hn.symm)
      omega
    · exact hne _ ((congrArg Prod.fst hn).trans h)
  obtain ⟨g,hg0,hg1,hg⟩ := exists_continuous_zero_one_of_isClosed
    (ha.preimage continuous_subtypeVal) (hb.preimage continuous_subtypeVal) hd
  let f (y : Hilbert × I) : I := if h : y ∈ P then ⟨g ⟨y,h⟩, hg _⟩ else 0
  have f0 (y) (hy : y ∈ A) : f y = 0 := by
    unfold f
    split
    · exact Subtype.ext (hg0 (show (⟨y, by assumption⟩ : P) ∈ Subtype.val ⁻¹' A from hy))
    · rfl
  refine ⟨f, ?_, fun t ↦ f0 _ (.inr rfl), fun n ↦ f0 _ (.inl (.inr ⟨n,rfl⟩)), fun n ↦ ?_⟩
  · rw [continuousOn_iff_continuous_domRestrict]
    have heq : P.domRestrict f = fun y : P ↦ (⟨g y, hg y⟩ : I) := by
      ext y
      change (f y.val).val = g y
      simp [f, y.property]
    rw [heq]
    exact g.continuous.subtype_mk _
  · have h : w (2*n+1) ∈ P := fun h ↦ hne _ (congrArg Prod.fst h)
    rw [show f _ = _ from dite_eq_left h]
    exact Subtype.ext (hg1 (show (⟨_, h⟩ : P) ∈ Subtype.val ⁻¹' B from .inr ⟨n,rfl⟩))

omit [CompactSpace X] [T2Space X] in
private theorem make_test (q : X → Hilbert) (hq : Continuous q) (z : Hilbert × I)
    (f : Hilbert × I → I) (hf : ContinuousOn f {z}ᶜ) (h0 : ∀ t, f (z.1, t) = 0) :
    ∃ g : Test X, g.f = (fun p ↦ f (q p.1, p.2)) ∧
      ∀ x, q x ≠ z.1 → x ∈ g.good := by
  let C := q ⁻¹' {z.1}
  have hc : IsClosed C := isClosed_singleton.preimage hq
  have hd : Dense (frontier C)ᶜ := by
    rw [← frontier_compl, ← hc.isOpen_compl.coborder_eq]
    exact dense_coborder
  refine ⟨⟨_, _, isClosed_frontier.isOpen_compl, hd, z.2, ?_⟩, rfl,
    fun x hx h ↦ hx (hc.frontier_subset h)⟩
  intro p hp
  by_cases he : (q p.1, p.2) = z
  · have hm : p.1 ∈ interior C := by
      have hn := hp.resolve_right (not_not.mpr (congrArg Prod.snd he))
      by_contra h
      exact hn (hc.frontier_eq.symm ▸ ⟨show q p.1 = z.1 from congrArg Prod.fst he, h⟩)
    apply (continuousAt_const (y := (0 : I))).congr_of_eventuallyEq
    filter_upwards [continuousAt_fst (isOpen_interior.mem_nhds hm)] with y hy
    exact (show q y.1 = z.1 from interior_subset hy).symm ▸ h0 _
  · let m : X × I → Hilbert × I := fun y ↦ (q y.1, y.2)
    have hmc : Continuous m := (hq.comp continuous_fst).prodMk continuous_snd
    have hh : ContinuousAt f (m p) :=
      hf.continuousAt (isClosed_singleton.isOpen_compl.mem_nhds he)
    exact hh.comp (hmc.continuousAt (x := p))

/-- The compactum after all countable stages. -/
abbrev Limit := Space allStages

theorem connected : ConnectedSpace Limit := space_connected good_all

theorem separable : SeparableSpace Limit := by
  have := ContinuumCube.separableSpace
  obtain ⟨e⟩ := (Cardinal.le_def OmegaOne I).mp (by
    rw [Cardinal.mk_unitInterval]
    simpa [OmegaOne] using Cardinal.aleph_one_le_continuum)
  let f : ContinuumCube → Cube := fun u ↦ u ∘ e
  have hf : Surjective f := fun u ↦ ⟨extend e u 0, funext fun i ↦ e.injective.extend_apply _ _ _⟩
  have : SeparableSpace Cube :=
    hf.denseRange.separableSpace (continuous_pi fun i ↦ continuous_apply _)
  obtain ⟨s, hs, hd⟩ := exists_countable_dense Cube
  exact ⟨point allStages '' s, hs.image _, dense_point good_all hd⟩

private theorem inc (a : OmegaOne) : past a ⊆ allStages :=
  iUnion₂_subset fun b _ ↦ subset_iUnion stage b

private def readAt (f : Cube → I) (hf : f ∈ allStages) (x : Limit) : I := x.val ⟨f,hf⟩

private theorem read_cont (f : Cube → I) (hf : f ∈ allStages) : Continuous (readAt f hf) :=
  (continuous_apply _).comp continuous_subtypeVal

private def project (a : OmegaOne) (x : Limit) : Space (past a) :=
  ⟨fun i ↦ readAt _ (inc a i.property) x, by
    let R (y : allStages → I) := fun i : past a ↦ y ⟨_, inc a i.property⟩
    have hc : Continuous R := continuous_pi fun _ ↦ continuous_apply _
    exact closure_mono (show R '' range (ev allStages) ⊆ range (ev (past a)) by
      rintro _ ⟨_, ⟨d,rfl⟩, rfl⟩
      exact ⟨d,rfl⟩) (image_closure_subset_closure_image hc (mem_image_of_mem R x.property))⟩

private theorem added (a : OmegaOne) : add (past a) a ⊆ allStages := by
  rw [← stage_eq]
  exact subset_iUnion stage a

private def view (a : OmegaOne) (x : Limit) : Space (past a) × I :=
  (project a x, readAt _ (added a (coord_mem _ _)) x)

private theorem view_cont (a : OmegaOne) : Continuous (view a) :=
  (Continuous.subtype_mk (continuous_pi fun _ ↦ read_cont _ _) _).prodMk (read_cont _ _)

theorem nontrivial : Nontrivial Limit := by
  let a := Classical.arbitrary OmegaOne
  refine ⟨point allStages 0, point allStages 1, fun h ↦ ?_⟩
  exact zero_ne_one (α := I) (congrArg (fun x ↦ (view a x).2) h)

private theorem observe (a : OmegaOne) (g : Test (Space (past a))) :
    ∃ v : Limit → I, Continuous v ∧ ∀ x, (view a x).1 ∈ g.good → v x = g.f (view a x) := by
  let v := readAt _ (added a (show lift g ∘ base (past a) a ∈ add (past a) a from ⟨g,rfl⟩))
  have hv : Continuous v := read_cont _ _
  refine ⟨v, hv, fun x hx ↦ ?_⟩
  let S := range (point allStages)
  have hd : Dense S := by simpa [S] using dense_point good_all dense_univ
  have : (𝓝[S] x).NeBot := mem_closure_iff_nhdsWithin_neBot.mp (hd x)
  have hh := (g.cont (view a x) (.inl hx)).comp ((view_cont a).continuousAt (x := x))
  apply tendsto_nhds_unique (hv.continuousAt.continuousWithinAt (s := S) (x := x))
  apply (hh.continuousWithinAt (s := S)).tendsto.congr'
  filter_upwards [self_mem_nhdsWithin, mem_nhdsWithin_of_mem_nhds
    (((view_cont a).fst.continuousAt (x := x)) (g.isOpen.mem_nhds hx))] with y hy hg
  obtain ⟨d,rfl⟩ := hy
  exact (lift_eq g (base (past a) a d) (.inl hg)).symm

private theorem detect (s : ℕ → Limit) :
    ∃ (a : OmegaOne) (q : Space (past a) → Hilbert), Continuous q ∧
      ∀ m n, q (project a (s m)) = q (project a (s n)) → s m = s n := by
  classical
  have he (m n : ℕ) : ∃ f : allStages, (s m).val f = (s n).val f → s m = s n := by
    by_cases h : s m = s n
    · let a := Classical.arbitrary OmegaOne
      exact ⟨⟨_, added a (coord_mem _ _)⟩, fun _ ↦ h⟩
    have : ¬ ∀ f, (s m).val f = (s n).val f := fun hh ↦ h (Subtype.ext (funext hh))
    exact (not_forall.mp this).imp fun f hf h' ↦ (hf h').elim
  choose f hf using he
  choose b hb using fun m n ↦ mem_iUnion.mp (f m n).property
  obtain ⟨c,hc⟩ := OmegaOne.bddAbove_of_countable (countable_range (fun p : ℕ × ℕ ↦ b p.1 p.2))
  obtain ⟨a,ha⟩ := exists_gt c
  let k (m n : ℕ) : past a := ⟨(f m n).val, mem_iUnion₂.mpr
    ⟨b m n, (hc (mem_range_self (m,n))).trans_lt ha, hb m n⟩⟩
  obtain ⟨u,hu⟩ := exists_surjective_nat (ℕ × ℕ)
  refine ⟨a, fun y i ↦ y.val (k (u i).1 (u i).2),
    continuous_pi fun i ↦ (continuous_apply _).comp continuous_subtypeVal, fun m n h ↦ ?_⟩
  obtain ⟨i,hi⟩ := hu (m,n)
  have h' := congrFun h i
  simp only [hi] at h'
  exact hf m n h'

/-- No injective sequence converges in the final continuum. -/
theorem no_sequence : ¬ HasNontrivialConvergentSequence Limit := by
  classical
  rintro ⟨s,x,hin,ht⟩
  have hshift : ∃ N, ∀ n : ℕ, s (n+N) ≠ x := by
    by_cases h : x ∈ range s
    · obtain ⟨i,rfl⟩ := h
      exact ⟨i+1, fun n h ↦ by have := hin h; omega⟩
    exact ⟨0, fun n h' ↦ h ⟨_, h'⟩⟩
  obtain ⟨N,hN⟩ := hshift
  let u (n : ℕ) := s (n+N)
  have hu : Tendsto u atTop (𝓝 x) := ht.comp (tendsto_add_atTop_nat N)
  obtain ⟨a,q,hq,hsep⟩ := detect (fun n ↦ Nat.casesOn n x u)
  let m (y : Limit) := (q (view a y).1, (view a y).2)
  have hm : Continuous m := (hq.comp (view_cont a).fst).prodMk (view_cont a).snd
  let w := m ∘ u
  have hi : Injective w := by
    intro i j h
    exact Nat.add_right_cancel (hin (hsep (i+1) (j+1) (congrArg Prod.fst h)))
  have hn (n) : (w n).1 ≠ (m x).1 := fun h ↦ hN n (hsep (n+1) 0 h)
  obtain ⟨f,hf,h0,he,ho⟩ := alternating w (m x) (hm.continuousAt.tendsto.comp hu) hi hn
  obtain ⟨g,hg,hgood⟩ := make_test q hq (m x) f hf h0
  obtain ⟨v,hv,hvg⟩ := observe a g
  have hvu (n : ℕ) : v (u n) = f (w n) := by
    rw [hvg _ (hgood _ (hn n)), hg]
    rfl
  have he' : StrictMono (fun n : ℕ ↦ 2*n) := by intro i j hij; dsimp; omega
  have ho' : StrictMono (fun n : ℕ ↦ 2*n+1) := by intro i j hij; dsimp; omega
  have hvt := hv.continuousAt.tendsto.comp hu
  have hve : v x = 0 := tendsto_nhds_unique (hvt.comp he'.tendsto_atTop)
    (tendsto_const_nhds.congr (fun n ↦ ((hvu _).trans (he n)).symm))
  have hvo : v x = 1 := tendsto_nhds_unique (hvt.comp ho'.tendsto_atTop)
    (tendsto_const_nhds.congr (fun n ↦ ((hvu _).trans (ho n)).symm))
  exact zero_ne_one (hve.symm.trans hvo)

end TopologyByExample.Oscillation

end
end _Consolidated_010

-- Source: ContinuousVisit.lean
section _Consolidated_011

/-!
# Interpolating a sequence in a path-connected space

Joining consecutive terms by paths on consecutive closed unit intervals gives a continuous
map from the real line that visits the prescribed sequence at the natural numbers.

This formalization was developed with OpenAI Codex (GPT-6) under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.ContinuousVisit

/-- Every sequence in a path-connected space is the restriction of a continuous map on ℝ
to the natural numbers. -/
theorem exists_continuous_interpolant {X : Type*} [TopologicalSpace X] [PathConnectedSpace X]
    (s : ℕ → X) : ∃ h : ℝ → X, Continuous h ∧ ∀ n : ℕ, h n = s n := by
  let a (k : ℤ) := s k.toNat
  let p (k : ℤ) : Path (a k) (a (k + 1)) := PathConnectedSpace.somePath _ _
  let h (x : ℝ) := (p ⌊x⌋).extend (x - (⌊x⌋ : ℝ))
  have h_int (k : ℤ) : h k = a k := by simp [h]
  refine ⟨h, ?_, fun n => by simpa [a] using h_int (n : ℤ)⟩
  let C (k : ℤ) := Icc (k : ℝ) (k + 1)
  have hfin : LocallyFinite C := locallyFinite_Icc_of_tendsto tendsto_intCast_atTop_atTop
    (tendsto_atBot_add_const_right _ 1 (tendsto_intCast_atBot_iff.mpr tendsto_id))
  apply hfin.continuous _ (fun _ => isClosed_Icc)
  · intro k
    have hc := (p k).continuous_extend.comp (continuous_id.sub (continuous_const (y := (k : ℝ))))
    apply hc.continuousOn.congr
    intro x hx
    rcases lt_or_eq_of_le hx.2 with hx' | rfl
    · have hk : ⌊x⌋ = k := Int.floor_eq_iff.mpr ⟨hx.1, hx'⟩
      exact congrArg (fun k : ℤ => (p k).extend (x - k)) hk
    · change h ((k : ℝ) + 1) = (p k).extend ((k + 1 : ℝ) - k)
      rw [show ((k : ℝ) + 1) = (↑(k + 1 : ℤ) : ℝ) by push_cast; rfl, h_int]
      simp
  · exact eq_univ_of_forall fun x =>
      mem_iUnion.mpr ⟨⌊x⌋, Int.floor_le x, (Int.lt_floor_add_one x).le⟩

end TopologyByExample.OpenProblems.Solutions.ContinuousVisit

end
end _Consolidated_011

-- Source: CountableCofinalityOrdinals.lean
section _Consolidated_012

/-!
# Thin compatibility shim re-exporting `TopologyByExample.Spaces.CountableCofinalityOrdinals`
-/

end _Consolidated_012

-- Source: CpBetaOmegaOne/Thinning.lean
section _Consolidated_013

/-!
# A thinning lemma for finite sets of countable ordinals

Given a finite set `L α` of countable ordinals for every countable ordinal `α`, there is a
threshold `γ` such that above any countable ordinal there are arbitrarily large `α` whose set
`L α` has no element in the interval `(γ, b]`, for any prescribed `b`.

If not, iterating the failure along `ℕ` gives an increasing sequence `γ₀ < γ₁ < ⋯` and, for an
`α` beyond countably many thresholds, an element of `L α` in each interval `(γₘ, γₘ₊₁]`, so
`L α` would be infinite. This is a standard argument, written up here by the agents.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set

namespace TopologyByExample.OpenProblems.Solutions.CpBetaOmegaOne

/-- For every assignment of finite sets `L α` of countable ordinals there is a threshold `γ`
such that for every `b` and `c` some `α > c` has no element of `L α` in `(γ, b]`. -/
theorem exists_thinning (L : OmegaOne → Finset OmegaOne) :
    ∃ γ, ∀ b c : OmegaOne, ∃ α, c < α ∧ ∀ x ∈ L α, γ < x → b < x := by
  by_contra! h
  choose B C hBC using h
  obtain ⟨γ₀⟩ : Nonempty OmegaOne := inferInstance
  let γ : ℕ → OmegaOne := fun m ↦ B^[m] γ₀
  obtain ⟨α, -, hα⟩ := OmegaOne.exists_gt_and_forall_gt γ₀ fun m ↦ C (γ m)
  have hx : ∀ m, ∃ x ∈ L α, γ m < x ∧ x ≤ γ (m + 1) := fun m ↦ by
    obtain ⟨x, hx, h1, h2⟩ := hBC (γ m) α (hα m)
    exact ⟨x, hx, h1, by simpa [γ, Function.iterate_succ_apply'] using h2⟩
  choose x hxL hx1 hx2 using hx
  have hmono : StrictMono x := strictMono_nat_of_lt_succ fun m ↦ (hx2 m).trans_lt (hx1 (m + 1))
  exact (Set.infinite_range_of_injective hmono.injective).not_finite
    ((L α).finite_toSet.subset (range_subset_iff.2 hxL))

end TopologyByExample.OpenProblems.Solutions.CpBetaOmegaOne

end
end _Consolidated_013

-- Source: CpLindelofDegree/CardinalBounds.lean
section _Consolidated_014

/-!
# Infinite cardinal bounds for covers

An open cover of a product of a space with a compact set is reduced first to finite
subcovers of individual compact fibres. The Lindelöf degree of the space bounds the
number of fibres whose open neighborhoods suffice.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Cardinal Topology
open TopologyByExample.OpenProblems
namespace TopologyByExample.OpenProblems.Solutions.CpLindelofDegree

/-- An infinite cardinal bounding the sizes of the chosen families. -/
abbrev Bound := {κ : Cardinal.{0} // ℵ₀ ≤ κ}
variable (κ : Bound)

/-- The given set has cardinality at most the indicated bound. -/
def Small {α : Type} (S : Set α) : Prop := #S ≤ κ.val

/-- A countable set satisfies every infinite cardinal bound. -/
theorem Small.of_countable {α : Type} {S : Set α} (h : S.Countable) : Small κ S :=
  (le_aleph0_iff_set_countable.mpr h).trans κ.property

/-- Images preserve the cardinal bound. -/
theorem Small.image {α β : Type} {S : Set α} (h : Small κ S) (f : α → β) :
    Small κ (f '' S) := mk_image_le.trans h

/-- A union satisfies the bound when both the index set and each member do. -/
theorem Small.iUnion {ι α : Type} (F : ι → Set α) (H : #ι ≤ κ.val)
    (h : ∀ i, Small κ (F i)) : Small κ (⋃ i, F i) :=
  (mk_iUnion_le F).trans ((mul_le_mul' H (ciSup_le' h)).trans (mul_eq_self κ.prop).le)

/-- A union of two sets satisfying the bound satisfies it too. -/
theorem Small.union {α : Type} {S T : Set α} (hs : Small κ S) (ht : Small κ T) :
    Small κ (S ∪ T) :=
  (mk_union_le S T).trans ((add_le_add hs ht).trans (add_eq_self κ.prop).le)

/-- Images of pairs of elements from bounded families satisfy the same bound. -/
theorem Small.image2 {α β γ : Type} {S : Set α} {T : Set β} (hs : Small κ S) (ht : Small κ T)
    (f : α → β → γ) : Small κ (image2 f S T) := by
  have eq : Set.image2 f S T = ⋃ a : S, f a.val '' T := by ext; simp [mem_image2]
  rw [eq]
  exact Small.iUnion κ _ hs (fun a => Small.image κ ht (f a.val))

/-- Inverse images under an injection preserve the bound. -/
theorem Small.preimage_inj {α β : Type} {S : Set β} (hs : Small κ S) (f : α → β)
    (hf : Function.Injective f) : Small κ (f ⁻¹' S) :=
  (mk_le_of_injective (f := fun x : (f ⁻¹' S) => (⟨f x.val, x.property⟩ : S))
    (fun _ _ e => Subtype.ext (hf (congrArg Subtype.val e)))).trans hs

/-- Select a subcover from an indexed open cover using the Lindelöf degree. -/
theorem index_cover {X J : Type} [TopologicalSpace X] (hd : topLindelofDegree X ≤ κ.val)
    (U : J → Set X) (ho : ∀ j, IsOpen (U j)) (hc : Set.univ ⊆ ⋃ j, U j) :
    ∃ S : Set J, Small κ S ∧ (univ : Set X) ⊆ ⋃ j ∈ S, U j := by
  classical
  obtain ⟨V, hv, hs, hcV⟩ :=
    Solutions.TbeOp0521.exists_subcover_le_topLindelofDegree
    (range U) (fun _ ⟨j, hj⟩ => hj ▸ ho j)
    (by simpa only [sUnion_range] using eq_univ_of_univ_subset hc)
  choose r hr using (fun v : V => hv v.property)
  refine ⟨range r, mk_range_le.trans (hs.trans hd), ?_⟩
  intro x _
  have hmem : x ∈ ⋃₀ V := hcV ▸ mem_univ x
  obtain ⟨v, hv, hx⟩ := hmem
  exact mem_iUnion₂.mpr ⟨r ⟨v, hv⟩, mem_range_self _, (hr ⟨v, hv⟩).symm ▸ hx⟩

/-- A compact factor preserves an infinite bound on open subcovers. -/
theorem product_cover {X Y J : Type} [TopologicalSpace X] [TopologicalSpace Y]
    (hd : topLindelofDegree X ≤ κ.val) (K : Set Y) (hK : IsCompact K)
    (U : J → Set (X × Y)) (ho : ∀ j, IsOpen (U j)) (hc : (univ : Set X) ×ˢ K ⊆ ⋃ j, U j) :
    ∃ S : Set J, Small κ S ∧ (univ : Set X) ×ˢ K ⊆ ⋃ j ∈ S, U j := by
  classical
  have select (x : X) : ∃ (F : Finset J) (V : Set X), IsOpen V ∧ x ∈ V ∧
      V ×ˢ K ⊆ ⋃ j ∈ F, U j := by
    have comp : IsCompact ({x} ×ˢ K) := isCompact_singleton.prod hK
    obtain ⟨F, hF⟩ := comp.elim_finite_subcover U ho (fun p hp => hc ⟨trivial, hp.2⟩)
    obtain ⟨V, W, hV, -, hx, hw, hVW⟩ := generalized_tube_lemma isCompact_singleton hK
      (isOpen_iUnion fun j => isOpen_iUnion fun _ => ho j) hF
    exact ⟨F, V, hV, hx rfl, fun p hp => hVW ⟨hp.1, hw hp.2⟩⟩
  choose F V hV hx hcov using select
  obtain ⟨S, hs, hS⟩ := index_cover κ hd V hV (fun x _ => mem_iUnion.mpr ⟨x, hx x⟩)
  refine ⟨⋃ x : S, (F x.val : Set J), Small.iUnion κ _ hs (fun x =>
    Small.of_countable κ (F x.val).finite_toSet.countable), ?_⟩
  rintro ⟨x, y⟩ ⟨-, hy⟩
  obtain ⟨z, hz, hxz⟩ := mem_iUnion₂.mp (hS (mem_univ x))
  obtain ⟨j, hj, hxy⟩ := mem_iUnion₂.mp (hcov z (show (x, y) ∈ V z ×ˢ K from ⟨hxz, hy⟩))
  exact mem_iUnion₂.mpr ⟨j, mem_iUnion.mpr ⟨⟨z, hz⟩, hj⟩, hxy⟩

end TopologyByExample.OpenProblems.Solutions.CpLindelofDegree

end
end _Consolidated_014

-- Source: DieudonneComplete.lean
section _Consolidated_015

/-!
# Dieudonné completeness of paracompact, submetrizable, and locally Dieudonné-complete spaces

We define the fine (universal) uniformity `fineUniformSpace X` of a topological space `X` as the
infimum of all uniformities inducing a topology coarser than or equal to the given topology, and
establish three general Dieudonné-completeness theorems in ZFC:

1. `completeSpace_fineUniformSpace_of_paracompact_t2`: every paracompact Hausdorff space is
   Dieudonné complete (using a subordinate locally finite partition of unity to build a continuous
   `ℓ¹`-pseudometric).
2. `completeSpace_fineUniformSpace_of_submetrizable`: every submetrizable Tychonoff space is
   Dieudonné complete (embedding into `unitInterval × (X, tM)` for a coarser metrizable topology
   `tM` and applying (1) to the metrizable range).
3. `completeSpace_fineUniformSpace_of_locally_dieudonne_group`: every locally Dieudonné-complete
   Hausdorff topological group is Dieudonné complete (extending every bounded continuous
   pseudometric on a Dieudonné-complete closed neighborhood `closure U` of `1` to a continuous
   pseudometric on `G` dominating it on a smaller closed neighborhood `closure W₁`).

This infrastructure is used to resolve `TBE-OP-1914` (Arhangel'skii–Tkachenko Open Problem 3.2.2).

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace Function
open scoped Uniformity SetRel Pointwise

namespace TopologyByExample.OpenProblems.Solutions.DieudonneComplete

/-! ### The fine uniformity -/

/-- The fine (universal) uniformity on a topological space `X`: the finest uniformity whose
induced topology is coarser than or equal to `t`. -/
@[instance_reducible]
def fineUniformSpace (X : Type*) [t : TopologicalSpace X] : UniformSpace X :=
  sInf {u : UniformSpace X | t ≤ u.toTopologicalSpace}

theorem fineUniformSpace_le {X : Type*} [t : TopologicalSpace X] {u : UniformSpace X}
    (h : t ≤ u.toTopologicalSpace) : fineUniformSpace X ≤ u :=
  sInf_le h

/-- On a completely regular space, the fine uniformity induces the original topology. -/
theorem toTopologicalSpace_fineUniformSpace (X : Type*) [t : TopologicalSpace X]
    [CompletelyRegularSpace X] : (fineUniformSpace X).toTopologicalSpace = t := by
  rw [fineUniformSpace, UniformSpace.toTopologicalSpace_sInf]
  apply le_antisymm
  · obtain ⟨u₀, hu₀⟩ := CompletelyRegularSpace.exists_uniformSpace (X := X)
    exact (iInf_le_of_le u₀ (iInf_le_of_le (le_of_eq hu₀.symm) le_rfl)).trans hu₀.le
  · exact le_iInf fun _ ↦ le_iInf fun hu ↦ hu

/-- Every continuous map from `(X, t)` to a uniform space `(Y, uY)` is uniformly continuous from
`fineUniformSpace X`. -/
theorem uniformContinuous_of_continuous_fineUniformSpace {X Y : Type*} [t : TopologicalSpace X]
    [uY : UniformSpace Y] {f : X → Y} (hf : Continuous f) :
    @UniformContinuous X Y (fineUniformSpace X) uY f := by
  rw [@uniformContinuous_iff_le_comap X Y (fineUniformSpace X) uY]
  have hle : t ≤ (UniformSpace.comap f uY).toTopologicalSpace := by
    rw [UniformSpace.toTopologicalSpace_comap]
    exact continuous_iff_le_induced.mp hf
  exact fineUniformSpace_le hle

/-! ### Uniformity from a continuous pseudometric -/

theorem hasBasis_pseudometric_filter {X : Type*} (d : X → X → ℝ) :
    (⨅ ε : {r : ℝ // 0 < r}, 𝓟 {p : X × X | d p.1 p.2 < ε.val}).HasBasis
      (fun _ : {r : ℝ // 0 < r} ↦ True) (fun ε ↦ {p : X × X | d p.1 p.2 < ε.val}) := by
  have : Nonempty {r : ℝ // 0 < r} := ⟨⟨1, one_pos⟩⟩
  refine Filter.hasBasis_iInf_principal ?_
  intro a b
  refine ⟨⟨min a.val b.val, lt_min a.property b.property⟩,
    fun p hp ↦ show d p.1 p.2 < a.val from lt_of_lt_of_le hp (min_le_left _ _),
    fun p hp ↦ show d p.1 p.2 < b.val from lt_of_lt_of_le hp (min_le_right _ _)⟩

/-- Construct a `UniformSpace` from a pseudometric `d : X → X → ℝ`. -/
@[instance_reducible]
def uniformSpaceOfPseudometric {X : Type*} (d : X → X → ℝ)
    (hd_self : ∀ x, d x x = 0)
    (hd_symm : ∀ x y, d x y = d y x)
    (hd_tri : ∀ x y z, d x z ≤ d x y + d y z) : UniformSpace X :=
  UniformSpace.ofCore <| UniformSpace.Core.mk'
    (⨅ ε : {r : ℝ // 0 < r}, 𝓟 {p : X × X | d p.1 p.2 < ε.val})
    (fun s hs x ↦ by
      obtain ⟨ε, -, hε⟩ := (hasBasis_pseudometric_filter d).mem_iff.mp hs
      exact hε (by simp [hd_self, ε.property]))
    (fun s hs ↦ by
      obtain ⟨ε, -, hε⟩ := (hasBasis_pseudometric_filter d).mem_iff.mp hs
      refine (hasBasis_pseudometric_filter d).mem_iff.mpr ⟨ε, trivial, fun p hp ↦ hε ?_⟩
      change d p.2 p.1 < ε.val
      rwa [hd_symm])
    (fun s hs ↦ by
      obtain ⟨ε, -, hε⟩ := (hasBasis_pseudometric_filter d).mem_iff.mp hs
      refine ⟨{p : X × X | d p.1 p.2 < ε.val / 2},
        (hasBasis_pseudometric_filter d).mem_iff.mpr
          ⟨⟨ε.val / 2, half_pos ε.property⟩, trivial, subset_rfl⟩, ?_⟩
      rintro ⟨x, z⟩ ⟨y, hxy, hyz⟩
      have hxy' : d x y < ε.val / 2 := hxy
      have hyz' : d y z < ε.val / 2 := hyz
      exact hε (lt_of_le_of_lt (hd_tri x y z) (by linarith)))

theorem le_toTopologicalSpace_uniformSpaceOfPseudometric {X : Type*} [t : TopologicalSpace X]
    (d : X → X → ℝ)
    (hd_self : ∀ x, d x x = 0)
    (hd_symm : ∀ x y, d x y = d y x)
    (hd_tri : ∀ x y z, d x z ≤ d x y + d y z)
    (hd_cont : ∀ x : X, ∀ ε : ℝ, 0 < ε → {y : X | d x y < ε} ∈ 𝓝 x) :
    t ≤ (uniformSpaceOfPseudometric d hd_self hd_symm hd_tri).toTopologicalSpace := by
  rw [le_iff_nhds]
  intro x s hs
  rw [@UniformSpace.nhds_eq_comap_uniformity X
    (uniformSpaceOfPseudometric d hd_self hd_symm hd_tri) x] at hs
  obtain ⟨r, hr, hrs⟩ := mem_comap.mp hs
  obtain ⟨ε, -, hε⟩ := (hasBasis_pseudometric_filter d).mem_iff.mp hr
  exact mem_of_superset (hd_cont x ε.val ε.property) (fun y hy ↦ hrs (hε hy))

/-- A Cauchy filter for `fineUniformSpace X` has sets of arbitrarily small diameter for every
continuous pseudometric `d`. -/
theorem exists_mem_diameter_lt_of_cauchy_fine {X : Type*} [t : TopologicalSpace X]
    {ℱ : Filter X} (hℱ : @Cauchy X (fineUniformSpace X) ℱ)
    (d : X → X → ℝ)
    (hd_self : ∀ x, d x x = 0)
    (hd_symm : ∀ x y, d x y = d y x)
    (hd_tri : ∀ x y z, d x z ≤ d x y + d y z)
    (hd_cont : ∀ x : X, ∀ ε : ℝ, 0 < ε → {y : X | d x y < ε} ∈ 𝓝 x)
    {ε : ℝ} (hε : 0 < ε) :
    ∃ A ∈ ℱ, ∀ x ∈ A, ∀ y ∈ A, d x y < ε := by
  let u := uniformSpaceOfPseudometric d hd_self hd_symm hd_tri
  have hle : fineUniformSpace X ≤ u :=
    fineUniformSpace_le (le_toTopologicalSpace_uniformSpaceOfPseudometric d hd_self hd_symm
      hd_tri hd_cont)
  have hmem : {p : X × X | d p.1 p.2 < ε} ∈ @uniformity X u :=
    Filter.mem_iInf_of_mem ⟨ε, hε⟩ (mem_principal_self _)
  have hprod : {p : X × X | d p.1 p.2 < ε} ∈ ℱ ×ˢ ℱ := hℱ.2 (hle hmem)
  obtain ⟨A, hA, hAA⟩ := mem_prod_self_iff.mp hprod
  exact ⟨A, hA, fun x hx y hy ↦ hAA (mk_mem_prod hx hy)⟩

/-! ### Part 1: Every paracompact Hausdorff space is Dieudonné complete -/

/-- Every paracompact Hausdorff space is complete in its fine uniformity. -/
theorem completeSpace_fineUniformSpace_of_paracompact_t2 (Y : Type*) [t : TopologicalSpace Y]
    [ParacompactSpace Y] [T2Space Y] : @CompleteSpace Y (fineUniformSpace Y) := by
  classical
  have ht_eq : (fineUniformSpace Y).toTopologicalSpace = t :=
    toTopologicalSpace_fineUniformSpace Y
  refine @CompleteSpace.mk Y (fineUniformSpace Y) fun {ℱ} hℱ ↦ ?_
  suffices hclust : ∃ y : Y, @ClusterPt Y t y ℱ by
    obtain ⟨y, hy⟩ := hclust
    refine ⟨y, ?_⟩
    have hy' : @ClusterPt Y (fineUniformSpace Y).toTopologicalSpace y ℱ := by
      rwa [ht_eq]
    exact @le_nhds_of_cauchy_adhp Y (fineUniformSpace Y) ℱ y hℱ hy'
  by_contra hno
  push Not at hno
  have hopen : ∀ y : Y, ∃ U : Set Y, IsOpen U ∧ y ∈ U ∧ Uᶜ ∈ ℱ := fun y ↦ by
    have hnot := hno y
    rw [ClusterPt, not_neBot, Filter.inf_eq_bot_iff] at hnot
    obtain ⟨A, hA, B, hB, hAB⟩ := hnot
    obtain ⟨U, hUA, hUo, hyU⟩ := mem_nhds_iff.mp hA
    refine ⟨U, hUo, hyU, mem_of_superset hB fun z hz hzU ↦ ?_⟩
    have : z ∈ A ∩ B := ⟨hUA hzU, hz⟩
    rw [hAB] at this
    exact this
  choose U hUo hyU hUcF using hopen
  obtain ⟨φ, hφsub⟩ := PartitionOfUnity.exists_isSubordinate isClosed_univ U hUo
    (fun y _ ↦ mem_iUnion.mpr ⟨y, hyU y⟩)
  let d : Y → Y → ℝ := fun x y ↦ ∑ᶠ i : Y, |φ i x - φ i y|
  have hsupp_fin : ∀ x y : Y, (Function.support fun i : Y ↦ |φ i x - φ i y|).Finite := fun x y ↦ by
    refine ((φ.locallyFinite.point_finite x).union (φ.locallyFinite.point_finite y)).subset ?_
    intro i hi
    simp only [Function.mem_support, ne_eq, abs_eq_zero, sub_eq_zero] at hi
    by_contra hnot
    simp only [mem_union, mem_ofPred_eq, not_or] at hnot
    have hx0 : φ i x = 0 := Function.notMem_support.mp hnot.1
    have hy0 : φ i y = 0 := Function.notMem_support.mp hnot.2
    exact hi (hx0.trans hy0.symm)
  have hd_self : ∀ x, d x x = 0 := fun x ↦ by simp [d]
  have hd_symm : ∀ x y, d x y = d y x := fun x y ↦ by simp only [d, abs_sub_comm]
  have hd_tri : ∀ x y z, d x z ≤ d x y + d y z := fun x y z ↦ by
    dsimp only [d]
    rw [← finsum_add_distrib (hsupp_fin x y) (hsupp_fin y z)]
    refine finsum_le_finsum (hsupp_fin x z)
      (((hsupp_fin x y).union (hsupp_fin y z)).subset fun i hi ↦ ?_)
      fun i ↦ abs_sub_le (φ i x) (φ i y) (φ i z)
    simp only [Function.mem_support, ne_eq] at hi
    by_contra hnot
    simp only [mem_union, Function.mem_support, ne_eq, not_or, not_not] at hnot
    exact hi (by simp [hnot.1, hnot.2])
  have hd_cont : ∀ x₀ : Y, ∀ ε : ℝ, 0 < ε → {y : Y | d x₀ y < ε} ∈ 𝓝 x₀ := by
    intro x₀ ε hε
    obtain ⟨F, hN⟩ := φ.exists_finset_nhds x₀
    have hcontF : Continuous (fun y : Y ↦ ∑ i ∈ F, |φ i x₀ - φ i y|) := by
      fun_prop
    have h0 : (∑ i ∈ F, |φ i x₀ - φ i x₀|) < ε := by simpa using hε
    have hNH : {y : Y | (∑ i ∈ F, |φ i x₀ - φ i y|) < ε} ∈ 𝓝 x₀ :=
      (isOpen_Iio.preimage hcontF).mem_nhds h0
    have hx₀_supp : Function.support (fun i : Y ↦ φ i x₀) ⊆ (F : Set Y) :=
      (hN.self_of_nhds).2
    filter_upwards [hN, hNH] with y hyN hyNH
    have hdeq : d x₀ y = ∑ i ∈ F, |φ i x₀ - φ i y| := by
      dsimp only [d]
      rw [finsum_eq_sum_of_support_subset _ fun i hi ↦ ?_]
      by_contra hiF
      simp only [Function.mem_support, ne_eq, abs_eq_zero, sub_eq_zero] at hi
      have hx0 : φ i x₀ = 0 := Function.notMem_support.mp fun h ↦ hiF (hx₀_supp h)
      have hy0 : φ i y = 0 := Function.notMem_support.mp fun h ↦ hiF (hyN.2 h)
      exact hi (hx0.trans hy0.symm)
    rwa [hdeq]
  obtain ⟨G, hGF, hGdiam⟩ := exists_mem_diameter_lt_of_cauchy_fine hℱ d hd_self hd_symm hd_tri
    hd_cont one_pos
  have : ℱ.NeBot := hℱ.1
  obtain ⟨x₀, hx₀G⟩ := Filter.nonempty_of_mem hGF
  let F : Finset Y := (φ.locallyFinite.point_finite x₀).toFinset
  have hsum1 : ∑ i ∈ F, φ i x₀ = 1 := by
    have h := φ.sum_eq_one (mem_univ x₀)
    rwa [finsum_eq_sum_of_support_subset _ fun i hi ↦ ?_] at h
    simp only [F, Finset.mem_coe, Finite.mem_toFinset]
    exact hi
  have hzeroF : ∀ i ∈ F, {y : Y | φ i y = 0} ∈ ℱ := fun i _ ↦ by
    refine mem_of_superset (hUcF i) fun y hyU ↦ ?_
    have hyT : y ∉ tsupport (φ i) := fun h ↦ hyU (hφsub i h)
    exact (notMem_tsupport_iff_eventuallyEq.mp hyT).self_of_nhds
  have hinter : G ∩ ⋂ i ∈ F, {y : Y | φ i y = 0} ∈ ℱ :=
    inter_mem hGF ((Filter.biInter_finset_mem F).mpr hzeroF)
  obtain ⟨y₀, hy₀G, hy₀zero⟩ := Filter.nonempty_of_mem hinter
  have hge1 : 1 ≤ d x₀ y₀ := by
    rw [← hsum1]
    have hle : ∑ i ∈ F, φ i x₀ ≤ ∑ i ∈ F, |φ i x₀ - φ i y₀| := by
      refine Finset.sum_le_sum fun i hiF ↦ ?_
      have hy0 : φ i y₀ = 0 := by simpa using mem_iInter₂.mp hy₀zero i hiF
      rw [hy0, sub_zero, abs_of_nonneg (φ.nonneg i x₀)]
    refine hle.trans ?_
    dsimp only [d]
    rw [finsum_eq_sum_of_support_subset _ (s := F ∪ (hsupp_fin x₀ y₀).toFinset) fun i hi ↦
      Finset.mem_union_right _ ((hsupp_fin x₀ y₀).mem_toFinset.mpr hi)]
    exact Finset.sum_le_sum_of_subset_of_nonneg Finset.subset_union_left
      fun i _ _ ↦ abs_nonneg _
  exact not_lt_of_ge hge1 (hGdiam x₀ hx₀G y₀ hy₀G)

/-! ### Part 2: Every submetrizable Tychonoff space is Dieudonné complete -/

/-- Every metrizable space is complete in its fine uniformity (with topology equal to the given
metrizable topology). -/
theorem completeSpace_fineUniformSpace_of_metrizable (Y : Type*) [t : TopologicalSpace Y]
    [MetrizableSpace Y] :
    (@fineUniformSpace Y t).toTopologicalSpace = t ∧
    @CompleteSpace Y (@fineUniformSpace Y t) := by
  let _ : MetricSpace Y := TopologicalSpace.metrizableSpaceMetric Y
  exact ⟨toTopologicalSpace_fineUniformSpace Y,
    completeSpace_fineUniformSpace_of_paracompact_t2 Y⟩

/-- Every submetrizable Tychonoff space is complete in its fine uniformity. -/
theorem completeSpace_fineUniformSpace_of_submetrizable (X : Type*) [t : TopologicalSpace X]
    [T35Space X] (hsub : SubmetrizableSpace X) : @CompleteSpace X (fineUniformSpace X) := by
  obtain ⟨⟨tM, hle, hmet⟩⟩ := hsub
  have ht_eq : (@fineUniformSpace X t).toTopologicalSpace = t :=
    @toTopologicalSpace_fineUniformSpace X t inferInstance
  obtain ⟨htM_eq, hCompM⟩ := @completeSpace_fineUniformSpace_of_metrizable X tM hmet
  have hT2M : @T2Space X tM := by
    let _ : MetricSpace X := @TopologicalSpace.metrizableSpaceMetric X tM hmet
    infer_instance
  refine @CompleteSpace.mk X (@fineUniformSpace X t) fun {ℱ} hℱ ↦ ?_
  have hid_uc : @UniformContinuous X X (@fineUniformSpace X t) (@fineUniformSpace X tM) id := by
    refine @uniformContinuous_of_continuous_fineUniformSpace X X t (@fineUniformSpace X tM) id ?_
    rw [htM_eq]
    exact continuous_id_of_le hle
  have hℱM : @Cauchy X (@fineUniformSpace X tM) ℱ := by
    have := @Cauchy.map X X (@fineUniformSpace X t) (@fineUniformSpace X tM) ℱ id hℱ hid_uc
    simpa [Filter.map_id] using this
  obtain ⟨x₀, hx₀M⟩ := @CompleteSpace.complete X (@fineUniformSpace X tM) hCompM ℱ hℱM
  rw [htM_eq] at hx₀M
  suffices hclust : @ClusterPt X t x₀ ℱ by
    refine ⟨x₀, ?_⟩
    have hy' : @ClusterPt X (@fineUniformSpace X t).toTopologicalSpace x₀ ℱ := by
      rwa [ht_eq]
    exact @le_nhds_of_cauchy_adhp X (@fineUniformSpace X t) ℱ x₀ hℱ hy'
  by_contra hnot
  change ¬ (@nhds X t x₀ ⊓ ℱ).NeBot at hnot
  rw [not_neBot, Filter.inf_eq_bot_iff] at hnot
  obtain ⟨A, hA, B, hB, hAB⟩ := hnot
  obtain ⟨U, hUA, hUo, hx₀U⟩ := (@mem_nhds_iff X t x₀ A).mp hA
  have hUcF : Uᶜ ∈ ℱ := mem_of_superset hB fun z hz hzU ↦ by
    have : z ∈ A ∩ B := ⟨hUA hzU, hz⟩
    rw [hAB] at this
    exact this
  obtain ⟨h, hh_cont, hh0, hh1⟩ :=
    @CompletelyRegularSpace.completely_regular_isOpen X t inferInstance x₀ U hUo hx₀U
  let tProd : TopologicalSpace (unitInterval × X) := @instTopologicalSpaceProd _ _ inferInstance tM
  have hMetProd : @MetrizableSpace (unitInterval × X) tProd := by
    let _ : MetricSpace X := @TopologicalSpace.metrizableSpaceMetric X tM hmet
    exact inferInstance
  let Ψ : X → unitInterval × X := fun x ↦ (h x, x)
  let Z : Type _ := Set.range Ψ
  let tZ : TopologicalSpace Z := @instTopologicalSpaceSubtype _ (· ∈ Set.range Ψ) tProd
  have hMetZ : @MetrizableSpace Z tZ :=
    @TopologicalSpace.MetrizableSpace.subtype _ tProd hMetProd (Set.range Ψ)
  obtain ⟨htZ_eq, hCompZ⟩ := @completeSpace_fineUniformSpace_of_metrizable Z tZ hMetZ
  let Ψ' : X → Z := Set.rangeFactorization Ψ
  have hΨ_cont : @Continuous X (unitInterval × X) t tProd Ψ :=
    @Continuous.prodMk _ _ _ inferInstance tM t _ _ hh_cont (continuous_id_of_le hle)
  have hΨ'_cont : @Continuous X Z t tZ Ψ' :=
    @Continuous.subtype_mk _ _ tProd t _ _ hΨ_cont _
  have hΨ'_uc : @UniformContinuous X Z (@fineUniformSpace X t) (@fineUniformSpace Z tZ) Ψ' := by
    refine @uniformContinuous_of_continuous_fineUniformSpace X Z t (@fineUniformSpace Z tZ) Ψ' ?_
    rwa [htZ_eq]
  have hℱZ : @Cauchy Z (@fineUniformSpace Z tZ) (Filter.map Ψ' ℱ) :=
    @Cauchy.map X Z (@fineUniformSpace X t) (@fineUniformSpace Z tZ) ℱ Ψ' hℱ hΨ'_uc
  obtain ⟨z₁, hz₁⟩ := @CompleteSpace.complete Z (@fineUniformSpace Z tZ) hCompZ _ hℱZ
  rw [htZ_eq] at hz₁
  obtain ⟨x₁, hx₁eq⟩ := z₁.property
  have hconv_prod : Tendsto Ψ ℱ (@nhds (unitInterval × X) tProd z₁.val) := by
    have hval : @Continuous Z (unitInterval × X) tZ tProd Subtype.val :=
      @continuous_subtypeVal _ tProd (· ∈ Set.range Ψ)
    have := (hval.tendsto z₁).comp hz₁
    simpa [Function.comp_def, Ψ'] using this
  have hconv_fst : Tendsto h ℱ (𝓝 z₁.val.1) := by
    have hfst : @Continuous (unitInterval × X) unitInterval tProd inferInstance Prod.fst :=
      @continuous_fst _ _ inferInstance tM
    exact (hfst.tendsto z₁.val).comp hconv_prod
  have hconv_snd : Tendsto id ℱ (@nhds X tM z₁.val.2) := by
    have hsnd : @Continuous (unitInterval × X) X tProd tM Prod.snd :=
      @continuous_snd _ _ inferInstance tM
    exact (hsnd.tendsto z₁.val).comp hconv_prod
  have : ℱ.NeBot := hℱ.1
  have hx₁_eq_x₀ : x₁ = x₀ := by
    have h1 : Tendsto id ℱ (@nhds X tM x₁) := by
      have : z₁.val.2 = x₁ := congrArg Prod.snd hx₁eq.symm
      rwa [← this]
    let _ := tM
    exact tendsto_nhds_unique h1 hx₀M
  have hh_tendsto_1 : Tendsto h ℱ (𝓝 (1 : unitInterval)) := by
    refine tendsto_nhds_of_eventually_eq ?_
    filter_upwards [hUcF] with x hx
    exact hh1 hx
  have hz1_eq_1 : z₁.val.1 = 1 := tendsto_nhds_unique hconv_fst hh_tendsto_1
  have hz1_eq_hx1 : z₁.val.1 = h x₁ := congrArg Prod.fst hx₁eq.symm
  have h01 : (0 : unitInterval) = 1 := by
    rw [← hh0, ← hx₁_eq_x₀, ← hz1_eq_hx1, hz1_eq_1]
  exact zero_ne_one h01

/-! ### Part 3: Bounded uniformly continuous pseudometric for any entourage -/

/-- For any uniform space `(X, u)` and entourage `E ∈ 𝓤 X`, there exists a bounded uniformly
continuous pseudometric `ρ : X → X → ℝ` with `0 ≤ ρ ≤ 1` such that `ρ x y < 1 → (x, y) ∈ E`. -/
theorem exists_bounded_pseudometric_of_mem_uniformity {X : Type*} [u : UniformSpace X]
    {E : Set (X × X)} (hE : E ∈ 𝓤 X) :
    ∃ ρ : X → X → ℝ,
      (∀ x, ρ x x = 0) ∧
      (∀ x y, ρ x y = ρ y x) ∧
      (∀ x y z, ρ x z ≤ ρ x y + ρ y z) ∧
      (∀ x y, 0 ≤ ρ x y ∧ ρ x y ≤ 1) ∧
      (∀ ε : ℝ, 0 < ε → {p : X × X | ρ p.1 p.2 < ε} ∈ 𝓤 X) ∧
      (∀ x y, ρ x y < 1 → (x, y) ∈ E) := by
  classical
  have hstep : ∀ s : SetRel X X, s ∈ 𝓤 X →
      ∃ t : SetRel X X, t ∈ 𝓤 X ∧ t.IsSymm ∧ t ○ t ⊆ s := fun s hs ↦ by
    obtain ⟨t, htU, htsymm, htt⟩ := comp_symm_mem_uniformity_sets hs
    exact ⟨t, htU, htsymm, htt⟩
  obtain ⟨V₀, hV₀U, hV₀symm, hV₀sub⟩ := comp_symm_mem_uniformity_sets hE
  have hV₀E : (V₀ : Set (X × X)) ⊆ E := fun p hp ↦
    hV₀sub (show p ∈ V₀ ○ V₀ from ⟨p.1, refl_mem_uniformity hV₀U, hp⟩)
  let seq : ℕ → {s : SetRel X X // s ∈ 𝓤 X ∧ s.IsSymm} :=
    Nat.rec ⟨V₀, hV₀U, hV₀symm⟩ fun _ cur ↦
      ⟨(hstep cur.val cur.property.1).choose,
        (hstep cur.val cur.property.1).choose_spec.1,
        (hstep cur.val cur.property.1).choose_spec.2.1⟩
  have hseq_comp : ∀ n : ℕ, (seq (n + 1)).val ○ (seq (n + 1)).val ⊆ (seq n).val := fun n ↦
    (hstep (seq n).val (seq n).property.1).choose_spec.2.2
  have hseq_anti : Antitone (fun n : ℕ ↦ ((seq n).val : Set (X × X))) := by
    refine antitone_nat_of_succ_le fun n p hp ↦
      hseq_comp n (show p ∈ (seq (n + 1)).val ○ (seq (n + 1)).val from
        ⟨p.1, refl_mem_uniformity (seq (n + 1)).property.1, hp⟩)
  have hseq_basis : (⨅ n : ℕ, 𝓟 ((seq n).val : Set (X × X))).HasBasis (fun _ : ℕ ↦ True)
      (fun n ↦ ((seq n).val : Set (X × X))) :=
    Filter.hasBasis_iInf_principal hseq_anti.directed_ge
  let u' : UniformSpace X := UniformSpace.ofCore <| UniformSpace.Core.mk'
    (⨅ n : ℕ, 𝓟 ((seq n).val : Set (X × X)))
    (fun s hs x ↦ by
      obtain ⟨n, -, hn⟩ := hseq_basis.mem_iff.mp hs
      exact hn (refl_mem_uniformity (seq n).property.1))
    (fun s hs ↦ by
      obtain ⟨n, -, hn⟩ := hseq_basis.mem_iff.mp hs
      refine hseq_basis.mem_iff.mpr ⟨n, trivial, fun p hp ↦ hn ?_⟩
      exact (seq n).property.2.symm p.1 p.2 hp)
    (fun s hs ↦ by
      obtain ⟨n, -, hn⟩ := hseq_basis.mem_iff.mp hs
      refine ⟨(seq (n + 1)).val, hseq_basis.mem_iff.mpr ⟨n + 1, trivial, subset_rfl⟩,
        (hseq_comp n).trans hn⟩)
  have hu_le : u ≤ u' :=
    le_iInf fun n ↦ le_principal_iff.mpr (seq n).property.1
  have hcg : (@uniformity X u').IsCountablyGenerated := hseq_basis.isCountablyGenerated
  obtain ⟨I, hIu'⟩ := @UniformSpace.metrizable_uniformity X u' hcg
  have hEu' : E ∈ @uniformity X I.toUniformSpace := by
    rw [hIu']
    exact Filter.mem_iInf_of_mem 0 (mem_principal.mpr hV₀E)
  obtain ⟨δ, hδpos, hδsub⟩ := (@Metric.mem_uniformity_dist X I E).mp hEu'
  let ρ : X → X → ℝ := fun x y ↦ min (@dist X I.toDist x y / δ) 1
  refine ⟨ρ, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · intro x
    simp [ρ]
  · intro x y
    simp [ρ, @dist_comm X I x y]
  · intro x y z
    dsimp only [ρ]
    by_cases h1 : @dist X I.toDist x y / δ ≤ 1
    · by_cases h2 : @dist X I.toDist y z / δ ≤ 1
      · rw [min_eq_left h1, min_eq_left h2]
        refine (min_le_left _ _).trans ?_
        rw [← add_div]
        exact div_le_div_of_nonneg_right (@dist_triangle X I x y z) hδpos.le
      · rw [min_eq_right (le_of_not_ge h2)]
        exact (min_le_right _ _).trans (le_add_of_nonneg_left (le_min
          (div_nonneg (@dist_nonneg X I x y) hδpos.le) zero_le_one))
    · rw [min_eq_right (le_of_not_ge h1)]
      exact (min_le_right _ _).trans (le_add_of_nonneg_right (le_min
        (div_nonneg (@dist_nonneg X I y z) hδpos.le) zero_le_one))
  · intro x y
    exact ⟨le_min (div_nonneg (@dist_nonneg X I x y) hδpos.le) zero_le_one, min_le_right _ _⟩
  · intro ε hε
    have hmemI : {p : X × X | @dist X I.toDist p.1 p.2 < ε * δ} ∈
        @uniformity X I.toUniformSpace :=
      @Metric.dist_mem_uniformity X I (ε * δ) (mul_pos hε hδpos)
    rw [hIu'] at hmemI
    refine mem_of_superset (hu_le hmemI) fun p hp ↦ ?_
    change min (@dist X I.toDist p.1 p.2 / δ) 1 < ε
    exact lt_of_le_of_lt (min_le_left _ _) ((div_lt_iff₀ hδpos).mpr hp)
  · intro x y hlt
    have h1 : @dist X I.toDist x y / δ < 1 := by
      by_contra hge
      push Not at hge
      have hge' : (1 : ℝ) ≤ min (@dist X I.toDist x y / δ) 1 := le_min hge le_rfl
      exact not_lt_of_ge hge' hlt
    exact hδsub ((div_lt_one hδpos).mp h1)

/-! ### Part 4: Locally Dieudonné-complete Hausdorff topological groups -/

/-- Given a continuous bounded pseudometric `ρ ≤ 1` on `closure U` and a Lipschitz bump `χ`
supported inside `W₂` (`closure W₂ ⊆ U`) with `χ = 1` on `closure W₁ ⊆ closure U`, extend `ρ` to a
continuous pseudometric `ρ̃` on `G` dominating `ρ` on `closure W₁`. -/
theorem exists_extended_pseudometric {G : Type*} [TopologicalSpace G]
    {U W₁ W₂ : Set G} (hUo : IsOpen U) (hclosureW₂_sub_U : closure W₂ ⊆ U)
    (hclosureW₁_sub_U : closure W₁ ⊆ closure U) [Nonempty (closure W₁)]
    {d₀ : G → G → ℝ} (hd₀_bnd : ∀ x y, 0 ≤ d₀ x y ∧ d₀ x y ≤ 1)
    (hd₀_cont : ∀ x₀ : G, ∀ ε : ℝ, 0 < ε → {x : G | d₀ x₀ x < ε} ∈ 𝓝 x₀)
    {χ : G → ℝ} (hχ_lip : ∀ x y : G, |χ x - χ y| ≤ d₀ x y)
    (hχ_bnd : ∀ x : G, 0 ≤ χ x ∧ χ x ≤ 1)
    (hχ_one : ∀ x ∈ closure W₁, χ x = 1)
    (hχ_zero : ∀ x, x ∉ W₂ → χ x = 0)
    {u₀ : UniformSpace (closure U)} (hu₀_top : u₀.toTopologicalSpace = instTopologicalSpaceSubtype)
    {ρ : closure U → closure U → ℝ}
    (hρ_self : ∀ a, ρ a a = 0) (hρ_symm : ∀ a b, ρ a b = ρ b a)
    (hρ_tri : ∀ a b c, ρ a c ≤ ρ a b + ρ b c)
    (hρ_bnd : ∀ a b, 0 ≤ ρ a b ∧ ρ a b ≤ 1)
    (hρ_uc : ∀ ε : ℝ, 0 < ε → {p : closure U × closure U | ρ p.1 p.2 < ε} ∈ @uniformity _ u₀) :
    ∃ rhoTilde : G → G → ℝ,
      (∀ x, rhoTilde x x = 0) ∧
      (∀ x y, rhoTilde x y = rhoTilde y x) ∧
      (∀ x y w, rhoTilde x w ≤ rhoTilde x y + rhoTilde y w) ∧
      (∀ x₀ : G, ∀ ε : ℝ, 0 < ε → {x : G | rhoTilde x₀ x < ε} ∈ 𝓝 x₀) ∧
      (∀ a b : closure U, a.val ∈ closure W₁ → b.val ∈ closure W₁ →
        ρ a b ≤ rhoTilde a.val b.val) := by
  classical
  let f : closure W₁ → G → ℝ := fun z x ↦
    if hx : x ∈ closure U then χ x * ρ ⟨x, hx⟩ ⟨z.val, hclosureW₁_sub_U z.property⟩ else 0
  have hf_bnd : ∀ z x, 0 ≤ f z x ∧ f z x ≤ 1 := fun z x ↦ by
    dsimp only [f]
    split_ifs with hx
    · exact ⟨mul_nonneg (hχ_bnd x).1 (hρ_bnd _ _).1,
        (mul_le_of_le_one_left (hρ_bnd _ _).1 (hχ_bnd x).2).trans (hρ_bnd _ _).2⟩
    · exact ⟨le_rfl, zero_le_one⟩
  let rhoTilde : G → G → ℝ := fun x y ↦ ⨆ z : closure W₁, |f z x - f z y|
  have hrhoTilde_bdd : ∀ x y : G,
      BddAbove (range fun z : closure W₁ ↦ |f z x - f z y|) := fun x y ↦
    ⟨1, by
      rintro _ ⟨z, rfl⟩
      rw [abs_le]
      exact ⟨by linarith [(hf_bnd z x).1, (hf_bnd z y).2],
        by linarith [(hf_bnd z x).2, (hf_bnd z y).1]⟩⟩
  refine ⟨rhoTilde, fun x ↦ by simp [rhoTilde], fun x y ↦ by simp only [rhoTilde, abs_sub_comm],
    fun x y w ↦ ciSup_le fun z ↦
      (abs_sub_le (f z x) (f z y) (f z w)).trans
        (add_le_add (le_ciSup (hrhoTilde_bdd x y) z) (le_ciSup (hrhoTilde_bdd y w) z)),
    ?_, ?_⟩
  · intro x₀ ε hε
    by_cases hx₀U : x₀ ∈ U
    · have hρ_nhds : {a : closure U | ρ ⟨x₀, subset_closure hx₀U⟩ a < ε / 2} ∈
          @nhds (closure U) u₀.toTopologicalSpace ⟨x₀, subset_closure hx₀U⟩ := by
        rw [@UniformSpace.nhds_eq_comap_uniformity (closure U) u₀ ⟨x₀, subset_closure hx₀U⟩]
        exact Filter.mem_comap.mpr
          ⟨{p : closure U × closure U | ρ p.1 p.2 < ε / 2}, hρ_uc (ε / 2) (half_pos hε),
            subset_rfl⟩
      rw [hu₀_top, nhds_subtype_eq_comap] at hρ_nhds
      obtain ⟨O, hOnhds, hOsub⟩ := Filter.mem_comap.mp hρ_nhds
      have hnhds_d₀ : {x : G | d₀ x₀ x < ε / 2} ∈ 𝓝 x₀ := hd₀_cont x₀ (ε / 2) (half_pos hε)
      filter_upwards [hUo.mem_nhds hx₀U, hOnhds, hnhds_d₀] with x hxU hxO hxd₀
      have hle : rhoTilde x₀ x ≤
          d₀ x₀ x + ρ ⟨x₀, subset_closure hx₀U⟩ ⟨x, subset_closure hxU⟩ := by
        refine ciSup_le fun z ↦ ?_
        have hx₀cl : x₀ ∈ closure U := subset_closure hx₀U
        have hxcl : x ∈ closure U := subset_closure hxU
        simp only [f, dite_eq_left hx₀cl, dite_eq_left hxcl]
        let z' : closure U := ⟨z.val, hclosureW₁_sub_U z.property⟩
        calc |χ x₀ * ρ ⟨x₀, hx₀cl⟩ z' - χ x * ρ ⟨x, hxcl⟩ z'|
            = |(χ x₀ - χ x) * ρ ⟨x₀, hx₀cl⟩ z' +
                χ x * (ρ ⟨x₀, hx₀cl⟩ z' - ρ ⟨x, hxcl⟩ z')| := by ring_nf
          _ ≤ |(χ x₀ - χ x) * ρ ⟨x₀, hx₀cl⟩ z'| +
                |χ x * (ρ ⟨x₀, hx₀cl⟩ z' - ρ ⟨x, hxcl⟩ z')| := abs_add_le _ _
          _ = |χ x₀ - χ x| * |ρ ⟨x₀, hx₀cl⟩ z'| +
                |χ x| * |ρ ⟨x₀, hx₀cl⟩ z' - ρ ⟨x, hxcl⟩ z'| := by rw [abs_mul, abs_mul]
          _ ≤ d₀ x₀ x * 1 + 1 * ρ ⟨x₀, hx₀cl⟩ ⟨x, hxcl⟩ := by
              refine add_le_add ?_ ?_
              · exact mul_le_mul (hχ_lip x₀ x)
                  (by rw [abs_of_nonneg (hρ_bnd _ _).1]; exact (hρ_bnd _ _).2)
                  (abs_nonneg _) (hd₀_bnd x₀ x).1
              · have hdiff : |ρ ⟨x₀, hx₀cl⟩ z' - ρ ⟨x, hxcl⟩ z'| ≤
                    ρ ⟨x₀, hx₀cl⟩ ⟨x, hxcl⟩ := by
                  rw [abs_sub_le_iff]
                  exact ⟨by linarith [hρ_tri ⟨x₀, hx₀cl⟩ ⟨x, hxcl⟩ z'],
                    by linarith [hρ_tri ⟨x, hxcl⟩ ⟨x₀, hx₀cl⟩ z',
                      hρ_symm ⟨x, hxcl⟩ ⟨x₀, hx₀cl⟩]⟩
                exact mul_le_mul (by rw [abs_of_nonneg (hχ_bnd x).1]; exact (hχ_bnd x).2)
                  hdiff (abs_nonneg _) zero_le_one
          _ = d₀ x₀ x + ρ ⟨x₀, hx₀cl⟩ ⟨x, hxcl⟩ := by ring
      have hρlt : ρ ⟨x₀, subset_closure hx₀U⟩ ⟨x, subset_closure hxU⟩ < ε / 2 :=
        hOsub (show (⟨x, subset_closure hxU⟩ : closure U).val ∈ O from hxO)
      linarith [hle, hxd₀, hρlt]
    · have hx₀_not : x₀ ∉ closure W₂ := fun h ↦ hx₀U (hclosureW₂_sub_U h)
      filter_upwards [isClosed_closure.isOpen_compl.mem_nhds hx₀_not] with x hx
      have h0 : rhoTilde x₀ x = 0 := by
        have hzero : ∀ z : closure W₁, |f z x₀ - f z x| = 0 := fun z ↦ by
          have h1 : f z x₀ = 0 := by
            dsimp only [f]
            split_ifs with h
            · rw [hχ_zero x₀ (fun hw ↦ hx₀_not (subset_closure hw)), zero_mul]
            · rfl
          have h2 : f z x = 0 := by
            dsimp only [f]
            split_ifs with h
            · rw [hχ_zero x (fun hw ↦ hx (subset_closure hw)), zero_mul]
            · rfl
          simp [h1, h2]
        simp [rhoTilde, hzero]
      exact h0.trans_lt hε
  · intro a b haW₁ hbW₁
    have h1 := le_ciSup (hrhoTilde_bdd a.val b.val) ⟨b.val, hbW₁⟩
    have hfa : f ⟨b.val, hbW₁⟩ a.val = ρ a b := by
      dsimp only [f]
      rw [dite_eq_left a.property, hχ_one a.val haW₁, one_mul]
    have hfb : f ⟨b.val, hbW₁⟩ b.val = 0 := by
      dsimp only [f]
      rw [dite_eq_left b.property, hχ_one b.val hbW₁, one_mul, hρ_self]
    rw [hfa, hfb, sub_zero, abs_of_nonneg (hρ_bnd a b).1] at h1
    exact h1

/-- Every topological group admitting an open neighborhood `U` of `1` whose closure is
Dieudonné complete is complete in its fine uniformity. -/
theorem completeSpace_fineUniformSpace_of_locally_dieudonne_group (G : Type*) [Group G]
    [t : TopologicalSpace G] [IsTopologicalGroup G]
    (hloc : ∃ U : Set G, IsOpen U ∧ (1 : G) ∈ U ∧
      ∃ u₀ : UniformSpace (closure U),
        u₀.toTopologicalSpace = instTopologicalSpaceSubtype ∧ @CompleteSpace (closure U) u₀) :
    @CompleteSpace G (fineUniformSpace G) := by
  classical
  let uR : UniformSpace G := IsTopologicalGroup.rightUniformSpace G
  have huR_top : uR.toTopologicalSpace = t := rfl
  have : CompletelyRegularSpace G :=
    CompletelyRegularSpace.of_exists_uniformSpace ⟨uR, huR_top⟩
  have ht_eq : (fineUniformSpace G).toTopologicalSpace = t :=
    toTopologicalSpace_fineUniformSpace G
  obtain ⟨U, hUo, h1U, u₀, hu₀_top, hComp₀⟩ := hloc
  obtain ⟨V₁, hV₁o, h1V₁, hV₁mul⟩ := exists_open_nhds_one_mul_subset (hUo.mem_nhds h1U)
  obtain ⟨V₂, hV₂o, h1V₂, hV₂mul⟩ := exists_open_nhds_one_mul_subset (hV₁o.mem_nhds h1V₁)
  let V : Set G := V₂ ∩ V₂⁻¹
  have hVo : IsOpen V := hV₂o.inter hV₂o.inv
  have h1V : (1 : G) ∈ V := ⟨h1V₂, by simpa using h1V₂⟩
  have hVsymm : ∀ x ∈ V, x⁻¹ ∈ V := fun x hx ↦ ⟨hx.2, by simpa using hx.1⟩
  have hV4U : ∀ a ∈ V, ∀ b ∈ V, ∀ c ∈ V, ∀ d ∈ V, a * b * c * d ∈ U := fun a ha b hb c hc d hd ↦ by
    have hab : a * b ∈ V₁ := hV₂mul (Set.mul_mem_mul ha.1 hb.1)
    have hcd : c * d ∈ V₁ := hV₂mul (Set.mul_mem_mul hc.1 hd.1)
    simpa [mul_assoc] using hV₁mul (Set.mul_mem_mul hab hcd)
  let W₁ : Set G := V
  let W₂ : Set G := {g : G | ∃ a ∈ V, ∃ b ∈ V, ∃ c ∈ V, g = a * b * c}
  have hclosureW₁_sub : closure W₁ ⊆ {g : G | ∃ a ∈ V, ∃ b ∈ V, g = a * b} := by
    intro x hx
    have hnhds : (fun y : G ↦ y * x⁻¹) ⁻¹' V ∈ 𝓝 x :=
      (continuous_mul_const x⁻¹).continuousAt.preimage_mem_nhds (by simpa using hVo.mem_nhds h1V)
    obtain ⟨w, hwV, hwW₁⟩ := mem_closure_iff_nhds.mp hx _ hnhds
    refine ⟨(w * x⁻¹)⁻¹, hVsymm _ hwV, w, hwW₁, ?_⟩
    group
  have hV_closureW₁_sub_W₂ : ∀ v ∈ V, ∀ w ∈ closure W₁, v * w ∈ W₂ := by
    intro v hv w hw
    obtain ⟨a, ha, b, hb, rfl⟩ := hclosureW₁_sub hw
    exact ⟨v, hv, a, ha, b, hb, by group⟩
  have hclosureW₂_sub_U : closure W₂ ⊆ U := by
    intro x hx
    have hnhds : (fun y : G ↦ y * x⁻¹) ⁻¹' V ∈ 𝓝 x :=
      (continuous_mul_const x⁻¹).continuousAt.preimage_mem_nhds (by simpa using hVo.mem_nhds h1V)
    obtain ⟨w, hwV, a, ha, b, hb, c, hc, rfl⟩ := mem_closure_iff_nhds.mp hx _ hnhds
    have hEq : x = (a * b * c * x⁻¹)⁻¹ * a * b * c := by group
    rw [hEq]
    exact hV4U _ (hVsymm _ hwV) a ha b hb c hc
  have hclosureW₁_sub_U : closure W₁ ⊆ closure U := by
    have hsub : W₁ ⊆ U := fun w hw ↦
      hclosureW₂_sub_U (subset_closure ⟨1, h1V, 1, h1V, w, hw, by group⟩)
    exact closure_mono hsub
  have hE_uR : {p : G × G | p.2 * p.1⁻¹ ∈ V} ∈ @uniformity G uR := by
    change {p : G × G | p.2 * p.1⁻¹ ∈ V} ∈ Filter.comap (fun p : G × G ↦ p.2 * p.1⁻¹) (𝓝 1)
    exact Filter.mem_comap.mpr ⟨V, hVo.mem_nhds h1V, subset_rfl⟩
  obtain ⟨d₀, hd₀_self, hd₀_symm, hd₀_tri, hd₀_bnd, hd₀_uc, hd₀_sep⟩ :=
    @exists_bounded_pseudometric_of_mem_uniformity G uR _ hE_uR
  have hd₀_cont : ∀ x₀ : G, ∀ ε : ℝ, 0 < ε → {x : G | d₀ x₀ x < ε} ∈ 𝓝 x₀ := by
    intro x₀ ε hε
    change {x : G | d₀ x₀ x < ε} ∈ @nhds G uR.toTopologicalSpace x₀
    rw [@UniformSpace.nhds_eq_comap_uniformity G uR x₀]
    exact Filter.mem_comap.mpr ⟨{p : G × G | d₀ p.1 p.2 < ε}, hd₀_uc ε hε, subset_rfl⟩
  have h1W₁ : (1 : G) ∈ closure W₁ := subset_closure h1V
  have : Nonempty (closure W₁) := ⟨⟨1, h1W₁⟩⟩
  let χ : G → ℝ := fun x ↦ max 0 (1 - ⨅ w : closure W₁, d₀ w.val x)
  have hχ_bdd : ∀ x : G, BddBelow (range fun w : closure W₁ ↦ d₀ w.val x) := fun x ↦
    ⟨0, by rintro _ ⟨w, rfl⟩; exact (hd₀_bnd w.val x).1⟩
  have hχ_lip : ∀ x y : G, |χ x - χ y| ≤ d₀ x y := fun x y ↦ by
    have hinf : |(⨅ w : closure W₁, d₀ w.val x) - (⨅ w : closure W₁, d₀ w.val y)| ≤ d₀ x y := by
      rw [abs_sub_le_iff]
      constructor
      · rw [sub_le_iff_le_add]
        have h1 : (⨅ w : closure W₁, d₀ w.val x) - d₀ x y ≤ ⨅ w : closure W₁, d₀ w.val y := by
          refine le_ciInf fun w ↦ ?_
          have h2 : ⨅ w' : closure W₁, d₀ w'.val x ≤ d₀ w.val x := ciInf_le (hχ_bdd x) w
          have h3 : d₀ w.val x ≤ d₀ w.val y + d₀ y x := hd₀_tri w.val y x
          rw [hd₀_symm y x] at h3
          linarith
        linarith
      · rw [sub_le_iff_le_add]
        have h1 : (⨅ w : closure W₁, d₀ w.val y) - d₀ x y ≤ ⨅ w : closure W₁, d₀ w.val x := by
          refine le_ciInf fun w ↦ ?_
          have h2 : ⨅ w' : closure W₁, d₀ w'.val y ≤ d₀ w.val y := ciInf_le (hχ_bdd y) w
          have h3 : d₀ w.val y ≤ d₀ w.val x + d₀ x y := hd₀_tri w.val x y
          linarith
        linarith
    dsimp only [χ]
    calc |max 0 (1 - ⨅ w : closure W₁, d₀ w.val x) - max 0 (1 - ⨅ w : closure W₁, d₀ w.val y)|
        = |max (1 - ⨅ w : closure W₁, d₀ w.val x) 0 - max (1 - ⨅ w : closure W₁, d₀ w.val y) 0| :=
          by rw [max_comm 0, max_comm 0]
      _ ≤ |(1 - ⨅ w : closure W₁, d₀ w.val x) - (1 - ⨅ w : closure W₁, d₀ w.val y)| :=
          abs_max_sub_max_le_abs _ _ _
      _ = |(⨅ w : closure W₁, d₀ w.val y) - (⨅ w : closure W₁, d₀ w.val x)| := by ring_nf
      _ = |(⨅ w : closure W₁, d₀ w.val x) - (⨅ w : closure W₁, d₀ w.val y)| := abs_sub_comm _ _
      _ ≤ d₀ x y := hinf
  have hχ_bnd : ∀ x : G, 0 ≤ χ x ∧ χ x ≤ 1 := fun x ↦ by
    refine ⟨le_max_left _ _, max_le zero_le_one ?_⟩
    have hnn : 0 ≤ ⨅ w : closure W₁, d₀ w.val x := le_ciInf fun w ↦ (hd₀_bnd w.val x).1
    linarith
  have hχ_one : ∀ x ∈ closure W₁, χ x = 1 := fun x hx ↦ by
    have hle : ⨅ w : closure W₁, d₀ w.val x ≤ 0 := by
      calc ⨅ w : closure W₁, d₀ w.val x ≤ d₀ x x := ciInf_le (hχ_bdd x) ⟨x, hx⟩
        _ = 0 := hd₀_self x
    have hge : 0 ≤ ⨅ w : closure W₁, d₀ w.val x := le_ciInf fun w ↦ (hd₀_bnd w.val x).1
    have h0 : ⨅ w : closure W₁, d₀ w.val x = 0 := le_antisymm hle hge
    simp [χ, h0]
  have hχ_zero : ∀ x, x ∉ W₂ → χ x = 0 := fun x hx ↦ by
    have hge : 1 ≤ ⨅ w : closure W₁, d₀ w.val x := by
      refine le_ciInf fun w ↦ ?_
      by_contra hlt
      push Not at hlt
      have hmemV : x * w.val⁻¹ ∈ V := hd₀_sep w.val x hlt
      have : x ∈ W₂ := by
        have := hV_closureW₁_sub_W₂ (x * w.val⁻¹) hmemV w.val w.property
        simpa [mul_assoc] using this
      exact hx this
    dsimp only [χ]
    exact max_eq_left (by linarith)
  refine @CompleteSpace.mk G (fineUniformSpace G) fun {ℱ} hℱ ↦ ?_
  have hℱR : @Cauchy G uR ℱ := ⟨hℱ.1, hℱ.2.trans (fineUniformSpace_le huR_top.ge)⟩
  have hprodV : {p : G × G | p.2 * p.1⁻¹ ∈ V} ∈ ℱ ×ˢ ℱ := hℱR.2 hE_uR
  obtain ⟨A, hAF, hAA⟩ := mem_prod_self_iff.mp hprodV
  have : ℱ.NeBot := hℱ.1
  obtain ⟨g₀, hg₀A⟩ := Filter.nonempty_of_mem hAF
  let 𝒢 : Filter G := Filter.map (· * g₀⁻¹) ℱ
  have h𝒢_cauchy : @Cauchy G (fineUniformSpace G) 𝒢 :=
    @Cauchy.map G G (fineUniformSpace G) (fineUniformSpace G) ℱ (· * g₀⁻¹) hℱ
      (uniformContinuous_of_continuous_fineUniformSpace (uY := fineUniformSpace G)
        (by rw [ht_eq]; exact continuous_mul_const g₀⁻¹))
  have hW₁G : closure W₁ ∈ 𝒢 := by
    rw [Filter.mem_map]
    refine mem_of_superset hAF fun x hxA ↦ subset_closure (hAA (mk_mem_prod hg₀A hxA))
  have hUG : closure U ∈ 𝒢 := mem_of_superset hW₁G hclosureW₁_sub_U
  let 𝒢₀ : Filter (closure U) := Filter.comap Subtype.val 𝒢
  have h𝒢₀_neBot : 𝒢₀.NeBot := Filter.comap_neBot fun s hs ↦ by
    have : 𝒢.NeBot := h𝒢_cauchy.1
    obtain ⟨x, hxS, hxU⟩ := Filter.nonempty_of_mem (inter_mem hs hUG)
    exact ⟨⟨x, hxU⟩, hxS⟩
  have h𝒢₀_cauchy : @Cauchy (closure U) u₀ 𝒢₀ := by
    refine ⟨h𝒢₀_neBot, ?_⟩
    intro E hE
    obtain ⟨ρ, hρ_self, hρ_symm, hρ_tri, hρ_bnd, hρ_uc, hρ_sep⟩ :=
      @exists_bounded_pseudometric_of_mem_uniformity (closure U) u₀ E hE
    obtain ⟨rhoTilde, hr_self, hr_symm, hr_tri, hr_cont, hr_dom⟩ :=
      exists_extended_pseudometric hUo hclosureW₂_sub_U hclosureW₁_sub_U hd₀_bnd hd₀_cont
        hχ_lip hχ_bnd hχ_one hχ_zero hu₀_top hρ_self hρ_symm hρ_tri hρ_bnd hρ_uc
    obtain ⟨B, hBG, hBdiam⟩ := exists_mem_diameter_lt_of_cauchy_fine h𝒢_cauchy rhoTilde
      hr_self hr_symm hr_tri hr_cont one_pos
    let B' : Set (closure U) := Subtype.val ⁻¹' (B ∩ closure W₁)
    have hB'mem : B' ∈ 𝒢₀ := Filter.preimage_mem_comap (inter_mem hBG hW₁G)
    refine Filter.mem_of_superset (Filter.prod_mem_prod hB'mem hB'mem) ?_
    rintro ⟨a, b⟩ ⟨⟨haB, haW₁⟩, ⟨hbB, hbW₁⟩⟩
    exact hρ_sep a b (lt_of_le_of_lt (hr_dom a b haW₁ hbW₁) (hBdiam a.val haB b.val hbB))
  obtain ⟨x₀, hx₀⟩ := @CompleteSpace.complete (closure U) u₀ hComp₀ 𝒢₀ h𝒢₀_cauchy
  rw [hu₀_top] at hx₀
  have h𝒢_conv : 𝒢 ≤ 𝓝 x₀.val := by
    have hval := continuous_subtypeVal.tendsto x₀
    have hmap : Filter.map Subtype.val 𝒢₀ = 𝒢 :=
      Filter.map_comap_of_mem (by simpa [Subtype.range_val] using hUG)
    rw [← hmap]
    exact hval.comp hx₀
  refine ⟨x₀.val * g₀, ?_⟩
  rw [ht_eq]
  have hmul := (continuous_mul_const g₀).tendsto x₀.val
  have hcomp : Tendsto ((· * g₀) ∘ (· * g₀⁻¹)) ℱ (𝓝 (x₀.val * g₀)) := hmul.comp h𝒢_conv
  have hfeq : ((· * g₀) ∘ (· * g₀⁻¹) : G → G) = id := by
    ext x; simp
  rwa [hfeq] at hcomp

end TopologyByExample.OpenProblems.Solutions.DieudonneComplete

end
end _Consolidated_015

-- Source: DowkerAlephTwo/Combinatorics.lean
section _Consolidated_016

/-!
# Thin compatibility shim re-exporting `TopologyByExample.Theorems.DowkerAlephTwo.Combinatorics`
-/

end _Consolidated_016

-- Source: DowkerAlephTwo/Ordinals.lean
section _Consolidated_017

/-!
# Thin compatibility shim re-exporting `TopologyByExample.Theorems.DowkerAlephTwo.Ordinals`
-/

end _Consolidated_017

-- Source: DowkerAlephTwo/Space.lean
section _Consolidated_018

/-!
# Thin compatibility shim re-exporting `TopologyByExample.Theorems.DowkerAlephTwo.Space`
-/

end _Consolidated_018

-- Source: DowkerAlephTwo/Topology.lean
section _Consolidated_019

/-!
# Thin compatibility shim re-exporting `TopologyByExample.Theorems.DowkerAlephTwo.Topology`
-/

end _Consolidated_019

-- Source: FilippovPlane/Basic.lean
section _Consolidated_020

/-!
# The full Filippov resolution of the plane

Every point of the complex plane is replaced by its circle of approach
directions. In the ambient product the equation for a direction is imposed at
every coordinate off its center, while at its center it imposes no restriction.
The projection is proper and its fibers are connected circles.

This file was written by Codex (OpenAI's AI model) working under the direction
of Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Filter Set Topology

namespace TopologyByExample.FilippovPlane

open FilippovDiskConstructions (S1 norm_mul_unitDir oneS1 pathConnectedSpace_S1
  unitDir unitDir_eq_of_eq)

/-- The equations defining the resolution as a subset of a product. -/
def carrier : Set (ℂ × (ℂ → S1)) :=
  {p | ∀ a : ℂ, (‖p.1 - a‖ : ℂ) * (p.2 a : ℂ) = p.1 - a}

/-- The plane with every point replaced by a circle of approach directions. -/
abbrev Space := carrier

/-- The resolution is a closed subspace of the plane times the product of circles. -/
theorem isClosed_carrier : IsClosed carrier := by
  have heq : carrier = ⋂ a : ℂ, {p : ℂ × (ℂ → S1) |
      (‖p.1 - a‖ : ℂ) * (p.2 a : ℂ) = p.1 - a} := by
    ext p
    simp [carrier]
  rw [heq]
  refine isClosed_iInter fun a ↦ isClosed_eq ?_ (continuous_fst.sub continuous_const)
  exact (Complex.continuous_ofReal.comp (continuous_fst.sub continuous_const).norm).mul
    (continuous_subtypeVal.comp ((continuous_apply a).comp continuous_snd))

/-- The point of the plane over which a resolution point lies. -/
def projection (p : Space) : ℂ := p.val.1

/-- The direction coordinate associated to the center `a`. -/
def direction (a : ℂ) (p : Space) : S1 := p.val.2 a

/-- The projection to the plane is continuous. -/
theorem continuous_projection : Continuous projection :=
  continuous_fst.comp continuous_subtypeVal

/-- Each direction coordinate is continuous. -/
theorem continuous_direction (a : ℂ) : Continuous (direction a) :=
  (continuous_apply a).comp (continuous_snd.comp continuous_subtypeVal)

/-- Away from its center, a direction coordinate is prescribed by the base point. -/
theorem direction_eq_unitDir (p : Space) (a : ℂ) (h : projection p ≠ a) :
    direction a p = unitDir a (projection p) h :=
  unitDir_eq_of_eq h (p.property a)

/-- The direction is the normalized displacement from the center off its fiber. -/
theorem coe_direction_eq_div_norm (p : Space) (a : ℂ) (h : projection p ≠ a) :
    (direction a p : ℂ) = (projection p - a) / (‖projection p - a‖ : ℂ) := by
  rw [direction_eq_unitDir p a h]
  rfl

/-- Lift a point of the plane with a specified direction at its own coordinate. -/
def lift (z : ℂ) (u : S1) : Space := by
  classical
  refine ⟨(z, fun a ↦ if h : z = a then u else unitDir a z h), fun a ↦ ?_⟩
  change (‖z - a‖ : ℂ) * ((if h : z = a then u else unitDir a z h : S1) : ℂ) = z - a
  split
  · rename_i h
    subst a
    simp only [sub_self, norm_zero, Complex.ofReal_zero, zero_mul]
  · exact norm_mul_unitDir a z _

@[simp] theorem projection_lift (z : ℂ) (u : S1) : projection (lift z u) = z := rfl

@[simp] theorem direction_lift (z : ℂ) (u : S1) : direction z (lift z u) = u := by
  classical
  simp [direction, lift]

/-- Each fiber is parametrized continuously by its direction at the center. -/
theorem continuous_lift (z : ℂ) : Continuous (lift z) := by
  classical
  refine Continuous.subtype_mk (continuous_const.prodMk (continuous_pi fun a ↦ ?_)) _
  change Continuous (fun u : S1 ↦ if h : z = a then u else unitDir a z h)
  by_cases h : z = a
  · subst a
    have heq : (fun u : S1 ↦ if h : z = z then u else unitDir z z h) = id := by
      funext u
      simp
    rw [heq]
    exact continuous_id
  · simpa [h] using (continuous_const : Continuous (fun _ : S1 ↦ unitDir a z h))

private theorem eq_lift (p : Space) : p = lift (projection p) (direction (projection p) p) := by
  apply Subtype.ext
  refine Prod.ext rfl (funext fun a ↦ ?_)
  by_cases h : projection p = a
  · subst a
    exact (direction_lift _ _).symm
  · change direction a p = direction a (lift (projection p) (direction (projection p) p))
    rw [direction_eq_unitDir p a h, direction_eq_unitDir _ a (by simpa using h)]
    rfl

/-- There is a lift of every point of the plane. -/
theorem projection_surjective : Function.Surjective projection := fun z ↦ ⟨lift z oneS1, rfl⟩

/-- Projection from the resolved plane is proper. -/
theorem isProperMap_projection : IsProperMap projection :=
  isProperMap_fst_of_compactSpace.comp isClosed_carrier.isClosedEmbedding_subtypeVal.isProperMap

instance : LocallyCompactSpace Space := isClosed_carrier.locallyCompactSpace

instance : SigmaCompactSpace Space := isClosed_carrier.sigmaCompactSpace

/-- Each fiber of the projection is preconnected. -/
theorem connectedFibers_projection : HasConnectedFibers projection := by
  intro a
  have heq : projection ⁻¹' {a} = range (lift a) := by
    ext p
    constructor
    · intro hp
      have hp' : projection p = a := hp
      exact ⟨direction a p, by simpa only [hp'] using (eq_lift p).symm⟩
    · rintro ⟨u, rfl⟩
      rfl
  rw [heq]
  let : PathConnectedSpace S1 := pathConnectedSpace_S1
  exact isPreconnected_range (continuous_lift a)

/-- Every preconnected planar set has preconnected full preimage. -/
theorem isPreconnected_preimage_projection {S : Set ℂ} (hS : IsPreconnected S) :
    IsPreconnected (projection ⁻¹' S) :=
  isPreconnected_preimage_of_connectedFibers isProperMap_projection.isClosedMap
    connectedFibers_projection hS (by rw [projection_surjective.range_eq]; exact subset_univ _)

instance : ConnectedSpace Space where
  toNonempty := ⟨lift 0 oneS1⟩
  isPreconnected_univ := by
    have h : IsPreconnected (projection ⁻¹' (univ : Set ℂ)) :=
      isPreconnected_preimage_projection isPreconnected_univ
    simpa using h

end TopologyByExample.FilippovPlane

end
end _Consolidated_020

-- Source: FilippovPlane/ProjectedPaths.lean
section _Consolidated_021

/-!
# Countable images of maps with continuous approach directions

Suppose the direction of approach to each point of a planar image extends continuously
across its preimage. Near each parameter, one of the four signed Cartesian coordinates
has a strict minimum at the projected point. A countable basis bounds the number of
such distinct minimizers.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

public section
open Set Filter Topology TopologicalSpace

namespace TopologyByExample.FilippovPlane

private theorem countable_range_of_local_minima {T Y ι : Type*} [TopologicalSpace T]
    [SecondCountableTopology T] [Countable ι] (f : T → Y) (g : ι → Y → ℝ)
    (hm : ∀ t, ∃ i, ∀ᶠ u in 𝓝 t, f u ≠ f t → g i (f t) < g i (f u)) :
    (range f).Countable := by
  classical
  obtain ⟨B, hB⟩ := exists_seq_basis T
  have chooseMin (z : range f) : ∃ (i : ι) (n : ℕ),
      z.val ∈ f '' B n ∧ ∀ w ∈ f '' B n, w ≠ z.val → g i z.val < g i w := by
    obtain ⟨t, ht⟩ := z.property
    obtain ⟨i, hi⟩ := hm t
    obtain ⟨U, ⟨n, rfl⟩, htU, hU⟩ := hB.mem_nhds_iff.mp hi
    refine ⟨i, n, ⟨t, htU, ht⟩, ?_⟩
    rintro _ ⟨u, hu, rfl⟩
    simpa only [← ht, mem_ofPred_eq] using hU hu
  choose i n hmem hmin using chooseMin
  apply Set.countable_coe_iff.mp
  apply (show Function.Injective (fun z : range f ↦ (i z, n z)) from ?_).countable
  intro z w he
  have hi := congrArg Prod.fst he
  have hn := congrArg Prod.snd he
  change i z = i w at hi
  change n z = n w at hn
  apply Subtype.ext
  by_contra h
  have h₁ := hmin z w.val (hn.symm ▸ hmem w) (Ne.symm h)
  have h₂ := hmin w z.val (hn ▸ hmem z) h
  rw [hi] at h₁
  exact (lt_asymm h₁ h₂)

private noncomputable def axes : Fin 4 → ℂ →L[ℝ] ℝ :=
  ![Complex.reCLM, -Complex.reCLM, Complex.imCLM, -Complex.imCLM]

private theorem exists_positive_axis (d : Circle) : ∃ i, 0 < axes i d := by
  by_contra! h
  have h₀ := h 0
  have h₁ := h 1
  have h₂ := h 2
  have h₃ := h 3
  change (d : ℂ).re ≤ 0 at h₀
  change -(d : ℂ).re ≤ 0 at h₁
  change (d : ℂ).im ≤ 0 at h₂
  change -(d : ℂ).im ≤ 0 at h₃
  have hd : (d : ℂ) = 0 := Complex.ext (by simp; linarith) (by simp; linarith)
  exact d.coe_ne_zero hd

/-- A planar image of a second-countable space is countable if every direction map extends
continuously to parameters projecting onto its centre. -/
theorem countable_range_of_approach_directions {T : Type*} [TopologicalSpace T]
    [SecondCountableTopology T] (f : T → ℂ) (d : ℂ → T → Circle)
    (hc : ∀ a, Continuous (d a))
    (hd : ∀ a t, f t ≠ a → (d a t : ℂ) = (f t - a) / (‖f t - a‖ : ℂ)) :
    (range f).Countable := by
  apply countable_range_of_local_minima (g := fun i z ↦ axes i z)
  intro t
  obtain ⟨i, hi⟩ := exists_positive_axis (d (f t) t)
  refine ⟨i, ?_⟩
  have hc' := (axes i).continuous.comp (continuous_subtypeVal.comp (hc (f t)))
  filter_upwards [(hc'.tendsto t).eventually (Ioi_mem_nhds hi)] with u hu
  intro hn
  have hp := norm_pos_iff.mpr (sub_ne_zero.mpr hn)
  have he : f u - f t = ‖f u - f t‖ • (d (f t) u : ℂ) := by
    rw [hd _ _ hn, Complex.real_smul]
    field_simp [Complex.ofReal_ne_zero.mpr hp.ne']
  have hv := congrArg (axes i) he
  rw [map_sub, map_smul, smul_eq_mul] at hv
  exact sub_pos.mp (hv.symm ▸ mul_pos hp hu)

end TopologyByExample.FilippovPlane

end
end _Consolidated_021

-- Source: IngramStar.lean
section _Consolidated_022

/-!
# The star obstruction for combinatorial n-od covers

In the initial marked star of Hoehn and Maldonado-Garcia, *Combinatorial n-od covers
of graphs*, Lemma 7.4, distinct endpoints have different leg labels. An admissible cover
must send them to distinct neighbors of the image of the hub.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Function
namespace TopologyByExample.OpenProblems.Solutions.IngramStar

/-- The hub and the vertices at successive positive distances along each ray. -/
abbrev Vertex (n : ℕ) := Option (Fin n × ℕ)

/-- Edges of the combinatorial n-od with infinitely subdivided rays. -/
def Adj {n : ℕ} : Vertex n → Vertex n → Prop
  | none, none => False
  | none, some (_, k) | some (_, k), none => k = 0
  | some (i, k), some (j, l) => i = j ∧ (k + 1 = l ∨ l + 1 = k)

/-- Enumerate the neighbors with possible repetitions at vertices of degree two. -/
private def neighbor {n : ℕ} (v : Vertex n) (a : Fin n) : Vertex n :=
  match v with
  | none => some (a, 0)
  | some (j, k) =>
    if a.val = 0 then some (j, k + 1) else
      match k with
      | 0 => none
      | k + 1 => some (j, k)

private theorem exists_neighbor {n : ℕ} (hn : 2 ≤ n) (v w : Vertex n) (hw : Adj v w) :
    ∃ a, neighbor v a = w := by
  cases v with
  | none =>
    cases w with
    | none => exact False.elim hw
    | some w =>
      obtain ⟨i, l⟩ := w
      exact ⟨i, by simpa [neighbor] using (show 0 = l from hw.symm)⟩
  | some v =>
    obtain ⟨j, k⟩ := v
    cases w with
    | none =>
      have hk : k = 0 := hw
      exact ⟨⟨1, by omega⟩, by simp [neighbor, hk]⟩
    | some w =>
      obtain ⟨i, l⟩ := w
      obtain ⟨rfl, h | h⟩ := hw
      · exact ⟨⟨0, by omega⟩, by simp [neighbor, h]⟩
      · exact ⟨⟨1, by omega⟩, by simp [neighbor, ← h]⟩

/-- The differently marked endpoints of an (n + 1)-star cannot all map to distinct neighbors
of the image of its hub in the n-od. This is the initial obstruction in Lemma 7.4. -/
theorem no_star_cover {n : ℕ} (hn : 2 ≤ n) (hub : Vertex n) (ends : Fin (n + 1) → Vertex n)
    (edges : ∀ i, Adj hub (ends i)) : ¬ Injective ends := by
  classical
  intro hinj
  choose slot h using fun i ↦ exists_neighbor hn hub (ends i) (edges i)
  have hi : Injective slot := fun i j he ↦ hinj ((h i).symm.trans ((congrArg _ he).trans (h j)))
  have hcard := Fintype.card_le_of_injective _ hi
  simp at hcard

end TopologyByExample.OpenProblems.Solutions.IngramStar

end
end _Consolidated_022

-- Source: InitialSegmentCantor/Facts.lean
section _Consolidated_023

/-!
# Facts about the countable ordinals in the Cantor set, refined by initial segments

This file gives the space `TopologyByExample.OmegaOneInitialCantor` and the five facts about it
that the catalogue applications use, under fixed names:

* `Space`: the space, a type in `Type`; its topology is the instance on `OmegaOneInitialCantor`.
* `has_submetrizable`, `has_totallySeparated`, `has_hereditarilySeparable`: it is submetrizable,
  totally separated and hereditarily separable.
* `no_lindelof`, `no_metacompact`: it is neither Lindelöf nor metacompact.

The mathematics is in `TopologyByExample.Spaces.OmegaOneInitialCantor`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.InitialSegmentCantor.InitialFacts

/-- The countable ordinals with the topology generated by a copy of the subspace topology of the
Cantor set and the initial segments. The topology is the instance on `OmegaOneInitialCantor`. -/
abbrev Space : Type := OmegaOneInitialCantor

/-- The space refines a metrizable topology, the one pulled back from the Cantor set. -/
theorem has_submetrizable : SubmetrizableSpace Space := inferInstance

/-- Distinct points are separated by a clopen set pulled back from the Cantor set. -/
theorem has_totallySeparated : TotallySeparatedSpace Space := inferInstance

/-- Every subspace is separable. -/
theorem has_hereditarilySeparable : HereditarilySeparableSpace Space := inferInstance

/-- The countable initial segments form an open cover with no countable subcover. -/
theorem no_lindelof : ¬(LindelofSpace Space) := OmegaOneInitialCantor.not_lindelofSpace

/-- A separable metacompact space is Lindelöf, and this space is separable and not Lindelöf. -/
theorem no_metacompact : ¬(MetacompactSpace Space) := OmegaOneInitialCantor.not_metacompactSpace

end TopologyByExample.OpenProblems.Solutions.InitialSegmentCantor.InitialFacts

end
end _Consolidated_023

-- Source: IsometryGroups/LpPerm.lean
section _Consolidated_024

/-!
# Coordinate permutations of `ℓ^p` spaces

For a normed space `E` over a normed field `𝕜`, an index type `α`, an exponent `p` with
`1 ≤ p`, and a permutation `σ` of `α`, the map `v ↦ v ∘ σ` is a linear isometric equivalence
of `lp (fun _ : α => E) p` (`lpPerm`). It sends `lp.single p i a` to `lp.single p (σ.symm i) a`.

For `p ≠ ∞`, the coordinate transpositions `Equiv.swap i j` converge pointwise to the identity
as `i` and `j` both tend to infinity (`tendsto_lpPerm_swap`): approximate a vector by a finitely
supported one, which is fixed by every transposition of coordinates outside its support.

We also record that distinct basis vectors `lp.single p i a`, `lp.single p j b` are at distance
at least `‖a‖`. These are standard facts.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.IsometryGroups

variable {𝕜 : Type*} [NormedField 𝕜] {E : Type*} [NormedAddCommGroup E] [NormedSpace 𝕜 E]
  {α : Type*} {p : ENNReal}

/-- Precomposition with a permutation preserves membership in `ℓ^p`. -/
theorem memℓp_comp_perm {f : α → E} (hf : Memℓp f p) (σ : Equiv.Perm α) :
    Memℓp (fun i => f (σ i)) p := by
  rcases p.trichotomy with rfl | rfl | hp
  · rw [memℓp_zero_iff] at hf ⊢
    exact hf.preimage σ.injective.injOn
  · rw [memℓp_infty_iff] at hf ⊢
    rwa [show (Set.range fun i => ‖f (σ i)‖) = Set.range fun i => ‖f i‖ from
      σ.surjective.range_comp (fun i => ‖f i‖)]
  · rw [memℓp_gen_iff hp] at hf ⊢
    exact (σ.summable_iff (f := fun i => ‖f i‖ ^ p.toReal)).2 hf

variable [Fact (1 ≤ p)]

/-- Precomposition with a permutation preserves the `ℓ^p` norm. -/
theorem norm_comp_perm (f : lp (fun _ : α => E) p) (σ : Equiv.Perm α)
    (g : lp (fun _ : α => E) p) (hg : ∀ i, g i = f (σ i)) : ‖g‖ = ‖f‖ := by
  have hg' : (g : α → E) = fun i => f (σ i) := funext hg
  rcases p.trichotomy with rfl | rfl | hp
  · exact absurd (Fact.out : (1 : ENNReal) ≤ 0) (by norm_num)
  · rw [lp.norm_eq_ciSup, lp.norm_eq_ciSup, hg']
    exact σ.iSup_comp (g := fun i => ‖f i‖)
  · rw [lp.norm_eq_tsum_rpow hp, lp.norm_eq_tsum_rpow hp, hg']
    congr 1
    exact σ.tsum_eq (fun i => ‖f i‖ ^ p.toReal)

/-- The map `v ↦ v ∘ σ` on `ℓ^p`, as a function. -/
def lpPermFun (σ : Equiv.Perm α) (v : lp (fun _ : α => E) p) : lp (fun _ : α => E) p :=
  ⟨fun i => v (σ i), memℓp_comp_perm (lp.memℓp v) σ⟩

/-- The coordinate permutation `v ↦ v ∘ σ` of `ℓ^p`, a linear isometric equivalence. -/
def lpPerm (σ : Equiv.Perm α) : lp (fun _ : α => E) p ≃ₗᵢ[𝕜] lp (fun _ : α => E) p where
  toFun := lpPermFun σ
  invFun := lpPermFun σ.symm
  map_add' _ _ := lp.ext rfl
  map_smul' _ _ := lp.ext rfl
  left_inv v := lp.ext <| funext fun i => by simp [lpPermFun]
  right_inv v := lp.ext <| funext fun i => by simp [lpPermFun]
  norm_map' v := norm_comp_perm v σ _ fun _ => rfl

/-- Evaluation of a coordinate permutation. -/
@[simp] theorem lpPerm_apply (σ : Equiv.Perm α) (v : lp (fun _ : α => E) p) (i : α) :
    (lpPerm (𝕜 := 𝕜) σ v) i = v (σ i) := rfl

/-- A coordinate permutation sends the basis vector at `i` to the basis vector at `σ⁻¹ i`. -/
theorem lpPerm_single [DecidableEq α] (σ : Equiv.Perm α) (i : α) (a : E) :
    lpPerm (𝕜 := 𝕜) σ (lp.single p i a) = lp.single p (σ.symm i) a := by
  ext k
  simp only [lpPerm_apply, lp.single_apply, Pi.single_apply]
  congr 1
  exact propext σ.eq_symm_apply.symm

/-- A transposition of two coordinates other than `k` fixes the basis vector at `k`. -/
theorem lpPerm_swap_single_of_ne [DecidableEq α] {i j k : α} (hi : k ≠ i) (hj : k ≠ j)
    (a : E) : lpPerm (𝕜 := 𝕜) (Equiv.swap i j) (lp.single p k a) = lp.single p k a := by
  rw [lpPerm_single, Equiv.symm_swap, Equiv.swap_apply_of_ne_of_ne hi hj]

/-- A transposition of coordinates `i` and `j` moves the basis vector at `j` to `i`. -/
theorem lpPerm_swap_single_right [DecidableEq α] (i j : α) (a : E) :
    lpPerm (𝕜 := 𝕜) (Equiv.swap i j) (lp.single p j a) = lp.single p i a := by
  rw [lpPerm_single, Equiv.symm_swap, Equiv.swap_apply_right]

/-- If a permutation fixes `u`, it moves `v` by at most `2 ‖v - u‖`. -/
theorem norm_lpPerm_sub_le (σ : Equiv.Perm α) {u : lp (fun _ : α => E) p}
    (hu : lpPerm (𝕜 := 𝕜) σ u = u) (v : lp (fun _ : α => E) p) :
    ‖lpPerm (𝕜 := 𝕜) σ v - v‖ ≤ 2 * ‖v - u‖ := by
  calc ‖lpPerm (𝕜 := 𝕜) σ v - v‖ = ‖lpPerm (𝕜 := 𝕜) σ (v - u) + (u - v)‖ := by
        rw [map_sub, hu]; congr 1; abel
    _ ≤ ‖lpPerm (𝕜 := 𝕜) σ (v - u)‖ + ‖u - v‖ := norm_add_le _ _
    _ = 2 * ‖v - u‖ := by rw [LinearIsometryEquiv.norm_map, norm_sub_rev u v]; ring

/-- For `p ≠ ∞`, the transpositions of coordinates `i ↔ j` converge pointwise to the identity
as `i, j → ∞`. -/
theorem tendsto_lpPerm_swap (hp : p ≠ ⊤) (v : lp (fun _ : ℕ => E) p) :
    Tendsto (fun ij : ℕ × ℕ => lpPerm (𝕜 := 𝕜) (Equiv.swap ij.1 ij.2) v)
      (atTop ×ˢ atTop) (𝓝 v) := by
  rw [Metric.tendsto_nhds]
  intro ε hε
  have hs := (lp.hasSum_single hp v).tendsto_sum_nat
  rw [Metric.tendsto_nhds] at hs
  obtain ⟨M, hM⟩ := (hs (ε / 3) (by positivity)).exists_forall_of_atTop
  set u : lp (fun _ : ℕ => E) p := ∑ k ∈ Finset.range M, lp.single p k (v k) with hu_def
  have hvu : ‖v - u‖ < ε / 3 := by
    rw [norm_sub_rev, ← dist_eq_norm]; exact hM M le_rfl
  refine ((eventually_ge_atTop M).prod_mk (eventually_ge_atTop M)).mono ?_
  rintro ⟨i, j⟩ ⟨hi, hj⟩
  dsimp only at hi hj ⊢
  have hfix : lpPerm (𝕜 := 𝕜) (Equiv.swap i j) u = u := by
    rw [hu_def, map_sum]
    refine Finset.sum_congr rfl fun k hk => ?_
    have hk' := Finset.mem_range.1 hk
    exact lpPerm_swap_single_of_ne (by omega) (by omega) _
  rw [dist_eq_norm]
  calc ‖lpPerm (𝕜 := 𝕜) (Equiv.swap i j) v - v‖ ≤ 2 * ‖v - u‖ := norm_lpPerm_sub_le _ hfix v
    _ < ε := by linarith

/-- Distinct basis vectors `lp.single p i a` and `lp.single p j b` are at distance at least
`‖a‖`. -/
theorem norm_le_dist_single [DecidableEq α] {i j : α} (hij : i ≠ j) (a b : E) :
    ‖a‖ ≤ dist (lp.single (E := fun _ : α => E) p i a)
      (lp.single (E := fun _ : α => E) p j b) := by
  have hp : p ≠ 0 := (zero_lt_one.trans_le (Fact.out : (1 : ENNReal) ≤ p)).ne'
  have := lp.norm_apply_le_norm hp
    (lp.single (E := fun _ : α => E) p i a - lp.single (E := fun _ : α => E) p j b) i
  rw [dist_eq_norm]
  simpa [lp.single_apply_self, lp.single_apply_ne (E := fun _ : α => E) p j b hij,
    Pi.single_apply, hij]
    using this

end TopologyByExample.OpenProblems.Solutions.IsometryGroups

end
end _Consolidated_024

-- Source: Kulesza/Defs.lean
section _Consolidated_025

/-!
# Thin compatibility shim re-exporting `TopologyByExample.Spaces.Kulesza.Defs`
-/

end _Consolidated_025

-- Source: Kulesza/Metrizable.lean
section _Consolidated_026

/-!
# Thin compatibility shim re-exporting `TopologyByExample.Spaces.Kulesza.Metrizable`
-/

end _Consolidated_026

-- Source: Kulesza/NotClopenSeparated.lean
section _Consolidated_027

/-!
# Thin compatibility shim re-exporting `TopologyByExample.Spaces.Kulesza.NotClopenSeparated`
-/

end _Consolidated_027

-- Source: Kulesza/Orderable.lean
section _Consolidated_028

/-!
# Thin compatibility shim re-exporting `TopologyByExample.Spaces.Kulesza.Orderable`
-/

end _Consolidated_028

-- Source: LargeSimple.lean
section _Consolidated_029

/-!
# A simple group of cardinality greater than the continuum

Use the projective special linear group of degree two over a rational function field
with one variable for each subset of the real line. Upper triangular unipotent matrices
embed the underlying field into the projective group.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

public section
open Cardinal Matrix Matrix.SpecialLinearGroup
open scoped MatrixGroups

namespace TopologyByExample.OpenProblems.Solutions

/-- There is a simple group in the base universe of size strictly greater than the continuum. -/
theorem exists_large_simple_group : ∃ (D : Type) (_ : Group D), IsSimpleGroup D ∧ 𝔠 < #D := by
  classical
  let R := MvPolynomial (Set ℝ) ℚ
  let F := FractionRing R
  have : CharZero R :=
    charZero_of_injective_ringHom (MvPolynomial.C_injective (σ := Set ℝ) (R := ℚ))
  have : CharZero F := IsFractionRing.charZero_of_isFractionRing R
  let t (a : F) : SL(2, F) := SpecialLinearGroup.transvection
    (show (0 : Fin 2) ≠ 1 by decide) a
  let u (a : F) : PSL(2, F) := QuotientGroup.mk (t a)
  have hu : Function.Injective u := by
    intro a b hab
    have he : u (a + -b) = 1 := by
      change QuotientGroup.mk (SpecialLinearGroup.transvection _ (a + -b)) = 1
      rw [SpecialLinearGroup.transvection_add]
      change u a * u (-b) = 1
      rw [hab]
      change QuotientGroup.mk (t b * t (-b)) = 1
      rw [show t b * t (-b) = 1 from SpecialLinearGroup.transvection_mul_neg _ _]
      rfl
    have hz := (SpecialLinearGroup.transvection_mem_center_iff _ _).mp
      ((QuotientGroup.eq_one_iff _).mp he)
    exact eq_of_sub_eq_zero (by simpa [sub_eq_add_neg] using hz)
  let v : Set ℝ → F := fun s ↦ algebraMap R F (MvPolynomial.X s)
  have hv : Function.Injective v :=
    (IsFractionRing.injective R F).comp MvPolynomial.X_injective
  refine ⟨PSL(2, F), inferInstance, Matrix.ProjectiveSpecialLinearGroup.rank_two_simple'
    ⟨2, by norm_num, by norm_num⟩, ?_⟩
  calc
    𝔠 < #(Set ℝ) := by rw [mk_set, mk_real]; exact cantor _
    _ ≤ #PSL(2, F) := mk_le_of_injective (hu.comp hv)
end TopologyByExample.OpenProblems.Solutions

end
end _Consolidated_029

-- Source: MarkovWitness/RowGroup.lean
section _Consolidated_030

/-!
# A group built from a grid of involutions

The first coordinate is a finitely supported vector on a countable grid. The second
assigns a finitely supported function to each row, with no bound on the number of rows
used. The final coordinate lies in the field with two elements. A bilinear form
defines the multiplication and makes two distinct basis elements in the same row
fail to commute by a fixed central element.

This file was written by Codex (OpenAI) under the direction of Evgenii Pavlov.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.MarkovWitness

noncomputable section

/-- The central coordinate field. -/
abbrev K := ZMod 2
/-- The countable grid indexing the involutions. -/
abbrev I := ℕ × ℕ
/-- Finitely supported vectors on the grid. -/
abbrev V := I →₀ K
/-- Row functions with finite support in each row. -/
abbrev T := ℕ → (ℕ →₀ K)
/-- The additive base of the central extension. -/
abbrev P := V × T

/-- A strictly upper triangular form in each row of the grid. -/
def triangular (i j : I) : K := if i.1 = j.1 ∧ i.2 < j.2 then 1 else 0

/-- The linear functional on grid vectors associated with a base point. -/
def kernel (p : P) : I → K :=
  Finsupp.linearCombination K triangular p.1 + fun i => p.2 i.1 i.2

/-- The bilinear term in the central coordinate of the group law. -/
def coc (p q : P) : K := Finsupp.bilinearCombination K K (kernel p) q.1

@[simp] theorem kernel_zero : kernel 0 = 0 := by ext; simp [kernel]
@[simp] theorem kernel_add (p q : P) : kernel (p + q) = kernel p + kernel q := by
  ext; simp [kernel]; abel

@[simp] theorem coc_zero_left (p : P) : coc 0 p = 0 := by simp [coc]
@[simp] theorem coc_zero_right (p : P) : coc p 0 = 0 := by simp [coc]
@[simp] theorem coc_add_left (p q r : P) : coc (p + q) r = coc p r + coc q r := by
  unfold coc
  rw [kernel_add, map_add]; rfl
@[simp] theorem coc_add_right (p q r : P) : coc p (q + r) = coc p q + coc p r := by
  simp [coc]
@[simp] theorem coc_neg_left (p q : P) : coc (-p) q = -coc p q := by
  apply eq_neg_of_add_eq_zero_left
  rw [← coc_add_left, neg_add_cancel, coc_zero_left]

/-- The group carrier with its additive base and central coordinate. -/
@[ext] structure G where
  /-- The grid vector and the family of row functions. -/
  p : P
  /-- The central coordinate in the two-element field. -/
  z : K

/-- Multiplication twisted by the bilinear form. -/
def op (a b : G) : G := ⟨a.p + b.p, a.z + b.z + coc a.p b.p⟩
/-- The group identity. -/
def idG : G := ⟨0, 0⟩
/-- The group inverse. -/
def rev (a : G) : G := ⟨-a.p, -a.z + coc a.p a.p⟩

instance : Group G where
  mul := op
  one := idG
  inv := rev
  mul_assoc a b c := by
    change op (op a b) c = op a (op b c)
    apply G.ext <;> simp only [op, coc_add_left, coc_add_right] <;> abel
  one_mul a := by change op idG a = a; apply G.ext <;> simp [op, idG]
  mul_one a := by change op a idG = a; apply G.ext <;> simp [op, idG]
  inv_mul_cancel a := by
    change op (rev a) a = idG
    apply G.ext <;> simp only [op, rev, idG, coc_neg_left] <;> abel

@[simp] theorem mul_p (a b : G) : (a * b).p = a.p + b.p := rfl
@[simp] theorem mul_z (a b : G) : (a * b).z = a.z + b.z + coc a.p b.p := rfl
@[simp] theorem one_p : (1 : G).p = 0 := rfl
@[simp] theorem one_z : (1 : G).z = 0 := rfl

/-- The involution at a grid point. -/
def a (i : I) : G := ⟨(Finsupp.single i 1, 0), 0⟩
/-- The nonidentity central element with zero base coordinates. -/
def marker : G := ⟨0, 1⟩
/-- The group element encoding the chosen row functions. -/
def tester (t : T) : G := ⟨(0, t), 0⟩
/-- The set of grid involutions. -/
def A : Set G := Set.range a

theorem marker_ne : marker ≠ 1 := by
  intro h
  exact one_ne_zero (congrArg G.z h)

@[simp] theorem coc_a (i j : I) : coc (a i).p (a j).p = triangular i j := by
  simp [coc, kernel, a]

theorem a_invol (i : I) : a i * a i = 1 := by
  apply G.ext
  · apply Prod.ext
    · change Finsupp.single i (1 : K) + Finsupp.single i 1 = 0
      rw [← Finsupp.single_add, show (1 : K)+1 = 0 by decide, Finsupp.single_zero]
    · simp [a]
  · simp [triangular, a, coc, kernel]

theorem one_not_mem : 1 ∉ A := by
  rintro ⟨i, h⟩
  have e := congrArg (fun (x : G) => x.p.1 i) h
  simp [a] at e

theorem row_pair {n i j : ℕ} (h : i < j) :
    a (n, i) * a (n, j) = marker * (a (n, j) * a (n, i)) := by
  apply G.ext
  · simp [marker, add_comm]
  · simp [marker, triangular, h, Nat.not_lt_of_ge h.le, a, coc, kernel]

theorem tester_pair (t : T) (x : G) :
    tester t * x = marker * (x * tester t) ↔
      Finsupp.linearCombination K (fun i : I => t i.1 i.2) x.p.1 = 1 := by
  constructor
  · intro h
    have hz := congrArg G.z h
    simp [tester, marker, coc, kernel, show (fun _ : I => (0:K)) = 0 from rfl] at hz
    simpa [add_comm] using hz
  · intro h
    apply G.ext
    · simp [tester, marker, add_comm]
    · simp [tester, marker, coc, kernel, h, add_comm, show (fun _ : I => (0:K)) = 0 from rfl]
end
end TopologyByExample.OpenProblems.Solutions.MarkovWitness

end
end _Consolidated_030

-- Source: MauldinMatching.lean
section _Consolidated_031

/-!
# A Borel family of dense intersections of open sets

Use a sequence of indices in a countable basis to choose an open dense set. At every basic
open set choose a smaller basic open set, using the original one if an index is invalid.
A sequence of these choices codes a countable intersection of dense open sets. Every meagre
set misses some coded intersection. Evaluation is Borel in the point and the code.

The second ingredient is the countable chain condition for Borel sets modulo meagre sets.
Pairwise disjoint nonmeagre Borel sets agree, modulo meagre sets, with pairwise disjoint
nonempty open sets.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace Function
open scoped unitInterval
namespace TopologyByExample.OpenProblems.Solutions.MauldinMatching

/-- The closed unit interval with its Borel structure. -/
abbrev Site := Set.Icc (0 : ℝ) 1
/-- A sequence of choices of refinements of the countable basis. -/
abbrev Code := ℕ → ℕ → ℕ

/-- Uncountably many pairwise disjoint Borel subsets of the interval cannot all be nonmeagre. -/
theorem some_meagre (F : ℝ → Set Site) (hm : ∀ i, MeasurableSet (F i))
    (hd : Pairwise (fun i j ↦ Disjoint (F i) (F j))) : ∃ i, IsMeagre (F i) := by
  classical
  by_contra! hn
  choose U hopen heq using fun i ↦ (hm i).residualEq_isOpen
  have nonempty (i : ℝ) : (U i).Nonempty := by
    by_contra! h
    have E : U i = ∅ := h
    apply hn i
    filter_upwards [heq i] with x hx
    simpa [E] using hx
  have disjoint : (univ : Set ℝ).PairwiseDisjoint U := by
    intro i _ j _ hij
    apply Set.disjoint_left.mpr
    intro x hi hj
    apply not_isMeagre_of_isOpen ((hopen i).inter (hopen j)) ⟨x, hi, hj⟩
    filter_upwards [heq i, heq j] with t hti htj
    exact fun ht ↦ Set.disjoint_left.mp (hd hij) (hti.mpr ht.1) (htj.mpr ht.2)
  exact Cardinal.not_countable_real (disjoint.countable_of_isOpen (fun i _ ↦ hopen i)
    (fun i _ ↦ nonempty i))

/-- A countable basis for the unit interval. -/
noncomputable def basis : ℕ → Set Site := (TopologicalSpace.exists_seq_basis Site).choose

private theorem hb : IsTopologicalBasis (range basis) :=
  (TopologicalSpace.exists_seq_basis Site).choose_spec

/-- A basic refinement indexed by `j`, with the original basic set as a fallback. -/
noncomputable def slot (i j : ℕ) : Set Site := by
  classical exact if (basis j).Nonempty ∧ basis j ⊆ basis i then basis j else basis i

private theorem slot_open (i j : ℕ) : IsOpen (slot i j) := by
  unfold slot
  split <;> exact hb.isOpen (mem_range_self _)

private theorem slot_subset (i j : ℕ) : slot i j ⊆ basis i := by
  unfold slot
  split
  · exact ‹_ ∧ _›.2
  · rfl

private theorem slot_nonempty (i j : ℕ) (h : (basis i).Nonempty) : (slot i j).Nonempty := by
  unfold slot
  split
  · exact ‹_ ∧ _›.1
  · exact h

/-- The open dense union of the selected basic refinements. -/
noncomputable def level (a : ℕ → ℕ) : Set Site := ⋃ i, slot i (a i)

private theorem level_open (a : ℕ → ℕ) : IsOpen (level a) := isOpen_iUnion fun _ ↦ slot_open _ _

private theorem level_dense (a : ℕ → ℕ) : Dense (level a) := by
  rw [dense_iff_inter_open]
  intro U hU
  rintro ⟨x, hx⟩
  obtain ⟨_, ⟨i, rfl⟩, hi, his⟩ := hb.exists_subset_of_mem_open hx hU
  obtain ⟨y, hy⟩ := slot_nonempty i (a i) ⟨x, hi⟩
  exact ⟨y, his (slot_subset _ _ hy), mem_iUnion.mpr ⟨i, hy⟩⟩

private theorem level_refines {U : Set Site} (ho : IsOpen U) (hd : Dense U) :
    ∃ a, level a ⊆ U := by
  classical
  have ex (i) : ∃ j, slot i j ⊆ U := by
    by_cases hi : (basis i).Nonempty
    · have hi' := hb.isOpen (mem_range_self i)
      obtain ⟨x, hix, hxu⟩ := hd.inter_open_nonempty _ hi' hi
      obtain ⟨_, ⟨j, rfl⟩, hj, hs⟩ := hb.exists_subset_of_mem_open
        (show x ∈ basis i ∩ U from ⟨hix, hxu⟩) (hi'.inter ho)
      refine ⟨j, ?_⟩
      rw [slot, ite_eq_left ⟨⟨x, hj⟩, hs.trans inter_subset_left⟩]
      exact hs.trans inter_subset_right
    · exact ⟨i, fun _ h ↦ (hi ⟨_, slot_subset _ _ h⟩).elim⟩
  choose a ha using ex
  exact ⟨a, iUnion_subset ha⟩

/-- Each parameter codes an intersection of dense open sets. -/
noncomputable def row (a : Code) : Set Site := ⋂ n, level (a n)

/-- Every coded set is residual in the interval. -/
theorem row_residual (a : Code) : row a ∈ residual Site :=
  (countable_iInter_mem).mpr fun n ↦ residual_of_dense_open (level_open _) (level_dense (a n))

/-- Every meagre set is disjoint from some coded set. -/
theorem row_refines {S : Set Site} (hm : IsMeagre S) : ∃ a : Code, row a ⊆ Sᶜ := by
  obtain ⟨T, hT, hd, hct, hs⟩ := mem_residual_iff.mp hm
  classical
  by_cases hne : T.Nonempty
  · obtain ⟨v, rfl⟩ := hct.exists_eq_range hne
    choose a ha using fun i : ℕ ↦ level_refines (hT (v i) (mem_range_self i))
      (hd (v i) (mem_range_self i))
    refine ⟨a, fun x hx ↦ hs ?_⟩
    rw [sInter_range, mem_iInter]
    exact fun i ↦ ha i ((mem_iInter.mp hx) i)
  · have he : T = ∅ := Set.not_nonempty_iff_eq_empty.mp hne
    exact ⟨0, fun x _ ↦ hs (by simp [he])⟩

/-- Membership in a coded set is jointly Borel. -/
theorem row_measurable : MeasurableSet {p : Code × Site | p.2 ∈ row p.1} := by
  have E : {p : Code × Site | p.2 ∈ row p.1} =
      ⋂ n : ℕ, ⋃ i : ℕ, ⋃ j : ℕ, {p : Code × Site | p.1 n i = j} ∩
        {p : Code × Site | p.2 ∈ slot i j} := by
    ext p
    simp [row, level]
  rw [E]
  refine MeasurableSet.iInter fun n ↦ MeasurableSet.iUnion fun i ↦ MeasurableSet.iUnion fun j ↦ ?_
  have H : Measurable (fun p : Code × Site ↦ p.1 n i) :=
    (measurable_pi_apply i).comp ((measurable_pi_apply n).comp measurable_fst)
  exact (H (measurableSet_singleton j)).inter (measurable_snd (slot_open i j).measurableSet)

end TopologyByExample.OpenProblems.Solutions.MauldinMatching

end
end _Consolidated_031

-- Source: MichaelSelection/Necessity.lean
section _Consolidated_032

/-!
# Why a weak-star kernel selector requires separability

Its range must have dense linear span. Otherwise a nonzero functional annihilating the
range can be perturbed by a functional detecting its selected vector. Continuity along
this line contradicts the kernel condition. The countable chain condition of the dual
also bounds the norm density of the image.

This file was written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov.
-/

public noncomputable section

open Set Topology TopologicalSpace Function

namespace TopologyByExample.OpenProblems.Solutions.MichaelSelection

variable {B : Type} [NormedAddCommGroup B] [NormedSpace ℝ B]

/-- The image of every weak-star-to-norm continuous nowhere-zero kernel selector
has dense linear span. -/
theorem dense_span_selector (f : {u : WeakDual ℝ B // u ≠ 0} → B) (hf : Continuous f)
    (hk : ∀ u, f u ≠ 0 ∧ u.val (f u) = 0) : Dense (Submodule.span ℝ (range f) : Set B) := by
  classical
  intro x
  by_contra hx
  let S := (Submodule.span ℝ (range f)).topologicalClosure
  have : IsClosed (S : Set B) := isClosed_closure
  have hx' : S.mkQL x ≠ 0 := by
    change Submodule.Quotient.mk x ≠ (0 : B ⧸ S)
    exact fun he ↦ hx ((Submodule.Quotient.mk_eq_zero S).mp he)
  obtain ⟨l,hl⟩ := SeparatingDual.exists_ne_zero (R := ℝ) hx'
  let u : WeakDual ℝ B := StrongDual.toWeakDual (l.comp S.mkQL)
  have hux : u ≠ 0 := fun e ↦ hl (DFunLike.congr_fun e x)
  have kills (p : {u : WeakDual ℝ B // u ≠ 0}) : u (f p) = 0 := by
    change l (Submodule.Quotient.mk (f p) : B ⧸ S) = 0
    rw [(Submodule.Quotient.mk_eq_zero S).mpr
      (subset_closure (Submodule.subset_span (mem_range_self p))),map_zero]
  let u₀ : {u : WeakDual ℝ B // u ≠ 0} := ⟨u,hux⟩
  obtain ⟨v,hv⟩ := SeparatingDual.exists_ne_zero (R := ℝ) (hk u₀).1
  let line (t : ℝ) : WeakDual ℝ B := u + t • v.toWeakDual
  have hn (t : ℝ) : line t ≠ 0 := by
    by_cases h : t = 0
    · subst t
      simpa [line] using hux
    · intro e
      have he := DFunLike.congr_fun e (f u₀)
      change u (f u₀) + t * v (f u₀) = 0 at he
      rw [kills,zero_add] at he
      exact hv ((mul_eq_zero.mp he).resolve_left h)
  let path (t : ℝ) : {u : WeakDual ℝ B // u ≠ 0} := ⟨line t,hn t⟩
  have hc : Continuous path := (continuous_const.add
    (continuous_id.smul continuous_const)).subtype_mk _
  have iszero (t : ℝ) (ht : t ≠ 0) : v (f (path t)) = 0 := by
    have e := (hk (path t)).2
    change u (f (path t)) + t * v (f (path t)) = 0 at e
    rw [kills,zero_add] at e
    exact (mul_eq_zero.mp e).resolve_left ht
  have e : v (f (path 0)) = 0 :=
    (isClosed_eq (v.continuous.comp (hf.comp hc)) continuous_const).closure_subset_iff.mpr
      (show ({0}ᶜ : Set ℝ) ⊆ {t | v (f (path t)) = 0} from fun t ht ↦ iszero t ht)
      (by simp : (0 : ℝ) ∈ closure ({0}ᶜ : Set ℝ))
  have e0 : path 0 = u₀ := Subtype.ext (by simp [path,line,u₀])
  exact hv (e0 ▸ e)

/-- Under the countable chain condition on the weak-star dual, a selector forces
the original real normed space to be separable. -/
theorem separable_of_selector_of_ccc
    (hc : ∀ S : Set (Set (WeakDual ℝ B)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable) (f : {u : WeakDual ℝ B // u ≠ 0} → B) (hf : Continuous f)
    (hk : ∀ u, f u ≠ 0 ∧ u.val (f u) = 0) : SeparableSpace B := by
  have h1 := ccc_of_isOpenEmbedding
    (isOpen_compl_singleton (x := (0 : WeakDual ℝ B))).isOpenEmbedding_subtypeVal hc
  have h2 := ccc_of_continuous_surjective
    (hf.subtype_mk _) (rangeFactorization_surjective (f := f)) h1
  have : SigmaLocallyFiniteBase (range f) := sigmaLocallyFiniteBase_of_metrizableSpace
  have : SecondCountableTopology (range f) :=
    secondCountableTopology_of_sigmaLocallyFiniteBase_of_ccc h2
  have hs : IsSeparable (range f) := IsSeparable.of_subtype _
  have hd := dense_span_selector f hf hk
  exact isSeparable_univ_iff.mp (hd.closure_eq ▸ (hs.span (R := ℝ)).closure)

end TopologyByExample.OpenProblems.Solutions.MichaelSelection

end
end _Consolidated_032

-- Source: MichaelSelection/WeakDualCCC.lean
section _Consolidated_033

/-!
# The weak-star dual satisfies the countable chain condition

Evaluation on a Hamel basis embeds the continuous dual with its weak-star topology into
a product of real lines. Every evaluation on the space is a finite linear combination of
basis evaluations. The embedded dual is dense because every linear functional on the span
of finitely many basis vectors is continuous there and extends by Hahn–Banach.

A product of closed real intervals is a continuous image of a Cantor cube and hence
satisfies the countable chain condition. A product of real lines embeds densely in such
an interval product, so it too satisfies the countable chain condition.

This file was written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov.
-/

@[expose] public section

noncomputable section
open Topology TopologicalSpace Set Function Cardinal Module
namespace TopologyByExample.OpenProblems.Solutions.MichaelSelection
private abbrev CCC (X : Type) [TopologicalSpace X] :=
  ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable

private theorem dense_inducing_ccc {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    {f : X → Y} (he : IsInducing f) (hd : DenseRange f) (hY : CCC Y) : CCC X := by
  classical
  intro S hS hp
  choose U ho hU using fun s : S => he.isOpen_iff.mp (hS _ s.property).1
  have hu (s : S) : (U s).Nonempty := by
    obtain ⟨x, hx⟩ := (hS s s.property).2
    exact ⟨f x, show x ∈ f ⁻¹' U s from hU s ▸ hx⟩
  have hdis : (range U).PairwiseDisjoint id := by
    rintro _ ⟨s, rfl⟩ _ ⟨t, rfl⟩ hne
    apply Set.disjoint_left.mpr
    intro x hs ht
    obtain ⟨z, hz⟩ := hd.exists_mem_open ((ho s).inter (ho t)) ⟨x, hs, ht⟩
    have hst : s.val ≠ t.val := fun h => hne (congrArg U (Subtype.ext h))
    exact Set.disjoint_left.mp (hp s.property t.property hst)
      (hU s ▸ (show z ∈ f ⁻¹' U s from hz.1))
      (hU t ▸ (show z ∈ f ⁻¹' U t from hz.2))
  have hc := hY (range U) (fun _ ⟨s, h⟩ => h ▸ ⟨ho s, hu s⟩) hdis
  have hinj : Injective U := fun s t h =>
    Subtype.ext ((hU s).symm.trans ((congrArg _ h).trans (hU t)))
  let := hc.to_subtype
  have hrf : Injective (rangeFactorization U) := fun _ _ h => hinj (congrArg Subtype.val h)
  exact countable_coe_iff.mp hrf.countable

private abbrev J := Icc (-1 : ℝ) 1
private theorem real_power_ccc (ι : Type) : CCC (ι → ℝ) := by
  classical
  let J₀ := Ioo (-1 : ℝ) 1
  have hi : J₀ ⊆ J := Ioo_subset_Icc_self
  let e := (orderIsoIooNegOneOne ℝ).toHomeomorph
  let j : ℝ → J := inclusion hi ∘ e
  have hem : IsEmbedding j := (IsEmbedding.inclusion hi).comp e.isEmbedding
  have hdense : DenseRange (inclusion hi) :=
    (denseRange_inclusion_iff hi).mpr (by rw [closure_Ioo (by norm_num)])
  have hdr : DenseRange j :=
    hdense.comp e.surjective.denseRange (IsEmbedding.inclusion hi).continuous
  apply dense_inducing_ccc (IsInducing.piMap (fun _ : ι => hem.isInducing))
    (DenseRange.piMap (fun _ : ι => hdr))
  let : Nonempty J := ⟨⟨0, by norm_num [J]⟩⟩
  obtain ⟨g, hg, hs⟩ := CantorSet.exists_continuous_surjective_of_compactSpace J
  let κ := #(ι × ℕ)
  let eqv : κ.out ≃ ι × ℕ := Cardinal.outMkEquiv
  let F : Cardinals.CantorCube κ → (ι → J) := fun z i => g fun n => z (eqv.symm (i, n))
  apply ccc_of_continuous_surjective (f := F)
    (continuous_pi fun i => hg.comp (continuous_pi fun n => continuous_apply (eqv.symm (i, n))))
  · intro f
    choose c hc using fun i : ι => hs (f i)
    exact ⟨fun k => c (eqv k).1 (eqv k).2, funext fun i => by simpa [F] using hc i⟩
  · exact Cardinals.cellularity_eq_aleph0_iff.mp (Cardinals.CantorCube.cellularity_eq κ)

private theorem basis_inducing {B ι : Type} [NormedAddCommGroup B] [NormedSpace ℝ B]
    (b : Basis ι ℝ B) : IsInducing (fun u : WeakDual ℝ B => fun i => u (b i)) := by
  let g (z : ι → ℝ) (x : B) := (b.constr ℝ z) x
  have hg : Continuous g := continuous_pi fun x => by
    simp only [g, Basis.constr_apply, Finsupp.sum]
    exact continuous_finsetSum _ fun i _ =>
      (show Continuous (fun z : ι → ℝ => (b.repr x) i) from continuous_const).mul
        (continuous_apply i)
  apply IsInducing.of_comp (continuous_pi fun i => WeakDual.continuous_eval continuous_id (b i)) hg
  have hk (u : WeakDual ℝ B) : (b.constr ℝ (fun i => u (b i))) = u.toStrongDual.toLinearMap := by
    apply b.ext
    intro i
    simp
  have he : g ∘ (fun u : WeakDual ℝ B => fun i => u (b i)) = fun u x => u x :=
    funext fun u => funext fun x => DFunLike.congr_fun (hk u) x
  change IsInducing (g ∘ fun (u : WeakDual ℝ B) i => u (b i))
  rw [he]
  exact LinearMap.IsWeak.isInducing (WeakDual.pairing ℝ B)

private theorem basis_dense {B ι : Type} [NormedAddCommGroup B] [NormedSpace ℝ B]
    (b : Basis ι ℝ B) : DenseRange (fun u : WeakDual ℝ B => fun i => u (b i)) := by
  classical
  intro z
  apply mem_closure_iff.mpr
  intro U hU hz
  obtain ⟨s, v, hv, hsub⟩ := isOpen_pi_iff.mp hU z hz
  let P := Submodule.span ℝ (b '' (s : Set ι))
  let : Module.Finite ℝ P := Module.Finite.span_of_finite ℝ (s.finite_toSet.image b)
  let l := (b.constr ℝ z).comp P.subtype
  let u : StrongDual ℝ P := ⟨l, l.continuous_of_finiteDimensional⟩
  obtain ⟨w, hw, _⟩ := exists_extension_norm_eq P u
  refine ⟨_, hsub (fun i hi => ?_), ⟨StrongDual.toWeakDual w, rfl⟩⟩
  have hip : b i ∈ P := Submodule.subset_span (mem_image_of_mem _ hi)
  have hiw := hw ⟨b i, hip⟩
  change w (b i) = (b.constr ℝ z) (b i) at hiw
  change w (b i) ∈ v i
  rw [hiw, b.constr_basis]
  exact (hv i hi).2

/-- The weak-star dual of a real normed space has the countable chain condition. -/
theorem weakDual_ccc {B : Type} [NormedAddCommGroup B] [NormedSpace ℝ B] :
    ∀ S : Set (Set (WeakDual ℝ B)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable :=
  dense_inducing_ccc (basis_inducing (Basis.ofVectorSpace ℝ B))
    (basis_dense (Basis.ofVectorSpace ℝ B)) (real_power_ccc _)
end TopologyByExample.OpenProblems.Solutions.MichaelSelection

end
end
end _Consolidated_033

-- Source: Moscow/Selection.lean
section _Consolidated_034

/-!
# A countable selection lemma for compact topological groups

Let `K` be a compact topological group and `(X i)` a family of subsets of `K`, each of which is
stable under right multiplication by some `G_δ`-set `P i` containing `1`. Then countably many
of the `X i` already have the whole union `⋃ i, X i` in the closure of their union
(`exists_countable_subset_closure_iUnion`). No separation axiom is assumed.

This is closely related to the compact case of a theorem of V. V. Uspenskii (*On continuous
images of Lindelöf topological groups*, Dokl. Akad. Nauk SSSR 285 (1985), Theorem 2(1)): in a
topological group that is a Lindelöf `Σ`-space (all spaces completely regular there), every family
of `G_δ` sets has a countable subfamily whose union has the same closure. Each `X i` here is the
union of the `G_δ` sets `x * P i` with `x ∈ X i`. The lemma is used for the theorem that a
Tychonoff paratopological group with a nonempty compact subset of countable character is Moscow
(Arhangel'skii and Tkachenko, *Topological Groups and Related Structures*, 6.4.8). The argument
below is the agents' own, not Uspenskii's: it avoids quotient groups and separation axioms. It is
not claimed as new.

## Proof

A *chain* is a sequence `c j` of open symmetric neighbourhoods of `1` with
`c (j + 1) * c (j + 1) ⊆ c j`. Every sequence of open neighbourhoods of `1` contains termwise a
chain. For a chain `c`, compactness gives finitely many translates `k * c (j + 1)` covering
`K`; choosing one index `i` for each translate that meets some `X i` produces a countable set
of indices `J` such that every `a ∈ X i` has, for every `j`, a point of some `X i'` (`i' ∈ J`)
in `a * c j`.

We build chains `cⁿ` and countable sets `Jₙ` (selected for `cⁿ`) recursively, shrinking
`cⁿ⁺¹` so that `⋂ⱼ cⁿ⁺¹ j` lies in `⋂_{i ∈ Jₙ} P i`, a `G_δ`-set. Let `J = ⋃ₙ Jₙ` and
`N = ⋂ₙ ⋂ⱼ cⁿ j`; then `N` is symmetric and lies in `P i` for every `i ∈ J`. Given `a ∈ X i`
and an open `a * M ∋ a`, the open set `M * N` contains `N = ⋂ₖ closure (cᵏ k)`, so by
compactness it contains some `cᵏ k`. A selected point `a * u ∈ X i'` with `u = m * z ∈ M * N`
gives `a * m = (a * u) * z⁻¹ ∈ X i'`, a point of `⋃_{i ∈ J} X i` in `a * M`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Topology Pointwise

namespace TopologyByExample.OpenProblems.Solutions.Moscow

variable {K : Type*} [Group K] [TopologicalSpace K]

/-- A *chain* of neighbourhoods of `1`: open, symmetric, each square inside the previous term. -/
def IsNhdsChain (c : ℕ → Set K) : Prop :=
  ∀ j, IsOpen (c j) ∧ (1 : K) ∈ c j ∧ (∀ x ∈ c j, x⁻¹ ∈ c j) ∧
    ∀ a ∈ c (j + 1), ∀ b ∈ c (j + 1), a * b ∈ c j

/-- The terms of a chain decrease. -/
lemma IsNhdsChain.succ_subset {c : ℕ → Set K} (hc : IsNhdsChain c) (j : ℕ) : c (j + 1) ⊆ c j :=
  fun x hx => by simpa using (hc j).2.2.2 x hx 1 (hc (j + 1)).2.1

/-- A chain is antitone. -/
lemma IsNhdsChain.antitone {c : ℕ → Set K} (hc : IsNhdsChain c) : Antitone c :=
  antitone_nat_of_succ_le hc.succ_subset

variable [IsTopologicalGroup K]

/-- The closure of a term of a chain lies in the previous term. -/
lemma IsNhdsChain.closure_succ_subset {c : ℕ → Set K} (hc : IsNhdsChain c) (j : ℕ) :
    closure (c (j + 1)) ⊆ c j := by
  intro x hx
  obtain ⟨y, hy1, hy2⟩ := mem_closure_iff.1 hx ((fun y => x⁻¹ * y) ⁻¹' c (j + 1))
    ((hc (j + 1)).1.preimage (continuous_const.mul continuous_id))
    (by simpa using (hc (j + 1)).2.1)
  have := (hc j).2.2.2 y hy2 _ ((hc (j + 1)).2.2.1 _ hy1)
  simpa using this

/-- A symmetric open neighbourhood of `1` whose products lie in a given open neighbourhood. -/
lemma exists_half {U : Set K} (hU : IsOpen U) (h1 : (1 : K) ∈ U) :
    ∃ V : Set K, IsOpen V ∧ (1 : K) ∈ V ∧ (∀ x ∈ V, x⁻¹ ∈ V) ∧
      ∀ a ∈ V, ∀ b ∈ V, a * b ∈ U := by
  obtain ⟨V, hVo, hV1, hVU⟩ := exists_open_nhds_one_mul_subset (hU.mem_nhds h1)
  refine ⟨V ∩ V⁻¹, hVo.inter hVo.inv, ⟨hV1, by simpa using hV1⟩, ?_, ?_⟩
  · rintro x ⟨hx, hx'⟩
    exact ⟨hx', by simpa using hx⟩
  · rintro a ⟨ha, -⟩ b ⟨hb, -⟩
    exact hVU (Set.mul_mem_mul ha hb)

/-- Every sequence of open neighbourhoods of `1` contains, termwise, a chain. -/
lemma exists_chain_subset (O : ℕ → Set K) (hO : ∀ j, IsOpen (O j) ∧ (1 : K) ∈ O j) :
    ∃ c : ℕ → Set K, IsNhdsChain c ∧ ∀ j, c j ⊆ O j := by
  have hstep : ∀ U : Set K, ∃ V : Set K, IsOpen U → (1 : K) ∈ U →
      IsOpen V ∧ (1 : K) ∈ V ∧ (∀ x ∈ V, x⁻¹ ∈ V) ∧ ∀ a ∈ V, ∀ b ∈ V, a * b ∈ U := fun U => by
    by_cases hU : IsOpen U ∧ (1 : K) ∈ U
    · obtain ⟨V, hV⟩ := exists_half hU.1 hU.2
      exact ⟨V, fun _ _ => hV⟩
    · exact ⟨U, fun h1 h2 => absurd ⟨h1, h2⟩ hU⟩
  choose h hh using hstep
  have hsub : ∀ U : Set K, IsOpen U → (1 : K) ∈ U → h U ⊆ U := fun U h1 h2 x hx => by
    simpa using (hh U h1 h2).2.2.2 x hx 1 (hh U h1 h2).2.1
  obtain ⟨d, hd0, hd⟩ : ∃ d : ℕ → Set K, d 0 = h (O 0) ∧ ∀ j, d (j + 1) = h (d j ∩ O (j + 1)) :=
    ⟨fun n => Nat.rec (h (O 0)) (fun j U => h (U ∩ O (j + 1))) n, rfl, fun _ => rfl⟩
  have hd1 : ∀ j, IsOpen (d j) ∧ (1 : K) ∈ d j := by
    intro j
    induction j with
    | zero => rw [hd0]; exact ⟨(hh _ (hO 0).1 (hO 0).2).1, (hh _ (hO 0).1 (hO 0).2).2.1⟩
    | succ j ih =>
      have h1 := hh _ (ih.1.inter (hO (j + 1)).1) ⟨ih.2, (hO (j + 1)).2⟩
      rw [hd]; exact ⟨h1.1, h1.2.1⟩
  have hdd : ∀ j, IsOpen (d j ∩ O (j + 1)) ∧ (1 : K) ∈ d j ∩ O (j + 1) := fun j =>
    ⟨(hd1 j).1.inter (hO (j + 1)).1, ⟨(hd1 j).2, (hO (j + 1)).2⟩⟩
  refine ⟨d, fun j => ⟨(hd1 j).1, (hd1 j).2, ?_, ?_⟩, fun j => ?_⟩
  · cases j with
    | zero => rw [hd0]; exact (hh _ (hO 0).1 (hO 0).2).2.2.1
    | succ j => rw [hd]; exact (hh _ (hdd j).1 (hdd j).2).2.2.1
  · intro a ha b hb
    rw [hd] at ha hb
    exact ((hh _ (hdd j).1 (hdd j).2).2.2.2 a ha b hb).1
  · cases j with
    | zero => rw [hd0]; exact hsub _ (hO 0).1 (hO 0).2
    | succ j => rw [hd]; exact fun x hx => (hsub _ (hdd j).1 (hdd j).2 hx).2

variable [CompactSpace K]

/-- For a chain `c`, countably many indices suffice to meet every set `a * c j` with
`a ∈ X i`. -/
lemma exists_countable_select {ι : Type*} (X : ι → Set K) {c : ℕ → Set K} (hc : IsNhdsChain c) :
    ∃ J : Set ι, J.Countable ∧ ∀ i, ∀ a ∈ X i, ∀ j, ∃ i' ∈ J, ∃ u ∈ c j, a * u ∈ X i' := by
  have hcov : ∀ j, ∃ t : Finset K, univ ⊆ ⋃ k ∈ t, (fun y => k⁻¹ * y) ⁻¹' c (j + 1) :=
    fun j => isCompact_univ.elim_finite_subcover (fun k : K => (fun y => k⁻¹ * y) ⁻¹' c (j + 1))
      (fun k => (hc (j + 1)).1.preimage (continuous_const.mul continuous_id))
      (fun y _ => mem_iUnion.2 ⟨y, by simpa using (hc (j + 1)).2.1⟩)
  choose t ht using hcov
  classical
  let S : ℕ → K → Set ι := fun j k =>
    if hk : ∃ i, ∃ x ∈ X i, k⁻¹ * x ∈ c (j + 1) then {hk.choose} else ∅
  refine ⟨⋃ j, ⋃ k ∈ t j, S j k, countable_iUnion fun j => (t j).countable_toSet.biUnion
    fun k _ => ?_, ?_⟩
  · dsimp only [S]; split_ifs
    · exact countable_singleton _
    · exact countable_empty
  · intro i a ha j
    obtain ⟨k, hkt, hka⟩ := mem_iUnion₂.1 (ht j (mem_univ a))
    have hk : ∃ i, ∃ x ∈ X i, k⁻¹ * x ∈ c (j + 1) := ⟨i, a, ha, hka⟩
    obtain ⟨hx, hkx⟩ := hk.choose_spec.choose_spec
    refine ⟨hk.choose, mem_iUnion.2 ⟨j, mem_iUnion₂.2 ⟨k, hkt, ?_⟩⟩,
      a⁻¹ * hk.choose_spec.choose, ?_, by simpa using hx⟩
    · simp [S, hk]
    · have := (hc j).2.2.2 _ ((hc (j + 1)).2.2.1 _ hka) _ hkx
      simpa [mul_assoc] using this

/-- **Countable selection in a compact group.** If each `X i` is stable under right
multiplication by a `G_δ`-set containing `1`, then countably many of the `X i` have the whole
union in the closure of their union. -/
theorem exists_countable_subset_closure_iUnion {ι : Type*} (X : ι → Set K)
    (hX : ∀ i, ∃ P : Set K, IsGδ P ∧ (1 : K) ∈ P ∧ ∀ x ∈ X i, ∀ p ∈ P, x * p ∈ X i) :
    ∃ J : Set ι, J.Countable ∧ (⋃ i, X i) ⊆ closure (⋃ i ∈ J, X i) := by
  choose P hPg hP1 hPX using hX
  -- selection, shrinking and chain operators as total functions
  have hJ : ∀ c : ℕ → Set K, ∃ J : Set ι, J.Countable ∧
      (IsNhdsChain c → ∀ i, ∀ a ∈ X i, ∀ j, ∃ i' ∈ J, ∃ u ∈ c j, a * u ∈ X i') := fun c => by
    by_cases hc : IsNhdsChain c
    · obtain ⟨J, h1, h2⟩ := exists_countable_select X hc
      exact ⟨J, h1, fun _ => h2⟩
    · exact ⟨∅, countable_empty, fun h => absurd h hc⟩
  choose Jf hJc hJs using hJ
  have hQ : ∀ J : Set ι, ∃ Q : ℕ → Set K, J.Countable →
      (∀ j, IsOpen (Q j) ∧ (1 : K) ∈ Q j) ∧ ∀ i ∈ J, ⋂ j, Q j ⊆ P i := fun J => by
    by_cases hJ : J.Countable
    · obtain ⟨Q, hQo, hQ⟩ := isGδ_iff_eq_iInter_nat.1
        (IsGδ.biInter hJ (t := fun i _ => P i) fun i _ => hPg i)
      have h1 : (1 : K) ∈ ⋂ i ∈ J, P i := mem_iInter₂.2 fun i _ => hP1 i
      rw [hQ] at h1
      refine ⟨Q, fun _ => ⟨fun j => ⟨hQo j, mem_iInter.1 h1 j⟩, fun i hi => ?_⟩⟩
      rw [← hQ]
      exact biInter_subset_of_mem hi
    · exact ⟨fun _ => univ, fun h => absurd h hJ⟩
  choose Qf hQf using hQ
  have hC : ∀ O : ℕ → Set K, ∃ c : ℕ → Set K, (∀ j, IsOpen (O j) ∧ (1 : K) ∈ O j) →
      IsNhdsChain c ∧ ∀ j, c j ⊆ O j := fun O => by
    by_cases hO : ∀ j, IsOpen (O j) ∧ (1 : K) ∈ O j
    · obtain ⟨c, h1, h2⟩ := exists_chain_subset O hO
      exact ⟨c, fun _ => ⟨h1, h2⟩⟩
    · exact ⟨O, fun h => absurd h hO⟩
  choose Cf hCf using hC
  -- the stages
  obtain ⟨s, hs0, hs⟩ : ∃ s : ℕ → ℕ → Set K, s 0 = Cf (fun _ => univ) ∧
      ∀ n, s (n + 1) = Cf (fun j => s n j ∩ Qf (Jf (s n)) j) :=
    ⟨fun n => Nat.rec (Cf fun _ => univ) (fun _ c => Cf fun j => c j ∩ Qf (Jf c) j) n,
      rfl, fun _ => rfl⟩
  have hchain : ∀ n, IsNhdsChain (s n) ∧
      ∀ j, s (n + 1) j ⊆ s n j ∩ Qf (Jf (s n)) j := by
    intro n
    induction n with
    | zero =>
      have h0 : IsNhdsChain (s 0) := by
        rw [hs0]; exact (hCf _ fun _ => ⟨isOpen_univ, mem_univ _⟩).1
      have hO : ∀ j, IsOpen (s 0 j ∩ Qf (Jf (s 0)) j) ∧ (1 : K) ∈ s 0 j ∩ Qf (Jf (s 0)) j :=
        fun j => ⟨(h0 j).1.inter ((hQf _ (hJc _)).1 j).1, (h0 j).2.1, ((hQf _ (hJc _)).1 j).2⟩
      exact ⟨h0, by rw [hs]; exact (hCf _ hO).2⟩
    | succ n ih =>
      have h0 : IsNhdsChain (s (n + 1)) := by
        have hO : ∀ j, IsOpen (s n j ∩ Qf (Jf (s n)) j) ∧ (1 : K) ∈ s n j ∩ Qf (Jf (s n)) j :=
          fun j => ⟨(ih.1 j).1.inter ((hQf _ (hJc _)).1 j).1, (ih.1 j).2.1,
            ((hQf _ (hJc _)).1 j).2⟩
        rw [hs]; exact (hCf _ hO).1
      have hO : ∀ j, IsOpen (s (n + 1) j ∩ Qf (Jf (s (n + 1))) j) ∧
          (1 : K) ∈ s (n + 1) j ∩ Qf (Jf (s (n + 1))) j :=
        fun j => ⟨(h0 j).1.inter ((hQf _ (hJc _)).1 j).1, (h0 j).2.1, ((hQf _ (hJc _)).1 j).2⟩
      exact ⟨h0, by rw [hs (n + 1)]; exact (hCf _ hO).2⟩
  have hmono : ∀ {n m j k : ℕ}, n ≤ m → j ≤ k → s m k ⊆ s n j := by
    intro n m j k hnm hjk
    have hn : Antitone fun n => s n j :=
      antitone_nat_of_succ_le fun n => fun x hx => ((hchain n).2 j hx).1
    exact ((hchain m).1.antitone hjk).trans (hn hnm)
  set N : Set K := ⋂ n, ⋂ j, s n j with hN
  have hNinv : ∀ z ∈ N, z⁻¹ ∈ N := fun z hz => mem_iInter₂.2 fun n j =>
    ((hchain n).1 j).2.2.1 z (mem_iInter₂.1 hz n j)
  have hNP : ∀ n, ∀ i ∈ Jf (s n), N ⊆ P i := fun n i hi z hz =>
    (hQf _ (hJc _)).2 i hi (mem_iInter.2 fun j => ((hchain n).2 j (mem_iInter₂.1 hz _ j)).2)
  refine ⟨⋃ n, Jf (s n), countable_iUnion fun n => hJc (s n), ?_⟩
  intro a ha
  obtain ⟨i, hai⟩ := mem_iUnion.1 ha
  refine mem_closure_iff.2 fun O hO haO => ?_
  set M : Set K := (fun y => a * y) ⁻¹' O with hM
  have hMo : IsOpen M := hO.preimage (continuous_const.mul continuous_id)
  have hM1 : (1 : K) ∈ M := by simpa [hM] using haO
  -- some stage lies inside `M * N`
  obtain ⟨k, hk⟩ : ∃ k, closure (s k k) ⊆ M * N := by
    refine exists_subset_nhds_of_compactSpace (Antitone.directed_ge fun p q hpq =>
      closure_mono (hmono hpq hpq)) (fun _ => isClosed_closure)
      ((hMo.mul_right).mem_nhdsSet.2 ?_)
    intro z hz
    refine ⟨1, hM1, z, mem_iInter₂.2 fun n j => ?_, one_mul z⟩
    have hzk := mem_iInter.1 hz (max n (j + 1))
    exact (hchain n).1.closure_succ_subset j
      (closure_mono (hmono (le_max_left _ _) (le_max_right _ _)) hzk)
  obtain ⟨i', hi', u, hu, hau⟩ := hJs (s k) (hchain k).1 i a hai k
  obtain ⟨m, hm, z, hz, rfl⟩ := hk (subset_closure hu)
  refine ⟨a * m, hm, mem_iUnion₂.2 ⟨i', mem_iUnion.2 ⟨k, hi'⟩, ?_⟩⟩
  have := hPX i' _ hau z⁻¹ (hNP k i' hi' (hNinv z hz))
  simpa [mul_assoc] using this

end TopologyByExample.OpenProblems.Solutions.Moscow

end
end _Consolidated_034

-- Source: PairedChains.lean
section _Consolidated_035

/-!
# Paired chains: a $T_0$ space whose homeomorphism group is an uncountable Boolean group

For each `n : ℕ` take two copies of the chain with `n + 1` points, and give the disjoint union of
all these chains the upper-set (Alexandrov) topology. The space is $T_0$. A homeomorphism preserves
the specialization order, so it preserves the number of points below and the number of points above
each point; these two numbers determine the length of the chain and the position in it. Each point
therefore goes to itself or to the corresponding point of the other chain of the same length, so
every homeomorphism is an involution and any two homeomorphisms commute. Swapping the two chains of
length `n + 1` for all `n` in a set `S ⊆ ℕ` is a homeomorphism, and different sets give different
homeomorphisms, so there are uncountably many. A short argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Topology

namespace TopologyByExample.OpenProblems.Solutions.PairedChains


/-- The underlying set with its partial order: for each pair `(n, b)` a chain `Fin (n + 1)`, the
chains being pairwise incomparable. -/
abbrev Base : Type := Σ i : ℕ × Bool, Fin (i.1 + 1)

/-- The space of paired chains: `Base` with the upper-set (Alexandrov) topology. -/
def Space : Type := Σ i : ℕ × Bool, Fin (i.1 + 1)

instance : PartialOrder Space := inferInstanceAs (PartialOrder Base)
instance : TopologicalSpace Space := Topology.upperSet Space
instance : Topology.IsUpperSet Space := ⟨rfl⟩

/-- The point at position `k` of the chain indexed by `i`. -/
def mk (i : ℕ × Bool) (k : Fin (i.1 + 1)) : Space := ⟨i, k⟩

/-- `mk i` is injective. -/
lemma mk_injective (i : ℕ × Bool) : Function.Injective (mk i) :=
  fun _ _ h => sigma_mk_injective (β := fun i : ℕ × Bool => Fin (i.1 + 1)) h

/-- The index `(n, b)` of the chain containing a point. -/
def idx (x : Space) : ℕ × Bool := Sigma.fst (β := fun i : ℕ × Bool => Fin (i.1 + 1)) x
/-- The position of a point in its chain. -/
def pos (x : Space) : ℕ := (Sigma.snd (β := fun i : ℕ × Bool => Fin (i.1 + 1)) x).val

/-- Homeomorphisms preserve and reflect the order (the specialization order). -/
lemma le_iff_of_homeo (h : Space ≃ₜ Space) (x y : Space) : h x ≤ h y ↔ x ≤ y := by
  rw [← Topology.IsUpperSet.specializes_iff_le, ← Topology.IsUpperSet.specializes_iff_le,
    h.isInducing.specializes_iff]

/-- The space is $T_0$. -/
instance : T0Space Space := by
  refine ⟨fun a b hab => ?_⟩
  exact le_antisymm (Topology.IsUpperSet.specializes_iff_le.mp hab.specializes')
    (Topology.IsUpperSet.specializes_iff_le.mp hab.specializes)

/-- The points below `mk i k` are those of the chain `i` at positions at most `k`. -/
lemma Iic_eq (i : ℕ × Bool) (k : Fin (i.1 + 1)) :
    {y : Space | y ≤ mk i k} = mk i '' Set.Iic k := by
  ext y
  constructor
  · rintro (⟨_, a, _, h⟩ : Sigma.LE _ _)
    exact ⟨a, h, rfl⟩
  · rintro ⟨a, h, rfl⟩
    exact Sigma.LE.fiber _ _ _ h

/-- The points above `mk i k` are those of the chain `i` at positions at least `k`. -/
lemma Ici_eq (i : ℕ × Bool) (k : Fin (i.1 + 1)) :
    {y : Space | mk i k ≤ y} = mk i '' Set.Ici k := by
  ext y
  constructor
  · rintro (⟨_, _, a, h⟩ : Sigma.LE _ _)
    exact ⟨a, h, rfl⟩
  · rintro ⟨a, h, rfl⟩
    exact Sigma.LE.fiber _ _ _ h

/-- Number of points below a point. -/
lemma ncard_Iic (x : Space) : {y : Space | y ≤ x}.ncard = pos x + 1 := by
  obtain ⟨i, k⟩ := x
  change {y : Space | y ≤ mk i k}.ncard = k.val + 1
  rw [Iic_eq, Set.ncard_image_of_injective _ (mk_injective i), ← Finset.coe_Iic,
    Set.ncard_coe_finset, Fin.card_Iic]

/-- Number of points above a point. -/
lemma ncard_Ici (x : Space) : {y : Space | x ≤ y}.ncard = (idx x).1 + 1 - pos x := by
  obtain ⟨i, k⟩ := x
  change {y : Space | mk i k ≤ y}.ncard = i.1 + 1 - k.val
  rw [Ici_eq, Set.ncard_image_of_injective _ (mk_injective i), ← Finset.coe_Ici,
    Set.ncard_coe_finset, Fin.card_Ici]

/-- Homeomorphisms preserve the number of points below a point. -/
lemma ncard_Iic_homeo (h : Space ≃ₜ Space) (x : Space) :
    {y : Space | y ≤ h x}.ncard = {y : Space | y ≤ x}.ncard := by
  have : {y : Space | y ≤ h x} = h '' {y | y ≤ x} := by
    ext y
    refine ⟨fun hy => ⟨h.symm y, ?_, h.apply_symm_apply y⟩, ?_⟩
    · rw [Set.mem_ofPred_eq, ← le_iff_of_homeo h, h.apply_symm_apply]; exact hy
    rintro ⟨z, hz, rfl⟩
    exact (le_iff_of_homeo h z x).mpr hz
  rw [this, Set.ncard_image_of_injective _ h.injective]

/-- Homeomorphisms preserve the number of points above a point. -/
lemma ncard_Ici_homeo (h : Space ≃ₜ Space) (x : Space) :
    {y : Space | h x ≤ y}.ncard = {y : Space | x ≤ y}.ncard := by
  have : {y : Space | h x ≤ y} = h '' {y | x ≤ y} := by
    ext y
    refine ⟨fun hy => ⟨h.symm y, ?_, h.apply_symm_apply y⟩, ?_⟩
    · rw [Set.mem_ofPred_eq, ← le_iff_of_homeo h, h.apply_symm_apply]; exact hy
    rintro ⟨z, hz, rfl⟩
    exact (le_iff_of_homeo h x z).mpr hz
  rw [this, Set.ncard_image_of_injective _ h.injective]

/-- Homeomorphisms preserve the length index and the position. -/
lemma homeo_key (h : Space ≃ₜ Space) (x : Space) :
    (idx (h x)).1 = (idx x).1 ∧ pos (h x) = pos x := by
  have h1 := ncard_Iic_homeo h x
  have h2 := ncard_Ici_homeo h x
  rw [ncard_Iic, ncard_Iic] at h1
  rw [ncard_Ici, ncard_Ici] at h2
  have a : pos (h x) < (idx (h x)).1 + 1 := (h x).2.isLt
  have b : pos x < (idx x).1 + 1 := x.2.isLt
  omega


/-- Flip the colour of the chains whose length index lies in `S`. -/
noncomputable def flipOn (S : Set ℕ) : Space → Space
  | ⟨⟨n, b⟩, k⟩ => mk ⟨n, xor b (@decide (n ∈ S) (Classical.dec _))⟩ k

/-- Flip the colour of every chain. -/
def flip : Space → Space
  | ⟨⟨n, b⟩, k⟩ => mk ⟨n, !b⟩ k

/-- `flip` is an involution. -/
lemma flip_flip (x : Space) : flip (flip x) = x := by
  obtain ⟨⟨n, b⟩, k⟩ := x
  cases b <;> rfl

/-- `flip` has no fixed point. -/
lemma flip_ne (x : Space) : flip x ≠ x := by
  obtain ⟨⟨n, b⟩, k⟩ := x
  intro h
  have := congrArg idx h
  simp [flip, mk, idx] at this

/-- `flipOn S` is an involution. -/
lemma flipOn_flipOn (S : Set ℕ) (x : Space) : flipOn S (flipOn S x) = x := by
  obtain ⟨⟨n, b⟩, k⟩ := x
  simp only [flipOn, mk]
  cases b <;> cases (@decide (n ∈ S) (Classical.dec _)) <;> rfl

/-- `flipOn S` is monotone. -/
lemma flipOn_monotone (S : Set ℕ) : Monotone (flipOn S) := by
  rintro _ _ ⟨⟨n, b⟩, k, l, h⟩
  exact Sigma.LE.fiber _ _ _ h

/-- The homeomorphism flipping the chains indexed by `S`. -/
noncomputable def flipHomeo (S : Set ℕ) : Space ≃ₜ Space where
  toFun := flipOn S
  invFun := flipOn S
  left_inv := flipOn_flipOn S
  right_inv := flipOn_flipOn S
  continuous_toFun := (Topology.IsUpperSet.monotone_iff_continuous).mp (flipOn_monotone S)
  continuous_invFun := (Topology.IsUpperSet.monotone_iff_continuous).mp (flipOn_monotone S)

/-- Distinct sets of indices give distinct homeomorphisms. -/
lemma flipHomeo_injective : Function.Injective flipHomeo := by
  intro S T h
  ext n
  have h1 : flipOn S (mk ⟨n, false⟩ 0) = flipOn T (mk ⟨n, false⟩ 0) :=
    DFunLike.congr_fun h (mk ⟨n, false⟩ 0)
  have h2 := congrArg (fun x : Space => (idx x).2) h1
  simp only [flipOn, mk, idx, Bool.false_xor] at h2
  exact decide_eq_decide.mp h2

/-- A point with the same length index and position as `x` is `x` or `flip x`. -/
lemma eq_or_eq_flip {x y : Space} (h1 : (idx y).1 = (idx x).1) (h2 : pos y = pos x) :
    y = x ∨ y = flip x := by
  obtain ⟨⟨n, b⟩, k⟩ := x
  obtain ⟨⟨m, c⟩, l⟩ := y
  simp only [idx, pos] at h1 h2
  subst h1
  have hl : l = k := Fin.ext h2
  subst hl
  cases b <;> cases c <;> first | exact Or.inl rfl | exact Or.inr rfl

/-- Every homeomorphism maps each point to itself or to its flip. -/
lemma homeo_eq_or (h : Space ≃ₜ Space) (x : Space) : h x = x ∨ h x = flip x :=
  eq_or_eq_flip (homeo_key h x).1 (homeo_key h x).2

/-- Every homeomorphism commutes with `flip`. -/
lemma homeo_flip (h : Space ≃ₜ Space) (x : Space) : h (flip x) = flip (h x) := by
  rcases homeo_eq_or h x with hx | hx <;> rcases homeo_eq_or h (flip x) with hy | hy
  · rw [hy, hx]
  · exact absurd (h.injective (hy.trans (flip_flip x) |>.trans hx.symm)) (flip_ne x)
  · exact absurd (h.injective (hy.trans hx.symm)) (flip_ne x)
  · rw [hy, hx, flip_flip]

/-- Every homeomorphism of the space is an involution. -/
theorem torsion : TopologyByExample.TorsionHomeomorphismGroup Space := by
  refine ⟨fun h => ⟨2, two_pos, funext fun x => ?_⟩⟩
  change h (h x) = x
  rcases homeo_eq_or h x with hx | hx
  · rw [hx, hx]
  · rw [hx, homeo_flip, hx, flip_flip]

/-- Any two homeomorphisms of the space commute. -/
theorem abelian : TopologyByExample.AbelianHomeomorphismGroup Space := by
  refine ⟨fun f g => Homeomorph.ext fun x => ?_⟩
  change g (f x) = f (g x)
  rcases homeo_eq_or f x with hf | hf <;> rcases homeo_eq_or g x with hg | hg
  · rw [hf, hg, hf]
  · rw [hf, hg, homeo_flip, hf]
  · rw [hf, hg, homeo_flip, hg, hf]
  · rw [hf, hg, homeo_flip, homeo_flip, hf, hg]

/-- The space has uncountably many homeomorphisms. -/
theorem not_countable : ¬ TopologyByExample.CountableHomeomorphismGroup Space := by
  rintro ⟨hc⟩
  have : Countable (Set ℕ) := flipHomeo_injective.countable
  obtain ⟨f, hf⟩ := exists_surjective_nat (Set ℕ)
  exact Function.cantor_surjective f hf

/-- The space has infinitely many homeomorphisms. -/
theorem not_finite : ¬ TopologyByExample.FiniteHomeomorphismGroup Space := by
  rintro ⟨hf⟩
  exact not_countable ⟨inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.PairedChains

end
end _Consolidated_035

-- Source: PermTopology/Pointwise.lean
section _Consolidated_036

/-!
# The topology of pointwise convergence on a symmetric group

For a type `X`, the topology of pointwise convergence on `Equiv.Perm X` is the topology inherited
from the product `X → X` of copies of the discrete space `X`. It is generated by the sets
`{g | g x = y}` for `x y : X`. It is a Hausdorff group topology.

Mathlib puts no topology on `Equiv.Perm X`, so the topology is introduced here as a definition,
not an instance.

## Main definitions and results

* `Equiv.Perm.pointwiseTopology X`: the topology of pointwise convergence on `Equiv.Perm X`.
* `Equiv.Perm.isTopologicalGroup_pointwiseTopology`: it is a group topology.
* `Equiv.Perm.t2Space_pointwiseTopology`: it is Hausdorff.
* `Equiv.Perm.pointwiseTopology_eq_induced`: for discrete `X`, it is induced by the coercion
  `Equiv.Perm X → X → X` from the product topology.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set TopologicalSpace Topology

namespace Equiv.Perm

variable (X : Type*)

/-- The topology of pointwise convergence on `Equiv.Perm X`, generated by the sets
`{g | g x = y}`. -/
@[instance_reducible]
def pointwiseTopology : TopologicalSpace (Equiv.Perm X) :=
  generateFrom {U | ∃ x y : X, U = {g : Equiv.Perm X | g x = y}}

variable {X}

theorem isOpen_pointwiseTopology_setOf_apply_eq (x y : X) :
    IsOpen[pointwiseTopology X] {g : Equiv.Perm X | g x = y} :=
  isOpen_generateFrom_of_mem ⟨x, y, rfl⟩

/-- A topology on `Equiv.Perm X` is finer than the pointwise topology exactly when every set
`{g | g x = y}` is open in it. -/
theorem le_pointwiseTopology_iff {t : TopologicalSpace (Equiv.Perm X)} :
    t ≤ pointwiseTopology X ↔ ∀ x y : X, IsOpen[t] {g : Equiv.Perm X | g x = y} := by
  rw [pointwiseTopology, le_generateFrom_iff_subset_isOpen]
  constructor
  · intro h x y
    exact h ⟨x, y, rfl⟩
  · rintro h _ ⟨x, y, rfl⟩
    exact h x y

/-- The topology of pointwise convergence makes `Equiv.Perm X` a topological group. -/
theorem isTopologicalGroup_pointwiseTopology :
    @IsTopologicalGroup (Equiv.Perm X) (pointwiseTopology X) _ := by
  let := pointwiseTopology X
  refine { continuous_mul := ?_, continuous_inv := ?_ }
  · refine continuous_generateFrom_iff.2 ?_
    rintro _ ⟨x, y, rfl⟩
    have : (fun p : Equiv.Perm X × Equiv.Perm X => p.1 * p.2) ⁻¹' {g | g x = y} =
        ⋃ z : X, (Prod.fst ⁻¹' {g : Equiv.Perm X | g z = y}) ∩
          (Prod.snd ⁻¹' {g : Equiv.Perm X | g x = z}) := by
      ext p
      simp only [mem_preimage, mem_ofPred_eq, Perm.coe_mul, Function.comp_apply, mem_iUnion,
        mem_inter_iff]
      exact ⟨fun h => ⟨p.2 x, h, rfl⟩, fun ⟨z, h₁, h₂⟩ => h₂ ▸ h₁⟩
    rw [this]
    exact isOpen_iUnion fun z =>
      ((isOpen_pointwiseTopology_setOf_apply_eq z y).preimage continuous_fst).inter
        ((isOpen_pointwiseTopology_setOf_apply_eq x z).preimage continuous_snd)
  · refine continuous_generateFrom_iff.2 ?_
    rintro _ ⟨x, y, rfl⟩
    have : (fun g : Equiv.Perm X => g⁻¹) ⁻¹' {g | g x = y} = {g | g y = x} := by
      ext g
      simp only [mem_preimage, mem_ofPred_eq]
      exact Perm.inv_eq_iff_eq.trans eq_comm
    rw [this]
    exact isOpen_pointwiseTopology_setOf_apply_eq y x

/-- The topology of pointwise convergence on `Equiv.Perm X` is Hausdorff. -/
theorem t2Space_pointwiseTopology : @T2Space (Equiv.Perm X) (pointwiseTopology X) := by
  let := pointwiseTopology X
  refine ⟨fun g h hgh => ?_⟩
  obtain ⟨x, hx⟩ : ∃ x, g x ≠ h x := by
    by_contra! H
    exact hgh (Equiv.ext H)
  refine ⟨{k | k x = g x}, {k | k x = h x}, isOpen_pointwiseTopology_setOf_apply_eq _ _,
    isOpen_pointwiseTopology_setOf_apply_eq _ _, rfl, rfl, ?_⟩
  rw [Set.disjoint_left]
  intro k hk hk'
  exact hx (hk.symm.trans hk')

/-- The topology of pointwise convergence is induced by the coercion `Equiv.Perm X → X → X`,
where `X → X` is the product of copies of the discrete space `X`. -/
theorem pointwiseTopology_eq_induced [TopologicalSpace X] [DiscreteTopology X] :
    pointwiseTopology X = TopologicalSpace.induced (fun g : Equiv.Perm X => ⇑g) inferInstance := by
  apply le_antisymm
  · let := pointwiseTopology X
    refine continuous_iff_le_induced.1 (continuous_pi fun x => ?_)
    exact continuous_discrete_rng.2 fun y => isOpen_pointwiseTopology_setOf_apply_eq x y
  · rw [le_pointwiseTopology_iff]
    intro x y
    exact isOpen_induced_iff.2 ⟨(fun f : X → X => f x) ⁻¹' {y},
      (isOpen_discrete {y}).preimage (continuous_apply x), rfl⟩

end Equiv.Perm

end
end _Consolidated_036

-- Source: PermTopology/Zariski.lean
section _Consolidated_037

/-!
# The Zariski and Markov topologies of a group

Let `G` be a group. A *word* with constants in `G` in one variable is a finite list of letters,
each a constant `c : G`, the variable `x`, or its inverse `x⁻¹`; it is encoded as a list
`w : List (G ⊕ Bool)`, where `Sum.inl c` is the constant `c`, `Sum.inr true` is `x` and
`Sum.inr false` is `x⁻¹`. Its value `evalWord w x` at `x : G` is the product of its letters.
The *elementary algebraic set* of `w` is its solution set `{x | evalWord w x = 1}`.

* The *Zariski topology* `zariskiTopology G` is the topology whose closed sets are generated by
  the elementary algebraic sets. Its closed sets are exactly the intersections of finite unions
  of elementary algebraic sets (`isClosed_zariskiTopology_iff`).
* A set `F ⊆ G` is *unconditionally closed* if it is closed in every Hausdorff group topology on
  `G`. The *Markov topology* `markovTopology G` is the intersection of all Hausdorff group
  topologies on `G`; its closed sets are the unconditionally closed sets
  (`isClosed_markovTopology_iff`).

Every elementary algebraic set is closed in every `T₁` group topology, so the Zariski topology is
coarser than the Markov topology (`markovTopology_le_zariskiTopology`; recall that in Mathlib
`t₁ ≤ t₂` means that `t₁` is finer than `t₂`).

Two-sided translations `x ↦ a * x * b` and the inversion are continuous for the Zariski topology,
since substituting `a * x * b` or `x⁻¹` for the variable of a word gives another word.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set TopologicalSpace Topology

namespace TopologyByExample.GroupTopologies

variable {G : Type*} [Group G]

/-- The value at `x` of a letter of a word: a constant, `x`, or `x⁻¹`. -/
def wordLetter (x : G) : G ⊕ Bool → G
  | Sum.inl c => c
  | Sum.inr true => x
  | Sum.inr false => x⁻¹

@[simp] theorem wordLetter_inl (x c : G) : wordLetter x (Sum.inl c) = c := rfl

@[simp] theorem wordLetter_inr_true (x : G) : wordLetter x (Sum.inr true) = x := rfl

@[simp] theorem wordLetter_inr_false (x : G) : wordLetter x (Sum.inr false) = x⁻¹ := rfl

/-- The value of the word `w` at `x`: the product of its letters, read from left to right. -/
def evalWord (w : List (G ⊕ Bool)) (x : G) : G :=
  w.foldl (fun acc t => acc * wordLetter x t) 1

/-- The elementary algebraic set of the word `w`: the set of solutions of `w = 1`. -/
def elementarySet (w : List (G ⊕ Bool)) : Set G :=
  {x | evalWord w x = 1}

theorem foldl_mul_wordLetter (w : List (G ⊕ Bool)) (x c : G) :
    w.foldl (fun acc t => acc * wordLetter x t) c = c * (w.map (wordLetter x)).prod := by
  induction w generalizing c with
  | nil => simp
  | cons t w ih => simp [ih, mul_assoc]

theorem evalWord_eq_prod (w : List (G ⊕ Bool)) (x : G) :
    evalWord w x = (w.map (wordLetter x)).prod := by
  simp [evalWord, foldl_mul_wordLetter]

@[simp] theorem evalWord_nil (x : G) : evalWord [] x = 1 := rfl

@[simp] theorem evalWord_cons (t : G ⊕ Bool) (w : List (G ⊕ Bool)) (x : G) :
    evalWord (t :: w) x = wordLetter x t * evalWord w x := by
  simp [evalWord_eq_prod]

@[simp] theorem evalWord_append (w₁ w₂ : List (G ⊕ Bool)) (x : G) :
    evalWord (w₁ ++ w₂) x = evalWord w₁ x * evalWord w₂ x := by
  simp [evalWord_eq_prod]

@[simp] theorem mem_elementarySet {w : List (G ⊕ Bool)} {x : G} :
    x ∈ elementarySet w ↔ evalWord w x = 1 := Iff.rfl

/-- The letters obtained by substituting `a * x * b` for the variable `x` in a letter. -/
def shiftLetter (a b : G) : G ⊕ Bool → List (G ⊕ Bool)
  | Sum.inl c => [Sum.inl c]
  | Sum.inr true => [Sum.inl a, Sum.inr true, Sum.inl b]
  | Sum.inr false => [Sum.inl b⁻¹, Sum.inr false, Sum.inl a⁻¹]

/-- The word obtained by substituting `a * x * b` for the variable `x`. -/
def shiftWord (a b : G) (w : List (G ⊕ Bool)) : List (G ⊕ Bool) :=
  w.flatMap (shiftLetter a b)

theorem evalWord_shiftWord (a b : G) (w : List (G ⊕ Bool)) (x : G) :
    evalWord (shiftWord a b w) x = evalWord w (a * x * b) := by
  induction w with
  | nil => rfl
  | cons t w ih =>
    rw [shiftWord, List.flatMap_cons, evalWord_append, ← shiftWord, ih, evalWord_cons]
    congr 1
    rcases t with c | _ | _ <;> simp [shiftLetter, mul_assoc]

/-- The word obtained by substituting `x⁻¹` for the variable `x`. -/
def invWord (w : List (G ⊕ Bool)) : List (G ⊕ Bool) :=
  w.map (Sum.map id not)

theorem evalWord_invWord (w : List (G ⊕ Bool)) (x : G) :
    evalWord (invWord w) x = evalWord w x⁻¹ := by
  induction w with
  | nil => rfl
  | cons t w ih =>
    rw [invWord, List.map_cons, evalWord_cons, ← invWord, ih, evalWord_cons]
    congr 1
    rcases t with c | _ | _ <;> simp

variable (G) in
/-- The Zariski topology of a group `G`: the topology generated by the complements of the
elementary algebraic sets. -/
@[instance_reducible]
def zariskiTopology : TopologicalSpace G :=
  generateFrom {U | ∃ w : List (G ⊕ Bool), U = (elementarySet w)ᶜ}

theorem isOpen_zariskiTopology_compl_elementarySet (w : List (G ⊕ Bool)) :
    IsOpen[zariskiTopology G] (elementarySet w)ᶜ :=
  isOpen_generateFrom_of_mem ⟨w, rfl⟩

theorem isClosed_zariskiTopology_elementarySet (w : List (G ⊕ Bool)) :
    IsClosed[zariskiTopology G] (elementarySet w) :=
  @IsClosed.mk _ (zariskiTopology G) _ (isOpen_zariskiTopology_compl_elementarySet w)

/-- A topology on `G` is finer than the Zariski topology exactly when every elementary algebraic
set is closed in it. -/
theorem le_zariskiTopology_iff {t : TopologicalSpace G} :
    t ≤ zariskiTopology G ↔ ∀ w : List (G ⊕ Bool), IsClosed[t] (elementarySet w) := by
  rw [zariskiTopology, le_generateFrom_iff_subset_isOpen]
  constructor
  · intro h w
    exact ⟨h ⟨w, rfl⟩⟩
  · rintro h _ ⟨w, rfl⟩
    exact (h w).isOpen_compl

/-- The closed sets of the Zariski topology are exactly the intersections of finite unions of
elementary algebraic sets. -/
theorem isClosed_zariskiTopology_iff {F : Set G} :
    IsClosed[zariskiTopology G] F ↔
      ∃ ℱ : Set (Finset (List (G ⊕ Bool))), F = ⋂ S ∈ ℱ, ⋃ w ∈ S, elementarySet w := by
  classical
  constructor
  · intro hF
    -- Every Zariski-open set is a union of finite intersections of complements of elementary
    -- algebraic sets.
    have key : ∀ U : Set G, IsOpen[zariskiTopology G] U → ∀ g ∈ U,
        ∃ W : Finset (List (G ⊕ Bool)), (∀ w ∈ W, g ∉ elementarySet w) ∧
          ∀ x, (∀ w ∈ W, x ∉ elementarySet w) → x ∈ U := by
      intro U hU
      induction hU with
      | basic s hs =>
        obtain ⟨w, rfl⟩ := hs
        intro g hg
        exact ⟨{w}, by simpa using hg, fun x hx => by simpa using hx⟩
      | univ => exact fun g _ => ⟨∅, by simp, fun x _ => mem_univ x⟩
      | inter s t _ _ ihs iht =>
        rintro g ⟨hgs, hgt⟩
        obtain ⟨W₁, hg₁, hW₁⟩ := ihs g hgs
        obtain ⟨W₂, hg₂, hW₂⟩ := iht g hgt
        refine ⟨W₁ ∪ W₂, fun w hw => ?_, fun x hx => ⟨hW₁ x fun w hw => hx w ?_,
          hW₂ x fun w hw => hx w ?_⟩⟩
        · rcases Finset.mem_union.1 hw with hw | hw
          exacts [hg₁ w hw, hg₂ w hw]
        · exact Finset.mem_union_left _ hw
        · exact Finset.mem_union_right _ hw
      | sUnion S _ ih =>
        rintro g ⟨s, hs, hgs⟩
        obtain ⟨W, hg, hW⟩ := ih s hs g hgs
        exact ⟨W, hg, fun x hx => ⟨s, hs, hW x hx⟩⟩
    refine ⟨{W | F ⊆ ⋃ w ∈ W, elementarySet w}, ?_⟩
    apply Subset.antisymm
    · exact subset_iInter₂ fun W hW => hW
    · intro g hg
      by_contra hgF
      obtain ⟨W, hgW, hW⟩ := key Fᶜ hF.isOpen_compl g hgF
      have hFW : F ⊆ ⋃ w ∈ W, elementarySet w := by
        intro x hx
        by_contra hx'
        simp only [mem_iUnion, not_exists] at hx'
        exact hW x hx' hx
      have := mem_iInter₂.1 hg W hFW
      simp only [mem_iUnion] at this
      obtain ⟨w, hw, hgw⟩ := this
      exact hgW w hw hgw
  · rintro ⟨ℱ, rfl⟩
    refine @isClosed_biInter _ _ (zariskiTopology G) _ _ fun S _ => ?_
    exact @isClosed_biUnion_finset _ _ (zariskiTopology G) _ _ fun w _ =>
      isClosed_zariskiTopology_elementarySet w

/-- Two-sided translations `x ↦ a * x * b` are continuous for the Zariski topology. -/
theorem continuous_zariskiTopology_mul_mul (a b : G) :
    Continuous[zariskiTopology G, zariskiTopology G] (fun x => a * x * b) := by
  refine continuous_generateFrom_iff.2 ?_
  rintro _ ⟨w, rfl⟩
  have : (fun x => a * x * b) ⁻¹' (elementarySet w)ᶜ = (elementarySet (shiftWord a b w))ᶜ := by
    ext x
    simp [evalWord_shiftWord]
  rw [this]
  exact isOpen_zariskiTopology_compl_elementarySet _

/-- Left translations are continuous for the Zariski topology. -/
theorem continuous_zariskiTopology_mul_left (a : G) :
    Continuous[zariskiTopology G, zariskiTopology G] (fun x => a * x) := by
  simpa using continuous_zariskiTopology_mul_mul a (1 : G)

/-- Inversion is continuous for the Zariski topology. -/
theorem continuous_zariskiTopology_inv :
    Continuous[zariskiTopology G, zariskiTopology G] (fun x : G => x⁻¹) := by
  refine continuous_generateFrom_iff.2 ?_
  rintro _ ⟨w, rfl⟩
  have : (fun x : G => x⁻¹) ⁻¹' (elementarySet w)ᶜ = (elementarySet (invWord w))ᶜ := by
    ext x
    simp [evalWord_invWord]
  rw [this]
  exact isOpen_zariskiTopology_compl_elementarySet _

/-- For a two-sided translation, the interior for the Zariski topology commutes with taking
preimages. -/
theorem interior_zariskiTopology_preimage_mul_mul (a b : G) (s : Set G) :
    @interior G (zariskiTopology G) ((fun x => a * x * b) ⁻¹' s) =
      (fun x => a * x * b) ⁻¹' @interior G (zariskiTopology G) s := by
  let := zariskiTopology G
  let e : G ≃ₜ G :=
    { toFun := fun x => a * x * b
      invFun := fun x => a⁻¹ * x * b⁻¹
      left_inv := fun x => by simp [mul_assoc]
      right_inv := fun x => by simp [mul_assoc]
      continuous_toFun := continuous_zariskiTopology_mul_mul a b
      continuous_invFun := continuous_zariskiTopology_mul_mul a⁻¹ b⁻¹ }
  exact (e.preimage_interior s).symm

/-- The set of `x` with `x * a * x⁻¹ ≠ b` is open for the Zariski topology. -/
theorem isOpen_zariskiTopology_setOf_conj_ne (a b : G) :
    IsOpen[zariskiTopology G] {x : G | x * a * x⁻¹ ≠ b} := by
  have : {x : G | x * a * x⁻¹ ≠ b} =
      (elementarySet [Sum.inr true, Sum.inl a, Sum.inr false, Sum.inl b⁻¹])ᶜ := by
    ext x
    have h : evalWord [Sum.inr true, Sum.inl a, Sum.inr false, Sum.inl b⁻¹] x =
        x * a * x⁻¹ * b⁻¹ := by simp [mul_assoc]
    rw [mem_compl_iff, mem_elementarySet, h, mul_inv_eq_one]
    rfl
  rw [this]
  exact isOpen_zariskiTopology_compl_elementarySet _

/-- The set of `x` with `(x * c * x⁻¹) * b * (x * c * x⁻¹)⁻¹ ≠ a` is open for the Zariski
topology. -/
theorem isOpen_zariskiTopology_setOf_conj_conj_ne (a b c : G) :
    IsOpen[zariskiTopology G] {x : G | (x * c * x⁻¹) * b * (x * c * x⁻¹)⁻¹ ≠ a} := by
  have : {x : G | (x * c * x⁻¹) * b * (x * c * x⁻¹)⁻¹ ≠ a} =
      (elementarySet [Sum.inr true, Sum.inl c, Sum.inr false, Sum.inl b, Sum.inr true,
        Sum.inl c⁻¹, Sum.inr false, Sum.inl a⁻¹])ᶜ := by
    ext x
    have h : evalWord [Sum.inr true, Sum.inl c, Sum.inr false, Sum.inl b, Sum.inr true,
        Sum.inl c⁻¹, Sum.inr false, Sum.inl a⁻¹] x =
        (x * c * x⁻¹) * b * (x * c * x⁻¹)⁻¹ * a⁻¹ := by simp [mul_assoc]
    rw [mem_compl_iff, mem_elementarySet, h, mul_inv_eq_one]
    rfl
  rw [this]
  exact isOpen_zariskiTopology_compl_elementarySet _

/-- A subgroup containing a nonempty Zariski-open set is Zariski-open. -/
theorem isOpen_zariskiTopology_subgroup {H : Subgroup G} {V : Set G}
    (hV : IsOpen[zariskiTopology G] V) (hne : V.Nonempty) (hVH : V ⊆ H) :
    IsOpen[zariskiTopology G] (H : Set G) := by
  let := zariskiTopology G
  obtain ⟨v, hv⟩ := hne
  refine isOpen_iff_forall_mem_open.2 fun k hk => ?_
  refine ⟨(fun x => v * k⁻¹ * x) ⁻¹' V, fun x hx => ?_,
    hV.preimage (continuous_zariskiTopology_mul_left (v * k⁻¹)), by simpa using hv⟩
  have h₁ : v * k⁻¹ * x ∈ H := hVH hx
  have h₂ : k * v⁻¹ ∈ H := H.mul_mem hk (H.inv_mem (hVH hv))
  have := H.mul_mem h₂ h₁
  simpa [mul_assoc] using this

/-- A finite union of closed sets with empty interiors has empty interior. -/
theorem interior_biUnion_finset_eq_empty {X ι : Type*} [TopologicalSpace X] (s : Finset ι)
    (f : ι → Set X) (hc : ∀ i ∈ s, IsClosed (f i)) (he : ∀ i ∈ s, interior (f i) = ∅) :
    interior (⋃ i ∈ s, f i) = ∅ := by
  classical
  induction s using Finset.induction_on with
  | empty => simp
  | insert i s hi ih =>
    rw [Finset.set_biUnion_insert, interior_union_isClosed_of_interior_empty
      (hc i (Finset.mem_insert_self i s))]
    · exact he i (Finset.mem_insert_self i s)
    · exact ih (fun j hj => hc j (Finset.mem_insert_of_mem hj))
        (fun j hj => he j (Finset.mem_insert_of_mem hj))

/-! ### Comparison with group topologies -/

/-- In a topological group, the value of a word is a continuous function of the variable. -/
theorem continuous_evalWord [TopologicalSpace G] [IsTopologicalGroup G] (w : List (G ⊕ Bool)) :
    Continuous (evalWord w) := by
  suffices h : ∀ f : G → G, Continuous f →
      Continuous fun x => w.foldl (fun acc t => acc * wordLetter x t) (f x) from
    h _ continuous_const
  induction w with
  | nil => exact fun f hf => hf
  | cons t w ih =>
    intro f hf
    refine ih (fun x => f x * wordLetter x t) (hf.mul ?_)
    rcases t with c | _ | _ <;> simp only [wordLetter] <;> fun_prop

/-- Every `T₁` group topology is finer than the Zariski topology. -/
theorem le_zariskiTopology [t : TopologicalSpace G] [IsTopologicalGroup G] [T1Space G] :
    t ≤ zariskiTopology G :=
  le_zariskiTopology_iff.2 fun w => isClosed_singleton.preimage (continuous_evalWord w)

/-- A subset of a group is unconditionally closed if it is closed in every Hausdorff group
topology. -/
def IsUnconditionallyClosed (F : Set G) : Prop :=
  ∀ t : TopologicalSpace G, @IsTopologicalGroup G t _ → @T2Space G t → IsClosed[t] F

variable (G) in
/-- The Markov topology of a group `G`: the intersection of all Hausdorff group topologies on
`G`, that is, their supremum in Mathlib's order on topologies. -/
@[instance_reducible]
def markovTopology : TopologicalSpace G :=
  sSup {t | @IsTopologicalGroup G t _ ∧ @T2Space G t}

/-- The closed sets of the Markov topology are exactly the unconditionally closed sets. -/
theorem isClosed_markovTopology_iff {F : Set G} :
    IsClosed[markovTopology G] F ↔ IsUnconditionallyClosed F := by
  rw [markovTopology, isClosed_sSup_iff]
  exact ⟨fun h t ht ht2 => h t ⟨ht, ht2⟩, fun h t ht => h t ht.1 ht.2⟩

/-- Every Hausdorff group topology is finer than the Markov topology. -/
theorem le_markovTopology [t : TopologicalSpace G] [IsTopologicalGroup G] [T2Space G] :
    t ≤ markovTopology G :=
  le_sSup ⟨inferInstance, inferInstance⟩

/-- The Markov topology is finer than the Zariski topology. -/
theorem markovTopology_le_zariskiTopology : markovTopology G ≤ zariskiTopology G :=
  sSup_le fun t ⟨ht, ht2⟩ => @le_zariskiTopology G _ t ht (@T2Space.t1Space G t ht2)

/-- A Zariski-closed set is unconditionally closed. -/
theorem IsUnconditionallyClosed.of_isClosed_zariskiTopology {F : Set G}
    (hF : IsClosed[zariskiTopology G] F) : IsUnconditionallyClosed F :=
  isClosed_markovTopology_iff.1 (hF.mono markovTopology_le_zariskiTopology)

end TopologyByExample.GroupTopologies

end
end _Consolidated_037

-- Source: PointInvariantHomogeneity.lean
section _Consolidated_038

/-!
# Points that no autohomeomorphism can exchange

Shared lemmas for TBE-OP-5557, 5616, 5653, 5654 and 5658. If no autohomeomorphism sends a point
`x` to a point `y ≠ x`, then the space is neither bihomogeneous nor strongly 2-homogeneous. Two
ways to see that no autohomeomorphism sends `x` to `y` are recorded:

* `x` is isolated and `y` is not;
* in a densely ordered conditionally complete linear order with its order topology, `x` is the
  least element and `y` lies strictly between two points: the complement of `x` is connected, while
  the complement of `y` is not.

All arguments are short and standard; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.PointInvariantHomogeneity

open Set Topology TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- If no autohomeomorphism sends `x` to `y`, the space is not bihomogeneous. -/
theorem not_bihomogeneousSpace_of_forall_ne {x y : X} (hxy : ∀ h : X ≃ₜ X, h x ≠ y) :
    ¬BihomogeneousSpace X := fun h ↦ by
  obtain ⟨k, hk, -⟩ := h.out x y
  exact hxy k hk

/-- If no autohomeomorphism sends `x` to `y ≠ x`, the space is not strongly 2-homogeneous. -/
theorem not_stronglyTwoHomogeneousSpace_of_forall_ne {x y : X} (hne : x ≠ y)
    (hxy : ∀ h : X ≃ₜ X, h x ≠ y) : ¬StronglyTwoHomogeneousSpace X := fun h ↦ by
  obtain ⟨k, hk, -⟩ := h.out x y y x hne hne.symm
  exact hxy k hk

/-- An autohomeomorphism sends isolated points to isolated points. -/
theorem forall_ne_of_isOpen_singleton {x y : X} (hx : IsOpen ({x} : Set X))
    (hy : ¬IsOpen ({y} : Set X)) (h : X ≃ₜ X) : h x ≠ y := fun hxy ↦
  hy (by simpa [image_singleton, hxy] using h.isOpenMap _ hx)

/-- In a densely ordered conditionally complete linear order with its order topology, no
autohomeomorphism sends the least element `a` to a point `b` with `c < b < d`: the complement of
`a` is connected, while that of `b` is not. -/
theorem forall_ne_of_isBot {Y : Type*} [ConditionallyCompleteLinearOrder Y] [DenselyOrdered Y]
    [TopologicalSpace Y] [OrderTopology Y] {a b c d : Y} (ha : IsBot a) (hcb : c < b)
    (hbd : b < d) (h : Y ≃ₜ Y) : h a ≠ b := by
  intro hab
  have hcompl : ({a}ᶜ : Set Y) = Ioi a := by
    ext z
    simp only [mem_compl_iff, mem_singleton_iff, mem_Ioi]
    exact ⟨fun hz ↦ lt_of_le_of_ne (ha z) (Ne.symm hz), fun hz ↦ hz.ne'⟩
  have himg : h '' ({a}ᶜ : Set Y) = {b}ᶜ := by
    rw [image_compl_eq h.bijective, image_singleton, hab]
  have hpre : IsPreconnected ({b}ᶜ : Set Y) := by
    rw [← himg, hcompl]
    exact isPreconnected_Ioi.image _ h.continuous.continuousOn
  have hoc := isPreconnected_iff_ordConnected.1 hpre
  exact hoc.out (x := c) (y := d) hcb.ne hbd.ne' ⟨hcb.le, hbd.le⟩ rfl

/-- Every autohomeomorphism of the long ray fixes its least point. -/
theorem longRay_homeo_bot (h : LongRay ≃ₜ LongRay) : h ⊥ = ⊥ := by
  by_contra hne
  obtain ⟨d, hd⟩ := exists_gt (h ⊥)
  exact forall_ne_of_isBot isBot_bot (bot_lt_iff_ne_bot.2 hne) hd h rfl

end TopologyByExample.OpenProblems.Solutions.PointInvariantHomogeneity

end
end _Consolidated_038

-- Source: PolResidual.lean
section _Consolidated_039

/-!
# Residual avoidance of intervals in fiber images

Containing any fixed interval in a fiber image is a closed condition on continuous
maps into the unit interval when the domain and codomain of the underlying map
are compact. Testing nondegenerate intervals with rational endpoints suffices.
If maps taking only finitely many values on each fiber are dense, each of these
closed conditions is nowhere dense. The maps whose fiber images contain no
nondegenerate interval therefore form a comeagre Gδ set.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.PolResidual

section ClosedConditions

variable {X Y : Type} [TopologicalSpace X] [CompactSpace X]
  [TopologicalSpace Y] [CompactSpace Y] [T2Space Y] {f : X → Y}

omit [CompactSpace Y] in
private theorem isClosed_has_fiber_value (hf : Continuous f) (t : ℝ) :
    IsClosed {p : C(X, unitInterval) × Y | t ∈ (fun x ↦ (p.1 x : ℝ)) '' (f ⁻¹' {p.2})} := by
  let A : Set ((C(X, unitInterval) × Y) × X) := {p | f p.2 = p.1.2 ∧ (p.1.1 p.2 : ℝ) = t}
  have hA : IsClosed A :=
    (isClosed_eq (hf.comp continuous_snd) (continuous_snd.comp continuous_fst)).inter
      (isClosed_eq (continuous_subtypeVal.comp
        ((continuous_fst.comp continuous_fst).eval continuous_snd)) continuous_const)
  have he : {p : C(X, unitInterval) × Y | t ∈ (fun x ↦ (p.1 x : ℝ)) '' (f ⁻¹' {p.2})} =
      Prod.fst '' A := by
    ext p
    constructor
    · rintro ⟨x, hx, he⟩
      exact ⟨(p, x), ⟨hx, he⟩, rfl⟩
    · rintro ⟨⟨q, x⟩, ⟨hx, he⟩, rfl⟩
      exact ⟨x, hx, he⟩
  rw [he]
  exact isClosedMap_fst_of_compactSpace A hA

/-- The maps whose image of some fiber contains a given closed interval. -/
private def containsInterval (f : X → Y) (a b : ℝ) : Set C(X, unitInterval) :=
  {u | ∃ y : Y, Icc a b ⊆ (fun x ↦ (u x : ℝ)) '' (f ⁻¹' {y})}

private theorem isClosed_containsInterval (hf : Continuous f) (a b : ℝ) :
    IsClosed (containsInterval f a b) := by
  let A : Set (C(X, unitInterval) × Y) :=
    ⋂ t ∈ Icc a b, {p | t ∈ (fun x ↦ (p.1 x : ℝ)) '' (f ⁻¹' {p.2})}
  have hA : IsClosed A := isClosed_iInter fun t ↦ isClosed_iInter fun _ ↦
    isClosed_has_fiber_value hf t
  have he : containsInterval f a b = Prod.fst '' A := by
    ext u
    constructor
    · rintro ⟨y, hy⟩
      exact ⟨(u, y), mem_iInter₂.mpr fun t ht ↦ hy ht, rfl⟩
    · rintro ⟨⟨v, y⟩, hv, rfl⟩
      exact ⟨y, fun _ ht ↦ mem_iInter₂.mp hv _ ht⟩
  rw [he]
  exact isClosedMap_fst_of_compactSpace A hA

private abbrev RatInterval := {p : ℚ × ℚ // p.1 < p.2}

omit [CompactSpace X] [TopologicalSpace Y] [CompactSpace Y] [T2Space Y] in
private theorem no_interval_eq_iInter (f : X → Y) :
    {u : C(X, unitInterval) |
      ∀ y : Y, ∀ a b : ℝ, a < b → ¬ Icc a b ⊆ (fun x ↦ (u x : ℝ)) '' (f ⁻¹' {y})} =
      ⋂ p : RatInterval, (containsInterval f (p.val.1 : ℝ) (p.val.2 : ℝ))ᶜ := by
  ext u
  constructor
  · intro hu
    apply mem_iInter.mpr
    intro p
    rintro ⟨y, hy⟩
    exact hu y _ _ (Rat.cast_lt.mpr p.property) hy
  · intro hu y a b hab hsub
    obtain ⟨r, har, hrb⟩ := exists_rat_btwn hab
    obtain ⟨s, hrs, hsb⟩ := exists_rat_btwn hrb
    let p : RatInterval := ⟨(r, s), Rat.cast_lt.mp hrs⟩
    exact mem_iInter.mp hu p ⟨y, (Icc_subset_Icc har.le hsb.le).trans hsub⟩

/-- The maps whose fiber images contain no nondegenerate interval form a Gδ set. -/
theorem isGδ_no_interval (hf : Continuous f) :
    IsGδ {u : C(X, unitInterval) |
      ∀ y : Y, ∀ a b : ℝ, a < b → ¬ Icc a b ⊆ (fun x ↦ (u x : ℝ)) '' (f ⁻¹' {y})} := by
  rw [no_interval_eq_iInter]
  exact IsGδ.iInter_of_isOpen fun p ↦ (isClosed_containsInterval hf _ _).isOpen_compl

end ClosedConditions

/-- If maps taking finitely many values on each fiber are dense, then the maps whose
fiber images contain no nondegenerate interval form a comeagre set. -/
theorem comeager_no_interval {X Y : Type} [TopologicalSpace X] [CompactSpace X]
    [TopologicalSpace Y] [CompactSpace Y] [T2Space Y]
    {f : X → Y} (hf : Continuous f)
    (h : Dense {u : C(X, unitInterval) | ∀ y : Y, (u '' (f ⁻¹' {y})).Finite}) :
    IsMeagre ({u : C(X, unitInterval) |
      ∀ y : Y, ∀ a b : ℝ, a < b → ¬ Icc a b ⊆ (fun x ↦ (u x : ℝ)) '' (f ⁻¹' {y})}ᶜ) := by
  rw [no_interval_eq_iInter, compl_iInter]
  simp only [compl_compl]
  refine isMeagre_iUnion fun p ↦ ?_
  have hc := isClosed_containsInterval hf (p.val.1 : ℝ) (p.val.2 : ℝ)
  have hd : Dense (containsInterval f (p.val.1 : ℝ) (p.val.2 : ℝ))ᶜ :=
    h.mono fun u hu ↦ by
      intro hyu
      obtain ⟨y, hy⟩ := hyu
      have hfin : ((fun x ↦ (u x : ℝ)) '' (f ⁻¹' {y})).Finite := by
        simpa only [image_image, Function.comp_def] using (hu y).image (fun t : unitInterval ↦
          (t : ℝ))
      exact (Icc_infinite (Rat.cast_lt.mpr p.property)).not_finite (hfin.subset hy)
  exact (isClosed_isNowhereDense_iff_compl.mpr ⟨hc.isOpen_compl, hd⟩).2.isMeagre

end TopologyByExample.OpenProblems.Solutions.PolResidual

end
end _Consolidated_039

-- Source: RegularNotCompletelyRegular.lean
section _Consolidated_040

/-!
# Thin compatibility shim re-exporting `TopologyByExample.Spaces.SeqCompactTychonoffCorkscrew`
-/

end _Consolidated_040

-- Source: ScottBool/Bridge.lean
section _Consolidated_041

/-!
# Thin compatibility shim re-exporting `TopologyByExample.Theorems.ScottBoolBridge`
-/

end _Consolidated_041

-- Source: ScottBridge.lean
section _Consolidated_042

/-!
# Thin compatibility shim re-exporting `TopologyByExample.Theorems.ScottBridge`
-/

end _Consolidated_042

-- Source: SigmaProductCantorCube.lean
section _Consolidated_043

/-!
# Thin compatibility shim re-exporting `TopologyByExample.Spaces.SigmaProductCantorCube`
-/

end _Consolidated_043

-- Source: StationaryBaire/BaireStationary.lean
section _Consolidated_044

/-!
# Thin compatibility shim re-exporting `TopologyByExample.Spaces.VanMillPolBaire.BaireStationary`
-/

end _Consolidated_044

-- Source: StationaryBaire/Basic.lean
section _Consolidated_045

/-!
# Thin compatibility shim re-exporting `TopologyByExample.Spaces.VanMillPolBaire.Basic`
-/

end _Consolidated_045

-- Source: StationaryBaire/Product.lean
section _Consolidated_046

/-!
# Thin compatibility shim re-exporting `TopologyByExample.Spaces.VanMillPolBaire.Product`
-/

end _Consolidated_046

-- Source: T2NotUrysohnSeqCompact.lean
section _Consolidated_047

/-!
# Thin compatibility shim re-exporting `TopologyByExample.Spaces.SeqCompactNonUrysohn`
-/

end _Consolidated_047

-- Source: TbeOp0080/ClosingOff.lean
section _Consolidated_048

/-!
# Thin compatibility shim re-exporting `TopologyByExample.Theorems.DeLaVega.ClosingOff`
-/

end _Consolidated_048

-- Source: TbeOp0080/GdeltaDensity.lean
section _Consolidated_049

/-!
# Thin compatibility shim re-exporting `TopologyByExample.Theorems.DeLaVega.GdeltaDensity`
-/

end _Consolidated_049

-- Source: TbeOp0080/Pseudobase.lean
section _Consolidated_050

/-!
# Thin compatibility shim re-exporting `TopologyByExample.Theorems.DeLaVega.Pseudobase`
-/

end _Consolidated_050

-- Source: TbeOp0080/Traces.lean
section _Consolidated_051

/-!
# Thin compatibility shim re-exporting `TopologyByExample.Theorems.DeLaVega.Traces`
-/

end _Consolidated_051

-- Source: TbeOp0265/CantorCube.lean
section _Consolidated_052

/-!
# Thin compatibility shim re-exporting `TopologyByExample.Spaces.DowVanMillEDDowker.CantorCube`
-/

end _Consolidated_052

-- Source: TbeOp0265/Main.lean
section _Consolidated_053

/-!
# Thin compatibility shim re-exporting `TopologyByExample.Spaces.DowVanMillEDDowker.Main`
-/

end _Consolidated_053
