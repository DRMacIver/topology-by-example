/-
Copyright (c) 2026 David R. MacIver, Evgenii Pavlov, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Evgenii Pavlov, Deklan Webster
-/
module

public import Mathlib.AlgebraicTopology.FundamentalGroupoid.Product
public import Mathlib.AlgebraicTopology.FundamentalGroupoid.SimplyConnected
public import Mathlib.Basic.Denumerable
public import Mathlib.MeasureTheory.Measure.Haar.Basic
public import Mathlib.Order.CountableDenseLinearOrder
public import Mathlib.Order.Ideal
public import Mathlib.Topology.AlexandrovDiscrete
public import Mathlib.Topology.Algebra.Group.Basic
public import Mathlib.Topology.Algebra.Group.Quotient
public import Mathlib.Topology.Algebra.IsUniformGroup.Basic
import Mathlib.Topology.Algebra.IsUniformGroup.Defs
public import Mathlib.Topology.Algebra.Module.Cardinality
public import Mathlib.Topology.Algebra.Ring.Real
public import Mathlib.Topology.Bases
public import Mathlib.Topology.Compactness.Paracompact
public import Mathlib.Topology.Compactness.SigmaCompact
public import Mathlib.Topology.EMetricSpace.Paracompact
public import Mathlib.Topology.Homeomorph.Lemmas
public import Mathlib.Topology.Homotopy.HomotopyGroup
public import Mathlib.Topology.Homotopy.Product
public import Mathlib.Topology.MetricSpace.Pseudo.Pi
public import Mathlib.Topology.Metrizable.Uniformity
public import Mathlib.Topology.NhdsKer
public import Mathlib.Topology.NoetherianSpace
public import Mathlib.Topology.Order.Compact
public import Mathlib.Topology.Order.MonotoneContinuity
public import Mathlib.Topology.UniformSpace.CompactConvergence
import Mathlib.Topology.UniformSpace.Uniformizable
public import Mathlib.Topology.UnitInterval
public import TopologyByExample.Spaces.General.Bundle05
import all TopologyByExample.Spaces.General.Bundle02
public import TopologyByExample.Spaces.RealAndMetric.Bundle04
public import TopologyByExample.Spaces.CofiniteAndFilter.Bundle01
public import TopologyByExample.Theorems.General.Bundle01
public import TopologyByExample.Theorems.General.Bundle02
public import TopologyByExample.Theorems.General.Bundle04
import all TopologyByExample.Theorems.General.Bundle05
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.Paracompactness
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.SetTheoretic.Bundle01
public import TopologyByExample.Theorems.SigmaLocallyFiniteBase

/-!
# `TopologyByExample.Theorems.HomeomorphismGroups.Bundle01`

Consolidated from 23 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Theorems.CompactGroupCcc
section _Consolidated_001

/-!
# Compact topological groups satisfy the countable chain condition

Every compact space admitting a compatible topological group structure has a finite Haar measure
that is strictly positive on every nonempty open set, and therefore satisfies the countable chain
condition.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set MeasureTheory

namespace TopologyByExample

/-- Every compact space admitting a compatible topological group structure satisfies the countable
chain condition. -/
theorem compact_admitsGroup_implies_ccc {X : Type*} [TopologicalSpace X]
    [CompactSpace X] [hG : AdmitsTopologicalGroupStructure X] :
    ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable := by
  intro S hS hdisj
  rcases isEmpty_or_nonempty X with hEmpty | hNonempty
  · have hSe : S = ∅ := eq_empty_iff_forall_notMem.mpr fun s hs =>
      let ⟨x, _⟩ := (hS s hs).2; hEmpty.false x
    rw [hSe]
    exact countable_empty
  · obtain ⟨grp, htop⟩ := hG.out
    let : Group X := grp
    have : IsTopologicalGroup X := htop
    borelize X
    let K₀ : TopologicalSpace.PositiveCompacts X := ⟨⟨univ, isCompact_univ⟩, by simp⟩
    let μ : Measure X := Measure.haarMeasure K₀
    have hprob : IsProbabilityMeasure μ := ⟨Measure.haarMeasure_self (K₀ := K₀)⟩
    have hpos : ∀ s ∈ S, 0 < μ s := fun s hs => (hS s hs).1.measure_pos μ (hS s hs).2
    -- Decompose `S` into layers `S_n = {s ∈ S | (n + 1)⁻¹ ≤ μ s}`, each of which is finite.
    let layer (n : ℕ) : Set (Set X) := {s ∈ S | ((n + 1 : ℕ) : ENNReal)⁻¹ ≤ μ s}
    have hcov : S ⊆ ⋃ n : ℕ, layer n := by
      intro s hs
      have h0 : μ s ≠ 0 := (hpos s hs).ne'
      obtain ⟨n, hn⟩ := ENNReal.exists_inv_nat_lt h0
      exact mem_iUnion.mpr ⟨n, hs, le_of_lt (lt_of_le_of_lt
        (ENNReal.inv_le_inv.mpr (by exact_mod_cast Nat.le_succ n)) hn)⟩
    refine (countable_iUnion fun n => ?_).mono hcov
    refine Set.Finite.countable ?_
    by_contra hinf
    have hinf' : Infinite (layer n) := Set.infinite_coe_iff.mpr hinf
    let f := Infinite.natEmbedding (layer n)
    have hf_inj : Function.Injective f := f.injective
    let F : Finset ℕ := Finset.range (n + 2)
    have hdisjF : (F : Set ℕ).PairwiseDisjoint (fun k => (f k).val) := fun i _ j _ hij =>
      hdisj (f i).property.1 (f j).property.1 (fun h => hij (hf_inj (Subtype.ext h)))
    have hmeasF : ∀ k ∈ F, MeasurableSet (f k).val := fun k _ =>
      (hS (f k).val (f k).property.1).1.measurableSet
    have hsum : ∑ k ∈ F, μ (f k).val ≤ 1 := by
      rw [← measure_biUnion_finset hdisjF hmeasF]
      calc μ (⋃ k ∈ F, (f k).val) ≤ μ univ := measure_mono (subset_univ _)
        _ = 1 := hprob.measure_univ
    have hlow : ((n + 2 : ℕ) : ENNReal) * ((n + 1 : ℕ) : ENNReal)⁻¹ ≤ ∑ k ∈ F, μ (f k).val := by
      calc ((n + 2 : ℕ) : ENNReal) * ((n + 1 : ℕ) : ENNReal)⁻¹
          = ∑ _k ∈ F, ((n + 1 : ℕ) : ENNReal)⁻¹ := by simp [F]
        _ ≤ ∑ k ∈ F, μ (f k).val := Finset.sum_le_sum fun k _ => (f k).property.2
    have hle : ((n + 2 : ℕ) : ENNReal) * ((n + 1 : ℕ) : ENNReal)⁻¹ ≤ 1 := hlow.trans hsum
    have hne0 : ((n + 1 : ℕ) : ENNReal) ≠ 0 := Nat.cast_ne_zero.mpr (Nat.succ_ne_zero n)
    have hnetop : ((n + 1 : ℕ) : ENNReal) ≠ ⊤ := ENNReal.natCast_ne_top (n + 1)
    have hmul : ((n + 2 : ℕ) : ENNReal) ≤ ((n + 1 : ℕ) : ENNReal) := by
      calc ((n + 2 : ℕ) : ENNReal)
          = ((n + 2 : ℕ) : ENNReal) * ((n + 1 : ℕ) : ENNReal)⁻¹ * ((n + 1 : ℕ) : ENNReal) := by
            rw [mul_assoc, ENNReal.inv_mul_cancel hne0 hnetop, mul_one]
        _ ≤ 1 * ((n + 1 : ℕ) : ENNReal) := mul_le_mul_left hle _
        _ = ((n + 1 : ℕ) : ENNReal) := one_mul _
    have hnat : n + 2 ≤ n + 1 := Nat.cast_le.mp hmul
    omega

end TopologyByExample

end

end _Consolidated_001

-- Source: TopologyByExample.Theorems.CompatibleGroupSeparation
section _Consolidated_002

/-!
# Complete regularity of spaces supporting a topological group structure

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample

/-- A compatible group structure supplies a compatible right uniformity. -/
theorem completelyRegularSpace_of_admitsGroup {X : Type*} [TopologicalSpace X]
    [AdmitsTopologicalGroupStructure X] : CompletelyRegularSpace X := by
  obtain ⟨g, h⟩ := AdmitsTopologicalGroupStructure.out (X := X)
  let := IsTopologicalGroup.rightUniformSpace X
  exact UniformSpace.toCompletelyRegularSpace

end TopologyByExample

end

end _Consolidated_002

-- Source: TopologyByExample.Theorems.CountableSharpAction
section _Consolidated_003

/-!
# Counting autohomeomorphisms of uniquely homogeneous spaces

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.HomeoGroups

/-- In a nonempty uniquely homogeneous space evaluation at one point determines
the entire homeomorphism. -/
theorem countable_uniquelyHomogeneous_countableHomeo {X : Type*} [TopologicalSpace X]
    [Countable X] [UniquelyHomogeneousSpace X] : CountableHomeomorphismGroup X := by
  rcases isEmpty_or_nonempty X with h | h
  · have : Subsingleton (X ≃ₜ X) := ⟨fun f g ↦ Homeomorph.ext fun x ↦ isEmptyElim x⟩
    exact ⟨inferInstance⟩
  obtain ⟨x⟩ := h
  exact ⟨Function.Injective.countable (f := fun g : X ≃ₜ X ↦ g x) fun f g he ↦
    (UniquelyHomogeneousSpace.out x (g x)).unique he rfl⟩

end TopologyByExample.HomeoGroups

end

end _Consolidated_003

-- Source: TopologyByExample.Theorems.DenseIntervalHomeomorphisms
section _Consolidated_004

/-!
# Prescribing a countable dense set on an arc

An order isomorphism between dense subsets of the unit interval extends by
lower cuts to an order isomorphism of the whole interval. Cantor's countable
dense-order theorem then supplies endpoint-preserving homeomorphisms mapping
any prescribed countable dense interior set onto another.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Topology unitInterval

namespace TopologyByExample.DendriteTheory

/-- Extend an order isomorphism of dense interval subsets using lower cuts. -/
def denseOrderExtension {D E : Set I} (e : D ≃o E) (x : I) : I :=
  sSup {y | ∃ d : D, d.val ≤ x ∧ (e d).val = y}

/-- The lower-cut extension is monotone. -/
theorem monotone_denseOrderExtension {D E : Set I} (e : D ≃o E) :
    Monotone (denseOrderExtension e) := by
  intro x y hxy
  apply sSup_le_sSup
  rintro z ⟨d, hd, rfl⟩
  exact ⟨d, hd.trans hxy, rfl⟩

/-- The lower-cut extension agrees with the original order isomorphism. -/
theorem denseOrderExtension_apply {D E : Set I} (e : D ≃o E) (d : D) :
    denseOrderExtension e d.val = (e d).val := by
  apply le_antisymm
  · apply sSup_le
    rintro y ⟨b, hb, rfl⟩
    exact e.monotone hb
  · exact le_sSup ⟨d, le_rfl, rfl⟩

/-- Density of the original domain makes the lower-cut extension strictly increasing. -/
theorem strictMono_denseOrderExtension {D E : Set I} (e : D ≃o E) (hD : Dense D) :
    StrictMono (denseOrderExtension e) := by
  intro x y hxy
  obtain ⟨d, hd, hxd, hdy⟩ := hD.exists_between hxy
  obtain ⟨b, hb, hdb, hby⟩ := hD.exists_between hdy
  calc
    denseOrderExtension e x ≤ denseOrderExtension e d :=
      monotone_denseOrderExtension e hxd.le
    _ = (e ⟨d, hd⟩).val := denseOrderExtension_apply e ⟨d, hd⟩
    _ < (e ⟨b, hb⟩).val := e.strictMono hdb
    _ = denseOrderExtension e b := (denseOrderExtension_apply e ⟨b, hb⟩).symm
    _ ≤ denseOrderExtension e y := monotone_denseOrderExtension e hby.le

/-- The range of the extension contains the prescribed dense target set. -/
theorem denseRange_denseOrderExtension {D E : Set I} (e : D ≃o E) (hE : Dense E) :
    DenseRange (denseOrderExtension e) := by
  apply hE.mono
  intro y hy
  refine ⟨(e.symm ⟨y, hy⟩).val, ?_⟩
  rw [denseOrderExtension_apply]
  simp

/-- A monotone lower-cut extension with dense target is continuous. -/
theorem continuous_denseOrderExtension {D E : Set I} (e : D ≃o E) (hE : Dense E) :
    Continuous (denseOrderExtension e) :=
  (monotone_denseOrderExtension e).continuous_of_denseRange
    (denseRange_denseOrderExtension e hE)

/-- Compactness and density make the lower-cut extension onto the whole interval. -/
theorem surjective_denseOrderExtension {D E : Set I} (e : D ≃o E) (hE : Dense E) :
    Function.Surjective (denseOrderExtension e) := by
  apply range_eq_univ.mp
  rw [← (isCompact_range (continuous_denseOrderExtension e hE)).isClosed.closure_eq]
  exact (denseRange_denseOrderExtension e hE).closure_eq

/-- The actual order isomorphism extending an isomorphism of dense interval subsets. -/
def intervalOrderIso {D E : Set I} (e : D ≃o E) (hD : Dense D) (hE : Dense E) : I ≃o I :=
  StrictMono.orderIsoOfSurjective (denseOrderExtension e)
    (strictMono_denseOrderExtension e hD) (surjective_denseOrderExtension e hE)

/-- The extended interval isomorphism carries the specified set exactly onto its target. -/
theorem intervalOrderIso_image {D E : Set I} (e : D ≃o E) (hD : Dense D) (hE : Dense E) :
    intervalOrderIso e hD hE '' D = E := by
  ext y
  constructor
  · rintro ⟨x, hx, rfl⟩
    change denseOrderExtension e x ∈ E
    rw [denseOrderExtension_apply e ⟨x, hx⟩]
    exact (e ⟨x, hx⟩).property
  · intro hy
    refine ⟨(e.symm ⟨y, hy⟩).val, (e.symm ⟨y, hy⟩).property, ?_⟩
    change denseOrderExtension e _ = y
    rw [denseOrderExtension_apply]
    simp

/-- A dense subset of the interval inherits a dense linear order. -/
theorem denselyOrdered_dense_subset {D : Set I} (hD : Dense D) : DenselyOrdered D := by
  constructor
  intro x y hxy
  obtain ⟨z, hz, hxz, hzy⟩ := hD.exists_between hxy
  exact ⟨⟨z, hz⟩, hxz, hzy⟩

/-- A dense interval subset omitting the left endpoint has no least element. -/
theorem noMinOrder_dense_subset {D : Set I} (hD : Dense D)
    (hzero : ∀ x ∈ D, 0 < x) : NoMinOrder D := by
  constructor
  intro x
  obtain ⟨y, hy, _, hyx⟩ := hD.exists_between (hzero x.val x.property)
  exact ⟨⟨y, hy⟩, hyx⟩

/-- A dense interval subset omitting the right endpoint has no greatest element. -/
theorem noMaxOrder_dense_subset {D : Set I} (hD : Dense D)
    (hone : ∀ x ∈ D, x < 1) : NoMaxOrder D := by
  constructor
  intro x
  obtain ⟨y, hy, hxy, _⟩ := hD.exists_between (hone x.val x.property)
  exact ⟨⟨y, hy⟩, hxy⟩

/-- Two countable dense interior sets can be matched by an increasing interval homeomorphism. -/
theorem exists_interval_homeomorph_countable_dense {D E : Set I}
    (hDc : D.Countable) (hEc : E.Countable) (hD : Dense D) (hE : Dense E)
    (hDint : ∀ x ∈ D, 0 < x ∧ x < 1) (hEint : ∀ x ∈ E, 0 < x ∧ x < 1) :
    ∃ e : I ≃ₜ I, e 0 = 0 ∧ e 1 = 1 ∧ e '' D = E := by
  let : Countable D := hDc.to_subtype
  let : Countable E := hEc.to_subtype
  let : Nonempty D := hD.nonempty.to_subtype
  let : Nonempty E := hE.nonempty.to_subtype
  let : DenselyOrdered D := denselyOrdered_dense_subset hD
  let : DenselyOrdered E := denselyOrdered_dense_subset hE
  let : NoMinOrder D := noMinOrder_dense_subset hD (fun x hx ↦ (hDint x hx).1)
  let : NoMinOrder E := noMinOrder_dense_subset hE (fun x hx ↦ (hEint x hx).1)
  let : NoMaxOrder D := noMaxOrder_dense_subset hD (fun x hx ↦ (hDint x hx).2)
  let : NoMaxOrder E := noMaxOrder_dense_subset hE (fun x hx ↦ (hEint x hx).2)
  obtain ⟨e⟩ := Order.iso_of_countable_dense D E
  refine ⟨(intervalOrderIso e hD hE).toHomeomorph, ?_, ?_, intervalOrderIso_image e hD hE⟩
  · exact (intervalOrderIso e hD hE).map_bot
  · exact (intervalOrderIso e hD hE).map_top

end TopologyByExample.DendriteTheory

end
end

end _Consolidated_004

-- Source: TopologyByExample.Theorems.DiscreteFiniteGroups
section _Consolidated_005

/-!
# Grouping a discrete compact-open family

Grouping the members of a discrete family preserves discreteness. Finite groups
of compact clopen sets remain compact and clopen. The Nyikos extension groups the
pieces at heights at most the designated height of a new point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X] {ι : Type*} {κ : ι → Type*}

/-- The unions within separate groups of a discrete family form a discrete family. -/
theorem IsDiscreteFamily.sigma_iUnion {F : (Σ i, κ i) → Set X} (hF : IsDiscreteFamily F) :
    IsDiscreteFamily (fun i ↦ ⋃ j, F ⟨i, j⟩) := by
  intro x
  obtain ⟨U, hUo, hxU, hU⟩ := hF x
  refine ⟨U, hUo, hxU, ?_⟩
  rintro i k ⟨y, hyU, hy⟩ ⟨z, hzU, hz⟩
  obtain ⟨j, hyj⟩ := mem_iUnion.1 hy
  obtain ⟨l, hzl⟩ := mem_iUnion.1 hz
  exact congrArg Sigma.fst (hU ⟨i, j⟩ ⟨k, l⟩ ⟨y, hyU, hyj⟩ ⟨z, hzU, hzl⟩)

/-- Finite groups of compact members remain compact. -/
theorem isCompact_finite_group [∀ i, Finite (κ i)] {F : (Σ i, κ i) → Set X}
    (hF : ∀ s, IsCompact (F s)) (i : ι) : IsCompact (⋃ j, F ⟨i, j⟩) :=
  isCompact_iUnion (fun j ↦ hF ⟨i, j⟩)

/-- Finite groups of clopen members remain clopen. -/
theorem isClopen_finite_group [∀ i, Finite (κ i)] {F : (Σ i, κ i) → Set X}
    (hF : ∀ s, IsClopen (F s)) (i : ι) : IsClopen (⋃ j, F ⟨i, j⟩) :=
  ⟨isClosed_iUnion_of_finite (fun j ↦ (hF ⟨i, j⟩).isClosed),
    isOpen_iUnion (fun j ↦ (hF ⟨i, j⟩).isOpen)⟩

end TopologyByExample

end

end _Consolidated_005

-- Source: TopologyByExample.Theorems.FirstCountableGroup
section _Consolidated_006

/-!
# Birkhoff–Kakutani pseudometrizability of first-countable topological groups

We prove that every first-countable topological group is pseudometrizable
(`pseudoMetrizableSpace_of_isTopologicalGroup_firstCountable`) via its right uniformity
`IsTopologicalGroup.rightUniformSpace`, and that every pseudometrizable space admits a
`σ`-locally finite base (`sigmaLocallyFiniteBase_of_pseudoMetrizableSpace`).

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace
open scoped Uniformity

namespace TopologyByExample

/-- Birkhoff–Kakutani theorem: every first-countable topological group is pseudometrizable. -/
theorem pseudoMetrizableSpace_of_isTopologicalGroup_firstCountable
    {G : Type*} [TopologicalSpace G] [Group G] [IsTopologicalGroup G]
    [FirstCountableTopology G] : PseudoMetrizableSpace G := by
  let : UniformSpace G := IsTopologicalGroup.rightUniformSpace G
  have : (𝓤 G).IsCountablyGenerated := by
    have heq : 𝓤 G = comap (fun p : G × G ↦ p.2 * p.1⁻¹) (𝓝 1) := rfl
    rw [heq]
    infer_instance
  let : PseudoMetricSpace G := UniformSpace.pseudoMetricSpace G
  infer_instance

/-- Every pseudometrizable space admits a `σ`-locally finite base. -/
theorem sigmaLocallyFiniteBase_of_pseudoMetrizableSpace
    {X : Type*} [TopologicalSpace X] [PseudoMetrizableSpace X] :
    SigmaLocallyFiniteBase X := by
  let : PseudoMetricSpace X := pseudoMetrizableSpacePseudoMetric X
  have href : ∀ n : ℕ, ∃ (V : X → Set X),
      (∀ i, IsOpen (V i)) ∧ (⋃ i, V i = univ) ∧ LocallyFinite V ∧
      ∀ i, V i ⊆ Metric.ball i (1 / ((n : ℝ) + 1)) := by
    intro n
    have hcov : ⋃ x : X, Metric.ball x (1 / ((n : ℝ) + 1)) = univ := by
      rw [eq_univ_iff_forall]
      intro x
      exact mem_iUnion.mpr ⟨x, Metric.mem_ball_self (by positivity)⟩
    exact precise_refinement
      (fun x : X ↦ Metric.ball x (1 / ((n : ℝ) + 1))) (fun _ ↦ Metric.isOpen_ball) hcov
  let B : ℕ → Set (Set X) := fun n ↦ range (href n).choose
  refine ⟨B, ?_, ?_⟩
  · refine isTopologicalBasis_of_isOpen_of_nhds ?_ ?_
    · rintro s hs
      rcases mem_iUnion.mp hs with ⟨n, ⟨i, rfl⟩⟩
      exact (href n).choose_spec.1 i
    · intro x U hxU hUopen
      obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.mp hUopen x hxU
      obtain ⟨n, hn⟩ := exists_nat_gt (2 / ε)
      have hn' : 2 / ((n : ℝ) + 1) < ε := by
        have hpos : (0 : ℝ) < (n : ℝ) + 1 := by positivity
        rw [div_lt_iff₀ hpos]
        have h1 : 2 < (n : ℝ) * ε := (div_lt_iff₀ hε).mp hn
        nlinarith
      have hx_cov : x ∈ ⋃ i, (href n).choose i := by
        rw [(href n).choose_spec.2.1]
        trivial
      rcases mem_iUnion.mp hx_cov with ⟨i, hxi⟩
      have hy := (href n).choose_spec.2.2.2 i
      refine ⟨(href n).choose i, mem_iUnion.mpr ⟨n, ⟨i, rfl⟩⟩, hxi, fun z hz ↦ ?_⟩
      apply hball
      rw [Metric.mem_ball]
      have h1 : dist z i < 1 / ((n : ℝ) + 1) := Metric.mem_ball.mp (hy hz)
      have h2 : dist x i < 1 / ((n : ℝ) + 1) := Metric.mem_ball.mp (hy hxi)
      calc dist z x ≤ dist z i + dist i x := dist_triangle z i x
        _ = dist z i + dist x i := by rw [dist_comm i x]
        _ < 1 / ((n : ℝ) + 1) + 1 / ((n : ℝ) + 1) := add_lt_add h1 h2
        _ = 2 / ((n : ℝ) + 1) := by ring
        _ < ε := hn'
  · intro n x
    obtain ⟨U, hU, hfin⟩ := (href n).choose_spec.2.2.1 x
    refine ⟨U, hU, ?_⟩
    let V := (href n).choose
    have hsub : {b : B n | (b.val ∩ U).Nonempty} ⊆
        (fun i : X ↦ (⟨V i, ⟨i, rfl⟩⟩ : B n)) '' {i | (V i ∩ U).Nonempty} := by
      rintro ⟨s, ⟨i, rfl⟩⟩ hs
      exact ⟨i, hs, rfl⟩
    exact (hfin.image _).subset hsub

end TopologyByExample

end

end _Consolidated_006

-- Source: TopologyByExample.Theorems.FundamentalGroupTransfer
section _Consolidated_007

/-!
# Fundamental groups and homeomorphisms, products and regrouping

* `MulEquiv.piCongrLeft`, `MulEquiv.piCongrLeft'`: transport of a product of groups along an
  equivalence of the index types;
* `fundamentalGroupoidEquivOfHomeomorph`, `fundamentalGroupMulEquivOfHomeomorph`: a
  homeomorphism induces an equivalence of fundamental groupoids and isomorphisms of fundamental
  groups;
* `fundamentalGroupProdMulEquiv`: the fundamental group of a binary product is the product of
  the fundamental groups; `nonempty_fundamentalGroup_prod_mulEquiv`: a simply connected factor
  does not change the fundamental group;
* `nonempty_mulEquiv_pi_prod`, `nonempty_mulEquiv_pi_prod_of_fibre`: a countable product of
  groups in which every group of a given family occurs infinitely often is isomorphic to the
  product over `J × ℕ` of the family.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open CategoryTheory Set Topology Function

/-! ### Transport of products of groups along an equivalence of indices -/

namespace MulEquiv

