/-
Copyright (c) 2026 David R. MacIver and contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster, Lucas Wiman, David R. MacIver, Evgenii Pavlov
-/
module

public import Mathlib.Algebra.BigOperators.Finsupp.Basic
public import Mathlib.Algebra.Group.Shrink
public import Mathlib.Algebra.Order.BigOperators.GroupWithZero.Finset
public import Mathlib.Algebra.Order.Group.Synonym
public import Mathlib.Analysis.Complex.Circle
public import Mathlib.Analysis.Convex.Topology
public import Mathlib.Analysis.Normed.Group.Constructions
public import Mathlib.Analysis.Normed.Group.FunctionSeries
public import Mathlib.Analysis.Real.Cardinality
public import Mathlib.Analysis.SpecificLimits.Basic
public import Mathlib.Data.Finsupp.Lex
public import Mathlib.Data.List.Infix
public import Mathlib.Data.Nat.GCD.BigOperators
public import Mathlib.Data.Nat.Pairing
public import Mathlib.Data.Set.Finite.Lattice
public import Mathlib.Data.ZMod.Basic
public import Mathlib.Data.ZMod.QuotientRing
public import Mathlib.Dynamics.Ergodic.MeasurePreserving
public import Mathlib.Logic.Function.DependsOn
public import Mathlib.Logic.Small.Basic
public import Mathlib.MeasureTheory.Constructions.Polish.Basic
public import Mathlib.MeasureTheory.Constructions.UnitInterval
public import Mathlib.MeasureTheory.Measure.Lebesgue.Basic
public import Mathlib.MeasureTheory.Measure.Regular
public import Mathlib.MeasureTheory.Measure.WithDensity
public import Mathlib.MeasureTheory.OuterMeasure.BorelCantelli
public import Mathlib.NumberTheory.PrimeCounting
import Mathlib.Order.Interval.Finset.Nat
public import Mathlib.Probability.Distributions.Gaussian.Real
public import Mathlib.Probability.ProductMeasure
public import Mathlib.SetTheory.Ordinal.Family
public import Mathlib.Topology.Algebra.FilterBasis
public import Mathlib.Topology.Algebra.Group.Basic
public import Mathlib.Topology.Algebra.Group.Neighborhood
public import Mathlib.Topology.Algebra.Group.Subgroup
public import Mathlib.Topology.Algebra.Order.ArchimedeanDiscrete
public import Mathlib.Topology.Algebra.Order.Group
public import Mathlib.Topology.Baire.CompleteMetrizable
public import Mathlib.Topology.Baire.Lemmas
public import Mathlib.Topology.Baire.LocallyCompactRegular
public import Mathlib.Topology.CantorBendixson
public import Mathlib.Topology.Compactness.Compact
public import Mathlib.Topology.Connected.Clopen
public import Mathlib.Topology.Constructions
public import Mathlib.Topology.ContinuousMap.Compact
public import Mathlib.Topology.DiscreteSubset
public import Mathlib.Topology.GDelta.Basic
public import Mathlib.Topology.Instances.AddCircle.Defs
public import Mathlib.Topology.Instances.AddCircle.Real
public import Mathlib.Topology.Instances.Discrete
public import Mathlib.Topology.Instances.Rat
public import Mathlib.Topology.Instances.Real.Lemmas
public import Mathlib.Topology.Instances.Shrink
public import Mathlib.Topology.LocalAtTarget
public import Mathlib.Topology.MetricSpace.HausdorffDistance
public import Mathlib.Topology.MetricSpace.Isometry
public import Mathlib.Topology.MetricSpace.Lipschitz
public import Mathlib.Topology.MetricSpace.PiNat
public import Mathlib.Topology.MetricSpace.Sequences
public import Mathlib.Topology.Metrizable.Basic
public import Mathlib.Topology.NatEmbedding
public import Mathlib.Topology.Piecewise
public import Mathlib.Topology.Separation.Hausdorff
public import Mathlib.Topology.Sequences
public import Mathlib.Topology.UrysohnsLemma
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Spaces.SorgenfreyLine
public import TopologyByExample.Spaces.OrderAndOrdinal.Bundle07
public import TopologyByExample.Theorems.General.Bundle15
public import TopologyByExample.Theorems.Separation.Bundle01
public import TopologyByExample.Theorems.Polish.Bundle09

/-!
# Consolidated module `TopologyByExample.Theorems.Consolidated.GeneralPart04`

Consolidated from 25 open-problem solution module(s).

This file was consolidated by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TbeOp0930/Threads.lean
section _Consolidated_001

/-!
# Compatible points for dense bonding maps

In a complete metric space with continuous self-maps of dense range, one
can satisfy a prescribed dense open condition at each level of the inverse
limit. Choose successive open sets whose images under all earlier finite
compositions are small. The limits of the images obey the equations and
remain in the prescribed sets.

