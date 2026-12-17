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
public import TopologyByExample.OpenProblems.Resolved.Opit1GeneralContinuaAlgCpTbeOp0110
public import TopologyByExample.Theorems.Consolidated.TbeOp0051

/-!
# Consolidated module `TopologyByExample.OpenProblems.Resolved.Opit1GeneralContinuaAlgCp`

Consolidated from 10 open-problem solution module(s) (with TBE-OP-0110 re-exported).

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
    coeff v (2 * n) u = w v n u * eval v (2 * n + 1) u := by simp only [coeff, Nat.mul_mod_right,
        ↓reduceIte, ne_eq, OfNat.ofNat_ne_zero, not_false_eq_true, mul_div_cancel_left₀]
private theorem codd (n : ℕ) (u : X B) :
    coeff v (2 * n + 1) u = -(w v n u * eval v (2 * n) u) := by
  simp only [coeff, Nat.mul_add_mod_self_left, Nat.mod_succ, one_ne_zero, ↓reduceIte,
      show (2 * n + 1) / 2 = n by omega, add_tsub_cancel_right]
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
