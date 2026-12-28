/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Consolidated.LefschetzPart02
import Mathlib.Order.Filter.SmallSets

/-!
# Weighted relations on fixed-point germs

A test at a point is an arbitrary rational function of the germ of
a self-map there, vanishing on all germs that move the point. If a
finite weighted sum of self-maps vanishes against every test, then
the same weighted sum of Lefschetz numbers is zero. Use one controlled
chain approximation for the whole sum.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Filter Topology Metric

namespace TopologyByExample.Lefschetz

variable {X : Type*} [TopologicalSpace X]

/-- Tests on germs of maps fixing a point, extended by zero to all other maps. -/
def Test (x : X) :=
  {t : C(X, X) → ℚ // (∀ f, f x ≠ x → t f = 0) ∧
    ∀ f g : C(X, X), f =ᶠ[𝓝 x] g → t f = t g}

/-- The values of all tests on a self-map. -/
def tests (f : C(X, X)) (x : X) (t : Test x) : ℚ := t.val f

theorem tests_zero {f : C(X, X)} {x : X} (h : f x ≠ x) : tests f x = 0 :=
  funext fun t ↦ t.property.1 f h

theorem tests_eq {f g : C(X, X)} {x : X} (h : f =ᶠ[𝓝 x] g) : tests f x = tests g x :=
  funext fun t ↦ t.property.2 f g h

variable (w : C(X, X) →₀ ℚ)

private def delta (n : ℕ) : Ch X n →ₗ[ℚ] Ch X n :=
  ∑ f ∈ w.support, w f • concreteMapChain ℚ f n

private theorem delta_boundary (n : ℕ) (c : Ch X (n + 1)) :
    bd X n (delta w (n + 1) c) = delta w n (bd X n c) := by
  have he (a : C(X, X)) :
      bd X n (concreteMapChain ℚ a (n + 1) c) = concreteMapChain ℚ a n (bd X n c) :=
    LinearMap.congr_fun (concreteBoundary_comp_mapChain ℚ a n) c
  simp only [delta, LinearMap.sum_apply, LinearMap.smul_apply, map_sum, map_smul, he]

private theorem uniform_germs [T2Space X] (x : X) :
    ∃ U : Set X, IsOpen U ∧ x ∈ U ∧
      (∀ f ∈ w.support, f x ≠ x → ∀ y ∈ U, f y ∉ U) ∧
      ∀ f ∈ w.support, ∀ g ∈ w.support, f =ᶠ[𝓝 x] g → EqOn f g U := by
  have h₁ : ∀ᶠ U in (𝓝 x).smallSets,
      ∀ f ∈ w.support, f x ≠ x → ∀ y ∈ U, f y ∉ U := by
    refine (eventually_all_finset _).mpr fun f _ ↦ eventually_smallSets.mpr ?_
    by_cases h : f x = x
    · exact ⟨univ, univ_mem, fun _ _ hn ↦ (hn h).elim⟩
    obtain ⟨A, B, ha, hb, hfa, hxb, hd⟩ := t2_separation h
    exact ⟨f ⁻¹' A ∩ B, inter_mem (f.continuous.continuousAt (ha.mem_nhds hfa))
      (hb.mem_nhds hxb), fun _ hu _ _ hy hz ↦ disjoint_left.mp hd (hu hy).1 (hu hz).2⟩
  have h₂ : ∀ᶠ U in (𝓝 x).smallSets,
      ∀ f ∈ w.support, ∀ g ∈ w.support, f =ᶠ[𝓝 x] g → EqOn f g U := by
    refine (eventually_all_finset _).mpr fun f _ ↦ (eventually_all_finset _).mpr
      fun g _ ↦ eventually_smallSets.mpr ?_
    by_cases h : f =ᶠ[𝓝 x] g
    · exact ⟨{y | f y = g y}, h, fun _ hu _ _ hy ↦ hu hy⟩
    exact ⟨univ, univ_mem, fun _ _ he ↦ (h he).elim⟩
  obtain ⟨V, hv, h⟩ := eventually_smallSets.mp (h₁.and h₂)
  obtain ⟨U, hu, ho, hx⟩ := mem_nhds_iff.mp hv
  exact ⟨U, ho, hx, h U hu⟩