This file was written by Codex (OpenAI's AI model) working under the direction
of Deklan Webster.
-/

@[expose] public section

noncomputable section

open Set Function Topology Filter
namespace TopologyByExample.OpenProblems.Bellamy

variable {E : Type*} [MetricSpace E]
variable (b : ℕ → C(E, E)) (D : ℕ → Set E)

/-- The composite from level `n` to level `i`, extended by the identity for `n < i`. -/
private def project (i : ℕ) : ℕ → C(E, E)
  | 0 => ContinuousMap.id E
  | n + 1 => if i ≤ n then (project i n).comp (b n) else ContinuousMap.id E

private theorem project_self (i : ℕ) (x : E) : project b i i x = x := by
  cases i with
  | zero => rfl
  | succ i => simp [project]

private theorem project_step (i n : ℕ) (h : i ≤ n) (x : E) :
    project b i (n + 1) x = project b i n (b n x) := by
  simp [project, h]

private theorem project_bond (i n : ℕ) (h : i + 1 ≤ n) (x : E) :
    b i (project b (i + 1) n x) = project b i n x := by
  induction n, h using Nat.le_induction generalizing x with
  | base => rw [project_self, project_step b i i le_rfl, project_self]
  | succ n h ih => rw [project_step _ _ _ h, project_step b i n (by omega), ih]

private def Good (n : ℕ) (U : Set E) : Prop :=
  IsOpen U ∧ U.Nonempty ∧ closure U ⊆ D n ∧
    ∀ i ≤ n, ∀ x ∈ U, ∀ y ∈ U, dist (project b i n x) (project b i n y) < 1 / (n + 1 : ℝ)

private theorem good_subset (ho : ∀ n, IsOpen (D n)) (hd : ∀ n, Dense (D n))
    (n : ℕ) {V : Set E} (hV : IsOpen V) (hv : V.Nonempty) :
    ∃ U ⊆ V, Good b D n U := by
  obtain ⟨x, hx, hx'⟩ := (hd n).inter_open_nonempty V hV hv
  let r := 1 / (n + 1 : ℝ) / 2
  let T := ⋂ i ∈ Finset.range (n + 1),
    project b i n ⁻¹' Metric.ball (project b i n x) r
  have hT : IsOpen T := isOpen_biInter_finset fun i _ ↦
    Metric.isOpen_ball.preimage (project b i n).continuous
  have htx : x ∈ T := mem_iInter₂.mpr fun i _ ↦
    Metric.mem_ball_self (show 0 < r by dsimp [r]; positivity)
  obtain ⟨K, hk, hkc, hsub⟩ :=
    exists_mem_nhds_isClosed_subset ((ho n).mem_nhds hx')
  let U := V ∩ (interior K ∩ T)
  refine ⟨U, inter_subset_left, hV.inter (isOpen_interior.inter hT),
    ⟨x, hx, mem_interior_iff_mem_nhds.mpr hk, htx⟩,
    (closure_minimal (show U ⊆ K from fun _ h ↦ interior_subset h.2.1) hkc).trans hsub, ?_⟩
  intro i hi y hy z hz
  have h (a) (ha : a ∈ U) : dist (project b i n a) (project b i n x) < r :=
    mem_iInter₂.mp ha.2.2 i (Finset.mem_range.mpr (by omega))
  exact (dist_triangle_right _ _ (project b i n x)).trans_lt
    ((add_lt_add (h y hy) (h z hz)).trans_eq (add_halves _))

private theorem good_sequence [Nonempty E] (hb : ∀ n, DenseRange (b n))
    (ho : ∀ n, IsOpen (D n)) (hd : ∀ n, Dense (D n)) :
    ∃ U : ℕ → Set E, (∀ n, Good b D n (U n)) ∧
      ∀ n, MapsTo (b n) (U (n + 1)) (U n) := by
  let W (n) := {U : Set E // Good b D n U}
  obtain ⟨U₀, _, h₀⟩ := good_subset b D ho hd 0 isOpen_univ univ_nonempty
  have hstep (n) (U : W n) : ∃ V : W (n + 1), MapsTo (b n) V.val U.val := by
    obtain ⟨x, hx⟩ := (hb n).exists_mem_open U.property.1 U.property.2.1
    obtain ⟨V, hv, hv'⟩ := good_subset b D ho hd (n + 1)
      (U.property.1.preimage (b n).continuous) ⟨x, hx⟩
    exact ⟨⟨V, hv'⟩, hv⟩
  choose step h using hstep
  let U : ∀ n, W n := Nat.rec (motive := W) ⟨U₀, h₀⟩ step
  exact ⟨fun n ↦ (U n).val, fun n ↦ (U n).property, fun n ↦ h n (U n)⟩

/-- A sequence of continuous maps of dense range on a nonempty complete metric
space admits a compatible family meeting prescribed dense open sets. -/
theorem compatible_sequence [Nonempty E] [CompleteSpace E] (hb : ∀ n, DenseRange (b n))
    (ho : ∀ n, IsOpen (D n)) (hd : ∀ n, Dense (D n)) :
    ∃ x : ℕ → E, (∀ n, x n ∈ D n) ∧ ∀ n, b n (x (n + 1)) = x n := by
  obtain ⟨U, hU, hmap⟩ := good_sequence b D hb ho hd
  choose x hx using fun n ↦ (hU n).2.1
  let a (i n) := project b i n (x n)
  have hrep (i n) (hi : i ≤ n) (j) (hj : n ≤ j) (y : E) (hy : y ∈ U j) :
      ∃ z ∈ U n, project b i j y = project b i n z := by
    induction j, hj using Nat.le_induction generalizing y with
    | base => exact ⟨y, hy, rfl⟩
    | succ j hj ih =>
      rw [project_step b i j (hi.trans hj)]
      exact ih _ (hmap j hy)
  have hc (i) : CauchySeq (a i) := by
    rw [Metric.cauchySeq_iff']
    intro ε hε
    obtain ⟨n, hi, hn⟩ := ((eventually_ge_atTop i).and
      (tendsto_one_div_add_atTop_nhds_zero_nat.eventually (gt_mem_nhds hε))).exists
    refine ⟨n, fun j hj ↦ ?_⟩
    obtain ⟨z, hz, he⟩ := hrep i n hi j hj _ (hx j)
    dsimp only [a]
    rw [he]
    exact ((hU n).2.2.2 i hi z hz _ (hx n)).trans hn
  choose y hy using fun i ↦ cauchySeq_tendsto_of_complete (hc i)
  refine ⟨y, ?_, ?_⟩
  · intro i
    apply (hU i).2.2.1
    apply mem_closure_of_tendsto (hy i)
    filter_upwards [eventually_ge_atTop i] with j hj
    obtain ⟨z, hz, he⟩ := hrep i i le_rfl j hj _ (hx j)
    rwa [show a i j = _ from he, project_self]
  · intro i
    have h := ((b i).continuous.tendsto _).comp (hy (i + 1))
    have he : (b i ∘ a (i + 1)) =ᶠ[atTop] a i := by
      filter_upwards [eventually_ge_atTop (i + 1)] with n hn
      exact project_bond b i n hn (x n)
    exact tendsto_nhds_unique (h.congr' he) (hy i)

end TopologyByExample.OpenProblems.Bellamy

end
end
end _Consolidated_001

-- Source: TbeOp1126/LexGroup.lean
section _Consolidated_002

/-!
# A non-metrizable linearly ordered group

`LexGroup` is the group of finitely supported functions `ω₁ → ℤ` under addition, ordered
lexicographically (compare at the least index where two functions differ), with the order
topology. It is a linearly ordered abelian group, hence a Hausdorff topological group.

It is densely ordered: below a positive element whose least nonzero coordinate sits at `i` lies
the indicator of any `β > i` (`denselyOrdered`). It is not metrizable
(`not_metrizableSpace`): given countably many positive elements, the indicator of an index above
all their leading indices is positive and smaller than all of them, so no countable family of
neighbourhoods of `0` is a neighbourhood base.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Topology Filter

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1126

/-- The lexicographically ordered group of finitely supported functions `ω₁ → ℤ`. -/
abbrev LexGroup : Type := Lex (OmegaOne →₀ ℤ)

namespace LexGroup

/-- The order topology on `LexGroup`. -/
noncomputable instance : TopologicalSpace LexGroup := Preorder.topology _

instance : OrderTopology LexGroup := ⟨rfl⟩

/-- `LexGroup` is a topological additive group. -/
example : IsTopologicalAddGroup LexGroup := inferInstance

/-- The indicator of the index `β`, as an element of `LexGroup`. -/
noncomputable def unit (β : OmegaOne) : LexGroup := toLex (Finsupp.single β 1)

/-- `unit β` vanishes below `β`. -/
theorem unit_apply_of_lt {β k : OmegaOne} (h : k < β) : ofLex (unit β) k = 0 :=
  Finsupp.single_eq_of_ne h.ne

/-- Each `unit β` is positive. -/
theorem unit_pos (β : OmegaOne) : 0 < unit β :=
  Finsupp.Lex.lt_iff.2 ⟨β, fun k hk ↦ (unit_apply_of_lt hk).symm, by simp [unit]⟩

/-- A positive element has a leading index, where it is positive and below which it vanishes. -/
theorem exists_leading_of_pos {p : LexGroup} (hp : 0 < p) :
    ∃ i, (∀ j < i, ofLex p j = 0) ∧ 0 < ofLex p i := by
  obtain ⟨i, hi, hpi⟩ := Finsupp.Lex.lt_iff.1 hp
  exact ⟨i, fun j hj ↦ (hi j hj).symm, hpi⟩

/-- If `β` lies beyond the leading index of a positive `p`, then `unit β < p`. -/
theorem unit_lt_of_lt {p : LexGroup} {i β : OmegaOne} (hi : ∀ j < i, ofLex p j = 0)
    (hpi : 0 < ofLex p i) (hβ : i < β) : unit β < p := by
  refine Finsupp.Lex.lt_iff.2 ⟨i, fun j hj ↦ ?_, ?_⟩
  · rw [unit_apply_of_lt (hj.trans hβ), hi j hj]
  · rwa [unit_apply_of_lt hβ]

/-- Every positive element of `LexGroup` lies above a positive element. -/
theorem exists_pos_lt {p : LexGroup} (hp : 0 < p) : ∃ d, 0 < d ∧ d < p := by
  obtain ⟨i, hi, hpi⟩ := exists_leading_of_pos hp
  obtain ⟨β, hβ⟩ := exists_gt i
  exact ⟨unit β, unit_pos β, unit_lt_of_lt hi hpi hβ⟩

/-- `LexGroup` is densely ordered. -/
instance denselyOrdered : DenselyOrdered LexGroup := by
  refine ⟨fun x y hxy ↦ ?_⟩
  obtain ⟨d, hd, hdy⟩ := exists_pos_lt (sub_pos.2 hxy)
  refine ⟨x + d, lt_add_of_pos_right x hd, ?_⟩
  calc x + d < x + (y - x) := by gcongr
    _ = y := add_sub_cancel x y

/-- The neighbourhood filter of `0` in `LexGroup` is not countably generated. -/
theorem not_isCountablyGenerated_nhds_zero : ¬ (𝓝 (0 : LexGroup)).IsCountablyGenerated := by
  intro hcg
  obtain ⟨U, hU⟩ := (𝓝 (0 : LexGroup)).exists_antitone_basis
  have hu : ∀ n, ∃ u : LexGroup, 0 < u ∧ Ioo (-u) u ⊆ U n := by
    intro n
    obtain ⟨l, u, ⟨hl, hu⟩, hsub⟩ := mem_nhds_iff_exists_Ioo_subset.1 (hU.mem n)
    have hl' : (0 : LexGroup) < -l := neg_pos.2 hl
    refine ⟨min (-l) u, lt_min hl' hu, fun z hz ↦ hsub ⟨?_, ?_⟩⟩
    · exact (le_neg.2 (min_le_left (-l) u)).trans_lt hz.1
    · exact hz.2.trans_le (min_le_right _ _)
  choose u hu0 hus using hu
  choose i hi hpi using fun n ↦ exists_leading_of_pos (hu0 n)
  obtain ⟨β, -, hβ⟩ := OmegaOne.exists_gt_and_forall_gt ⊥ i
  obtain ⟨n, -, hn⟩ := hU.toHasBasis.mem_iff.1
    (Ioo_mem_nhds (neg_neg_iff_pos.2 (unit_pos β)) (unit_pos β))
  have hmem : unit β ∈ Ioo (-u n) (u n) :=
    ⟨(neg_neg_iff_pos.2 (hu0 n)).trans (unit_pos β), unit_lt_of_lt (hi n) (hpi n) (hβ n)⟩
  exact lt_irrefl _ (hn (hus n hmem)).2

/-- **`LexGroup` is not metrizable.** -/
theorem not_metrizableSpace : ¬ TopologicalSpace.MetrizableSpace LexGroup := by
  intro h
  let := TopologicalSpace.metrizableSpaceMetric LexGroup
  exact not_isCountablyGenerated_nhds_zero inferInstance

end LexGroup

end TopologyByExample.OpenProblems.Solutions.TbeOp1126

end
end _Consolidated_002

-- Source: TbeOp1126/Obstruction.lean
section _Consolidated_003

/-!
# A compact completely normal space does not map onto the cube `[0, 1]^{ω₁}`

The Tychonoff plank `[0, ω₁] × [0, ω]` is compact, Hausdorff and has `ℵ₁` clopen sets separating
its points (the sets `[0, α] × [0, ω]` for countable `α` and `[0, ω₁] × {n}` for natural `n`).
Their indicators give a continuous injection of the plank into the cube `[0, 1]^{ω₁ ⊔ ω}`, which
is an embedding because the plank is compact. So the cube `[0, 1]^I`, for any index set `I` of
cardinality `ℵ₁`, contains a copy of the deleted Tychonoff plank, which is not normal.

If `f : X → [0, 1]^I` is a continuous surjection from a compact space, `f` is a closed map, and
for every subset `Y` of the cube the restriction `f⁻¹(Y) → Y` is again a closed continuous
surjection. When `X` is completely normal, `f⁻¹(Y)` is normal, hence so is `Y`. Taking `Y` the
copy of the deleted plank gives a contradiction
(`not_exists_continuous_surjective_cube_of_completelyNormalSpace`). This is a standard argument;
the particular embedding of the plank is written out here.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Topology Cardinal OnePoint Function

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1126

/-- The point `1` or `0` of `[0, 1]`, according to a Boolean. -/
noncomputable def boolToUnit (t : Bool) : Icc (0 : ℝ) 1 := bif t then 1 else 0

/-- `boolToUnit` is injective. -/
theorem boolToUnit_injective : Injective boolToUnit := by
  intro s t h
  cases s <;> cases t <;> first
    | rfl
    | (exfalso; have := congrArg Subtype.val h; norm_num [boolToUnit] at this)

/-- The indicator of a clopen set, as a map into `[0, 1]`, is continuous. -/
theorem continuous_boolToUnit_boolIndicator {X : Type*} [TopologicalSpace X] {S : Set X}
    (hS : IsClopen S) : Continuous fun x ↦ boolToUnit (S.boolIndicator x) :=
  (continuous_of_discreteTopology (f := boolToUnit)).comp
    ((continuous_boolIndicator_iff_isClopen S).2 hS)

/-- Equal indicator values mean equal membership. -/
theorem mem_iff_of_boolToUnit_eq {X : Type*} {S : Set X} {x y : X}
    (h : boolToUnit (S.boolIndicator x) = boolToUnit (S.boolIndicator y)) : x ∈ S ↔ y ∈ S := by
  have h' := boolToUnit_injective h
  simp only [Set.boolIndicator] at h'
  by_cases hx : x ∈ S <;> by_cases hy : y ∈ S <;> simp_all

/-- The clopen set `[0, α]` of `[0, ω₁]`. -/
noncomputable def lowerClopen (α : OmegaOne) : Set (OnePoint OmegaOne) := (↑) '' Iic α

/-- Each `[0, α]` is clopen in `[0, ω₁]`. -/
theorem isClopen_lowerClopen (α : OmegaOne) : IsClopen (lowerClopen α) :=
  ⟨isClosed_image_coe.2 ⟨isClosed_Iic, OmegaOne.isCompact_Iic α⟩,
    isOpen_image_coe.2 (OmegaOne.isOpen_Iic α)⟩

/-- Each finite point is isolated in `[0, ω]`. -/
theorem isClopen_singleton_coe_nat (n : ℕ) : IsClopen ({(n : OnePoint ℕ)} : Set (OnePoint ℕ)) := by
  rw [← image_singleton]
  exact ⟨isClosed_image_coe.2 ⟨isClosed_discrete _, isCompact_singleton⟩,
    isOpen_image_coe.2 (isOpen_discrete _)⟩

/-- The embedding of the Tychonoff plank into the cube `[0, 1]^{ω₁ ⊔ ω}`. -/
noncomputable def plankToCube (p : OnePoint OmegaOne × OnePoint ℕ) :
    OmegaOne ⊕ ℕ → Icc (0 : ℝ) 1 :=
  Sum.elim (fun α ↦ boolToUnit ((lowerClopen α).boolIndicator p.1))
    (fun n ↦ boolToUnit (({(n : OnePoint ℕ)} : Set (OnePoint ℕ)).boolIndicator p.2))

/-- The map of the plank into the cube is continuous. -/
theorem continuous_plankToCube : Continuous plankToCube := by
  refine continuous_pi fun i ↦ ?_
  rcases i with α | n
  · exact (continuous_boolToUnit_boolIndicator (isClopen_lowerClopen α)).comp continuous_fst
  · exact (continuous_boolToUnit_boolIndicator (isClopen_singleton_coe_nat n)).comp
      continuous_snd

/-- A countable ordinal `b` lies in `[0, a]` iff `b ≤ a`. -/
theorem coe_mem_lowerClopen {a b : OmegaOne} : (b : OnePoint OmegaOne) ∈ lowerClopen a ↔ b ≤ a := by
  simp [lowerClopen]

/-- The point `ω₁` lies in no `[0, a]`. -/
theorem infty_notMem_lowerClopen (a : OmegaOne) : (∞ : OnePoint OmegaOne) ∉ lowerClopen a := by
  simp [lowerClopen]

/-- The sets `[0, α]` separate the points of `[0, ω₁]`. -/
theorem eq_of_forall_mem_lowerClopen_iff {x y : OnePoint OmegaOne}
    (h : ∀ α, x ∈ lowerClopen α ↔ y ∈ lowerClopen α) : x = y := by
  induction x using OnePoint.rec with
  | infty =>
    induction y using OnePoint.rec with
    | infty => rfl
    | coe b => exact absurd ((h b).2 (coe_mem_lowerClopen.2 le_rfl)) (infty_notMem_lowerClopen b)
  | coe a =>
    induction y using OnePoint.rec with
    | infty => exact absurd ((h a).1 (coe_mem_lowerClopen.2 le_rfl)) (infty_notMem_lowerClopen a)
    | coe b =>
      exact congrArg _ (le_antisymm (coe_mem_lowerClopen.1 ((h b).2 (coe_mem_lowerClopen.2 le_rfl)))
        (coe_mem_lowerClopen.1 ((h a).1 (coe_mem_lowerClopen.2 le_rfl))))

/-- The finite singletons separate the points of `[0, ω]`. -/
theorem eq_of_forall_mem_singleton_iff {x y : OnePoint ℕ}
    (h : ∀ n : ℕ, x ∈ ({(n : OnePoint ℕ)} : Set (OnePoint ℕ)) ↔
      y ∈ ({(n : OnePoint ℕ)} : Set (OnePoint ℕ))) : x = y := by
  induction x using OnePoint.rec with
  | infty =>
    induction y using OnePoint.rec with
    | infty => rfl
    | coe m => exact absurd ((h m).2 rfl) (by simp)
  | coe n => exact ((h n).1 rfl).symm

/-- The map of the plank into the cube is injective. -/
theorem injective_plankToCube : Injective plankToCube := by
  rintro ⟨x₁, x₂⟩ ⟨y₁, y₂⟩ h
  refine Prod.ext (eq_of_forall_mem_lowerClopen_iff fun α ↦ ?_)
    (eq_of_forall_mem_singleton_iff fun n ↦ ?_)
  · exact mem_iff_of_boolToUnit_eq (congrFun h (Sum.inl α))
  · exact mem_iff_of_boolToUnit_eq (congrFun h (Sum.inr n))

/-- The plank is embedded as a closed subset of the cube. -/
theorem isClosedEmbedding_plankToCube : IsClosedEmbedding plankToCube :=
  continuous_plankToCube.isClosedEmbedding injective_plankToCube

/-- The type `OmegaOne` of countable ordinals has cardinality `ℵ₁`. -/
theorem mk_omegaOne : #OmegaOne = aleph 1 := by
  change #(Ordinal.omega 1).ToType = _
  rw [mk_toType, Ordinal.card_omega]

/-- The index set `ω₁ ⊔ ω` has cardinality `ℵ₁`. -/
theorem mk_omegaOne_sum_nat : #(OmegaOne ⊕ ℕ) = aleph 1 := by
  rw [mk_sum, lift_id, lift_id, mk_omegaOne, mk_nat]
  exact add_eq_left (aleph0_le_aleph 1) (aleph0_le_aleph 1)

/-- For every index set `I` of cardinality `ℵ₁` the Tychonoff plank embeds in `[0, 1]^I`. -/
theorem exists_isEmbedding_plank_cube (I : Type) (hI : #I = aleph 1) :
    ∃ φ : OnePoint OmegaOne × OnePoint ℕ → (I → Icc (0 : ℝ) 1), IsEmbedding φ := by
  obtain ⟨e⟩ := Cardinal.eq.1 (hI.trans mk_omegaOne_sum_nat.symm)
  exact ⟨(Homeomorph.piCongrLeft (Y := fun _ : I ↦ Icc (0 : ℝ) 1) e.symm) ∘ plankToCube,
    (Homeomorph.isEmbedding _).comp isClosedEmbedding_plankToCube.isEmbedding⟩

/-- If `f : X → Y` is a closed continuous surjection from a completely normal space, every
subspace of `Y` is normal. -/
theorem normalSpace_subset_of_closed_surjective {X Y : Type*} [TopologicalSpace X]
    [TopologicalSpace Y] [CompletelyNormalSpace X] {f : X → Y} (hc : Continuous f)
    (hf : IsClosedMap f) (hs : Surjective f) (S : Set Y) : NormalSpace S :=
  normalSpace_of_closed_continuous_surjective (hc.restrictPreimage (s := S))
    (IsClosedMap.restrictPreimage hf S) (S.restrictPreimage_surjective hs)

/-- **A compact completely normal space admits no continuous surjection onto `[0, 1]^{ω₁}`.**
The cube contains a copy of the deleted Tychonoff plank, which is not normal, while every
subspace of a closed continuous image of a completely normal space is normal. -/
theorem not_exists_continuous_surjective_cube_of_completelyNormalSpace (X : Type*)
    [TopologicalSpace X] [CompactSpace X] [CompletelyNormalSpace X] (I : Type)
    (hI : #I = aleph 1) :
    ¬ ∃ f : X → (I → Icc (0 : ℝ) 1), Continuous f ∧ Surjective f := by
  rintro ⟨f, hc, hs⟩
  obtain ⟨φ, hφ⟩ := exists_isEmbedding_plank_cube I hI
  set D : Set (OnePoint OmegaOne × OnePoint ℕ) := {(∞, ∞)}ᶜ
  have hψ : IsEmbedding (φ ∘ ((↑) : D → OnePoint OmegaOne × OnePoint ℕ)) :=
    hφ.comp IsEmbedding.subtypeVal
  have hY := normalSpace_subset_of_closed_surjective hc hc.isClosedMap hs
    (range (φ ∘ ((↑) : D → OnePoint OmegaOne × OnePoint ℕ)))
  exact TychonoffPlank.not_normalSpace_deleted_onePoint
    hψ.toHomeomorph.isClosedEmbedding.normalSpace

end TopologyByExample.OpenProblems.Solutions.TbeOp1126

end
end _Consolidated_003

-- Source: TbeOp1142/Isometries.lean
section _Consolidated_004

/-!
# Pointwise convergence of surjective isometries

On a separable metric space, testing at a countable dense set gives a second-countable
Hausdorff group topology on the full isometry group.

The proof was written by an AI model (OpenAI's Codex, GPT-6.2 Astra) and checked by Claude
agents and by Lean.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Filter Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1142

/-- The isometries of a nonempty separable metric space admit a second-countable Hausdorff
group topology. -/
theorem exists_isometry_group_topology (E : Type*) [MetricSpace E] [SecondCountableTopology E]
    [Nonempty E] : ∃ t : TopologicalSpace (E ≃ᵢ E),
      @IsTopologicalGroup _ t _ ∧ @T2Space _ t ∧ @SecondCountableTopology _ t := by
  let F (g : E ≃ᵢ E) (n : ℕ) := g (denseSeq E n)
  let t : TopologicalSpace (E ≃ᵢ E) := .induced F inferInstance
  have he : IsEmbedding F := by
    refine ⟨⟨rfl⟩, fun g h heq ↦ ?_⟩
    apply IsometryEquiv.ext
    exact congrFun ((denseRange_denseSeq E).equalizer g.continuous h.continuous heq)
  have ev (x : E) : Continuous fun g : E ≃ᵢ E ↦ g x := by
    rw [continuous_iff_continuousAt]
    intro g
    apply Metric.tendsto_nhds.mpr
    intro ε hε
    obtain ⟨n, hn⟩ := (denseRange_denseSeq E).exists_dist_lt x (show 0 < ε / 3 by positivity)
    let z := denseSeq E n
    have hc := (continuous_apply n).comp he.continuous
    filter_upwards [Metric.tendsto_nhds.mp (hc.continuousAt (x := g)) (ε / 3)
      (by positivity)] with h hh
    change dist (h z) (g z) < ε / 3 at hh
    have h1 := dist_triangle (h x) (h z) (g x)
    have h2 := dist_triangle (h z) (g z) (g x)
    rw [h.dist_eq] at h1
    rw [g.dist_eq, dist_comm z x] at h2
    change dist x z < ε / 3 at hn
    linarith
  have : ContinuousMul (E ≃ᵢ E) := ⟨by
    apply he.continuous_iff.mpr
    apply continuous_pi
    intro n
    rw [continuous_iff_continuousAt]
    intro p
    let x := denseSeq E n
    apply Metric.tendsto_nhds.mpr
    intro ε hε
    have h1 := ((ev (p.2 x)).comp continuous_fst).continuousAt (x := p)
    have h2 := ((ev x).comp continuous_snd).continuousAt (x := p)
    filter_upwards [Metric.tendsto_nhds.mp h1 (ε / 2) (by positivity),
      Metric.tendsto_nhds.mp h2 (ε / 2) (by positivity)] with q hq hr
    change dist (q.1 (q.2 x)) (p.1 (p.2 x)) < ε
    change dist (q.1 (p.2 x)) (p.1 (p.2 x)) < ε / 2 at hq
    change dist (q.2 x) (p.2 x) < ε / 2 at hr
    have ht := dist_triangle (q.1 (q.2 x)) (q.1 (p.2 x)) (p.1 (p.2 x))
    rw [q.1.dist_eq] at ht
    linarith
    ⟩
  have : ContinuousInv (E ≃ᵢ E) := ⟨by
    apply he.continuous_iff.mpr
    apply continuous_pi
    intro n
    rw [continuous_iff_continuousAt]
    intro g
    let x := denseSeq E n
    apply Metric.tendsto_nhds.mpr
    intro ε hε
    filter_upwards [Metric.tendsto_nhds.mp ((ev (g.symm x)).continuousAt (x := g)) ε hε]
      with h hh
    change dist (h.symm x) (g.symm x) < ε
    rw [← h.dist_eq, h.apply_symm_apply, dist_comm]
    simpa only [g.apply_symm_apply] using hh⟩
  exact ⟨t, {}, he.t2Space, he.toIsInducing.secondCountableTopology⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp1142

end
end _Consolidated_004

-- Source: TbeOp1142/Plane.lean
section _Consolidated_005

/-!
# Pasting area-preserving changes of variables

A horizontal dilation lifts to an area-preserving map of the plane by the reciprocal vertical
dilation. Countably many changes of variables may be pasted on matching measurable partitions.

The proof was written by an AI model (OpenAI's Codex, GPT-6.2 Astra) and checked by Claude
agents and by Lean.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set MeasureTheory MeasureTheory.Measure

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1142

/-- The plane with its usual Lebesgue measure. -/
abbrev Plane := ℝ × ℝ

/-- A measurable automorphism of the plane preserving area. -/
structure Motion where
  /-- The underlying measurable bijection. -/
  e : Plane ≃ᵐ Plane
  /-- Invariance of Lebesgue measure. -/
  mp : MeasurePreserving e volume volume

/-- Horizontal affine rescaling with the area correction in the second coordinate. -/
def stretch (c d : ℝ) (hc : 0 < c) : Motion where
  e := {
    toFun := fun p ↦ (c * p.1 + d, c⁻¹ * p.2)
    invFun := fun p ↦ (c⁻¹ * (p.1 - d), c * p.2)
    left_inv := by rintro ⟨x, y⟩; simp [hc.ne']
    right_inv := by rintro ⟨x, y⟩; simp [hc.ne']
    measurable_toFun := by
      change Measurable (fun p : Plane ↦ (c * p.1 + d, c⁻¹ * p.2))
      fun_prop
    measurable_invFun := by
      change Measurable (fun p : Plane ↦ (c⁻¹ * (p.1 - d), c * p.2))
      fun_prop }
  mp := by
    have h : MeasurePreserving (Prod.map (c * ·) (c⁻¹ * ·) : Plane → Plane) volume volume := by
      refine ⟨by fun_prop, ?_⟩
      rw [Measure.volume_eq_prod, ← map_prod_map _ _ (measurable_const_mul c)
        (measurable_const_mul c⁻¹), Real.map_volume_mul_left hc.ne',
        Real.map_volume_mul_left (inv_ne_zero hc.ne'), prod_smul_left, prod_smul_right,
        smul_smul, ← ENNReal.ofReal_mul (abs_nonneg _)]
      simp [hc.ne']
    exact ((measurePreserving_add_right (volume : Measure ℝ) d).prod
      (MeasurePreserving.id (volume : Measure ℝ))).comp h

private theorem piece_formula {ι : Type*} (i : Plane → ι) (f : ι → Plane → Plane)
    (s : Set Plane) :
    (fun x ↦ f (i x) x) ⁻¹' s = ⋃ k, i ⁻¹' {k} ∩ f k ⁻¹' s := by
  ext x
  simp only [mem_preimage, mem_iUnion, mem_inter_iff, mem_singleton_iff]
  exact ⟨fun h ↦ ⟨i x, rfl, h⟩, fun ⟨_, rfl, h⟩ ↦ h⟩

private theorem measurable_choose_piece {ι : Type*} [Countable ι] (i : Plane → ι)
    (hi : ∀ k, MeasurableSet (i ⁻¹' {k})) (f : ι → Plane → Plane)
    (hf : ∀ k, Measurable (f k)) : Measurable fun x ↦ f (i x) x := by
  intro s hs
  rw [piece_formula]
  exact MeasurableSet.iUnion fun k ↦ (hi k).inter (hf k hs)

private theorem split_measure {ι : Type*} [Countable ι] (i : Plane → ι)
    (hi : ∀ k, MeasurableSet (i ⁻¹' {k})) {s : Set Plane} (hs : MeasurableSet s) :
    volume s = ∑' k, volume (i ⁻¹' {k} ∩ s) := by
  have he : s = ⋃ k, i ⁻¹' {k} ∩ s := by ext x; simp
  conv_lhs => rw [he]
  apply measure_iUnion _ fun k ↦ (hi k).inter hs
  intro k l h
  exact disjoint_left.mpr fun _ hx hy ↦ h (hx.1.symm.trans hy.1)

/-- Glue global motions along countable measurable partitions if each motion takes its source
piece exactly onto the corresponding target piece. -/
def paste {ι : Type*} [Countable ι] (i j : Plane → ι)
    (hi : ∀ k, MeasurableSet (i ⁻¹' {k})) (hj : ∀ k, MeasurableSet (j ⁻¹' {k}))
    (f : ι → Motion) (matchPiece : ∀ k x, i x = k ↔ j ((f k).e x) = k) : Motion where
  e := {
    toFun := fun x ↦ (f (i x)).e x
    invFun := fun y ↦ (f (j y)).e.symm y
    left_inv := by
      intro x
      dsimp only
      rw [(matchPiece (i x) x).mp rfl]
      exact MeasurableEquiv.symm_apply_apply _ _
    right_inv := by
      intro y
      have h : i ((f (j y)).e.symm y) = j y := (matchPiece _ _).mpr (by simp)
      dsimp only
      rw [h]
      exact MeasurableEquiv.apply_symm_apply _ _
    measurable_toFun := by
      exact measurable_choose_piece i hi (fun k ↦ (f k).e) fun k ↦ (f k).e.measurable
    measurable_invFun := by
      exact measurable_choose_piece j hj (fun k ↦ (f k).e.symm) fun k ↦ (f k).e.symm.measurable }
  mp := by
    let g x := (f (i x)).e x
    have hg : Measurable g := measurable_choose_piece i hi _ fun k ↦ (f k).e.measurable
    refine ⟨hg, ?_⟩
    change Measure.map g volume = volume
    ext s hs
    rw [Measure.map_apply hg hs, split_measure i hi (hg hs), split_measure j hj hs]
    apply tsum_congr
    intro k
    rw [← (f k).mp.measure_preimage ((hj k).inter hs).nullMeasurableSet]
    congr 1
    ext x
    change (i x = k ∧ g x ∈ s) ↔ j ((f k).e x) = k ∧ (f k).e x ∈ s
    constructor
    · rintro ⟨hx, h⟩
      exact ⟨(matchPiece _ _).mp hx, by simpa [g, hx] using h⟩
    · rintro ⟨hx, h⟩
      have hi' := (matchPiece _ _).mpr hx
      exact ⟨hi', by simpa [g, hi'] using h⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp1142

end
end _Consolidated_005

-- Source: TbeOp1142/Sequences.lean
section _Consolidated_006

/-!
# Transporting monotone convergent sequences

Second countability forces a graph over the real line to have a strictly increasing convergent
sequence ending on the graph. Transporting such sequences yields continuity from the left.

The proof was written by an AI model (OpenAI's Codex, GPT-6.2 Astra) and checked by Claude
agents and by Lean.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Filter Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1142

private theorem increasing_subsequence {u : ℕ → ℝ} {a : ℝ}
    (hu : Tendsto u atTop (𝓝 a)) (hl : ∀ n, u n < a) :
    ∃ φ : ℕ → ℕ, StrictMono φ ∧ StrictMono (u ∘ φ) := by
  have h k := ((eventually_gt_atTop k).and (hu.eventually (lt_mem_nhds (hl k)))).exists
  choose next hnext hlt using h
  refine ⟨fun n ↦ next^[n] 0, strictMono_nat_of_lt_succ fun n ↦ ?_,
    strictMono_nat_of_lt_succ fun n ↦ ?_⟩
  · rw [Function.iterate_succ_apply']
    exact hnext _
  · simp only [Function.comp_apply, Function.iterate_succ_apply']
    exact hlt _

private theorem exists_increasing_graph {G : Type*} [TopologicalSpace G]
    [SecondCountableTopology G] (r : ℝ → G) :
    ∃ (a : ℝ) (u : ℕ → ℝ), StrictMono u ∧ Tendsto u atTop (𝓝 a) ∧
      Tendsto (r ∘ u) atTop (𝓝 (r a)) := by
  classical
  let graph (x : ℝ) := (x, r x)
  let B := countableBasis (ℝ × G)
  have hc := (countable_countableBasis (ℝ × G)).image fun U ↦ sInf (graph ⁻¹' U)
  obtain ⟨a, ha⟩ : ( ( (fun U ↦ sInf (graph ⁻¹' U)) '' B)ᶜ).Nonempty := by
    rw [nonempty_compl]
    rintro heq
    exact not_countable_univ (α := ℝ) (heq ▸ hc)
  have hac : graph a ∈ closure (graph '' Iio a) := by
    apply (isBasis_countableBasis _).mem_closure_iff.mpr
    intro U hU hmem
    by_contra! hn
    apply ha
    refine ⟨U, hU, ?_⟩
    apply IsLeast.csInf_eq
    refine ⟨hmem, fun x hx ↦ le_of_not_gt fun hxa ↦ ?_⟩
    have hm : graph x ∈ U ∩ graph '' Iio a := ⟨hx, x, hxa, rfl⟩
    simp [hn] at hm
  obtain ⟨z, hz, hlim⟩ := mem_closure_iff_seq_limit.mp hac
  choose u hu heq using hz
  have he : z = graph ∘ u := funext fun n ↦ (heq n).symm
  rw [he] at hlim
  have hleft : Tendsto u atTop (𝓝 a) := continuous_fst.continuousAt.tendsto.comp hlim
  have hright : Tendsto (r ∘ u) atTop (𝓝 (r a)) := continuous_snd.continuousAt.tendsto.comp hlim
  obtain ⟨φ, hφ, hinc⟩ := increasing_subsequence hleft hu
  exact ⟨a, u ∘ φ, hinc, hleft.comp hφ.tendsto_atTop, hright.comp hφ.tendsto_atTop⟩

/-- In a second-countable target, a curve with homogeneous increasing convergent sequences is
left continuous. -/
theorem tendsto_left_of_transport {G : Type*} [TopologicalSpace G] [SecondCountableTopology G]
    (r : ℝ → G)
    (transport : ∀ {a b : ℝ} {u v : ℕ → ℝ},
      StrictMono u → Tendsto u atTop (𝓝 a) → StrictMono v → Tendsto v atTop (𝓝 b) →
      Tendsto (r ∘ u) atTop (𝓝 (r a)) → Tendsto (r ∘ v) atTop (𝓝 (r b))) (b : ℝ) :
    Tendsto r (𝓝[<] b) (𝓝 (r b)) := by
  obtain ⟨a, u, hi, hu, hr⟩ := exists_increasing_graph r
  by_contra hn
  obtain ⟨s, hs, hf⟩ := not_tendsto_iff_exists_frequently_notMem.mp hn
  obtain ⟨v, hv, hbad⟩ := exists_seq_forall_of_frequently (hf.and_eventually self_mem_nhdsWithin)
  have hv' := hv.mono_right nhdsWithin_le_nhds
  obtain ⟨φ, hφ, hinc⟩ := increasing_subsequence hv' fun n ↦ (hbad n).2
  have h := transport hi hu hinc (hv'.comp hφ.tendsto_atTop) hr
  obtain ⟨n, hmem⟩ := (h.eventually_mem hs).exists
  exact (hbad (φ n)).1 hmem

/-- A left-continuous curve into a second-countable space has an ordinary point of continuity. -/
theorem exists_continuousAt_of_left {G : Type*} [TopologicalSpace G] [SecondCountableTopology G]
    (r : ℝ → G) (hr : ∀ x, Tendsto r (𝓝[<] x) (𝓝 (r x))) : ∃ x, ContinuousAt r x := by
  let B := countableBasis G
  have : Countable B := (countable_countableBasis G).to_subtype
  let F (U : B) := (interior (r ⁻¹' U.val))ᶜ
  have hd : Dense (⋂ U : B, (frontier (F U))ᶜ) := by
    apply dense_iInter_of_isOpen (fun _ ↦ isClosed_frontier.isOpen_compl)
    intro U x
    rw [closure_compl, interior_frontier (isOpen_interior.isClosed_compl)]
    exact id
  obtain ⟨x, hx⟩ := hd.nonempty
  refine ⟨x, fun s hs ↦ ?_⟩
  obtain ⟨U, hU, hxU, hsub⟩ := (isBasis_countableBasis G).mem_nhds_iff.mp hs
  have hnb := hr x ((isOpen_of_mem_countableBasis hU).mem_nhds hxU)
  obtain ⟨a, hax, ha⟩ := (nhdsLT_basis x).mem_iff.mp hnb
  have hc : x ∈ closure (interior (r ⁻¹' U)) := by
    apply closure_mono (interior_maximal ha isOpen_Ioo)
    rw [closure_Ioo hax.ne]
    exact ⟨hax.le, le_rfl⟩
  have hi : x ∈ interior (r ⁻¹' U) := by
    by_contra hn
    apply mem_iInter.mp hx (⟨U, hU⟩ : B)
    change x ∈ frontier (interior (r ⁻¹' U))ᶜ
    rw [frontier_compl]
    exact ⟨hc, by simpa using hn⟩
  exact mem_of_superset (mem_interior_iff_mem_nhds.mp hi) (preimage_mono hsub)

end TopologyByExample.OpenProblems.Solutions.TbeOp1142

end
end _Consolidated_006

-- Source: TbeOp1151/Bohr.lean
section _Consolidated_007

/-!
# Existence of the Bohr compactification in the original universe

For Wu's question about Bohr compactifications, the compact groups and the domain
must all belong to the same universe. The diagonal map into the product of all
compact Hausdorff targets initially gives a larger group. Its image closure embeds
as a set into the filters on the domain, so it has a copy in the required universe.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1151

open Set Filter Topology

/-- A point of the target is determined by the pullback of its neighborhood filter.
Density makes the pullback nontrivial, and its image has a unique limit. -/
private lemma small_of_dense {H : Type} {X : Type*} [TopologicalSpace X] [T2Space X]
    {f : H → X} (hf : DenseRange f) : Small.{0} X := by
  apply small_of_injective (f := fun x ↦ comap f (𝓝 x))
  intro x y he
  change comap f (𝓝 x) = comap f (𝓝 y) at he
  have : (comap f (𝓝 x)).NeBot := by
    rw [← map_neBot_iff f, map_comap]
    exact hf.nhdsWithin_neBot x
  exact tendsto_nhds_unique (f := f) (l := comap f (𝓝 x)) tendsto_comap
    (by rw [he]; exact tendsto_comap)

/-- Restrict a homomorphism to its image closure and take a copy in the domain universe.
The map back into the original target lets us retain all the coordinate projections. -/
private lemma small_image_closure {H : Type} [Group H] [TopologicalSpace H]
    {A : Type*} [Group A] [TopologicalSpace A] [IsTopologicalGroup A] [T2Space A]
    [CompactSpace A] (d : H →* A) (hd : Continuous d) :
    ∃ (B : Type) (_ : Group B) (_ : TopologicalSpace B) (j : H →* B) (i : B →* A),
      IsTopologicalGroup B ∧ T2Space B ∧ CompactSpace B ∧ Continuous j ∧ DenseRange j ∧
        Continuous i ∧ ∀ h, i (j h) = d h := by
  let C := d.range.topologicalClosure
  have : CompactSpace C :=
    isCompact_iff_compactSpace.mp d.range.isClosed_topologicalClosure.isCompact
  let g := d.codRestrict C (fun h ↦ d.range.le_topologicalClosure ⟨h, rfl⟩)
  have hg : Continuous g := hd.subtype_mk _
  have hgd : DenseRange g := by
    intro x
    rw [closure_subtype, ← Set.range_comp]
    exact x.property
  have : Small.{0} C := small_of_dense hgd
  let e := Shrink.homeomorph.{0} C
  let m : Shrink.{0} C ≃* C := Shrink.mulEquiv
  let j := m.symm.toMonoidHom.comp g
  let i := C.subtype.comp m.toMonoidHom
  refine ⟨Shrink.{0} C, inferInstance, inferInstance, j, i, ?_, e.t2Space,
    e.compactSpace, e.continuous.comp hg, ?_, ?_, ?_⟩
  · exact IsInducing.isTopologicalGroup m e.symm.isInducing
  · exact e.surjective.denseRange.comp hgd e.continuous
  · exact continuous_subtypeVal.comp e.symm.continuous
  · intro h
    change (m (m.symm (g h))).val = d h
    rw [m.apply_symm_apply]
    rfl

/-- One factor of the product, including a chosen continuous homomorphism to it. -/
private structure Coordinate (H : Type) [Group H] [TopologicalSpace H] where
  K : Type
  [group : Group K]
  [topology : TopologicalSpace K]
  [topGroup : IsTopologicalGroup K]
  [hausdorff : T2Space K]
  [compact : CompactSpace K]
  hom : H →* K
  continuous : Continuous hom

attribute [local instance] Coordinate.group Coordinate.topology Coordinate.topGroup
  Coordinate.hausdorff Coordinate.compact

/-- Every topological group in `Type` has a Bohr compactification in `Type`, universal
for continuous homomorphisms into compact Hausdorff groups in this universe. -/
theorem exists_bohr (H : Type) [Group H] [TopologicalSpace H] :
    ∃ (B : Type) (_ : Group B) (_ : TopologicalSpace B) (j : H →* B),
      IsTopologicalGroup B ∧ T2Space B ∧ CompactSpace B ∧ Continuous j ∧ Dense (range j) ∧
        (∀ (K : Type) [Group K] [TopologicalSpace K] (f : H →* K),
          IsTopologicalGroup K → T2Space K → CompactSpace K → Continuous f →
          ∃! F : B →* K, Continuous F ∧ ∀ h : H, F (j h) = f h) := by
  let d : H →* ((c : Coordinate H) → c.K) := MonoidHom.pi fun c ↦ c.hom
  have hd : Continuous d := continuous_pi fun c ↦ c.continuous
  obtain ⟨B, _, _, j, i, hB, hT, hC, hj, hjd, hi, he⟩ := small_image_closure d hd
  refine ⟨B, inferInstance, inferInstance, j, hB, hT, hC, hj, hjd, ?_⟩
  intro K _ _ f hK hT' hC' hf
  let c : Coordinate H := { K := K, hom := f, continuous := hf }
  let F : B →* K := (Pi.evalMonoidHom (fun u : Coordinate H ↦ u.K) c).comp i
  have hF : Continuous F := (continuous_apply c).comp hi
  have hext : ∀ h : H, F (j h) = f h := fun h ↦ congrFun (he h) c
  refine ⟨F, ⟨hF, hext⟩, ?_⟩
  rintro F' ⟨hF', hext'⟩
  exact DFunLike.coe_injective (hjd.equalizer hF' hF
    (funext fun h ↦ (hext' h).trans (hext h).symm))

end TopologyByExample.OpenProblems.Solutions.TbeOp1151

end
end _Consolidated_007

-- Source: TbeOp1153/Circle.lean
section _Consolidated_008

/-!
# Elements of prime order in closed subgroups of tori

Every nontrivial closed subgroup of a finite power `Fin n → AddCircle 1` of the circle contains a
nonzero element killed by some prime (`exists_prime_nsmul_eq_zero_pi`). For the circle itself
(`exists_prime_nsmul_eq_zero_circle`), the preimage in `ℝ` of a closed subgroup is either dense,
hence everything, or cyclic, generated by `1 / k` with `|k| ≥ 2`; the general case follows by
induction on `n`, projecting away the first coordinate. This is the step of TBE-OP-1153 that
replaces Grant and Comfort's use of the minimality of powers of the torsion of the circle; the
argument was proposed by an AI model (OpenAI's Codex, GPT-6.2 Astra) asked for help on this
problem, and checked by the agents and by Lean. Not claimed as new; not checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1153

open Topology Set Function

/-- The circle `ℝ / ℤ`. -/
abbrev Circ : Type := AddCircle (1 : ℝ)

/-- If `p * z = ±1` for a prime `p`, then the class of `z` in the circle is a nonzero element
killed by `p`. -/
theorem nsmul_coe_eq_zero_and_ne {z : ℝ} {p : ℕ} (hp : p.Prime)
    (hz : (p : ℝ) * z = 1 ∨ (p : ℝ) * z = -1) :
    p • (z : Circ) = 0 ∧ (z : Circ) ≠ 0 := by
  constructor
  · rw [← AddCircle.coe_nsmul, nsmul_eq_mul, AddCircle.coe_eq_zero_iff]
    rcases hz with hz | hz
    · exact ⟨1, by simp [hz]⟩
    · exact ⟨-1, by simp [hz]⟩
  · intro h0
    obtain ⟨n, hn⟩ := (AddCircle.coe_eq_zero_iff (1 : ℝ)).mp h0
    simp only [zsmul_eq_mul, mul_one] at hn
    subst hn
    have hint : ((p : ℤ) * n) = 1 ∨ ((p : ℤ) * n) = -1 := by
      rcases hz with hz | hz
      · left; exact_mod_cast hz
      · right; exact_mod_cast hz
    have habs : p * n.natAbs = 1 := by
      have h' : ((p : ℤ) * n).natAbs = 1 := by rcases hint with h | h <;> simp [h]
      simpa [Int.natAbs_mul] using h'
    exact hp.one_lt.ne' (Nat.eq_one_of_mul_eq_one_right habs)

/-- Every nontrivial closed subgroup of the circle contains a nonzero element killed by a
prime. -/
theorem exists_prime_nsmul_eq_zero_circle (H : AddSubgroup Circ) (hc : IsClosed (H : Set Circ))
    (hne : H ≠ ⊥) : ∃ h ∈ H, h ≠ 0 ∧ ∃ p : ℕ, p.Prime ∧ p • h = 0 := by
  let π := QuotientAddGroup.mk' (AddSubgroup.zmultiples (1 : ℝ))
  let P : AddSubgroup ℝ := H.comap π
  have hπ : ∀ x : ℝ, π x = (x : Circ) := fun _ => rfl
  have hPc : IsClosed (P : Set ℝ) := hc.preimage (AddCircle.continuous_mk' 1)
  -- it suffices to find a real `z ∈ P` and a prime `p` with `p * z = ±1`
  suffices hs : ∃ z ∈ P, ∃ p : ℕ, p.Prime ∧ ((p : ℝ) * z = 1 ∨ (p : ℝ) * z = -1) by
    obtain ⟨z, hzP, p, hp, hz⟩ := hs
    obtain ⟨h1, h2⟩ := nsmul_coe_eq_zero_and_ne hp hz
    exact ⟨z, hzP, h2, p, hp, h1⟩
  have h1P : (1 : ℝ) ∈ P := by
    change π 1 ∈ H
    rw [hπ, AddCircle.coe_period]; exact H.zero_mem
  rcases P.dense_or_isCyclic with hd | ⟨⟨⟨a, haP⟩, ha⟩⟩
  · have : (P : Set ℝ) = univ := by rw [← hPc.closure_eq, hd.closure_eq]
    refine ⟨1 / 2, by rw [← SetLike.mem_coe, this]; trivial, 2, Nat.prime_two, Or.inl ?_⟩
    norm_num
  · -- `P` is generated by `a`
    have hgen : ∀ x ∈ P, ∃ m : ℤ, x = m * a := by
      intro x hx
      obtain ⟨m, hm⟩ := ha ⟨x, hx⟩
      exact ⟨m, by simpa [zsmul_eq_mul] using (congrArg Subtype.val hm).symm⟩
    obtain ⟨k, hk⟩ := hgen 1 h1P
    -- a nonzero element of `H`, lifted to `ℝ`
    obtain ⟨⟨y, hyH⟩, hy0⟩ := AddSubgroup.ne_bot_iff_exists_ne_zero.mp hne
    obtain ⟨x, rfl⟩ := QuotientAddGroup.mk_surjective y
    have hxP : x ∈ P := hyH
    obtain ⟨m, hm⟩ := hgen x hxP
    have hk2 : 2 ≤ k.natAbs := by
      by_contra hlt
      push Not at hlt
      have hk0 : k ≠ 0 := by rintro rfl; simp at hk
      have hk1 : k.natAbs = 1 := by omega
      rcases Int.natAbs_eq_iff.mp hk1 with h | h <;> subst h
      · apply hy0; apply Subtype.ext
        change ((x : ℝ) : Circ) = 0
        rw [AddCircle.coe_eq_zero_iff]
        exact ⟨m, by simp at hk; simp [hm, ← hk]⟩
      · apply hy0; apply Subtype.ext
        change ((x : ℝ) : Circ) = 0
        rw [AddCircle.coe_eq_zero_iff]
        exact ⟨-m, by
          have : a = -1 := by push_cast at hk; linarith
          simp [hm, this]⟩
    set p := k.natAbs.minFac
    have hp : p.Prime := Nat.minFac_prime (by omega)
    obtain ⟨q, hq⟩ := Nat.minFac_dvd k.natAbs
    refine ⟨(q : ℤ) * a, ?_, p, hp, ?_⟩
    · have : ((q : ℤ) • a) ∈ P := P.zsmul_mem haP q
      simpa [zsmul_eq_mul] using this
    · have hkq : (k.natAbs : ℝ) = p * q := by exact_mod_cast hq
      rcases Int.natAbs_eq k with h | h
      · left
        have : (k : ℝ) = (k.natAbs : ℝ) := by
          rw [h]; simp
        calc (p : ℝ) * ((q : ℤ) * a) = (p * q) * a := by push_cast; ring
          _ = 1 := by rw [← hkq, ← this]; linarith
      · right
        have : (k : ℝ) = -(k.natAbs : ℝ) := by
          rw [h]; simp
        calc (p : ℝ) * ((q : ℤ) * a) = (p * q) * a := by push_cast; ring
          _ = -1 := by rw [← hkq, show (k.natAbs : ℝ) = -k by linarith, neg_mul, ← hk]

/-- **Prime-order elements.** Every nontrivial closed subgroup of `Fin n → AddCircle 1` contains
a nonzero element killed by a prime. -/
theorem exists_prime_nsmul_eq_zero_pi : ∀ (n : ℕ) (H : AddSubgroup (Fin n → Circ)),
    IsClosed (H : Set (Fin n → Circ)) → H ≠ ⊥ →
      ∃ h ∈ H, h ≠ 0 ∧ ∃ p : ℕ, p.Prime ∧ p • h = 0
  | 0, H, _, hne => by
    obtain ⟨a, ha⟩ := AddSubgroup.ne_bot_iff_exists_ne_zero.mp hne
    exact (ha (Subsingleton.elim _ _)).elim
  | n + 1, H, hc, hne => by
    by_cases hk : ∃ h ∈ H, Fin.tail h = 0 ∧ h ≠ 0
    · obtain ⟨h, hH, ht, h0⟩ := hk
      let ι : Circ →+ (Fin (n + 1) → Circ) := AddMonoidHom.single (fun _ : Fin (n + 1) => Circ) 0
      have hι : ∀ t, ι t = Pi.single 0 t := fun _ => rfl
      let H₀ : AddSubgroup Circ := H.comap ι
      have hH₀c : IsClosed (H₀ : Set Circ) := hc.preimage (continuous_single 0)
      have hsingle : Pi.single 0 (h 0) = h := by
        funext i
        refine Fin.cases ?_ (fun j => ?_) i
        · simp
        · rw [Pi.single_eq_of_ne (Fin.succ_ne_zero j)]
          exact (congrFun ht j).symm
      have hH₀ : H₀ ≠ ⊥ := by
        rw [AddSubgroup.ne_bot_iff_exists_ne_zero]
        refine ⟨⟨h 0, show ι (h 0) ∈ H by rw [hι, hsingle]; exact hH⟩, ?_⟩
        intro h00
        apply h0
        rw [← hsingle, show h 0 = 0 from congrArg Subtype.val h00, Pi.single_zero]
      obtain ⟨t, htH, ht0, p, hp, hpt⟩ := exists_prime_nsmul_eq_zero_circle H₀ hH₀c hH₀
      refine ⟨ι t, htH, ?_, p, hp, ?_⟩
      · rw [hι, Ne, Pi.single_eq_zero_iff]; exact ht0
      · rw [← map_nsmul, hpt, map_zero]
    · push Not at hk
      let T : (Fin (n + 1) → Circ) →+ (Fin n → Circ) :=
        { toFun := Fin.tail, map_zero' := rfl, map_add' := fun _ _ => rfl }
      have hTc : Continuous T := continuous_pi fun i => continuous_apply i.succ
      let H' : AddSubgroup (Fin n → Circ) := H.map T
      have hH'c : IsClosed (H' : Set (Fin n → Circ)) := by
        have : IsCompact (H : Set (Fin (n + 1) → Circ)) := hc.isCompact
        exact (this.image hTc).isClosed
      have hH' : H' ≠ ⊥ := by
        obtain ⟨⟨x, hxH⟩, hx0⟩ := AddSubgroup.ne_bot_iff_exists_ne_zero.mp hne
        rw [AddSubgroup.ne_bot_iff_exists_ne_zero]
        refine ⟨⟨T x, x, hxH, rfl⟩, fun hT => ?_⟩
        exact hx0 (Subtype.ext (hk x hxH (congrArg Subtype.val hT)))
      obtain ⟨y, ⟨h, hH, rfl⟩, hy0, p, hp, hpy⟩ :=
        exists_prime_nsmul_eq_zero_pi n H' hH'c hH'
      refine ⟨h, hH, fun h0 => hy0 (by rw [h0, map_zero]), p, hp, ?_⟩
      exact hk (p • h) (H.nsmul_mem hH p) (by rw [← map_nsmul] at hpy; exact hpy)

end TopologyByExample.OpenProblems.Solutions.TbeOp1153

end
end _Consolidated_008

-- Source: TbeOp1173/Defs.lean
section _Consolidated_009

/-!
# The group of orientation-preserving motions of the plane

We define `PlaneMotion`, the semidirect product `ℂ ⋊ 𝕋` of the additive group of complex numbers
by the circle group acting by multiplication. An element is a pair `(z, r)` with `z : ℂ` and
`r : Circle`, standing for the motion `w ↦ r w + z` of the plane, and the multiplication is
composition of motions:

  `(z, r) * (w, s) = (z + r w, r s)`.

The topology is the product topology of `ℂ × Circle`, under which `PlaneMotion` is a Hausdorff
topological group.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1173

/-- The group `ℂ ⋊ 𝕋` of orientation-preserving motions `w ↦ r w + z` of the complex plane. -/
@[ext]
structure PlaneMotion where
  /-- The translation part. -/
  z : ℂ
  /-- The rotation part. -/
  r : Circle

namespace PlaneMotion

instance : One PlaneMotion := ⟨⟨0, 1⟩⟩

instance : Mul PlaneMotion := ⟨fun g h ↦ ⟨g.z + (g.r : ℂ) * h.z, g.r * h.r⟩⟩

instance : Inv PlaneMotion := ⟨fun g ↦ ⟨-((g.r⁻¹ : Circle) : ℂ) * g.z, g.r⁻¹⟩⟩

@[simp] lemma one_z : (1 : PlaneMotion).z = 0 := rfl

@[simp] lemma one_r : (1 : PlaneMotion).r = 1 := rfl

@[simp] lemma mul_z (g h : PlaneMotion) : (g * h).z = g.z + (g.r : ℂ) * h.z := rfl

@[simp] lemma mul_r (g h : PlaneMotion) : (g * h).r = g.r * h.r := rfl

@[simp] lemma inv_z (g : PlaneMotion) : g⁻¹.z = -((g.r : ℂ)⁻¹ * g.z) := by
  change -((g.r⁻¹ : Circle) : ℂ) * g.z = _
  rw [Circle.coe_inv, neg_mul]

lemma inv_z' (g : PlaneMotion) : g⁻¹.z = -((g.r⁻¹ : Circle) : ℂ) * g.z := rfl

@[simp] lemma inv_r (g : PlaneMotion) : g⁻¹.r = g.r⁻¹ := rfl

lemma coe_r_ne_zero (g : PlaneMotion) : (g.r : ℂ) ≠ 0 := by
  intro h
  simpa [h] using g.r.norm_coe

instance : Group PlaneMotion where
  mul_assoc a b c := by
    ext
    · simp; ring
    · simp [mul_assoc]
  one_mul a := by ext <;> simp
  mul_one a := by ext <;> simp
  inv_mul_cancel a := by
    ext
    · simp
    · simp

/-- The product topology of `ℂ × Circle`. -/
@[implicit_reducible]
instance : TopologicalSpace PlaneMotion :=
  TopologicalSpace.induced (fun g ↦ (g.z, g.r)) inferInstance

/-- The identification of `PlaneMotion` with `ℂ × Circle`, as sets. -/
def equivProd : PlaneMotion ≃ ℂ × Circle where
  toFun g := (g.z, g.r)
  invFun p := ⟨p.1, p.2⟩

/-- The identification of `PlaneMotion` with `ℂ × Circle` is a homeomorphism. -/
def homeomorphProd : PlaneMotion ≃ₜ ℂ × Circle where
  toEquiv := equivProd
  continuous_toFun := continuous_induced_dom
  continuous_invFun := by
    refine continuous_induced_rng.2 ?_
    exact continuous_id

lemma continuous_toProd : Continuous (fun g : PlaneMotion ↦ (g.z, g.r)) := continuous_induced_dom

@[fun_prop]
lemma continuous_z : Continuous PlaneMotion.z := continuous_toProd.fst

@[fun_prop]
lemma continuous_r : Continuous PlaneMotion.r := continuous_toProd.snd

lemma continuous_iff {X : Type*} [TopologicalSpace X] {f : X → PlaneMotion} :
    Continuous f ↔ Continuous (fun x ↦ (f x).z) ∧ Continuous (fun x ↦ (f x).r) := by
  rw [continuous_induced_rng, continuous_prodMk]
  rfl

@[fun_prop]
lemma continuous_mk {X : Type*} [TopologicalSpace X] {f : X → ℂ} {g : X → Circle}
    (hf : Continuous f) (hg : Continuous g) : Continuous (fun x ↦ PlaneMotion.mk (f x) (g x)) :=
  continuous_iff.2 ⟨hf, hg⟩

instance : IsTopologicalGroup PlaneMotion where
  continuous_mul := continuous_iff.2 ⟨by simp only [mul_z]; fun_prop, by
    simp only [mul_r]; fun_prop⟩
  continuous_inv := continuous_iff.2 ⟨by simp only [inv_z']; fun_prop, by
    simp only [inv_r]; fun_prop⟩

instance : T2Space PlaneMotion := homeomorphProd.isEmbedding.t2Space

/-- The element `(z, 1)`: translation by `z`. -/
def trans (z : ℂ) : PlaneMotion := ⟨z, 1⟩

/-- The element `(0, r)`: rotation by `r`. -/
def rot (r : Circle) : PlaneMotion := ⟨0, r⟩

@[simp] lemma trans_z (z : ℂ) : (trans z).z = z := rfl

@[simp] lemma trans_r (z : ℂ) : (trans z).r = 1 := rfl

@[simp] lemma rot_z (r : Circle) : (rot r).z = 0 := rfl

@[simp] lemma rot_r (r : Circle) : (rot r).r = r := rfl

lemma trans_add (z w : ℂ) : trans (z + w) = trans z * trans w := by ext <;> simp

lemma trans_zero : trans 0 = 1 := rfl

lemma trans_nsmul (n : ℕ) (z : ℂ) : trans (n * z) = trans z ^ n := by
  induction n with
  | zero => simp [trans_zero]
  | succ n ih => rw [pow_succ, ← ih, ← trans_add]; push_cast; ring_nf

lemma rot_mul_trans_mul_rot_inv (r : Circle) (z : ℂ) :
    rot r * trans z * (rot r)⁻¹ = trans (r * z) := by ext <;> simp

lemma eq_trans_mul_rot (g : PlaneMotion) : g = trans g.z * rot g.r := by ext <;> simp

@[fun_prop]
lemma continuous_rot : Continuous rot := by unfold rot; fun_prop

lemma isCompact_closedBall_z (R : ℝ) : IsCompact {g : PlaneMotion | ‖g.z‖ ≤ R} := by
  have : {g : PlaneMotion | ‖g.z‖ ≤ R} =
      homeomorphProd.symm '' (Metric.closedBall (0 : ℂ) R ×ˢ Set.univ) := by
    ext g
    simp only [Set.mem_ofPred_eq, Set.mem_image, Set.mem_prod, Metric.mem_closedBall,
      dist_zero_right, Set.mem_univ, and_true]
    constructor
    · exact fun h ↦ ⟨(g.z, g.r), h, rfl⟩
    · rintro ⟨p, hp, rfl⟩; exact hp
  rw [this]
  exact ((isCompact_closedBall _ _).prod isCompact_univ).image homeomorphProd.symm.continuous

end PlaneMotion

end TopologyByExample.OpenProblems.Solutions.TbeOp1173

end
end _Consolidated_009

-- Source: TbeOp1173/OpenMap.lean
section _Consolidated_010

/-!
# An openness criterion for homomorphisms of topological groups

Let `φ : G →* H` be a continuous homomorphism of topological groups with `H` Hausdorff. If the
image of some compact set `D ⊆ G` is a neighbourhood of `1` in `H`, then `φ` is an open map.

Proof: let `U` be an open neighbourhood of `1` in `G`. The saturation `φ⁻¹(φ(U))` is open, so
`D \ φ⁻¹(φ(U))` is compact, and so is its image, which is closed in `H` and misses `1`. Removing
it from `φ(D)` leaves a neighbourhood of `1` contained in `φ(U)`. Translating gives openness at
every point. This is a standard argument, written out here for use in the total-minimality proof
of the plane motion group.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1173.PlaneMotion

open Topology Filter Set

variable {G H : Type*} [Group G] [TopologicalSpace G] [IsTopologicalGroup G]
  [Group H] [TopologicalSpace H] [IsTopologicalGroup H]

/-- A homomorphism of topological groups is open as soon as it maps neighbourhoods of `1` to
neighbourhoods of `1`. -/
theorem isOpenMap_of_image_mem_nhds_one (φ : G →* H)
    (h : ∀ U ∈ 𝓝 (1 : G), φ '' U ∈ 𝓝 (1 : H)) : IsOpenMap φ := by
  refine isOpenMap_iff_nhds_le.2 fun a ↦ ?_
  intro S hS
  rw [mem_map] at hS
  have h1 : (fun x ↦ a * x) ⁻¹' (φ ⁻¹' S) ∈ 𝓝 (1 : G) := by
    rw [← map_mul_left_nhds_one a] at hS
    exact hS
  have h2 := h _ h1
  rw [← map_mul_left_nhds_one (φ a)]
  refine mem_map.2 (mem_of_superset h2 ?_)
  rintro _ ⟨x, hx, rfl⟩
  simpa [map_mul] using hx

/-- **Openness criterion.** A continuous homomorphism of topological groups into a Hausdorff group
is open if the image of some compact set is a neighbourhood of `1`. -/
theorem isOpenMap_of_isCompact_image_mem_nhds [T2Space H] (φ : G →* H) (hφ : Continuous φ)
    {D : Set G} (hD : IsCompact D) (hDn : φ '' D ∈ 𝓝 (1 : H)) : IsOpenMap φ := by
  refine isOpenMap_of_image_mem_nhds_one φ fun U hU ↦ ?_
  obtain ⟨U₀, hU₀U, hU₀o, h1U₀⟩ := mem_nhds_iff.1 hU
  -- the saturation of `U₀` is open
  have hsat : IsOpen (φ ⁻¹' (φ '' U₀)) := by
    refine isOpen_iff_mem_nhds.2 fun g hg ↦ ?_
    obtain ⟨u, hu, hgu⟩ := hg
    have hc : Continuous fun x : G ↦ x * g⁻¹ * u := by fun_prop
    have hmem : (fun x : G ↦ x * g⁻¹ * u) ⁻¹' U₀ ∈ 𝓝 g :=
      (hU₀o.preimage hc).mem_nhds (by simpa using hu)
    refine mem_of_superset hmem fun x hx ↦ ⟨x * g⁻¹ * u, hx, ?_⟩
    simp [map_mul, map_inv, hgu]
  have hC : IsCompact (φ '' (D \ φ ⁻¹' (φ '' U₀))) := (hD.diff hsat).image hφ
  have hnot : (1 : H) ∉ φ '' (D \ φ ⁻¹' (φ '' U₀)) := by
    rintro ⟨d, ⟨-, hd⟩, hd1⟩
    exact hd ⟨1, h1U₀, by simp [hd1]⟩
  have hO : φ '' D ∩ (φ '' (D \ φ ⁻¹' (φ '' U₀)))ᶜ ∈ 𝓝 (1 : H) :=
    inter_mem hDn (hC.isClosed.isOpen_compl.mem_nhds hnot)
  refine mem_of_superset hO ?_
  rintro _ ⟨⟨d, hdD, rfl⟩, hnd⟩
  have : d ∈ φ ⁻¹' (φ '' U₀) := by
    by_contra hd
    exact hnd ⟨d, ⟨hdD, hd⟩, rfl⟩
  obtain ⟨u, hu, hud⟩ := this
  exact ⟨u, hU₀U hu, hud⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp1173.PlaneMotion

end
end _Consolidated_010

-- Source: TbeOp1292/Scale.lean
section _Consolidated_011

/-!
# Scales of length `𝔟` as used by Dow

A `DowScale ι` is a family `g : ι → ℕ → ℕ` of nondecreasing functions, indexed by a
well-ordered type, which is nondecreasing in the eventual-domination order, unbounded, and such
that every family indexed by a proper initial segment of `ι` has an eventual bound. These are
exactly the properties of the scale `{g_α : α < 𝔟}` used in A. Dow, `π`-weight and the
Fréchet–Urysohn property, Topology Appl. 174 (2014) 56–61, Section 2. The bounding scale of the
library provides one in ZFC (`boundingDowScale`).

We derive: countable sets of indices are bounded (the cofinality of `ι` is uncountable),
countable sequences of indices have least upper bounds, cofinal subfamilies are unbounded, and
an unbounded family beats any function on an infinite set along an injective sequence of
arguments.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Cardinal

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1292

open TopologyByExample.CardinalCharacteristics

/-- A scale of the kind used by Dow: nondecreasing functions, eventually nondecreasing in the
index, unbounded, with eventually bounded initial segments. -/
structure DowScale (ι : Type*) [LinearOrder ι] where
  /-- The functions of the scale. -/
  g : ι → ℕ → ℕ
  mono : ∀ α, Monotone (g α)
  le : ∀ α β, α ≤ β → g α ≤ᶠ[atTop] g β
  unbounded : IsUnbounded (range g)
  small : ∀ (α : ι) (f : ι → ℕ → ℕ), ∃ F : ℕ → ℕ, ∀ β < α, f β ≤ᶠ[atTop] F

namespace DowScale

variable {ι : Type*} [LinearOrder ι] (D : DowScale ι)

/-- A cofinal subfamily of a scale is unbounded. -/
theorem unbounded_of_cofinal {Γ : Set ι} (hΓ : ∀ β, ∃ α ∈ Γ, β ≤ α) :
    IsUnbounded (D.g '' Γ) := by
  rintro ⟨h, hh⟩
  apply D.unbounded
  refine ⟨h, ?_⟩
  rintro f ⟨β, rfl⟩
  obtain ⟨α, hα, hβα⟩ := hΓ β
  exact (D.le β α hβα).trans (hh _ (mem_image_of_mem _ hα))

/-- Every countable set of indices has an upper bound. -/
theorem exists_upper_bound (D : DowScale ι) {C : Set ι} (hC : C.Countable) :
    ∃ β, ∀ α ∈ C, α ≤ β := by
  by_contra! h
  obtain ⟨b, hb⟩ := isEventuallyBounded_of_countable (hC.image D.g)
  exact D.unbounded_of_cofinal (Γ := C) (fun β ↦ (h β).imp fun α hα ↦ ⟨hα.1, hα.2.le⟩)
    ⟨b, hb⟩

/-- Every sequence of indices has a least upper bound. -/
theorem exists_lub (D : DowScale ι) [WellFoundedLT ι] (a : ℕ → ι) :
    ∃ μ, (∀ ℓ, a ℓ ≤ μ) ∧ ∀ β < μ, ∃ ℓ, β < a ℓ := by
  obtain ⟨β, hβ⟩ := D.exists_upper_bound (countable_range a)
  have hS : {μ | ∀ ℓ, a ℓ ≤ μ}.Nonempty := ⟨β, fun ℓ ↦ hβ _ (mem_range_self ℓ)⟩
  refine ⟨wellFounded_lt.min _ hS, wellFounded_lt.min_mem _ hS, fun γ hγ ↦ ?_⟩
  by_contra! h
  exact wellFounded_lt.not_lt_min _ (x := γ) h hγ

/-- An unbounded scale beats any function `H` infinitely often on an infinite set `L`, along an
injective sequence `k` of arguments. -/
theorem exists_infinite_le (L : Set ℕ) (hL : L.Infinite) {k : ℕ → ℕ}
    (hk : Function.Injective k) (H : ℕ → ℕ) :
    ∃ α, {n | n ∈ L ∧ H n ≤ D.g α (k n)}.Infinite := by
  by_contra! h
  have hK : (k '' L).Infinite := hL.image hk.injOn
  have hex : ∀ m, ∃ n ∈ L, m < k n := fun m ↦ by
    obtain ⟨b, ⟨n, hn, rfl⟩, hb⟩ := hK.exists_gt m
    exact ⟨n, hn, hb⟩
  choose nm hnmL hnm using hex
  apply D.unbounded
  refine ⟨fun m ↦ H (nm m), ?_⟩
  rintro f ⟨α, rfl⟩
  obtain ⟨B, hB⟩ := ((h α).image k).bddAbove
  refine eventually_atTop.2 ⟨B, fun m hm ↦ ?_⟩
  have hnot : nm m ∉ {n | n ∈ L ∧ H n ≤ D.g α (k n)} := fun hmem ↦ by
    have := hB (mem_image_of_mem k hmem)
    have := hnm m
    omega
  have hlt : D.g α (k (nm m)) < H (nm m) := by
    by_contra! hle
    exact hnot ⟨hnmL m, hle⟩
  exact ((D.mono α (hnm m).le).trans hlt.le)

end DowScale

/-- The library's bounding scale indexed by the initial ordinal of `𝔟`. -/
theorem exists_boundingDowScale : Nonempty (DowScale BoundingIndex) := by
  obtain ⟨f, hm, hi, hu⟩ := exists_bounding_scale
  refine ⟨⟨f, fun α ↦ (hm α).monotone, fun α β hαβ ↦ ?_, hu, fun α F ↦ ?_⟩⟩
  · rcases hαβ.eq_or_lt with rfl | h
    · exact Eventually.of_forall fun _ ↦ le_rfl
    · exact (hi α β h).mono fun _ h ↦ h.le
  · obtain ⟨b, hb⟩ := isEventuallyBounded_of_cardinal_lt
      (mk_range_le.trans_lt (cardinal_initial_boundingIndex α) :
        #(range (fun β : Iio α ↦ F β.val)) < boundingNumber)
    exact ⟨b, fun β hβ ↦ hb _ ⟨⟨β, hβ⟩, rfl⟩⟩

/-- A Dow scale on the initial ordinal of `𝔟`, chosen once and for all. -/
noncomputable def boundingDowScale : DowScale BoundingIndex :=
  Classical.choice exists_boundingDowScale

/-- The initial ordinal of `𝔟` is nonempty. -/
instance : Nonempty BoundingIndex := by
  rw [← Cardinal.mk_ne_zero_iff, cardinal_boundingIndex]
  exact (aleph0_pos.trans aleph0_lt_boundingNumber).ne'

end TopologyByExample.OpenProblems.Solutions.TbeOp1292

end
end _Consolidated_011

-- Source: TbeOp1292/Tree.lean
section _Consolidated_012

/-!
# Finite sequences of naturals as a tree

Finite sequences of natural numbers are stored as lists in reverse order, so that the one-step
extension `t⌢j` of a sequence `t` is the list `j :: t`, and "`s` is an initial segment of `t`"
is the suffix relation `s <:+ t`. The cone `cone s` is the set of extensions of `s`.

We fix an explicit injective index `idx` on lists, which increases along one-step extensions and
dominates the last added entry; sets of lists of bounded index are finite. For a function
`g : ℕ → ℕ` the set `U g` consists of the sequences that never take the step `g (idx u) + 1`
after an initial segment `u`. These are the open sets used by Dow to force uncountable
`π`-weight; the explicit definition replaces the recursion of Dow's Lemma 3.1 (A. Dow,
`π`-weight and the Fréchet–Urysohn property, Topology Appl. 174 (2014) 56–61), and
`mem_U_of_idx_lt` is a strengthening of property (c) of that lemma.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1292

/-- An injective index on finite sequences of naturals (stored in reverse). -/
def idx : List ℕ → ℕ
  | [] => 0
  | a :: l => Nat.pair a (idx l) + 1

/-- The index of `t⌢a` exceeds `a`. -/
theorem lt_idx_cons (a : ℕ) (l : List ℕ) : a < idx (a :: l) :=
  Nat.lt_succ_of_le (Nat.left_le_pair _ _)

/-- The index increases along one-step extensions. -/
theorem idx_lt_idx_cons (a : ℕ) (l : List ℕ) : idx l < idx (a :: l) :=
  Nat.lt_succ_of_le (Nat.right_le_pair _ _)

/-- The index is injective. -/
theorem idx_injective : Function.Injective idx := by
  intro x y h
  induction x generalizing y with
  | nil =>
    cases y with
    | nil => rfl
    | cons b m => exact absurd h (by simp [idx])
  | cons a l ih =>
    cases y with
    | nil => exact absurd h (by simp [idx])
    | cons b m =>
      simp only [idx, Nat.add_right_cancel_iff, Nat.pair_eq_pair] at h
      rw [h.1, ih h.2]

/-- The index is monotone along initial segments. -/
theorem idx_le_of_suffix {s x : List ℕ} (h : s <:+ x) : idx s ≤ idx x := by
  induction x with
  | nil => rw [List.suffix_nil.mp h]
  | cons a l ih =>
    rcases List.suffix_cons_iff.mp h with rfl | h
    · exact le_rfl
    · exact (ih h).trans (idx_lt_idx_cons a l).le

/-- Finitely many sequences have index below `N`. -/
theorem finite_idx_lt (N : ℕ) : {x | idx x < N}.Finite :=
  (Set.finite_lt_nat N).preimage idx_injective.injOn

/-- An infinite set of sequences contains sequences of arbitrarily large index. -/
theorem exists_le_idx {S : Set (List ℕ)} (hS : S.Infinite) (N : ℕ) : ∃ y ∈ S, N ≤ idx y := by
  by_contra! h
  exact hS ((finite_idx_lt N).subset fun y hy ↦ h y hy)

/-- The cone of all extensions of `s`. -/
def cone (s : List ℕ) : Set (List ℕ) := {x | s <:+ x}

/-- Membership in a cone. -/
theorem mem_cone {s x : List ℕ} : x ∈ cone s ↔ s <:+ x := Iff.rfl

/-- A sequence has finitely many initial segments. -/
theorem finite_suffixes (x : List ℕ) : {u | u <:+ x}.Finite :=
  x.tails.toFinset.finite_toSet.subset fun u hu ↦ by simpa [List.mem_tails] using hu

/-- A proper extension of `t` extends a one-step extension of `t`. -/
theorem exists_cons_suffix {t x : List ℕ} (h : t <:+ x) (hne : x ≠ t) :
    ∃ j, j :: t <:+ x := by
  induction x with
  | nil => exact absurd (List.suffix_nil.mp h).symm hne
  | cons a l ih =>
    rcases List.suffix_cons_iff.mp h with h | h
    · exact absurd h.symm hne
    · by_cases hl : l = t
      · exact ⟨a, by rw [hl]⟩
      · obtain ⟨j, hj⟩ := ih h hl
        exact ⟨j, hj.trans (List.suffix_cons a l)⟩

/-- A sequence extends at most one one-step extension of `t`. -/
theorem eq_of_cons_suffix {j j' : ℕ} {t x : List ℕ} (h : j :: t <:+ x) (h' : j' :: t <:+ x) :
    j = j' := by
  have h1 : j :: t <:+ j' :: t := List.suffix_of_suffix_length_le h h' (by simp)
  exact (List.cons.inj (h1.eq_of_length (by simp))).1

/-- `t⌢j` is not an initial segment of `t`. -/
theorem not_cons_suffix_self (j : ℕ) (t : List ℕ) : ¬ j :: t <:+ t := fun h ↦ by
  have := h.length_le
  simp at this

/-- The sequences having a forbidden step `u⌢(g (idx u) + 1)`. -/
def W (g : ℕ → ℕ) : Set (List ℕ) := {x | ∃ u, (g (idx u) + 1) :: u <:+ x}

/-- The sequences with no forbidden step. -/
def U (g : ℕ → ℕ) : Set (List ℕ) := (W g)ᶜ

/-- The empty sequence lies in every `U g`. -/
theorem nil_mem_U (g : ℕ → ℕ) : [] ∈ U g := by
  rintro ⟨u, hu⟩
  exact List.cons_ne_nil _ _ (List.suffix_nil.mp hu)

/-- `W g` is a union of cones. -/
theorem W_eq_iUnion (g : ℕ → ℕ) : W g = ⋃ u, cone ((g (idx u) + 1) :: u) := by
  ext x
  simp [W, cone]

/-- `W g` is closed under extension. -/
theorem mem_W_of_suffix {g : ℕ → ℕ} {y x : List ℕ} (hy : y ∈ W g) (h : y <:+ x) : x ∈ W g := by
  obtain ⟨u, hu⟩ := hy
  exact ⟨u, hu.trans h⟩

/-- `U g` is closed under initial segments. -/
theorem mem_U_of_suffix {g : ℕ → ℕ} {y x : List ℕ} (hx : x ∈ U g) (h : y <:+ x) : y ∈ U g :=
  fun hy ↦ hx (mem_W_of_suffix hy h)

/-- From a sequence in `U g`, the step `g (idx t) + 1` leaves `U g` (Dow's Lemma 3.1(b)). -/
theorem cons_not_mem_U (g : ℕ → ℕ) (t : List ℕ) : (g (idx t) + 1) :: t ∉ U g :=
  fun h ↦ h ⟨t, List.suffix_refl _⟩

/-- Property (c) of Dow's Lemma 3.1, strengthened: below index `g (idx (t⌢j))`, the cone over
`t⌢j` stays in `U g` unless `j` is the forbidden step at `t`. -/
theorem mem_U_of_idx_lt {g : ℕ → ℕ} (hg : Monotone g) {t y : List ℕ} {j : ℕ} (ht : t ∈ U g)
    (hj : j ≠ g (idx t) + 1) (hy : j :: t <:+ y) (hlt : idx y < g (idx (j :: t))) : y ∈ U g := by
  rintro ⟨u, hu⟩
  rcases List.suffix_or_suffix_of_suffix hu hy with h | h
  · rcases List.suffix_cons_iff.mp h with h | h
    · obtain ⟨h1, rfl⟩ := List.cons.inj h
      exact hj h1.symm
    · exact ht ⟨u, h⟩
  · rcases List.suffix_cons_iff.mp h with h | h
    · obtain ⟨h1, rfl⟩ := List.cons.inj h
      exact hj h1
    · have h1 := hg (idx_le_of_suffix h)
      have h2 := idx_le_of_suffix hu
      have h3 := lt_idx_cons (g (idx u) + 1) u
      omega

/-- The set of initial segments of members of `S`. -/
def down (S : Set (List ℕ)) : Set (List ℕ) := {u | ∃ x ∈ S, u <:+ x}

/-- Every set is contained in its set of initial segments. -/
theorem subset_down (S : Set (List ℕ)) : S ⊆ down S := fun x hx ↦ ⟨x, hx, List.suffix_refl _⟩

/-- Initial segments of a finite set form a finite set. -/
theorem down_finite {S : Set (List ℕ)} (hS : S.Finite) : (down S).Finite := by
  have : down S = ⋃ x ∈ S, {u | u <:+ x} := by ext u; simp [down]
  rw [this]
  exact hS.biUnion fun x _ ↦ finite_suffixes x

end TopologyByExample.OpenProblems.Solutions.TbeOp1292

end
end _Consolidated_012

-- Source: TbeOp1298/Intersection.lean
section _Consolidated_013

/-!
# Intersections of closed sets in complementary topologies

This is the descending-intersection argument of Tkachenko, Tkachuk, Wilson and Yaschenko,
*No submaximal topology on a countable set is T₁-complementary*, Lemma 3.5.
An infinite discrete subset of a diagonal sequence would give a proper infinite set closed
in both topologies. Keeping one point out of the diagonal lets the argument apply to all
decreasing sequences of infinite closed sets, including sequences beginning with the whole space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

open Set Topology
namespace TopologyByExample.OpenProblems.Solutions.TbeOp1298.Intersection

private lemma misses_stage {X : Type*} {F : ℕ → Set X} (hd : Antitone F) (s : Set X)
    (hs : s.Finite) (h : ∀ x ∈ s, x ∉ ⋂ n, F n) : ∃ n, Disjoint s (F n) := by
  classical
  induction s, hs using Set.Finite.induction_on with
  | empty => exact ⟨0, by simp⟩
  | @insert a s ha hs ih =>
    obtain ⟨m, hm⟩ := ih (fun x hx ↦ h x (mem_insert_of_mem _ hx))
    obtain ⟨n, hn⟩ := not_forall.mp (fun hall ↦ h a (mem_insert _ _) (mem_iInter.mpr hall))
    refine ⟨max m n, disjoint_left.mpr ?_⟩
    intro x hx hxF
    rcases mem_insert_iff.mp hx with rfl | hx
    · exact hn (hd (le_max_right _ _) hxF)
    · exact disjoint_left.mp hm hx (hd (le_max_left _ _) hxF)

/-- Decreasing infinite closed sets have infinite intersection in a putative complement. -/
public theorem infinite_inter {X : Type} [t : TopologicalSpace X] [T2Space X]
    (mu : TopologicalSpace X) (hmu : @T1Space X mu)
    (discClosed : letI := t; ∀ D : Set X, DiscreteTopology D → IsClosed D)
    (common : ∀ D : Set X, @IsClosed X t D → @IsClosed X mu D → D = univ ∨ D.Finite)
    (F : ℕ → Set X) (hd : Antitone F) (hc : ∀ n, @IsClosed X mu (F n))
    (hi : ∀ n, (F n).Infinite) : (⋂ n, F n).Infinite := by
  classical
  let : TopologicalSpace X := t
  intro hfin
  let K := ⋂ n, F n
  obtain ⟨z, _, hz⟩ := ((hi 0).sdiff hfin).nonempty
  have hex (n : ℕ) := ((hi n).sdiff (hfin.insert z)).nonempty
  choose a ha using hex
  have haF (n : ℕ) : a n ∈ F n := (ha n).1
  have haK (n : ℕ) : a n ∉ K := fun h ↦ (ha n).2 (mem_insert_of_mem _ h)
  have haz (n : ℕ) : a n ≠ z := fun e ↦ (ha n).2 (mem_insert_iff.mpr (Or.inl e))
  have hr : (range a).Infinite := by
    intro hs
    obtain ⟨n, hn⟩ := misses_stage hd _ hs (by rintro x ⟨i, rfl⟩; exact haK i)
    exact disjoint_left.mp hn (mem_range_self n) (haF n)
  let : Infinite (range a) := hr.to_subtype
  obtain ⟨s, hsi, hsd⟩ := exists_infinite_discreteTopology (range a)
  let D : Set X := Subtype.val '' s
  have hD : D.Infinite := hsi.image Subtype.val_injective.injOn
  have hdD : DiscreteTopology D := isDiscrete_iff_discreteTopology.mp
    ((isDiscrete_iff_discreteTopology.mpr hsd).image IsInducing.subtypeVal)
  have hDR : D ⊆ range a := by rintro x ⟨v, _, rfl⟩; exact v.property
  have heq : K ∪ D = ⋂ n, (F n ∪ D ∩ (a '' Iio n)) := by
    ext x
    constructor
    · rintro (hx | hx)
      · exact mem_iInter.mpr fun n ↦ Or.inl (mem_iInter.mp hx n)
      · obtain ⟨i, rfl⟩ := hDR hx
        refine mem_iInter.mpr fun n ↦ ?_
        by_cases h : n ≤ i
        · exact Or.inl (hd h (haF i))
        · exact Or.inr ⟨hx, i, lt_of_not_ge h, rfl⟩
    · intro hx
      by_cases h : x ∈ D
      · exact Or.inr h
      · exact Or.inl (mem_iInter.mpr fun n ↦ (mem_iInter.mp hx n).resolve_right (fun h' ↦ h h'.1))
  have hclosed : @IsClosed X mu (K ∪ D) := by
    let : TopologicalSpace X := mu
    rw [heq]
    exact isClosed_iInter fun n ↦ (hc n).union
      (((finite_Iio n).image a).subset inter_subset_right).isClosed
  rcases common _ (hfin.isClosed.union (discClosed D hdD)) hclosed with hall | hf
  · have hz' : z ∈ K ∪ D := hall ▸ mem_univ _
    rcases hz' with hk | hd'
    · exact hz hk
    · obtain ⟨i, hi⟩ := hDR hd'
      exact haz i hi
  · exact hD (hf.subset subset_union_right)
end TopologyByExample.OpenProblems.Solutions.TbeOp1298.Intersection

end _Consolidated_013

-- Source: TbeOp1298/Minimal.lean
section _Consolidated_014

/-!
# Minimal infinite closed sets in complementary topologies

A nonempty family of subsets of a countable set closed under decreasing countable
intersections has an inclusion-minimal member. For complementary topologies,
a minimal infinite closed set for one topology is discrete for the other.
Following Section 3 of Tkachenko, Tkachuk, Wilson and Yaschenko,
*No submaximal topology on a countable set is T₁-complementary*,
these facts exclude a complement on a suitable crowded Hausdorff space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter Topology Function
namespace TopologyByExample.OpenProblems.Solutions.TbeOp1298.Minimal

/-- A nonempty family of subsets of a countable set, closed under decreasing
countable intersections, has an inclusion-minimal member. -/
theorem exists_minimal {X : Type*} [Countable X] [Nonempty X] {P : Set X → Prop}
    (start : ∃ F, P F)
    (limits : ∀ E : ℕ → Set X, Antitone E → (∀ n, P (E n)) → P (⋂ n, E n)) :
    ∃ F, P F ∧ ∀ A ⊆ F, P A → F ⊆ A := by
  classical
  obtain ⟨e, he⟩ := exists_surjective_nat X
  obtain ⟨A, hA⟩ := start
  let next (n : ℕ) (a : Set X) := if h : ∃ b ⊆ a, P b ∧ e n ∉ b then h.choose else a
  have hn (n : ℕ) (a : Set X) (ha : P a) : next n a ⊆ a ∧ P (next n a) := by
    dsimp only [next]
    split
    next h => exact ⟨h.choose_spec.1, h.choose_spec.2.1⟩
    next _ => exact ⟨Subset.rfl, ha⟩
  let E : ℕ → Set X := Nat.rec A next
  have hE : ∀ n, P (E n) := by
    intro n
    induction n with
    | zero => exact hA
    | succ n ih => exact (hn n (E n) ih).2
  have hd : Antitone E := antitone_nat_of_succ_le fun n => (hn n (E n) (hE n)).1
  refine ⟨⋂ n, E n, limits E hd hE, ?_⟩
  intro B hB hPB x hx
  obtain ⟨n, rfl⟩ := he x
  by_contra hb
  have can : ∃ b ⊆ E n, P b ∧ e n ∉ b :=
    ⟨B, hB.trans (iInter_subset E n), hPB, hb⟩
  have hmem : e n ∈ next n (E n) := mem_iInter.mp hx (n+1)
  simp only [next, dite_eq_left can] at hmem
  exact can.choose_spec.2.2 hmem

/-- The meet being discrete separates a point by one neighborhood in each topology. -/
private theorem transversal {X : Type*} [t : TopologicalSpace X] (mu : TopologicalSpace X)
    (hd : @DiscreteTopology X (t ⊓ mu)) (x : X) :
    ∃ U V : Set X, @IsOpen X t U ∧ @IsOpen X mu V ∧ x ∈ U ∧ x ∈ V ∧ U ∩ V ⊆ {x} := by
  let : TopologicalSpace X := t
  have h : ({x} : Set X) ∈ @nhds X (t ⊓ mu) x := @mem_nhds_discrete X (t ⊓ mu) hd _ _ |>.mpr rfl
  rw [@nhds_inf X t mu x] at h
  obtain ⟨A, hA, B, hB, hsub⟩ := mem_inf_iff_superset.mp h
  obtain ⟨U, hUA, hoU, hxU⟩ := mem_nhds_iff.mp hA
  obtain ⟨V, hVB, hoV, hxV⟩ := @mem_nhds_iff X mu x B |>.mp hB
  exact ⟨U, V, hoU, hoV, hxU, hxV, (inter_subset_inter hUA hVB).trans hsub⟩

/-- A minimal infinite closed set in one topology is discrete in a transverse T₁ topology. -/
theorem minimal_discrete {X : Type*} [t : TopologicalSpace X] [T1Space X] (mu : TopologicalSpace X)
    (hd : @DiscreteTopology X (t ⊓ mu)) {F : Set X} (hc : @IsClosed X mu F)
    (hmin : ∀ A ⊆ F, @IsClosed X mu A → A.Infinite → F ⊆ A) :
    @DiscreteTopology F (@instTopologicalSpaceSubtype X _ t) := by
  let : TopologicalSpace X := t
  classical
  apply isDiscrete_iff_discreteTopology.mp
  apply isDiscrete_iff_forall_mem_exists_isOpen.mpr
  intro x hx
  obtain ⟨U, V, hoU, hoV, hxU, hxV, hsep⟩ := transversal (t := t) mu hd x
  have small : (F \ V).Finite := by
    by_contra hs
    have hcl : @IsClosed X mu (F \ V) := by
      let : TopologicalSpace X := mu
      exact hc.sdiff hoV
    exact (hmin (F \ V) sdiff_subset hcl hs hx).2 hxV
  refine ⟨U \ (F \ V), hoU.sdiff small.isClosed, ?_⟩
  apply Subset.antisymm
  · rintro y ⟨⟨hyU, hy⟩, hyF⟩
    exact hsep ⟨hyU, by_contra fun hv => hy ⟨hyF, hv⟩⟩
  · exact singleton_subset_iff.mpr ⟨⟨hxU, fun h => h.2 hxV⟩, hx⟩

/-- An infinite countable crowded Hausdorff space in which discrete subsets are closed has
no T₁-complement, provided decreasing sequences of infinite closed sets of a putative
complement have infinite intersection. -/
theorem no_complement {X : Type} [t : TopologicalSpace X] [T1Space X] [Infinite X] [Countable X]
    (crowd : ∀ x : X, ¬ IsOpen ({x} : Set X))
    (discClosed : ∀ D : Set X, DiscreteTopology D → IsClosed D)
    (mu : TopologicalSpace X) (hd : @DiscreteTopology X (t ⊓ mu))
    (common : ∀ D : Set X, @IsClosed X t D → @IsClosed X mu D → D = univ ∨ D.Finite)
    (limits : ∀ E : ℕ → Set X, Antitone E → (∀ n, @IsClosed X mu (E n)) →
      (∀ n, (E n).Infinite) → (⋂ n, E n).Infinite) : False := by
  let : TopologicalSpace X := t
  classical
  obtain ⟨F, ⟨hc, hi⟩, hm⟩ := exists_minimal
    (P := fun A : Set X => @IsClosed X mu A ∧ A.Infinite)
    ⟨univ, @isClosed_univ X mu, infinite_univ⟩ (fun E hE he =>
      ⟨by let : TopologicalSpace X := mu; exact isClosed_iInter fun n => (he n).1,
        limits E hE (fun n => (he n).1) (fun n => (he n).2)⟩)
  have hD := minimal_discrete (t := t) mu hd hc fun A hA hAC hAI => hm A hA ⟨hAC, hAI⟩
  obtain rfl := (common F (discClosed F hD) hc).resolve_right hi
  obtain ⟨x⟩ := (inferInstance : Nonempty X)
  obtain ⟨U, hU, hx⟩ := isDiscrete_iff_forall_mem_exists_isOpen.mp
    (isDiscrete_iff_discreteTopology.mpr hD) x (mem_univ x)
  rw [inter_univ] at hx
  exact crowd x (hx ▸ hU)

/-- The closed-set form of the common-open-sets condition for a T₁-complement. -/
theorem common_closed {X : Type*} (t mu : TopologicalSpace X)
    (common : ∀ U : Set X, (@IsOpen X t U ∧ @IsOpen X mu U) ↔ (U = ∅ ∨ Uᶜ.Finite))
    (D : Set X) (ht : @IsClosed X t D) (hm : @IsClosed X mu D) :
    D = univ ∨ D.Finite := by
  simpa using (common Dᶜ).mp ⟨ht.isOpen_compl, hm.isOpen_compl⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp1298.Minimal

end
end _Consolidated_014

-- Source: TbeOp1328/Example.lean
section _Consolidated_015

/-!
# Two closed convex sets in `ℝ³` whose sum admits no continuous splitting

Write points of `Fin 3 → ℝ` as `(v₀, v₁, v₂)`. Let `D₀` be the parabolic region
`v₀ + v₁² ≤ 1`, `v₁ ≥ 0` in the plane `v₂ = 0`, and `D₁` the region `v₀ + v₁² ≤ 1`, `v₁ ≤ 0`
in the plane `v₂ = 1`. Let `A` be the closed convex hull of `D₀ ∪ D₁` and `B` the vertical
unit segment over the origin; both are closed and convex.

For `s > 0` the closed half-spaces `v₀ + 2 s v₁ + s² v₂ ≤ 1 + s²` and `v₂ ≥ 0` contain
`D₀ ∪ D₁`, hence `A`, and the only points of their intersection over `(1 - s², s)` have
height `0`. Symmetrically, for `s < 0` every point of `A` over `(1 - s², s)` has height `1`.
If `a : A + B → A` were continuous with `c - a(c) ∈ B`, then at the points
`(1 - s², s, 1)` of `A + B` the third coordinate of `a` would be `0` for `s > 0` and `1` for
`s < 0`, which contradicts continuity at `(1, 0, 1)`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1328

/-- The parabolic region with `v₁ ≥ 0` in the plane at height `0`. -/
def D0 : Set (Fin 3 → ℝ) := {v | v 0 + v 1 ^ 2 ≤ 1 ∧ 0 ≤ v 1 ∧ v 2 = 0}

/-- The parabolic region with `v₁ ≤ 0` in the plane at height `1`. -/
def D1 : Set (Fin 3 → ℝ) := {v | v 0 + v 1 ^ 2 ≤ 1 ∧ v 1 ≤ 0 ∧ v 2 = 1}

/-- The first summand: the closed convex hull of the two parabolic regions. -/
def setA : Set (Fin 3 → ℝ) := closedConvexHull ℝ (D0 ∪ D1)

/-- The second summand: the vertical unit segment over the origin. -/
def setB : Set (Fin 3 → ℝ) := {v | v 0 = 0 ∧ v 1 = 0 ∧ 0 ≤ v 2 ∧ v 2 ≤ 1}

/-- The Minkowski sum of `setA` and `setB`. -/
def setC : Set (Fin 3 → ℝ) := {z | ∃ x ∈ setA, ∃ y ∈ setB, z = x + y}

/-- `setA` is closed. -/
theorem isClosed_setA : IsClosed setA := isClosed_closedConvexHull

/-- `setA` is convex. -/
theorem convex_setA : Convex ℝ setA := convex_closedConvexHull

/-- A closed half-space of `Fin 3 → ℝ`. -/
def halfSpace (α₀ α₁ α₂ M : ℝ) : Set (Fin 3 → ℝ) := {v | α₀ * v 0 + α₁ * v 1 + α₂ * v 2 ≤ M}

/-- Closed half-spaces are closed. -/
lemma isClosed_halfSpace (α₀ α₁ α₂ M : ℝ) : IsClosed (halfSpace α₀ α₁ α₂ M) :=
  isClosed_le (f := fun v : Fin 3 → ℝ => α₀ * v 0 + α₁ * v 1 + α₂ * v 2) (by fun_prop)
    continuous_const

/-- Closed half-spaces are convex. -/
lemma convex_halfSpace (α₀ α₁ α₂ M : ℝ) : Convex ℝ (halfSpace α₀ α₁ α₂ M) := by
  intro x hx y hy a b ha hb hab
  simp only [halfSpace, Set.mem_ofPred_eq, Pi.add_apply, Pi.smul_apply, smul_eq_mul] at hx hy ⊢
  have h1 := mul_le_mul_of_nonneg_left hx ha
  have h2 := mul_le_mul_of_nonneg_left hy hb
  have hM : M = a * M + b * M := by rw [← add_mul, hab, one_mul]
  calc _ = a * (α₀ * x 0 + α₁ * x 1 + α₂ * x 2) + b * (α₀ * y 0 + α₁ * y 1 + α₂ * y 2) := by ring
    _ ≤ M := by linarith

/-- `setB` is closed. -/
theorem isClosed_setB : IsClosed setB := by
  have : setB = halfSpace 1 0 0 0 ∩ halfSpace (-1) 0 0 0 ∩ halfSpace 0 1 0 0 ∩
      halfSpace 0 (-1) 0 0 ∩ halfSpace 0 0 (-1) 0 ∩ halfSpace 0 0 1 1 := by
    ext v; simp only [setB, halfSpace, Set.mem_inter_iff, Set.mem_ofPred_eq]
    constructor
    · rintro ⟨h0, h1, h2, h3⟩; simp [h0, h1]; constructor <;> linarith
    · intro h; simp at h; refine ⟨?_, ?_, ?_, ?_⟩ <;> linarith
  rw [this]
  exact (((((isClosed_halfSpace _ _ _ _).inter (isClosed_halfSpace _ _ _ _)).inter
    (isClosed_halfSpace _ _ _ _)).inter (isClosed_halfSpace _ _ _ _)).inter
    (isClosed_halfSpace _ _ _ _)).inter (isClosed_halfSpace _ _ _ _)

/-- `setB` is convex. -/
theorem convex_setB : Convex ℝ setB := by
  intro x ⟨hx0, hx1, hx2, hx3⟩ y ⟨hy0, hy1, hy2, hy3⟩ a b ha hb hab
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [hx0, hx1, hy0, hy1] <;> nlinarith

/-- Face lemma, upper side: a point of `setA` over `(1 - s², s)` with `s > 0` has height `0`. -/
theorem height_eq_zero {s : ℝ} (hs : 0 < s) {x : Fin 3 → ℝ} (hx : x ∈ setA)
    (h0 : x 0 = 1 - s ^ 2) (h1 : x 1 = s) : x 2 = 0 := by
  have hsub : D0 ∪ D1 ⊆ halfSpace 1 (2 * s) (s ^ 2) (1 + s ^ 2) ∩ halfSpace 0 0 (-1) 0 := by
    rintro v (⟨v0, v1, v2⟩ | ⟨v0, v1, v2⟩) <;>
      simp only [halfSpace, Set.mem_inter_iff, Set.mem_ofPred_eq, v2] <;> constructor
    · nlinarith [sq_nonneg (v 1 - s)]
    · norm_num
    · nlinarith [sq_nonneg (v 1), mul_nonpos_of_nonneg_of_nonpos hs.le v1]
    · norm_num
  obtain ⟨hA, hB⟩ := closedConvexHull_min hsub
    ((convex_halfSpace _ _ _ _).inter (convex_halfSpace _ _ _ _))
    ((isClosed_halfSpace _ _ _ _).inter (isClosed_halfSpace _ _ _ _)) hx
  simp only [halfSpace, Set.mem_ofPred_eq, h0, h1] at hA hB
  have : s ^ 2 * x 2 ≤ 0 := by nlinarith
  have hs2 : 0 < s ^ 2 := by positivity
  have : x 2 ≤ 0 := by nlinarith
  linarith

/-- Face lemma, lower side: a point of `setA` over `(1 - s², s)` with `s < 0` has height `1`. -/
theorem height_eq_one {s : ℝ} (hs : s < 0) {x : Fin 3 → ℝ} (hx : x ∈ setA)
    (h0 : x 0 = 1 - s ^ 2) (h1 : x 1 = s) : x 2 = 1 := by
  have hsub : D0 ∪ D1 ⊆ halfSpace 1 (2 * s) (-s ^ 2) 1 ∩ halfSpace 0 0 1 1 := by
    rintro v (⟨v0, v1, v2⟩ | ⟨v0, v1, v2⟩) <;>
      simp only [halfSpace, Set.mem_inter_iff, Set.mem_ofPred_eq, v2] <;> constructor
    · nlinarith [sq_nonneg (v 1), mul_nonpos_of_nonpos_of_nonneg hs.le v1]
    · norm_num
    · nlinarith [sq_nonneg (v 1 - s)]
    · norm_num
  obtain ⟨hA, hB⟩ := closedConvexHull_min hsub
    ((convex_halfSpace _ _ _ _).inter (convex_halfSpace _ _ _ _))
    ((isClosed_halfSpace _ _ _ _).inter (isClosed_halfSpace _ _ _ _)) hx
  simp only [halfSpace, Set.mem_ofPred_eq, h0, h1] at hA hB
  have : s ^ 2 * (1 - x 2) ≤ 0 := by nlinarith
  have hs2 : 0 < s ^ 2 := by nlinarith
  have : 1 - x 2 ≤ 0 := by nlinarith
  linarith

/-- The point of height `h` over the parabola at parameter `s`. -/
def pt (s h : ℝ) : Fin 3 → ℝ := ![1 - s ^ 2, s, h]

/-- For `s ≥ 0`, `pt s 1 = pt s 0 + (0, 0, 1)` lies in the sum. -/
lemma pt_mem_C_of_nonneg {s : ℝ} (hs : 0 ≤ s) : pt s 1 ∈ setC := by
  refine ⟨pt s 0, subset_closedConvexHull (Or.inl ?_), ![0, 0, 1], by simp [setB], ?_⟩
  · refine ⟨?_, ?_, ?_⟩ <;> simp [pt, hs]
  · ext i; fin_cases i <;> simp [pt]

/-- For `s ≤ 0`, `pt s 1 = pt s 1 + 0` lies in the sum. -/
lemma pt_mem_C_of_nonpos {s : ℝ} (hs : s ≤ 0) : pt s 1 ∈ setC := by
  refine ⟨pt s 1, subset_closedConvexHull (Or.inr ?_), 0, by simp [setB], by simp⟩
  refine ⟨?_, ?_, ?_⟩ <;> simp [pt, hs]

/-- The curve `s ↦ pt s 1` is continuous. -/
lemma continuous_pt : Continuous fun s => pt s 1 := by
  unfold pt; fun_prop

/-- Core lemma: no continuous `a : setC → setA` has `c - a c ∈ setB` for every `c`. -/
theorem not_exists_continuous :
    ¬ ∃ a : setC → setA, Continuous a ∧ ∀ c : setC, c.val - (a c).val ∈ setB := by
  rintro ⟨a, ha, hab⟩
  -- horizontal coordinates of `a c` agree with those of `c`
  have hor : ∀ c : setC, (a c).val 0 = c.val 0 ∧ (a c).val 1 = c.val 1 := by
    intro c; obtain ⟨h0, h1, -⟩ := hab c
    simp only [Pi.sub_apply] at h0 h1; constructor <;> linarith
  set c0 : setC := ⟨pt 0 1, pt_mem_C_of_nonneg le_rfl⟩
  have F : Continuous fun c : setC => (a c).val 2 :=
    (continuous_apply 2).comp (continuous_subtypeVal.comp ha)
  have hu : Tendsto (fun n : ℕ => 1 / ((n : ℝ) + 1)) atTop (𝓝 0) :=
    tendsto_one_div_add_atTop_nhds_zero_nat
  have hpos : ∀ n : ℕ, 0 < 1 / ((n : ℝ) + 1) := fun n => by positivity
  let up : ℕ → setC := fun n => ⟨pt (1 / ((n : ℝ) + 1)) 1, pt_mem_C_of_nonneg (hpos n).le⟩
  let dn : ℕ → setC := fun n => ⟨pt (-(1 / ((n : ℝ) + 1))) 1,
    pt_mem_C_of_nonpos (by linarith [hpos n])⟩
  have tup : Tendsto up atTop (𝓝 c0) := by
    rw [tendsto_subtype_rng]
    exact (continuous_pt.tendsto 0).comp hu
  have tdn : Tendsto dn atTop (𝓝 c0) := by
    rw [tendsto_subtype_rng]
    have hu' : Tendsto (fun n : ℕ => -(1 / ((n : ℝ) + 1))) atTop (𝓝 0) := by
      simpa using hu.neg
    exact (continuous_pt.tendsto 0).comp hu'
  have vup : ∀ n, (a (up n)).val 2 = 0 := fun n =>
    height_eq_zero (hpos n) (a (up n)).property (by rw [(hor (up n)).1]; simp [up, pt])
      (by rw [(hor (up n)).2]; simp [up, pt])
  have vdn : ∀ n, (a (dn n)).val 2 = 1 := fun n =>
    height_eq_one (s := -(1 / ((n : ℝ) + 1))) (by linarith [hpos n]) (a (dn n)).property
      (by rw [(hor (dn n)).1]; simp [dn, pt]) (by rw [(hor (dn n)).2]; simp [dn, pt])
  have e1 : (a c0).val 2 = 0 :=
    tendsto_nhds_unique ((F.tendsto c0).comp tup) (by simp [Function.comp_def, vup])
  have e2 : (a c0).val 2 = 1 :=
    tendsto_nhds_unique ((F.tendsto c0).comp tdn) (by simp [Function.comp_def, vdn])
  linarith

end TopologyByExample.OpenProblems.Solutions.TbeOp1328

end
end _Consolidated_015

-- Source: TbeOp1348/CantorMap.lean
section _Consolidated_016

/-!
# A Cantor image from repeated clopen splittings

The bits record the choices along a nested sequence of clopen sets. Compactness
realizes every sequence of choices.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

public section
open Set Topology Function

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1348
private abbrev Cell (K : Type*) [TopologicalSpace K] := {s : Set K // IsClopen s ∧ s.Infinite}

variable {K : Type*} [TopologicalSpace K]

/-- A compact space in which each infinite clopen set splits into two infinite clopen
sets admits a continuous surjection onto the Cantor space, provided it is infinite. -/
theorem cantorImage_of_split [CompactSpace K] [Infinite K]
    (hsplit : ∀ s : Set K, IsClopen s → s.Infinite →
      ∃ a : Set K, IsClopen a ∧ a ⊆ s ∧ a.Infinite ∧ (s \ a).Infinite) :
    ∃ f : K → ℕ → Bool, Continuous f ∧ Surjective f := by
  classical
  choose a ha haS hainf hdiff using fun s : Cell K ↦ hsplit s.val s.property.1 s.property.2
  let L (s : Cell K) : Cell K := ⟨a s, ha s, hainf s⟩
  let R (s : Cell K) : Cell K := ⟨s.val \ a s, s.property.1.diff (ha s), hdiff s⟩
  let root : Cell K := ⟨univ, isClopen_univ, infinite_univ⟩
  let code : ℕ → Cell K → K → Bool := Nat.rec
    (fun s x ↦ if x ∈ a s then true else false)
    (fun _ prev s x ↦ if x ∈ a s then prev (L s) x else prev (R s) x)
  have cont (n : ℕ) (s : Cell K) : Continuous (code n s) := by
    induction n generalizing s with
    | zero =>
      apply continuous_if
      · simp [(ha s).frontier_eq]
      · exact continuous_const.continuousOn
      · exact continuous_const.continuousOn
    | succ n ih =>
      apply continuous_if
      · simp [(ha s).frontier_eq]
      · exact (ih (L s)).continuousOn
      · exact (ih (R s)).continuousOn
  refine ⟨fun x n ↦ code n root x, continuous_pi fun n ↦ cont n root, ?_⟩
  intro b
  let p : ℕ → Cell K := Nat.rec root (fun n s ↦ if b n = true then L s else R s)
  have dec (n : ℕ) : (p (n+1)).val ⊆ (p n).val := by
    by_cases h : b n = true
    · simpa [p, h, L] using haS (p n)
    · simp [p, h, R]
  obtain ⟨x, hx⟩ := IsCompact.nonempty_iInter_of_sequence_nonempty_isCompact_isClosed
    (fun n ↦ (p n).val) dec (fun n ↦ (p n).property.2.nonempty)
    (p 0).property.1.isClosed.isCompact (fun n ↦ (p n).property.1.isClosed)
  have memp := mem_iInter.mp hx
  have side (n : ℕ) : x ∈ a (p n) ↔ b n = true := by
    have hh := memp (n+1)
    by_cases hb : b n = true
    · simpa [hb] using (show x ∈ a (p n) by simpa [p, hb, L] using hh)
    · have hnot : x ∉ a (p n) := (show x ∈ (p n).val \ a (p n) by
          simpa [p, hb, R] using hh).2
      simp [hnot, hb]
  have bit (k n : ℕ) : code k (p n) x = b (n+k) := by
    induction k generalizing n with
    | zero => cases hb : b n <;> simp [code, side, hb]
    | succ k ih =>
      have hh := ih (n+1)
      rw [show n + 1 + k = n + (k + 1) by omega] at hh
      by_cases hb : b n = true <;> simpa [code, p, side, hb] using hh
  exact ⟨x, funext fun n ↦ by simpa [p] using bit n 0⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp1348

end
end _Consolidated_016

-- Source: TbeOp1443/Rank.lean
section _Consolidated_017

/-!
# Cantor–Bendixson derivatives and thin families of sets

* `mem_iteratedDerivedSet_iff`: a point lies in the `α`-th iterated derived set of `K` (Mathlib's
  `iteratedDerivedSet`) iff it lies in `K` and accumulates at every earlier iterated derived set.
* `CtblOrd α`: the ordinal `α` has only countably many predecessors.
* `IsThin 𝒦`: some countable ordinal kills every member of the family `𝒦`.

The facts proved are: thin families are closed under countable unions (`isThin_iUnion`); a family
is thin when removing ever smaller closed neighbourhoods of a point makes it thin
(`isThin_of_forall_diff`); a family of subsets of a countable compact set is thin
(`isThin_of_subset_compact`); and the compact subsets of any ball of `ℚ` do not form a thin
family (`not_isThin_compacts_ball`).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1443

section CB

variable {X : Type} [TopologicalSpace X]

/-- A point lies in the `α`-th iterated derived set of `K` iff it lies in `K` and is an
accumulation point of every earlier iterated derived set. -/
theorem mem_iteratedDerivedSet_iff {K : Set X} {α : Ordinal.{0}} {x : X} :
    x ∈ iteratedDerivedSet K α ↔ x ∈ K ∧ ∀ β < α, AccPt x (𝓟 (iteratedDerivedSet K β)) := by
  induction α using Ordinal.limitRecOn with
  | zero => simp
  | add_one a ih =>
    rw [iteratedDerivedSet_succ, relDerivedSet_apply, mem_inter_iff, ih, mem_derivedSet]
    have ha : a < a + 1 := Order.lt_add_one_iff.2 le_rfl
    constructor
    · rintro ⟨hacc, hK, hlt⟩
      refine ⟨hK, fun β hβ ↦ ?_⟩
      rcases (Order.lt_add_one_iff.1 hβ).lt_or_eq with h | rfl
      · exact hlt β h
      · exact hacc
    · rintro ⟨hK, h⟩
      exact ⟨h a ha, hK, fun β hβ ↦ h β (hβ.trans ha)⟩
  | limit a ha ih =>
    rw [iteratedDerivedSet_limit ha]
    simp only [mem_iInter₂]
    constructor
    · intro h
      have h0 : x ∈ iteratedDerivedSet K 0 := h 0 (Ordinal.bot_eq_zero ▸ ha.bot_lt)
      refine ⟨by simpa using h0, fun β hβ ↦ ?_⟩
      have hs : β + 1 < a := Order.succ_eq_add_one β ▸ ha.succ_lt hβ
      exact ((ih (β + 1) hs).1 (h _ hs)).2 β (Order.lt_add_one_iff.2 le_rfl)
    · rintro ⟨hK, h⟩ b hb
      exact (ih b hb).2 ⟨hK, fun β hβ ↦ h β (hβ.trans hb)⟩

/-- Every iterated derived set of `K` is contained in `K`. -/
theorem iteratedDerivedSet_subset_self (K : Set X) (α : Ordinal.{0}) :
    iteratedDerivedSet K α ⊆ K :=
  fun _ hx ↦ (mem_iteratedDerivedSet_iff.1 hx).1

/-- Derivatives are local: inside an open set `O`, the derivatives of `K` and of `K ∩ O` agree. -/
theorem iteratedDerivedSet_inter_subset {K O : Set X} (hO : IsOpen O) (α : Ordinal.{0}) :
    iteratedDerivedSet K α ∩ O ⊆ iteratedDerivedSet (K ∩ O) α := by
  induction α using WellFoundedLT.induction with
  | _ α ih =>
    rintro x ⟨hx, hxO⟩
    rw [mem_iteratedDerivedSet_iff] at hx ⊢
    refine ⟨⟨hx.1, hxO⟩, fun β hβ ↦ ?_⟩
    have h1 := hx.2 β hβ
    rw [accPt_iff_nhds] at h1 ⊢
    intro U hU
    obtain ⟨y, ⟨⟨hyU, hyO⟩, hyC⟩, hyx⟩ := h1 (U ∩ O) (inter_mem hU (hO.mem_nhds hxO))
    exact ⟨y, ⟨hyU, ih β hβ ⟨hyC, hyO⟩⟩, hyx⟩

/-- In a `T₁` space no point is an accumulation point of a subset of a singleton. -/
theorem not_accPt_of_subset_singleton [T1Space X] {A : Set X} {q x : X} (h : A ⊆ {q}) :
    ¬ AccPt x (𝓟 A) := by
  intro hx
  rw [accPt_iff_nhds] at hx
  by_cases hxq : x = q
  · obtain ⟨y, ⟨-, hy⟩, hyx⟩ := hx univ univ_mem
    exact hyx ((h hy).trans hxq.symm)
  · obtain ⟨y, ⟨hyU, hy⟩, -⟩ :=
      hx {q}ᶜ (isOpen_compl_singleton.mem_nhds (mem_compl_singleton_iff.2 hxq))
    exact hyU (h hy)

/-- If a derivative is contained in a singleton, the next derivative is empty. -/
theorem iteratedDerivedSet_succ_eq_empty [T1Space X] {K : Set X} {α : Ordinal.{0}} {q : X}
    (h : iteratedDerivedSet K α ⊆ {q}) : iteratedDerivedSet K (Order.succ α) = ∅ :=
  eq_empty_of_forall_notMem fun _ hx ↦
    not_accPt_of_subset_singleton h ((mem_iteratedDerivedSet_iff.1 hx).2 α (Order.lt_succ α))

/-- A nonempty countable compact set has a point that is not an accumulation point of it. -/
theorem exists_not_accPt_of_countable [T2Space X] {A : Set X} (hA : IsCompact A)
    (hc : A.Countable) (hne : A.Nonempty) : ∃ x ∈ A, ¬ AccPt x (𝓟 A) := by
  have : CompactSpace A := isCompact_iff_compactSpace.1 hA
  have : Countable A := hc.to_subtype
  have : Nonempty A := hne.to_subtype
  obtain ⟨a, b, hb⟩ := nonempty_interior_of_iUnion_of_closed (f := fun a : A ↦ ({a} : Set A))
    (fun _ ↦ isClosed_singleton) (by ext x; simp)
  have hba : b = a := interior_subset hb
  subst hba
  have hopen : IsOpen ({b} : Set A) := by
    have : interior ({b} : Set A) = {b} :=
      Subset.antisymm interior_subset (singleton_subset_iff.2 hb)
    rw [← this]
    exact isOpen_interior
  obtain ⟨t, ht, htb⟩ := isOpen_induced_iff.1 hopen
  refine ⟨b, b.property, fun hacc ↦ ?_⟩
  rw [accPt_iff_nhds] at hacc
  have hbt : (b : X) ∈ t := by
    have : b ∈ ((↑) : A → X) ⁻¹' t := by rw [htb]; rfl
    exact this
  obtain ⟨y, ⟨hyt, hyA⟩, hyb⟩ := hacc t (ht.mem_nhds hbt)
  have : (⟨y, hyA⟩ : A) ∈ ((↑) : A → X) ⁻¹' t := hyt
  rw [htb] at this
  exact hyb (congrArg Subtype.val this)

end CB

/-! ### Countable ordinals -/

/-- An ordinal is *countable* when it has only countably many predecessors. -/
def CtblOrd (α : Ordinal.{0}) : Prop := (Iio α).Countable

/-- Ordinals below a countable ordinal are countable. -/
theorem CtblOrd.mono {α β : Ordinal.{0}} (h : β ≤ α) (hα : CtblOrd α) : CtblOrd β :=
  Countable.mono (Iio_subset_Iio h) hα

/-- The successor of a countable ordinal is countable. -/
theorem CtblOrd.succ {α : Ordinal.{0}} (hα : CtblOrd α) : CtblOrd (Order.succ α) := by
  unfold CtblOrd
  rw [Order.Iio_succ, ← insert_Iio]
  exact Countable.insert α hα

/-- The supremum of a sequence of countable ordinals is countable. -/
theorem ctblOrd_iSup {f : ℕ → Ordinal.{0}} (h : ∀ n, CtblOrd (f n)) : CtblOrd (⨆ n, f n) := by
  refine (countable_iUnion h).mono fun β hβ ↦ ?_
  obtain ⟨n, hn⟩ := Ordinal.lt_iSup_iff.1 (show β < ⨆ n, f n from hβ)
  exact mem_iUnion.2 ⟨n, hn⟩

/-- There are uncountably many countable ordinals. -/
theorem not_countable_ctblOrd : ¬ {α : Ordinal.{0} | CtblOrd α}.Countable := by
  intro hS
  set S := {α : Ordinal.{0} | CtblOrd α} with hSdef
  have : Countable S := hS.to_subtype
  have hbdd : BddAbove S := Ordinal.bddAbove_of_small
  have h0 : (0 : Ordinal.{0}) ∈ S := by
    change (Iio (0 : Ordinal.{0})).Countable
    simp
  have hσ : sSup S ∈ S := by
    refine (hS.biUnion fun α hα ↦ hα).mono fun β hβ ↦ ?_
    obtain ⟨α, hα, hβα⟩ := (lt_csSup_iff hbdd ⟨0, h0⟩).1 (show β < sSup S from hβ)
    exact mem_biUnion hα hβα
  exact (Order.lt_succ (sSup S)).not_ge (le_csSup hbdd (CtblOrd.succ hσ))

/-- A countable compact set is killed by some countable derivative. -/
theorem exists_iteratedDerivedSet_eq_empty {X : Type} [TopologicalSpace X] [T2Space X] {K : Set X}
    (hK : IsCompact K) (hc : K.Countable) : ∃ α, CtblOrd α ∧ iteratedDerivedSet K α = ∅ := by
  by_contra! h
  have hpt : ∀ α, CtblOrd α →
      ∃ x ∈ iteratedDerivedSet K α, x ∉ iteratedDerivedSet K (Order.succ α) := by
    intro α hα
    obtain ⟨x, hx, hna⟩ := exists_not_accPt_of_countable
      (hK.of_isClosed_subset (isClosed_iteratedDerivedSet hK.isClosed α)
        (iteratedDerivedSet_subset_self K α))
      (hc.mono (iteratedDerivedSet_subset_self K α)) (h α hα)
    exact ⟨x, hx, fun hx' ↦ hna ((mem_iteratedDerivedSet_iff.1 hx').2 α (Order.lt_succ α))⟩
  choose x hx hxs using hpt
  apply not_countable_ctblOrd
  have hinj : Function.Injective fun α : {α : Ordinal.{0} | CtblOrd α} ↦
      (⟨x α α.property, iteratedDerivedSet_subset_self K α (hx α α.property)⟩ : K) := by
    rintro ⟨α, hα⟩ ⟨β, hβ⟩ hxy
    have hxy' : x α hα = x β hβ := congrArg Subtype.val hxy
    by_contra hne
    have hne' : α ≠ β := fun h ↦ hne (Subtype.ext h)
    rcases lt_or_gt_of_ne hne' with hlt | hlt
    · exact hxs α hα
        (hxy' ▸ iteratedDerivedSet_antitone K (Order.succ_le_of_lt hlt) (hx β hβ))
    · exact hxs β hβ
        (hxy'.symm ▸ iteratedDerivedSet_antitone K (Order.succ_le_of_lt hlt) (hx α hα))
  have : Countable K := hc.to_subtype
  exact Set.countable_coe_iff.1 hinj.countable

/-! ### Thin families -/

section Thin

variable {X : Type} [TopologicalSpace X]

/-- A family of sets is *thin* when a single countable ordinal kills all its members. -/
def IsThin (𝒦 : Set (Set X)) : Prop := ∃ α, CtblOrd α ∧ ∀ K ∈ 𝒦, iteratedDerivedSet K α = ∅

/-- A subfamily of a thin family is thin. -/
theorem IsThin.mono {𝒦 𝒦' : Set (Set X)} (h : 𝒦 ⊆ 𝒦') (h' : IsThin 𝒦') : IsThin 𝒦 :=
  let ⟨α, hα, hK⟩ := h'
  ⟨α, hα, fun K hK' ↦ hK K (h hK')⟩

/-- A countable union of thin families is thin. -/
theorem isThin_iUnion {𝒦 : ℕ → Set (Set X)} (h : ∀ n, IsThin (𝒦 n)) : IsThin (⋃ n, 𝒦 n) := by
  choose α hα hK using h
  refine ⟨⨆ n, α n, ctblOrd_iSup hα, fun K hK' ↦ ?_⟩
  obtain ⟨n, hn⟩ := mem_iUnion.1 hK'
  exact subset_empty_iff.1 ((hK n K hn) ▸ iteratedDerivedSet_antitone K (Ordinal.le_iSup α n))

/-- If removing each of a sequence of closed sets shrinking to a point makes a family thin, the
family is thin. -/
theorem isThin_of_forall_diff [T1Space X] {𝒦 : Set (Set X)} {q : X} {V : ℕ → Set X}
    (hV : ∀ n, IsClosed (V n)) (hq : ⋂ n, V n ⊆ {q})
    (h : ∀ n, IsThin ((fun K ↦ K \ V n) '' 𝒦)) : IsThin 𝒦 := by
  choose α hα hK using h
  refine ⟨Order.succ (⨆ n, α n), (ctblOrd_iSup hα).succ, fun K hK' ↦
    iteratedDerivedSet_succ_eq_empty fun x hx ↦ hq (mem_iInter.2 fun n ↦ ?_)⟩
  by_contra hxn
  have h1 := iteratedDerivedSet_inter_subset (hV n).isOpen_compl _ ⟨hx, hxn⟩
  have h2 := iteratedDerivedSet_antitone _ (Ordinal.le_iSup α n) h1
  rw [show K ∩ (V n)ᶜ = K \ V n from rfl, hK n _ (mem_image_of_mem _ hK')] at h2
  exact h2

/-- A family of subsets of a countable compact set is thin. -/
theorem isThin_of_subset_compact [T2Space X] {𝒦 : Set (Set X)} {M : Set X} (hM : IsCompact M)
    (hc : M.Countable) (h : ∀ K ∈ 𝒦, K ⊆ M) : IsThin 𝒦 := by
  obtain ⟨α, hα, hMα⟩ := exists_iteratedDerivedSet_eq_empty hM hc
  exact ⟨α, hα, fun K hK ↦ subset_empty_iff.1 (hMα ▸ iteratedDerivedSet_mono (h K hK) α)⟩

end Thin

/-! ### Compact sets of large rank in `ℚ` -/

/-- A point together with a sequence of compact sets shrinking to it is compact. -/
theorem isCompact_insert_iUnion {X : Type*} [PseudoMetricSpace X] {p : X} {K : ℕ → Set X}
    {r : ℕ → ℝ} (hK : ∀ n, IsCompact (K n)) (hsub : ∀ n, K n ⊆ Metric.ball p (r n))
    (hr : Tendsto r atTop (𝓝 0)) : IsCompact (insert p (⋃ n, K n)) := by
  rw [isCompact_iff_ultrafilter_le_nhds]
  intro f hf
  by_cases hex : ∃ n, K n ∈ f
  · obtain ⟨n, hn⟩ := hex
    obtain ⟨x, hx, hfx⟩ := (hK n).ultrafilter_le_nhds f (le_principal_iff.2 hn)
    exact ⟨x, mem_insert_of_mem _ (mem_iUnion.2 ⟨n, hx⟩), hfx⟩
  simp only [not_exists] at hex
  refine ⟨p, mem_insert _ _, fun s hs ↦ ?_⟩
  obtain ⟨δ, hδ, hball⟩ := Metric.mem_nhds_iff.1 hs
  obtain ⟨N, hN⟩ := (Metric.tendsto_atTop.1 hr) δ hδ
  have hcompl : ∀ n, (K n)ᶜ ∈ f := fun n ↦ (Ultrafilter.compl_mem_iff_notMem).2 (hex n)
  have hfin : (⋂ n ∈ Finset.range N, (K n)ᶜ) ∈ f :=
    (Finset.range N).iInter_mem_sets.2 fun n _ ↦ hcompl n
  filter_upwards [le_principal_iff.1 hf, hfin] with x hx hxN
  apply hball
  rcases hx with rfl | hx
  · exact Metric.mem_ball_self hδ
  obtain ⟨n, hn⟩ := mem_iUnion.1 hx
  have hnN : N ≤ n := by
    by_contra hlt
    exact (mem_iInter₂.1 hxN n (Finset.mem_range.2 (not_le.1 hlt))) hn
  have := hsub n hn
  have hr' := hN n hnN
  rw [Real.dist_eq, sub_zero] at hr'
  exact Metric.ball_subset_ball ((le_abs_self _).trans hr'.le) this

/-- In `ℚ`, for every countable ordinal `α`, every point `p` is the centre of compact sets in
arbitrarily small balls around `p` whose `α`-th derivative contains `p`. -/
theorem exists_compact_mem_iteratedDerivedSet (α : Ordinal.{0}) (hα : CtblOrd α) (p ε : ℚ)
    (hε : 0 < ε) :
    ∃ K : Set ℚ, IsCompact K ∧ K ⊆ Metric.ball p ε ∧ p ∈ iteratedDerivedSet K α := by
  induction α using WellFoundedLT.induction generalizing p ε with
  | _ α ih =>
  rcases (Iio α).eq_empty_or_nonempty with h0 | hne
  · refine ⟨{p}, isCompact_singleton, singleton_subset_iff.2 (Metric.mem_ball_self ?_), ?_⟩
    · exact_mod_cast hε
    refine mem_iteratedDerivedSet_iff.2 ⟨rfl, fun β hβ ↦ ?_⟩
    exact absurd (show β ∈ Iio α from hβ) (h0 ▸ notMem_empty β)
  obtain ⟨e₀, he₀⟩ := Countable.exists_eq_range hα hne
  set e : ℕ → Ordinal.{0} := fun n ↦ e₀ n.unpair.1 with he
  have helt : ∀ n, e n < α := fun n ↦ by
    have : e n ∈ range e₀ := ⟨_, rfl⟩
    rw [← he₀] at this
    exact this
  set c : ℕ → ℚ := fun n ↦ ε / (2 * (n + 2)) with hc
  have hcpos : ∀ n, 0 < c n := fun n ↦ by positivity
  have hK := fun n ↦ ih (e n) (helt n) (hα.mono (helt n).le) (p + c n) (c n) (hcpos n)
  choose K hKc hKb hKp using hK
  have hsub : ∀ n, K n ⊆ Metric.ball p (2 * c n) := by
    intro n x hx
    have h1 := hKb n hx
    rw [Metric.mem_ball, Rat.dist_eq] at h1 ⊢
    have hc' : (0 : ℝ) < c n := by exact_mod_cast hcpos n
    push_cast at h1 ⊢
    rw [abs_lt] at h1 ⊢
    constructor <;> linarith [h1.1, h1.2]
  have hr : Tendsto (fun n : ℕ ↦ 2 * ((c n : ℚ) : ℝ)) atTop (𝓝 0) := by
    have : (fun n : ℕ ↦ 2 * ((c n : ℚ) : ℝ)) = fun n : ℕ ↦ (ε : ℝ) / ((n : ℝ) + 2) := by
      funext n
      simp only [hc]
      push_cast
      field_simp
    rw [this]
    have h2 : Tendsto (fun n : ℕ ↦ (n : ℝ) + 2) atTop atTop :=
      tendsto_atTop_add_const_right _ 2 tendsto_natCast_atTop_atTop
    simpa [div_eq_mul_inv] using h2.inv_tendsto_atTop.const_mul (ε : ℝ)
  refine ⟨insert p (⋃ n, K n), isCompact_insert_iUnion hKc hsub hr, ?_, ?_⟩
  · rintro x (rfl | hx)
    · exact Metric.mem_ball_self (by exact_mod_cast hε)
    obtain ⟨n, hn⟩ := mem_iUnion.1 hx
    refine Metric.ball_subset_ball ?_ (hsub n hn)
    have : 2 * c n ≤ ε := by
      simp only [hc]
      rw [mul_div_assoc', div_le_iff₀ (by positivity)]
      nlinarith [hε, (Nat.cast_nonneg n : (0 : ℚ) ≤ n)]
    exact_mod_cast this
  refine mem_iteratedDerivedSet_iff.2 ⟨mem_insert _ _, fun β hβ ↦ ?_⟩
  obtain ⟨m, hm⟩ : β ∈ range e₀ := he₀ ▸ hβ
  rw [accPt_iff_nhds]
  intro U hU
  obtain ⟨δ, hδ, hball⟩ := Metric.mem_nhds_iff.1 hU
  obtain ⟨k, hk⟩ := exists_nat_gt (ε / δ)
  set n := Nat.pair m k
  have hen : e n = β := by simp [he, n, hm]
  have hmem : p + c n ∈ iteratedDerivedSet (insert p (⋃ n, K n)) β :=
    hen ▸ iteratedDerivedSet_mono ((subset_iUnion K n).trans (subset_insert _ _)) _ (hKp n)
  refine ⟨p + c n, ⟨hball ?_, hmem⟩, ?_⟩
  · rw [Metric.mem_ball, Rat.dist_eq]
    push_cast
    rw [add_sub_cancel_left, abs_of_pos (by exact_mod_cast hcpos n)]
    have hkn : (k : ℝ) ≤ n := by exact_mod_cast Nat.right_le_pair m k
    have hεδ : (ε : ℝ) < k * δ := by
      have := (div_lt_iff₀ hδ).1 hk
      linarith
    simp only [hc]
    push_cast
    rw [div_lt_iff₀ (by positivity)]
    nlinarith
  · intro h
    have := hcpos n
    linarith [show (p + c n : ℚ) = p from h]

/-- The compact subsets of a ball of `ℚ` do not form a thin family. -/
theorem not_isThin_compacts_ball (p ε : ℚ) (hε : 0 < ε) :
    ¬ IsThin {K : Set ℚ | IsCompact K ∧ K ⊆ Metric.ball p ε} := by
  rintro ⟨α, hα, hK⟩
  obtain ⟨K, hKc, hKb, hp⟩ := exists_compact_mem_iteratedDerivedSet α hα p ε hε
  rw [hK K ⟨hKc, hKb⟩] at hp
  exact hp

end TopologyByExample.OpenProblems.Solutions.TbeOp1443

end
end _Consolidated_017

-- Source: TbeOp1491/CountableDependence.lean
section _Consolidated_018

/-!
# Countable dependence on powers of the Sorgenfrey line

Every power `J → ℝₗ` of the Sorgenfrey line satisfies the countable chain condition. Instead of
the usual `Δ`-system argument for products of separable spaces, we use the product of Gaussian
probability measures: every nonempty open set contains a basic cylinder `∏_{j ∈ F} [a j, b j)`,
which has positive measure, and a disjoint family of sets of positive measure is countable.
Consequently every clopen subset of `J → ℝₗ` depends on countably many coordinates, and so does
every continuous map `(J → ℝₗ) → ℝₗ`. Coordinate-dependence arguments of this kind underlie
Ridderbos's reduction of group structures on powers to powers of exponent the `π`-weight.

## Main results

* `countable_of_pairwise_disjoint`: the countable chain condition for `J → ℝₗ`.
* `exists_countable_dependsOn_of_isClopen`: a clopen set depends on countably many coordinates.
* `exists_countable_dependsOn_of_continuous`: so does a continuous map `(J → ℝₗ) → ℝₗ`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Function MeasureTheory ProbabilityTheory
open scoped TopologyByExample.SorgenfreyLine

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1491

open TopologyByExample.SorgenfreyLine


variable {J : Type*}

/-- The basic cylinder of the points `x` with `x j ∈ [a j, b j)` for every `j ∈ F`. -/
noncomputable def basicCylinder (F : Finset J) (a b : J → ℝₗ) : Set (J → ℝₗ) :=
  (F : Set J).pi fun j => Ico (a j) (b j)

/-- Every open set contains a basic cylinder around each of its points. -/
theorem exists_basicCylinder_subset {U : Set (J → ℝₗ)} (hU : IsOpen U) {x : J → ℝₗ}
    (hx : x ∈ U) :
    ∃ F : Finset J, ∃ b : J → ℝₗ, (∀ j, x j < b j) ∧ basicCylinder F x b ⊆ U := by
  obtain ⟨I, u, hu, hsub⟩ := isOpen_pi_iff.1 hU x hx
  have : ∀ j, ∃ y, x j < y ∧ (j ∈ I → Ico (x j) y ⊆ u j) := by
    intro j
    by_cases hj : j ∈ I
    · obtain ⟨y, hy, h⟩ := SorgenfreyLine.isOpen_iff.1 (hu j hj).1 (x j) (hu j hj).2
      exact ⟨y, hy, fun _ => h⟩
    · obtain ⟨y, hy⟩ := exists_gt (x j)
      exact ⟨y, hy, fun h => absurd h hj⟩
  choose b hb hbu using this
  exact ⟨I, b, hb, fun z hz => hsub fun j hj => hbu j hj (hz j hj)⟩

/-- The Borel `σ`-algebra of the real line, transported to the Sorgenfrey line (it is only used
as an auxiliary measurable structure). -/
@[instance_reducible] noncomputable def sorgenfreyMeasurableSpace : MeasurableSpace ℝₗ :=
  inferInstanceAs (MeasurableSpace ℝ)

attribute [local instance] sorgenfreyMeasurableSpace

/-- Half-open intervals are measurable for `sorgenfreyMeasurableSpace`. -/
theorem measurableSet_Ico_sorgenfrey (a b : ℝₗ) : MeasurableSet (Ico a b) :=
  (measurableSet_Ico : MeasurableSet (Ico (toReal a) (toReal b)))

/-- The standard Gaussian measure, as a probability measure on the Sorgenfrey line. -/
noncomputable def gaussianMeasure : Measure ℝₗ := gaussianReal 0 1

local instance : IsProbabilityMeasure gaussianMeasure :=
  inferInstanceAs (IsProbabilityMeasure (gaussianReal 0 1))

/-- A nondegenerate half-open interval has positive Gaussian measure. -/
theorem gaussianMeasure_Ico_pos {a b : ℝₗ} (h : a < b) : 0 < gaussianMeasure (Ico a b) := by
  have hv : (volume : Measure ℝ) (Ico (toReal a) (toReal b)) ≠ 0 := by
    rw [Real.volume_Ico]; simpa using (toReal_lt_toReal.2 h)
  exact pos_iff_ne_zero.2 fun h0 => hv (gaussianReal_absolutelyContinuous' 0 one_ne_zero h0)

/-- A basic cylinder has positive measure for the product of Gaussian measures. -/
theorem infinitePi_basicCylinder_pos (F : Finset J) {a b : J → ℝₗ} (h : ∀ j, a j < b j) :
    0 < Measure.infinitePi (fun _ : J => gaussianMeasure) (basicCylinder F a b) := by
  have := Measure.infinitePi_pi (μ := fun _ : J => gaussianMeasure) (s := F)
    (t := fun j => Ico (a j) (b j)) (fun j _ => measurableSet_Ico_sorgenfrey _ _)
  rw [basicCylinder, this]
  exact pos_iff_ne_zero.2
    (Finset.prod_ne_zero_iff.2 fun j _ => (gaussianMeasure_Ico_pos (h j)).ne')

/-- Basic cylinders are measurable for the product `σ`-algebra. -/
theorem measurableSet_basicCylinder (F : Finset J) (a b : J → ℝₗ) :
    MeasurableSet (basicCylinder F a b) :=
  MeasurableSet.pi F.countable_toSet fun _ _ => measurableSet_Ico_sorgenfrey _ _

/-- Every power of the Sorgenfrey line satisfies the countable chain condition: a family of
pairwise disjoint nonempty open sets is countable. Each member contains a basic cylinder, and
basic cylinders have positive measure for the product of Gaussian measures. -/
theorem countable_of_pairwise_disjoint {ι : Type*} (U : ι → Set (J → ℝₗ))
    (hU : ∀ i, IsOpen (U i)) (hne : ∀ i, (U i).Nonempty) (hd : Pairwise (Disjoint on U)) :
    Countable ι := by
  have h : ∀ i, ∃ F : Finset J, ∃ a b : J → ℝₗ,
      (∀ j, a j < b j) ∧ basicCylinder F a b ⊆ U i := by
    intro i
    obtain ⟨x, hx⟩ := hne i
    obtain ⟨F, b, hb, hs⟩ := exists_basicCylinder_subset (hU i) hx
    exact ⟨F, x, b, hb, hs⟩
  choose F a b hab hs using h
  have := Measure.countable_meas_pos_of_disjoint_iUnion
    (μ := Measure.infinitePi (fun _ : J => gaussianMeasure))
    (fun i => measurableSet_basicCylinder (F i) (a i) (b i))
    (fun i k hik => (hd hik).mono (hs i) (hs k))
  exact countable_univ_iff.1 (this.mono fun i _ => infinitePi_basicCylinder_pos (F i) (hab i))

/-- Basic cylinders are open. -/
theorem isOpen_basicCylinder (F : Finset J) (a b : J → ℝₗ) : IsOpen (basicCylinder F a b) :=
  isOpen_set_pi F.finite_toSet fun _ _ => isOpen_Ico _ _

/-- The corner `a` belongs to the basic cylinder `basicCylinder F a b` when `a < b`. -/
theorem self_mem_basicCylinder (F : Finset J) {a b : J → ℝₗ} (h : ∀ j, a j < b j) :
    a ∈ basicCylinder F a b :=
  fun j _ => ⟨le_rfl, h j⟩

/-- Every clopen subset of a power of the Sorgenfrey line depends on countably many
coordinates: it is the closure of the union of a maximal disjoint family of basic cylinders
inside it, which is countable by the countable chain condition. -/
theorem exists_countable_dependsOn_of_isClopen {C : Set (J → ℝₗ)} (hC : IsClopen C) :
    ∃ A : Set J, A.Countable ∧ DependsOn (· ∈ C) A := by
  classical
  -- a maximal disjoint family of basic cylinders inside `C`
  let B : Set (Set (J → ℝₗ)) :=
    {V | ∃ F : Finset J, ∃ a b : J → ℝₗ, (∀ j, a j < b j) ∧ V = basicCylinder F a b ∧ V ⊆ C}
  let S : Set (Set (Set (J → ℝₗ))) := {𝓕 | 𝓕 ⊆ B ∧ 𝓕.PairwiseDisjoint id}
  obtain ⟨𝓕, h𝓕⟩ := zorn_subset S fun c hcS hc => by
    refine ⟨⋃₀ c, ⟨sUnion_subset fun 𝓖 h𝓖 => (hcS h𝓖).1, ?_⟩, fun _ => subset_sUnion_of_mem⟩
    rintro V ⟨𝓖, h𝓖, hV⟩ W ⟨𝓗, h𝓗, hW⟩ hVW
    rcases hc.total h𝓖 h𝓗 with h | h
    · exact (hcS h𝓗).2 (h hV) hW hVW
    · exact (hcS h𝓖).2 hV (h hW) hVW
  have hB : ∀ V ∈ 𝓕, ∃ F : Finset J, ∃ a b : J → ℝₗ,
      (∀ j, a j < b j) ∧ V = basicCylinder F a b ∧ V ⊆ C :=
    fun V hV => h𝓕.prop.1 hV
  choose! F a b hab hV hVC using hB
  have hcount : 𝓕.Countable := by
    have := countable_of_pairwise_disjoint (fun V : 𝓕 => (V : Set (J → ℝₗ)))
      (fun V => (hV V V.prop).symm ▸ isOpen_basicCylinder _ _ _)
      (fun V => (hV V V.prop).symm ▸ ⟨_, self_mem_basicCylinder _ (hab V V.prop)⟩)
      (fun V W hVW => h𝓕.prop.2 V.prop W.prop (Subtype.coe_ne_coe.2 hVW))
    exact countable_coe_iff.1 this
  refine ⟨⋃ V ∈ 𝓕, (F V : Set J), hcount.biUnion fun V _ => (F V).countable_toSet, ?_⟩
  set A := ⋃ V ∈ 𝓕, (F V : Set J)
  -- the union `W` of the family depends on `A`
  have hW : ∀ z z' : J → ℝₗ, (∀ j ∈ A, z j = z' j) → z ∈ ⋃₀ 𝓕 → z' ∈ ⋃₀ 𝓕 := by
    rintro z z' hzz' ⟨V, hV𝓕, hzV⟩
    refine ⟨V, hV𝓕, ?_⟩
    rw [hV V hV𝓕] at hzV ⊢
    intro j hj
    rw [← hzz' j (mem_biUnion hV𝓕 hj)]
    exact hzV j hj
  -- `W` is dense in `C`
  have hdense : C ⊆ closure (⋃₀ 𝓕) := by
    intro x hx
    rw [mem_closure_iff]
    intro o ho hxo
    obtain ⟨G, c, hc, hGc⟩ := exists_basicCylinder_subset (ho.inter hC.isOpen) ⟨hxo, hx⟩
    by_contra hdisj
    have hmem : basicCylinder G x c ∈ B := ⟨G, x, c, hc, rfl, hGc.trans inter_subset_right⟩
    have hnot : basicCylinder G x c ∉ 𝓕 := fun h => hdisj
      ⟨x, hGc (self_mem_basicCylinder G hc) |>.1, ⟨_, h, self_mem_basicCylinder G hc⟩⟩
    have hins : insert (basicCylinder G x c) 𝓕 ∈ S := by
      refine ⟨insert_subset hmem h𝓕.prop.1, h𝓕.prop.2.insert fun V hV _ => ?_⟩
      refine disjoint_left.2 fun z hz hzV => hdisj ⟨z, (hGc hz).1, ⟨V, hV, hzV⟩⟩
    exact hnot (h𝓕.2 hins (subset_insert _ _) (mem_insert _ _))
  intro x y hxy
  apply propext
  suffices ∀ x y : J → ℝₗ, (∀ j ∈ A, x j = y j) → x ∈ C → y ∈ C from
    ⟨this x y hxy, this y x fun j hj => (hxy j hj).symm⟩
  intro x y hxy hx
  rw [← hC.isClosed.closure_eq]
  refine closure_mono (sUnion_subset fun V hV => hVC V hV) ?_
  rw [mem_closure_iff]
  intro o ho hyo
  obtain ⟨G, c, hc, hGc⟩ := exists_basicCylinder_subset ho hyo
  obtain ⟨z, hzN, hzW⟩ := mem_closure_iff.1 (hdense hx)
    (basicCylinder (G.filter (· ∈ A)) y c) (isOpen_basicCylinder _ _ _) fun j hj => by
      rw [Finset.coe_filter] at hj
      rw [hxy j hj.2]
      exact ⟨le_rfl, hc j⟩
  refine ⟨fun j => if j ∈ A then z j else y j, hGc fun j hj => ?_,
    hW z _ (fun j hj => by simp [hj]) hzW⟩
  by_cases hjA : j ∈ A
  · simp only [hjA, ite_true]
    exact hzN j (Finset.mem_coe.2 (Finset.mem_filter.2 ⟨Finset.mem_coe.1 hj, hjA⟩))
  · simp only [hjA, ite_false]
    exact ⟨le_rfl, hc j⟩

/-- Every continuous map from a power of the Sorgenfrey line to the Sorgenfrey line depends on
countably many coordinates: the clopen rays `(-∞, q)`, `q` rational, separate points. -/
theorem exists_countable_dependsOn_of_continuous {f : (J → ℝₗ) → ℝₗ} (hf : Continuous f) :
    ∃ A : Set J, A.Countable ∧ DependsOn f A := by
  have h := fun q : ℚ =>
    exists_countable_dependsOn_of_isClopen ((isClopen_Iio (q : ℝₗ)).preimage hf)
  choose A hA hdep using h
  refine ⟨⋃ q, A q, countable_iUnion hA, ?_⟩
  have key : ∀ x y : J → ℝₗ, (∀ j ∈ ⋃ q, A q, x j = y j) → ¬ f x < f y := by
    intro x y hxy hlt
    obtain ⟨q, hxq, hqy⟩ := exists_rat_btwn hlt
    have : (x ∈ f ⁻¹' Iio (q : ℝₗ)) = (y ∈ f ⁻¹' Iio (q : ℝₗ)) :=
      hdep q fun j hj => hxy j (mem_iUnion_of_mem q hj)
    exact (lt_asymm hqy) (this ▸ hxq : y ∈ f ⁻¹' Iio (q : ℝₗ))
  intro x y hxy
  exact le_antisymm (not_lt.1 (key y x fun j hj => (hxy j hj).symm)) (not_lt.1 (key x y hxy))

end TopologyByExample.OpenProblems.Solutions.TbeOp1491

end
end _Consolidated_018

-- Source: TbeOp1581/HaightRuzsa.lean
section _Consolidated_019

/-!
# The Haight–Ruzsa lemma for fourfold sums

For every `K` there are a modulus `q` and a set `D ⊆ ZMod q` with `D - D = ZMod q` while the set of
sums `a + b + c + d` of four elements of `D` has fewer than `q / K` elements. This is the
Haight–Ruzsa construction (J. A. Haight, Mathematika 20 (1973); I. Z. Ruzsa, arXiv:1601.04146), in
the form described by M. B. Nathanson (arXiv:1604.03015, §§2–6, Example 1); Nathanson's note was
read, Haight's and Ruzsa's papers were not. The set is `{w + f w} ∪ {f w}` for a suitable map `f`,
built by induction on the number of distinct arguments occurring in a sum.

Departures from Nathanson's write-up: the new coordinates of each inductive step are indexed by all
tuples of terms rather than by admissible pairs of the next level (this only adds coordinates);
the induction starts from the trivial group at level `0`; and at every step the group is kept
cyclic, `ZMod q`, by transporting along the Chinese remainder isomorphism, the new moduli being
distinct primes larger than `q`, the number `4` of summands and the required bound.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1581

open Finset

section General

variable {W : Type*} [AddCommGroup W]

/-- The sum of the terms `w + f w` (flag `true`) or `f w` (flag `false`) listed by a tuple. -/
def tupleSum {h : ℕ} (f : W → W) (t : Fin h → W × Bool) : W :=
  ∑ i, ((if (t i).2 then (t i).1 else 0) + f (t i).1)

/-- The number of distinct arguments `w` occurring in a tuple. -/
def tupleLevel [DecidableEq W] {h : ℕ} (t : Fin h → W × Bool) : ℕ :=
  #(univ.image fun i ↦ (t i).1)

/-- The sums of `h` terms of `{w + f w} ∪ {f w}` that use at most `k` distinct arguments. -/
def levelSet [DecidableEq W] [Fintype W] (h k : ℕ) (f : W → W) : Finset W :=
  (univ.filter fun t : Fin h → W × Bool ↦ tupleLevel t ≤ k).image (tupleSum f)

lemma mem_levelSet [DecidableEq W] [Fintype W] {h k : ℕ} {f : W → W} {z : W} :
    z ∈ levelSet h k f ↔ ∃ t : Fin h → W × Bool, tupleLevel t ≤ k ∧ tupleSum f t = z := by
  simp [levelSet]

/-- Transport of the level sets along an additive equivalence. -/
lemma card_levelSet_transport {V : Type*} [AddCommGroup V] [DecidableEq W] [Fintype W]
    [DecidableEq V] [Fintype V] (e : W ≃+ V) (h k : ℕ) (f : W → W) :
    #(levelSet h k (fun v ↦ e (f (e.symm v)))) ≤ #(levelSet h k f) := by
  refine (card_le_card ?_).trans (card_image_le (f := e))
  intro z hz
  obtain ⟨s, hs, rfl⟩ := mem_levelSet.1 hz
  refine mem_image.2 ⟨tupleSum f fun i ↦ (e.symm (s i).1, (s i).2), mem_levelSet.2
    ⟨fun i ↦ (e.symm (s i).1, (s i).2), ?_, rfl⟩, ?_⟩
  · refine le_trans ?_ hs
    unfold tupleLevel
    have : (univ.image fun i ↦ e.symm (s i).1) = (univ.image fun i ↦ (s i).1).image e.symm := by
      rw [image_image]; rfl
    rw [this]
    exact card_image_le
  · simp only [tupleSum, map_sum, map_add]
    refine sum_congr rfl fun i _ ↦ ?_
    split_ifs <;> simp

end General

section Step

variable {W : Type} [AddCommGroup W] [DecidableEq W]

/-- Count of the occurrences of the pair `(v, b)` in a tuple. -/
def pairCount {h : ℕ} (τ : Fin h → W × Bool) (v : W) (b : Bool) : ℕ :=
  #{i | τ i = (v, b)}

/-- The new coordinate of the inductive step indexed by the tuple `τ`. -/
def stepCoord {h : ℕ} (p : (Fin h → W × Bool) → ℕ) (τ : Fin h → W × Bool) (v : W)
    (y : ZMod (p τ)) : ZMod (p τ) :=
  -((pairCount τ v true : ℕ) : ZMod (p τ)) *
    (((pairCount τ v true + pairCount τ v false : ℕ) : ZMod (p τ)))⁻¹ * y

/-- The map of the inductive step on `W × ∏_τ ZMod (p τ)`. -/
def stepMap {h : ℕ} (p : (Fin h → W × Bool) → ℕ) (f : W → W)
    (z : W × ((τ : Fin h → W × Bool) → ZMod (p τ))) :
    W × ((τ : Fin h → W × Bool) → ZMod (p τ)) :=
  (f z.1, fun τ ↦ stepCoord p τ z.1 (z.2 τ))

variable {h : ℕ} (p : (Fin h → W × Bool) → ℕ) (f : W → W)

/-- The coordinates added in the inductive step. -/
abbrev StepCoords : Type := (τ : Fin h → W × Bool) → ZMod (p τ)

local notation "M" => StepCoords p

lemma stepMap_fst (t : Fin h → (W × M) × Bool) :
    (tupleSum (stepMap p f) t).1 = tupleSum f (fun i ↦ ((t i).1.1, (t i).2)) := by
  simp only [tupleSum, Prod.fst_sum, Prod.fst_add, stepMap]
  refine sum_congr rfl fun i _ ↦ ?_
  split_ifs <;> simp

/-- The key computation: if distinct arguments of the tuple have distinct first coordinates, then
the coordinate indexed by the projected tuple vanishes. -/
lemma stepMap_snd_eq_zero (hp : ∀ τ, (p τ).Prime ∧ h < p τ) (t : Fin h → (W × M) × Bool)
    (hinj : ∀ i j, (t i).1.1 = (t j).1.1 → (t i).1 = (t j).1) :
    (tupleSum (stepMap p f) t).2 (fun i ↦ ((t i).1.1, (t i).2)) = 0 := by
  set τ : Fin h → W × Bool := fun i ↦ ((t i).1.1, (t i).2) with hτ
  have hsum : (tupleSum (stepMap p f) t).2 τ =
      ∑ i, ((if (t i).2 then (t i).1.2 τ else 0) + stepCoord p τ (t i).1.1 ((t i).1.2 τ)) := by
    simp only [tupleSum, Prod.snd_sum, Finset.sum_apply, Prod.snd_add, Pi.add_apply, stepMap]
    refine sum_congr rfl fun i _ ↦ ?_
    split_ifs <;> simp
  rw [hsum, ← Finset.sum_fiberwise_of_maps_to (g := fun i ↦ (t i).1.1)
    (t := univ.image fun i ↦ (t i).1.1) (fun i _ ↦ mem_image_of_mem _ (mem_univ i))]
  refine sum_eq_zero fun v _ ↦ ?_
  set s : Finset (Fin h) := {i | (t i).1.1 = v} with hs
  rcases s.eq_empty_or_nonempty with he | ⟨i₀, hi₀⟩
  · rw [he, sum_empty]
  have hx : ∀ i ∈ s, (t i).1.2 τ = (t i₀).1.2 τ := by
    intro i hi
    have h1 : (t i).1.1 = v := (mem_filter.1 hi).2
    have h2 : (t i₀).1.1 = v := (mem_filter.1 hi₀).2
    rw [hinj i i₀ (h1.trans h2.symm)]
  have hv : ∀ i ∈ s, (t i).1.1 = v := fun i hi ↦ (mem_filter.1 hi).2
  have hterm : ∀ i ∈ s, ((if (t i).2 then (t i).1.2 τ else 0) +
      stepCoord p τ (t i).1.1 ((t i).1.2 τ)) =
      ((if (t i).2 then (1 : ZMod (p τ)) else 0) +
        -((pairCount τ v true : ℕ) : ZMod (p τ)) *
          (((pairCount τ v true + pairCount τ v false : ℕ) : ZMod (p τ)))⁻¹) *
        (t i₀).1.2 τ := by
    intro i hi
    rw [hx i hi, hv i hi, stepCoord]
    split_ifs <;> ring
  rw [sum_congr rfl hterm, ← sum_mul, sum_add_distrib, sum_const, sum_boole]
  -- counts
  have hα : #{i ∈ s | (t i).2 = true} = pairCount τ v true := by
    unfold pairCount
    congr 1
    ext i
    simp [hs, τ, Prod.ext_iff]
  have hαβ : #s = pairCount τ v true + pairCount τ v false := by
    unfold pairCount
    rw [← card_union_of_disjoint]
    · congr 1
      ext i
      simp only [hs, mem_filter, mem_univ, true_and, mem_union, τ, Prod.ext_iff]
      cases (t i).2 <;> simp
    · rw [disjoint_filter]
      intro i _ h1 h2
      rw [h1] at h2
      simp at h2
  have hpos : 0 < #s := card_pos.2 ⟨i₀, hi₀⟩
  have hle : #s ≤ h := (card_le_univ s).trans (by simp)
  have hcop : Nat.Coprime (#s) (p τ) :=
    (Nat.coprime_of_lt_prime hpos.ne' (lt_of_le_of_lt hle (hp τ).2) (hp τ).1).symm
  have hinv := ZMod.coe_mul_inv_eq_one (#s) hcop
  rw [hαβ] at hinv
  simp only [nsmul_eq_mul] at *
  rw [hα, hαβ]
  have : ((pairCount τ v true : ℕ) : ZMod (p τ)) +
      ((pairCount τ v true + pairCount τ v false : ℕ) : ZMod (p τ)) *
        (-((pairCount τ v true : ℕ) : ZMod (p τ)) *
          (((pairCount τ v true + pairCount τ v false : ℕ) : ZMod (p τ)))⁻¹) = 0 := by
    rw [mul_comm (-_ : ZMod (p τ)), ← mul_assoc, hinv]
    ring
  rw [this, zero_mul]

omit [AddCommGroup W] in
lemma tupleLevel_proj_le [DecidableEq M] (t : Fin h → (W × M) × Bool) :
    tupleLevel (fun i ↦ ((t i).1.1, (t i).2)) ≤ tupleLevel t := by
  classical
  unfold tupleLevel
  have : (univ.image fun i ↦ (t i).1.1) = (univ.image fun i ↦ (t i).1).image Prod.fst := by
    rw [image_image]; rfl
  rw [this]
  exact card_image_le

/-- Every element of the next level set either projects into the previous level set or has a
vanishing new coordinate. -/
lemma mem_levelSet_step [Fintype W] [∀ τ, NeZero (p τ)] [DecidableEq M]
    (hp : ∀ τ, (p τ).Prime ∧ h < p τ) {k : ℕ} {z : W × M}
    (hz : z ∈ levelSet h (k + 1) (stepMap p f)) :
    z.1 ∈ levelSet h k f ∨ ∃ τ, z.2 τ = 0 := by
  obtain ⟨t, ht, rfl⟩ := mem_levelSet.1 hz
  set τ : Fin h → W × Bool := fun i ↦ ((t i).1.1, (t i).2) with hτ
  by_cases hlev : tupleLevel τ ≤ k
  · exact Or.inl (mem_levelSet.2 ⟨τ, hlev, (stepMap_fst p f t).symm⟩)
  · right
    refine ⟨τ, stepMap_snd_eq_zero p f hp t ?_⟩
    have heq : tupleLevel τ = tupleLevel t :=
      le_antisymm (tupleLevel_proj_le p t) (by omega)
    have hinjOn : Set.InjOn Prod.fst (↑(univ.image fun i ↦ (t i).1) : Set (W × M)) := by
      rw [← card_image_iff]
      unfold tupleLevel at heq
      rw [← heq, image_image]
      rfl
    intro i j hij
    exact hinjOn (by simp) (by simp) hij

omit [AddCommGroup W] in
lemma card_coord_eq_zero [Fintype W] [∀ σ, NeZero (p σ)] (τ : Fin h → W × Bool) :
    #(univ.filter fun m : M ↦ m τ = 0) * p τ = Fintype.card M := by
  classical
  have e : {m : M // m τ = 0} × ZMod (p τ) ≃ M :=
    { toFun := fun x ↦ Function.update x.1.val τ x.2
      invFun := fun m ↦ (⟨Function.update m τ 0, by simp⟩, m τ)
      left_inv := by
        rintro ⟨⟨m, hm⟩, c⟩
        ext1
        · ext1
          simp only [Function.update_idem]
          ext σ
          by_cases hσ : σ = τ
          · subst hσ; simp [hm]
          · simp [Function.update_of_ne hσ]
        · simp
      right_inv := by
        intro m
        simp }
  have := Fintype.card_congr e
  rw [Fintype.card_prod, ZMod.card, Fintype.card_subtype] at this
  exact this

end Step

/-- The inductive statement: for every `K`, a cyclic group `ZMod q` and a map whose level-`k` set is
smaller than `q / K`. -/
theorem exists_small_levelSet (h : ℕ) (hh : 0 < h) (k : ℕ) :
    ∀ K : ℕ, ∃ (q : ℕ) (_ : NeZero q) (f : ZMod q → ZMod q),
      #(levelSet h k f) * K < q := by
  induction k with
  | zero =>
    intro K
    refine ⟨1, inferInstance, id, ?_⟩
    have : levelSet h 0 (id : ZMod 1 → ZMod 1) = ∅ := by
      ext z
      simp only [mem_levelSet, notMem_empty, iff_false, not_exists, not_and]
      intro t ht
      exfalso
      unfold tupleLevel at ht
      have : (univ.image fun i ↦ (t i).1).Nonempty := (univ_nonempty_iff.2 ⟨⟨0, hh⟩⟩).image _
      have := this.card_pos
      omega
    simp [this]
  | succ k ih =>
    intro K
    obtain ⟨q, hq, f, hf⟩ := ih (2 * K)
    classical
    set ι := Fin h → ZMod q × Bool
    set N := Fintype.card ι
    let en : ι ≃ Fin N := Fintype.equivFin ι
    let B := 2 * K * N + q + h
    let p : ι → ℕ := fun τ ↦ Nat.nth Nat.Prime (B + en τ)
    have hpprime : ∀ τ, (p τ).Prime := fun τ ↦ Nat.prime_nth_prime _
    have hpge : ∀ τ, B + 2 ≤ p τ := fun τ ↦
      le_trans (by omega) (Nat.add_two_le_nth_prime (B + en τ))
    have hpinj : Function.Injective p := by
      intro σ τ hστ
      have := (Nat.nth_strictMono Nat.infinite_setOfPred_prime).injective hστ
      exact en.injective (Fin.ext (by omega))
    have hpair : Pairwise fun σ τ ↦ Nat.Coprime (p σ) (p τ) := fun σ τ hne ↦
      (Nat.coprime_primes (hpprime σ) (hpprime τ)).2 (fun h ↦ hne (hpinj h))
    have hqcop : Nat.Coprime q (∏ τ, p τ) := by
      refine Nat.Coprime.prod_right fun τ _ ↦ ?_
      have hqpos : 0 < q := Nat.pos_of_ne_zero (NeZero.ne q)
      exact (Nat.coprime_of_lt_prime hqpos.ne' (by have := hpge τ; omega) (hpprime τ)).symm
    have : ∀ τ, NeZero (p τ) := fun τ ↦ ⟨(hpprime τ).ne_zero⟩
    have hpos : 0 < ∏ τ, p τ := Finset.prod_pos fun τ _ ↦ (hpprime τ).pos
    have : NeZero (q * ∏ τ, p τ) :=
      ⟨Nat.mul_ne_zero (NeZero.ne q) hpos.ne'⟩
    let e : ZMod (q * ∏ τ, p τ) ≃+ ZMod q × ((τ : ι) → ZMod (p τ)) :=
      ((ZMod.chineseRemainder hqcop).trans
        (RingEquiv.prodCongr (RingEquiv.refl _) (ZMod.prodEquivPi p hpair))).toAddEquiv
    refine ⟨q * ∏ τ, p τ, inferInstance, fun v ↦ e.symm (stepMap p f (e v)), ?_⟩
    have htrans := card_levelSet_transport e.symm h (k + 1) (stepMap p f)
    simp only [AddEquiv.symm_symm] at htrans
    refine lt_of_le_of_lt (Nat.mul_le_mul_right K htrans) ?_
    -- counting in the product group
    set Mt := (τ : ι) → ZMod (p τ)
    have hsub : levelSet h (k + 1) (stepMap p f) ⊆
        (levelSet h k f ×ˢ (univ : Finset Mt)) ∪
          univ.biUnion (fun τ : ι ↦
            (univ : Finset (ZMod q)) ×ˢ (univ.filter fun m : Mt ↦ m τ = 0)) := by
      intro z hz
      rcases mem_levelSet_step p f (fun τ ↦ ⟨hpprime τ, by have := hpge τ; omega⟩) hz with
        h1 | ⟨τ, h2⟩
      · exact mem_union_left _ (mem_product.2 ⟨h1, mem_univ _⟩)
      · exact mem_union_right _ (mem_biUnion.2 ⟨τ, mem_univ _, mem_product.2
          ⟨mem_univ _, mem_filter.2 ⟨mem_univ _, h2⟩⟩⟩)
    have hcard := card_le_card hsub
    have hu := card_union_le (levelSet h k f ×ˢ (univ : Finset Mt))
      (univ.biUnion (fun τ : ι ↦ (univ : Finset (ZMod q)) ×ˢ (univ.filter fun m : Mt ↦ m τ = 0)))
    have hb := card_biUnion_le (s := (univ : Finset ι))
      (t := fun τ : ι ↦ (univ : Finset (ZMod q)) ×ˢ (univ.filter fun m : Mt ↦ m τ = 0))
    simp only [card_product, card_univ, ZMod.card] at hcard hu hb
    have hMcard : Fintype.card Mt = ∏ τ, p τ := by
      simp [Mt, Fintype.card_pi, ZMod.card]
    -- each coordinate hyperplane is small
    have hsmall : ∀ τ : ι, #(univ.filter fun m : Mt ↦ m τ = 0) * (2 * K * N) < Fintype.card Mt := by
      intro τ
      have h1 := card_coord_eq_zero p τ
      have h2 : 2 * K * N < p τ := by have := hpge τ; omega
      have h3 : 0 < #(univ.filter fun m : Mt ↦ m τ = 0) :=
        card_pos.2 ⟨0, mem_filter.2 ⟨mem_univ _, rfl⟩⟩
      calc #(univ.filter fun m : Mt ↦ m τ = 0) * (2 * K * N)
          < #(univ.filter fun m : Mt ↦ m τ = 0) * p τ :=
            Nat.mul_lt_mul_of_pos_left h2 h3
        _ = _ := h1
    have hsumsmall :
        (∑ τ : ι, #(univ.filter fun m : Mt ↦ m τ = 0)) * (2 * K) ≤ Fintype.card Mt := by
      by_cases hK : K = 0
      · simp [hK]
      have hNpos : 0 < N := Fintype.card_pos
      have : (∑ τ : ι, #(univ.filter fun m : Mt ↦ m τ = 0)) * (2 * K) * N ≤
          Fintype.card Mt * N := by
        rw [sum_mul, sum_mul]
        calc ∑ τ : ι, #(univ.filter fun m : Mt ↦ m τ = 0) * (2 * K) * N
            ≤ ∑ _τ : ι, Fintype.card Mt := sum_le_sum fun τ _ ↦ by
              have := hsmall τ; rw [mul_assoc]; omega
          _ = Fintype.card Mt * N := by simp [N, mul_comm]
      exact Nat.le_of_mul_le_mul_right this hNpos
    rw [hMcard] at hsumsmall
    have hprod : Fintype.card Mt = ∏ τ, p τ := hMcard
    -- assemble
    have key : #(levelSet h (k + 1) (stepMap p f)) * (2 * K) <
        2 * (q * ∏ τ, p τ) := by
      have hA : #(levelSet h k f) * (2 * K) * ∏ τ, p τ < q * ∏ τ, p τ :=
        Nat.mul_lt_mul_of_pos_right hf hpos
      have hB : q * (∑ τ : ι, #(univ.filter fun m : Mt ↦ m τ = 0)) * (2 * K) ≤ q * ∏ τ, p τ := by
        rw [mul_assoc]; exact Nat.mul_le_mul_left q hsumsmall
      have hC : #(levelSet h (k + 1) (stepMap p f)) ≤
          #(levelSet h k f) * ∏ τ, p τ + q * ∑ τ : ι, #(univ.filter fun m : Mt ↦ m τ = 0) := by
        rw [← hprod]
        have := sum_const_nat (s := (univ : Finset ι)) (m := q) (f := fun _ ↦ q)
          (fun _ _ ↦ rfl)
        calc _ ≤ _ := hcard.trans hu
          _ ≤ _ := Nat.add_le_add_left (hb.trans (by rw [mul_sum])) _
      nlinarith
    nlinarith

/-- **The Haight–Ruzsa lemma for fourfold sums.** For every `K` there are `q` and `D ⊆ ZMod q`
with `D - D = ZMod q` and fewer than `q / K` sums of four elements of `D`. -/
theorem exists_diffCover_small_fourSums (K : ℕ) :
    ∃ (q : ℕ) (_ : NeZero q) (D : Finset (ZMod q)), (∀ z, ∃ a ∈ D, ∃ b ∈ D, a - b = z) ∧
      #((D ×ˢ D ×ˢ D ×ˢ D).image fun x ↦ x.1 + x.2.1 + x.2.2.1 + x.2.2.2) * K < q := by
  obtain ⟨q, hq, f, hf⟩ := exists_small_levelSet 4 (by norm_num) 4 K
  classical
  refine ⟨q, hq, univ.image (fun w ↦ w + f w) ∪ univ.image f, ?_, ?_⟩
  · intro z
    exact ⟨z + f z, by simp, f z, by simp, by abel⟩
  · refine lt_of_le_of_lt (Nat.mul_le_mul_right K (card_le_card ?_)) hf
    intro z hz
    obtain ⟨⟨a, b, c, d⟩, hx, rfl⟩ := mem_image.1 hz
    simp only [mem_product, mem_union, mem_image, mem_univ, true_and] at hx
    have key : ∀ x, ((∃ w, w + f w = x) ∨ ∃ w, f w = x) →
        ∃ y : ZMod q × Bool, (if y.2 then y.1 else 0) + f y.1 = x := by
      rintro x (⟨w, rfl⟩ | ⟨w, rfl⟩)
      · exact ⟨(w, true), by simp⟩
      · exact ⟨(w, false), by simp⟩
    obtain ⟨ya, hya⟩ := key a hx.1
    obtain ⟨yb, hyb⟩ := key b hx.2.1
    obtain ⟨yc, hyc⟩ := key c hx.2.2.1
    obtain ⟨yd, hyd⟩ := key d hx.2.2.2
    refine mem_levelSet.2 ⟨![ya, yb, yc, yd], ?_, ?_⟩
    · exact card_image_le.trans (by simp)
    · subst hya hyb hyc hyd
      simp only [tupleSum, Fin.sum_univ_four]
      rfl

end TopologyByExample.OpenProblems.Solutions.TbeOp1581

end
end _Consolidated_019

-- Source: TbeOp1756/Basic.lean
section _Consolidated_020

/-!
# Binary expansions and meagre sets in the Cantor space

Basic tools for TBE-OP-1756: binary numbers written by a sequence on a block of positions, the
value map `2^ℕ → [0, 1]`, greedy expansions, the meagre sets `B s q` of sequences that eventually
differ from `q` somewhere on each block `[s n, s (n + 1))`, the fact that every meagre subset of
the Cantor space lies in such a set, and the fact that preimages of meagre sets of reals under
the value map are meagre.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology PiNat

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1756

/-! ### Binary numbers on blocks -/

/-- The numerical value `0` or `1` of a bit. -/
def bit (b : Bool) : ℕ := if b then 1 else 0

lemma bit_le_one (b : Bool) : bit b ≤ 1 := by cases b <;> simp [bit]

/-- The binary number written by `x` on the positions `a, …, a + len - 1`, most significant
digit first. -/
def blk (x : ℕ → Bool) (a : ℕ) : ℕ → ℕ
  | 0 => 0
  | len + 1 => 2 * blk x a len + bit (x (a + len))

lemma blk_zero (x : ℕ → Bool) (a : ℕ) : blk x a 0 = 0 := rfl

lemma blk_succ (x : ℕ → Bool) (a len : ℕ) :
    blk x a (len + 1) = 2 * blk x a len + bit (x (a + len)) := rfl

lemma blk_lt (x : ℕ → Bool) (a len : ℕ) : blk x a len < 2 ^ len := by
  induction len with
  | zero => simp [blk]
  | succ n ih =>
    have := bit_le_one (x (a + n))
    rw [blk_succ, pow_succ]
    omega

lemma blk_eq_iff {x y : ℕ → Bool} {a len : ℕ} :
    blk x a len = blk y a len ↔ ∀ i < len, x (a + i) = y (a + i) := by
  induction len with
  | zero => simp [blk]
  | succ n ih =>
    rw [blk_succ, blk_succ]
    constructor
    · intro h
      have hbit : bit (x (a + n)) = bit (y (a + n)) := by
        have := bit_le_one (x (a + n)); have := bit_le_one (y (a + n)); omega
      have hb : x (a + n) = y (a + n) := by
        revert hbit; cases x (a + n) <;> cases y (a + n) <;> simp [bit]
      have h' : blk x a n = blk y a n := by omega
      intro i hi
      rcases Nat.lt_succ_iff_lt_or_eq.1 hi with hi | rfl
      · exact ih.1 h' i hi
      · exact hb
    · intro h
      rw [ih.2 (fun i hi => h i (by omega)), h n (by omega)]

lemma blk_add (x : ℕ → Bool) (a l₁ l₂ : ℕ) :
    blk x a (l₁ + l₂) = 2 ^ l₂ * blk x a l₁ + blk x (a + l₁) l₂ := by
  induction l₂ with
  | zero => simp [blk]
  | succ n ih =>
    rw [← add_assoc, blk_succ, ih, blk_succ, pow_succ, add_assoc a l₁ n]
    ring

/-- The number written on a block is the residue of the number written on the whole prefix. -/
lemma blk_eq_mod (x : ℕ → Bool) (a len : ℕ) :
    blk x a len = blk x 0 (a + len) % 2 ^ len := by
  rw [blk_add, zero_add, mul_comm, Nat.mul_add_mod_of_lt (blk_lt _ _ _)]

/-- Two sequences agree on a block iff the numbers written on the prefixes up to the end of the
block are congruent modulo `2 ^ len`. -/
lemma block_eq_iff_emod {x y : ℕ → Bool} {a len : ℕ} :
    (∀ i < len, x (a + i) = y (a + i)) ↔
      (blk x 0 (a + len) : ℤ) % 2 ^ len = (blk y 0 (a + len) : ℤ) % 2 ^ len := by
  rw [← blk_eq_iff, blk_eq_mod, blk_eq_mod (x := y), ← Int.natCast_inj]
  simp only [Int.natCast_emod, Nat.cast_pow, Nat.cast_ofNat]

/-- The partial sums appearing in the statement are binary numbers divided by powers of two. -/
lemma partialSum_eq (x : ℕ → Bool) (n : ℕ) :
    (Finset.range n).sum (fun i => if x i then ((1 : ℝ) / 2) ^ (i + 1) else 0) =
      (blk x 0 n : ℝ) / 2 ^ n := by
  induction n with
  | zero => simp [blk]
  | succ n ih =>
    rw [Finset.sum_range_succ, ih, blk_succ, zero_add]
    cases x n <;> simp [bit] <;> field_simp <;> ring

/-! ### Expansions -/

/-- `x` is a binary expansion of `r`: for every `n`, `2 ^ n * r` lies between the number written by
the first `n` digits of `x` and that number plus one. -/
def IsExp (x : ℕ → Bool) (r : ℝ) : Prop :=
  ∀ n : ℕ, (blk x 0 n : ℝ) ≤ 2 ^ n * r ∧ 2 ^ n * r ≤ blk x 0 n + 1

lemma isExp_iff (x : ℕ → Bool) (r : ℝ) :
    IsExp x r ↔ ∀ n : ℕ,
      (Finset.range n).sum (fun i => if x i then ((1 : ℝ) / 2) ^ (i + 1) else 0) ≤ r ∧
      r ≤ (Finset.range n).sum (fun i => if x i then ((1 : ℝ) / 2) ^ (i + 1) else 0) +
        ((1 : ℝ) / 2) ^ n := by
  refine forall_congr' fun n => ?_
  rw [partialSum_eq]
  have h2 : (0 : ℝ) < 2 ^ n := by positivity
  have e1 : (blk x 0 n : ℝ) / 2 ^ n ≤ r ↔ (blk x 0 n : ℝ) ≤ 2 ^ n * r := by
    rw [div_le_iff₀ h2, mul_comm]
  have e2 : r ≤ (blk x 0 n : ℝ) / 2 ^ n + (1 / 2) ^ n ↔ 2 ^ n * r ≤ blk x 0 n + 1 := by
    rw [div_pow, one_pow, ← add_div, le_div_iff₀ h2, mul_comm]
  rw [e1, e2]

/-- Two reals with a common expansion are equal. -/
lemma IsExp.unique {x : ℕ → Bool} {r s : ℝ} (hr : IsExp x r) (hs : IsExp x s) : r = s := by
  by_contra hne
  have hpos : 0 < |r - s| := abs_pos.2 (sub_ne_zero.2 hne)
  obtain ⟨n, hn⟩ := pow_unbounded_of_one_lt (1 / |r - s|) (by norm_num : (1 : ℝ) < 2)
  have h1 : 1 < 2 ^ n * |r - s| := by
    rwa [div_lt_iff₀ hpos] at hn
  have h2 : 2 ^ n * |r - s| ≤ 1 := by
    rw [← abs_of_pos (by positivity : (0 : ℝ) < 2 ^ n), ← abs_mul, abs_le, mul_sub]
    obtain ⟨a, b⟩ := hr n
    obtain ⟨c, d⟩ := hs n
    constructor <;> linarith
  linarith

/-- The `i`-th term of the value series. -/
noncomputable def term (i : ℕ) (b : Bool) : ℝ := if b then ((1 : ℝ) / 2) ^ (i + 1) else 0

lemma term_nonneg (i : ℕ) (b : Bool) : 0 ≤ term i b := by
  unfold term; split_ifs <;> positivity

lemma term_le (i : ℕ) (b : Bool) : term i b ≤ ((1 : ℝ) / 2) ^ (i + 1) := by
  unfold term; split_ifs
  · exact le_rfl
  · positivity

lemma summable_geom_succ : Summable (fun i : ℕ => ((1 : ℝ) / 2) ^ (i + 1)) := by
  simpa [pow_succ] using (summable_geometric_two).mul_right (1 / 2 : ℝ)

lemma summable_term (x : ℕ → Bool) : Summable (fun i => term i (x i)) :=
  Summable.of_nonneg_of_le (fun _ => term_nonneg _ _) (fun _ => term_le _ _) summable_geom_succ

/-- The value `∑ x(i) 2^{-(i+1)}` of a binary sequence. -/
noncomputable def val (x : ℕ → Bool) : ℝ := ∑' i, term i (x i)

lemma continuous_val : Continuous val := by
  refine continuous_tsum (u := fun i : ℕ => ((1 : ℝ) / 2) ^ (i + 1)) (fun i => ?_)
    summable_geom_succ (fun i x => ?_)
  · exact (continuous_of_discreteTopology (f := term i)).comp (continuous_apply i)
  · rw [Real.norm_eq_abs, abs_of_nonneg (term_nonneg _ _)]
    exact term_le _ _

lemma isExp_val (x : ℕ → Bool) : IsExp x (val x) := by
  rw [isExp_iff]
  intro n
  have hsplit := (summable_term x).sum_add_tsum_nat_add n
  have hs : (Finset.range n).sum (fun i => if x i then ((1 : ℝ) / 2) ^ (i + 1) else 0) =
      ∑ i ∈ Finset.range n, term i (x i) := rfl
  have htail_nonneg : 0 ≤ ∑' i, term (i + n) (x (i + n)) :=
    tsum_nonneg fun i => term_nonneg _ _
  have hgeom : ∑' i : ℕ, ((1 : ℝ) / 2) ^ (i + n + 1) = ((1 : ℝ) / 2) ^ n := by
    have : (fun i : ℕ => ((1 : ℝ) / 2) ^ (i + n + 1)) =
        fun i => ((1 : ℝ) / 2) ^ i * ((1 / 2) ^ n * (1 / 2)) := by
      funext i; ring
    rw [this, tsum_mul_right, tsum_geometric_two]
    ring
  have htail_le : ∑' i, term (i + n) (x (i + n)) ≤ ((1 : ℝ) / 2) ^ n := by
    rw [← hgeom]
    refine Summable.tsum_le_tsum (fun i => term_le _ _) ?_ ?_
    · exact (summable_nat_add_iff n).2 (summable_term x)
    · exact (summable_nat_add_iff n).2 summable_geom_succ
  rw [hs, val, ← hsplit]
  constructor <;> linarith

lemma IsExp.eq_val {x : ℕ → Bool} {r : ℝ} (h : IsExp x r) : r = val x :=
  h.unique (isExp_val x)

/-! ### Greedy expansions -/

/-- The greedy binary digits of a real number. -/
noncomputable def greedy (r : ℝ) (n : ℕ) : Bool :=
  decide (⌊(2 : ℝ) ^ (n + 1) * r⌋ ≠ 2 * ⌊(2 : ℝ) ^ n * r⌋)

lemma floor_two_mul_bounds (y : ℝ) : 2 * ⌊y⌋ ≤ ⌊2 * y⌋ ∧ ⌊2 * y⌋ ≤ 2 * ⌊y⌋ + 1 := by
  have h1 := Int.floor_le y
  have h2 := Int.lt_floor_add_one y
  constructor
  · apply Int.le_floor.2; push_cast; linarith
  · have : ⌊2 * y⌋ < 2 * ⌊y⌋ + 2 := by
      apply Int.floor_lt.2; push_cast; linarith
    omega

lemma bit_greedy (r : ℝ) (n : ℕ) :
    (bit (greedy r n) : ℤ) = ⌊(2 : ℝ) ^ (n + 1) * r⌋ - 2 * ⌊(2 : ℝ) ^ n * r⌋ := by
  have hb := floor_two_mul_bounds ((2 : ℝ) ^ n * r)
  have he : (2 : ℝ) ^ (n + 1) * r = 2 * ((2 : ℝ) ^ n * r) := by ring
  rw [he]
  simp only [greedy, bit, he]
  by_cases hc : ⌊2 * ((2 : ℝ) ^ n * r)⌋ = 2 * ⌊(2 : ℝ) ^ n * r⌋
  · simp [hc]
  · simp [hc]; omega

lemma blk_greedy {r : ℝ} (h0 : 0 ≤ r) (h1 : r < 1) (n : ℕ) :
    (blk (greedy r) 0 n : ℤ) = ⌊(2 : ℝ) ^ n * r⌋ := by
  induction n with
  | zero =>
    simp only [blk_zero, Nat.cast_zero, pow_zero, one_mul]
    exact (Int.floor_eq_zero_iff.2 ⟨h0, h1⟩).symm
  | succ n ih =>
    rw [blk_succ, zero_add]
    push_cast
    rw [ih, bit_greedy]
    ring

lemma isExp_greedy {r : ℝ} (h0 : 0 ≤ r) (h1 : r < 1) : IsExp (greedy r) r := by
  intro n
  have h := blk_greedy h0 h1 n
  have hf1 := Int.floor_le ((2 : ℝ) ^ n * r)
  have hf2 := Int.lt_floor_add_one ((2 : ℝ) ^ n * r)
  have : ((blk (greedy r) 0 n : ℤ) : ℝ) = (blk (greedy r) 0 n : ℝ) := by push_cast; rfl
  rw [← h] at hf1 hf2
  push_cast at hf1 hf2
  constructor <;> linarith

/-- A real number in the dyadic interval of a prefix has a greedy expansion with that prefix. -/
lemma greedy_mem_cylinder (v : ℕ → Bool) (L : ℕ) {r : ℝ}
    (hr₀ : (blk v 0 L : ℝ) ≤ 2 ^ L * r) (hr₁ : 2 ^ L * r < blk v 0 L + 1) :
    0 ≤ r ∧ r < 1 ∧ greedy r ∈ cylinder v L := by
  have h2 : (0 : ℝ) < 2 ^ L := by positivity
  have hlt : (blk v 0 L : ℝ) + 1 ≤ 2 ^ L := by exact_mod_cast blk_lt v 0 L
  have r0 : 0 ≤ r := by
    by_contra h; push Not at h; nlinarith [(Nat.cast_nonneg (blk v 0 L) : (0 : ℝ) ≤ _)]
  have r1 : r < 1 := by
    by_contra h; push Not at h; nlinarith
  refine ⟨r0, r1, ?_⟩
  rw [mem_cylinder_iff]
  have hfl : ⌊(2 : ℝ) ^ L * r⌋ = (blk v 0 L : ℤ) := by
    rw [Int.floor_eq_iff]; push_cast; exact ⟨hr₀, hr₁⟩
  have heq : blk (greedy r) 0 L = blk v 0 L := by
    have := blk_greedy r0 r1 L
    rw [hfl] at this
    exact_mod_cast this
  intro i hi
  simpa using (blk_eq_iff.1 heq) i hi

/-! ### Nowhere dense sets in the Cantor space -/

/-- A closed set such that every cylinder contains a point outside it is nowhere dense. -/
lemma isNowhereDense_of_cylinder {A : Set (ℕ → Bool)} (hA : IsClosed A)
    (h : ∀ (x : ℕ → Bool) (L : ℕ), ∃ y ∈ cylinder x L, y ∉ A) : IsNowhereDense A := by
  rw [hA.isNowhereDense_iff, eq_empty_iff_forall_notMem]
  intro z hz
  obtain ⟨_, ⟨x, L, rfl⟩, -, hsub⟩ :=
    (isTopologicalBasis_cylinders (fun _ : ℕ => Bool)).exists_subset_of_mem_open hz
      isOpen_interior
  obtain ⟨y, hy, hyA⟩ := h x L
  exact hyA (interior_subset (hsub hy))

/-- A point outside a closed set has a cylinder neighbourhood disjoint from the set. -/
lemma exists_cylinder_disjoint {A : Set (ℕ → Bool)} (hA : IsClosed A) {y : ℕ → Bool}
    (hy : y ∉ A) : ∃ L, ∀ z ∈ cylinder y L, z ∉ A := by
  obtain ⟨_, ⟨x, L, rfl⟩, hyc, hsub⟩ :=
    (isTopologicalBasis_cylinders (fun _ : ℕ => Bool)).exists_subset_of_mem_open
      (show y ∈ Aᶜ from hy) hA.isOpen_compl
  refine ⟨L, fun z hz => hsub ?_⟩
  rw [mem_cylinder_iff] at hz hyc ⊢
  intro i hi
  rw [hz i hi, hyc i hi]

/-! ### The meagre sets `B s q` -/

/-- Sequences that, for all large `n`, differ from `q` somewhere on `[s n, s (n + 1))`. -/
def B (s : ℕ → ℕ) (q : ℕ → Bool) : Set (ℕ → Bool) :=
  {v | ∀ᶠ n in atTop, ∃ i, s n ≤ i ∧ i < s (n + 1) ∧ v i ≠ q i}

lemma isClosed_differOn (q : ℕ → Bool) (a b : ℕ) :
    IsClosed {v : ℕ → Bool | ∃ i, a ≤ i ∧ i < b ∧ v i ≠ q i} := by
  have : {v : ℕ → Bool | ∃ i, a ≤ i ∧ i < b ∧ v i ≠ q i} =
      ⋃ i ∈ Finset.Ico a b, {v | v i ≠ q i} := by
    ext v; simp [and_assoc]
  rw [this]
  refine (Finset.Ico a b).finite_toSet.isClosed_biUnion fun i _ => ?_
  have hc : Continuous fun v : ℕ → Bool => v i := continuous_apply i
  exact (isClosed_discrete ({q i}ᶜ : Set Bool)).preimage hc

/-- `B s q` is meagre when `s` is strictly increasing. -/
lemma isMeagre_B {s : ℕ → ℕ} (hs : StrictMono s) (q : ℕ → Bool) : IsMeagre (B s q) := by
  have hcov : B s q ⊆ ⋃ N : ℕ, ⋂ n ∈ Ici N,
      {v : ℕ → Bool | ∃ i, s n ≤ i ∧ i < s (n + 1) ∧ v i ≠ q i} := by
    intro v hv
    obtain ⟨N, hN⟩ := eventually_atTop.1 hv
    exact mem_iUnion.2 ⟨N, mem_iInter₂.2 fun n hn => hN n hn⟩
  refine IsMeagre.mono hcov (isMeagre_iUnion fun N => IsNowhereDense.isMeagre ?_)
  have hcl : IsClosed (⋂ n ∈ Ici N,
      {v : ℕ → Bool | ∃ i, s n ≤ i ∧ i < s (n + 1) ∧ v i ≠ q i}) :=
    isClosed_biInter fun n _ => isClosed_differOn q _ _
  refine isNowhereDense_of_cylinder hcl fun x L => ?_
  refine ⟨fun i => if i < L then x i else q i, ?_, ?_⟩
  · rw [mem_cylinder_iff]; intro i hi; simp [hi]
  · intro hmem
    have hn := mem_iInter₂.1 hmem (max N L) (mem_Ici.2 (le_max_left _ _))
    obtain ⟨i, hi₁, hi₂, hne⟩ := hn
    have hL : L ≤ i := le_trans (le_trans (le_max_right N L) (hs.id_le _)) hi₁
    simp [show ¬ i < L by omega] at hne

/-! ### Every meagre set lies in some `B s q` -/

/-- Splice the prefix `p` (positions below `L`) with the sequence `u` (positions from `L` on). -/
def splice (p u : ℕ → Bool) (L : ℕ) : ℕ → Bool := fun i => if i < L then p i else u i

/-- One extension step: for a closed nowhere dense set `F`, a length `L` and a finite set of
prefixes, there is a longer word extending past `L` such that every listed prefix followed by
this word gives a cylinder missing `F`. -/
lemma exists_ext_finset {F : Set (ℕ → Bool)} (hF : IsClosed F) (hFn : IsNowhereDense F) (L : ℕ)
    (Ps : Finset (ℕ → Bool)) :
    ∃ L' ≥ L, ∃ u : ℕ → Bool, ∀ p ∈ Ps, ∀ z ∈ cylinder (splice p u L) L', z ∉ F := by
  classical
  induction Ps using Finset.induction_on with
  | empty => exact ⟨L, le_rfl, fun _ => false, by simp⟩
  | insert p Ps hp ih =>
    obtain ⟨L', hL', u, hu⟩ := ih
    -- the cylinder of `splice p u L` of length `L'` is not contained in `F`
    have hnot : ∃ y ∈ cylinder (splice p u L) L', y ∉ F := by
      by_contra hcon
      push Not at hcon
      have hsub : cylinder (splice p u L) L' ⊆ interior F :=
        interior_maximal hcon (isOpen_cylinder _ _ _)
      rw [← hF.closure_eq] at hsub
      rw [hFn] at hsub
      exact hsub (self_mem_cylinder _ _)
    obtain ⟨y, hy, hyF⟩ := hnot
    obtain ⟨L'', hL''⟩ := exists_cylinder_disjoint hF hyF
    refine ⟨max L' L'', le_trans hL' (le_max_left _ _), y, ?_⟩
    rw [mem_cylinder_iff] at hy
    intro p' hp' z hz
    rw [mem_cylinder_iff] at hz
    rcases Finset.mem_insert.1 hp' with rfl | hp'
    · apply hL'' z
      rw [mem_cylinder_iff]
      intro i hi
      rw [hz i (lt_of_lt_of_le hi (le_max_right _ _))]
      by_cases hiL : i < L
      · have := hy i (lt_of_lt_of_le hiL hL')
        simp only [splice, hiL, ↓reduceIte] at this ⊢
        exact this.symm
      · simp [splice, hiL]
    · apply hu p' hp' z
      rw [mem_cylinder_iff]
      intro i hi
      rw [hz i (lt_of_lt_of_le hi (le_max_left _ _))]
      by_cases hiL : i < L
      · simp [splice, hiL]
      · have := hy i hi
        simp only [splice, hiL, ↓reduceIte] at this ⊢
        exact this

/-- The extension step for all prefixes at once. -/
lemma exists_ext {F : Set (ℕ → Bool)} (hF : IsClosed F) (hFn : IsNowhereDense F) (L : ℕ) :
    ∃ L' > L, ∃ u : ℕ → Bool, ∀ p : ℕ → Bool, ∀ z ∈ cylinder (splice p u L) L', z ∉ F := by
  classical
  -- representatives of all prefixes of length `L`
  let rep : (Fin L → Bool) → (ℕ → Bool) := fun w i => if h : i < L then w ⟨i, h⟩ else false
  obtain ⟨L', hL', u, hu⟩ := exists_ext_finset hF hFn L (Finset.univ.image rep)
  refine ⟨L' + 1, by omega, u, fun p z hz => ?_⟩
  have hrep : splice p u L = splice (rep fun i => p i) u L := by
    funext i
    by_cases hi : i < L <;> simp [splice, rep, hi]
  apply hu (rep fun i => p i) (Finset.mem_image_of_mem _ (Finset.mem_univ _)) z
  rw [← hrep]
  rw [mem_cylinder_iff] at hz ⊢
  exact fun i hi => hz i (by omega)

/-- Every meagre subset of the Cantor space lies in some `B s q` with `s` strictly increasing
(Bartoszyński–Judah, *Set Theory*, Theorem 2.2.4). -/
theorem exists_B_of_isMeagre {M : Set (ℕ → Bool)} (hM : IsMeagre M) :
    ∃ s : ℕ → ℕ, StrictMono s ∧ s 0 = 0 ∧ ∃ q : ℕ → Bool, M ⊆ B s q := by
  classical
  obtain ⟨S, hSn, hSc, hMS⟩ := isMeagre_iff_countable_union_isNowhereDense.1 hM
  -- an increasing sequence of closed nowhere dense sets covering `M`
  obtain ⟨F, hF⟩ : ∃ F : ℕ → Set (ℕ → Bool), S ⊆ range F ∨ S = ∅ := by
    rcases S.eq_empty_or_nonempty with h | h
    · exact ⟨fun _ => ∅, Or.inr h⟩
    · obtain ⟨F, hF⟩ := hSc.exists_eq_range h
      exact ⟨F, Or.inl hF.le⟩
  let G : ℕ → Set (ℕ → Bool) := fun n =>
    ⋃ k ∈ Finset.range (n + 1), if F k ∈ S then closure (F k) else ∅
  have hGc : ∀ n, IsClosed (G n) := fun n =>
    (Finset.range (n + 1)).finite_toSet.isClosed_biUnion fun k _ => by
      split_ifs
      · exact isClosed_closure
      · exact isClosed_empty
  have hGn : ∀ n, IsNowhereDense (G n) := fun n =>
    IsNowhereDense.biUnion fun k _ => by
      split_ifs with h
      · exact (hSn _ h).closure
      · exact isNowhereDense_empty
  have hGmono : ∀ {m n}, m ≤ n → G m ⊆ G n := by
    intro m n hmn v hv
    simp only [G, mem_iUnion, Finset.mem_range] at hv ⊢
    obtain ⟨k, hk, hv⟩ := hv
    exact ⟨k, by omega, hv⟩
  have hMG : ∀ v ∈ M, ∃ k, v ∈ G k := by
    intro v hv
    obtain ⟨t, htS, hvt⟩ := mem_sUnion.1 (hMS hv)
    rcases hF with hF | hF
    · obtain ⟨k, rfl⟩ := hF htS
      refine ⟨k, mem_iUnion₂.2 ⟨k, Finset.mem_range.2 (by omega), ?_⟩⟩
      simp only [htS, ↓reduceIte]
      exact subset_closure hvt
    · simp [hF] at htS
  -- the extension data
  choose ext hext u hu using fun n L => exists_ext (hGc n) (hGn n) L
  let s : ℕ → ℕ := fun n => Nat.rec (motive := fun _ => ℕ) 0 (fun n sn => ext n sn) n
  have hs0 : s 0 = 0 := rfl
  have hsucc : ∀ n, s (n + 1) = ext n (s n) := fun n => rfl
  have hsmono : StrictMono s := strictMono_nat_of_lt_succ fun n => by
    rw [hsucc]; exact hext n (s n)
  -- the block containing a position
  have hex : ∀ i, ∃ n, i < s (n + 1) := fun i => ⟨i, lt_of_lt_of_le (Nat.lt_succ_self i)
    (hsmono.id_le (i + 1))⟩
  let ι : ℕ → ℕ := fun i => Nat.find (hex i)
  have hι : ∀ i, s (ι i) ≤ i ∧ i < s (ι i + 1) := by
    intro i
    refine ⟨?_, Nat.find_spec (hex i)⟩
    rcases Nat.eq_zero_or_pos (ι i) with h | h
    · rw [h, hs0]; exact Nat.zero_le _
    · have := Nat.find_min (hex i) (show ι i - 1 < ι i by omega)
      rw [Nat.sub_add_cancel h] at this
      omega
  have hιeq : ∀ n i, s n ≤ i → i < s (n + 1) → ι i = n := by
    intro n i h₁ h₂
    obtain ⟨h₃, h₄⟩ := hι i
    by_contra hne
    rcases lt_or_gt_of_ne hne with h | h
    · have := hsmono.monotone (show ι i + 1 ≤ n by omega); omega
    · have := hsmono.monotone (show n + 1 ≤ ι i by omega); omega
  let q : ℕ → Bool := fun i => u (ι i) (s (ι i)) i
  refine ⟨s, hsmono, hs0, q, fun v hv => ?_⟩
  obtain ⟨k, hk⟩ := hMG v hv
  refine eventually_atTop.2 ⟨k, fun n hn => ?_⟩
  by_contra hcon
  push Not at hcon
  have hvG : v ∈ G n := hGmono hn hk
  refine hu n (s n) v v ?_ hvG
  rw [mem_cylinder_iff]
  intro i hi
  rw [← hsucc] at hi
  rcases lt_or_ge i (s n) with his | his
  · simp [splice, his]
  · simp only [splice, show ¬ i < s n by omega, ↓reduceIte]
    have := hcon i his hi
    simp only [q, hιeq n i (by omega) hi] at this
    exact this

/-! ### Preimages of meagre sets of reals -/

/-- The preimage under `val` of a meagre set of reals is meagre. -/
theorem isMeagre_preimage_val {Z : Set ℝ} (hZ : IsMeagre Z) : IsMeagre (val ⁻¹' Z) := by
  obtain ⟨S, hSn, hSc, hZS⟩ := isMeagre_iff_countable_union_isNowhereDense.1 hZ
  have hsub : val ⁻¹' Z ⊆ ⋃ t ∈ S, val ⁻¹' closure t := by
    intro v hv
    obtain ⟨t, htS, hvt⟩ := mem_sUnion.1 (hZS hv)
    exact mem_iUnion₂.2 ⟨t, htS, subset_closure hvt⟩
  refine IsMeagre.mono hsub (isMeagre_biUnion hSc fun t ht => IsNowhereDense.isMeagre ?_)
  refine isNowhereDense_of_cylinder (isClosed_closure.preimage continuous_val) fun x L => ?_
  have h2 : (0 : ℝ) < 2 ^ L := by positivity
  -- the open dyadic interval of the prefix is not inside the closure
  have hnot : ¬ Ioo ((blk x 0 L : ℝ) / 2 ^ L) (((blk x 0 L : ℝ) + 1) / 2 ^ L) ⊆ closure t := by
    intro hsub
    have hint := interior_maximal hsub isOpen_Ioo
    rw [hSn t ht] at hint
    have hne : (Ioo ((blk x 0 L : ℝ) / 2 ^ L) (((blk x 0 L : ℝ) + 1) / 2 ^ L)).Nonempty :=
      nonempty_Ioo.2 (div_lt_div_of_pos_right (by linarith) h2)
    obtain ⟨r, hr⟩ := hne
    exact hint hr
  rw [not_subset] at hnot
  obtain ⟨r, ⟨hr₁, hr₂⟩, hrt⟩ := hnot
  rw [div_lt_iff₀ h2] at hr₁
  rw [lt_div_iff₀ h2] at hr₂
  obtain ⟨r0, r1, hmem⟩ := greedy_mem_cylinder x L (r := r) (by linarith) (by linarith)
  refine ⟨greedy r, hmem, ?_⟩
  simp only [mem_preimage]
  rw [← (isExp_greedy r0 r1).eq_val]
  exact hrt

end TopologyByExample.OpenProblems.Solutions.TbeOp1756

end
end _Consolidated_020

-- Source: TbeOp1772/Fibers.lean
section _Consolidated_021

/-!
# Uniform measure bounds on compact families of fibers

An open, increasing sequence in a product of compact metrizable spaces can cover almost
every point of each vertical fiber. Compactness of the base makes the approximation uniform.
Using a summable error in successive rows then gives a conull set of eventual coverage in
every vertical fiber.

This file was written by Codex (OpenAI’s GPT-6) under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Filter MeasureTheory Topology
open scoped ENNReal
namespace TopologyByExample.OpenProblems.Solutions.TbeOp1772

variable {B F : Type*} [TopologicalSpace B] [CompactSpace B] [TopologicalSpace F]
  [T2Space F] [MeasurableSpace F] [OpensMeasurableSpace F]
  (μ : Measure F) [IsFiniteMeasure μ] [Measure.InnerRegularCompactLTTop μ]

/-- A countable increasing family of open sets which covers almost every point of
every vertical fiber contains one term covering all but a uniformly small measure in each fiber. -/
theorem uniform_stage (U : ℕ → Set (B × F)) (ho : ∀ n, IsOpen (U n)) (hm : Monotone U)
    (h : ∀ x, ∀ᵐ y ∂μ, ∃ n, (x, y) ∈ U n) {ε : ℝ≥0∞} (he : ε ≠ 0) :
    ∃ m, ∀ x, μ {y | (x, y) ∉ U m} < ε := by
  let good (m : ℕ) : Set B := {x | ∃ K : Set F, IsCompact K ∧ μ Kᶜ < ε ∧
    ∀ y ∈ K, (x, y) ∈ U m}
  have hopen (m : ℕ) : IsOpen (good m) := by
    apply isOpen_iff_mem_nhds.mpr
    rintro x ⟨K, hK, hμ, hsub⟩
    obtain ⟨V, W, hVo, _, hx, hW, hVW⟩ :=
      generalized_tube_lemma (isCompact_singleton (x := x)) hK (ho m)
        (by rintro ⟨a, b⟩ ⟨ha, hb⟩; obtain rfl : a = x := ha; exact hsub b hb)
    exact Filter.mem_of_superset (hVo.mem_nhds (hx (mem_singleton x)))
      (fun a ha ↦ ⟨K, hK, hμ, fun b hb ↦ hVW ⟨ha, hW hb⟩⟩)
  have hmono : Monotone good := fun i j hij x ⟨K, hK, hμ, hsub⟩ ↦
    ⟨K, hK, hμ, fun y hy ↦ hm hij (hsub y hy)⟩
  have allgood : (univ : Set B) ⊆ ⋃ m, good m := by
    intro x _
    let S (m : ℕ) : Set F := (fun y ↦ (x, y)) ⁻¹' U m
    have hS (m : ℕ) : IsOpen (S m) := (ho m).preimage (continuous_const.prodMk continuous_id)
    have hc : ⋃ m, S m =ᵐ[μ] univ := by
      filter_upwards [h x] with y hy
      exact ⟨fun _ ↦ trivial, fun _ ↦ mem_iUnion.mpr hy⟩
    obtain ⟨K, hKsub, hK, hμ⟩ := (isOpen_iUnion hS).measurableSet.exists_isCompact_sdiff_lt
      (measure_ne_top μ _) he
    have hdiff : (⋃ m, S m) \ K =ᵐ[μ] Kᶜ := by
      filter_upwards [hc] with y hy
      change (y ∈ (⋃ m, S m) ∧ y ∉ K) ↔ (y ∉ K)
      have : y ∈ ⋃ m, S m := hy.mpr trivial
      simp [this]
    obtain ⟨m, hmK⟩ := hK.elim_directed_cover S hS hKsub
      (Monotone.directed_le (fun _ _ hij ↦ preimage_mono (hm hij)))
    exact mem_iUnion.mpr ⟨m, K, hK, (measure_congr hdiff) ▸ hμ, fun _ hy ↦ hmK hy⟩
  obtain ⟨m, hcov⟩ := isCompact_univ.elim_directed_cover good hopen allgood hmono.directed_le
  refine ⟨m, fun x ↦ ?_⟩
  obtain ⟨K, _, hμ, hK⟩ := hcov (mem_univ x)
  have hsub : {y | (x, y) ∉ U m} ⊆ Kᶜ := fun y hy hyK ↦ hy (hK y hyK)
  exact (measure_mono hsub).trans_lt hμ

/-- One finite bound per row suffices eventually on a conull subset of each fiber. -/
theorem uniform_diagonal (U : ℕ → ℕ → Set (B × F))
    (ho : ∀ n m, IsOpen (U n m)) (hm : ∀ n, Monotone (U n))
    (h : ∀ n x, ∀ᵐ y ∂μ, ∃ m, (x, y) ∈ U n m) :
    ∃ g : ℕ → ℕ, ∀ x, ∀ᵐ y ∂μ, ∀ᶠ n in atTop, (x, y) ∈ U n (g n) := by
  obtain ⟨δ, hpos, hsum⟩ :=
    ENNReal.exists_pos_sum_of_countable' (show (∞ : ℝ≥0∞) ≠ 0 by simp) ℕ
  choose g hg using fun n ↦ uniform_stage μ (U n) (ho n) (hm n) (h n) (hpos n).ne'
  refine ⟨g, fun x ↦ ?_⟩
  have hfin := (tsum_le_tsum (fun n ↦ (hg n x).le)).trans_lt hsum
  simpa using ae_eventually_notMem (μ := μ) (s := fun n ↦ {y | (x, y) ∉ U n (g n)}) hfin.ne

end TopologyByExample.OpenProblems.Solutions.TbeOp1772

end
end _Consolidated_021

-- Source: TbeOp1772/Parameters.lean
section _Consolidated_022

/-!
# Parameters of the Cantor-square construction

Under CH the countable ordinals enumerate both the points of Cantor space and all
uncountable closed subsets of its square. A Borel isomorphism transports Lebesgue probability
from the unit interval to an atomless probability on Cantor space.

This file was written by Codex (OpenAI’s GPT-6) under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Filter MeasureTheory Function
open Cardinal
open scoped Cardinal
namespace TopologyByExample.OpenProblems.Solutions.TbeOp1772.Parameters

/-- Cantor space. -/
abbrev C := ℕ → Bool
/-- The square of Cantor space. -/
abbrev Z := C × C

/-- Cantor space has cardinality continuum. -/
theorem card_C : #C = 𝔠 := by simp [C]

/-- Cantor space is uncountable. -/
theorem not_countable_C : ¬ Countable C := by
  intro h
  exact (not_le_of_gt aleph0_lt_continuum) (card_C ▸ (mk_le_aleph0_iff.mpr h))

/-- Interleaving the coordinates identifies the Cantor square with Cantor space. -/
theorem square_homeo : Nonempty (Z ≃ₜ C) :=
  ⟨(Homeomorph.sumPiEquivProdPi ℕ ℕ (fun _ ↦ Bool)).symm.trans
    (Homeomorph.piCongrLeft (Y := fun _ : ℕ ↦ Bool) Equiv.natSumNatEquivNat)⟩

/-- Cantor space carries an atomless Borel probability measure. -/
theorem exists_measure : ∃ μ : Measure C, IsProbabilityMeasure μ ∧ NullSingletonClass μ := by
  have hI : ¬ Countable unitInterval := by
    intro h
    have hc : (univ : Set unitInterval).Countable := countable_univ
    have hm : (volume : Measure unitInterval) univ = 0 := hc.measure_zero _
    simp at hm
  let e := PolishSpace.measurableEquivNatBoolOfNotCountable hI
  refine ⟨volume.map e, Measure.isProbabilityMeasure_map_iff e.measurable.aemeasurable |>.2
    inferInstance, ⟨fun y ↦ ?_⟩⟩
  rw [Measure.map_apply e.measurable (measurableSet_singleton _)]
  have he : e ⁻¹' {y} = {e.symm y} := by
    ext a
    exact e.toEquiv.eq_symm_apply.symm
  rw [he, measure_singleton]

/-- CH gives an enumeration of Cantor space by the countable ordinals. -/
theorem exists_points (hCH : Cardinal.continuum.{0} = aleph 1) :
    ∃ x : OmegaOne → C, Surjective x := by
  have h : #C ≤ #OmegaOne := by rw [card_C, OrdinalCardinalities.omegaOne, hCH]
  obtain ⟨e⟩ := h
  exact ⟨invFun e, (leftInverse_invFun e.injective).surjective⟩

/-- CH gives an enumeration of the uncountable closed sets of the Cantor square. -/
theorem exists_closed (hCH : Cardinal.continuum.{0} = aleph 1) :
    ∃ H : OmegaOne → Set Z, (∀ a, ¬ (H a).Countable) ∧
      ∀ s : Set Z, IsClosed s → ¬ s.Countable → ∃ a, H a = s := by
  classical
  obtain ⟨V, hs⟩ := LuzinGeneric.exists_openSequences_enumeration (Y := Z) hCH
  have hu : ¬ (univ : Set Z).Countable := by
    intro h
    have : Countable Z := countable_univ_iff.mp h
    exact not_countable_C ((show Surjective (Prod.fst : Z → C) from Prod.fst_surjective).countable)
  let H (a : OmegaOne) :=
    if (↑(V a 0 0) : Set Z)ᶜ.Countable then Set.univ else (↑(V a 0 0) : Set Z)ᶜ
  refine ⟨H, fun a ↦ ?_, fun s hc hn ↦ ?_⟩
  · dsimp [H]
    split <;> assumption
  · obtain ⟨a, ha⟩ := hs (fun _ _ ↦ ⟨sᶜ, hc.isOpen_compl⟩)
    exact ⟨a, by simp [H, ha, hn]⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp1772.Parameters

end
end _Consolidated_022

-- Source: TbeOp1835/Setup.lean
section _Consolidated_023

/-!
# Point-set preliminaries for a non-Baire Wijsman hyperspace

* A space which is not Baire has a nonempty open set covered by countably many closed sets with
  empty interior (`exists_meagre_open`); such an open set has at least two points
  (`exists_ne_of_meagre`), and the closure of such an open set is not compact
  (`not_isCompact_closure`), as compact Hausdorff spaces are Baire.
* In a metric space, a closed set which is not compact contains an injective sequence with no
  accumulation point (`exists_discrete_seq`), and each of its points has a ball containing no
  other point of the sequence (`exists_isolating_radius`).
* The functions `cap F` (a truncated distance to `F`) and `bump q r b` (a peak of height `1` at
  `q`, equal to `-b` off the ball `B(q, r)`), used to build a new compatible metric.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Metric Topology Filter

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1835

variable {X : Type*}

section Top

variable [TopologicalSpace X]

/-- A space which is not Baire contains a nonempty open set covered by countably many closed sets
with empty interior. -/
theorem exists_meagre_open (h : ¬ BaireSpace X) :
    ∃ M : Set X, IsOpen M ∧ M.Nonempty ∧ ∃ H : ℕ → Set X, (∀ n, IsClosed (H n)) ∧
      (∀ n, interior (H n) = ∅) ∧ M ⊆ ⋃ n, H n := by
  by_contra hc
  refine h ⟨fun f hfo hfd => ?_⟩
  rw [dense_iff_inter_open]
  intro M hM hMne
  by_contra hempty
  refine hc ⟨M, hM, hMne, fun n => (f n)ᶜ, fun n => (hfo n).isClosed_compl,
    fun n => interior_eq_empty_iff_dense_compl.2 (by rw [compl_compl]; exact hfd n), ?_⟩
  intro x hx
  by_contra hx'
  simp only [mem_iUnion, mem_compl_iff, not_exists, not_not] at hx'
  exact hempty ⟨x, hx, mem_iInter.2 hx'⟩

/-- An open set covered by countably many sets with empty interior is not a singleton. -/
theorem exists_ne_of_meagre {M : Set X} (hM : IsOpen M) {H : ℕ → Set X}
    (hH : ∀ n, interior (H n) = ∅) (hMH : M ⊆ ⋃ n, H n) {u : X} (hu : u ∈ M) :
    ∃ v ∈ M, v ≠ u := by
  by_contra hc
  push Not at hc
  obtain ⟨n, hn⟩ := mem_iUnion.1 (hMH hu)
  have hMu : M ⊆ H n := fun y hy => (hc y hy) ▸ hn
  have := interior_mono hMu
  rw [hH n, hM.interior_eq] at this
  exact this hu

/-- The closure of a nonempty open set covered by countably many closed sets with empty interior
is not compact. -/
theorem not_isCompact_closure [T2Space X] {W : Set X} (hW : IsOpen W) (hWne : W.Nonempty)
    {H : ℕ → Set X} (hHc : ∀ n, IsClosed (H n)) (hH : ∀ n, interior (H n) = ∅)
    (hWH : W ⊆ ⋃ n, H n) : ¬ IsCompact (closure W) := by
  intro hK
  have : CompactSpace (closure W) := isCompact_iff_compactSpace.1 hK
  let f : ℕ → Set (closure W) := fun n => ((↑) ⁻¹' H n)ᶜ
  have hfo : ∀ n, IsOpen (f n) := fun n =>
    ((hHc n).preimage continuous_subtypeVal).isOpen_compl
  have hfd : ∀ n, Dense (f n) := by
    intro n
    rw [dense_iff_inter_open]
    rintro G hG ⟨y, hy⟩
    obtain ⟨G', hG', rfl⟩ := isOpen_induced_iff.1 hG
    obtain ⟨w, hwG, hwW⟩ := mem_closure_iff.1 y.property G' hG' hy
    have hnot : ¬ G' ∩ W ⊆ H n := by
      intro hsub
      have := interior_mono hsub
      rw [hH n, (hG'.inter hW).interior_eq] at this
      exact this ⟨hwG, hwW⟩
    obtain ⟨z, hz, hzH⟩ := not_subset.1 hnot
    exact ⟨⟨z, subset_closure hz.2⟩, hz.1, hzH⟩
  have hd := dense_iInter_of_isOpen_nat hfo hfd
  obtain ⟨w, hw⟩ := hWne
  have hWo : IsOpen (((↑) : closure W → X) ⁻¹' W) := hW.preimage continuous_subtypeVal
  obtain ⟨z, hzW, hz⟩ := hd.inter_open_nonempty _ hWo ⟨⟨w, subset_closure hw⟩, hw⟩
  obtain ⟨n, hn⟩ := mem_iUnion.1 (hWH hzW)
  exact mem_iInter.1 hz n hn

end Top

section Metric

variable [MetricSpace X]

/-- A closed set which is not compact in a metric space contains an injective sequence with no
accumulation point: every ball contains only finitely many of its terms. -/
theorem exists_discrete_seq {K : Set X} (hKc : IsClosed K) (hK : ¬ IsCompact K) :
    ∃ q : ℕ → X, Function.Injective q ∧ (∀ j, q j ∈ K) ∧
      ∀ a : X, ∃ δ > 0, {j | q j ∈ ball a δ}.Finite := by
  rw [isCompact_iff_isSeqCompact, IsSeqCompact] at hK
  push Not at hK
  obtain ⟨x, hxK, hx⟩ := hK
  have hloc : ∀ a : X, ∃ δ > 0, {j | x j ∈ ball a δ}.Finite := by
    intro a
    by_cases ha : a ∈ K
    · have hnc : ¬ MapClusterPt a atTop x := fun hc => by
        obtain ⟨φ, hφ, ht⟩ := hc.tendsto_subseq
        exact hx a ha φ hφ ht
      rw [mapClusterPt_iff_frequently] at hnc
      push Not at hnc
      obtain ⟨s, hs, hev⟩ := hnc
      obtain ⟨δ, hδ, hδs⟩ := Metric.mem_nhds_iff.1 hs
      refine ⟨δ, hδ, ?_⟩
      obtain ⟨N, hN⟩ := eventually_atTop.1 hev
      refine (finite_lt_nat N).subset fun j hj => ?_
      by_contra hjN
      exact hN j (not_lt.1 hjN) (hδs hj)
    · obtain ⟨δ, hδ, hδK⟩ := Metric.isOpen_iff.1 hKc.isOpen_compl a ha
      refine ⟨δ, hδ, finite_empty.subset fun j hj => hδK hj (hxK j)⟩
  have hinf : (range x).Infinite := by
    intro hfin
    have : Finite (range x) := hfin.to_subtype
    obtain ⟨⟨y, _⟩, hy⟩ := Finite.exists_infinite_fiber (rangeFactorization x)
    obtain ⟨δ, hδ, hfin'⟩ := hloc y
    refine (Set.infinite_coe_iff.1 hy).mono ?_ hfin'
    intro j hj
    have hj' : x j = y := congrArg Subtype.val hj
    simp [hj', hδ]
  let e := hinf.natEmbedding
  refine ⟨fun j => (e j : X), fun i j h => e.injective (Subtype.ext h), fun j => ?_, fun a => ?_⟩
  · obtain ⟨i, hi⟩ := (e j).property
    change (e j : X) ∈ K
    rw [← hi]
    exact hxK i
  · obtain ⟨δ, hδ, hfin⟩ := hloc a
    refine ⟨δ, hδ, ((hfin.image x).preimage
      (fun i _ j _ h => e.injective (Subtype.ext h))).subset fun j hj => ?_⟩
    obtain ⟨i, hi⟩ := (e j).property
    exact ⟨i, by simpa [hi] using hj, hi⟩

/-- A point of an injective sequence with no accumulation point has a ball containing no other
term of the sequence. -/
theorem exists_isolating_radius {q : ℕ → X} (hq : Function.Injective q)
    (hloc : ∀ a : X, ∃ δ > 0, {j | q j ∈ ball a δ}.Finite) (j : ℕ) :
    ∃ ε > 0, ∀ i, q i ∈ ball (q j) ε → i = j := by
  obtain ⟨δ, hδ, hfin⟩ := hloc (q j)
  let G := q '' ({i | q i ∈ ball (q j) δ} \ {j})
  have hG : IsClosed G := ((hfin.sdiff).image q).isClosed
  have hqG : q j ∉ G := by
    rintro ⟨i, ⟨_, hij⟩, hqi⟩
    exact hij (hq hqi)
  obtain ⟨ε, hε, hεG⟩ := Metric.isOpen_iff.1 hG.isOpen_compl (q j) hqG
  refine ⟨min δ ε, lt_min hδ hε, fun i hi => ?_⟩
  by_contra hij
  exact hεG (ball_subset_ball (min_le_right _ _) hi)
    ⟨i, ⟨ball_subset_ball (min_le_left _ _) hi, hij⟩, rfl⟩

open scoped Classical in
/-- The distance to `F` truncated at `1 / 4`, or the constant `1 / 4` when `F` is empty. -/
noncomputable def cap (F : Set X) (x : X) : ℝ :=
  if F = ∅ then 1 / 4 else min (1 / 4) (infDist x F)

/-- The function `cap F` is nonnegative. -/
theorem cap_nonneg (F : Set X) (x : X) : 0 ≤ cap F x := by
  unfold cap
  split_ifs
  · norm_num
  · exact le_min (by norm_num) infDist_nonneg

/-- The function `cap F` is at most `1 / 4`. -/
theorem cap_le (F : Set X) (x : X) : cap F x ≤ 1 / 4 := by
  unfold cap
  split_ifs
  · exact le_rfl
  · exact min_le_left _ _

/-- The function `cap F` vanishes on `F`. -/
theorem cap_eq_zero {F : Set X} {x : X} (hx : x ∈ F) : cap F x = 0 := by
  have hF : F ≠ ∅ := Set.ne_empty_iff_nonempty.2 ⟨x, hx⟩
  simp [cap, hF, infDist_zero_of_mem hx]

/-- The function `cap F` is positive off a closed set `F`. -/
theorem cap_pos {F : Set X} (hF : IsClosed F) {x : X} (hx : x ∉ F) : 0 < cap F x := by
  unfold cap
  split_ifs with h
  · norm_num
  · exact lt_min (by norm_num) ((hF.notMem_iff_infDist_pos (Set.ne_empty_iff_nonempty.1 h)).1 hx)

/-- The function `cap F` is `1`-Lipschitz. -/
theorem dist_cap_le (F : Set X) (x y : X) : dist (cap F x) (cap F y) ≤ dist x y := by
  have hL : LipschitzWith 1 (cap F) := by
    unfold cap
    split_ifs
    · exact (LipschitzWith.const _).weaken (by norm_num)
    · exact (lipschitz_infDist_pt F).const_min _
  simpa using hL.dist_le_mul x y

/-- The function `cap F` is continuous. -/
theorem continuous_cap (F : Set X) : Continuous (cap F) :=
  continuous_iff_continuousAt.2 fun x =>
    Metric.tendsto_nhds.2 fun ε hε => Metric.eventually_nhds_iff.2
      ⟨ε, hε, fun y hy => (dist_cap_le F y x).trans_lt hy⟩

/-- A peak of height `1` at `q`, equal to `-b` outside the ball `B(q, r)` when `0 ≤ b ≤ 1 / 4`. -/
noncomputable def bump (q : X) (r : ℝ) (b : X → ℝ) (x : X) : ℝ :=
  max (1 - 5 / 4 / r * dist x q) (- b x)

/-- Outside the ball `B(q, r)`, `bump q r b` equals `-b` when `b ≤ 1 / 4`. -/
theorem bump_eq_of_le {q : X} {r : ℝ} (hr : 0 < r) {b : X → ℝ} {x : X} (hb : b x ≤ 1 / 4)
    (h : r ≤ dist x q) : bump q r b x = - b x := by
  unfold bump
  refine max_eq_right ?_
  have : 5 / 4 ≤ 5 / 4 / r * dist x q := by
    rw [div_mul_eq_mul_div, le_div_iff₀ hr]
    nlinarith
  linarith

/-- The function `bump q r b` takes the value `1` at `q` when `b q ≥ 0`. -/
theorem bump_self (q : X) (r : ℝ) {b : X → ℝ} (hb : 0 ≤ b q) : bump q r b q = 1 := by
  unfold bump
  rw [dist_self, mul_zero, sub_zero]
  exact max_eq_left (by linarith)

/-- The function `bump q r b` takes values in `[-1/4, 1]` when `0 ≤ b ≤ 1 / 4`. -/
theorem bump_mem (q : X) {r : ℝ} (hr : 0 < r) {b : X → ℝ} {x : X} (hb₀ : 0 ≤ b x)
    (hb₁ : b x ≤ 1 / 4) : - (1 / 4) ≤ bump q r b x ∧ bump q r b x ≤ 1 := by
  unfold bump
  refine ⟨le_max_of_le_right (by linarith), max_le ?_ (by linarith)⟩
  have : 0 ≤ 5 / 4 / r * dist x q := by positivity
  linarith

/-- The function `bump q r b` is continuous when `b` is. -/
theorem continuous_bump (q : X) (r : ℝ) {b : X → ℝ} (hb : Continuous b) :
    Continuous (bump q r b) :=
  (continuous_const.sub (continuous_const.mul (continuous_id.dist continuous_const))).max hb.neg

end Metric

end TopologyByExample.OpenProblems.Solutions.TbeOp1835

end
end _Consolidated_023

-- Source: TbeOp1912/Construction.lean
section _Consolidated_024

/-!
# Two sequential group topologies whose join is not sequential

Let `Mat` be the group of row-finite matrices `ℕ → ℕ → ZMod 2` (all but finitely many rows
vanish), the direct sum of countably many Cantor groups `2^ℕ`. We put two Hausdorff group
topologies on `Mat`:

* `t₁`, the box topology, with the open subgroups `{f | ∀ i, ∀ j < m i, f i j = 0}`
  (`m : ℕ → ℕ`) as a base at `0`;
* `t₂`, the topology in which each summand is discrete, with the open subgroups
  `{f | ∀ i < n, f i = 0}` (`n : ℕ`) as a base at `0`.

The topology `t₂` is first countable, hence sequential. The topology `t₁` is sequential: if `F`
is sequentially closed and `x ∉ F`, a recursion on the rows, using sequential compactness of
`ℕ → ℕ → ZMod 2`, produces `m` with `x + N(m)` disjoint from `F`. A sequence converging in both
topologies is eventually constant, so `{0}ᶜ` is sequentially closed in `t₁ ⊓ t₂` (the coarsest
topology finer than both), while `{0}` is not open there. Hence `t₁ ⊓ t₂` is not sequential.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1912

/-- The row-finite matrices with entries in `ZMod 2`: all but finitely many rows vanish. -/
def rowFinite : AddSubgroup (ℕ → ℕ → ZMod 2) where
  carrier := {f | ∃ n, ∀ i, n ≤ i → f i = 0}
  zero_mem' := ⟨0, fun _ _ ↦ rfl⟩
  add_mem' := by
    rintro f g ⟨a, ha⟩ ⟨b, hb⟩
    refine ⟨max a b, fun i hi ↦ ?_⟩
    simp [ha i (le_of_max_le_left hi), hb i (le_of_max_le_right hi)]
  neg_mem' := by
    rintro f ⟨a, ha⟩
    exact ⟨a, fun i hi ↦ by simp [ha i hi]⟩

/-- The group of row-finite `ZMod 2`-matrices. -/
abbrev Mat : Type := rowFinite

/-- Two row-finite matrices agree on all rows from some index on. -/
theorem exists_rows_eq (f x : Mat) : ∃ n, ∀ i, n ≤ i → f.val i = x.val i := by
  obtain ⟨a, ha⟩ := f.property
  obtain ⟨b, hb⟩ := x.property
  exact ⟨max a b, fun i hi ↦ by rw [ha i (le_of_max_le_left hi), hb i (le_of_max_le_right hi)]⟩

/-! ### The box topology `t₁` -/

/-- The basic subgroup of the box topology: matrices vanishing in row `i` below column `m i`. -/
def boxNbhd (m : ℕ → ℕ) : Set Mat := {f | ∀ i, ∀ j < m i, f.val i j = 0}

/-- The filter basis of the box topology at `0`. -/
@[instance_reducible]
def boxBasis : AddGroupFilterBasis Mat :=
  addGroupFilterBasisOfComm (range boxNbhd) (range_nonempty _)
    (by
      rintro _ _ ⟨m, rfl⟩ ⟨m', rfl⟩
      refine ⟨_, ⟨fun i ↦ max (m i) (m' i), rfl⟩, fun f hf ↦ ⟨fun i j hj ↦ ?_, fun i j hj ↦ ?_⟩⟩
      · exact hf i j (lt_max_of_lt_left hj)
      · exact hf i j (lt_max_of_lt_right hj))
    (by rintro _ ⟨m, rfl⟩ i j _; rfl)
    (by
      rintro _ ⟨m, rfl⟩
      refine ⟨_, ⟨m, rfl⟩, ?_⟩
      rintro _ ⟨f, hf, g, hg, rfl⟩ i j hj
      simp [hf i j hj, hg i j hj])
    (by
      rintro _ ⟨m, rfl⟩
      refine ⟨_, ⟨m, rfl⟩, fun f hf i j hj ↦ ?_⟩
      simp [hf i j hj])

/-- The box topology on `Mat`. -/
@[instance_reducible]
def t₁ : TopologicalSpace Mat := boxBasis.topology

/-- The box topology is a group topology. -/
theorem isTopologicalAddGroup_t₁ : @IsTopologicalAddGroup Mat t₁ _ :=
  boxBasis.isTopologicalAddGroup

/-- Neighbourhoods of `x` in the box topology: agreement with `x` in row `i` below `m i`. -/
theorem nhds_t₁_basis (x : Mat) :
    (@nhds Mat t₁ x).HasBasis (fun _ : ℕ → ℕ ↦ True)
      (fun m ↦ {f : Mat | ∀ i, ∀ j < m i, f.val i j = x.val i j}) := by
  refine (boxBasis.nhds_hasBasis x).to_hasBasis ?_ ?_
  · rintro _ ⟨m, rfl⟩
    refine ⟨m, trivial, fun f hf ↦ ⟨f - x, fun i j hj ↦ ?_, by simp⟩⟩
    simp [hf i j hj]
  · intro m _
    refine ⟨boxNbhd m, ⟨m, rfl⟩, ?_⟩
    rintro _ ⟨g, hg, rfl⟩ i j hj
    simp [hg i j hj]

/-- The box topology is Hausdorff. -/
theorem t2Space_t₁ : @T2Space Mat t₁ := by
  let := t₁
  rw [boxBasis.t2Space_iff_sInter_subset rfl]
  intro f hf
  refine Subtype.ext (funext fun i ↦ funext fun j ↦ ?_)
  exact hf _ ⟨fun _ ↦ j + 1, rfl⟩ i j (Nat.lt_succ_self j)

/-! ### The topology `t₂` making each summand discrete -/

/-- The basic subgroup of `t₂`: matrices whose first `n` rows vanish. -/
def rowNbhd (n : ℕ) : Set Mat := {f | ∀ i < n, f.val i = 0}

/-- The filter basis of `t₂` at `0`. -/
@[instance_reducible]
def rowBasis : AddGroupFilterBasis Mat :=
  addGroupFilterBasisOfComm (range rowNbhd) (range_nonempty _)
    (by
      rintro _ _ ⟨m, rfl⟩ ⟨m', rfl⟩
      refine ⟨_, ⟨max m m', rfl⟩, fun f hf ↦ ⟨fun i hi ↦ ?_, fun i hi ↦ ?_⟩⟩
      · exact hf i (lt_max_of_lt_left hi)
      · exact hf i (lt_max_of_lt_right hi))
    (by rintro _ ⟨m, rfl⟩ i _; rfl)
    (by
      rintro _ ⟨m, rfl⟩
      refine ⟨_, ⟨m, rfl⟩, ?_⟩
      rintro _ ⟨f, hf, g, hg, rfl⟩ i hi
      simp [hf i hi, hg i hi])
    (by
      rintro _ ⟨m, rfl⟩
      refine ⟨_, ⟨m, rfl⟩, fun f hf i hi ↦ ?_⟩
      simp [hf i hi])

/-- The topology on `Mat` making each summand discrete. -/
@[instance_reducible]
def t₂ : TopologicalSpace Mat := rowBasis.topology

/-- `t₂` is a group topology. -/
theorem isTopologicalAddGroup_t₂ : @IsTopologicalAddGroup Mat t₂ _ :=
  rowBasis.isTopologicalAddGroup

/-- Neighbourhoods of `x` in `t₂`: agreement with `x` on the first `n` rows. -/
theorem nhds_t₂_basis (x : Mat) :
    (@nhds Mat t₂ x).HasBasis (fun _ : ℕ ↦ True)
      (fun n ↦ {f : Mat | ∀ i < n, f.val i = x.val i}) := by
  refine (rowBasis.nhds_hasBasis x).to_hasBasis ?_ ?_
  · rintro _ ⟨n, rfl⟩
    refine ⟨n, trivial, fun f hf ↦ ⟨f - x, fun i hi ↦ ?_, by simp⟩⟩
    simp [hf i hi]
  · intro n _
    refine ⟨rowNbhd n, ⟨n, rfl⟩, ?_⟩
    rintro _ ⟨g, hg, rfl⟩ i hi
    simp [hg i hi]

/-- `t₂` is Hausdorff. -/
theorem t2Space_t₂ : @T2Space Mat t₂ := by
  let := t₂
  rw [rowBasis.t2Space_iff_sInter_subset rfl]
  intro f hf
  exact Subtype.ext (funext fun i ↦ hf _ ⟨i + 1, rfl⟩ i (Nat.lt_succ_self i))

/-- `t₂` is first countable. -/
theorem firstCountableTopology_t₂ : @FirstCountableTopology Mat t₂ :=
  @FirstCountableTopology.mk Mat t₂ fun x ↦ (nhds_t₂_basis x).isCountablyGenerated

/-- `t₂` is sequential. -/
theorem sequentialSpace_t₂ : @SequentialSpace Mat t₂ := by
  let := t₂
  have := firstCountableTopology_t₂
  infer_instance

/-! ### The box topology is sequential -/

/-- The matrices equal to `x` from row `n` on and agreeing with `x` in each row `i < n` below
column `m i`. -/
def boxCyl (x : Mat) (n : ℕ) (m : ℕ → ℕ) : Set Mat :=
  {f | (∀ i, n ≤ i → f.val i = x.val i) ∧ ∀ i < n, ∀ j < m i, f.val i j = x.val i j}

/-- The recursion step: if `F` misses `boxCyl x n m`, some bound `k` in row `n` makes `F` miss
`boxCyl x (n + 1) (update m n k)`. -/
theorem exists_step {F : Set Mat} (hF : @IsSeqClosed Mat t₁ F) {x : Mat} {n : ℕ}
    {m : ℕ → ℕ} (h : ∀ f ∈ F, f ∉ boxCyl x n m) :
    ∃ k, ∀ f ∈ F, f ∉ boxCyl x (n + 1) (update m n k) := by
  by_contra hcon
  push Not at hcon
  choose f hfF hfC using hcon
  let _ : TopologicalSpace (ZMod 2) := ⊥
  have : DiscreteTopology (ZMod 2) := ⟨rfl⟩
  obtain ⟨g, φ, hφ, hlim⟩ := CompactSpace.tendsto_subseq fun k ↦ (f k).val
  have hpt : ∀ i j, ∀ᶠ l in atTop, (f (φ l)).val i j = g i j := fun i j ↦ by
    have := tendsto_pi_nhds.1 (tendsto_pi_nhds.1 hlim i) j
    rwa [nhds_discrete, tendsto_pure] at this
  have hlimeq : ∀ i j, (∀ᶠ l in atTop, (f (φ l)).val i j = x.val i j) → g i j = x.val i j :=
    fun i j hev ↦ by
      obtain ⟨l, h1, h2⟩ := ((hpt i j).and hev).exists
      rw [← h1, h2]
  have hupper : ∀ k i, n < i → (f k).val i = x.val i := fun k i hi ↦ (hfC k).1 i hi
  have hlower : ∀ k i, i < n → ∀ j < m i, (f k).val i j = x.val i j := fun k i hi j hj ↦
    (hfC k).2 i (Nat.lt_succ_of_lt hi) j (by rwa [update_of_ne hi.ne])
  have hrow : ∀ k j, j < k → (f k).val n j = x.val n j := fun k j hj ↦
    (hfC k).2 n (Nat.lt_succ_self n) j (by rwa [update_self])
  have hgx : ∀ i, n ≤ i → g i = x.val i := by
    intro i hi
    funext j
    apply hlimeq
    rcases hi.lt_or_eq with hi | rfl
    · exact Eventually.of_forall fun l ↦ by rw [hupper _ i hi]
    · filter_upwards [hφ.tendsto_atTop.eventually_gt_atTop j] with l hl
      exact hrow _ j hl
  have hgA : g ∈ rowFinite := by
    obtain ⟨a, ha⟩ := x.property
    exact ⟨max a n, fun i hi ↦ by
      rw [hgx i (le_of_max_le_right hi), ha i (le_of_max_le_left hi)]⟩
  set G : Mat := ⟨g, hgA⟩
  have hGC : G ∈ boxCyl x n m :=
    ⟨hgx, fun i hi j hj ↦ hlimeq i j (Eventually.of_forall fun l ↦ hlower _ i hi j hj)⟩
  have hconv : Tendsto (f ∘ φ) atTop (@nhds Mat t₁ G) := by
    refine (nhds_t₁_basis G).tendsto_right_iff.2 fun m' _ ↦ ?_
    have hfin : ∀ᶠ l in atTop, ∀ i ∈ Finset.range (n + 1), ∀ j ∈ Finset.range (m' i),
        (f (φ l)).val i j = g i j := by
      simp only [eventually_all_finset]
      exact fun i _ j _ ↦ hpt i j
    filter_upwards [hfin] with l hl i j hj
    rcases le_or_gt i n with hi | hi
    · exact hl i (Finset.mem_range.2 (Nat.lt_succ_of_le hi)) j (Finset.mem_range.2 hj)
    · change (f (φ l)).val i j = g i j
      rw [hupper _ i hi, hgx i hi.le]
  exact h G (hF (fun l ↦ hfF (φ l)) hconv) hGC

/-- Iterating a choice of bounds: the `n`-th stage fixes the bounds of rows `< n`. -/
def iterBounds (K : ℕ → (ℕ → ℕ) → ℕ) : ℕ → ℕ → ℕ
  | 0 => fun _ ↦ 0
  | n + 1 => update (iterBounds K n) n (K n (iterBounds K n))

/-- Later stages of `iterBounds` do not change the bound of an earlier row. -/
theorem iterBounds_stable (K : ℕ → (ℕ → ℕ) → ℕ) {i n : ℕ} (h : i < n) :
    iterBounds K n i = iterBounds K (i + 1) i := by
  induction n with
  | zero => exact absurd h (Nat.not_lt_zero _)
  | succ n ih =>
    rcases (Nat.lt_succ_iff.1 h).lt_or_eq with h' | rfl
    · rw [iterBounds, update_of_ne h'.ne, ih h']
    · rfl

/-- In the box topology, a point outside a sequentially closed set has a basic neighbourhood
missing it. -/
theorem exists_nhds_disjoint {F : Set Mat} (hF : @IsSeqClosed Mat t₁ F) {x : Mat}
    (hx : x ∉ F) : ∃ m : ℕ → ℕ, ∀ f ∈ F, ¬ ∀ i, ∀ j < m i, f.val i j = x.val i j := by
  have key : ∀ (n : ℕ) (m : ℕ → ℕ), (∀ f ∈ F, f ∉ boxCyl x n m) →
      ∃ k, ∀ f ∈ F, f ∉ boxCyl x (n + 1) (update m n k) := fun _ _ h ↦ exists_step hF h
  choose! K hK using key
  have hinv : ∀ n, ∀ f ∈ F, f ∉ boxCyl x n (iterBounds K n) := by
    intro n
    induction n with
    | zero =>
      intro f hf hfC
      have : f = x := Subtype.ext (funext fun i ↦ hfC.1 i (Nat.zero_le i))
      exact hx (this ▸ hf)
    | succ n ih => exact hK n _ ih
  refine ⟨fun i ↦ iterBounds K (i + 1) i, fun f hf hagr ↦ ?_⟩
  obtain ⟨N, hN⟩ := exists_rows_eq f x
  refine hinv N f hf ⟨hN, fun i hi j hj ↦ hagr i j ?_⟩
  rwa [iterBounds_stable K hi] at hj

/-- The box topology is sequential. -/
theorem sequentialSpace_t₁ : @SequentialSpace Mat t₁ := by
  let := t₁
  refine ⟨fun F hF ↦ ?_⟩
  rw [← isOpen_compl_iff, isOpen_iff_mem_nhds]
  intro x hx
  obtain ⟨m, hm⟩ := exists_nhds_disjoint hF hx
  exact (nhds_t₁_basis x).mem_iff.2 ⟨m, trivial, fun f hf hfF ↦ hm f hfF hf⟩

/-! ### The join is not sequential -/

/-- A sequence converging to `x` in both topologies is eventually equal to `x`. -/
theorem eventually_eq_of_tendsto {s : ℕ → Mat} {x : Mat}
    (h₁ : Tendsto s atTop (@nhds Mat t₁ x)) (h₂ : Tendsto s atTop (@nhds Mat t₂ x)) :
    ∀ᶠ k in atTop, s k = x := by
  have hC : ∃ n, ∀ᶠ k in atTop, ∀ i, n ≤ i → (s k).val i = x.val i := by
    by_contra hne
    push Not at hne
    have hex : ∀ K, ∃ k, K ≤ k ∧ ∃ i, K ≤ i ∧ ∃ j, (s k).val i j ≠ x.val i j := by
      intro K
      obtain ⟨k, hk, i, hi, hne'⟩ := frequently_atTop.1 (hne K) K
      obtain ⟨j, hj⟩ := Function.ne_iff.1 hne'
      exact ⟨k, hk, i, hi, j, hj⟩
    choose kk hkk ρ hρ c hc using hex
    let m : ℕ → ℕ := fun r ↦ (Finset.range (r + 1)).sup fun K ↦ if ρ K = r then c K + 1 else 0
    obtain ⟨K₀, hK₀⟩ := eventually_atTop.1 ((nhds_t₁_basis x).tendsto_right_iff.1 h₁ m trivial)
    refine hc K₀ (hK₀ (kk K₀) (hkk K₀) (ρ K₀) (c K₀) ?_)
    have hle : (if ρ K₀ = ρ K₀ then c K₀ + 1 else 0) ≤ m (ρ K₀) :=
      Finset.le_sup (f := fun K ↦ if ρ K = ρ K₀ then c K + 1 else 0)
        (Finset.mem_range.2 (Nat.lt_succ_of_le (hρ K₀)))
    exact lt_of_lt_of_le (by simp) hle
  obtain ⟨n, hn⟩ := hC
  filter_upwards [hn, (nhds_t₂_basis x).tendsto_right_iff.1 h₂ n trivial] with k hk hk'
  refine Subtype.ext (funext fun i ↦ ?_)
  rcases lt_or_ge i n with hi | hi
  · exact hk' i hi
  · exact hk i hi

/-- `{0}` is not open in the join `t₁ ⊓ t₂`. -/
theorem not_isOpen_singleton_zero : ¬ @IsOpen Mat (t₁ ⊓ t₂) {0} := by
  intro hopen
  have hmem := @IsOpen.mem_nhds Mat (t₁ ⊓ t₂) _ _ hopen rfl
  rw [@_root_.nhds_inf Mat t₁ t₂, ((nhds_t₁_basis 0).inf (nhds_t₂_basis 0)).mem_iff] at hmem
  obtain ⟨⟨m, n⟩, -, hsub⟩ := hmem
  have hδ : (fun i j ↦ if i = n ∧ j = m n then (1 : ZMod 2) else 0) ∈ rowFinite :=
    ⟨n + 1, fun i hi ↦ funext fun j ↦ ite_eq_right fun h ↦ by omega⟩
  have h0 := @hsub ⟨_, hδ⟩ ⟨fun i j hj ↦ ?_, fun i hi ↦ ?_⟩
  · have := congrArg (fun f : Mat ↦ f.val n (m n)) h0
    simp at this
  · change (if i = n ∧ j = m n then (1 : ZMod 2) else 0) = 0
    refine ite_eq_right fun h ↦ ?_
    rw [h.1, h.2] at hj
    exact lt_irrefl _ hj
  · funext j
    change (if i = n ∧ j = m n then (1 : ZMod 2) else 0) = 0
    exact ite_eq_right fun h ↦ by omega

/-- The join `t₁ ⊓ t₂` of the two sequential group topologies is not sequential. -/
theorem not_sequentialSpace_inf : ¬ @SequentialSpace Mat (t₁ ⊓ t₂) := by
  intro hseq
  refine not_isOpen_singleton_zero ?_
  rw [← @isClosed_compl_iff]
  refine @SequentialSpace.isClosed_of_seq Mat (t₁ ⊓ t₂) hseq _ ?_
  intro s p hs hlim
  rw [@_root_.nhds_inf Mat t₁ t₂, tendsto_inf] at hlim
  obtain ⟨k, hk⟩ := (eventually_eq_of_tendsto hlim.1 hlim.2).exists
  exact hk ▸ hs k

end TopologyByExample.OpenProblems.Solutions.TbeOp1912

end
end _Consolidated_024

-- Source: TbeOp1920/ShiftTopology.lean
section _Consolidated_025

/-!
# The free abelian group with the final topology of translated generators

For a compact Hausdorff space, its generators embed in the group; the topology is Hausdorff
because integration against continuous real functions separates finite integral combinations.

The proofs in this file were written by an AI model (OpenAI's Codex, GPT-6.2 Astra) and checked
by Claude agents and by Lean.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

public noncomputable section

open Set Function Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1920

/-- A generator of the free abelian group on a space. -/
@[expose] def atom {K : Type} (t : K) : K →₀ ℤ := Finsupp.single t 1

/-- A translate of the generating copy of the space. -/
@[expose] def shift {K : Type} (a : K →₀ ℤ) (t : K) : K →₀ ℤ := a + atom t

/-- The final topology of all translates of the generators. -/
@[expose, instance_reducible] def shiftTopology (K : Type) [TopologicalSpace K] :
    TopologicalSpace (K →₀ ℤ) where
  IsOpen U := ∀ a, IsOpen (shift a ⁻¹' U)
  isOpen_univ := fun _ => isOpen_univ
  isOpen_inter := fun U V hU hV a => (hU a).inter (hV a)
  isOpen_sUnion := by
    intro F hF a
    rw [preimage_sUnion]
    exact isOpen_biUnion fun U hU => hF U hU a

variable {K : Type} [TopologicalSpace K]

/-- Every generating map is continuous. -/
theorem continuous_shift (a : K →₀ ℤ) :
    @Continuous K (K →₀ ℤ) _ (shiftTopology K) (shift a) := by
  let _ := shiftTopology K
  exact ⟨fun _ h => h a⟩

/-- A map on the free group is continuous if it is continuous on every translate of the
basis. -/
theorem continuous_of_shifts {Z : Type} [TopologicalSpace Z] (g : (K →₀ ℤ) → Z)
    (h : ∀ a, Continuous (g ∘ shift a)) : @Continuous _ _ (shiftTopology K) _ g := by
  let _ := shiftTopology K
  exact ⟨fun V hV a => (h a).isOpen_preimage V hV⟩

/-- Every translation acts continuously on the free abelian group. -/
theorem continuous_shift_add (a : K →₀ ℤ) :
    @Continuous _ _ (shiftTopology K) (shiftTopology K) (fun b => a + b) := by
  let _ : TopologicalSpace (K →₀ ℤ) := shiftTopology K
  apply continuous_of_shifts
  intro b
  have h := continuous_shift (a + b)
  change Continuous (fun t => (a + b) + atom t) at h
  simpa only [comp_def, shift, add_assoc] using h

/-- The map from the base space into the generators is continuous. -/
theorem continuous_atom : @Continuous K (K →₀ ℤ) _ (shiftTopology K) atom := by
  let _ := shiftTopology K
  have h := continuous_shift (0 : K →₀ ℤ)
  change Continuous (fun t => 0 + atom t) at h
  simpa only [zero_add] using h

omit [TopologicalSpace K] in
/-- Distinct generators are different as integer-valued functions. -/
theorem injective_atom : Injective (atom (K := K)) := by
  classical
  intro x y he
  by_contra h
  have := congrArg (fun z : K →₀ ℤ => z x) he
  simp [atom, Ne.symm h] at this

private def weight (f : C(K, ℝ)) : (K →₀ ℤ) →+ ℝ := Finsupp.liftAddHom
  (fun x => ⟨⟨fun n : ℤ => (n : ℝ) * f x, by simp⟩, fun a b => by simp [add_mul]⟩)

private theorem weight_atom (f : C(K, ℝ)) (x : K) : weight f (atom x) = f x := by
  classical
  simp [weight, atom]

private theorem continuous_weight (f : C(K, ℝ)) :
    @Continuous _ _ (shiftTopology K) _ (weight f) := by
  apply continuous_of_shifts
  intro a
  simp only [comp_def, shift, map_add, weight_atom]
  exact continuous_const.add f.continuous

/-- The final topology is Hausdorff when the base is normal and T1. -/
theorem t2_shiftTopology [NormalSpace K] [T1Space K] : @T2Space _ (shiftTopology K) := by
  classical
  let _ : TopologicalSpace (K →₀ ℤ) := shiftTopology K
  constructor
  intro a b hab
  let w := a - b
  have hw : w ≠ 0 := sub_ne_zero.mpr hab
  obtain ⟨x, hx⟩ := Finsupp.support_nonempty_iff.mpr hw
  let E : Finset K := w.support.erase x
  obtain ⟨f, hE, h1, -⟩ := exists_continuous_zero_one_of_isClosed E.finite_toSet.isClosed
    (isClosed_singleton (x := x)) (disjoint_singleton_right.mpr (Finset.notMem_erase x _))
  have nz : weight f w ≠ 0 := by
    have eq : weight f w = (w x : ℝ) := by
      change (∑ z ∈ w.support, (w z : ℝ) * f z) = _
      rw [Finset.sum_eq_single x]
      · simp [show f x = 1 from h1 rfl]
      · intro z hz hzx
        simp [show f z = 0 from hE (Finset.mem_erase.mpr ⟨hzx, hz⟩)]
      · exact fun h => (h hx).elim
    rw [eq]
    exact_mod_cast Finsupp.mem_support_iff.mp hx
  apply separated_by_continuous (continuous_weight f)
  exact fun he => nz (by simp [w, map_sub, he])

end TopologyByExample.OpenProblems.Solutions.TbeOp1920

end
end _Consolidated_025
