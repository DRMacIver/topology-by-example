/-
Copyright (c) 2026 David R. MacIver and contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster, Lucas Wiman, Evgenii Pavlov, David R. MacIver
-/
module

public import Mathlib.Analysis.Complex.Basic
public import Mathlib.Analysis.Convex.Caratheodory
public import Mathlib.Analysis.Convex.Topology
public import Mathlib.Analysis.Normed.Group.Uniform
public import Mathlib.Analysis.SpecialFunctions.Complex.Arg
public import Mathlib.Analysis.SpecialFunctions.Trigonometric.Inverse
public import Mathlib.Data.Fintype.Order
public import Mathlib.Data.Rat.Encodable
public import Mathlib.Data.Set.Card
public import Mathlib.Data.Set.Function
public import Mathlib.Logic.Equiv.Defs
public import Mathlib.Logic.Equiv.Nat
public import Mathlib.MeasureTheory.Measure.RegularityCompacts
public import Mathlib.MeasureTheory.Measure.Typeclasses.NullSingletonClass
public import Mathlib.MeasureTheory.Measure.Typeclasses.Probability
public import Mathlib.NumberTheory.Real.Irrational
import Mathlib.RingTheory.Polynomial.Resultant.Basic
import Mathlib.Tactic
public import Mathlib.Topology.Algebra.Group.Basic
public import Mathlib.Topology.Baire.BaireMeasurable
public import Mathlib.Topology.Baire.CompleteMetrizable
public import Mathlib.Topology.Baire.Lemmas
public import Mathlib.Topology.Bases
public import Mathlib.Topology.Category.LightProfinite.Sequence
public import Mathlib.Topology.Clopen
public import Mathlib.Topology.Compactification.OnePoint.Basic
public import Mathlib.Topology.Compactness.Compact
public import Mathlib.Topology.Connected.Separation
public import Mathlib.Topology.Constructions
public import Mathlib.Topology.ContinuousMap.Bounded.Normed
import Mathlib.Topology.Covering.AddCircle
import Mathlib.Topology.Homotopy.Lifting
public import Mathlib.Topology.MetricSpace.HausdorffDistance
public import Mathlib.Topology.MetricSpace.Pseudo.Lemmas
public import Mathlib.Topology.Metrizable.Uniformity
public import Mathlib.Topology.Order.Compact
public import Mathlib.Topology.Order.IsLUB
public import Mathlib.Topology.Separation.GDelta
public import Mathlib.Topology.TietzeExtension
public import Mathlib.Topology.UnitInterval
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Theorems.Consolidated.GeneralPart02
public import TopologyByExample.Theorems.Consolidated.GeneralPart03
public import TopologyByExample.Theorems.Consolidated.GeneralPart04
public import TopologyByExample.Theorems.Consolidated.GeneralPart05
public import TopologyByExample.Theorems.Consolidated.GeneralPart06
public import TopologyByExample.Theorems.EventualBounds
public import TopologyByExample.Theorems.FortSpaces
public import TopologyByExample.Theorems.OrderJumps
public import TopologyByExample.Theorems.PolishSpacesBrouwerDim
public import TopologyByExample.Theorems.ProdLex

/-!
# Consolidated module `TopologyByExample.Theorems.Consolidated.GeneralPart09`

Consolidated from 21 open-problem solution module(s).

This file was consolidated by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TbeOp0801/Obstruction.lean
section _Consolidated_001

/-!
# A compact selection test for local convexity

At each isolated level of a convergent sequence a simplex forces any selection to visit
a prescribed point of the convex hull of its vertices. The vertices tend uniformly to zero,
which suffices for lower semicontinuity. The prescribed points avoid a fixed neighborhood
of zero, precluding continuity at the limit level.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace OnePoint TopologyByExample.PolishSpaces
open scoped BigOperators
noncomputable section
namespace TopologyByExample.OpenProblems.Solutions.SelectionObstruction

variable {E : Type} [AddCommGroup E] [Module ℝ E]

/-- An affine simplex with a chosen point given by barycentric coordinates. -/
structure Stage (E : Type) [AddCommGroup E] [Module ℝ E] where
  /-- Vertex indices. -/
  I : Type
  /-- Finiteness of the vertex set. -/
  [finite : Fintype I]
  /-- The vertices. -/
  v : I → E
  /-- Uniqueness of barycentric coordinates. -/
  indep : AffineIndependent ℝ v
  /-- The target coordinates. -/
  b : Delta I

attribute [instance] Stage.finite

namespace Stage

variable (s : Stage E)

/-- The point of the affine simplex given by a probability vector. -/
def blend (x : Delta s.I) := ∑ i, x.val i • s.v i

/-- The face supported on the nonzero coordinates of the argument. -/
def face (x : Delta s.I) : Set E :=
  s.blend '' {y : Delta s.I | ∀ i, x.val i = 0 → y.val i = 0}

theorem vertex_mem_face (x : Delta s.I) : ∃ i, s.v i ∈ s.face x := by
  classical
  obtain ⟨i, _, hi⟩ := Finset.exists_ne_zero_of_sum_ne_zero
    (x.property.2.trans_ne one_ne_zero)
  let p : Delta s.I := ⟨fun j => if j = i then 1 else 0,
    fun j => by dsimp only; split_ifs <;> norm_num, by simp⟩
  refine ⟨i, p, fun j hj => ?_, ?_⟩
  · exact ite_eq_right (show j ≠ i from fun h => hi (h ▸ hj))
  · simp [blend, p, ite_smul]

theorem convex_face (x : Delta s.I) : Convex ℝ (s.face x) := by
  rintro _ ⟨y, hy, rfl⟩ _ ⟨z, hz, rfl⟩ a b ha hb hab
  let t : Delta s.I := ⟨fun i => a * y.val i + b * z.val i,
    fun i => add_nonneg (mul_nonneg ha (y.property.1 i)) (mul_nonneg hb (z.property.1 i)), by
      rw [Finset.sum_add_distrib, ← Finset.mul_sum, ← Finset.mul_sum, y.property.2,
        z.property.2, mul_one, mul_one, hab]⟩
  refine ⟨t, fun i hi => ?_, ?_⟩
  · simp [t, hy i hi, hz i hi]
  · simp only [blend, t, add_smul, mul_smul, Finset.sum_add_distrib, Finset.smul_sum]

section

variable [TopologicalSpace E] [IsTopologicalAddGroup E] [ContinuousSMul ℝ E]

theorem continuous_blend : Continuous s.blend :=
  continuous_finsetSum _ fun i _ =>
    ((continuous_apply i).comp continuous_subtypeVal).smul continuous_const

theorem closed_face [T2Space E] (x : Delta s.I) : IsClosed (s.face x) := by
  have h : IsClosed {y : Delta s.I | ∀ i, x.val i = 0 → y.val i = 0} := by
    simp only [ofPred_forall]
    exact isClosed_iInter fun i => isClosed_iInter fun _ =>
      isClosed_eq ((continuous_apply i).comp continuous_subtypeVal) continuous_const
  exact (h.isCompact.image s.continuous_blend).isClosed

end

theorem face_grows (x : Delta s.I) :
    ∀ᶠ y in 𝓝 x, s.face x ⊆ s.face y := by
  have h : ∀ᶠ y in 𝓝 x, ∀ i, y.val i = 0 → x.val i = 0 := by
    apply eventually_all.mpr
    intro i
    by_cases hi : x.val i = 0
    · exact Eventually.of_forall fun _ _ => hi
    have hc : Continuous fun y : Delta s.I => y.val i :=
      (continuous_apply i).comp continuous_subtypeVal
    filter_upwards [hc.continuousAt.eventually_ne hi] with y hy h
    exact (hy h).elim
  filter_upwards [h] with y hy
  exact image_mono fun z hz i hi => hz i (hy i hi)

variable [TopologicalSpace E] [IsTopologicalAddGroup E] [ContinuousSMul ℝ E] [T2Space E]

