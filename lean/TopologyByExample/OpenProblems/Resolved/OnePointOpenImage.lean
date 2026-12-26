/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.TkachukCpOpenProblems
import Mathlib.Topology.Compactification.OnePoint.Basic
import Mathlib.Topology.Algebra.Indicator
import Mathlib.Topology.ContinuousMap.Compact
import Mathlib.Topology.Metrizable.Basic
import Mathlib.Topology.Metrizable.Uniformity
import Mathlib.Topology.EMetricSpace.Paracompact

/-!
# An open image of a product of metrizable spaces

Let `X` be the one-point compactification of an uncountable discrete space. We show that `C_p(X)` is
an open continuous image of a product of metrizable spaces, although `X` is a compact space which
is not metrizable.

Let `A` be the space of pairs `(r, a)` of a number `r` and a sequence `a` of continuous functions on
`X` which vanish at the point at infinity and whose norms tend to zero. With the norm topology on
the functions and the product topology on the sequences, `A` is metrizable. Take a point of `A`
and one number `e z` for each `z` in `X`. They are mapped to the function `z ↦ r + a (e z) z`. A
neighbourhood in the product restricts only finitely many members of the sequence and finitely many
of the numbers `e z`, so a function which is close to the image at finitely many points is
obtained by a small change of these members at finitely many points, and by a further member of the
sequence, to which all other numbers point.

This answers a question from Tkachuk's problem book in the negative.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology Filter

namespace TopologyByExample.OpenProblems.Resolved.OnePointOpenImage

open TkachukCpOpenProblems TopologicalSpace

section Map

variable {X : Type} [TopologicalSpace X] [CompactSpace X] (o : X)

