/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.JournalFollowUps
import TopologyByExample.OpenProblems.Resolved.ClosedSwindle
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Arctan

/-!
# Compactness is not preserved by homeomorphisms of double function spaces

Let `X` be a convergent sequence and let `Y` be the disjoint sum of `X` and an infinite discrete
space. Then `C_p(C_p(X))` and `C_p(C_p(Y))` are homeomorphic, although `X` is compact and `Y` is
not. Here `C_p(X)` is the product of the real line and the space `c₀` of null sequences with the
topology of pointwise convergence, and `C_p(Y)` is the product of `C_p(X)` and the space of all real
sequences. The latter space has a closed copy in `c₀`: a real number `t` is represented by its
arctangent and the numbers `max 0 (1 - k / (1 + |t|))`, which vanish for large `k`, but converge to
`1` for every `k` if `|t|` tends to infinity. Hence each of the metrizable spaces `C_p(X)` and
`C_p(Y)` has a closed subspace which is the sum of infinitely many copies of the other one, and the
decomposition method applies.

By a theorem of T. Dobrowolski, S. P. Gul'ko and J. Mogilski (*Function spaces homeomorphic to the
countable product of ℓ₂^f*, Topology Appl. 34 (1990), 153–160) already `C_p(X)` and `C_p(Y)` are
homeomorphic; that theorem is not used here.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology Function Filter

namespace TopologyByExample.OpenProblems.Resolved.DoubleCompactness

open ClosedSwindle

