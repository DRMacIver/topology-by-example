/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.DefinitionsExt
import TopologyByExample.OpenProblems.Resolved.GenericBranches
import TopologyByExample.OpenProblems.Resolved.GulkoCorson
import Mathlib.Analysis.SpecificLimits.Basic

/-!
# Compact spaces separated by countably many maps to Gul'ko compact spaces

Let `K` be a compact Hausdorff space and let `h i`, `i < ω`, be continuous maps of `K` to Gul'ko
compact spaces `Y i` which separate the points of `K`. We show that `K` is Gul'ko compact. So the
class of Gul'ko compact spaces is closed under countable products and closed subspaces.

We call a space a source if it is homeomorphic to a closed subset of a product `C × M`, where `C` is
compact and `M` is separable and metrizable. Closed subspaces and countable products of sources are
sources. The continuous functions on `Y i` are parametrized by a source. The rational polynomials in
finitely many functions `g ∘ h i` are parametrized by the product of a countable discrete space and
countably many sources, and by the theorem of Stone and Weierstrass they are uniformly dense. So
each continuous function on `K` is the limit of a sequence of such polynomials whose differences
are bounded by the powers of `1 / 2`, and the set of all these sequences is a source.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.GulkoProducts

open GenericBranches

/-- A space homeomorphic to a closed subset of the product of a compact and a separable metrizable
space. -/
private def Source (Z : Type) [TopologicalSpace Z] : Prop :=
  ∃ (C M : Type) (_ : TopologicalSpace C) (_ : TopologicalSpace M) (i : Z → C × M),
    CompactSpace C ∧ T2Space C ∧ SeparableSpace M ∧ MetrizableSpace M ∧ IsClosedEmbedding i