private theorem misses_delta [T2Space X] (hs : Finsupp.linearCombination ℚ tests w = 0)
    (x : X) :
    ∃ U : Set X, IsOpen U ∧ x ∈ U ∧ ∀ n (s : Simplex X n), range s ⊆ U →
      ∀ t ∈ (delta w n (vec s)).support, Disjoint U (range t) := by
  classical
  obtain ⟨U, ho, hx, hm, he⟩ := uniform_germs w x
  refine ⟨U, ho, hx, fun n s hr t ht ↦ ?_⟩
  by_contra hd
  let P (a : C(X, X)) := ∃ f ∈ w.support, a =ᶠ[𝓝 x] f ∧ f x = x ∧ f.comp s = t
  let T : Test x := ⟨fun a ↦ if P a then 1 else 0, by
    constructor
    · intro a ha
      apply ite_eq_right
      rintro ⟨f, -, h, hf, -⟩
      exact ha (h.self_of_nhds.trans hf)
    · intro a b h
      have hp : P a ↔ P b := by
        constructor
        · rintro ⟨f, hf, h', h₁, h₂⟩
          exact ⟨f, hf, h.symm.trans h', h₁, h₂⟩
        · rintro ⟨f, hf, h', h₁, h₂⟩
          exact ⟨f, hf, h.trans h', h₁, h₂⟩
      simp only [hp]⟩
  have hT (f : C(X, X)) (hf : f ∈ w.support) : tests f x T = concreteMapChain ℚ f n (vec s) t := by
    have hp : P f ↔ f.comp s = t := by
      constructor
      · rintro ⟨g, hg, h, -, rfl⟩
        exact ContinuousMap.ext fun z ↦ he f hf g hg h (hr (mem_range_self z))
      · rintro rfl
        refine ⟨f, hf, EventuallyEq.rfl, ?_, rfl⟩
        by_contra h
        apply hd
        apply disjoint_right.mpr
        rintro _ ⟨z, rfl⟩
        exact hm f hf h _ (hr (mem_range_self z))
    change (if P f then 1 else 0 : ℚ) = _
    simp only [hp, vec, concreteMapChain_single, Finsupp.single_apply]
  apply Finsupp.mem_support_iff.mp ht
  have h := congrFun (congrFun hs x) T
  simp only [Finsupp.linearCombination_apply, Finsupp.sum, Finset.sum_apply,
    Pi.smul_apply, Pi.zero_apply] at h
  simp only [delta, LinearMap.sum_apply, LinearMap.smul_apply, Finsupp.finsetSum_apply,
    Finsupp.smul_apply]
  exact (Finset.sum_congr rfl fun f hf ↦ congrArg (w f • ·) (hT f hf).symm).trans h

private def difference (n : ℕ) : Module.End ℚ (SingularHomology ℚ X n) :=
  ∑ f ∈ w.support, w f • (singularHomologyMap ℚ f n).hom

private theorem delta_proj (A : Retraction X) (n : ℕ) (c : Ch X n) (hc : ClosedChain c)
    (a : Ch X n) (v : Ch X (n + 1)) (hv : bd X n v = a - c) :
    A.proj n (delta w n a) = difference w n (A.proj n c) := by
  have he := A.proj_bd n (delta w (n + 1) v)
  rw [delta_boundary, hv, map_sub, map_sub, sub_eq_zero] at he
  rw [he]
  simp only [delta, difference, LinearMap.sum_apply, LinearMap.smul_apply, map_sum, map_smul,
    A.naturality _ _ _ hc]

