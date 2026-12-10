/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.TkachukCpOpenProblems

/-!
# An abstract refinement criterion for `σ`-metacompactness of subspaces of `C_p(K)`

Let `K` be a topological space, `ι` an index type, `Q` a countable type, `a c : ι → K` two families
of points and `σ : Finset ι → Q → K → ℝ` a family of "model" functions. Suppose that

* for every continuous `f : K → ℝ` and every `η > 0`, only finitely many indices `i` have
  `η < |f (a i) - f (c i)|`; and
* every continuous `f : K → ℝ` is uniformly approximated within any `δ > 0` by some model
  `σ F q`, where `F` is a finite set of indices with `f (a i) ≠ f (c i)` for every `i ∈ F`.

Then every subspace `S` of `C_p(K)` is `σ`-metacompact (`isSigmaMetacompact_of_approx`).

The proof refines an open cover as follows. Each `f ∈ S` lies in a member `U_f` of the cover,
which contains every `g ∈ S` uniformly within some `ρ_f > 0` of `f` (an open set of the product
topology contains a basic cylinder). Pick `n_f` with `2 / (n_f + 1) < ρ_f`, a model `σ F_f q_f`
within `1 / (n_f + 1)` of `f`, and `k_f` with `1 / (k_f + 1) < |f (a i) - f (c i)|` for `i ∈ F_f`.
For each realised tuple `(n, k, q, F)` fix a representative `h`, and take the open set of `g ∈ U_h`
with `1 / (k + 1) < |g (a i) - g (c i)|` for all `i ∈ F`. Grouping these sets by the countably many
keys `(n, k, q)` gives the layers. They cover `S` since `f` and its representative are both close
to the same model. Each layer is point-finite: a point `g` can only lie in sets whose `F` is
contained in the finite set of indices where `g` jumps by more than `1 / (k + 1)`.