/-- Null sequences of continuous functions which vanish at a given point. -/
private abbrev Seq (o : X) : Type :=
  {a : ℕ → C(X, ℝ) // (∀ n, a n o = 0) ∧ Tendsto (fun n ↦ ‖a n‖) atTop (𝓝 0)}

private theorem continuous_glue (ho : ∀ z, z ≠ o → IsOpen {z}) (a : Seq o) (e : X → ℕ) :
    Continuous fun z ↦ a.val (e z) z := by
  refine continuous_iff_continuousAt.2 fun z ↦ ?_
  by_cases hz : z = o
  · subst hz
    refine Metric.tendsto_nhds.2 fun ε hε ↦ ?_
    obtain ⟨N, hN⟩ := eventually_atTop.1 (a.property.2.eventually (gt_mem_nhds hε))
    have h1 : ∀ᶠ y in 𝓝 z, ∀ n ∈ Finset.range N, ‖a.val n y‖ < ε := by
      refine (eventually_all_finset _).2 fun n _ ↦ ?_
      refine (a.val n).continuous.norm.continuousAt.eventually (gt_mem_nhds ?_)
      change ‖a.val n z‖ < ε
      rw [a.property.1 n, norm_zero]
      exact hε
    filter_upwards [h1] with y hy
    rw [a.property.1, dist_zero_right]
    by_cases h : e y < N
    · exact hy _ (Finset.mem_range.2 h)
    · exact ((a.val _).norm_coe_le_norm y).trans_lt (hN _ (not_lt.1 h))
  · have : 𝓝 z = pure z := isOpen_singleton_iff_nhds_eq_pure z |>.1 (ho z hz)
    rw [ContinuousAt, this]
    exact tendsto_pure_nhds _ _

/-- The map onto the function space. -/
private def toCp (ho : ∀ z, z ≠ o → IsOpen {z}) (x : X → (ℝ × Seq o) × ℕ) : CpSpace X :=
  ⟨fun z ↦ (x o).1.1 + (x o).1.2.val (x z).2 z,
    continuous_const.add (continuous_glue o ho (x o).1.2 fun z ↦ (x z).2)⟩

private theorem continuous_toCp (ho : ∀ z, z ≠ o → IsOpen {z}) : Continuous (toCp o ho) := by
  refine (continuous_pi fun z ↦ ?_).subtype_mk _
  have h1 : Continuous fun q : ℕ × (ℕ → C(X, ℝ)) ↦ q.2 q.1 z := by
    refine continuous_prod_of_discrete_left.2 fun n ↦ ?_
    exact (continuous_eval_const z).comp (continuous_apply n)
  have h2 : Continuous fun x : X → (ℝ × Seq o) × ℕ ↦ ((x z).2, (x o).1.2.val) :=
    (continuous_apply z).snd.prodMk (continuous_subtypeVal.comp (continuous_apply o).fst.snd)
  exact (continuous_apply o).fst.fst.add (h1.comp h2)

/-- The difference of a function and its value at the given point. -/
private def shift (f : CpSpace X) : C(X, ℝ) := ⟨fun z ↦ f.val z - f.val o, by
  exact f.property.sub continuous_const⟩

/-- A sequence with finitely many given terms, the next term `shift f`, and zeros. -/
private def extend (h : ℕ → C(X, ℝ)) (hh : ∀ n, h n o = 0) (l : ℕ) (f : CpSpace X) : Seq o :=
  ⟨fun n ↦ if n < l then h n else if n = l then shift o f else 0, fun n ↦ by
    change (if n < l then h n else if n = l then shift o f else 0) o = 0
    split_ifs
    · exact hh n
    · exact sub_self _
    · rfl, by
    refine tendsto_const_nhds.congr' ?_
    filter_upwards [eventually_gt_atTop l] with n hn
    rw [ite_eq_right hn.not_gt, ite_eq_right hn.ne', norm_zero]⟩

private theorem surjective_toCp (ho : ∀ z, z ≠ o → IsOpen {z}) :
    Function.Surjective (toCp o ho) := by
  refine fun f ↦ ⟨fun _ ↦ ((f.val o, extend o 0 (fun _ ↦ rfl) 0 f), 0), ?_⟩
  refine Subtype.ext (funext fun z ↦ ?_)
  exact add_sub_cancel (f.val o) (f.val z)

/-- The function which is `1` at an isolated point and `0` elsewhere. -/
private noncomputable def bump (s : X) (hs : IsOpen {s}) (hs' : IsClosed {s}) : C(X, ℝ) :=
  ⟨indicator {s} 1, IsClopen.continuous_indicator ⟨hs', hs⟩ continuous_one⟩

private theorem isOpenMap_toCp [T1Space X] (ho : ∀ z, z ≠ o → IsOpen {z}) :
    IsOpenMap (toCp o ho) := by
  classical
  refine isOpenMap_iff_nhds_le.2 fun x U hU ↦ ?_
  rw [mem_map, nhds_pi, Filter.mem_pi] at hU
  obtain ⟨S, hS, t, ht, htU⟩ := hU
  obtain ⟨t₁, ht₁, t₂, ht₂, ht₁₂⟩ := mem_nhds_prod_iff.1 (ht o)
  obtain ⟨t₃, ht₃, t₄, ht₄, ht₃₄⟩ := mem_nhds_prod_iff.1 ht₁
  obtain ⟨V, hV, hVt⟩ := (mem_nhds_induced Subtype.val _ _).1 ht₄
  rw [nhds_pi, Filter.mem_pi] at hV
  obtain ⟨T, hT, v, hv, hvV⟩ := hV
  set a := (x o).1.2 with ha
  let δ : X → C(X, ℝ) := fun s ↦ if hs : s = o then 0 else bump s (ho s hs) isClosed_singleton
  have hδo (s : X) : δ s o = 0 := by
    by_cases hs : s = o
    · simp only [δ, dite_eq_left hs]
      rfl
    · simp only [δ, dite_eq_right hs]
      exact indicator_of_notMem (Ne.symm hs) _
  have hδ {s z : X} (hz : z ≠ o) : δ s z = if s = z then 1 else 0 := by
    by_cases hs : s = o
    · simp only [δ, dite_eq_left hs]
      rw [ite_eq_right (hs ▸ hz.symm)]
      rfl
    · simp only [δ, dite_eq_right hs]
      by_cases hsz : s = z
      · subst hsz
        rw [ite_eq_left rfl]
        exact indicator_of_mem rfl _
      · rw [ite_eq_right hsz]
        exact indicator_of_notMem (Ne.symm hsz) _
  -- the corrected members of the sequence
  let h : CpSpace X → ℕ → C(X, ℝ) := fun f n ↦
    a.val n + ∑ s ∈ hS.toFinset with (x s).2 = n, (f.val s - f.val o - a.val n s) • δ s
  have hho (f : CpSpace X) (n : ℕ) : h f n o = 0 := by
    simp only [h, ContinuousMap.add_apply, ContinuousMap.coe_sum, Finset.sum_apply,
      ContinuousMap.coe_smul, Pi.smul_apply, hδo, smul_zero, Finset.sum_const_zero, add_zero]
    exact a.property.1 n
  have heval (z : X) : Continuous fun f : CpSpace X ↦ f.val z :=
    (continuous_apply z).comp continuous_subtypeVal
  have hh (n : ℕ) : Continuous fun f ↦ h f n := by
    refine continuous_const.add (continuous_finsetSum _ fun s _ ↦ ?_)
    exact (((heval s).sub (heval o)).sub continuous_const).smul continuous_const
  have hhx (n : ℕ) : h (toCp o ho x) n = a.val n := by
    refine (add_eq_left).2 (Finset.sum_eq_zero fun s hs ↦ ?_)
    have h1 : (toCp o ho x).val s - (toCp o ho x).val o - a.val n s = 0 := by
      simp only [toCp, ← ha, (Finset.mem_filter.1 hs).2, a.property.1]
      ring
    rw [h1, zero_smul]
  have hhz (f : CpSpace X) {z : X} (hz : z ∈ S) (hzo : z ≠ o) :
      h f (x z).2 z = f.val z - f.val o := by
    simp only [h, ContinuousMap.add_apply, ContinuousMap.coe_sum, Finset.sum_apply,
      ContinuousMap.coe_smul, Pi.smul_apply, hδ hzo, smul_eq_mul, mul_ite, mul_one, mul_zero]
    have hm : z ∈ hS.toFinset.filter fun s ↦ (x s).2 = (x z).2 :=
      Finset.mem_filter.2 ⟨hS.mem_toFinset.2 hz, rfl⟩
    rw [Finset.sum_ite_eq', ite_eq_left hm]
    ring
  obtain ⟨l, hl⟩ : ∃ l, ∀ n ∈ T ∪ (fun s ↦ (x s).2) '' S, n < l := by
    obtain ⟨m, hm⟩ := (hT.union (hS.image fun s ↦ (x s).2)).bddAbove
    exact ⟨m + 1, fun n hn ↦ Nat.lt_succ_of_le (hm hn)⟩
  have h1 : ∀ᶠ f in 𝓝 (toCp o ho x), ∀ n ∈ hT.toFinset, h f n ∈ v n := by
    refine (eventually_all_finset _).2 fun n _ ↦ (hh n).continuousAt.eventually_mem ?_
    rw [hhx]
    exact hv n
  have h2 : ∀ᶠ f in 𝓝 (toCp o ho x), f.val o ∈ t₃ := by
    refine (heval o).continuousAt.eventually_mem ?_
    have : (toCp o ho x).val o = (x o).1.1 := by
      simp only [toCp, (x o).1.2.property.1, add_zero]
    rw [this]
    exact ht₃
  filter_upwards [h1, h2] with f hf₁ hf₂
  let a' : Seq o := extend o (h f) (hho f) l f
  let x' : X → (ℝ × Seq o) × ℕ := fun z ↦
    (if z = o then (f.val o, a') else (x z).1, if z ∈ S then (x z).2 else l)
  have hx' : x' ∈ S.pi t := by
    intro z hz
    by_cases hzo : z = o
    · subst hzo
      simp only [x', ite_eq_left hz, ite_true]
      refine ht₁₂ ⟨ht₃₄ ⟨hf₂, hVt (hvV fun n hn ↦ ?_)⟩, mem_of_mem_nhds ht₂⟩
      change (if n < l then h f n else _) ∈ v n
      rw [ite_eq_left (hl n (.inl hn))]
      exact hf₁ n (hT.mem_toFinset.2 hn)
    · simp only [x', ite_eq_left hz, ite_eq_right hzo]
      exact mem_of_mem_nhds (ht z)
  have hfx : toCp o ho x' = f := by
    refine Subtype.ext (funext fun z ↦ ?_)
    have h3 : (x' o).1 = (f.val o, a') := ite_eq_left rfl
    change (x' o).1.1 + (x' o).1.2.val (x' z).2 z = f.val z
    rw [h3]
    change f.val o + a'.val (x' z).2 z = f.val z
    by_cases hzo : z = o
    · rw [hzo, a'.property.1, add_zero]
    by_cases hz : z ∈ S
    · have h4 : (x' z).2 = (x z).2 := ite_eq_left hz
      have h5 : a'.val (x z).2 = h f (x z).2 := ite_eq_left (hl _ (.inr ⟨z, hz, rfl⟩))
      rw [h4, h5, hhz f hz hzo, add_sub_cancel]
    · have h4 : (x' z).2 = l := ite_eq_right hz
      have h5 : a'.val l = shift o f := (ite_eq_right (lt_irrefl l)).trans (ite_eq_left rfl)
      rw [h4, h5]
      exact add_sub_cancel _ _
  exact hfx ▸ htU hx'

end Map

private theorem not_metrizableSpace (K : Type) [TopologicalSpace K] [DiscreteTopology K]
    [Uncountable K] : ¬ MetrizableSpace (OnePoint K) := by
  intro h
  let := TopologicalSpace.metrizableSpaceMetric (OnePoint K)
  have : SecondCountableTopology (OnePoint K) := inferInstance
  have : SecondCountableTopology K :=
    (OnePoint.isOpenEmbedding_coe (X := K)).isEmbedding.secondCountableTopology
  exact not_countable (α := K) (TopologicalSpace.separableSpace_iff_countable.1 inferInstance)

private theorem not_statement (K : Type) [TopologicalSpace K] [DiscreteTopology K]
    [Uncountable K] : ¬ CompactCpOpenImageOfMetricProductImpliesMetrizable := by
  intro h
  have ho : ∀ z : OnePoint K, z ≠ OnePoint.infty → IsOpen {z} := by
    intro z hz
    obtain ⟨k, rfl⟩ := OnePoint.ne_infty_iff_exists.1 hz
    rw [← image_singleton]
    exact OnePoint.isOpenEmbedding_coe.isOpenMap _ (isOpen_discrete _)
  have : MetrizableSpace (Seq (OnePoint.infty : OnePoint K)) :=
    IsEmbedding.subtypeVal.metrizableSpace
  exact not_metrizableSpace K (h (OnePoint K) (OnePoint K)
    (fun _ ↦ (ℝ × Seq (OnePoint.infty : OnePoint K)) × ℕ) inferInstance inferInstance inferInstance
    (fun _ ↦ inferInstance) ⟨toCp _ ho, continuous_toCp _ ho, isOpenMap_toCp _ ho,
      surjective_toCp _ ho⟩)

/-- **TBE-OP-1881**, negative answer. -/
theorem op1881 : ¬ CompactCpOpenImageOfMetricProductImpliesMetrizable := by
  let : TopologicalSpace (Set ℕ) := ⊥
  have : DiscreteTopology (Set ℕ) := ⟨rfl⟩
  have : Uncountable (Set ℕ) := by
    refine ⟨fun h ↦ ?_⟩
    obtain ⟨f, hf⟩ := exists_surjective_nat (Set ℕ)
    exact Function.cantor_surjective f hf
  exact not_statement (Set ℕ)

end TopologyByExample.OpenProblems.Resolved.OnePointOpenImage

end