/-- Transport dependent functions through an equivalence of the index types: `Equiv.piCongrLeft'`
as a `MulEquiv`. -/
@[simps!]
def piCongrLeft' {ι ι' : Type*} (M : ι → Type*) [∀ i, Mul (M i)] (e : ι ≃ ι') :
    ((i : ι) → M i) ≃* ((i : ι') → M (e.symm i)) where
  toEquiv := Equiv.piCongrLeft' M e
  map_mul' _ _ := rfl

/-- Transport dependent functions through an equivalence of the index types: `Equiv.piCongrLeft`
as a `MulEquiv`. -/
def piCongrLeft {ι ι' : Type*} (M : ι' → Type*) [∀ i, Mul (M i)] (e : ι ≃ ι') :
    ((i : ι) → M (e i)) ≃* ((i : ι') → M i) :=
  (piCongrLeft' M e.symm).symm

end MulEquiv

namespace TopologyByExample

/-! ### Homeomorphisms and products -/

section Transfer

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- A homeomorphism induces an equivalence of fundamental groupoids. -/
def fundamentalGroupoidEquivOfHomeomorph (e : X ≃ₜ Y) :
    FundamentalGroupoid X ≌ FundamentalGroupoid Y :=
  .mk (FundamentalGroupoid.map e.toContinuousMap) (FundamentalGroupoid.map e.symm.toContinuousMap)
    (eqToIso <| by
      rw [← FundamentalGroupoid.map_comp, ← FundamentalGroupoid.map_id]
      congr 1
      ext
      simp)
    (eqToIso <| by
      rw [← FundamentalGroupoid.map_comp, ← FundamentalGroupoid.map_id]
      congr 1
      ext
      simp)

/-- A homeomorphism induces an isomorphism of fundamental groups. -/
def fundamentalGroupMulEquivOfHomeomorph (e : X ≃ₜ Y) (x : X) :
    FundamentalGroup X x ≃* FundamentalGroup Y (e x) :=
  (fundamentalGroupoidEquivOfHomeomorph e).fullyFaithfulFunctor.mulEquivEnd
    (FundamentalGroupoid.mk x)

/-- The fundamental group of a binary product is the product of the fundamental groups: the
isomorphism sends a loop to its two coordinate loops. -/
def fundamentalGroupProdMulEquiv (x : X) (y : Y) :
    FundamentalGroup (X × Y) (x, y) ≃* FundamentalGroup X x × FundamentalGroup Y y where
  toFun g := (FundamentalGroup.map (ContinuousMap.fst) (x, y) g,
    FundamentalGroup.map (ContinuousMap.snd) (x, y) g)
  invFun g := .of (Path.Homotopic.prod g.1.toPath g.2.toPath)
  left_inv g := by
    ext1
    exact Path.Homotopic.prod_projLeft_projRight g.toPath
  right_inv g := by
    ext1
    · ext1
      exact Path.Homotopic.projLeft_prod _ _
    · ext1
      exact Path.Homotopic.projRight_prod _ _
  map_mul' g h := Prod.ext (map_mul _ g h) (map_mul _ g h)

/-- A simply connected factor does not change the fundamental group. -/
def fundamentalGroupProdMulEquivOfSimplyConnected [SimplyConnectedSpace Y] (x : X) (y : Y) :
    FundamentalGroup (X × Y) (x, y) ≃* FundamentalGroup X x :=
  letI : Unique (FundamentalGroup Y y) := uniqueOfSubsingleton 1
  (fundamentalGroupProdMulEquiv x y).trans MulEquiv.prodUnique

/-- If `X` is path connected and `Y` simply connected, the fundamental group of `X × Y` at any
point is isomorphic to that of `X` at any point. -/
theorem nonempty_fundamentalGroup_prod_mulEquiv [PathConnectedSpace X] [SimplyConnectedSpace Y]
    (p : X × Y) (x : X) : Nonempty (FundamentalGroup (X × Y) p ≃* FundamentalGroup X x) :=
  ⟨(FundamentalGroup.fundamentalGroupMulEquivOfPathConnected p (x, p.2)).trans
    (fundamentalGroupProdMulEquivOfSimplyConnected x p.2)⟩

end Transfer

/-! ### Regrouping products of groups -/

section Regroup

variable {J : Type} (G : J → Type*) [∀ j, Mul (G j)]

/-- A countable product in which each factor is isomorphic to `G (c k)` and every fibre of `c`
is infinite is isomorphic to `∏_{(j, n) : J × ℕ} G j`. -/
theorem nonempty_mulEquiv_pi_prod_of_fibre {K : Type} [Countable K] (H : K → Type*)
    [∀ k, Mul (H k)] (c : K → J) (hc : ∀ k, Nonempty (H k ≃* G (c k)))
    (hinf : ∀ j, {k | c k = j}.Infinite) :
    Nonempty ((∀ k, H k) ≃* ∀ p : J × ℕ, G p.1) := by
  have e1 : ∀ j, {k // c k = j} ≃ ℕ := fun j ↦
    have : Infinite {k // c k = j} := (hinf j).to_subtype
    (nonempty_denumerable {k // c k = j}).some.eqv
  let e : K ≃ J × ℕ :=
    (Equiv.sigmaFiberEquiv c).symm.trans ((Equiv.sigmaCongrRight e1).trans
      (Equiv.sigmaEquivProd J ℕ))
  exact ⟨(MulEquiv.piCongrRight fun k ↦ (hc k).some).trans
    (MulEquiv.piCongrLeft (fun p : J × ℕ ↦ G p.1) e)⟩

/-- A countable product in which every factor is isomorphic to some `G j`, for pairwise
non-isomorphic `G j`, each occurring infinitely often, is isomorphic to
`∏_{(j, n) : J × ℕ} G j`. -/
theorem nonempty_mulEquiv_pi_prod (huniq : ∀ j j', Nonempty (G j ≃* G j') → j = j') {K : Type}
    [Countable K] (H : K → Type*) [∀ k, Mul (H k)] (hex : ∀ k, ∃ j, Nonempty (H k ≃* G j))
    (h : ∀ j, {k | Nonempty (H k ≃* G j)}.Infinite) :
    Nonempty ((∀ k, H k) ≃* ∀ p : J × ℕ, G p.1) := by
  choose c hc using hex
  exact nonempty_mulEquiv_pi_prod_of_fibre G H c hc fun j ↦
    (h j).mono fun k hk ↦ huniq _ _ ⟨(hc k).some.symm.trans (Nonempty.some hk)⟩

end Regroup

end TopologyByExample

end

end _Consolidated_007

-- Source: TopologyByExample.Theorems.HomogeneousMoreArithmetic
section _Consolidated_008

/-!
# Distinguishing points by intersections of closures

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample

namespace ArithProgSpace

variable {X : Type*} [TopologicalSpace X] {M : ModulusSet}

private def traps (x y : X) (A : Set X) :=
  ∃ U ∈ 𝓝 x, ∃ V ∈ 𝓝 y, closure U ∩ closure V ⊆ A

private theorem pull {x y : X} {A : Set X} (e : X ≃ₜ X) (h : traps (e x) (e y) A) :
    traps x y (e ⁻¹' A) := by
  obtain ⟨U, hU, V, hV, h⟩ := h
  refine ⟨_, e.continuous.continuousAt.preimage_mem_nhds hU, _,
    e.continuous.continuousAt.preimage_mem_nhds hV, ?_⟩
  rw [← e.preimage_closure, ← e.preimage_closure]
  exact preimage_mono h

private def dominates (x y z : X) := ∀ A, traps x y A → traps x z A

private theorem push {x y z : X} (e : X ≃ₜ X) (h : dominates x y z) :
    dominates (e x) (e y) (e z) := by
  intro A hA
  have ht := h _ (pull e hA)
  have ht' : traps (e.symm (e x)) (e.symm (e z)) (e ⁻¹' A) := by simpa using ht
  have he : e.symm ⁻¹' (e ⁻¹' A) = A := by ext; simp
  simpa only [he] using pull e.symm ht'

private def first (M : ModulusSet) := (mk 1 one_pos : ArithProgSpace M)
private def second (M : ModulusSet) := (mk 2 two_pos : ArithProgSpace M)
private def third (M : ModulusSet) := (mk 3 (by decide) : ArithProgSpace M)

private theorem closure_mod {x y : ArithProgSpace M} {a t : ℕ}
    (ht : M.Mem t) (hc : Nat.Coprime t x.val) (hd : t ∣ a) (hx : x ∈ closure (prog a y)) :
    x.val ≡ y.val [MOD t] := by
  obtain ⟨z, hz, hz'⟩ := (mem_closure_iff_nhds_basis' (hasBasis_nhds x)).1 hx t ⟨ht, hc⟩
  exact (mem_prog.mp hz).symm.trans ((mem_prog.mp hz').of_dvd hd)

private theorem forces_coprime {x z : ArithProgSpace M} {t k d m : ℕ}
    (hk : ∀ p : ℕ, p.Prime → p ∣ m → M.Mem (p ^ k) ∧ p ^ k ∣ t ∧ z.val < p ^ k)
    (hz : 1 < z.val) (hx : x ∈ closure (prog t (first M))) (hx' : x ∈ closure (prog t z))
    (hd : Nat.Coprime d x.val) : Nat.Coprime d m := by
  refine Nat.coprime_of_dvd fun p hp hpd hpm ↦ ?_
  obtain ⟨ht, ht', hlt⟩ := hk p hp hpm
  have hc := (Nat.Coprime.coprime_dvd_left hpd hd).pow_left k
  have he : 1 ≡ z.val [MOD p ^ k] :=
    (closure_mod ht hc ht' hx).symm.trans (closure_mod ht hc ht' hx')
  rw [Nat.ModEq, Nat.mod_eq_of_lt (hz.trans hlt), Nat.mod_eq_of_lt hlt] at he
  exact hz.ne he

private theorem dominates_of_moduli {y z : ArithProgSpace M} (hz : 1 < z.val)
    (h : ∀ m, M.Mem m → Nat.Coprime m y.val → ∃ t k r : ℕ, M.Mem t ∧ Nat.Coprime t z.val ∧
      (∀ p : ℕ, p.Prime → p ∣ r → M.Mem (p ^ k) ∧ p ^ k ∣ t ∧ z.val < p ^ k) ∧
      ∀ d w, Nat.Coprime d w → Nat.Coprime d r → w ≡ y.val [MOD Nat.gcd d m]) :
    dominates (first M) y z := by
  rintro A ⟨U, hu, V, hv, hA⟩
  obtain ⟨m, ⟨hm, hy⟩, hmV⟩ := (hasBasis_nhds y).mem_iff.1 hv
  obtain ⟨t, k, r, ht, htz, hk, hr⟩ := h m hm hy
  refine ⟨U ∩ prog t (first M), inter_mem hu ((hasBasis_nhds _).mem_of_mem
    ⟨ht, Nat.coprime_one_right _⟩), prog t z, (hasBasis_nhds _).mem_of_mem ⟨ht, htz⟩, ?_⟩
  rintro x ⟨hx, hx'⟩
  refine hA ⟨closure_mono inter_subset_left hx, closure_mono hmV ?_⟩
  refine (mem_closure_iff_nhds_basis' (hasBasis_nhds x)).2 fun d ⟨hd, hdx⟩ ↦ ?_
  have hc := forces_coprime hk hz (closure_mono inter_subset_right hx) hx' hdx
  obtain ⟨w, hw, hw', hw''⟩ := exists_pos_modEq_modEq (M.pos hd) (M.pos hm) (hr d x.val hdx hc)
  exact ⟨mk w hw, hw', hw''⟩

private theorem detected {z y : ArithProgSpace M} (h : dominates (third M) y z)
    {k : ℕ} (hk : M.Mem (3 ^ k)) (hy : Nat.Coprime 3 y.val) :
    (if 3 ∣ z.val then 2 else z.val) ≡ y.val [MOD 3 ^ k] := by
  have ht := h (closure (prog (3 ^ k) y))
    ⟨univ, univ_mem, _, (hasBasis_nhds y).mem_of_mem ⟨hk, hy.pow_left k⟩, inter_subset_right⟩
  obtain ⟨U, hu, V, hv, hA⟩ := ht
  obtain ⟨a, ⟨ha, ha3⟩, haU⟩ := (hasBasis_nhds (third M)).mem_iff.1 hu
  obtain ⟨b, ⟨hb, hbz⟩, hbV⟩ := (hasBasis_nhds z).mem_iff.1 hv
  let r := if 3 ∣ z.val then 2 else z.val
  have hr : Nat.Coprime 3 r := by
    dsimp [r]
    split
    · decide
    · exact Nat.prime_three.coprime_iff_not_dvd.2 ‹_›
  obtain ⟨j, t, ht3, rfl⟩ := Nat.exists_eq_pow_mul_and_not_dvd (M.pos hb).ne' 3 (by decide)
  have htc := Nat.prime_three.coprime_iff_not_dvd.2 ht3
  have hcop : Nat.Coprime (a * t) (3 ^ (k + j)) :=
    (Nat.Coprime.mul_right ha3.symm htc).symm.pow_right _
  have hat : 0 < a * t :=
    Nat.mul_pos (M.pos ha) (Nat.pos_of_ne_zero (fun he ↦ ht3 (he ▸ dvd_zero _)))
  obtain ⟨w, hw, hw0, hwr⟩ := exists_pos_modEq_modEq (u := 0) (v := r) hat
    (show 0 < 3 ^ (k + j) by positivity) (by simp [hcop.gcd_eq_one, Nat.ModEq, Nat.mod_one])
  have hd := Nat.modEq_zero_iff_dvd.mp hw0
  have hwj : w ≡ z.val [MOD 3 ^ j] := by
    by_cases hz : 3 ∣ z.val
    · have hj : j = 0 := by
        by_contra hj
        exact (Nat.prime_three.coprime_iff_not_dvd.mp
          (hbz.coprime_dvd_right hz).symm) ((dvd_pow_self 3 hj).trans (dvd_mul_right _ _))
      simp [hj, Nat.ModEq, Nat.mod_one]
    · simpa [r, hz] using hwr.of_dvd (pow_dvd_pow 3 (Nat.le_add_left j k))
  have hwV : mk w hw ∈ closure V := by
    apply closure_mono hbV
    refine (mem_closure_iff_nhds_basis' (hasBasis_nhds _)).2 fun d ⟨hd', hdw⟩ ↦ ?_
    have htd : Nat.Coprime d t := hdw.coprime_dvd_right ((dvd_mul_left t a).trans hd)
    have hc : w ≡ z.val [MOD Nat.gcd d (3 ^ j * t)] := by
      rw [Nat.Coprime.gcd_mul_right_cancel_right _ htd.symm]
      exact hwj.of_dvd (Nat.gcd_dvd_right _ _)
    obtain ⟨v, hv, hv', hv''⟩ := exists_pos_modEq_modEq (M.pos hd') (M.pos hb) hc
    exact ⟨mk v hv, hv', hv''⟩
  have hwU : mk w hw ∈ closure U :=
    closure_mono haU (mem_closure_prog_of_dvd (M.pos ha) _ ((dvd_mul_right a t).trans hd))
  have hwk := hwr.of_dvd (pow_dvd_pow 3 (Nat.le_add_right k j))
  exact hwk.symm.trans (closure_mod (x := mk w hw) hk
    ((coprime_iff_of_modEq hwk).mpr (hr.pow_left k))
    dvd_rfl (hA ⟨hwU, hwV⟩))

private theorem golomb_dominates {y z : GolombSpace} (hz : 1 < z.val)
    (h : ∀ m, Nat.Coprime m y.val → Nat.Coprime m z.val) :
    dominates (first golombModuli) y z := by
  apply dominates_of_moduli hz
  intro m hm hy
  refine ⟨m ^ z.val, z.val, m, pow_pos (golombModuli.pos hm) _, (h m hy).pow_left _, ?_, ?_⟩
  · intro p hp hpm
    exact ⟨pow_pos hp.pos _, pow_dvd_pow_of_dvd hpm _,
      Nat.lt_two_pow_self.trans_le (Nat.pow_le_pow_left hp.two_le _)⟩
  · intro d w _ hc
    simp [hc.gcd_eq_one, Nat.ModEq, Nat.mod_one]

/-- The Golomb space is not homogeneous. -/
theorem _root_.TopologyByExample.GolombSpace.not_homogeneous : ¬ HomogeneousSpace GolombSpace := by
  intro h
  obtain ⟨e, he⟩ := h.out (first golombModuli) (third golombModuli)
  let y := e.symm (first golombModuli)
  have hey : e y = first golombModuli := e.apply_symm_apply _
  have hy : 1 < y.val := by
    have hn : y.val ≠ 1 := by
      intro hn
      have h' : y = first golombModuli := val_injective hn
      rw [h', he] at hey
      exact absurd (congrArg val hey) (by decide)
    have := val_pos y
    omega
  let z : GolombSpace := mk (y.val ^ 2) (by positivity)
  have hz : y.val < z.val := by simp only [z, val_mk]; nlinarith
  have hd := push e (golomb_dominates (y := y) (hy.trans hz) fun _ hc ↦ hc.pow_right 2)
  rw [he, hey] at hd
  have hlt : (e z).val < 3 ^ (e z).val :=
    Nat.lt_two_pow_self.trans_le (Nat.pow_le_pow_left (by decide) _)
  have h1 : 1 < 3 ^ (e z).val := lt_of_le_of_lt (val_pos _) hlt
  have heq := detected hd (k := (e z).val) (show 0 < 3 ^ (e z).val by positivity) (by decide)
  change _ ≡ 1 [MOD 3 ^ (e z).val] at heq
  have h2 : 2 < 3 ^ (e z).val :=
    lt_of_lt_of_le (show 2 < 3 ^ 1 by decide) (Nat.pow_le_pow_right (by decide) (val_pos _))
  rw [Nat.ModEq, Nat.mod_eq_of_lt (show (if 3 ∣ (e z).val then 2 else (e z).val) < _ by
    split <;> assumption), Nat.mod_eq_of_lt h1] at heq
  split at heq
  · contradiction
  · exact hz.ne (congrArg val (e.injective (hey.trans (val_injective heq).symm)))

private theorem kirch_dominates (y : KirchSpace) :
    dominates (first kirchModuli) y (second kirchModuli) := by
  apply dominates_of_moduli (by decide)
  intro m hm hy
  change Squarefree m at hm
  let g := Nat.gcd m 2
  let t := m / g
  have hgt : g * t = m := Nat.mul_div_cancel' (Nat.gcd_dvd_left m 2)
  have ht : t ∣ m := hgt ▸ dvd_mul_left _ _
  have ht2 : Nat.Coprime t 2 := coprime_div_gcd_of_squarefree hm 2
  refine ⟨t, 1, t, hm.squarefree_of_dvd ht, ht2, ?_, ?_⟩
  · intro p hp hpt
    rw [pow_one]
    refine ⟨kirchModuli.prime_mem hp, hpt, ?_⟩
    have hne : p ≠ 2 := by
      rintro rfl
      exact Nat.prime_two.coprime_iff_not_dvd.mp ht2.symm hpt
    change 2 < p
    have := hp.two_le
    omega
  · intro d w hd hc
    rw [← hgt, Nat.Coprime.gcd_mul_right_cancel_right _ hc.symm]
    have h2 : Nat.gcd d g ∣ 2 := (Nat.gcd_dvd_right d g).trans (Nat.gcd_dvd_right m 2)
    rcases (Nat.dvd_prime Nat.prime_two).mp h2 with h1 | he
    · simp [h1, Nat.ModEq, Nat.mod_one]
    have hwd := hd.coprime_dvd_left (show 2 ∣ d by rw [← he]; exact Nat.gcd_dvd_left _ _)
    have hyt := hy.coprime_dvd_left (show 2 ∣ m by
      rw [← he]; exact (Nat.gcd_dvd_right d g).trans (Nat.gcd_dvd_left m 2))
    have := Nat.prime_two.coprime_iff_not_dvd.mp hwd
    have := Nat.prime_two.coprime_iff_not_dvd.mp hyt
    rw [he, Nat.ModEq]
    omega

/-- The Kirch space is not homogeneous. -/
theorem _root_.TopologyByExample.KirchSpace.not_homogeneous : ¬ HomogeneousSpace KirchSpace := by
  intro h
  obtain ⟨e, he⟩ := h.out (first kirchModuli) (third kirchModuli)
  have h' (y : KirchSpace) : dominates (third kirchModuli) y (e (second kirchModuli)) := by
    simpa only [he, e.apply_symm_apply] using push e (kirch_dominates (e.symm y))
  have hk : kirchModuli.Mem (3 ^ 1) := by rw [pow_one]; exact kirchModuli.prime_mem Nat.prime_three
  have h1 := detected (h' (first kirchModuli)) hk (by decide)
  have h2 := detected (h' (second kirchModuli)) hk (by decide)
  exact absurd (h1.symm.trans h2) (by decide)

end ArithProgSpace

end TopologyByExample

end

end _Consolidated_008

-- Source: TopologyByExample.Theorems.HomogeneousMoreSlope
section _Consolidated_009

/-!
# Homogeneity of the irrational slope topology

We build a bijection by matching finite sets of points and finite lists of open sets on
the projection line. A matched pair must have the same set of membership patterns on
its projections. For any point that is still unmatched we can realise its patterns on
the opposite side, preserving membership of the axis. Conversely we can add matched
open sets as small as desired about the projections of any matched pair. The latter
ensures continuity in both directions. Only the initial pair may change axis membership.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample

namespace IrrationalSlope

local notation "X" => IrrationalSlope
local notation "Cuts" => Set (Set ℝ × Set ℝ)

private def rev {α : Type} (s : Set (α × α)) : Set (α × α) := {p | p.swap ∈ s}

private theorem rev_rev {α : Type} (s : Set (α × α)) : rev (rev s) = s := rfl

private theorem rev_fin {α : Type} {s : Set (α × α)} (hs : s.Finite) : (rev s).Finite :=
  hs.preimage Prod.swap_injective.injOn

private def cell (c : Cuts) (r t : ℝ) :=
  ∀ U V, (U, V) ∈ c → (r ∈ U ↔ t ∈ U)

private def fits (c : Cuts) (r t : ℝ) :=
  ∀ U V, (U, V) ∈ c → (r ∈ U ↔ t ∈ V)

private def stable (U : Set ℝ) :=
  ∀ (x : X) i, ∀ᶠ r in 𝓝 (x.proj i), r ∈ U ↔ x.proj i ∈ U

private structure Side (a : X) (s : Set (X × X)) (c : Cuts) : Prop where
  single : ∀ {x y z}, (x, y) ∈ s → (x, z) ∈ s → y = z
  axis : ∀ {x y}, (x, y) ∈ s → x ≠ a → x.y = 0 → y.y = 0
  loc : ∀ {U V}, (U, V) ∈ c → stable U
  full : ∀ (x : X) i, ∃ (y : X) (j : Bool), fits c (x.proj i) (y.proj j)
  keep : ∀ {x y}, (x, y) ∈ s → ∀ i, ∃ j, fits c (x.proj i) (y.proj j)

private structure Stage (a b : X) where
  s : Set (X × X)
  c : Cuts
  fs : s.Finite
  fc : c.Finite
  start : (a, b) ∈ s
  l : Side a s c
  r : Side b (rev s) (rev c)

variable {a b : X}

private def Stage.flip (P : Stage a b) : Stage b a :=
  ⟨rev P.s, rev P.c, rev_fin P.fs, rev_fin P.fc, P.start, P.r, P.l⟩

private instance : Preorder (Stage a b) where
  le P Q := P.s ⊆ Q.s ∧ P.c ⊆ Q.c
  le_refl _ := ⟨Subset.rfl, Subset.rfl⟩
  le_trans _ _ _ h g := ⟨h.1.trans g.1, h.2.trans g.2⟩

private def seed (a b : X) : Stage a b where
  s := {(a,b)}
  c := ∅
  fs := finite_singleton _
  fc := finite_empty
  start := rfl
  l := by constructor <;> simp [fits]
  r := by constructor <;> simp [fits, rev]

private theorem near (P : Stage a b) (x : X) (i : Bool) :
    ∀ᶠ r in 𝓝 (x.proj i), cell P.c r (x.proj i) := by
  have h := (eventually_all_finite (p := fun p r ↦ r ∈ p.1 ↔ x.proj i ∈ p.1) P.fc).mpr
    (fun p hp ↦ P.l.loc hp x i)
  exact h.mono fun _ hr U V huv ↦ hr (U, V) huv

private theorem fresh_rat {F : Set X} (hf : F.Finite) {r : ℝ} {p : ℝ → Prop}
    (hp : ∀ᶠ t in 𝓝 r, p t) : ∃ q : ℚ, p q ∧ mk q 0 le_rfl ∉ F := by
  obtain ⟨δ, hd, hs⟩ := Metric.eventually_nhds_iff.mp hp
  have hh := (hf.image (fun x ↦ (x.x : ℝ))).countable.dense_compl ℝ
  obtain ⟨t, ht, ht'⟩ := hh.exists_mem_open (Metric.isOpen_ball (x := r) (ε := δ))
    ⟨r, Metric.mem_ball_self hd⟩
  have ho := (hf.image (fun x ↦ (x.x : ℝ))).isClosed.isOpen_compl
  obtain ⟨q, hq, hq'⟩ := Rat.denseRange_cast.exists_mem_open
    (ho.inter Metric.isOpen_ball) ⟨t, ht, ht'⟩
  exact ⟨q, hs hq', fun h ↦ hq ⟨mk q 0 le_rfl, h, rfl⟩⟩

private theorem fresh_pair_aux {F : Set X} (hf : F.Finite) {r t : ℝ} (hrt : r ≤ t)
    {p q : ℝ → Prop} (hp : ∀ᶠ z in 𝓝 r, p z) (hq : ∀ᶠ z in 𝓝 t, q z) :
    ∃ y : X, y ∉ F ∧ y.y ≠ 0 ∧ p (y.proj false) ∧ q (y.proj true) := by
  obtain ⟨δ, hd, hs⟩ := Metric.eventually_nhds_iff.mp hp
  obtain ⟨ε, he, hv⟩ := Metric.eventually_nhds_iff.mp hq
  have hh := (hf.image (fun x ↦ x.proj false)).countable.dense_compl ℝ
  obtain ⟨u, hu, hul, hur⟩ := hh.exists_mem_open isOpen_Ioo
    (nonempty_Ioo.mpr (show r - δ < r by linarith))
  have ho := (hf.image (fun x ↦ x.proj false)).isClosed.isOpen_compl
  obtain ⟨d, hd', hd''⟩ := Metric.mem_nhds_iff.mp (ho.mem_nhds (show u ∈ _ from hu))
  let η := min d (min (u - (r - δ)) (min ((r - u)/2) ε))
  have hη : 0 < η := lt_min hd' (lt_min (sub_pos.mpr hul)
    (lt_min (by linarith) he))
  obtain ⟨y, hy, hy'⟩ := exists_proj_near (hur.le.trans hrt) hη
  have hh' : |y.proj false - u| < d ∧ |y.proj false - u| < u - (r - δ) ∧
      |y.proj false - u| < (r - u)/2 ∧ |y.proj false - u| < ε := by
    simpa only [η, lt_min_iff] using hy
  have hg : |y.proj true - t| < (r - u)/2 ∧ |y.proj true - t| < ε :=
    lt_min_iff.mp (lt_min_iff.mp (lt_min_iff.mp hy').2).2
  refine ⟨y, fun h ↦ hd'' (show y.proj false ∈ Metric.ball u d from ?_) ⟨y, h, rfl⟩, ?_,
    hs ?_, hv ?_⟩
  · simpa [Metric.mem_ball, Real.dist_eq] using hh'.1
  · intro ha
    have ht := (proj_of_y_eq_zero ha false).trans (proj_of_y_eq_zero ha true).symm
    linarith [abs_lt.mp hh'.2.2.1, abs_lt.mp hg.1]
  · rw [Real.dist_eq, abs_lt]
    constructor <;> linarith [abs_lt.mp hh'.2.1, abs_lt.mp hh'.2.2.1]
  · simpa [Real.dist_eq] using hg.2

private theorem matching (P : Stage a b) (x z : X) :
    ∃ y : X, y ∉ insert z (Prod.snd '' P.s) ∧ (x.y = 0 ↔ y.y = 0) ∧
      (∀ i, ∃ j, fits P.c (x.proj i) (y.proj j)) ∧
      (∀ j, ∃ i, fits (rev P.c) (y.proj j) (x.proj i)) := by
  have h (i : Bool) : ∃ r : ℝ, ∀ᶠ t in 𝓝 r, fits P.c (x.proj i) t := by
    obtain ⟨y, j, hf⟩ := P.l.full x i
    refine ⟨_, (near P.flip y j).mono ?_⟩
    exact fun t ht U V huv ↦ (hf U V huv).trans (ht V U huv).symm
  obtain ⟨r, hr⟩ := h false
  have hf := (P.fs.image Prod.snd).insert z
  have hs {i : Bool} {t : ℝ} (hh : fits P.c (x.proj i) t) :
      fits (rev P.c) t (x.proj i) := fun V U h ↦ (hh U V h).symm
  by_cases hx : x.y = 0
  · obtain ⟨q, hq, hn⟩ := fresh_rat hf hr
    let y := mk q 0 le_rfl
    have hy : y.y = 0 := rfl
    have hfit (i j) : fits P.c (x.proj i) (y.proj j) := by
      rw [proj_of_y_eq_zero hx, proj_of_y_eq_zero hy]
      rwa [proj_of_y_eq_zero hx] at hq
    exact ⟨y, hn, iff_of_true hx hy, fun i ↦ ⟨false, hfit i false⟩,
      fun j ↦ ⟨false, hs (hfit false j)⟩⟩
  obtain ⟨t, ht⟩ := h true
  rcases le_total r t with hrt | htr
  · obtain ⟨y, hn, hy, h0, h1⟩ := fresh_pair_aux hf hrt hr ht
    refine ⟨y, hn, iff_of_false hx hy, ?_, ?_⟩
    · rintro (_ | _)
      · exact ⟨false, h0⟩
      · exact ⟨true, h1⟩
    · rintro (_ | _)
      · exact ⟨false, hs h0⟩
      · exact ⟨true, hs h1⟩
  · obtain ⟨y, hn, hy, h0, h1⟩ := fresh_pair_aux hf htr ht hr
    refine ⟨y, hn, iff_of_false hx hy, ?_, ?_⟩
    · rintro (_ | _)
      · exact ⟨true, h1⟩
      · exact ⟨false, h0⟩
    · rintro (_ | _)
      · exact ⟨true, hs h0⟩
      · exact ⟨false, hs h1⟩

private theorem Side.add {s : Set (X × X)} {c : Cuts} {x y : X}
    (h : Side a s c) (hn : ∀ z, (x, z) ∉ s) (hy : x.y = 0 → y.y = 0)
    (hk : ∀ i, ∃ j, fits c (x.proj i) (y.proj j)) : Side a (insert (x, y) s) c := by
  refine ⟨?_, ?_, h.loc, h.full, ?_⟩
  · intro u v w hv hw
    rcases hv with he | hv
    · obtain ⟨rfl, rfl⟩ := Prod.mk.inj he
      rcases hw with he | hw
      · exact (Prod.mk.inj he).2.symm
      · exact (hn _ hw).elim
    rcases hw with he | hw
    · obtain ⟨rfl, rfl⟩ := Prod.mk.inj he
      exact (hn _ hv).elim
    exact h.single hv hw
  · intro u v huv
    rcases huv with he | huv
    · obtain ⟨rfl, rfl⟩ := Prod.mk.inj he
      exact fun _ ↦ hy
    exact h.axis huv
  · intro u v huv
    rcases huv with he | huv
    · obtain ⟨rfl, rfl⟩ := Prod.mk.inj he
      exact hk
    exact h.keep huv

private theorem rev_insert {α : Type} (s : Set (α × α)) (x y : α) :
    rev (insert (x,y) s) = insert (y,x) (rev s) := by
  ext ⟨u,v⟩
  simp [rev, and_comm]

private theorem extend (P : Stage a b) (x z : X) (h : ∀ y, (x, y) ∉ P.s) :
    ∃ (Q : Stage a b) (y : X), P ≤ Q ∧ (x, y) ∈ Q.s ∧ y ≠ z := by
  obtain ⟨y, hn, hy, hk, hk'⟩ := matching P x z
  rw [mem_insert_iff, not_or] at hn
  refine ⟨⟨insert (x,y) P.s, P.c, P.fs.insert _, P.fc, Or.inr P.start,
    P.l.add h hy.mp hk, ?_⟩, y, ⟨subset_insert _ _, Subset.rfl⟩, Or.inl rfl, hn.1⟩
  rw [rev_insert]
  exact P.r.add (fun z hz ↦ hn.2 ⟨(z,y), hz, rfl⟩) hy.mpr hk'

private theorem add_point (P : Stage a b) (x : X) : ∃ (Q : Stage a b) (y : X),
    P ≤ Q ∧ (x, y) ∈ Q.s := by
  by_cases h : ∃ y, (x, y) ∈ P.s
  · obtain ⟨y, hy⟩ := h
    exact ⟨P, y, le_rfl, hy⟩
  push Not at h
  obtain ⟨Q, y, hq, hy, -⟩ := extend P x b h
  exact ⟨Q, y, hq, hy⟩

private theorem interval {r : ℝ} {p : ℝ → Prop} (hp : ∀ᶠ t in 𝓝 r, p t) :
    ∃ U : Set ℝ, stable U ∧ r ∈ U ∧ ∀ t ∈ U, p t := by
  let D := range (fun z : X × Bool ↦ z.1.proj z.2)
  have hd := (show D.Countable from countable_range _).dense_compl ℝ
  obtain ⟨δ, hδ, h⟩ := Metric.eventually_nhds_iff.mp hp
  obtain ⟨l, hl, hl', hl''⟩ := hd.exists_mem_open isOpen_Ioo
    (nonempty_Ioo.mpr (show r - δ < r by linarith))
  obtain ⟨u, hu, hu', hu''⟩ := hd.exists_mem_open isOpen_Ioo
    (nonempty_Ioo.mpr (show r < r + δ by linarith))
  refine ⟨Ioo l u, ?_, ⟨hl'', hu'⟩, ?_⟩
  · intro x i
    rcases lt_or_gt_of_ne (show l ≠ x.proj i from
      fun he ↦ hl ⟨(x,i), he.symm⟩) with hlo | hlo
    · rcases lt_or_gt_of_ne (show u ≠ x.proj i from
        fun he ↦ hu ⟨(x,i), he.symm⟩) with hhi | hhi
      · filter_upwards [Ioi_mem_nhds hhi] with t ht
        exact iff_of_false (fun h ↦ not_lt.mpr (le_of_lt ht) h.2)
          (fun h ↦ not_lt.mpr hhi.le h.2)
      · filter_upwards [Ioo_mem_nhds hlo hhi] with t ht
        exact iff_of_true ht ⟨hlo, hhi⟩
    · filter_upwards [Iio_mem_nhds hlo] with t ht
      exact iff_of_false (fun h ↦ not_lt.mpr (le_of_lt ht) h.1)
        (fun h ↦ not_lt.mpr hlo.le h.1)
  · rintro t ⟨ht, ht'⟩
    apply h
    rw [Real.dist_eq, abs_lt]
    constructor <;> linarith

private structure Small (s : Set (X × X)) (c : Cuts) (x : X) (ε : ℝ) (U : Set ℝ) : Prop where
  loc : stable U
  here : ∀ i, x.proj i ∈ U
  avoid : ∀ {p q}, (p,q) ∈ s → ∀ i, p.proj i ∈ U → p = x
  bound : ∀ t ∈ U, ∃ i, |t - x.proj i| < ε ∧ cell c t (x.proj i)
  spare : ∀ i, ∃ (z : X) (j : Bool), z.proj j ∉ U ∧ cell c (x.proj i) (z.proj j)

private theorem make_small (P : Stage a b) (x : X) {ε : ℝ} (hε : 0 < ε) :
    ∃ U, Small P.s P.c x ε U := by
  let F := insert x (Prod.fst '' P.s)
  have hf : F.Finite := (P.fs.image Prod.fst).insert _
  have fresh (i : Bool) : ∃ z : X, z ∉ F ∧ cell P.c (z.proj false) (x.proj i) := by
    obtain ⟨q, hq, hn⟩ := fresh_rat hf (near P x i)
    exact ⟨mk q 0 le_rfl, hn, by rwa [proj_of_y_eq_zero (by rfl)]⟩
  choose z hz hz' using fresh
  let G := (F ∪ range z) \ {x}
  have hg : G.Finite := (hf.union (finite_range z)).sdiff
  let A := (fun p : X × Bool ↦ p.1.proj p.2) '' (G ×ˢ univ)
  have ha : A.Finite := (hg.prod (finite_univ (α := Bool))).image _
  have hh (i : Bool) : x.proj i ∈ Aᶜ := by
    rintro ⟨⟨q,j⟩, hq, he⟩
    exact hq.1.2 (eq_of_proj_eq (p := q) (i := j) he)
  have nh (i : Bool) : ∀ᶠ t in 𝓝 (x.proj i), t ∉ A ∧
      |t - x.proj i| < ε ∧ cell P.c t (x.proj i) := by
    filter_upwards [ha.isClosed.isOpen_compl.mem_nhds (hh i), Metric.ball_mem_nhds _ hε,
      near P x i] with t ht ht' ht''
    exact ⟨ht, by simpa [Metric.mem_ball, Real.dist_eq] using ht', ht''⟩
  choose U hU hU' hU'' using fun i ↦ interval (nh i)
  let V := U false ∪ U true
  have av {q : X} (hq : q ∈ G) (j : Bool) : q.proj j ∉ V := by
    have hm : q.proj j ∈ A := ⟨(q,j), ⟨hq, trivial⟩, rfl⟩
    rintro (h | h)
    · exact (hU'' false _ h).1 hm
    · exact (hU'' true _ h).1 hm
  refine ⟨V, ?_, ?_, ?_, ?_, ?_⟩
  · intro p i
    filter_upwards [hU false p i, hU true p i] with t h0 h1
    exact or_congr h0 h1
  · rintro (_ | _)
    · exact Or.inl (hU' _)
    · exact Or.inr (hU' _)
  · intro p q hp i hi
    by_contra hn
    exact av (q := p) ⟨Or.inl (Or.inr ⟨(p,q), hp, rfl⟩), hn⟩ i hi
  · rintro t (ht | ht)
    · exact ⟨false, (hU'' _ _ ht).2⟩
    · exact ⟨true, (hU'' _ _ ht).2⟩
  · intro i
    have hn : z i ≠ x := fun he ↦ hz i (Or.inl he)
    exact ⟨z i, false, av ⟨Or.inr (mem_range_self i), hn⟩ false,
      fun R S h ↦ (hz' i R S h).symm⟩

private theorem Side.refine {s : Set (X × X)} {c : Cuts} {x y : X}
    {U V : Set ℝ} {ε : ℝ} (h : Side a s c) (h' : Side b (rev s) (rev c))
    (hm : (x, y) ∈ s) (hu : Small s c x ε U) (hv : Small (rev s) (rev c) y ε V) :
    Side a s (insert (U,V) c) := by
  refine ⟨h.single, h.axis, ?_, ?_, ?_⟩
  · intro R S hrs
    rcases hrs with he | hrs
    · obtain ⟨rfl, rfl⟩ := Prod.mk.inj he
      exact hu.loc
    exact h.loc hrs
  · intro p i
    by_cases hp : p.proj i ∈ U
    · obtain ⟨k, -, hk⟩ := hu.bound _ hp
      obtain ⟨j, hj⟩ := h.keep hm k
      refine ⟨y, j, ?_⟩
      rintro R S (he | hrs)
      · obtain ⟨rfl, rfl⟩ := Prod.mk.inj he
        exact iff_of_true hp (hv.here j)
      exact (hk R S hrs).trans (hj R S hrs)
    obtain ⟨q, j, hj⟩ := h.full p i
    by_cases hq : q.proj j ∈ V
    · obtain ⟨k, -, hk⟩ := hv.bound _ hq
      obtain ⟨z, l, hl, hl'⟩ := hv.spare k
      refine ⟨z, l, ?_⟩
      rintro R S (he | hrs)
      · obtain ⟨rfl, rfl⟩ := Prod.mk.inj he
        exact iff_of_false hp hl
      exact (hj R S hrs).trans ((hk S R hrs).trans (hl' S R hrs))
    refine ⟨q, j, ?_⟩
    rintro R S (he | hrs)
    · obtain ⟨rfl, rfl⟩ := Prod.mk.inj he
      exact iff_of_false hp hq
    exact hj R S hrs
  · intro p q hp i
    obtain ⟨j, hj⟩ := h.keep hp i
    refine ⟨j, ?_⟩
    rintro R S (he | hrs)
    · obtain ⟨rfl, rfl⟩ := Prod.mk.inj he
      constructor
      · intro hi
        obtain rfl := hu.avoid hp i hi
        rw [h.single hp hm]
        exact hv.here _
      · intro hj
        obtain rfl := hv.avoid (p := q) (q := p) hp j hj
        have heq : p = x := h'.single (x := q) hp hm
        rw [heq]
        exact hu.here _
    exact hj R S hrs

private def tight (x : X) (ε : ℝ) (U : Set ℝ) :=
  stable U ∧ (∀ i, x.proj i ∈ U) ∧ ∀ t ∈ U, ∃ i, |t - x.proj i| < ε

private theorem Small.tight {s : Set (X × X)} {c : Cuts} {x : X} {ε : ℝ} {U : Set ℝ}
    (h : Small s c x ε U) : tight x ε U := by
  refine ⟨h.loc, h.here, ?_⟩
  intro t ht
  obtain ⟨i, hi, -⟩ := h.bound t ht
  exact ⟨i, hi⟩

private def task (g : ℕ → X → X) (a b : X) (z : X × X × ℕ) : Order.Cofinal (Stage a b) where
  carrier := {P | (∃ x y, (x,y) ∈ P.s ∧ y ≠ g z.2.2 x) ∧ (∃ w, (w,z.2.1) ∈ P.s) ∧
    ∃ y U V, (z.1,y) ∈ P.s ∧ (U,V) ∈ P.c ∧
    tight z.1 ((z.2.2 : ℝ) + 1)⁻¹ U ∧ tight y ((z.2.2 : ℝ) + 1)⁻¹ V}
  isCofinal := by
    intro T
    obtain ⟨q, _, hq⟩ := fresh_rat (T.fs.image Prod.fst)
      (Eventually.of_forall (f := 𝓝 (0 : ℝ)) fun _ ↦ trivial)
    let x := mk q 0 le_rfl
    obtain ⟨P, v, ht, hpx, hvx⟩ := extend T x (g z.2.2 x)
      (fun u hu ↦ hq ⟨(x,u), hu, rfl⟩)
    obtain ⟨Q, w, hq, hw⟩ := add_point P.flip z.2.1
    obtain ⟨R, y, hr, hy⟩ := add_point Q.flip z.1
    have hε : 0 < ((z.2.2 : ℝ) + 1)⁻¹ := by positivity
    obtain ⟨U, hu⟩ := make_small R z.1 hε
    obtain ⟨V, hv⟩ := make_small R.flip y hε
    have hle : P ≤ Q.flip :=
      ⟨fun ⦃p⦄ hp ↦ hq.1 (show p.swap ∈ P.flip.s from hp),
       fun ⦃p⦄ hp ↦ hq.2 (show p.swap ∈ P.flip.c from hp)⟩
    refine ⟨⟨R.s, insert (U,V) R.c, R.fs, R.fc.insert _, R.start, R.l.refine R.r hy hu hv, ?_⟩,
      ⟨⟨x, v, hr.1 (hle.1 hpx), hvx⟩, ⟨w, hr.1 hw⟩, y, U, V, hy, Or.inl rfl, hu.tight, hv.tight⟩,
      ((ht.trans hle).trans hr).trans ⟨Subset.rfl, subset_insert _ _⟩⟩
    rw [rev_insert]
    exact R.flip.l.refine R.flip.r (x := y) (y := z.1) hy hv hu

private theorem continuous_match (f : X → X) (a : X)
    (h : ∀ x, ∀ ε : ℝ, 0 < ε → ∃ U V, tight x ε U ∧ tight (f x) ε V ∧
      ∀ p : X, p ≠ a → p.y = 0 → (p.x : ℝ) ∈ U → (f p).y = 0 ∧ ((f p).x : ℝ) ∈ V) :
    Continuous f := by
  apply continuous_iff_continuousAt.mpr
  intro x
  refine (hasBasis_nhds (f x)).tendsto_right_iff.mpr ?_
  intro ε hε
  obtain ⟨U, V, hu, hv, hm⟩ := h x ε hε
  have nh (i : Bool) : ∀ᶠ t in 𝓝 (x.proj i), t ∈ U :=
    (hu.1 x i).mono fun _ hi ↦ hi.mpr (hu.2.1 _)
  obtain ⟨d, hd, hs⟩ := Metric.eventually_nhds_iff.mp (nh false)
  obtain ⟨d', hd', hs'⟩ := Metric.eventually_nhds_iff.mp (nh true)
  have ht : ({a} \ {x} : Set X)ᶜ ∈ 𝓝 x :=
    ((finite_singleton a).sdiff (t := {x})).isClosed.isOpen_compl.mem_nhds (by simp)
  filter_upwards [ht, (hasBasis_nhds x).mem_of_mem (lt_min hd hd')] with p hp hp'
  by_cases he : p = x
  · exact he.symm ▸ mem_nhd_self _ _
  have hne : p ≠ a := fun ha ↦ hp ⟨ha, he⟩
  obtain ⟨hy, i, hi⟩ := hp'.resolve_left he
  have hU : (p.x : ℝ) ∈ U := by
    cases i
    · apply hs
      rw [Real.dist_eq]
      exact (lt_min_iff.mp hi).1
    · apply hs'
      rw [Real.dist_eq]
      exact (lt_min_iff.mp hi).2
  obtain ⟨hy', hV⟩ := hm p hne hy hU
  exact Or.inr ⟨hy', hv.2.2 _ hV⟩

private theorem tight.mono {x : X} {δ ε : ℝ} {U : Set ℝ}
    (h : tight x δ U) (he : δ < ε) : tight x ε U := by
  refine ⟨h.1, h.2.1, fun t ht ↦ ?_⟩
  obtain ⟨i, hi⟩ := h.2.2 t ht
  exact ⟨i, hi.trans he⟩

private theorem avoiding (a b : X) (g : ℕ → X → X) :
    ∃ e : X ≃ₜ X, e a = b ∧ ∀ n, ∃ x, e x ≠ g n x := by
  let : Encodable (X × X × ℕ) := Encodable.ofCountable _
  let I := Order.idealOfCofinals (seed a b) (task g a b)
  let R (x y : X) := ∃ P ∈ I, (x,y) ∈ P.s
  have tot (x : X) : ∃ y, R x y := by
    obtain ⟨P, ⟨-, -, y, _, _, hxy, -⟩, hp⟩ :=
      Order.cofinal_meets_idealOfCofinals (seed a b) (task g a b) (x,b,0)
    exact ⟨y, P, hp, hxy⟩
  have unique {x y z : X} (h : R x y) (h' : R x z) : y = z := by
    obtain ⟨P, hp, hy⟩ := h
    obtain ⟨Q, hq, hz⟩ := h'
    obtain ⟨T, -, ht, ht'⟩ := I.directed P hp Q hq
    exact T.l.single (ht.1 hy) (ht'.1 hz)
  choose f hf using tot
  have bij : Function.Bijective f := by
    constructor
    · intro x y he
      obtain ⟨P, hp, hx⟩ := hf x
      obtain ⟨Q, hq, hy⟩ := hf y
      obtain ⟨T, -, ht, ht'⟩ := I.directed P hp Q hq
      rw [he] at hx
      exact T.r.single (x := f y) (ht.1 hx) (ht'.1 hy)
    · intro y
      obtain ⟨P, ⟨-, ⟨x, hxy⟩, -⟩, hp⟩ :=
        Order.cofinal_meets_idealOfCofinals (seed a b) (task g a b) (a,y,0)
      exact ⟨x, unique (hf x) ⟨P, hp, hxy⟩⟩
  let e := Equiv.ofBijective f bij
  have hr (x : X) : R x (e x) := hf x
  have hs (y : X) : R (e.symm y) y := by simpa using hr (e.symm y)
  have small (x : X) (ε : ℝ) (he : 0 < ε) :
      ∃ P ∈ I, ∃ U V, (U,V) ∈ P.c ∧ tight x ε U ∧ tight (e x) ε V := by
    obtain ⟨n, hn⟩ := exists_nat_one_div_lt he
    rw [one_div] at hn
    obtain ⟨P, ⟨-, -, y, U, V, hx, hc, hu, hv⟩, hp⟩ :=
      Order.cofinal_meets_idealOfCofinals (seed a b) (task g a b) (x,b,n)
    rw [unique (hr x) ⟨P, hp, hx⟩]
    exact ⟨P, hp, U, V, hc, hu.mono hn, hv.mono hn⟩
  have ea : e a = b :=
    unique (hr a) ⟨seed a b, Order.mem_idealOfCofinals _ _, (seed a b).start⟩
  have avoid (n : ℕ) : ∃ x, e x ≠ g n x := by
    obtain ⟨P, ⟨⟨x, y, hxy, hn⟩, -⟩, hp⟩ :=
      Order.cofinal_meets_idealOfCofinals (seed a b) (task g a b) (a,b,n)
    exact ⟨x, (unique (hr x) ⟨P, hp, hxy⟩).symm ▸ hn⟩
  refine ⟨⟨e, continuous_match e a ?_, continuous_match e.symm b ?_⟩, ea, avoid⟩
  · intro x ε he
    obtain ⟨P, hp, U, V, hc, hu, hv⟩ := small x ε he
    refine ⟨U, V, hu, hv, ?_⟩
    intro p hn hy hU
    obtain ⟨Q, hq, hyq⟩ := hr p
    obtain ⟨T, -, ht, ht'⟩ := I.directed P hp Q hq
    have hz := T.l.axis (ht'.1 hyq) hn hy
    obtain ⟨j, hj⟩ := T.l.keep (ht'.1 hyq) false
    have hm := hj U V (ht.2 hc)
    rw [proj_of_y_eq_zero hy, proj_of_y_eq_zero hz] at hm
    exact ⟨hz, hm.mp hU⟩
  · intro y ε he
    obtain ⟨P, hp, U, V, hc, hu, hv⟩ := small (e.symm y) ε he
    rw [e.apply_symm_apply] at hv
    refine ⟨V, U, hv, hu, ?_⟩
    intro q hn hy hV
    obtain ⟨Q, hq, hyq⟩ := hs q
    obtain ⟨T, -, ht, ht'⟩ := I.directed P hp Q hq
    have hm : (q,e.symm q) ∈ rev T.s := ht'.1 hyq
    have hz := T.r.axis hm hn hy
    obtain ⟨j, hj⟩ := T.r.keep hm false
    have hk := hj V U (ht.2 hc)
    rw [proj_of_y_eq_zero hy, proj_of_y_eq_zero hz] at hk
    exact ⟨hz, hk.mp hV⟩

/-- Any two points of the irrational slope space are related by a homeomorphism,
even if exactly one of them belongs to the axis. -/
theorem homogeneous : HomogeneousSpace X := by
  refine ⟨fun a b ↦ ?_⟩
  obtain ⟨e, he, -⟩ := avoiding a b fun _ ↦ id
  exact ⟨e, he⟩

/-- A further point can be matched to diagonalise against each prescribed map. -/
theorem many_endomorphisms : ¬CountableEndomorphisms X := by
  intro h
  have := h.out
  have : Nonempty C(X, X) := ⟨ContinuousMap.id _⟩
  obtain ⟨g, hg⟩ := exists_surjective_nat C(X, X)
  obtain ⟨e, _, he⟩ := avoiding top top (fun n ↦ g n)
  obtain ⟨n, hn⟩ := hg e.toContinuousMap
  obtain ⟨x, hx⟩ := he n
  exact hx (DFunLike.congr_fun hn x).symm

end IrrationalSlope

end TopologyByExample

end

end _Consolidated_009

-- Source: TopologyByExample.Theorems.HomotopyGroupBasePoint
section _Consolidated_010

/-!
# Change of base point for homotopy groups

A path `γ` from `x` to `y` induces an isomorphism `HomotopyGroup N X x ≃* HomotopyGroup N X y`
for every finite nonempty index type `N`. A generalized loop `p` at `x` is sent to the loop which
carries `p`, rescaled, on the cube of half the size about the centre, and runs along `γ` on the
shell between that cube and the boundary, with the parameter of `γ` given by the sup-distance to
the centre.

* `cubeRadius`, `cubeScale`: twice the sup-distance to the centre of the cube, and the rescaling
  of the cube about its centre;
* `genLoopTransport γ p`: the generalized loop described above;
* `FreelyHomotopicAlong c f g`: a homotopy from `f` to `g` that sends the boundary of the cube to
  `c s` at time `s`; if `f` and `g` are freely homotopic along `c` then `g` is homotopic to
  `genLoopTransport c f` (`FreelyHomotopicAlong.homotopic_genLoopTransport`), and `p` is freely
  homotopic to `genLoopTransport γ p` along `γ` (`freelyHomotopicAlong_genLoopTransport`);
* `homotopyGroupTransportEquiv γ`, `homotopyGroupTransport γ`: the induced bijection and group
  isomorphism;
* `nonempty_homotopyGroup_mulEquiv_of_joined`: points joined by a path have isomorphic homotopy
  groups `π_{n+1}`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology unitInterval

namespace TopologyByExample

/-! ### Radius and rescaling in the cube -/

section Cube

variable {N : Type*}

/-- The centre of the cube `I^N`. -/
def cubeCenter : I^N := fun _ ↦ ⟨1 / 2, by norm_num, by norm_num⟩

/-- The affine map of ratio `1 / a` about the centre of the cube, clamped to the cube. -/
def cubeScale (a : ℝ) (t : I^N) : I^N :=
  fun i ↦ projIcc 0 1 zero_le_one (1 / 2 + ((t i : ℝ) - 1 / 2) / a)

/-- Rescaling by ratio `1` is the identity. -/
@[simp]
theorem cubeScale_one (t : I^N) : cubeScale 1 t = t := by
  ext i
  simp [cubeScale]

/-- Rescaling is jointly continuous in a nonzero ratio and the point. -/
theorem Continuous.cubeScale {Y : Type*} [TopologicalSpace Y] {a : Y → ℝ} {t : Y → I^N}
    (ha : Continuous a) (ht : Continuous t) (h0 : ∀ y, a y ≠ 0) :
    Continuous fun y ↦ TopologyByExample.cubeScale (a y) (t y) :=
  continuous_pi fun i ↦ continuous_projIcc.comp <| continuous_const.add <|
    ((continuous_subtypeVal.comp ((continuous_apply i).comp ht)).sub continuous_const).div ha h0

/-- The distance from a coordinate to the centre. -/
theorem dist_cubeCenter_apply (t : I^N) (i : N) :
    dist (t i) (cubeCenter i) = |(t i : ℝ) - 1 / 2| := by
  rw [Subtype.dist_eq, Real.dist_eq]
  rfl

variable [Fintype N]

/-- Twice the sup-distance from the centre of the cube: `0` at the centre and `1` on the
boundary. -/
def cubeRadius (t : I^N) : ℝ :=
  2 * dist t cubeCenter

/-- The radius is continuous. -/
theorem continuous_cubeRadius : Continuous (cubeRadius : (I^N) → ℝ) :=
  continuous_const.mul (continuous_id.dist continuous_const)

/-- The radius is at most `1`. -/
theorem cubeRadius_le_one (t : I^N) : cubeRadius t ≤ 1 := by
  have : dist t cubeCenter ≤ 1 / 2 := by
    refine (dist_pi_le_iff (by norm_num)).2 fun i ↦ ?_
    rw [dist_cubeCenter_apply, abs_le]
    have := unitInterval.nonneg (t i)
    have := unitInterval.le_one (t i)
    constructor <;> linarith
  unfold cubeRadius
  linarith

/-- The radius is `1` on the boundary. -/
theorem cubeRadius_eq_one {t : I^N} (ht : t ∈ Cube.boundary N) : cubeRadius t = 1 := by
  obtain ⟨i, hi⟩ := ht
  refine le_antisymm (cubeRadius_le_one t) ?_
  have h := dist_le_pi_dist t cubeCenter i
  rw [dist_cubeCenter_apply] at h
  unfold cubeRadius
  rcases hi with hi | hi <;> rw [hi] at h <;> norm_num at h <;> linarith

/-- Rescaling by a ratio `1 / a` sends the points at radius at least `a` to the boundary. -/
theorem cubeScale_mem_boundary {a : ℝ} (ha : 0 < a) {t : I^N} (h : a ≤ cubeRadius t) :
    cubeScale a t ∈ Cube.boundary N := by
  by_contra hb
  have key : ∀ i, |(t i : ℝ) - 1 / 2| < a / 2 := by
    intro i
    by_contra hi
    push Not at hi
    apply hb
    refine ⟨i, ?_⟩
    rcases le_abs'.1 hi with hi | hi
    · left
      have : ((t i : ℝ) - 1 / 2) / a ≤ -(1 / 2) := by
        rw [div_le_iff₀ ha]
        linarith
      exact projIcc_of_le_left _ (by linarith)
    · right
      have : 1 / 2 ≤ ((t i : ℝ) - 1 / 2) / a := by
        rw [le_div_iff₀ ha]
        linarith
      exact projIcc_of_right_le _ (by linarith)
  have : dist t cubeCenter < a / 2 :=
    (dist_pi_lt_iff (by positivity)).2 fun i ↦ by rw [dist_cubeCenter_apply]; exact key i
  unfold cubeRadius at h
  linarith

/-- The general shell construction is continuous: the inner cube of radius `a z` carries `P`,
rescaled, and the shell outside it is given by `B` as a function of the radius. -/
theorem continuous_shell {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    {P : Y × (I^N) → X} {B : Y × ℝ → X} {a : Y → ℝ} (hP : Continuous P) (hB : Continuous B)
    (ha : Continuous a) (h0 : ∀ y, 0 < a y)
    (hPB : ∀ y, ∀ t ∈ Cube.boundary N, P (y, t) = B (y, a y)) :
    Continuous fun z : Y × (I^N) ↦ if cubeRadius z.2 ≤ a z.1 then
      P (z.1, cubeScale (a z.1) z.2) else B (z.1, cubeRadius z.2) := by
  refine Continuous.if_le ?_ ?_ (continuous_cubeRadius.comp continuous_snd)
    (ha.comp continuous_fst) ?_
  · exact hP.comp (continuous_fst.prodMk
      (Continuous.cubeScale (ha.comp continuous_fst) continuous_snd fun z ↦ (h0 z.1).ne'))
  · exact hB.comp (continuous_fst.prodMk (continuous_cubeRadius.comp continuous_snd))
  · intro z hz
    rw [hPB _ _ (cubeScale_mem_boundary (h0 _) hz.ge), hz]

end Cube

/-! ### Transport of generalized loops along a path -/

section Transport

variable {N X : Type*} [TopologicalSpace X] [Fintype N] {x y : X}

/-- The generalized loop at `y` obtained from a generalized loop `p` at `x` and a path `γ` from
`x` to `y`: the cube of radius `1 / 2` about the centre carries `p`, rescaled, and the point at
radius `r ≥ 1 / 2` goes to `γ (2 r - 1)`. -/
def genLoopTransport (γ : Path x y) (p : GenLoop N X x) : GenLoop N X y :=
  ⟨⟨fun t ↦ if cubeRadius t ≤ 1 / 2 then p (cubeScale (1 / 2) t)
      else γ (projIcc 0 1 zero_le_one (2 * cubeRadius t - 1)), by
    have := continuous_shell (Y := Unit) (P := fun z ↦ p z.2)
      (B := fun z ↦ γ (projIcc 0 1 zero_le_one (2 * z.2 - 1))) (a := fun _ ↦ 1 / 2)
      (by fun_prop) (by fun_prop) continuous_const (fun _ ↦ by norm_num)
      (fun _ t ht ↦ by simp [GenLoop.boundary p t ht])
    exact (this.comp (continuous_const.prodMk continuous_id :
      Continuous fun t : I^N ↦ ((), t))).congr fun _ ↦ rfl⟩, fun t ht ↦ by
    norm_num [cubeRadius_eq_one ht]⟩

/-- The values of the transport of a generalized loop along a path. -/
theorem genLoopTransport_apply (γ : Path x y) (p : GenLoop N X x) (t : I^N) :
    genLoopTransport γ p t = if cubeRadius t ≤ 1 / 2 then p (cubeScale (1 / 2) t)
      else γ (projIcc 0 1 zero_le_one (2 * cubeRadius t - 1)) :=
  rfl

/-- Transport along a path preserves homotopy of generalized loops. -/
theorem genLoopTransport_homotopic (γ : Path x y) {p q : GenLoop N X x}
    (h : GenLoop.Homotopic p q) :
    GenLoop.Homotopic (genLoopTransport γ p) (genLoopTransport γ q) := by
  obtain ⟨K⟩ := h
  exact ⟨{ toFun := fun z ↦ if cubeRadius z.2 ≤ 1 / 2 then K (z.1, cubeScale (1 / 2) z.2)
              else γ (projIcc 0 1 zero_le_one (2 * cubeRadius z.2 - 1))
           continuous_toFun := continuous_shell (P := fun z ↦ K z)
              (B := fun z ↦ γ (projIcc 0 1 zero_le_one (2 * z.2 - 1))) (a := fun _ ↦ 1 / 2)
              K.continuous (by fun_prop) continuous_const (fun _ ↦ by norm_num)
              fun s t ht ↦ by simp [K.eq_fst s ht, GenLoop.boundary p t ht]
           map_zero_left := fun t ↦ by simp [genLoopTransport_apply]
           map_one_left := fun t ↦ by simp [genLoopTransport_apply]
           prop' := fun s t ht ↦ by norm_num [genLoopTransport_apply, cubeRadius_eq_one ht] }⟩

/-- A generalized loop `f` at `x` and a generalized loop `g` at `y` are *freely homotopic along*
a path `c` from `x` to `y` if there is a homotopy from `f` to `g` sending the boundary of the
cube to `c s` at time `s`. -/
def FreelyHomotopicAlong (c : Path x y) (f : GenLoop N X x) (g : GenLoop N X y) : Prop :=
  ∃ F : ContinuousMap.Homotopy f.val g.val, ∀ s, ∀ t ∈ Cube.boundary N, F (s, t) = c s

namespace FreelyHomotopicAlong

omit [Fintype N] in
/-- Reversing a free homotopy along `c` gives a free homotopy along the reverse path. -/
theorem symm {c : Path x y} {f : GenLoop N X x} {g : GenLoop N X y}
    (h : FreelyHomotopicAlong c f g) : FreelyHomotopicAlong c.symm g f := by
  obtain ⟨F, hF⟩ := h
  exact ⟨F.symm, fun s t ht ↦ by simp [hF _ t ht]⟩

/-- If `f` and `g` are freely homotopic along `c`, then `g` is homotopic to the transport of `f`
along `c`. -/
theorem homotopic_genLoopTransport {c : Path x y} {f : GenLoop N X x} {g : GenLoop N X y}
    (h : FreelyHomotopicAlong c f g) : GenLoop.Homotopic g (genLoopTransport c f) := by
  obtain ⟨F, hF⟩ := h
  refine ⟨{ toFun := fun z ↦ if cubeRadius z.2 ≤ 1 - (z.1 : ℝ) / 2 then
                F (σ z.1, cubeScale (1 - (z.1 : ℝ) / 2) z.2)
              else c (projIcc 0 1 zero_le_one (2 * cubeRadius z.2 - 1))
            continuous_toFun := continuous_shell (P := fun z ↦ F (σ z.1, z.2))
              (B := fun z ↦ c (projIcc 0 1 zero_le_one (2 * z.2 - 1)))
              (a := fun s ↦ 1 - (s : ℝ) / 2) (by fun_prop) (by fun_prop) (by fun_prop)
              (fun s ↦ by linarith [unitInterval.le_one s]) fun s t ht ↦ ?_
            map_zero_left := fun t ↦ by simp [cubeRadius_le_one]
            map_one_left := fun t ↦ by norm_num [genLoopTransport_apply]
            prop' := fun s t ht ↦ ?_ }⟩
  · have : 2 * (1 - (s : ℝ) / 2) - 1 = (σ s : ℝ) := by rw [coe_symm_eq]; ring
    simp only [hF _ t ht, this, projIcc_val]
  · change (if cubeRadius t ≤ 1 - (s : ℝ) / 2 then F (σ s, cubeScale (1 - (s : ℝ) / 2) t)
      else c (projIcc 0 1 zero_le_one (2 * cubeRadius t - 1))) = g t
    rw [GenLoop.boundary g t ht, cubeRadius_eq_one ht]
    split_ifs with hs
    · have h0 : (s : ℝ) = 0 := le_antisymm (by linarith) (unitInterval.nonneg s)
      obtain rfl : s = 0 := Subtype.ext h0
      rw [hF _ _ (cubeScale_mem_boundary (by norm_num) (by simp [cubeRadius_eq_one ht]))]
      simp
    · norm_num

omit [Fintype N] in
/-- Two free homotopies along the same path combine, along the `i`th coordinate, into a free
homotopy of the concatenations. -/
theorem transAt [DecidableEq N] (i : N) {c : Path x y} {f f' : GenLoop N X x}
    {g g' : GenLoop N X y} (h : FreelyHomotopicAlong c f g) (h' : FreelyHomotopicAlong c f' g') :
    FreelyHomotopicAlong c (GenLoop.transAt i f f') (GenLoop.transAt i g g') := by
  obtain ⟨F, hF⟩ := h
  obtain ⟨F', hF'⟩ := h'
  have hb : ∀ (t : I^N) (u : I), (u = 0 ∨ u = 1) → Function.update t i u ∈ Cube.boundary N :=
    fun t u hu ↦ ⟨i, by simpa using hu⟩
  refine ⟨{ toFun := fun z ↦ if (z.2 i : ℝ) ≤ 1 / 2 then
                F (z.1, Function.update z.2 i (projIcc 0 1 zero_le_one (2 * z.2 i)))
              else F' (z.1, Function.update z.2 i (projIcc 0 1 zero_le_one (2 * z.2 i - 1)))
            continuous_toFun := ?_
            map_zero_left := fun t ↦ ?_
            map_one_left := fun t ↦ ?_ }, fun s t ht ↦ ?_⟩
  · refine Continuous.if_le (by fun_prop) (by fun_prop) (by fun_prop) continuous_const ?_
    intro z hz
    rw [hF _ _ (hb _ _ (Or.inr ?_)), hF' _ _ (hb _ _ (Or.inl ?_))]
    · rw [hz]; norm_num
    · rw [hz]; norm_num
  · simp only [ContinuousMap.Homotopy.apply_zero]
    rfl
  · simp only [ContinuousMap.Homotopy.apply_one]
    rfl
  · change (if (t i : ℝ) ≤ 1 / 2 then
        F (s, Function.update t i (projIcc 0 1 zero_le_one (2 * t i)))
      else F' (s, Function.update t i (projIcc 0 1 zero_le_one (2 * t i - 1)))) = c s
    obtain ⟨j, hj⟩ := ht
    by_cases hji : j = i
    · subst hji
      rcases hj with hj | hj
      · rw [ite_eq_left (by rw [hj]; norm_num)]
        exact hF _ _ (hb _ _ (Or.inl (by rw [hj]; norm_num)))
      · rw [ite_eq_right (by rw [hj]; norm_num)]
        exact hF' _ _ (hb _ _ (Or.inr (by rw [hj]; norm_num)))
    · have hu : ∀ u, Function.update t i u ∈ Cube.boundary N :=
        fun u ↦ ⟨j, by rwa [Function.update_of_ne hji]⟩
      split_ifs
      exacts [hF _ _ (hu _), hF' _ _ (hu _)]

end FreelyHomotopicAlong

/-- A generalized loop is freely homotopic along `γ` to its transport along `γ`. -/
theorem freelyHomotopicAlong_genLoopTransport (γ : Path x y) (p : GenLoop N X x) :
    FreelyHomotopicAlong γ p (genLoopTransport γ p) := by
  refine ⟨{ toFun := fun z ↦ if cubeRadius z.2 ≤ 1 - (z.1 : ℝ) / 2 then
                p (cubeScale (1 - (z.1 : ℝ) / 2) z.2)
              else γ (projIcc 0 1 zero_le_one (2 * cubeRadius z.2 - 2 + z.1))
            continuous_toFun := continuous_shell (Y := I) (P := fun z ↦ p z.2)
              (B := fun z ↦ γ (projIcc 0 1 zero_le_one (2 * z.2 - 2 + z.1)))
              (a := fun s ↦ 1 - (s : ℝ) / 2) (by fun_prop) (by fun_prop) (by fun_prop)
              (fun s ↦ by linarith [unitInterval.le_one s]) fun s t ht ↦ ?_
            map_zero_left := fun t ↦ by simp [cubeRadius_le_one]
            map_one_left := fun t ↦ ?_ }, fun s t ht ↦ ?_⟩
  · have : 2 * (1 - (s : ℝ) / 2) - 2 + s = 0 := by ring
    simp [this, GenLoop.boundary p t ht]
  · have : ∀ r : ℝ, 2 * r - 2 + 1 = 2 * r - 1 := fun r ↦ by ring
    norm_num [genLoopTransport_apply, this]
  · change (if cubeRadius t ≤ 1 - (s : ℝ) / 2 then p (cubeScale (1 - (s : ℝ) / 2) t)
      else γ (projIcc 0 1 zero_le_one (2 * cubeRadius t - 2 + s))) = γ s
    rw [cubeRadius_eq_one ht]
    split_ifs with hs
    · have h0 : (s : ℝ) = 0 := le_antisymm (by linarith) (unitInterval.nonneg s)
      obtain rfl : s = 0 := Subtype.ext h0
      rw [GenLoop.boundary p _ (cubeScale_mem_boundary (by norm_num)
        (by simp [cubeRadius_eq_one ht]))]
      simp
    · norm_num

end Transport

/-! ### The induced isomorphism of homotopy groups -/

section HomotopyGroup

variable {N X : Type*} [TopologicalSpace X] [Fintype N] {x y : X}

/-- The bijection `HomotopyGroup N X x ≃ HomotopyGroup N X y` induced by a path from `x` to `y`;
its inverse is induced by the reverse path. -/
def homotopyGroupTransportEquiv (γ : Path x y) : HomotopyGroup N X x ≃ HomotopyGroup N X y where
  toFun := Quotient.map' (genLoopTransport γ) fun _ _ ↦ genLoopTransport_homotopic γ
  invFun := Quotient.map' (genLoopTransport γ.symm) fun _ _ ↦ genLoopTransport_homotopic γ.symm
  left_inv a := Quotient.inductionOn a fun p ↦ Quotient.sound
    (freelyHomotopicAlong_genLoopTransport γ p).symm.homotopic_genLoopTransport.symm
  right_inv b := Quotient.inductionOn b fun q ↦ Quotient.sound <| by
    have h := (freelyHomotopicAlong_genLoopTransport γ.symm q).symm
    rw [Path.symm_symm] at h
    exact h.homotopic_genLoopTransport.symm

/-- The bijection induced by a path sends the class of a generalized loop to the class of its
transport. -/
theorem homotopyGroupTransportEquiv_mk (γ : Path x y) (p : GenLoop N X x) :
    homotopyGroupTransportEquiv γ (⟦p⟧ : HomotopyGroup N X x) = ⟦genLoopTransport γ p⟧ :=
  rfl

/-- The inverse of the bijection induced by a path is the bijection induced by the reverse
path. -/
theorem homotopyGroupTransportEquiv_symm (γ : Path x y) :
    (homotopyGroupTransportEquiv γ : HomotopyGroup N X x ≃ _).symm =
      homotopyGroupTransportEquiv γ.symm :=
  Equiv.ext fun _ ↦ rfl

variable [DecidableEq N] [Nonempty N]

/-- The isomorphism `HomotopyGroup N X x ≃* HomotopyGroup N X y` induced by a path from `x` to
`y`, for a finite nonempty index type `N` (in particular `π_{n+1}(X, x) ≃* π_{n+1}(X, y)`). -/
def homotopyGroupTransport (γ : Path x y) : HomotopyGroup N X x ≃* HomotopyGroup N X y where
  toEquiv := homotopyGroupTransportEquiv γ
  map_mul' a b := Quotient.inductionOn₂ a b fun p q ↦ by
    let i : N := Classical.arbitrary N
    change homotopyGroupTransportEquiv γ
        (((· * ·) : HomotopyGroup N X x → _ → _) (Quotient.mk' p) (Quotient.mk' q)) =
      ((· * ·) : HomotopyGroup N X y → _ → _) (homotopyGroupTransportEquiv γ (Quotient.mk' p))
        (homotopyGroupTransportEquiv γ (Quotient.mk' q))
    erw [HomotopyGroup.mul_spec (i := i)]
    change (Quotient.mk' (genLoopTransport γ (GenLoop.transAt i q p)) :
        HomotopyGroup N X y) =
      ((· * ·) : HomotopyGroup N X y → _ → _) (Quotient.mk' (genLoopTransport γ p))
        (Quotient.mk' (genLoopTransport γ q))
    erw [HomotopyGroup.mul_spec (i := i)]
    exact Quotient.sound (((freelyHomotopicAlong_genLoopTransport γ q).transAt i
      (freelyHomotopicAlong_genLoopTransport γ p)).homotopic_genLoopTransport.symm)

/-- The isomorphism induced by a path sends the class of a generalized loop to the class of its
transport. -/
theorem homotopyGroupTransport_mk (γ : Path x y) (p : GenLoop N X x) :
    homotopyGroupTransport γ (⟦p⟧ : HomotopyGroup N X x) = ⟦genLoopTransport γ p⟧ :=
  rfl

/-- The inverse of the isomorphism induced by a path is the isomorphism induced by the reverse
path. -/
theorem homotopyGroupTransport_symm (γ : Path x y) :
    (homotopyGroupTransport γ : HomotopyGroup N X x ≃* _).symm = homotopyGroupTransport γ.symm :=
  MulEquiv.toEquiv_injective (homotopyGroupTransportEquiv_symm γ)

end HomotopyGroup

/-- Points joined by a path have bijective homotopy sets `HomotopyGroup N X ·`, for every finite
index type `N`. -/
theorem nonempty_homotopyGroup_equiv_of_joined {N X : Type*} [TopologicalSpace X] [Finite N]
    {x y : X} (h : Joined x y) : Nonempty (HomotopyGroup N X x ≃ HomotopyGroup N X y) :=
  have := Fintype.ofFinite N
  ⟨homotopyGroupTransportEquiv h.somePath⟩

/-- Points joined by a path have isomorphic homotopy groups `HomotopyGroup N X ·`, for every
finite nonempty index type `N`. -/
theorem nonempty_homotopyGroup_mulEquiv_of_joined_of_finite {N X : Type*} [TopologicalSpace X]
    [Finite N] [DecidableEq N] [Nonempty N] {x y : X} (h : Joined x y) :
    Nonempty (HomotopyGroup N X x ≃* HomotopyGroup N X y) :=
  have := Fintype.ofFinite N
  ⟨homotopyGroupTransport h.somePath⟩

/-- Points joined by a path have isomorphic homotopy groups `π_{n+1}`. -/
theorem nonempty_homotopyGroup_mulEquiv_of_joined {X : Type*} [TopologicalSpace X] {x y : X}
    (h : Joined x y) (n : ℕ) :
    Nonempty (HomotopyGroup.Pi (n + 1) X x ≃* HomotopyGroup.Pi (n + 1) X y) :=
  ⟨homotopyGroupTransport h.somePath⟩

/-- In a path-connected space all homotopy groups `π_{n+1}` are isomorphic. -/
theorem nonempty_homotopyGroup_mulEquiv_of_pathConnectedSpace {X : Type*} [TopologicalSpace X]
    [PathConnectedSpace X] (x y : X) (n : ℕ) :
    Nonempty (HomotopyGroup.Pi (n + 1) X x ≃* HomotopyGroup.Pi (n + 1) X y) :=
  nonempty_homotopyGroup_mulEquiv_of_joined (PathConnectedSpace.joined x y) n

end TopologyByExample

end

end _Consolidated_010

-- Source: TopologyByExample.Theorems.HomotopyGroupProduct
section _Consolidated_011

/-!
# Homotopy groups of products

For a family of spaces `Z i` and a point `x : ∀ i, Z i`, the homotopy group of the product is
the product of the homotopy groups:

* `homotopyGroupMap`, `homotopyGroupMapHom`: the map induced on `HomotopyGroup N X x` by a
  continuous map, a homomorphism when `N` is nonempty;
* `homotopyGroupPiEquiv`, `homotopyGroupPiMulEquiv`: `π_n(∏ Z i, x) ≃ ∏ π_n(Z i, x i)`, a
  group isomorphism in degree `n + 1`;
* `homotopyImage U x hx`: the image of `π_{n+1}(U, x)` in `π_{n+1}(X, x)` for a subset `U ∋ x`;
* `homotopyGroup_eq_one_of_forall_mem_nhdsKer`: a generalized loop that stays in the least
  neighbourhood of its base point is nullhomotopic;
* `iInf_homotopyImage_eq_bot`: in a product of Alexandrov-discrete spaces the images of the
  homotopy groups of the open neighbourhoods of `x` meet in the trivial group;
* `trivialOnSubgroup`, `trivialOnSubgroupMulEquiv`, `exists_trivialOnSubgroup_le_homotopyImage`:
  for every neighbourhood `U` of `x` some finite set `E` of coordinates has the subgroup trivial
  on `E` inside the image of `π_{n+1}(U, x)`, and that subgroup is the product of the homotopy
  groups of the remaining factors.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology Function unitInterval

namespace TopologyByExample

section Map

variable {N X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- The generalized loop obtained by composing a generalized loop at `x` with a continuous
map `f`: a generalized loop at `f x`. -/
def genLoopMap (f : C(X, Y)) (x : X) (p : GenLoop N X x) : GenLoop N Y (f x) :=
  ⟨f.comp p.val, fun t ht ↦ congrArg f (p.property t ht)⟩

@[simp]
theorem genLoopMap_apply (f : C(X, Y)) (x : X) (p : GenLoop N X x) (t : N → I) :
    genLoopMap f x p t = f (p t) :=
  rfl

/-- Composing with a continuous map preserves homotopy of generalized loops. -/
theorem genLoopMap_homotopic (f : C(X, Y)) {x : X} {p q : GenLoop N X x}
    (h : GenLoop.Homotopic p q) :
    GenLoop.Homotopic (genLoopMap f x p) (genLoopMap f x q) :=
  ContinuousMap.HomotopicRel.comp_continuousMap h f

/-- The map `π_N(X, x) → π_N(Y, f x)` induced by a continuous map `f`. -/
def homotopyGroupMap (f : C(X, Y)) (x : X) : HomotopyGroup N X x → HomotopyGroup N Y (f x) :=
  Quotient.map' (genLoopMap f x) fun _ _ h ↦ genLoopMap_homotopic f h

/-- The map induced by `f` sends the class of a generalized loop to the class of its image. -/
theorem homotopyGroupMap_mk (f : C(X, Y)) (x : X) (p : GenLoop N X x) :
    homotopyGroupMap f x (⟦p⟧ : HomotopyGroup N X x) = ⟦genLoopMap f x p⟧ :=
  rfl

theorem genLoopMap_const (f : C(X, Y)) (x : X) :
    genLoopMap f x (GenLoop.const : GenLoop N X x) = GenLoop.const :=
  GenLoop.ext _ _ fun _ ↦ rfl

theorem genLoopMap_transAt [DecidableEq N] (f : C(X, Y)) (x : X) (i : N)
    (p q : GenLoop N X x) :
    genLoopMap f x (GenLoop.transAt i p q) =
      GenLoop.transAt i (genLoopMap f x p) (genLoopMap f x q) := by
  ext t
  simp only [genLoopMap, GenLoop.transAt, GenLoop.coe_copy, GenLoop.coe_coe, GenLoop.mk_apply,
    ContinuousMap.comp_apply]
  split_ifs <;> rfl

/-- The homomorphism `π_N(X, x) → π_N(Y, f x)` induced by a continuous map `f`, for `N`
nonempty (in particular in degree `n + 1`). -/
def homotopyGroupMapHom [DecidableEq N] [Nonempty N] (f : C(X, Y)) (x : X) :
    HomotopyGroup N X x →* HomotopyGroup N Y (f x) where
  toFun := homotopyGroupMap f x
  map_one' := congrArg _ (genLoopMap_const f x)
  map_mul' a b := Quotient.inductionOn₂ a b fun p q ↦ by
    let i : N := Classical.arbitrary N
    change homotopyGroupMap f x
        (((· * ·) : HomotopyGroup N X x → _ → _) (Quotient.mk' p) (Quotient.mk' q)) =
      ((· * ·) : HomotopyGroup N Y (f x) → _ → _) (homotopyGroupMap f x (Quotient.mk' p))
        (homotopyGroupMap f x (Quotient.mk' q))
    erw [HomotopyGroup.mul_spec (i := i)]
    change (Quotient.mk' (genLoopMap f x (GenLoop.transAt i q p)) : HomotopyGroup N Y (f x)) =
      ((· * ·) : HomotopyGroup N Y (f x) → _ → _) (Quotient.mk' (genLoopMap f x p))
        (Quotient.mk' (genLoopMap f x q))
    erw [HomotopyGroup.mul_spec (i := i), genLoopMap_transAt]
    rfl

@[simp]
theorem homotopyGroupMapHom_apply [DecidableEq N] [Nonempty N] (f : C(X, Y)) (x : X)
    (a : HomotopyGroup N X x) : homotopyGroupMapHom f x a = homotopyGroupMap f x a :=
  rfl

end Map

section Pi

variable {N : Type*} {ι : Type*} {Z : ι → Type*} [∀ i, TopologicalSpace (Z i)]

/-- A family of generalized loops, one in each factor, is a generalized loop in the product. -/
def genLoopPi {x : ∀ i, Z i} (p : ∀ i, GenLoop N (Z i) (x i)) : GenLoop N (∀ i, Z i) x :=
  ⟨ContinuousMap.pi fun i ↦ (p i).val, fun t ht ↦ funext fun i ↦ (p i).property t ht⟩

@[simp]
theorem genLoopPi_apply {x : ∀ i, Z i} (p : ∀ i, GenLoop N (Z i) (x i)) (t : N → I) (i : ι) :
    genLoopPi p t i = p i t :=
  rfl

/-- The coordinates of a generalized loop in a product are its images under the projections. -/
theorem genLoopMap_eval_genLoopPi {x : ∀ i, Z i} (p : ∀ i, GenLoop N (Z i) (x i)) (i : ι) :
    genLoopMap (ContinuousMap.eval i) x (genLoopPi p) = p i :=
  GenLoop.ext _ _ fun _ ↦ rfl

theorem genLoopPi_genLoopMap_eval {x : ∀ i, Z i} (p : GenLoop N (∀ i, Z i) x) :
    genLoopPi (fun i ↦ genLoopMap (ContinuousMap.eval i) x p) = p :=
  GenLoop.ext _ _ fun _ ↦ rfl

/-- A product of homotopies of generalized loops is a homotopy of the product loops. -/
theorem genLoopPi_homotopic {x : ∀ i, Z i} {p q : ∀ i, GenLoop N (Z i) (x i)}
    (h : ∀ i, GenLoop.Homotopic (p i) (q i)) :
    GenLoop.Homotopic (genLoopPi p) (genLoopPi q) :=
  ⟨ContinuousMap.HomotopyRel.pi fun i ↦ (h i).some⟩

/-- The homotopy group of a product is the product of the homotopy groups of the factors: a
class is sent to its images under the projections. -/
def homotopyGroupPiEquivOfIndex (N : Type*) (x : ∀ i, Z i) :
    HomotopyGroup N (∀ i, Z i) x ≃ ∀ i, HomotopyGroup N (Z i) (x i) :=
  Equiv.ofBijective (fun g i ↦ homotopyGroupMap (ContinuousMap.eval i) x g) ⟨by
    intro a b hab
    induction a using Quotient.inductionOn with | h p => ?_
    induction b using Quotient.inductionOn with | h q => ?_
    refine Quotient.sound ?_
    rw [← genLoopPi_genLoopMap_eval p, ← genLoopPi_genLoopMap_eval q]
    exact genLoopPi_homotopic fun i ↦ Quotient.exact (congrFun hab i), by
    intro g
    refine ⟨⟦genLoopPi fun i ↦ (g i).out⟧, funext fun i ↦ ?_⟩
    change (⟦genLoopMap (ContinuousMap.eval i) x (genLoopPi fun i ↦ (g i).out)⟧ :
      HomotopyGroup N (Z i) (x i)) = g i
    rw [genLoopMap_eval_genLoopPi]
    exact Quotient.out_eq (g i)⟩

/-- The `i`th coordinate of the class of a generalized loop in a product is the class of the
`i`th coordinate loop. -/
theorem homotopyGroupPiEquivOfIndex_mk (x : ∀ i, Z i) (p : GenLoop N (∀ i, Z i) x) (i : ι) :
    homotopyGroupPiEquivOfIndex N x (⟦p⟧ : HomotopyGroup N (∀ i, Z i) x) i =
      ⟦genLoopMap (ContinuousMap.eval i) x p⟧ :=
  rfl

/-- The `i`th coordinate of an element is its image under the map induced by the projection. -/
theorem homotopyGroupPiEquivOfIndex_apply (x : ∀ i, Z i) (g : HomotopyGroup N (∀ i, Z i) x)
    (i : ι) :
    homotopyGroupPiEquivOfIndex N x g i = homotopyGroupMap (ContinuousMap.eval i) x g :=
  rfl

/-- The homotopy group `π_n(∏ Z i, x)` is the product of the homotopy groups `π_n(Z i, x i)`. -/
def homotopyGroupPiEquiv (n : ℕ) (x : ∀ i, Z i) :
    HomotopyGroup.Pi n (∀ i, Z i) x ≃ ∀ i, HomotopyGroup.Pi n (Z i) (x i) :=
  homotopyGroupPiEquivOfIndex (Fin n) x

/-- The product isomorphism of homotopy groups, for an index type `N` that is nonempty. -/
def homotopyGroupPiMulEquivOfIndex (N : Type*) [DecidableEq N] [Nonempty N] (x : ∀ i, Z i) :
    HomotopyGroup N (∀ i, Z i) x ≃* ∀ i, HomotopyGroup N (Z i) (x i) where
  toEquiv := homotopyGroupPiEquivOfIndex N x
  map_mul' a b := funext fun i ↦ map_mul (homotopyGroupMapHom (ContinuousMap.eval i) x) a b

/-- In degree `n + 1` the homotopy group of a product is, as a group, the product of the
homotopy groups of the factors. -/
def homotopyGroupPiMulEquiv (n : ℕ) (x : ∀ i, Z i) :
    HomotopyGroup.Pi (n + 1) (∀ i, Z i) x ≃* ∀ i, HomotopyGroup.Pi (n + 1) (Z i) (x i) :=
  homotopyGroupPiMulEquivOfIndex (Fin (n + 1)) x

end Pi

section Contraction

variable {N Y : Type*} [TopologicalSpace Y]

/-- A generalized loop all of whose points lie in the least neighbourhood of its base point is
homotopic, relative to the boundary, to the constant loop: the homotopy is the base point at
time `0` and the loop afterwards. -/
theorem genLoop_homotopic_const_of_mem_nhdsKer {y : Y} (p : GenLoop N Y y)
    (h : ∀ t, p t ∈ nhdsKer {y}) : GenLoop.Homotopic GenLoop.const p := by
  classical
  refine ⟨{ toFun := fun q ↦ if q.1 = 0 then y else p q.2
            continuous_toFun := ?_
            map_zero_left := fun s ↦ by simp
            map_one_left := fun s ↦ by simp
            prop' := ?_ }⟩
  · rw [continuous_def]
    intro W hW
    by_cases hy : y ∈ W
    · convert isOpen_univ
      ext q
      simp only [mem_preimage, mem_univ, iff_true]
      split_ifs
      · exact hy
      · exact mem_nhdsKer.1 (h q.2) W hW (singleton_subset_iff.2 hy)
    · have : (fun q : I × (N → I) ↦ if q.1 = 0 then y else p q.2) ⁻¹' W =
          {q | q.1 ≠ 0} ∩ Prod.snd ⁻¹' (p.val ⁻¹' W) := by
        ext q
        simp only [mem_preimage, mem_inter_iff, mem_ofPred_eq]
        split_ifs with h0 <;> simp [h0, hy]
      rw [this]
      exact (isOpen_ne.preimage continuous_fst).inter
        ((hW.preimage p.val.continuous).preimage continuous_snd)
  · intro t s hs
    change (if t = 0 then y else p s) = y
    split_ifs
    · rfl
    · exact p.property s hs

/-- A class of generalized loops that stay in the least neighbourhood of the base point is
trivial. This is the contraction of a generalized loop into the least neighbourhood of its base
point. -/
theorem homotopyGroup_one_eq_mk_of_mem_nhdsKer [DecidableEq N] [Nonempty N] {y : Y}
    (p : GenLoop N Y y) (h : ∀ t, p t ∈ nhdsKer {y}) : (1 : HomotopyGroup N Y y) = ⟦p⟧ := by
  rw [HomotopyGroup.one_def]
  exact Quotient.sound (genLoop_homotopic_const_of_mem_nhdsKer p h)

end Contraction

section Image

variable (N : Type*) [DecidableEq N] [Nonempty N] {X : Type*} [TopologicalSpace X]

/-- The image in `π_N(X, x)` of the homotopy group of a subset `U` containing `x`, under the map
induced by the inclusion. -/
def homotopyImage (U : Set X) (x : X) (hx : x ∈ U) : Subgroup (HomotopyGroup N X x) :=
  (homotopyGroupMapHom (⟨Subtype.val, continuous_subtypeVal⟩ : C(U, X)) (⟨x, hx⟩ : U)).range

variable {N}

/-- The coordinates of a loop in `U` that stays in the least neighbourhood of the base point in
coordinate `j` give the trivial element: if every coordinate `j` of the points of `U` lies in the
least neighbourhood of `x j`, the image of `π_N(U, x)` in `π_N(Z j, x j)` is trivial. -/
theorem homotopyGroupPiMulEquivOfIndex_eq_one_of_mem_homotopyImage {ι : Type*}
    {Z : ι → Type*} [∀ i, TopologicalSpace (Z i)] {U : Set (∀ i, Z i)}
    {x : ∀ i, Z i} {hx : x ∈ U} {j : ι} (hU : ∀ w ∈ U, w j ∈ nhdsKer {x j})
    {g : HomotopyGroup N (∀ i, Z i) x} (hg : g ∈ homotopyImage N U x hx) :
    homotopyGroupPiMulEquivOfIndex N x g j = 1 := by
  obtain ⟨a, rfl⟩ := hg
  induction a using Quotient.inductionOn with | h q => ?_
  exact (homotopyGroup_one_eq_mk_of_mem_nhdsKer (N := N)
    (genLoopMap (ContinuousMap.eval j) x
      (genLoopMap (⟨Subtype.val, continuous_subtypeVal⟩ : C(U, ∀ i, Z i)) ⟨x, hx⟩ q))
    fun t ↦ hU _ (q t).property).symm

/-- In a product of Alexandrov-discrete spaces (for instance, finite spaces), the images of the
homotopy groups of the open neighbourhoods of `x` have trivial intersection. -/
theorem iInf_homotopyImage_eq_bot {ι : Type*} {Z : ι → Type*} [∀ i, TopologicalSpace (Z i)]
    [∀ i, AlexandrovDiscrete (Z i)] (x : ∀ i, Z i) :
    ⨅ (U : Set (∀ i, Z i)) (hU : IsOpen U ∧ x ∈ U), homotopyImage N U x hU.2 = ⊥ := by
  refine (Subgroup.eq_bot_iff_forall _).2 fun g hg ↦ ?_
  refine (homotopyGroupPiMulEquivOfIndex N x).injective (funext fun j ↦ ?_)
  rw [map_one]
  let U : Set (∀ i, Z i) := (fun w ↦ w j) ⁻¹' nhdsKer {x j}
  have hU : IsOpen U ∧ x ∈ U :=
    ⟨isOpen_nhdsKer.preimage (continuous_apply j), subset_nhdsKer (mem_singleton (x j))⟩
  have hgU : g ∈ homotopyImage N U x hU.2 := Subgroup.mem_iInf.1 (Subgroup.mem_iInf.1 hg U) hU
  exact homotopyGroupPiMulEquivOfIndex_eq_one_of_mem_homotopyImage (fun w hw ↦ hw) hgU

/-- In a product of Alexandrov-discrete spaces, the images of the homotopy groups of the
neighbourhoods of `x` have trivial intersection. -/
theorem iInf_homotopyImage_nhds_eq_bot {ι : Type*} {Z : ι → Type*}
    [∀ i, TopologicalSpace (Z i)] [∀ i, AlexandrovDiscrete (Z i)] (x : ∀ i, Z i) :
    ⨅ (U : Set (∀ i, Z i)) (hU : U ∈ 𝓝 x),
      homotopyImage N U x (mem_of_mem_nhds hU) = ⊥ := by
  refine eq_bot_iff.2 fun g hg ↦ ?_
  have h := iInf_homotopyImage_eq_bot (N := N) x
  refine h ▸ Subgroup.mem_iInf.2 fun U ↦ Subgroup.mem_iInf.2 fun hU ↦ ?_
  exact Subgroup.mem_iInf.1 (Subgroup.mem_iInf.1 hg U) (hU.1.mem_nhds hU.2)

end Image

section Trivial

variable (N : Type*) [DecidableEq N] [Nonempty N] {ι : Type*} {Z : ι → Type*}
  [∀ i, TopologicalSpace (Z i)]

/-- The elements of `π_N(∏ Z i, x)` whose coordinates indexed by `E` are trivial. -/
def trivialOnSubgroup (x : ∀ i, Z i) (E : Set ι) : Subgroup (HomotopyGroup N (∀ i, Z i) x) :=
  (Subgroup.pi E fun _ ↦ ⊥).comap (homotopyGroupPiMulEquivOfIndex N x).toMonoidHom

variable {N}

/-- An element lies in `trivialOnSubgroup N x E` when its coordinates indexed by `E` are
trivial. -/
theorem mem_trivialOnSubgroup {x : ∀ i, Z i} {E : Set ι} {g : HomotopyGroup N (∀ i, Z i) x} :
    g ∈ trivialOnSubgroup N x E ↔ ∀ i ∈ E, homotopyGroupPiMulEquivOfIndex N x g i = 1 :=
  Iff.rfl

/-- For each neighbourhood `U` of `x` there is a finite set `E` of indices such that every
element of `π_N(∏ Z i, x)` that is trivial on the coordinates in `E` comes from `π_N(U, x)`. -/
theorem exists_trivialOnSubgroup_le_homotopyImage {U : Set (∀ i, Z i)} {x : ∀ i, Z i}
    (hU : U ∈ 𝓝 x) :
    ∃ E : Finset ι, trivialOnSubgroup N x E ≤ homotopyImage N U x (mem_of_mem_nhds hU) := by
  classical
  have hx : x ∈ U := mem_of_mem_nhds hU
  rw [nhds_pi, Filter.mem_pi'] at hU
  obtain ⟨E, t, ht, hEU⟩ := hU
  refine ⟨E, fun g hg ↦ ?_⟩
  rw [mem_trivialOnSubgroup] at hg
  let γ : ∀ i, GenLoop N (Z i) (x i) := fun i ↦
    if i ∈ E then GenLoop.const else (homotopyGroupPiEquivOfIndex N x g i).out
  have hγ : ∀ s, genLoopPi γ s ∈ U := fun s ↦ hEU fun i hi ↦ by
    have : γ i = GenLoop.const := ite_eq_left (Finset.mem_coe.1 hi)
    simp only [genLoopPi_apply, this, GenLoop.const_apply]
    exact mem_of_mem_nhds (ht i)
  let δ : GenLoop N U ⟨x, hx⟩ :=
    ⟨⟨fun s ↦ ⟨genLoopPi γ s, hγ s⟩, (genLoopPi γ).val.continuous.subtype_mk _⟩,
      fun s hs ↦ Subtype.ext ((genLoopPi γ).property s hs)⟩
  refine ⟨⟦δ⟧, (homotopyGroupPiMulEquivOfIndex N x).injective (funext fun i ↦ ?_)⟩
  change (⟦genLoopMap (ContinuousMap.eval i) x (genLoopPi γ)⟧ :
    HomotopyGroup N (Z i) (x i)) = _
  rw [genLoopMap_eval_genLoopPi]
  by_cases hi : i ∈ E
  · rw [hg i hi]
    rw [show γ i = GenLoop.const from ite_eq_left hi, HomotopyGroup.one_def]
  · rw [show γ i = _ from ite_eq_right hi]
    exact Quotient.out_eq _

/-- The splitting of `π_N(∏ Z i, x)` into the product of the homotopy groups of the factors
indexed by `E` and of those indexed by the complement of `E`. -/
def homotopyGroupPiSubtypeProdMulEquiv (N : Type*) [DecidableEq N] [Nonempty N] (x : ∀ i, Z i)
    (E : Set ι) [DecidablePred (· ∈ E)] :
    HomotopyGroup N (∀ i, Z i) x ≃*
      (∀ i : {i // i ∈ E}, HomotopyGroup N (Z i.val) (x i.val)) ×
        ∀ i : {i // i ∉ E}, HomotopyGroup N (Z i.val) (x i.val) :=
  (homotopyGroupPiMulEquivOfIndex N x).trans
    { Equiv.piEquivPiSubtypeProd (· ∈ E) fun i ↦ HomotopyGroup N (Z i) (x i) with
      map_mul' _ _ := rfl }

/-- The two components of the splitting are the restrictions of the coordinates. -/
@[simp]
theorem homotopyGroupPiSubtypeProdMulEquiv_apply (x : ∀ i, Z i) (E : Set ι)
    [DecidablePred (· ∈ E)] (g : HomotopyGroup N (∀ i, Z i) x) :
    homotopyGroupPiSubtypeProdMulEquiv N x E g =
      (fun i : {i // i ∈ E} ↦ homotopyGroupPiMulEquivOfIndex N x g i.val,
        fun i : {i // i ∉ E} ↦ homotopyGroupPiMulEquivOfIndex N x g i.val) :=
  rfl

/-- Under the splitting `homotopyGroupPiSubtypeProdMulEquiv`, the elements trivial on `E` are
those whose first component is trivial: `trivialOnSubgroup N x E` is the second direct factor. -/
theorem mem_trivialOnSubgroup_iff_fst_eq_one {x : ∀ i, Z i} {E : Set ι}
    [DecidablePred (· ∈ E)] {g : HomotopyGroup N (∀ i, Z i) x} :
    g ∈ trivialOnSubgroup N x E ↔ (homotopyGroupPiSubtypeProdMulEquiv N x E g).1 = 1 := by
  rw [mem_trivialOnSubgroup, homotopyGroupPiSubtypeProdMulEquiv_apply, funext_iff]
  exact ⟨fun h i ↦ h i.val i.property, fun h i hi ↦ h ⟨i, hi⟩⟩

/-- The image of `trivialOnSubgroup N x E` under the splitting is the second factor. -/
theorem map_trivialOnSubgroup (x : ∀ i, Z i) (E : Set ι) [DecidablePred (· ∈ E)] :
    (trivialOnSubgroup N x E).map (homotopyGroupPiSubtypeProdMulEquiv N x E).toMonoidHom =
      (⊥ : Subgroup (∀ i : {i // i ∈ E}, HomotopyGroup N (Z i.val) (x i.val))).prod ⊤ := by
  ext ⟨a, b⟩
  simp only [Subgroup.mem_map, MulEquiv.coe_toMonoidHom, Subgroup.mem_prod, Subgroup.mem_bot,
    Subgroup.mem_top, and_true]
  constructor
  · rintro ⟨g, hg, h⟩
    rw [← show (homotopyGroupPiSubtypeProdMulEquiv N x E g).1 = a from congrArg Prod.fst h]
    exact mem_trivialOnSubgroup_iff_fst_eq_one.1 hg
  · rintro rfl
    refine ⟨(homotopyGroupPiSubtypeProdMulEquiv N x E).symm (1, b), ?_, by simp⟩
    rw [mem_trivialOnSubgroup_iff_fst_eq_one, MulEquiv.apply_symm_apply]

/-- The elements trivial on `E` form a group isomorphic to the product of the homotopy groups of
the factors indexed by the complement of `E`. -/
def trivialOnSubgroupMulEquiv (N : Type*) [DecidableEq N] [Nonempty N] (x : ∀ i, Z i)
    (E : Set ι) [DecidablePred (· ∈ E)] :
    trivialOnSubgroup N x E ≃* ∀ i : {i // i ∉ E}, HomotopyGroup N (Z i.val) (x i.val) where
  toFun g := (homotopyGroupPiSubtypeProdMulEquiv N x E g.val).2
  invFun b := ⟨(homotopyGroupPiSubtypeProdMulEquiv N x E).symm (1, b), by
    rw [mem_trivialOnSubgroup_iff_fst_eq_one, MulEquiv.apply_symm_apply]⟩
  left_inv g := by
    ext1
    refine (homotopyGroupPiSubtypeProdMulEquiv N x E).symm_apply_eq.2 ?_
    exact Prod.ext (mem_trivialOnSubgroup_iff_fst_eq_one.1 g.property).symm rfl
  right_inv b := by simp
  map_mul' g h := by
    simp only [Subgroup.coe_mul, map_mul]
    rfl

end Trivial

end TopologyByExample

end

end _Consolidated_011

-- Source: TopologyByExample.Theorems.HomotopyGroupInseparable
section _Consolidated_012

/-!
# Homotopy groups and inseparable points

Homotopy groups are insensitive to replacing a space by its Kolmogorov quotient:

* `genLoop_homotopic_of_inseparable`: generalized loops with pointwise inseparable values are
  homotopic relative to the boundary;
* `homotopyGroupMap_bijective_of_inseparable`, `homotopyGroupMulEquivOfInseparable`: a map with
  a right inverse `g` such that `g ∘ f` moves every point to an inseparable point induces
  isomorphisms of homotopy groups;
* `homotopyGroupMulEquivOfHomeomorph`, `homotopyGroupProdIndiscreteMulEquiv`,
  `homotopyGroupSeparationQuotientMulEquiv`: homeomorphisms, the projection from a product with
  an indiscrete space and the Kolmogorov quotient map induce isomorphisms of homotopy groups.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Function Topology unitInterval

namespace TopologyByExample

section Inseparable

variable {N X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- Two generalized loops whose values are pointwise inseparable are homotopic relative to the
boundary: the homotopy is the first loop at time `0` and the second loop afterwards. -/
theorem genLoop_homotopic_of_inseparable {x : X} {p q : GenLoop N X x}
    (h : ∀ t, Inseparable (p t) (q t)) : GenLoop.Homotopic p q := by
  classical
  refine ⟨{ toFun := fun s ↦ if s.1 = 0 then p s.2 else q s.2
            continuous_toFun := ?_
            map_zero_left := fun t ↦ by simp
            map_one_left := fun t ↦ by simp
            prop' := fun τ t ht ↦ ?_ }⟩
  · rw [continuous_def]
    intro W hW
    convert (hW.preimage p.val.continuous).preimage continuous_snd using 1
    ext s
    simp only [mem_preimage]
    split_ifs
    · rfl
    · exact ((h s.2).mem_open_iff hW).symm
  · change (if τ = 0 then p t else q t) = p t
    split_ifs
    · rfl
    · exact (q.property t ht).trans (p.property t ht).symm

/-- The generalized loop obtained by composing a generalized loop at `x` with a continuous map
`f`, as a generalized loop at a point `y` equal to `f x`. -/
def genLoopMapOfEq (f : C(X, Y)) {x : X} {y : Y} (h : f x = y) (p : GenLoop N X x) :
    GenLoop N Y y :=
  ⟨f.comp p.val, fun t ht ↦ by rw [ContinuousMap.comp_apply, p.property t ht, h]⟩

@[simp]
theorem genLoopMapOfEq_apply (f : C(X, Y)) {x : X} {y : Y} (h : f x = y) (p : GenLoop N X x)
    (t : N → I) : genLoopMapOfEq f h p t = f (p t) :=
  rfl

/-- If `f ∘ g` is the identity and `g ∘ f` moves every point to an inseparable point, then `f`
induces a bijection of homotopy groups. -/
theorem homotopyGroupMap_bijective_of_inseparable (f : C(X, Y)) (g : C(Y, X)) {x : X}
    (hx : g (f x) = x) (hfg : ∀ y, f (g y) = y) (hgf : ∀ z, Inseparable (g (f z)) z) :
    Bijective (homotopyGroupMap (N := N) f x) := by
  refine ⟨fun a b hab ↦ ?_, fun b ↦ ?_⟩
  · induction a using Quotient.inductionOn with | h p => ?_
    induction b using Quotient.inductionOn with | h q => ?_
    have hab' : (⟦genLoopMap f x p⟧ : HomotopyGroup N Y (f x)) = ⟦genLoopMap f x q⟧ := hab
    have h : GenLoop.Homotopic (genLoopMap f x p) (genLoopMap f x q) := Quotient.exact hab'
    have h' : GenLoop.Homotopic (genLoopMapOfEq g hx (genLoopMap f x p))
        (genLoopMapOfEq g hx (genLoopMap f x q)) :=
      ContinuousMap.HomotopicRel.comp_continuousMap h g
    exact Quotient.sound <|
      ((genLoop_homotopic_of_inseparable fun t ↦ (hgf (p t)).symm).trans h').trans
        (genLoop_homotopic_of_inseparable fun t ↦ hgf (q t))
  · induction b using Quotient.inductionOn with | h q => ?_
    refine ⟨⟦genLoopMapOfEq g hx q⟧, ?_⟩
    exact congrArg (fun r ↦ (⟦r⟧ : HomotopyGroup N Y (f x)))
      (GenLoop.ext _ _ fun t ↦ hfg (q t))

/-- The bijection of homotopy groups induced by a map `f` with a right inverse `g` such that
`g ∘ f` moves every point to an inseparable point. -/
def homotopyGroupEquivOfInseparable (f : C(X, Y)) (g : C(Y, X)) {x : X} (hx : g (f x) = x)
    (hfg : ∀ y, f (g y) = y) (hgf : ∀ z, Inseparable (g (f z)) z) :
    HomotopyGroup N X x ≃ HomotopyGroup N Y (f x) :=
  Equiv.ofBijective _ (homotopyGroupMap_bijective_of_inseparable f g hx hfg hgf)

/-- The isomorphism of homotopy groups induced by a map `f` with a right inverse `g` such that
`g ∘ f` moves every point to an inseparable point. -/
def homotopyGroupMulEquivOfInseparable [DecidableEq N] [Nonempty N] (f : C(X, Y))
    (g : C(Y, X)) {x : X} (hx : g (f x) = x) (hfg : ∀ y, f (g y) = y)
    (hgf : ∀ z, Inseparable (g (f z)) z) :
    HomotopyGroup N X x ≃* HomotopyGroup N Y (f x) :=
  MulEquiv.ofBijective (homotopyGroupMapHom f x)
    (homotopyGroupMap_bijective_of_inseparable f g hx hfg hgf)

@[simp]
theorem homotopyGroupMulEquivOfInseparable_apply [DecidableEq N] [Nonempty N] (f : C(X, Y))
    (g : C(Y, X)) {x : X} (hx : g (f x) = x) (hfg : ∀ y, f (g y) = y)
    (hgf : ∀ z, Inseparable (g (f z)) z) (a : HomotopyGroup N X x) :
    homotopyGroupMulEquivOfInseparable f g hx hfg hgf a = homotopyGroupMap f x a :=
  rfl

/-- A homeomorphism induces an isomorphism of homotopy groups. -/
def homotopyGroupMulEquivOfHomeomorph [DecidableEq N] [Nonempty N] (e : X ≃ₜ Y) (x : X) :
    HomotopyGroup N X x ≃* HomotopyGroup N Y (e x) :=
  homotopyGroupMulEquivOfInseparable e.toContinuousMap e.symm.toContinuousMap
    (e.symm_apply_apply x) e.apply_symm_apply fun z ↦ congrArg 𝓝 (e.symm_apply_apply z)

/-- The projection from the product with an indiscrete space induces an isomorphism of
homotopy groups. -/
def homotopyGroupProdIndiscreteMulEquiv [DecidableEq N] [Nonempty N] {Z : Type*}
    [TopologicalSpace Z] [IndiscreteTopology Z] (y : Y) (z : Z) :
    HomotopyGroup N (Y × Z) (y, z) ≃* HomotopyGroup N Y y :=
  homotopyGroupMulEquivOfInseparable (ContinuousMap.fst : C(Y × Z, Y))
    ⟨fun y' ↦ (y', z), by fun_prop⟩ rfl (fun _ ↦ rfl)
    fun _ ↦ Inseparable.prod (Inseparable.refl _) (Inseparable.all _ _)

end Inseparable

/-! ### The Kolmogorov quotient -/

section SeparationQuotient

variable {X : Type*} [TopologicalSpace X]

open SeparationQuotient

open Classical in
/-- A section of the Kolmogorov quotient map sending the class of `x` to `x`. -/
def separationQuotientSection (x : X) : SeparationQuotient X → X := fun z ↦
  if z = mk x then x else surjInv surjective_mk z

theorem mk_separationQuotientSection (x : X) (z : SeparationQuotient X) :
    mk (separationQuotientSection x z) = z := by
  unfold separationQuotientSection
  split_ifs with h
  · exact h.symm
  · exact surjInv_eq surjective_mk z

@[simp]
theorem separationQuotientSection_mk (x : X) : separationQuotientSection x (mk x) = x := by
  simp [separationQuotientSection]

/-- Every section of the Kolmogorov quotient map is continuous; in particular
`separationQuotientSection x` is. -/
theorem continuous_separationQuotientSection (x : X) :
    Continuous (separationQuotientSection x) := by
  rw [continuous_def]
  intro U hU
  convert isOpenMap_mk U hU using 1
  ext z
  constructor
  · intro hz
    exact ⟨_, hz, mk_separationQuotientSection x z⟩
  · rintro ⟨u, hu, rfl⟩
    exact ((mk_eq_mk.1 (mk_separationQuotientSection x (mk u))).mem_open_iff hU).2 hu

/-- The section `separationQuotientSection x` as a continuous map. -/
def separationQuotientSectionMap (x : X) : C(SeparationQuotient X, X) :=
  ⟨separationQuotientSection x, continuous_separationQuotientSection x⟩

/-- The Kolmogorov quotient map induces a bijection of homotopy groups in every degree. -/
def homotopyGroupSeparationQuotientEquiv (n : ℕ) (x : X) :
    HomotopyGroup.Pi n X x ≃ HomotopyGroup.Pi n (SeparationQuotient X) (mk x) :=
  homotopyGroupEquivOfInseparable ⟨mk, continuous_mk⟩ (separationQuotientSectionMap x)
    (separationQuotientSection_mk x) (mk_separationQuotientSection x)
    fun _ ↦ mk_eq_mk.1 (mk_separationQuotientSection x _)

/-- The Kolmogorov quotient map induces an isomorphism `π_{n+1}(X, x) ≃* π_{n+1}(X/~, [x])`. -/
def homotopyGroupSeparationQuotientMulEquiv (n : ℕ) (x : X) :
    HomotopyGroup.Pi (n + 1) X x ≃* HomotopyGroup.Pi (n + 1) (SeparationQuotient X) (mk x) :=
  homotopyGroupMulEquivOfInseparable ⟨mk, continuous_mk⟩ (separationQuotientSectionMap x)
    (separationQuotientSection_mk x) (mk_separationQuotientSection x)
    fun _ ↦ mk_eq_mk.1 (mk_separationQuotientSection x _)

@[simp]
theorem homotopyGroupSeparationQuotientMulEquiv_apply (n : ℕ) (x : X)
    (a : HomotopyGroup.Pi (n + 1) X x) :
    homotopyGroupSeparationQuotientMulEquiv n x a = homotopyGroupMap ⟨mk, continuous_mk⟩ x a :=
  rfl

end SeparationQuotient

end TopologyByExample

end

end _Consolidated_012

-- Source: TopologyByExample.Theorems.IncidenceAxesRigidity
section _Consolidated_013

/-!
# Rigidity of a direct sum with distinct incidence spaces on the axes

A block determines its coordinate line. Each point on the line shares some
block with all but finitely many points of the original block. A point off the
line can share a block with at most one point of that line.

Consequently a permutation preserving the blocks in both directions carries
each line to a line. On those lines it induces a homeomorphism of the original
incidence spaces. Distinct labels force the direction to stay the same, and
sharp transitivity determines the map on each line from its value at one point.
The finite support condition then propagates the value at the identity everywhere.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

open Set

namespace TopologyByExample.Spaces.Incidence.Axes

private theorem block_continuous {A B : Model} (f : A.X ≃ B.X)
    (h : ∀ a, ∃ b, MapsTo f (block A.S a) (block B.S b))
    (k : ∀ b, ∃ a, MapsTo f.symm (block B.S b) (block A.S a)) :
    Continuous f := by
  refine continuous_def.mpr fun U hu ↦ Incidence.isOpen_iff.mpr ⟨?_, ?_⟩
  · rintro ⟨x, hx⟩
    obtain ⟨J, hj, hf⟩ := (Incidence.isOpen_iff.mp hu).1 ⟨f x, hx⟩
    choose g hg using k
    refine ⟨g '' J, hj.image _, (hf.preimage f.injective.injOn).subset ?_⟩
    rintro y ⟨hy, hn⟩
    refine ⟨hy, fun hmem ↦ hn ?_⟩
    obtain ⟨b, hb, hfb⟩ := mem_iUnion₂.mp hmem
    exact mem_iUnion₂.mpr ⟨g b, mem_image_of_mem _ hb, by simpa using hg b hfb⟩
  · intro a x hx ha
    obtain ⟨b, hb⟩ := h a
    have hf := (Incidence.isOpen_iff.mp hu).2 b (f x) hx (hb ha)
    exact (hf.preimage f.injective.injOn).subset fun y hy ↦ ⟨hb hy.1, hy.2⟩

private theorem line_equiv {A B Z : Type} {f : A → Z} {g : B → Z}
    (hf : Function.Injective f) (hg : Function.Injective g) (e : Equiv.Perm Z)
    (h : MapsTo e (range f) (range g)) (k : MapsTo e.symm (range g) (range f)) :
    ∃ u : A ≃ B, ∀ a, e (f a) = g (u a) := by
  choose u hu using fun a ↦ (show ∃ b, g b = e (f a) from h (mem_range_self a))
  have hi : Function.Injective u := fun a b hab ↦
    hf (e.injective ((hu a).symm.trans ((congrArg g hab).trans (hu b))))
  have hs : Function.Surjective u := by
    intro b
    obtain ⟨a, ha⟩ := k (mem_range_self b)
    exact ⟨a, hg ((hu a).trans (e.eq_symm_apply.mp ha))⟩
  exact ⟨Equiv.ofBijective u ⟨hi, hs⟩, fun a ↦ (hu a).symm⟩

variable {I : Type} {M : I → Model}

private def Share (p q : GroupOf M) : Prop := ∃ B ∈ blocks M, p ∈ B ∧ q ∈ B

private theorem off_axis {x : GroupOf M} {i j : I} (hne : i ≠ j)
    (u : (M j).X) : (lineMap x j u).val i = x.val i := by
  change x.val i * (put (M := M) j u.val).val i = _
  rw [put_other hne, mul_one]

private theorem in_line {p q x : GroupOf M} {i : I} (hq : q ∈ range (lineMap x i))
    (h : Share p q) (hne : p.val i ≠ q.val i) : p ∈ range (lineMap x i) := by
  obtain ⟨_, ⟨y, j, a, rfl⟩, ⟨u, _, rfl⟩, ⟨v, _, rfl⟩⟩ := h
  have hij : i = j := by
    by_contra hn
    exact hne ((off_axis hn u).trans (off_axis hn v).symm)
  subst j
  rw [← line_of_mem hq, line_of_mem (mem_range_self (f := lineMap y i) v)]
  exact mem_range_self u

private theorem two_neighbours {p q r x : GroupOf M} {i : I}
    (hq : q ∈ range (lineMap x i)) (hr : r ∈ range (lineMap x i)) (hne : q ≠ r)
    (hpq : Share p q) (hpr : Share p r) : p ∈ range (lineMap x i) := by
  by_cases h₁ : p.val i = q.val i
  · apply in_line hr hpr
    intro h₂
    obtain ⟨u, rfl⟩ := hq
    obtain ⟨v, rfl⟩ := hr
    have he := h₁.symm.trans h₂
    change x.val i * (put (M := M) i u.val).val i =
      x.val i * (put (M := M) i v.val).val i at he
    rw [put_same, put_same] at he
    exact hne (congrArg (lineMap x i) (Point.ext (mul_left_cancel he)))
  exact in_line hq hpq h₁

private theorem maps_line (e : Equiv.Perm (GroupOf M))
    (h : ∀ B, B ∈ blocks M → e '' B ∈ blocks M)
    {x y : GroupOf M} {i j : I} {B : Set (GroupOf M)} (hb : B ∈ blocks M)
    (hs : B ⊆ range (lineMap x i)) (ht : e '' B ⊆ range (lineMap y j)) :
    MapsTo e (range (lineMap x i)) (range (lineMap y j)) := by
  obtain ⟨a, rfl⟩ := block_of_subset hb hs
  rintro _ ⟨p, rfl⟩
  have hf : {q : (M i).X | ¬ ∃ b, p ∈ block (M i).S b ∧ q ∈ block (M i).S b}.Finite :=
    (M i).exceptional p
  obtain ⟨q, hq, r, hr, hne⟩ := ((block_inf (M i).labels a).sdiff hf).nontrivial
  have rel (u : (M i).X) (hu : ¬ ¬ ∃ b, p ∈ block (M i).S b ∧ u ∈ block (M i).S b) :
      Share (e (lineMap x i p)) (e (lineMap x i u)) := by
    obtain ⟨b, hp, hb⟩ := not_not.mp hu
    exact ⟨_, h _ ⟨x, i, b, rfl⟩, mem_image_of_mem _ (mem_image_of_mem _ hp),
      mem_image_of_mem _ (mem_image_of_mem _ hb)⟩
  exact two_neighbours (ht (mem_image_of_mem _ (mem_image_of_mem _ hq.1)))
    (ht (mem_image_of_mem _ (mem_image_of_mem _ hr.1)))
    (e.injective.ne ((lineMap_inj x i).ne hne)) (rel q hq.2) (rel r hr.2)

private theorem chart_maps_block (e : Equiv.Perm (GroupOf M))
    (h : ∀ B, B ∈ blocks M → e '' B ∈ blocks M)
    {x y : GroupOf M} {i j : I} {u : (M i).X ≃ (M j).X}
    (hu : ∀ a, e (lineMap x i a) = lineMap y j (u a)) (b : (M i).G) :
    ∃ c, MapsTo u (block (M i).S b) (block (M j).S c) := by
  have hb : e '' (lineMap x i '' block (M i).S b) ∈ blocks M := h _ ⟨x, i, b, rfl⟩
  have hs : e '' (lineMap x i '' block (M i).S b) ⊆ range (lineMap y j) := by
    rintro _ ⟨_, ⟨a, _, rfl⟩, rfl⟩
    exact ⟨u a, (hu a).symm⟩
  obtain ⟨c, hc⟩ := block_of_subset hb hs
  refine ⟨c, fun a ha ↦ ?_⟩
  have hm := mem_image_of_mem e (mem_image_of_mem (lineMap x i) ha)
  rw [hc, hu] at hm
  exact (lineMap_inj y j).mem_set_image.mp hm

private theorem line_homeomorph (e : Equiv.Perm (GroupOf M))
    (h : ∀ B, B ∈ blocks M ↔ e '' B ∈ blocks M) (x : GroupOf M) (i : I) :
    ∃ (j : I) (f : (M i).X ≃ₜ (M j).X), ∀ a, e (lineMap x i a) = lineMap (e x) j (f a) := by
  have hf (B) := (h B).mp
  have hg (B) (hb : B ∈ blocks M) : e.symm '' B ∈ blocks M := by
    apply (h _).mpr
    simpa using hb
  let B := lineMap x i '' block (M i).S 1
  have hb : B ∈ blocks M := ⟨x, i, 1, rfl⟩
  obtain ⟨y, j, b, he⟩ := hf B hb
  have hs : B ⊆ range (lineMap x i) := image_subset_range _ _
  have ht : e '' B ⊆ range (lineMap y j) := he.symm ▸ image_subset_range _ _
  have hxy := maps_line e hf hb hs ht
  have hyx := maps_line e.symm hg (hf B hb) ht (by simpa using hs)
  have heq := line_of_mem (hxy (self_mem_line x i))
  rw [← heq] at hxy hyx
  obtain ⟨u, hu⟩ := line_equiv (lineMap_inj x i) (lineMap_inj (e x) j) e hxy hyx
  have hv (a : (M j).X) : e.symm (lineMap (e x) j a) = lineMap x i (u.symm a) := by
    apply e.injective
    rw [e.apply_symm_apply, hu, u.apply_symm_apply]
  have hu' := chart_maps_block e hf hu
  have hv' := chart_maps_block e.symm hg hv
  exact ⟨j, ⟨u, block_continuous u hu' hv', block_continuous u.symm hv' hu'⟩, hu⟩

/-- For pairwise nonhomeomorphic axes every permutation preserving the family
of blocks is a single left translation. -/
public theorem translations (M : I → Model)
    (distinct : ∀ i j, ((M i).X ≃ₜ (M j).X) → i = j)
    (e : Equiv.Perm (GroupOf M)) (h : ∀ B, B ∈ blocks M ↔ e '' B ∈ blocks M) :
    ∃ g, ∀ x, e x = g * x := by
  refine ⟨e 1, induction_put (P := fun x ↦ e x = e 1 * x) (mul_one _).symm ?_⟩
  intro x hx i a
  obtain ⟨j, f, hf⟩ := line_homeomorph e h x i
  have hij := distinct i j f
  subst j
  have h1 : f ⟨1⟩ = ⟨1⟩ := by
    apply lineMap_inj (e x) i
    rw [← hf, lineMap_one, lineMap_one]
  change e (lineMap x i ⟨a⟩) = _
  rw [hf, (M i).sharp f h1, hx, lineMap, mul_assoc]

end TopologyByExample.Spaces.Incidence.Axes

end _Consolidated_013

-- Source: TopologyByExample.Theorems.IncidenceExtensionActions
section _Consolidated_014

/-!
# Homeomorphisms of incidence spaces with extra points

Every homeomorphism acts independently by a translation on the core and a
permutation on the extra points. Adding one or two points preserves countability,
commutativity and periodicity of the homeomorphism group. A single extra point
must be fixed, while a transposition of two extra points combined with a nontrivial
translation has no fixed point.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

public section

namespace TopologyByExample.Spaces.Incidence.Model

/-- A presentation of the homeomorphisms by their independent actions on the
original incidence space and on an extra set of points. -/
structure TranslationAction (M : Model) (I X : Type) [TopologicalSpace X] where
  /-- The original points. -/
  core : M.Y → X
  /-- The extra points. -/
  extra : I → X
  /-- Distinct group elements label distinct points. -/
  core_inj : Function.Injective core
  /-- Distinct extra indices label distinct points. -/
  extra_inj : Function.Injective extra
  /-- Every point has one of the two forms. -/
  cases : ∀ x, (∃ a, x = core a) ∨ (∃ i, x = extra i)
  /-- A pair of actions determines a homeomorphism. -/
  lift : (M.Y ≃ₜ M.Y) → Equiv.Perm I → X ≃ₜ X
  /-- The first action is on the original points. -/
  lift_core : ∀ f σ y, lift f σ (core y) = core (f y)
  /-- The permutation acts on the extra points. -/
  lift_extra : ∀ f σ i, lift f σ (extra i) = extra (σ i)
  /-- This list exhausts the homeomorphisms. -/
  exists_lift : ∀ e, ∃ f σ, e = lift f σ

namespace TranslationAction

variable {M : Model} {I X : Type} [TopologicalSpace X]

section
variable (A : M.TranslationAction I X)
include A

/-- Every homeomorphism acts by a translation on the core and a permutation on the
extra points. -/
private theorem translation_lift (e : X ≃ₜ X) :
    ∃ (a : M.G) (σ : Equiv.Perm I), e = A.lift (M.leftY a) σ := by
  obtain ⟨f, σ, rfl⟩ := A.exists_lift e
  obtain ⟨a, ha⟩ := M.shiftY f
  have hf : f = M.leftY a := Homeomorph.ext ha
  exact ⟨a, σ, by rw [hf]⟩

/-- The extension has only countably many homeomorphisms. -/
theorem countHomeo [Finite I] : CountableHomeomorphismGroup X := by
  have onto : Function.Surjective (fun p : M.G × Equiv.Perm I ↦ A.lift (M.leftY p.1) p.2) := by
    intro e
    obtain ⟨a, σ, h⟩ := A.translation_lift e
    exact ⟨(a, σ), h.symm⟩
  exact ⟨onto.countable⟩

private theorem comm (h : ∀ a b : M.G, a * b = b * a)
    (hp : ∀ σ τ : Equiv.Perm I, ∀ i, σ (τ i) = τ (σ i)) :
    AbelianHomeomorphismGroup X := by
  constructor
  intro f g
  obtain ⟨a, σ, rfl⟩ := A.translation_lift f
  obtain ⟨b, τ, rfl⟩ := A.translation_lift g
  apply Homeomorph.ext
  intro z
  rcases A.cases z with ⟨y, rfl⟩ | ⟨i, rfl⟩
  · simp only [Homeomorph.trans_apply, A.lift_core]
    apply congrArg A.core
    apply Point.ext
    change b * (a * (M.old y).val) = a * (b * (M.old y).val)
    rw [← mul_assoc, h b a, mul_assoc]
  · simp only [Homeomorph.trans_apply, A.lift_extra, hp τ σ]

/-- With at most one extra point only the translation factor contributes. -/
theorem comm01 [Subsingleton I] (h : ∀ a b : M.G, a * b = b * a) :
    AbelianHomeomorphismGroup X :=
  A.comm h fun _ _ _ ↦ Subsingleton.elim _ _

/-- Noncommuting translations still fail to commute on the core. -/
theorem noncomm (h : ∃ a b : M.G, a * b ≠ b * a) :
    ¬ AbelianHomeomorphismGroup X := by
  obtain ⟨a, b, hab⟩ := h
  intro hc
  have he := DFunLike.congr_fun (hc.out (A.lift (M.leftY b) 1)
    (A.lift (M.leftY a) 1)) (A.core (M.pt 1))
  simp only [Homeomorph.trans_apply, A.lift_core] at he
  have ht := congrArg (fun x ↦ (M.old x).val) (A.core_inj he)
  change a * (b * 1) = b * (a * 1) at ht
  exact hab (by simpa using ht)

private theorem iterate_core (a : M.G) (σ : Equiv.Perm I) (n : ℕ) (x : M.Y) :
    (A.lift (M.leftY a) σ)^[n] (A.core x) =
      A.core (M.pt (a ^ n * (M.old x).val)) := by
  induction n with
  | zero => rw [Function.iterate_zero_apply, pow_zero, one_mul]; rfl
  | succ n ih =>
    rw [Function.iterate_succ_apply', ih, A.lift_core, pow_succ', mul_assoc]
    rfl

/-- Take a common multiple of the orders of the translation and permutation. -/
theorem periodic [Finite I] (h : ∀ a : M.G, ∃ n : ℕ, 0 < n ∧ a ^ n = 1) :
    TorsionHomeomorphismGroup X := by
  constructor
  intro f
  obtain ⟨a, σ, rfl⟩ := A.translation_lift f
  obtain ⟨n, hn, ha⟩ := h a
  refine ⟨n * orderOf σ, Nat.mul_pos hn (orderOf_pos σ), funext fun z ↦ ?_⟩
  rcases A.cases z with ⟨y, rfl⟩ | ⟨i, rfl⟩
  · rw [A.iterate_core, pow_mul, ha, one_pow, one_mul]
    rfl
  · have he : Function.Semiconj (A.extra) σ (A.lift (M.leftY a) σ) :=
      fun j ↦ (A.lift_extra _ _ j).symm
    rw [← he.iterate_right _ i, ← Equiv.Perm.coe_pow, Nat.mul_comm, pow_mul,
      pow_orderOf_eq_one, one_pow]
    rfl

/-- An infinite-order translation extends by the identity on extra points. -/
theorem aperiodic (h : ∃ a : M.G, ∀ n : ℕ, 0 < n → a ^ n ≠ 1) :
    ¬ TorsionHomeomorphismGroup X := by
  obtain ⟨a, ha⟩ := h
  intro ht
  obtain ⟨n, hn, he⟩ := ht.out (A.lift (M.leftY a) 1)
  have hi := A.iterate_core a 1 n (M.pt 1)
  rw [he] at hi
  have heq : a ^ n * 1 = 1 := congrArg (fun x ↦ (M.old x).val) (A.core_inj hi.symm)
  exact ha n hn (by simpa using heq)

/-- A single core point and the finitely many extra points meet all orbits. -/
theorem finiteOrbits [Finite I] : FinitelyManyOrbitsSpace X := by
  let rep : Option I → X
    | none => A.core (M.pt 1)
    | some i => A.extra i
  refine ⟨Finite.of_surjective (fun i ↦ Quotient.mk (homeoOrbitSetoid X) (rep i)) ?_⟩
  intro q
  obtain ⟨z, rfl⟩ := Quotient.exists_rep q
  rcases A.cases z with ⟨x, rfl⟩ | ⟨i, rfl⟩
  · obtain ⟨f, hf, _⟩ := M.sharpY.out (M.pt 1) x
    refine ⟨none, Quotient.sound ⟨A.lift f (Equiv.refl I), ?_⟩⟩
    change A.lift f _ (A.core (M.pt 1)) = _
    rw [A.lift_core, hf]
  · exact ⟨some i, rfl⟩

/-- The orbit of any extra point is the nonopen set of all extra points. -/
theorem notOpenOrbits [Nonempty I] (ho : ¬ IsOpen (Set.range A.extra)) :
    ¬ OpenOrbitsSpace X := by
  classical
  intro h
  let i := Classical.arbitrary I
  apply ho
  convert h.out (A.extra i) using 1
  ext z
  constructor
  · rintro ⟨j, rfl⟩
    exact ⟨A.lift (Homeomorph.refl _) (Equiv.swap i j), by simp [A.lift_extra]⟩
  · rintro ⟨e, rfl⟩
    obtain ⟨f, σ, rfl⟩ := A.exists_lift e
    exact ⟨σ i, (A.lift_extra f σ i).symm⟩

private theorem core_surjective [IsEmpty I] : Function.Surjective A.core := by
  intro x
  rcases A.cases x with ⟨a, rfl⟩ | ⟨i, _⟩
  · exact ⟨a, rfl⟩
  exact isEmptyElim i

/-- With no extra points the action is sharply transitive. -/
theorem sharp [IsEmpty I] : UniquelyHomogeneousSpace X where
  out x y := by
    obtain ⟨a, rfl⟩ := A.core_surjective x
    obtain ⟨b, rfl⟩ := A.core_surjective y
    obtain ⟨f, hf, hu⟩ := M.sharpY.out a b
    refine ⟨A.lift f 1, (A.lift_core f 1 a).trans (congrArg A.core hf), ?_⟩
    intro e he
    obtain ⟨g, σ, rfl⟩ := A.exists_lift e
    rw [A.lift_core] at he
    rw [hu g (A.core_inj he), Subsingleton.elim σ 1]

/-- In a Boolean group the translation from one point to another interchanges them. -/
theorem bihomogeneous [IsEmpty I] (h : ∀ a : M.G, a⁻¹ = a) : BihomogeneousSpace X where
  out x y := by
    obtain ⟨a, rfl⟩ := A.core_surjective x
    obtain ⟨b, rfl⟩ := A.core_surjective y
    let g := (M.old b).val * (M.old a).val⁻¹
    refine ⟨A.lift (M.leftY g) 1, ?_, ?_⟩
    · rw [A.lift_core]
      exact congrArg A.core (Point.ext (inv_mul_cancel_right _ _))
    rw [A.lift_core]
    apply congrArg A.core
    apply Point.ext
    change g * (M.old b).val = (M.old a).val
    rw [← h g]
    simp [g, mul_assoc]

/-- A noninvolutory element cannot be interchanged with the identity. -/
theorem nonbool (h : ∃ a : M.G, a⁻¹ ≠ a) : ¬ BihomogeneousSpace X := by
  intro hb
  apply M.nonbool h
  constructor
  intro x y
  obtain ⟨f, hf, hg⟩ := hb.out (A.core x) (A.core y)
  obtain ⟨a, σ, rfl⟩ := A.translation_lift f
  have hx := A.core_inj ((A.lift_core (M.leftY a) σ x).symm.trans hf)
  have hy := A.core_inj ((A.lift_core (M.leftY a) σ y).symm.trans hg)
  exact ⟨left M.S a, hx, hy⟩

end

/-- The permutations of two extra points commute with each other. -/
theorem comm2 (A : M.TranslationAction (Fin 2) X) (h : ∀ a b : M.G, a * b = b * a) :
    AbelianHomeomorphismGroup X :=
  A.comm h (by decide)

/-- A unique extra point is fixed by every homeomorphism. -/
theorem hfpp (A : M.TranslationAction (Fin 1) X) : HomeomorphismFixedPointProperty X := by
  constructor
  intro e
  obtain ⟨f, σ, rfl⟩ := A.exists_lift e
  exact ⟨A.extra 0, (A.lift_extra f σ 0).trans (congrArg _ (Subsingleton.elim _ _))⟩

/-- Combine a nonidentity translation with the transposition of two extra points. -/
theorem notHfpp (A : M.TranslationAction (Fin 2) X) : ¬ HomeomorphismFixedPointProperty X := by
  intro h
  obtain ⟨a, ha⟩ := exists_ne (1 : M.G)
  obtain ⟨z, hz⟩ := h.out (A.lift (M.leftY a) (Equiv.swap 0 1))
  rcases A.cases z with ⟨y, rfl⟩ | ⟨i, rfl⟩
  · rw [A.lift_core] at hz
    have he : a * (M.old y).val = (M.old y).val :=
      congrArg (fun x ↦ (M.old x).val) (A.core_inj hz)
    exact ha (mul_right_cancel (he.trans (one_mul _).symm))
  · rw [A.lift_extra] at hz
    have hswap : ∀ j : Fin 2, Equiv.swap 0 1 j ≠ j := by decide
    exact hswap i (A.extra_inj hz)

end TranslationAction

end TopologyByExample.Spaces.Incidence.Model

end

end _Consolidated_014

-- Source: TopologyByExample.Theorems.IncidenceExtensionOrbits
section _Consolidated_015

/-!
# Orbits and the compact-open topology on the finite extension

The core and the added points are the two homeomorphism orbits when at least
one point is added. The latter orbit is not open. Restriction to the open core
is continuous in the compact-open topology, and each fibre is finite. As the
homeomorphism group of the core is discrete, these fibres are finite open sets
in a T₁ space. Hence the full homeomorphism group is discrete too.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

open Set Topology TopologicalSpace

namespace TopologyByExample.Spaces.Incidence.Model

variable (M : Model) (I : Type) [Finite I]

/-- The compact-open topology on homeomorphisms of the extension is discrete. -/
public theorem discreteZ :
    @DiscreteTopology (M.Z I ≃ₜ M.Z I) (compactOpenHomeoTopology (M.Z I)) := by
  let : TopologicalSpace (M.Z I ≃ₜ M.Z I) := compactOpenHomeoTopology (M.Z I)
  let : TopologicalSpace (M.Y ≃ₜ M.Y) := compactOpenHomeoTopology M.Y
  have : DiscreteTopology (M.Y ≃ₜ M.Y) := M.discreteY
  have : T1Space (M.Z I ≃ₜ M.Z I) := t1Space_of_injective_of_continuous
    (f := Homeomorph.toContinuousMap)
    (fun _ _ h ↦ Homeomorph.ext fun x ↦ DFunLike.congr_fun h x) continuous_induced_dom
  choose r σ he using M.exists_lift I
  have hr (e : M.Z I ≃ₜ M.Z I) (x : M.Y) :
      e (M.core I x) = M.core I (r e x) :=
    (congrArg (fun g : M.Z I ≃ₜ M.Z I ↦ g (M.core I x)) (he e)).trans (M.lift_core I _ _ x)
  have hc : Continuous r := by
    rw [continuous_induced_rng, ContinuousMap.continuous_compactOpen]
    intro K hK U hU
    have eq : {e : M.Z I ≃ₜ M.Z I | MapsTo (r e) K U} =
        Homeomorph.toContinuousMap ⁻¹' {g : C(M.Z I, M.Z I) |
          MapsTo g (M.core I '' K) (M.core I '' U)} := by
      ext e
      change MapsTo (r e) K U ↔ MapsTo e (M.core I '' K) (M.core I '' U)
      constructor
      · rintro h _ ⟨x, hx, rfl⟩
        exact ⟨r e x, h hx, (hr e x).symm⟩
      · intro h x hx
        obtain ⟨y, hy, heq⟩ := h (mem_image_of_mem (M.core I) hx)
        exact M.core_inj I (heq.trans (hr e x)) ▸ hy
    change IsOpen {e : M.Z I ≃ₜ M.Z I | MapsTo (r e) K U}
    rw [eq]
    exact (ContinuousMap.isOpen_setOfPred_mapsTo (hK.image (M.core_open I).continuous)
      ((M.core_open I).isOpenMap U hU)).preimage continuous_induced_dom
  rw [discreteTopology_iff_isOpen_singleton]
  intro e
  let F := r ⁻¹' {r e}
  have ho : IsOpen F := (isOpen_discrete _).preimage hc
  have hf : F.Finite := by
    apply (finite_range (M.lift I (r e))).subset
    intro g hg
    exact ⟨σ g, by rw [← (show r g = r e from hg)]; exact (he g).symm⟩
  have heF : e ∈ F := rfl
  simpa [inter_eq_right.mpr (singleton_subset_iff.mpr heF)] using
    ho.sdiff (hf.sdiff (t := {e})).isClosed

/-- The extension has a compact-open topological homeomorphism group. -/
public theorem cogZ : CompactOpenHomeoGroup (M.Z I) := by
  let : TopologicalSpace (M.Z I ≃ₜ M.Z I) := compactOpenHomeoTopology (M.Z I)
  have : DiscreteTopology (M.Z I ≃ₜ M.Z I) := M.discreteZ I
  exact ⟨continuous_of_discreteTopology, continuous_of_discreteTopology⟩

end TopologyByExample.Spaces.Incidence.Model

namespace TopologyByExample.Spaces.Incidence.Model

/-- The finite extension has the full action by translations and permutations. -/
@[expose] public noncomputable def actionZ (M : Model) (I : Type) [Finite I] :
    M.TranslationAction I (M.Z I) where
  core := M.core I
  extra := M.extra I
  core_inj := M.core_inj I
  extra_inj := M.extra_inj I
  cases := M.casesZ I
  lift := M.lift I
  lift_core := M.lift_core I
  lift_extra := M.lift_extra I
  exists_lift := M.exists_lift I

end TopologyByExample.Spaces.Incidence.Model

end _Consolidated_015

-- Source: TopologyByExample.Theorems.LocallyCompactGroup
section _Consolidated_016

/-!
# Locally compact topological groups

Every weakly locally compact topological group (without any separation assumption) is paracompact
and normal: a compact neighbourhood `K` of `1` generates an open σ-compact (hence regular Lindelöf,
hence paracompact) subgroup `H`, and `G` is the disjoint union of the open left cosets of `H`.

Moreover, every σ-compact weakly locally compact topological group satisfies the countable chain
condition (every pairwise disjoint family of nonempty open sets is countable), proved by passing to
the Hausdorff quotient `G ⧸ closure {1}` and applying a left Haar measure.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology Filter
open scoped Pointwise

namespace TopologyByExample

section LocallyCompactParacompact

variable {G : Type*} [TopologicalSpace G] [Group G] [IsTopologicalGroup G]

/-- Inductive powers `S^n` of a subset `S` of a group, starting at `{1}`. -/
private def setPow (S : Set G) : ℕ → Set G
  | 0 => {1}
  | n + 1 => setPow S n * S

private theorem isCompact_setPow {S : Set G} (hS : IsCompact S) : ∀ n, IsCompact (setPow S n)
  | 0 => isCompact_singleton
  | n + 1 => (isCompact_setPow hS n).mul hS

omit [TopologicalSpace G] [IsTopologicalGroup G] in
private theorem one_mem_setPow {S : Set G} (h1 : (1 : G) ∈ S) : ∀ n, (1 : G) ∈ setPow S n
  | 0 => mem_singleton 1
  | n + 1 => by
      simpa [setPow] using Set.mul_mem_mul (one_mem_setPow h1 n) h1

omit [TopologicalSpace G] [IsTopologicalGroup G] in
private theorem mul_mem_setPow {S : Set G} :
    ∀ {m n : ℕ} {a b : G}, a ∈ setPow S m → b ∈ setPow S n → a * b ∈ setPow S (m + n)
  | m, 0, a, b, ha, hb => by
      rw [setPow, mem_singleton_iff] at hb
      simpa [hb] using ha
  | m, n + 1, a, b, ha, hb => by
      rw [setPow] at hb
      rcases Set.mem_mul.mp hb with ⟨x, hx, y, hy, rfl⟩
      rw [← mul_assoc]
      exact Set.mul_mem_mul (mul_mem_setPow ha hx) hy

omit [TopologicalSpace G] [IsTopologicalGroup G] in
private theorem inv_mem_setPow {S : Set G} (hsym : ∀ x ∈ S, x⁻¹ ∈ S) :
    ∀ {n : ℕ} {a : G}, a ∈ setPow S n → a⁻¹ ∈ setPow S n
  | 0, a, ha => by
      rw [setPow, mem_singleton_iff] at ha
      simp [setPow, ha]
  | n + 1, a, ha => by
      rw [setPow] at ha
      rcases Set.mem_mul.mp ha with ⟨x, hx, y, hy, rfl⟩
      rw [mul_inv_rev]
      have hy' : y⁻¹ ∈ setPow S 1 := by
        simpa [setPow] using Set.mul_mem_mul (mem_singleton (1 : G)) (hsym y hy)
      have hx' : x⁻¹ ∈ setPow S n := inv_mem_setPow hsym hx
      simpa [Nat.add_comm] using mul_mem_setPow hy' hx'

/-- Every weakly locally compact topological group contains an open σ-compact subgroup. -/
theorem exists_open_sigmaCompact_subgroup [WeaklyLocallyCompactSpace G] :
    ∃ H : Subgroup G, IsOpen (H : Set G) ∧ SigmaCompactSpace H := by
  obtain ⟨K, hKc, hKn⟩ := exists_compact_mem_nhds (1 : G)
  let S : Set G := K ∪ K⁻¹
  have hSc : IsCompact S := hKc.union hKc.inv
  have hSn : S ∈ 𝓝 (1 : G) := Filter.mem_of_superset hKn subset_union_left
  have h1S : (1 : G) ∈ S := mem_of_mem_nhds hSn
  have hSsym : ∀ x ∈ S, x⁻¹ ∈ S := by
    rintro x (hx | hx)
    · exact Or.inr (by simpa using hx)
    · exact Or.inl (by simpa using hx)
  let H : Subgroup G :=
    { carrier := ⋃ n : ℕ, setPow S n
      one_mem' := mem_iUnion.mpr ⟨0, one_mem_setPow h1S 0⟩
      mul_mem' := by
        rintro a b ha hb
        rcases mem_iUnion.mp ha with ⟨m, hm⟩
        rcases mem_iUnion.mp hb with ⟨n, hn⟩
        exact mem_iUnion.mpr ⟨m + n, mul_mem_setPow hm hn⟩
      inv_mem' := by
        rintro a ha
        rcases mem_iUnion.mp ha with ⟨n, hn⟩
        exact mem_iUnion.mpr ⟨n, inv_mem_setPow hSsym hn⟩ }
  have hHopen : IsOpen (H : Set G) := by
    rw [isOpen_iff_mem_nhds]
    intro x hx
    rcases mem_iUnion.mp hx with ⟨n, hn⟩
    have hxS : (fun y ↦ x * y) '' S ∈ 𝓝 x := by
      have h1 : (fun y ↦ x * y) 1 = x := mul_one x
      have hmap : Filter.map (fun y ↦ x * y) (𝓝 (1 : G)) = 𝓝 x := by
        simp [h1]
      rw [← hmap]
      exact Filter.image_mem_map hSn
    refine Filter.mem_of_superset hxS ?_
    rintro _ ⟨y, hy, rfl⟩
    exact mem_iUnion.mpr ⟨n + 1, Set.mul_mem_mul hn hy⟩
  have hHsigma : SigmaCompactSpace H := by
    refine ⟨⟨fun n ↦ (Subtype.val : H → G) ⁻¹' setPow S n, ?_, ?_⟩⟩
    · intro n
      rw [Topology.IsInducing.subtypeVal.isCompact_preimage_iff]
      · exact isCompact_setPow hSc n
      · intro x hx
        exact ⟨⟨x, mem_iUnion.mpr ⟨n, hx⟩⟩, rfl⟩
    · ext ⟨x, hx⟩
      simp only [mem_iUnion, mem_preimage, mem_univ, iff_true]
      exact mem_iUnion.mp hx
  exact ⟨H, hHopen, hHsigma⟩

/-- Every weakly locally compact topological group is paracompact. -/
theorem paracompactSpace_of_weaklyLocallyCompactSpace_of_isTopologicalGroup
    [WeaklyLocallyCompactSpace G] : ParacompactSpace G := by
  have : RegularSpace G := @UniformSpace.to_regularSpace G (IsTopologicalGroup.rightUniformSpace G)
  obtain ⟨H, hHopen, hHsigma⟩ := exists_open_sigmaCompact_subgroup (G := G)
  have : SigmaCompactSpace H := hHsigma
  have : LindelofSpace H := inferInstance
  have : RegularSpace H := inferInstance
  have : ParacompactSpace H := ParacompactSpace.of_regularSpace_of_lindelofSpace
  rw [paracompactSpace_iff_sets]
  intro U hUo hUcov
  -- For each left coset `q : G ⧸ H`, pick a representative `g q` and refine `U` on the open coset
  -- `g q • H ≃ₜ H`.
  let rep : G ⧸ H → G := fun q ↦ Quotient.out q
  let e : (q : G ⧸ H) → H ≃ₜ ((fun h : G ↦ rep q * h) '' (H : Set G)) := fun q ↦
    { toFun := fun h ↦ ⟨rep q * h.val, ⟨h.val, h.property, rfl⟩⟩
      invFun := fun y ↦ ⟨(rep q)⁻¹ * y.val, by
        rcases y.property with ⟨h, hh, hy⟩
        simpa [← hy] using hh⟩
      left_inv := fun h ↦ by ext; simp
      right_inv := fun y ↦ by ext; simp
      continuous_toFun := (continuous_const.mul continuous_subtypeVal).subtype_mk
        (fun h ↦ ⟨h.val, h.property, rfl⟩)
      continuous_invFun := (continuous_const.mul continuous_subtypeVal).subtype_mk
        (fun y ↦ by rcases y.property with ⟨h, hh, hy⟩; simpa [← hy] using hh) }
  have hcoset_open : ∀ q : G ⧸ H, IsOpen ((fun h : G ↦ rep q * h) '' (H : Set G)) := fun q ↦
    (Homeomorph.mulLeft (rep q)).isOpenMap _ hHopen
  have hcoset_mem : ∀ x : G, x ∈ (fun h : G ↦ rep (QuotientGroup.mk x) * h) '' (H : Set G) := by
    intro x
    have hrel : QuotientGroup.leftRel H (rep (QuotientGroup.mk x)) x :=
      Quotient.exact (Quotient.out_eq (QuotientGroup.mk x))
    rw [QuotientGroup.leftRel_apply] at hrel
    exact ⟨(rep (QuotientGroup.mk x))⁻¹ * x, hrel, mul_inv_cancel_left _ _⟩
  have hcoset_disj : ∀ q₁ q₂ : G ⧸ H, q₁ ≠ q₂ →
      Disjoint ((fun h : G ↦ rep q₁ * h) '' (H : Set G))
        ((fun h : G ↦ rep q₂ * h) '' (H : Set G)) := by
    intro q₁ q₂ hne
    rw [Set.disjoint_left]
    rintro x ⟨h₁, hh₁, rfl⟩ ⟨h₂, hh₂, heq⟩
    dsimp only at heq
    apply hne
    have hq₁ : (QuotientGroup.mk (rep q₁ * h₁) : G ⧸ H) = q₁ := by
      rw [show (QuotientGroup.mk (rep q₁ * h₁) : G ⧸ H) = QuotientGroup.mk (rep q₁) from
        QuotientGroup.eq.mpr (by simpa [mul_assoc] using hh₁)]
      exact Quotient.out_eq q₁
    have hq₂ : (QuotientGroup.mk (rep q₂ * h₂) : G ⧸ H) = q₂ := by
      rw [show (QuotientGroup.mk (rep q₂ * h₂) : G ⧸ H) = QuotientGroup.mk (rep q₂) from
        QuotientGroup.eq.mpr (by simpa [mul_assoc] using hh₂)]
      exact Quotient.out_eq q₂
    rw [← hq₁, ← hq₂, heq]
  have href : ∀ q : G ⧸ H,
      ∃ V : Set (Set G),
        (∀ v ∈ V, IsOpen v ∧ v ⊆ (fun h : G ↦ rep q * h) '' (H : Set G)) ∧
        ((fun h : G ↦ rep q * h) '' (H : Set G) ⊆ ⋃₀ V) ∧
        LocallyFinite (fun v : V ↦ (v : Set G)) ∧
        (∀ v ∈ V, ∃ u ∈ U, v ⊆ u) := by
    intro q
    let f : H → G := fun h ↦ rep q * h.val
    have hf_cont : Continuous f := continuous_const.mul continuous_subtypeVal
    have hf_open : IsOpenMap f := by
      intro s hs
      have h1 : f '' s = Subtype.val '' (e q '' s) := by
        ext x
        constructor
        · rintro ⟨h, hhs, rfl⟩
          exact ⟨e q h, ⟨h, hhs, rfl⟩, rfl⟩
        · rintro ⟨_, ⟨h, hhs, rfl⟩, rfl⟩
          exact ⟨h, hhs, rfl⟩
      rw [h1]
      exact (hcoset_open q).isOpenMap_subtypeVal _ ((e q).isOpenMap s hs)
    let Uq : Set (Set H) := (fun u ↦ f ⁻¹' u) '' U
    have hUqo : ∀ w ∈ Uq, IsOpen w := by
      rintro _ ⟨u, hu, rfl⟩
      exact (hUo u hu).preimage hf_cont
    have hUqcov : ⋃₀ Uq = univ := by
      ext h
      simp only [mem_sUnion, mem_univ, iff_true, Uq]
      have : f h ∈ ⋃₀ U := by rw [hUcov]; trivial
      rcases mem_sUnion.mp this with ⟨u, hu, hfu⟩
      exact ⟨f ⁻¹' u, ⟨u, hu, rfl⟩, hfu⟩
    obtain ⟨W, hWo, hWcov, hWlf, hWref⟩ := paracompactSpace_iff_sets.mp ‹ParacompactSpace H›
      Uq hUqo hUqcov
    let V : Set (Set G) := (fun w ↦ f '' w) '' W
    refine ⟨V, ?_, ?_, ?_, ?_⟩
    · rintro _ ⟨w, hw, rfl⟩
      refine ⟨hf_open w (hWo w hw), ?_⟩
      rintro _ ⟨h, -, rfl⟩
      exact ⟨h.val, h.property, rfl⟩
    · rintro _ ⟨h, hh, rfl⟩
      have hmem : (⟨h, hh⟩ : H) ∈ ⋃₀ W := by rw [hWcov]; trivial
      rcases mem_sUnion.mp hmem with ⟨w, hw, hhw⟩
      exact mem_sUnion.mpr ⟨f '' w, ⟨w, hw, rfl⟩, ⟨⟨h, hh⟩, hhw, rfl⟩⟩
    · intro x
      by_cases hx : x ∈ (fun h : G ↦ rep q * h) '' (H : Set G)
      · rcases hx with ⟨h, hh, rfl⟩
        obtain ⟨t, ht, htf⟩ := hWlf ⟨h, hh⟩
        refine ⟨f '' t, hf_open.image_mem_nhds ht, ?_⟩
        -- Map each `v ∈ V` meeting `f '' t` back to a witness `w ∈ W` meeting `t`.
        have hsub : {v : V | ((v : Set G) ∩ f '' t).Nonempty} ⊆
            (fun w : W ↦ (⟨f '' (w : Set H), ⟨w.val, w.property, rfl⟩⟩ : V)) ''
              {w : W | ((w : Set H) ∩ t).Nonempty} := by
          rintro ⟨v, hv⟩ ⟨y, hyv, ⟨h', hh't, rfl⟩⟩
          rcases hv with ⟨w, hw, rfl⟩
          refine ⟨⟨w, hw⟩, ?_, rfl⟩
          rcases hyv with ⟨h'', hh''w, hfeq⟩
          have heq : h'' = h' := by
            ext
            exact mul_left_cancel hfeq
          exact ⟨h', heq ▸ hh''w, hh't⟩
        exact (htf.image _).subset hsub
      · let qx : G ⧸ H := QuotientGroup.mk x
        have hqne : qx ≠ q := by
          intro heq
          apply hx
          rw [← heq]
          exact hcoset_mem x
        refine ⟨(fun h : G ↦ rep qx * h) '' (H : Set G),
          (hcoset_open qx).mem_nhds (hcoset_mem x), ?_⟩
        refine Set.finite_empty.subset ?_
        rintro ⟨v, hv⟩ ⟨y, hyv, hyx⟩
        rcases hv with ⟨w, hw, rfl⟩
        rcases hyv with ⟨h, -, rfl⟩
        exact Set.disjoint_left.mp (hcoset_disj qx q hqne) hyx ⟨h.val, h.property, rfl⟩
    · rintro _ ⟨w, hw, rfl⟩
      rcases hWref w hw with ⟨_, ⟨u, hu, rfl⟩, hwu⟩
      exact ⟨u, hu, image_subset_iff.mpr hwu⟩
  choose V hVo hVcov hVlf hVref using href
  let V_all : Set (Set G) := ⋃ q : G ⧸ H, V q
  refine ⟨V_all, ?_, ?_, ?_, ?_⟩
  · intro v hv
    rcases mem_iUnion.mp hv with ⟨q, hqv⟩
    exact (hVo q v hqv).1
  · ext x
    simp only [mem_sUnion, mem_univ, iff_true]
    have hx := hVcov (QuotientGroup.mk x) (hcoset_mem x)
    rcases mem_sUnion.mp hx with ⟨v, hv, hxv⟩
    exact ⟨v, mem_iUnion.mpr ⟨QuotientGroup.mk x, hv⟩, hxv⟩
  · intro x
    let qx : G ⧸ H := QuotientGroup.mk x
    obtain ⟨t, ht, htf⟩ := hVlf qx x
    let t' : Set G := t ∩ ((fun h : G ↦ rep qx * h) '' (H : Set G))
    have ht' : t' ∈ 𝓝 x := Filter.inter_mem ht ((hcoset_open qx).mem_nhds (hcoset_mem x))
    refine ⟨t', ht', ?_⟩
    have hsub : {v : V_all | ((v : Set G) ∩ t').Nonempty} ⊆
        (fun v : V qx ↦ (⟨v.val, mem_iUnion.mpr ⟨qx, v.property⟩⟩ : V_all)) ''
          {v : V qx | ((v : Set G) ∩ t).Nonempty} := by
      rintro ⟨v, hv⟩ ⟨y, hyv, hyt, hyc⟩
      rcases mem_iUnion.mp hv with ⟨q, hqv⟩
      have hqeq : q = qx := by
        by_contra hne
        exact Set.disjoint_left.mp (hcoset_disj q qx hne) ((hVo q v hqv).2 hyv) hyc
      subst hqeq
      exact ⟨⟨v, hqv⟩, ⟨y, hyv, hyt⟩, rfl⟩
    exact (htf.image _).subset hsub
  · intro v hv
    rcases mem_iUnion.mp hv with ⟨q, hqv⟩
    exact hVref q v hqv

/-- Every weakly locally compact topological group is normal. -/
theorem normalSpace_of_weaklyLocallyCompactSpace_of_isTopologicalGroup
    [WeaklyLocallyCompactSpace G] : NormalSpace G := by
  have : ParacompactSpace G :=
    paracompactSpace_of_weaklyLocallyCompactSpace_of_isTopologicalGroup
  have : RegularSpace G := @UniformSpace.to_regularSpace G (IsTopologicalGroup.rightUniformSpace G)
  exact NormalSpace.of_paracompactSpace_r1Space

end LocallyCompactParacompact

section SigmaCompactLocallyCompactCCC

variable {G : Type*} [TopologicalSpace G] [Group G] [IsTopologicalGroup G]

/-- Every σ-compact weakly locally compact topological group satisfies the countable chain
condition: every pairwise disjoint family of nonempty open sets is countable. -/
theorem countable_pairwiseDisjoint_open_of_sigmaCompact_locallyCompact_group
    [SigmaCompactSpace G] [WeaklyLocallyCompactSpace G]
    (S : Set (Set G)) (hSo : ∀ s ∈ S, IsOpen s ∧ s.Nonempty)
    (hSdisj : S.PairwiseDisjoint id) : S.Countable := by
  have : RegularSpace G := @UniformSpace.to_regularSpace G (IsTopologicalGroup.rightUniformSpace G)
  -- Quotient by the closed normal subgroup `N = closure {1}` to obtain a Hausdorff σ-compact
  -- locally compact topological group `Q`.
  let N : Subgroup G := (⊥ : Subgroup G).topologicalClosure
  have : N.Normal := Subgroup.is_normal_topologicalClosure (⊥ : Subgroup G)
  have hNclosed : IsClosed (N : Set G) := Subgroup.isClosed_topologicalClosure (⊥ : Subgroup G)
  let Q := G ⧸ N
  let q : G →* Q := QuotientGroup.mk' N
  have hq_cont : Continuous q := QuotientGroup.continuous_mk
  have hq_surj : Function.Surjective q := QuotientGroup.mk'_surjective N
  have hq_open : IsOpenMap q := QuotientGroup.isOpenMap_coe
  have : T1Space Q := by
    refine ⟨fun y ↦ ?_⟩
    obtain ⟨x, rfl⟩ := hq_surj y
    rw [← isOpen_compl_iff]
    have hpre : q ⁻¹' ({q x}ᶜ) = ((fun z ↦ x * z) '' (N : Set G))ᶜ := by
      ext z
      simp only [mem_preimage, mem_compl_iff, mem_singleton_iff, mem_image, SetLike.mem_coe, q]
      constructor
      · intro hne ⟨n, hn, hxz⟩
        apply hne
        rw [← hxz]
        exact (QuotientGroup.eq.mpr (by simpa [mul_assoc] using hn)).symm
      · intro h hx
        apply h
        have hmem : x⁻¹ * z ∈ N := QuotientGroup.eq.mp hx.symm
        exact ⟨x⁻¹ * z, hmem, mul_inv_cancel_left x z⟩
    have hpre_open : IsOpen (q ⁻¹' ({q x}ᶜ)) := by
      rw [hpre, isOpen_compl_iff]
      exact (Homeomorph.mulLeft x).isClosedMap _ hNclosed
    have hq_eq : {q x}ᶜ = q '' (q ⁻¹' ({q x}ᶜ)) := (hq_surj.image_preimage _).symm
    rw [hq_eq]
    exact hq_open _ hpre_open
  have : RegularSpace Q := @UniformSpace.to_regularSpace Q (IsTopologicalGroup.rightUniformSpace Q)
  have : T2Space Q := inferInstance
  have : SigmaCompactSpace Q :=
    ⟨⟨fun n ↦ q '' compactCovering G n,
      fun n ↦ (isCompact_compactCovering G n).image hq_cont, by
        rw [← image_iUnion, iUnion_compactCovering, image_univ, hq_surj.range_eq]⟩⟩
  have : WeaklyLocallyCompactSpace Q := by
    refine ⟨fun y ↦ ?_⟩
    obtain ⟨x, rfl⟩ := hq_surj y
    obtain ⟨K, hKc, hKn⟩ := exists_compact_mem_nhds x
    exact ⟨q '' K, hKc.image hq_cont, hq_open.image_mem_nhds hKn⟩
  -- Every open subset of `G` is saturated with respect to `q`.
  have hsat : ∀ {U : Set G}, IsOpen U → q ⁻¹' (q '' U) = U := by
    intro U hUo
    ext x
    constructor
    · rintro ⟨y, hyU, hxy⟩
      have hdiv : y⁻¹ * x ∈ closure ({1} : Set G) := by
        have hmem : y⁻¹ * x ∈ (N : Set G) := QuotientGroup.eq.mp hxy
        rw [show (N : Set G) = closure ({1} : Set G) by
          simp [N, Subgroup.topologicalClosure_coe, Subgroup.coe_bot]] at hmem
        exact hmem
      have hspec : (1 : G) ⤳ (y⁻¹ * x) := specializes_iff_mem_closure.mpr hdiv
      have hinsep : Inseparable (1 : G) (y⁻¹ * x) := hspec.inseparable
      have hinsep' : Inseparable y x := by
        simpa using hinsep.map (continuous_const.mul continuous_id : Continuous (fun z : G ↦ y * z))
      exact (hinsep'.mem_open_iff hUo).mp hyU
    · exact fun hx ↦ ⟨x, hx, rfl⟩
  -- Push the family `S` forward to a pairwise disjoint family of nonempty open sets in `Q`.
  let : MeasurableSpace Q := borel Q
  have : BorelSpace Q := ⟨rfl⟩
  let μ : MeasureTheory.Measure Q := MeasureTheory.Measure.haar
  have hchoose : ∀ s : S,
      ∃ p : ℕ × ℕ,
        (1 : ENNReal) / ((p.2 + 1 : ℕ) : ENNReal) ≤
          μ (q '' (s : Set G) ∩ compactCovering Q p.1) := by
    intro s
    have hs_open : IsOpen (q '' (s : Set G)) := hq_open _ (hSo s.val s.property).1
    have hs_ne : (q '' (s : Set G)).Nonempty := (hSo s.val s.property).2.image q
    have hpos : 0 < μ (q '' (s : Set G)) := hs_open.measure_pos μ hs_ne
    have hcov : q '' (s : Set G) ⊆ ⋃ n : ℕ, q '' (s : Set G) ∩ compactCovering Q n := by
      intro y hy
      have hy' : y ∈ ⋃ n : ℕ, compactCovering Q n := by rw [iUnion_compactCovering]; trivial
      rcases mem_iUnion.mp hy' with ⟨n, hn⟩
      exact mem_iUnion.mpr ⟨n, hy, hn⟩
    have hex_n : ∃ n : ℕ, 0 < μ (q '' (s : Set G) ∩ compactCovering Q n) := by
      by_contra hall
      push Not at hall
      have hzero : μ (q '' (s : Set G)) ≤ 0 := by
        calc μ (q '' (s : Set G))
            ≤ μ (⋃ n : ℕ, q '' (s : Set G) ∩ compactCovering Q n) :=
              MeasureTheory.measure_mono hcov
          _ ≤ ∑' n : ℕ, μ (q '' (s : Set G) ∩ compactCovering Q n) :=
              MeasureTheory.measure_iUnion_le _
          _ = 0 := by
              simp [fun n ↦ nonpos_iff_eq_zero.mp (hall n)]
      exact (not_le_of_gt hpos) hzero
    rcases hex_n with ⟨n, hn⟩
    obtain ⟨k, hk⟩ := ENNReal.exists_inv_nat_lt hn.ne'
    refine ⟨(n, k), ?_⟩
    have hk' : (1 : ENNReal) / ((k + 1 : ℕ) : ENNReal) ≤ (k : ENNReal)⁻¹ := by
      rw [one_div]
      exact ENNReal.inv_le_inv.mpr (by exact_mod_cast Nat.le_succ k)
    exact hk'.trans hk.le
  choose f hf using hchoose
  -- Each fiber `f ⁻¹' {(n, k)}` is finite because `μ (compactCovering Q n) < ⊤`.
  have hfib : ∀ p : ℕ × ℕ, (f ⁻¹' {p}).Finite := by
    intro ⟨n, k⟩
    by_contra hinf
    rw [Set.not_finite] at hinf
    have hKfin : μ (compactCovering Q n) < ⊤ :=
      (isCompact_compactCovering Q n).measure_lt_top
    obtain ⟨m, hm⟩ := ENNReal.exists_nat_gt
      (ENNReal.mul_ne_top hKfin.ne (by simp : ((k + 1 : ℕ) : ENNReal) ≠ ⊤))
    obtain ⟨T, hTsub, hTcard⟩ := hinf.exists_subset_card_eq m
    have hTdisj :
        (T : Set S).PairwiseDisjoint (fun s : S ↦ q '' (s : Set G) ∩ compactCovering Q n) := by
      intro s₁ _ s₂ _ hne
      rw [Function.onFun, Set.disjoint_left]
      rintro y ⟨⟨x₁, hx₁, rfl⟩, _⟩ ⟨⟨x₂, hx₂, heq⟩, _⟩
      have hx₁' : x₁ ∈ (s₂ : Set G) := by
        rw [← hsat (hSo s₂.val s₂.property).1]
        exact ⟨x₂, hx₂, heq⟩
      exact Set.disjoint_left.mp (hSdisj s₁.property s₂.property (Subtype.coe_ne_coe.mpr hne))
        hx₁ hx₁'
    have hTmeas : ∀ s ∈ T, MeasurableSet (q '' (s : Set G) ∩ compactCovering Q n) := fun s _ ↦
      (hq_open _ (hSo s.val s.property).1).measurableSet.inter
        (isCompact_compactCovering Q n).isClosed.measurableSet
    have hsum :
        (∑ s ∈ T, μ (q '' (s : Set G) ∩ compactCovering Q n)) ≤ μ (compactCovering Q n) := by
      rw [← MeasureTheory.measure_biUnion_finset hTdisj hTmeas]
      exact MeasureTheory.measure_mono (Set.iUnion₂_subset fun _ _ ↦ inter_subset_right)
    have hlb :
        ∀ s ∈ T, (1 : ENNReal) / ((k + 1 : ℕ) : ENNReal) ≤
          μ (q '' (s : Set G) ∩ compactCovering Q n) := by
      intro s hs
      have hfs : f s = (n, k) := hTsub hs
      have hspec := hf s
      rw [hfs] at hspec
      exact hspec
    have hcard_lb :
        (m : ENNReal) * ((1 : ENNReal) / ((k + 1 : ℕ) : ENNReal)) ≤ μ (compactCovering Q n) := by
      calc (m : ENNReal) * ((1 : ENNReal) / ((k + 1 : ℕ) : ENNReal))
          = ∑ _s ∈ T, ((1 : ENNReal) / ((k + 1 : ℕ) : ENNReal)) := by simp [hTcard]
        _ ≤ ∑ s ∈ T, μ (q '' (s : Set G) ∩ compactCovering Q n) := Finset.sum_le_sum hlb
        _ ≤ μ (compactCovering Q n) := hsum
    have hle : (m : ENNReal) ≤ μ (compactCovering Q n) * ((k + 1 : ℕ) : ENNReal) := by
      have hkpos : ((k + 1 : ℕ) : ENNReal) ≠ 0 := by positivity
      have hktop : ((k + 1 : ℕ) : ENNReal) ≠ ⊤ := by simp
      calc (m : ENNReal)
          = (m : ENNReal) * ((1 : ENNReal) / ((k + 1 : ℕ) : ENNReal)) *
              ((k + 1 : ℕ) : ENNReal) := by
            rw [mul_assoc, one_div, ENNReal.inv_mul_cancel hkpos hktop, mul_one]
        _ ≤ μ (compactCovering Q n) * ((k + 1 : ℕ) : ENNReal) := by
            gcongr
    exact (not_le_of_gt hm) hle
  have hS_countable : Countable S := by
    have hunion : (univ : Set S) = ⋃ p : ℕ × ℕ, f ⁻¹' {p} := by
      ext s; simp
    have hcu : (univ : Set S).Countable := by
      rw [hunion]
      exact Set.countable_iUnion fun p ↦ (hfib p).countable
    exact Set.countable_univ_iff.mp hcu
  exact Set.countable_coe_iff.mp hS_countable

end SigmaCompactLocallyCompactCCC

end TopologyByExample

end

end _Consolidated_016

-- Source: TopologyByExample.Theorems.RigidT0
section _Consolidated_017

/-!
# A rigid space without nontrivial convergent sequences is a $d$-space

In a rigid space, inseparable points coincide: exchanging two distinct inseparable points is a
homeomorphism other than the identity, since every open set contains both or neither. So a rigid
space is `T₀`, and a `T₀` space without injective convergent sequences is a $d$-space
(`TopologyByExample.dSpace_of_not_hasNontrivialConvergentSequence`).

The declarations are in the namespace `TopologyByExample.RigidT0`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.RigidT0

variable {X : Type*} [TopologicalSpace X]

/-- Exchanging two inseparable points is a homeomorphism. -/
def swapHomeomorph [DecidableEq X] {a b : X} (hab : Inseparable a b) : X ≃ₜ X where
  toEquiv := Equiv.swap a b
  continuous_toFun := by
    refine continuous_def.2 fun U hU ↦ ?_
    convert hU using 1
    ext z
    have h := hab.mem_open_iff hU
    rcases eq_or_ne z a with rfl | hza
    · simp [h]
    rcases eq_or_ne z b with rfl | hzb
    · simp [h]
    simp [Equiv.swap_apply_of_ne_of_ne hza hzb]
  continuous_invFun := by
    refine continuous_def.2 fun U hU ↦ ?_
    convert hU using 1
    ext z
    have h := hab.mem_open_iff hU
    rcases eq_or_ne z a with rfl | hza
    · simp [h]
    rcases eq_or_ne z b with rfl | hzb
    · simp [h]
    simp [Equiv.swap_apply_of_ne_of_ne hza hzb]

/-- A rigid space is `T₀`. -/
theorem t0Space_of_rigidSpace [RigidSpace X] : T0Space X := by
  classical
  rw [t0Space_iff_inseparable]
  intro a b hab
  by_contra hne
  have h := congrArg (fun h : X ≃ₜ X ↦ h a) (RigidSpace.out (swapHomeomorph hab))
  simp only [swapHomeomorph, Homeomorph.homeomorph_mk_coe, Equiv.swap_apply_left,
    Homeomorph.refl_apply, id_eq] at h
  exact hne h.symm

end TopologyByExample.RigidT0

end

end _Consolidated_017

-- Source: TopologyByExample.Theorems.SharpTranslationGroups
section _Consolidated_018

/-!
# Actions by left translations

If all homeomorphisms are left translations, evaluation at the identity recovers
the translating element. When every left translation is also a homeomorphism,
the given group acts sharply transitively and determines the algebraic properties
of the full homeomorphism group.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

public section

namespace TopologyByExample.HomeoGroups

variable {G : Type} [Group G] [TopologicalSpace G]
  (L : G → G ≃ₜ G) (hl : ∀ g x, L g x = g * x)
  (ht : ∀ f : G ≃ₜ G, ∃ g, ∀ x, f x = g * x)

include hl ht in
/-- Exactly one translation sends a given point to another. -/
theorem sharp_of_translations : UniquelyHomogeneousSpace G where
  out x y := by
    refine ⟨L (y * x⁻¹), (hl _ _).trans (inv_mul_cancel_right _ _), fun f hf ↦ ?_⟩
    obtain ⟨a, ha⟩ := ht f
    have he : a = y * x⁻¹ := mul_right_cancel
      (((ha x).symm.trans hf).trans (inv_mul_cancel_right y x).symm)
    exact Homeomorph.ext fun z ↦ by rw [ha, hl, he]

include ht in
/-- Evaluation at the identity embeds the homeomorphisms into the group. -/
theorem countable_of_translations [Countable G] : CountableHomeomorphismGroup G := by
  refine ⟨Function.Injective.countable (f := fun e : G ≃ₜ G ↦ e 1) ?_⟩
  intro f g he
  obtain ⟨a, ha⟩ := ht f
  obtain ⟨b, hb⟩ := ht g
  have hab : a = b := mul_right_cancel ((ha 1).symm.trans (he.trans (hb 1)))
  exact Homeomorph.ext fun z ↦ by rw [ha, hb, hab]

include ht in
/-- Commuting group elements induce commuting translations. -/
theorem comm_of_translations (h : ∀ a b : G, a * b = b * a) :
    AbelianHomeomorphismGroup G where
  out f g := by
    obtain ⟨a, ha⟩ := ht f
    obtain ⟨b, hb⟩ := ht g
    apply Homeomorph.ext
    intro x
    change g (f x) = f (g x)
    rw [ha, hb, ha, hb, ← mul_assoc, h b a, mul_assoc]

include hl in
/-- A noncommuting pair remains noncommuting when acting by translations. -/
theorem noncomm_of_translations (h : ∃ a b : G, a * b ≠ b * a) :
    ¬ AbelianHomeomorphismGroup G := by
  obtain ⟨a, b, hab⟩ := h
  intro hc
  have he := DFunLike.congr_fun (hc.out (L b) (L a)) 1
  exact hab (by simpa only [Homeomorph.trans_apply, hl, mul_one] using he)

omit [TopologicalSpace G] in
private theorem iterate_translation {a : G} {f : G → G} (hf : ∀ x, f x = a * x)
    (n : ℕ) (x : G) : f^[n] x = a ^ n * x := by
  induction n with
  | zero => simp
  | succ n ih => rw [Function.iterate_succ_apply', hf, ih, pow_succ', mul_assoc]

include ht in
/-- The order of a translating element gives a period of the homeomorphism. -/
theorem torsion_of_translations (h : ∀ a : G, ∃ n : ℕ, 0 < n ∧ a ^ n = 1) :
    TorsionHomeomorphismGroup G where
  out f := by
    obtain ⟨a, ha⟩ := ht f
    obtain ⟨n, hn, he⟩ := h a
    exact ⟨n, hn, funext fun x ↦ by rw [iterate_translation ha, he, one_mul, id_eq]⟩

include hl in
/-- A translation by an element of infinite order never has a positive period. -/
theorem aperiodic_of_translations (h : ∃ a : G, ∀ n : ℕ, 0 < n → a ^ n ≠ 1) :
    ¬ TorsionHomeomorphismGroup G := by
  obtain ⟨a, ha⟩ := h
  intro hp
  obtain ⟨n, hn, he⟩ := hp.out (L a)
  have hx := iterate_translation (hl a) n 1
  rw [he, id_eq, mul_one] at hx
  exact ha n hn hx.symm

include hl in
/-- A translation of a Boolean group interchanges the two points it connects. -/
theorem bi_of_translations (h : ∀ a : G, a⁻¹ = a) : BihomogeneousSpace G where
  out x y := by
    refine ⟨L (y * x⁻¹), (hl _ _).trans (inv_mul_cancel_right _ _), ?_⟩
    rw [hl, ← h (y * x⁻¹)]
    simp [mul_assoc]

include ht in
/-- Interchanging the identity and a point forces that point to be its own inverse. -/
theorem nonbool_of_translations (h : ∃ a : G, a⁻¹ ≠ a) : ¬ BihomogeneousSpace G := by
  obtain ⟨a, ha⟩ := h
  intro hb
  obtain ⟨f, h1, h2⟩ := hb.out 1 a
  obtain ⟨b, hf⟩ := ht f
  rw [hf, mul_one] at h1
  rw [hf, h1] at h2
  exact ha (mul_right_cancel ((inv_mul_cancel a).trans h2.symm))

end TopologyByExample.HomeoGroups

end

end _Consolidated_018

-- Source: TopologyByExample.Theorems.SplitCompactOpen
section _Consolidated_019

/-!
# Compact-open group operations on products

When all homeomorphisms split, the two coordinate restrictions identify each
homeomorphism. If the two factor groups are discrete in the compact-open
topology, the product space therefore has a discrete homeomorphism group too.

In the other direction, suppose Y is T₁ with only finite compact subsets.
A compact subset of X × Y lies on finitely many horizontal slices, each compact.
The tube lemma on these slices shows that acting on Y alone embeds its
homeomorphism group continuously. Restriction to a vertical line then recovers
the operations on that group.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

open Set Topology TopologicalSpace Filter

namespace TopologyByExample.HomeoGroups

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]

/-- Testing the compact open complement of a point determines each homeomorphism
by the image of the omitted point. -/
public theorem discrete_of_noetherian_uniquelyHomogeneous [NoetherianSpace X]
    [T1Space X] [UniquelyHomogeneousSpace X] :
    @DiscreteTopology (X ≃ₜ X) (compactOpenHomeoTopology X) := by
  let : TopologicalSpace (X ≃ₜ X) := compactOpenHomeoTopology X
  rw [discreteTopology_iff_isOpen_singleton]
  intro f
  rcases isEmpty_or_nonempty X with hempty | h
  · have he : ({f} : Set (X ≃ₜ X)) = univ :=
      eq_univ_of_forall fun _ ↦ Homeomorph.ext fun x ↦ isEmptyElim x
    rw [he]
    exact isOpen_univ
  obtain ⟨x⟩ := h
  have he : {f} = {g : X ≃ₜ X | MapsTo g {x}ᶜ {f x}ᶜ} := by
    ext g
    constructor
    · rintro rfl z hz he
      exact hz (g.injective he)
    · intro hg
      have he : g.symm (f x) = x := by
        by_contra hn
        exact hg (show g.symm (f x) ∈ ({x}ᶜ : Set X) from hn) (g.apply_symm_apply _)
      exact (UniquelyHomogeneousSpace.out x (f x)).unique (g.symm_apply_eq.mp he).symm rfl
  rw [he]
  have hk : IsCompact ({x}ᶜ : Set X) := noetherianSpace_iff_isCompact.mp inferInstance _
  exact (ContinuousMap.isOpen_setOfPred_mapsTo hk
    (isClosed_singleton (x := f x)).isOpen_compl).preimage continuous_induced_dom

private theorem continuous_restriction {Z : Type} [TopologicalSpace Z]
    {F : Z → Y ≃ₜ Y} (hf : @Continuous _ _ _ (compactOpenHomeoTopology Y) F)
    (i : C(X, Y)) (p : C(Y, X)) (r : Z → X ≃ₜ X)
    (hr : ∀ z x, p (F z (i x)) = r z x) :
    @Continuous _ _ _ (compactOpenHomeoTopology X) r := by
  let : TopologicalSpace (X ≃ₜ X) := compactOpenHomeoTopology X
  let : TopologicalSpace (Y ≃ₜ Y) := compactOpenHomeoTopology Y
  rw [continuous_induced_rng]
  have hc : Continuous (fun z ↦ p.comp ((F z).toContinuousMap.comp i)) :=
    (ContinuousMap.continuous_postcomp p).comp
      ((ContinuousMap.continuous_precomp i).comp (continuous_induced_dom.comp hf))
  exact hc.congr fun z ↦ ContinuousMap.ext (hr z)

variable [Nonempty X] [Nonempty Y]

/-- For a product with only coordinatewise homeomorphisms, discrete factor groups
give a compact-open topological homeomorphism group. -/
public theorem SplitsProduct.discrete (h : SplitsProduct X Y)
    (hx : @DiscreteTopology (X ≃ₜ X) (compactOpenHomeoTopology X))
    (hy : @DiscreteTopology (Y ≃ₜ Y) (compactOpenHomeoTopology Y)) :
    CompactOpenHomeoGroup (X × Y) := by
  let : TopologicalSpace (X ≃ₜ X) := compactOpenHomeoTopology X
  let : TopologicalSpace (Y ≃ₜ Y) := compactOpenHomeoTopology Y
  let : TopologicalSpace (X × Y ≃ₜ X × Y) := compactOpenHomeoTopology (X × Y)
  obtain ⟨x⟩ := ‹Nonempty X›
  obtain ⟨y⟩ := ‹Nonempty Y›
  choose f g he using h
  have cf : Continuous f := continuous_restriction continuous_id
    ⟨fun u ↦ (u, y), continuous_id.prodMk continuous_const⟩ ⟨Prod.fst, continuous_fst⟩ f
    (fun e u ↦ congrArg (fun a : X × Y ≃ₜ X × Y ↦ (a (u, y)).1) (he e))
  have cg : Continuous g := continuous_restriction continuous_id
    ⟨fun v ↦ (x, v), continuous_const.prodMk continuous_id⟩ ⟨Prod.snd, continuous_snd⟩ g
    (fun e v ↦ congrArg (fun a : X × Y ≃ₜ X × Y ↦ (a (x, v)).2) (he e))
  have : DiscreteTopology (X × Y ≃ₜ X × Y) := by
    rw [discreteTopology_iff_isOpen_singleton]
    intro e
    have hs : {e} = (f ⁻¹' {f e}) ∩ (g ⁻¹' {g e}) := by
      ext u
      refine ⟨by rintro rfl; exact ⟨rfl, rfl⟩, fun hu ↦ ?_⟩
      exact (he u).trans ((congrArg₂ Homeomorph.prodCongr hu.1 hu.2).trans (he e).symm)
    rw [hs]
    exact ((isOpen_discrete _).preimage cf).inter ((isOpen_discrete _).preimage cg)
  exact ⟨continuous_of_discreteTopology, continuous_of_discreteTopology⟩

omit [Nonempty Y] in
/-- Failure of the compact-open group condition passes from a T₁ factor with
only finite compact sets to its product with any nonempty space. -/
public theorem notCog_prod_of_finite_compacts (hk : ∀ K : Set Y, IsCompact K → K.Finite)
    (hn : ¬ CompactOpenHomeoGroup Y) [T1Space Y] : ¬ CompactOpenHomeoGroup (X × Y) := by
  intro h
  let : TopologicalSpace (Y ≃ₜ Y) := compactOpenHomeoTopology Y
  let : TopologicalSpace (X × Y ≃ₜ X × Y) := compactOpenHomeoTopology (X × Y)
  let L (f : Y ≃ₜ Y) := (Homeomorph.refl X).prodCongr f
  have hc : Continuous L := by
    rw [continuous_induced_rng, ContinuousMap.continuous_compactOpen]
    intro K hK U hu
    change IsOpen {f | MapsTo (L f) K U}
    apply isOpen_iff_mem_nhds.mpr
    intro f hf
    have hs (y : Y) : ∀ᶠ g in 𝓝 f, ∀ x : X, (x, y) ∈ K → (x, g y) ∈ U := by
      let S := Prod.fst '' (K ∩ Prod.snd ⁻¹' {y})
      have hS : IsCompact S :=
        (hK.inter_right (isClosed_singleton.preimage continuous_snd)).image continuous_fst
      have hsub : S ×ˢ {f y} ⊆ U := by
        rintro ⟨x, v⟩ ⟨⟨⟨a, b⟩, ⟨hab, rfl⟩, rfl⟩, rfl⟩
        exact hf hab
      obtain ⟨V, W, _, hw, hv, hy, hVW⟩ :=
        generalized_tube_lemma hS isCompact_singleton hu hsub
      have he : Continuous (fun g : Y ≃ₜ Y ↦ g y) :=
        (show Continuous (fun g : C(Y, Y) ↦ g y) from continuous_eval_const _).comp
          (continuous_induced_dom (f := Homeomorph.toContinuousMap))
      filter_upwards [he.continuousAt (hw.mem_nhds (hy (mem_singleton _)))] with g hg
      exact fun x hx ↦ hVW ⟨hv ⟨(x, y), ⟨hx, rfl⟩, rfl⟩, hg⟩
    have hp := hk _ (hK.image continuous_snd)
    filter_upwards [(eventually_all_finite hp).mpr (fun y _ ↦ hs y)] with g hg
    exact fun z hz ↦ hg z.2 (mem_image_of_mem _ hz) z.1 hz
  obtain ⟨x⟩ := ‹Nonempty X›
  let i : C(Y, X × Y) := ⟨fun y ↦ (x, y), continuous_const.prodMk continuous_id⟩
  let p : C(X × Y, Y) := ⟨Prod.snd, continuous_snd⟩
  apply hn
  constructor
  · exact continuous_restriction (h.continuous_comp.comp
      ((hc.comp continuous_fst).prodMk (hc.comp continuous_snd))) i p _ (fun _ _ ↦ rfl)
  · exact continuous_restriction (h.continuous_symm.comp hc) i p _ (fun _ _ ↦ rfl)

end TopologyByExample.HomeoGroups

end _Consolidated_019

-- Source: TopologyByExample.Theorems.TopologicalGroupDefinitions
section _Consolidated_020

/-!
# Completeness, minimality and factorisation predicates for topological groups

* `TopologyByExample.TotallyMinimalGroup`: every continuous surjective homomorphism onto a
  Hausdorff topological group is open;
* `TopologyByExample.RaikovCompleteGroup`: the group is closed in every Hausdorff topological
  group containing it as a topological subgroup;
* `TopologyByExample.RFactorizableGroup`: Tkachenko's `ℝ`-factorisable groups.

These definitions were written by Antigravity (Google's AI model) and factored out by
Claude (Anthropic's AI model) under the direction of David R. MacIver, who reviews this file
and is responsible for it.
-/

@[expose] public section

open Set Function Topology TopologicalSpace

namespace TopologyByExample

universe u

/-- A topological group `G` is *`ℝ`-factorizable* (Tkachenko) if every continuous `f : G → ℝ`
factors as `g ∘ π` for a continuous homomorphism `π : G → H` onto a second-countable Hausdorff
topological group `H` and continuous `g : H → ℝ`. -/
def RFactorizableGroup (G : Type u) [Group G] [TopologicalSpace G] : Prop :=
  ∀ f : G → ℝ, Continuous f →
    ∃ (H : Type u) (_ : Group H) (_ : TopologicalSpace H) (π : G →* H) (g : H → ℝ),
      IsTopologicalGroup H ∧ T2Space H ∧ SecondCountableTopology H ∧
      Continuous π ∧ Surjective π ∧ Continuous g ∧ ∀ x : G, f x = g (π x)

/-- A Hausdorff topological group `G` is *totally minimal* if every continuous surjective
homomorphism `G → H` onto a Hausdorff topological group is an open map. -/
def TotallyMinimalGroup (G : Type u) [Group G] [TopologicalSpace G] : Prop :=
  IsTopologicalGroup G ∧ T2Space G ∧
    ∀ (H : Type u) [Group H] [TopologicalSpace H] (φ : G →* H),
      IsTopologicalGroup H → T2Space H → Continuous φ → Surjective φ → IsOpenMap φ

/-- A Hausdorff topological group `G` is *Raĭkov-complete* if it is closed in every Hausdorff
topological group containing it as a topological subgroup. -/
def RaikovCompleteGroup (G : Type u) [Group G] [TopologicalSpace G] : Prop :=
  IsTopologicalGroup G ∧ T2Space G ∧
    ∀ (H : Type u) [Group H] [TopologicalSpace H] (φ : G →* H),
      IsTopologicalGroup H → T2Space H → IsEmbedding (φ : G → H) → IsClosed (range φ)

end TopologyByExample

end

end _Consolidated_020

-- Source: TopologyByExample.Theorems.TorsionOrbits
section _Consolidated_021

/-!
# Open orbits and periodic homeomorphisms

An open orbit contains every point specialising to any of its elements. A finite-order
homeomorphism cannot carry a point strictly up the specialisation preorder.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Topology

namespace TopologyByExample

/-- Open orbits and a torsion homeomorphism group imply symmetric specialisation. -/
theorem r0Space_of_openOrbits_torsion {X : Type*} [TopologicalSpace X]
    [OpenOrbitsSpace X] [TorsionHomeomorphismGroup X] : R0Space X := by
  refine ⟨⟨fun x y h ↦ ?_⟩⟩
  obtain ⟨e, he⟩ := specializes_iff_forall_open.mp h _ (OpenOrbitsSpace.out y)
    ⟨Homeomorph.refl X, rfl⟩
  obtain ⟨n, hn, hp⟩ := TorsionHomeomorphismGroup.out e
  have hs : e y ⤳ y := he.symm ▸ h
  have iter (k : ℕ) : (e : X → X)^[k] y ⤳ y := by
    induction k with
    | zero => exact specializes_rfl
    | succ k ih =>
      rw [Function.iterate_succ_apply']
      exact (ih.map e.continuous).trans hs
  obtain ⟨k, rfl⟩ := Nat.exists_eq_succ_of_ne_zero hn.ne'
  have back := (iter k).map e.continuous
  rw [← Function.iterate_succ_apply' (e : X → X) k y, hp, he] at back
  exact back

end TopologyByExample

end

end _Consolidated_021

-- Source: TopologyByExample.Theorems.UltrafilterIncidenceActions
section _Consolidated_022

/-!
# Recovering the translation action from the closed blocks

Each original point is absent from some block. The points added to the space
are in every block. A homeomorphism therefore preserves the two parts. Since
it permutes the blocks, its restriction to the core is a homeomorphism for
the cofinite-on-blocks topology, where the translation action is already known.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

open Set

namespace TopologyByExample.Spaces.Incidence.Model

variable (M : Model) (I : Type)

private theorem missing_block (x : M.Y) : ∃ i, x ∉ M.B i := by
  have hn : ¬ ∀ a : M.G, a ∈ M.S := by
    intro h
    obtain ⟨a, ha⟩ := exists_ne (1 : M.G)
    apply ha
    apply block_injective M.labels M.fc
    ext y
    exact iff_of_true (h _) (h _)
  obtain ⟨a, ha⟩ := not_forall.mp hn
  refine ⟨(M.old x).val * a⁻¹, ?_⟩
  change ((M.old x).val * a⁻¹)⁻¹ * (M.old x).val ∉ M.S
  simpa [mul_assoc] using ha

/-- A permutation of the core carrying each block to a block is continuous
for the cofinite-on-blocks topology. -/
private theorem block_cont (f : M.Y → M.Y) (hf : Function.Injective f)
    (hb : ∀ i, ∃ j, MapsTo f (M.B i) (M.B j)) : Continuous f := by
  rw [continuous_def]
  intro U hu i x hx hi
  obtain ⟨j, hj⟩ := hb i
  exact ((hu j (f x) hx (hj hi)).preimage hf.injOn).subset
    fun y hy ↦ ⟨hj hy.1, hy.2⟩


private theorem preserves_coreW (e : M.W I ≃ₜ M.W I) (x : M.Y) :
    ∃ y, e (M.coreW I x) = M.coreW I y := by
  rcases M.casesW I (e (M.coreW I x)) with h | ⟨i, hi⟩
  · exact h
  obtain ⟨a, ha⟩ := M.missing_block x
  obtain ⟨b, hb⟩ := M.map_blockW I e a
  have hm := M.extraW_mem I i b
  rw [← hi, ← hb, e.injective.mem_set_image, M.coreW_mem] at hm
  exact (ha hm).elim

private theorem preserves_extraW (e : M.W I ≃ₜ M.W I) (i : I) :
    ∃ j, e (M.extraW I i) = M.extraW I j := by
  rcases M.casesW I (e (M.extraW I i)) with ⟨x, hx⟩ | h
  · obtain ⟨z, hz⟩ := M.preserves_coreW I e.symm x
    exact (M.coreW_ne_extraW I z i (hz.symm.trans (e.symm_apply_eq.mpr hx.symm))).elim
  exact h

private theorem cont_coreW {f : M.Y → M.Y} {e : M.W I ≃ₜ M.W I}
    (hf : ∀ y, e (M.coreW I y) = M.coreW I (f y)) : Continuous f := by
  refine M.block_cont f (fun x y h ↦ M.coreW_inj I (e.injective ?_)) ?_
  · rw [hf, hf, h]
  intro i
  obtain ⟨j, hj⟩ := M.map_blockW I e i
  refine ⟨j, fun x hx ↦ ?_⟩
  rw [← M.coreW_mem I, ← hf, ← hj, e.injective.mem_set_image, M.coreW_mem]
  exact hx

/-- The labelled blocks determine the original translation action on the core.
Every permutation of the additional points is possible independently. -/
public theorem exists_liftW (e : M.W I ≃ₜ M.W I) : ∃ f σ, e = M.liftW I f σ := by
  choose f hf using M.preserves_coreW I e
  choose g hg using M.preserves_coreW I e.symm
  choose σ hσ using M.preserves_extraW I e
  choose τ hτ using M.preserves_extraW I e.symm
  let F : M.Y ≃ₜ M.Y :=
    { toFun := f
      invFun := g
      left_inv y := M.coreW_inj I (by rw [← hg, ← hf, e.symm_apply_apply])
      right_inv y := M.coreW_inj I (by rw [← hf, ← hg, e.apply_symm_apply])
      continuous_toFun := M.cont_coreW I hf
      continuous_invFun := M.cont_coreW I hg }
  let s : Equiv.Perm I :=
    { toFun := σ
      invFun := τ
      left_inv i := M.extraW_inj I (by rw [← hτ, ← hσ, e.symm_apply_apply])
      right_inv i := M.extraW_inj I (by rw [← hσ, ← hτ, e.apply_symm_apply]) }
  refine ⟨F, s, Homeomorph.ext fun z ↦ ?_⟩
  rcases M.casesW I z with ⟨y, rfl⟩ | ⟨i, rfl⟩
  · exact (hf y).trans (M.liftW_core I F s y).symm
  exact (hσ i).trans (M.liftW_extra I F s i).symm

end TopologyByExample.Spaces.Incidence.Model

namespace TopologyByExample.Spaces.Incidence.Model

/-- The ultrafilter construction has the full action by translations and permutations. -/
@[expose] public noncomputable def actionW (M : Model) (I : Type) :
    M.TranslationAction I (M.W I) where
  core := M.coreW I
  extra := M.extraW I
  core_inj := M.coreW_inj I
  extra_inj := M.extraW_inj I
  cases := M.casesW I
  lift := M.liftW I
  lift_core := M.liftW_core I
  lift_extra := M.liftW_extra I
  exists_lift := M.exists_liftW I

end TopologyByExample.Spaces.Incidence.Model

end _Consolidated_022

-- Source: TopologyByExample.Theorems.UniformCompositionHomeoGroups
section _Consolidated_023

/-!
# Discontinuous composition from uniformly small homeomorphisms

Suppose that `X` embeds in a uniform space `Y`. A compact-open neighbourhood of the identity of
`Homeo(X)` contains every homeomorphism that is uniformly close to the identity on a suitable
compact set, measured in `Y`. If, for every compact set and every entourage, two such
homeomorphisms `g` and `f` can be found whose composite moves a fixed point `x` out of a fixed
neighbourhood, then composition is not continuous at the identity.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter Topology Uniformity

namespace TopologyByExample.HomeoGroups

variable {X Y : Type*} [TopologicalSpace X] [UniformSpace Y]

/-- If pairs of homeomorphisms uniformly close to the identity on any prescribed compact set
(measured through an inducing map into a uniform space) can always be composed to move a point
out of a fixed open neighbourhood, then `Homeo(X)` is not a topological group in the
compact-open topology. -/
theorem not_compactOpenHomeoGroup_of_uniform_composition {e : X → Y}
    (he : IsInducing e) (x : X) {W : Set X} (hW : IsOpen W) (hxW : x ∈ W)
    (H : ∀ K : Set X, IsCompact K → ∀ V ∈ 𝓤 Y, ∃ g f : X ≃ₜ X,
      (∀ k ∈ K, (e (g k), e k) ∈ V) ∧ (∀ k ∈ K, (e (f k), e k) ∈ V) ∧ f (g x) ∉ W) :
    ¬ CompactOpenHomeoGroup X := by
  intro h
  let : TopologicalSpace (X ≃ₜ X) := compactOpenHomeoTopology X
  have hc : Continuous (fun p : (X ≃ₜ X) × (X ≃ₜ X) ↦ p.1.trans p.2) := h.continuous_comp
  let B : Set (X ≃ₜ X) := Homeomorph.toContinuousMap ⁻¹' {φ : C(X, X) | φ x ∈ W}
  have hB : IsOpen B :=
    (hW.preimage (continuous_eval_const x)).preimage continuous_induced_dom
  have hpre := isOpen_prod_iff.mp (hB.preimage hc) (Homeomorph.refl X) (Homeomorph.refl X)
    (by simp [B, hxW])
  obtain ⟨A₁, A₂, hA₁, hA₂, h₁, h₂, hsub⟩ := hpre
  obtain ⟨O, hO, hOA⟩ := isOpen_induced_iff.mp (hA₁.inter hA₂)
  have hrefl : (Homeomorph.refl X).toContinuousMap ∈ O := by
    have : Homeomorph.refl X ∈ A₁ ∩ A₂ := ⟨h₁, h₂⟩
    rw [← hOA] at this
    exact this
  let eC : C(X, Y) := ⟨e, he.continuous⟩
  have hι := ContinuousMap.isInducing_postcomp (X := X) eC he
  have hO' : O ∈ 𝓝 (Homeomorph.refl X).toContinuousMap := hO.mem_nhds hrefl
  rw [hι.nhds_eq_comap] at hO'
  obtain ⟨P, hP, hPO⟩ := mem_comap.mp hO'
  obtain ⟨⟨K, V⟩, ⟨hK, hV⟩, hKV⟩ :=
    (nhds_basis_uniformity (ContinuousMap.hasBasis_compactConvergenceUniformity)).mem_iff.mp hP
  obtain ⟨g, f, hg, hf, hfg⟩ := H K hK V hV
  have hmem (φ : X ≃ₜ X) (hφ : ∀ k ∈ K, (e (φ k), e k) ∈ V) : φ ∈ A₁ ∩ A₂ := by
    rw [← hOA]
    apply hPO
    apply hKV
    exact hφ
  have hgf : (g, f) ∈ A₁ ×ˢ A₂ := ⟨(hmem g hg).1, (hmem f hf).2⟩
  exact hfg (hsub hgf)

variable {X : Type*} [TopologicalSpace X]

/-- If, for every finite family of compact-open conditions satisfied by the identity, two
homeomorphisms satisfying them can be composed to move a point out of a fixed open
neighbourhood, then `Homeo(X)` is not a topological group in the compact-open topology. -/
theorem not_compactOpenHomeoGroup_of_composition (x : X) {W : Set X} (hW : IsOpen W)
    (hxW : x ∈ W)
    (H : ∀ P : Set (Set X × Set X), P.Finite → (∀ p ∈ P, IsCompact p.1 ∧ IsOpen p.2 ∧ p.1 ⊆ p.2) →
      ∃ g f : X ≃ₜ X, (∀ p ∈ P, MapsTo g p.1 p.2) ∧ (∀ p ∈ P, MapsTo f p.1 p.2) ∧
        f (g x) ∉ W) :
    ¬ CompactOpenHomeoGroup X := by
  intro h
  let : TopologicalSpace (X ≃ₜ X) := compactOpenHomeoTopology X
  have hc : Continuous (fun p : (X ≃ₜ X) × (X ≃ₜ X) ↦ p.1.trans p.2) := h.continuous_comp
  let B : Set (X ≃ₜ X) := Homeomorph.toContinuousMap ⁻¹' {φ : C(X, X) | φ x ∈ W}
  have hB : IsOpen B :=
    (hW.preimage (continuous_eval_const x)).preimage continuous_induced_dom
  have hpre := isOpen_prod_iff.mp (hB.preimage hc) (Homeomorph.refl X) (Homeomorph.refl X)
    (by simp [B, hxW])
  obtain ⟨A₁, A₂, hA₁, hA₂, h₁, h₂, hsub⟩ := hpre
  obtain ⟨O, hO, hOA⟩ := isOpen_induced_iff.mp (hA₁.inter hA₂)
  have hrefl : (Homeomorph.refl X).toContinuousMap ∈ O := by
    have : Homeomorph.refl X ∈ A₁ ∩ A₂ := ⟨h₁, h₂⟩
    rw [← hOA] at this
    exact this
  rw [ContinuousMap.compactOpen_eq] at hO
  have hbasis := TopologicalSpace.isTopologicalBasis_of_subbasis (s := Set.image2
    (fun (K : Set X) (U : Set X) ↦ {f : C(X, X) | MapsTo f K U})
    {K | IsCompact K} {U | IsOpen U}) rfl
  obtain ⟨_, ⟨S, ⟨hSfin, hSsub⟩, rfl⟩, hreflS, hSO⟩ := hbasis.isOpen_iff.1 hO _ hrefl
  have hch : ∀ t ∈ S, ∃ p : Set X × Set X,
      IsCompact p.1 ∧ IsOpen p.2 ∧ t = {f : C(X, X) | MapsTo f p.1 p.2} := by
    intro t ht
    obtain ⟨K, hK, U, hU, rfl⟩ := hSsub ht
    exact ⟨(K, U), hK, hU, rfl⟩
  choose! φ hφ using hch
  have hP : ∀ p ∈ φ '' S, IsCompact p.1 ∧ IsOpen p.2 ∧ p.1 ⊆ p.2 := by
    rintro _ ⟨t, ht, rfl⟩
    refine ⟨(hφ t ht).1, (hφ t ht).2.1, fun y hy ↦ ?_⟩
    have hid := hreflS t ht
    rw [(hφ t ht).2.2] at hid
    exact hid hy
  obtain ⟨g, f, hg, hf, hfg⟩ := H _ (hSfin.image φ) hP
  have hmem (ψ : X ≃ₜ X) (hψ : ∀ p ∈ φ '' S, MapsTo ψ p.1 p.2) : ψ ∈ A₁ ∩ A₂ := by
    rw [← hOA]
    apply hSO
    intro t ht
    rw [(hφ t ht).2.2]
    exact hψ _ ⟨t, ht, rfl⟩
  have hgf : (g, f) ∈ A₁ ×ˢ A₂ := ⟨(hmem g hg).1, (hmem f hf).2⟩
  exact hfg (hsub hgf)

end TopologyByExample.HomeoGroups

end

end _Consolidated_023
