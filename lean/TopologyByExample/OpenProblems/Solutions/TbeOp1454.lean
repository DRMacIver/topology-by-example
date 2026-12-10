/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.TkachukCpOpenProblems

/-!
# If `C_p(C_p(X))` is a Whyburn space, then `X` is finite

Problem TBE-OP-1454 asks: if `X` is a Tychonoff space and `C_p(C_p(X))` is a Whyburn space,
must `X` be finite? The answer is yes: for an infinite Tychonoff space `X`, the space
`C_p(C_p(X))` is not Whyburn (`not_isWhyburnSpace_cpCp_of_infinite`).

Write `c_r` for the constant function `r` on `C_p(X)` and `a n = 2^{-(n+1)}`, and put
`ramp a t = a + (1 - a) min(1, t)`. The common core (`false_of_isWhyburnSpace`): let `A` be a
subset of `C_p(C_p(X))` with `c_{a n} ∈ cl A \ A` for every `n` and `c_0 ∉ A`. Since
`c_{a n} → c_0`, the point `c_0` lies in `cl A \ A`, so a Whyburn space gives `B ⊆ A` with
`cl B \ B = {c_0}`; then no `c_{a n}` lies in `cl B`. If some `g ∈ C_p(X)` satisfies
`H(g) = 1` for every `H ∈ B`, then `{H : H(g) < 1/2}` is a neighbourhood of `c_0` missing `B`,
a contradiction. It remains to choose `A` and, for each such `B`, the function `g`.

* If `x ∈ X` is not isolated, take `A = {H_{y,n} : y ≠ x}` with
  `H_{y,n}(φ) = ramp (a n) (|φ(y) - φ(x)| / a n)`. The map `y ↦ H_{y,n}` is continuous and sends
  `x` to `c_{a n}`, so `c_{a n} ∈ cl A`; its preimage `U_n` of the complement of `cl B` is an
  open neighbourhood of `x`. With `u_n : X → [0, 1]` continuous, `u_n(x) = 0` and `u_n = 1` off
  `U_n`, the function `g = Σ a n u_n` works.
* If every point is isolated, fix distinct points `x_n` and take
  `A` the set of all `H_{m,n}`, where `H_{m,n}(φ) = ramp (a n) (max(0, |φ(x_n)| - m))`. As `m → ∞`,
  `H_{m,n} → c_{a n}`, so `H_{m,n} ∉ cl B` for `m ≥ M_n`; the function `g` with
  `g(x_n) = M_n + 1` and `g = 0` elsewhere works.

## References and sources