private theorem metric_weighted {Y : Type*} [MetricSpace Y] [CompactSpace Y] [Nonempty Y]
    (w : C(Y, Y) →₀ ℚ) (hs : Finsupp.linearCombination ℚ tests w = 0)
    (lc : LocallyContractibleSpace Y) {d : ℕ} (hd : CoveringDimLe Y d) :
    Finsupp.linearCombination ℚ number w = 0 := by
  choose U ho hx hu using misses_delta w hs
  obtain ⟨ε, he, hU⟩ := lebesgue_number_lemma_of_metric isCompact_univ ho
    (fun x _ ↦ mem_iUnion.mpr ⟨x, hx x⟩)
  obtain ⟨m, P, r, δ, hδ, hε, hp, _, hi⟩ :=
    choose_scheme lc (.id Y) hd (Nat.le_succ d) he
  let T (n : ℕ) := (delta w n).comp (Control.truncate P (d + 1) n)
  have hfin := finite_homology lc hd
  have hv (n : ℕ) (hn : d + 2 < n) := (hfin n).2 (by omega)
  trans ∑ n ∈ Finset.range (d + 3), (-1 : ℚ) ^ n *
      LinearMap.trace ℚ (SingularHomology ℚ Y n) (difference w n)
  · simp only [Finsupp.linearCombination_apply, Finsupp.sum, number_eq_sum _ _ hv,
      difference, map_sum, map_smul, smul_eq_mul, Finset.mul_sum]
    rw [Finset.sum_comm]
    exact Finset.sum_congr rfl fun n _ ↦ Finset.sum_congr rfl fun a _ ↦ mul_left_comm _ _ _
  refine chain_obstruction hδ T (difference w) ?_ ?_ ?_ ?_ ?_
    (fun n ↦ (hfin n).1) (fun n ↦ (hfin n).2)
  · intro n
    apply FiniteOutput.post
    unfold Control.truncate
    split
    · exact P.finite_approx n
    · exact ⟨∅, fun _ ↦ by simp only [LinearMap.zero_apply, Finsupp.support_zero,
        Finset.empty_subset]⟩
  · intro n hn
    simp only [T, Control.truncate, ite_eq_right (show ¬ n ≤ d + 1 by omega),
      LinearMap.comp_zero]
  · intro n s hr
    dsimp only [T, LinearMap.comp_apply]
    rw [delta_boundary, hp.chain n s hr]
  · rintro n s ⟨x, hr⟩ t ht
    obtain ⟨i, hui⟩ := hU x (mem_univ _)
    have hsU := hr.trans ((ball_subset_ball (show δ ≤ ε by linarith [hp.pos (d + 1)])).trans hui)
    obtain ⟨v, hv', ht'⟩ := mem_image_support (delta w n) ht
    rw [Control.truncate] at hv'
    split at hv'
    · rename_i hn
      have hr' : range v ⊆ U i := (hp.supported n hn s x hr v hv').trans
        ((ball_subset_ball (show r n ≤ ε by linarith [hp.mono hn])).trans hui)
      exact (hu i n v hr' t ht').mono_left hsU
    · simp only [LinearMap.zero_apply, Finsupp.support_zero, Finset.notMem_empty] at hv'
  · intro A n hn k z hs'
    have hc := (A.closed_rep n z).subdivide k
    obtain ⟨v, hw⟩ := hp.comparison hi n (by omega) _ hc hs'
    rw [concreteMapChain_id, LinearMap.id_apply] at hw
    dsimp only [T, LinearMap.comp_apply]
    rw [Control.truncate, ite_eq_left (show n ≤ d + 1 by omega),
      delta_proj w A n _ hc _ v hw, A.proj_subdivide (A.closed_rep n z), A.proj_rep]

/-- Every finite rational relation among the tests holds for the Lefschetz numbers. -/
theorem number_of_test_relation [CompactSpace X] [CWComplexSpace X] [Nonempty X]
    (hs : Finsupp.linearCombination ℚ tests w = 0) :
    Finsupp.linearCombination ℚ number w = 0 := by
  have := CWComplexes.cw_compact_metrizable (X := X)
  let := TopologicalSpace.metrizableSpaceMetric X
  obtain ⟨d, hd⟩ := (CWComplexes.cw_compact_finiteDimensional (X := X)).out
  exact metric_weighted w hs (cw_locallyContractibleSpace X) hd

end TopologyByExample.Lefschetz
