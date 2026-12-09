/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import Mathlib.Analysis.Normed.Module.WeakDual
import Mathlib.Analysis.Normed.Module.HahnBanach
import Mathlib.Analysis.Normed.Group.Quotient
import Mathlib.Topology.Algebra.Module.ContinuousLinearMap.Quotient
import TopologyByExample.Theorems.CountableChainCondition
import TopologyByExample.Theorems.CccSigmaLocallyFiniteBase
import TopologyByExample.Theorems.MetricSigmaBasis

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
