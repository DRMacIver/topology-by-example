/-
Copyright (c) 2026 David R. MacIver, contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Evgenii Pavlov, Deklan Webster, Lucas Wiman
-/
module

public import Mathlib.Analysis.Convex.Segment
public import Mathlib.Analysis.SpecialFunctions.Complex.Circle
public import Mathlib.Analysis.SpecialFunctions.Complex.Log
import Mathlib.LinearAlgebra.LinearIndependent.Basic
import Mathlib.LinearAlgebra.LinearIndependent.Lemmas
import Mathlib.Topology.Algebra.InfiniteSum.Basic
import Mathlib.Topology.Algebra.Module.FiniteDimension
import Mathlib.Topology.ContinuousMap.Bounded.Normed
public import TopologyByExample.OpenProblems.Opit1GeneralContinuaAlgCp
public import TopologyByExample.Theorems.Consolidated.TbeOp0051

/-!
# Consolidated module `TopologyByExample.OpenProblems.Resolved.Opit1GeneralContinuaAlgCp`

Consolidated from 11 open-problem solution module(s).

This file was consolidated by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: GraphLikeLimits.lean
section _Consolidated_001

/-!
# Graph-like continua from inverse sequences

On a compact metric space, projections with nested fibers that separate points have
arbitrarily small fibers. Applied to an inverse sequence of copies of a fixed continuum,
this gives the small-fiber surjections in the definition of a graph-like continuum.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

open TopologyByExample.SequentialInverseLimit
open Set Function Topology TopologicalSpace
open TopologyByExample.OpenProblems TopologyByExample.OpenProblems.Opit1GeneralContinuaAlgCp
namespace TopologyByExample.OpenProblems.Solutions.GraphLikeLimits

/-- Nested continuous surjections separating points have arbitrarily small fibers. -/
public theorem kLike_of_nested_projections {X K : Type} [MetricSpace X] [TopologicalSpace K]
    [T2Space K]
    (hX : IsMetricContinuum X) (p : ℕ → X → K) (hc : ∀ n, Continuous (p n))
    (hs : ∀ n, Surjective (p n))
    (hn : ∀ {i j : ℕ}, i ≤ j → ∀ {x y}, p j x = p j y → p i x = p i y)
    (sep : ∀ {x y}, (∀ n, p n x = p n y) → x = y) : IsKLikeContinuum K X := by
  let : CompactSpace X := hX.1.2.1
  refine ⟨hX, fun ε hε ↦ ?_⟩
  let far : Set (X × X) := {z | ε ≤ dist z.1 z.2}
  have hfar : IsCompact far := (isClosed_le continuous_const continuous_dist).isCompact
  let U (i : ℕ) : Set (X × X) := {z | p i z.1 ≠ p i z.2}
  have hU (i : ℕ) : IsOpen (U i) :=
    (isClosed_eq ((hc i).comp continuous_fst) ((hc i).comp continuous_snd)).isOpen_compl
  have monoU : Monotone U := fun _ _ hij _ hne he ↦ hne (hn hij he)
  have cover : far ⊆ ⋃ i, U i := by
    rintro ⟨x, y⟩ hxy
    apply mem_iUnion.mpr
    by_contra! h
    have he : x = y := sep (fun n ↦ not_ne_iff.mp (h n))
    exact (not_le_of_gt hε) (by simpa [far, he] using hxy)
  obtain ⟨i, hi⟩ := hfar.elim_directed_cover U hU cover monoU.directed_le
  exact ⟨p i, hc i, hs i, fun _ x y hx hy ↦ lt_of_not_ge
    (fun h ↦ hi (show (x, y) ∈ far from h) (hx.trans hy.symm))⟩

/-- An inverse limit of surjective self-maps of a metric continuum is like that continuum. -/
public theorem limit_kLike {K : Type} [TopologicalSpace K] [MetrizableSpace K] [CompactSpace K]
    [ConnectedSpace K] [Nontrivial K] (f : ℕ → C(K, K)) (hs : ∀ n, Surjective (f n)) :
    letI := metrizableSpaceMetric (Limit (X := fun _ ↦ K) f)
    IsKLikeContinuum K (Limit (X := fun _ ↦ K) f) := by
  let := metrizableSpaceMetric (Limit (X := fun _ ↦ K) f)
  have hsurj := surjective_projection (X := fun _ ↦ K) f hs
  have hnon := (hsurj 0).nontrivial
  exact kLike_of_nested_projections
    ⟨⟨hnon, inferInstance, inferInstance, inferInstance⟩, inferInstance⟩
    (fun n ↦ projection (X := fun _ ↦ K) f n)
    (fun n ↦ (projection (X := fun _ ↦ K) f n).continuous) hsurj
    (fun hij ↦ projection_eq_of_le (X := fun _ ↦ K) f hij) (fun he ↦ Subtype.ext (funext he))


private lemma cross_eq :
    simpleFourOdSet = (Icc (-1 : ℝ) 1 ×ˢ {0}) ∪ ({0} ×ˢ Icc (-1 : ℝ) 1) := by
  ext z
  simp only [simpleFourOdSet, mem_ofPred_eq, mem_union, mem_prod, mem_Icc, mem_singleton_iff]
  tauto

/-- An inverse sequence of surjections on the planar four-od has a four-od-like limit. -/
public theorem fourOd_limit (f : ℕ → C(↥simpleFourOdSet, ↥simpleFourOdSet))
    (hs : ∀ n, Surjective (f n)) :
    letI := metrizableSpaceMetric (Limit (X := fun _ ↦ ↥simpleFourOdSet) f)
    IsKLikeContinuum ↥simpleFourOdSet (Limit (X := fun _ ↦ ↥simpleFourOdSet) f) := by
  have hc : IsCompact simpleFourOdSet := by
    rw [cross_eq]
    exact (isCompact_Icc.prod isCompact_singleton).union (isCompact_singleton.prod isCompact_Icc)
  have hconn : IsConnected simpleFourOdSet := by
    rw [cross_eq]
    exact IsConnected.union ⟨(0, 0), by simp⟩
      ((isConnected_Icc (by norm_num)).prod isConnected_singleton)
      (isConnected_singleton.prod (isConnected_Icc (by norm_num)))
  let : CompactSpace ↥simpleFourOdSet := isCompact_iff_compactSpace.mp hc
  let : ConnectedSpace ↥simpleFourOdSet := isConnected_iff_connectedSpace.mp hconn
  let : Nontrivial ↥simpleFourOdSet :=
    ⟨⟨⟨(0, 0), Or.inl (by norm_num)⟩, ⟨(1, 0), Or.inl (by norm_num)⟩, by
      intro he
      have := congrArg (fun p : ↥simpleFourOdSet ↦ p.val.1) he
      norm_num at this⟩⟩
  exact limit_kLike f hs

end TopologyByExample.OpenProblems.Solutions.GraphLikeLimits

end _Consolidated_001

-- Source: MichaelSelection/DenseFamily.lean
section _Consolidated_002

/-!
# A countably infinite independent family with dense span

In a separable infinite-dimensional real normed space, take a maximal independent subset of
a countable dense set. Its span is dense. If it were finite, its span would also be closed,
contradicting infinite dimension.

This file was written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov.
-/

@[expose] public section

open TopologicalSpace Set Function Submodule

namespace TopologyByExample.OpenProblems.Solutions.MichaelSelection

/-- A separable infinite-dimensional real normed space has an independent sequence with
dense linear span. -/
theorem exists_dense_independent {B : Type} [NormedAddCommGroup B] [NormedSpace ℝ B]
    [SeparableSpace B] (hB : Opit1GeneralContinuaAlgCp.IsInfiniteDimRealSpace B) :
    ∃ v : ℕ → B, LinearIndependent ℝ v ∧ Dense (Submodule.span ℝ (Set.range v) : Set B) := by
  classical
  obtain ⟨d, hc, hd⟩ := exists_countable_dense B
  let he := linearIndepOn_empty ℝ (id : B → B)
  let s := he.extend (empty_subset d)
  have hi : LinearIndependent ℝ ((↑) : s → B) :=
    (he.linearIndepOn_extend (empty_subset d)).linearIndependent
  have hspan : span ℝ s = span ℝ d := he.span_extend_eq_span (empty_subset d)
  have hDense : Dense (span ℝ s : Set B) := hspan ▸ hd.mono subset_span
  let : Countable s := (hc.mono (he.extend_subset (empty_subset d))).to_subtype
  have : Infinite s := not_finite_iff_infinite.mp fun hf => by
    let : Finite s := hf
    let hs := s.toFinite
    let : Module.Finite ℝ (span ℝ s) := Module.Finite.span_of_finite ℝ hs
    have hall := (span ℝ s).isClosed_of_finiteDimensional.closure_eq.symm.trans hDense.closure_eq
    obtain ⟨y, hy⟩ := hB hs.toFinset
    have hyS : y ∈ span ℝ (↑hs.toFinset : Set B) := by
      rw [hs.coe_toFinset]
      exact (Set.eq_univ_iff_forall.mp hall) y
    obtain ⟨c, heq⟩ := mem_span_finset'.mp hyS
    exact hy c heq.symm
  obtain ⟨e⟩ : Nonempty (ℕ ≃ s) := nonempty_equiv_of_countable
  refine ⟨((↑) : s → B) ∘ e, hi.comp _ e.injective, ?_⟩
  rwa [range_comp, e.surjective.range_eq, image_univ, Subtype.range_coe]

end TopologyByExample.OpenProblems.Solutions.MichaelSelection

end
end _Consolidated_002

-- Source: MichaelSelection/DoubleArrow.lean
section _Consolidated_003

/-!
# A nonseparable obstruction to continuous selection in the kernel of a functional

The Banach space of continuous functions on the double arrow has no weak-star-to-norm
continuous choice of a nonzero vector in the kernel of each nonzero functional.
Parametrize a small part of its dual by differences of evaluations plus a multiple of a
third evaluation. This parameter space is separable. The selected functions therefore agree
at some pair of distinct points, since countably many real functions cannot separate a
nonmetrizable compact space. Perturbing the difference at that pair forces its selected
function to vanish at every point.

This file was written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov.
-/

public noncomputable section

open Set Topology TopologicalSpace Function BoundedContinuousFunction

namespace TopologyByExample.OpenProblems.Solutions.MichaelSelection

private abbrev K := DoubleArrow
private abbrev B := K →ᵇ ℝ
private abbrev L := B →L[ℝ] ℝ

private theorem separates {a b : K} (h : a ≠ b) : ∃ g : B, g a ≠ g b := by
  obtain ⟨f,hf,hne⟩ := separatesPoints_continuous_of_t35Space h
  exact ⟨mkOfCompact ⟨f,hf⟩,hne⟩

private theorem equal_pair {J : Type} [Countable J] (g : J → B) :
    ∃ a b : K, a ≠ b ∧ ∀ j, g j a = g j b := by
  by_contra! hn
  let e (x : K) (j : J) := g j x
  have hi : Injective e := by
    intro x y h
    by_contra hxy
    obtain ⟨j,hj⟩ := hn x y hxy
    exact hj (congrFun h j)
  have hc : Continuous e := continuous_pi fun j ↦ (g j).continuous
  exact DoubleArrow.not_metrizableSpace (hc.isClosedEmbedding hi).isEmbedding.metrizableSpace

private theorem infiniteDim : Opit1GeneralContinuaAlgCp.IsInfiniteDimRealSpace B := by
  classical
  intro F
  obtain ⟨a,b,hab,he⟩ := equal_pair (fun v : F ↦ v.val)
  obtain ⟨g,hg⟩ := separates hab
  refine ⟨g, fun c h ↦ hg ?_⟩
  rw [h]
  change (evalCLM ℝ a) _ = (evalCLM ℝ b) _
  simp only [Finset.univ_eq_attach, map_sum, map_smul, evalCLM_apply, he, smul_eq_mul]