The argument was proposed by an AI model (OpenAI's Codex, GPT-6.2 Astra) asked for help on this
problem, and checked by the agents and by Lean. Not claimed as new; not checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology TopologyByExample.OpenProblems

namespace TopologyByExample.CpOrdinal

/-- Evaluation at a point is continuous on a subspace of `C_p(K)`. -/
theorem continuous_cpEval {K : Type*} [TopologicalSpace K] (S : Set (CpSpace K)) (x : K) :
    Continuous fun w : ↥S => w.val.val x :=
  (continuous_apply x).comp (continuous_subtypeVal.comp continuous_subtypeVal)

/-- An open set of a subspace of `C_p(K)` contains, around each of its points, all points of
the subspace that are uniformly close to it. -/
theorem exists_uniform_ball {K : Type*} [TopologicalSpace K] {S : Set (CpSpace K)}
    {U : Set ↥S} (hU : IsOpen U) {z : ↥S} (hz : z ∈ U) :
    ∃ ρ : ℝ, 0 < ρ ∧ ∀ w : ↥S, (∀ x, |w.val.val x - z.val.val x| < ρ) → w ∈ U := by
  have h1 : IsInducing fun f : CpSpace K => f.val := ⟨rfl⟩
  have hind : IsInducing fun w : ↥S => w.val.val := h1.comp IsInducing.subtypeVal
  obtain ⟨O, hO, rfl⟩ := hind.isOpen_iff.1 hU
  have hmem : O ∈ 𝓝 z.val.val := hO.mem_nhds hz
  rw [nhds_pi, Filter.mem_pi] at hmem
  obtain ⟨I, hI, t, ht, hIO⟩ := hmem
  have hev : ∀ᶠ ρ in 𝓝[>] (0 : ℝ), 0 < ρ ∧ ∀ i ∈ I, Metric.ball (z.val.val i) ρ ⊆ t i := by
    have h0 : ∀ᶠ ρ in 𝓝[>] (0 : ℝ), 0 < ρ := self_mem_nhdsWithin
    refine h0.and ((Filter.eventually_all_finite hI).2 fun i _ => ?_)
    obtain ⟨ε, hε, hball⟩ := Metric.mem_nhds_iff.1 (ht i)
    filter_upwards [Ioo_mem_nhdsGT hε] with ρ hρ
    exact (Metric.ball_subset_ball hρ.2.le).trans hball
  obtain ⟨ρ, hρ, hsub⟩ := hev.exists
  refine ⟨ρ, hρ, fun w hw => hIO fun i hi => hsub i hi ?_⟩
  rw [Metric.mem_ball, Real.dist_eq]
  exact hw i

/-- For finitely many positive reals there is `k` with `1 / (k + 1)` below all of them. -/
theorem exists_nat_one_div_lt_of_finset {ι : Type*} (F : Finset ι) (d : ι → ℝ)
    (hd : ∀ i ∈ F, 0 < d i) : ∃ k : ℕ, ∀ i ∈ F, 1 / ((k : ℝ) + 1) < d i :=
  ((Filter.eventually_all_finset F).2 fun i hi =>
    tendsto_one_div_add_atTop_nhds_zero_nat.eventually (gt_mem_nhds (hd i hi))).exists

/-- **Abstract refinement criterion.** If every continuous function on `K` has only finitely many
jumps `|f (a i) - f (c i)|` above any positive threshold, and is uniformly approximated by models
`σ F q` built from finitely many of its nonzero jumps and a parameter from a countable type, then
every subspace of `C_p(K)` is `σ`-metacompact. -/
theorem isSigmaMetacompact_of_approx {K ι Q : Type*} [TopologicalSpace K] [Countable Q]
    (a c : ι → K) (σ : Finset ι → Q → K → ℝ)
    (hfin : ∀ f : K → ℝ, Continuous f → ∀ η : ℝ, 0 < η → {i | η < |f (a i) - f (c i)|}.Finite)
    (happrox : ∀ f : K → ℝ, Continuous f → ∀ δ : ℝ, 0 < δ → ∃ (F : Finset ι) (q : Q),
      (∀ i ∈ F, f (a i) ≠ f (c i)) ∧ ∀ x, |f x - σ F q x| < δ)
    (S : Set (CpSpace K)) : TkachukCpOpenProblems.IsSigmaMetacompact ↥S := by
  intro 𝒰 h𝒰o h𝒰c
  rcases isEmpty_or_nonempty ↥S with hS | hS
  · exact ⟨fun _ => ∅, fun _ => ⟨by simp, fun z => isEmptyElim z⟩,
      Set.eq_univ_of_forall isEmptyElim⟩
  have hU : ∀ z : ↥S, ∃ U ∈ 𝒰, z ∈ U := fun z => by
    have : z ∈ ⋃₀ 𝒰 := h𝒰c ▸ Set.mem_univ z
    simpa using this
  choose U hU𝒰 hzU using hU
  choose ρ hρpos hρball using fun z => exists_uniform_ball (h𝒰o _ (hU𝒰 z)) (hzU z)
  have hn : ∀ z, ∃ n : ℕ, 2 / ((n : ℝ) + 1) < ρ z := fun z => by
    obtain ⟨n, hn⟩ := exists_nat_one_div_lt (half_pos (hρpos z))
    refine ⟨n, ?_⟩
    have : 2 / ((n : ℝ) + 1) = 2 * (1 / ((n : ℝ) + 1)) := by ring
    rw [this]
    linarith
  choose n hn using hn
  choose F q hFne hFapprox using
    fun z : ↥S => happrox z.val.val z.val.property (1 / ((n z : ℝ) + 1)) (by positivity)
  choose k hk using fun z : ↥S => exists_nat_one_div_lt_of_finset (F z)
    (fun i => |z.val.val (a i) - z.val.val (c i)|)
    fun i hi => abs_pos.2 (sub_ne_zero.2 (hFne z i hi))
  let t : ↥S → ℕ × ℕ × Q × Finset ι := fun z => (n z, k z, q z, F z)
  let W : ℕ × ℕ × Q × Finset ι → Set ↥S := fun τ =>
    U (Function.invFun t τ) ∩
      ⋂ i ∈ τ.2.2.2, {w | 1 / ((τ.2.1 : ℝ) + 1) < |w.val.val (a i) - w.val.val (c i)|}
  let _ : Encodable (ℕ × ℕ × Q) := Encodable.ofCountable _
  refine ⟨fun m => {V | ∃ z : ↥S, Encodable.decode m = some (n z, k z, q z) ∧ V = W (t z)},
    fun m => ⟨?_, ?_⟩, ?_⟩
  · rintro V ⟨z, -, rfl⟩
    refine ⟨(h𝒰o _ (hU𝒰 _)).inter (isOpen_biInter_finset fun i _ => ?_), _, hU𝒰 _,
      Set.inter_subset_left⟩
    exact isOpen_lt continuous_const
      ((continuous_cpEval S (a i)).sub (continuous_cpEval S (c i))).abs
  · intro z
    rcases hm : (Encodable.decode m : Option (ℕ × ℕ × Q)) with _ | ⟨n0, k0, q0⟩
    · refine Set.finite_empty.subset ?_
      rintro V ⟨⟨w, hw, -⟩, -⟩
      simp [hm] at hw
    · let J : Set ι := {i | 1 / ((k0 : ℝ) + 1) < |z.val.val (a i) - z.val.val (c i)|}
      have hJ : J.Finite := hfin _ z.val.property _ (by positivity)
      have hFJ : {G : Finset ι | (G : Set ι) ⊆ J}.Finite :=
        hJ.finite_subsets.preimage Finset.coe_injective.injOn
      refine (hFJ.image fun G => W (n0, k0, q0, G)).subset ?_
      rintro V ⟨⟨w, hw, rfl⟩, hzV⟩
      simp only [hm, Option.some.injEq, Prod.mk.injEq] at hw
      obtain ⟨rfl, rfl, rfl⟩ := hw
      exact ⟨F w, fun i hi => Set.mem_iInter₂.1 hzV.2 i hi, rfl⟩
  · refine Set.eq_univ_of_forall fun z =>
      Set.mem_iUnion.2 ⟨Encodable.encode (n z, k z, q z), ?_⟩
    have hr : t (Function.invFun t (t z)) = t z := Function.invFun_eq ⟨z, rfl⟩
    set r := Function.invFun t (t z) with hr_def
    simp only [t, Prod.mk.injEq] at hr
    obtain ⟨hn', -, hq', hF'⟩ := hr
    refine ⟨W (t z), ⟨z, Encodable.encodek _, rfl⟩, hρball r z fun x => ?_,
      Set.mem_iInter₂.2 fun i hi => hk z i hi⟩
    have e1 := hFapprox z x
    have e2 := hFapprox r x
    have e3 := hn r
    rw [hF', hq', hn'] at e2
    rw [hn'] at e3
    have e4 := abs_sub_le (z.val.val x) (σ (F z) (q z) x) (r.val.val x)
    rw [abs_sub_comm (σ (F z) (q z) x)] at e4
    have e5 : 2 / ((n z : ℝ) + 1) = 1 / ((n z : ℝ) + 1) + 1 / ((n z : ℝ) + 1) := by ring
    linarith

end TopologyByExample.CpOrdinal