theorem hits_blend {f : Delta s.I → E} (hf : Continuous f)
    (hsel : ∀ x, f x ∈ s.face x) : ∃ x, f x = s.blend s.b := by
  have he : IsEmbedding s.blend := by
    refine (s.continuous_blend.isClosedEmbedding ?_).isEmbedding
    intro x y h
    exact Subtype.ext (funext fun i =>
      s.indep.eq_of_sum_eq_sum (x.property.2.trans y.property.2.symm) h i (Finset.mem_univ _))
  choose g hg hg' using hsel
  have heq : s.blend ∘ g = f := funext hg'
  have hc := he.continuous_iff.mpr (heq.symm ▸ hf : Continuous (s.blend ∘ g))
  obtain ⟨x, hx⟩ := hits_target s.b g hc hg
  exact ⟨x, (hg' x).symm.trans (congrArg s.blend hx)⟩

end Stage

variable (s : ℕ → Stage E)

/-- A common compact space for the independent simplex variables at all levels. -/
abbrev Blocks := ∀ n, Delta (s n).I

/-- The multifunction at an isolated level uses only the corresponding block. -/
def testAt : OnePoint ℕ → Blocks s → Set E
  | ∞, _ => {0}
  | OnePoint.some n, x => (s n).face (x n)

variable [TopologicalSpace E] [IsTopologicalAddGroup E] [ContinuousSMul ℝ E] [T2Space E]

theorem testAt_props (p : OnePoint ℕ × Blocks s) :
    (testAt s p.1 p.2).Nonempty ∧ IsClosed (testAt s p.1 p.2) ∧ Convex ℝ (testAt s p.1 p.2) := by
  rcases p with ⟨(_ | n), x⟩
  · exact ⟨singleton_nonempty _, isClosed_singleton, convex_singleton _⟩
  · obtain ⟨i, hi⟩ := (s n).vertex_mem_face (x n)
    exact ⟨⟨_, hi⟩, (s n).closed_face _, (s n).convex_face _⟩

omit [IsTopologicalAddGroup E] [ContinuousSMul ℝ E] [T2Space E] in
theorem testAt_open (hsmall : ∀ V ∈ 𝓝 (0 : E), ∀ᶠ n in atTop, ∀ i, (s n).v i ∈ V)
    (V : Set E) (hV : IsOpen V) :
    IsOpen {p : OnePoint ℕ × Blocks s | (testAt s p.1 p.2 ∩ V).Nonempty} := by
  apply isOpen_iff_mem_nhds.mpr
  rintro ⟨(_ | n), x⟩ ⟨z, hz, hzV⟩
  · change z = 0 at hz
    subst z
    have h : ∀ᶠ a in 𝓝 (∞ : OnePoint ℕ), ∀ y, (testAt s a y ∩ V).Nonempty := by
      rw [nhds_infty_eq, coclosedCompact_eq_cocompact, cocompact_eq_cofinite,
        Nat.cofinite_eq_atTop, eventually_sup, eventually_map, eventually_pure]
      refine ⟨?_, fun _ => ⟨0, rfl, hzV⟩⟩
      filter_upwards [hsmall V (hV.mem_nhds hzV)] with n hn y
      obtain ⟨i, hi⟩ := (s n).vertex_mem_face (y n)
      exact ⟨_, hi, hn i⟩
    filter_upwards [(continuous_fst.tendsto (∞, x)).eventually h] with p hp
    exact hp p.2
  · have ha : ∀ᶠ a in 𝓝 (OnePoint.some n), a = OnePoint.some n := by
      rw [← isOpenEmbedding_coe.map_nhds_eq, nhds_discrete, eventually_map, eventually_pure]
    have h := ((continuous_apply n).comp continuous_snd :
      Continuous fun p : OnePoint ℕ × Blocks s => p.2 n)
    filter_upwards [(continuous_fst.tendsto (OnePoint.some n, x)).eventually ha,
      (h.tendsto (OnePoint.some n, x)).eventually ((s n).face_grows (x n))] with p hp hg
    rw [hp]
    exact ⟨z, hg hz, hzV⟩

theorem testAt_no_selection {U : Set E} (hU : IsOpen U) (hu : 0 ∈ U)
    (havoid : ∀ n, (s n).blend (s n).b ∉ U)
    (f : OnePoint ℕ × Blocks s → E) (hf : Continuous f)
    (hsel : ∀ p, f p ∈ testAt s p.1 p.2) : False := by
  let b : Blocks s := fun n => (s n).b
  have hh (n : ℕ) : ∃ y : Blocks s, f (OnePoint.some n, y) ∉ U := by
    let k (x : Delta (s n).I) : Blocks s := Function.update b n x
    have hk : Continuous k := continuous_const.update n continuous_id
    have hm (x : Delta (s n).I) : f (OnePoint.some n, k x) ∈ (s n).face x := by
      have hp : f (OnePoint.some n, k x) ∈ (s n).face (k x n) := hsel (OnePoint.some n, k x)
      rwa [show k x n = x from Function.update_self n x b] at hp
    obtain ⟨x, hx⟩ := (s n).hits_blend (hf.comp (continuous_const.prodMk hk)) hm
    simp only [Function.comp_apply] at hx
    exact ⟨k x, hx.symm ▸ havoid n⟩
  choose y hy using hh
  obtain ⟨x, _, φ, hφ, ht⟩ := isCompact_univ.tendsto_subseq (x := y) fun _ => mem_univ _
  have hinfty : Tendsto OnePoint.some (atTop : Filter ℕ) (𝓝 ∞) :=
    (OnePoint.continuous_iff_from_nat id).mp continuous_id
  have hlim := (hf.tendsto (∞, x)).comp ((hinfty.comp hφ.tendsto_atTop).prodMk_nhds ht)
  have hfx : f (∞, x) = 0 := hsel (∞, x)
  obtain ⟨n, hn⟩ := (hlim.eventually (hU.mem_nhds (hfx.symm ▸ hu))).exists
  exact hy (φ n) hn

/-- Failure of local convexity yields a compact metrizable obstruction to selections.
Completeness of the range is unnecessary. -/
theorem counterexample [MetrizableSpace E] (U : Set E) (hU : IsOpen U) (hu : 0 ∈ U)
    (hbad : ∀ V : Set E, IsOpen V → 0 ∈ V → Convex ℝ V → ¬ V ⊆ U) :
    ∃ (X : Type) (_ : TopologicalSpace X) (F : X → Set E),
      CompactSpace X ∧ MetrizableSpace X ∧
      (∀ x, (F x).Nonempty ∧ IsClosed (F x) ∧ Convex ℝ (F x)) ∧
      (∀ V : Set E, IsOpen V → IsOpen {x | (F x ∩ V).Nonempty}) ∧
      ∀ f : X → E, Continuous f → (∀ x, f x ∈ F x) → False := by
  let := metrizableSpaceMetric E
  let V (n : ℕ) := Metric.ball (0 : E) (1 / ((n : ℝ) + 1))
  have hs (n : ℕ) : ∃ d : Stage E, (∀ i, d.v i ∈ V n) ∧ d.blend d.b ∉ U := by
    have h0 : (0 : E) ∈ V n := Metric.mem_ball_self (by positivity)
    have hV : IsOpen (V n) := Metric.isOpen_ball
    obtain ⟨w, hw, hwU⟩ := Set.not_subset.mp (hbad _ hV.convexHull
      (subset_convexHull ℝ (V n) h0) (convex_convexHull ℝ (V n)))
    obtain ⟨I, hI, v, b, hv, hi, hb, hsum, hw'⟩ :=
      eq_pos_convex_span_of_mem_convexHull hw
    let d : Stage E := ⟨I, v, hi, ⟨b, fun i => (hb i).le, hsum⟩⟩
    exact ⟨d, fun i => hv (mem_range_self i), fun h => hwU (hw' ▸ h)⟩
  choose d hd ha using hs
  have hsmall (W : Set E) (hW : W ∈ 𝓝 (0 : E)) : ∀ᶠ n in atTop, ∀ i, (d n).v i ∈ W := by
    obtain ⟨ε, hε, hsub⟩ := Metric.mem_nhds_iff.mp hW
    filter_upwards [tendsto_one_div_add_atTop_nhds_zero_nat.eventually
      (gt_mem_nhds hε)] with n hn i
    exact hsub (Metric.ball_subset_ball hn.le (hd n i))
  exact ⟨OnePoint ℕ × Blocks d, inferInstance, fun p => testAt d p.1 p.2, inferInstance,
    inferInstance, testAt_props d, testAt_open d hsmall, testAt_no_selection d hU hu ha⟩

end TopologyByExample.OpenProblems.Solutions.SelectionObstruction

end
end
end _Consolidated_001

-- Source: TbeOp0831/Matrix.lean
section _Consolidated_002

/-!
# A binary matrix with dense blocks and small spread in finite powers

Each block has a countable set of prefixes. The suffixes have a dense background
with two kinds of exceptions. A countable set of blocks is given some prescribed
zeroes to defeat countable dense subsets. A rectangular coloring ensures that no
ω₂-sized family of finite tuples can be isolated by finitely many columns.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Order Cardinal Function TopologyByExample.DowkerAlephTwo

namespace TopologyByExample.OpenProblems.TierA.Op0831

private abbrev Row := Omega2 × ℕ × Omega1

private theorem prod_le {A B : Type} {κ : Cardinal} (hk : ℵ₀ ≤ κ)
    (ha : #A ≤ κ) (hb : #B ≤ κ) : #(A × B) ≤ κ := by
  rw [mk_prod, lift_id, lift_id]
  exact mul_le_of_le hk ha hb

private theorem onto {A B : Type} [Nonempty B] (h : #B ≤ #A) :
    ∃ f : A → B, Surjective f := by
  obtain ⟨e⟩ := (le_def _ _).mp h
  exact ⟨invFun e, invFun_surjective e.injective⟩

private theorem repeat_onto {I A : Type} [LinearOrder I] [WellFoundedLT I] [Infinite I]
    [Nonempty A] (h : #A ≤ #I) (he : #I = cof I)
    (ht : (#I).ord = Ordinal.type ((· < ·) : I → I → Prop)) :
    ∃ f : I → A, ∀ a (b : I), ∃ i, b ≤ i ∧ f i = a := by
  obtain ⟨g, hg⟩ := onto (prod_le (aleph0_le_mk I) h (le_refl (#I)))
  refine ⟨fun i ↦ (g i).1, fun a b ↦ ?_⟩
  have hs : #(Iio b) < cof I := (Cardinal.mk_Iio_lt b ht).trans_eq he
  obtain ⟨j, hj⟩ := exists_bound_of_lt_cof (s := (fun i ↦ (g i).2) '' Iio b)
    (mk_image_le.trans_lt hs)
  obtain ⟨i, hi⟩ := hg (a, j)
  have h₁ := congrArg Prod.fst hi
  have h₂ := congrArg Prod.snd hi
  exact ⟨i, le_of_not_gt fun his ↦ (hj _ ⟨i, his, rfl⟩).ne h₂, h₁⟩

private theorem dense_family {I A B : Type} [Infinite I] [Nonempty B]
    (ha : #A ≤ 2 ^ #I) (hb : #B ≤ #I) :
    ∃ u : I → A → B, ∀ (F : Finset A) (v : A → B), ∃ i, ∀ a ∈ F, u i a = v a := by
  classical
  obtain ⟨e⟩ := (le_def A (Set I)).mp (ha.trans_eq mk_set.symm)
  let Test := Finset I × Finset (Finset I × B)
  have hTest : #Test ≤ #I := by
    apply prod_le (aleph0_le_mk I) (mk_finset_of_infinite I).le
    rw [mk_finset_of_infinite]
    exact prod_le (aleph0_le_mk I) (mk_finset_of_infinite I).le hb
  obtain ⟨t, ht⟩ := onto hTest
  let key (s : Finset I) (a : A) := s.filter (· ∈ e a)
  let lookup (q : Test) (a : A) :=
    if h : ∃ b, (key q.1 a, b) ∈ q.2 then h.choose else Classical.choice inferInstance
  refine ⟨fun i ↦ lookup (t i), fun F v ↦ ?_⟩
  have hd (p : A × A) : ∃ i : I, (i ∈ e p.1 ↔ i ∈ e p.2) → p.1 = p.2 := by
    by_contra! h
    exact (h (Classical.choice inferInstance)).2 (e.injective (Set.ext (fun i ↦ (h i).1)))
  choose d hd using hd
  let s := (F ×ˢ F).image d
  have hkey (x y : A) (hx : x ∈ F) (hy : y ∈ F) (h : key s x = key s y) : x = y := by
    have hm : d (x, y) ∈ s := Finset.mem_image.mpr ⟨(x, y), Finset.mem_product.mpr ⟨hx, hy⟩, rfl⟩
    have he : d (x, y) ∈ key s x ↔ d (x, y) ∈ key s y := by rw [h]
    exact hd (x, y) (by simpa only [key, Finset.mem_filter, hm, true_and] using he)
  let m := F.image fun a ↦ (key s a, v a)
  obtain ⟨i, hi⟩ := ht (s, m)
  refine ⟨i, fun a ha' ↦ ?_⟩
  change lookup (t i) a = v a
  rw [hi]
  have h : ∃ b, (key s a, b) ∈ m := ⟨v a, Finset.mem_image.mpr ⟨a, ha', rfl⟩⟩
  have he : lookup (s, m) a = h.choose := by simp only [lookup, h, ↓reduceDIte]
  obtain ⟨b, hb', eq⟩ := Finset.mem_image.mp h.choose_spec
  obtain ⟨hk, hv⟩ := Prod.mk.inj eq
  exact he.trans (hv.symm.trans (congrArg v (hkey _ _ hb' ha' hk)))

private theorem ho : ℵ₀ ≤ ℵ₁ := aleph0_lt_aleph_one.le

private theorem ho₂ : ℵ₀ ≤ (succ ℵ₁ : Cardinal) := ho.trans (le_succ _)

private theorem row_size : #Row ≤ succ ℵ₁ :=
  prod_le ho₂ mk_omega2.le (prod_le ho₂ (mk_nat.le.trans ho₂)
    (mk_omega1.le.trans (le_succ _)))

private theorem prefix_family :
    ∃ p : Omega2 → ℕ → Omega2 → Bool, ∀ a (F : Finset Omega2) (v : Omega2 → Bool),
      ∃ n, ∀ ξ ∈ F, ξ < a → p a n ξ = v ξ := by
  have hn : #(Bool) ≤ #ℕ := (mk_le_aleph0 (α := Bool)).trans_eq mk_nat.symm
  choose u hu using fun a ↦ dense_family
    ((mk_Iio_le a).trans (aleph_one_le_iff.mpr (mk_nat.symm.trans_lt (cantor _)))) hn
  let p (a : Omega2) (n : ℕ) (ξ : Omega2) := if h : ξ < a then u a n ⟨ξ, h⟩ else false
  refine ⟨p, fun a F v ↦ ?_⟩
  obtain ⟨n, h⟩ := hu a (F.subtype (· < a)) (fun ξ ↦ v ξ.val)
  refine ⟨n, fun ξ hξ hξa ↦ ?_⟩
  simpa only [p, hξa, ↓reduceDIte] using h ⟨ξ, hξa⟩ (Finset.mem_subtype.mpr hξ)

private theorem bound₁ {s : Set Omega1} (hs : s.Countable) : ∃ i, ∀ x ∈ s, x < i :=
  exists_bound_of_lt_cof ((le_aleph0_iff_set_countable.mpr hs).trans_lt aleph0_lt_cof_omega1)

/-- The sets of block numbers with zero overrides are countable in each column.
Every countable collection of rows is overridden somewhere. -/
private theorem zero_sets :
    ∃ (Q : Omega2 → Set Omega2) (L : Omega2 → Omega1),
      (∀ ξ, (Q ξ).Countable) ∧ ∀ S : Set Row, S.Countable →
        ∃ ξ, ∀ r ∈ S, r.1 < ξ ∧ r.1 ∈ Q ξ ∧ r.2.2 < L ξ := by
  let : Infinite Omega2 := infinite_iff.mpr (ho₂.trans_eq mk_omega2.symm)
  obtain ⟨g, hg⟩ := repeat_onto
    ((prod_le ho₂ mk_omega2.le (mk_omega1.le.trans (le_succ _))).trans_eq mk_omega2.symm)
    (mk_omega2.trans cof_omega2.symm) (by rw [mk_omega2, Ordinal.type_toType])
  let Q (ξ : Omega2) : Set Omega2 :=
    Subtype.val '' (code (g ξ).1 ⁻¹' Iio (g ξ).2)
  refine ⟨Q, fun ξ ↦ (g ξ).2, fun ξ ↦ ?_, fun S hS ↦ ?_⟩
  · exact (((countable_Iio_omega1 _).preimage (DowkerAlephTwo.code (g ξ).1).injective).image _)
  · obtain ⟨b, hb⟩ := exists_gt_of_countable (hS.image Prod.fst)
    let : Countable S := hS.to_subtype
    let f (r : S) := code b ⟨r.val.1, hb _ ⟨r.val, r.property, rfl⟩⟩
    obtain ⟨a, ha⟩ := bound₁ ((countable_range f).union (hS.image (fun r ↦ r.2.2)))
    obtain ⟨ξ, hξ, hgξ⟩ := hg (b, a) b
    refine ⟨ξ, fun r hr ↦ ?_⟩
    have hrb := hb r.1 ⟨r, hr, rfl⟩
    refine ⟨hrb.trans_le hξ, ?_, ?_⟩
    · unfold Q
      rw [hgξ]
      exact ⟨⟨r.1, hrb⟩, ha _ (.inl (mem_range_self (⟨r, hr⟩ : S))), rfl⟩
    · simpa only [hgξ] using ha r.2.2 (.inr ⟨r, hr, rfl⟩)

private theorem data_functions :
    ∃ (u : Omega1 → Omega2 → Bool) (bg : Omega1 → Omega1) (cut : Omega1 → Omega1)
      (w : Omega1 → Row → Omega1),
      (∀ (F : Finset Omega2) (v : Omega2 → Bool), ∃ i, ∀ ξ ∈ F, u i ξ = v ξ) ∧
      (∀ a b, ∃ i, b ≤ i ∧ bg i = a) ∧
      (∀ (F : Finset Row) (v : Row → Omega1), ∃ k,
        ∀ r ∈ F, r.2.2 < cut k ∧ w k r = v r) := by
  let : Infinite Omega1 := infinite_iff.mpr (ho.trans_eq mk_omega1.symm)
  have h : succ ℵ₁ ≤ 2 ^ #Omega1 := succ_le_iff.mpr (mk_omega1.symm.trans_lt (cantor _))
  obtain ⟨u, hu⟩ := dense_family (mk_omega2.le.trans h)
    ((mk_le_aleph0 (α := Bool)).trans (aleph0_le_mk Omega1))
  obtain ⟨w, hw⟩ := dense_family (row_size.trans h) (le_refl (#Omega1))
  obtain ⟨bg, hbg⟩ := repeat_onto (le_refl (#Omega1)) (mk_omega1.trans cof_omega1.symm)
    (by rw [mk_omega1, Ordinal.type_toType])
  obtain ⟨g, hg⟩ := onto (prod_le (aleph0_le_mk Omega1)
    (le_refl (#Omega1)) (le_refl (#Omega1)))
  refine ⟨u, bg, fun k ↦ (g k).1, fun k ↦ w (g k).2, hu, hbg, ?_⟩
  intro F v
  obtain ⟨i, hi⟩ := hw F v
  obtain ⟨b, hb⟩ := bound₁ (F.finite_toSet.countable.image (fun r ↦ r.2.2))
  obtain ⟨k, hk⟩ := hg (b, i)
  refine ⟨k, fun r hr ↦ ?_⟩
  simpa only [hk] using And.intro (hb _ ⟨r, hr, rfl⟩) (hi r hr)

private theorem fun_size {A B : Type} [Finite A] (hB : #B ≤ ℵ₁) : #(A → B) ≤ ℵ₁ := by
  let := Fintype.ofFinite A
  rw [mk_arrow, lift_id, lift_id, mk_fintype A]
  exact (power_le_power_right hB).trans (power_nat_le ho)

/-- Pressing down on points of cofinality ω₁ keeps all earlier zero overrides
uniformly bounded. -/
private theorem avoid (Q : Omega2 → Set Omega2) (hQ : ∀ ξ, (Q ξ).Countable)
    (F : Omega2 → Finset Omega2) :
    ∃ S : Set Omega2, IsStationary S ∧
      ∀ u ∈ S, ∀ t ∈ S, ∀ a, u ≤ a → a < t → ∀ ξ ∈ F t, a ∉ Q ξ := by
  have hex (t) (ht : t ∈ E) : ∃ b < t, ∀ a < t, ∀ ξ ∈ F t, a ∈ Q ξ → a < b := by
    let V : Set Omega2 := ⋃ ξ ∈ (F t : Set Omega2), Q ξ
    have hV : V.Countable := (F t).finite_toSet.countable.biUnion fun ξ _ ↦ hQ ξ
    obtain ⟨b, hb, hb'⟩ := exists_bound_of_mem_E ht (hV.mono (inter_subset_left
      (s := V) (t := Iio t))) (fun _ h ↦ h.2)
    exact ⟨b, hb, fun a ha ξ hξ h ↦ hb' a ⟨mem_iUnion₂.mpr ⟨ξ, hξ, h⟩, ha⟩⟩
  choose! g hg hg' using hex
  obtain ⟨b, hb⟩ := exists_isStationary_preimage_singleton
    aleph0_lt_cof_omega2.ne' isStationary_E hg
  refine ⟨_, stationary_inter_club hb (isClub_Ioi b), ?_⟩
  intro u hu t ht a hua hat ξ hξ ha
  have h : a < g t := hg' t ht.1.1 a hat ξ hξ ha
  have hgt : g t = b := ht.1.2
  exact (h.trans_eq hgt).not_ge ((show b < u from hu.2).le.trans hua)

private abbrev Mark (R : Finset Omega2) :=
  Option (R × ℕ × Omega1) × Omega1 × (R → Bool)

private theorem mark_size (R : Finset Omega2) (d : ℕ) :
    #(Omega1 × (Fin d → Mark R)) ≤ ℵ₁ := by
  refine prod_le ho mk_omega1.le (fun_size (prod_le ho ?_ (prod_le ho mk_omega1.le ?_)))
  · rw [mk_option]
    exact add_le_of_le ho (prod_le ho ((lt_aleph0_of_finite _).le.trans ho)
      (prod_le ho (mk_nat.le.trans ho) mk_omega1.le)) (one_le_aleph0.trans ho)
  · exact fun_size (mk_le_aleph0.trans ho)

private def root_row (R : Finset Omega2) (r : Row) : Option (R × ℕ × Omega1) :=
  if h : r.1 ∈ R then some (⟨r.1, h⟩, r.2) else none

private theorem root_row_eq {R : Finset Omega2} {r s : Row}
    (h : root_row R r = root_row R s) (hr : r.1 ∈ R) : r = s := by
  by_cases hs : s.1 ∈ R
  · simp only [root_row, hr, hs, ↓reduceDIte, Option.some.injEq, Prod.mk.injEq,
      Subtype.mk.injEq] at h
    exact Prod.ext h.1 h.2
  · simp [root_row, hr, hs] at h

private def active (B : Omega2 → Finset Omega2) (t : Omega2) : Finset Omega2 :=
  (B t).filter (t ≤ ·)

/-- Rectangular homogeneity makes one entire tuple match another on every
coordinate of the latter's isolating cylinder. -/
private theorem spread (x : Row → Omega2 → Bool)
    (Q : Omega2 → Set Omega2) (hQ : ∀ ξ, (Q ξ).Countable)
    (c : Omega2 → Omega2 → Omega1)
    (hc' : ∀ {S : Set Omega2}, IsStationary S →
      ∀ (F : Omega2 → Finset Omega2), (∀ a ∈ S, ∀ y ∈ F a, a ≤ y) →
      ∀ k, ∃ u ∈ S, ∃ t ∈ S, u < t ∧ (∀ y ∈ F u, y < t) ∧
        ∀ y ∈ F u, ∀ ξ ∈ F t, c y ξ = k)
    (u : Omega1 → Omega2 → Bool) (cut : Omega1 → Omega1) (w : Omega1 → Row → Omega1)
    (hu : ∀ (F : Finset Omega2) (v : Omega2 → Bool), ∃ i, ∀ ξ ∈ F, u i ξ = v ξ)
    (hw : ∀ (F : Finset Row) (v : Row → Omega1), ∃ k,
        ∀ r ∈ F, r.2.2 < cut k ∧ w k r = v r)
    (hcoded : ∀ r ξ, r.1 < ξ → r.1 ∉ Q ξ → r.2.2 < cut (c r.1 ξ) →
      x r ξ = u (w (c r.1 ξ) r) ξ)
    (d : ℕ) (z : Omega2 → Fin d → Row) (F : Omega2 → Finset Omega2) :
    ∃ a t, a ≠ t ∧ ∀ j, ∀ ξ ∈ F t, x (z a j) ξ = x (z t j) ξ := by
  classical
  let B (t : Omega2) := F t ∪ Finset.univ.image (fun j ↦ (z t j).1)
  have hB (t j) : (z t j).1 ∈ B t :=
    Finset.mem_union.mpr (.inr (Finset.mem_image_of_mem _ (Finset.mem_univ j)))
  obtain ⟨S, hS, hav⟩ := avoid Q hQ F
  obtain ⟨R, hR⟩ := stationary_root aleph0_lt_cof_omega2 hS B
  choose v hv using fun t r ↦ hu (F t) (x r)
  choose k hk using fun t ↦ hw (Finset.univ.image (z t)) (v t)
  have hk' (t j) := hk t (z t j) (Finset.mem_image_of_mem (z t) (Finset.mem_univ j))
  let mark (t : Omega2) (j : Fin d) : Mark R :=
    (root_row R (z t j), w (k t) (z t j), fun ξ ↦ x (z t j) ξ.val)
  obtain ⟨m, hm⟩ := stationary_fiber aleph0_lt_cof_omega2 hR
    (fun t ↦ (k t, mark t)) ((mark_size R d).trans_lt aleph_one_lt_cof_omega2)
  obtain ⟨a, ha, t, ht, hat, halt, hrect⟩ := hc' hm (active B)
    (fun _ _ _ h ↦ (Finset.mem_filter.mp h).2) m.1
  have eka : k a = m.1 := congrArg Prod.fst ha.2
  have hs (j) : mark a j = mark t j :=
    congrFun (congrArg Prod.snd (ha.2.trans ht.2.symm)) j
  refine ⟨a, t, hat.ne, fun j ξ hξ ↦ ?_⟩
  by_cases hr : (z a j).1 < a
  · have hm' : (z a j).1 ∈ R := by
      rw [← ha.1.2]
      exact Finset.mem_filter.mpr ⟨hB a j, hr⟩
    rw [root_row_eq (congrArg Prod.fst (hs j)) hm']
  by_cases hξt : ξ < t
  · have hmem : ξ ∈ R := by
      rw [← ht.1.2]
      exact Finset.mem_filter.mpr ⟨Finset.mem_union.mpr (.inl hξ), hξt⟩
    exact congrFun (congrArg (fun q : Mark R ↦ q.2.2) (hs j)) ⟨ξ, hmem⟩
  have hb : (z a j).1 ∈ active B a := Finset.mem_filter.mpr ⟨hB _ _, le_of_not_gt hr⟩
  have hcξ : c (z a j).1 ξ = k a := (hrect _ hb _
    (Finset.mem_filter.mpr ⟨Finset.mem_union.mpr (.inl hξ), le_of_not_gt hξt⟩)).trans eka.symm
  have hQ' := hav a ha.1.1 t ht.1.1 _ (le_of_not_gt hr) (halt _ hb) ξ hξ
  have hw' : w (k a) (z a j) = w (k t) (z t j) :=
    congrArg (fun q : Mark R ↦ q.2.1) (hs j)
  have hcut : (z a j).2.2 < cut (c (z a j).1 ξ) := hcξ.symm ▸ (hk' a j).1
  rw [hcoded _ _ ((halt _ hb).trans_le (le_of_not_gt hξt)) hQ' hcut,
    hcξ, hw', (hk' t j).2, hv t _ _ hξ]

/-- A binary matrix whose blocks are dense with countable prefixes, whose
rows have no countable dense subset, and whose finite powers have no
discrete family of size ω₂. -/
theorem exists_matrix :
    ∃ x : Omega2 × ℕ × Omega1 → Omega2 → Bool,
      (∀ (a : Omega2) (F : Finset Omega2) (v : Omega2 → Bool),
        ∃ (n : ℕ) (i : Omega1), ∀ ξ ∈ F, x (a, n, i) ξ = v ξ) ∧
      (∀ (a : Omega2) (n : ℕ) (i j : Omega1) (ξ : Omega2), ξ < a →
        x (a, n, i) ξ = x (a, n, j) ξ) ∧
      (∀ S : Set (Omega2 × ℕ × Omega1), S.Countable → ∃ ξ, ∀ r ∈ S, x r ξ = false) ∧
      (∀ (d : ℕ) (z : Omega2 → Fin d → Omega2 × ℕ × Omega1) (F : Omega2 → Finset Omega2),
        ∃ a t, a ≠ t ∧ ∀ j, ∀ ξ ∈ F t, x (z a j) ξ = x (z t j) ξ) := by
  classical
  obtain ⟨p, hp⟩ := prefix_family
  obtain ⟨Q, L, hQ, hL⟩ := zero_sets
  obtain ⟨c, hc'⟩ := exists_coloring
  obtain ⟨u, bg, cut, w, hu, hbg, hw⟩ := data_functions
  let x (r : Row) (ξ : Omega2) :=
    if ξ < r.1 then p r.1 r.2.1 ξ
    else if r.1 ∈ Q ξ ∧ r.2.2 < L ξ then false
    else if r.2.2 < cut (c r.1 ξ) then u (w (c r.1 ξ) r) ξ
    else u (bg r.2.2) ξ
  refine ⟨x, ?_, ?_, ?_, spread x Q hQ c hc' u cut w hu hw ?_⟩
  · intro a F v
    obtain ⟨n, hn⟩ := hp a F v
    obtain ⟨l, hl⟩ := hu F v
    obtain ⟨b, hb⟩ := bound₁
      (F.finite_toSet.countable.image (fun ξ ↦ max (L ξ) (cut (c a ξ))))
    obtain ⟨i, hbi, hi⟩ := hbg l b
    refine ⟨n, i, fun ξ hξ ↦ ?_⟩
    have hm := (hb _ ⟨ξ, hξ, rfl⟩).trans_le hbi
    obtain ⟨h₁, h₂⟩ := max_lt_iff.mp hm
    by_cases ha : ξ < a
    · simpa only [x, ha, ↓reduceIte] using hn ξ hξ ha
    · simpa only [x, ha, h₁.not_gt, h₂.not_gt, and_false, ↓reduceIte, hi] using hl ξ hξ
  · intro a n i j ξ hξ
    simp only [x, hξ, ↓reduceIte]
  · intro S hS
    obtain ⟨ξ, hξ⟩ := hL S hS
    refine ⟨ξ, fun r hr ↦ ?_⟩
    obtain ⟨hl, hq, hi⟩ := hξ r hr
    simp only [x, hl.not_gt, hq, hi, and_self, ↓reduceIte]
  · intro r ξ hlt hq hi
    simp only [x, hlt.not_gt, hq, false_and, hi, ↓reduceIte]

end TopologyByExample.OpenProblems.TierA.Op0831

end
end _Consolidated_002

-- Source: TbeOp1059/Dense.lean
section _Consolidated_003

/-!
# A countable dense subset of the Cantor cube indexed by Cantor space

The Cantor cube `2 ^ (2 ^ ℕ)`, realised as `(ℕ → Bool) → Bool` with the product topology, is
separable: the functions that depend only on a finite initial segment of their argument form a
countable dense set. This is an explicit instance of the Hewitt–Marczewski–Pondiczery theorem.
Two such functions that agree on all eventually-false sequences are equal; this is why an explicit
dense set is used here rather than the existence statement
`TopologyByExample.CantorCubeContinuum.separableSpace` for the Cantor cube `ℝ → Bool`. The dense
set and the proofs are the agents' own.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Function TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1059

/-- The function on Cantor space that applies `ψ` to the first `m` terms of its argument. -/
def dpt (q : Σ m : ℕ, (Fin m → Bool) → Bool) : (ℕ → Bool) → Bool :=
  fun s => q.2 (fun i : Fin q.1 => s i)

/-- The finitely determined functions on Cantor space. -/
def Dset : Set ((ℕ → Bool) → Bool) := range dpt

/-- The finitely determined functions form a countable set. -/
theorem countable_Dset : Dset.Countable := countable_range _

/-- Finitely many binary sequences are told apart by some finite initial segment. -/
theorem exists_prefix_separating (I : Finset (ℕ → Bool)) :
    ∃ m, ∀ s ∈ I, ∀ t ∈ I, (∀ i < m, s i = t i) → s = t := by
  classical
  let n : (ℕ → Bool) × (ℕ → Bool) → ℕ := fun p =>
    if h : p.1 = p.2 then 0 else (Function.ne_iff.mp h).choose + 1
  refine ⟨(I ×ˢ I).sup n, fun s hs t ht hst => ?_⟩
  by_contra h
  have hle : n (s, t) ≤ (I ×ˢ I).sup n := Finset.le_sup (Finset.mem_product.mpr ⟨hs, ht⟩)
  have hn : n (s, t) = (Function.ne_iff.mp h).choose + 1 := dite_eq_right h
  exact (Function.ne_iff.mp h).choose_spec (hst _ (by omega))

/-- Every function on Cantor space agrees with a finitely determined one on a given finite set. -/
theorem exists_mem_Dset_eqOn (z : (ℕ → Bool) → Bool) (I : Finset (ℕ → Bool)) :
    ∃ δ ∈ Dset, ∀ s ∈ I, δ s = z s := by
  classical
  obtain ⟨m, hm⟩ := exists_prefix_separating I
  let ψ : (Fin m → Bool) → Bool := fun w =>
    if h : ∃ s ∈ I, (fun i : Fin m => s i) = w then z h.choose else false
  refine ⟨dpt ⟨m, ψ⟩, mem_range_self _, fun s hs => ?_⟩
  have h : ∃ s' ∈ I, (fun i : Fin m => s' i) = (fun i : Fin m => s i) := ⟨s, hs, rfl⟩
  change ψ (fun i : Fin m => s i) = z s
  simp only [ψ, dite_eq_left h]
  congr 1
  refine hm _ h.choose_spec.1 _ hs fun i hi => ?_
  exact congrFun h.choose_spec.2 ⟨i, hi⟩

/-- The finitely determined functions are dense in the Cantor cube. -/
theorem dense_Dset : Dense Dset := by
  refine dense_iff_inter_open.mpr fun U hU ⟨z, hz⟩ => ?_
  obtain ⟨I, u, hu, hIU⟩ := isOpen_pi_iff.mp hU z hz
  obtain ⟨δ, hδ, hδz⟩ := exists_mem_Dset_eqOn z I
  refine ⟨δ, hIU fun a ha => ?_, hδ⟩
  rw [hδz a ha]
  exact (hu a ha).2

/-- The coordinate projections are finitely determined. -/
theorem eval_mem_Dset (n : ℕ) : (fun s : ℕ → Bool => s n) ∈ Dset :=
  ⟨⟨n + 1, fun w => w ⟨n, Nat.lt_succ_self n⟩⟩, rfl⟩

/-- There are infinitely many finitely determined functions. -/
theorem infinite_Dset : Dset.Infinite := by
  refine Set.infinite_of_injective_forall_mem (f := fun n (s : ℕ → Bool) => s n) ?_ eval_mem_Dset
  intro a b hab
  by_contra h
  have := congrFun hab (fun i => decide (i = a))
  simp only [decide_true] at this
  exact h (of_decide_eq_true this.symm).symm

/-- Two finitely determined functions agreeing on the eventually-false sequences are equal. -/
theorem eq_of_eqOn_evZero {δ δ' : (ℕ → Bool) → Bool} (hδ : δ ∈ Dset) (hδ' : δ' ∈ Dset)
    (h : EqOn δ δ' evZero) : δ = δ' := by
  obtain ⟨⟨m, ψ⟩, rfl⟩ := hδ
  obtain ⟨⟨m', ψ'⟩, rfl⟩ := hδ'
  funext s
  let s' : ℕ → Bool := fun i => if i < max m m' then s i else false
  have hs' : s' ∈ evZero := ⟨max m m', fun i hi => ite_eq_right (by omega)⟩
  have e1 : dpt ⟨m, ψ⟩ s = dpt ⟨m, ψ⟩ s' := by
    simp only [dpt, s']
    congr 1
    funext i
    rw [ite_eq_left (by omega)]
  have e2 : dpt ⟨m', ψ'⟩ s = dpt ⟨m', ψ'⟩ s' := by
    simp only [dpt, s']
    congr 1
    funext i
    rw [ite_eq_left (by omega)]
  rw [e1, e2, h hs']

end TopologyByExample.OpenProblems.Solutions.TbeOp1059

end
end _Consolidated_003

-- Source: TbeOp1059/Space.lean
section _Consolidated_004

/-!
# A nowhere separable compact space embedded in the Cantor cube

Let `Pt` be the power set of `ℕ` with the discrete topology. The countable power `Kc` of its
one-point compactification is a compact Hausdorff space that is nowhere separable. It embeds in
the Cantor cube `(ℕ → Bool) → Bool` by a continuous injection `hmap` whose values all vanish on
the eventually-false sequences: a point `x` is sent to the indicator of the set of codes of the
pairs `(i, P)` with `x i = P`, and no code is eventually false.

The space `Kc` is one of the nowhere separable compacta of weight at most continuum listed in §4.2
of I. Juhász, J. van Mill and L. Soukup, *Condensations with extra properties*, arXiv:2511.13850v1
(2025), an unrefereed preprint, read in full. The proofs here and the coding are the agents' own.
That points of `Pt` are isolated in the one-point compactification is
`TopologyByExample.FortSpaces.isOpen_singleton_coe`. Not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Function TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1059

/-- `Set ℕ` with the discrete topology. -/
def Pt : Type := Set ℕ

/-- A point of `Pt` viewed as a set of natural numbers. -/
def Pt.toSet (P : Pt) : Set ℕ := P

/-- The discrete topology on `Pt`. -/
instance : TopologicalSpace Pt := ⊥

/-- `Pt` is discrete. -/
instance : DiscreteTopology Pt := ⟨rfl⟩

/-- `Pt` is locally compact, being discrete. -/
instance : WeaklyLocallyCompactSpace Pt where
  exists_compact_mem_nhds x := ⟨{x}, isCompact_singleton, by simp [nhds_discrete]⟩

/-- The compact space: the countable power of the one-point compactification of `Pt`. -/
abbrev Kc : Type := ℕ → OnePoint Pt

example : CompactSpace Kc := inferInstance
example : T2Space Kc := inferInstance
example : Nonempty Kc := inferInstance

/-- `Pt` is uncountable, by Cantor's theorem. -/
theorem uncountable_Pt : ¬ (univ : Set Pt).Countable := by
  intro h
  obtain ⟨f, hf⟩ := h.exists_eq_range ⟨(∅ : Set ℕ), mem_univ _⟩
  refine Function.cantor_surjective (α := ℕ) f fun P => ?_
  have : (P : Pt) ∈ range f := hf ▸ mem_univ _
  exact this

/-- The singleton of a point of `Pt` is clopen in the one-point compactification. -/
theorem isClopen_singleton_coe (p : Pt) :
    IsClopen ({(p : OnePoint Pt)} : Set (OnePoint Pt)) :=
  ⟨isClosed_singleton, FortSpaces.isOpen_singleton_coe p⟩

/-- The one-point compactification of `Pt` is not separable. -/
theorem not_isSeparable_univ_onePoint : ¬ IsSeparable (univ : Set (OnePoint Pt)) := by
  rintro ⟨c, hc, hsub⟩
  have hmem : ∀ p : Pt, (p : OnePoint Pt) ∈ c := by
    intro p
    obtain ⟨y, hy, hyc⟩ := mem_closure_iff.1 (hsub (mem_univ (p : OnePoint Pt))) _
      (FortSpaces.isOpen_singleton_coe p) rfl
    rw [mem_singleton_iff.1 hy] at hyc
    exact hyc
  apply uncountable_Pt
  have : ((↑) : Pt → OnePoint Pt) ⁻¹' c = univ := eq_univ_of_forall hmem
  rw [← this]
  exact hc.preimage OnePoint.coe_injective

/-- No nonempty open subset of `Kc` is separable. -/
theorem nowhereSeparable_kc : NowhereSeparable Kc := by
  rintro V hV ⟨x, hx⟩ hsep
  obtain ⟨I, u, hu, hIu⟩ := isOpen_pi_iff.1 hV x hx
  obtain ⟨j, hj⟩ := Infinite.exists_notMem_finset I
  have himg : (fun y : Kc => y j) '' V = univ := by
    refine eq_univ_of_forall fun q => ⟨Function.update x j q, hIu fun a ha => ?_, by simp⟩
    have hne : a ≠ j := fun h => hj (h ▸ ha)
    rw [Function.update_of_ne hne]
    exact (hu a ha).2
  exact not_isSeparable_univ_onePoint (himg ▸ hsep.image (continuous_apply j))

open scoped Classical in
/-- Coding of `ℕ × Pt` into Cantor space. -/
noncomputable def code (q : ℕ × Pt) : ℕ → Bool := fun n =>
  if (Nat.unpair n).1 = 0 then true
  else if (Nat.unpair n).1 = 1 then decide ((Nat.unpair n).2 = q.1)
  else if (Nat.unpair n).1 = 2 then decide ((Nat.unpair n).2 ∈ q.2.toSet)
  else false

/-- The values of a code at the pairs with first coordinate `0`. -/
theorem code_pair_zero (q : ℕ × Pt) (j : ℕ) : code q (Nat.pair 0 j) = true := by
  simp [code]

open scoped Classical in
/-- The values of a code at the pairs with first coordinate `1`. -/
theorem code_pair_one (q : ℕ × Pt) (j : ℕ) : code q (Nat.pair 1 j) = decide (j = q.1) := by
  simp [code]

open scoped Classical in
/-- The values of a code at the pairs with first coordinate `2`. -/
theorem code_pair_two (q : ℕ × Pt) (j : ℕ) :
    code q (Nat.pair 2 j) = decide (j ∈ q.2.toSet) := by
  simp [code]

/-- Distinct pairs have distinct codes. -/
theorem code_injective : Injective code := by
  rintro ⟨i, P⟩ ⟨i', P'⟩ h
  have hi : i = i' := by
    have := congrFun h (Nat.pair 1 i)
    simpa [code_pair_one] using this
  have hP : P = P' := by
    change P.toSet = P'.toSet
    refine Set.ext fun j => ?_
    have := congrFun h (Nat.pair 2 j)
    simpa [code_pair_two] using this
  rw [hi, hP]

/-- No code is eventually false. -/
theorem code_not_mem_evZero (q : ℕ × Pt) : code q ∉ evZero := by
  rintro ⟨N, hN⟩
  have := hN (Nat.pair 0 N) (Nat.right_le_pair 0 N)
  rw [code_pair_zero] at this
  exact Bool.noConfusion this

open scoped Classical in
/-- The map from `Kc` to the Cantor cube: `hmap x` is the indicator of the set of codes of the
pairs `(i, P)` with `x i = P`. -/
noncomputable def hmap (x : Kc) (s : ℕ → Bool) : Bool :=
  if hs : s ∈ range code then
    decide (x (Classical.choose hs).1 = ((Classical.choose hs).2 : OnePoint Pt))
  else false

open scoped Classical in
/-- The value of `hmap x` at the code of `(i, P)`. -/
theorem hmap_code (x : Kc) (q : ℕ × Pt) :
    hmap x (code q) = decide (x q.1 = (q.2 : OnePoint Pt)) := by
  have hs : code q ∈ range code := mem_range_self q
  have hq : Classical.choose hs = q := code_injective (Classical.choose_spec hs)
  simp only [hmap, hs, dite_true, hq]

open scoped Classical in
/-- Testing whether a point of the one-point compactification equals a given point of `Pt` is
continuous. -/
theorem continuous_decide_eq_coe (P : Pt) :
    Continuous fun y : OnePoint Pt => decide (y = (P : OnePoint Pt)) := by
  have := (continuous_boolIndicator_iff_isClopen _).2 (isClopen_singleton_coe P)
  convert this using 2 with y
  simp [Set.boolIndicator]

/-- The map `hmap` is continuous. -/
theorem continuous_hmap : Continuous hmap := by
  refine continuous_pi fun s => ?_
  by_cases hs : s ∈ range code
  · obtain ⟨q, rfl⟩ := hs
    simp only [hmap_code]
    exact (continuous_decide_eq_coe q.2).comp (continuous_apply q.1)
  · simp only [hmap, hs, dite_false]
    exact continuous_const

/-- The map `hmap` is injective. -/
theorem hmap_injective : Injective hmap := by
  intro x x' h
  funext i
  have key : ∀ P : Pt, x i = (P : OnePoint Pt) ↔ x' i = (P : OnePoint Pt) := by
    intro P
    have := congrFun h (code (i, P))
    simpa [hmap_code] using this
  cases hx : x i with
  | infty =>
    cases hx' : x' i with
    | infty => rfl
    | coe P => exact absurd ((key P).2 hx') (by rw [hx]; exact OnePoint.infty_ne_coe P)
  | coe P => exact ((key P).1 hx).symm

/-- Every value of `hmap` vanishes on the eventually-false sequences. -/
theorem hmap_eq_false {s : ℕ → Bool} (hs : s ∈ evZero) (x : Kc) : hmap x s = false := by
  have hs' : s ∉ range code := by
    rintro ⟨q, rfl⟩
    exact code_not_mem_evZero q hs
  simp only [hmap, hs', dite_false]

end TopologyByExample.OpenProblems.Solutions.TbeOp1059

end
end _Consolidated_004

-- Source: TbeOp1142/Strips.lean
section _Consolidated_005

/-!
# Matching convergent sequences with vertical strips

Partition the real line at each term of a strictly increasing convergent sequence and its
limit. Matching corresponding strips gives an area-preserving bijection of the plane.

The proof was written by an AI model (OpenAI's Codex, GPT-6.2 Astra) and checked by Claude
agents and by Lean.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Topology MeasureTheory

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1142

private def label (u : ℕ → ℝ) (x : ℝ) : Option ℕ := by
  classical
  exact if h : ∃ n, x < u n then some (Nat.find h) else none

private theorem label_some {u : ℕ → ℝ} {x : ℝ} {n : ℕ} :
    label u x = some n ↔ x < u n ∧ ∀ m < n, u m ≤ x := by
  classical
  unfold label
  split_ifs with h
  · simp [Nat.find_eq_iff]
  · simp only [false_iff, not_and]
    exact fun hx ↦ (h ⟨n, hx⟩).elim

private theorem label_none {u : ℕ → ℝ} {a x : ℝ} (hu : StrictMono u)
    (ha : Tendsto u atTop (𝓝 a)) : label u x = none ↔ a ≤ x := by
  classical
  have hle n : u n ≤ a := ge_of_tendsto ha ((eventually_ge_atTop n).mono fun _ h ↦ hu.monotone h)
  unfold label
  split_ifs with h
  · obtain ⟨n, hn⟩ := h
    simp [(hn.trans_le (hle n)).not_ge]
  · simp only [true_iff]
    exact le_of_tendsto' ha fun n ↦ le_of_not_gt fun hn ↦ h ⟨n, hn⟩

private theorem label_succ {u : ℕ → ℝ} (hu : StrictMono u) (x : ℝ) (n : ℕ) :
    label u x = some (n + 1) ↔ u n ≤ x ∧ x < u (n + 1) := by
  rw [label_some]
  exact ⟨fun h ↦ ⟨h.2 _ n.lt_succ_self, h.1⟩,
    fun h ↦ ⟨h.2, fun m hm ↦ (hu.monotone (Nat.le_of_lt_succ hm)).trans h.1⟩⟩

private theorem label_cut {u : ℕ → ℝ} (hu : StrictMono u) (x : ℝ) (n : ℕ) :
    x < u n ↔ ∃ k ≤ n, label u x = some k := by
  classical
  constructor
  · intro hx
    have he : ∃ k, x < u k := ⟨n, hx⟩
    exact ⟨Nat.find he, Nat.find_min' he hx, by simp [label, he]⟩
  · rintro ⟨k, hk, hh⟩
    exact (label_some.mp hh).1.trans_le (hu.monotone hk)

private theorem measurable_labels {u : ℕ → ℝ} {a : ℝ} (hu : StrictMono u)
    (ha : Tendsto u atTop (𝓝 a)) (k : Option ℕ) :
    MeasurableSet ((fun p : Plane ↦ label u p.1) ⁻¹' {k}) := by
  cases k with
  | none =>
    simpa only [preimage, mem_singleton_iff, label_none hu ha] using
      (measurableSet_le (measurable_const (a := a)) measurable_fst)
  | some n =>
    cases n with
    | zero =>
      simpa [preimage, label_some] using
        (measurableSet_lt (show Measurable (Prod.fst : Plane → ℝ) from measurable_fst)
          (measurable_const (a := u 0)))
    | succ n =>
      simpa only [preimage, mem_singleton_iff, label_succ hu, inter_def, mem_ofPred_eq] using
        ((measurableSet_le (measurable_const (a := u n)) measurable_fst).inter
          (measurableSet_lt measurable_fst (measurable_const (a := u (n + 1)))))

/-- Match the cutoff half-planes at all sequence terms and at their limits, keeping the
horizontal coordinate independent of the vertical coordinate and commuting with vertical
reflection. -/
theorem exists_match_strips {u v : ℕ → ℝ} {a b : ℝ} (hu : StrictMono u)
    (ha : Tendsto u atTop (𝓝 a)) (hv : StrictMono v) (hb : Tendsto v atTop (𝓝 b)) :
    ∃ M : Motion,
      (∀ p : Plane, M.e (p.1, -p.2) = ((M.e p).1, -(M.e p).2)) ∧
      (∀ (p : Plane) n, p.1 < u n ↔ (M.e p).1 < v n) ∧
      (∀ p : Plane, p.1 < a ↔ (M.e p).1 < b) := by
  let c n := (v (n + 1) - v n) / (u (n + 1) - u n)
  have hc n : 0 < c n := div_pos (sub_pos.mpr (hv n.lt_succ_self))
    (sub_pos.mpr (hu n.lt_succ_self))
  let f : Option ℕ → Motion
    | none => stretch 1 (b - a) zero_lt_one
    | some 0 => stretch 1 (v 0 - u 0) zero_lt_one
    | some (n + 1) => stretch (c n) (v n - c n * u n) (hc n)
  have hm k (p : Plane) : label u p.1 = k ↔ label v ((f k).e p).1 = k := by
    cases k with
    | none =>
      rw [label_none hu ha, label_none hv hb]
      change a ≤ p.1 ↔ b ≤ 1 * p.1 + (b - a)
      constructor <;> intro h <;> linarith
    | some n =>
      cases n with
      | zero =>
        simp only [label_some, Nat.not_lt_zero, IsEmpty.forall_iff, implies_true, and_true]
        change p.1 < u 0 ↔ 1 * p.1 + (v 0 - u 0) < v 0
        constructor <;> intro h <;> linarith
      | succ n =>
        rw [label_succ hu, label_succ hv]
        change _ ↔ v n ≤ c n * p.1 + (v n - c n * u n) ∧
          c n * p.1 + (v n - c n * u n) < v (n + 1)
        have ht : c n * (u (n + 1) - u n) = v (n + 1) - v n :=
          div_mul_cancel₀ _ (sub_ne_zero.mpr (hu n.lt_succ_self).ne')
        rw [mul_sub] at ht
        constructor
        · rintro ⟨hl, hr⟩
          constructor
          · linarith [mul_le_mul_of_nonneg_left hl (hc n).le]
          · linarith [mul_lt_mul_of_pos_left hr (hc n)]
        · rintro ⟨hl, hr⟩
          exact ⟨le_of_mul_le_mul_left (by linarith : c n * u n ≤ c n * p.1) (hc n),
            lt_of_mul_lt_mul_left (by linarith : c n * p.1 < c n * u (n + 1)) (hc n).le⟩
  let M := paste _ _ (measurable_labels hu ha) (measurable_labels hv hb) f hm
  have he p : label u p.1 = label v (M.e p).1 := ((hm _ p).mp rfl).symm
  refine ⟨M, ?_, ?_, ?_⟩
  · intro p
    change (f (label u p.1)).e (p.1, -p.2) =
      (((f (label u p.1)).e p).1, -((f (label u p.1)).e p).2)
    cases label u p.1 with
    | none => simp [f, stretch]
    | some n => cases n <;> simp [f, stretch]
  · intro p n
    rw [label_cut hu, label_cut hv, he]
  · intro p
    rw [lt_iff_not_ge, lt_iff_not_ge, ← label_none hu ha, ← label_none hv hb, he]

end TopologyByExample.OpenProblems.Solutions.TbeOp1142

end
end _Consolidated_005

-- Source: TbeOp1173/TotallyMinimal.lean
section _Consolidated_006

/-!
# The plane motion group is totally minimal

Every continuous surjective homomorphism `φ` from `PlaneMotion = ℂ ⋊ 𝕋` onto a Hausdorff
topological group `H` is an open map. (A Hausdorff topological group with this property is called
*totally minimal*.)

As W. Xi and M. Shlossberg report (*C-minimal topological groups*, arXiv:2010.03208, Remark 3.12
and Example 3.13), the total minimality of the Euclidean motion groups `ℝⁿ ⋊ SO(n)`, `n ≥ 2`, is
due to M. Mayer (1997, Examples 2.6(i)); T. Banakh (*Categorically closed topological groups*,
2017, Theorem 13) gives another route; and the case `n = 2` answers Question 3.10(b) of Dikranjan
and Megrelishvili. Neither Mayer's nor Banakh's paper was read; the elementary argument below is
the agents' own and may differ from theirs.

## The argument

Let `D = { g | ‖g.z‖ ≤ 1 }`, a compact set containing the rotation subgroup. By the openness
criterion `isOpenMap_of_isCompact_image_mem_nhds` it suffices to show that `φ(D)` is a
neighbourhood of `1`. Suppose not. Then every neighbourhood `W` of `1` in `H` contains `φ(g)` for
some `g` with `‖g.z‖ > 1`. The commutator of `g` with the half-turn `(0, -1)` is the translation
by `c = -2 r⁻¹ z`, of length `> 2`, and its image lies in `W⁻¹ W'`, where `W'` is a conjugate of
`W`. Since the circle is compact, every neighbourhood `V₁` of `1` contains a neighbourhood that
stays inside `V₁` under conjugation by every `φ(0, t)` (a tube-lemma argument). Hence, for a
suitable `W`, the images of the translations by `t c` lie in `V₁` for all unit `t`. Every complex
number of modulus at most `2` is a sum of two unit complex numbers, so the translation by `1` is
the product of the translations by `t c` and `u c` for some unit `t, u`, and its image lies in
`V₁ V₁`. As `V₁` can be chosen inside any given neighbourhood `V`, the image of the translation
by `1` lies in every neighbourhood of `1`, so it is `1` because `H` is Hausdorff. Then `φ` kills
every translation, so `φ(G)` is the image of the rotations, which lie in `D`; thus `φ(D) = H`,
a contradiction.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1173.PlaneMotion

open Topology Filter Set Function Pointwise

/-- Every complex number of modulus at most `2` is the sum of two unit complex numbers. -/
theorem exists_circle_add_eq (v : ℂ) (hv : ‖v‖ ≤ 2) : ∃ t u : Circle, (t : ℂ) + u = v := by
  set α := Complex.arg v
  set β := Real.arccos (‖v‖ / 2)
  refine ⟨Circle.exp (α + β), Circle.exp (α - β), ?_⟩
  have h1 : -1 ≤ ‖v‖ / 2 := by linarith [norm_nonneg v]
  have h2 : ‖v‖ / 2 ≤ 1 := by linarith
  rw [Circle.coe_exp, Circle.coe_exp]
  calc Complex.exp (↑(α + β) * Complex.I) + Complex.exp (↑(α - β) * Complex.I)
      = Complex.exp (α * Complex.I) *
          (Complex.exp (β * Complex.I) + Complex.exp (-β * Complex.I)) := by
        rw [mul_add, ← Complex.exp_add, ← Complex.exp_add]
        push_cast
        ring_nf
    _ = Complex.exp (α * Complex.I) * (2 * Complex.cos β) := by rw [Complex.two_cos]
    _ = ‖v‖ * Complex.exp (α * Complex.I) := by
        rw [← Complex.ofReal_cos, Real.cos_arccos h1 h2]
        push_cast
        ring
    _ = v := Complex.norm_mul_exp_arg_mul_I v

/-- **Total minimality of `ℂ ⋊ 𝕋`.** Every continuous surjective homomorphism from the plane
motion group onto a Hausdorff topological group is an open map. -/
theorem isOpenMap_of_continuous_surjective {H : Type*} [Group H] [TopologicalSpace H]
    [IsTopologicalGroup H] [T2Space H] (φ : PlaneMotion →* H) (hφ : Continuous φ)
    (hs : Surjective φ) : IsOpenMap φ := by
  refine isOpenMap_of_isCompact_image_mem_nhds φ hφ (isCompact_closedBall_z 1) ?_
  by_contra hD
  set ψ : Circle → H := fun t ↦ φ (rot t) with hψdef
  have hψ : Continuous ψ := hφ.comp continuous_rot
  -- every neighbourhood of `1` contains the image of a long element
  have hi : ∀ W ∈ 𝓝 (1 : H), ∃ g : PlaneMotion, φ g ∈ W ∧ 1 < ‖g.z‖ := by
    intro W hW
    by_contra hcon
    push Not at hcon
    apply hD
    refine mem_of_superset hW fun h hh ↦ ?_
    obtain ⟨g, rfl⟩ := hs h
    exact ⟨g, hcon g hh, rfl⟩
  -- conjugation by the rotations is uniformly continuous at `1`
  have tube : ∀ V ∈ 𝓝 (1 : H),
      {h : H | ∀ t : Circle, ψ t * h * (ψ t)⁻¹ ∈ V} ∈ 𝓝 (1 : H) := by
    intro V hV
    have := (isCompact_univ (X := Circle)).eventually_forall_of_forall_eventually
      (x₀ := (1 : H)) (P := fun h t ↦ ψ t * h * (ψ t)⁻¹ ∈ V) ?_
    · filter_upwards [this] with h hh t using hh t (mem_univ t)
    intro t _
    have hc : Continuous fun p : H × Circle ↦ ψ p.2 * p.1 * (ψ p.2)⁻¹ := by fun_prop
    exact hc.continuousAt.preimage_mem_nhds (by simpa using hV)
  have hconj : ∀ (t : Circle) (z : ℂ), φ (trans (t * z)) = ψ t * φ (trans z) * (ψ t)⁻¹ := by
    intro t z
    rw [← rot_mul_trans_mul_rot_inv]
    simp [hψdef, map_mul, map_inv]
  -- the image of the translation by `1` lies in every neighbourhood of `1`
  have hii : ∀ V ∈ 𝓝 (1 : H), φ (trans 1) ∈ V := by
    intro V hV
    obtain ⟨V₁, hV₁o, hV₁1, hV₁V⟩ := exists_open_nhds_one_mul_subset hV
    have hS := tube V₁ (hV₁o.mem_nhds hV₁1)
    obtain ⟨V₃, hV₃o, hV₃1, hV₃S⟩ := exists_open_nhds_one_mul_subset hS
    have hV₂ : V₃ ∩ V₃⁻¹ ∈ 𝓝 (1 : H) :=
      inter_mem (hV₃o.mem_nhds hV₃1) (inv_mem_nhds_one H (hV₃o.mem_nhds hV₃1))
    obtain ⟨g, hgW, hg⟩ := hi _ (tube _ hV₂)
    have ha : φ g ∈ V₃ ∩ V₃⁻¹ := by simpa [hψdef, show rot 1 = 1 from rfl] using hgW 1
    have hb := hgW (-1)
    set c : ℂ := -2 * ((g.r : ℂ)⁻¹ * g.z) with hc
    have hkey : g⁻¹ * (rot (-1) * g * (rot (-1))⁻¹) = trans c := by
      ext
      · simp [hc]
        ring
      · simp
    have hcS : φ (trans c) ∈ {h : H | ∀ t : Circle, ψ t * h * (ψ t)⁻¹ ∈ V₁} := by
      rw [← hkey, map_mul, map_inv]
      refine hV₃S (Set.mul_mem_mul ha.2 ?_)
      simpa [hψdef, map_mul, map_inv] using hb.1
    have hcnorm : ‖c‖ = 2 * ‖g.z‖ := by simp [hc]
    have hc0 : c ≠ 0 := by
      intro h0
      rw [h0, norm_zero] at hcnorm
      linarith
    obtain ⟨t, u, htu⟩ := exists_circle_add_eq c⁻¹ (by
      rw [norm_inv, hcnorm]
      have : (1 : ℝ) ≤ 2 * ‖g.z‖ := by linarith
      calc (2 * ‖g.z‖)⁻¹ ≤ 1 := inv_le_one_of_one_le₀ this
        _ ≤ 2 := by norm_num)
    have h1 : trans 1 = trans (t * c) * trans (u * c) := by
      rw [← trans_add, ← add_mul, htu, inv_mul_cancel₀ hc0]
    rw [h1, map_mul, hconj, hconj]
    exact hV₁V (Set.mul_mem_mul (hcS t) (hcS u))
  have h1 : φ (trans 1) = 1 := by
    by_contra hne
    exact hii _ (isOpen_compl_singleton.mem_nhds (Ne.symm hne)) rfl
  -- hence `φ` kills every translation
  have hrot : ∀ t : Circle, φ (trans t) = 1 := by
    intro t
    have := hconj t 1
    rw [mul_one] at this
    rw [this, h1]
    simp
  have hdisc : ∀ v : ℂ, ‖v‖ ≤ 2 → φ (trans v) = 1 := by
    intro v hv
    obtain ⟨t, u, rfl⟩ := exists_circle_add_eq v hv
    rw [trans_add, map_mul, hrot, hrot, one_mul]
  have hall : ∀ w : ℂ, φ (trans w) = 1 := by
    intro w
    obtain ⟨n, hn⟩ := exists_nat_ge (‖w‖ / 2)
    have hpos : (0 : ℝ) < n + 1 := by positivity
    have hw : w = ((n + 1 : ℕ) : ℂ) * (w / ((n + 1 : ℕ) : ℂ)) := by
      field_simp
    rw [hw, trans_nsmul, map_pow, hdisc, one_pow]
    rw [norm_div, Complex.norm_natCast, div_le_iff₀ (by exact_mod_cast hpos)]
    push_cast
    linarith
  -- so the image of `D` is everything
  apply hD
  have : φ '' {g : PlaneMotion | ‖g.z‖ ≤ 1} = univ := by
    refine eq_univ_of_forall fun h ↦ ?_
    obtain ⟨g, rfl⟩ := hs h
    refine ⟨rot g.r, by simp, ?_⟩
    conv_rhs => rw [eq_trans_mul_rot g]
    rw [map_mul, hall, one_mul]
  rw [this]
  exact univ_mem

end TopologyByExample.OpenProblems.Solutions.TbeOp1173.PlaneMotion

end
end _Consolidated_006

-- Source: TbeOp1292/Convergence.lean
section _Consolidated_007

/-!
# Dow's key lemma: the sequential derived set is idempotent

Fix a `DowScale` `g`. Dow's topology `τ_g` on finite sequences has as subbase the cones `[s]`,
their complements and the sets `U (g α)`. Convergence of a set `I` of sequences to `t` in `τ_g`
(every neighbourhood of `t` contains all but finitely many members of `I`) is the subbase
condition `Conv0`. For a set `A`, `Lim0 A` is `A` together with all limits of infinite subsets
of `A` (Dow's `A^(1)`, Definition 3.3).

The main result is `Lim0_Lim0`: `Lim0 (Lim0 A) ⊆ Lim0 A` (Dow's Lemma 3.4). We follow Dow's
proof in A. Dow, `π`-weight and the Fréchet–Urysohn property, Topology Appl. 174 (2014) 56–61
(preprint read in full), with minor reorganisation: we bound all thresholds below an index at
once (by smallness of initial segments) instead of choosing coherent thresholds, the recursion
need not produce increasing indices, and the property of `U (g β)` used for indices above the
supremum is `mem_U_of_idx_lt`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1292

/-- A property eventually true on `ℕ` fails only finitely often. -/
theorem finite_of_eventually {p : ℕ → Prop} (h : ∀ᶠ n in atTop, p n) : {n | ¬ p n}.Finite := by
  rw [← Nat.cofinite_eq_atTop] at h
  exact Filter.eventually_cofinite.1 h

/-- A property failing only finitely often on `ℕ` is eventually true. -/
theorem eventually_of_finite {p : ℕ → Prop} (h : {n | ¬ p n}.Finite) : ∀ᶠ n in atTop, p n := by
  rw [← Nat.cofinite_eq_atTop]
  exact Filter.eventually_cofinite.2 h

/-- A recursion producing a decreasing chain of infinite sets of naturals with labels. -/
theorem exists_chain {β : Type*} (b0 : β) (P : β → β → Set ℕ → Prop)
    (step : ∀ b (L : Set ℕ), L.Infinite → ∃ b' L', L'.Infinite ∧ L' ⊆ L ∧ P b b' L') :
    ∃ (a : ℕ → β) (L : ℕ → Set ℕ), (∀ ℓ, (L ℓ).Infinite) ∧
      ∀ ℓ, L (ℓ + 1) ⊆ L ℓ ∧ P (a ℓ) (a (ℓ + 1)) (L (ℓ + 1)) := by
  choose! nb nL hinf hsub hP using step
  let s : ℕ → β × Set ℕ := fun ℓ ↦
    Nat.rec (b0, univ) (fun _ p ↦ (nb p.fst p.snd, nL p.fst p.snd)) ℓ
  have hs : ∀ ℓ, (s ℓ).snd.Infinite := by
    intro ℓ
    induction ℓ with
    | zero => exact infinite_univ
    | succ ℓ ih => exact hinf _ _ ih
  exact ⟨fun ℓ ↦ (s ℓ).fst, fun ℓ ↦ (s ℓ).snd, hs, fun ℓ ↦ ⟨hsub _ _ (hs ℓ), hP _ _ (hs ℓ)⟩⟩

/-- A strictly increasing diagonal sequence through a decreasing chain of infinite sets. -/
theorem exists_diag (L : ℕ → Set ℕ) (hinf : ∀ ℓ, (L ℓ).Infinite)
    (hanti : ∀ ℓ, L (ℓ + 1) ⊆ L ℓ) :
    ∃ n : ℕ → ℕ, StrictMono n ∧ ∀ ℓ m, ℓ ≤ m → n m ∈ L ℓ := by
  choose nx hnx hlt using fun ℓ (a : ℕ) ↦ (hinf ℓ).exists_gt a
  let n : ℕ → ℕ := fun ℓ ↦ Nat.rec (nx 0 0) (fun ℓ x ↦ nx (ℓ + 1) x) ℓ
  have hanti' : Antitone L := antitone_nat_of_succ_le hanti
  refine ⟨n, strictMono_nat_of_lt_succ fun ℓ ↦ hlt (ℓ + 1) (n ℓ), fun ℓ m hlm ↦ hanti' hlm ?_⟩
  cases m with
  | zero => exact hnx 0 0
  | succ m => exact hnx (m + 1) (n m)

variable {ι : Type*} [LinearOrder ι] (D : DowScale ι)

/-- Convergence of a set `I` of sequences to `t` in Dow's topology `τ_g`, phrased through its
subbase (cones, complements of cones, and the sets `U (g α)`). -/
structure Conv0 (I : Set (List ℕ)) (t : List ℕ) : Prop where
  cone_of_suffix : ∀ s, s <:+ t → (I \ cone s).Finite
  not_cone : ∀ s, ¬ s <:+ t → (I ∩ cone s).Finite
  U_mem : ∀ α, t ∈ U (D.g α) → (I \ U (D.g α)).Finite

/-- Dow's `A^(1)`: the points of `A` and the `τ_g`-limits of infinite subsets of `A`. -/
def Lim0 (A : Set (List ℕ)) : Set (List ℕ) :=
  {t | t ∈ A ∨ ∃ I ⊆ A, I.Infinite ∧ Conv0 D I t}

variable {D}

/-- Subsets of convergent sets converge. -/
theorem Conv0.mono {I J : Set (List ℕ)} {t : List ℕ} (h : Conv0 D I t) (hJ : J ⊆ I) :
    Conv0 D J t :=
  ⟨fun s hs ↦ (h.cone_of_suffix s hs).subset (sdiff_subset_sdiff_left hJ),
   fun s hs ↦ (h.not_cone s hs).subset (inter_subset_inter_left _ hJ),
   fun α hα ↦ (h.U_mem α hα).subset (sdiff_subset_sdiff_left hJ)⟩

/-- `τ_g` is down-sequential: initial segments of a convergent set converge (Lemma 3.2). -/
theorem Conv0.down {I : Set (List ℕ)} {t : List ℕ} (h : Conv0 D I t) :
    Conv0 D (down I) t := by
  refine ⟨fun s hs ↦ ?_, fun s hs ↦ ?_, fun α hα ↦ ?_⟩
  · refine ((finite_suffixes t).union
      (down_finite (h.cone_of_suffix t (List.suffix_refl t)))).subset ?_
    rintro u ⟨⟨x, hx, hux⟩, hus⟩
    by_cases hxt : t <:+ x
    · left
      rcases List.suffix_or_suffix_of_suffix hux hxt with h1 | h1
      · exact h1
      · exact absurd (hs.trans h1) hus
    · right
      exact ⟨x, ⟨hx, hxt⟩, hux⟩
  · refine (down_finite (h.not_cone s hs)).subset ?_
    rintro u ⟨⟨x, hx, hux⟩, hsu⟩
    exact ⟨x, ⟨hx, (mem_cone.mp hsu).trans hux⟩, hux⟩
  · refine (down_finite (h.U_mem α hα)).subset ?_
    rintro u ⟨⟨x, hx, hux⟩, huU⟩
    exact ⟨x, ⟨hx, fun hxU ↦ huU (mem_U_of_suffix hxU hux)⟩, hux⟩

/-- The immediate successors of `t` converge to `t` in `τ_g`. -/
theorem conv0_cons (t : List ℕ) : Conv0 D (range (· :: t)) t := by
  refine ⟨fun s hs ↦ ?_, fun s hs ↦ ?_, fun α hα ↦ ?_⟩
  · refine finite_empty.subset ?_
    rintro _ ⟨⟨j, rfl⟩, hx⟩
    exact hx (hs.trans (List.suffix_cons j t))
  · refine (finite_singleton s).subset ?_
    rintro _ ⟨⟨j, rfl⟩, hx⟩
    rcases List.suffix_cons_iff.mp hx with h | h
    · exact h.symm
    · exact absurd h hs
  · refine (finite_singleton ((D.g α (idx t) + 1) :: t)).subset ?_
    rintro _ ⟨⟨j, rfl⟩, hx⟩
    obtain ⟨u, hu⟩ : j :: t ∈ W (D.g α) := not_not.mp hx
    rcases List.suffix_cons_iff.mp hu with h | h
    · obtain ⟨h1, rfl⟩ := List.cons.inj h
      rw [h1]
      rfl
    · exact absurd ⟨u, h⟩ hα

/-- `A ⊆ A^(1)`. -/
theorem subset_Lim0 (A : Set (List ℕ)) : A ⊆ Lim0 D A := fun _ h ↦ Or.inl h

/-- Limits of infinite subsets of `A` lie in `A^(1)`. -/
theorem mem_Lim0_of {A I : Set (List ℕ)} {t : List ℕ} (hIA : I ⊆ A) (hI : I.Infinite)
    (h : Conv0 D I t) : t ∈ Lim0 D A :=
  Or.inr ⟨I, hIA, hI, h⟩

/-- Cones are closed for `τ_g`-limits. -/
theorem Lim0_subset_cone {A : Set (List ℕ)} {s : List ℕ} (hA : A ⊆ cone s) :
    Lim0 D A ⊆ cone s := by
  rintro t (ht | ⟨I, hIA, hIinf, hI⟩)
  · exact hA ht
  · by_contra hst
    exact hIinf ((hI.not_cone s hst).subset fun y hy ↦ ⟨hy, hA (hIA hy)⟩)

/-- The combinatorial core of Dow's Lemma 3.4. Given infinite sets `I n ⊆ A` lying above
distinct immediate successors `t⌢j n` of `t`, such that for each `α` with `t ∈ U (g α)` almost
every `I n` is almost contained in `U (g α)`, some infinite subset of `A` converges to `t`. -/
theorem exists_conv0_of_branches [WellFoundedLT ι] [Nonempty ι] {A : Set (List ℕ)}
    {t : List ℕ} (j : ℕ → ℕ) (hj : Function.Injective j) (I : ℕ → Set (List ℕ))
    (hIA : ∀ n, I n ⊆ A) (hIinf : ∀ n, (I n).Infinite) (hIcone : ∀ n, I n ⊆ cone (j n :: t))
    (hgood : ∀ α, t ∈ U (D.g α) → ∀ᶠ n in atTop, (I n \ U (D.g α)).Finite) :
    ∃ J ⊆ A, J.Infinite ∧ Conv0 D J t := by
  classical
  set k : ℕ → ℕ := fun n ↦ idx (j n :: t) with hk_def
  have hk : Function.Injective k := fun a b h ↦ hj (List.cons.inj (idx_injective h)).1
  -- thresholds `f β n` beyond which `I n` lies in `U (g β)`
  have hthr : ∀ β n, ∃ c : ℕ, (I n \ U (D.g β)).Finite →
      ∀ y ∈ I n, c ≤ idx y → y ∈ U (D.g β) := by
    intro β n
    by_cases hfin : (I n \ U (D.g β)).Finite
    · obtain ⟨c, hc⟩ := (hfin.image idx).bddAbove
      refine ⟨c + 1, fun _ y hy hcy ↦ ?_⟩
      by_contra hyU
      have := hc (mem_image_of_mem idx ⟨hy, hyU⟩)
      omega
    · exact ⟨0, fun h ↦ absurd h hfin⟩
  choose f hf using hthr
  have hgood' : ∀ β, t ∈ U (D.g β) →
      ∀ᶠ n in atTop, ∀ y ∈ I n, f β n ≤ idx y → y ∈ U (D.g β) :=
    fun β hβ ↦ (hgood β hβ).mono fun n hn ↦ hf β n hn
  -- bounds of all thresholds below an index
  choose F hF using fun α ↦ D.small α f
  let Q : ι → (ℕ → ℕ) → ℕ → Prop := fun α lo n ↦
    ∃ y ∈ I n, lo n ≤ idx y ∧ idx y < D.g α (k n)
  have step : ∀ (lo : ℕ → ℕ) (L : Set ℕ), L.Infinite →
      ∃ α, {n | n ∈ L ∧ Q α lo n}.Infinite := by
    intro lo L hL
    choose y hyI hy using fun n ↦ exists_le_idx (hIinf n) (lo n)
    obtain ⟨α, hα⟩ := D.exists_infinite_le L hL hk (fun n ↦ idx (y n) + 1)
    refine ⟨α, Set.Infinite.mono ?_ hα⟩
    rintro n ⟨hn, hle⟩
    exact ⟨hn, y n, hyI n, hy n, hle⟩
  obtain ⟨a, L, hLinf, hL⟩ := exists_chain (Classical.arbitrary ι)
    (fun α α' L' ↦ ∀ n ∈ L', Q α' (F α) n)
    (fun α L hL ↦ by
      obtain ⟨α', hα'⟩ := step (F α) L hL
      exact ⟨α', _, hα', fun n hn ↦ hn.1, fun n hn ↦ hn.2⟩)
  obtain ⟨n, hnmono, hnL⟩ := exists_diag L hLinf (fun ℓ ↦ (hL ℓ).1)
  obtain ⟨μ, haμ, hμ⟩ := D.exists_lub a
  -- the selected points: maximal index below `g μ (k (n ℓ))`
  have hsel : ∀ ℓ, ∃ e ∈ I (n ℓ), ∀ y ∈ I (n ℓ), idx y < D.g μ (k (n ℓ)) →
      idx e < D.g μ (k (n ℓ)) ∧ idx y ≤ idx e := by
    intro ℓ
    by_cases hne : ({y | y ∈ I (n ℓ) ∧ idx y < D.g μ (k (n ℓ))}).Nonempty
    · have hfin : {y | y ∈ I (n ℓ) ∧ idx y < D.g μ (k (n ℓ))}.Finite :=
        (finite_idx_lt (D.g μ (k (n ℓ)))).subset fun y hy ↦ hy.2
      obtain ⟨e, ⟨he, helt⟩, hmax⟩ := Set.exists_max_image _ idx hfin hne
      exact ⟨e, he, fun y hy hylt ↦ ⟨helt, hmax y ⟨hy, hylt⟩⟩⟩
    · obtain ⟨e, he⟩ := (hIinf (n ℓ)).nonempty
      exact ⟨e, he, fun y hy hylt ↦ absurd ⟨y, hy, hylt⟩ hne⟩
  choose e heI he using hsel
  have hecone : ∀ ℓ, j (n ℓ) :: t <:+ e ℓ := fun ℓ ↦ hIcone _ (heI ℓ)
  have hjn : Function.Injective (fun ℓ ↦ j (n ℓ)) := hj.comp hnmono.injective
  have heinj : Function.Injective e := fun ℓ ℓ' h ↦
    hjn (eq_of_cons_suffix (hecone ℓ) (h ▸ hecone ℓ'))
  have hkn : Tendsto (fun ℓ ↦ k (n ℓ)) atTop atTop := by
    rw [← Nat.cofinite_eq_atTop]
    exact (hk.comp hnmono.injective).tendsto_cofinite
  have hnt : Tendsto n atTop atTop := hnmono.tendsto_atTop
  have E3 : ∀ m, ∀ᶠ ℓ in atTop, F (a m) (n ℓ) ≤ idx (e ℓ) ∧ idx (e ℓ) < D.g μ (k (n ℓ)) := by
    intro m
    filter_upwards [eventually_ge_atTop (m + 1),
      hkn.eventually (D.le _ _ (haμ (m + 1)))] with ℓ hℓ hle
    obtain ⟨y, hy, hlo, hhi⟩ := (hL m).2 (n ℓ) (hnL (m + 1) ℓ hℓ)
    obtain ⟨h1, h2⟩ := he ℓ y hy (hhi.trans_le hle)
    exact ⟨hlo.trans h2, h1⟩
  have heU : ∀ β, t ∈ U (D.g β) → ∀ᶠ ℓ in atTop, e ℓ ∈ U (D.g β) := by
    intro β hβ
    rcases lt_or_ge β μ with hlt | hge
    · obtain ⟨m, hm⟩ := hμ β hlt
      filter_upwards [E3 m, hnt.eventually (hF (a m) β hm), hnt.eventually (hgood' β hβ)]
        with ℓ h3 h1 h2
      exact h2 _ (heI ℓ) (h1.trans h3.1)
    · have hfin : {ℓ | ¬ j (n ℓ) ≠ D.g β (idx t) + 1}.Finite :=
        ((finite_singleton (D.g β (idx t) + 1)).preimage hjn.injOn).subset
          fun ℓ hℓ ↦ not_not.mp hℓ
      filter_upwards [E3 0, hkn.eventually (D.le _ _ hge), eventually_of_finite hfin]
        with ℓ h3 h1 hne
      exact mem_U_of_idx_lt (D.mono β) hβ hne (hecone ℓ) (h3.2.trans_le h1)
  refine ⟨range e, ?_, infinite_range_of_injective heinj,
    ⟨fun s hs ↦ ?_, fun s hs ↦ ?_, fun β hβ ↦ ?_⟩⟩
  · rintro _ ⟨ℓ, rfl⟩
    exact hIA _ (heI ℓ)
  · refine finite_empty.subset ?_
    rintro _ ⟨⟨ℓ, rfl⟩, hns⟩
    exact hns (hs.trans ((List.suffix_cons _ t).trans (hecone ℓ)))
  · by_cases hts : t <:+ s
    · obtain ⟨b, hb⟩ := exists_cons_suffix hts (fun h ↦ hs (by rw [h]))
      refine (((finite_singleton b).preimage hjn.injOn).image e).subset ?_
      rintro _ ⟨⟨ℓ, rfl⟩, hsl⟩
      exact ⟨ℓ, eq_of_cons_suffix (hecone ℓ) (hb.trans hsl), rfl⟩
    · refine finite_empty.subset ?_
      rintro _ ⟨⟨ℓ, rfl⟩, hsl⟩
      rcases List.suffix_or_suffix_of_suffix (mem_cone.mp hsl)
          ((List.suffix_cons _ t).trans (hecone ℓ)) with h | h
      · exact hs h
      · exact hts h
  · refine ((finite_of_eventually (heU β hβ)).image e).subset ?_
    rintro _ ⟨⟨ℓ, rfl⟩, hℓ⟩
    exact ⟨ℓ, hℓ, rfl⟩

/-- Dow's Lemma 3.4: `(A^(1))^(1) = A^(1)` for the topology `τ_g`. -/
theorem Lim0_Lim0 [WellFoundedLT ι] [Nonempty ι] (A : Set (List ℕ)) :
    Lim0 D (Lim0 D A) ⊆ Lim0 D A := by
  classical
  rintro t (ht | ⟨J, hJA, hJinf, hJ⟩)
  · exact ht
  by_cases hJA' : (J ∩ A).Infinite
  · exact mem_Lim0_of inter_subset_right hJA' (hJ.mono inter_subset_left)
  set J1 : Set (List ℕ) := {x | x ∈ J ∧ t <:+ x ∧ x ∉ A ∧ x ≠ t} with hJ1
  have hJ1inf : J1.Infinite := by
    have hfin : (J \ J1).Finite := by
      refine ((hJ.cone_of_suffix t (List.suffix_refl t)).union
        ((not_infinite.mp hJA').union (finite_singleton t))).subset ?_
      rintro x ⟨hxJ, hx⟩
      by_cases h1 : t <:+ x
      · by_cases h2 : x ∈ A
        · exact Or.inr (Or.inl ⟨hxJ, h2⟩)
        · by_cases h3 : x = t
          · exact Or.inr (Or.inr h3)
          · exact absurd ⟨hxJ, h1, h2, h3⟩ hx
      · exact Or.inl ⟨hxJ, h1⟩
    exact Set.Infinite.mono (fun x (hx : x ∈ J \ (J \ J1)) ↦ not_not.mp fun h ↦ hx.2 ⟨hx.1, h⟩)
      (hJinf.sdiff hfin)
  have hlim : ∀ x ∈ J1, ∃ Ix ⊆ A, Ix.Infinite ∧ Conv0 D Ix x := by
    intro x hx
    rcases hJA hx.1 with h | h
    · exact absurd h hx.2.2.1
    · exact h
  choose! Ix hIxA hIxinf hIx using hlim
  have hbr : ∀ x ∈ J1, ∃ b, b :: t <:+ x := fun x hx ↦ exists_cons_suffix hx.2.1 hx.2.2.2
  choose! br hbr using hbr
  have hBinf : (br '' J1).Infinite := by
    intro hfin
    apply hJ1inf
    refine (hfin.biUnion fun b _ ↦ hJ.not_cone (b :: t) (not_cons_suffix_self b t)).subset ?_
    intro x hx
    exact mem_biUnion (mem_image_of_mem br hx) ⟨hx.1, hbr x hx⟩
  obtain ⟨j, hj, hjB⟩ : ∃ j : ℕ → ℕ, Function.Injective j ∧ ∀ m, j m ∈ br '' J1 :=
    ⟨fun m ↦ (hBinf.natEmbedding _ m : ℕ),
      fun a b h ↦ (hBinf.natEmbedding _).injective (Subtype.ext h),
      fun m ↦ (hBinf.natEmbedding _ m).property⟩
  choose x hxJ1 hxbr using hjB
  have hjx : ∀ m, j m :: t <:+ x m := fun m ↦ by
    rw [← hxbr m]
    exact hbr _ (hxJ1 m)
  have hxinj : Function.Injective x := fun a b h ↦ hj (by rw [← hxbr a, ← hxbr b, h])
  obtain ⟨J', hJ'A, hJ'inf, hJ'⟩ := exists_conv0_of_branches (D := D) (A := A) (t := t) j hj
    (fun m ↦ Ix (x m) ∩ cone (x m))
    (fun m ↦ inter_subset_left.trans (hIxA _ (hxJ1 m)))
    (fun m ↦ by
      have h1 := hIxinf _ (hxJ1 m)
      have h2 := (hIx _ (hxJ1 m)).cone_of_suffix (x m) (List.suffix_refl _)
      exact Set.Infinite.mono
        (fun y (hy : y ∈ Ix (x m) \ (Ix (x m) \ cone (x m))) ↦
          ⟨hy.1, not_not.mp fun h ↦ hy.2 ⟨hy.1, h⟩⟩) (h1.sdiff h2))
    (fun m y hy ↦ (hjx m).trans hy.2)
    (fun α hα ↦ by
      have hfin : {m | ¬ x m ∈ U (D.g α)}.Finite :=
        ((hJ.U_mem α hα).preimage hxinj.injOn).subset fun m hm ↦ ⟨(hxJ1 m).1, hm⟩
      exact (eventually_of_finite hfin).mono fun m hm ↦
        ((hIx _ (hxJ1 m)).U_mem α hm).subset (sdiff_subset_sdiff_left inter_subset_left))
  exact mem_Lim0_of hJ'A hJ'inf hJ'

end TopologyByExample.OpenProblems.Solutions.TbeOp1292

end
end _Consolidated_007

-- Source: TbeOp1443/Construction.lean
section _Consolidated_008

/-!
# No assignment of compact sets to clopen and compact subsets of `ℚ` hits every meeting

Let `F` send each set `W ⊆ ℚ` to a compact subset of `W`, and `φ` send each set to a compact set.
`not_hitting` shows that for every family `𝒦` of subsets of a bounded part of `ℚ` that is not
thin (in the sense of `IsThin`) there are a member `K ∈ 𝒦` and a clopen set `W` meeting `K` with
`F W` disjoint from `φ K`.

The proof builds clopen sets `B₀, B₁, …` and shrinking subfamilies `𝒦₀ ⊇ 𝒦₁ ⊇ ⋯` such that
`φ K` misses `B_i` for `K ∈ 𝒦_{i+1}`, some member of `𝒦_n` meets `B_n`, and `B_m` misses a clopen
neighbourhood `V_n` of the `n`-th rational for `m > n`; the last condition makes `W = ⋃ B_n`
clopen. The compact set `F W` lies in finitely many of the `B_i`, which gives the contradiction.
Each `B_n` is the set of rationals near an irrational point in the closure of the current family's
union, minus the neighbourhoods `V_i` chosen so far.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1443

/-- The rationals at distance less than `r` from a real number `c`. -/
def ballQ (c r : ℝ) : Set ℚ := {x | |(x : ℝ) - c| < r}

/-- The set `ballQ c r` is open in `ℚ`. -/
theorem isOpen_ballQ (c r : ℝ) : IsOpen (ballQ c r) :=
  isOpen_lt (continuous_abs.comp (Rat.continuous_coe_real.sub continuous_const)) continuous_const

/-- If no rational lies at distance exactly `r` from `c`, then `ballQ c r` is clopen. -/
theorem isClopen_ballQ {c r : ℝ} (h : ∀ x : ℚ, |(x : ℝ) - c| ≠ r) : IsClopen (ballQ c r) := by
  refine ⟨?_, isOpen_ballQ c r⟩
  have : ballQ c r = {x : ℚ | |(x : ℝ) - c| ≤ r} := by
    ext x
    exact ⟨fun hlt ↦ (show |(x : ℝ) - c| < r from hlt).le, fun hle ↦ lt_of_le_of_ne hle (h x)⟩
  rw [this]
  exact isClosed_le (continuous_abs.comp (Rat.continuous_coe_real.sub continuous_const))
    continuous_const

/-- No rational lies at a rational distance from an irrational number. -/
theorem abs_sub_ne_of_irrational {y : ℝ} (hy : Irrational y) (r x : ℚ) :
    |(x : ℝ) - y| ≠ r := by
  intro h
  have hr : (0 : ℝ) ≤ r := h ▸ abs_nonneg _
  rcases (abs_eq hr).1 h with h1 | h1
  · exact hy ⟨x - r, by push_cast; linarith⟩
  · exact hy ⟨x + r, by push_cast; linarith⟩

/-- No rational lies at an irrational distance from a rational number. -/
theorem abs_sub_ne_irrational {r : ℝ} (hr : Irrational r) (c x : ℚ) : |(x : ℝ) - c| ≠ r := by
  intro h
  exact hr ⟨|x - c|, by push_cast; exact h⟩

/-- A family of subsets of a bounded part of `ℚ` that is not thin has an irrational point in the
closure of its union. -/
theorem exists_irrational_mem_closure {𝒢 : Set (Set ℚ)} {A : Set ℚ}
    (hA : A ⊆ Metric.ball 0 1) (h : ¬ IsThin 𝒢) (h𝒢 : ∀ K ∈ 𝒢, K ⊆ A) :
    ∃ y : ℝ, Irrational y ∧ y ∈ closure (((↑) : ℚ → ℝ) '' A) := by
  by_contra! hcon
  set S := closure (((↑) : ℚ → ℝ) '' A) with hSdef
  have hSr : S ⊆ range ((↑) : ℚ → ℝ) := fun y hy ↦ by
    by_contra hy'
    exact hcon y hy' hy
  have hb : Bornology.IsBounded S := by
    refine (Metric.isBounded_ball (x := (0 : ℝ)) (r := 1)).subset ?_ |>.closure
    rintro _ ⟨x, hx, rfl⟩
    have := hA hx
    rw [Metric.mem_ball] at this ⊢
    rw [← Rat.cast_zero, Rat.dist_cast]
    exact this
  have hS : IsCompact S := Metric.isCompact_of_isClosed_isBounded isClosed_closure hb
  have hM : IsCompact (((↑) : ℚ → ℝ) ⁻¹' S) :=
    (Rat.isUniformEmbedding_coe_real.isInducing.isCompact_preimage_iff hSr).2 hS
  refine h (isThin_of_subset_compact hM (Set.to_countable _) fun K hK ↦ (h𝒢 K hK).trans ?_)
  intro x hx
  exact subset_closure ⟨x, hx, rfl⟩

/-- The irrational radii used for the neighbourhoods of the rationals. -/
noncomputable def rad (j : ℕ) : ℝ := √2 / ((j + 1 : ℕ) : ℝ)

/-- The radii `rad j` are irrational. -/
theorem irrational_rad (j : ℕ) : Irrational (rad j) :=
  irrational_sqrt_two.div_natCast (Nat.succ_ne_zero j)

/-- The radii `rad j` are positive. -/
theorem rad_pos (j : ℕ) : 0 < rad j := by
  unfold rad
  positivity

/-- The radii `rad j` tend to `0`. -/
theorem tendsto_rad : Tendsto rad atTop (𝓝 0) :=
  (tendsto_add_atTop_iff_nat 1).2 (tendsto_const_div_atTop_nhds_zero_nat √2)

/-- The balls `ballQ q (rad j)` shrink to the point `q`. -/
theorem iInter_ballQ_rad_subset (q : ℚ) : ⋂ j, ballQ q (rad j) ⊆ {q} := by
  intro x hx
  have hle : |(x : ℝ) - q| ≤ 0 :=
    ge_of_tendsto' tendsto_rad fun j ↦ (mem_iInter.1 hx j : |(x : ℝ) - q| < rad j).le
  have : (x : ℝ) - q = 0 := abs_nonpos_iff.1 hle
  have : (x : ℝ) = q := by linarith
  exact_mod_cast this

/-- One step of the construction. -/
theorem exists_step (φ : Set ℚ → Set ℚ) (hφ : ∀ K, IsCompact (φ K)) (𝒦 : Set (Set ℚ))
    (D : Set ℚ) (hD : IsClopen D) (hthick : ¬ IsThin ((· \ D) '' 𝒦))
    (hbdd : ∀ K ∈ 𝒦, K ⊆ Metric.ball 0 1) (q : ℚ) :
    ∃ B V : Set ℚ, ∃ 𝒦' : Set (Set ℚ), 𝒦' ⊆ 𝒦 ∧ IsClopen B ∧ Disjoint B D ∧
      (∃ K ∈ 𝒦, (B ∩ K).Nonempty) ∧ (∀ K ∈ 𝒦', Disjoint (φ K) B) ∧ IsClopen V ∧ q ∈ V ∧
      ¬ IsThin ((· \ (D ∪ V)) '' 𝒦') := by
  set A := ⋃ K ∈ 𝒦, K \ D with hAdef
  have hA : A ⊆ Metric.ball 0 1 := iUnion₂_subset fun K hK ↦ sdiff_subset.trans (hbdd K hK)
  obtain ⟨y, hy, hycl⟩ := exists_irrational_mem_closure hA hthick (by
    rintro _ ⟨K, hK, rfl⟩
    exact subset_iUnion₂ (s := fun K _ ↦ K \ D) K hK)
  set r : ℕ → ℚ := fun j ↦ 1 / (j + 1) with hr
  set C : ℕ → Set ℚ := fun j ↦ ballQ y (r j) with hC
  have hCcl : ∀ j, IsClopen (C j) := fun j ↦ isClopen_ballQ fun x ↦
    abs_sub_ne_of_irrational hy (r j) x
  have hmiss : ∀ K, ∃ j, Disjoint (φ K) (C j) := by
    intro K
    have hSc : IsClosed (((↑) : ℚ → ℝ) '' φ K) :=
      ((hφ K).image Rat.continuous_coe_real).isClosed
    have hyS : y ∉ ((↑) : ℚ → ℝ) '' φ K := by
      rintro ⟨x, -, hx⟩
      exact hy ⟨x, hx⟩
    obtain ⟨δ, hδ, hball⟩ := Metric.isOpen_iff.1 hSc.isOpen_compl y hyS
    obtain ⟨j, hj⟩ := exists_nat_one_div_lt hδ
    refine ⟨j, disjoint_left.2 fun x hxφ hxC ↦ hball ?_ ⟨x, hxφ, rfl⟩⟩
    rw [Metric.mem_ball, Real.dist_eq]
    have : |(x : ℝ) - y| < ((r j : ℚ) : ℝ) := hxC
    refine this.trans ?_
    simp only [hr]
    push_cast
    exact hj
  have hcover : (· \ D) '' 𝒦 ⊆ ⋃ j, (· \ D) '' {K ∈ 𝒦 | Disjoint (φ K) (C j)} := by
    rintro _ ⟨K, hK, rfl⟩
    obtain ⟨j, hj⟩ := hmiss K
    exact mem_iUnion.2 ⟨j, K, ⟨hK, hj⟩, rfl⟩
  obtain ⟨j₀, hj₀⟩ : ∃ j, ¬ IsThin ((· \ D) '' {K ∈ 𝒦 | Disjoint (φ K) (C j)}) := by
    by_contra! hall
    exact hthick ((isThin_iUnion hall).mono hcover)
  set 𝒦' := {K ∈ 𝒦 | Disjoint (φ K) (C j₀)} with h𝒦'
  obtain ⟨j, hj⟩ : ∃ j, ¬ IsThin ((· \ ballQ q (rad j)) '' ((· \ D) '' 𝒦')) := by
    by_contra! hall
    exact hj₀ (isThin_of_forall_diff
      (fun j ↦ (isClopen_ballQ fun x ↦ abs_sub_ne_irrational (irrational_rad j) q x).isClosed)
      (iInter_ballQ_rad_subset q) hall)
  refine ⟨C j₀ \ D, ballQ q (rad j), 𝒦', fun K hK ↦ hK.1, (hCcl j₀).diff ?_, ?_, ?_,
    fun K hK ↦ hK.2.mono_right sdiff_subset,
    isClopen_ballQ fun x ↦ abs_sub_ne_irrational (irrational_rad j) q x, ?_, ?_⟩
  · exact hD
  · exact disjoint_sdiff_left
  · obtain ⟨a, ha, hya⟩ := Metric.mem_closure_iff.1 hycl ((r j₀ : ℚ) : ℝ) (by
      simp only [hr]; positivity)
    obtain ⟨x, hxA, rfl⟩ := ha
    obtain ⟨K, hK, hxK⟩ := mem_iUnion₂.1 hxA
    refine ⟨K, hK, x, ⟨?_, hxK.2⟩, hxK.1⟩
    change |(x : ℝ) - y| < ((r j₀ : ℚ) : ℝ)
    rw [abs_sub_comm]
    exact hya
  · change |((q : ℚ) : ℝ) - q| < rad j
    simpa using rad_pos j
  · rw [image_image] at hj
    simpa only [sdiff_sdiff] using hj


/-- For every family `𝒦` of subsets of the unit ball of `ℚ` that is not thin, every assignment
`F` of a compact subset `F W ⊆ W` to each `W`, and every compact-valued `φ`, some clopen set `W`
meets a member `K ∈ 𝒦` while `F W` misses `φ K`. -/
theorem not_hitting (F : Set ℚ → Set ℚ) (hF : ∀ W, IsCompact (F W) ∧ F W ⊆ W)
    (φ : Set ℚ → Set ℚ) (hφ : ∀ K, IsCompact (φ K)) (𝒦 : Set (Set ℚ)) (h𝒦 : ¬ IsThin 𝒦)
    (hbdd : ∀ K ∈ 𝒦, K ⊆ Metric.ball 0 1) :
    ∃ K ∈ 𝒦, ∃ W, IsClopen W ∧ (W ∩ K).Nonempty ∧ Disjoint (F W) (φ K) := by
  by_contra! hGR
  obtain ⟨q, hq⟩ : ∃ q : ℕ → ℚ, Function.Surjective q := exists_surjective_nat ℚ
  let Good : Set (Set ℚ) × Set ℚ → Prop := fun s ↦
    s.1 ⊆ 𝒦 ∧ IsClopen s.2 ∧ ¬ IsThin ((· \ s.2) '' s.1)
  have hstep : ∀ (n : ℕ) (s : {s // Good s}), ∃ t : {s // Good s} × Set ℚ × Set ℚ,
      t.1.val.1 ⊆ s.val.1 ∧ t.1.val.2 = s.val.2 ∪ t.2.2 ∧ IsClopen t.2.1 ∧
      Disjoint t.2.1 s.val.2 ∧ (∃ K ∈ s.val.1, (t.2.1 ∩ K).Nonempty) ∧
      (∀ K ∈ t.1.val.1, Disjoint (φ K) t.2.1) ∧ IsOpen t.2.2 ∧ q n ∈ t.2.2 := by
    rintro n ⟨⟨𝒦₁, D⟩, h𝒦₁, hD, hthick⟩
    obtain ⟨B, V, 𝒦', hsub, hB, hBD, hmeet, hdisj, hV, hqV, hthick'⟩ :=
      exists_step φ hφ 𝒦₁ D hD hthick (fun K hK ↦ hbdd K (h𝒦₁ hK)) (q n)
    exact ⟨(⟨(𝒦', D ∪ V), hsub.trans h𝒦₁, hD.union hV, hthick'⟩, B, V), hsub, rfl, hB, hBD,
      hmeet, hdisj, hV.isOpen, hqV⟩
  choose next hnext using hstep
  have h0 : Good (𝒦, ∅) := ⟨subset_rfl, isClopen_empty, by simpa using h𝒦⟩
  let seq : ℕ → {s // Good s} := fun n ↦ Nat.rec ⟨(𝒦, ∅), h0⟩ (fun n s ↦ (next n s).1) n
  have hseq : ∀ n, seq (n + 1) = (next n (seq n)).1 := fun n ↦ rfl
  set B : ℕ → Set ℚ := fun n ↦ (next n (seq n)).2.1 with hBdef
  set V : ℕ → Set ℚ := fun n ↦ (next n (seq n)).2.2 with hVdef
  have hKanti : Antitone fun n ↦ (seq n).val.1 := antitone_nat_of_succ_le fun n ↦ by
    rw [hseq]
    exact (hnext n (seq n)).1
  have hDmono : Monotone fun n ↦ (seq n).val.2 := monotone_nat_of_le_succ fun n ↦ by
    rw [hseq, (hnext n (seq n)).2.1]
    exact subset_union_left
  have hVD : ∀ n, V n ⊆ (seq (n + 1)).val.2 := fun n ↦ by
    rw [hseq, (hnext n (seq n)).2.1]
    exact subset_union_right
  have hBopen : ∀ n, IsClopen (B n) := fun n ↦ (hnext n (seq n)).2.2.1
  set W := ⋃ n, B n with hWdef
  have hWopen : IsOpen W := isOpen_iUnion fun n ↦ (hBopen n).isOpen
  have hWclosed : IsClosed W := by
    refine LocallyFinite.isClosed_iUnion ?_ fun n ↦ (hBopen n).isClosed
    intro x
    obtain ⟨i, rfl⟩ := hq x
    obtain ⟨-, -, -, -, -, -, hVo, hqV⟩ := hnext i (seq i)
    refine ⟨V i, hVo.mem_nhds hqV, (finite_le_nat i).subset fun m hm ↦ ?_⟩
    by_contra hmi
    obtain ⟨z, hzB, hzV⟩ := hm
    have hdisj := (hnext m (seq m)).2.2.2.1
    exact disjoint_left.1 hdisj hzB
      (hDmono (Nat.succ_le_of_lt (not_le.1 hmi)) (hVD i hzV))
  obtain ⟨t, ht⟩ := (hF W).1.elim_finite_subcover B (fun n ↦ (hBopen n).isOpen) (hF W).2
  set N := t.sup id
  obtain ⟨K, hK, hKB⟩ := (hnext (N + 1) (seq (N + 1))).2.2.2.2.1
  have hK𝒦 : K ∈ 𝒦 := (seq (N + 1)).property.1 hK
  refine hGR K hK𝒦 W ⟨hWclosed, hWopen⟩ ?_ ?_
  · obtain ⟨z, hzB, hzK⟩ := hKB
    exact ⟨z, mem_iUnion.2 ⟨N + 1, hzB⟩, hzK⟩
  · rw [disjoint_left]
    intro z hzF hzφ
    obtain ⟨m, hmt, hzm⟩ := mem_iUnion₂.1 (ht hzF)
    have hmN : m ≤ N := Finset.le_sup (f := id) hmt
    have hKm : K ∈ (seq (m + 1)).val.1 := hKanti (by omega : m + 1 ≤ N + 1) hK
    rw [hseq] at hKm
    exact disjoint_left.1 ((hnext m (seq m)).2.2.2.2.2.1 K hKm) hzφ hzm

end TopologyByExample.OpenProblems.Solutions.TbeOp1443

end
end _Consolidated_008

-- Source: TbeOp1756/Transfer.lean
section _Consolidated_009

/-!
# Transfer of meagre-additivity from `[0, 1]` to the Cantor space

The main steps of the proof of TBE-OP-1756 (after T. Weiss, 2009):

* a rotation `t` moving a meagre `F_σ` hull of `X` off the dyadic rationals;
* a gap lemma: if two expansions differ on a block `[a, b)` and the first value stays away
  from the grid `2^{-b} ℤ`, then the difference of the values stays away from `2^{-a} ℤ`;
* the expansions of the rotated set have meagre xor-sum with `B e 0`;
* a combinatorial consequence (one direction of the Bartoszyński–Judah characterization of
  meagre-additive sets): such sets eventually agree with a fixed sequence on some whole block in
  every group of blocks;
* undoing the rotation costs one carry, so every expansion of a point of `X` agrees on such a
  block with one of two words; coarsening blocks two at a time then gives the result.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology PiNat

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1756

/-- The xor-sum of two sets of binary sequences, written as in the problem statement. -/
def xorSet (Y M : Set (ℕ → Bool)) : Set (ℕ → Bool) :=
  {z | ∃ x ∈ Y, ∃ m ∈ M, ∀ n, z n = Bool.xor (x n) (m n)}

/-- The constant sequence `false`. -/
def zeroSeq : ℕ → Bool := fun _ => false

/-! ### General facts about meagre sets -/

lemma exists_seq_of_isMeagre {α : Type*} [TopologicalSpace α] {M : Set α} (hM : IsMeagre M) :
    ∃ F : ℕ → Set α, (∀ n, IsClosed (F n)) ∧ (∀ n, IsNowhereDense (F n)) ∧ M ⊆ ⋃ n, F n := by
  obtain ⟨S, hSn, hSc, hMS⟩ := isMeagre_iff_countable_union_isNowhereDense.1 hM
  rcases S.eq_empty_or_nonempty with h | h
  · refine ⟨fun _ => ∅, fun _ => isClosed_empty, fun _ => isNowhereDense_empty, ?_⟩
    simpa [h] using hMS
  · obtain ⟨F, hF⟩ := hSc.exists_eq_range h
    refine ⟨fun n => closure (F n), fun n => isClosed_closure, fun n => ?_, ?_⟩
    · exact (hSn _ (hF ▸ mem_range_self n)).closure
    · intro x hx
      obtain ⟨t, htS, hxt⟩ := mem_sUnion.1 (hMS hx)
      rw [hF] at htS
      obtain ⟨n, rfl⟩ := htS
      exact mem_iUnion.2 ⟨n, subset_closure hxt⟩

lemma isMeagre_preimage_homeomorph {S : Set ℝ} (h : IsMeagre S) (φ : ℝ ≃ₜ ℝ) :
    IsMeagre (φ ⁻¹' S) :=
  h.preimage_of_isOpenMap φ.continuous φ.isOpenMap

lemma not_isMeagre_univ_real : ¬ IsMeagre (univ : Set ℝ) := by
  intro h
  have : Dense (univ : Set ℝ)ᶜ := dense_of_mem_residual h
  rw [compl_univ] at this
  obtain ⟨x, hx⟩ := this.nonempty
  exact hx

/-! ### The rotation -/

/-- A meagre set `X ⊆ [0, 1]` can be translated into a countable union of compact sets avoiding all
dyadic rationals. -/
theorem exists_rotation {X : Set ℝ} (hX : IsMeagre X) (hX01 : X ⊆ Icc 0 1) :
    ∃ t : ℝ, ∃ K : ℕ → Set ℝ, (∀ n, IsCompact (K n)) ∧ (∀ y ∈ X, ∃ n, y + t ∈ K n) ∧
      ∀ n, ∀ r ∈ K n, ∀ (b : ℕ) (k : ℤ), r ≠ k / 2 ^ b := by
  obtain ⟨F, hFc, hFn, hXF⟩ := exists_seq_of_isMeagre hX
  let Bad : Set ℝ := ⋃ (n : ℕ) (b : ℕ) (k : ℤ),
    (Homeomorph.subLeft ((k : ℝ) / 2 ^ b)) ⁻¹' (F n)
  have hBad : IsMeagre Bad :=
    isMeagre_iUnion fun n => isMeagre_iUnion fun b => isMeagre_iUnion fun k =>
      isMeagre_preimage_homeomorph (hFn n).isMeagre _
  have hne : Badᶜ.Nonempty := by
    by_contra h
    rw [not_nonempty_iff_eq_empty, compl_empty_iff] at h
    exact not_isMeagre_univ_real (h ▸ hBad)
  obtain ⟨t, ht⟩ := hne
  refine ⟨t, fun n => (fun r => r + t) '' (F n ∩ Icc 0 1), fun n => ?_, ?_, ?_⟩
  · exact (isCompact_Icc.inter_left (hFc n)).image (continuous_id.add continuous_const)
  · intro y hy
    obtain ⟨n, hn⟩ := mem_iUnion.1 (hXF hy)
    exact ⟨n, y, ⟨hn, hX01 hy⟩, rfl⟩
  · rintro n _ ⟨r, ⟨hr, -⟩, rfl⟩ b k heq
    apply ht
    refine mem_iUnion.2 ⟨n, mem_iUnion.2 ⟨b, mem_iUnion.2 ⟨k, ?_⟩⟩⟩
    change (k : ℝ) / 2 ^ b - t ∈ F n
    rw [← heq]
    simpa using hr

/-- The grid `2^{-b} ℤ` is closed. -/
lemma isClosed_grid (b : ℕ) : IsClosed (range fun k : ℤ => (k : ℝ) / 2 ^ b) := by
  have h2 : (2 : ℝ) ^ b ≠ 0 := by positivity
  have : (range fun k : ℤ => (k : ℝ) / 2 ^ b) =
      (fun r : ℝ => 2 ^ b * r) ⁻¹' range ((↑) : ℤ → ℝ) := by
    ext r
    simp only [mem_range, mem_preimage]
    constructor
    · rintro ⟨k, rfl⟩; exact ⟨k, by field_simp⟩
    · rintro ⟨k, hk⟩; exact ⟨k, by rw [hk]; field_simp⟩
  rw [this]
  exact Real.isClosed_range_intCast.preimage (continuous_const.mul continuous_id)

/-- A compact set avoiding the grid `2^{-b} ℤ` stays a fixed power of two away from it. -/
theorem exists_level {K : Set ℝ} (hK : IsCompact K) (b : ℕ)
    (hd : ∀ r ∈ K, ∀ k : ℤ, r ≠ k / 2 ^ b) :
    ∃ c : ℕ, ∀ r ∈ K, ∀ k : ℤ, ((1 : ℝ) / 2) ^ c ≤ |r - k / 2 ^ b| := by
  have hdisj : Disjoint K (range fun k : ℤ => (k : ℝ) / 2 ^ b) := by
    rw [disjoint_left]
    rintro r hr ⟨k, rfl⟩
    exact hd _ hr k rfl
  obtain ⟨δ, hδ, hδK⟩ := Metric.exists_pos_forall_lt_edist hK (isClosed_grid b) hdisj
  obtain ⟨c, hc⟩ := exists_pow_lt_of_lt_one (show (0 : ℝ) < δ from hδ)
    (show (1 : ℝ) / 2 < 1 by norm_num)
  refine ⟨c, fun r hr k => ?_⟩
  have h := hδK r hr _ (mem_range_self k)
  rw [edist_dist, ← ENNReal.ofReal_coe_nnreal,
    ENNReal.ofReal_lt_ofReal_iff_of_nonneg (NNReal.coe_nonneg δ), Real.dist_eq] at h
  linarith

/-! ### The gap lemma -/

/-- If `x` and `w` are expansions of `r` and `u`, they differ somewhere on `[a, a + len)`, and `r`
is at distance at least `2^{-c}` from the grid `2^{-(a + len)} ℤ`, then `u - r` is at distance at
least `2^{-c}` from the grid `2^{-a} ℤ`. -/
theorem gap {x w : ℕ → Bool} {r u : ℝ} {a len c : ℕ} (hx : IsExp x r) (hw : IsExp w u)
    (hdiff : ∃ i < len, w (a + i) ≠ x (a + i))
    (hr : ∀ k : ℤ, ((1 : ℝ) / 2) ^ c ≤ |r - k / 2 ^ (a + len)|) :
    ∀ m : ℤ, ((1 : ℝ) / 2) ^ c ≤ |(u - r) - m / 2 ^ a| := by
  intro m
  by_contra hlt
  push Not at hlt
  obtain ⟨i, hi, hne⟩ := hdiff
  apply hne
  set b := a + len with hb
  set P : ℝ := 2 ^ b with hP
  have hPpos : (0 : ℝ) < P := by positivity
  have hPa : P = 2 ^ a * 2 ^ len := by rw [hP, hb, pow_add]
  set A : ℤ := (blk x 0 b : ℤ) with hA
  set W : ℤ := (blk w 0 b : ℤ) with hW
  obtain ⟨hx1, hx2⟩ := hx b
  obtain ⟨hw1, hw2⟩ := hw b
  have hAr : ((blk x 0 b : ℕ) : ℝ) = (A : ℝ) := by simp [hA]
  have hWr : ((blk w 0 b : ℕ) : ℝ) = (W : ℝ) := by simp [hW]
  rw [hAr] at hx1 hx2
  rw [hWr] at hw1 hw2
  -- distance of `P r` from the integers `A` and `A + 1`
  have hεpos : (0 : ℝ) < P * ((1 : ℝ) / 2) ^ c := by positivity
  have key : ∀ k : ℤ, P * ((1 : ℝ) / 2) ^ c ≤ |P * r - k| := by
    intro k
    have h := hr k
    have : |P * r - k| = P * |r - k / P| := by
      rw [← abs_of_pos hPpos, ← abs_mul, abs_of_pos hPpos, mul_sub, mul_div_cancel₀ _ hPpos.ne']
    rw [this]
    exact mul_le_mul_of_nonneg_left h hPpos.le
  have k1 := key A
  have k2 := key (A + 1)
  rw [abs_of_nonneg (by linarith)] at k1
  push_cast at k2
  rw [abs_of_nonpos (by linarith)] at k2
  -- the scaled difference
  have hm : |P * (u - r) - m * 2 ^ len| < P * ((1 : ℝ) / 2) ^ c := by
    have : P * (u - r) - m * 2 ^ len = P * ((u - r) - m / 2 ^ a) := by
      rw [hPa]; field_simp
    rw [this, abs_mul, abs_of_pos hPpos]
    exact mul_lt_mul_of_pos_left hlt hPpos
  rw [abs_lt] at hm
  obtain ⟨hm1, hm2⟩ := hm
  have hlen : ((2 : ℤ) ^ len : ℤ) = ((2 : ℝ) ^ len : ℝ) := by push_cast; rfl
  have e1 : ((W - m * 2 ^ len : ℤ) : ℝ) < A + 1 := by
    push_cast; nlinarith
  have e2 : (A : ℝ) - 1 < ((W - m * 2 ^ len : ℤ) : ℝ) := by
    push_cast; nlinarith
  have i1 : W - m * 2 ^ len < A + 1 := by exact_mod_cast e1
  have i2 : A - 1 < W - m * 2 ^ len := by exact_mod_cast e2
  have hWA : W = A + m * 2 ^ len := by omega
  have hmod : (blk w 0 (a + len) : ℤ) % 2 ^ len = (blk x 0 (a + len) : ℤ) % 2 ^ len := by
    change W % 2 ^ len = A % 2 ^ len
    rw [hWA, Int.add_mul_emod_self_right]
  exact block_eq_iff_emod.2 hmod i hi

/-! ### The gap sets -/

/-- Reals that, for all large `j`, stay `2^{-c j}` away from the grid `2^{-a j} ℤ`. -/
def Mgap (a c : ℕ → ℕ) : Set ℝ :=
  {d | ∀ᶠ j in atTop, ∀ m : ℤ, ((1 : ℝ) / 2) ^ c j ≤ |d - m / 2 ^ a j|}

lemma isMeagre_Mgap {a : ℕ → ℕ} (ha : StrictMono a) (c : ℕ → ℕ) : IsMeagre (Mgap a c) := by
  let E : ℕ → Set ℝ := fun j => {d | ∀ m : ℤ, ((1 : ℝ) / 2) ^ c j ≤ |d - m / 2 ^ a j|}
  have hE : ∀ j, IsClosed (E j) := fun j => by
    have : E j = ⋂ m : ℤ, {d : ℝ | ((1 : ℝ) / 2) ^ c j ≤ |d - m / 2 ^ a j|} := by
      ext d; simp [E]
    rw [this]
    exact isClosed_iInter fun m => isClosed_le continuous_const
      ((continuous_id.sub continuous_const).abs)
  have hcov : Mgap a c ⊆ ⋃ J : ℕ, ⋂ j ∈ Ici J, E j := by
    intro d hd
    obtain ⟨J, hJ⟩ := eventually_atTop.1 hd
    exact mem_iUnion.2 ⟨J, mem_iInter₂.2 fun j hj => hJ j hj⟩
  refine IsMeagre.mono hcov (isMeagre_iUnion fun J => IsNowhereDense.isMeagre ?_)
  have hcl : IsClosed (⋂ j ∈ Ici J, E j) := isClosed_biInter fun j _ => hE j
  rw [hcl.isNowhereDense_iff, eq_empty_iff_forall_notMem]
  intro z hz
  obtain ⟨ε, hε, hball⟩ := Metric.mem_nhds_iff.1 (mem_interior_iff_mem_nhds.1 hz)
  obtain ⟨n, hn⟩ := exists_pow_lt_of_lt_one hε (show (1 : ℝ) / 2 < 1 by norm_num)
  set j := max J n
  have hj : n ≤ a j := le_trans (le_max_right J n) (ha.id_le j)
  set m : ℤ := ⌊z * 2 ^ a j⌋
  have h2 : (0 : ℝ) < 2 ^ a j := by positivity
  have hm1 := Int.floor_le (z * 2 ^ a j)
  have hm2 := Int.lt_floor_add_one (z * 2 ^ a j)
  have hdist : dist ((m : ℝ) / 2 ^ a j) z < ε := by
    rw [Real.dist_eq]
    have : (m : ℝ) / 2 ^ a j - z = ((m : ℝ) - z * 2 ^ a j) / 2 ^ a j := by
      field_simp
    rw [this, abs_div, abs_of_pos h2, div_lt_iff₀ h2]
    have hpow : ((1 : ℝ) / 2) ^ n * 2 ^ a j ≥ 1 := by
      rw [div_pow, one_pow, div_mul_eq_mul_div, one_mul, ge_iff_le, le_div_iff₀ (by positivity),
        one_mul]
      exact pow_le_pow_right₀ (by norm_num) hj
    rw [abs_lt]
    constructor <;> nlinarith
  have hmem := mem_iInter₂.1 (hball (Metric.mem_ball.2 hdist)) j (mem_Ici.2 (le_max_left _ _))
  have := hmem m
  simp only [sub_self, abs_zero] at this
  have : (0 : ℝ) < ((1 : ℝ) / 2) ^ c j := by positivity
  linarith

/-! ### Theorem 4 of Weiss: the rotated expansions -/

/-- Expansions of the translates `y + t - N` (`y ∈ X`, `N` an integer). -/
def Yrot (X : Set ℝ) (t : ℝ) : Set (ℕ → Bool) :=
  {x | ∃ y ∈ X, ∃ N : ℤ, IsExp x (y + t - N)}

/-- The set of all `y + m` with `y ∈ X` and `m ∈ M`. -/
def addSet (X M : Set ℝ) : Set ℝ := {z | ∃ x ∈ X, ∃ m ∈ M, z = x + m}

theorem isMeagre_xorSet_Yrot {X : Set ℝ}
    (hadd : ∀ M : Set ℝ, IsMeagre M → IsMeagre (addSet X M))
    {t : ℝ} {K : ℕ → Set ℝ} (hK : ∀ n, IsCompact (K n)) (hXK : ∀ y ∈ X, ∃ n, y + t ∈ K n)
    (hKd : ∀ n, ∀ r ∈ K n, ∀ (b : ℕ) (k : ℤ), r ≠ k / 2 ^ b)
    {e : ℕ → ℕ} (he : StrictMono e) :
    IsMeagre (xorSet (Yrot X t) (B e zeroSeq)) := by
  -- levels
  have hlev : ∀ j, ∃ c : ℕ, ∀ n ≤ j, ∀ r ∈ K n, ∀ k : ℤ,
      ((1 : ℝ) / 2) ^ c ≤ |r - k / 2 ^ e (j + 1)| := by
    intro j
    obtain ⟨c, hc⟩ := exists_level
      ((Finset.range (j + 1)).isCompact_biUnion fun n _ => hK n) (e (j + 1)) (by
        intro r hr k
        obtain ⟨n, -, hn⟩ := mem_iUnion₂.1 hr
        exact hKd n r hn _ k)
    exact ⟨c, fun n hn r hr k =>
      hc r (mem_iUnion₂.2 ⟨n, Finset.mem_range.2 (by omega), hr⟩) k⟩
  choose c hc using hlev
  let M'' : Set ℝ := ⋃ N : ℤ, (Homeomorph.addRight ((N : ℝ) - t)) ⁻¹' Mgap e c
  have hM'' : IsMeagre M'' :=
    isMeagre_iUnion fun N => isMeagre_preimage_homeomorph (isMeagre_Mgap he c) _
  refine IsMeagre.mono ?_ (isMeagre_preimage_val (hadd M'' hM''))
  rintro z ⟨x, ⟨y, hy, N, hx⟩, m, hm, hz⟩
  obtain ⟨n₀, hn₀⟩ := hXK y hy
  obtain ⟨J₀, hJ₀⟩ := eventually_atTop.1 hm
  refine ⟨y, hy, val z - (y + t - N) + t - N, ?_, by ring⟩
  refine mem_iUnion.2 ⟨N, ?_⟩
  change val z - (y + t - N) + t - N + (N - t) ∈ Mgap e c
  have hsimp : val z - (y + t - N) + t - N + (N - t) = val z - (y + t - N) := by ring
  rw [hsimp]
  refine eventually_atTop.2 ⟨max n₀ J₀, fun j hj => ?_⟩
  obtain ⟨i, hi₁, hi₂, hi₃⟩ := hJ₀ j (le_trans (le_max_right _ _) hj)
  have hlen : e j + (e (j + 1) - e j) = e (j + 1) := by
    have := he (Nat.lt_succ_self j); omega
  refine gap (len := e (j + 1) - e j) hx (isExp_val z) ⟨i - e j, by omega, ?_⟩ ?_
  · have hmi : m i = true := by simpa [zeroSeq] using hi₃
    rw [show e j + (i - e j) = i by omega, hz i, hmi]
    cases x i <;> simp
  · intro k
    rw [hlen]
    have h := hc j n₀ (le_trans (le_max_left _ _) hj) (y + t) hn₀ (k + N * 2 ^ e (j + 1))
    have h2 : (2 : ℝ) ^ e (j + 1) ≠ 0 := by positivity
    have : y + t - ((k + N * 2 ^ e (j + 1) : ℤ) : ℝ) / 2 ^ e (j + 1) =
        y + t - N - k / 2 ^ e (j + 1) := by
      push_cast; field_simp; ring
    rw [this] at h
    exact h

/-! ### One direction of the Bartoszyński–Judah characterization -/

/-- If the xor-sum of `Y` with `B e 0` is meagre, then there are groups `[G n, G (n + 1))` of
blocks and a sequence `h` such that every element of `Y` eventually agrees with `h` on a whole
block of each group. -/
theorem exists_template {Y : Set (ℕ → Bool)} {e : ℕ → ℕ} (he : StrictMono e)
    (hY : IsMeagre (xorSet Y (B e zeroSeq))) :
    ∃ G : ℕ → ℕ, StrictMono G ∧ ∃ h : ℕ → Bool, ∀ x ∈ Y, ∀ᶠ n in atTop,
      ∃ k, G n ≤ k ∧ k < G (n + 1) ∧ ∀ i, e k ≤ i → i < e (k + 1) → x i = h i := by
  classical
  obtain ⟨e', he', -, q, hsub⟩ := exists_B_of_isMeagre hY
  let G : ℕ → ℕ := fun n =>
    Nat.rec (motive := fun _ => ℕ) 0 (fun _ g => max (g + 1) (e' (e g + 1))) n
  have hGs : ∀ n, G (n + 1) = max (G n + 1) (e' (e (G n) + 1)) := fun n => rfl
  have hG : StrictMono G := strictMono_nat_of_lt_succ fun n => by
    rw [hGs]; exact lt_of_lt_of_le (Nat.lt_succ_self _) (le_max_left _ _)
  refine ⟨G, hG, q, fun x hx => ?_⟩
  by_contra hcon
  rw [not_eventually] at hcon
  -- the bad groups
  let bad : ℕ → Prop := fun n =>
    ¬ ∃ k, G n ≤ k ∧ k < G (n + 1) ∧ ∀ i, e k ≤ i → i < e (k + 1) → x i = q i
  let inBad : ℕ → Prop := fun i => ∃ n, bad n ∧ e (G n) ≤ i ∧ i < e (G (n + 1))
  let _ : DecidablePred inBad := Classical.decPred _
  let w : ℕ → Bool := fun i => if inBad i then q i else !x i
  have hw : w ∈ xorSet Y (B e zeroSeq) := by
    refine ⟨x, hx, fun i => Bool.xor (w i) (x i), ?_, fun i => by
      change w i = Bool.xor (x i) (Bool.xor (w i) (x i))
      cases w i <;> cases x i <;> rfl⟩
    refine Eventually.of_forall fun k => ?_
    rcases em (∃ n, bad n ∧ G n ≤ k ∧ k < G (n + 1)) with hk | hk
    · obtain ⟨n, hbad, hk₁, hk₂⟩ := hk
      have hb := hbad
      simp only [bad, not_exists, not_and, not_forall] at hb
      obtain ⟨i, hi₁, hi₂, hi₃⟩ := hb k hk₁ hk₂
      refine ⟨i, hi₁, hi₂, ?_⟩
      have hin : inBad i := ⟨n, hbad, le_trans (he.monotone hk₁) hi₁,
        lt_of_lt_of_le hi₂ (he.monotone (by omega))⟩
      simp only [w, hin, ↓reduceIte, zeroSeq]
      cases hq : q i <;> cases hxi : x i <;> simp_all
    · refine ⟨e k, le_rfl, he (Nat.lt_succ_self k), ?_⟩
      have hnin : ¬ inBad (e k) := by
        rintro ⟨n, hbad, h₁, h₂⟩
        exact hk ⟨n, hbad, he.le_iff_le.1 h₁, he.lt_iff_lt.1 h₂⟩
      simp only [w, hnin, ↓reduceIte, zeroSeq]
      cases x (e k) <;> simp
  obtain ⟨P₀, hP₀⟩ := eventually_atTop.1 (hsub hw)
  obtain ⟨n, hn, hbad⟩ := (frequently_atTop.1 hcon) P₀
  set p := e (G n)
  have hp : P₀ ≤ p := le_trans hn (le_trans (hG.id_le n) (he.id_le (G n)))
  obtain ⟨i, hi₁, hi₂, hi₃⟩ := hP₀ p hp
  apply hi₃
  have hin : inBad i := by
    refine ⟨n, hbad, le_trans (he'.id_le p) hi₁, lt_of_lt_of_le hi₂ ?_⟩
    calc e' (p + 1) ≤ G (n + 1) := by rw [hGs]; exact le_max_right _ _
      _ ≤ e (G (n + 1)) := he.id_le _
  simp only [w, hin, ↓reduceIte]

end TopologyByExample.OpenProblems.Solutions.TbeOp1756

end
end _Consolidated_009

-- Source: TbeOp1772/Recursion.lean
section _Consolidated_010

/-!
# Choosing a projecting Hurewicz set by transfinite recursion

At a countable ordinal the accumulated restrictions still have conull vertical fibers.
We select a point in a prescribed fiber, omit one point of a prescribed uncountable closed
set, and handle one array of open sets. If an array can cover the final set, we choose one
term per row and retain only points eventually covered by these terms.

This file was written by Codex (OpenAI’s GPT-6) under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Filter MeasureTheory Topology Function
open scoped ENNReal
namespace TopologyByExample.OpenProblems.Solutions.TbeOp1772

/-- Cantor space. -/
abbrev C := ℕ → Bool
/-- The square of Cantor space. -/
abbrev Z := C × C

/-- An array of open sets with increasing rows. -/
structure Array where
  /-- The entries of the array. -/
  U : ℕ → ℕ → Set Z
  /-- Each entry is open. -/
  op : ∀ n m, IsOpen (U n m)
  /-- Each row increases with the column index. -/
  mono : ∀ n, Monotone (U n)

/-- Every row covers the designated set. -/
def Array.Covers (u : Array) (s : Set Z) : Prop := ∀ z ∈ s, ∀ n, ∃ m, z ∈ u.U n m

/-- A selection of one column per row eventually covers every point. -/
def Array.Captures (u : Array) (s : Set Z) : Prop :=
  ∃ g : ℕ → ℕ, ∀ z ∈ s, ∀ᶠ n in atTop, z ∈ u.U n (g n)

/-- Each vertical section contains almost every point of Cantor space. -/
def Full (μ : Measure C) (R : Set Z) := ∀ x : C, ∀ᵐ y ∂μ, (x, y) ∈ R

private theorem capture_old (u : Array) (P : Set Z) (hc : P.Countable) (h : u.Covers P) :
    u.Captures P := by
  classical
  choose k hk using fun (z : P) n ↦ h z z.property n
  let : Countable P := hc.to_subtype
  obtain ⟨g, hg⟩ := CardinalCharacteristics.isEventuallyBounded_of_countable
    (countable_range k)
  exact ⟨g, fun z hz ↦ (hg (k ⟨z, hz⟩) (mem_range_self _)).mono
    fun n hn ↦ u.mono n hn (hk ⟨z, hz⟩ n)⟩

variable (μ : Measure C) [IsProbabilityMeasure μ]
  [NullSingletonClass μ]

/-- The points and restrictions introduced at one stage of the recursion. -/
structure Stage where
  /-- The points selected at this stage. -/
  take : Set Z
  /-- Only finitely many points are selected at one stage. -/
  finite_take : take.Finite
  /-- All later stages must select points from this set. -/
  allow : Set Z
  /-- The new restriction leaves every vertical section conull. -/
  full : Full μ allow

private def Valid (u : Array) (x : C) (H P R : Set Z) (s : Stage μ) : Prop :=
  s.take ⊆ R ∧ (∃ y, (x, y) ∈ s.take) ∧
  (∃ z ∈ H, z ∉ P ∧ z ∉ s.take ∧ z ∉ s.allow) ∧
  (¬ u.Covers (P ∪ s.take) ∨ u.Captures (P ∪ s.take ∪ s.allow))

private theorem step_exists (u : Array) (x : C) (H P R : Set Z)
    (hH : ¬ H.Countable) (hP : P.Countable) (hR : Full μ R) :
    ∃ s : Stage μ, Valid μ u x H P R s := by
  classical
  obtain ⟨y, hy⟩ := (hR x).exists
  let p : Z := (x, y)
  have hp : p ∈ R := hy
  have avoid (T : Set Z) (ht : T.Finite) : ∃ z ∈ H, z ∉ P ∧ z ∉ T := by
    by_contra! h
    exact hH ((hP.union ht.countable).mono (fun z hz ↦ or_iff_not_imp_left.mpr (h z hz)))
  have full_compl (z : Z) : Full μ ({z}ᶜ : Set Z) := by
    intro a
    filter_upwards [μ.ae_ne z.2] with b hb
    exact fun he ↦ hb (congrArg Prod.snd he)
  by_cases hh : u.Covers (P ∪ R)
  · obtain ⟨g, hg⟩ := uniform_diagonal μ u.U u.op u.mono fun n a ↦
      (hR a).mono (fun b hb ↦ hh (a, b) (Or.inr hb) n)
    obtain ⟨f, hf⟩ := capture_old u (P ∪ {p}) (hP.union (countable_singleton _))
      fun z hz n ↦ hh z (hz.imp_right (fun he ↦ by simpa only [mem_singleton_iff.mp he] using hp)) n
    let W : Set Z := {z | ∀ᶠ n in atTop, z ∈ u.U n (g n)}
    obtain ⟨b, hb, hbP, hbp⟩ := avoid {p} (finite_singleton _)
    refine ⟨⟨{p}, finite_singleton _, W ∩ {b}ᶜ, fun a ↦ (hg a).and (full_compl b a)⟩,
      singleton_subset_iff.mpr hp, ⟨y, rfl⟩, ⟨b, hb, hbP, hbp, fun h ↦ h.2 rfl⟩,
      Or.inr ⟨fun n ↦ max (f n) (g n), ?_⟩⟩
    rintro z (hz | hz)
    · exact (hf z hz).mono fun n hn ↦ u.mono n (le_max_left _ _) hn
    · exact hz.1.mono fun n hn ↦ u.mono n (le_max_right _ _) hn
  · unfold Array.Covers at hh
    push Not at hh
    obtain ⟨z, hz, n, hn⟩ := hh
    let T : Set Z := insert p ({z} ∩ R)
    have ht : T.Finite := ((finite_singleton z).inter_of_left R).insert p
    obtain ⟨b, hb, hbP, hbT⟩ := avoid T ht
    refine ⟨⟨T, ht, {b}ᶜ, full_compl b⟩, insert_subset hp inter_subset_right, ⟨y, Or.inl rfl⟩,
      ⟨b, hb, hbP, hbT, fun he ↦ he rfl⟩, Or.inl ?_⟩
    intro hc
    have hzin : z ∈ P ∪ T := hz.imp_right (fun hr ↦ Or.inr ⟨rfl, hr⟩)
    exact (hc z hzin n).elim fun m hm ↦ hn m hm

include μ in
/-- The recursion selects a projecting set, omits a point of each designated
uncountable set and meets the eventual-selection requirement for every designated array. -/
theorem select_set (u : OmegaOne → Array) (x : OmegaOne → C)
    (H : OmegaOne → Set Z) (hH : ∀ a, ¬ (H a).Countable) :
    ∃ X : Set Z, (∀ a, ∃ y, (x a, y) ∈ X) ∧ (∀ a, ¬ H a ⊆ X) ∧
      ∀ a, (u a).Covers X → (u a).Captures X := by
  classical
  let step (a : OmegaOne) (p : ∀ b, b < a → Stage μ) := by
    let P := ⋃ i : Iio a, (p i.val i.property).take
    let R := ⋂ i : Iio a, (p i.val i.property).allow
    let : Countable (Iio a) := (OmegaOne.countable_Iio a).to_subtype
    have hP : P.Countable := countable_iUnion fun i ↦ (p i i.property).finite_take.countable
    have hR : Full μ R := by
      intro b
      simpa [R] using (ae_all_iff.mpr (fun i : Iio a ↦ (p i i.property).full b))
    exact (step_exists μ (u a) (x a) (H a) P R (hH a) hP hR).choose
  let t : OmegaOne → Stage μ := wellFounded_lt.fix step
  let P (a : OmegaOne) := ⋃ i : Iio a, (t i).take
  let R (a : OmegaOne) := ⋂ i : Iio a, (t i).allow
  have hv (a : OmegaOne) : Valid μ (u a) (x a) (H a) (P a) (R a) (t a) := by
    have heq : t a = step a (fun b _ ↦ t b) := wellFounded_lt.fix_eq _ _
    rw [heq]
    exact Classical.choose_spec _
  let X := ⋃ a, (t a).take
  have ht (a : OmegaOne) : (t a).take ⊆ X := subset_iUnion (fun b ↦ (t b).take) a
  have hprev (a : OmegaOne) : P a ⊆ X := iUnion_subset fun i ↦ ht i
  have hlater {a b : OmegaOne} (hab : a < b) : (t b).take ⊆ (t a).allow := by
    exact (hv b).1.trans (iInter_subset _ (⟨a, hab⟩ : Iio b))
  refine ⟨X, ?_, ?_, ?_⟩
  · intro a
    obtain ⟨y, hy⟩ := (hv a).2.1
    exact ⟨y, ht a hy⟩
  · intro a hsub
    obtain ⟨z, hz, hP, hT, hA⟩ := (hv a).2.2.1
    obtain ⟨b, hb⟩ := mem_iUnion.mp (hsub hz)
    rcases lt_trichotomy b a with h | rfl | h
    · exact hP (mem_iUnion.mpr ⟨⟨b, h⟩, hb⟩)
    · exact hT hb
    · exact hA (hlater h hb)
  · intro a hcov
    have hs : P a ∪ (t a).take ⊆ X := union_subset (hprev a) (ht a)
    obtain ⟨g, hg⟩ := (hv a).2.2.2.resolve_left
      (fun he ↦ he (fun z hz n ↦ hcov z (hs hz) n))
    refine ⟨g, ?_⟩
    rintro z hz
    obtain ⟨b, hb⟩ := mem_iUnion.mp hz
    apply hg z
    rcases lt_trichotomy b a with h | rfl | h
    · exact Or.inl (Or.inl (mem_iUnion.mpr ⟨⟨b, h⟩, hb⟩))
    · exact Or.inl (Or.inr hb)
    · exact Or.inr (hlater h hb)

end TopologyByExample.OpenProblems.Solutions.TbeOp1772

end
end _Consolidated_010

-- Source: TbeOp1920/GeneratingSet.lean
section _Consolidated_011

/-!
# The generators form a Gδ in the translated-generator topology

Near a generator, replacing one generator by a nearby generator creates opposite signs at
nearby coordinates. Any fixed group element has only finitely many pairs of such coordinates.

The proofs in this file were written by an AI model (OpenAI's Codex, GPT-6.2 Astra) and checked
by Claude agents and by Lean.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

public noncomputable section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1920

variable {K : Type}

private theorem shift_same (a : K →₀ ℤ) (x : K) : shift a x x = a x + 1 := by
  simp [shift, atom]

private theorem shift_other (a : K →₀ ℤ) {x y : K} (h : x ≠ y) :
    shift a x y = a y := by
  classical
  simp [shift, atom, h]

private theorem le_shift (a : K →₀ ℤ) (x y : K) : a y ≤ shift a x y := by
  rcases eq_or_ne x y with rfl | h
  · simp [shift_same]
  · exact (shift_other a h).ge

private def near (D : K → Set K) : Set (K →₀ ℤ) :=
  range atom ∪ {a | ∃ y z, a y < 0 ∧ 0 < a z ∧ z ∈ D y}

variable [TopologicalSpace K] [T1Space K]

private theorem fresh (a : K →₀ ℤ) (x : K) : ∀ᶠ t in 𝓝 x, t = x ∨ a t = 0 := by
  classical
  let E := a.support.erase x
  have hE : (E : Set K)ᶜ ∈ 𝓝 x :=
    E.finite_toSet.isClosed.isOpen_compl.mem_nhds (Finset.notMem_erase x _)
  filter_upwards [hE] with t ht
  exact or_iff_not_imp_left.mpr fun htx => by
    by_contra ha
    exact ht (Finset.mem_erase.mpr ⟨htx, Finsupp.mem_support_iff.mpr ha⟩)

private theorem near_open (D : K → Set K) (hd : ∀ y, y ∈ D y ∧ IsOpen (D y)) :
    @IsOpen _ (shiftTopology K) (near D) := by
  intro a
  apply isOpen_iff_mem_nhds.mpr
  intro x hx
  change shift a x ∈ near D at hx
  change ∀ᶠ t in 𝓝 x, shift a t ∈ near D
  rcases hx with ⟨z, hz⟩ | ⟨y, z, hy, hz, hzy⟩
  · rcases eq_or_ne z x with rfl | hzx
    · have ha : a = 0 := by
        change atom z = a + atom z at hz
        exact add_right_cancel (show a + atom z = 0 + atom z by simpa using hz.symm)
      subst a
      exact Eventually.of_forall fun t => Or.inl ⟨t, by simp [shift]⟩
    · have hax : a x < 0 := by
        have h := congrArg (fun b : K →₀ ℤ => b x) hz
        change atom z x = shift a x x at h
        classical
        simp [atom, hzx, shift_same] at h
        omega
      filter_upwards [fresh a x, (hd x).2.mem_nhds (hd x).1] with t ht htD
      rcases ht with rfl | ht
      · exact Or.inl ⟨z, hz⟩
      · have htx : t ≠ x := fun he => by subst t; omega
        exact Or.inr ⟨x, t, by rwa [shift_other a htx], by simp [shift_same, ht], htD⟩
  · have hay : a y < 0 := lt_of_le_of_lt (le_shift a x y) hy
    rcases eq_or_ne z x with rfl | hzx
    · filter_upwards [fresh a z, (hd y).2.mem_nhds hzy] with t ht htD
      rcases ht with rfl | ht
      · exact Or.inr ⟨y, t, hy, hz, hzy⟩
      · have hty : t ≠ y := fun he => by subst t; omega
        exact Or.inr ⟨y, t, by rwa [shift_other a hty], by simp [shift_same, ht], htD⟩
    · have haz : 0 < a z := by rwa [shift_other a hzx.symm] at hz
      filter_upwards [fresh a x] with t ht
      rcases ht with rfl | ht
      · exact Or.inr ⟨y, z, hy, hz, hzy⟩
      · have hty : t ≠ y := fun he => by subst t; omega
        have htz : t ≠ z := fun he => by subst t; omega
        exact Or.inr ⟨y, z, by rwa [shift_other a hty], by rwa [shift_other a htz], hzy⟩

/-- For a first-countable T1 base, the copy of the base in the free abelian group is Gδ. -/
theorem generating_gdelta [FirstCountableTopology K] :
    @IsGδ _ (shiftTopology K) (range atom) := by
  classical
  choose D hD hb using fun x : K => (nhds_basis_opens x).exists_antitone_subbasis
  let U (n : ℕ) := near (fun x => D x n)
  have hopen (n : ℕ) : @IsOpen _ (shiftTopology K) (U n) := near_open _ fun x => hD x n
  have hsep (x y : K) : ∀ᶠ n in atTop, x ≠ y → y ∉ D x n := by
    by_cases h : x = y
    · exact Eventually.of_forall fun _ h' => (h' h).elim
    have hN : ({y}ᶜ : Set K) ∈ 𝓝 x := isOpen_compl_singleton.mem_nhds h
    obtain ⟨k, -, hk⟩ := (hb x).toHasBasis.mem_iff.mp hN
    filter_upwards [eventually_ge_atTop k] with n hn
    exact fun _ hy => hk ((hb x).antitone hn hy) rfl
  have eq : range atom = ⋂ n, U n := by
    ext a
    constructor
    · exact fun h => mem_iInter.mpr fun _ => Or.inl h
    · intro ha
      by_contra hn
      have ev : ∀ᶠ n in atTop, ∀ x ∈ a.support, ∀ y ∈ a.support, x ≠ y → y ∉ D x n :=
        (eventually_all_finset _).mpr fun x _ =>
          (eventually_all_finset _).mpr fun y _ => hsep x y
      obtain ⟨n, h⟩ := ev.exists
      obtain ⟨x, y, hx, hy, hxy⟩ := (mem_iInter.mp ha n).resolve_left hn
      exact h x (Finsupp.mem_support_iff.mpr (ne_of_lt hx)) y
        (Finsupp.mem_support_iff.mpr (ne_of_gt hy)) (fun he => by subst y; omega) hxy
  rw [eq]
  let _ := shiftTopology K
  exact IsGδ.iInter fun n => (hopen n).isGδ

end TopologyByExample.OpenProblems.Solutions.TbeOp1920

end
end _Consolidated_011

-- Source: TbeOp2156/NormTrace.lean
section _Consolidated_012

/-!
# The conjugate embeddings of the cubic order

The resultant gives integrality of the norm. Reduction of a polynomial to degree at most
two gives integrality of the trace.

The proof was written by an AI model (OpenAI's Codex, GPT-6.2 Astra) and checked by Claude
agents and by Lean.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

public section

open Polynomial
open scoped ComplexConjugate

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2156

private theorem reduce_poly (p : ℤ[X]) :
    ∃ a b c : ℤ, ∀ x : ℂ, x ^ 3 + x ^ 2 - 1 = 0 →
      aeval x p = (a : ℂ) + b * x + c * x ^ 2 := by
  induction p using Polynomial.induction_on with
  | C k => exact ⟨k, 0, 0, by simp⟩
  | add p q hp hq =>
    obtain ⟨a, b, c, h₁⟩ := hp
    obtain ⟨d, e, f, h₂⟩ := hq
    refine ⟨a + d, b + e, c + f, fun x hx => ?_⟩
    rw [map_add, h₁ x hx, h₂ x hx]
    push_cast
    ring
  | monomial n k ih =>
    obtain ⟨a, b, c, h⟩ := ih
    refine ⟨c, a, b - c, fun x hx => ?_⟩
    rw [pow_succ, ← mul_assoc, map_mul, h x hx, aeval_X]
    push_cast
    linear_combination (c : ℂ) * hx

private theorem conjugate_exists {r : ℝ} (hr : 0 < r) (hr' : r < 1)
    (he : r ^ 3 + r ^ 2 - 1 = 0) :
    ∃ z : ℂ, (r : ℂ) + z + conj z = -1 ∧
      (r : ℂ) * z + r * conj z + z * conj z = 0 ∧ (r : ℂ) * z * conj z = 1 := by
  have hlow : 1 / 3 < r := by
    by_contra! h
    nlinarith [mul_nonneg (sq_nonneg r) (sub_nonneg.mpr hr'.le),
      mul_nonneg hr.le (sub_nonneg.mpr hr'.le)]
  let v := (-1 - r) / 2
  have hv : 0 ≤ r + r ^ 2 - v ^ 2 := by
    dsimp [v]
    nlinarith [mul_nonneg (by linarith : 0 ≤ 3 * r - 1) (by linarith : 0 ≤ r + 1)]
  let z : ℂ := ⟨v, Real.sqrt (r + r ^ 2 - v ^ 2)⟩
  have hsum : z + conj z = ((-1 - r : ℝ) : ℂ) := by
    rw [Complex.add_conj]
    congr 1
    change 2 * ((-1 - r) / 2) = _
    ring
  have hprod : z * conj z = ((r + r ^ 2 : ℝ) : ℂ) := by
    rw [Complex.mul_conj]
    congr 1
    change v * v + _ * _ = _
    nlinarith [Real.sq_sqrt hv]
  refine ⟨z, ?_, ?_, ?_⟩
  · rw [add_assoc, hsum]
    push_cast
    ring
  · rw [← mul_add, hsum, hprod]
    push_cast
    ring
  · rw [mul_assoc, hprod]
    push_cast
    exact_mod_cast (show r * (r + r ^ 2) = 1 by nlinarith only [he])

private theorem eval_real (r : ℝ) (p : ℤ[X]) :
    aeval (r : ℂ) p = ((aeval r p : ℝ) : ℂ) :=
  aeval_algHom_apply Complex.ofRealHom.toIntAlgHom r p

private theorem eval_conj (z : ℂ) (p : ℤ[X]) :
    aeval (conj z) p = conj (aeval z p) :=
  aeval_algHom_apply (starRingEnd ℂ).toIntAlgHom z p

/-- A nonreal embedding at which the norm is the real value times the norm square,
and the trace is the real value plus twice the real part. Both quantities are integers. -/
theorem cubic_conjugate {r : ℝ} (hr : 0 < r) (hr' : r < 1)
    (he : r ^ 3 + r ^ 2 - 1 = 0) :
    ∃ z : ℂ, z ^ 3 + z ^ 2 - 1 = 0 ∧
      ∀ p : ℤ[X], (∃ N : ℤ, (N : ℝ) = aeval r p * Complex.normSq (aeval z p)) ∧
        (∃ T : ℤ, (T : ℝ) = aeval r p + 2 * (aeval z p).re) := by
  obtain ⟨z, hs, hpair, hp⟩ := conjugate_exists hr hr' he
  have split : cubic.map (algebraMap ℤ ℂ) =
      (X - C (r : ℂ)) * (X - C z) * (X - C (conj z)) := by
    calc
      _ = X ^ 3 - C ((r : ℂ) + z + conj z) * X ^ 2 +
          C ((r : ℂ) * z + r * conj z + z * conj z) * X - C ((r : ℂ) * z * conj z) := by
        simp [cubic, hs, hpair, hp]
      _ = _ := by simp only [map_add, map_mul]; ring
  have hz : z ^ 3 + z ^ 2 - 1 = 0 := by
    simpa [cubic] using congrArg (eval z) split
  have hz' : (conj z) ^ 3 + (conj z) ^ 2 - 1 = 0 := by
    simpa [cubic] using congrArg (eval (conj z)) split
  refine ⟨z, hz, fun p => ⟨?_, ?_⟩⟩
  · let N := cubic.resultant p 3 p.natDegree
    refine ⟨N, Complex.ofReal_injective ?_⟩
    let q := p.map (algebraMap ℤ ℂ)
    let L (u : ℂ) : ℂ[X] := X - C u
    have d (u : ℂ) : (L u).natDegree = 1 := natDegree_X_sub_C u
    have d₂ : (L r * L z).natDegree = 2 := by
      rw [natDegree_mul (X_sub_C_ne_zero _) (X_sub_C_ne_zero _), d, d]
    have hq : q.natDegree ≤ p.natDegree := natDegree_map_le
    have eqn : (N : ℂ) = aeval (r : ℂ) p * aeval z p * aeval (conj z) p := by
      change (algebraMap ℤ ℂ) (cubic.resultant p 3 p.natDegree) = _
      rw [← resultant_map_map, split]
      change ((L r * L z) * L (conj z)).resultant q 3 p.natDegree = _
      have h₁ := resultant_mul_left (L r * L z) (L (conj z)) q _ hq
      have h₂ := resultant_mul_left (L r) (L z) q _ hq
      rw [d₂, d] at h₁
      rw [d, d] at h₂
      rw [h₁, h₂]
      simp only [L, resultant_X_sub_C_left q p.natDegree _ hq, q, eval_map_algebraMap]
    rw [eval_real, eval_conj, mul_assoc, Complex.mul_conj] at eqn
    exact_mod_cast eqn
  · obtain ⟨a, b, c, h⟩ := reduce_poly p
    refine ⟨3 * a - b + c, Complex.ofReal_injective ?_⟩
    have h₂ : (r : ℂ) ^ 2 + z ^ 2 + (conj z) ^ 2 = 1 := by
      linear_combination ((r : ℂ) + z + conj z - 1) * hs - 2 * hpair
    have et : aeval (r : ℂ) p + aeval z p + aeval (conj z) p = (3 * a - b + c : ℤ) := by
      rw [h _ (by exact_mod_cast he), h _ hz, h _ hz']
      push_cast
      linear_combination (b : ℂ) * hs + (c : ℂ) * h₂
    rw [eval_real, eval_conj, add_assoc, Complex.add_conj] at et
    exact_mod_cast et.symm

end TopologyByExample.OpenProblems.Solutions.TbeOp2156

end
end _Consolidated_012

-- Source: TbeOp1298/Witness.lean
section _Consolidated_013

/-!
# A countable crowded Hausdorff submaximal space

Extend the usual open subsets of the rationals to a maximal family closed under finite
intersections whose nonempty members are infinite. Adjoining a dense set to the resulting
basis preserves this property. Hence every dense set is open. Each discrete set has dense
complement because the space has no isolated points, so each discrete set is closed.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver,
who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.ComplementWitness

private def Good (B : Set (Set ℚ)) : Prop :=
  {U : Set ℚ | IsOpen U} ⊆ B ∧ (∀ U ∈ B, ∀ V ∈ B, U ∩ V ∈ B) ∧
    ∀ U ∈ B, U.Nonempty → U.Infinite

private theorem exists_maximal_good : ∃ B, Maximal Good B := by
  let O := {U : Set ℚ | IsOpen U}
  have hO : Good O := ⟨subset_rfl, fun U hU V hV ↦
    (show IsOpen (U ∩ V) from IsOpen.inter (show IsOpen U from hU) (show IsOpen V from hV)),
    fun _ hU ↦ TbeOp2238.rat_infinite_of_isOpen hU⟩
  have upper (c : Set (Set (Set ℚ))) (hc : c ⊆ {B | Good B}) (hchain : IsChain (· ⊆ ·) c)
      (hne : c.Nonempty) : ∃ C ∈ {B | Good B}, ∀ B ∈ c, B ⊆ C := by
    obtain ⟨A, hA⟩ := hne
    refine ⟨⋃₀ c, ⟨fun U hU ↦ ⟨A, hA, (hc hA).1 hU⟩, ?_, ?_⟩,
      fun _ ht ↦ subset_sUnion_of_mem ht⟩
    · rintro U ⟨V, hV, hU⟩ W ⟨Z, hZ, hW⟩
      rcases hchain.total hV hZ with h | h
      · exact ⟨Z, hZ, (hc hZ).2.1 U (h hU) W hW⟩
      · exact ⟨V, hV, (hc hV).2.1 U hU W (h hW)⟩
    · rintro U ⟨V, hV, hU⟩
      exact (hc hV).2.2 U hU
  obtain ⟨B, -, hB⟩ := zorn_subset_nonempty {B | Good B} upper O hO
  exact ⟨B, hB⟩

private theorem dense_compl_of_isDiscrete {X : Type*} [TopologicalSpace X]
    (hc : ∀ x : X, ¬ IsOpen ({x} : Set X)) {D : Set X} (hd : IsDiscrete D) : Dense Dᶜ := by
  rw [dense_iff_inter_open]
  intro U hU hn
  by_contra! h
  have hUD : U ⊆ D := by
    intro x hx
    by_contra hxD
    exact (show (U ∩ Dᶜ).Nonempty from ⟨x, hx, hxD⟩).ne_empty h
  obtain ⟨x, hx⟩ := hn
  obtain ⟨V, hV, hVD⟩ := isDiscrete_iff_forall_mem_exists_isOpen.mp hd x (hUD hx)
  have hxV : x ∈ V := (show x ∈ V ∩ D by rw [hVD]; rfl).1
  have hUV : U ∩ V = {x} :=
    Subset.antisymm (fun y hy ↦ hVD ▸ (show y ∈ V ∩ D from ⟨hy.2, hUD hy.1⟩))
      (singleton_subset_iff.mpr ⟨hx, hxV⟩)
  exact hc x (hUV ▸ hU.inter hV)

/-- The rationals admit a crowded Hausdorff topology in which every dense set is open and every
discrete subset is closed. -/
theorem exists_topology : ∃ t : TopologicalSpace ℚ, letI := t
    T2Space ℚ ∧ (∀ x : ℚ, ¬ IsOpen ({x} : Set ℚ)) ∧
      (∀ D : Set ℚ, Dense D → IsOpen D) ∧ (∀ D : Set ℚ, IsDiscrete D → IsClosed D) := by
  obtain ⟨B, hB⟩ := exists_maximal_good
  have hu : univ ∈ B := hB.1.1 (show IsOpen (univ : Set ℚ) from isOpen_univ)
  let standard := (inferInstance : TopologicalSpace ℚ)
  have hTstandard : @T2Space ℚ standard := inferInstance
  let t := generateFrom B
  have ht : t ≤ standard := fun _ hU ↦
    isOpen_generateFrom_of_mem (hB.1.1 hU)
  have hT : @T2Space ℚ t := t2Space_antitone ht hTstandard
  refine ⟨t, hT, ?_⟩
  have hb : IsTopologicalBasis B := by
    simpa [insert_eq_of_mem hu] using
      (isTopologicalBasis_of_subbasis_of_inter (t := t) rfl
        (fun {_} hU {_} hV ↦ hB.1.2.1 _ hU _ hV))
  have hcrowd (x : ℚ) : ¬ IsOpen ({x} : Set ℚ) := by
    intro h
    obtain ⟨U, hU, hx, hsub⟩ := hb.exists_subset_of_mem_open (mem_singleton x) h
    exact (hB.1.2.2 U hU ⟨x, hx⟩) ((finite_singleton x).subset hsub)
  have hopen (D : Set ℚ) (hD : Dense D) : IsOpen D := by
    let C := {W : Set ℚ | ∃ U ∈ B, W = U ∨ W = U ∩ D}
    have hBC : B ⊆ C := fun W hW ↦ ⟨W, hW, Or.inl rfl⟩
    have hg : Good C := by
      refine ⟨hB.1.1.trans hBC, ?_, ?_⟩
      · rintro W ⟨U, hU, hWU⟩ Z ⟨V, hV, hZV⟩
        refine ⟨U ∩ V, hB.1.2.1 _ hU _ hV, ?_⟩
        rcases hWU with h | h <;> rcases hZV with h' | h' <;>
          simp [h, h', inter_left_comm, inter_comm]
      · rintro W ⟨U, hU, hWU⟩ hn
        rcases hWU with he | he <;> rw [he] at hn ⊢
        · exact hB.1.2.2 U hU hn
        · intro hfin
          obtain ⟨y, hy, hyD⟩ := hD.inter_open_nonempty (U \ (U ∩ D))
            ((hb.isOpen hU).sdiff hfin.isClosed)
            ((hB.1.2.2 U hU (hn.mono inter_subset_left)).sdiff hfin).nonempty
          exact hy.2 ⟨hy.1, hyD⟩
    apply hb.isOpen
    apply hB.2 hg hBC
    exact ⟨univ, hu, Or.inr (univ_inter D).symm⟩
  exact ⟨hcrowd, hopen, fun D hD ↦ isOpen_compl_iff.mp
    (hopen Dᶜ (dense_compl_of_isDiscrete hcrowd hD))⟩

end TopologyByExample.OpenProblems.Solutions.ComplementWitness

end
end _Consolidated_013

-- Source: TbeOp2238/Maximal.lean
section _Consolidated_014

/-!
# A countable regular space with a point unreachable by discrete sets

`MaxSpace` is `ℚ` with the topology generated by a maximal algebra of infinite sets (see the
module `TopologyByExample.OpenProblems.Solutions.TbeOp2238.Algebra`). It is countable, Hausdorff
and regular, its clopen sets form a basis, and it has no isolated points. Because it is
extremally disconnected, every metrizable subspace is discrete
(`MaxSpace.isDiscrete_of_metrizable`); because it is irresolvable, some point `p` is
not in the closure of any discrete subset of `MaxSpace \ {p}` (`MaxSpace.exists_untouchable`),
although `p` is in the closure of `MaxSpace \ {p}`.

## Main results

* `MaxSpace.isTopologicalBasis_isClopen`: the clopen sets form a basis.
* `MaxSpace.mem_closure_compl_singleton`: no point is isolated.
* `MaxSpace.isDiscrete_of_metrizable`: every metrizable subspace is discrete.
* `MaxSpace.exists_untouchable`: a point outside the closure of every discrete set avoiding it.

## References and sources

* A. Dow, M. G. Tkachenko, V. V. Tkachuk, R. G. Wilson, "Topologies generated by discrete
  subspaces", Glasnik Mat. 37(57) (2002) 187–210, Example 3.4 (countable regular spaces, built
  from van Douwen's countable maximal space, in which a point is not in the closure of any
  discrete subset of its complement); read.
* J. L. Verner, "Lonely points revisited", Comment. Math. Univ. Carolin. 54 (2013) 105–110,
  proof of Theorem 3.5 (first claim), whose recursion the proof of `exists_untouchable` follows;
  read.

`MaxSpace` plays the role of van Douwen's space in that example but is not shown to be maximal.
Van Douwen's original paper was not read. The maximal-algebra construction and the deduction that
metrizable subspaces are discrete were proposed by an AI model (OpenAI's Codex, GPT-6.2 Astra)
asked for help on this problem, and checked by the agents and by Lean. Not claimed as new; not
checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2238.MaxSpace

/-- No point of `MaxSpace` is isolated. -/
theorem mem_closure_compl_singleton (p : MaxSpace) : p ∈ closure ({p}ᶜ : Set MaxSpace) := by
  rw [mem_closure_iff]
  intro o ho hpo
  obtain ⟨z, hz⟩ := ((infinite_of_isOpen ho ⟨p, hpo⟩).sdiff (finite_singleton p)).nonempty
  exact ⟨z, hz.1, hz.2⟩

/-- Every metrizable subspace of `MaxSpace` is discrete. -/
theorem isDiscrete_of_metrizable (C : Set MaxSpace) (hC : MetrizableSpace C) : IsDiscrete C :=
  isDiscrete_of_metrizableSpace isTopologicalBasis_isClopen C hC

/-- Some point of `MaxSpace` is not in the closure of any discrete subset of its complement. -/
theorem exists_untouchable :
    ∃ p : MaxSpace, ∀ D ⊆ ({p}ᶜ : Set MaxSpace), IsDiscrete D → p ∉ closure D :=
  exists_forall_isDiscrete_not_mem_closure isTopologicalBasis_isClopen
    fun _ hA => not_dense_compl_of_dense hA

end TopologyByExample.OpenProblems.Solutions.TbeOp2238.MaxSpace

end
end _Consolidated_014

-- Source: TbeOp2241/NotLots.lean
section _Consolidated_015

/-!
# The counting and Baire category part of the Nikiel–Purisch–Treybig argument

Let `D : NptData X` and let `f : X → X` send each isolated point `x ∉ Y` to a point of `Y`
different from `γ x`, in such a way that for every infinite set `A` of isolated points the
closures of `A` and of `f '' A` meet. We show that no such `f` exists. Together with the
existence of such a "gap function" in every compact linearly ordered space (proved separately),
this shows that a space carrying these data is not orderable.

The argument follows Theorem 4.2 of J. Nikiel, S. Purisch, L. B. Treybig, *Separable
zero-dimensional spaces which are continuous images of ordered compacta*, Houston J. Math. 24
(1998), no. 1, 45–56, restructured as follows.

* For irrational `p ∈ (0, 1)`, the set `sepSet f p` of isolated points `x` for which the cut
  `K p` separates `γ x` from `f x` is finite (`NptData.finite_sepSet`): an isolated point lies
  in `K p` exactly when `γ x` does, so an infinite subset would give a point in the closure of a
  subset of the clopen set `K p` and in the closure of a subset of its complement.
* Let `Dset` be the countable set of first coordinates of the values of `f` on isolated points.
  The set `level f n` of irrational `p ∈ (0, 1)` outside `Dset` with `sepSet f p` of size `n` is
  nowhere dense (`NptData.isNowhereDense_level`): near a point `p0` of it, every irrational `p1`
  close to `p0` has `sepSet f p0 ⊆ sepSet f p1`, and choosing a rational `q1` near `p0` and `p1`
  strictly between `q1` and the first coordinate of `f` at the isolated point over `q1` adds a
  new point to `sepSet f p1`.
* The interval `(0, 1)` is covered by the rationals, `Dset` and the sets `level f n`, which is
  impossible by the Baire category theorem (`NptData.not_isLots_of_gap`).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.NikielPurischTreybig

open Set

/-- A countable set of reals is meagre. -/
theorem isMeagre_of_countable_real {s : Set ℝ} (hs : s.Countable) : IsMeagre s := by
  have : IsMeagre (⋃ x ∈ s, ({x} : Set ℝ)) :=
    isMeagre_biUnion hs fun x _ => IsNowhereDense.isMeagre (by simp [IsNowhereDense])
  simpa using this

namespace NptData

variable {X : Type*} [TopologicalSpace X] (D : NptData X)

/-- `γ` is injective on the isolated points. -/
theorem injOn_γ : Set.InjOn D.γ D.Yᶜ := by
  intro x hx y hy h
  apply D.injOn_proj hx hy
  rw [← D.proj_γ x hx, ← D.proj_γ y hy, h]

/-- The first coordinate of an isolated point is not irrational. -/
theorem proj_ne_of_irrational {x : X} (hx : x ∉ D.Y) {p : ℝ} (hp : Irrational p) :
    D.proj x ≠ p := by
  obtain ⟨q, hq⟩ := D.proj_compl_rat x hx
  rw [hq]
  exact (hp.ne_rat q).symm

/-- A point of `Y` not lying over `p` is in the cut at `p` exactly when it lies below `p`. -/
theorem mem_K_iff_of_mem {p : ℝ} (hp : Irrational p) (h0 : 0 < p) (h1 : p < 1) {y : X}
    (hy : y ∈ D.Y) (hne : D.proj y ≠ p) : y ∈ D.K p ↔ D.proj y < p := by
  rcases lt_or_gt_of_ne hne with h | h
  · exact ⟨fun _ => h, fun _ => D.mem_K_of_lt p hp h0 h1 y hy h⟩
  · exact ⟨fun hk => absurd hk (D.not_mem_K_of_gt p hp h0 h1 y hy h),
      fun h' => absurd h' (not_lt.2 h.le)⟩

/-- An isolated point is in the cut at an irrational `p` exactly when `γ` of it is. -/
theorem γ_mem_K_iff {p : ℝ} (hp : Irrational p) (h0 : 0 < p) (h1 : p < 1) {x : X}
    (hx : x ∉ D.Y) : D.γ x ∈ D.K p ↔ x ∈ D.K p := by
  rw [D.mem_K_iff_of_mem hp h0 h1 (D.γ_mem x hx)
      (by rw [D.proj_γ x hx]; exact D.proj_ne_of_irrational hx hp),
    D.proj_γ x hx, D.mem_K_iff p hp h0 h1 x hx]

/-- The isolated points `x` such that the cut at `p` separates `γ x` from `f x`. -/
def sepSet (f : X → X) (p : ℝ) : Set X :=
  {x | x ∉ D.Y ∧ ¬ (D.γ x ∈ D.K p ↔ f x ∈ D.K p)}

/-- For irrational `p ∈ (0, 1)`, only finitely many isolated points are separated from their
`f`-value by the cut at `p`, provided `f` satisfies the closure condition of a gap function. -/
theorem finite_sepSet {f : X → X}
    (hA : ∀ A ⊆ D.Yᶜ, A.Infinite → (closure A ∩ closure (f '' A)).Nonempty)
    {p : ℝ} (hp : Irrational p) (h0 : 0 < p) (h1 : p < 1) : (D.sepSet f p).Finite := by
  have hK := D.isClopen_K p hp h0 h1
  have key : ∀ C : Set X, IsClosed C → IsClosed Cᶜ →
      {x | x ∉ D.Y ∧ x ∈ C ∧ f x ∉ C}.Finite := by
    intro C hC hC'
    by_contra hinf
    obtain ⟨z, hz1, hz2⟩ :=
      hA {x | x ∉ D.Y ∧ x ∈ C ∧ f x ∉ C} (fun x hx => hx.1) hinf
    have hcl1 : closure {x | x ∉ D.Y ∧ x ∈ C ∧ f x ∉ C} ⊆ C :=
      closure_minimal (fun x hx => hx.2.1) hC
    have hcl2 : closure (f '' {x | x ∉ D.Y ∧ x ∈ C ∧ f x ∉ C}) ⊆ Cᶜ :=
      closure_minimal (by rintro _ ⟨x, hx, rfl⟩; exact hx.2.2) hC'
    exact hcl2 hz2 (hcl1 hz1)
  refine ((key _ hK.isClosed hK.isOpen.isClosed_compl).union
    (key _ hK.isOpen.isClosed_compl (by rw [compl_compl]; exact hK.isClosed))).subset ?_
  rintro x ⟨hx, hne⟩
  rw [D.γ_mem_K_iff hp h0 h1 hx] at hne
  by_cases hxK : x ∈ D.K p
  · exact Or.inl ⟨hx, hxK, fun h => hne ⟨fun _ => h, fun _ => hxK⟩⟩
  · exact Or.inr ⟨hx, hxK, fun h => hne ⟨fun h' => absurd h' hxK, fun h' => absurd h' h⟩⟩

/-- The irrational `p ∈ (0, 1)`, not a first coordinate of a value of `f` at an isolated point,
for which exactly `n` isolated points are separated from their `f`-value by the cut at `p`. -/
def level (f : X → X) (n : ℕ) : Set ℝ :=
  {p | Irrational p ∧ 0 < p ∧ p < 1 ∧ p ∉ D.proj '' (f '' D.Yᶜ) ∧ (D.sepSet f p).ncard = n}

/-- Each `level f n` is nowhere dense in `ℝ`. -/
theorem isNowhereDense_level {f : X → X} (hf : ∀ x ∉ D.Y, f x ∈ D.Y ∧ f x ≠ D.γ x)
    (hA : ∀ A ⊆ D.Yᶜ, A.Infinite → (closure A ∩ closure (f '' A)).Nonempty) (n : ℕ) :
    IsNowhereDense (D.level f n) := by
  set P := D.level f n with hPdef
  rw [IsNowhereDense, Set.eq_empty_iff_forall_notMem]
  intro a ha
  -- a point `p0` of `P` in the interior of its closure
  obtain ⟨p0, hp0P, hp0U⟩ : (P ∩ interior (closure P)).Nonempty :=
    (closure_inter_open_nonempty_iff isOpen_interior).1 ⟨a, interior_subset ha, ha⟩
  obtain ⟨hp0irr, hp00, hp01, hp0D, hp0n⟩ := hp0P
  have hfin0 := D.finite_sepSet hA hp0irr hp00 hp01
  set S : Set ℝ := D.proj '' (D.γ '' D.sepSet f p0 ∪ f '' D.sepSet f p0) with hSdef
  have hSfin : S.Finite := ((hfin0.image _).union (hfin0.image _)).image _
  have hp0S : p0 ∉ S := by
    rintro ⟨y, ⟨x, hx, rfl⟩ | ⟨x, hx, rfl⟩, hyp⟩
    · rw [D.proj_γ x hx.1] at hyp
      exact D.proj_ne_of_irrational hx.1 hp0irr hyp
    · exact hp0D ⟨f x, ⟨x, hx.1, rfl⟩, hyp⟩
  have hWopen : IsOpen (interior (closure P) ∩ Ioo 0 1 ∩ Sᶜ) :=
    (isOpen_interior.inter isOpen_Ioo).inter hSfin.isClosed.isOpen_compl
  obtain ⟨δ, hδ, hball⟩ := Metric.isOpen_iff.1 hWopen p0 ⟨⟨hp0U, hp00, hp01⟩, hp0S⟩
  rw [Real.ball_eq_Ioo] at hball
  -- the cut at `p0` and at a nearby irrational agree on points of `Y` over `S`
  have hcut : ∀ p1, Irrational p1 → p1 ∈ Ioo (p0 - δ) (p0 + δ) → ∀ y ∈ D.Y, D.proj y ∈ S →
      (y ∈ D.K p0 ↔ y ∈ D.K p1) := by
    intro p1 hp1 hp1b y hy hyS
    have hn : D.proj y ∉ Ioo (p0 - δ) (p0 + δ) := fun h => (hball h).2 hyS
    have h1' := (hball hp1b).1.2
    rw [D.mem_K_iff_of_mem hp0irr hp00 hp01 hy (fun h => hp0S (h ▸ hyS)),
      D.mem_K_iff_of_mem hp1 h1'.1 h1'.2 hy (fun h => hn (h ▸ hp1b))]
    obtain ⟨hb1, hb2⟩ := hp1b
    constructor
    · intro h
      by_contra h'
      exact hn ⟨by linarith [not_lt.1 h'], by linarith⟩
    · intro h
      by_contra h'
      exact hn ⟨by linarith [not_lt.1 h'], by linarith⟩
  have hmono : ∀ p1, Irrational p1 → p1 ∈ Ioo (p0 - δ) (p0 + δ) →
      D.sepSet f p0 ⊆ D.sepSet f p1 := by
    intro p1 hp1 hp1b x hx
    refine ⟨hx.1, ?_⟩
    rw [← hcut p1 hp1 hp1b _ (D.γ_mem x hx.1) ⟨D.γ x, Or.inl ⟨x, hx, rfl⟩, rfl⟩,
      ← hcut p1 hp1 hp1b _ (hf x hx.1).1 ⟨f x, Or.inr ⟨x, hx, rfl⟩, rfl⟩]
    exact hx.2
  -- a rational `q1` near `p0` and the isolated point `x1` over it
  obtain ⟨q1, hq1l, hq1r⟩ := exists_rat_btwn (show p0 - δ < p0 + δ by linarith)
  have hq1b : (q1 : ℝ) ∈ Ioo (p0 - δ) (p0 + δ) := ⟨hq1l, hq1r⟩
  obtain ⟨x1, hx1, hpx1⟩ := D.exists_compl q1 (hball hq1b).1.2.1 (hball hq1b).1.2.2
  obtain ⟨hfx1Y, hfx1γ⟩ := hf x1 hx1
  have ht : D.proj (f x1) ≠ q1 := fun h =>
    hfx1γ (D.eq_γ x1 hx1 (f x1) hfx1Y (h.trans hpx1.symm))
  have htD : D.proj (f x1) ∈ D.proj '' (f '' D.Yᶜ) := ⟨f x1, ⟨x1, hx1, rfl⟩, rfl⟩
  -- a point of `P` strictly between `q1` and `proj (f x1)`, near `p0`
  set V := Ioo (p0 - δ) (p0 + δ) ∩
    Ioo (min (q1 : ℝ) (D.proj (f x1))) (max (q1 : ℝ) (D.proj (f x1))) with hVdef
  have hVne : V.Nonempty := by
    rcases lt_or_gt_of_ne ht with h | h
    · obtain ⟨r, hr1, hr2⟩ := exists_between (max_lt h hq1l)
      rw [max_lt_iff] at hr1
      exact ⟨r, ⟨by linarith [hr1.2], by linarith⟩,
        min_lt_iff.2 (Or.inr hr1.1), lt_max_iff.2 (Or.inl hr2)⟩
    · obtain ⟨r, hr1, hr2⟩ := exists_between (lt_min h hq1r)
      rw [lt_min_iff] at hr2
      exact ⟨r, ⟨by linarith, hr2.2⟩,
        min_lt_iff.2 (Or.inl hr1), lt_max_iff.2 (Or.inr hr2.1)⟩
  have hVU : V ⊆ closure P := fun r hr => interior_subset (hball hr.1).1.1
  obtain ⟨p1, hp1P, hp1V⟩ : (P ∩ V).Nonempty :=
    (closure_inter_open_nonempty_iff (isOpen_Ioo.inter isOpen_Ioo)).1
      (hVne.mono fun r hr => ⟨hVU hr, hr⟩)
  obtain ⟨hp1irr, hp10, hp11, hp1D, hp1n⟩ := hp1P
  obtain ⟨hp1b, hmin, hmax⟩ := hp1V
  -- `x1` is a new point of `sepSet f p1`
  have hx1new : x1 ∈ D.sepSet f p1 := by
    refine ⟨hx1, ?_⟩
    rw [D.mem_K_iff_of_mem hp1irr hp10 hp11 (D.γ_mem x1 hx1)
        (by rw [D.proj_γ x1 hx1]; exact D.proj_ne_of_irrational hx1 hp1irr),
      D.mem_K_iff_of_mem hp1irr hp10 hp11 hfx1Y (fun h => hp1D (h ▸ htD)),
      D.proj_γ x1 hx1, hpx1]
    intro hiff
    rcases min_lt_iff.1 hmin with h | h <;> rcases lt_max_iff.1 hmax with h' | h'
    · linarith
    · linarith [hiff.1 h]
    · linarith [hiff.2 h]
    · linarith
  have hx1old : x1 ∉ D.sepSet f p0 := fun hx =>
    (hball hq1b).2 ⟨D.γ x1, Or.inl ⟨x1, hx, rfl⟩, by rw [D.proj_γ x1 hx1, hpx1]⟩
  have hsub : insert x1 (D.sepSet f p0) ⊆ D.sepSet f p1 :=
    insert_subset hx1new (hmono p1 hp1irr hp1b)
  have hle := Set.ncard_le_ncard hsub (D.finite_sepSet hA hp1irr hp10 hp11)
  rw [Set.ncard_insert_of_notMem hx1old hfin0, hp0n, hp1n] at hle
  omega

/-- There is no gap function for the data `D`: no `f` sending each isolated point `x` to a point
of `Y` other than `γ x` such that, for every infinite set `A` of isolated points, the closures of
`A` and of `f '' A` meet. -/
theorem not_isLots_of_gap (f : X → X) (hf : ∀ x ∉ D.Y, f x ∈ D.Y ∧ f x ≠ D.γ x)
    (hA : ∀ A ⊆ D.Yᶜ, A.Infinite → (closure A ∩ closure (f '' A)).Nonempty) : False := by
  have hD : (D.proj '' (f '' D.Yᶜ)).Countable := (D.countable_compl.image f).image D.proj
  have hcover : Ioo (0 : ℝ) 1 ⊆
      range ((↑) : ℚ → ℝ) ∪ D.proj '' (f '' D.Yᶜ) ∪ ⋃ n : ℕ, D.level f n := by
    intro p hp
    by_cases hq : p ∈ range ((↑) : ℚ → ℝ)
    · exact Or.inl (Or.inl hq)
    by_cases hpD : p ∈ D.proj '' (f '' D.Yᶜ)
    · exact Or.inl (Or.inr hpD)
    exact Or.inr (mem_iUnion.2 ⟨_, hq, hp.1, hp.2, hpD, rfl⟩)
  have hmeagre : IsMeagre
      (range ((↑) : ℚ → ℝ) ∪ D.proj '' (f '' D.Yᶜ) ∪ ⋃ n : ℕ, D.level f n) :=
    ((isMeagre_of_countable_real (countable_range _)).union
      (isMeagre_of_countable_real hD)).union
      (isMeagre_iUnion fun n => (D.isNowhereDense_level hf hA n).isMeagre)
  exact not_isMeagre_of_isOpen isOpen_Ioo (nonempty_Ioo.2 one_pos) (hmeagre.mono hcover)

end NptData

end TopologyByExample.NikielPurischTreybig

end
end _Consolidated_015

-- Source: TbeOp2241/Space.lean
section _Consolidated_016

/-!
# The space of Nikiel, Purisch and Treybig

We build the compact separable zero-dimensional space of J. Nikiel, S. Purisch and
L. B. Treybig, *Separable zero-dimensional spaces which are continuous images of ordered
compacta*, Houston J. Math. 24 (1998), no. 1, 45–56, Section 4, as a quotient of the compact
linearly ordered space `Base = [0, 1] ×ₗ {0, 1, 2}` (lexicographic order, order topology).

The quotient identifies points with the same normal form `code`:

* over an irrational `t`, the points `(t, 1)` and `(t, 2)` are identified, and `(t, 0)` stays
  alone;
* over a rational `t ∈ (0, 1)`, the points `(t, 0)` and `(t, 2)` are identified, and the isolated
  point `(t, 1)` stays alone;
* over `t = 0` and `t = 1`, all three points are identified.

The isolated points of the quotient are the classes of `(q, 1)`, `q ∈ ℚ ∩ (0, 1)`; the remaining
points form a closed set `Y`, a copy of `[0, 1] × {0} ∪ P × {1}` (`P` the irrationals). For each
irrational `p ∈ (0, 1)` the image of the clopen ray `(-∞, (p, 0)]` is clopen. This is the
presentation of the paper's Construction 5 used here; the paper defines the space directly.

## Main definitions

* `TopologyByExample.NikielPurischTreybig.Base`: `[0, 1] ×ₗ {0, 1, 2}` with its order topology.
* `TopologyByExample.NikielPurischTreybig.code`: the normal form.
* `TopologyByExample.NikielPurischTreybig.Space`: the quotient of `Base` by the kernel of `code`.
* `TopologyByExample.NikielPurischTreybig.nptData`: the data used by the non-orderability argument.

## Main statements

* `TopologyByExample.NikielPurischTreybig.Space.instCompactSpace`,
  `TopologyByExample.NikielPurischTreybig.Space.instT2Space`,
  `TopologyByExample.NikielPurischTreybig.Space.instSeparableSpace`,
  `TopologyByExample.NikielPurischTreybig.Space.instTotallySeparatedSpace`,
  `TopologyByExample.NikielPurischTreybig.Space.instTotallyDisconnectedSpace`.
* `TopologyByExample.NikielPurischTreybig.continuous_mk`,
  `TopologyByExample.NikielPurischTreybig.surjective_mk`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.NikielPurischTreybig

/-! ### The base space -/

/-- The compact linearly ordered space `[0, 1] ×ₗ {0, 1, 2}`, with its order topology (via
`TopologyByExample.NikielPurischTreybig.instBaseTopologicalSpace`). -/
abbrev Base : Type := unitInterval ×ₗ Fin 3

/-- `Base` carries the order topology. The instance is scoped to the namespace
`TopologyByExample.NikielPurischTreybig`, since `Base` unfolds to `unitInterval ×ₗ Fin 3`. -/
scoped instance instBaseTopologicalSpace : TopologicalSpace Base := Preorder.topology _

/-- The topology of `Base` is its order topology. -/
scoped instance instBaseOrderTopology : OrderTopology Base := ⟨rfl⟩

/-- `Base` is compact, being a complete linear order with its order topology. -/
scoped instance instBaseCompactSpace : CompactSpace Base := inferInstance

/-- The point `(t, i)` of `Base`. -/
abbrev pt (t : unitInterval) (i : Fin 3) : Base := toLex (t, i)

/-- Every point of `Base` is `pt` of its coordinates. -/
theorem pt_ofLex (z : Base) : pt (ofLex z).1 (ofLex z).2 = z := rfl

/-- `(t, 0) ⋖ (t, 1)` in `Base`. -/
theorem pt_zero_covBy_pt_one (t : unitInterval) : pt t 0 ⋖ pt t 1 :=
  Prod.Lex.toLex_covBy_toLex_iff.2 (Or.inl ⟨rfl, by decide⟩)

/-- `(t, 1) ⋖ (t, 2)` in `Base`. -/
theorem pt_one_covBy_pt_two (t : unitInterval) : pt t 1 ⋖ pt t 2 :=
  Prod.Lex.toLex_covBy_toLex_iff.2 (Or.inl ⟨rfl, by decide⟩)

/-- The middle points `(t, 1)` are isolated in `Base`. -/
theorem isOpen_singleton_pt_one (t : unitInterval) : IsOpen ({pt t 1} : Set Base) := by
  rw [← Icc_self, ← Ici_inter_Iic, ← (pt_zero_covBy_pt_one t).Ioi_eq,
    ← (pt_one_covBy_pt_two t).Iio_eq]
  exact isOpen_Ioi.inter isOpen_Iio

/-! ### The normal form -/

open scoped Classical in
/-- The normal form of a point of `Base`: over an irrational `t`, `(t, 1)` and `(t, 2)` go to
`(t, 1)`; over a rational `t ∈ (0, 1)`, `(t, 0)` and `(t, 2)` go to `(t, 0)`; over `0` and `1`
everything goes to `(t, 0)`; all other points are fixed. -/
noncomputable def code (z : Base) : unitInterval × Fin 3 :=
  if (ofLex z).1 = 0 ∨ (ofLex z).1 = 1 then ((ofLex z).1, 0)
  else if Irrational ((ofLex z).1 : ℝ) then ((ofLex z).1, if (ofLex z).2 = 0 then 0 else 1)
  else ((ofLex z).1, if (ofLex z).2 = 1 then 1 else 0)

/-- The normal form keeps the first coordinate. -/
theorem code_fst (z : Base) : (code z).1 = (ofLex z).1 := by
  unfold code; split_ifs <;> rfl

/-- The normal form over the endpoints `0` and `1`. -/
theorem code_of_end {z : Base} (h : (ofLex z).1 = 0 ∨ (ofLex z).1 = 1) :
    code z = ((ofLex z).1, 0) := by
  unfold code; rw [ite_eq_left h]

/-- An irrational point of `[0, 1]` is not `0`. -/
theorem ne_zero_of_irrational {t : unitInterval} (h : Irrational (t : ℝ)) : t ≠ 0 := by
  rintro rfl; exact h.ne_zero rfl

/-- An irrational point of `[0, 1]` is not `1`. -/
theorem ne_one_of_irrational {t : unitInterval} (h : Irrational (t : ℝ)) : t ≠ 1 := by
  rintro rfl; exact h.ne_one rfl

/-- The normal form over an irrational first coordinate. -/
theorem code_of_irrational {z : Base} (h : Irrational ((ofLex z).1 : ℝ)) :
    code z = ((ofLex z).1, if (ofLex z).2 = 0 then 0 else 1) := by
  unfold code
  rw [ite_eq_right (not_or.2 ⟨ne_zero_of_irrational h, ne_one_of_irrational h⟩), ite_eq_left h]

/-- The normal form over a rational first coordinate in `(0, 1)`. -/
theorem code_of_rat {z : Base} (h0 : (ofLex z).1 ≠ 0) (h1 : (ofLex z).1 ≠ 1)
    (h : ¬Irrational ((ofLex z).1 : ℝ)) :
    code z = ((ofLex z).1, if (ofLex z).2 = 1 then 1 else 0) := by
  unfold code
  rw [ite_eq_right (not_or.2 ⟨h0, h1⟩), ite_eq_right h]

/-! ### The quotient -/

/-- The Nikiel–Purisch–Treybig space: `Base` modulo "same normal form", with the quotient
topology. -/
def Space : Type := Quotient (Setoid.ker code)

namespace Space

/-- The quotient topology on `Space`. -/
instance instTopologicalSpace : TopologicalSpace Space :=
  inferInstanceAs (TopologicalSpace (Quotient _))

/-- `Space` is compact, being a quotient of a compact space. -/
instance instCompactSpace : CompactSpace Space :=
  inferInstanceAs (CompactSpace (Quotient _))

end Space

/-- The quotient map `Base → Space`. -/
noncomputable def mk : Base → Space := Quotient.mk _

/-- `mk` is the quotient map `Quotient.mk`. -/
theorem mk_eq_quotientMk : mk = Quotient.mk (Setoid.ker code) := rfl

/-- Two points have the same class iff they have the same normal form. -/
theorem mk_eq_mk {z w : Base} : mk z = mk w ↔ code z = code w := Quotient.eq

/-- `mk` is a quotient map. -/
theorem isQuotientMap_mk : IsQuotientMap mk := isQuotientMap_quotient_mk'

/-- The quotient map `Base → Space` is continuous. -/
theorem continuous_mk : Continuous mk := isQuotientMap_mk.continuous

/-- The quotient map `Base → Space` is surjective. -/
theorem surjective_mk : Function.Surjective mk := isQuotientMap_mk.surjective

/-- For a set `S` saturated with respect to `code`, `mk z ∈ mk '' S ↔ z ∈ S`. -/
theorem mk_mem_image_mk {S : Set Base} (hS : ∀ z w, code z = code w → z ∈ S → w ∈ S)
    {z : Base} : mk z ∈ mk '' S ↔ z ∈ S :=
  ⟨fun ⟨w, hw, h⟩ ↦ hS w z (mk_eq_mk.1 h) hw, fun h ↦ mem_image_of_mem _ h⟩

/-- A saturated set is the preimage of its image under `mk`. -/
theorem preimage_image_mk {S : Set Base} (hS : ∀ z w, code z = code w → z ∈ S → w ∈ S) :
    mk ⁻¹' (mk '' S) = S :=
  ext fun _ ↦ mk_mem_image_mk hS

/-- Points with the same normal form have the same first coordinate. -/
theorem fst_eq_of_code_eq {z w : Base} (h : code z = code w) : (ofLex z).1 = (ofLex w).1 := by
  rw [← code_fst, ← code_fst w, h]

/-- The points over the endpoints are all identified. -/
theorem mk_pt_of_end {t : unitInterval} (ht : t = 0 ∨ t = 1) (i j : Fin 3) :
    mk (pt t i) = mk (pt t j) :=
  mk_eq_mk.2 (by rw [code_of_end (z := pt t i) ht, code_of_end (z := pt t j) ht]; rfl)

/-- Over an irrational `t`, `(t, 1)` and `(t, 2)` are identified. -/
theorem mk_pt_one_eq_mk_pt_two {t : unitInterval} (ht : Irrational (t : ℝ)) :
    mk (pt t 1) = mk (pt t 2) :=
  mk_eq_mk.2 (by rw [code_of_irrational (z := pt t 1) ht, code_of_irrational (z := pt t 2) ht]; rfl)

/-- Over a rational `t ∈ (0, 1)`, `(t, 0)` and `(t, 2)` are identified. -/
theorem mk_pt_zero_eq_mk_pt_two {t : unitInterval} (h0 : t ≠ 0) (h1 : t ≠ 1)
    (ht : ¬Irrational (t : ℝ)) : mk (pt t 0) = mk (pt t 2) :=
  mk_eq_mk.2 (by rw [code_of_rat (z := pt t 0) h0 h1 ht, code_of_rat (z := pt t 2) h0 h1 ht]; rfl)

/-- Over `t ∈ (0, 1)`, the classes of `(t, 0)` and `(t, 1)` differ. -/
theorem mk_pt_zero_ne_mk_pt_one {t : unitInterval} (h0 : t ≠ 0) (h1 : t ≠ 1) :
    mk (pt t 0) ≠ mk (pt t 1) := by
  rw [Ne, mk_eq_mk]
  by_cases ht : Irrational (t : ℝ)
  · rw [code_of_irrational (z := pt t 0) ht, code_of_irrational (z := pt t 1) ht]; simp
  · rw [code_of_rat (z := pt t 0) h0 h1 ht, code_of_rat (z := pt t 1) h0 h1 ht]; simp

/-- Every point of `Space` is the class of `(t, 0)` or of `(t, 1)` for some `t`. -/
theorem mk_eq_or (z : Base) :
    mk z = mk (pt (ofLex z).1 0) ∨ mk z = mk (pt (ofLex z).1 1) := by
  obtain ⟨⟨t, i⟩, rfl⟩ := toLex.surjective z
  change mk (pt t i) = mk (pt t 0) ∨ mk (pt t i) = mk (pt t 1)
  by_cases he : t = 0 ∨ t = 1
  · exact Or.inl (mk_pt_of_end he _ _)
  obtain ⟨h0, h1⟩ := not_or.1 he
  by_cases ht : Irrational (t : ℝ)
  · fin_cases i
    · exact Or.inl rfl
    · exact Or.inr rfl
    · exact Or.inr (mk_pt_one_eq_mk_pt_two ht).symm
  · fin_cases i
    · exact Or.inl rfl
    · exact Or.inr rfl
    · exact Or.inl (mk_pt_zero_eq_mk_pt_two h0 h1 ht).symm

/-! ### The first coordinate -/

/-- The first coordinate of a point of `Space`, as a real number. -/
noncomputable def proj : Space → ℝ :=
  Quotient.lift (fun z : Base ↦ ((ofLex z).1 : ℝ)) fun _ _ h ↦ by
    simp only [fst_eq_of_code_eq h]

/-- The first coordinate of the class of `z`. -/
@[simp] theorem proj_mk (z : Base) : proj (mk z) = (ofLex z).1 := rfl

/-! ### The isolated points -/

/-- The points `(q, 1)` of `Base` with `q ∈ (0, 1)` rational. -/
def IsoSet : Set Base :=
  {z | (ofLex z).2 = 1 ∧ ¬Irrational ((ofLex z).1 : ℝ) ∧ (ofLex z).1 ≠ 0 ∧ (ofLex z).1 ≠ 1}

/-- The class of a point of `IsoSet` is a singleton. -/
theorem eq_of_mem_isoSet {z w : Base} (hz : z ∈ IsoSet) (h : code w = code z) : w = z := by
  obtain ⟨hz1, hzq, hz0, hz1'⟩ := hz
  have hf := fst_eq_of_code_eq h
  rw [code_of_rat hz0 hz1' hzq, code_of_rat (hf ▸ hz0) (hf ▸ hz1') (hf ▸ hzq), hz1] at h
  have h2 : (ofLex w).2 = 1 := by
    by_contra hw; rw [ite_eq_right hw] at h; exact absurd (congrArg Prod.snd h) (by simp)
  exact ofLex.injective (Prod.ext hf (h2.trans hz1.symm))

/-- `IsoSet` is saturated. -/
theorem isoSet_saturated : ∀ z w, code z = code w → z ∈ IsoSet → w ∈ IsoSet :=
  fun _ _ h hz ↦ (eq_of_mem_isoSet hz h.symm) ▸ hz

/-- `(t, 1)` lies in `IsoSet` for rational `t ∈ (0, 1)`. -/
theorem pt_mem_isoSet {t : unitInterval} (h0 : t ≠ 0) (h1 : t ≠ 1) (ht : ¬Irrational (t : ℝ)) :
    pt t 1 ∈ IsoSet :=
  ⟨rfl, ht, h0, h1⟩

/-- No point `(t, 0)` lies in `IsoSet`. -/
theorem pt_zero_not_mem_isoSet (t : unitInterval) : pt t 0 ∉ IsoSet :=
  fun h ↦ absurd h.1 (by simp)

/-- The class of a point of `IsoSet` is an isolated point. -/
theorem isOpen_singleton_mk_of_mem {z : Base} (hz : z ∈ IsoSet) : IsOpen ({mk z} : Set Space) := by
  rw [← isQuotientMap_mk.isOpen_preimage]
  have : mk ⁻¹' {mk z} = {pt (ofLex z).1 1} := by
    ext w
    simp only [mem_preimage, mem_singleton_iff, mk_eq_mk]
    have hz' : z = pt (ofLex z).1 1 := by rw [← hz.1]; exact (pt_ofLex z).symm
    rw [← hz']
    exact ⟨eq_of_mem_isoSet hz, fun h ↦ h ▸ rfl⟩
  rw [this]
  exact isOpen_singleton_pt_one _

/-- The non-isolated part of `Space`. -/
noncomputable def Y : Set Space := (mk '' IsoSet)ᶜ

/-- The complement of `Y` is the image of `IsoSet`. -/
theorem compl_Y : Yᶜ = mk '' IsoSet := compl_compl _

/-- The class of `z` lies in `Y` iff `z ∉ IsoSet`. -/
theorem mk_mem_Y {z : Base} : mk z ∈ Y ↔ z ∉ IsoSet :=
  not_congr (mk_mem_image_mk isoSet_saturated)

/-- The class of `(t, 0)` lies in `Y`. -/
theorem mk_pt_zero_mem_Y (t : unitInterval) : mk (pt t 0) ∈ Y :=
  mk_mem_Y.2 (pt_zero_not_mem_isoSet t)

/-- The points outside `Y` are isolated. -/
theorem isOpen_singleton_of_not_mem_Y {x : Space} (hx : x ∉ Y) : IsOpen ({x} : Set Space) := by
  obtain ⟨z, hz, rfl⟩ := (not_not.1 hx : x ∈ mk '' IsoSet)
  exact isOpen_singleton_mk_of_mem hz

/-- `Y` is closed. -/
theorem isClosed_Y : IsClosed Y :=
  isOpen_compl_iff.1 <| isOpen_iff_forall_mem_open.2 fun x hx ↦
    ⟨{x}, singleton_subset_iff.2 hx, isOpen_singleton_of_not_mem_Y hx, rfl⟩

/-- `IsoSet` is countable. -/
theorem countable_isoSet : IsoSet.Countable := by
  refine (countable_range fun q : ℚ ↦ pt (projIcc 0 1 zero_le_one (q : ℝ)) 1).mono ?_
  rintro z ⟨hz1, hzq, -, -⟩
  obtain ⟨q, hq⟩ := not_not.1 hzq
  refine ⟨q, ?_⟩
  rw [← pt_ofLex z, hz1]
  change pt (projIcc 0 1 zero_le_one (q : ℝ)) 1 = _
  rw [hq, projIcc_val]

/-- There are countably many points outside `Y`. -/
theorem countable_compl_Y : Yᶜ.Countable := by
  rw [compl_Y]; exact countable_isoSet.image _

/-! ### Separation -/

/-- The classes are finite, so `Space` is T1. -/
instance Space.instT1Space : T1Space Space := by
  refine ⟨fun x ↦ ?_⟩
  obtain ⟨z, rfl⟩ := surjective_mk x
  rw [← isQuotientMap_mk.isClosed_preimage]
  refine ((finite_range fun i : Fin 3 ↦ pt (ofLex z).1 i).subset ?_).isClosed
  intro w hw
  refine ⟨(ofLex w).2, ?_⟩
  rw [← fst_eq_of_code_eq (mk_eq_mk.1 hw)]
  exact pt_ofLex w

/-- The points of `Base` below the cut at `p`: first coordinate `< p`, or `(p, 0)`. -/
def S (p : ℝ) : Set Base := {z | ((ofLex z).1 : ℝ) < p ∨ ((ofLex z).1 : ℝ) = p ∧ (ofLex z).2 = 0}

/-- The cut of `Space` at `p`: the image of `S p`. For irrational
`p ∈ (0, 1)` it is the image of the clopen ray `(-∞, (p, 0)]`. -/
noncomputable def K (p : ℝ) : Set Space := mk '' S p

/-- Points of the cut `K p` lie over `(-∞, p]`. -/
theorem proj_le_of_mem_K {p : ℝ} {x : Space} (hx : x ∈ K p) : proj x ≤ p := by
  obtain ⟨z, hz, rfl⟩ := hx
  rcases hz with h | ⟨h, -⟩
  exacts [h.le, h.le]

/-- For irrational `p`, the set `S p` is saturated. -/
theorem S_saturated {p : ℝ} (hp : Irrational p) :
    ∀ z w, code z = code w → z ∈ S p → w ∈ S p := by
  intro z w h hz
  have hf := fst_eq_of_code_eq h
  rcases hz with hz | ⟨hz, hz0⟩
  · exact Or.inl (hf ▸ hz)
  · have hi : Irrational ((ofLex z).1 : ℝ) := hz ▸ hp
    refine Or.inr ⟨hf ▸ hz, ?_⟩
    rw [code_of_irrational hi, code_of_irrational (hf ▸ hi), hz0] at h
    by_contra hw; rw [ite_eq_right hw] at h; exact absurd (congrArg Prod.snd h) (by simp)

/-- For `p ∈ [0, 1]`, `S p` is the ray `(-∞, (p, 0)]`. -/
theorem S_eq_Iic {p : ℝ} (hp0 : 0 ≤ p) (hp1 : p ≤ 1) : S p = Iic (pt ⟨p, hp0, hp1⟩ 0) := by
  ext z
  simp only [S, mem_ofPred_eq, mem_Iic, Prod.Lex.le_iff, ofLex_toLex, nonpos_iff_eq_zero,
    Subtype.ext_iff]
  rfl

/-- For irrational `p ∈ (0, 1)`, the cut `K p` is clopen. -/
theorem isClopen_K {p : ℝ} (hp : Irrational p) (hp0 : 0 < p) (hp1 : p < 1) : IsClopen (K p) := by
  rw [← isQuotientMap_mk.isClopen_preimage, K, preimage_image_mk (S_saturated hp),
    S_eq_Iic hp0.le hp1.le]
  exact isClopen_Iic_of_covBy (pt_zero_covBy_pt_one _)

/-- A nonzero point of `[0, 1]` is positive. -/
theorem coe_pos_of_ne {t : unitInterval} (h0 : t ≠ 0) : 0 < (t : ℝ) :=
  lt_of_le_of_ne t.property.1 fun h ↦ h0 (Subtype.ext h.symm)

/-- A point of `[0, 1]` other than `1` is less than `1`. -/
theorem coe_lt_one_of_ne {t : unitInterval} (h1 : t ≠ 1) : (t : ℝ) < 1 :=
  lt_of_le_of_ne t.property.2 fun h ↦ h1 (Subtype.ext h)

/-- Over an interior point `t`, the classes of `(t, 0)` and `(t, 1)` are split by a clopen set. -/
theorem exists_isClopen_pt {t : unitInterval} (h0 : t ≠ 0) (h1 : t ≠ 1) :
    ∃ U : Set Space, IsClopen U ∧ mk (pt t 0) ∈ U ∧ mk (pt t 1) ∉ U := by
  by_cases ht : Irrational (t : ℝ)
  · refine ⟨K t, isClopen_K ht (coe_pos_of_ne h0) (coe_lt_one_of_ne h1),
      mem_image_of_mem _ (Or.inr ⟨rfl, rfl⟩), ?_⟩
    rw [K, mk_mem_image_mk (S_saturated ht)]
    rintro (h | ⟨-, h⟩)
    · exact lt_irrefl _ h
    · exact absurd h (by simp)
  · refine ⟨{mk (pt t 1)}ᶜ, ⟨?_, ?_⟩, (mk_pt_zero_ne_mk_pt_one h0 h1), fun h ↦ h rfl⟩
    · exact (isOpen_singleton_mk_of_mem (pt_mem_isoSet h0 h1 ht)).isClosed_compl
    · exact isClosed_singleton.isOpen_compl

/-- `Space` is totally separated: distinct points are split by a cut `K p` or an isolated
point. -/
instance Space.instTotallySeparatedSpace : TotallySeparatedSpace Space := by
  refine totallySeparatedSpace_iff_exists_isClopen.2 fun x y hxy ↦ ?_
  obtain ⟨z, rfl⟩ := surjective_mk x
  obtain ⟨w, rfl⟩ := surjective_mk y
  have cut : ∀ z w : Base, proj (mk z) < proj (mk w) →
      ∃ U : Set Space, IsClopen U ∧ mk z ∈ U ∧ mk w ∉ U := by
    intro z w h
    obtain ⟨p, hp, hzp, hpw⟩ := exists_irrational_btwn h
    refine ⟨K p, isClopen_K hp ((ofLex z).1.property.1.trans_lt hzp)
      (hpw.trans_le (ofLex w).1.property.2),
      mem_image_of_mem _ (Or.inl hzp), fun hw ↦ (proj_le_of_mem_K hw).not_gt hpw⟩
  rcases lt_trichotomy (proj (mk z)) (proj (mk w)) with h | h | h
  · exact cut z w h
  · have hf : (ofLex w).1 = (ofLex z).1 := Subtype.ext h.symm
    by_cases he : (ofLex z).1 = 0 ∨ (ofLex z).1 = 1
    · refine absurd ?_ hxy
      rcases mk_eq_or z with hz | hz <;> rcases mk_eq_or w with hw | hw <;>
        rw [hz, hw, hf] <;> exact mk_pt_of_end he _ _
    obtain ⟨h0, h1⟩ := not_or.1 he
    obtain ⟨U, hU, h0U, h1U⟩ := exists_isClopen_pt h0 h1
    rcases mk_eq_or z with hz | hz <;> rcases mk_eq_or w with hw | hw <;> rw [hz, hw, hf] <;>
      rw [hz, hw, hf] at hxy
    · exact absurd rfl hxy
    · exact ⟨U, hU, h0U, h1U⟩
    · exact ⟨Uᶜ, hU.compl, h1U, fun h ↦ h h0U⟩
    · exact absurd rfl hxy
  · obtain ⟨U, hU, hwU, hzU⟩ := cut w z h
    exact ⟨Uᶜ, hU.compl, hzU, fun h ↦ h hwU⟩

/-- `Space` is Hausdorff. -/
instance Space.instT2Space : T2Space Space := inferInstance

/-- `Space` is totally disconnected. -/
instance Space.instTotallyDisconnectedSpace : TotallyDisconnectedSpace Space := inferInstance

/-! ### Separability -/

/-- `(q, 1)` lies in `IsoSet` for rational `q ∈ (0, 1)`. -/
theorem pt_rat_mem_isoSet {q : ℚ} (h0 : 0 < (q : ℝ)) (h1 : (q : ℝ) < 1) :
    pt ⟨q, h0.le, h1.le⟩ 1 ∈ IsoSet :=
  pt_mem_isoSet (fun h ↦ h0.ne' (congrArg Subtype.val h)) (fun h ↦ h1.ne (congrArg Subtype.val h))
    (Rat.not_irrational q)

/-- For `t > 0`, the class of `(t, 0)` is a limit of isolated points. -/
theorem mk_pt_zero_mem_closure {t : unitInterval} (ht : 0 < (t : ℝ)) :
    mk (pt t 0) ∈ closure Yᶜ := by
  rw [mem_closure_iff]
  intro o ho hx
  have hV : IsOpen (mk ⁻¹' o) := ho.preimage continuous_mk
  obtain ⟨l, hl, hlV⟩ := exists_Ioc_subset_of_mem_nhds (hV.mem_nhds hx)
    ⟨pt 0 0, Prod.Lex.toLex_lt_toLex.2 (Or.inl (show (0 : ℝ) < t from ht))⟩
  have hs : ((ofLex l).1 : ℝ) < t := by
    rcases Prod.Lex.lt_iff.1 hl with h | ⟨-, h⟩
    · exact h
    · exact absurd h (by simp)
  obtain ⟨q, hsq, hqt⟩ := exists_rat_btwn hs
  have hq0 : 0 < (q : ℝ) := (ofLex l).1.property.1.trans_lt hsq
  have hq1 : (q : ℝ) < 1 := hqt.trans_le t.property.2
  refine ⟨mk (pt ⟨q, hq0.le, hq1.le⟩ 1), hlV ⟨?_, ?_⟩, ?_⟩
  · exact Prod.Lex.lt_iff.2 (Or.inl hsq)
  · exact Prod.Lex.le_iff.2 (Or.inl hqt)
  · rw [compl_Y]; exact mem_image_of_mem _ (pt_rat_mem_isoSet hq0 hq1)

/-- For `t < 1`, the class of `(t, 2)` is a limit of isolated points. -/
theorem mk_pt_two_mem_closure {t : unitInterval} (ht : (t : ℝ) < 1) :
    mk (pt t 2) ∈ closure Yᶜ := by
  rw [mem_closure_iff]
  intro o ho hx
  have hV : IsOpen (mk ⁻¹' o) := ho.preimage continuous_mk
  obtain ⟨u, hu, huV⟩ := exists_Ico_subset_of_mem_nhds (hV.mem_nhds hx)
    ⟨pt 1 0, Prod.Lex.toLex_lt_toLex.2 (Or.inl (show (t : ℝ) < 1 from ht))⟩
  have hs : (t : ℝ) < (ofLex u).1 := by
    rcases Prod.Lex.lt_iff.1 hu with h | ⟨-, h⟩
    · exact h
    · exact absurd h (by simp only [ofLex_toLex]; omega)
  obtain ⟨q, htq, hqs⟩ := exists_rat_btwn hs
  have hq0 : 0 < (q : ℝ) := t.property.1.trans_lt htq
  have hq1 : (q : ℝ) < 1 := hqs.trans_le (ofLex u).1.property.2
  refine ⟨mk (pt ⟨q, hq0.le, hq1.le⟩ 1), huV ⟨?_, ?_⟩, ?_⟩
  · exact Prod.Lex.le_iff.2 (Or.inl htq)
  · exact Prod.Lex.lt_iff.2 (Or.inl hqs)
  · rw [compl_Y]; exact mem_image_of_mem _ (pt_rat_mem_isoSet hq0 hq1)

/-- The isolated points are dense. -/
theorem dense_compl_Y : Dense Yᶜ := by
  have hA : ∀ t : unitInterval, mk (pt t 0) ∈ closure Yᶜ := by
    intro t
    by_cases ht : t = 0
    · rw [mk_pt_of_end (Or.inl ht) 0 2]
      exact mk_pt_two_mem_closure (by simp [ht])
    · exact mk_pt_zero_mem_closure (coe_pos_of_ne ht)
  intro x
  obtain ⟨z, rfl⟩ := surjective_mk x
  rcases mk_eq_or z with hz | hz <;> rw [hz]
  · exact hA _
  by_cases he : (ofLex z).1 = 0 ∨ (ofLex z).1 = 1
  · rw [mk_pt_of_end he 1 0]; exact hA _
  obtain ⟨h0, h1⟩ := not_or.1 he
  by_cases ht : Irrational ((ofLex z).1 : ℝ)
  · rw [mk_pt_one_eq_mk_pt_two ht]; exact mk_pt_two_mem_closure (coe_lt_one_of_ne h1)
  · exact subset_closure (by rw [compl_Y]; exact mem_image_of_mem _ (pt_mem_isoSet h0 h1 ht))

/-- `Space` is separable: its countably many isolated points are dense. -/
instance Space.instSeparableSpace : SeparableSpace Space :=
  ⟨⟨Yᶜ, countable_compl_Y, dense_compl_Y⟩⟩

/-! ### The data of the non-orderability argument -/

/-- The point of `Y` over the same first coordinate: the class of `(proj x, 0)`. -/
noncomputable def γ : Space → Space :=
  Quotient.lift (fun z : Base ↦ mk (pt (ofLex z).1 0)) fun _ _ h ↦ by
    simp only [fst_eq_of_code_eq h]

/-- `γ` on the class of `z`. -/
@[simp] theorem γ_mk (z : Base) : γ (mk z) = mk (pt (ofLex z).1 0) := rfl

/-- A point outside `Y` is the class of a point of `IsoSet`. -/
theorem exists_mk_of_not_mem_Y {x : Space} (hx : x ∉ Y) : ∃ z ∈ IsoSet, mk z = x := by
  exact (not_not.1 hx : x ∈ mk '' IsoSet)

/-- The Nikiel–Purisch–Treybig space carries the data of the non-orderability argument. -/
noncomputable def nptData : NptData Space where
  Y := Y
  isClosed_Y := isClosed_Y
  isOpen_singleton _ hx := isOpen_singleton_of_not_mem_Y hx
  countable_compl := countable_compl_Y
  proj := proj
  K := K
  isClopen_K _ hp hp0 hp1 := isClopen_K hp hp0 hp1
  mem_K_of_lt p _ _ _ y _ hy := by
    obtain ⟨w, rfl⟩ := surjective_mk y
    exact mem_image_of_mem _ (Or.inl hy)
  not_mem_K_of_gt _ _ _ _ _ _ hy hK := (proj_le_of_mem_K hK).not_gt hy
  mem_K_iff p hp _ _ x hx := by
    obtain ⟨z, hz, rfl⟩ := exists_mk_of_not_mem_Y hx
    refine ⟨fun hK ↦ (proj_le_of_mem_K hK).lt_of_ne fun h ↦ hz.2.1 ?_,
      fun h ↦ mem_image_of_mem _ (Or.inl h)⟩
    rw [← proj_mk, h]; exact hp
  injOn_proj := by
    intro x hx y hy h
    obtain ⟨z, hz, rfl⟩ := exists_mk_of_not_mem_Y hx
    obtain ⟨w, hw, rfl⟩ := exists_mk_of_not_mem_Y hy
    have : z = w := ofLex.injective (Prod.ext (Subtype.ext h) (hz.1.trans hw.1.symm))
    rw [this]
  proj_compl_rat x hx := by
    obtain ⟨z, hz, rfl⟩ := exists_mk_of_not_mem_Y hx
    obtain ⟨q, hq⟩ := not_not.1 hz.2.1
    exact ⟨q, hq.symm⟩
  exists_compl q hq0 hq1 :=
    ⟨mk (pt ⟨q, hq0.le, hq1.le⟩ 1), fun h ↦ h (mem_image_of_mem _ (pt_rat_mem_isoSet hq0 hq1)),
      rfl⟩
  γ := γ
  γ_mem x _ := by
    obtain ⟨z, rfl⟩ := surjective_mk x
    exact mk_pt_zero_mem_Y _
  proj_γ x _ := by
    obtain ⟨z, rfl⟩ := surjective_mk x
    rfl
  eq_γ x hx y hy h := by
    obtain ⟨z, hz, rfl⟩ := exists_mk_of_not_mem_Y hx
    obtain ⟨w, rfl⟩ := surjective_mk y
    have hf : (ofLex w).1 = (ofLex z).1 := Subtype.ext h
    rw [γ_mk, ← hf]
    rcases mk_eq_or w with hw | hw
    · exact hw
    · rw [hw, mk_mem_Y, hf] at hy
      exact absurd (pt_mem_isoSet hz.2.2.1 hz.2.2.2 hz.2.1) hy
  two_points := ⟨mk (pt 0 0), mk_pt_zero_mem_Y 0, mk (pt 1 0), mk_pt_zero_mem_Y 1, fun h ↦ by
    simpa using congrArg proj h⟩

end TopologyByExample.NikielPurischTreybig

end
end _Consolidated_016

-- Source: TbeOp2446/Subgroup.lean
section _Consolidated_017

/-!
# The characterized subgroup as a complete normed group

For `u : ℕ → ℤ` let `H = {x | u n • x → 0}` in `UnitAddCircle`. Put `c 0 = 1` and
`c (n + 1) = u n`. The map `x ↦ (c k • x)_k` identifies `H` with the subgroup `S` of the
bounded sequences `ℕ →ᵇ UnitAddCircle` consisting of the sequences `f` with `f k = c k • f 0`
for all `k` and `f k → 0`; on `S` the sup norm is `N(x) = max(‖x‖, sup_n ‖u n • x‖)`. The
subgroup `S` is closed, hence complete, hence a Baire space. We prove:

* if `S` is uncountable then it has nonzero elements of arbitrarily small norm (the sets of
  elements whose coordinates are below `ρ / 3` from the index `m` on are countable, since
  their first `m` coordinates are separated in a compact space);
* if `H` is a countable union of closed subsets `F m` of the circle, then for some `m`, some
  `p ∈ S` and some `r > 0`, every `g ∈ S` with `‖g‖ < r` has `p 0 + g 0 ∈ F m` (Baire).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology BoundedContinuousFunction

namespace TopologyByExample.CharacterizedFSigma

/-- If `‖f‖` exceeds `c ≥ 0` for a bounded continuous function `f`, then some value of `f` has
norm above `c`. -/
theorem exists_lt_norm_apply {α β : Type*} [TopologicalSpace α] [SeminormedAddCommGroup β]
    {f : α →ᵇ β} {c : ℝ} (hc : 0 ≤ c) (h : c < ‖f‖) : ∃ a, c < ‖f a‖ := by
  by_contra! h'
  exact lt_irrefl _ (h.trans_le ((norm_le hc).2 h'))

/-- The coefficients `1, u 0, u 1, …`. -/
def coef (u : ℕ → ℤ) : ℕ → ℤ
  | 0 => 1
  | n + 1 => u n

/-- The characterized subgroup `{x | u n • x → 0}` of the additive unit circle, as a set. -/
def charSet (u : ℕ → ℤ) : Set UnitAddCircle :=
  {x | Tendsto (fun n => u n • x) atTop (𝓝 0)}

/-- The bounded sequences in the circle tending to `0` form a closed set. -/
theorem isClosed_setOf_tendsto_zero :
    IsClosed {f : ℕ →ᵇ UnitAddCircle | Tendsto (⇑f) atTop (𝓝 0)} := by
  refine isClosed_of_closure_subset fun f hf => ?_
  refine Metric.tendsto_atTop.2 fun ε hε => ?_
  obtain ⟨g, hg, hfg⟩ := Metric.mem_closure_iff.1 hf (ε / 2) (half_pos hε)
  obtain ⟨N, hN⟩ := Metric.tendsto_atTop.1 (show Tendsto (⇑g) atTop (𝓝 0) from hg) (ε / 2)
    (half_pos hε)
  refine ⟨N, fun n hn => ?_⟩
  calc dist (f n) 0 ≤ dist (f n) (g n) + dist (g n) 0 := dist_triangle _ _ _
    _ < ε / 2 + ε / 2 := add_lt_add_of_le_of_lt ((dist_coe_le_dist n).trans hfg.le) (hN n hn)
    _ = ε := add_halves ε

/-- The subgroup `S` of bounded sequences `f` with `f k = coef u k • f 0` and `f k → 0`. -/
def seqSubgroup (u : ℕ → ℤ) : AddSubgroup (ℕ →ᵇ UnitAddCircle) where
  carrier := {f | (∀ k, f k = coef u k • f 0) ∧ Tendsto (⇑f) atTop (𝓝 0)}
  zero_mem' := ⟨fun k => by simp, tendsto_const_nhds⟩
  add_mem' := fun {f g} hf hg => by
    refine ⟨fun k => ?_, ?_⟩
    · rw [FunLike.coe_add, Pi.add_apply, Pi.add_apply, hf.1 k, hg.1 k, smul_add]
    · change Tendsto (fun n => (f + g) n) atTop (𝓝 0)
      simpa using hf.2.add hg.2
  neg_mem' := fun {f} hf => by
    refine ⟨fun k => ?_, ?_⟩
    · rw [FunLike.coe_neg, Pi.neg_apply, Pi.neg_apply, hf.1 k, smul_neg]
    · change Tendsto (fun n => (-f) n) atTop (𝓝 0)
      simpa using hf.2.neg

/-- Membership in `S`. -/
theorem mem_seqSubgroup {u : ℕ → ℤ} {f : ℕ →ᵇ UnitAddCircle} :
    f ∈ seqSubgroup u ↔ (∀ k, f k = coef u k • f 0) ∧ Tendsto (⇑f) atTop (𝓝 0) :=
  Iff.rfl

/-- The subgroup `S` is closed. -/
theorem isClosed_seqSubgroup (u : ℕ → ℤ) :
    IsClosed (seqSubgroup u : Set (ℕ →ᵇ UnitAddCircle)) := by
  have h : (seqSubgroup u : Set (ℕ →ᵇ UnitAddCircle)) =
      (⋂ k, {f : ℕ →ᵇ UnitAddCircle | f k = coef u k • f 0}) ∩ {f | Tendsto (⇑f) atTop (𝓝 0)} := by
    ext f; simp [mem_seqSubgroup]
  rw [h]
  exact (isClosed_iInter fun k => isClosed_eq (continuous_eval_const k)
    ((continuous_zsmul (coef u k)).comp (continuous_eval_const 0))).inter
    isClosed_setOf_tendsto_zero

/-- The sequence of multiples `(coef u k • x)_k` as a bounded sequence. -/
noncomputable def emb (u : ℕ → ℤ) (x : UnitAddCircle) : ℕ →ᵇ UnitAddCircle :=
  mkOfDiscrete (fun k => coef u k • x) 1 fun a b => by
    have ha := AddCircle.norm_le_half_period (p := (1 : ℝ)) (x := coef u a • x) one_ne_zero
    have hb := AddCircle.norm_le_half_period (p := (1 : ℝ)) (x := coef u b • x) one_ne_zero
    rw [dist_eq_norm]
    refine (norm_sub_le _ _).trans ?_
    norm_num at ha hb
    linarith

/-- The coordinates of `emb u x`. -/
@[simp]
theorem emb_apply (u : ℕ → ℤ) (x : UnitAddCircle) (k : ℕ) : emb u x k = coef u k • x :=
  rfl

/-- A point of the characterized subgroup gives an element of `S`. -/
theorem emb_mem {u : ℕ → ℤ} {x : UnitAddCircle} (hx : x ∈ charSet u) :
    emb u x ∈ seqSubgroup u :=
  ⟨fun k => by simp [coef], (tendsto_add_atTop_iff_nat 1).1 hx⟩

/-- The base coordinate of an element of `S` lies in the characterized subgroup. -/
theorem apply_zero_mem {u : ℕ → ℤ} {f : ℕ →ᵇ UnitAddCircle} (hf : f ∈ seqSubgroup u) :
    f 0 ∈ charSet u := by
  have h := (tendsto_add_atTop_iff_nat 1).2 hf.2
  refine h.congr fun n => ?_
  exact hf.1 (n + 1)

/-- The characterized subgroup is the image of `S` under the base coordinate. -/
theorem charSet_subset_image (u : ℕ → ℤ) :
    charSet u ⊆ (fun f : ℕ →ᵇ UnitAddCircle => f 0) '' (seqSubgroup u : Set _) :=
  fun x hx => ⟨emb u x, emb_mem hx, by simp [coef]⟩

/-- If `S` is uncountable, it has nonzero elements of arbitrarily small norm. -/
theorem exists_small_ne_zero {u : ℕ → ℤ}
    (hS : ¬ (seqSubgroup u : Set (ℕ →ᵇ UnitAddCircle)).Countable) {ρ : ℝ} (hρ : 0 < ρ) :
    ∃ z ∈ seqSubgroup u, z ≠ 0 ∧ ‖z‖ < ρ := by
  by_contra! h
  apply hS
  have hcov : (seqSubgroup u : Set (ℕ →ᵇ UnitAddCircle)) ⊆
      ⋃ m : ℕ, {f | f ∈ seqSubgroup u ∧ ∀ k, m ≤ k → ‖f k‖ < ρ / 3} := by
    intro f hf
    obtain ⟨m, hm⟩ := Metric.tendsto_atTop.1 (mem_seqSubgroup.1 hf).2 (ρ / 3) (by positivity)
    exact mem_iUnion.2 ⟨m, hf, fun k hk => by simpa using hm k hk⟩
  refine (countable_iUnion fun m => ?_).mono hcov
  let φ : (ℕ →ᵇ UnitAddCircle) → (Fin m → UnitAddCircle) := fun f i => f i
  refine Set.PairwiseDisjoint.countable_of_isOpen (s := fun f => Metric.ball (φ f) (ρ / 3)) ?_
    (fun _ _ => Metric.isOpen_ball) (fun f _ => ⟨φ f, Metric.mem_ball_self (by positivity)⟩)
  intro f hf g hg hfg
  apply Metric.ball_disjoint_ball
  have hρfg := h (f - g) (sub_mem hf.1 hg.1) (sub_ne_zero.2 hfg)
  obtain ⟨k, hk⟩ := exists_lt_norm_apply (f := f - g) (c := 2 * ρ / 3) (by positivity)
    (by linarith)
  rw [FunLike.coe_sub, Pi.sub_apply] at hk
  have hkm : k < m := by
    by_contra! hkm
    have := norm_sub_le (f k) (g k)
    have := hf.2 k hkm
    have := hg.2 k hkm
    linarith
  calc ρ / 3 + ρ / 3 ≤ ‖f k - g k‖ := by linarith
    _ = dist (φ f ⟨k, hkm⟩) (φ g ⟨k, hkm⟩) := by simp [φ, dist_eq_norm]
    _ ≤ dist (φ f) (φ g) := dist_le_pi_dist _ _ _

/-- Baire step: if the characterized subgroup is a countable union of closed sets `F m`, then
for some `m`, `p ∈ S` and `r > 0`, every `g ∈ S` of norm `< r` has `p 0 + g 0 ∈ F m`. -/
theorem exists_ball_subset {u : ℕ → ℤ} {F : ℕ → Set UnitAddCircle} (hF : ∀ m, IsClosed (F m))
    (hH : charSet u = ⋃ m, F m) :
    ∃ m, ∃ p ∈ seqSubgroup u, ∃ r > 0, ∀ g ∈ seqSubgroup u, ‖g‖ < r → p 0 + g 0 ∈ F m := by
  have : CompleteSpace (seqSubgroup u) := (isClosed_seqSubgroup u).completeSpace_coe
  let G : ℕ → Set (seqSubgroup u) := fun m => {f | (f : ℕ →ᵇ UnitAddCircle) 0 ∈ F m}
  have hG : ∀ m, IsClosed (G m) := fun m =>
    (hF m).preimage ((continuous_eval_const 0).comp continuous_subtypeVal)
  have hU : ⋃ m, G m = univ := by
    refine eq_univ_of_forall fun f => ?_
    have : (f : ℕ →ᵇ UnitAddCircle) 0 ∈ ⋃ m, F m := hH ▸ apply_zero_mem f.property
    simpa [G] using this
  obtain ⟨m, p, hp⟩ := nonempty_interior_of_iUnion_of_closed hG hU
  obtain ⟨r, hr, hball⟩ := Metric.isOpen_iff.1 isOpen_interior p hp
  refine ⟨m, p, p.property, r, hr, fun g hg hgr => ?_⟩
  have hmem : (⟨p + g, add_mem p.property hg⟩ : seqSubgroup u) ∈ G m := by
    refine interior_subset (hball ?_)
    rw [Metric.mem_ball, Subtype.dist_eq]
    simpa [dist_eq_norm] using hgr
  simpa [G] using hmem

end TopologyByExample.CharacterizedFSigma

end
end _Consolidated_017

-- Source: TbeOp2456/NoRetraction.lean
section _Consolidated_018

/-!
# The coordinate circles cannot retract continuously from the torus

Lifting a putative retraction to the parameter square separates opposite faces
in each lifted coordinate. Brouwer's theorem forces a point above the middle
of the square, away from both coordinate circles.

The proofs in this file were written by an AI model (OpenAI's Codex, GPT-6.2 Astra) and checked
by Claude agents and by Lean.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

public section

open Set Function Topology TopologyByExample.PolishSpaces
open scoped unitInterval

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2456

private abbrev wrap (t : I) : C₁ := ((t : ℝ) : C₁)

private theorem continuous_wrap : Continuous wrap :=
  (AddCircle.continuous_mk' 1).comp continuous_subtypeVal

private theorem wrap_zero : wrap 0 = 0 := rfl
private theorem wrap_one : wrap 1 = 0 := AddCircle.coe_period 1

private theorem liftCoordinate (f : C₁ × C₁ → C₁) (hf : Continuous f)
    (h₀ : ∀ y, f (0, y) = 0) (h₁ : ∀ x, f (x, 0) = x) :
    ∃ u : C(I × I, ℝ), (∀ s t, (u (s, t) : C₁) = f (wrap s, wrap t)) ∧
      (∀ t, u (0, t) = 0) ∧ ∀ t, u (1, t) = 1 := by
  let H : C(I × I, C₁) := ⟨fun p ↦ f (wrap p.1, wrap p.2),
    hf.comp ((continuous_wrap.comp continuous_fst).prodMk (continuous_wrap.comp continuous_snd))⟩
  let z : C(I, ℝ) := ContinuousMap.const _ 0
  let cov := AddCircle.isCoveringMap_coe (1 : ℝ)
  have hz (t : I) : H (0, t) = (z t : C₁) := h₀ _
  let u := cov.liftHomotopy H z hz
  have hu (s t : I) : (u (s, t) : C₁) = f (wrap s, wrap t) :=
    congrFun (cov.liftHomotopy_lifts H z hz) (s, t)
  have hleft (t : I) : u (0, t) = 0 := cov.liftHomotopy_zero H z hz t
  have hbot : (fun s : I ↦ u (s, 0)) = fun s : I ↦ (s : ℝ) := by
    apply cov.eq_of_comp_eq (u.continuous.comp (continuous_id.prodMk continuous_const))
      continuous_subtypeVal _ 0 (hleft 0)
    exact funext fun t ↦ (hu t 0).trans (h₁ _)
  have hright : (fun t : I ↦ u (1, t)) = fun _ ↦ (1 : ℝ) := by
    apply cov.eq_of_comp_eq (u.continuous.comp (continuous_const.prodMk continuous_id))
      continuous_const _ 0 (congrFun hbot 1)
    exact funext fun t ↦ (hu 1 t).trans (by rw [wrap_one, h₀]; exact wrap_one.symm)
  exact ⟨u, hu, hleft, congrFun hright⟩

private theorem fixed_clamp (x : I) (g : ℝ) (hx : x = 0 → g = 0) (hy : x = 1 → g = 1)
    (h : projIcc 0 1 zero_le_one ((x : ℝ) + (1 / 2 - g)) = x) : g = 1 / 2 := by
  have H := congrArg Subtype.val h
  rw [coe_projIcc] at H
  have h₀ := x.property.1
  have h₁ := x.property.2
  by_cases hz : (x : ℝ) = 0
  · have := hx (Subtype.ext hz)
    rw [hz, this] at H
    norm_num at H
  by_cases ho : (x : ℝ) = 1
  · have := hy (Subtype.ext ho)
    rw [ho, this] at H
    norm_num at H
  rcases le_total (1 : ℝ) ((x : ℝ) + (1 / 2 - g)) with hl | hl
  · rw [min_eq_left hl, max_eq_right zero_le_one] at H
    exact (ho H.symm).elim
  rw [min_eq_right hl] at H
  rcases le_total (0 : ℝ) ((x : ℝ) + (1 / 2 - g)) with hm | hm
  · rw [max_eq_right hm] at H
    linarith
  · rw [max_eq_left hm] at H
    exact (hz H.symm).elim

/-- A continuous map from the torus to its figure eight cannot fix both coordinate circles. -/
theorem noRetraction (r : C₁ × C₁ → W) (hr : Continuous r)
    (hfix : ∀ p : W, r p.val = p) : False := by
  let f (p : C₁ × C₁) := (r p).val.1
  let g (p : C₁ × C₁) := (r p.swap).val.2
  have he (x : C₁ × C₁) (hx : x.1 = 0 ∨ x.2 = 0) : (r x).val = x :=
    congrArg Subtype.val (hfix ⟨x, hx⟩)
  obtain ⟨u, hu, hu₀, hu₁⟩ := liftCoordinate f
    (continuous_fst.comp (continuous_subtypeVal.comp hr))
    (fun y ↦ congrArg Prod.fst (he (0,y) (Or.inl rfl)))
    (fun x ↦ congrArg Prod.fst (he (x,0) (Or.inr rfl)))
  obtain ⟨v, hv, hv₀, hv₁⟩ := liftCoordinate g
    (continuous_snd.comp (continuous_subtypeVal.comp (hr.comp continuous_swap)))
    (fun y ↦ congrArg Prod.snd (he (y,0) (Or.inr rfl)))
    (fun x ↦ congrArg Prod.snd (he (0,x) (Or.inl rfl)))
  let G (x : Fin 2 → I) : Fin 2 → ℝ := ![u (x 0, x 1), v (x 1, x 0)]
  have hc (i : Fin 2) : Continuous (fun x ↦ G x i) := by
    fin_cases i
    · exact u.continuous.comp ((continuous_apply 0).prodMk (continuous_apply 1))
    · exact v.continuous.comp ((continuous_apply 1).prodMk (continuous_apply 0))
  let T (x : Fin 2 → I) (i : Fin 2) := projIcc 0 1 zero_le_one ((x i : ℝ) + (1 / 2 - G x i))
  have hT : Continuous T := continuous_pi fun i ↦ continuous_projIcc.comp
    ((continuous_subtypeVal.comp (continuous_apply i)).add (continuous_const.sub (hc i)))
  obtain ⟨x, hx⟩ := (fixedPointProperty_fin_unitInterval 2).out T hT
  have hU := fixed_clamp (x 0) (u (x 0, x 1))
    (fun h ↦ h ▸ hu₀ _) (fun h ↦ h ▸ hu₁ _) (congrFun hx 0)
  have hV := fixed_clamp (x 1) (v (x 1, x 0))
    (fun h ↦ h ▸ hv₀ _) (fun h ↦ h ▸ hv₁ _) (congrFun hx 1)
  have hn : (((1 / 2 : ℝ) : C₁)) ≠ 0 := fun H ↦ by
    have := (AddCircle.coe_eq_zero_iff_of_mem_Ico (p := (1 : ℝ)) (by norm_num)).mp H
    norm_num at this
  rcases (r (wrap (x 0), wrap (x 1))).property with H | H
  · exact hn (hU ▸ (hu (x 0) (x 1)).trans H)
  · exact hn (hV ▸ (hv (x 1) (x 0)).trans H)

end TopologyByExample.OpenProblems.Solutions.TbeOp2456

end
end _Consolidated_018

-- Source: TbeOp2578/Main.lean
section _Consolidated_019

/-!
# `[0, 1]^{ω₁}` does not have the complete invariance property

A space has the *complete invariance property* if every nonempty closed subset is the set of
fixed points of some continuous self-map. Koszmider proved that no uncountable power of `[0, 1]`
(more generally, no uncountable product of nontrivial compact convex subsets of normed spaces)
has it. This file proves the case `[0, 1]^{ω₁}` (`not_completeInvariance_omegaOne`).

The argument, for the cube indexed by `J = ω₁ ⊕ ω₁` and the closed set `splitSet`:
suppose `f` is continuous with fixed-point set `splitSet`. Each coordinate of `f` depends on
countably many coordinates (`exists_countable_dependsOn`), so there is a countable ordinal `δ`
with a cofinal sequence such that the set `B` of coordinates of rank below `δ` is closed under
these dependences (`exists_closed_rank`); then the coordinates of `f` in `B` depend only on the
coordinates in `B`. For `z` in the cube let `H z y` agree with `z` on `B` and with
`f` evaluated at (`z` on `B`, `y` off `B`) off `B`. If `x` is a fixed point of `f`, every fixed
point of `H x` is a fixed point of `f` agreeing with `x` on `B` (Koszmider's Lemma 8). Applied to
the approximating points `approx δ m` and to the constant point `1`, this puts us in the situation
of the perturbation lemma `false_of_perturbation`, a contradiction. A bijection `ω₁ ≃ ω₁ ⊕ ω₁`
transfers the result to the cube indexed by `ω₁`.

Reference: P. Koszmider, *On the complete invariance property in some uncountable products*,
Canad. Math. Bull. 35 (1992), 221–229, Theorems 12, 13 and 16 (read in full). The overall plan
(countable dependence, a closure ordinal, Lemma 8, and a contradiction with the fixed-point
property of the cube) is Koszmider's; the explicit splitting set, the single closure ordinal in
place of a stationary set, keeping the uncountable complement of `B` (which makes Koszmider's
Lemma 10 unnecessary) and the merged perturbation lemma are the agents' own simplifications.
Nothing here is claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.CompleteInvariance

variable {ι : Type*}

/-- The point equal to `z` on `B` and to `y` off `B`. -/
noncomputable def glue (B : Set ι) (z y : ι → unitInterval) : ι → unitInterval :=
  open Classical in fun j ↦ if j ∈ B then z j else y j

/-- Gluing is jointly continuous. -/
theorem continuous_glue (B : Set ι) :
    Continuous fun p : (ι → unitInterval) × (ι → unitInterval) ↦ glue B p.1 p.2 := by
  classical
  refine continuous_pi fun j ↦ ?_
  by_cases hj : j ∈ B
  · simp only [glue, hj, ite_true]
    exact (continuous_apply j).comp continuous_fst
  · simp only [glue, hj, ite_false]
    exact (continuous_apply j).comp continuous_snd

/-- Gluing twice on the same set keeps only the first point on `B`. -/
theorem glue_glue (B : Set ι) (z w y : ι → unitInterval) :
    glue B (glue B z w) y = glue B z y := by
  classical
  funext j
  by_cases hj : j ∈ B <;> simp [glue, hj]

/-- **No continuous self-map of the cube `ω₁ ⊕ ω₁ → [0, 1]` has fixed-point set `splitSet`.** -/
theorem fixedSet_ne_splitSet
    (f : (OmegaOne ⊕ OmegaOne → unitInterval) → (OmegaOne ⊕ OmegaOne → unitInterval))
    (hf : Continuous f) : {x | f x = x} ≠ splitSet := by
  classical
  intro hfix
  have hF : ∀ x, x ∈ splitSet ↔ f x = x := fun x ↦ by rw [← hfix]; rfl
  choose A hAc hAdep using fun j ↦
    exists_countable_dependsOn (fun x ↦ f x j) ((continuous_apply j).comp hf)
  obtain ⟨δ, s, hs, hcl⟩ := exists_closed_rank A hAc
  have hδ : ∃ s, IsCof δ s := ⟨s, hs⟩
  set B : Set (OmegaOne ⊕ OmegaOne) := {j | rk j < δ} with hBdef
  have hB : ∀ x y, (∀ j ∈ B, x j = y j) → ∀ j ∈ B, f x j = f y j :=
    fun x y hxy j hj ↦ hAdep j fun k hk ↦ hxy k (hcl j hj k hk)
  let H : (OmegaOne ⊕ OmegaOne → unitInterval) → (OmegaOne ⊕ OmegaOne → unitInterval) →
      (OmegaOne ⊕ OmegaOne → unitInterval) := fun z y ↦ glue B z (f (glue B z y))
  have hHc : Continuous (Function.uncurry H) :=
    (continuous_glue B).comp (continuous_fst.prodMk (hf.comp (continuous_glue B)))
  -- Koszmider's Lemma 8.
  have hL8 : ∀ x ∈ splitSet, ∀ y, H x y = y → y ∈ splitSet ∧ ∀ j ∈ B, y j = x j := by
    intro x hx y hy
    have hyB : ∀ j ∈ B, y j = x j := fun j hj ↦ by
      have : glue B x (f (glue B x y)) j = y j := congrFun hy j
      simp only [glue, hj, ite_true] at this
      exact this.symm
    have hg : glue B x y = y := funext fun j ↦ by
      by_cases hj : j ∈ B
      · simp only [glue, hj, ite_true, hyB j hj]
      · simp only [glue, hj, ite_false]
    refine ⟨(hF y).2 (funext fun j ↦ ?_), hyB⟩
    by_cases hj : j ∈ B
    · rw [hB y x hyB j hj, (hF x).1 hx, hyB j hj]
    · have : glue B x (f (glue B x y)) j = y j := congrFun hy j
      rw [hg] at this
      simpa only [glue, hj, ite_false] using this
  let w : OmegaOne ⊕ OmegaOne → unitInterval := fun _ ↦ 1
  have hseqB : ∀ m, Sum.inr (seq δ m) ∈ B := fun m ↦ (seq_spec hδ).2.1 m
  -- Fixed points of `H` at a glued approximating point.
  have hZ : ∀ m y, H (glue B (approx δ m) w) y = y → y (Sum.inl δ) = par m := by
    intro m y hy
    have hy' : H (approx δ m) y = y := by simpa only [H, glue_glue] using hy
    obtain ⟨hyF, hyB⟩ := hL8 _ (approx_mem_splitSet δ m) y hy'
    refine splitSet_forced hyF hδ ?_
    rw [hyB _ (hseqB m), approx_inr_seq]
  -- The glued approximating points converge to `w`.
  have hlim : ∀ φ : ℕ → ℕ, Tendsto φ atTop atTop →
      Tendsto (fun k ↦ glue B (approx δ (φ k)) w) atTop (𝓝 w) := by
    intro φ hφ
    refine tendsto_pi_nhds.2 fun j ↦ ?_
    by_cases hj : j ∈ B
    · refine tendsto_const_nhds.congr' ?_
      filter_upwards [hφ.eventually (eventually_approx_eq_one hδ hj)] with k hk
      simp only [glue, hj, ite_true, hk, w]
    · simp only [glue, hj, ite_false]
      exact tendsto_const_nhds
  have hmul : Tendsto (fun k : ℕ ↦ 2 * k) atTop atTop :=
    tendsto_id.const_mul_atTop' (by norm_num)
  have hmul' : Tendsto (fun k : ℕ ↦ 2 * k + 1) atTop atTop :=
    tendsto_atTop_mono (fun k ↦ Nat.le_succ (2 * k)) hmul
  have := fixedPointProperty_pi_unitInterval (OmegaOne ⊕ OmegaOne)
  refine false_of_perturbation (Sum.inl δ) H hHc w
    (range fun k ↦ glue B (approx δ (2 * k)) w) (range fun k ↦ glue B (approx δ (2 * k + 1)) w)
    (mem_closure_of_tendsto (hlim _ hmul) (Eventually.of_forall fun k ↦ mem_range_self k))
    (mem_closure_of_tendsto (hlim _ hmul') (Eventually.of_forall fun k ↦ mem_range_self k))
    ?_ ?_ ?_
  · rintro _ ⟨k, rfl⟩ y hy
    rw [hZ _ y hy]
    simp [par]
  · rintro _ ⟨k, rfl⟩ y hy
    rw [hZ _ y hy]
    simp [par]
  · intro y hy
    exact (hL8 w one_mem_splitSet y hy).1.1 (Sum.inl δ)

/-- **Koszmider's theorem for `[0, 1]^{ω₁}`.** Some nonempty closed subset of the cube
`ω₁ → [0, 1]` is not the fixed-point set of any continuous self-map. -/
theorem not_completeInvariance_omegaOne :
    ¬ ∀ F : Set (OmegaOne → unitInterval), IsClosed F → F.Nonempty →
      ∃ f : (OmegaOne → unitInterval) → (OmegaOne → unitInterval),
        Continuous f ∧ {x | f x = x} = F := by
  intro hcip
  obtain ⟨e⟩ : Nonempty (OmegaOne ≃ OmegaOne ⊕ OmegaOne) := Cardinal.eq.1 (by
    rw [Cardinal.mk_sum, Cardinal.lift_id, Cardinal.add_eq_self (Cardinal.aleph0_le_mk _)])
  let φ : (OmegaOne ⊕ OmegaOne → unitInterval) → (OmegaOne → unitInterval) := fun x ↦ x ∘ e
  let ψ : (OmegaOne → unitInterval) → (OmegaOne ⊕ OmegaOne → unitInterval) :=
    fun y ↦ y ∘ e.symm
  have hψφ : ∀ x, ψ (φ x) = x := fun x ↦ funext fun j ↦ by simp [φ, ψ]
  have hφψ : ∀ y, φ (ψ y) = y := fun y ↦ funext fun i ↦ by simp [φ, ψ]
  have hφ : Continuous φ := continuous_pi fun i ↦ continuous_apply (e i)
  have hψ : Continuous ψ := continuous_pi fun j ↦ continuous_apply (e.symm j)
  obtain ⟨f, hf, hfix⟩ := hcip (ψ ⁻¹' splitSet) (isClosed_splitSet.preimage hψ)
    ⟨φ fun _ ↦ 1, by simpa only [mem_preimage, hψφ] using one_mem_splitSet⟩
  refine fixedSet_ne_splitSet (fun x ↦ ψ (f (φ x))) (hψ.comp (hf.comp hφ)) ?_
  ext x
  have : f (φ x) = φ x ↔ φ x ∈ ψ ⁻¹' splitSet := by rw [← hfix]; rfl
  simp only [mem_ofPred_eq, mem_preimage, hψφ] at this ⊢
  rw [← this]
  constructor
  · intro h
    rw [← hφψ (f (φ x)), h]
  · intro h
    rw [h, hψφ]

end TopologyByExample.CompleteInvariance

end
end _Consolidated_019

-- Source: TbeOp2849/BackForth.lean
section _Consolidated_020

/-!
# Back and forth for submeasures with the extension property

A finite partial bijection `P ⊆ ℕ × ℕ` is *good* for two submeasures `μ` and `ν` if it carries
`μ` to `ν`: `μ (fst '' s) = ν (snd '' s)` for every `s ⊆ P`. If `ν` has the one-point extension
property, every good `P` extends to a good partial bijection whose domain contains any given
point (the forth step). For a single submeasure with the extension property the back step is the
forth step for the inverse relation, and alternating the two steps turns any good `P` into a
permutation of `ℕ` preserving the submeasure and extending `P`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Finset

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2849

/-- `μ` is a submeasure on all finite subsets of `ℕ`. -/
def IsSubmeasure (μ : Finset ℕ → ℕ) : Prop :=
  μ ∅ = 0 ∧ (∀ A B, A ⊆ B → μ A ≤ μ B) ∧ (∀ A B, μ (A ∪ B) ≤ μ A + μ B)

/-- `ν` has the one-point extension property. -/
def HasExtension (ν : Finset ℕ → ℕ) : Prop :=
  ∀ a w, ExtOK ν a w → ∃ l ∉ a, ∀ B ⊆ a, ν (insert l B) = w B

theorem isSubmeasure_univSubmeasure : IsSubmeasure univSubmeasure :=
  ⟨univSubmeasure_empty, fun _ _ h => univSubmeasure_mono h, univSubmeasure_union⟩

theorem hasExtension_univSubmeasure : HasExtension univSubmeasure :=
  univSubmeasure_extension

/-- A finite partial bijection carrying `μ` to `ν`. -/
def Good (μ ν : Finset ℕ → ℕ) (P : Finset (ℕ × ℕ)) : Prop :=
  Set.InjOn Prod.fst (P : Set (ℕ × ℕ)) ∧ Set.InjOn Prod.snd (P : Set (ℕ × ℕ)) ∧
    ∀ s ⊆ P, μ (s.image Prod.fst) = ν (s.image Prod.snd)

/-- The points related by `P` to points of `C`. -/
def pull (P : Finset (ℕ × ℕ)) (C : Finset ℕ) : Finset ℕ :=
  (P.filter fun q => q.2 ∈ C).image Prod.fst

lemma pull_isSubmeasureOn {μ : Finset ℕ → ℕ} (hμ : IsSubmeasure μ) (P : Finset (ℕ × ℕ))
    (S : Finset ℕ) : IsSubmeasureOn S fun C => μ (pull P C) := by
  refine ⟨by simpa [pull] using hμ.1, fun A B hAB _ => hμ.2.1 _ _ ?_, fun A B _ _ => ?_⟩
  · exact image_subset_image (monotone_filter_right _ fun _ _ h => hAB h)
  · have : pull P (A ∪ B) = pull P A ∪ pull P B := by
      simp only [pull, ← image_union, ← filter_or, mem_union]
    simp only [this]
    exact hμ.2.2 _ _

lemma image_snd_filter {P s : Finset (ℕ × ℕ)} (hP : Set.InjOn Prod.snd (P : Set (ℕ × ℕ)))
    (hs : s ⊆ P) : P.filter (fun q => q.2 ∈ s.image Prod.snd) = s := by
  ext q
  simp only [mem_filter, mem_image]
  constructor
  · rintro ⟨hq, r, hr, he⟩
    rwa [hP (coe_subset.2 hs hr) hq he] at hr
  · exact fun hq => ⟨hs hq, q, hq, rfl⟩

lemma good_value {μ ν : Finset ℕ → ℕ} {P : Finset (ℕ × ℕ)} (h : Good μ ν P) {C : Finset ℕ}
    (hC : C ⊆ P.image Prod.snd) : ν C = μ (pull P C) := by
  have hs : (P.filter fun q => q.2 ∈ C) ⊆ P := filter_subset _ _
  rw [pull, h.2.2 _ hs]
  congr 1
  ext y
  simp only [mem_image, mem_filter]
  constructor
  · intro hy
    obtain ⟨q, hq, rfl⟩ := mem_image.1 (hC hy)
    exact ⟨q, ⟨hq, hy⟩, rfl⟩
  · rintro ⟨q, ⟨-, hq⟩, rfl⟩
    exact hq

/-- The forth step. -/
theorem good_forth {μ ν : Finset ℕ → ℕ} (hμ : IsSubmeasure μ) (hν : HasExtension ν)
    {P : Finset (ℕ × ℕ)} (h : Good μ ν P) {x : ℕ} (hx : x ∉ P.image Prod.fst) :
    ∃ y, Good μ ν (insert (x, y) P) := by
  set a := P.image Prod.snd
  set w : Finset ℕ → ℕ := fun B => μ (insert x (pull P B))
  have hext : ExtOK ν a w := by
    intro z hz
    refine (pull_isSubmeasureOn hμ (insert (x, z) P) _).congr fun C hC => ?_
    have hfree : ∀ q ∈ P, q.2 ≠ z := fun q hq he => hz (mem_image.2 ⟨q, hq, he⟩)
    simp only [extendBy]
    split_ifs with hzC
    · have h1 : pull (insert (x, z) P) C = insert x (pull P C) := by
        simp [pull, filter_insert, hzC, image_insert]
      have h2 : pull P C = pull P (C.erase z) := by
        simp only [pull]
        congr 1
        refine filter_congr fun q hq => ?_
        simp [hfree q hq]
      rw [h1, h2]
    · have h1 : pull (insert (x, z) P) C = pull P C := by
        simp [pull, filter_insert, hzC]
      rw [h1]
      refine (good_value h fun c hc => ?_).symm
      rcases mem_insert.1 (hC hc) with h' | h'
      · exact absurd (h' ▸ hc) hzC
      · exact h'
  obtain ⟨l, hl, hlw⟩ := hν a w hext
  refine ⟨l, ?_, ?_, fun s hs => ?_⟩
  · rw [coe_insert, Set.injOn_insert (fun hm => hx (mem_image.2 ⟨_, hm, rfl⟩))]
    refine ⟨h.1, fun hm => hx ?_⟩
    obtain ⟨q, hq, he⟩ := hm
    exact mem_image.2 ⟨q, hq, he⟩
  · rw [coe_insert, Set.injOn_insert (fun hm => hx (mem_image.2 ⟨_, hm, rfl⟩))]
    refine ⟨h.2.1, fun hm => hl ?_⟩
    obtain ⟨q, hq, he⟩ := hm
    exact mem_image.2 ⟨q, hq, he⟩
  · by_cases hxl : (x, l) ∈ s
    · set s' := s.erase (x, l)
      have hs' : s' ⊆ P := fun q hq => by
        obtain ⟨hne, hqs⟩ := mem_erase.1 hq
        rcases mem_insert.1 (hs hqs) with h' | h'
        · exact absurd h' hne
        · exact h'
      have hss : s = insert (x, l) s' := (insert_erase hxl).symm
      have hB : s'.image Prod.snd ⊆ a := image_subset_image hs'
      rw [hss, image_insert, image_insert, hlw _ hB]
      simp only [w, pull, image_snd_filter h.2.1 hs']
    · exact h.2.2 s ((subset_insert_iff_of_notMem hxl).1 hs)

lemma good_swap {μ ν : Finset ℕ → ℕ} {P : Finset (ℕ × ℕ)} (h : Good μ ν P) :
    Good ν μ (P.image Prod.swap) := by
  refine ⟨?_, ?_, fun s hs => ?_⟩
  · rintro _ hp _ hq he
    simp only [coe_image, Set.mem_image, mem_coe] at hp hq
    obtain ⟨p, hp, rfl⟩ := hp
    obtain ⟨q, hq, rfl⟩ := hq
    rw [h.2.1 hp hq he]
  · rintro _ hp _ hq he
    simp only [coe_image, Set.mem_image, mem_coe] at hp hq
    obtain ⟨p, hp, rfl⟩ := hp
    obtain ⟨q, hq, rfl⟩ := hq
    rw [h.1 hp hq he]
  · have hs' : s.image Prod.swap ⊆ P := by
      intro q hq
      obtain ⟨r, hr, rfl⟩ := mem_image.1 hq
      obtain ⟨p, hp, rfl⟩ := mem_image.1 (hs hr)
      simpa using hp
    have := h.2.2 _ hs'
    simp only [image_image] at this
    exact this.symm

/-- One back-and-forth step: put `k` into both the domain and the range. -/
theorem good_step {ρ : Finset ℕ → ℕ} (hρ : IsSubmeasure ρ) (hE : HasExtension ρ)
    {P : Finset (ℕ × ℕ)} (h : Good ρ ρ P) (k : ℕ) :
    ∃ Q, Good ρ ρ Q ∧ P ⊆ Q ∧ k ∈ Q.image Prod.fst ∧ k ∈ Q.image Prod.snd := by
  have forth : ∀ P, Good ρ ρ P → ∃ Q, Good ρ ρ Q ∧ P ⊆ Q ∧ k ∈ Q.image Prod.fst := by
    intro P h
    by_cases hk : k ∈ P.image Prod.fst
    · exact ⟨P, h, subset_rfl, hk⟩
    · obtain ⟨y, hy⟩ := good_forth hρ hE h hk
      exact ⟨_, hy, subset_insert _ _, mem_image.2 ⟨(k, y), mem_insert_self _ _, rfl⟩⟩
  obtain ⟨Q, hQ, hPQ, hkQ⟩ := forth P h
  obtain ⟨R, hR, hQR, hkR⟩ := forth _ (good_swap hQ)
  refine ⟨R.image Prod.swap, good_swap hR, ?_, ?_, ?_⟩
  · refine hPQ.trans ?_
    intro q hq
    exact mem_image.2 ⟨q.swap, hQR (mem_image.2 ⟨q, hq, rfl⟩), Prod.swap_swap q⟩
  · obtain ⟨q, hq, he⟩ := mem_image.1 hkQ
    refine mem_image.2 ⟨q, ?_, he⟩
    exact mem_image.2 ⟨q.swap, hQR (mem_image.2 ⟨q, hq, rfl⟩), Prod.swap_swap q⟩
  · obtain ⟨q, hq, he⟩ := mem_image.1 hkR
    exact mem_image.2 ⟨q.swap, mem_image.2 ⟨q, hq, rfl⟩, he⟩

/-- A submeasure with the extension property is ultrahomogeneous: every good finite partial
bijection extends to a permutation of `ℕ` preserving the submeasure. -/
theorem exists_perm_of_good {ρ : Finset ℕ → ℕ} (hρ : IsSubmeasure ρ) (hE : HasExtension ρ)
    {P₀ : Finset (ℕ × ℕ)} (h₀ : Good ρ ρ P₀) :
    ∃ σ : Equiv.Perm ℕ, (∀ F : Finset ℕ, ρ (F.image σ) = ρ F) ∧ ∀ q ∈ P₀, σ q.1 = q.2 := by
  classical
  let next : {P // Good ρ ρ P} → ℕ → {P // Good ρ ρ P} := fun P k =>
    ⟨Classical.choose (good_step hρ hE P.property k),
      (Classical.choose_spec (good_step hρ hE P.property k)).1⟩
  have hnext : ∀ P k, P.val ⊆ (next P k).val ∧ k ∈ (next P k).val.image Prod.fst ∧
      k ∈ (next P k).val.image Prod.snd := fun P k =>
    (Classical.choose_spec (good_step hρ hE P.property k)).2
  obtain ⟨seq, hseq0, hseq⟩ : ∃ seq : ℕ → {P // Good ρ ρ P}, (seq 0).val = P₀ ∧
      ∀ k, seq (k + 1) = next (seq k) k :=
    ⟨fun n => Nat.rec ⟨P₀, h₀⟩ (fun k P => next P k) n, rfl, fun _ => rfl⟩
  clear_value next
  have hmono : Monotone fun k => (seq k).val := by
    refine monotone_nat_of_le_succ fun k => ?_
    simp only [hseq]
    exact (hnext _ k).1
  have hdom : ∀ x, ∃ y, (x, y) ∈ (seq (x + 1)).val := fun x => by
    obtain ⟨q, hq, rfl⟩ := mem_image.1 (hseq x ▸ (hnext (seq x) x).2.1)
    exact ⟨q.2, hq⟩
  have hran : ∀ y, ∃ x, (x, y) ∈ (seq (y + 1)).val := fun y => by
    obtain ⟨q, hq, rfl⟩ := mem_image.1 (hseq y ▸ (hnext (seq y) y).2.2)
    exact ⟨q.1, hq⟩
  have hfun : ∀ {x y y' k m : ℕ}, (x, y) ∈ (seq k).val → (x, y') ∈ (seq m).val → y = y' := by
    intro x y y' k m h1 h2
    have := (seq (max k m)).property.1 (mem_coe.2 (hmono (le_max_left k m) h1))
      (mem_coe.2 (hmono (le_max_right k m) h2)) rfl
    exact congrArg Prod.snd this
  have hinj : ∀ {x x' y k m : ℕ}, (x, y) ∈ (seq k).val → (x', y) ∈ (seq m).val → x = x' := by
    intro x x' y k m h1 h2
    have := (seq (max k m)).property.2.1 (mem_coe.2 (hmono (le_max_left k m) h1))
      (mem_coe.2 (hmono (le_max_right k m) h2)) rfl
    exact congrArg Prod.fst this
  choose f hf using hdom
  choose g hg using hran
  have hleft : ∀ x, g (f x) = x := fun x => hinj (hg (f x)) (hf x)
  have hright : ∀ y, f (g y) = y := fun y => hfun (hf (g y)) (hg y)
  let σ : Equiv.Perm ℕ := ⟨f, g, hleft, hright⟩
  refine ⟨σ, fun F => ?_, fun q hq => ?_⟩
  · set s := F.image fun x => (x, f x)
    have hs : s ⊆ (seq (F.sup id + 1)).val := by
      intro q hq
      obtain ⟨x, hx, rfl⟩ := mem_image.1 hq
      exact hmono (Nat.succ_le_succ (le_sup (f := id) hx)) (hf x)
    have := (seq (F.sup id + 1)).property.2.2 s hs
    simp only [s, image_image] at this
    simp only [Function.comp_def, image_id'] at this
    exact this.symm
  · change f q.1 = q.2
    exact hfun (hf q.1) (show (q.1, q.2) ∈ (seq 0).val from hseq0 ▸ hq)

end TopologyByExample.OpenProblems.Solutions.TbeOp2849

end
end _Consolidated_020

-- Source: TbeOp3116/Sequence.lean
section _Consolidated_021

/-!
# Convergent sequences in compact metrizable spaces and interpolation

Two facts used for TBE-OP-3116.

* An infinite compact metrizable space contains a convergent family `s : ℕ × ℕ → X` of distinct
  points, none equal to its limit `x₀` (`exists_injective_tendsto`).
* For such a family, every `y : ℕ × ℕ → ℝ` tending to `0` along the cofinite filter is the
  restriction of a continuous function `f : X → ℝ` vanishing at `x₀`, that is
  `f (s p) = y p` for all `p` (`exists_continuous_interpolate`). The function on the compact set
  `{x₀} ∪ range s` is continuous because the points `s p` are isolated in it, and Tietze's theorem
  extends it.

These are the elementary first steps of the proof of Proposition 5.4 of Krupski and
Marciszewski (arXiv:1503.04229), which was read directly: the restriction map from `C_p(X)` onto
the function space of a convergent sequence is surjective.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3116

variable {X : Type*} [TopologicalSpace X]

private theorem exists_strictAnti_seq {Y : Type*} [MetricSpace Y] {x : Y}
    (hx : ∀ r > 0, ∃ y, y ≠ x ∧ dist y x < r) :
    ∃ u : ℕ → Y, Function.Injective u ∧ (∀ n, u n ≠ x) ∧ Tendsto u atTop (𝓝 x) := by
  choose pick hpick using hx
  let r : ℕ → ℝ := fun n => 1 / ((n : ℝ) + 1)
  have hr : ∀ n, 0 < r n := fun n => by positivity
  let u : ℕ → {y : Y // y ≠ x ∧ dist y x < 1} := fun n => Nat.rec
    ⟨pick 1 one_pos, (hpick 1 one_pos).1, (hpick 1 one_pos).2⟩
    (fun n v => ⟨pick (min (dist v.val x) (r (n + 1)))
        (lt_min (dist_pos.2 v.property.1) (hr _)),
      (hpick _ _).1,
      lt_of_lt_of_le (hpick _ _).2 ((min_le_left _ _).trans v.property.2.le)⟩) n
  have hstep : ∀ n, dist (u (n + 1)).val x < min (dist (u n).val x) (r (n + 1)) :=
    fun n => (hpick _ _).2
  have hanti : StrictAnti fun n => dist (u n).val x :=
    strictAnti_nat_of_succ_lt fun n => (hstep n).trans_le (min_le_left _ _)
  have hlt : ∀ n, dist (u n).val x < r n := by
    intro n
    cases n with
    | zero => simpa [r] using (u 0).property.2
    | succ n => exact (hstep n).trans_le (min_le_right _ _)
  refine ⟨fun n => (u n).val, fun a b h => hanti.injective (by simp only [h]),
    fun n => (u n).property.1, ?_⟩
  refine tendsto_iff_dist_tendsto_zero.2 (squeeze_zero (fun _ => dist_nonneg)
    (fun n => (hlt n).le) ?_)
  exact tendsto_one_div_add_atTop_nhds_zero_nat

/-- An infinite compact metrizable space contains a family of distinct points indexed by
`ℕ × ℕ`, converging along the cofinite filter to a point different from all of them. -/
theorem exists_injective_tendsto [Infinite X] [CompactSpace X]
    [TopologicalSpace.MetrizableSpace X] :
    ∃ (x₀ : X) (s : ℕ × ℕ → X), Function.Injective s ∧ (∀ p, s p ≠ x₀) ∧
      Tendsto s cofinite (𝓝 x₀) := by
  let _ := TopologicalSpace.metrizableSpaceMetric X
  obtain ⟨x₀, -, hacc⟩ :=
    (Set.infinite_univ (α := X)).exists_accPt_of_subset_isCompact isCompact_univ (subset_univ _)
  have hx : ∀ r > 0, ∃ y, y ≠ x₀ ∧ dist y x₀ < r := by
    intro r hr
    obtain ⟨y, ⟨hy, -⟩, hne⟩ := accPt_iff_nhds.1 hacc _ (Metric.ball_mem_nhds x₀ hr)
    exact ⟨y, hne, hy⟩
  obtain ⟨u, hinj, hne, htends⟩ := exists_strictAnti_seq hx
  refine ⟨x₀, u ∘ Nat.pairEquiv, hinj.comp Nat.pairEquiv.injective, fun p => hne _, ?_⟩
  rw [← Nat.cofinite_eq_atTop] at htends
  exact htends.comp Nat.pairEquiv.injective.tendsto_cofinite

/-- Interpolation along a convergent family of distinct points: a real family tending to `0`
along the cofinite filter is the trace of a continuous function vanishing at the limit. -/
theorem exists_continuous_interpolate [T2Space X] [NormalSpace X] {x₀ : X}
    {s : ℕ × ℕ → X} (hs : Function.Injective s) (hne : ∀ p, s p ≠ x₀)
    (hlim : Tendsto s cofinite (𝓝 x₀)) {y : ℕ × ℕ → ℝ} (hy : Tendsto y cofinite (𝓝 0)) :
    ∃ f : C(X, ℝ), f x₀ = 0 ∧ ∀ p, f (s p) = y p := by
  classical
  set K : Set X := insert x₀ (range s) with hK
  have hKc : IsClosed K := (hlim.isCompact_insert_range_of_cofinite).isClosed
  let φ : X → ℝ := fun z => if h : ∃ p, s p = z then y h.choose else 0
  have hφs : ∀ p, φ (s p) = y p := by
    intro p
    have h : ∃ q, s q = s p := ⟨p, rfl⟩
    simp only [φ]
    rw [dite_eq_left_of_eq_true (eq_true h), hs h.choose_spec]
  have hφ0 : φ x₀ = 0 := by
    have h : ¬ ∃ p, s p = x₀ := fun ⟨p, hp⟩ => hne p hp
    simp only [φ]
    rw [dite_eq_right_of_eq_false (eq_false h)]
  have hcont : ContinuousOn φ K := by
    rintro z (rfl | ⟨p₀, rfl⟩)
    · refine Metric.tendsto_nhds.2 fun ε hε => ?_
      have hF : {p | ¬ dist (y p) 0 < ε}.Finite :=
        eventually_cofinite.1 (Metric.tendsto_nhds.1 hy ε hε)
      have hW : (s '' {p | ¬ dist (y p) 0 < ε})ᶜ ∈ 𝓝 z := by
        refine (hF.image s).isClosed.isOpen_compl.mem_nhds ?_
        rintro ⟨p, -, hp⟩
        exact hne p hp
      filter_upwards [mem_nhdsWithin_of_mem_nhds hW, self_mem_nhdsWithin] with w hw hwK
      rw [hφ0]
      rcases hwK with rfl | ⟨p, rfl⟩
      · simpa [hφ0] using hε
      · rw [hφs]
        by_contra h
        exact hw ⟨p, h, rfl⟩
    · -- `s p₀` is isolated in `K`
      let L : Set X := insert x₀ (range fun q : {q : ℕ × ℕ // q ≠ p₀} => s q.val)
      have hLc : IsClosed L := by
        refine (Tendsto.isCompact_insert_range_of_cofinite ?_).isClosed
        exact hlim.comp Subtype.val_injective.tendsto_cofinite
      have hnot : s p₀ ∉ L := by
        rintro (h | ⟨q, hq⟩)
        · exact hne p₀ h
        · exact q.property (hs hq)
      have hO : Lᶜ ∈ 𝓝 (s p₀) := hLc.isOpen_compl.mem_nhds hnot
      refine (continuousWithinAt_const (b := φ (s p₀))).congr_of_eventuallyEq ?_ rfl
      filter_upwards [mem_nhdsWithin_of_mem_nhds hO, self_mem_nhdsWithin] with w hw hwK
      rcases hwK with rfl | ⟨q, rfl⟩
      · exact (hw (mem_insert _ _)).elim
      · by_cases hq : q = p₀
        · rw [hq]
        · exact (hw (Or.inr ⟨⟨q, hq⟩, rfl⟩)).elim
  obtain ⟨g, hg⟩ := ContinuousMap.exists_restrict_eq hKc ⟨K.domRestrict φ, hcont.domRestrict⟩
  have hgK : ∀ z (hz : z ∈ K), g z = φ z := fun z hz => by
    exact congrArg (fun F : C(K, ℝ) => F ⟨z, hz⟩) hg
  refine ⟨g, by rw [hgK _ (mem_insert _ _), hφ0], fun p => ?_⟩
  rw [hgK _ (Or.inr ⟨p, rfl⟩), hφs]

end TopologyByExample.OpenProblems.Solutions.TbeOp3116

end
end _Consolidated_021
