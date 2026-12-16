/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.Data.Rat.Cast.Order
public import Mathlib.Order.SuccPred.Basic
public import Mathlib.Topology.Algebra.Order.Field
public import Mathlib.Topology.Instances.Real.Lemmas
public import Mathlib.Topology.Order.Compact
public import TopologyByExample.Spaces.OmegaOnePlusOne
public import TopologyByExample.Theorems.CpDefinitions
public import TopologyByExample.Theorems.SparseTwin062

/-!
# `TopologyByExample.Theorems.CpOmegaOnePlusOne.SigmaMetacompact`

Sparse DAG bundle of 2 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.CpOmegaOnePlusOne.StepApprox
section _Consolidated_001

/-!
# Continuous real functions on a compact well-ordered space

Let `K` be a complete, well-founded linear order with a successor function, carrying the order
topology (for instance `[0, ω₁]`). For a continuous `f : K → ℝ` we prove:

* `TopologyByExample.CpOrdinal.finite_jumps`: for each `η > 0` only finitely many `i` have
  `η < |f (succ i) - f i|`;
* `TopologyByExample.CpOrdinal.exists_step_approx`: `f` is uniformly approximated within any
  `δ > 0` by a step function `stepFn F q`, whose cuts `F` form a finite set of points where
  `f` jumps (`f (succ i) ≠ f i`) and whose values `q` are rational.

Both rest on a compactness argument: the pairs `(s, t)` with `η ≤ |f s - f t|` form a compact
subset of `K × K`, and each is separated by an initial segment `Iic j` (which is clopen), so
finitely many such segments separate all of them. A pair `s < t` with `f s ≠ f t` is separated
by a point `j` with `s ≤ j < t` at which `f` jumps: the first point after `s` where `f` changes
value is a successor `succ j`, because at a limit point continuity forbids a change.

