/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.BridgeSeam
public import TopologyByExample.OpenProblems.Resolved.GridBlock
public import TopologyByExample.OpenProblems.Resolved.Pinch
import Mathlib.Tactic

/-!
# Paths in the pinched interval and maps of the bridges

Let sequences of points of the interval converge to points with one image in the pinched interval.
Then the bridges are mapped to paths which consist of two short segments. This yields a map of the
space with a sequence of bridges to the product of the pinched interval and the interval.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology unitInterval Filter

namespace TopologyByExample.OpenProblems.Resolved.Pinch

open Grid Bridge Attach

/-- A function which is `0` near `0` and `1` on the second half of the interval. -/
noncomputable def ramp (τ : I) : I :=
  ⟨max 0 (min 1 (4 * τ - 1)), le_max_left _ _, max_le zero_le_one (min_le_left _ _)⟩

theorem continuous_ramp : Continuous ramp := by
  unfold ramp
  fun_prop

theorem ramp_low {τ : I} (h : (τ : ℝ) ≤ 1 / 4) : ramp τ = 0 := by
  refine Subtype.ext ?_
  change max 0 (min 1 (4 * (τ : ℝ) - 1)) = 0
  exact max_eq_left ((min_le_right _ _).trans (by linarith))

theorem ramp_high {τ : I} (h : 1 / 2 ≤ (τ : ℝ)) : ramp τ = 1 := by
  refine Subtype.ext ?_
  change max 0 (min 1 (4 * (τ : ℝ) - 1)) = 1
  rw [min_eq_left (by linarith)]
  exact max_eq_right zero_le_one

theorem mix_mem_Icc {a b l u : I} (ha : a ∈ Icc l u) (hb : b ∈ Icc l u) (x : I) :
    mix a b x ∈ Icc l u := by
  have hx := x.property
  have h1 : (l : ℝ) ≤ a := ha.1
  have h2 : (a : ℝ) ≤ u := ha.2
  have h3 : (l : ℝ) ≤ b := hb.1
  have h4 : (b : ℝ) ≤ u := hb.2
  constructor
  · change (l : ℝ) ≤ a + (b - a) * x
    nlinarith [mul_nonneg (sub_nonneg.2 h1) (sub_nonneg.2 hx.2), mul_nonneg (sub_nonneg.2 h3) hx.1]
  · change (a : ℝ) + (b - a) * x ≤ u
    nlinarith [mul_nonneg (sub_nonneg.2 h2) (sub_nonneg.2 hx.2), mul_nonneg (sub_nonneg.2 h4) hx.1]

variable {ι : Type}

/-- Sequences which converge to points of one fibre. -/
structure Thread (A : Pinch ι) where
  /-- The second coordinate. -/
  t : I
  /-- The limits. -/
  x : Option ι → I
  /-- The sequences. -/
  s : ℕ → Option ι → I
  mem_Z : ∀ o, x o ∈ A.Z
  notMem_Z : ∀ j o, s j o ∉ A.Z
  q_eq : ∀ o, A.q (x o) = A.q (x none)
  tendsto : ∀ o, Tendsto (fun j ↦ s j o) atTop (𝓝 (x o))
  type : (∀ o, x o = x none) ∨ ∃ e, A.q (x none) ∈ A.om e ∧ ∀ o, x o ∈ A.sec e o

namespace Thread

variable {A : Pinch ι} (d : Thread A)

/-- The first segment. -/
noncomputable def fst (j : ℕ) (τ : I) : I := mix (d.s j none) (d.x none) (ramp τ)

/-- The second segment. -/
noncomputable def snd (j : ℕ) (c : ι) (τ : I) : I :=
  mix (d.s j (some c)) (d.x (some c)) (ramp (σ τ))

theorem continuous_fst' (j : ℕ) : Continuous (d.fst j) := (continuous_mix _ _).comp continuous_ramp

theorem continuous_snd' (j : ℕ) (c : ι) : Continuous (d.snd j c) :=
  (continuous_mix _ _).comp (continuous_ramp.comp continuous_symm)

theorem fst_low (j : ℕ) {τ : I} (h : (τ : ℝ) ≤ 1 / 4) : d.fst j τ = d.s j none := by
  rw [fst, ramp_low h, mix_zero]

theorem fst_half (j : ℕ) {τ : I} (h : (τ : ℝ) = 1 / 2) : d.fst j τ = d.x none := by
  rw [fst, ramp_high h.ge, mix_one]

theorem snd_high (j : ℕ) (c : ι) {τ : I} (h : 3 / 4 ≤ (τ : ℝ)) : d.snd j c τ = d.s j (some c) := by
  rw [snd, ramp_low (by rw [coe_symm_eq]; linarith), mix_zero]

theorem snd_half (j : ℕ) (c : ι) {τ : I} (h : (τ : ℝ) = 1 / 2) : d.snd j c τ = d.x (some c) := by
  rw [snd, ramp_high (by rw [coe_symm_eq]; linarith), mix_one]

/-- Almost all segments are short. -/
theorem eventually_mem [Finite ι] {U : Option ι → Set I} (hU : ∀ o, IsOpen (U o))
    (hx : ∀ o, d.x o ∈ U o) : ∃ j₀, ∀ j ≥ j₀, (∀ τ, d.fst j τ ∈ U none) ∧
      ∀ c τ, d.snd j c τ ∈ U (some c) := by
  have h (o : Option ι) : ∀ᶠ j in atTop, ∀ τ, mix (d.s j o) (d.x o) τ ∈ U o := by
    obtain ⟨a, b, h1, h2, h3⟩ := exists_Icc_mem_subset_of_mem_nhds ((hU o).mem_nhds (hx o))
    filter_upwards [(d.tendsto o).eventually h2] with j hj τ
    exact h3 (mix_mem_Icc hj h1 τ)
  obtain ⟨j₀, hj₀⟩ := eventually_atTop.1 (eventually_all.2 h)
  exact ⟨j₀, fun j hj ↦ ⟨fun τ ↦ hj₀ j hj none _, fun c τ ↦ hj₀ j hj (some c) _⟩⟩