private abbrev Pair := {q : K × K // q.1 ≠ q.2}
private abbrev Param := Pair × K × ℝ

private def evalDiff (p : Param) : L :=
  evalCLM ℝ p.1.val.1 - evalCLM ℝ p.1.val.2 + p.2.2 • evalCLM ℝ p.2.1

private theorem evalDiff_apply (p : Param) (g : B) :
    evalDiff p g = g p.1.val.1 - g p.1.val.2 + p.2.2 * g p.2.1 := rfl

private theorem evalDiff_ne (p : Param) : evalDiff p ≠ 0 := by
  intro h
  have ht := DFunLike.congr_fun h (1 : B)
  simp only [evalDiff_apply, ne_eq, one_apply, sub_self, mul_one, zero_add, zero_apply] at ht
  obtain ⟨g,hg⟩ := separates p.1.property
  have h' := DFunLike.congr_fun h g
  rw [evalDiff_apply] at h'
  simp only [ht, zero_mul, add_zero, zero_apply] at h'
  exact hg (sub_eq_zero.mp h')

private abbrev weak : TopologicalSpace L := ⨅ b : B, induced (fun u : L ↦ u b) inferInstance

private theorem continuous_diff : @Continuous Param L _ weak evalDiff := by
  apply continuous_iInf_rng.mpr
  intro b
  apply continuous_induced_rng.mpr
  change Continuous (fun p : Param ↦ b p.1.val.1 - b p.1.val.2 + p.2.2 * b p.2.1)
  fun_prop

/-- The unqualified weak-star assertion in the 1990 Remark 3.9 has a counterexample. -/
theorem negative_as_printed :
    ¬ Opit1GeneralContinuaAlgCp.MichaelWeakStarNormNonzeroAnnihilatorSelection := by
  intro H
  obtain ⟨f,hf,hval⟩ := H B inferInstance infiniteDim
  let : TopologicalSpace L := weak
  let F (p : Param) : B := f ⟨evalDiff p, evalDiff_ne p⟩
  have hF : Continuous F := hf.comp (continuous_diff.subtype_mk _)
  have hsep : ∃ a b : K, a ≠ b := by
    obtain ⟨a,b,hab,-⟩ := equal_pair (fun _ : Unit ↦ (0 : B))
    exact ⟨a,b,hab⟩
  obtain ⟨a₀,b₀,h₀⟩ := hsep
  let : Nonempty Pair := ⟨⟨(a₀,b₀),h₀⟩⟩
  let : SeparableSpace Pair :=
    (isOpen_ne_fun continuous_fst continuous_snd).isOpenEmbedding_subtypeVal.separableSpace
  let s := denseSeq Param
  obtain ⟨a,b,hab,hagree⟩ := equal_pair fun n ↦ F (s n)
  have he (p : Param) : F p a = F p b := by
    exact congrFun ((denseRange_denseSeq Param).equalizer
      ((evalCLM ℝ a).continuous.comp hF) ((evalCLM ℝ b).continuous.comp hF) (funext hagree)) p
  let q : Pair := ⟨(a,b),hab⟩
  let v (z : K) (t : ℝ) : Param := (q,z,t)
  have hzero (z : K) : F (v z 0) z = 0 := by
    have hc : Continuous (fun t ↦ F (v z t) z) :=
      (evalCLM ℝ z).continuous.comp (hF.comp (continuous_const.prodMk
        (continuous_const.prodMk continuous_id)))
    have eq (t : ℝ) (ht : t ≠ 0) : F (v z t) z = 0 := by
      have h := (hval ⟨evalDiff (v z t),evalDiff_ne _⟩).2
      change F (v z t) a - F (v z t) b + t * F (v z t) z = 0 at h
      rw [he, sub_self, zero_add] at h
      exact (mul_eq_zero.mp h).resolve_left ht
    exact (isClosed_eq hc continuous_const).closure_subset_iff.mpr
      (show ({0}ᶜ : Set ℝ) ⊆ {t | F (v z t) z = 0} from fun t ht ↦ eq t ht)
      (by simp : (0 : ℝ) ∈ closure ({0}ᶜ : Set ℝ))
  apply (hval ⟨evalDiff (v a 0), evalDiff_ne _⟩).1
  ext z
  have hz : evalDiff (v a 0) = evalDiff (v z 0) := by simp only [evalDiff, ne_eq, zero_smul,
      add_zero, v]
  change f ⟨evalDiff (v a 0),_⟩ z = 0
  simpa only [F, ← hz] using hzero z

end TopologyByExample.OpenProblems.Solutions.MichaelSelection

end
end _Consolidated_003

-- Source: MichaelSelection/Separable.lean
section _Consolidated_004

/-!
# A weak-star continuous annihilator selection from a dense independent sequence

Pair the vectors of a dense independent sequence in a real normed space. A functional
with values `a` and `b` on a pair annihilates `b` times the first vector minus `a` times
the second. We sum these vectors with continuous scalar weights. The weight of pair `n`
is the positive part of one minus `n` times the sum of the absolute values on the preceding
pairs. The first pair on which the functional is nonzero has weight one. All sufficiently
late pairs have weight zero throughout a weak-star neighborhood of the functional.
Linear independence gives nonvanishing, and local finiteness gives norm continuity.

This file was written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov.
-/


open Topology TopologicalSpace Set Function Filter Finset

namespace TopologyByExample.OpenProblems.Solutions.MichaelSelection

noncomputable section
variable {B : Type} [NormedAddCommGroup B] [NormedSpace ℝ B]

private abbrev star (B : Type) [NormedAddCommGroup B] [NormedSpace ℝ B] :
    TopologicalSpace (B →L[ℝ] ℝ) :=
  ⨅ b : B, TopologicalSpace.induced (fun u : B →L[ℝ] ℝ => u b) inferInstance
private abbrev X (B : Type) [NormedAddCommGroup B] [NormedSpace ℝ B] :=
  {u : B →L[ℝ] ℝ // u ≠ 0}

local instance : TopologicalSpace (X B) :=
  @instTopologicalSpaceSubtype (B →L[ℝ] ℝ) (· ≠ 0) (star B)

variable (v : ℕ → B)

private def eval (k : ℕ) (u : X B) : ℝ := u.val (v k)
private theorem cont_eval (k : ℕ) : Continuous (eval v k) := by
  let : TopologicalSpace (B →L[ℝ] ℝ) := star B
  let e : (B →L[ℝ] ℝ) → ℝ := fun u ↦ u (v k)
  have h : @Continuous _ _ (star B) _ e := continuous_iInf_dom (i := v k) continuous_induced_dom
  exact h.comp (@continuous_subtypeVal _ (star B) (· ≠ 0))

private def w (n : ℕ) (u : X B) : ℝ :=
  max 0 (1 - n * ∑ k ∈ range (2 * n), |eval v k u|)
private theorem cont_w (n : ℕ) : Continuous (w v n) := by
  apply continuous_const.max (continuous_const.sub (continuous_const.mul ?_))
  exact continuous_finsetSum (range (2 * n)) fun k _ ↦ (cont_eval v k).abs

private def coeff (k : ℕ) (u : X B) : ℝ :=
  if k % 2 = 0 then w v (k / 2) u * eval v (k + 1) u
  else -(w v (k / 2) u * eval v (k-1) u)
private theorem ceven (n : ℕ) (u : X B) :
    coeff v (2 * n) u = w v n u * eval v (2 * n + 1) u := by simp [coeff]
private theorem codd (n : ℕ) (u : X B) :
    coeff v (2 * n + 1) u = -(w v n u * eval v (2 * n) u) := by
  simp [coeff, show (2 * n + 1) / 2 = n by omega]
private theorem cont_coeff (k : ℕ) : Continuous (coeff v k) := by
  unfold coeff
  split_ifs
  · exact (cont_w v _).mul (cont_eval v _)
  · exact ((cont_w v _).mul (cont_eval v _)).neg

private theorem detects (hv : Dense (Submodule.span ℝ (Set.range v) : Set B)) (u : X B) :
    ∃ k, eval v k u ≠ 0 := by
  by_contra! h
  apply u.property
  apply ContinuousLinearMap.ext_on hv
  rintro _ ⟨i, rfl⟩
  exact h i

/-- In a neighborhood of any nonzero functional a single cutoff works for all later terms. -/
private theorem finite_near (hv : Dense (Submodule.span ℝ (Set.range v) : Set B)) (u : X B) :
    ∃ N : ℕ, ∀ᶠ z in 𝓝 u, ∀ k ≥ 2 * N, coeff v k z = 0 := by
  obtain ⟨i, hi⟩ := detects v hv u
  let r := |eval v i u| / 2
  have hr : 0 < r := half_pos (abs_pos.2 hi)
  obtain ⟨m, hm⟩ := exists_nat_gt (1 / r)
  have he : ∀ᶠ z in 𝓝 u, r < |eval v i z| :=
    ((cont_eval v i).abs.continuousAt).eventually (lt_mem_nhds (half_lt_self (abs_pos.2 hi)))
  refine ⟨max m (i + 1), ?_⟩
  filter_upwards [he] with z hz k hk
  have hmi : max m (i + 1) ≤ k / 2 := by omega
  have hi' : i < 2 * (k / 2) := by omega
  have hsum : |eval v i z| ≤ ∑ j ∈ range (2 * (k / 2)), |eval v j z| :=
    single_le_sum (fun j _ ↦ abs_nonneg (eval v j z)) (mem_range.2 hi')
  have hmr : 1 < (m : ℝ) * r := (div_lt_iff₀ hr).1 hm
  have hwi : 1 ≤ (k / 2 : ℕ) * ∑ j ∈ range (2 * (k / 2)), |eval v j z| := by
    calc
      1 ≤ (m : ℝ) * r := hmr.le
      _ ≤ ((k / 2 : ℕ) : ℝ) * _ :=
        mul_le_mul (by exact_mod_cast (le_max_left _ _).trans hmi)
          (hz.le.trans hsum) hr.le (by positivity)
  have hw : w v (k / 2) z = 0 := max_eq_left (sub_nonpos.2 hwi)
  simp only [coeff, hw, zero_mul, neg_zero, ite_self]

private def selector (u : X B) : B := ∑' k : ℕ, coeff v k u • v k

private theorem continuous_selector (hv : Dense (Submodule.span ℝ (Set.range v) : Set B)) :
    Continuous (selector v) := by
  rw [continuous_iff_continuousAt]
  intro u
  obtain ⟨N, hN⟩ := finite_near v hv u
  have h : Continuous (fun z ↦ ∑ k ∈ range (2 * N), coeff v k z • v k) :=
    continuous_finsetSum _ fun k _ ↦ (cont_coeff v k).smul continuous_const
  refine h.continuousAt.congr_of_eventuallyEq ?_
  filter_upwards [hN] with z hz
  exact tsum_eq_sum fun k hk ↦ by
    rw [hz _ (Nat.le_of_not_gt (fun h ↦ hk (mem_range.2 h))), zero_smul]

private theorem ann_partial (N : ℕ) (u : X B) :
    u.val (∑ k ∈ range (2 * N), coeff v k u • v k) = 0 := by
  induction N with
  | zero => simp only [ne_eq, mul_zero, Finset.range_zero, sum_empty, map_zero]
  | succ N ih =>
    rw [Nat.mul_succ, Finset.sum_range_succ, Finset.sum_range_succ, map_add, map_add, ih]
    simp only [ContinuousLinearMap.map_smul, smul_eq_mul, ceven, codd, eval]
    ring

/-- The first pair detected by the functional has a nonzero coefficient on the partner vector. -/
private theorem pointwise (hi : LinearIndependent ℝ v)
    (hd : Dense (Submodule.span ℝ (Set.range v) : Set B)) (u : X B) :
    selector v u ≠ 0 ∧ u.val (selector v u) = 0 := by
  classical
  obtain ⟨N, hN⟩ := finite_near v hd u
  let h := detects v hd u
  let j := Nat.find h
  let n := j / 2
  let M := max N (j + 2)
  have trunc : selector v u = ∑ k ∈ range (2 * M), coeff v k u • v k := tsum_eq_sum fun k hk ↦ by
    have h' := hN.self_of_nhds k (show 2 * N ≤ k by
      have h'' : 2 * M ≤ k := Nat.le_of_not_gt (fun h ↦ hk (mem_range.2 h))
      exact (Nat.mul_le_mul_left _ (le_max_left _ _)).trans h'')
    rw [h', zero_smul]
  rw [trunc]
  refine ⟨?_, ann_partial ..⟩
  intro he
  have hj : eval v j u ≠ 0 := Nat.find_spec h
  have hw : w v n u = 1 := by
    have zero : (∑ k ∈ range (2 * n), |eval v k u|) = 0 := sum_eq_zero fun k hk ↦ by
      rw [not_ne_iff.1 (Nat.find_min h (show k < j by
        have := mem_range.1 hk
        dsimp [n] at this
        omega)), abs_zero]
    simp only [w, zero, mul_zero, sub_zero, zero_le_one, sup_of_le_right]
  have hcoeff := linearIndependent_iff'.1 hi _ _ he
  have h0 := hcoeff (2 * n) (mem_range.2 (by dsimp [n, M]; omega))
  have h1 := hcoeff (2 * n + 1) (mem_range.2 (by dsimp [n, M]; omega))
  rw [ceven, hw, one_mul] at h0
  rw [codd, hw, one_mul, neg_eq_zero] at h1
  rcases (show j = 2 * n ∨ j = 2 * n + 1 by dsimp [n]; omega) with e | e
  · exact hj (e ▸ h1)
  · exact hj (e ▸ h0)

/-- A dense independent sequence yields a norm-continuous, nowhere-zero choice from the
kernels on the punctured weak-star dual. -/
public theorem selector_of_dense_independent (hi : LinearIndependent ℝ v)
    (hd : Dense (Submodule.span ℝ (Set.range v) : Set B)) :
    let tWeakStar : TopologicalSpace (B →L[ℝ] ℝ) :=
      ⨅ b : B, TopologicalSpace.induced (fun u : B →L[ℝ] ℝ => u b) inferInstance
    let X : Type := {u : B →L[ℝ] ℝ // u ≠ 0}
    let tX : TopologicalSpace X := @instTopologicalSpaceSubtype (B →L[ℝ] ℝ) (· ≠ 0) tWeakStar
    ∃ f : X → B, @Continuous X B tX _ f ∧ ∀ u : X, f u ≠ 0 ∧ u.val (f u) = 0 :=
  ⟨selector v, continuous_selector v hd, pointwise v hi hd⟩

end
end TopologyByExample.OpenProblems.Solutions.MichaelSelection

end _Consolidated_004

-- Source: TbeOp0110.lean
section _Consolidated_005

/-!
# TBE-OP-0110: FS-domains vs. RB-domains (Jung's FS = RB problem)

Problem TBE-OP-0110 (`Opit1GeneralContinuaAlgCp.JungFinitelySeparatedEqualsFinitelyContinuous`,
Lawson–Mislove Problem 537 in *Open Problems in Topology*, 1990, p. 363) asks whether every
finitely separated DCPO (FS-domain) is finitely continuous (bifinite / RB-domain). The answer is
no, in ZFC.

This problem was resolved in the negative by Y. Chen, H. Kou, and Z. Lyu, *A negative solution to
Jung's FS = RB problem*, arXiv:2607.00568 (July 2026), and independently via formal axis-parallel
squares by M. Abbadini, *Formal squares over the unit square separate FS-domains from RB-domains*,
arXiv:2608.08681 (August 2026). The proof formalized here follows Abbadini's formal square domain
counterexample, replacing measure-theoretic/analytic steps in the refutation of finite continuity
by a completely elementary dyadic-grid Abel summation and finite counting argument. Not claimed as
new.

## Proof overview

1. **Formal square domain (`Sq` and `P := WithBot Sq`):** Elements above `⊥` are triples
   `(x, y, r) ∈ [0, 1]² × [0, ∞)` representing closed axis-parallel squares
   `[x - r, x + r] × [y - r, y + r]`, ordered by reverse inclusion. Direct sup/inf formulas for the
   four bounding edges show `IsDCPO P`.
2. **FS-domain (`isFinitelySeparatedDCPO_P`):** Cutoff-inflation maps `f_n` increasing the radius
   by `1 / (n + 1)` when `r < n + 1` (and mapping `r ≥ n + 1` to `⊥`) form an increasing sequence
   of Scott-continuous self-maps with pointwise supremum `id`, each separated from `id` by an
   explicit finite `1 / (2 (n + 1))`-grid.
3. **Refutation of finite continuity (`not_isFinitelyContinuousDCPO_P`):**
   - From a directed family `𝒟` of finite-range Scott-continuous deflations with supremum `id`, a
     finite `1/24`-grid extracts a single `f ∈ 𝒟` with uniform radius excess `< c := 1/6` on
     `[0, 1]² × [0, 1]`.
   - For each `q` in the finite active range `R`, the upper/lower height functions `φ_q, ψ_q` on
     `[0, 1]²` are `1`-Lipschitz for `‖·‖_∞`, so `λ_q := φ_q - ψ_q` is `2`-Lipschitz and satisfies
     exact fiber telescoping identities along the chain of values on each vertical line
     `{v} × [0, 1]`.
   - Setting `G(v) = ∑_{q ∈ R} q.x * λ_q(v)` and `H(v) = ∑_{q ∈ R} q.y * λ_q(v)`, Abel summation
     along the active chain of each dyadic grid cell `S` of side `h = 2⁻ᵐ` bounds the discrete
     divergence `Δ_x G(S) + Δ_y H(S)` by `(1 + c) h` plus boundary terms from cells where some `λ_q`
     vanishes at a corner.
   - A finite dyadic-refinement pigeonhole argument on `∑_{q ∈ R} |A_m(q)| / 4ᵐ` produces a scale
     `m` where the total boundary error is `< 1/6`, contradicting the boundary telescoping lower
     bound `2 (1 - 2c) = 4/3 > 7/6 = 1 + c`.

This file was written by Antigravity (Google's AI model) working under the direction of
Evgenii Pavlov.
-/

@[expose] public noncomputable section

open Finset

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0110

/-! ### Part 1: Formal squares over `[0, 1]²` and their partial order -/

/-- A formal axis-parallel closed square `[x - r, x + r] × [y - r, y + r]` centered in `[0, 1]²`. -/
@[ext]
private structure Sq : Type where
  x : ℝ
  y : ℝ
  r : ℝ
  hx₀ : 0 ≤ x
  hx₁ : x ≤ 1
  hy₀ : 0 ≤ y
  hy₁ : y ≤ 1
  hr : 0 ≤ r

/-- Reverse-inclusion partial order on formal squares. -/
private instance : PartialOrder Sq where
  le a b :=
    a.x - a.r ≤ b.x - b.r ∧ b.x + b.r ≤ a.x + a.r ∧
    a.y - a.r ≤ b.y - b.r ∧ b.y + b.r ≤ a.y + a.r
  le_refl a := ⟨le_rfl, le_rfl, le_rfl, le_rfl⟩
  le_trans a b c hab hbc :=
    ⟨hab.1.trans hbc.1, hbc.2.1.trans hab.2.1,
     hab.2.2.1.trans hbc.2.2.1, hbc.2.2.2.trans hab.2.2.2⟩
  le_antisymm a b hab hba := by
    ext
    · linarith [hab.1, hab.2.1, hba.1, hba.2.1]
    · linarith [hab.2.2.1, hab.2.2.2, hba.2.2.1, hba.2.2.2]
    · linarith [hab.1, hab.2.1, hba.1, hba.2.1]

private lemma sq_le_r {a b : Sq} (h : a ≤ b) : b.r ≤ a.r := by
  linarith [h.1, h.2.1]

private lemma sq_le_abs_x {a b : Sq} (h : a ≤ b) : |a.x - b.x| ≤ a.r - b.r := by
  rw [abs_le]
  constructor <;> linarith [h.1, h.2.1]

private lemma sq_le_abs_y {a b : Sq} (h : a ≤ b) : |a.y - b.y| ≤ a.r - b.r := by
  rw [abs_le]
  constructor <;> linarith [h.2.2.1, h.2.2.2]

private lemma sq_le_of_abs {a b : Sq}
    (hx : |a.x - b.x| + b.r ≤ a.r) (hy : |a.y - b.y| + b.r ≤ a.r) : a ≤ b := by
  have hx' := abs_le.mp (show |a.x - b.x| ≤ a.r - b.r by linarith)
  have hy' := abs_le.mp (show |a.y - b.y| ≤ a.r - b.r by linarith)
  exact ⟨by linarith, by linarith, by linarith, by linarith⟩

/-- The formal square domain `P := WithBot Sq`. -/
private abbrev P : Type := WithBot Sq

/-! ### Part 2: `P` is a DCPO -/

/-- Exact least upper bound of a nonempty directed subset of `Sq`. -/
private lemma exists_sqDirectedSup (S : Set Sq) (hS_ne : S.Nonempty)
    (hS_dir : DirectedOn (· ≤ ·) S) :
    ∃ lub : Sq,
      lub.r = sInf ((fun s : Sq => s.r) '' S) ∧
      lub.x - lub.r = sSup ((fun s : Sq => s.x - s.r) '' S) ∧
      lub.x + lub.r = sInf ((fun s : Sq => s.x + s.r) '' S) ∧
      lub.y - lub.r = sSup ((fun s : Sq => s.y - s.r) '' S) ∧
      lub.y + lub.r = sInf ((fun s : Sq => s.y + s.r) '' S) ∧
      IsLUB S lub := by
  obtain ⟨s₀, hs₀⟩ := hS_ne
  let Sr := (fun s : Sq => s.r) '' S
  let Sxl := (fun s : Sq => s.x - s.r) '' S
  let Sxr := (fun s : Sq => s.x + s.r) '' S
  let Syl := (fun s : Sq => s.y - s.r) '' S
  let Syr := (fun s : Sq => s.y + s.r) '' S
  have hSr_ne : Sr.Nonempty := ⟨s₀.r, s₀, hs₀, rfl⟩
  have hSxl_ne : Sxl.Nonempty := ⟨s₀.x - s₀.r, s₀, hs₀, rfl⟩
  have hSxr_ne : Sxr.Nonempty := ⟨s₀.x + s₀.r, s₀, hs₀, rfl⟩
  have hSyl_ne : Syl.Nonempty := ⟨s₀.y - s₀.r, s₀, hs₀, rfl⟩
  have hSyr_ne : Syr.Nonempty := ⟨s₀.y + s₀.r, s₀, hs₀, rfl⟩
  have hSr_bdd : BddBelow Sr := ⟨0, by rintro _ ⟨s, _, rfl⟩; exact s.hr⟩
  have hSxl_bdd : BddAbove Sxl := ⟨s₀.x + s₀.r, by
    rintro _ ⟨s, hs, rfl⟩
    obtain ⟨u, _, hsu, hs₀u⟩ := hS_dir s hs s₀ hs₀
    linarith [hsu.1, hs₀u.2.1, u.hr]⟩
  have hSxr_bdd : BddBelow Sxr := ⟨s₀.x - s₀.r, by
    rintro _ ⟨s, hs, rfl⟩
    obtain ⟨u, _, hsu, hs₀u⟩ := hS_dir s hs s₀ hs₀
    linarith [hs₀u.1, hsu.2.1, u.hr]⟩
  have hSyl_bdd : BddAbove Syl := ⟨s₀.y + s₀.r, by
    rintro _ ⟨s, hs, rfl⟩
    obtain ⟨u, _, hsu, hs₀u⟩ := hS_dir s hs s₀ hs₀
    linarith [hsu.2.2.1, hs₀u.2.2.2, u.hr]⟩
  have hSyr_bdd : BddBelow Syr := ⟨s₀.y - s₀.r, by
    rintro _ ⟨s, hs, rfl⟩
    obtain ⟨u, _, hsu, hs₀u⟩ := hS_dir s hs s₀ hs₀
    linarith [hs₀u.2.2.1, hsu.2.2.2, u.hr]⟩
  let rStar := sInf Sr
  let aL := sSup Sxl
  let aR := sInf Sxr
  let bL := sSup Syl
  let bR := sInf Syr
  have hrStar_nonneg : 0 ≤ rStar := le_csInf hSr_ne (by rintro _ ⟨s, _, rfl⟩; exact s.hr)
  have hrStar_le : ∀ s ∈ S, rStar ≤ s.r := fun s hs => csInf_le hSr_bdd ⟨s, hs, rfl⟩
  have ha_width : aR - aL = 2 * rStar := by
    apply le_antisymm
    · have hhalf : (aR - aL) / 2 ≤ rStar := by
        apply le_csInf hSr_ne
        rintro _ ⟨s, hs, rfl⟩
        have h1 : s.x - s.r ≤ aL := le_csSup hSxl_bdd ⟨s, hs, rfl⟩
        have h2 : aR ≤ s.x + s.r := csInf_le hSxr_bdd ⟨s, hs, rfl⟩
        linarith
      linarith
    · have hge : aL + 2 * rStar ≤ aR := by
        apply le_csInf hSxr_ne
        rintro _ ⟨s₂, hs₂, rfl⟩
        have h1 : aL ≤ s₂.x + s₂.r - 2 * rStar := by
          apply csSup_le hSxl_ne
          rintro _ ⟨s₁, hs₁, rfl⟩
          obtain ⟨s₃, hs₃, h13, h23⟩ := hS_dir s₁ hs₁ s₂ hs₂
          linarith [h13.1, h23.2.1, hrStar_le s₃ hs₃]
        linarith
      linarith
  have hb_width : bR - bL = 2 * rStar := by
    apply le_antisymm
    · have hhalf : (bR - bL) / 2 ≤ rStar := by
        apply le_csInf hSr_ne
        rintro _ ⟨s, hs, rfl⟩
        have h1 : s.y - s.r ≤ bL := le_csSup hSyl_bdd ⟨s, hs, rfl⟩
        have h2 : bR ≤ s.y + s.r := csInf_le hSyr_bdd ⟨s, hs, rfl⟩
        linarith
      linarith
    · have hge : bL + 2 * rStar ≤ bR := by
        apply le_csInf hSyr_ne
        rintro _ ⟨s₂, hs₂, rfl⟩
        have h1 : bL ≤ s₂.y + s₂.r - 2 * rStar := by
          apply csSup_le hSyl_ne
          rintro _ ⟨s₁, hs₁, rfl⟩
          obtain ⟨s₃, hs₃, h13, h23⟩ := hS_dir s₁ hs₁ s₂ hs₂
          linarith [h13.2.2.1, h23.2.2.2, hrStar_le s₃ hs₃]
        linarith
      linarith
  let xStar := (aL + aR) / 2
  let yStar := (bL + bR) / 2
  have hx₀ : 0 ≤ xStar := by
    have h1 : rStar - xStar ≤ rStar := by
      apply le_csInf hSr_ne
      rintro _ ⟨s, hs, rfl⟩
      have hL : s.x - s.r ≤ aL := le_csSup hSxl_bdd ⟨s, hs, rfl⟩
      dsimp only [xStar]; linarith [s.hx₀, ha_width]
    linarith
  have hx₁ : xStar ≤ 1 := by
    have h1 : xStar - 1 + rStar ≤ rStar := by
      apply le_csInf hSr_ne
      rintro _ ⟨s, hs, rfl⟩
      have hR : aR ≤ s.x + s.r := csInf_le hSxr_bdd ⟨s, hs, rfl⟩
      dsimp only [xStar]; linarith [s.hx₁, ha_width]
    linarith
  have hy₀ : 0 ≤ yStar := by
    have h1 : rStar - yStar ≤ rStar := by
      apply le_csInf hSr_ne
      rintro _ ⟨s, hs, rfl⟩
      have hL : s.y - s.r ≤ bL := le_csSup hSyl_bdd ⟨s, hs, rfl⟩
      dsimp only [yStar]; linarith [s.hy₀, hb_width]
    linarith
  have hy₁ : yStar ≤ 1 := by
    have h1 : yStar - 1 + rStar ≤ rStar := by
      apply le_csInf hSr_ne
      rintro _ ⟨s, hs, rfl⟩
      have hR : bR ≤ s.y + s.r := csInf_le hSyr_bdd ⟨s, hs, rfl⟩
      dsimp only [yStar]; linarith [s.hy₁, hb_width]
    linarith
  let lub : Sq := ⟨xStar, yStar, rStar, hx₀, hx₁, hy₀, hy₁, hrStar_nonneg⟩
  have hxl : lub.x - lub.r = aL := by dsimp [lub, xStar]; linarith [ha_width]
  have hxr : lub.x + lub.r = aR := by dsimp [lub, xStar]; linarith [ha_width]
  have hyl : lub.y - lub.r = bL := by dsimp [lub, yStar]; linarith [hb_width]
  have hyr : lub.y + lub.r = bR := by dsimp [lub, yStar]; linarith [hb_width]
  refine ⟨lub, rfl, hxl, hxr, hyl, hyr, ⟨?_, ?_⟩⟩
  · intro s hs
    exact ⟨by rw [hxl]; exact le_csSup hSxl_bdd ⟨s, hs, rfl⟩,
           by rw [hxr]; exact csInf_le hSxr_bdd ⟨s, hs, rfl⟩,
           by rw [hyl]; exact le_csSup hSyl_bdd ⟨s, hs, rfl⟩,
           by rw [hyr]; exact csInf_le hSyr_bdd ⟨s, hs, rfl⟩⟩
  · intro u hu
    refine ⟨?_, ?_, ?_, ?_⟩
    · rw [hxl]; exact csSup_le hSxl_ne (by rintro _ ⟨s, hs, rfl⟩; exact (hu hs).1)
    · rw [hxr]; exact le_csInf hSxr_ne (by rintro _ ⟨s, hs, rfl⟩; exact (hu hs).2.1)
    · rw [hyl]; exact csSup_le hSyl_ne (by rintro _ ⟨s, hs, rfl⟩; exact (hu hs).2.2.1)
    · rw [hyr]; exact le_csInf hSyr_ne (by rintro _ ⟨s, hs, rfl⟩; exact (hu hs).2.2.2)

private lemma isDCPO_P : Opit1GeneralContinuaAlgCp.IsDCPO P := by
  intro D hD_ne hD_dir
  by_cases hbot : ∀ d ∈ D, d = (⊥ : P)
  · refine ⟨⊥, ?_, ?_⟩
    · intro d hd; rw [hbot d hd]
    · intro u _; exact bot_le
  · push Not at hbot
    obtain ⟨d₀, hd₀, hd₀_ne⟩ := hbot
    induction d₀ using WithBot.recBotCoe with
    | bot => exact absurd rfl hd₀_ne
    | coe s₀ =>
      let S : Set Sq := {s : Sq | (s : P) ∈ D}
      have hS_ne : S.Nonempty := ⟨s₀, hd₀⟩
      have hS_dir : DirectedOn (· ≤ ·) S := by
        intro a ha b hb
        obtain ⟨c, hc, hac, hbc⟩ := hD_dir (a : P) ha (b : P) hb
        induction c using WithBot.recBotCoe with
        | bot => exact absurd hac (not_le_of_gt (WithBot.bot_lt_coe a))
        | coe s => exact ⟨s, hc, WithBot.coe_le_coe.mp hac, WithBot.coe_le_coe.mp hbc⟩
      obtain ⟨lub, _, _, _, _, _, hLub⟩ := exists_sqDirectedSup S hS_ne hS_dir
      refine ⟨(lub : P), ?_, ?_⟩
      · intro d hd
        induction d using WithBot.recBotCoe with
        | bot => exact bot_le
        | coe s => exact WithBot.coe_le_coe.mpr (hLub.1 hd)
      · intro u hu
        induction u using WithBot.recBotCoe with
        | bot => exact absurd (hu hd₀) (not_le_of_gt (WithBot.bot_lt_coe s₀))
        | coe t =>
          exact WithBot.coe_le_coe.mpr (hLub.2 fun s hs => WithBot.coe_le_coe.mp (hu hs))

private lemma exists_mem_r_lt_of_isLUB {D : Set P} (hD_dir : DirectedOn (· ≤ ·) D)
    {s : Sq} (hLUB : IsLUB D (s : P)) {ε : ℝ} (hε : 0 < ε) :
    ∃ a : Sq, (a : P) ∈ D ∧ a.r < s.r + ε := by
  let S : Set Sq := {a : Sq | (a : P) ∈ D}
  have hS_ne : S.Nonempty := by
    by_contra h
    rw [Set.not_nonempty_iff_eq_empty] at h
    have hle : (s : P) ≤ ⊥ := hLUB.2 fun d hd => by
      induction d using WithBot.recBotCoe with
      | bot => exact le_rfl
      | coe a => exfalso; exact (Set.eq_empty_iff_forall_notMem.mp h a) hd
    exact absurd hle (not_le_of_gt (WithBot.bot_lt_coe s))
  have hS_dir : DirectedOn (· ≤ ·) S := by
    intro a ha b hb
    obtain ⟨c, hc, hac, hbc⟩ := hD_dir (a : P) ha (b : P) hb
    induction c using WithBot.recBotCoe with
    | bot => exact absurd hac (not_le_of_gt (WithBot.bot_lt_coe a))
    | coe u => exact ⟨u, hc, WithBot.coe_le_coe.mp hac, WithBot.coe_le_coe.mp hbc⟩
  obtain ⟨lub, hr_eq, _, _, _, _, hLub⟩ := exists_sqDirectedSup S hS_ne hS_dir
  have hLubP : IsLUB D (lub : P) := by
    refine ⟨?_, ?_⟩
    · intro d hd
      induction d using WithBot.recBotCoe with
      | bot => exact bot_le
      | coe a => exact WithBot.coe_le_coe.mpr (hLub.1 hd)
    · intro u hu
      obtain ⟨a₀, ha₀⟩ := hS_ne
      induction u using WithBot.recBotCoe with
      | bot => exact absurd (hu ha₀) (not_le_of_gt (WithBot.bot_lt_coe a₀))
      | coe t => exact WithBot.coe_le_coe.mpr (hLub.2 fun a ha => WithBot.coe_le_coe.mp (hu ha))
  have hs_eq : s = lub := WithBot.coe_injective (hLUB.unique hLubP)
  by_contra hall
  push Not at hall
  have hge : s.r + ε ≤ lub.r := by
    rw [hr_eq]
    obtain ⟨a₀, ha₀⟩ := hS_ne
    exact le_csInf ⟨a₀.r, a₀, ha₀, rfl⟩ (by rintro _ ⟨a, ha, rfl⟩; exact hall a ha)
  rw [hs_eq] at hge
  linarith

/-! ### Part 3: `P` is finitely separated (an FS-domain) -/

private def shiftSq (s : Sq) (ε : ℝ) (hε : 0 ≤ ε) : Sq :=
  ⟨s.x, s.y, s.r + ε, s.hx₀, s.hx₁, s.hy₀, s.hy₁, by linarith [s.hr]⟩

private def approxMap (n : ℕ) : P → P
  | ⊥ => ⊥
  | (s : Sq) =>
    if s.r < (n : ℝ) + 1 then
      (shiftSq s (1 / ((n : ℝ) + 1)) (by positivity) : P)
    else ⊥

private lemma approxMap_le_id (n : ℕ) (p : P) : approxMap n p ≤ p := by
  induction p using WithBot.recBotCoe with
  | bot => exact le_rfl
  | coe s =>
    dsimp [approxMap]
    split_ifs
    · have hpos : (0 : ℝ) ≤ 1 / ((n : ℝ) + 1) := by positivity
      exact WithBot.coe_le_coe.mpr (sq_le_of_abs
        (by dsimp [shiftSq]; rw [sub_self, abs_zero, zero_add]; linarith)
        (by dsimp [shiftSq]; rw [sub_self, abs_zero, zero_add]; linarith))
    · exact bot_le

private lemma approxMap_mono_idx {n m : ℕ} (hnm : n ≤ m) (p : P) :
    approxMap n p ≤ approxMap m p := by
  induction p using WithBot.recBotCoe with
  | bot => exact le_rfl
  | coe s =>
    dsimp [approxMap]
    split_ifs with h1 h2
    · have hnm' : (n : ℝ) + 1 ≤ (m : ℝ) + 1 := by exact_mod_cast Nat.add_le_add_right hnm 1
      have hdiv : 1 / ((m : ℝ) + 1) ≤ 1 / ((n : ℝ) + 1) :=
        one_div_le_one_div_of_le (by positivity) hnm'
      exact WithBot.coe_le_coe.mpr
        (sq_le_of_abs
          (by dsimp [shiftSq]; rw [sub_self, abs_zero, zero_add]; linarith)
          (by dsimp [shiftSq]; rw [sub_self, abs_zero, zero_add]; linarith))
    · exfalso
      have hnm' : (n : ℝ) + 1 ≤ (m : ℝ) + 1 := by exact_mod_cast Nat.add_le_add_right hnm 1
      linarith
    · exact bot_le
    · exact le_rfl

private lemma approxMap_scottContinuous (n : ℕ) :
    Opit1GeneralContinuaAlgCp.IsScottContinuous (approxMap n) := by
  have hmono : Monotone (approxMap n) := by
    intro p₁ p₂ h₁₂
    induction p₁ using WithBot.recBotCoe with
    | bot => exact bot_le
    | coe s₁ =>
      induction p₂ using WithBot.recBotCoe with
      | bot => exact absurd h₁₂ (not_le_of_gt (WithBot.bot_lt_coe s₁))
      | coe s₂ =>
        have hs : s₁ ≤ s₂ := WithBot.coe_le_coe.mp h₁₂
        have hr : s₂.r ≤ s₁.r := sq_le_r hs
        dsimp [approxMap]
        split_ifs with h1 h2
        · refine WithBot.coe_le_coe.mpr ⟨?_, ?_, ?_, ?_⟩
          · dsimp [shiftSq]; linarith [hs.1]
          · dsimp [shiftSq]; linarith [hs.2.1]
          · dsimp [shiftSq]; linarith [hs.2.2.1]
          · dsimp [shiftSq]; linarith [hs.2.2.2]
        · exfalso; linarith
        · exact bot_le
        · exact le_rfl
  refine ⟨hmono, fun D _ hD_dir u hLUB => ⟨?_, ?_⟩⟩
  · rintro _ ⟨d, hd, rfl⟩
    exact hmono (hLUB.1 hd)
  · intro v hv
    induction u using WithBot.recBotCoe with
    | bot => exact bot_le
    | coe s =>
      dsimp [approxMap]
      split_ifs with hs_lt
      · let ε : ℝ := 1 / ((n : ℝ) + 1)
        let S : Set Sq := {a : Sq | (a : P) ∈ D}
        obtain ⟨a₀, ha₀, ha₀_lt⟩ :=
          exists_mem_r_lt_of_isLUB hD_dir hLUB (show 0 < (n : ℝ) + 1 - s.r by linarith)
        have ha₀_r : a₀.r < (n : ℝ) + 1 := by linarith
        have ha₀_le : approxMap n (a₀ : P) ≤ v := hv ⟨(a₀ : P), ha₀, rfl⟩
        have hfa₀ : approxMap n (a₀ : P) = (shiftSq a₀ ε (by positivity) : P) := by
          dsimp [approxMap, ε]; simp only [ha₀_r, ↓reduceIte]
        rw [hfa₀] at ha₀_le
        induction v using WithBot.recBotCoe with
        | bot => exact absurd ha₀_le (not_le_of_gt (WithBot.bot_lt_coe _))
        | coe t =>
          have hS_ne : S.Nonempty := ⟨a₀, ha₀⟩
          have hS_dir : DirectedOn (· ≤ ·) S := by
            intro a ha b hb
            obtain ⟨c, hc, hac, hbc⟩ := hD_dir (a : P) ha (b : P) hb
            induction c using WithBot.recBotCoe with
            | bot => exact absurd hac (not_le_of_gt (WithBot.bot_lt_coe a))
            | coe w => exact ⟨w, hc, WithBot.coe_le_coe.mp hac, WithBot.coe_le_coe.mp hbc⟩
          obtain ⟨lub, _, hxl, hxr, hyl, hyr, hLub⟩ := exists_sqDirectedSup S hS_ne hS_dir
          have hLubP : IsLUB D (lub : P) := by
            refine ⟨?_, ?_⟩
            · intro d hd
              induction d using WithBot.recBotCoe with
              | bot => exact bot_le
              | coe a => exact WithBot.coe_le_coe.mpr (hLub.1 hd)
            · intro w hw
              induction w using WithBot.recBotCoe with
              | bot => exact absurd (hw ha₀) (not_le_of_gt (WithBot.bot_lt_coe a₀))
              | coe w' =>
                exact WithBot.coe_le_coe.mpr (hLub.2 fun a ha => WithBot.coe_le_coe.mp (hw ha))
          have hs_eq : s = lub := WithBot.coe_injective (hLUB.unique hLubP)
          have hbound : ∀ a ∈ S,
              a.x - a.r ≤ t.x - t.r + ε ∧ t.x + t.r - ε ≤ a.x + a.r ∧
              a.y - a.r ≤ t.y - t.r + ε ∧ t.y + t.r - ε ≤ a.y + a.r := by
            intro a ha
            obtain ⟨b, hb, hab, ha₀b⟩ := hS_dir a ha a₀ ha₀
            have hb_lt : b.r < (n : ℝ) + 1 := lt_of_le_of_lt (sq_le_r ha₀b) ha₀_r
            have hfb : approxMap n (b : P) ≤ (t : P) := hv ⟨(b : P), hb, rfl⟩
            have hfb_eq : approxMap n (b : P) = (shiftSq b ε (by positivity) : P) := by
              dsimp [approxMap, ε]; simp only [hb_lt, ↓reduceIte]
            rw [hfb_eq] at hfb
            have hbt : shiftSq b ε (by positivity) ≤ t := WithBot.coe_le_coe.mp hfb
            have hbt1 : b.x - (b.r + ε) ≤ t.x - t.r := hbt.1
            have hbt2 : t.x + t.r ≤ b.x + (b.r + ε) := hbt.2.1
            have hbt3 : b.y - (b.r + ε) ≤ t.y - t.r := hbt.2.2.1
            have hbt4 : t.y + t.r ≤ b.y + (b.r + ε) := hbt.2.2.2
            exact ⟨by linarith [hab.1], by linarith [hab.2.1],
                   by linarith [hab.2.2.1], by linarith [hab.2.2.2]⟩
          rw [hs_eq]
          refine WithBot.coe_le_coe.mpr ⟨?_, ?_, ?_, ?_⟩
          · dsimp [shiftSq]
            have h1 : lub.x - lub.r ≤ t.x - t.r + ε := by
              rw [hxl]
              exact csSup_le ⟨a₀.x - a₀.r, a₀, ha₀, rfl⟩
                (by rintro _ ⟨a, ha, rfl⟩; exact (hbound a ha).1)
            linarith
          · dsimp [shiftSq]
            have h1 : t.x + t.r - ε ≤ lub.x + lub.r := by
              rw [hxr]
              exact le_csInf ⟨a₀.x + a₀.r, a₀, ha₀, rfl⟩
                (by rintro _ ⟨a, ha, rfl⟩; exact (hbound a ha).2.1)
            linarith
          · dsimp [shiftSq]
            have h1 : lub.y - lub.r ≤ t.y - t.r + ε := by
              rw [hyl]
              exact csSup_le ⟨a₀.y - a₀.r, a₀, ha₀, rfl⟩
                (by rintro _ ⟨a, ha, rfl⟩; exact (hbound a ha).2.2.1)
            linarith
          · dsimp [shiftSq]
            have h1 : t.y + t.r - ε ≤ lub.y + lub.r := by
              rw [hyr]
              exact le_csInf ⟨a₀.y + a₀.r, a₀, ha₀, rfl⟩
                (by rintro _ ⟨a, ha, rfl⟩; exact (hbound a ha).2.2.2)
            linarith
      · exact bot_le

private lemma approxMap_finitelySeparated (n : ℕ) :
    ∃ M : Finset P, ∀ p : P, ∃ m ∈ M, approxMap n p ≤ m ∧ m ≤ p := by
  classical
  let K : ℕ := 2 * (n + 1)
  let L : ℕ := 2 * (n + 1) * (n + 1) + 2
  have hK_pos : (0 : ℝ) < (K : ℝ) := by positivity
  let mkGrid : Fin (K + 1) × Fin (K + 1) × Fin (L + 1) → P := fun ⟨kx, ky, lr⟩ =>
    ((⟨(kx.val : ℝ) / (K : ℝ), (ky.val : ℝ) / (K : ℝ), (lr.val : ℝ) / (K : ℝ),
      by positivity,
      (div_le_one hK_pos).mpr (by exact_mod_cast Nat.le_of_lt_succ kx.isLt),
      by positivity,
      (div_le_one hK_pos).mpr (by exact_mod_cast Nat.le_of_lt_succ ky.isLt),
      by positivity⟩ : Sq) : P)
  refine ⟨insert (⊥ : P) (Finset.univ.image mkGrid), fun p => ?_⟩
  induction p using WithBot.recBotCoe with
  | bot => exact ⟨⊥, mem_insert_self _ _, le_rfl, le_rfl⟩
  | coe s =>
    by_cases hlt : s.r < (n : ℝ) + 1
    · let kx_nat := Nat.floor (s.x * (K : ℝ) + 1 / 2)
      let ky_nat := Nat.floor (s.y * (K : ℝ) + 1 / 2)
      let lr_nat := Nat.floor (s.r * (K : ℝ) + 3 / 2)
      have hkx_lt : kx_nat < K + 1 := by
        refine (Nat.floor_lt (by linarith [mul_nonneg s.hx₀ hK_pos.le])).mpr ?_
        push_cast; nlinarith [s.hx₁]
      have hky_lt : ky_nat < K + 1 := by
        refine (Nat.floor_lt (by linarith [mul_nonneg s.hy₀ hK_pos.le])).mpr ?_
        push_cast; nlinarith [s.hy₁]
      have hlr_lt : lr_nat < L + 1 := by
        refine (Nat.floor_lt (by linarith [mul_nonneg s.hr hK_pos.le])).mpr ?_
        have hK_eq : (K : ℝ) = 2 * ((n : ℝ) + 1) := by dsimp [K]; push_cast; ring
        have hL_eq : (L : ℝ) = 2 * ((n : ℝ) + 1) * ((n : ℝ) + 1) + 2 := by
          dsimp [L]; push_cast; ring
        push_cast; rw [hL_eq, hK_eq] at *; nlinarith
      let idx : Fin (K + 1) × Fin (K + 1) × Fin (L + 1) :=
        (⟨kx_nat, hkx_lt⟩, ⟨ky_nat, hky_lt⟩, ⟨lr_nat, hlr_lt⟩)
      refine ⟨mkGrid idx, mem_insert_of_mem (mem_image_of_mem mkGrid (mem_univ idx)), ?_, ?_⟩
      · have hkx1 : (kx_nat : ℝ) ≤ s.x * (K : ℝ) + 1 / 2 :=
          Nat.floor_le (by linarith [mul_nonneg s.hx₀ hK_pos.le])
        have hkx2 : s.x * (K : ℝ) + 1 / 2 < (kx_nat : ℝ) + 1 := Nat.lt_floor_add_one _
        have hky1 : (ky_nat : ℝ) ≤ s.y * (K : ℝ) + 1 / 2 :=
          Nat.floor_le (by linarith [mul_nonneg s.hy₀ hK_pos.le])
        have hky2 : s.y * (K : ℝ) + 1 / 2 < (ky_nat : ℝ) + 1 := Nat.lt_floor_add_one _
        have hlr1 : (lr_nat : ℝ) ≤ s.r * (K : ℝ) + 3 / 2 :=
          Nat.floor_le (by linarith [mul_nonneg s.hr hK_pos.le])
        have hK_eq : (K : ℝ) = 2 * ((n : ℝ) + 1) := by dsimp [K]; push_cast; ring
        have hdx : |s.x - (kx_nat : ℝ) / (K : ℝ)| ≤ 1 / (2 * (K : ℝ)) := by
          rw [abs_le]
          constructor
          · have hdiv : (s.x * (K : ℝ) + 1 / 2) / (K : ℝ) = s.x + 1 / (2 * (K : ℝ)) := by
              field_simp
            have : (kx_nat : ℝ) / (K : ℝ) ≤ (s.x * (K : ℝ) + 1 / 2) / (K : ℝ) :=
              div_le_div_of_nonneg_right hkx1 hK_pos.le
            linarith
          · have hdiv : (s.x * (K : ℝ) - 1 / 2) / (K : ℝ) = s.x - 1 / (2 * (K : ℝ)) := by
              field_simp
            have : (s.x * (K : ℝ) - 1 / 2) / (K : ℝ) ≤ (kx_nat : ℝ) / (K : ℝ) :=
              div_le_div_of_nonneg_right (by linarith) hK_pos.le
            linarith
        have hdy : |s.y - (ky_nat : ℝ) / (K : ℝ)| ≤ 1 / (2 * (K : ℝ)) := by
          rw [abs_le]
          constructor
          · have hdiv : (s.y * (K : ℝ) + 1 / 2) / (K : ℝ) = s.y + 1 / (2 * (K : ℝ)) := by
              field_simp
            have : (ky_nat : ℝ) / (K : ℝ) ≤ (s.y * (K : ℝ) + 1 / 2) / (K : ℝ) :=
              div_le_div_of_nonneg_right hky1 hK_pos.le
            linarith
          · have hdiv : (s.y * (K : ℝ) - 1 / 2) / (K : ℝ) = s.y - 1 / (2 * (K : ℝ)) := by
              field_simp
            have : (s.y * (K : ℝ) - 1 / 2) / (K : ℝ) ≤ (ky_nat : ℝ) / (K : ℝ) :=
              div_le_div_of_nonneg_right (by linarith) hK_pos.le
            linarith
        have hrr : (lr_nat : ℝ) / (K : ℝ) ≤ s.r + 3 / (2 * (K : ℝ)) := by
          have hdiv : (s.r * (K : ℝ) + 3 / 2) / (K : ℝ) = s.r + 3 / (2 * (K : ℝ)) := by
            field_simp
          have : (lr_nat : ℝ) / (K : ℝ) ≤ (s.r * (K : ℝ) + 3 / 2) / (K : ℝ) :=
            div_le_div_of_nonneg_right hlr1 hK_pos.le
          linarith
        have hstep : 1 / (2 * (K : ℝ)) + 3 / (2 * (K : ℝ)) = 1 / ((n : ℝ) + 1) := by
          rw [hK_eq]; field_simp; ring
        dsimp [approxMap]
        simp only [hlt, ↓reduceIte]
        exact WithBot.coe_le_coe.mpr (sq_le_of_abs
          (by dsimp [shiftSq, mkGrid, idx]; linarith)
          (by dsimp [shiftSq, mkGrid, idx]; linarith))
      · have hkx1 : (kx_nat : ℝ) ≤ s.x * (K : ℝ) + 1 / 2 :=
          Nat.floor_le (by linarith [mul_nonneg s.hx₀ hK_pos.le])
        have hkx2 : s.x * (K : ℝ) + 1 / 2 < (kx_nat : ℝ) + 1 := Nat.lt_floor_add_one _
        have hky1 : (ky_nat : ℝ) ≤ s.y * (K : ℝ) + 1 / 2 :=
          Nat.floor_le (by linarith [mul_nonneg s.hy₀ hK_pos.le])
        have hky2 : s.y * (K : ℝ) + 1 / 2 < (ky_nat : ℝ) + 1 := Nat.lt_floor_add_one _
        have hlr2 : s.r * (K : ℝ) + 3 / 2 < (lr_nat : ℝ) + 1 := Nat.lt_floor_add_one _
        have hdx : |(kx_nat : ℝ) / (K : ℝ) - s.x| ≤ 1 / (2 * (K : ℝ)) := by
          rw [abs_le]
          constructor
          · have hdiv : (s.x * (K : ℝ) - 1 / 2) / (K : ℝ) = s.x - 1 / (2 * (K : ℝ)) := by
              field_simp
            have : (s.x * (K : ℝ) - 1 / 2) / (K : ℝ) ≤ (kx_nat : ℝ) / (K : ℝ) :=
              div_le_div_of_nonneg_right (by linarith) hK_pos.le
            linarith
          · have hdiv : (s.x * (K : ℝ) + 1 / 2) / (K : ℝ) = s.x + 1 / (2 * (K : ℝ)) := by
              field_simp
            have : (kx_nat : ℝ) / (K : ℝ) ≤ (s.x * (K : ℝ) + 1 / 2) / (K : ℝ) :=
              div_le_div_of_nonneg_right hkx1 hK_pos.le
            linarith
        have hdy : |(ky_nat : ℝ) / (K : ℝ) - s.y| ≤ 1 / (2 * (K : ℝ)) := by
          rw [abs_le]
          constructor
          · have hdiv : (s.y * (K : ℝ) - 1 / 2) / (K : ℝ) = s.y - 1 / (2 * (K : ℝ)) := by
              field_simp
            have : (s.y * (K : ℝ) - 1 / 2) / (K : ℝ) ≤ (ky_nat : ℝ) / (K : ℝ) :=
              div_le_div_of_nonneg_right (by linarith) hK_pos.le
            linarith
          · have hdiv : (s.y * (K : ℝ) + 1 / 2) / (K : ℝ) = s.y + 1 / (2 * (K : ℝ)) := by
              field_simp
            have : (ky_nat : ℝ) / (K : ℝ) ≤ (s.y * (K : ℝ) + 1 / 2) / (K : ℝ) :=
              div_le_div_of_nonneg_right hky1 hK_pos.le
            linarith
        have hrr : s.r + 1 / (2 * (K : ℝ)) ≤ (lr_nat : ℝ) / (K : ℝ) := by
          have hdiv : (s.r * (K : ℝ) + 1 / 2) / (K : ℝ) = s.r + 1 / (2 * (K : ℝ)) := by
            field_simp
          have : (s.r * (K : ℝ) + 1 / 2) / (K : ℝ) ≤ (lr_nat : ℝ) / (K : ℝ) :=
            div_le_div_of_nonneg_right (by linarith) hK_pos.le
          linarith
        exact WithBot.coe_le_coe.mpr (sq_le_of_abs
          (by dsimp [mkGrid, idx]; linarith)
          (by dsimp [mkGrid, idx]; linarith))
    · refine ⟨⊥, mem_insert_self _ _, ?_, bot_le⟩
      dsimp [approxMap]
      simp only [hlt, ↓reduceIte, le_rfl]

private lemma le_of_forall_sub_inv_le {a b : ℝ} {n₀ : ℕ}
    (h : ∀ n : ℕ, n₀ ≤ n → a - 1 / ((n : ℝ) + 1) ≤ b) : a ≤ b := by
  by_contra hlt
  push Not at hlt
  have hpos : 0 < a - b := by linarith
  let n := max n₀ (Nat.floor (1 / (a - b)))
  have hn₀ : n₀ ≤ n := le_max_left _ _
  have hlt1 : 1 / (a - b) < (n : ℝ) + 1 := by
    have h1 : 1 / (a - b) < (Nat.floor (1 / (a - b)) : ℝ) + 1 := Nat.lt_floor_add_one _
    have h2 : (Nat.floor (1 / (a - b)) : ℝ) ≤ (n : ℝ) := by exact_mod_cast le_max_right n₀ _
    linarith
  have hinv : 1 / ((n : ℝ) + 1) < a - b := by
    rw [div_lt_iff₀ (by positivity)]
    have hmul : 1 < (a - b) * ((n : ℝ) + 1) := by
      rwa [div_lt_iff₀ hpos, mul_comm] at hlt1
    linarith
  linarith [h n hn₀]

private lemma isFinitelySeparatedDCPO_P :
    Opit1GeneralContinuaAlgCp.IsFinitelySeparatedDCPO P := by
  refine ⟨isDCPO_P, ⟨⊥, fun _ => bot_le⟩, Set.range approxMap, ⟨approxMap 0, 0, rfl⟩,
    ?_, ?_, ?_⟩
  · rintro _ ⟨n, rfl⟩
    exact ⟨approxMap_scottContinuous n, approxMap_finitelySeparated n⟩
  · rintro _ ⟨n, rfl⟩ _ ⟨m, rfl⟩
    exact ⟨approxMap (max n m), ⟨max n m, rfl⟩,
      fun p => ⟨approxMap_mono_idx (le_max_left n m) p,
                approxMap_mono_idx (le_max_right n m) p⟩⟩
  · intro p
    refine ⟨?_, ?_⟩
    · rintro _ ⟨_, ⟨n, rfl⟩, rfl⟩
      exact approxMap_le_id n p
    · intro u hu
      induction p using WithBot.recBotCoe with
      | bot => exact bot_le
      | coe s =>
        let n₀ : ℕ := Nat.floor s.r
        have hge : ∀ n : ℕ, n₀ ≤ n →
            (shiftSq s (1 / ((n : ℝ) + 1)) (by positivity) : P) ≤ u := by
          intro n hn
          have hlt : s.r < (n : ℝ) + 1 := by
            have h1 : s.r < (n₀ : ℝ) + 1 := Nat.lt_floor_add_one s.r
            have h2 : (n₀ : ℝ) ≤ (n : ℝ) := by exact_mod_cast hn
            linarith
          have hmem : approxMap n (s : P) ≤ u := hu ⟨approxMap n, ⟨n, rfl⟩, rfl⟩
          dsimp [approxMap] at hmem
          simpa only [hlt, ↓reduceIte] using hmem
        induction u using WithBot.recBotCoe with
        | bot =>
          exact absurd (hge n₀ le_rfl) (not_le_of_gt (WithBot.bot_lt_coe _))
        | coe t =>
          have hstep : ∀ n : ℕ, n₀ ≤ n →
              shiftSq s (1 / ((n : ℝ) + 1)) (by positivity) ≤ t :=
            fun n hn => WithBot.coe_le_coe.mp (hge n hn)
          refine WithBot.coe_le_coe.mpr ⟨?_, ?_, ?_, ?_⟩
          · exact le_of_forall_sub_inv_le (n₀ := n₀) fun n hn => by
              have := (hstep n hn).1; dsimp [shiftSq] at this; linarith
          · exact le_of_forall_sub_inv_le (n₀ := n₀) fun n hn => by
              have := (hstep n hn).2.1; dsimp [shiftSq] at this; linarith
          · exact le_of_forall_sub_inv_le (n₀ := n₀) fun n hn => by
              have := (hstep n hn).2.2.1; dsimp [shiftSq] at this; linarith
          · exact le_of_forall_sub_inv_le (n₀ := n₀) fun n hn => by
              have := (hstep n hn).2.2.2; dsimp [shiftSq] at this; linarith

/-! ### Part 4: Elementary utilities for finite chains and dyadic grids -/

/-- Insert an element into a strictly increasing list when it is comparable to every entry. -/
private def insertChain {α : Type*} [PartialOrder α] (a : α) : List α → List α
  | [] => [a]
  | b :: l =>
    haveI := Classical.decRel (α := α) (· < ·)
    if a < b then a :: b :: l else b :: insertChain a l

private lemma mem_insertChain {α : Type*} [PartialOrder α] (a : α) (l : List α) (x : α) :
    x ∈ insertChain a l ↔ x = a ∨ x ∈ l := by
  induction l with
  | nil => simp only [insertChain, List.mem_cons, List.not_mem_nil, or_false]
  | cons b t ih =>
    dsimp [insertChain]
    split_ifs
    · simp only [List.mem_cons]
    · simp only [List.mem_cons, ih, or_left_comm]

private lemma pairwise_insertChain {α : Type*} [PartialOrder α] (a : α) (l : List α)
    (hl : l.Pairwise (· < ·)) (hcomp : ∀ b ∈ l, a < b ∨ b < a) :
    (insertChain a l).Pairwise (· < ·) := by
  induction l with
  | nil => simp [insertChain]
  | cons b t ih =>
    dsimp [insertChain]
    have hbt : ∀ c ∈ t, b < c := (List.pairwise_cons.mp hl).1
    have ht : t.Pairwise (· < ·) := (List.pairwise_cons.mp hl).2
    split_ifs with hab
    · refine List.pairwise_cons.mpr ⟨?_, hl⟩
      intro c hc
      rcases List.mem_cons.mp hc with rfl | hct
      · exact hab
      · exact hab.trans (hbt c hct)
    · have hba : b < a := (hcomp b (List.mem_cons_self ..)).resolve_left hab
      refine List.pairwise_cons.mpr ⟨?_, ih ht (fun c hc => hcomp c (List.mem_cons_of_mem b hc))⟩
      intro c hc
      rcases (mem_insertChain a t c).mp hc with rfl | hct
      · exact hba
      · exact hbt c hct

/-- Any finite totally ordered subset of a poset can be listed in strictly increasing order. -/
private lemma exists_sorted_chain {α : Type*} [PartialOrder α] (S : Finset α)
    (hlin : ∀ a ∈ S, ∀ b ∈ S, a ≤ b ∨ b ≤ a) :
    ∃ l : List α, l.Pairwise (· < ·) ∧ ∀ a, a ∈ l ↔ a ∈ S := by
  classical
  induction S using Finset.induction_on with
  | empty => exact ⟨[], List.Pairwise.nil, by simp⟩
  | @insert a T ha ih =>
    have hTlin : ∀ x ∈ T, ∀ y ∈ T, x ≤ y ∨ y ≤ x :=
      fun x hx y hy => hlin x (mem_insert_of_mem hx) y (mem_insert_of_mem hy)
    obtain ⟨l, hl, hmem⟩ := ih hTlin
    have hcomp : ∀ b ∈ l, a < b ∨ b < a := by
      intro b hb
      have hbT : b ∈ T := (hmem b).mp hb
      have hne : a ≠ b := fun h => ha (h ▸ hbT)
      rcases hlin a (mem_insert_self _ _) b (mem_insert_of_mem hbT) with h | h
      · exact Or.inl (lt_of_le_of_ne h hne)
      · exact Or.inr (lt_of_le_of_ne h hne.symm)
    refine ⟨insertChain a l, pairwise_insertChain a l hl hcomp, fun x => ?_⟩
    rw [mem_insertChain, hmem, mem_insert]

/-- A point in the unit square `[0, 1]²`. -/
private structure Pt : Type where
  x : ℝ
  y : ℝ
  hx₀ : 0 ≤ x
  hx₁ : x ≤ 1
  hy₀ : 0 ≤ y
  hy₁ : y ≤ 1

private def mkSq (v : Pt) (r : ℝ) : Sq :=
  ⟨v.x, v.y, max r 0, v.hx₀, v.hx₁, v.hy₀, v.hy₁, le_max_right r 0⟩

private def phi (F : Sq → Sq) (q : Sq) (v : Pt) : ℝ :=
  sSup (insert (0 : ℝ) {r : ℝ | 0 ≤ r ∧ r ≤ 1 ∧ q ≤ F (mkSq v r)})

private def psi (F : Sq → Sq) (q : Sq) (v : Pt) : ℝ :=
  sSup (insert (0 : ℝ) {r : ℝ | 0 ≤ r ∧ r ≤ 1 ∧ q < F (mkSq v r)})

private def lam (F : Sq → Sq) (q : Sq) (v : Pt) : ℝ :=
  phi F q v - psi F q v

private lemma phi_bddAbove (F : Sq → Sq) (q : Sq) (v : Pt) :
    BddAbove (insert (0 : ℝ) {r : ℝ | 0 ≤ r ∧ r ≤ 1 ∧ q ≤ F (mkSq v r)}) := by
  refine ⟨1, ?_⟩
  rintro r (rfl | ⟨_, hr₁, _⟩)
  · norm_num
  · exact hr₁

private lemma psi_bddAbove (F : Sq → Sq) (q : Sq) (v : Pt) :
    BddAbove (insert (0 : ℝ) {r : ℝ | 0 ≤ r ∧ r ≤ 1 ∧ q < F (mkSq v r)}) := by
  refine ⟨1, ?_⟩
  rintro r (rfl | ⟨_, hr₁, _⟩)
  · norm_num
  · exact hr₁

private lemma phi_nonneg (F : Sq → Sq) (q : Sq) (v : Pt) : 0 ≤ phi F q v :=
  le_csSup (phi_bddAbove F q v) (Set.mem_insert 0 _)

private lemma psi_nonneg (F : Sq → Sq) (q : Sq) (v : Pt) : 0 ≤ psi F q v :=
  le_csSup (psi_bddAbove F q v) (Set.mem_insert 0 _)

private lemma phi_le_one (F : Sq → Sq) (q : Sq) (v : Pt) : phi F q v ≤ 1 := by
  apply csSup_le (Set.insert_nonempty 0 _)
  rintro r (rfl | ⟨_, hr₁, _⟩)
  · norm_num
  · exact hr₁

private lemma psi_le_phi (F : Sq → Sq) (q : Sq) (v : Pt) : psi F q v ≤ phi F q v := by
  apply csSup_le (Set.insert_nonempty 0 _)
  rintro r (rfl | ⟨hr₀, hr₁, hlt⟩)
  · exact phi_nonneg F q v
  · exact le_csSup (phi_bddAbove F q v) (Set.mem_insert_of_mem 0 ⟨hr₀, hr₁, hlt.le⟩)

private lemma lam_nonneg (F : Sq → Sq) (q : Sq) (v : Pt) : 0 ≤ lam F q v :=
  sub_nonneg.mpr (psi_le_phi F q v)

private lemma phi_lip (F : Sq → Sq)
    (hF_mono : ∀ a b : Sq, a.r ≤ 1 → b.r ≤ 1 → a ≤ b → F a ≤ F b)
    (q : Sq) (u v : Pt) :
    |phi F q u - phi F q v| ≤ max |u.x - v.x| |u.y - v.y| := by
  have half : ∀ a b : Pt, phi F q a - phi F q b ≤ max |a.x - b.x| |a.y - b.y| := by
    intro a b
    let d := max |a.x - b.x| |a.y - b.y|
    have hd₀ : 0 ≤ d := le_trans (abs_nonneg _) (le_max_left _ _)
    have hle : phi F q a ≤ phi F q b + d := by
      apply csSup_le (Set.insert_nonempty 0 _)
      rintro r (rfl | ⟨hr₀, hr₁, hq⟩)
      · linarith [phi_nonneg F q b]
      · by_cases hrd : r ≤ d
        · linarith [phi_nonneg F q b]
        · push Not at hrd
          have hsub₀ : 0 ≤ r - d := by linarith
          have hsub₁ : r - d ≤ 1 := by linarith
          have hsq : mkSq a r ≤ mkSq b (r - d) := by
            apply sq_le_of_abs
            · dsimp [mkSq]
              rw [max_eq_left hr₀, max_eq_left hsub₀]
              linarith [le_max_left |a.x - b.x| |a.y - b.y|]
            · dsimp [mkSq]
              rw [max_eq_left hr₀, max_eq_left hsub₀]
              linarith [le_max_right |a.x - b.x| |a.y - b.y|]
          have hmr1 : (mkSq a r).r ≤ 1 := by dsimp [mkSq]; rw [max_eq_left hr₀]; exact hr₁
          have hmr2 : (mkSq b (r - d)).r ≤ 1 := by
            dsimp [mkSq]; rw [max_eq_left hsub₀]; exact hsub₁
          have hqb : q ≤ F (mkSq b (r - d)) := hq.trans (hF_mono _ _ hmr1 hmr2 hsq)
          have hmem : r - d ≤ phi F q b :=
            le_csSup (phi_bddAbove F q b) (Set.mem_insert_of_mem 0 ⟨hsub₀, hsub₁, hqb⟩)
          linarith
    linarith
  rw [abs_le]
  refine ⟨?_, half u v⟩
  have hsym := half v u
  rw [abs_sub_comm v.x u.x, abs_sub_comm v.y u.y] at hsym
  linarith

private lemma psi_lip (F : Sq → Sq)
    (hF_mono : ∀ a b : Sq, a.r ≤ 1 → b.r ≤ 1 → a ≤ b → F a ≤ F b)
    (q : Sq) (u v : Pt) :
    |psi F q u - psi F q v| ≤ max |u.x - v.x| |u.y - v.y| := by
  have half : ∀ a b : Pt, psi F q a - psi F q b ≤ max |a.x - b.x| |a.y - b.y| := by
    intro a b
    let d := max |a.x - b.x| |a.y - b.y|
    have hd₀ : 0 ≤ d := le_trans (abs_nonneg _) (le_max_left _ _)
    have hle : psi F q a ≤ psi F q b + d := by
      apply csSup_le (Set.insert_nonempty 0 _)
      rintro r (rfl | ⟨hr₀, hr₁, hq⟩)
      · linarith [psi_nonneg F q b]
      · by_cases hrd : r ≤ d
        · linarith [psi_nonneg F q b]
        · push Not at hrd
          have hsub₀ : 0 ≤ r - d := by linarith
          have hsub₁ : r - d ≤ 1 := by linarith
          have hsq : mkSq a r ≤ mkSq b (r - d) := by
            apply sq_le_of_abs
            · dsimp [mkSq]
              rw [max_eq_left hr₀, max_eq_left hsub₀]
              linarith [le_max_left |a.x - b.x| |a.y - b.y|]
            · dsimp [mkSq]
              rw [max_eq_left hr₀, max_eq_left hsub₀]
              linarith [le_max_right |a.x - b.x| |a.y - b.y|]
          have hmr1 : (mkSq a r).r ≤ 1 := by dsimp [mkSq]; rw [max_eq_left hr₀]; exact hr₁
          have hmr2 : (mkSq b (r - d)).r ≤ 1 := by
            dsimp [mkSq]; rw [max_eq_left hsub₀]; exact hsub₁
          have hqb : q < F (mkSq b (r - d)) := lt_of_lt_of_le hq (hF_mono _ _ hmr1 hmr2 hsq)
          have hmem : r - d ≤ psi F q b :=
            le_csSup (psi_bddAbove F q b) (Set.mem_insert_of_mem 0 ⟨hsub₀, hsub₁, hqb⟩)
          linarith
    linarith
  rw [abs_le]
  refine ⟨?_, half u v⟩
  have hsym := half v u
  rw [abs_sub_comm v.x u.x, abs_sub_comm v.y u.y] at hsym
  linarith

private lemma lam_lip (F : Sq → Sq)
    (hF_mono : ∀ a b : Sq, a.r ≤ 1 → b.r ≤ 1 → a ≤ b → F a ≤ F b)
    (q : Sq) (u v : Pt) :
    |lam F q u - lam F q v| ≤ 2 * max |u.x - v.x| |u.y - v.y| := by
  have h1 := phi_lip F hF_mono q u v
  have h2 := psi_lip F hF_mono q u v
  have hsub : lam F q u - lam F q v = (phi F q u - phi F q v) - (psi F q u - psi F q v) := by
    dsimp [lam]; ring
  rw [hsub]
  calc |(phi F q u - phi F q v) - (psi F q u - psi F q v)|
      ≤ |phi F q u - phi F q v| + |psi F q u - psi F q v| := abs_sub _ _
    _ ≤ max |u.x - v.x| |u.y - v.y| + max |u.x - v.x| |u.y - v.y| := add_le_add h1 h2
    _ = 2 * max |u.x - v.x| |u.y - v.y| := by ring

/-- Adjacent-pair predicate along a list. -/
private def adjChain {α : Type*} (R : α → α → Prop) : List α → Prop
  | [] => True
  | [_] => True
  | a :: b :: rest => R a b ∧ adjChain R (b :: rest)

private lemma adjChain_of_getElem {α : Type*} {R : α → α → Prop} :
    ∀ (l : List α), (∀ (i : ℕ) (hi : i + 1 < l.length), R l[i] l[i + 1]) → adjChain R l
  | [], _ => trivial
  | [_], _ => trivial
  | a :: b :: rest, h =>
    ⟨h 0 (by simp), adjChain_of_getElem (b :: rest) fun i hi => h (i + 1) (by simpa using hi)⟩

private lemma adjChain_drop {α : Type*} {R : α → α → Prop} :
    ∀ (k : ℕ) (l : List α), adjChain R l → adjChain R (l.drop k)
  | 0, _, h => h
  | _ + 1, [], _ => trivial
  | _ + 1, [_], _ => by simp only [List.drop_succ_cons, List.drop_nil, adjChain]
  | k + 1, _ :: b :: rest, h => adjChain_drop k (b :: rest) h.2

/-- Telescoping of `lam` along a chain whose adjacent entries satisfy `psi a v = phi b v`. -/
private lemma list_sum_lam_telescope (F : Sq → Sq) (v : Pt) :
    ∀ (a : Sq) (rest : List Sq),
      adjChain (fun x y => psi F x v = phi F y v) (a :: rest) →
      psi F ((a :: rest).getLast (List.cons_ne_nil a rest)) v = 0 →
      ((a :: rest).map (fun q => lam F q v)).sum = phi F a v
  | a, [], _, hlast => by
    simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil, add_zero, lam]
    simp only [List.getLast_singleton] at hlast
    linarith
  | a, b :: rest, hchain, hlast => by
    have hab : psi F a v = phi F b v := hchain.1
    have hrest : adjChain (fun x y => psi F x v = phi F y v) (b :: rest) := hchain.2
    have hlast' : psi F ((b :: rest).getLast (List.cons_ne_nil b rest)) v = 0 := by
      simpa using hlast
    have ih := list_sum_lam_telescope F v b rest hrest hlast'
    simp only [List.map_cons, List.sum_cons] at ih ⊢
    dsimp [lam] at ih ⊢
    linarith

/-- Discrete horizontal and vertical differences across a 4-corner cell `(A, B, C, D)`. -/
private def dx (u : Pt → ℝ) (A B C D : Pt) : ℝ :=
  (u B + u D - u A - u C) / 2

private def dy (u : Pt → ℝ) (A B C D : Pt) : ℝ :=
  (u C + u D - u A - u B) / 2

private lemma abs_dx_add_abs_dy_le {u : Pt → ℝ} {A B C D : Pt} {h : ℝ}
    (hDA : |u D - u A| ≤ h) (hBC : |u B - u C| ≤ h) :
    |dx u A B C D| + |dy u A B C D| ≤ h := by
  have h1 := abs_le.mp hDA
  have h2 := abs_le.mp hBC
  dsimp [dx, dy]
  rcases abs_cases ((u B + u D - u A - u C) / 2) with ⟨h3, _⟩ | ⟨h3, _⟩ <;>
  rcases abs_cases ((u C + u D - u A - u B) / 2) with ⟨h4, _⟩ | ⟨h4, _⟩ <;>
  linarith

private lemma abs_dx_le_max {u : Pt → ℝ} {A B C D : Pt} {M : ℝ}
    (hA₀ : 0 ≤ u A) (hB₀ : 0 ≤ u B) (hC₀ : 0 ≤ u C) (hD₀ : 0 ≤ u D)
    (hA₁ : u A ≤ M) (hB₁ : u B ≤ M) (hC₁ : u C ≤ M) (hD₁ : u D ≤ M) :
    |dx u A B C D| ≤ M := by
  rw [abs_le]; dsimp [dx]; constructor <;> linarith

private lemma abs_dy_le_max {u : Pt → ℝ} {A B C D : Pt} {M : ℝ}
    (hA₀ : 0 ≤ u A) (hB₀ : 0 ≤ u B) (hC₀ : 0 ≤ u C) (hD₀ : 0 ≤ u D)
    (hA₁ : u A ≤ M) (hB₁ : u B ≤ M) (hC₁ : u C ≤ M) (hD₁ : u D ≤ M) :
    |dy u A B C D| ≤ M := by
  rw [abs_le]; dsimp [dy]; constructor <;> linarith

/-! ### Part 5: Abel summation helpers on a strictly increasing chain -/

private def abelDiff (F : Sq → Sq) (W : Sq → ℝ) : List Sq → Pt → ℝ
  | [], _ => 0
  | [_], _ => 0
  | q₀ :: q₁ :: rest, v => (W q₁ - W q₀) * phi F q₁ v + abelDiff F W (q₁ :: rest) v

private def lastLe (W : Sq → ℝ) : List Sq → Sq → ℝ
  | [], _ => 0
  | [q₀], _ => W q₀
  | q₀ :: q₁ :: rest, q =>
    haveI := Classical.dec (q₁ ≤ q)
    if q₁ ≤ q then lastLe W (q₁ :: rest) q else W q₀

private lemma lastLe_mem (W : Sq → ℝ) :
    ∀ (a : Sq) (rest : List Sq) (q : Sq), ∃ b ∈ (a :: rest), lastLe W (a :: rest) q = W b
  | a, [], _ => ⟨a, List.mem_cons_self .., rfl⟩
  | a, b :: rest, q => by
    dsimp [lastLe]
    split_ifs
    · obtain ⟨c, hc, heq⟩ := lastLe_mem W b rest q
      exact ⟨c, List.mem_cons_of_mem a hc, heq⟩
    · exact ⟨a, List.mem_cons_self .., rfl⟩

private lemma abelDiff_bound (F : Sq → Sq)
    (hF_mono : ∀ a b : Sq, a.r ≤ 1 → b.r ≤ 1 → a ≤ b → F a ≤ F b)
    (A B C D : Pt) (h : ℝ)
    (hDA : max |D.x - A.x| |D.y - A.y| ≤ h)
    (hBC : max |B.x - C.x| |B.y - C.y| ≤ h) :
    ∀ (a : Sq) (rest : List Sq),
      (a :: rest).Pairwise (· < ·) →
      dx (abelDiff F Sq.x (a :: rest)) A B C D + dy (abelDiff F Sq.y (a :: rest)) A B C D ≤
        (a.r - ((a :: rest).getLast (List.cons_ne_nil a rest)).r) * h
  | a, [], _ => by
    simp only [dx, abelDiff, add_zero, sub_self, zero_div, dy, List.getLast_singleton, zero_mul,
        Std.le_refl]
  | a, b :: rest, hpw => by
    have hab : a < b := (List.pairwise_cons.mp hpw).1 b (List.mem_cons_self ..)
    have hrest : (b :: rest).Pairwise (· < ·) := (List.pairwise_cons.mp hpw).2
    have ih := abelDiff_bound F hF_mono A B C D h hDA hBC b rest hrest
    have hdx_eq :
        dx (abelDiff F Sq.x (a :: b :: rest)) A B C D =
          (b.x - a.x) * dx (phi F b) A B C D + dx (abelDiff F Sq.x (b :: rest)) A B C D := by
      dsimp [dx, abelDiff]; ring
    have hdy_eq :
        dy (abelDiff F Sq.y (a :: b :: rest)) A B C D =
          (b.y - a.y) * dy (phi F b) A B C D + dy (abelDiff F Sq.y (b :: rest)) A B C D := by
      dsimp [dy, abelDiff]; ring
    have hphi_DA : |phi F b D - phi F b A| ≤ h := (phi_lip F hF_mono b D A).trans hDA
    have hphi_BC : |phi F b B - phi F b C| ≤ h := (phi_lip F hF_mono b B C).trans hBC
    have hlip : |dx (phi F b) A B C D| + |dy (phi F b) A B C D| ≤ h :=
      abs_dx_add_abs_dy_le hphi_DA hphi_BC
    have hrx : |b.x - a.x| ≤ a.r - b.r := by
      rw [abs_sub_comm]; exact sq_le_abs_x hab.le
    have hry : |b.y - a.y| ≤ a.r - b.r := by
      rw [abs_sub_comm]; exact sq_le_abs_y hab.le
    have hr_nonneg : 0 ≤ a.r - b.r := sub_nonneg.mpr (sq_le_r hab.le)
    have hhead :
        (b.x - a.x) * dx (phi F b) A B C D + (b.y - a.y) * dy (phi F b) A B C D ≤
          (a.r - b.r) * h := by
      have h1 : (b.x - a.x) * dx (phi F b) A B C D ≤
          (a.r - b.r) * |dx (phi F b) A B C D| := by
        calc (b.x - a.x) * dx (phi F b) A B C D
            ≤ |(b.x - a.x) * dx (phi F b) A B C D| := le_abs_self _
          _ = |b.x - a.x| * |dx (phi F b) A B C D| := abs_mul _ _
          _ ≤ (a.r - b.r) * |dx (phi F b) A B C D| :=
              mul_le_mul_of_nonneg_right hrx (abs_nonneg _)
      have h2 : (b.y - a.y) * dy (phi F b) A B C D ≤
          (a.r - b.r) * |dy (phi F b) A B C D| := by
        calc (b.y - a.y) * dy (phi F b) A B C D
            ≤ |(b.y - a.y) * dy (phi F b) A B C D| := le_abs_self _
          _ = |b.y - a.y| * |dy (phi F b) A B C D| := abs_mul _ _
          _ ≤ (a.r - b.r) * |dy (phi F b) A B C D| :=
              mul_le_mul_of_nonneg_right hry (abs_nonneg _)
      have h3 : (a.r - b.r) * (|dx (phi F b) A B C D| + |dy (phi F b) A B C D|) ≤
          (a.r - b.r) * h :=
        mul_le_mul_of_nonneg_left hlip hr_nonneg
      linarith
    have hlast : (a :: b :: rest).getLast (List.cons_ne_nil a (b :: rest)) =
        (b :: rest).getLast (List.cons_ne_nil b rest) := rfl
    rw [hdx_eq, hdy_eq, hlast]
    linarith

/-! ### Part 6: Dyadic grid telescoping and finite counting -/

private def gridPt (m : ℕ) (i j : Fin (2 ^ m + 1)) : Pt :=
  ⟨(i.val : ℝ) / ((2 ^ m : ℕ) : ℝ), (j.val : ℝ) / ((2 ^ m : ℕ) : ℝ),
    by positivity,
    (div_le_one (by positivity)).mpr (by exact_mod_cast Nat.le_of_lt_succ i.isLt),
    by positivity,
    (div_le_one (by positivity)).mpr (by exact_mod_cast Nat.le_of_lt_succ j.isLt)⟩

private def cellSet (m : ℕ) (i j : Fin (2 ^ m)) : Set Pt :=
  {v : Pt |
    (i.val : ℝ) / ((2 ^ m : ℕ) : ℝ) ≤ v.x ∧ v.x ≤ ((i.val : ℝ) + 1) / ((2 ^ m : ℕ) : ℝ) ∧
    (j.val : ℝ) / ((2 ^ m : ℕ) : ℝ) ≤ v.y ∧ v.y ≤ ((j.val : ℝ) + 1) / ((2 ^ m : ℕ) : ℝ)}

private lemma cellSet_dist_le {m : ℕ} {i j : Fin (2 ^ m)} {u v : Pt}
    (hu : u ∈ cellSet m i j) (hv : v ∈ cellSet m i j) :
    max |u.x - v.x| |u.y - v.y| ≤ 1 / ((2 ^ m : ℕ) : ℝ) := by
  have hpos : (0 : ℝ) < ((2 ^ m : ℕ) : ℝ) := by positivity
  have hstep : ((i.val : ℝ) + 1) / ((2 ^ m : ℕ) : ℝ) - (i.val : ℝ) / ((2 ^ m : ℕ) : ℝ) =
      1 / ((2 ^ m : ℕ) : ℝ) := by field_simp; ring
  have hstep' : ((j.val : ℝ) + 1) / ((2 ^ m : ℕ) : ℝ) - (j.val : ℝ) / ((2 ^ m : ℕ) : ℝ) =
      1 / ((2 ^ m : ℕ) : ℝ) := by field_simp; ring
  refine max_le ?_ ?_
  · rw [abs_le]; constructor <;> linarith [hu.1, hu.2.1, hv.1, hv.2.1]
  · rw [abs_le]; constructor <;> linarith [hu.2.2.1, hu.2.2.2, hv.2.2.1, hv.2.2.2]

private lemma corners_mem_cellSet (m : ℕ) (i j : Fin (2 ^ m)) :
    gridPt m i.castSucc j.castSucc ∈ cellSet m i j ∧
    gridPt m i.succ j.castSucc ∈ cellSet m i j ∧
    gridPt m i.castSucc j.succ ∈ cellSet m i j ∧
    gridPt m i.succ j.succ ∈ cellSet m i j := by
  have hpos : (0 : ℝ) ≤ ((2 ^ m : ℕ) : ℝ) := by positivity
  have hi : (i.val : ℝ) / ((2 ^ m : ℕ) : ℝ) ≤ ((i.val : ℝ) + 1) / ((2 ^ m : ℕ) : ℝ) :=
    div_le_div_of_nonneg_right (by linarith) hpos
  have hj : (j.val : ℝ) / ((2 ^ m : ℕ) : ℝ) ≤ ((j.val : ℝ) + 1) / ((2 ^ m : ℕ) : ℝ) :=
    div_le_div_of_nonneg_right (by linarith) hpos
  refine ⟨⟨le_rfl, hi, le_rfl, hj⟩, ⟨?_, ?_, le_rfl, hj⟩,
    ⟨le_rfl, hi, ?_, ?_⟩, ⟨?_, ?_, ?_, ?_⟩⟩ <;>
    simp only [gridPt, Fin.val_castSucc, Fin.val_succ, Nat.cast_add, Nat.cast_one]
  · exact hi
  · exact le_rfl
  · exact hj
  · exact le_rfl
  · exact hi
  · exact le_rfl
  · exact hj
  · exact le_rfl

private def cornerMax (F : Sq → Sq) (q : Sq) (m : ℕ) (i j : Fin (2 ^ m)) : ℝ :=
  max (max (lam F q (gridPt m i.castSucc j.castSucc))
           (lam F q (gridPt m i.succ j.castSucc)))
      (max (lam F q (gridPt m i.castSucc j.succ))
           (lam F q (gridPt m i.succ j.succ)))

private def hitsZero (F : Sq → Sq) (m : ℕ) (q : Sq) : Finset (Fin (2 ^ m) × Fin (2 ^ m)) :=
  haveI := Classical.decPred (fun p : Fin (2 ^ m) × Fin (2 ^ m) =>
    ∃ v ∈ cellSet m p.1 p.2, lam F q v = 0)
  Finset.univ.filter (fun p => ∃ v ∈ cellSet m p.1 p.2, lam F q v = 0)

private def badCells (F : Sq → Sq) (m k : ℕ) (q : Sq) : Finset (Fin (2 ^ m) × Fin (2 ^ m)) :=
  haveI := Classical.decPred (fun p : Fin (2 ^ m) × Fin (2 ^ m) =>
    2 / ((2 ^ (m + k) : ℕ) : ℝ) < cornerMax F q m p.1 p.2)
  (hitsZero F m q).filter (fun p => 2 / ((2 ^ (m + k) : ℕ) : ℝ) < cornerMax F q m p.1 p.2)

private def dyadicParent (m k : ℕ) (p : Fin (2 ^ (m + k)) × Fin (2 ^ (m + k))) :
    Fin (2 ^ m) × Fin (2 ^ m) :=
  (⟨p.1.val / 2 ^ k, Nat.div_lt_of_lt_mul (by rw [mul_comm, ← pow_add]; exact p.1.isLt)⟩,
   ⟨p.2.val / 2 ^ k, Nat.div_lt_of_lt_mul (by rw [mul_comm, ← pow_add]; exact p.2.isLt)⟩)

private lemma cellSet_sub_parent (m k : ℕ) (p : Fin (2 ^ (m + k)) × Fin (2 ^ (m + k))) :
    cellSet (m + k) p.1 p.2 ⊆ cellSet m (dyadicParent m k p).1 (dyadicParent m k p).2 := by
  intro v hv
  have h1 : (p.1.val / 2 ^ k) * 2 ^ k ≤ p.1.val := Nat.div_mul_le_self _ _
  have h2 : p.1.val + 1 ≤ (p.1.val / 2 ^ k + 1) * 2 ^ k := by
    have hlt := Nat.lt_mul_div_succ p.1.val (Nat.pos_of_ne_zero (by positivity : 2 ^ k ≠ 0))
    rw [mul_comm] at hlt
    omega
  have h3 : (p.2.val / 2 ^ k) * 2 ^ k ≤ p.2.val := Nat.div_mul_le_self _ _
  have h4 : p.2.val + 1 ≤ (p.2.val / 2 ^ k + 1) * 2 ^ k := by
    have hlt := Nat.lt_mul_div_succ p.2.val (Nat.pos_of_ne_zero (by positivity : 2 ^ k ≠ 0))
    rw [mul_comm] at hlt
    omega
  have hpow : ((2 ^ (m + k) : ℕ) : ℝ) = ((2 ^ m : ℕ) : ℝ) * ((2 ^ k : ℕ) : ℝ) := by
    rw [pow_add]; push_cast; rfl
  have hpos_mk : (0 : ℝ) < ((2 ^ (m + k) : ℕ) : ℝ) := by positivity
  have hpos_m : (0 : ℝ) < ((2 ^ m : ℕ) : ℝ) := by positivity
  have hpos_k : (0 : ℝ) < ((2 ^ k : ℕ) : ℝ) := by positivity
  have h1r : ((p.1.val / 2 ^ k : ℕ) : ℝ) * ((2 ^ k : ℕ) : ℝ) ≤ (p.1.val : ℝ) := by exact_mod_cast h1
  have h2r : (p.1.val : ℝ) + 1 ≤ (((p.1.val / 2 ^ k : ℕ) : ℝ) + 1) * ((2 ^ k : ℕ) : ℝ) := by
    exact_mod_cast h2
  have h3r : ((p.2.val / 2 ^ k : ℕ) : ℝ) * ((2 ^ k : ℕ) : ℝ) ≤ (p.2.val : ℝ) := by exact_mod_cast h3
  have h4r : (p.2.val : ℝ) + 1 ≤ (((p.2.val / 2 ^ k : ℕ) : ℝ) + 1) * ((2 ^ k : ℕ) : ℝ) := by
    exact_mod_cast h4
  refine ⟨?_, ?_, ?_, ?_⟩
  · dsimp [dyadicParent]
    have : ((p.1.val / 2 ^ k : ℕ) : ℝ) / ((2 ^ m : ℕ) : ℝ) ≤
        (p.1.val : ℝ) / ((2 ^ (m + k) : ℕ) : ℝ) := by
      rw [hpow, div_le_div_iff₀ hpos_m (mul_pos hpos_m hpos_k)]
      nlinarith
    exact this.trans hv.1
  · dsimp [dyadicParent]
    have : ((p.1.val : ℝ) + 1) / ((2 ^ (m + k) : ℕ) : ℝ) ≤
        (((p.1.val / 2 ^ k : ℕ) : ℝ) + 1) / ((2 ^ m : ℕ) : ℝ) := by
      rw [hpow, div_le_div_iff₀ (mul_pos hpos_m hpos_k) hpos_m]
      nlinarith
    exact hv.2.1.trans this
  · dsimp [dyadicParent]
    have : ((p.2.val / 2 ^ k : ℕ) : ℝ) / ((2 ^ m : ℕ) : ℝ) ≤
        (p.2.val : ℝ) / ((2 ^ (m + k) : ℕ) : ℝ) := by
      rw [hpow, div_le_div_iff₀ hpos_m (mul_pos hpos_m hpos_k)]
      nlinarith
    exact this.trans hv.2.2.1
  · dsimp [dyadicParent]
    have : ((p.2.val : ℝ) + 1) / ((2 ^ (m + k) : ℕ) : ℝ) ≤
        (((p.2.val / 2 ^ k : ℕ) : ℝ) + 1) / ((2 ^ m : ℕ) : ℝ) := by
      rw [hpow, div_le_div_iff₀ (mul_pos hpos_m hpos_k) hpos_m]
      nlinarith
    exact hv.2.2.2.trans this

private lemma card_hitsZero_add_badCells_le (F : Sq → Sq)
    (hF_mono : ∀ a b : Sq, a.r ≤ 1 → b.r ≤ 1 → a ≤ b → F a ≤ F b)
    (m k : ℕ) (q : Sq) :
    (hitsZero F (m + k) q).card + (badCells F m k q).card ≤
      4 ^ k * (hitsZero F m q).card := by
  classical
  let fiber : Fin (2 ^ m) × Fin (2 ^ m) → Finset (Fin (2 ^ (m + k)) × Fin (2 ^ (m + k))) :=
    fun p => Finset.univ.filter (fun p' => dyadicParent m k p' = p)
  have hfiber_card : ∀ p, (fiber p).card = 4 ^ k := by
    intro ⟨i, j⟩
    let emb : Fin (2 ^ k) × Fin (2 ^ k) → Fin (2 ^ (m + k)) × Fin (2 ^ (m + k)) :=
      fun ⟨a, b⟩ =>
        (⟨i.val * 2 ^ k + a.val, by
          have : (i.val + 1) * 2 ^ k ≤ 2 ^ m * 2 ^ k := Nat.mul_le_mul_right _ i.isLt
          rw [pow_add]; linarith [a.isLt]⟩,
         ⟨j.val * 2 ^ k + b.val, by
          have : (j.val + 1) * 2 ^ k ≤ 2 ^ m * 2 ^ k := Nat.mul_le_mul_right _ j.isLt
          rw [pow_add]; linarith [b.isLt]⟩)
    have hemb_inj : Function.Injective emb := by
      intro ⟨a₁, b₁⟩ ⟨a₂, b₂⟩ h
      have h1 : i.val * 2 ^ k + a₁.val = i.val * 2 ^ k + a₂.val :=
        congrArg (fun x => x.1.val) h
      have h2 : j.val * 2 ^ k + b₁.val = j.val * 2 ^ k + b₂.val :=
        congrArg (fun x => x.2.val) h
      have ha : a₁.val = a₂.val := by omega
      have hb : b₁.val = b₂.val := by omega
      exact Prod.ext (Fin.ext ha) (Fin.ext hb)
    have hfiber_eq : fiber (i, j) = Finset.univ.image emb := by
      ext ⟨i', j'⟩
      simp only [fiber, mem_filter, mem_univ, true_and, mem_image, Prod.ext_iff,
        Fin.ext_iff, dyadicParent]
      constructor
      · rintro ⟨hi', hj'⟩
        refine ⟨(⟨i'.val % 2 ^ k, Nat.mod_lt _ (by positivity)⟩,
                 ⟨j'.val % 2 ^ k, Nat.mod_lt _ (by positivity)⟩), ?_, ?_⟩
        · dsimp [emb]; rw [← hi', mul_comm, Nat.div_add_mod]
        · dsimp [emb]; rw [← hj', mul_comm, Nat.div_add_mod]
      · rintro ⟨⟨a, b⟩, h1, h2⟩
        dsimp [emb] at h1 h2
        have hk_pos : 0 < 2 ^ k := by positivity
        constructor
        · rw [← h1, mul_comm i.val, Nat.mul_add_div hk_pos, Nat.div_eq_of_lt a.isLt, add_zero]
        · rw [← h2, mul_comm j.val, Nat.mul_add_div hk_pos, Nat.div_eq_of_lt b.isLt, add_zero]
    rw [hfiber_eq, Finset.card_image_of_injective _ hemb_inj, Finset.card_univ,
      Fintype.card_prod, Fintype.card_fin]
    have : 2 ^ k * 2 ^ k = 4 ^ k := by rw [← mul_pow]; norm_num
    exact this
  have hsub_parent : ∀ p' ∈ hitsZero F (m + k) q, dyadicParent m k p' ∈ hitsZero F m q := by
    intro p' hp'
    simp only [hitsZero, mem_filter, mem_univ, true_and] at hp' ⊢
    obtain ⟨v, hv, hlam⟩ := hp'
    exact ⟨v, cellSet_sub_parent m k p' hv, hlam⟩
  have hpart : hitsZero F (m + k) q =
      (hitsZero F m q).biUnion (fun p => fiber p ∩ hitsZero F (m + k) q) := by
    ext p'
    simp only [mem_biUnion, mem_inter, fiber, mem_filter, mem_univ, true_and]
    constructor
    · intro hp'; exact ⟨dyadicParent m k p', hsub_parent p' hp', rfl, hp'⟩
    · rintro ⟨_, _, _, hp'⟩; exact hp'
  have hdisj : Set.PairwiseDisjoint (hitsZero F m q : Set _)
      (fun p => fiber p ∩ hitsZero F (m + k) q) := by
    intro p₁ _ p₂ _ hne
    dsimp [Function.onFun]
    rw [Finset.disjoint_left]
    intro p' h1 h2
    have e1 : dyadicParent m k p' = p₁ := (mem_filter.mp (mem_inter.mp h1).1).2
    have e2 : dyadicParent m k p' = p₂ := (mem_filter.mp (mem_inter.mp h2).1).2
    exact hne (e1.symm.trans e2)
  have hcard_eq : (hitsZero F (m + k) q).card =
      ∑ p ∈ hitsZero F m q, (fiber p ∩ hitsZero F (m + k) q).card := by
    conv_lhs => rw [hpart]
    exact Finset.card_biUnion hdisj
  have hbad_eq : (badCells F m k q).card =
      ∑ p ∈ hitsZero F m q, if p ∈ badCells F m k q then 1 else 0 := by
    rw [Finset.sum_boole]
    congr 1
    ext p
    simp only [mem_filter, badCells]
    tauto
  have hpointwise : ∀ p ∈ hitsZero F m q,
      (fiber p ∩ hitsZero F (m + k) q).card + (if p ∈ badCells F m k q then 1 else 0) ≤ 4 ^ k := by
    intro ⟨i, j⟩ hp
    split_ifs with hbad
    · have hlt : 2 / ((2 ^ (m + k) : ℕ) : ℝ) < cornerMax F q m i j :=
        (mem_filter.mp hbad).2
      -- Pick a child cell containing the maximizing corner
      have hex_child : ∃ p' ∈ fiber (i, j), p' ∉ hitsZero F (m + k) q := by
        have hk_pos : 0 < 2 ^ k := by positivity
        have hi_mul : (i.val + 1) * 2 ^ k = i.val * 2 ^ k + 2 ^ k := by ring
        have hj_mul : (j.val + 1) * 2 ^ k = j.val * 2 ^ k + 2 ^ k := by ring
        have hi_bound : (i.val + 1) * 2 ^ k ≤ 2 ^ (m + k) := by
          rw [pow_add]; exact Nat.mul_le_mul_right _ i.isLt
        have hj_bound : (j.val + 1) * 2 ^ k ≤ 2 ^ (m + k) := by
          rw [pow_add]; exact Nat.mul_le_mul_right _ j.isLt
        let iL : Fin (2 ^ (m + k)) := ⟨i.val * 2 ^ k, by omega⟩
        let iR : Fin (2 ^ (m + k)) := ⟨i.val * 2 ^ k + (2 ^ k - 1), by omega⟩
        let jL : Fin (2 ^ (m + k)) := ⟨j.val * 2 ^ k, by omega⟩
        let jR : Fin (2 ^ (m + k)) := ⟨j.val * 2 ^ k + (2 ^ k - 1), by omega⟩
        have hpar : ∀ (ci : Fin (2 ^ (m + k))) (cj : Fin (2 ^ (m + k))),
            ci.val / 2 ^ k = i.val → cj.val / 2 ^ k = j.val → (ci, cj) ∈ fiber (i, j) := by
          intro ci cj hci hcj
          simp only [fiber, mem_filter, mem_univ, true_and, dyadicParent, Prod.ext_iff, Fin.ext_iff]
          exact ⟨hci, hcj⟩
        have hiL_div : iL.val / 2 ^ k = i.val := by
          dsimp [iL]; exact Nat.mul_div_cancel i.val hk_pos
        have hiR_div : iR.val / 2 ^ k = i.val := by
          dsimp [iR]
          rw [mul_comm i.val, Nat.mul_add_div hk_pos, Nat.div_eq_of_lt (by omega), add_zero]
        have hjL_div : jL.val / 2 ^ k = j.val := by
          dsimp [jL]; exact Nat.mul_div_cancel j.val hk_pos
        have hjR_div : jR.val / 2 ^ k = j.val := by
          dsimp [jR]
          rw [mul_comm j.val, Nat.mul_add_div hk_pos, Nat.div_eq_of_lt (by omega), add_zero]
        have hpow : ((2 ^ (m + k) : ℕ) : ℝ) = ((2 ^ m : ℕ) : ℝ) * ((2 ^ k : ℕ) : ℝ) := by
          rw [pow_add]; push_cast; rfl
        have hpos_m : (0 : ℝ) < ((2 ^ m : ℕ) : ℝ) := by positivity
        have hpos_k : (0 : ℝ) < ((2 ^ k : ℕ) : ℝ) := by positivity
        have hxiL : (iL.val : ℝ) / ((2 ^ (m + k) : ℕ) : ℝ) = (i.val : ℝ) / ((2 ^ m : ℕ) : ℝ) := by
          dsimp [iL]; rw [hpow]; push_cast; field_simp
        have hxiR : ((iR.val : ℝ) + 1) / ((2 ^ (m + k) : ℕ) : ℝ) =
            ((i.val : ℝ) + 1) / ((2 ^ m : ℕ) : ℝ) := by
          have hnat : iR.val + 1 = (i.val + 1) * 2 ^ k := by dsimp [iR]; omega
          have hreal : (iR.val : ℝ) + 1 = ((i.val : ℝ) + 1) * ((2 ^ k : ℕ) : ℝ) := by
            exact_mod_cast hnat
          rw [hreal, hpow]; field_simp
        have hyjL : (jL.val : ℝ) / ((2 ^ (m + k) : ℕ) : ℝ) = (j.val : ℝ) / ((2 ^ m : ℕ) : ℝ) := by
          dsimp [jL]; rw [hpow]; push_cast; field_simp
        have hyjR : ((jR.val : ℝ) + 1) / ((2 ^ (m + k) : ℕ) : ℝ) =
            ((j.val : ℝ) + 1) / ((2 ^ m : ℕ) : ℝ) := by
          have hnat : jR.val + 1 = (j.val + 1) * 2 ^ k := by dsimp [jR]; omega
          have hreal : (jR.val : ℝ) + 1 = ((j.val : ℝ) + 1) * ((2 ^ k : ℕ) : ℝ) := by
            exact_mod_cast hnat
          rw [hreal, hpow]; field_simp
        have hnot_hit : ∀ (ci cj : Fin (2 ^ (m + k))) (vStar : Pt),
            vStar ∈ cellSet (m + k) ci cj →
            2 / ((2 ^ (m + k) : ℕ) : ℝ) < lam F q vStar →
            (ci, cj) ∉ hitsZero F (m + k) q := by
          intro ci cj vStar hvStar hgt hmem
          simp only [hitsZero, mem_filter, mem_univ, true_and] at hmem
          obtain ⟨w, hw, hw0⟩ := hmem
          have hdist := cellSet_dist_le hvStar hw
          have hlip := lam_lip F hF_mono q vStar w
          rw [hw0, sub_zero, abs_of_nonneg (lam_nonneg F q vStar)] at hlip
          have h2 : 2 * max |vStar.x - w.x| |vStar.y - w.y| ≤ 2 / ((2 ^ (m + k) : ℕ) : ℝ) := by
            have hmul := mul_le_mul_of_nonneg_left hdist (by norm_num : (0 : ℝ) ≤ 2)
            have heq : 2 * (1 / ((2 ^ (m + k) : ℕ) : ℝ)) = 2 / ((2 ^ (m + k) : ℕ) : ℝ) := by ring
            linarith
          linarith
        have hstep : ∀ a : Fin (2 ^ (m + k)),
            (a.val : ℝ) / ((2 ^ (m + k) : ℕ) : ℝ) ≤ ((a.val : ℝ) + 1) / ((2 ^ (m + k) : ℕ) : ℝ) :=
          fun a => div_le_div_of_nonneg_right (by linarith) (by positivity)
        dsimp [cornerMax] at hlt
        rcases lt_max_iff.mp hlt with h1 | h2
        · rcases lt_max_iff.mp h1 with hA | hB
          · refine ⟨(iL, jL), hpar iL jL hiL_div hjL_div,
              hnot_hit iL jL (gridPt m i.castSucc j.castSucc) ?_ hA⟩
            exact ⟨by simp only [gridPt, Fin.val_castSucc]; linarith,
                   by simp only [gridPt, Fin.val_castSucc]; linarith [hstep iL],
                   by simp only [gridPt, Fin.val_castSucc]; linarith,
                   by simp only [gridPt, Fin.val_castSucc]; linarith [hstep jL]⟩
          · refine ⟨(iR, jL), hpar iR jL hiR_div hjL_div,
              hnot_hit iR jL (gridPt m i.succ j.castSucc) ?_ hB⟩
            exact ⟨by simp only [gridPt, Fin.val_succ, Nat.cast_add, Nat.cast_one]
                      linarith [hstep iR],
                   by simp only [gridPt, Fin.val_succ, Nat.cast_add, Nat.cast_one]; linarith,
                   by simp only [gridPt, Fin.val_castSucc]; linarith,
                   by simp only [gridPt, Fin.val_castSucc]; linarith [hstep jL]⟩
        · rcases lt_max_iff.mp h2 with hC | hD
          · refine ⟨(iL, jR), hpar iL jR hiL_div hjR_div,
              hnot_hit iL jR (gridPt m i.castSucc j.succ) ?_ hC⟩
            exact ⟨by simp only [gridPt, Fin.val_castSucc]; linarith,
                   by simp only [gridPt, Fin.val_castSucc]; linarith [hstep iL],
                   by simp only [gridPt, Fin.val_succ, Nat.cast_add, Nat.cast_one]
                      linarith [hstep jR],
                   by simp only [gridPt, Fin.val_succ, Nat.cast_add, Nat.cast_one]; linarith⟩
          · refine ⟨(iR, jR), hpar iR jR hiR_div hjR_div,
              hnot_hit iR jR (gridPt m i.succ j.succ) ?_ hD⟩
            exact ⟨by simp only [gridPt, Fin.val_succ, Nat.cast_add, Nat.cast_one]
                      linarith [hstep iR],
                   by simp only [gridPt, Fin.val_succ, Nat.cast_add, Nat.cast_one]; linarith,
                   by simp only [gridPt, Fin.val_succ, Nat.cast_add, Nat.cast_one]
                      linarith [hstep jR],
                   by simp only [gridPt, Fin.val_succ, Nat.cast_add, Nat.cast_one]; linarith⟩
      obtain ⟨p', hp'f, hp'nh⟩ := hex_child
      have hssub : fiber (i, j) ∩ hitsZero F (m + k) q ⊂ fiber (i, j) := by
        rw [Finset.ssubset_iff_of_subset Finset.inter_subset_left]
        exact ⟨p', hp'f, fun h => hp'nh (mem_inter.mp h).2⟩
      have hlt_card := Finset.card_lt_card hssub
      rw [hfiber_card] at hlt_card
      omega
    · rw [add_zero]
      calc (fiber (i, j) ∩ hitsZero F (m + k) q).card
          ≤ (fiber (i, j)).card := Finset.card_le_card Finset.inter_subset_left
        _ = 4 ^ k := hfiber_card (i, j)
  rw [hcard_eq, hbad_eq, ← Finset.sum_add_distrib]
  calc ∑ p ∈ hitsZero F m q,
        ((fiber p ∩ hitsZero F (m + k) q).card + if p ∈ badCells F m k q then 1 else 0)
      ≤ ∑ _p ∈ hitsZero F m q, 4 ^ k := Finset.sum_le_sum hpointwise
    _ = 4 ^ k * (hitsZero F m q).card := by rw [Finset.sum_const, smul_eq_mul, mul_comm]

private lemma fin_sum_sub_telescope :
    ∀ (n : ℕ) (g : Fin (n + 1) → ℝ),
      ∑ i : Fin n, (g i.succ - g i.castSucc) = g (Fin.last n) - g 0
  | 0, g => by simp only [univ_eq_empty, sum_sub_distrib, sum_empty, sub_self, Fin.last_zero,
      Fin.isValue]
  | n + 1, g => by
    rw [Fin.sum_univ_castSucc]
    have ih := fin_sum_sub_telescope n (fun i => g i.castSucc)
    have hcongr : ∑ i : Fin n, (g i.castSucc.succ - g i.castSucc.castSucc) =
        ∑ i : Fin n, (g i.succ.castSucc - g i.castSucc.castSucc) :=
      Finset.sum_congr rfl fun i _ => by congr 2
    rw [hcongr, ih]
    have h0 : (0 : Fin (n + 1)).castSucc = (0 : Fin (n + 2)) := Fin.ext rfl
    have hlast : (Fin.last n).succ = Fin.last (n + 1) := Fin.ext rfl
    rw [h0, hlast]
    ring

/-! ### Part 7: Refutation of `IsFinitelyContinuousDCPO P` -/

private abbrev cConst : ℝ := 1 / 6

open Classical in
private def Cfin (F : Sq → Sq) (R : Finset Sq) (v : Pt) : Finset Sq :=
  R.filter (fun q => ∃ r : ℝ, 0 ≤ r ∧ r ≤ 1 ∧ F (mkSq v r) = q)

private def Gfun (F : Sq → Sq) (R : Finset Sq) (v : Pt) : ℝ :=
  ∑ q ∈ R, q.x * lam F q v

private def Hfun (F : Sq → Sq) (R : Finset Sq) (v : Pt) : ℝ :=
  ∑ q ∈ R, q.y * lam F q v

/-- Step 4A: From finite continuity of `P`, extract a finite-range monotone deflation `F` on
the slab `r ≤ 1` with uniform radius excess `< 1/6`. -/
private lemma extract_slab_map (hFC : Opit1GeneralContinuaAlgCp.IsFinitelyContinuousDCPO P) :
    ∃ (F : Sq → Sq) (R : Finset Sq),
      (∀ s : Sq, s.r ≤ 1 → F s ≤ s) ∧
      (∀ s : Sq, s.r ≤ 1 → (F s).r < s.r + cConst) ∧
      (∀ a b : Sq, a.r ≤ 1 → b.r ≤ 1 → a ≤ b → F a ≤ F b) ∧
      (∀ s : Sq, s.r ≤ 1 → F s ∈ R) ∧
      (∀ q ∈ R, ∃ s : Sq, s.r ≤ 1 ∧ F s = q) := by
  classical
  rcases hFC with ⟨_, 𝒟, h𝒟_ne, h𝒟_sc, h𝒟_dir, h𝒟_lub⟩
  have hf_le_id : ∀ f ∈ 𝒟, ∀ p : P, f p ≤ p :=
    fun f hf p => (h𝒟_lub p).1 ⟨f, hf, rfl⟩
  let δ : ℝ := 1 / 24
  let mkG : Fin 13 × Fin 13 × Fin 27 → Sq := fun ⟨kx, ky, kr⟩ =>
    ⟨(kx.val : ℝ) / 12, (ky.val : ℝ) / 12, (kr.val : ℝ) / 24,
      by positivity,
      (div_le_one (by norm_num)).mpr (by exact_mod_cast Nat.le_of_lt_succ kx.isLt),
      by positivity,
      (div_le_one (by norm_num)).mpr (by exact_mod_cast Nat.le_of_lt_succ ky.isLt),
      by positivity⟩
  let Ggrid : Finset Sq := Finset.univ.image mkG
  have hgrid_approx : ∀ s : Sq, s.r ≤ 1 →
      ∃ g ∈ Ggrid, g ≤ s ∧ g.r ≤ s.r + 2 * δ := by
    intro s hs1
    let kx := Nat.floor (s.x * 12 + 1 / 2)
    let ky := Nat.floor (s.y * 12 + 1 / 2)
    let kr := Nat.floor (s.r * 24 + 2)
    have hkx : kx < 13 := (Nat.floor_lt (by linarith [s.hx₀])).mpr (by push_cast; linarith [s.hx₁])
    have hky : ky < 13 := (Nat.floor_lt (by linarith [s.hy₀])).mpr (by push_cast; linarith [s.hy₁])
    have hkr : kr < 27 := (Nat.floor_lt (by linarith [s.hr])).mpr (by push_cast; linarith)
    refine ⟨mkG (⟨kx, hkx⟩, ⟨ky, hky⟩, ⟨kr, hkr⟩),
      mem_image_of_mem mkG (mem_univ (⟨kx, hkx⟩, ⟨ky, hky⟩, ⟨kr, hkr⟩)), ?_, ?_⟩
    · have hkx1 : (kx : ℝ) ≤ s.x * 12 + 1 / 2 := Nat.floor_le (by linarith [s.hx₀])
      have hkx2 : s.x * 12 + 1 / 2 < (kx : ℝ) + 1 := Nat.lt_floor_add_one _
      have hky1 : (ky : ℝ) ≤ s.y * 12 + 1 / 2 := Nat.floor_le (by linarith [s.hy₀])
      have hky2 : s.y * 12 + 1 / 2 < (ky : ℝ) + 1 := Nat.lt_floor_add_one _
      have hkr2 : s.r * 24 + 2 < (kr : ℝ) + 1 := Nat.lt_floor_add_one _
      refine sq_le_of_abs ?_ ?_
      · dsimp [mkG]
        have : |(kx : ℝ) / 12 - s.x| ≤ 1 / 24 := by rw [abs_le]; constructor <;> linarith
        linarith
      · dsimp [mkG]
        have : |(ky : ℝ) / 12 - s.y| ≤ 1 / 24 := by rw [abs_le]; constructor <;> linarith
        linarith
    · have hkr1 : (kr : ℝ) ≤ s.r * 24 + 2 := Nat.floor_le (by linarith [s.hr])
      dsimp [mkG, δ]
      linarith
  have hex_fg : ∀ g : Sq, ∃ f ∈ 𝒟, ∃ a : Sq, f (g : P) = (a : P) ∧ a.r < g.r + δ := by
    intro g
    let Dg : Set P := {y : P | ∃ f ∈ 𝒟, f (g : P) = y}
    have hDg_dir : DirectedOn (· ≤ ·) Dg := by
      rintro _ ⟨f₁, hf₁, rfl⟩ _ ⟨f₂, hf₂, rfl⟩
      obtain ⟨h, hh, hle⟩ := h𝒟_dir f₁ hf₁ f₂ hf₂
      exact ⟨h (g : P), ⟨h, hh, rfl⟩, (hle (g : P)).1, (hle (g : P)).2⟩
    have hδ_pos : 0 < δ := by positivity
    obtain ⟨a, ⟨f, hf, hfg⟩, ha_lt⟩ :=
      exists_mem_r_lt_of_isLUB hDg_dir (h𝒟_lub (g : P)) hδ_pos
    exact ⟨f, hf, a, hfg, ha_lt⟩
  choose fg hfg_mem ag hfg_eq hag_lt using hex_fg
  have hex_f : ∃ f ∈ 𝒟, ∀ g ∈ Ggrid, ∀ p : P, fg g p ≤ f p := by
    induction Ggrid using Finset.induction_on with
    | empty =>
      obtain ⟨f₀, hf₀⟩ := h𝒟_ne
      exact ⟨f₀, hf₀, fun _ h => absurd h (Finset.notMem_empty _)⟩
    | @insert g T _ ih =>
      obtain ⟨fT, hfT, hT⟩ := ih
      obtain ⟨f', hf', hle⟩ := h𝒟_dir (fg g) (hfg_mem g) fT hfT
      refine ⟨f', hf', fun x hx p => ?_⟩
      rcases mem_insert.mp hx with rfl | hxT
      · exact (hle p).1
      · exact (hT x hxT p).trans (hle p).2
  obtain ⟨f, hf_mem, hf_ge⟩ := hex_f
  obtain ⟨hf_sc, hf_fin⟩ := h𝒟_sc f hf_mem
  have hf_mono : Monotone f := hf_sc.1
  have hf_slab : ∀ s : Sq, s.r ≤ 1 →
      ∃ q : Sq, f (s : P) = (q : P) ∧ q ≤ s ∧ q.r < s.r + cConst := by
    intro s hs1
    obtain ⟨g, hgG, hgs, hgr⟩ := hgrid_approx s hs1
    have h1 : (ag g : P) ≤ f (s : P) := by
      calc (ag g : P) = fg g (g : P) := (hfg_eq g).symm
        _ ≤ f (g : P) := hf_ge g hgG (g : P)
        _ ≤ f (s : P) := hf_mono (WithBot.coe_le_coe.mpr hgs)
    cases hfs : f (s : P) with
    | none =>
      have hbot : f (s : P) = (⊥ : P) := hfs
      rw [hbot] at h1; exact absurd h1 (not_le_of_gt (WithBot.bot_lt_coe _))
    | some q =>
      have hcoe : f (s : P) = (q : P) := hfs
      rw [hcoe] at h1
      have hqs : q ≤ s := WithBot.coe_le_coe.mp (hcoe ▸ hf_le_id f hf_mem (s : P))
      have hqr : q.r ≤ (ag g).r := sq_le_r (WithBot.coe_le_coe.mp h1)
      have hlt : q.r < s.r + cConst := by
        have hltg := hag_lt g
        dsimp [cConst, δ] at *; linarith
      exact ⟨q, rfl, hqs, hlt⟩
  let F : Sq → Sq := fun s => (f (s : P)).unbotD s
  have hF_eq : ∀ s : Sq, s.r ≤ 1 → (F s : P) = f (s : P) := by
    intro s hs1
    obtain ⟨q, hq, _, _⟩ := hf_slab s hs1
    dsimp [F]; rw [hq]; rfl
  have hF_le : ∀ s : Sq, s.r ≤ 1 → F s ≤ s := by
    intro s hs1
    obtain ⟨q, hq, hqs, _⟩ := hf_slab s hs1
    dsimp [F]; rw [hq]; exact hqs
  have hF_r : ∀ s : Sq, s.r ≤ 1 → (F s).r < s.r + cConst := by
    intro s hs1
    obtain ⟨q, hq, _, hqr⟩ := hf_slab s hs1
    dsimp [F]; rw [hq]; exact hqr
  have hF_mono : ∀ a b : Sq, a.r ≤ 1 → b.r ≤ 1 → a ≤ b → F a ≤ F b := by
    intro a b ha hb hab
    exact WithBot.coe_le_coe.mp
      (by rw [hF_eq a ha, hF_eq b hb]; exact hf_mono (WithBot.coe_le_coe.mpr hab))
  let Rset : Set Sq := {q : Sq | ∃ s : Sq, s.r ≤ 1 ∧ F s = q}
  have hR_fin : Rset.Finite := by
    have hsub : ((fun q : Sq => (q : P)) '' Rset) ⊆ Set.range f := by
      rintro _ ⟨q, ⟨s, hs1, rfl⟩, rfl⟩
      exact ⟨(s : P), (hF_eq s hs1).symm⟩
    exact (hf_fin.subset hsub).of_finite_image (fun a _ b _ h => WithBot.coe_injective h)
  let R : Finset Sq := hR_fin.toFinset
  refine ⟨F, R, hF_le, hF_r, hF_mono,
    fun s hs1 => hR_fin.mem_toFinset.mpr ⟨s, hs1, rfl⟩,
    fun q hq => hR_fin.mem_toFinset.mp hq⟩

private lemma cfin_lin (F : Sq → Sq) (R : Finset Sq)
    (hF_mono : ∀ a b : Sq, a.r ≤ 1 → b.r ≤ 1 → a ≤ b → F a ≤ F b)
    (v : Pt) : ∀ a ∈ Cfin F R v, ∀ b ∈ Cfin F R v, a ≤ b ∨ b ≤ a := by
  classical
  intro a ha b hb
  obtain ⟨ra, hra₀, hra₁, rfl⟩ := (mem_filter.mp ha).2
  obtain ⟨rb, hrb₀, hrb₁, rfl⟩ := (mem_filter.mp hb).2
  have hmra : (mkSq v ra).r ≤ 1 := by dsimp [mkSq]; rw [max_eq_left hra₀]; exact hra₁
  have hmrb : (mkSq v rb).r ≤ 1 := by dsimp [mkSq]; rw [max_eq_left hrb₀]; exact hrb₁
  have hmk : ∀ r₁ r₂ : ℝ, 0 ≤ r₁ → 0 ≤ r₂ → r₁ ≤ r₂ → mkSq v r₂ ≤ mkSq v r₁ := by
    intro r₁ r₂ hr₁ hr₂ hle
    exact sq_le_of_abs
      (by dsimp [mkSq]; rw [max_eq_left hr₁, max_eq_left hr₂, sub_self, abs_zero, zero_add]
          exact hle)
      (by dsimp [mkSq]; rw [max_eq_left hr₁, max_eq_left hr₂, sub_self, abs_zero, zero_add]
          exact hle)
  rcases le_total ra rb with h | h
  · right; exact hF_mono _ _ hmrb hmra (hmk ra rb hra₀ hrb₀ h)
  · left; exact hF_mono _ _ hmra hmrb (hmk rb ra hrb₀ hra₀ h)

private lemma lam_zero_of_not_cfin (F : Sq → Sq) (R : Finset Sq)
    (hmem_R : ∀ s : Sq, s.r ≤ 1 → F s ∈ R)
    (v : Pt) (q : Sq) (hq : q ∉ Cfin F R v) : lam F q v = 0 := by
  classical
  have hne : ∀ r : ℝ, 0 ≤ r → r ≤ 1 → F (mkSq v r) ≠ q := by
    intro r hr₀ hr₁ heq
    apply hq
    have hmr : (mkSq v r).r ≤ 1 := by dsimp [mkSq]; rw [max_eq_left hr₀]; exact hr₁
    exact mem_filter.mpr ⟨heq ▸ hmem_R (mkSq v r) hmr, r, hr₀, hr₁, heq⟩
  have heq_set : {r : ℝ | 0 ≤ r ∧ r ≤ 1 ∧ q ≤ F (mkSq v r)} =
      {r : ℝ | 0 ≤ r ∧ r ≤ 1 ∧ q < F (mkSq v r)} := by
    ext r
    simp only [Set.mem_ofPred_eq]
    constructor
    · rintro ⟨hr₀, hr₁, hle⟩
      exact ⟨hr₀, hr₁, lt_of_le_of_ne hle (hne r hr₀ hr₁).symm⟩
    · rintro ⟨hr₀, hr₁, hlt⟩
      exact ⟨hr₀, hr₁, hlt.le⟩
  dsimp [lam, phi, psi]
  rw [heq_set, sub_self]

private lemma mem_cfin_of_lam_pos (F : Sq → Sq) (R : Finset Sq)
    (hmem_R : ∀ s : Sq, s.r ≤ 1 → F s ∈ R)
    (v : Pt) (q : Sq) (hpos : 0 < lam F q v) : q ∈ Cfin F R v := by
  by_contra hnot
  linarith [lam_zero_of_not_cfin F R hmem_R v q hnot]

open Classical in
/-- Step 4B: Exact fiber sum identities on each vertical line `{v} × [0, 1]`. -/
private lemma fiber_identities (F : Sq → Sq) (R : Finset Sq)
    (hF_mono : ∀ a b : Sq, a.r ≤ 1 → b.r ≤ 1 → a ≤ b → F a ≤ F b)
    (hmem_R : ∀ s : Sq, s.r ≤ 1 → F s ∈ R)
    (v : Pt) :
    (∑ q ∈ R, lam F q v = 1) ∧
    (∀ qStar ∈ Cfin F R v,
      ∑ q ∈ R.filter (qStar ≤ ·), lam F q v = phi F qStar v) := by
  classical
  have hC_mem_R : ∀ q, q ∈ Cfin F R v → q ∈ R := fun q hq => (mem_filter.mp hq).1
  have hC_lin := cfin_lin F R hF_mono v
  obtain ⟨l, hlpw, hlmem⟩ := exists_sorted_chain (Cfin F R v) hC_lin
  have hnodup : l.Nodup := hlpw.imp ne_of_lt
  have hl_ne : l ≠ [] := by
    intro hnil
    have h0 : F (mkSq v 0) ∈ Cfin F R v :=
      mem_filter.mpr ⟨hmem_R (mkSq v 0) (by dsimp [mkSq]; norm_num), 0, le_rfl, zero_le_one, rfl⟩
    exact absurd ((hlmem _).mpr h0) (by rw [hnil]; simp)
  have hchain_psi : adjChain (fun a b => psi F a v = phi F b v) l := by
    have hno_between : ∀ (l₁ : List Sq) (a b : Sq) (l₂ : List Sq),
        l = l₁ ++ a :: b :: l₂ → ∀ c ∈ Cfin F R v, c < b → c ≤ a := by
      intro l₁ a b l₂ hsplit c hc hcb
      have hcl : c ∈ l := (hlmem c).mpr hc
      rw [hsplit] at hcl hlpw
      have h1 : ∀ x ∈ l₁, x < a := by
        intro x hx
        have hpw1 := List.pairwise_append.mp hlpw
        exact hpw1.2.2 x hx a (List.mem_cons_self ..)
      have h2 : ∀ x ∈ l₂, b < x := by
        have hpw2 := (List.pairwise_append.mp hlpw).2.1
        exact (List.pairwise_cons.mp (List.pairwise_cons.mp hpw2).2).1
      rcases List.mem_append.mp hcl with hx₁ | hx₂
      · exact (h1 c hx₁).le
      · rcases List.mem_cons.mp hx₂ with rfl | hx₃
        · exact le_rfl
        · rcases List.mem_cons.mp hx₃ with rfl | hx₄
          · exact absurd hcb (lt_irrefl c)
          · exact absurd (hcb.trans (h2 c hx₄)) (lt_irrefl c)
    apply adjChain_of_getElem
    intro i hi
    have hsplit : l = l.take i ++ l[i] :: l[i + 1] :: l.drop (i + 2) := by
      have h1 := List.take_append_drop i l
      have h2 : l.drop i = l[i] :: l.drop (i + 1) := List.drop_eq_getElem_cons (by omega)
      have h3 : l.drop (i + 1) = l[i + 1] :: l.drop (i + 2) := List.drop_eq_getElem_cons hi
      rw [h2, h3] at h1
      exact h1.symm
    have hab : l[i] < l[i + 1] :=
      List.pairwise_iff_getElem.mp hlpw i (i + 1) (by omega) hi (by omega)
    have hset_eq : {r : ℝ | 0 ≤ r ∧ r ≤ 1 ∧ l[i] < F (mkSq v r)} =
        {r : ℝ | 0 ≤ r ∧ r ≤ 1 ∧ l[i + 1] ≤ F (mkSq v r)} := by
      ext r
      simp only [Set.mem_ofPred_eq]
      constructor
      · rintro ⟨hr₀, hr₁, hlt⟩
        refine ⟨hr₀, hr₁, ?_⟩
        have hmr : (mkSq v r).r ≤ 1 := by dsimp [mkSq]; rw [max_eq_left hr₀]; exact hr₁
        have hFrC : F (mkSq v r) ∈ Cfin F R v :=
          mem_filter.mpr ⟨hmem_R _ hmr, r, hr₀, hr₁, rfl⟩
        have hbC : l[i + 1] ∈ Cfin F R v := (hlmem _).mp (List.getElem_mem hi)
        rcases hC_lin (l[i + 1]) hbC (F (mkSq v r)) hFrC with h | h
        · exact h
        · by_cases heq : F (mkSq v r) = l[i + 1]
          · exact heq.symm.le
          · have hle_a := hno_between (l.take i) l[i] l[i + 1] (l.drop (i + 2)) hsplit
              (F (mkSq v r)) hFrC (lt_of_le_of_ne h heq)
            exact absurd (lt_of_lt_of_le hlt hle_a) (lt_irrefl _)
      · rintro ⟨hr₀, hr₁, hle⟩
        exact ⟨hr₀, hr₁, lt_of_lt_of_le hab hle⟩
    dsimp [psi, phi]
    rw [hset_eq]
  have hlast_zero : psi F (l.getLast hl_ne) v = 0 := by
    have hmax : ∀ c ∈ Cfin F R v, c ≤ l.getLast hl_ne := by
      intro c hc
      have hcl : c ∈ l := (hlmem c).mpr hc
      obtain ⟨k, hk, rfl⟩ := List.mem_iff_getElem.mp hcl
      rw [List.getLast_eq_getElem]
      by_cases hkeq : k = l.length - 1
      · subst hkeq; exact le_rfl
      · exact (List.pairwise_iff_getElem.mp hlpw k (l.length - 1) hk (by omega) (by omega)).le
    have hemp : {r : ℝ | 0 ≤ r ∧ r ≤ 1 ∧ l.getLast hl_ne < F (mkSq v r)} = ∅ := by
      ext r
      simp only [Set.mem_ofPred_eq, Set.mem_empty_iff_false, iff_false, not_and]
      intro hr₀ hr₁ hlt
      have hmr : (mkSq v r).r ≤ 1 := by dsimp [mkSq]; rw [max_eq_left hr₀]; exact hr₁
      have hFrC : F (mkSq v r) ∈ Cfin F R v :=
        mem_filter.mpr ⟨hmem_R _ hmr, r, hr₀, hr₁, rfl⟩
      exact not_lt_of_ge (hmax _ hFrC) hlt
    have hins : insert (0 : ℝ) (∅ : Set ℝ) = {0} := by ext; simp only [insert_empty_eq,
        Set.mem_singleton_iff]
    dsimp [psi]; rw [hemp, hins, csSup_singleton]
  cases hle : l with
  | nil => exact absurd hle hl_ne
  | cons c₀ rest =>
    have hlast_zero' : psi F ((c₀ :: rest).getLast (List.cons_ne_nil c₀ rest)) v = 0 := by
      subst hle; exact hlast_zero
    rw [hle] at hlpw hlmem hnodup hchain_psi
    have hmin : ∀ c ∈ Cfin F R v, c₀ ≤ c := by
      intro c hc
      rcases List.mem_cons.mp ((hlmem c).mpr hc) with rfl | hcr
      · exact le_rfl
      · exact ((List.pairwise_cons.mp hlpw).1 c hcr).le
    have hphi_head : phi F c₀ v = 1 := by
      apply le_antisymm (phi_le_one F c₀ v)
      have h1C : F (mkSq v 1) ∈ Cfin F R v :=
        mem_filter.mpr ⟨hmem_R (mkSq v 1) (by dsimp [mkSq]; norm_num), 1, zero_le_one, le_rfl, rfl⟩
      exact le_csSup (phi_bddAbove F c₀ v)
        (Set.mem_insert_of_mem 0 ⟨zero_le_one, le_rfl, hmin _ h1C⟩)
    constructor
    · have hsum_eq : ∑ q ∈ R, lam F q v = ∑ q ∈ Cfin F R v, lam F q v := by
        symm
        exact Finset.sum_subset (fun q hq => hC_mem_R q hq)
          (fun q _ hq => lam_zero_of_not_cfin F R hmem_R v q hq)
      have hC_eq : Cfin F R v = (c₀ :: rest).toFinset := by
        ext q; rw [List.mem_toFinset, hlmem]
      rw [hsum_eq, hC_eq, List.sum_toFinset _ hnodup]
      exact (list_sum_lam_telescope F v c₀ rest hchain_psi hlast_zero').trans hphi_head
    · intro qStar hqStar
      obtain ⟨k, hk, hkq⟩ := List.mem_iff_getElem.mp ((hlmem qStar).mpr hqStar)
      have hdrop_cons : (c₀ :: rest).drop k = qStar :: (c₀ :: rest).drop (k + 1) := by
        rw [← hkq]; exact List.drop_eq_getElem_cons hk
      have hdrop_nodup : (qStar :: (c₀ :: rest).drop (k + 1)).Nodup := by
        rw [← hdrop_cons]; exact hnodup.drop
      have hdrop_chain : adjChain (fun a b => psi F a v = phi F b v)
          (qStar :: (c₀ :: rest).drop (k + 1)) := by
        rw [← hdrop_cons]; exact adjChain_drop k (c₀ :: rest) hchain_psi
      have hdrop_last :
          psi F ((qStar :: (c₀ :: rest).drop (k + 1)).getLast (List.cons_ne_nil _ _)) v = 0 := by
        have hdrop_ne : (c₀ :: rest).drop k ≠ [] := by
          rw [hdrop_cons]; exact List.cons_ne_nil _ _
        have h1 : (qStar :: (c₀ :: rest).drop (k + 1)).getLast (List.cons_ne_nil _ _) =
            ((c₀ :: rest).drop k).getLast hdrop_ne := by
          simp only [hdrop_cons]
        have heq : ((c₀ :: rest).drop k).getLast hdrop_ne =
            (c₀ :: rest).getLast (List.cons_ne_nil _ _) := by
          rw [List.getLast_eq_getElem, List.getLast_eq_getElem, List.getElem_drop]
          congr 1
          rw [List.length_drop]
          omega
        rw [h1, heq]; exact hlast_zero'
      have hdrop_mem : ∀ q, q ∈ (qStar :: (c₀ :: rest).drop (k + 1)) ↔
          q ∈ Cfin F R v ∧ qStar ≤ q := by
        intro q
        rw [← hdrop_cons]
        constructor
        · intro hq
          have hq' : q ∈ c₀ :: rest := List.mem_of_mem_drop hq
          refine ⟨(hlmem q).mp hq', ?_⟩
          obtain ⟨j, hj, rfl⟩ := List.mem_iff_getElem.mp hq
          have hjk : k + j < (c₀ :: rest).length := by
            rw [List.length_drop] at hj; omega
          have hidx : ((c₀ :: rest).drop k)[j]'hj = (c₀ :: rest)[k + j]'hjk :=
            List.getElem_drop
          rw [hidx, ← hkq]
          by_cases hj0 : j = 0
          · subst hj0; simp only [add_zero, Std.le_refl]
          · exact (List.pairwise_iff_getElem.mp hlpw k (k + j) hk hjk (by omega)).le
        · rintro ⟨hqC, hle_q⟩
          obtain ⟨j, hj, rfl⟩ := List.mem_iff_getElem.mp ((hlmem q).mpr hqC)
          have hkj : k ≤ j := by
            by_contra hlt
            push Not at hlt
            have hgt := List.pairwise_iff_getElem.mp hlpw j k hj hk hlt
            rw [hkq] at hgt
            exact not_lt_of_ge hle_q hgt
          rw [List.mem_iff_getElem]
          refine ⟨j - k, by rw [List.length_drop]; omega, ?_⟩
          rw [List.getElem_drop]
          congr 1; omega
      have hsum_eq : ∑ q ∈ R.filter (qStar ≤ ·), lam F q v =
          ∑ q ∈ (Cfin F R v).filter (qStar ≤ ·), lam F q v := by
        symm
        refine Finset.sum_subset (fun q hq => ?_) (fun q hq hnot => ?_)
        · rw [mem_filter] at hq ⊢; exact ⟨hC_mem_R q hq.1, hq.2⟩
        · rw [mem_filter] at hq hnot
          exact lam_zero_of_not_cfin F R hmem_R v q (fun hc => hnot ⟨hc, hq.2⟩)
      have hfilt_eq :
          (Cfin F R v).filter (qStar ≤ ·) = (qStar :: (c₀ :: rest).drop (k + 1)).toFinset := by
        ext q; rw [mem_filter, List.mem_toFinset, hdrop_mem]
      rw [hsum_eq, hfilt_eq, List.sum_toFinset _ hdrop_nodup]
      exact list_sum_lam_telescope F v qStar ((c₀ :: rest).drop (k + 1)) hdrop_chain hdrop_last

open Classical in
/-- Suffix Abel summation identity on a strictly increasing chain of active elements. -/
private lemma suffix_abel_eq (F : Sq → Sq) (R Rstar Rbdy : Finset Sq)
    (hF_mono : ∀ a b : Sq, a.r ≤ 1 → b.r ≤ 1 → a ≤ b → F a ≤ F b)
    (hmem_R : ∀ s : Sq, s.r ≤ 1 → F s ∈ R)
    (hRstar_sub : Rstar ⊆ R) (hRbdy_sub : Rbdy ⊆ R) (hdisj_sb : Disjoint Rstar Rbdy)
    (W : Sq → ℝ) (v : Pt)
    (hstar_C : ∀ s ∈ Rstar, s ∈ Cfin F R v)
    (hzero_out : ∀ q ∈ R, q ∉ Rstar → q ∉ Rbdy → lam F q v = 0) :
    ∀ (a : Sq) (tail : List Sq),
      (a :: tail).Pairwise (· < ·) →
      (∀ x, x ∈ a :: tail ↔ x ∈ Rstar ∧ a ≤ x) →
      ((a :: tail).map (fun q => W q * lam F q v)).sum =
        W a * phi F a v + abelDiff F W (a :: tail) v -
        ∑ q ∈ Rbdy.filter (a ≤ ·), lastLe W (a :: tail) q * lam F q v := by
  have hfiber_ids := fiber_identities F R hF_mono hmem_R v
  intro a tail
  induction tail generalizing a with
  | nil =>
    intro _ hsuf
    have haStar : a ∈ Rstar := ((hsuf a).mp (List.mem_cons_self ..)).1
    have hphi_a := hfiber_ids.2 a (hstar_C a haStar)
    have hfilt_split : ∑ q ∈ R.filter (a ≤ ·), lam F q v =
        lam F a v + ∑ q ∈ Rbdy.filter (a ≤ ·), lam F q v := by
      have hdisj' : Disjoint ({a} : Finset Sq) (Rbdy.filter (a ≤ ·)) := by
        rw [Finset.disjoint_singleton_left]
        intro hmem
        exact Finset.disjoint_left.mp hdisj_sb haStar (mem_filter.mp hmem).1
      rw [← Finset.sum_singleton (f := fun q => lam F q v) a, ← Finset.sum_union hdisj']
      symm
      refine Finset.sum_subset ?_ ?_
      · refine Finset.union_subset ?_ ?_
        · intro q hq; rw [mem_singleton.mp hq, mem_filter]
          exact ⟨hRstar_sub haStar, le_rfl⟩
        · intro q hq; rw [mem_filter] at hq ⊢
          exact ⟨hRbdy_sub hq.1, hq.2⟩
      · intro q hq hnot
        rw [mem_filter] at hq
        have hns : q ∉ Rstar := by
          intro hqStar
          have := (hsuf q).mpr ⟨hqStar, hq.2⟩
          rw [List.mem_singleton] at this
          exact hnot (mem_union_left _ (mem_singleton.mpr this))
        have hnb : q ∉ Rbdy := fun hqB =>
          hnot (mem_union_right _ (mem_filter.mpr ⟨hqB, hq.2⟩))
        exact hzero_out q hq.1 hns hnb
    simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil, add_zero,
      abelDiff, lastLe]
    rw [← Finset.mul_sum]
    have hlam_eq : lam F a v = phi F a v - ∑ q ∈ Rbdy.filter (a ≤ ·), lam F q v := by
      linarith
    rw [hlam_eq]; ring
  | cons b tail' ih =>
    intro hpw_ab hsuf
    have hab : a < b := (List.pairwise_cons.mp hpw_ab).1 b (List.mem_cons_self ..)
    have hpw_b : (b :: tail').Pairwise (· < ·) := (List.pairwise_cons.mp hpw_ab).2
    have hsuf_b : ∀ x, x ∈ b :: tail' ↔ x ∈ Rstar ∧ b ≤ x := by
      intro x
      constructor
      · intro hx
        have h1 := (hsuf x).mp (List.mem_cons_of_mem a hx)
        rcases List.mem_cons.mp hx with rfl | hxt
        · exact ⟨h1.1, le_rfl⟩
        · exact ⟨h1.1, ((List.pairwise_cons.mp hpw_b).1 x hxt).le⟩
      · rintro ⟨hxStar, hbx⟩
        have hxmem := (hsuf x).mpr ⟨hxStar, hab.le.trans hbx⟩
        rcases List.mem_cons.mp hxmem with rfl | hxb
        · exact absurd (lt_of_lt_of_le hab hbx) (lt_irrefl _)
        · exact hxb
    have ih_b := ih b hpw_b hsuf_b
    have haStar : a ∈ Rstar := ((hsuf a).mp (List.mem_cons_self ..)).1
    have hbStar : b ∈ Rstar := ((hsuf_b b).mp (List.mem_cons_self ..)).1
    have hphi_a := hfiber_ids.2 a (hstar_C a haStar)
    have hphi_b := hfiber_ids.2 b (hstar_C b hbStar)
    have hlam_a : lam F a v = phi F a v - phi F b v -
        ∑ q ∈ (Rbdy.filter (a ≤ ·)).filter (fun q => ¬ b ≤ q), lam F q v := by
      have hsplit_R : ∑ q ∈ R.filter (a ≤ ·), lam F q v =
          ∑ q ∈ (R.filter (a ≤ ·)).filter (b ≤ ·), lam F q v +
          ∑ q ∈ (R.filter (a ≤ ·)).filter (fun q => ¬ b ≤ q), lam F q v :=
        (Finset.sum_filter_add_sum_filter_not _ _ _).symm
      have hfilt_b : (R.filter (a ≤ ·)).filter (b ≤ ·) = R.filter (b ≤ ·) := by
        ext q; simp only [mem_filter]
        exact ⟨fun ⟨⟨hR, _⟩, hb⟩ => ⟨hR, hb⟩,
               fun ⟨hR, hb⟩ => ⟨⟨hR, hab.le.trans hb⟩, hb⟩⟩
      have hfilt_notb : ∑ q ∈ (R.filter (a ≤ ·)).filter (fun q => ¬ b ≤ q), lam F q v =
          lam F a v + ∑ q ∈ (Rbdy.filter (a ≤ ·)).filter (fun q => ¬ b ≤ q), lam F q v := by
        have hdisj' : Disjoint ({a} : Finset Sq)
            ((Rbdy.filter (a ≤ ·)).filter (fun q => ¬ b ≤ q)) := by
          rw [Finset.disjoint_singleton_left]
          intro hmem
          exact Finset.disjoint_left.mp hdisj_sb haStar
            (mem_filter.mp (mem_filter.mp hmem).1).1
        rw [← Finset.sum_singleton (f := fun q => lam F q v) a, ← Finset.sum_union hdisj']
        symm
        refine Finset.sum_subset ?_ ?_
        · refine Finset.union_subset ?_ ?_
          · intro q hq; rw [mem_singleton.mp hq, mem_filter, mem_filter]
            exact ⟨⟨hRstar_sub haStar, le_rfl⟩, not_le_of_gt hab⟩
          · intro q hq; simp only [mem_filter] at hq ⊢
            exact ⟨⟨hRbdy_sub hq.1.1, hq.1.2⟩, hq.2⟩
        · intro q hq hnot
          simp only [mem_filter] at hq
          have hns : q ∉ Rstar := by
            intro hqStar
            have := (hsuf q).mpr ⟨hqStar, hq.1.2⟩
            rcases List.mem_cons.mp this with rfl | hqb
            · exact hnot (mem_union_left _ (mem_singleton_self _))
            · exact hq.2 ((hsuf_b q).mp hqb).2
          have hnb : q ∉ Rbdy := fun hqB =>
            hnot (mem_union_right _ (mem_filter.mpr ⟨mem_filter.mpr ⟨hqB, hq.1.2⟩, hq.2⟩))
          exact hzero_out q hq.1.1 hns hnb
      rw [hfilt_b] at hsplit_R
      linarith
    have hlast_split :
        ∑ q ∈ Rbdy.filter (a ≤ ·), lastLe W (a :: b :: tail') q * lam F q v =
        ∑ q ∈ Rbdy.filter (b ≤ ·), lastLe W (b :: tail') q * lam F q v +
        W a * ∑ q ∈ (Rbdy.filter (a ≤ ·)).filter (fun q => ¬ b ≤ q), lam F q v := by
      rw [← Finset.sum_filter_add_sum_filter_not (Rbdy.filter (a ≤ ·)) (b ≤ ·)]
      congr 1
      · have hfb : (Rbdy.filter (a ≤ ·)).filter (b ≤ ·) = Rbdy.filter (b ≤ ·) := by
          ext q; simp only [mem_filter]
          exact ⟨fun ⟨⟨h, _⟩, hb⟩ => ⟨h, hb⟩,
                 fun ⟨h, hb⟩ => ⟨⟨h, hab.le.trans hb⟩, hb⟩⟩
        rw [hfb]
        exact Finset.sum_congr rfl fun q hq => by
          dsimp [lastLe]; simp only [(mem_filter.mp hq).2, ↓reduceIte]
      · rw [Finset.mul_sum]
        exact Finset.sum_congr rfl fun q hq => by
          dsimp [lastLe]; simp only [(mem_filter.mp hq).2, ↓reduceIte]
    simp only [List.map_cons, List.sum_cons, abelDiff] at ih_b ⊢
    rw [hlam_a, ih_b, hlast_split]; ring

/-- Top-level Abel decomposition of `∑ q ∈ R, W q * lam F q v` along a nonempty chain `q₀ :: rest`.
-/
private lemma top_abel_eq (F : Sq → Sq) (R Rstar Rbdy : Finset Sq)
    (hF_mono : ∀ a b : Sq, a.r ≤ 1 → b.r ≤ 1 → a ≤ b → F a ≤ F b)
    (hmem_R : ∀ s : Sq, s.r ≤ 1 → F s ∈ R)
    (hRstar_sub : Rstar ⊆ R) (hRbdy_sub : Rbdy ⊆ R) (hdisj_sb : Disjoint Rstar Rbdy)
    (q₀ : Sq) (rest : List Sq)
    (hlpw : (q₀ :: rest).Pairwise (· < ·))
    (hlmem : ∀ a, a ∈ q₀ :: rest ↔ a ∈ Rstar)
    (W : Sq → ℝ) (v : Pt)
    (hstar_C : ∀ s ∈ Rstar, s ∈ Cfin F R v)
    (hzero_out : ∀ q ∈ R, q ∉ Rstar → q ∉ Rbdy → lam F q v = 0) :
    ∑ q ∈ R, W q * lam F q v =
      W q₀ + abelDiff F W (q₀ :: rest) v +
      ∑ q ∈ Rbdy, (W q - lastLe W (q₀ :: rest) q) * lam F q v := by
  classical
  have hfiber_ids := fiber_identities F R hF_mono hmem_R v
  have hnodup : (q₀ :: rest).Nodup := hlpw.imp ne_of_lt
  have hsplit_sum : ∀ U : Sq → ℝ,
      ∑ q ∈ R, U q * lam F q v =
        ∑ q ∈ Rstar, U q * lam F q v + ∑ q ∈ Rbdy, U q * lam F q v := by
    intro U
    rw [← Finset.sum_union hdisj_sb]
    symm
    refine Finset.sum_subset (Finset.union_subset hRstar_sub hRbdy_sub) ?_
    intro q hq hnot
    have h0 := hzero_out q hq (fun h => hnot (mem_union_left _ h))
      (fun h => hnot (mem_union_right _ h))
    rw [h0, mul_zero]
  have hRstar_eq : Rstar = (q₀ :: rest).toFinset := by
    ext q; rw [List.mem_toFinset, hlmem]
  have hsum_Rstar : ∑ q ∈ Rstar, W q * lam F q v =
      ((q₀ :: rest).map (fun q => W q * lam F q v)).sum := by
    rw [hRstar_eq, List.sum_toFinset _ hnodup]
  have hsum_lam_star : ∑ q ∈ Rstar, lam F q v = 1 - ∑ q ∈ Rbdy, lam F q v := by
    have := hsplit_sum (fun _ => 1)
    simp only [one_mul] at this
    linarith [hfiber_ids.1]
  rw [hsplit_sum W, hsum_Rstar]
  cases rest with
  | nil =>
    have hlam_q₀ : lam F q₀ v = 1 - ∑ q ∈ Rbdy, lam F q v := by
      rw [hRstar_eq] at hsum_lam_star
      simpa using hsum_lam_star
    simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil, add_zero,
      abelDiff, lastLe]
    have hdist : ∑ q ∈ Rbdy, (W q - W q₀) * lam F q v =
        ∑ q ∈ Rbdy, W q * lam F q v - W q₀ * ∑ q ∈ Rbdy, lam F q v := by
      rw [Finset.mul_sum, ← Finset.sum_sub_distrib]
      exact Finset.sum_congr rfl fun q _ => by ring
    rw [hdist, hlam_q₀]; ring
  | cons q₁ rest' =>
    have hpw₁ : (q₁ :: rest').Pairwise (· < ·) := (List.pairwise_cons.mp hlpw).2
    have hq₀₁ : q₀ < q₁ := (List.pairwise_cons.mp hlpw).1 q₁ (List.mem_cons_self ..)
    have hsuf₁ : ∀ x, x ∈ q₁ :: rest' ↔ x ∈ Rstar ∧ q₁ ≤ x := by
      intro x
      constructor
      · intro hx
        have hxS := (hlmem x).mp (List.mem_cons_of_mem q₀ hx)
        rcases List.mem_cons.mp hx with rfl | hxr
        · exact ⟨hxS, le_rfl⟩
        · exact ⟨hxS, ((List.pairwise_cons.mp hpw₁).1 x hxr).le⟩
      · rintro ⟨hxS, h1x⟩
        rcases List.mem_cons.mp ((hlmem x).mpr hxS) with rfl | hxr
        · exact absurd (lt_of_lt_of_le hq₀₁ h1x) (lt_irrefl _)
        · exact hxr
    have hsuf_eq := suffix_abel_eq F R Rstar Rbdy hF_mono hmem_R hRstar_sub hRbdy_sub
      hdisj_sb W v hstar_C hzero_out q₁ rest' hpw₁ hsuf₁
    have hq₁Star : q₁ ∈ Rstar := ((hsuf₁ q₁).mp (List.mem_cons_self ..)).1
    have hphi_q₁ := hfiber_ids.2 q₁ (hstar_C q₁ hq₁Star)
    have hlam_tail : ((q₁ :: rest').map (fun q => lam F q v)).sum =
        phi F q₁ v - ∑ q ∈ Rbdy.filter (q₁ ≤ ·), lam F q v := by
      have hnodup₁ : (q₁ :: rest').Nodup := hpw₁.imp ne_of_lt
      rw [← List.sum_toFinset _ hnodup₁]
      have hdisj' : Disjoint (q₁ :: rest').toFinset (Rbdy.filter (q₁ ≤ ·)) := by
        rw [Finset.disjoint_left]
        intro q h1 h2
        rw [List.mem_toFinset] at h1
        exact Finset.disjoint_left.mp hdisj_sb ((hsuf₁ q).mp h1).1 (mem_filter.mp h2).1
      have htot : ∑ q ∈ (q₁ :: rest').toFinset, lam F q v +
          ∑ q ∈ Rbdy.filter (q₁ ≤ ·), lam F q v = ∑ q ∈ R.filter (q₁ ≤ ·), lam F q v := by
        rw [← Finset.sum_union hdisj']
        refine Finset.sum_subset ?_ ?_
        · refine Finset.union_subset ?_ ?_
          · intro q hq; rw [List.mem_toFinset] at hq
            have h := (hsuf₁ q).mp hq
            exact mem_filter.mpr ⟨hRstar_sub h.1, h.2⟩
          · intro q hq; rw [mem_filter] at hq ⊢
            exact ⟨hRbdy_sub hq.1, hq.2⟩
        · intro q hq hnot
          rw [mem_filter] at hq
          have hns : q ∉ Rstar := fun hqS =>
            hnot (mem_union_left _ (List.mem_toFinset.mpr ((hsuf₁ q).mpr ⟨hqS, hq.2⟩)))
          have hnb : q ∉ Rbdy := fun hqB =>
            hnot (mem_union_right _ (mem_filter.mpr ⟨hqB, hq.2⟩))
          exact hzero_out q hq.1 hns hnb
      linarith
    have hlam_q₀ : lam F q₀ v =
        1 - phi F q₁ v - ∑ q ∈ Rbdy.filter (fun q => ¬ q₁ ≤ q), lam F q v := by
      have hstar_cons : ∑ q ∈ Rstar, lam F q v =
          lam F q₀ v + ((q₁ :: rest').map (fun q => lam F q v)).sum := by
        rw [hRstar_eq, List.sum_toFinset _ hnodup]
        simp only [List.map_cons, List.sum_cons]
      have hrbdy_split := (Finset.sum_filter_add_sum_filter_not Rbdy (q₁ ≤ ·)
        (fun q => lam F q v)).symm
      linarith
    have hlast_split :
        ∑ q ∈ Rbdy, (W q - lastLe W (q₀ :: q₁ :: rest') q) * lam F q v =
        ∑ q ∈ Rbdy, W q * lam F q v -
        ∑ q ∈ Rbdy.filter (q₁ ≤ ·), lastLe W (q₁ :: rest') q * lam F q v -
        W q₀ * ∑ q ∈ Rbdy.filter (fun q => ¬ q₁ ≤ q), lam F q v := by
      have h1 : ∑ q ∈ Rbdy, (W q - lastLe W (q₀ :: q₁ :: rest') q) * lam F q v =
          ∑ q ∈ Rbdy, W q * lam F q v -
          ∑ q ∈ Rbdy, lastLe W (q₀ :: q₁ :: rest') q * lam F q v := by
        rw [← Finset.sum_sub_distrib]
        exact Finset.sum_congr rfl fun q _ => by ring
      have h2 : ∑ q ∈ Rbdy, lastLe W (q₀ :: q₁ :: rest') q * lam F q v =
          ∑ q ∈ Rbdy.filter (q₁ ≤ ·), lastLe W (q₁ :: rest') q * lam F q v +
          W q₀ * ∑ q ∈ Rbdy.filter (fun q => ¬ q₁ ≤ q), lam F q v := by
        rw [← Finset.sum_filter_add_sum_filter_not Rbdy (q₁ ≤ ·)]
        congr 1
        · exact Finset.sum_congr rfl fun q hq => by
            dsimp [lastLe]; simp only [(mem_filter.mp hq).2, ↓reduceIte]
        · rw [Finset.mul_sum]
          exact Finset.sum_congr rfl fun q hq => by
            dsimp [lastLe]; simp only [(mem_filter.mp hq).2, ↓reduceIte]
      linarith
    simp only [List.map_cons, List.sum_cons, abelDiff] at hsuf_eq ⊢
    rw [hlam_q₀, hsuf_eq, hlast_split]; ring

/-- Per-cell discrete divergence bound when the active chain `q₀ :: rest` is nonempty. -/
private lemma cell_div_bound_cons (F : Sq → Sq) (R Rstar Rbdy : Finset Sq)
    (hF_mono : ∀ a b : Sq, a.r ≤ 1 → b.r ≤ 1 → a ≤ b → F a ≤ F b)
    (hmem_R : ∀ s : Sq, s.r ≤ 1 → F s ∈ R)
    (hRstar_sub : Rstar ⊆ R) (hRbdy_sub : Rbdy ⊆ R) (hdisj_sb : Disjoint Rstar Rbdy)
    (hR_diff_x : ∀ q₁ ∈ R, ∀ q₂ ∈ R, |q₁.x - q₂.x| ≤ 2)
    (hR_diff_y : ∀ q₁ ∈ R, ∀ q₂ ∈ R, |q₁.y - q₂.y| ≤ 2)
    (m : ℕ) (i j : Fin (2 ^ m))
    (q₀ : Sq) (rest : List Sq)
    (hlpw : (q₀ :: rest).Pairwise (· < ·))
    (hlmem : ∀ x, x ∈ q₀ :: rest ↔ x ∈ Rstar)
    (hq₀r : q₀.r < 1 + cConst)
    (hstar_pos : ∀ s ∈ Rstar,
      0 < lam F s (gridPt m i.castSucc j.castSucc) ∧
      0 < lam F s (gridPt m i.succ j.castSucc) ∧
      0 < lam F s (gridPt m i.castSucc j.succ) ∧
      0 < lam F s (gridPt m i.succ j.succ))
    (hzero_outside : ∀ q ∈ R, q ∉ Rstar → q ∉ Rbdy →
      lam F q (gridPt m i.castSucc j.castSucc) = 0 ∧
      lam F q (gridPt m i.succ j.castSucc) = 0 ∧
      lam F q (gridPt m i.castSucc j.succ) = 0 ∧
      lam F q (gridPt m i.succ j.succ) = 0) :
    let A := gridPt m i.castSucc j.castSucc
    let B := gridPt m i.succ j.castSucc
    let C := gridPt m i.castSucc j.succ
    let D := gridPt m i.succ j.succ
    dx (Gfun F R) A B C D + dy (Hfun F R) A B C D ≤
      (1 + cConst) / ((2 ^ m : ℕ) : ℝ) +
      4 * ∑ q ∈ Rbdy, cornerMax F q m i j := by
  classical
  dsimp only
  let A := gridPt m i.castSucc j.castSucc
  let B := gridPt m i.succ j.castSucc
  let C := gridPt m i.castSucc j.succ
  let D := gridPt m i.succ j.succ
  let h : ℝ := 1 / ((2 ^ m : ℕ) : ℝ)
  have hpos : 0 < h := by dsimp [h]; positivity
  have hcorners := corners_mem_cellSet m i j
  have hDA : max |D.x - A.x| |D.y - A.y| ≤ h := cellSet_dist_le hcorners.2.2.2 hcorners.1
  have hBC : max |B.x - C.x| |B.y - C.y| ≤ h := cellSet_dist_le hcorners.2.1 hcorners.2.2.1
  have hmem_C := mem_cfin_of_lam_pos F R hmem_R
  have htop_abel : ∀ (W : Sq → ℝ) (v : Pt), v ∈ ({A, B, C, D} : Finset Pt) →
      ∑ q ∈ R, W q * lam F q v =
        W q₀ + abelDiff F W (q₀ :: rest) v +
        ∑ q ∈ Rbdy, (W q - lastLe W (q₀ :: rest) q) * lam F q v := by
    intro W v hv
    apply top_abel_eq F R Rstar Rbdy hF_mono hmem_R
      hRstar_sub hRbdy_sub hdisj_sb q₀ rest hlpw hlmem W v
    · intro s hs
      have hpos4 := hstar_pos s hs
      simp only [mem_insert, mem_singleton] at hv
      rcases hv with rfl | rfl | rfl | rfl
      · exact hmem_C A s hpos4.1
      · exact hmem_C B s hpos4.2.1
      · exact hmem_C C s hpos4.2.2.1
      · exact hmem_C D s hpos4.2.2.2
    · intro q hq hns hnb
      have h0 := hzero_outside q hq hns hnb
      simp only [mem_insert, mem_singleton] at hv
      rcases hv with rfl | rfl | rfl | rfl
      · exact h0.1
      · exact h0.2.1
      · exact h0.2.2.1
      · exact h0.2.2.2
  have hdxG : dx (Gfun F R) A B C D =
      dx (abelDiff F Sq.x (q₀ :: rest)) A B C D +
      ∑ q ∈ Rbdy, (q.x - lastLe Sq.x (q₀ :: rest) q) * dx (lam F q) A B C D := by
    have hA := htop_abel Sq.x A (by simp)
    have hB := htop_abel Sq.x B (by simp)
    have hC := htop_abel Sq.x C (by simp)
    have hD := htop_abel Sq.x D (by simp)
    dsimp [dx, Gfun]
    rw [hA, hB, hC, hD]
    have hsum :
        (∑ q ∈ Rbdy, (q.x - lastLe Sq.x (q₀ :: rest) q) * lam F q B +
         ∑ q ∈ Rbdy, (q.x - lastLe Sq.x (q₀ :: rest) q) * lam F q D -
         ∑ q ∈ Rbdy, (q.x - lastLe Sq.x (q₀ :: rest) q) * lam F q A -
         ∑ q ∈ Rbdy, (q.x - lastLe Sq.x (q₀ :: rest) q) * lam F q C) / 2 =
        ∑ q ∈ Rbdy, (q.x - lastLe Sq.x (q₀ :: rest) q) *
          ((lam F q B + lam F q D - lam F q A - lam F q C) / 2) := by
      rw [← Finset.sum_add_distrib, ← Finset.sum_sub_distrib,
        ← Finset.sum_sub_distrib, Finset.sum_div]
      exact Finset.sum_congr rfl fun q _ => by ring
    linarith
  have hdyH : dy (Hfun F R) A B C D =
      dy (abelDiff F Sq.y (q₀ :: rest)) A B C D +
      ∑ q ∈ Rbdy, (q.y - lastLe Sq.y (q₀ :: rest) q) * dy (lam F q) A B C D := by
    have hA := htop_abel Sq.y A (by simp)
    have hB := htop_abel Sq.y B (by simp)
    have hC := htop_abel Sq.y C (by simp)
    have hD := htop_abel Sq.y D (by simp)
    dsimp [dy, Hfun]
    rw [hA, hB, hC, hD]
    have hsum :
        (∑ q ∈ Rbdy, (q.y - lastLe Sq.y (q₀ :: rest) q) * lam F q C +
         ∑ q ∈ Rbdy, (q.y - lastLe Sq.y (q₀ :: rest) q) * lam F q D -
         ∑ q ∈ Rbdy, (q.y - lastLe Sq.y (q₀ :: rest) q) * lam F q A -
         ∑ q ∈ Rbdy, (q.y - lastLe Sq.y (q₀ :: rest) q) * lam F q B) / 2 =
        ∑ q ∈ Rbdy, (q.y - lastLe Sq.y (q₀ :: rest) q) *
          ((lam F q C + lam F q D - lam F q A - lam F q B) / 2) := by
      rw [← Finset.sum_add_distrib, ← Finset.sum_sub_distrib,
        ← Finset.sum_sub_distrib, Finset.sum_div]
      exact Finset.sum_congr rfl fun q _ => by ring
    linarith
  have hmain := abelDiff_bound F hF_mono A B C D h hDA hBC q₀ rest hlpw
  have hlast_r : 0 ≤ ((q₀ :: rest).getLast (List.cons_ne_nil q₀ rest)).r := Sq.hr _
  have hmain_le : dx (abelDiff F Sq.x (q₀ :: rest)) A B C D +
      dy (abelDiff F Sq.y (q₀ :: rest)) A B C D ≤ (1 + cConst) / ((2 ^ m : ℕ) : ℝ) := by
    have hstep1 :
        (q₀.r - ((q₀ :: rest).getLast (List.cons_ne_nil q₀ rest)).r) * h ≤ (1 + cConst) * h :=
      mul_le_mul_of_nonneg_right (by linarith) hpos.le
    have h1c_eq : (1 + cConst) * h = (1 + cConst) / ((2 ^ m : ℕ) : ℝ) := by dsimp [h]; ring
    exact (hmain.trans hstep1).trans h1c_eq.le
  have hlam_dx_le : ∀ q, |dx (lam F q) A B C D| ≤ cornerMax F q m i j := fun q =>
    abs_dx_le_max (lam_nonneg F q A) (lam_nonneg F q B) (lam_nonneg F q C) (lam_nonneg F q D)
      (le_trans (le_max_left _ _) (le_max_left _ _))
      (le_trans (le_max_right _ _) (le_max_left _ _))
      (le_trans (le_max_left _ _) (le_max_right _ _))
      (le_trans (le_max_right _ _) (le_max_right _ _))
  have hlam_dy_le : ∀ q, |dy (lam F q) A B C D| ≤ cornerMax F q m i j := fun q =>
    abs_dy_le_max (lam_nonneg F q A) (lam_nonneg F q B) (lam_nonneg F q C) (lam_nonneg F q D)
      (le_trans (le_max_left _ _) (le_max_left _ _))
      (le_trans (le_max_right _ _) (le_max_left _ _))
      (le_trans (le_max_left _ _) (le_max_right _ _))
      (le_trans (le_max_right _ _) (le_max_right _ _))
  have hbdy_le :
      ∑ q ∈ Rbdy, (q.x - lastLe Sq.x (q₀ :: rest) q) * dx (lam F q) A B C D +
      ∑ q ∈ Rbdy, (q.y - lastLe Sq.y (q₀ :: rest) q) * dy (lam F q) A B C D ≤
      4 * ∑ q ∈ Rbdy, cornerMax F q m i j := by
    rw [← Finset.sum_add_distrib, Finset.mul_sum]
    apply Finset.sum_le_sum
    intro q hq
    have hqR : q ∈ R := hRbdy_sub hq
    obtain ⟨bx, hbx_mem, hbx_eq⟩ := lastLe_mem Sq.x q₀ rest q
    obtain ⟨by_, hby_mem, hby_eq⟩ := lastLe_mem Sq.y q₀ rest q
    have hbxR : bx ∈ R := hRstar_sub ((hlmem bx).mp hbx_mem)
    have hbyR : by_ ∈ R := hRstar_sub ((hlmem by_).mp hby_mem)
    have h1 : (q.x - lastLe Sq.x (q₀ :: rest) q) * dx (lam F q) A B C D ≤
        2 * cornerMax F q m i j := by
      rw [hbx_eq]
      calc (q.x - bx.x) * dx (lam F q) A B C D
          ≤ |(q.x - bx.x) * dx (lam F q) A B C D| := le_abs_self _
        _ = |q.x - bx.x| * |dx (lam F q) A B C D| := abs_mul _ _
        _ ≤ 2 * cornerMax F q m i j :=
            mul_le_mul (hR_diff_x q hqR bx hbxR) (hlam_dx_le q) (abs_nonneg _) (by norm_num)
    have h2 : (q.y - lastLe Sq.y (q₀ :: rest) q) * dy (lam F q) A B C D ≤
        2 * cornerMax F q m i j := by
      rw [hby_eq]
      calc (q.y - by_.y) * dy (lam F q) A B C D
          ≤ |(q.y - by_.y) * dy (lam F q) A B C D| := le_abs_self _
        _ = |q.y - by_.y| * |dy (lam F q) A B C D| := abs_mul _ _
        _ ≤ 2 * cornerMax F q m i j :=
            mul_le_mul (hR_diff_y q hqR by_ hbyR) (hlam_dy_le q) (abs_nonneg _) (by norm_num)
    linarith
  linarith

/-- Step 4C: Per-cell discrete divergence bound via Abel summation along the active chain. -/
private lemma cell_div_bound (F : Sq → Sq) (R : Finset Sq)
    (hF_le : ∀ s : Sq, s.r ≤ 1 → F s ≤ s)
    (hF_r : ∀ s : Sq, s.r ≤ 1 → (F s).r < s.r + cConst)
    (hF_mono : ∀ a b : Sq, a.r ≤ 1 → b.r ≤ 1 → a ≤ b → F a ≤ F b)
    (hmem_R : ∀ s : Sq, s.r ≤ 1 → F s ∈ R)
    (hR_orig : ∀ q ∈ R, ∃ s : Sq, s.r ≤ 1 ∧ F s = q)
    (m : ℕ) (i j : Fin (2 ^ m)) :
    let A := gridPt m i.castSucc j.castSucc
    let B := gridPt m i.succ j.castSucc
    let C := gridPt m i.castSucc j.succ
    let D := gridPt m i.succ j.succ
    dx (Gfun F R) A B C D + dy (Hfun F R) A B C D ≤
      (1 + cConst) / ((2 ^ m : ℕ) : ℝ) +
      4 * ∑ q ∈ R, if (i, j) ∈ hitsZero F m q then cornerMax F q m i j else 0 := by
  classical
  dsimp only
  let c := cConst
  let G := Gfun F R
  let H := Hfun F R
  have hR_bounds : ∀ q ∈ R,
      -c < q.x ∧ q.x < 1 + c ∧ -c < q.y ∧ q.y < 1 + c ∧ q.r < 1 + c := by
    intro q hq
    obtain ⟨s, hs1, rfl⟩ := hR_orig q hq
    have hle := hF_le s hs1
    have hrr := hF_r s hs1
    have hx := abs_le.mp (sq_le_abs_x hle)
    have hy := abs_le.mp (sq_le_abs_y hle)
    exact ⟨by linarith [s.hx₀], by linarith [s.hx₁],
           by linarith [s.hy₀], by linarith [s.hy₁], by linarith⟩
  have hR_abs_x : ∀ q ∈ R, |q.x| ≤ 2 := fun q hq => by
    have hb := hR_bounds q hq; rw [abs_le]; dsimp [c, cConst] at hb; constructor <;> linarith
  have hR_abs_y : ∀ q ∈ R, |q.y| ≤ 2 := fun q hq => by
    have hb := hR_bounds q hq; rw [abs_le]; dsimp [c, cConst] at hb; constructor <;> linarith
  have hR_diff_x : ∀ q₁ ∈ R, ∀ q₂ ∈ R, |q₁.x - q₂.x| ≤ 2 := fun q₁ h1 q₂ h2 => by
    have b1 := hR_bounds q₁ h1; have b2 := hR_bounds q₂ h2
    rw [abs_le]; dsimp [c, cConst] at b1 b2; constructor <;> linarith
  have hR_diff_y : ∀ q₁ ∈ R, ∀ q₂ ∈ R, |q₁.y - q₂.y| ≤ 2 := fun q₁ h1 q₂ h2 => by
    have b1 := hR_bounds q₁ h1; have b2 := hR_bounds q₂ h2
    rw [abs_le]; dsimp [c, cConst] at b1 b2; constructor <;> linarith
  have hC_lin := cfin_lin F R hF_mono
  have hmem_C_of_lam_pos := mem_cfin_of_lam_pos F R hmem_R
  let A := gridPt m i.castSucc j.castSucc
  let B := gridPt m i.succ j.castSucc
  let C := gridPt m i.castSucc j.succ
  let D := gridPt m i.succ j.succ
  have hcorners := corners_mem_cellSet m i j
  let Rstar : Finset Sq := R.filter (fun q =>
    0 < lam F q A ∧ 0 < lam F q B ∧ 0 < lam F q C ∧ 0 < lam F q D)
  let Rbdy : Finset Sq := R.filter (fun q =>
    (lam F q A = 0 ∨ lam F q B = 0 ∨ lam F q C = 0 ∨ lam F q D = 0) ∧
    (0 < lam F q A ∨ 0 < lam F q B ∨ 0 < lam F q C ∨ 0 < lam F q D))
  have hdisj_sb : Disjoint Rstar Rbdy := by
    rw [Finset.disjoint_left]
    intro q h1 h2
    have h1' := (mem_filter.mp h1).2
    have h2' := (mem_filter.mp h2).2.1
    rcases h2' with h0 | h0 | h0 | h0 <;> linarith
  have hzero_outside : ∀ q ∈ R, q ∉ Rstar → q ∉ Rbdy →
      lam F q A = 0 ∧ lam F q B = 0 ∧ lam F q C = 0 ∧ lam F q D = 0 := by
    intro q hq hns hnb
    have ha := lam_nonneg F q A; have hb := lam_nonneg F q B
    have hc := lam_nonneg F q C; have hd := lam_nonneg F q D
    by_contra hnot
    have hpos_one : 0 < lam F q A ∨ 0 < lam F q B ∨ 0 < lam F q C ∨ 0 < lam F q D := by
      by_contra hall; push Not at hall
      exact hnot ⟨by linarith, by linarith, by linarith, by linarith⟩
    have hzero_one : lam F q A = 0 ∨ lam F q B = 0 ∨ lam F q C = 0 ∨ lam F q D = 0 := by
      by_contra hall; push Not at hall
      exact hns (mem_filter.mpr ⟨hq,
        lt_of_le_of_ne ha (Ne.symm hall.1), lt_of_le_of_ne hb (Ne.symm hall.2.1),
        lt_of_le_of_ne hc (Ne.symm hall.2.2.1), lt_of_le_of_ne hd (Ne.symm hall.2.2.2)⟩)
    exact hnb (mem_filter.mpr ⟨hq, hzero_one, hpos_one⟩)
  have hRbdy_hits : ∀ q ∈ Rbdy, (i, j) ∈ hitsZero F m q := by
    intro q hq
    simp only [hitsZero, mem_filter, mem_univ, true_and]
    rcases (mem_filter.mp hq).2.1 with h0 | h0 | h0 | h0
    · exact ⟨A, hcorners.1, h0⟩
    · exact ⟨B, hcorners.2.1, h0⟩
    · exact ⟨C, hcorners.2.2.1, h0⟩
    · exact ⟨D, hcorners.2.2.2, h0⟩
  have hsum_bdy_le : ∑ q ∈ Rbdy, cornerMax F q m i j ≤
      ∑ q ∈ R, if (i, j) ∈ hitsZero F m q then cornerMax F q m i j else 0 := by
    calc ∑ q ∈ Rbdy, cornerMax F q m i j
        = ∑ q ∈ Rbdy, if (i, j) ∈ hitsZero F m q then cornerMax F q m i j else 0 :=
          Finset.sum_congr rfl fun q hq => by simp only [hRbdy_hits q hq, ↓reduceIte]
      _ ≤ ∑ q ∈ R, if (i, j) ∈ hitsZero F m q then cornerMax F q m i j else 0 := by
          apply Finset.sum_le_sum_of_subset_of_nonneg (Finset.filter_subset _ _)
          intro q _ _
          split_ifs
          · exact le_trans (lam_nonneg F q A) (le_trans (le_max_left _ _) (le_max_left _ _))
          · exact le_rfl
  by_cases hRstar_empty : Rstar = ∅
  · have hsplit_sum : ∀ (W : Sq → ℝ) (v : Pt), v ∈ ({A, B, C, D} : Finset Pt) →
        ∑ q ∈ R, W q * lam F q v = ∑ q ∈ Rbdy, W q * lam F q v := by
      intro W v hv
      symm
      refine Finset.sum_subset (Finset.filter_subset _ _) ?_
      intro q hq hnot
      have hns : q ∉ Rstar := by rw [hRstar_empty]; simp only [notMem_empty, not_false_eq_true]
      have h0 := hzero_outside q hq hns hnot
      simp only [mem_insert, mem_singleton] at hv
      rcases hv with rfl | rfl | rfl | rfl <;> simp [h0]
    have hlam_dx_le : ∀ q, |dx (lam F q) A B C D| ≤ cornerMax F q m i j := fun q =>
      abs_dx_le_max (lam_nonneg F q A) (lam_nonneg F q B) (lam_nonneg F q C) (lam_nonneg F q D)
        (le_trans (le_max_left _ _) (le_max_left _ _))
        (le_trans (le_max_right _ _) (le_max_left _ _))
        (le_trans (le_max_left _ _) (le_max_right _ _))
        (le_trans (le_max_right _ _) (le_max_right _ _))
    have hlam_dy_le : ∀ q, |dy (lam F q) A B C D| ≤ cornerMax F q m i j := fun q =>
      abs_dy_le_max (lam_nonneg F q A) (lam_nonneg F q B) (lam_nonneg F q C) (lam_nonneg F q D)
        (le_trans (le_max_left _ _) (le_max_left _ _))
        (le_trans (le_max_right _ _) (le_max_left _ _))
        (le_trans (le_max_left _ _) (le_max_right _ _))
        (le_trans (le_max_right _ _) (le_max_right _ _))
    have hdxG : dx G A B C D = ∑ q ∈ Rbdy, q.x * dx (lam F q) A B C D := by
      dsimp [dx, G, Gfun]
      rw [hsplit_sum Sq.x A (by simp), hsplit_sum Sq.x B (by simp),
        hsplit_sum Sq.x C (by simp), hsplit_sum Sq.x D (by simp),
        ← Finset.sum_add_distrib, ← Finset.sum_sub_distrib,
        ← Finset.sum_sub_distrib, Finset.sum_div]
      exact Finset.sum_congr rfl fun q _ => by ring
    have hdyH : dy H A B C D = ∑ q ∈ Rbdy, q.y * dy (lam F q) A B C D := by
      dsimp [dy, H, Hfun]
      rw [hsplit_sum Sq.y A (by simp), hsplit_sum Sq.y B (by simp),
        hsplit_sum Sq.y C (by simp), hsplit_sum Sq.y D (by simp),
        ← Finset.sum_add_distrib, ← Finset.sum_sub_distrib,
        ← Finset.sum_sub_distrib, Finset.sum_div]
      exact Finset.sum_congr rfl fun q _ => by ring
    change dx G A B C D + dy H A B C D ≤ _
    rw [hdxG, hdyH, ← Finset.sum_add_distrib]
    have hbd : ∑ q ∈ Rbdy, (q.x * dx (lam F q) A B C D + q.y * dy (lam F q) A B C D) ≤
        ∑ q ∈ Rbdy, 4 * cornerMax F q m i j := by
      apply Finset.sum_le_sum
      intro q hq
      have hqR : q ∈ R := (mem_filter.mp hq).1
      have h1 : q.x * dx (lam F q) A B C D ≤ 2 * cornerMax F q m i j :=
        calc q.x * dx (lam F q) A B C D
            ≤ |q.x * dx (lam F q) A B C D| := le_abs_self _
          _ = |q.x| * |dx (lam F q) A B C D| := abs_mul _ _
          _ ≤ 2 * cornerMax F q m i j :=
              mul_le_mul (hR_abs_x q hqR) (hlam_dx_le q) (abs_nonneg _) (by norm_num)
      have h2 : q.y * dy (lam F q) A B C D ≤ 2 * cornerMax F q m i j :=
        calc q.y * dy (lam F q) A B C D
            ≤ |q.y * dy (lam F q) A B C D| := le_abs_self _
          _ = |q.y| * |dy (lam F q) A B C D| := abs_mul _ _
          _ ≤ 2 * cornerMax F q m i j :=
              mul_le_mul (hR_abs_y q hqR) (hlam_dy_le q) (abs_nonneg _) (by norm_num)
      linarith
    rw [← Finset.mul_sum] at hbd
    have h1c : 0 ≤ (1 + cConst) / ((2 ^ m : ℕ) : ℝ) := by positivity
    linarith
  · have hRstar_lin : ∀ a ∈ Rstar, ∀ b ∈ Rstar, a ≤ b ∨ b ≤ a := fun a ha b hb =>
      hC_lin A a (hmem_C_of_lam_pos A a (mem_filter.mp ha).2.1)
               b (hmem_C_of_lam_pos A b (mem_filter.mp hb).2.1)
    obtain ⟨l, hlpw, hlmem⟩ := exists_sorted_chain Rstar hRstar_lin
    cases hle : l with
    | nil =>
      exfalso; apply hRstar_empty
      ext q; simp only [Finset.notMem_empty, iff_false]
      intro hq; have := (hlmem q).mpr hq; rw [hle] at this; simp only [List.not_mem_nil] at this
    | cons q₀ rest =>
      rw [hle] at hlpw hlmem
      have hq₀R : q₀ ∈ R := (mem_filter.mp ((hlmem q₀).mp (List.mem_cons_self ..))).1
      have hcons := cell_div_bound_cons F R Rstar Rbdy hF_mono hmem_R
        (Finset.filter_subset _ _) (Finset.filter_subset _ _) hdisj_sb
        hR_diff_x hR_diff_y m i j q₀ rest hlpw hlmem (hR_bounds q₀ hq₀R).2.2.2.2
        (fun s hs => (mem_filter.mp hs).2) hzero_outside
      linarith

/-- Boundary value bounds for `Gfun` and `Hfun` on the four edges of `[0, 1]²`. -/
private lemma boundary_bounds_GH (F : Sq → Sq) (R : Finset Sq)
    (hF_le : ∀ s : Sq, s.r ≤ 1 → F s ≤ s)
    (hF_r : ∀ s : Sq, s.r ≤ 1 → (F s).r < s.r + cConst)
    (hF_mono : ∀ a b : Sq, a.r ≤ 1 → b.r ≤ 1 → a ≤ b → F a ≤ F b)
    (hmem_R : ∀ s : Sq, s.r ≤ 1 → F s ∈ R) :
    (∀ v : Pt, v.x = 1 → 1 - cConst ≤ Gfun F R v) ∧
    (∀ v : Pt, v.x = 0 → Gfun F R v ≤ cConst) ∧
    (∀ v : Pt, v.y = 1 → 1 - cConst ≤ Hfun F R v) ∧
    (∀ v : Pt, v.y = 0 → Hfun F R v ≤ cConst) := by
  classical
  have hfiber_ids := fiber_identities F R hF_mono hmem_R
  refine ⟨?_, ?_, ?_, ?_⟩
  · intro v hvx
    have h1 := (hfiber_ids v).1
    have hle : ∑ q ∈ R, (1 - cConst) * lam F q v ≤ ∑ q ∈ R, q.x * lam F q v := by
      apply Finset.sum_le_sum; intro q _
      by_cases hqC : q ∈ Cfin F R v
      · obtain ⟨r, hr₀, hr₁, rfl⟩ := (mem_filter.mp hqC).2
        have hmr : (mkSq v r).r ≤ 1 := by dsimp [mkSq]; rw [max_eq_left hr₀]; exact hr₁
        have hx := abs_le.mp (sq_le_abs_x (hF_le (mkSq v r) hmr))
        have hqr := hF_r (mkSq v r) hmr
        have hmx : (mkSq v r).x = 1 := hvx
        have hmr_eq : (mkSq v r).r = r := by dsimp [mkSq]; exact max_eq_left hr₀
        exact mul_le_mul_of_nonneg_right (by linarith) (lam_nonneg F _ v)
      · rw [lam_zero_of_not_cfin F R hmem_R v q hqC, mul_zero, mul_zero]
    rw [← Finset.mul_sum, h1, mul_one] at hle; exact hle
  · intro v hvx
    have h1 := (hfiber_ids v).1
    have hle : ∑ q ∈ R, q.x * lam F q v ≤ ∑ q ∈ R, cConst * lam F q v := by
      apply Finset.sum_le_sum; intro q _
      by_cases hqC : q ∈ Cfin F R v
      · obtain ⟨r, hr₀, hr₁, rfl⟩ := (mem_filter.mp hqC).2
        have hmr : (mkSq v r).r ≤ 1 := by dsimp [mkSq]; rw [max_eq_left hr₀]; exact hr₁
        have hx := abs_le.mp (sq_le_abs_x (hF_le (mkSq v r) hmr))
        have hqr := hF_r (mkSq v r) hmr
        have hmx : (mkSq v r).x = 0 := hvx
        have hmr_eq : (mkSq v r).r = r := by dsimp [mkSq]; exact max_eq_left hr₀
        exact mul_le_mul_of_nonneg_right (by linarith) (lam_nonneg F _ v)
      · rw [lam_zero_of_not_cfin F R hmem_R v q hqC, mul_zero, mul_zero]
    rw [← Finset.mul_sum, h1, mul_one] at hle; exact hle
  · intro v hvy
    have h1 := (hfiber_ids v).1
    have hle : ∑ q ∈ R, (1 - cConst) * lam F q v ≤ ∑ q ∈ R, q.y * lam F q v := by
      apply Finset.sum_le_sum; intro q _
      by_cases hqC : q ∈ Cfin F R v
      · obtain ⟨r, hr₀, hr₁, rfl⟩ := (mem_filter.mp hqC).2
        have hmr : (mkSq v r).r ≤ 1 := by dsimp [mkSq]; rw [max_eq_left hr₀]; exact hr₁
        have hy := abs_le.mp (sq_le_abs_y (hF_le (mkSq v r) hmr))
        have hqr := hF_r (mkSq v r) hmr
        have hmy : (mkSq v r).y = 1 := hvy
        have hmr_eq : (mkSq v r).r = r := by dsimp [mkSq]; exact max_eq_left hr₀
        exact mul_le_mul_of_nonneg_right (by linarith) (lam_nonneg F _ v)
      · rw [lam_zero_of_not_cfin F R hmem_R v q hqC, mul_zero, mul_zero]
    rw [← Finset.mul_sum, h1, mul_one] at hle; exact hle
  · intro v hvy
    have h1 := (hfiber_ids v).1
    have hle : ∑ q ∈ R, q.y * lam F q v ≤ ∑ q ∈ R, cConst * lam F q v := by
      apply Finset.sum_le_sum; intro q _
      by_cases hqC : q ∈ Cfin F R v
      · obtain ⟨r, hr₀, hr₁, rfl⟩ := (mem_filter.mp hqC).2
        have hmr : (mkSq v r).r ≤ 1 := by dsimp [mkSq]; rw [max_eq_left hr₀]; exact hr₁
        have hy := abs_le.mp (sq_le_abs_y (hF_le (mkSq v r) hmr))
        have hqr := hF_r (mkSq v r) hmr
        have hmy : (mkSq v r).y = 0 := hvy
        have hmr_eq : (mkSq v r).r = r := by dsimp [mkSq]; exact max_eq_left hr₀
        exact mul_le_mul_of_nonneg_right (by linarith) (lam_nonneg F _ v)
      · rw [lam_zero_of_not_cfin F R hmem_R v q hqC, mul_zero, mul_zero]
    rw [← Finset.mul_sum, h1, mul_one] at hle; exact hle

/-- Per-element boundary cell sum bound via dyadic refinement counting. -/
private lemma hitsZero_cornerMax_bound (F : Sq → Sq)
    (hF_mono : ∀ a b : Sq, a.r ≤ 1 → b.r ≤ 1 → a ≤ b → F a ≤ F b)
    (m k : ℕ) (q : Sq) :
    ∑ p ∈ hitsZero F m q, cornerMax F q m p.1 p.2 ≤
      2 * ((2 ^ m : ℕ) : ℝ) / ((2 ^ k : ℕ) : ℝ) +
      2 * ((2 ^ m : ℕ) : ℝ) * ((4 ^ k : ℕ) : ℝ) *
        (((hitsZero F m q).card : ℝ) / ((4 ^ m : ℕ) : ℝ) -
         ((hitsZero F (m + k) q).card : ℝ) / ((4 ^ (m + k) : ℕ) : ℝ)) := by
  classical
  let N : ℕ := 2 ^ m
  let Pbad : Fin N × Fin N → Prop :=
    fun p => 2 / ((2 ^ (m + k) : ℕ) : ℝ) < cornerMax F q m p.1 p.2
  have hsplit := (Finset.sum_filter_add_sum_filter_not (hitsZero F m q) Pbad
    (fun p => cornerMax F q m p.1 p.2)).symm
  have hgood_bound :
      ∑ p ∈ (hitsZero F m q).filter (fun p => ¬ Pbad p),
        cornerMax F q m p.1 p.2 ≤ 2 * (N : ℝ) / ((2 ^ k : ℕ) : ℝ) := by
    have h1 : ∀ p ∈ (hitsZero F m q).filter (fun p => ¬ Pbad p),
        cornerMax F q m p.1 p.2 ≤ 2 / ((2 ^ (m + k) : ℕ) : ℝ) := fun p hp =>
      not_lt.mp (mem_filter.mp hp).2
    have hcard : ((hitsZero F m q).filter (fun p => ¬ Pbad p)).card ≤ N * N := by
      calc _ ≤ (Finset.univ : Finset (Fin N × Fin N)).card :=
            Finset.card_le_card (Finset.subset_univ _)
        _ = N * N := by rw [Finset.card_univ, Fintype.card_prod, Fintype.card_fin]
    calc _ ≤ ∑ _p ∈ (hitsZero F m q).filter (fun p => ¬ Pbad p),
            (2 / ((2 ^ (m + k) : ℕ) : ℝ)) := Finset.sum_le_sum h1
      _ = (((hitsZero F m q).filter _).card : ℝ) * (2 / ((2 ^ (m + k) : ℕ) : ℝ)) := by
          rw [Finset.sum_const, nsmul_eq_mul]
      _ ≤ ((N * N : ℕ) : ℝ) * (2 / ((2 ^ (m + k) : ℕ) : ℝ)) :=
          mul_le_mul_of_nonneg_right (by exact_mod_cast hcard) (by positivity)
      _ = 2 * (N : ℝ) / ((2 ^ k : ℕ) : ℝ) := by
          have hpow : ((2 ^ (m + k) : ℕ) : ℝ) = (N : ℝ) * ((2 ^ k : ℕ) : ℝ) := by
            dsimp [N]; rw [pow_add]; push_cast; rfl
          rw [hpow]; push_cast; field_simp
  have hbad_bound :
      ∑ p ∈ badCells F m k q, cornerMax F q m p.1 p.2 ≤
      2 * (N : ℝ) * ((4 ^ k : ℕ) : ℝ) *
        (((hitsZero F m q).card : ℝ) / ((4 ^ m : ℕ) : ℝ) -
         ((hitsZero F (m + k) q).card : ℝ) / ((4 ^ (m + k) : ℕ) : ℝ)) := by
    have h1 : ∀ p ∈ badCells F m k q, cornerMax F q m p.1 p.2 ≤ 2 / (N : ℝ) := by
      intro ⟨i, j⟩ hp
      have hhit : (i, j) ∈ hitsZero F m q := (mem_filter.mp hp).1
      simp only [hitsZero, mem_filter, mem_univ, true_and] at hhit
      obtain ⟨u, hu, hu0⟩ := hhit
      have hc := corners_mem_cellSet m i j
      have hbound_pt : ∀ v ∈ cellSet m i j, lam F q v ≤ 2 / (N : ℝ) := by
        intro v hv
        have hlip := lam_lip F hF_mono q v u
        rw [hu0, sub_zero, abs_of_nonneg (lam_nonneg F q v)] at hlip
        have hdist := cellSet_dist_le hv hu
        have hmul := mul_le_mul_of_nonneg_left hdist (by norm_num : (0 : ℝ) ≤ 2)
        have heq : 2 * (1 / ((2 ^ m : ℕ) : ℝ)) = 2 / ((2 ^ m : ℕ) : ℝ) := by ring
        dsimp [N]; linarith
      dsimp [cornerMax]
      exact max_le (max_le (hbound_pt _ hc.1) (hbound_pt _ hc.2.1))
                   (max_le (hbound_pt _ hc.2.2.1) (hbound_pt _ hc.2.2.2))
    have hcnt := card_hitsZero_add_badCells_le F hF_mono m k q
    have hcnt_r : ((badCells F m k q).card : ℝ) ≤
        ((4 ^ k : ℕ) : ℝ) * ((hitsZero F m q).card : ℝ) - ((hitsZero F (m + k) q).card : ℝ) := by
      have : ((hitsZero F (m + k) q).card : ℝ) + ((badCells F m k q).card : ℝ) ≤
          ((4 ^ k : ℕ) : ℝ) * ((hitsZero F m q).card : ℝ) := by exact_mod_cast hcnt
      linarith
    have h4m : ((4 ^ m : ℕ) : ℝ) = (N : ℝ) * (N : ℝ) := by
      dsimp [N]
      have : 4 ^ m = 2 ^ m * 2 ^ m := by rw [← mul_pow]; norm_num
      exact_mod_cast this
    have h4mk : ((4 ^ (m + k) : ℕ) : ℝ) = ((4 ^ m : ℕ) : ℝ) * ((4 ^ k : ℕ) : ℝ) := by
      rw [pow_add]; push_cast; rfl
    have halg :
        (((4 ^ k : ℕ) : ℝ) * ((hitsZero F m q).card : ℝ) - ((hitsZero F (m + k) q).card : ℝ)) *
          (2 / (N : ℝ)) =
        2 * (N : ℝ) * ((4 ^ k : ℕ) : ℝ) *
          (((hitsZero F m q).card : ℝ) / ((4 ^ m : ℕ) : ℝ) -
           ((hitsZero F (m + k) q).card : ℝ) / ((4 ^ (m + k) : ℕ) : ℝ)) := by
      have h4k_pos : (0 : ℝ) < ((4 ^ k : ℕ) : ℝ) := by positivity
      rw [h4mk, h4m]; field_simp
    calc ∑ p ∈ badCells F m k q, cornerMax F q m p.1 p.2
        ≤ ∑ _p ∈ badCells F m k q, (2 / (N : ℝ)) := Finset.sum_le_sum h1
      _ = ((badCells F m k q).card : ℝ) * (2 / (N : ℝ)) := by
          rw [Finset.sum_const, nsmul_eq_mul]
      _ ≤ (((4 ^ k : ℕ) : ℝ) * ((hitsZero F m q).card : ℝ) - ((hitsZero F (m + k) q).card : ℝ)) *
            (2 / (N : ℝ)) := mul_le_mul_of_nonneg_right hcnt_r (by positivity)
      _ = _ := halg
  have hbad_def : (hitsZero F m q).filter Pbad = badCells F m k q := by
    ext p; simp only [Nat.cast_pow, Nat.cast_ofNat, gt_iff_lt, mem_filter, badCells, Pbad]
  rw [hbad_def] at hsplit
  linarith

/-- Step 4D (part 1): Global dyadic-grid inequality linking boundary flux to dyadic refinement. -/
private lemma grid_global_ineq (F : Sq → Sq) (R : Finset Sq)
    (hF_le : ∀ s : Sq, s.r ≤ 1 → F s ≤ s)
    (hF_r : ∀ s : Sq, s.r ≤ 1 → (F s).r < s.r + cConst)
    (hF_mono : ∀ a b : Sq, a.r ≤ 1 → b.r ≤ 1 → a ≤ b → F a ≤ F b)
    (hmem_R : ∀ s : Sq, s.r ≤ 1 → F s ∈ R)
    (hR_orig : ∀ q ∈ R, ∃ s : Sq, s.r ≤ 1 ∧ F s = q)
    (m k : ℕ) :
    2 * (1 - 2 * cConst) ≤ (1 + cConst) +
      8 * (R.card : ℝ) / ((2 ^ k : ℕ) : ℝ) +
      8 * ((4 ^ k : ℕ) : ℝ) *
        (∑ q ∈ R, ((hitsZero F m q).card : ℝ) / ((4 ^ m : ℕ) : ℝ) -
         ∑ q ∈ R, ((hitsZero F (m + k) q).card : ℝ) / ((4 ^ (m + k) : ℕ) : ℝ)) := by
  classical
  let c := cConst
  let G := Gfun F R
  let H := Hfun F R
  obtain ⟨hG_right, hG_left, hH_top, hH_bot⟩ := boundary_bounds_GH F R hF_le hF_r hF_mono hmem_R
  let N : ℕ := 2 ^ m
  have hN_pos : (0 : ℝ) < (N : ℝ) := by positivity
  have hLHS_G : (N : ℝ) * (1 - 2 * c) ≤
      ∑ i : Fin N, ∑ j : Fin N,
        dx G (gridPt m i.castSucc j.castSucc) (gridPt m i.succ j.castSucc)
             (gridPt m i.castSucc j.succ) (gridPt m i.succ j.succ) := by
    rw [Finset.sum_comm]
    have hterm : ∀ j : Fin N, 1 - 2 * c ≤
        ∑ i : Fin N, dx G (gridPt m i.castSucc j.castSucc) (gridPt m i.succ j.castSucc)
                          (gridPt m i.castSucc j.succ) (gridPt m i.succ j.succ) := by
      intro j
      have hrew :
          ∑ i : Fin N, dx G (gridPt m i.castSucc j.castSucc) (gridPt m i.succ j.castSucc)
                            (gridPt m i.castSucc j.succ) (gridPt m i.succ j.succ) =
          (∑ i : Fin N, (G (gridPt m i.succ j.castSucc) - G (gridPt m i.castSucc j.castSucc)) +
           ∑ i : Fin N, (G (gridPt m i.succ j.succ) - G (gridPt m i.castSucc j.succ))) / 2 := by
        rw [← Finset.sum_add_distrib, Finset.sum_div]
        exact Finset.sum_congr rfl fun i _ => by dsimp [dx]; ring
      rw [hrew, fin_sum_sub_telescope (2 ^ m) (fun i => G (gridPt m i j.castSucc)),
        fin_sum_sub_telescope (2 ^ m) (fun i => G (gridPt m i j.succ))]
      have hR1 : (gridPt m (Fin.last (2 ^ m)) j.castSucc).x = 1 := by
        dsimp [gridPt]; exact div_self hN_pos.ne'
      have hL1 : (gridPt m 0 j.castSucc).x = 0 := by dsimp [gridPt]; simp only [CharP.cast_eq_zero,
          Nat.cast_pow, Nat.cast_ofNat, zero_div]
      have hR2 : (gridPt m (Fin.last (2 ^ m)) j.succ).x = 1 := by
        dsimp [gridPt]; exact div_self hN_pos.ne'
      have hL2 : (gridPt m 0 j.succ).x = 0 := by dsimp [gridPt]; simp only [CharP.cast_eq_zero,
          Nat.cast_pow, Nat.cast_ofNat, zero_div]
      have hr1 := hG_right _ hR1
      have hl1 := hG_left _ hL1
      have hr2 := hG_right _ hR2
      have hl2 := hG_left _ hL2
      calc 1 - 2 * c = ((1 - c - c) + (1 - c - c)) / 2 := by ring
        _ ≤ ((G (gridPt m (Fin.last (2 ^ m)) j.castSucc) - G (gridPt m 0 j.castSucc)) +
             (G (gridPt m (Fin.last (2 ^ m)) j.succ) - G (gridPt m 0 j.succ))) / 2 := by
            gcongr
    calc (N : ℝ) * (1 - 2 * c)
        = ∑ _j : Fin N, (1 - 2 * c) := by
          rw [Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul]
      _ ≤ _ := Finset.sum_le_sum fun j _ => hterm j
  have hLHS_H : (N : ℝ) * (1 - 2 * c) ≤
      ∑ i : Fin N, ∑ j : Fin N,
        dy H (gridPt m i.castSucc j.castSucc) (gridPt m i.succ j.castSucc)
             (gridPt m i.castSucc j.succ) (gridPt m i.succ j.succ) := by
    have hterm : ∀ i : Fin N, 1 - 2 * c ≤
        ∑ j : Fin N, dy H (gridPt m i.castSucc j.castSucc) (gridPt m i.succ j.castSucc)
                          (gridPt m i.castSucc j.succ) (gridPt m i.succ j.succ) := by
      intro i
      have hrew :
          ∑ j : Fin N, dy H (gridPt m i.castSucc j.castSucc) (gridPt m i.succ j.castSucc)
                            (gridPt m i.castSucc j.succ) (gridPt m i.succ j.succ) =
          (∑ j : Fin N, (H (gridPt m i.castSucc j.succ) - H (gridPt m i.castSucc j.castSucc)) +
           ∑ j : Fin N, (H (gridPt m i.succ j.succ) - H (gridPt m i.succ j.castSucc))) / 2 := by
        rw [← Finset.sum_add_distrib, Finset.sum_div]
        exact Finset.sum_congr rfl fun j _ => by dsimp [dy]; ring
      rw [hrew, fin_sum_sub_telescope (2 ^ m) (fun j => H (gridPt m i.castSucc j)),
        fin_sum_sub_telescope (2 ^ m) (fun j => H (gridPt m i.succ j))]
      have hT1 : (gridPt m i.castSucc (Fin.last (2 ^ m))).y = 1 := by
        dsimp [gridPt]; exact div_self hN_pos.ne'
      have hB1 : (gridPt m i.castSucc 0).y = 0 := by dsimp [gridPt]; simp only [CharP.cast_eq_zero,
          Nat.cast_pow, Nat.cast_ofNat, zero_div]
      have hT2 : (gridPt m i.succ (Fin.last (2 ^ m))).y = 1 := by
        dsimp [gridPt]; exact div_self hN_pos.ne'
      have hB2 : (gridPt m i.succ 0).y = 0 := by dsimp [gridPt]; simp only [CharP.cast_eq_zero,
          Nat.cast_pow, Nat.cast_ofNat, zero_div]
      have ht1 := hH_top _ hT1
      have hb1 := hH_bot _ hB1
      have ht2 := hH_top _ hT2
      have hb2 := hH_bot _ hB2
      calc 1 - 2 * c = ((1 - c - c) + (1 - c - c)) / 2 := by ring
        _ ≤ ((H (gridPt m i.castSucc (Fin.last (2 ^ m))) - H (gridPt m i.castSucc 0)) +
             (H (gridPt m i.succ (Fin.last (2 ^ m))) - H (gridPt m i.succ 0))) / 2 := by
            gcongr
    calc (N : ℝ) * (1 - 2 * c)
        = ∑ _i : Fin N, (1 - 2 * c) := by
          rw [Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul]
      _ ≤ _ := Finset.sum_le_sum fun i _ => hterm i
  have hRHS_sum :
      ∑ i : Fin N, ∑ j : Fin N,
        (dx G (gridPt m i.castSucc j.castSucc) (gridPt m i.succ j.castSucc)
              (gridPt m i.castSucc j.succ) (gridPt m i.succ j.succ) +
         dy H (gridPt m i.castSucc j.castSucc) (gridPt m i.succ j.castSucc)
              (gridPt m i.castSucc j.succ) (gridPt m i.succ j.succ)) ≤
      (N : ℝ) * (1 + c) +
      4 * ∑ q ∈ R, ∑ p ∈ hitsZero F m q, cornerMax F q m p.1 p.2 := by
    have h1 :
        ∑ i : Fin N, ∑ j : Fin N,
          (dx G (gridPt m i.castSucc j.castSucc) (gridPt m i.succ j.castSucc)
                (gridPt m i.castSucc j.succ) (gridPt m i.succ j.succ) +
           dy H (gridPt m i.castSucc j.castSucc) (gridPt m i.succ j.castSucc)
                (gridPt m i.castSucc j.succ) (gridPt m i.succ j.succ)) ≤
        ∑ i : Fin N, ∑ j : Fin N,
          ((1 + c) / (N : ℝ) +
           4 * ∑ q ∈ R, if (i, j) ∈ hitsZero F m q then cornerMax F q m i j else 0) :=
      Finset.sum_le_sum fun i _ => Finset.sum_le_sum fun j _ =>
        cell_div_bound F R hF_le hF_r hF_mono hmem_R hR_orig m i j
    have hconst : ∑ _i : Fin N, ∑ _j : Fin N, ((1 + c) / (N : ℝ)) = (N : ℝ) * (1 + c) := by
      simp only [Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul]
      field_simp
    have hswap :
        ∑ i : Fin N, ∑ j : Fin N,
          (4 * ∑ q ∈ R, if (i, j) ∈ hitsZero F m q then cornerMax F q m i j else 0) =
        4 * ∑ q ∈ R, ∑ p ∈ hitsZero F m q, cornerMax F q m p.1 p.2 := by
      simp only [← Finset.mul_sum]
      congr 1
      rw [← Fintype.sum_prod_type']
      rw [Finset.sum_comm]
      exact Finset.sum_congr rfl fun q _ => by
        rw [← Finset.sum_filter]
        congr 1; ext p; simp only [Prod.mk.eta, subset_univ, filter_mem_eq_of_subset]
    calc _ ≤ _ := h1
      _ = (∑ _i : Fin N, ∑ _j : Fin N, ((1 + c) / (N : ℝ))) +
          (∑ i : Fin N, ∑ j : Fin N,
            (4 * ∑ q ∈ R, if (i, j) ∈ hitsZero F m q then cornerMax F q m i j else 0)) := by
          simp only [Finset.sum_add_distrib]
      _ = (N : ℝ) * (1 + c) +
          4 * ∑ q ∈ R, ∑ p ∈ hitsZero F m q, cornerMax F q m p.1 p.2 := by
          rw [hconst, hswap]
  have hsum_q :
      ∑ q ∈ R, ∑ p ∈ hitsZero F m q, cornerMax F q m p.1 p.2 ≤
      2 * (N : ℝ) * (R.card : ℝ) / ((2 ^ k : ℕ) : ℝ) +
      2 * (N : ℝ) * ((4 ^ k : ℕ) : ℝ) *
        (∑ q ∈ R, ((hitsZero F m q).card : ℝ) / ((4 ^ m : ℕ) : ℝ) -
         ∑ q ∈ R, ((hitsZero F (m + k) q).card : ℝ) / ((4 ^ (m + k) : ℕ) : ℝ)) := by
    calc ∑ q ∈ R, ∑ p ∈ hitsZero F m q, cornerMax F q m p.1 p.2
        ≤ ∑ q ∈ R, (2 * (N : ℝ) / ((2 ^ k : ℕ) : ℝ) +
            2 * (N : ℝ) * ((4 ^ k : ℕ) : ℝ) *
              (((hitsZero F m q).card : ℝ) / ((4 ^ m : ℕ) : ℝ) -
               ((hitsZero F (m + k) q).card : ℝ) / ((4 ^ (m + k) : ℕ) : ℝ))) :=
          Finset.sum_le_sum fun q _ => hitsZero_cornerMax_bound F hF_mono m k q
      _ = (R.card : ℝ) * (2 * (N : ℝ) / ((2 ^ k : ℕ) : ℝ)) +
          2 * (N : ℝ) * ((4 ^ k : ℕ) : ℝ) *
            (∑ q ∈ R, ((hitsZero F m q).card : ℝ) / ((4 ^ m : ℕ) : ℝ) -
             ∑ q ∈ R, ((hitsZero F (m + k) q).card : ℝ) / ((4 ^ (m + k) : ℕ) : ℝ)) := by
          rw [Finset.sum_add_distrib, Finset.sum_const, nsmul_eq_mul,
            ← Finset.mul_sum, Finset.sum_sub_distrib]
      _ = _ := by ring
  have hcomb :
      (N : ℝ) * (2 * (1 - 2 * c)) ≤
      (N : ℝ) * ((1 + c) + 8 * (R.card : ℝ) / ((2 ^ k : ℕ) : ℝ) +
        8 * ((4 ^ k : ℕ) : ℝ) *
          (∑ q ∈ R, ((hitsZero F m q).card : ℝ) / ((4 ^ m : ℕ) : ℝ) -
           ∑ q ∈ R, ((hitsZero F (m + k) q).card : ℝ) / ((4 ^ (m + k) : ℕ) : ℝ))) := by
    have hLHS : (N : ℝ) * (2 * (1 - 2 * c)) ≤
        ∑ i : Fin N, ∑ j : Fin N,
          (dx G (gridPt m i.castSucc j.castSucc) (gridPt m i.succ j.castSucc)
                (gridPt m i.castSucc j.succ) (gridPt m i.succ j.succ) +
           dy H (gridPt m i.castSucc j.castSucc) (gridPt m i.succ j.castSucc)
                (gridPt m i.castSucc j.succ) (gridPt m i.succ j.succ)) := by
      simp only [Finset.sum_add_distrib]; linarith
    have hrhs_eq :
        (N : ℝ) * (1 + c) +
        4 * (2 * (N : ℝ) * (R.card : ℝ) / ((2 ^ k : ℕ) : ℝ) +
          2 * (N : ℝ) * ((4 ^ k : ℕ) : ℝ) *
            (∑ q ∈ R, ((hitsZero F m q).card : ℝ) / ((4 ^ m : ℕ) : ℝ) -
             ∑ q ∈ R, ((hitsZero F (m + k) q).card : ℝ) / ((4 ^ (m + k) : ℕ) : ℝ))) =
        (N : ℝ) * ((1 + c) + 8 * (R.card : ℝ) / ((2 ^ k : ℕ) : ℝ) +
          8 * ((4 ^ k : ℕ) : ℝ) *
            (∑ q ∈ R, ((hitsZero F m q).card : ℝ) / ((4 ^ m : ℕ) : ℝ) -
             ∑ q ∈ R, ((hitsZero F (m + k) q).card : ℝ) / ((4 ^ (m + k) : ℕ) : ℝ))) := by
      ring
    have h4mul :
        4 * ∑ q ∈ R, ∑ p ∈ hitsZero F m q, cornerMax F q m p.1 p.2 ≤
        4 * (2 * (N : ℝ) * (R.card : ℝ) / ((2 ^ k : ℕ) : ℝ) +
          2 * (N : ℝ) * ((4 ^ k : ℕ) : ℝ) *
            (∑ q ∈ R, ((hitsZero F m q).card : ℝ) / ((4 ^ m : ℕ) : ℝ) -
             ∑ q ∈ R, ((hitsZero F (m + k) q).card : ℝ) / ((4 ^ (m + k) : ℕ) : ℝ))) :=
      mul_le_mul_of_nonneg_left hsum_q (by norm_num)
    exact ((hLHS.trans hRHS_sum).trans (add_le_add le_rfl h4mul)).trans hrhs_eq.le
  exact le_of_mul_le_mul_left hcomb hN_pos

/-- Step 4D (part 2): Finite dyadic pigeonhole yields a contradiction with `c = 1/6 < 1/5`. -/
private lemma not_isFinitelyContinuousDCPO_P :
    ¬ Opit1GeneralContinuaAlgCp.IsFinitelyContinuousDCPO P := by
  intro hFC
  obtain ⟨F, R, hF_le, hF_r, hF_mono, hmem_R, hR_orig⟩ := extract_slab_map hFC
  let Atot : ℕ → ℝ := fun m => ∑ q ∈ R, ((hitsZero F m q).card : ℝ) / ((4 ^ m : ℕ) : ℝ)
  have hAtot_nonneg : ∀ m, 0 ≤ Atot m := fun m =>
    Finset.sum_nonneg fun _ _ => by positivity
  have hAtot_le : ∀ m, Atot m ≤ (R.card : ℝ) := fun m => by
    calc Atot m
        ≤ ∑ _q ∈ R, (1 : ℝ) := Finset.sum_le_sum fun q _ => by
            rw [div_le_one (by positivity)]
            have hcard : (hitsZero F m q).card ≤ 4 ^ m := by
              calc (hitsZero F m q).card
                  ≤ (Finset.univ : Finset (Fin (2 ^ m) × Fin (2 ^ m))).card :=
                    Finset.card_le_card (Finset.subset_univ _)
                _ = 2 ^ m * 2 ^ m := by rw [Finset.card_univ, Fintype.card_prod, Fintype.card_fin]
                _ = 4 ^ m := by rw [← mul_pow]; norm_num
            exact_mod_cast hcard
      _ = (R.card : ℝ) := by rw [Finset.sum_const, nsmul_eq_mul, mul_one]
  let k : ℕ := 96 * R.card + 1
  let T : ℕ := 96 * 4 ^ k * R.card + 1
  have hT_pos : (0 : ℝ) < (T : ℝ) := by positivity
  have hex_j : ∃ j : Fin T, Atot (j.val * k) - Atot ((j.val + 1) * k) ≤ (R.card : ℝ) / (T : ℝ) := by
    by_contra hall
    push Not at hall
    have hsum_gt : (R.card : ℝ) < ∑ j : Fin T, (Atot (j.val * k) - Atot ((j.val + 1) * k)) := by
      have h1 : (Finset.univ : Finset (Fin T)).Nonempty :=
        ⟨⟨0, by dsimp [T]; omega⟩, mem_univ _⟩
      calc (R.card : ℝ)
          = ∑ _j : Fin T, ((R.card : ℝ) / (T : ℝ)) := by
            rw [Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul]
            field_simp
        _ < ∑ j : Fin T, (Atot (j.val * k) - Atot ((j.val + 1) * k)) :=
            Finset.sum_lt_sum_of_nonempty h1 fun j _ => hall j
    have htele : ∑ j : Fin T, (Atot (j.val * k) - Atot ((j.val + 1) * k)) =
        Atot 0 - Atot (T * k) := by
      have hsub := fin_sum_sub_telescope T (fun i : Fin (T + 1) => -Atot (i.val * k))
      have hrew : ∑ j : Fin T, (Atot (j.val * k) - Atot ((j.val + 1) * k)) =
          ∑ j : Fin T, (-Atot (j.succ.val * k) - -Atot (j.castSucc.val * k)) :=
        Finset.sum_congr rfl fun j _ => by simp [Fin.val_succ, Fin.val_castSucc]; ring
      rw [hrew, hsub]
      simp only [Fin.val_last, Fin.coe_ofNat_eq_mod, Nat.zero_mod, zero_mul, sub_neg_eq_add]
      ring
    linarith [hAtot_le 0, hAtot_nonneg (T * k)]
  obtain ⟨j, hj⟩ := hex_j
  have hineq := grid_global_ineq F R hF_le hF_r hF_mono hmem_R hR_orig (j.val * k) k
  have hmul_eq : j.val * k + k = (j.val + 1) * k := by ring
  rw [hmul_eq] at hineq
  have hk_err : 8 * (R.card : ℝ) / ((2 ^ k : ℕ) : ℝ) < 1 / 12 := by
    have h2k : 96 * R.card < 2 ^ k := lt_trans (by dsimp [k]; omega) Nat.lt_two_pow_self
    have h2k_r : 96 * (R.card : ℝ) < ((2 ^ k : ℕ) : ℝ) := by exact_mod_cast h2k
    rw [div_lt_div_iff₀ (by positivity) (by norm_num)]
    linarith
  have hT_err : 8 * ((4 ^ k : ℕ) : ℝ) * ((R.card : ℝ) / (T : ℝ)) < 1 / 12 := by
    have hT_lt : 96 * 4 ^ k * R.card < T := by dsimp [T]; omega
    have hT_r : 96 * ((4 ^ k : ℕ) : ℝ) * (R.card : ℝ) < (T : ℝ) := by exact_mod_cast hT_lt
    have hmul : 8 * ((4 ^ k : ℕ) : ℝ) * ((R.card : ℝ) / (T : ℝ)) =
        (8 * ((4 ^ k : ℕ) : ℝ) * (R.card : ℝ)) / (T : ℝ) := by ring
    rw [hmul, div_lt_div_iff₀ hT_pos (by norm_num)]
    linarith
  have hAtot_diff : 8 * ((4 ^ k : ℕ) : ℝ) * (Atot (j.val * k) - Atot ((j.val + 1) * k)) ≤
      8 * ((4 ^ k : ℕ) : ℝ) * ((R.card : ℝ) / (T : ℝ)) :=
    mul_le_mul_of_nonneg_left hj (by positivity)
  dsimp [Atot, cConst] at hineq hAtot_diff
  linarith

/-- The formal square domain `P` is finitely separated (an FS-domain) but not finitely continuous
(not an RB-domain), refuting
`Opit1GeneralContinuaAlgCp.JungFinitelySeparatedEqualsFinitelyContinuous`. -/
theorem disproved : ¬ Opit1GeneralContinuaAlgCp.JungFinitelySeparatedEqualsFinitelyContinuous := by
  intro h
  exact not_isFinitelyContinuousDCPO_P (h P isFinitelySeparatedDCPO_P)

end TopologyByExample.OpenProblems.Solutions.TbeOp0110

end
end _Consolidated_005

-- Source: TbeOp0172/Tree.lean
section _Consolidated_006

/-!
# Circle maps on tree-like continua

Choose small local angles on a tree refinement of a finite cover. Starting at
one vertex, adjust the angles successively on new vertices. The edge count
ensures that the lifts agree on all overlaps when the process terminates.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0172

open Real Topology Filter Opit1GeneralContinuaAlgCp

namespace Tree

variable {X : Type} {m : ℕ} {U : Fin m → Set X}

/-- Connectivity of the nerve as given by the tree-like cover condition. -/
def Paths (U : Fin m → Set X) : Prop :=
  ∀ a b : Fin m, ∃ (l : ℕ) (p : Fin (l + 1) → Fin m),
    p 0 = a ∧ p (Fin.last l) = b ∧
    ∀ r : Fin l, (U (p r.castSucc) ∩ U (p r.succ)).Nonempty

/-- Count each unordered edge once. -/
def edges (U : Fin m → Set X) :=
  {e : Fin m × Fin m | e.1 < e.2 ∧ (U e.1 ∩ U e.2).Nonempty}

theorem Paths.outside (hp : Paths U) (s : Set (Fin m))
    (hs : 0 < s.ncard) (hl : s.ncard < m) :
    ∃ a ∈ s, ∃ b ∉ s, (U a ∩ U b).Nonempty := by
  obtain ⟨i, hi⟩ := (ncard_pos (toFinite _)).mp hs
  obtain ⟨j, -, hj⟩ := exists_mem_notMem_of_ncard_lt_ncard
    (show s.ncard < (univ : Set (Fin m)).ncard by simpa using hl)
  obtain ⟨l, p, h₀, h₁, he⟩ := hp i j
  by_contra! hn
  have hall (r : Fin (l + 1)) : p r ∈ s := by
    induction r using Fin.induction with
    | zero => rwa [h₀]
    | succ r hr =>
      by_contra h
      exact (he r).ne_empty (hn _ hr _ h)
  exact hj (h₁ ▸ hall (Fin.last l))

/-- An edge where the local lifts have already been made compatible. -/
def Aligned (U : Fin m → Set X) (A : Fin m → X → ℝ) (s : Set (Fin m))
    (w : Fin m → ℝ) (e : Fin m × Fin m) : Prop :=
  e ∈ edges U ∧ e.1 ∈ s ∧ e.2 ∈ s ∧
    ∀ x ∈ U e.1 ∩ U e.2, A e.1 x + w e.1 = A e.2 x + w e.2

/-- Extend a connected subtree by one edge and shift the new lift. -/
theorem extend {f : X → Circle} (A : Fin m → X → ℝ)
    (he : ∀ i, ∀ x ∈ U i, Circle.exp (A i x) = f x)
    (hd : ∀ i j, ∀ x ∈ U i ∩ U j, ∀ y ∈ U i ∩ U j,
      A i x - A j x = A i y - A j y)
    (hp : Paths U) (k : ℕ) (hk : k < m) :
    ∃ (s : Set (Fin m)) (E : Set (Fin m × Fin m)) (w : Fin m → ℝ),
      s.ncard = k + 1 ∧ E.ncard = k ∧ (∀ i, Circle.exp (w i) = 1) ∧
      ∀ e ∈ E, Aligned U A s w e := by
  induction k with
  | zero => exact ⟨{⟨0, hk⟩}, ∅, fun _ => 0, ncard_singleton _, ncard_empty _,
      fun _ => Circle.exp_zero, by simp⟩
  | succ k ih =>
    obtain ⟨s, E, w, hs, hE, hw, h⟩ := ih (by omega)
    obtain ⟨a, ha, b, hb, x, hxa, hxb⟩ := hp.outside s (by omega) (by omega)
    let v := update w b (A a x - A b x + w a)
    have prev (i) (hi : i ∈ s) : v i = w i :=
      update_of_ne (show i ≠ b by rintro rfl; exact hb hi) _ _
    have hnew : v b = A a x - A b x + w a := update_self _ _ _
    have agree (y) (hya : y ∈ U a) (hyb : y ∈ U b) : A a y + v a = A b y + v b := by
      rw [prev a ha, hnew, ← hd a b y ⟨hya, hyb⟩ x ⟨hxa, hxb⟩]
      ring
    have add : ∃ e ∉ E, Aligned U A (insert b s) v e := by
      rcases lt_or_gt_of_ne (show a ≠ b by rintro rfl; exact hb ha) with hab | hab
      · exact ⟨(a,b), fun h' => hb (h _ h').2.2.1, ⟨hab, x, hxa, hxb⟩,
          mem_insert_of_mem _ ha, mem_insert _ _, fun y hy => agree y hy.1 hy.2⟩
      · exact ⟨(b,a), fun h' => hb (h _ h').2.1, ⟨hab, x, hxb, hxa⟩,
          mem_insert _ _, mem_insert_of_mem _ ha, fun y hy => (agree y hy.2 hy.1).symm⟩
    obtain ⟨e, hn, he'⟩ := add
    refine ⟨insert b s, insert e E, v, ?_, ?_, ?_, ?_⟩
    · rw [ncard_insert_of_notMem hb, hs]
    · rw [ncard_insert_of_notMem hn, hE]
    · intro i
      by_cases hi : i = b
      · rw [hi, hnew, Circle.exp_add, Circle.exp_sub, he a x hxa, he b x hxb, hw]
        simp only [div_self', mul_one]
      rw [show v i = w i from update_of_ne hi _ _, hw]
    · intro p h'
      rcases mem_insert_iff.mp h' with rfl | h'
      · exact he'
      obtain ⟨hp, hi, hj, hap⟩ := h p h'
      refine ⟨hp, mem_insert_of_mem _ hi, mem_insert_of_mem _ hj, ?_⟩
      rw [prev _ hi, prev _ hj]
      exact hap

theorem align {f : X → Circle} (A : Fin m → X → ℝ)
    (he : ∀ i, ∀ x ∈ U i, Circle.exp (A i x) = f x)
    (hd : ∀ i j, ∀ x ∈ U i ∩ U j, ∀ y ∈ U i ∩ U j,
      A i x - A j x = A i y - A j y)
    (hm : 0 < m) (hp : Paths U) (ht : (edges U).ncard = m - 1) :
    ∃ w : Fin m → ℝ, (∀ i, Circle.exp (w i) = 1) ∧
      ∀ i j, ∀ x ∈ U i ∩ U j, A i x + w i = A j x + w j := by
  obtain ⟨s, E, w, -, hn, hw, h⟩ := extend A he hd hp (m - 1) (by omega)
  have eq : E = edges U :=
    eq_of_subset_of_ncard_le (fun e he => (h e he).1) (ht.trans hn.symm).le
  subst E
  refine ⟨w, hw, fun i j x hx => ?_⟩
  rcases lt_trichotomy i j with hij | rfl | hij
  · exact (h (i,j) ⟨hij, x, hx⟩).2.2.2 x hx
  · rfl
  · have hx' : x ∈ U j ∩ U i := ⟨hx.2, hx.1⟩
    exact ((h (j,i) ⟨hij, x, hx'⟩).2.2.2 x hx').symm

theorem difference {f : X → Circle} (A : Fin m → X → ℝ)
    (he : ∀ i, ∀ x ∈ U i, Circle.exp (A i x) = f x)
    (hs : ∀ i, ∀ x ∈ U i, ∀ y ∈ U i, |A i x - A i y| < π / 2)
    (i j) (x) (hx : x ∈ U i ∩ U j) (y) (hy : y ∈ U i ∩ U j) :
    A i x - A j x = A i y - A j y := by
  let t := (A i x - A j x) - (A i y - A j y)
  have hi := abs_lt.mp (hs i _ hx.1 _ hy.1)
  have hj := abs_lt.mp (hs j _ hx.2 _ hy.2)
  have ht : -π < t ∧ t ≤ π := by
    unfold t
    constructor <;> linarith
  have hz : Circle.exp t = 1 := by
    simp only [t, Circle.exp_sub, he i _ hx.1, he j _ hx.2, he i _ hy.1, he j _ hy.2,
      div_self']
  have h0 : t = 0 := by
    rw [← Circle.arg_exp ht.1 ht.2, hz, Circle.coe_one, Complex.arg_one]
  exact sub_eq_zero.mp h0

variable [TopologicalSpace X]

theorem small {f : X → Circle} (hf : Continuous f) (x : X) :
    ∃ (W : Set X) (A : X → ℝ), IsOpen W ∧ x ∈ W ∧ (∀ y ∈ W, ContinuousAt A y) ∧
      (∀ y, Circle.exp (A y) = f y) ∧ ∀ y ∈ W, ∀ z ∈ W, |A y - A z| < π / 2 := by
  let g := fun y => f y / f x
  have hg : Continuous (fun y => (g y : ℂ)) :=
    continuous_subtypeVal.comp (hf.div' continuous_const)
  have hx : (g x : ℂ) = 1 := by simp only [div_self', Circle.coe_one, g]
  have hsl : (g x : ℂ) ∈ Complex.slitPlane := hx.symm ▸ Complex.one_mem_slitPlane
  let a := fun y => Complex.arg (g y)
  have hc : ContinuousAt a x :=
    (Complex.continuousAt_arg hsl).comp (f := fun y => (g y : ℂ)) hg.continuousAt
  have ha : |a x| < π / 4 := by simp only [hx, Complex.arg_one, abs_zero, pi_pos,
      div_pos_iff_of_pos_left, Nat.ofNat_pos, a]
  obtain ⟨W, hW, ho, hw⟩ := mem_nhds_iff.mp (Filter.inter_mem
    (hg.continuousAt.preimage_mem_nhds (Complex.isOpen_slitPlane.mem_nhds hsl))
    (hc.abs.preimage_mem_nhds (isOpen_Iio.mem_nhds ha)))
  refine ⟨W, fun y => a y + Complex.arg (f x), ho, hw, ?_, ?_, ?_⟩
  · intro y hy
    exact ((Complex.continuousAt_arg (hW hy).1).comp (f := fun y => (g y : ℂ)) hg.continuousAt).add
      continuousAt_const
  · intro y
    rw [Circle.exp_add, show Circle.exp (a y) = g y from Circle.exp_arg _, Circle.exp_arg]
    exact div_mul_cancel _ _
  · intro y hy z hz
    have h₁ := abs_lt.mp (show |a y| < π / 4 from (hW hy).2)
    have h₂ := abs_lt.mp (show |a z| < π / 4 from (hW hz).2)
    exact abs_lt.mpr (by constructor <;> linarith)

end Tree

/-- A circle map on a tree-like continuum admits a real lift. -/
theorem tree_cover_lift (X : Type) [TopologicalSpace X] (ht : IsTreeLikeContinuum X)
    (f : X → Circle) (hf : Continuous f) :
    ∃ F : X → ℝ, Continuous F ∧ ∀ x, Circle.exp (F x) = f x := by
  classical
  have : CompactSpace X := ht.1.1.2.1
  choose V a ho hv hc he hs using Tree.small hf
  obtain ⟨s, h⟩ := isCompact_univ.elim_finite_subcover V ho
    (fun x _ => mem_iUnion.mpr ⟨x, hv x⟩)
  let e := (Fintype.equivFin ↥s).symm
  let W := fun i => V (e i).val
  have cover : ⋃ i, W i = univ := by
    refine eq_univ_of_forall fun x => ?_
    obtain ⟨z, hz, hx⟩ := mem_iUnion₂.mp (h (mem_univ x))
    obtain ⟨i, hi⟩ := e.surjective ⟨z, hz⟩
    exact mem_iUnion.mpr ⟨i, by unfold W; rwa [hi]⟩
  obtain ⟨m, U, hm, hr, hu, -, hp, ht⟩ := ht.2 _ W (fun _ => ho _) cover
  choose r hr' using fun i => (hr i).2.2
  let A := fun i => a (e (r i)).val
  have hex : ∀ i, ∀ x ∈ U i, Circle.exp (A i x) = f x := fun _ x _ => he _ x
  have hd := Tree.difference A hex (fun i x hx y hy => hs _ x (hr' i hx) y (hr' i hy))
  obtain ⟨w, hw, ha⟩ := Tree.align A hex hd hm hp ht
  choose j hj using fun x => mem_iUnion.mp (show x ∈ ⋃ i, U i by rw [hu]; trivial)
  refine ⟨fun x => A (j x) x + w (j x), continuous_iff_continuousAt.mpr fun x => ?_, ?_⟩
  · have hA : ContinuousAt (A (j x)) x := hc _ x (hr' _ (hj x))
    apply (hA.add (continuousAt_const (y := w (j x)))).congr
    filter_upwards [(hr (j x)).1.mem_nhds (hj x)] with y hy
    exact ha _ _ y ⟨hy, hj y⟩
  · intro x
    rw [Circle.exp_add, hex _ _ (hj x), hw, mul_one]

end TopologyByExample.OpenProblems.Solutions.TbeOp0172

end
end _Consolidated_006

-- Source: TbeOp0780/RudinKeisler.lean
section _Consolidated_007

/-!
# Continuum many ultrafilters on `ℕ` have a common Rudin–Keisler upper bound

For every family `q : ι → Ultrafilter ℕ` indexed by a type of cardinality at most `𝔠` there is an
ultrafilter `p` on `ℕ` such that each `q i` is an image `p.map f` of `p` under some `f : ℕ → ℕ`.

The proof uses an independent family of functions on a countable set. A *code* is a pair `(n, φ)`
with `φ` a function from the subsets of `{0, …, n - 1}` to `ℕ`; a set `A ⊆ ℕ` evaluates a code
`(n, φ)` to `φ (A ∩ {0, …, n - 1})`. Finitely many distinct sets have distinct traces on some
initial segment, so for distinct `A₁, …, Aₖ` and arbitrary values `m₁, …, mₖ` some code is
evaluated to `mⱼ` by `Aⱼ` for every `j`. Hence the filter generated by the preimages of the members
of `q A` under evaluation by `A` is proper, and any ultrafilter finer than it works.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Function
open Cardinal hiding univ

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0780

/-- Codes `(n, φ)`: a length `n` and a function from the subsets of `{0, …, n - 1}` (as
characteristic functions) to `ℕ`. -/
abbrev Code : Type := Σ n : ℕ, (Fin n → Bool) → ℕ

open Classical in
/-- The trace of `A ⊆ ℕ` on `{0, …, n - 1}`, as a characteristic function. -/
def trace (n : ℕ) (A : Set ℕ) : Fin n → Bool := fun i ↦ decide ((i : ℕ) ∈ A)

/-- The value of a code at a set `A ⊆ ℕ`. -/
def evalCode (A : Set ℕ) (c : Code) : ℕ := c.2 (trace c.1 A)

/-- Finitely many sets of naturals are separated by their traces on some initial segment. -/
theorem exists_trace_injOn {I : Set (Set ℕ)} (hI : I.Finite) :
    ∃ n, ∀ A ∈ I, ∀ B ∈ I, trace n A = trace n B → A = B := by
  classical
  have hk : ∀ p : Set ℕ × Set ℕ, ∃ k : ℕ, p.1 ≠ p.2 → ¬ (k ∈ p.1 ↔ k ∈ p.2) := by
    intro p
    by_cases h : p.1 = p.2
    · exact ⟨0, fun h' ↦ (h' h).elim⟩
    · obtain ⟨k, hk⟩ : ∃ k, ¬ (k ∈ p.1 ↔ k ∈ p.2) := by
        by_contra hcon
        push Not at hcon
        exact h (Set.ext hcon)
      exact ⟨k, fun _ ↦ hk⟩
  choose k hk using hk
  obtain ⟨N, hN⟩ := ((hI.prod hI).image k).bddAbove
  refine ⟨N + 1, fun A hA B hB hAB ↦ ?_⟩
  by_contra hne
  have hle : k (A, B) ≤ N := hN ⟨(A, B), ⟨hA, hB⟩, rfl⟩
  have := congrFun hAB ⟨k (A, B), Nat.lt_succ_of_le hle⟩
  simp only [trace, decide_eq_decide] at this
  exact hk (A, B) hne this

/-- The filter on codes generated by the preimages, under evaluation by `A`, of the members of
`q A`. -/
def codeFilter (q : Set ℕ → Ultrafilter ℕ) : Filter Code :=
  ⨅ A : Set ℕ, comap (evalCode A) (q A)

/-- The code filter is proper. -/
theorem codeFilter_neBot (q : Set ℕ → Ultrafilter ℕ) : (codeFilter q).NeBot := by
  classical
  rw [neBot_iff]
  intro hbot
  have hmem : (∅ : Set Code) ∈ codeFilter q := by rw [hbot]; exact mem_bot
  obtain ⟨I, hI, V, hV, hVe⟩ := mem_iInf.1 hmem
  have hQ : ∀ i : I, ∃ Q ∈ q i, evalCode i ⁻¹' Q ⊆ V i := fun i ↦ mem_comap.1 (hV i)
  choose Q hQq hQV using hQ
  obtain ⟨n, hn⟩ := exists_trace_injOn hI
  let φ : (Fin n → Bool) → ℕ := fun t ↦
    if h : ∃ i : I, trace n i = t then (Ultrafilter.nonempty_of_mem (hQq h.choose)).some else 0
  have hc : ∀ i : I, (⟨n, φ⟩ : Code) ∈ V i := by
    intro i
    apply hQV i
    have hex : ∃ j : I, trace n j = trace n i := ⟨i, rfl⟩
    have hj : hex.choose = i := Subtype.ext (hn _ hex.choose.property _ i.property hex.choose_spec)
    change φ (trace n i) ∈ Q i
    simp only [φ, dite_eq_left hex]
    have key : ∀ j : I, j = i → (Ultrafilter.nonempty_of_mem (hQq j)).some ∈ Q i := by
      rintro j rfl
      exact Nonempty.some_mem _
    exact key _ hj
  have : (⟨n, φ⟩ : Code) ∈ (∅ : Set Code) := by rw [hVe]; exact mem_iInter.2 hc
  exact this

/-- Continuum many ultrafilters indexed by `Set ℕ` are images of one ultrafilter on codes. -/
theorem exists_ultrafilter_code (q : Set ℕ → Ultrafilter ℕ) :
    ∃ p : Ultrafilter Code, ∀ A, p.map (evalCode A) = q A := by
  have := codeFilter_neBot q
  refine ⟨Ultrafilter.of (codeFilter q), fun A ↦ Ultrafilter.eq_of_le ?_⟩
  rw [Ultrafilter.coe_map, map_le_iff_le_comap]
  exact (Ultrafilter.of_le _).trans (iInf_le _ A)

/-- **Rudin–Keisler upper bounds.** Any family of at most `𝔠` ultrafilters on `ℕ` has a common
upper bound in the Rudin–Keisler order: an ultrafilter `p` on `ℕ` of which each member of the
family is an image. -/
theorem exists_rudinKeisler_upper_bound {ι : Type} (hι : #ι ≤ 𝔠) (q : ι → Ultrafilter ℕ) :
    ∃ p : Ultrafilter ℕ, ∀ i, ∃ f : ℕ → ℕ, p.map f = q i := by
  classical
  have hle : #ι ≤ #(Set ℕ) := by rwa [mk_set, mk_nat, two_power_aleph0]
  obtain ⟨j⟩ := hle
  let q' : Set ℕ → Ultrafilter ℕ := extend j q (fun _ ↦ pure 0)
  obtain ⟨p₀, hp₀⟩ := exists_ultrafilter_code q'
  obtain ⟨e, he⟩ := exists_injective_nat Code
  have : Nonempty Code := ⟨⟨0, fun _ ↦ 0⟩⟩
  refine ⟨p₀.map e, fun i ↦ ⟨fun k ↦ evalCode (j i) (invFun e k), ?_⟩⟩
  rw [Ultrafilter.map_map]
  have hcomp : (fun k ↦ evalCode (j i) (invFun e k)) ∘ e = evalCode (j i) := by
    funext c
    simp only [comp_apply, leftInverse_invFun he c]
  rw [hcomp, hp₀]
  exact j.injective.extend_apply _ _ i

end TopologyByExample.OpenProblems.Solutions.TbeOp0780

end
end _Consolidated_007

-- Source: TbeOp1608/Quotient.lean
section _Consolidated_008

/-!
# Plane decompositions with a segment in each fiber

An equivalence relation with compact classes and both open and closed saturations
gives a continuous decomposition. A nontrivial line segment in a class is already
a decomposable subcontinuum, as witnessed by its two halves.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1608

open Set Topology Opit1GeneralContinuaAlgCp

private theorem decomposable_of_interval {X : Type} [TopologicalSpace X]
    (g : unitInterval → X) (hg : Continuous g) (hi : Function.Injective g) :
    ¬ IsHereditarilyIndecomposable X := by
  intro h
  have hn : (range g).Nontrivial :=
    ⟨g 0, mem_range_self _, g 1, mem_range_self _, hi.ne zero_ne_one⟩
  have hs := (h.2 _ (isCompact_range hg) (isConnected_range hg) hn)
  let f := rangeFactorization g
  have hf : Continuous f := hg.subtype_mk _
  have hin : Function.Injective f := fun _ _ he ↦ hi (congrArg Subtype.val he)
  let t : unitInterval := ⟨1/2, by constructor <;> norm_num⟩
  have ht : 0 < t := show (0 : ℝ) < 1/2 by norm_num
  have ht' : t < 1 := show (1 : ℝ)/2 < 1 by norm_num
  refine hs.2 ⟨hs.1, f '' Iic t, f '' Ici t, isClosed_Iic.isCompact.image hf,
    isConnected_Iic.image _ hf.continuousOn, ?_, isClosed_Ici.isCompact.image hf,
    isConnected_Ici.image _ hf.continuousOn, ?_, ?_⟩
  · intro he
    have hh := (hin.mem_set_image (s := Iic t) (a := 1)).mp (he ▸ mem_univ _)
    exact ht'.not_ge hh
  · intro he
    have hh := (hin.mem_set_image (s := Ici t) (a := 0)).mp (he ▸ mem_univ _)
    exact ht.not_ge hh
  · rw [← image_union, Iic_union_Ici, image_univ]
    exact eq_univ_of_forall fun ⟨_, x, hx⟩ ↦ ⟨x, Subtype.ext hx⟩

private theorem not_hi {C : Set (ℝ × ℝ)} {a b : ℝ × ℝ} (h : a ≠ b)
    (hs : segment ℝ a b ⊆ C) : ¬ IsHereditarilyIndecomposable C := by
  rw [segment_eq_image_lineMap] at hs
  let g (t : unitInterval) : C :=
    ⟨AffineMap.lineMap a b t.val, hs (mem_image_of_mem _ t.property)⟩
  refine decomposable_of_interval g ?_ ?_
  · exact (continuous_const.lineMap continuous_const continuous_subtypeVal).subtype_mk _
  · exact fun _ _ he ↦ Subtype.ext
      (AffineMap.lineMap_injective ℝ h (congrArg Subtype.val he))

private theorem hausdorff_of_closed_map {Y : Type} [TopologicalSpace Y]
    (p : ℝ × ℝ → Y) (hc : IsClosedMap p) (hs : Function.Surjective p)
    (hk : ∀ y, IsCompact (p ⁻¹' {y})) : T2Space Y := by
  constructor
  intro y z h
  have hd : Disjoint (p ⁻¹' {y}) (p ⁻¹' {z}) :=
    disjoint_left.mpr fun x hxy hxz ↦ h ((show p x = y from hxy).symm.trans hxz)
  obtain ⟨U, V, hu, hv, hU, hV, hd'⟩ :=
    normal_separation (hk y).isClosed (hk z).isClosed hd
  refine ⟨(p '' Uᶜ)ᶜ, (p '' Vᶜ)ᶜ, (hc _ hu.isClosed_compl).isOpen_compl,
    (hc _ hv.isClosed_compl).isOpen_compl, ?_, ?_, ?_⟩
  · rintro ⟨x, hx, he⟩
    exact hx (hU he)
  · rintro ⟨x, hx, he⟩
    exact hx (hV he)
  · refine disjoint_left.mpr fun t ht ht' ↦ ?_
    obtain ⟨x, rfl⟩ := hs t
    exact disjoint_left.mp hd' (show x ∈ U by by_contra hn; exact ht ⟨x, hn, rfl⟩)
      (show x ∈ V by by_contra hn; exact ht' ⟨x, hn, rfl⟩)

/-- A continuous partition of the plane into nonseparating continua containing
line segments refutes Rogers's assertion. -/
public theorem disprove_of_classes (R : (ℝ × ℝ) → (ℝ × ℝ) → Prop) (he : Equivalence R)
    (ho : ∀ U : Set (ℝ × ℝ), IsOpen U → IsOpen {x | ∃ y ∈ U, R x y})
    (hc : ∀ F : Set (ℝ × ℝ), IsClosed F → IsClosed {x | ∃ y ∈ F, R x y})
    (hk : ∀ x, IsCompact {y | R x y}) (hn : ∀ x, IsConnected {y | R x y})
    (hco : ∀ x, IsConnected ({y | R x y}ᶜ))
    (hs : ∀ x, ∃ a b : ℝ × ℝ, a ≠ b ∧ segment ℝ a b ⊆ {y | R x y}) :
    ¬ RogersContinuousPlaneDecompositionHereditarilyIndecomposable := by
  let S : Setoid (ℝ × ℝ) := ⟨R, he⟩
  let p := Quotient.mk S
  have hq : IsQuotientMap p := isQuotientMap_quotient_mk'
  have eq (x y) : p x = p y ↔ R x y := Quotient.eq
  have sat (U : Set (ℝ × ℝ)) : p ⁻¹' (p '' U) = {x | ∃ y ∈ U, R x y} := by
    ext x
    exact ⟨fun ⟨y, hy, h⟩ ↦ ⟨y, hy, (eq x y).mp h.symm⟩,
      fun ⟨y, hy, h⟩ ↦ ⟨y, hy, ((eq x y).mpr h).symm⟩⟩
  have hpo : IsOpenMap p := fun U h ↦ hq.isOpen_preimage.mp (by rw [sat]; exact ho U h)
  have hpc : IsClosedMap p := fun U h ↦ hq.isClosed_preimage.mp (by rw [sat]; exact hc U h)
  have fiber (x) : p ⁻¹' {p x} = {y | R x y} :=
    Set.ext fun y ↦ (eq_comm (a := p y) (b := p x)).trans (eq x y)
  have compact (y) : IsCompact (p ⁻¹' {y}) := by
    obtain ⟨x, rfl⟩ := hq.surjective y
    rw [fiber]
    exact hk x
  have dec : IsContinuousDecomposition p := ⟨hausdorff_of_closed_map p hpc hq.surjective compact,
    hq.continuous, hpo, hpc, hq.surjective, compact⟩
  intro h
  have hf (y) : IsNonseparatingPlaneContinuum (p ⁻¹' {y}) ∧ (p ⁻¹' {y}).Nontrivial := by
    obtain ⟨x, rfl⟩ := hq.surjective y
    obtain ⟨a, b, hab, hsub⟩ := hs x
    rw [fiber]
    exact ⟨⟨hk x, hn x, hco x⟩, a, hsub (left_mem_segment ℝ a b),
      b, hsub (right_mem_segment ℝ a b), hab⟩
  obtain ⟨y, hy⟩ := h _ p dec hf
  obtain ⟨x, rfl⟩ := hq.surjective y
  rw [fiber] at hy
  obtain ⟨a, b, hab, hsub⟩ := hs x
  exact not_hi hab hsub hy

end TopologyByExample.OpenProblems.Solutions.TbeOp1608

end _Consolidated_008

-- Source: TbeOp1811.lean
section _Consolidated_009

/-!
# Resolution of TBE-OP-1811: continuous L-domain function spaces

Formalizes the theorem of Ying-Ming Liu and Ji-Hua Liang, *Solutions to two problems of
J. D. Lawson and M. Mislove*, Topology and its Applications 69 (1996), no. 2, 153–164,
Theorem 1 `(a) => (b)`: if `X` is a core-compact topological space and `P` is a continuous
L-domain equipped with its Scott topology, then the pointwise-ordered space `[X → P]` of
continuous functions is a continuous DCPO.

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

open Set Topology TopologicalSpace
open TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Opit1GeneralContinuaAlgCp

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1811

section WayBelow

variable {P : Type*} [PartialOrder P]

private theorem wayBelow_le {a b : P} (h : WayBelow a b) : a ≤ b := by
  have hdir : DirectedOn (· ≤ ·) ({b} : Set P) := by
    intro x hx y hy
    rw [mem_singleton_iff] at hx hy
    exact ⟨b, rfl, hx.le, hy.le⟩
  obtain ⟨d, hd, had⟩ := h {b} (singleton_nonempty b) hdir b isLUB_singleton le_rfl
  exact hd ▸ had

private theorem wayBelow_of_le_of_wayBelow_of_le {a' a b b' : P}
    (ha : a' ≤ a) (hab : WayBelow a b) (hb : b ≤ b') : WayBelow a' b' := by
  intro D hDne hDdir s hs hbs
  obtain ⟨d, hd, had⟩ := hab D hDne hDdir s hs (hb.trans hbs)
  exact ⟨d, hd, ha.trans had⟩

private theorem wayBelow_interpolation (hC : IsContinuousDCPO P) {a c : P}
    (hac : WayBelow a c) : ∃ b : P, WayBelow a b ∧ WayBelow b c := by
  let I : Set P := {w : P | ∃ b : P, WayBelow w b ∧ WayBelow b c}
  have hIne : I.Nonempty := by
    obtain ⟨b, hbc⟩ := (hC.2 c).1
    obtain ⟨w, hwb⟩ := (hC.2 b).1
    exact ⟨w, b, hwb, hbc⟩
  have hIdir : DirectedOn (· ≤ ·) I := by
    rintro w₁ ⟨b₁, hw₁b₁, hb₁c⟩ w₂ ⟨b₂, hw₂b₂, hb₂c⟩
    obtain ⟨b, hbc, hb₁b, hb₂b⟩ := (hC.2 c).2.1 b₁ hb₁c b₂ hb₂c
    have hw₁b : WayBelow w₁ b := wayBelow_of_le_of_wayBelow_of_le le_rfl hw₁b₁ hb₁b
    have hw₂b : WayBelow w₂ b := wayBelow_of_le_of_wayBelow_of_le le_rfl hw₂b₂ hb₂b
    obtain ⟨w, hwb, hw₁w, hw₂w⟩ := (hC.2 b).2.1 w₁ hw₁b w₂ hw₂b
    exact ⟨w, ⟨b, hwb, hbc⟩, hw₁w, hw₂w⟩
  have hIlub : IsLUB I c := by
    refine ⟨?_, ?_⟩
    · rintro w ⟨b, hwb, hbc⟩
      exact (wayBelow_le hwb).trans (wayBelow_le hbc)
    · intro u hu
      refine (hC.2 c).2.2.2 fun b hbc => ?_
      exact (hC.2 b).2.2.2 fun w hwb => hu ⟨b, hwb, hbc⟩
  obtain ⟨w, ⟨b, hwb, hbc⟩, haw⟩ := hac I hIne hIdir c hIlub le_rfl
  exact ⟨b, wayBelow_of_le_of_wayBelow_of_le haw hwb le_rfl, hbc⟩

private theorem isScottOpen_wayAbove (hC : IsContinuousDCPO P) (z : P) :
    IsScottOpen {p : P | WayBelow z p} := by
  refine ⟨fun x hx y hxy => wayBelow_of_le_of_wayBelow_of_le le_rfl hx hxy, ?_⟩
  intro D hDne hDdir s hs hzs
  obtain ⟨w, hzw, hws⟩ := wayBelow_interpolation hC hzs
  obtain ⟨d, hd, hwd⟩ := hws D hDne hDdir s hs le_rfl
  exact ⟨d, hd, wayBelow_of_le_of_wayBelow_of_le le_rfl hzw hwd⟩

end WayBelow

section LDomain

variable {P : Type*} [PartialOrder P]

/-- Least upper bound of `A` within the principal ideal `↓u`. -/
private noncomputable def localSup (hL : IsContinuousLDomain P) (u : P) (A : Set P)
    (hA : ∀ a ∈ A, a ≤ u) : P :=
  (hL.2 u A hA).choose

private theorem localSup_le_bound (hL : IsContinuousLDomain P) (u : P) (A : Set P)
    (hA : ∀ a ∈ A, a ≤ u) : localSup hL u A hA ≤ u :=
  (hL.2 u A hA).choose_spec.1

private theorem le_localSup (hL : IsContinuousLDomain P) (u : P) (A : Set P)
    (hA : ∀ a ∈ A, a ≤ u) {a : P} (ha : a ∈ A) : a ≤ localSup hL u A hA :=
  (hL.2 u A hA).choose_spec.2.1 a ha

private theorem localSup_le (hL : IsContinuousLDomain P) (u : P) (A : Set P)
    (hA : ∀ a ∈ A, a ≤ u) {w : P} (hwu : w ≤ u) (hwA : ∀ a ∈ A, a ≤ w) :
    localSup hL u A hA ≤ w :=
  (hL.2 u A hA).choose_spec.2.2 w hwu hwA

private theorem localSup_eq_of_le (hL : IsContinuousLDomain P) {u v : P} (huv : u ≤ v)
    (A : Set P) (hAu : ∀ a ∈ A, a ≤ u) (hAv : ∀ a ∈ A, a ≤ v) :
    localSup hL u A hAu = localSup hL v A hAv := by
  apply le_antisymm
  · have hsv_le_u : localSup hL v A hAv ≤ u := localSup_le hL v A hAv huv hAu
    exact localSup_le hL u A hAu hsv_le_u (fun a ha => le_localSup hL v A hAv ha)
  · exact localSup_le hL v A hAv ((localSup_le_bound hL u A hAu).trans huv)
      (fun a ha => le_localSup hL u A hAu ha)

/-- Least element `⊥_p` of the principal ideal `↓p`. -/
private noncomputable def localBot (hL : IsContinuousLDomain P) (p : P) : P :=
  localSup hL p ∅ (by simp)

private theorem localBot_le (hL : IsContinuousLDomain P) (p : P) : localBot hL p ≤ p :=
  localSup_le_bound hL p ∅ (by simp)

private theorem localBot_eq_of_le (hL : IsContinuousLDomain P) {p q : P} (hpq : p ≤ q) :
    localBot hL p = localBot hL q :=
  localSup_eq_of_le hL hpq ∅ (by simp) (by simp)

private theorem wayBelow_localBot_self (hL : IsContinuousLDomain P) (p : P) :
    WayBelow (localBot hL p) (localBot hL p) := by
  intro D hDne _ s hs hle
  obtain ⟨d, hd⟩ := hDne
  have h1 : localBot hL p = localBot hL (localBot hL p) :=
    (localBot_eq_of_le hL (localBot_le hL p)).symm
  have h2 : localBot hL (localBot hL p) = localBot hL s := localBot_eq_of_le hL hle
  have h3 : localBot hL d = localBot hL s := localBot_eq_of_le hL (hs.1 hd)
  refine ⟨d, hd, ?_⟩
  rw [h1, h2, ← h3]
  exact localBot_le hL d

private theorem continuous_localBot [tP : TopologicalSpace P] (hL : IsContinuousLDomain P)
    (htP : IsScottTopology tP) : Continuous (localBot hL) := by
  rw [continuous_def]
  intro W _
  have heq : localBot hL ⁻¹' W = ⋃ p ∈ localBot hL ⁻¹' W, {q : P | WayBelow (localBot hL p) q} := by
    ext q
    simp only [mem_preimage, mem_iUnion, mem_ofPred_eq]
    constructor
    · intro hq
      refine ⟨q, hq, ?_⟩
      exact wayBelow_of_le_of_wayBelow_of_le le_rfl (wayBelow_localBot_self hL q) (localBot_le hL q)
    · rintro ⟨p, hp, hwb⟩
      have hle : localBot hL p ≤ q := wayBelow_le hwb
      have hbot : localBot hL p = localBot hL q := by
        calc localBot hL p = localBot hL (localBot hL p) :=
              (localBot_eq_of_le hL (localBot_le hL p)).symm
          _ = localBot hL q := localBot_eq_of_le hL hle
      rwa [← hbot]
  rw [heq]
  exact isOpen_biUnion fun p _ => (htP _).2 (isScottOpen_wayAbove hL.1 (localBot hL p))

/-- Binary join `a ∨_u b` within the principal ideal `↓u`. -/
private noncomputable def localJoin (hL : IsContinuousLDomain P) (u a b : P)
    (ha : a ≤ u) (hb : b ≤ u) : P :=
  localSup hL u {a, b} (fun _ hz => hz.elim (fun h => h ▸ ha) (fun h => h ▸ hb))

private theorem le_localJoin_left (hL : IsContinuousLDomain P) (u a b : P)
    (ha : a ≤ u) (hb : b ≤ u) : a ≤ localJoin hL u a b ha hb :=
  le_localSup hL u {a, b} _ (by simp)

private theorem le_localJoin_right (hL : IsContinuousLDomain P) (u a b : P)
    (ha : a ≤ u) (hb : b ≤ u) : b ≤ localJoin hL u a b ha hb :=
  le_localSup hL u {a, b} _ (by simp)

private theorem localJoin_le_bound (hL : IsContinuousLDomain P) (u a b : P)
    (ha : a ≤ u) (hb : b ≤ u) : localJoin hL u a b ha hb ≤ u :=
  localSup_le_bound hL u {a, b} _

private theorem localJoin_le (hL : IsContinuousLDomain P) (u a b : P)
    (ha : a ≤ u) (hb : b ≤ u) {w : P} (hwu : w ≤ u) (haw : a ≤ w) (hbw : b ≤ w) :
    localJoin hL u a b ha hb ≤ w :=
  localSup_le hL u {a, b} _ hwu (fun _ hz => hz.elim (fun h => h ▸ haw) (fun h => h ▸ hbw))

private theorem localJoin_mono (hL : IsContinuousLDomain P) (u : P)
    {a₁ a₂ b₁ b₂ : P} (ha₁ : a₁ ≤ u) (hb₁ : b₁ ≤ u) (ha₂ : a₂ ≤ u) (hb₂ : b₂ ≤ u)
    (ha : a₁ ≤ a₂) (hb : b₁ ≤ b₂) :
    localJoin hL u a₁ b₁ ha₁ hb₁ ≤ localJoin hL u a₂ b₂ ha₂ hb₂ :=
  localJoin_le hL u a₁ b₁ ha₁ hb₁ (localJoin_le_bound hL u a₂ b₂ ha₂ hb₂)
    (ha.trans (le_localJoin_left hL u a₂ b₂ ha₂ hb₂))
    (hb.trans (le_localJoin_right hL u a₂ b₂ ha₂ hb₂))

private theorem localJoin_eq_of_le (hL : IsContinuousLDomain P) {u v : P} (huv : u ≤ v)
    {a b : P} (ha : a ≤ u) (hb : b ≤ u) :
    localJoin hL u a b ha hb = localJoin hL v a b (ha.trans huv) (hb.trans huv) :=
  localSup_eq_of_le hL huv {a, b} _ _

private theorem exists_wayBelow_localJoin_mem (hL : IsContinuousLDomain P)
    {u x₁ x₂ : P} (hx₁ : x₁ ≤ u) (hx₂ : x₂ ≤ u) {U : Set P} (hU : IsScottOpen U)
    (hmem : localJoin hL u x₁ x₂ hx₁ hx₂ ∈ U) :
    ∃ a b : P, ∃ (ha : WayBelow a x₁) (hb : WayBelow b x₂),
      localJoin hL u a b ((wayBelow_le ha).trans hx₁) ((wayBelow_le hb).trans hx₂) ∈ U := by
  let S : Set P := {w : P | ∃ (a b : P) (ha : WayBelow a x₁) (hb : WayBelow b x₂),
    w = localJoin hL u a b ((wayBelow_le ha).trans hx₁) ((wayBelow_le hb).trans hx₂)}
  have hSne : S.Nonempty := by
    obtain ⟨a, ha⟩ := (hL.1.2 x₁).1
    obtain ⟨b, hb⟩ := (hL.1.2 x₂).1
    exact ⟨_, a, b, ha, hb, rfl⟩
  have hSdir : DirectedOn (· ≤ ·) S := by
    rintro w₁ ⟨a₁, b₁, ha₁, hb₁, rfl⟩ w₂ ⟨a₂, b₂, ha₂, hb₂, rfl⟩
    obtain ⟨a, ha, ha₁a, ha₂a⟩ := (hL.1.2 x₁).2.1 a₁ ha₁ a₂ ha₂
    obtain ⟨b, hb, hb₁b, hb₂b⟩ := (hL.1.2 x₂).2.1 b₁ hb₁ b₂ hb₂
    exact ⟨_, ⟨a, b, ha, hb, rfl⟩,
      localJoin_mono hL u _ _ _ _ ha₁a hb₁b,
      localJoin_mono hL u _ _ _ _ ha₂a hb₂b⟩
  obtain ⟨s, hs⟩ := hL.1.1 S hSne hSdir
  have hs_le_join : s ≤ localJoin hL u x₁ x₂ hx₁ hx₂ := by
    refine hs.2 ?_
    rintro w ⟨a, b, ha, hb, rfl⟩
    exact localJoin_mono hL u _ _ hx₁ hx₂ (wayBelow_le ha) (wayBelow_le hb)
  have hs_le_u : s ≤ u := hs_le_join.trans (localJoin_le_bound hL u x₁ x₂ hx₁ hx₂)
  have hx₁_le_s : x₁ ≤ s := by
    refine (hL.1.2 x₁).2.2.2 fun a ha => ?_
    obtain ⟨b₀, hb₀⟩ := (hL.1.2 x₂).1
    exact (le_localJoin_left hL u a b₀ _ _).trans (hs.1 ⟨a, b₀, ha, hb₀, rfl⟩)
  have hx₂_le_s : x₂ ≤ s := by
    refine (hL.1.2 x₂).2.2.2 fun b hb => ?_
    obtain ⟨a₀, ha₀⟩ := (hL.1.2 x₁).1
    exact (le_localJoin_right hL u a₀ b _ _).trans (hs.1 ⟨a₀, b, ha₀, hb, rfl⟩)
  have hjoin_eq_s : localJoin hL u x₁ x₂ hx₁ hx₂ = s :=
    le_antisymm (localJoin_le hL u x₁ x₂ hx₁ hx₂ hs_le_u hx₁_le_s hx₂_le_s) hs_le_join
  obtain ⟨w, ⟨a, b, ha, hb, rfl⟩, hwU⟩ := hU.2 S hSne hSdir s hs (hjoin_eq_s ▸ hmem)
  exact ⟨a, b, ha, hb, hwU⟩

end LDomain

section FunctionSpace

variable {X P : Type*} [TopologicalSpace X] [PartialOrder P] [tP : TopologicalSpace P]

private abbrev FunSpace (X P : Type*) [TopologicalSpace X] [TopologicalSpace P] :=
  {f : X → P // Continuous f}

private theorem directedOn_eval {D : Set (FunSpace X P)} (hDdir : DirectedOn (· ≤ ·) D) (x : X) :
    DirectedOn (· ≤ ·) ((fun f : FunSpace X P => f.val x) '' D) := by
  rintro _ ⟨f₁, hf₁, rfl⟩ _ ⟨f₂, hf₂, rfl⟩
  obtain ⟨f₃, hf₃, h₁, h₂⟩ := hDdir f₁ hf₁ f₂ hf₂
  exact ⟨f₃.val x, ⟨f₃, hf₃, rfl⟩, h₁ x, h₂ x⟩

private theorem exists_lub_funSpace (hC : IsContinuousDCPO P) (htP : IsScottTopology tP)
    {D : Set (FunSpace X P)} (hDne : D.Nonempty) (hDdir : DirectedOn (· ≤ ·) D) :
    ∃ h : FunSpace X P, IsLUB D h ∧
      ∀ x : X, IsLUB ((fun f : FunSpace X P => f.val x) '' D) (h.val x) := by
  have hex : ∀ x : X, ∃ s : P, IsLUB ((fun f : FunSpace X P => f.val x) '' D) s :=
    fun x => hC.1 _ (hDne.image _) (directedOn_eval hDdir x)
  choose hfun hh using hex
  have hcont : Continuous hfun := by
    rw [continuous_def]
    intro W hW
    have hWscott : IsScottOpen W := (htP W).1 hW
    have heq : hfun ⁻¹' W = ⋃ f ∈ D, f.val ⁻¹' W := by
      ext x
      simp only [mem_preimage, mem_iUnion]
      constructor
      · intro hx
        obtain ⟨_, ⟨f, hf, rfl⟩, hfW⟩ :=
          hWscott.2 _ (hDne.image _) (directedOn_eval hDdir x) (hfun x) (hh x) hx
        exact ⟨f, hf, hfW⟩
      · rintro ⟨f, hf, hfx⟩
        exact hWscott.1 _ hfx _ ((hh x).1 ⟨f, hf, rfl⟩)
    rw [heq]
    exact isOpen_biUnion fun f _ => f.property.isOpen_preimage W hW
  refine ⟨⟨hfun, hcont⟩, ⟨?_, ?_⟩, hh⟩
  · intro f hf x
    exact (hh x).1 ⟨f, hf, rfl⟩
  · intro g hg x
    refine (hh x).2 ?_
    rintro _ ⟨f, hf, rfl⟩
    exact hg hf x

private theorem eval_isLUB_of_isLUB (hC : IsContinuousDCPO P) (htP : IsScottTopology tP)
    {D : Set (FunSpace X P)} (hDne : D.Nonempty) (hDdir : DirectedOn (· ≤ ·) D)
    {s : FunSpace X P} (hs : IsLUB D s) (x : X) :
    IsLUB ((fun f : FunSpace X P => f.val x) '' D) (s.val x) := by
  obtain ⟨h, hh, hheval⟩ := exists_lub_funSpace hC htP hDne hDdir
  have hsh : s = h := hs.unique hh
  subst hsh
  exact hheval x

private noncomputable def botFun (hL : IsContinuousLDomain P) (htP : IsScottTopology tP)
    (f : FunSpace X P) : FunSpace X P :=
  ⟨fun x => localBot hL (f.val x), (continuous_localBot hL htP).comp f.property⟩

private theorem wayBelow_botFun (hL : IsContinuousLDomain P) (htP : IsScottTopology tP)
    (f : FunSpace X P) : WayBelow (botFun hL htP f) f := by
  intro D hDne _ s hs hfs
  obtain ⟨d, hd⟩ := hDne
  refine ⟨d, hd, fun x => ?_⟩
  have h1 : localBot hL (f.val x) = localBot hL (s.val x) := localBot_eq_of_le hL (hfs x)
  have h2 : localBot hL (d.val x) = localBot hL (s.val x) := localBot_eq_of_le hL (hs.1 hd x)
  change localBot hL (f.val x) ≤ d.val x
  rw [h1, ← h2]
  exact localBot_le hL (d.val x)

private noncomputable def localJoinFun (hL : IsContinuousLDomain P) (htP : IsScottTopology tP)
    {f g₁ g₂ : FunSpace X P} (hg₁ : g₁ ≤ f) (hg₂ : g₂ ≤ f) : FunSpace X P :=
  ⟨fun x => localJoin hL (f.val x) (g₁.val x) (g₂.val x) (hg₁ x) (hg₂ x), by
    rw [continuous_def]
    intro U hU
    have hUscott : IsScottOpen U := (htP U).1 hU
    rw [isOpen_iff_forall_mem_open]
    intro x hx
    obtain ⟨a, b, ha, hb, habU⟩ := exists_wayBelow_localJoin_mem hL (hg₁ x) (hg₂ x) hUscott hx
    have haf : WayBelow a (f.val x) := wayBelow_of_le_of_wayBelow_of_le le_rfl ha (hg₁ x)
    have hbf : WayBelow b (f.val x) := wayBelow_of_le_of_wayBelow_of_le le_rfl hb (hg₂ x)
    obtain ⟨c, hcf, hac, hbc⟩ := (hL.1.2 (f.val x)).2.1 a haf b hbf
    have habcU : localJoin hL c a b hac hbc ∈ U := by
      rwa [localJoin_eq_of_le hL (wayBelow_le hcf) hac hbc]
    let N : Set X := g₁.val ⁻¹' {p : P | WayBelow a p} ∩
      g₂.val ⁻¹' {p : P | WayBelow b p} ∩ f.val ⁻¹' {p : P | WayBelow c p}
    refine ⟨N, ?_, ?_, ⟨⟨ha, hb⟩, hcf⟩⟩
    · rintro y ⟨⟨hay, hby⟩, hcy⟩
      have hay' : a ≤ g₁.val y := wayBelow_le hay
      have hby' : b ≤ g₂.val y := wayBelow_le hby
      have hcy' : c ≤ f.val y := wayBelow_le hcy
      have hle : localJoin hL c a b hac hbc ≤
          localJoin hL (f.val y) (g₁.val y) (g₂.val y) (hg₁ y) (hg₂ y) := by
        rw [localJoin_eq_of_le hL hcy' hac hbc]
        exact localJoin_mono hL (f.val y) _ _ (hg₁ y) (hg₂ y) hay' hby'
      exact hUscott.1 _ habcU _ hle
    · refine ((g₁.property.isOpen_preimage _ ((htP _).2 (isScottOpen_wayAbove hL.1 a))).inter
        (g₂.property.isOpen_preimage _ ((htP _).2 (isScottOpen_wayAbove hL.1 b)))).inter
        (f.property.isOpen_preimage _ ((htP _).2 (isScottOpen_wayAbove hL.1 c)))⟩

private theorem le_localJoinFun_left (hL : IsContinuousLDomain P) (htP : IsScottTopology tP)
    {f g₁ g₂ : FunSpace X P} (hg₁ : g₁ ≤ f) (hg₂ : g₂ ≤ f) :
    g₁ ≤ localJoinFun hL htP hg₁ hg₂ :=
  fun x => le_localJoin_left hL (f.val x) (g₁.val x) (g₂.val x) (hg₁ x) (hg₂ x)

private theorem le_localJoinFun_right (hL : IsContinuousLDomain P) (htP : IsScottTopology tP)
    {f g₁ g₂ : FunSpace X P} (hg₁ : g₁ ≤ f) (hg₂ : g₂ ≤ f) :
    g₂ ≤ localJoinFun hL htP hg₁ hg₂ :=
  fun x => le_localJoin_right hL (f.val x) (g₁.val x) (g₂.val x) (hg₁ x) (hg₂ x)

private theorem wayBelow_localJoinFun (hL : IsContinuousLDomain P) (htP : IsScottTopology tP)
    {f g₁ g₂ : FunSpace X P} (hg₁ : WayBelow g₁ f) (hg₂ : WayBelow g₂ f) :
    WayBelow (localJoinFun hL htP (wayBelow_le hg₁) (wayBelow_le hg₂)) f := by
  intro D hDne hDdir s hs hfs
  obtain ⟨d₁, hd₁, hgd₁⟩ := hg₁ D hDne hDdir s hs hfs
  obtain ⟨d₂, hd₂, hgd₂⟩ := hg₂ D hDne hDdir s hs hfs
  obtain ⟨d, hd, hd₁d, hd₂d⟩ := hDdir d₁ hd₁ d₂ hd₂
  have h1 : g₁ ≤ d := hgd₁.trans hd₁d
  have h2 : g₂ ≤ d := hgd₂.trans hd₂d
  refine ⟨d, hd, fun x => ?_⟩
  change localJoin hL (f.val x) (g₁.val x) (g₂.val x)
      (wayBelow_le hg₁ x) (wayBelow_le hg₂ x) ≤ d.val x
  have hfx : f.val x ≤ s.val x := hfs x
  have hdx : d.val x ≤ s.val x := hs.1 hd x
  have heq : localJoin hL (f.val x) (g₁.val x) (g₂.val x)
        (wayBelow_le hg₁ x) (wayBelow_le hg₂ x) =
      localJoin hL (d.val x) (g₁.val x) (g₂.val x) (h1 x) (h2 x) := by
    calc localJoin hL (f.val x) (g₁.val x) (g₂.val x) _ _
        = localJoin hL (s.val x) (g₁.val x) (g₂.val x) _ _ :=
          localJoin_eq_of_le hL hfx _ _
      _ = localJoin hL (d.val x) (g₁.val x) (g₂.val x) (h1 x) (h2 x) :=
          (localJoin_eq_of_le hL hdx (h1 x) (h2 x)).symm
  rw [heq]
  exact localJoin_le_bound hL (d.val x) (g₁.val x) (g₂.val x) (h1 x) (h2 x)

private theorem exists_stepFun_wayBelow (hX : IsCoreCompactSpace X)
    (hL : IsContinuousLDomain P) (htP : IsScottTopology tP)
    (f : FunSpace X P) (x₀ : X) (z : P) (hz : WayBelow z (f.val x₀)) :
    ∃ g : FunSpace X P, WayBelow g f ∧ g.val x₀ = z := by
  classical
  let U : Set X := f.val ⁻¹' {p : P | WayBelow z p}
  have hUopen : IsOpen U :=
    f.property.isOpen_preimage _ ((htP _).2 (isScottOpen_wayAbove hL.1 z))
  obtain ⟨V, hVopen, hx₀V, hVU, hVwb⟩ := hX x₀ U hUopen hz
  let stepFun : X → P := fun x => if x ∈ V then z else localBot hL (f.val x)
  have hbotCont : Continuous (fun x => localBot hL (f.val x)) :=
    (continuous_localBot hL htP).comp f.property
  have hstepCont : Continuous stepFun := by
    rw [continuous_def]
    intro W hW
    have hWscott : IsScottOpen W := (htP W).1 hW
    by_cases hzW : z ∈ W
    · have heq : stepFun ⁻¹' W = V ∪ (fun x => localBot hL (f.val x)) ⁻¹' W := by
        ext x
        simp only [mem_preimage, mem_union, stepFun]
        by_cases hxV : x ∈ V
        · simp only [hxV, ↓reduceIte, hzW, true_or]
        · simp only [hxV, ↓reduceIte, false_or]
      rw [heq]
      exact hVopen.union (hbotCont.isOpen_preimage W hW)
    · have heq : stepFun ⁻¹' W = (fun x => localBot hL (f.val x)) ⁻¹' W := by
        ext x
        simp only [mem_preimage, stepFun]
        by_cases hxV : x ∈ V
        · simp only [hxV, ↓reduceIte, hzW, false_iff]
          intro hbotW
          have hzf : z ≤ f.val x := wayBelow_le (hVU hxV)
          have hbot_le_z : localBot hL (f.val x) ≤ z := by
            rw [← localBot_eq_of_le hL hzf]
            exact localBot_le hL z
          exact hzW (hWscott.1 _ hbotW _ hbot_le_z)
        · simp only [hxV, ↓reduceIte]
      rw [heq]
      exact hbotCont.isOpen_preimage W hW
  let g : FunSpace X P := ⟨stepFun, hstepCont⟩
  refine ⟨g, ?_, by simp [g, stepFun, hx₀V]⟩
  intro D hDne hDdir s hs hfs
  let 𝒰 : Set (Set X) := {W : Set X | ∃ d ∈ D, W = d.val ⁻¹' {p : P | WayBelow z p}}
  have h𝒰open : ∀ W ∈ 𝒰, IsOpen W := by
    rintro W ⟨d, _, rfl⟩
    exact d.property.isOpen_preimage _ ((htP _).2 (isScottOpen_wayAbove hL.1 z))
  have hUcov : U ⊆ ⋃₀ 𝒰 := by
    intro x hxU
    have hzs : WayBelow z (s.val x) := wayBelow_of_le_of_wayBelow_of_le le_rfl hxU (hfs x)
    have hsx : IsLUB ((fun d : FunSpace X P => d.val x) '' D) (s.val x) :=
      eval_isLUB_of_isLUB hL.1 htP hDne hDdir hs x
    obtain ⟨_, ⟨d, hd, rfl⟩, hzd⟩ :=
      (isScottOpen_wayAbove hL.1 z).2 _ (hDne.image _) (directedOn_eval hDdir x) (s.val x) hsx hzs
    exact ⟨d.val ⁻¹' {p : P | WayBelow z p}, ⟨d, hd, rfl⟩, hzd⟩
  obtain ⟨E, hE𝒰, hVE⟩ := hVwb 𝒰 h𝒰open hUcov
  have hdirE : ∀ (E' : Finset (Set X)), (∀ W ∈ E', W ∈ 𝒰) →
      ∃ d ∈ D, ∀ W ∈ E', W ⊆ d.val ⁻¹' {p : P | WayBelow z p} := by
    intro E'
    induction E' using Finset.induction with
    | empty =>
      intro _
      obtain ⟨d, hd⟩ := hDne
      exact ⟨d, hd, by simp⟩
    | @insert W E' _ ih =>
      intro hW'
      obtain ⟨d₁, hd₁, hsub₁⟩ := ih fun W₀ hW₀ => hW' W₀ (Finset.mem_insert_of_mem hW₀)
      obtain ⟨d₂, hd₂, hWeq⟩ := hW' W (Finset.mem_insert_self W E')
      obtain ⟨d, hd, hd₁d, hd₂d⟩ := hDdir d₁ hd₁ d₂ hd₂
      refine ⟨d, hd, fun W₀ hW₀ => ?_⟩
      rcases Finset.mem_insert.1 hW₀ with rfl | hW₀E'
      · intro x hx
        rw [hWeq] at hx
        exact wayBelow_of_le_of_wayBelow_of_le le_rfl hx (hd₂d x)
      · intro x hx
        exact wayBelow_of_le_of_wayBelow_of_le le_rfl (hsub₁ W₀ hW₀E' hx) (hd₁d x)
  obtain ⟨d, hd, hdE⟩ := hdirE E hE𝒰
  refine ⟨d, hd, fun x => ?_⟩
  change stepFun x ≤ d.val x
  by_cases hxV : x ∈ V
  · simp only [stepFun, hxV, ↓reduceIte]
    have hxE := hVE hxV
    simp only [mem_iUnion] at hxE
    obtain ⟨W, hWE, hxW⟩ := hxE
    exact wayBelow_le (hdE W hWE hxW)
  · simp only [stepFun, hxV, ↓reduceIte]
    have h1 : localBot hL (f.val x) = localBot hL (s.val x) := localBot_eq_of_le hL (hfs x)
    have h2 : localBot hL (d.val x) = localBot hL (s.val x) := localBot_eq_of_le hL (hs.1 hd x)
    rw [h1, ← h2]
    exact localBot_le hL (d.val x)

private theorem isContinuousDCPO_funSpace (hX : IsCoreCompactSpace X)
    (hL : IsContinuousLDomain P) (htP : IsScottTopology tP) :
    IsContinuousDCPO (FunSpace X P) := by
  refine ⟨fun D hDne hDdir => ?_, fun f => ⟨?_, ?_, ?_, ?_⟩⟩
  · obtain ⟨h, hh, _⟩ := exists_lub_funSpace hL.1 htP hDne hDdir
    exact ⟨h, hh⟩
  · exact ⟨botFun hL htP f, wayBelow_botFun hL htP f⟩
  · intro g₁ hg₁ g₂ hg₂
    exact ⟨localJoinFun hL htP (wayBelow_le hg₁) (wayBelow_le hg₂),
      wayBelow_localJoinFun hL htP hg₁ hg₂,
      le_localJoinFun_left hL htP (wayBelow_le hg₁) (wayBelow_le hg₂),
      le_localJoinFun_right hL htP (wayBelow_le hg₁) (wayBelow_le hg₂)⟩
  · intro g hg
    exact wayBelow_le hg
  · intro k hk x₀
    refine (hL.1.2 (f.val x₀)).2.2.2 fun z hz => ?_
    obtain ⟨g, hgf, hgx₀⟩ := exists_stepFun_wayBelow hX hL htP f x₀ z hz
    rw [← hgx₀]
    exact hk hgf x₀

end FunctionSpace

/-- Verified resolution of TBE-OP-1811: if `X` is core-compact and `P` is a continuous L-domain
equipped with its Scott topology, then the pointwise-ordered function space `[X → P]` is a
continuous DCPO (Liu–Liang, 1996, Theorem 1). -/
public theorem proved : LawsonMisloveFunctionSpaceCoreCompactIntoLDomain := by
  intro X P _ _ tP hX hL htP
  let _ : TopologicalSpace P := tP
  exact isContinuousDCPO_funSpace hX hL htP

end TopologyByExample.OpenProblems.Solutions.TbeOp1811

end _Consolidated_009

-- Source: TbeOp3817/Chain.lean
section _Consolidated_010

/-!
# The reverse natural number chain and its function spaces

The Scott opens are the lower sets in the usual numerical order. Nonempty pointwise
suprema of continuous maps exist and are attained at every coordinate.

Support for TBE-OP-3817.

This file was written by Codex (OpenAI's AI model, GPT-6.2 Astra) and checked and edited by
Claude (Anthropic's AI model), working under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Topology
open TopologyByExample.OpenProblems.Opit1GeneralContinuaAlgCp

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3817

/-- Natural numbers ordered from larger to smaller, with their Scott topology. -/
@[ext] structure Level where
  /-- The natural number labelling a point of the reverse chain. -/
  val : ℕ

instance : PartialOrder Level :=
  PartialOrder.lift (fun x => OrderDual.toDual x.val) fun _ _ h => Level.ext h

instance : TopologicalSpace Level where
  IsOpen U := ∀ x ∈ U, ∀ y : Level, x ≤ y → y ∈ U
  isOpen_univ := by simp
  isOpen_inter _ _ hU hV x hx y hxy := ⟨hU x hx.1 y hxy, hV x hx.2 y hxy⟩
  isOpen_sUnion _ h x hx y hxy := by
    obtain ⟨U, hU, hxU⟩ := hx
    exact ⟨U, hU, h U hU x hxU y hxy⟩

private theorem greatest {D : Set Level} (hD : D.Nonempty) : ∃ d, IsGreatest D d := by
  have h := csInf_mem (hD.image Level.val)
  obtain ⟨d, hd, he⟩ := h
  exact ⟨d, hd, fun y hy => he.trans_le (csInf_le' (mem_image_of_mem Level.val hy))⟩

/-- Every nonempty subset of the chain has a greatest element. -/
theorem level_dcpo : IsDCPO Level := by
  intro D hd _
  obtain ⟨x, hx⟩ := greatest hd
  exact ⟨x, hx.isLUB⟩

/-- Directed suprema are attained, so all upper sets are Scott open. -/
theorem level_scott : IsScottTopology (inferInstance : TopologicalSpace Level) := by
  intro U
  refine ⟨fun hu => ⟨hu, ?_⟩, fun h => h.1⟩
  intro D hd _ s hs hU
  obtain ⟨x, hx⟩ := greatest hd
  exact ⟨s, hs.unique hx.isLUB ▸ hx.1, hU⟩

variable {X : Type} [TopologicalSpace X]

/-- Continuous maps to the reverse chain, with their pointwise order. -/
abbrev Maps (X : Type) [TopologicalSpace X] := {f : X → Level // Continuous f}

/-- The open sublevel set at a natural number. -/
def sublevel (f : Maps X) (n : ℕ) : Set X := {x | (f.val x).val ≤ n}

/-- Numerical sublevel sets of continuous maps are open. -/
theorem open_sublevel (f : Maps X) (n : ℕ) : IsOpen (sublevel f n) :=
  f.property.isOpen_preimage {y : Level | y.val ≤ n} (fun a hx b hy =>
    (show b.val ≤ a.val from hy).trans hx)

/-- Openness of all numerical sublevel sets suffices for continuity. -/
theorem continuous_of_sublevel (f : X → Level) (h : ∀ n, IsOpen {x | (f x).val ≤ n}) :
    Continuous f := by
  rw [continuous_def]
  intro U hu
  apply isOpen_iff_forall_mem_open.mpr
  intro x hx
  refine ⟨_, fun y hy => hu (f x) hx (f y) hy, h (f x).val, show (f x).val ≤ (f x).val from le_rfl⟩

/-- Pointwise suprema of nonempty families are continuous and locally attained at each point. -/
theorem maps_lub {D : Set (Maps X)} (hd : D.Nonempty) :
    ∃ s, IsLUB D s ∧ ∀ x, ∃ f ∈ D, f.val x = s.val x := by
  classical
  choose m hm using fun x : X => greatest (hd.image (fun f : Maps X => f.val x))
  have hmem (x : X) : ∃ f ∈ D, f.val x = m x := (hm x).1
  have hle (f : Maps X) (hf : f ∈ D) (x : X) : f.val x ≤ m x :=
    (hm x).2 (mem_image_of_mem _ hf)
  have hcont : Continuous m := by
    apply continuous_of_sublevel
    intro n
    have he : {x | (m x).val ≤ n} = ⋃ f ∈ D, sublevel f n := by
      ext x
      constructor
      · intro hx
        obtain ⟨f, hf, he⟩ := hmem x
        refine mem_iUnion₂.mpr ⟨f, hf, ?_⟩
        change (f.val x).val ≤ n
        rwa [he]
      · intro hx
        obtain ⟨f, hf, hh⟩ := mem_iUnion₂.mp hx
        exact (show (m x).val ≤ (f.val x).val from hle f hf x).trans hh
    rw [he]
    exact isOpen_biUnion fun f _ => open_sublevel f n
  refine ⟨⟨m, hcont⟩, ⟨fun _ hf => hle _ hf, fun g hg x => ?_⟩, hmem⟩
  obtain ⟨f, hf, he⟩ := hmem x
  change m x ≤ g.val x
  exact he ▸ hg hf x

/-- A directed family reaching a function pointwise attains each of its sublevel bounds. -/
theorem cover_sublevel {D : Set (Maps X)} (hd : D.Nonempty) {s f : Maps X}
    (hs : IsLUB D s) (hf : f ≤ s) (n : ℕ) :
    sublevel f n ⊆ ⋃ d : D, sublevel d.val n := by
  obtain ⟨s', hs', hmem⟩ := maps_lub hd
  obtain rfl := hs.unique hs'
  intro x hx
  obtain ⟨d, hD, he⟩ := hmem x
  exact mem_iUnion.mpr ⟨⟨d, hD⟩, (show (d.val x).val ≤ (f.val x).val from he.symm ▸ hf x).trans hx⟩

/-- Sublevel sets of a directed family increase in the same direction. -/
theorem directed_sublevel {D : Set (Maps X)} (hd : DirectedOn (· ≤ ·) D) (n : ℕ) :
    Directed (· ⊆ ·) (fun d : D => sublevel d.val n) := by
  intro a b
  obtain ⟨c, hc, ha, hb⟩ := hd a.val a.property b.val b.property
  exact ⟨⟨c, hc⟩, fun x hx => (show (c.val x).val ≤ _ from ha x).trans hx,
    fun x hx => (show (c.val x).val ≤ _ from hb x).trans hx⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp3817

end
end _Consolidated_010

-- Source: TbeOp0581.lean
section _Consolidated_011

/-!
# TBE-OP-0581: a countably compact homogeneous space with non-countably-compact square in ZFC

Comfort's Question 1B.4(a) asks whether there is, in ZFC, a countably compact homogeneous Tychonoff
space `X` such that `X × X` is not countably compact. The answer is yes: take `X` to be a
Hausdorff countably compact topological group whose square is not countably compact
(`TopologyByExample.Tomita.exists_countablyCompact_group_not_countablyCompact_sq`; see
`TopologyByExample.OpenProblems.Solutions.TbeOp0051` for the sources). A Hausdorff topological
group is Tychonoff, since its topology comes from a uniformity, and it is homogeneous, since
translations are homeomorphisms. The ZFC existence of such a group is recorded by A. H. Tomita
(Topology Appl. 259 (2019) 347–364, arXiv:1909.03357, Example 22), from the group of Hrušák, van
Mill, Ramos-García and Shelah; the group used here is obtained by a different route, which depends
on a formalized construction from an unrefereed preprint (see `TbeOp0051`). Not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0581

open TopologyByExample.OpenProblems.Opit1GeneralContinuaAlgCp

/-- There is a countably compact homogeneous Tychonoff space whose square is not countably
compact. -/
theorem proved : ComfortCountablyCompactHomogeneousNonCCSquareZfc := by
  obtain ⟨G, _, _, _, _, hcc, hsq⟩ :=
    TopologyByExample.Tomita.exists_countablyCompact_group_not_countablyCompact_sq
  have : CompletelyRegularSpace G :=
    CompletelyRegularSpace.of_exists_uniformSpace
      ⟨IsTopologicalAddGroup.rightUniformSpace G, TopologicalSpace.ext rfl⟩
  refine ⟨G, inferInstance, ⟨⟩, fun x y => ⟨Homeomorph.addRight (y - x), by simp⟩, hcc, hsq⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp0581

end
end _Consolidated_011
