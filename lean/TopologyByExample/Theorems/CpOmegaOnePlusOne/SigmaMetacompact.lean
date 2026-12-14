/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.Theorems.CpDefinitions
public import TopologyByExample.Theorems.GeneralTopologyDefinitions
public import TopologyByExample.Theorems.CpOmegaOnePlusOne.StepApprox
public import TopologyByExample.Spaces.OmegaOnePlusOne

/-!
# `C_p([0, ω₁])` is hereditarily `σ`-metacompact

Throughout, `C_p(K)` is presented as the subtype `{f : K → ℝ // Continuous f}` of the product
`K → ℝ`; `TopologyByExample.PointwiseFunctionSpace.homeomorphSubtype` identifies it with
`TopologyByExample.PointwiseFunctionSpace K ℝ`.

## An abstract refinement criterion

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

## `C_p([0, ω₁])`

Let `K = [0, ω₁]`, the one-point compactification of the countable ordinals. Every subspace of
the pointwise function space `C_p(K)` is `σ`-metacompact, while `C_p(K)` itself is not Lindelöf.

Hereditary `σ`-metacompactness of `C_p(K)` is a special case of Corollary 1.7 of A. Dow,
H. Junnila and J. Pelant, *Weak covering properties of weak topologies*, Proc. London Math. Soc.
(3) 75 (1997), 349–368 (read in the authors' manuscript): for every tree `T` whose bounded chains
have suprema, the function space of the one-point compactification of `T` is hereditarily
`σ`-metacompact; the chain `[0, ω₁)` is such a tree. The proof here does not follow the
sheltering-base argument of that paper. Each continuous function on `K` has only finitely many
jumps `|f (i + 1) - f i|` above any positive threshold, and is uniformly approximated by a step
function with rational values whose cuts are finitely many positive jumps of `f`; layers indexed
by the precision, the threshold and the rational values give the refinement. This argument was
proposed by an AI model (OpenAI's Codex, GPT-6.2 Astra) asked for help on this problem, and
checked by the agents and by Lean. The failure of the Lindelöf property comes from the
uncountable closed discrete set of indicators of the initial intervals `[0, i]`, `i < ω₁`.
Not claimed as new; not checked by a human.

## Main statements

* `TopologyByExample.CpOrdinal.isSigmaMetacompact_cpSpace_subset`: every subspace of
  `C_p([0, ω₁])` is `σ`-metacompact.
* `TopologyByExample.CpOrdinal.isSigmaMetacompact_cpSpace`: `C_p([0, ω₁])` is `σ`-metacompact.
* `TopologyByExample.CpOrdinal.isSigmaMetacompact_of_homeomorph`: invariance under homeomorphisms.
* `TopologyByExample.CpOrdinal.sigmaMetacompact_pointwiseFunctionSpace`,
  `TopologyByExample.CpOrdinal.sigmaMetacompact_subset_pointwiseFunctionSpace`: the same for
  `PointwiseFunctionSpace (OnePoint OmegaOne) ℝ`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.CpOrdinal

/-- Evaluation at a point is continuous on a subspace of `C_p(K)`. -/
theorem continuous_cpEval {K : Type*} [TopologicalSpace K] (S : Set {f : K → ℝ // Continuous f})
    (x : K) :
    Continuous fun w : ↥S => w.val.val x :=
  (continuous_apply x).comp (continuous_subtypeVal.comp continuous_subtypeVal)

/-- An open set of a subspace of `C_p(K)` contains, around each of its points, all points of
the subspace that are uniformly close to it. -/
theorem exists_uniform_ball {K : Type*} [TopologicalSpace K] {S : Set {f : K → ℝ // Continuous f}}
    {U : Set ↥S} (hU : IsOpen U) {z : ↥S} (hz : z ∈ U) :
    ∃ ρ : ℝ, 0 < ρ ∧ ∀ w : ↥S, (∀ x, |w.val.val x - z.val.val x| < ρ) → w ∈ U := by
  have h1 : IsInducing fun f : {f : K → ℝ // Continuous f} => f.val := ⟨rfl⟩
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
    (S : Set {f : K → ℝ // Continuous f}) : SigmaMetacompact ↥S := by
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


/-- **Dow–Junnila–Pelant.** Every subspace of `C_p([0, ω₁])` is `σ`-metacompact. -/
theorem isSigmaMetacompact_cpSpace_subset (S : Set {f : OnePoint OmegaOne → ℝ // Continuous f}) :
    SigmaMetacompact ↥S := by
  set e := OmegaOnePlusOne.homeomorphWithTop
  refine isSigmaMetacompact_of_approx (fun i ↦ e.symm (Order.succ i)) (fun i ↦ e.symm i)
    (fun F q x ↦ stepFn F q (e x)) (fun f hf η hη ↦ ?_) (fun f hf δ hδ ↦ ?_) S
  · exact finite_jumps (f ∘ e.symm) (hf.comp e.symm.continuous) η hη
  · obtain ⟨F, q, hF, hq⟩ := exists_step_approx (f ∘ e.symm) (hf.comp e.symm.continuous) δ hδ
    exact ⟨F, q, hF, fun x ↦ by simpa using hq (e x)⟩

/-- `σ`-metacompactness is invariant under homeomorphisms. -/
theorem isSigmaMetacompact_of_homeomorph {Y Z : Type*} [TopologicalSpace Y] [TopologicalSpace Z]
    (hY : SigmaMetacompact Y) (e : Y ≃ₜ Z) : SigmaMetacompact Z := by
  intro 𝒰 h𝒰 hcov
  obtain ⟨𝒱, h𝒱, hcov'⟩ := hY ((e ⁻¹' ·) '' 𝒰)
    (by rintro _ ⟨U, hU, rfl⟩; exact (h𝒰 U hU).preimage e.continuous)
    (by rw [Set.sUnion_image, ← Set.preimage_sUnion, hcov, Set.preimage_univ])
  refine ⟨fun n ↦ (e '' ·) '' 𝒱 n, fun n ↦ ⟨?_, fun z ↦ ?_⟩, ?_⟩
  · rintro _ ⟨V, hV, rfl⟩
    obtain ⟨hVo, _, ⟨U, hU, rfl⟩, hVU⟩ := (h𝒱 n).1 V hV
    exact ⟨e.isOpenMap V hVo, U, hU, by
      rw [Set.image_subset_iff]; exact hVU⟩
  · refine ((h𝒱 n).2 (e.symm z)).image (e '' ·) |>.subset ?_
    rintro _ ⟨⟨V, hV, rfl⟩, hz⟩
    refine ⟨V, ⟨hV, ?_⟩, rfl⟩
    obtain ⟨y, hy, rfl⟩ := hz
    simpa using hy
  · refine Set.eq_univ_of_forall fun z ↦ ?_
    obtain ⟨_, ⟨n, rfl⟩, h⟩ := (Set.eq_univ_iff_forall.1 hcov' (e.symm z))
    obtain ⟨V, hV, hzV⟩ := h
    exact Set.mem_iUnion.2 ⟨n, ⟨e '' V, ⟨V, hV, rfl⟩, ⟨e.symm z, hzV, by simp⟩⟩⟩

/-- `C_p([0, ω₁])` is `σ`-metacompact. -/
theorem isSigmaMetacompact_cpSpace : SigmaMetacompact {f : OnePoint OmegaOne → ℝ // Continuous f} :=
  isSigmaMetacompact_of_homeomorph (isSigmaMetacompact_cpSpace_subset Set.univ)
    (Homeomorph.Set.univ _)

/-- `C_p([0, ω₁])`, as the library's pointwise function space, is `σ`-metacompact. -/
theorem sigmaMetacompact_pointwiseFunctionSpace :
    SigmaMetacompact (PointwiseFunctionSpace (OnePoint OmegaOne) ℝ) :=
  isSigmaMetacompact_of_homeomorph isSigmaMetacompact_cpSpace
    PointwiseFunctionSpace.homeomorphSubtype.symm

/-- Every subspace of `C_p([0, ω₁])`, as the library's pointwise function space, is
`σ`-metacompact. -/
theorem sigmaMetacompact_subset_pointwiseFunctionSpace
    (S : Set (PointwiseFunctionSpace (OnePoint OmegaOne) ℝ)) : SigmaMetacompact ↥S :=
  isSigmaMetacompact_of_homeomorph
    (isSigmaMetacompact_cpSpace_subset (PointwiseFunctionSpace.homeomorphSubtype '' S))
    (PointwiseFunctionSpace.homeomorphSubtype.image S).symm

end TopologyByExample.CpOrdinal