The argument was proposed by an AI model (OpenAI's Codex, GPT-6.2 Astra) asked for help on this
problem, and checked by the agents and by Lean. Not claimed as new; not checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.CpOrdinal

open Set

variable {K : Type*} [CompleteLinearOrder K] [SuccOrder K]
  [TopologicalSpace K] [OrderTopology K]

/-- Initial segments `Iic i` are open in a successor order with the order topology. -/
theorem isOpen_Iic' (i : K) : IsOpen (Iic i) := by
  by_cases h : IsMax i
  · have : Iic i = univ := eq_univ_of_forall fun x => h.eq_top ▸ le_top
    rw [this]; exact isOpen_univ
  · rw [← Order.Iio_succ_of_not_isMax h]; exact isOpen_Iio

/-- The set of pairs separated by the cut at `j` is open. -/
theorem isOpen_sep (j : K) : IsOpen {p : K × K | (p.1 ≤ j) ≠ (p.2 ≤ j)} := by
  have : {p : K × K | (p.1 ≤ j) ≠ (p.2 ≤ j)} =
      (Iic j ×ˢ (Iic j)ᶜ) ∪ ((Iic j)ᶜ ×ˢ Iic j) := by
    ext ⟨a, b⟩
    simp only [mem_union, mem_prod, mem_Iic, mem_compl_iff]
    by_cases ha : a ≤ j <;> by_cases hb : b ≤ j <;> simp [ha, hb]
  rw [this]
  exact ((isOpen_Iic' j).prod isClosed_Iic.isOpen_compl).union
    (isClosed_Iic.isOpen_compl.prod (isOpen_Iic' j))

/-- Compact separation: if every pair with `η ≤ |f s - f t|` is separated by a cut in `J`, then
finitely many cuts in `J` suffice. -/
theorem exists_finite_sep (f : K → ℝ) (hf : Continuous f) (η : ℝ) (J : Set K)
    (hJ : ∀ s t, η ≤ |f s - f t| → ∃ j ∈ J, (s ≤ j) ≠ (t ≤ j)) :
    ∃ F : Finset K, (↑F : Set K) ⊆ J ∧
      ∀ s t, η ≤ |f s - f t| → ∃ j ∈ F, (s ≤ j) ≠ (t ≤ j) := by
  have hC : IsClosed {p : K × K | η ≤ |f p.1 - f p.2|} :=
    isClosed_le continuous_const
      ((hf.comp continuous_fst).sub (hf.comp continuous_snd)).abs
  obtain ⟨b, hbJ, hbfin, hcov⟩ := hC.isCompact.elim_finite_subcover_image
    (b := J) (c := fun j => {p : K × K | (p.1 ≤ j) ≠ (p.2 ≤ j)})
    (fun j _ => isOpen_sep j) (fun p hp => by
      obtain ⟨j, hj, hs⟩ := hJ p.1 p.2 hp
      exact mem_biUnion hj hs)
  refine ⟨hbfin.toFinset, by simpa using hbJ, fun s t hst => ?_⟩
  obtain ⟨j, hj, hs⟩ := mem_iUnion₂.1 (hcov (show (s, t) ∈ _ from hst))
  exact ⟨j, by simpa using hj, hs⟩

/-- Only finitely many jumps of a continuous function exceed a given positive size. -/
theorem finite_jumps (f : K → ℝ) (hf : Continuous f) (η : ℝ) (hη : 0 < η) :
    {i : K | η < |f (Order.succ i) - f i|}.Finite := by
  obtain ⟨F, -, hF⟩ := exists_finite_sep f hf η univ (fun s t hst => by
    have hne : s ≠ t := by
      rintro rfl; simp at hst; linarith
    rcases lt_or_gt_of_ne hne with h | h
    · exact ⟨s, mem_univ _, by simp [not_le.2 h]⟩
    · exact ⟨t, mem_univ _, by simp [not_le.2 h]⟩)
  refine F.finite_toSet.subset fun i hi => ?_
  have hi : η < |f (Order.succ i) - f i| := hi
  have hmax : ¬IsMax i := fun h => by rw [h.succ_eq] at hi; simp at hi; linarith
  obtain ⟨j, hjF, hsep⟩ := hF (Order.succ i) i hi.le
  by_cases h1 : Order.succ i ≤ j
  · have : i ≤ j := (Order.le_succ i).trans h1
    simp [h1, this] at hsep
  · have h2 : i ≤ j := by by_contra h2; simp [h1, h2] at hsep
    have : j ≤ i := Order.le_of_lt_succ (not_le.1 h1)
    exact (le_antisymm this h2) ▸ hjF

variable [WellFoundedLT K]

/-- First change: if `s < t` and `f s ≠ f t`, then `f` jumps at some `j` with `s ≤ j < t`. -/
theorem exists_jump_between (f : K → ℝ) (hf : Continuous f) {s t : K} (hst : s < t)
    (hne : f s ≠ f t) : ∃ j, s ≤ j ∧ j < t ∧ f (Order.succ j) ≠ f j := by
  set A : Set K := {x | s < x ∧ x ≤ t ∧ f x ≠ f s} with hA
  have hAne : A.Nonempty := ⟨t, hst, le_rfl, Ne.symm hne⟩
  set β := sInf A
  have hβ : β ∈ A := csInf_mem hAne
  have hmin : ∀ x ∈ A, β ≤ x := fun x hx => sInf_le hx
  obtain ⟨hsβ, hβt, hfβ⟩ := hβ
  -- below `β` (and above `s`) the function is constant
  have hconst : ∀ x, s < x → x < β → f x = f s := fun x h1 h2 => by
    by_contra h
    exact absurd (hmin x ⟨h1, h2.le.trans hβt, h⟩) (not_le.2 h2)
  by_cases hcov : ∃ j, j ⋖ β
  · obtain ⟨j, hj⟩ := hcov
    have hsucc : Order.succ j = β := hj.succ_eq
    have hsj : s ≤ j := Order.le_of_lt_succ (hsucc ▸ hsβ)
    have hfj : f j = f s := by
      rcases hsj.eq_or_lt with h | h
      · rw [h]
      · exact hconst j h hj.lt
    exact ⟨j, hsj, hj.lt.trans_le hβt, by rw [hsucc, hfj]; exact hfβ⟩
  · push Not at hcov
    have hbetween : ∀ b, b < β → ∃ y, b < y ∧ y < β := fun b hb => by
      by_contra h
      push Not at h
      exact hcov b ⟨hb, fun y h1 h2 => absurd (h y h1) (not_le.2 h2)⟩
    have hlub : IsLUB (Ioo s β) β := by
      refine ⟨fun x hx => hx.2.le, fun b hb => ?_⟩
      by_contra hbβ
      push Not at hbβ
      obtain ⟨y, hy1, hy2⟩ := hbetween (max b s) (max_lt hbβ hsβ)
      exact absurd (hb ⟨(le_max_right b s).trans_lt hy1, hy2⟩)
        (not_le.2 ((le_max_left b s).trans_lt hy1))
    obtain ⟨y, hy1, hy2⟩ := hbetween s hsβ
    have hcl : β ∈ closure (Ioo s β) := hlub.mem_closure ⟨y, hy1, hy2⟩
    have : f β ∈ closure ({f s} : Set ℝ) :=
      map_mem_closure hf hcl fun x hx => hconst x hx.1 hx.2
    rw [closure_singleton] at this
    exact absurd this hfβ

/-- step function: the `n`-th entry of `q`, `n` = number of cuts of `F` strictly below `x`. -/
noncomputable def stepFn (F : Finset K) (q : List ℚ) (x : K) : ℝ :=
  ((q.getD ((F.filter (· < x)).card) 0 : ℚ) : ℝ)

/-- Uniform approximation of a continuous function by a rational step function whose cuts are
jumps of the function. -/
theorem exists_step_approx (f : K → ℝ) (hf : Continuous f) (δ : ℝ) (hδ : 0 < δ) :
    ∃ (F : Finset K) (q : List ℚ), (∀ i ∈ F, f (Order.succ i) ≠ f i) ∧
      ∀ x, |f x - stepFn F q x| < δ := by
  obtain ⟨F, hFJ, hF⟩ := exists_finite_sep f hf (δ / 2) {j | f (Order.succ j) ≠ f j}
    (fun s t hst => by
      have hne : f s ≠ f t := by
        intro h; rw [h, sub_self, abs_zero] at hst; linarith
      rcases lt_trichotomy s t with h | rfl | h
      · obtain ⟨j, h1, h2, h3⟩ := exists_jump_between f hf h hne
        exact ⟨j, h3, by simp [h1, not_le.2 h2]⟩
      · exact absurd rfl hne
      · obtain ⟨j, h1, h2, h3⟩ := exists_jump_between f hf h (Ne.symm hne)
        exact ⟨j, h3, by simp [h1, not_le.2 h2]⟩)
  set cnt : K → ℕ := fun x => (F.filter (· < x)).card with hcnt
  -- points below the same number of cuts are not separated by any cut
  have hle : ∀ x y, x ≤ y → cnt x = cnt y → ∀ j ∈ F, x ≤ j → j < y → False := by
    intro x y hxy hc j hj hxj hjy
    have hsub : F.filter (· < x) ⊆ F.filter (· < y) := fun i hi => by
      simp only [Finset.mem_filter] at hi ⊢
      exact ⟨hi.1, hi.2.trans_le hxy⟩
    have heq := Finset.eq_of_subset_of_card_le hsub (le_of_eq hc.symm)
    have : j ∈ F.filter (· < y) := Finset.mem_filter.2 ⟨hj, hjy⟩
    rw [← heq, Finset.mem_filter] at this
    exact absurd this.2 (not_lt.2 hxj)
  have hkey : ∀ x y, cnt x = cnt y → |f x - f y| < δ / 2 := by
    intro x y hc
    by_contra h
    obtain ⟨j, hj, hsep⟩ := hF x y (not_lt.1 h)
    rcases le_total x y with hxy | hyx
    · by_cases hy : y ≤ j
      · simp [hy, hxy.trans hy] at hsep
      · have hx : x ≤ j := by by_contra hx; simp [hx, hy] at hsep
        exact hle x y hxy hc j hj hx (not_le.1 hy)
    · by_cases hx : x ≤ j
      · simp [hx, hyx.trans hx] at hsep
      · have hy : y ≤ j := by by_contra hy; simp [hx, hy] at hsep
        exact hle y x hyx hc.symm j hj hy (not_le.1 hx)
  have hval : ∀ c : ℕ, ∃ r : ℚ, ∀ x, cnt x = c → |f x - r| < δ := by
    intro c
    by_cases h : ∃ y, cnt y = c
    · obtain ⟨y, hy⟩ := h
      obtain ⟨r, hr1, hr2⟩ := exists_rat_btwn (show f y - δ / 2 < f y + δ / 2 by linarith)
      refine ⟨r, fun x hx => ?_⟩
      have h1 := hkey x y (hx.trans hy.symm)
      have h2 : |f y - r| < δ / 2 := abs_sub_lt_iff.2 ⟨by linarith, by linarith⟩
      calc |f x - r| = |(f x - f y) + (f y - r)| := by ring_nf
        _ ≤ |f x - f y| + |f y - r| := abs_add_le _ _
        _ < δ := by linarith
    · push Not at h
      exact ⟨0, fun x hx => absurd hx (h x)⟩
  choose r hr using hval
  refine ⟨F, (List.range (F.card + 1)).map r, fun i hi => hFJ hi, fun x => ?_⟩
  have hlt : (F.filter (· < x)).card < F.card + 1 :=
    Nat.lt_succ_of_le (Finset.card_filter_le _ _)
  have : stepFn F ((List.range (F.card + 1)).map r) x = (r (cnt x) : ℝ) := by
    simp [stepFn, hcnt, List.getD_eq_getElem?_getD, List.getElem?_range hlt]
  rw [this]
  exact hr _ x rfl

end TopologyByExample.CpOrdinal

end
end _Consolidated_001

-- Source: TopologyByExample.Theorems.CpOmegaOnePlusOne.SigmaMetacompact
section _Consolidated_002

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

end
end _Consolidated_002