private theorem Source.of_isClosedEmbedding {Z Z' : Type} [TopologicalSpace Z]
    [TopologicalSpace Z'] (h : Source Z) {j : Z' → Z} (hj : IsClosedEmbedding j) : Source Z' := by
  obtain ⟨C, M, _, _, i, h1, h2, h3, h4, hi⟩ := h
  exact ⟨C, M, _, _, i ∘ j, h1, h2, h3, h4, hi.comp hj⟩

private theorem Source.discrete_prod {Z D : Type} [TopologicalSpace Z] [TopologicalSpace D]
    [DiscreteTopology D] [Countable D] (h : Source Z) : Source (D × Z) := by
  obtain ⟨C, M, _, _, i, h1, h2, h3, h4, hi⟩ := h
  let e : D × (C × M) ≃ₜ C × (D × M) :=
    { toFun := fun p ↦ (p.2.1, (p.1, p.2.2))
      invFun := fun p ↦ (p.2.1, (p.1, p.2.2))
      left_inv := fun _ ↦ rfl
      right_inv := fun _ ↦ rfl
      continuous_toFun := by fun_prop
      continuous_invFun := by fun_prop }
  exact ⟨C, D × M, _, _, e ∘ Prod.map id i, h1, h2, inferInstance, inferInstance,
    e.isClosedEmbedding.comp (IsClosedEmbedding.id.prodMap hi)⟩

private theorem Source.pi {Z : ℕ → Type} [∀ n, TopologicalSpace (Z n)] (h : ∀ n, Source (Z n)) :
    Source (∀ n, Z n) := by
  choose C M tC tM i h1 h2 h3 h4 hi using h
  let e : (∀ n, C n × M n) ≃ₜ (∀ n, C n) × (∀ n, M n) :=
    { toFun := fun p ↦ (fun n ↦ (p n).1, fun n ↦ (p n).2)
      invFun := fun p n ↦ (p.1 n, p.2 n)
      left_inv := fun _ ↦ rfl
      right_inv := fun _ ↦ rfl
      continuous_toFun := by fun_prop
      continuous_invFun := by fun_prop }
  have : ∀ n, SecondCountableTopology (M n) := fun n ↦ by
    let := metrizableSpaceMetric (M n)
    exact UniformSpace.secondCountable_of_separable (M n)
  have hp : IsClosedEmbedding (Pi.map i) := by
    refine ⟨IsEmbedding.piMap fun n ↦ (hi n).isEmbedding, ?_⟩
    rw [range_piMap]
    exact isClosed_set_pi fun n _ ↦ (hi n).isClosed_range
  exact ⟨∀ n, C n, ∀ n, M n, _, _, e ∘ Pi.map i, inferInstance, inferInstance, inferInstance,
    inferInstance, e.isClosedEmbedding.comp hp⟩

variable {K : Type} [TopologicalSpace K]

/-- A continuous image of a source is a Lindelöf `Σ`-space. -/
private theorem Source.isLindelofSigmaSpace {Z : Type} [TopologicalSpace Z] (h : Source Z)
    {f : Z → CpSpace K} (hf : Continuous f) (hsurj : Function.Surjective f) :
    IsLindelofSigmaSpace (CpSpace K) := by
  obtain ⟨C, M, _, _, i, h1, h2, h3, h4, hi⟩ := h
  let e := hi.isEmbedding.toHomeomorph
  exact ⟨GulkoCorson.t35Space_cpSpace K, C, M, _, _, range i, f ∘ e.symm, h1, h2, h3, h4,
    hi.isClosed_range, hf.comp e.symm.continuous, hsurj.comp e.symm.surjective⟩

private theorem continuous_eval (x : K) : Continuous fun g : CpSpace K ↦ g.val x :=
  (continuous_apply x).comp continuous_subtypeVal

private theorem continuous_cp {Z : Type} [TopologicalSpace Z] {f : Z → CpSpace K}
    (hf : ∀ x, Continuous fun z ↦ (f z).val x) : Continuous f :=
  Continuous.subtype_mk (continuous_pi hf) _

/-- If the functions parametrized by a source are uniformly dense, all continuous functions are
parametrized by a source. -/
private theorem isLindelofSigmaSpace_of_dense {W : Type} [TopologicalSpace W] (hW : Source W)
    {ψ : W → CpSpace K} (hψ : Continuous ψ)
    (hd : ∀ h : CpSpace K, ∀ ε > 0, ∃ w, ∀ x, |h.val x - (ψ w).val x| < ε) :
    IsLindelofSigmaSpace (CpSpace K) := by
  let S : Set (ℕ → W) :=
    {s | ∀ n x, dist ((ψ (s n)).val x) ((ψ (s (n + 1))).val x) ≤ (2 : ℝ) / 2 / 2 ^ n}
  have hev (n x) : Continuous fun s : ℕ → W ↦ (ψ (s n)).val x :=
    (continuous_eval x).comp (hψ.comp (continuous_apply n))
  have hS : IsClosed S := by
    simp only [S, ofPred_forall]
    exact isClosed_iInter fun n ↦ isClosed_iInter fun x ↦
      isClosed_le ((hev n x).dist (hev (n + 1) x)) continuous_const
  choose l hl using fun (s : S) (x : K) ↦
    cauchySeq_tendsto_of_complete (cauchySeq_of_le_geometric_two fun n ↦ s.property n x)
  have hdist (n) (s : S) (x) : dist ((ψ (s.val n)).val x) (l s x) ≤ 2 / 2 ^ n :=
    dist_le_of_le_geometric_two_of_tendsto (fun n ↦ s.property n x) (hl s x) n
  have h0 : Tendsto (fun n : ℕ ↦ (2 : ℝ) / 2 ^ n) atTop (𝓝 0) := by
    have := (tendsto_pow_atTop_nhds_zero_of_lt_one (r := (1 : ℝ) / 2) (by norm_num)
      (by norm_num)).const_mul 2
    simpa [div_eq_mul_inv] using this
  have hunif {Z : Type} (F : ℕ → Z → ℝ) (f : Z → ℝ) (hF : ∀ n z, dist (F n z) (f z) ≤ 2 / 2 ^ n) :
      TendstoUniformly F f atTop := by
    rw [Metric.tendstoUniformly_iff]
    intro ε hε
    filter_upwards [h0.eventually_lt_const hε] with n hn z
    rw [dist_comm]
    exact (hF n z).trans_lt hn
  have hlc (s) : Continuous (l s) :=
    (hunif _ _ fun n x ↦ hdist n s x).continuous
      (Frequently.of_forall fun n ↦ (ψ (s.val n)).property)
  refine ((Source.pi fun _ ↦ hW).of_isClosedEmbedding hS.isClosedEmbedding_subtypeVal
    |>.isLindelofSigmaSpace (f := fun s ↦ ⟨l s, hlc s⟩) (continuous_cp fun x ↦ ?_) fun h ↦ ?_)
  · exact (hunif _ (fun s ↦ l s x) fun n s ↦ hdist n s x).continuous
      (Frequently.of_forall fun n ↦ (hev n x).comp continuous_subtypeVal)
  · choose w hw using fun n : ℕ ↦ hd h (1 / 2 / 2 ^ n) (by positivity)
    have hwS : w ∈ S := by
      intro n x
      have h1 := hw n x
      have h2 := hw (n + 1) x
      have h3 : (1 : ℝ) / 2 / 2 ^ (n + 1) ≤ 1 / 2 / 2 ^ n := by
        gcongr <;> norm_num
      have h4 := abs_sub_le ((ψ (w n)).val x) (h.val x) ((ψ (w (n + 1))).val x)
      rw [abs_sub_comm ((ψ (w n)).val x) (h.val x)] at h4
      rw [Real.dist_eq]
      have h5 : (2 : ℝ) / 2 / 2 ^ n = 1 / 2 / 2 ^ n + 1 / 2 / 2 ^ n := by ring
      rw [h5]
      linarith
    refine ⟨⟨w, hwS⟩, Subtype.ext (funext fun x ↦ tendsto_nhds_unique (hl ⟨w, hwS⟩ x) ?_)⟩
    rw [tendsto_iff_dist_tendsto_zero]
    refine squeeze_zero (fun _ ↦ dist_nonneg) (fun n ↦ ?_) h0
    rw [dist_comm, Real.dist_eq]
    refine (hw n x).le.trans ?_
    gcongr
    norm_num

/-- A compact Hausdorff space whose points are separated by countably many continuous maps to Gul'ko
compact spaces is Gul'ko compact. -/
theorem isGulkoCompact_of_separating [CompactSpace K] [T2Space K] {Y : ℕ → Type}
    [∀ i, TopologicalSpace (Y i)] (hY : ∀ i, IsGulkoCompact (Y i)) (h : ∀ i, K → Y i)
    (hh : ∀ i, Continuous (h i)) (hsep : ∀ x y, (∀ i, h i x = h i y) → x = y) :
    IsGulkoCompact K := by
  classical
  refine ⟨inferInstance, inferInstance, ?_⟩
  choose hYc hY2 _ C M tC tM F f hC hC2 hs hm hF hf hsurj using hY
  let i (v : ℕ) : ℕ := (Nat.unpair v).1
  let D := MvPolynomial ℕ ℚ
  let : TopologicalSpace D := ⊥
  have : DiscreteTopology D := ⟨rfl⟩
  have : Countable D := countable_mvPolynomial
  let G₀ (j : ℕ) (q : F j) : C(K, ℝ) := ⟨fun x ↦ (f j q).val (h j x), (f j q).property.comp (hh j)⟩
  let G (v : ℕ) (q : F (i v)) : C(K, ℝ) := G₀ (i v) q
  have hG₀ : ∀ j j' (_ : j = j') (q : F j), ∃ q' : F j', G₀ j' q' = G₀ j q := by
    rintro j _ rfl q
    exact ⟨q, rfl⟩
  have hG (v : ℕ) (x : K) : Continuous fun q ↦ G v q x :=
    (continuous_eval (h (i v) x)).comp (hf (i v))
  let ψ (w : D × ∀ v, F (i v)) : CpSpace K :=
    ⟨fun x ↦ MvPolynomial.aeval (fun v ↦ G v (w.2 v)) w.1 x, ContinuousMap.continuous _⟩
  have hW : Source (D × ∀ v, F (i v)) := by
    refine Source.discrete_prod (Source.pi fun v ↦ ?_)
    exact ⟨C (i v), M (i v), _, _, Subtype.val, hC _, hC2 _, hs _, hm _,
      (hF _).isClosedEmbedding_subtypeVal⟩
  refine isLindelofSigmaSpace_of_dense hW (ψ := ψ) (continuous_cp fun x ↦ ?_) fun g ε hε ↦ ?_
  · rw [continuous_prod_of_discrete_left]
    intro p
    have h1 (w : ∀ v, F (i v)) : MvPolynomial.aeval (fun v ↦ G v (w v)) p x =
        MvPolynomial.aeval (fun v ↦ G v (w v) x) p := by
      change (ContinuousMap.evalAlgHom ℚ ℝ x) (MvPolynomial.aeval _ p) = _
      rw [← AlgHom.comp_apply, MvPolynomial.comp_aeval]
      rfl
    change Continuous fun w : ∀ v, F (i v) ↦ MvPolynomial.aeval (fun v ↦ G v (w v)) p x
    simp only [h1]
    exact (continuous_aeval p).comp (continuous_pi fun v ↦ (hG v x).comp (continuous_apply v))
  -- density, by the theorem of Stone and Weierstrass
  let 𝒢 : Set C(K, ℝ) := {u | ∃ v q, G v q = u}
  have h1 : (⟨g.val, g.property⟩ : C(K, ℝ)) ∈
      closure ((MvPolynomial.aeval (R := ℚ) (Subtype.val : 𝒢 → C(K, ℝ))).range : Set C(K, ℝ)) := by
    rw [closure_subalgebra_eq_univ _ fun x y hxy ↦ ?_]
    · exact mem_univ _
    have h2 : ∃ i, h i x ≠ h i y := by
      by_contra! h2
      exact hxy (hsep x y h2)
    obtain ⟨j, hj⟩ := h2
    obtain ⟨u, hu0, hu1, -⟩ := exists_continuous_zero_one_of_isClosed
      (isClosed_singleton (x := h j x)) (isClosed_singleton (x := h j y))
      (disjoint_singleton.2 hj)
    obtain ⟨q, hq⟩ := hsurj j ⟨u, u.continuous⟩
    have hu' : G₀ j q ∈ 𝒢 := ⟨Nat.pair j 0, hG₀ j (i (Nat.pair j 0)) (by simp [i]) q⟩
    refine ⟨G₀ j q, ⟨MvPolynomial.X ⟨G₀ j q, hu'⟩, by simp⟩, ?_⟩
    change (f j q).val (h j x) ≠ (f j q).val (h j y)
    rw [hq]
    change u (h j x) ≠ u (h j y)
    rw [hu0 (mem_singleton _), hu1 (mem_singleton _)]
    simp
  obtain ⟨_, ⟨P, rfl⟩, hP⟩ := Metric.mem_closure_iff.1 h1 ε hε
  -- rename the variables
  choose V Q hVQ using fun u : 𝒢 ↦ u.property
  obtain ⟨k, hk⟩ := exists_injective_nat P.vars
  let r (u : 𝒢) : ℕ := if hu : u ∈ P.vars then Nat.pair (i (V u)) (k ⟨u, hu⟩) else 0
  have hr (u u' : 𝒢) (hu : u ∈ P.vars) (hu' : u' ∈ P.vars) (h : r u = r u') : u = u' := by
    simp only [r, dite_eq_left hu, dite_eq_left hu'] at h
    exact congrArg Subtype.val (hk (Nat.pair_eq_pair.1 h).2)
  have hq (v : ℕ) : ∃ q : F (i v), ∀ u ∈ P.vars, r u = v → G v q = u.val := by
    by_cases H : ∃ u ∈ P.vars, r u = v
    · obtain ⟨u, hu, huv⟩ := H
      have h2 : i (V u) = i v := by
        rw [← huv]
        simp [r, dite_eq_left hu, i]
      obtain ⟨q, hq⟩ := hG₀ _ _ h2 (Q u)
      refine ⟨q, fun u' hu' huv' ↦ ?_⟩
      rw [hr u' u hu' hu (huv'.trans huv.symm)]
      exact hq.trans (hVQ u)
    · obtain ⟨q, -⟩ := hsurj (i v) ⟨fun _ ↦ 0, continuous_const⟩
      exact ⟨q, fun u hu huv ↦ (H ⟨u, hu, huv⟩).elim⟩
  choose q hq using hq
  refine ⟨(MvPolynomial.rename r P, q), fun x ↦ ?_⟩
  have h2 : MvPolynomial.aeval (fun v ↦ G v (q v)) (MvPolynomial.rename r P) =
      MvPolynomial.aeval (Subtype.val : 𝒢 → C(K, ℝ)) P := by
    rw [MvPolynomial.aeval_rename]
    exact MvPolynomial.eval₂Hom_congr' rfl (fun u hu _ ↦ hq _ u hu rfl) rfl
  change |g.val x - MvPolynomial.aeval (fun v ↦ G v (q v)) (MvPolynomial.rename r P) x| < ε
  rw [h2]
  have h3 := (ContinuousMap.dist_apply_le_dist x).trans_lt hP
  rwa [Real.dist_eq] at h3

end TopologyByExample.OpenProblems.Resolved.GulkoProducts
