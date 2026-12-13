/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0801.Simplex
public import Mathlib.Analysis.Convex.Caratheodory
public import Mathlib.Analysis.Convex.Topology
public import Mathlib.Topology.Category.LightProfinite.Sequence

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