/-- The path of a bridge. -/
noncomputable def path (j : ℕ) (c : ι) (τ : I) : A.J :=
  if (τ : ℝ) ≤ 1 / 2 then A.q (d.fst j τ) else A.q (d.snd j c τ)

theorem continuous_path (j : ℕ) (c : ι) : Continuous (d.path j c) := by
  refine Continuous.if_le (A.continuous_q.comp (d.continuous_fst' j))
    (A.continuous_q.comp (d.continuous_snd' j c)) continuous_subtypeVal continuous_const
      fun τ h ↦ ?_
  rw [d.fst_half j h, d.snd_half j c h, d.q_eq (some c)]

theorem path_le (j : ℕ) (c : ι) {τ : I} (h : (τ : ℝ) ≤ 1 / 2) : d.path j c τ = A.q (d.fst j τ) := by
  rw [path, ite_eq_left h]

theorem path_ge (j : ℕ) (c : ι) {τ : I} (h : 1 / 2 ≤ (τ : ℝ)) :
    d.path j c τ = A.q (d.snd j c τ) := by
  rcases h.eq_or_lt with h1 | h1
  · rw [d.path_le j c h1.symm.le, d.fst_half j h1.symm, d.snd_half j c h1.symm,
      d.q_eq (some c)]
  · rw [path, ite_eq_right h1.not_ge]

theorem path_half (j : ℕ) (c : ι) {τ : I} (h : (τ : ℝ) = 1 / 2) :
    d.path j c τ = A.q (d.x none) := by
  rw [d.path_le j c h.le, d.fst_half j h]

theorem path_zero (j : ℕ) (c : ι) : d.path j c 0 = A.q (d.s j none) := by
  rw [d.path_le j c (by norm_num), d.fst_low j (by norm_num)]

theorem path_one (j : ℕ) (c : ι) : d.path j c 1 = A.q (d.s j (some c)) := by
  rw [d.path_ge j c (by norm_num), d.snd_high j c (by norm_num)]

variable {S : Type} [TopologicalSpace S] [TopologicalSpace ι] {C : ι → Set S}

/-- The map of one space of bridges. -/
noncomputable def gl (j : ℕ) : Br C → A.J × I :=
  Quotient.lift (fun w : Pre C ↦ (d.path j (arm w) (tau w), d.t)) (by
    rintro x y (rfl | ⟨-, ⟨h1, h2⟩ | ⟨h, h1, h2⟩⟩)
    · rfl
    · refine Prod.ext ?_ rfl
      change d.path j (arm x) (tau x) = d.path j (arm y) (tau y)
      rw [h1, h2, path_zero, path_zero]
    · refine Prod.ext ?_ rfl
      change d.path j (arm x) (tau x) = d.path j (arm y) (tau y)
      rw [h1, h2, h])

omit [TopologicalSpace ι] in
@[simp] theorem gl_mk (j : ℕ) (w : Pre C) :
    d.gl j (Bridge.mk w) = (d.path j (arm w) (tau w), d.t) := rfl

theorem continuous_gl [DiscreteTopology ι] (j : ℕ) : Continuous (d.gl (C := C) j) := by
  refine Continuous.quotient_lift (Continuous.prodMk ?_ continuous_const) _
  have h : Continuous fun p : ι × I ↦ d.path j p.1 p.2 :=
    continuous_prod_of_discrete_left.2 fun c ↦ d.continuous_path j c
  exact h.comp (continuous_arm.prodMk continuous_tau)

/-- The map of the space with a sequence of bridges. -/
noncomputable def g (z : Bk C) : A.J × I :=
  Option.elim z.val.2 (A.q (d.x none), d.t) fun a ↦ d.gl a.1 a.2

omit [TopologicalSpace ι] in
@[simp] theorem g_base (y : S) : d.g (base (sgs C) y) = (A.q (d.x none), d.t) := rfl

omit [TopologicalSpace ι] in
@[simp] theorem g_block (j : ℕ) (b : Br C) : d.g (block (sgs C) j b) = d.gl j b := rfl

theorem continuous_g [CompactSpace S] [T2Space S] [DiscreteTopology ι] [Finite ι] :
    Continuous (d.g (C := C)) := by
  refine Grid.continuous_of continuous_sgs (fun j ↦ d.continuous_gl j) fun y U hU hy ↦ ?_
  have h1 : IsOpen {s : I | (A.q s, d.t) ∈ U} :=
    hU.preimage (A.continuous_q.prodMk continuous_const)
  obtain ⟨j₀, hj₀⟩ := d.eventually_mem (U := fun _ ↦ {s : I | (A.q s, d.t) ∈ U}) (fun _ ↦ h1)
    fun o ↦ by
      change (A.q (d.x o), d.t) ∈ U
      rw [d.q_eq]
      exact hy
  refine ⟨univ, Finset.range j₀, isOpen_univ, mem_univ y, fun _ _ ↦ hy, fun j hj b _ ↦ ?_⟩
  obtain ⟨h2, h3⟩ := hj₀ j (by simpa using hj)
  obtain ⟨w, rfl⟩ := surjective_mk b
  change (d.path j (arm w) (tau w), d.t) ∈ U
  rcases le_total (tau w : ℝ) (1 / 2) with h | h
  · rw [d.path_le j _ h]
    exact h2 _
  · rw [d.path_ge j _ h]
    exact h3 _ _

end Thread

end TopologyByExample.OpenProblems.Resolved.Pinch