/-- The functions on a set which tend to zero, with the topology of pointwise convergence. -/
private abbrev Null (I : Type) : Type := {x : I → ℝ // Tendsto x cofinite (𝓝 0)}

private theorem tendsto_zero_iff {I : Type} {x : I → ℝ} :
    Tendsto x cofinite (𝓝 0) ↔ ∀ ε > 0, {i | ε ≤ |x i|}.Finite := by
  rw [Metric.tendsto_nhds]
  refine forall₂_congr fun ε _ ↦ ?_
  rw [Filter.eventually_cofinite]
  simp only [Real.dist_eq, sub_zero, not_lt]

private theorem null_eval {I : Type} (i : I) : Continuous fun x : Null I ↦ x.val i :=
  (continuous_apply i).comp continuous_subtypeVal

private theorem null_mk {T I : Type} [TopologicalSpace T] {g : T → I → ℝ}
    (hg : ∀ i, Continuous fun t ↦ g t i) (h : ∀ t, Tendsto (g t) cofinite (𝓝 0)) :
    Continuous fun t ↦ (⟨g t, h t⟩ : Null I) :=
  Continuous.subtype_mk (continuous_pi hg) h

/-- The space of null sequences does not depend on the countable index set. -/
private def reindex {I J : Type} (q : I ≃ J) : Null I ≃ₜ Null J where
  toFun x := ⟨x.val ∘ q.symm, x.property.comp q.symm.injective.tendsto_cofinite⟩
  invFun x := ⟨x.val ∘ q, x.property.comp q.injective.tendsto_cofinite⟩
  left_inv x := Subtype.ext (funext fun i ↦ congrArg x.val (q.symm_apply_apply i))
  right_inv x := Subtype.ext (funext fun i ↦ congrArg x.val (q.apply_symm_apply i))
  continuous_toFun := null_mk (fun i ↦ null_eval (q.symm i)) _
  continuous_invFun := null_mk (fun i ↦ null_eval (q i)) _

/-- Two null sequences form one null sequence. -/
private def merge (I J : Type) : Null I × Null J ≃ₜ Null (I ⊕ J) where
  toFun p := ⟨Sum.elim p.1.val p.2.val, tendsto_zero_iff.2 fun ε hε ↦
    (((tendsto_zero_iff.1 p.1.property ε hε).image Sum.inl).union
      ((tendsto_zero_iff.1 p.2.property ε hε).image Sum.inr)).subset fun i hi ↦ by
        cases i with
        | inl i => exact .inl ⟨i, hi, rfl⟩
        | inr i => exact .inr ⟨i, hi, rfl⟩⟩
  invFun x := (⟨x.val ∘ Sum.inl, x.property.comp Sum.inl_injective.tendsto_cofinite⟩,
    ⟨x.val ∘ Sum.inr, x.property.comp Sum.inr_injective.tendsto_cofinite⟩)
  left_inv _ := rfl
  right_inv x := Subtype.ext (funext fun i ↦ by cases i <;> rfl)
  continuous_toFun := null_mk (fun i ↦ by
    cases i with
    | inl i => exact (null_eval i).comp continuous_fst
    | inr i => exact (null_eval i).comp continuous_snd) _
  continuous_invFun := (null_mk (fun i ↦ null_eval (Sum.inl i)) _).prodMk
    (null_mk (fun i ↦ null_eval (Sum.inr i)) _)

/-- The numbers which represent a real number `t`. -/
private noncomputable def code (t : ℝ) : ℕ → ℝ
  | 0 => Real.arctan t
  | k + 1 => max 0 (1 - k / (1 + |t|))

private theorem continuous_code (k : ℕ) : Continuous fun t ↦ code t k := by
  cases k with
  | zero => exact Real.continuous_arctan
  | succ k =>
    exact continuous_const.max (continuous_const.sub (continuous_const.div (by fun_prop)
      fun t ↦ by positivity))

private theorem abs_code_le (t : ℝ) (k : ℕ) : |code t k| ≤ 2 := by
  cases k with
  | zero =>
    have h1 := Real.arctan_lt_pi_div_two t
    have h2 := Real.neg_pi_div_two_lt_arctan t
    have h3 := Real.pi_le_four
    exact abs_le.2 ⟨by change -2 ≤ Real.arctan t; linarith, by change Real.arctan t ≤ 2; linarith⟩
  | succ k =>
    have h1 : 0 ≤ (k : ℝ) / (1 + |t|) := by positivity
    change |max 0 (1 - (k : ℝ) / (1 + |t|))| ≤ 2
    rw [abs_of_nonneg (le_max_left _ _)]
    exact max_le (by norm_num) (by linarith)

private theorem finite_code (t : ℝ) : {k | code t k ≠ 0}.Finite := by
  refine (finite_le_nat (⌈1 + |t|⌉₊ + 1)).subset fun k hk ↦ ?_
  by_contra hlt
  have hlt : ⌈1 + |t|⌉₊ + 1 < k := not_le.1 hlt
  obtain ⟨m, rfl⟩ : ∃ m, k = m + 1 := ⟨k - 1, by omega⟩
  have h1 : 1 + |t| ≤ m := (Nat.le_ceil _).trans (by exact_mod_cast (by omega : ⌈1 + |t|⌉₊ ≤ m))
  have h2 : 1 ≤ (m : ℝ) / (1 + |t|) := (one_le_div (by positivity)).2 h1
  exact hk (max_eq_left (by linarith))

/-- The closed copy of the space of all sequences. -/
private noncomputable def spread (x : ℕ → ℝ) (p : ℕ × ℕ) : ℝ := code (x p.1) p.2 / (p.1 + 1)

private theorem tendsto_spread (x : ℕ → ℝ) : Tendsto (spread x) cofinite (𝓝 0) := by
  refine tendsto_zero_iff.2 fun ε hε ↦ ?_
  refine ((finite_le_nat ⌈2 / ε⌉₊).biUnion fun n _ ↦
    (finite_code (x n)).image fun k ↦ (n, k)).subset ?_
  rintro ⟨n, k⟩ hp
  have hp : ε ≤ |code (x n) k / ((n : ℝ) + 1)| := hp
  have hn : (0 : ℝ) < n + 1 := by positivity
  rw [abs_div, abs_of_pos hn, le_div_iff₀ hn] at hp
  refine mem_biUnion (x := n) ?_ ⟨k, fun h0 ↦ ?_, rfl⟩
  · have h1 : ((n : ℝ) + 1) ≤ 2 / ε := by
      rw [le_div_iff₀ hε]
      linarith [abs_code_le (x n) k]
    have h2 : (n : ℝ) ≤ ⌈2 / ε⌉₊ := by linarith [Nat.le_ceil (2 / ε)]
    exact_mod_cast h2
  · rw [h0, abs_zero] at hp
    exact absurd hp (not_le.2 (by positivity))

private theorem isClosedEmbedding_spread :
    IsClosedEmbedding fun x : ℕ → ℝ ↦ (⟨spread x, tendsto_spread x⟩ : Null (ℕ × ℕ)) := by
  have hc : Continuous fun x : ℕ → ℝ ↦ (⟨spread x, tendsto_spread x⟩ : Null (ℕ × ℕ)) :=
    null_mk (fun p : ℕ × ℕ ↦
      ((continuous_code p.2).comp (continuous_apply p.1)).div_const _) _
  refine .of_continuous_injective_isClosedMap hc (fun x y h ↦ funext fun n ↦ ?_)
    (isProperMap_iff_ultrafilter.2 ⟨hc, fun u y hy ↦ ?_⟩).isClosedMap
  · have h1 : code (x n) 0 / ((n : ℝ) + 1) = code (y n) 0 / ((n : ℝ) + 1) :=
      congrFun (congrArg Subtype.val h) (n, 0)
    exact Real.arctan_injective ((div_left_inj₀ (by positivity)).1 h1)
  · have hlim (n : ℕ) : ∃ a : ℝ, Tendsto (fun x : ℕ → ℝ ↦ x n) u (𝓝 a) := by
      have hn : (0 : ℝ) < n + 1 := by positivity
      have h1 : ∃ k : ℕ, |y.val (n, k + 1)| < 1 / 2 / ((n : ℝ) + 1) := by
        by_contra! h
        have h2 := (tendsto_zero_iff.1 y.property (1 / 2 / ((n : ℝ) + 1)) (by positivity)).preimage
          (f := fun k : ℕ ↦ (n, k + 1)) (fun a _ b _ hab ↦ by simpa using hab)
        exact infinite_univ (h2.subset fun k _ ↦ h k)
      obtain ⟨k, hk⟩ := h1
      have h2 : Tendsto (fun x : ℕ → ℝ ↦ spread x (n, k + 1)) u (𝓝 (y.val (n, k + 1))) :=
        ((continuous_apply (n, k + 1)).comp continuous_subtypeVal).continuousAt.tendsto.comp hy
      have h3 : ∀ᶠ x in (u : Filter (ℕ → ℝ)), x n ∈ Icc (-(2 * k : ℝ)) (2 * k) := by
        filter_upwards [h2.eventually_lt_const ((le_abs_self _).trans_lt hk)] with x hx
        have hx : max 0 (1 - (k : ℝ) / (1 + |x n|)) / ((n : ℝ) + 1) < 1 / 2 / ((n : ℝ) + 1) := hx
        have h4 := (le_max_right _ _).trans_lt ((div_lt_div_iff_of_pos_right hn).1 hx)
        have h5 : 1 / 2 < (k : ℝ) / (1 + |x n|) := by linarith
        rw [lt_div_iff₀ (by positivity)] at h5
        exact abs_le.1 (by linarith)
      have h4 : Icc (-(2 * k : ℝ)) (2 * k) ∈ u.map fun x : ℕ → ℝ ↦ x n := h3
      obtain ⟨a, -, ha⟩ := isCompact_Icc.ultrafilter_le_nhds _ (le_principal_iff.2 h4)
      exact ⟨a, ha⟩
    choose a ha using hlim
    have h1 : (u : Filter (ℕ → ℝ)) ≤ 𝓝 a := tendsto_id'.1 (tendsto_pi_nhds.2 ha)
    exact ⟨a, tendsto_nhds_unique ((hc.tendsto a).mono_left h1) hy, h1⟩

private theorem tendsto_diff (f : CpSpace (OnePoint ℕ)) :
    Tendsto (fun n : ℕ ↦ f.val n - f.val OnePoint.infty) cofinite (𝓝 0) := by
  simpa only [sub_self] using
    ((OnePoint.continuous_iff_from_discrete f.val).1 f.property).sub_const (f.val OnePoint.infty)

private theorem continuous_join (p : ℝ × Null ℕ) :
    Continuous fun x : OnePoint ℕ ↦ x.elim p.1 fun n ↦ p.2.val n + p.1 := by
  refine (OnePoint.continuous_iff_from_discrete _).2 ?_
  have h := p.2.property.add_const p.1
  rw [zero_add] at h
  exact h

/-- Functions on a convergent sequence. -/
private noncomputable def cpSequence : CpSpace (OnePoint ℕ) ≃ₜ ℝ × Null ℕ where
  toFun f := (f.val OnePoint.infty, ⟨_, tendsto_diff f⟩)
  invFun p := ⟨_, continuous_join p⟩
  left_inv f := Subtype.ext (funext fun x ↦ by
    induction x using OnePoint.rec with
    | infty => rfl
    | coe n => exact sub_add_cancel _ _)
  right_inv p := Prod.ext rfl (Subtype.ext (funext fun n ↦ add_sub_cancel_right _ _))
  continuous_toFun := (continuous_eval _).prodMk
    (null_mk (fun n : ℕ ↦ (continuous_eval (n : OnePoint ℕ)).sub (continuous_eval _)) tendsto_diff)
  continuous_invFun := continuous_mk (fun x ↦ by
    induction x using OnePoint.rec with
    | infty => exact continuous_fst
    | coe n => exact ((null_eval n).comp continuous_snd).add continuous_fst) continuous_join

/-- Functions on the sum of a space and a discrete space. -/
private def cpSum (X : Type) [TopologicalSpace X] : CpSpace (X ⊕ ℕ) ≃ₜ CpSpace X × (ℕ → ℝ) where
  toFun f := (⟨f.val ∘ Sum.inl, f.property.comp continuous_inl⟩, f.val ∘ Sum.inr)
  invFun p := ⟨Sum.elim p.1.val p.2, p.1.property.sumElim continuous_of_discreteTopology⟩
  left_inv f := Subtype.ext (funext fun i ↦ by cases i <;> rfl)
  right_inv _ := rfl
  continuous_toFun := (continuous_mk (fun i ↦ continuous_eval (Sum.inl i)) _).prodMk
    (continuous_pi fun i ↦ continuous_eval (Sum.inr i))
  continuous_invFun := continuous_mk (fun i ↦ by
    cases i with
    | inl i => exact (continuous_eval i).comp continuous_fst
    | inr i => exact (continuous_apply i).comp continuous_snd) _

private theorem metrizableSpace_cp (X : Type) [TopologicalSpace X] [Countable X] :
    TopologicalSpace.MetrizableSpace (CpSpace X) :=
  (IsEmbedding.subtypeVal : IsEmbedding (Subtype.val : CpSpace X → X → ℝ)).metrizableSpace

/-- Puts a natural number in front of a sequence. -/
private theorem exists_front : ∃ f : ℕ × (ℕ → ℝ) → (ℕ → ℝ), IsClosedEmbedding f := by
  let h : ℝ × (ℕ → ℝ) ≃ₜ (ℕ → ℝ) :=
    { toFun := fun p n ↦ Nat.casesOn n p.1 p.2
      invFun := fun g ↦ (g 0, fun n ↦ g (n + 1))
      left_inv := fun _ ↦ rfl
      right_inv := fun g ↦ funext fun n ↦ by cases n <;> rfl
      continuous_toFun := continuous_pi fun n ↦ by
        cases n with
        | zero => exact continuous_fst
        | succ n => exact (continuous_apply n).comp continuous_snd
      continuous_invFun :=
        (continuous_apply 0).prodMk (continuous_pi fun n ↦ continuous_apply (n + 1)) }
  exact ⟨_, h.isClosedEmbedding.comp (Nat.isClosedEmbedding_coe_real.prodMap .id)⟩

private theorem exists_first :
    ∃ f : ℕ × CpSpace (OnePoint ℕ ⊕ ℕ) → CpSpace (OnePoint ℕ), IsClosedEmbedding f := by
  obtain ⟨f, hf⟩ := exists_front
  let q : ℕ ⊕ ℕ × ℕ ≃ ℕ := Denumerable.eqv _
  let m : Null ℕ × Null (ℕ × ℕ) ≃ₜ Null ℕ := (merge _ _).trans (reindex q)
  let a : ℕ × CpSpace (OnePoint ℕ ⊕ ℕ) ≃ₜ CpSpace (OnePoint ℕ) × (ℕ × (ℕ → ℝ)) :=
    ((Homeomorph.refl ℕ).prodCongr ((cpSum _).trans (Homeomorph.prodComm _ _))).trans
      ((Homeomorph.prodAssoc _ _ _).symm.trans (Homeomorph.prodComm _ _))
  let b : CpSpace (OnePoint ℕ) × Null (ℕ × ℕ) ≃ₜ CpSpace (OnePoint ℕ) :=
    (cpSequence.prodCongr (.refl _)).trans ((Homeomorph.prodAssoc _ _ _).trans
      (((Homeomorph.refl ℝ).prodCongr m).trans cpSequence.symm))
  exact ⟨_, b.isClosedEmbedding.comp ((IsClosedEmbedding.id.prodMap
    (isClosedEmbedding_spread.comp hf)).comp a.isClosedEmbedding)⟩

private theorem exists_second :
    ∃ f : ℕ × CpSpace (OnePoint ℕ) → CpSpace (OnePoint ℕ ⊕ ℕ), IsClosedEmbedding f := by
  obtain ⟨f, hf⟩ := exists_front
  have h0 : IsClosedEmbedding fun n : ℕ ↦ (n, (0 : ℕ → ℝ)) :=
    LeftInverse.isClosedEmbedding (f := Prod.fst) (fun _ ↦ rfl) continuous_fst (by fun_prop)
  exact ⟨_, (cpSum _).symm.isClosedEmbedding.comp ((IsClosedEmbedding.id.prodMap
    (hf.comp h0)).comp (Homeomorph.prodComm _ _).isClosedEmbedding)⟩

/-- **TBE-OP-11256**, negative answer. -/
theorem op11256 : ¬ JournalFollowUps.DoubleCpHomeoPreservesCompactness := by
  intro h
  have : Countable (OnePoint ℕ) := inferInstanceAs (Countable (Option ℕ))
  have := metrizableSpace_cp (OnePoint ℕ)
  have := metrizableSpace_cp (OnePoint ℕ ⊕ ℕ)
  obtain ⟨f, hf⟩ := exists_first
  obtain ⟨g, hg⟩ := exists_second
  have hc : CompactSpace (OnePoint ℕ ⊕ ℕ) :=
    h (OnePoint ℕ) (OnePoint ℕ ⊕ ℕ) ⟨⟩ ⟨⟩ inferInstance (ClosedSwindle.nonempty_homeomorph hf hg)
  have : CompactSpace ℕ := (IsClosedEmbedding.inr (X := OnePoint ℕ) (Y := ℕ)).compactSpace
  exact not_compactSpace_iff.2 inferInstance this

end TopologyByExample.OpenProblems.Resolved.DoubleCompactness