* E. Murtinová, "On (weakly) Whyburn spaces", *Topology and its Applications* 155 (2008),
  2211–2215, Theorem 3 and Proposition 4 (read, in the author's manuscript), which answers
  Problem 4.3 of V. V. Tkachuk and I. V. Yaschenko, "Almost closed sets and topologies they
  determine", *Comment. Math. Univ. Carolin.* 42 (2001), 395–405 (listed as Open Problem 4.2.2
  in Tkachuk's `C_p`-theory problem book, vol. 2). Murtinová's definition of Whyburn spaces
  (`B ⊆ A` with `cl B \ A = {z}`) is equivalent to the one used here.

The proof follows the two cases of Murtinová's proof (a discrete space; a space with a
non-isolated point); the explicit functions used in each case and the series witness were
proposed by an AI model (OpenAI's Codex, GPT-6.2 Astra) asked for help on this problem, and
checked by the agents and by Lean. Not checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

noncomputable section

open Set Filter Topology
open TopologyByExample.OpenProblems TopologyByExample.OpenProblems.TkachukCpOpenProblems

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1454

/-- Evaluation at a point is continuous on `C_p(Y)`. -/
theorem continuous_cpEval {Y : Type*} [TopologicalSpace Y] (y : Y) :
    Continuous fun φ : CpSpace Y => φ.val y :=
  (continuous_apply y).comp continuous_subtypeVal

/-- The constant function with value `r`, as a point of `C_p(Y)`. -/
def cpConst (Y : Type*) [TopologicalSpace Y] (r : ℝ) : CpSpace Y :=
  ⟨fun _ => r, continuous_const⟩

@[simp] theorem cpConst_apply {Y : Type*} [TopologicalSpace Y] (r : ℝ) (y : Y) :
    (cpConst Y r).val y = r := rfl

/-- Pointwise convergence in `C_p(Y)`. -/
theorem tendsto_cpSpace {Y ι : Type*} [TopologicalSpace Y] {l : Filter ι} {f : ι → CpSpace Y}
    {g : CpSpace Y} (h : ∀ y, Tendsto (fun i => (f i).val y) l (𝓝 (g.val y))) :
    Tendsto f l (𝓝 g) :=
  tendsto_subtype_rng.2 (tendsto_pi_nhds.2 h)

/-- The interpolation `a + (1 - a) min(1, t)`. -/
def ramp (a t : ℝ) : ℝ := a + (1 - a) * min 1 t

theorem ramp_zero (a : ℝ) : ramp a 0 = a := by simp [ramp]

theorem ramp_of_one_le {a t : ℝ} (h : 1 ≤ t) : ramp a t = 1 := by
  simp [ramp, min_eq_left h]

theorem continuous_ramp (a : ℝ) : Continuous (ramp a) := by
  unfold ramp
  fun_prop

/-- The weights `2^{-(n+1)}`. -/
def wt (n : ℕ) : ℝ := (1 / 2 : ℝ) ^ (n + 1)

theorem wt_pos (n : ℕ) : 0 < wt n := by unfold wt; positivity

theorem wt_lt_one (n : ℕ) : wt n < 1 := by
  unfold wt
  exact pow_lt_one₀ (by norm_num) (by norm_num) (Nat.succ_ne_zero n)

theorem summable_wt : Summable wt :=
  (summable_nat_add_iff 1).mpr summable_geometric_two

theorem tendsto_wt : Tendsto wt atTop (𝓝 0) :=
  (tendsto_pow_atTop_nhds_zero_of_lt_one (by norm_num) (by norm_num)).comp
    (tendsto_add_atTop_nat 1)

variable {X : Type*} [TopologicalSpace X]

/-- The common core of both cases: a set `A ⊆ C_p(C_p(X))` with `c_{a n} ∈ cl A \ A` for all
`n` and `c_0 ∉ A`, such that every `B ⊆ A` avoiding the closure points `c_{a n}` is sent to `1`
by evaluation at some `g ∈ C_p(X)`, contradicts the Whyburn property. -/
theorem false_of_isWhyburnSpace (hW : IsWhyburnSpace (CpSpace (CpSpace X)))
    (A : Set (CpSpace (CpSpace X)))
    (hcl : ∀ n, cpConst (CpSpace X) (wt n) ∈ closure A)
    (hnA : ∀ n, cpConst (CpSpace X) (wt n) ∉ A) (h0A : cpConst (CpSpace X) 0 ∉ A)
    (hg : ∀ B ⊆ A, (∀ n, cpConst (CpSpace X) (wt n) ∉ closure B) →
      ∃ g : CpSpace X, ∀ H ∈ B, H.val g = 1) : False := by
  have hT : Tendsto (fun n => cpConst (CpSpace X) (wt n)) atTop
      (𝓝 (cpConst (CpSpace X) 0)) := by
    exact tendsto_cpSpace fun _ => tendsto_wt
  have h0 : cpConst (CpSpace X) 0 ∈ closure A := by
    simpa [closure_closure] using mem_closure_of_tendsto hT (Eventually.of_forall hcl)
  obtain ⟨B, hBA, hB⟩ := hW A _ ⟨h0, h0A⟩
  have h0B : cpConst (CpSpace X) 0 ∈ closure B := by
    have : cpConst (CpSpace X) 0 ∈ closure B \ B := hB ▸ mem_singleton _
    exact this.1
  have hnB : ∀ n, cpConst (CpSpace X) (wt n) ∉ closure B := by
    intro n hn
    have h : cpConst (CpSpace X) (wt n) ∈ closure B \ B := ⟨hn, fun h => hnA n (hBA h)⟩
    rw [hB, mem_singleton_iff] at h
    exact (wt_pos n).ne' (congrArg (fun H : CpSpace (CpSpace X) => H.val (cpConst X 0)) h)
  obtain ⟨g, hg⟩ := hg B hBA hnB
  have hU : IsOpen {H : CpSpace (CpSpace X) | H.val g < 1 / 2} :=
    isOpen_lt (continuous_cpEval g) continuous_const
  obtain ⟨H, hHU, hHB⟩ := mem_closure_iff.1 h0B _ hU (by
    change (0 : ℝ) < 1 / 2
    norm_num)
  have h' : H.val g < 1 / 2 := hHU
  rw [hg H hHB] at h'
  norm_num at h'

/-! ### A non-isolated point -/

/-- `H_{y,n}(φ) = ramp (a n) (|φ(y) - φ(x)| / a n)`. -/
def hump (x y : X) (n : ℕ) : CpSpace (CpSpace X) :=
  ⟨fun φ => ramp (wt n) (|φ.val y - φ.val x| / wt n),
    (continuous_ramp _).comp
      (((continuous_cpEval y).sub (continuous_cpEval x)).abs.div_const _)⟩

theorem hump_apply (x y : X) (n : ℕ) (φ : CpSpace X) :
    (hump x y n).val φ = ramp (wt n) (|φ.val y - φ.val x| / wt n) := rfl

theorem continuous_hump (x : X) (n : ℕ) : Continuous fun y => hump x y n := by
  apply Continuous.subtype_mk
  refine continuous_pi fun φ => ?_
  exact (continuous_ramp _).comp ((φ.property.sub continuous_const).abs.div_const _)

theorem hump_self (x : X) (n : ℕ) : hump x x n = cpConst (CpSpace X) (wt n) := by
  apply Subtype.ext
  funext φ
  simp [hump_apply, ramp_zero]

theorem hump_apply_eq_one {x y : X} {n : ℕ} {φ : CpSpace X}
    (h : wt n ≤ |φ.val y - φ.val x|) : (hump x y n).val φ = 1 :=
  ramp_of_one_le ((one_le_div (wt_pos n)).2 h)

/-- If a Tychonoff space has a non-isolated point, `C_p(C_p(X))` is not Whyburn. -/
theorem false_of_nonisolated [T35Space X] (hW : IsWhyburnSpace (CpSpace (CpSpace X))) (x : X)
    [(𝓝[≠] x).NeBot] : False := by
  refine false_of_isWhyburnSpace hW {H | ∃ y, y ≠ x ∧ ∃ n, H = hump x y n} ?_ ?_ ?_ ?_
  · intro n
    have hx : x ∈ closure {x}ᶜ := by rw [closure_compl_singleton]; trivial
    have h := image_closure_subset_closure_image (continuous_hump x n) (mem_image_of_mem _ hx)
    rw [hump_self] at h
    refine closure_mono ?_ h
    rintro _ ⟨y, hy, rfl⟩
    exact ⟨y, hy, n, rfl⟩
  · rintro n ⟨y, hy, m, hm⟩
    obtain ⟨f, hf, hfx, hfy⟩ := CompletelyRegularSpace.completely_regular x {y}
      isClosed_singleton (by simpa [eq_comm] using hy)
    let φ : CpSpace X := ⟨fun z => f z, continuous_subtypeVal.comp hf⟩
    have h1 : (hump x y m).val φ = 1 :=
      hump_apply_eq_one (by simp [φ, hfx, hfy rfl, (wt_lt_one m).le])
    have h := congrArg (fun H : CpSpace (CpSpace X) => H.val φ) hm
    rw [cpConst_apply, h1] at h
    exact (wt_lt_one n).ne h
  · rintro ⟨y, -, m, hm⟩
    have h := congrArg (fun H : CpSpace (CpSpace X) => H.val (cpConst X 0)) hm
    simp only [cpConst_apply, hump_apply, sub_self, abs_zero, zero_div, ramp_zero] at h
    exact (wt_pos m).ne h
  · intro B hBA hnB
    have hU : ∀ n, IsOpen ((fun y => hump x y n) ⁻¹' (closure B)ᶜ) := fun n =>
      isClosed_closure.isOpen_compl.preimage (continuous_hump x n)
    have hxU : ∀ n, x ∉ ((fun y => hump x y n) ⁻¹' (closure B)ᶜ)ᶜ := fun n h => by
      simp only [mem_compl_iff, mem_preimage, hump_self, not_not] at h
      exact hnB n h
    choose u hu hux hu1 using fun n =>
      CompletelyRegularSpace.completely_regular x _ (hU n).isClosed_compl (hxU n)
    have hnn : ∀ n y, 0 ≤ wt n * (u n y : ℝ) := fun n y =>
      mul_nonneg (wt_pos n).le (unitInterval.nonneg (u n y))
    have hle : ∀ n y, wt n * (u n y : ℝ) ≤ wt n := fun n y =>
      mul_le_of_le_one_right (wt_pos n).le (unitInterval.le_one (u n y))
    let gf : X → ℝ := fun y => ∑' n, wt n * (u n y : ℝ)
    have gc : Continuous gf :=
      continuous_tsum (fun n => continuous_const.mul (continuous_subtypeVal.comp (hu n)))
        summable_wt (fun n y => by rw [Real.norm_eq_abs, abs_of_nonneg (hnn n y)]; exact hle n y)
    refine ⟨⟨gf, gc⟩, ?_⟩
    rintro _ hH
    obtain ⟨y, -, n, rfl⟩ := hBA hH
    apply hump_apply_eq_one
    have hgx : gf x = 0 := by simp [gf, hux]
    have huy : (u n y : ℝ) = 1 := by
      have hy : y ∈ ((fun y => hump x y n) ⁻¹' (closure B)ᶜ)ᶜ := by
        simpa using subset_closure hH
      simpa using congrArg Subtype.val (hu1 n hy)
    have hgy : wt n ≤ gf y := by
      have h := Summable.le_tsum (f := fun k => wt k * (u k y : ℝ))
        (Summable.of_nonneg_of_le (hnn · y) (hle · y) summable_wt) n (fun j _ => hnn j y)
      simpa [huy] using h
    change wt n ≤ |gf y - gf x|
    rw [hgx, sub_zero]
    exact hgy.trans (le_abs_self _)

/-! ### A discrete space -/

/-- `H_{m,n}(φ) = ramp (a n) (max(0, |φ(e n)| - m))`. -/
def step (e : ℕ → X) (m n : ℕ) : CpSpace (CpSpace X) :=
  ⟨fun φ => ramp (wt n) (max 0 (|φ.val (e n)| - m)),
    (continuous_ramp _).comp
      (continuous_const.max ((continuous_cpEval _).abs.sub continuous_const))⟩

theorem step_apply (e : ℕ → X) (m n : ℕ) (φ : CpSpace X) :
    (step e m n).val φ = ramp (wt n) (max 0 (|φ.val (e n)| - m)) := rfl

theorem tendsto_step (e : ℕ → X) (n : ℕ) :
    Tendsto (fun m => step e m n) atTop (𝓝 (cpConst (CpSpace X) (wt n))) := by
  refine tendsto_cpSpace fun φ => tendsto_const_nhds.congr' ?_
  filter_upwards [eventually_ge_atTop ⌈|φ.val (e n)|⌉₊] with m hm
  have h : |φ.val (e n)| ≤ m := (Nat.le_ceil _).trans (by exact_mod_cast hm)
  simp [step_apply, max_eq_left (sub_nonpos.2 h), ramp_zero]

/-- If every point of an infinite space is isolated, `C_p(C_p(X))` is not Whyburn. -/
theorem false_of_discrete [Infinite X] (hW : IsWhyburnSpace (CpSpace (CpSpace X)))
    (hd : ∀ x : X, IsOpen {x}) : False := by
  have : DiscreteTopology X := discreteTopology_iff_isOpen_singleton.2 hd
  set e := Infinite.natEmbedding X
  refine false_of_isWhyburnSpace hW (range fun p : ℕ × ℕ => step e p.1 p.2) ?_ ?_ ?_ ?_
  · intro n
    exact mem_closure_of_tendsto (tendsto_step e n) (Eventually.of_forall fun m => ⟨(m, n), rfl⟩)
  · rintro n ⟨⟨m, k⟩, hm⟩
    have h := congrArg (fun H : CpSpace (CpSpace X) => H.val (cpConst X ((m : ℝ) + 1))) hm
    rw [step_apply, cpConst_apply, abs_of_nonneg (by positivity), add_sub_cancel_left,
      max_eq_right zero_le_one, ramp_of_one_le le_rfl, cpConst_apply] at h
    exact (wt_lt_one n).ne' h
  · rintro ⟨⟨m, k⟩, hm⟩
    have h := congrArg (fun H : CpSpace (CpSpace X) => H.val (cpConst X 0)) hm
    simp only [step_apply, cpConst_apply, abs_zero, zero_sub] at h
    rw [max_eq_left (by simp), ramp_zero] at h
    exact (wt_pos k).ne' h
  · intro B hBA hnB
    have hev : ∀ n, ∃ M : ℕ, ∀ m ≥ M, step e m n ∉ closure B := fun n =>
      eventually_atTop.1
        ((tendsto_step e n).eventually (isClosed_closure.isOpen_compl.mem_nhds (hnB n)))
    choose M hM using hev
    let gf : X → ℝ := Function.extend e (fun n => (M n : ℝ) + 1) 0
    refine ⟨⟨gf, continuous_of_discreteTopology⟩, ?_⟩
    rintro _ hH
    obtain ⟨⟨m, n⟩, rfl⟩ := hBA hH
    have hmM : m < M n := by
      by_contra h
      exact hM n m (not_lt.1 h) (subset_closure hH)
    apply ramp_of_one_le
    have hg : gf (e n) = M n + 1 := e.injective.extend_apply _ _ _
    change 1 ≤ max 0 (|gf (e n)| - m)
    rw [hg, abs_of_nonneg (by positivity)]
    refine le_max_of_le_right ?_
    have : (m : ℝ) + 1 ≤ M n := by exact_mod_cast hmM
    linarith

/-- For an infinite Tychonoff space `X`, the space `C_p(C_p(X))` is not a Whyburn space. -/
theorem not_isWhyburnSpace_cpCp_of_infinite (X : Type*) [TopologicalSpace X] [T35Space X]
    [Infinite X] : ¬ IsWhyburnSpace (CpSpace (CpSpace X)) := by
  intro hW
  by_cases h : ∃ x : X, (𝓝[≠] x).NeBot
  · obtain ⟨x, hx⟩ := h
    exact false_of_nonisolated hW x
  · exact false_of_discrete hW fun x =>
      (isOpen_singleton_iff_punctured_nhds x).2 (not_neBot.1 fun hx => h ⟨x, hx⟩)

end TopologyByExample.OpenProblems.Solutions.TbeOp1454

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1454

/-- If `C_p(C_p(X))` is a Whyburn space for a Tychonoff space `X`, then `X` is finite. -/
theorem proved : TopologyByExample.OpenProblems.TkachukCpOpenProblems.CpCpWhyburnImpliesFinite := by
  intro X _ _ hW
  by_contra hfin
  have := not_finite_iff_infinite.1 hfin
  exact TopologyByExample.OpenProblems.Solutions.TbeOp1454.not_isWhyburnSpace_cpCp_of_infinite X hW

end TopologyByExample.OpenProblems.Solutions.TbeOp1454

end
