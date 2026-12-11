/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.Analysis.SpecificLimits.Basic
public import TopologyByExample.Theorems.PolishSpacesProperties

/-!
# Countable dense homogeneity by uniformly continuous extensions

A complete metric space is countable dense homogeneous if a homeomorphism and
its inverse can be perturbed uniformly by arbitrarily small amounts, keeping
finitely many matches fixed and sending one further point into any dense set.
The proof alternates between the two countable dense sets and takes uniform
limits of the successive homeomorphisms and their inverses.

The back-and-forth proof was written by Gemini (Google DeepMind's AI model, via
Antigravity) under the direction of Lucas Wiman (lucaswiman), and generalized
by Codex (OpenAI's AI model) under his direction.
-/

@[expose] public noncomputable section

namespace TopologyByExample.PolishSpaces

open Set Filter Topology Function

/-- The extension property for an autohomeomorphism with uniformly continuous
forward and inverse maps. -/
def UniformCDHExtensions (X : Type*) [MetricSpace X] : Prop :=
  ∀ (H : X ≃ₜ X), UniformContinuous H → UniformContinuous H.symm →
    ∀ (A : Finset X) {D : Set X}, Dense D →
      ∀ {a : X}, a ∉ A → ∀ {ε : ℝ}, 0 < ε →
        ∃ (H' : X ≃ₜ X) (b : X), UniformContinuous H' ∧ UniformContinuous H'.symm ∧
          b ∈ D ∧ H' a = b ∧ (∀ x ∈ A, H' x = H x) ∧
          (∀ x, dist (H' x) (H x) < ε) ∧ (∀ y, dist (H'.symm y) (H.symm y) < ε)

variable {X : Type*} [MetricSpace X]

/-- State carried through the uniformly continuous back-and-forth construction. -/
private structure UCDHState (X : Type*) [MetricSpace X] (D₁ D₂ : Set X) where
  H : X ≃ₜ X
  hH : UniformContinuous H
  hHinv : UniformContinuous H.symm
  A : Finset X
  B : Finset X
  hAD₁ : ∀ x ∈ A, x ∈ D₁
  hBD₂ : ∀ y ∈ B, y ∈ D₂
  hmap : ∀ x, x ∈ A ↔ H x ∈ B

private theorem ucdh_step_even {D₁ D₂ : Set X}
    (hExtend : UniformCDHExtensions X) (hD₂d : Dense D₂)
    (s : UCDHState X D₁ D₂) {a : X} (haD₁ : a ∈ D₁) (k : ℕ) :
    ∃ s' : UCDHState X D₁ D₂,
      a ∈ s'.A ∧
      (∀ x ∈ s.A, x ∈ s'.A ∧ s'.H x = s.H x) ∧
      (∀ y ∈ s.B, y ∈ s'.B ∧ s'.H.symm y = s.H.symm y) ∧
      (∀ x, dist (s'.H x) (s.H x) ≤ (1 / 2 : ℝ) ^ k) ∧
      (∀ y, dist (s'.H.symm y) (s.H.symm y) ≤ (1 / 2 : ℝ) ^ k) := by
  classical
  by_cases hmem : a ∈ s.A
  · exact ⟨s, hmem, fun _ hx ↦ ⟨hx, rfl⟩, fun _ hy ↦ ⟨hy, rfl⟩,
      fun _ ↦ by simp, fun _ ↦ by simp⟩
  · obtain ⟨H', b, hH', hH'inv, hbD₂, hHa, hfix, hd1, hd2⟩ :=
      hExtend s.H s.hH s.hHinv s.A hD₂d hmem (by positivity : (0 : ℝ) < (1 / 2 : ℝ) ^ k)
    refine ⟨⟨H', hH', hH'inv, insert a s.A, insert b s.B,
      fun x hx ↦ (Finset.mem_insert.1 hx).elim (· ▸ haD₁) (s.hAD₁ x),
      fun y hy ↦ (Finset.mem_insert.1 hy).elim (· ▸ hbD₂) (s.hBD₂ y),
      fun x ↦ ?_⟩, Finset.mem_insert_self a s.A, ?_, ?_, fun x ↦ (hd1 x).le, fun y ↦ (hd2 y).le⟩
    · simp only [Finset.mem_insert]
      constructor
      · rintro (rfl | hxA)
        · exact Or.inl hHa
        · exact Or.inr (by rw [hfix x hxA]; exact (s.hmap x).1 hxA)
      · rintro (hHb | hHB)
        · exact Or.inl (H'.injective (hHb.trans hHa.symm))
        · right
          have hpre : s.H.symm (H' x) ∈ s.A :=
            (s.hmap _).2 (by simpa using hHB)
          have h3 := hfix (s.H.symm (H' x)) hpre
          simp only [Homeomorph.apply_symm_apply] at h3
          exact H'.injective h3.symm ▸ hpre
    · intro x hxA
      exact ⟨Finset.mem_insert_of_mem hxA, hfix x hxA⟩
    · intro y hyB
      refine ⟨Finset.mem_insert_of_mem hyB, ?_⟩
      have hxA : s.H.symm y ∈ s.A := (s.hmap _).2 (by simpa using hyB)
      have h1 := hfix (s.H.symm y) hxA
      simp only [Homeomorph.apply_symm_apply] at h1
      exact H'.injective (by simpa using h1.symm)

private theorem ucdh_step_odd {D₁ D₂ : Set X}
    (hExtend : UniformCDHExtensions X) (hD₁d : Dense D₁)
    (s : UCDHState X D₁ D₂) {b : X} (hbD₂ : b ∈ D₂) (k : ℕ) :
    ∃ s' : UCDHState X D₁ D₂,
      b ∈ s'.B ∧
      (∀ x ∈ s.A, x ∈ s'.A ∧ s'.H x = s.H x) ∧
      (∀ y ∈ s.B, y ∈ s'.B ∧ s'.H.symm y = s.H.symm y) ∧
      (∀ x, dist (s'.H x) (s.H x) ≤ (1 / 2 : ℝ) ^ k) ∧
      (∀ y, dist (s'.H.symm y) (s.H.symm y) ≤ (1 / 2 : ℝ) ^ k) := by
  let sFlip : UCDHState X D₂ D₁ :=
    ⟨s.H.symm, s.hHinv, s.hH, s.B, s.A, s.hBD₂, s.hAD₁,
      fun y ↦ by
        have := (s.hmap (s.H.symm y)).symm
        simpa using this⟩
  obtain ⟨t, hbA, hfixA, hfixB, hd1, hd2⟩ := ucdh_step_even hExtend hD₁d sFlip hbD₂ k
  refine ⟨⟨t.H.symm, t.hHinv, t.hH, t.B, t.A, t.hBD₂, t.hAD₁,
    fun x ↦ by
      have := (t.hmap (t.H.symm x)).symm
      simpa using this⟩, hbA, hfixB, hfixA, hd2, hd1⟩

private theorem dist_le_two_mul_half_pow {f : ℕ → X → X}
    (hstep : ∀ n x, dist (f (n + 1) x) (f n x) ≤ (1 / 2 : ℝ) ^ n) :
    ∀ m d x, dist (f m x) (f (m + d) x) ≤ 2 * (1 / 2 : ℝ) ^ m * (1 - (1 / 2 : ℝ) ^ d) := by
  intro m d
  induction d with
  | zero => intro x; simp
  | succ d ih =>
    intro x
    have h1 := ih x
    have h2 : dist (f (m + d) x) (f (m + d + 1) x) ≤ (1 / 2 : ℝ) ^ (m + d) := by
      rw [dist_comm]; exact hstep (m + d) x
    calc dist (f m x) (f (m + (d + 1)) x)
        ≤ dist (f m x) (f (m + d) x) + dist (f (m + d) x) (f (m + d + 1) x) :=
          dist_triangle _ _ _
      _ ≤ 2 * (1 / 2 : ℝ) ^ m * (1 - (1 / 2 : ℝ) ^ d) + (1 / 2 : ℝ) ^ (m + d) :=
          add_le_add h1 h2
      _ = 2 * (1 / 2 : ℝ) ^ m * (1 - (1 / 2 : ℝ) ^ (d + 1)) := by
          rw [pow_add, pow_succ]; ring

private theorem exists_uniform_limit [CompleteSpace X] {f : ℕ → X → X}
    (hcont : ∀ n, Continuous (f n))
    (hstep : ∀ n x, dist (f (n + 1) x) (f n x) ≤ (1 / 2 : ℝ) ^ n) :
    ∃ g : X → X, Continuous g ∧
      (∀ x, Tendsto (fun n ↦ f n x) atTop (𝓝 (g x))) ∧
      (∀ m x, dist (f m x) (g x) ≤ 2 * (1 / 2 : ℝ) ^ m) := by
  have hbound : ∀ m n x, m ≤ n → dist (f m x) (f n x) ≤ 2 * (1 / 2 : ℝ) ^ m := by
    intro m n x hmn
    obtain ⟨d, rfl⟩ := Nat.exists_eq_add_of_le hmn
    have h := dist_le_two_mul_half_pow hstep m d x
    have hpos : (0 : ℝ) ≤ (1 / 2 : ℝ) ^ d := by positivity
    have hmpos : (0 : ℝ) ≤ 2 * (1 / 2 : ℝ) ^ m := by positivity
    nlinarith
  have htend0 : Tendsto (fun m : ℕ ↦ 2 * (1 / 2 : ℝ) ^ m) atTop (𝓝 0) := by
    simpa using (tendsto_pow_atTop_nhds_zero_of_lt_one (by norm_num)
      (by norm_num : (1 / 2 : ℝ) < 1)).const_mul 2
  have hcauchy : ∀ x, CauchySeq (fun n ↦ f n x) := fun x ↦ by
    rw [Metric.cauchySeq_iff]
    intro ε hε
    obtain ⟨N, hN⟩ := (Metric.tendsto_atTop.1 htend0) (ε / 2) (half_pos hε)
    refine ⟨N, fun m hm n hn ↦ ?_⟩
    have hNlt : 2 * (1 / 2 : ℝ) ^ N < ε / 2 := by
      have := hN N le_rfl
      rwa [Real.dist_eq, sub_zero, abs_of_nonneg (by positivity)] at this
    calc dist (f m x) (f n x) ≤ dist (f N x) (f m x) + dist (f N x) (f n x) := by
          rw [dist_comm (f N x) (f m x)]; exact dist_triangle _ _ _
      _ ≤ 2 * (1 / 2 : ℝ) ^ N + 2 * (1 / 2 : ℝ) ^ N :=
          add_le_add (hbound N m x hm) (hbound N n x hn)
      _ < ε / 2 + ε / 2 := add_lt_add hNlt hNlt
      _ = ε := add_halves ε
  choose g hg using fun x ↦ cauchySeq_tendsto_of_complete (hcauchy x)
  have hlim_bound : ∀ m x, dist (f m x) (g x) ≤ 2 * (1 / 2 : ℝ) ^ m := fun m x ↦
    le_of_tendsto (tendsto_const_nhds.dist (hg x))
      (eventually_atTop.2 ⟨m, fun n hn ↦ hbound m n x hn⟩)
  have hg_cont : Continuous g := by
    rw [Metric.continuous_iff]
    intro x ε hε
    obtain ⟨m, hm⟩ := (Metric.tendsto_atTop.1 htend0) (ε / 3) (by linarith)
    have hmlt : 2 * (1 / 2 : ℝ) ^ m < ε / 3 := by
      have := hm m le_rfl
      rwa [Real.dist_eq, sub_zero, abs_of_nonneg (by positivity)] at this
    obtain ⟨δ, hδpos, hδ⟩ := (Metric.continuous_iff.1 (hcont m)) x (ε / 3) (by linarith)
    refine ⟨δ, hδpos, fun y hy ↦ ?_⟩
    have h1 : dist (g y) (f m y) ≤ 2 * (1 / 2 : ℝ) ^ m := by
      rw [dist_comm]; exact hlim_bound m y
    calc dist (g y) (g x) ≤ dist (g y) (f m y) + dist (f m y) (g x) := dist_triangle _ _ _
      _ ≤ dist (g y) (f m y) + (dist (f m y) (f m x) + dist (f m x) (g x)) :=
          add_le_add le_rfl (dist_triangle _ _ _)
      _ < ε := by linarith [hδ y hy, hlim_bound m x]
  exact ⟨g, hg_cont, hg, hlim_bound⟩

/-- Uniformly continuous extensions on finite matched sets give countable dense homogeneity
in a complete metric space. -/
theorem cdh_of_uniformExtensions [CompleteSpace X] [Nonempty X]
    (hExtend : UniformCDHExtensions X) : CountableDenseHomogeneousSpace X := by
  refine ⟨fun D₁ D₂ hD₁c hD₁d hD₂c hD₂d ↦ ?_⟩
  have hD₁ne : D₁.Nonempty := hD₁d.nonempty_iff.2 ‹Nonempty X›
  have hD₂ne : D₂.Nonempty := hD₂d.nonempty_iff.2 ‹Nonempty X›
  have _ : Countable D₁ := hD₁c.to_subtype
  have _ : Nonempty D₁ := hD₁ne.to_subtype
  have _ : Countable D₂ := hD₂c.to_subtype
  have _ : Nonempty D₂ := hD₂ne.to_subtype
  obtain ⟨e₁, he₁⟩ := exists_surjective_nat D₁
  obtain ⟨e₂, he₂⟩ := exists_surjective_nat D₂
  let init : UCDHState X D₁ D₂ :=
    ⟨Homeomorph.refl _, uniformContinuous_id, uniformContinuous_id, ∅, ∅,
      fun _ h ↦ (Finset.notMem_empty _ h).elim,
      fun _ h ↦ (Finset.notMem_empty _ h).elim, fun _ ↦ Iff.rfl⟩
  let step : ℕ → UCDHState X D₁ D₂ → UCDHState X D₁ D₂ := fun k s ↦
    if k % 2 = 0 then
      (ucdh_step_even hExtend hD₂d s (e₁ (k / 2)).property k).choose
    else
      (ucdh_step_odd hExtend hD₁d s (e₂ (k / 2)).property k).choose
  let S : ℕ → UCDHState X D₁ D₂ := Nat.rec init step
  have hstep_props : ∀ k,
      (∀ x ∈ (S k).A, x ∈ (S (k + 1)).A ∧ (S (k + 1)).H x = (S k).H x) ∧
      (∀ y ∈ (S k).B, y ∈ (S (k + 1)).B ∧ (S (k + 1)).H.symm y = (S k).H.symm y) ∧
      (∀ x, dist ((S (k + 1)).H x) ((S k).H x) ≤ (1 / 2 : ℝ) ^ k) ∧
      (∀ y, dist ((S (k + 1)).H.symm y) ((S k).H.symm y) ≤ (1 / 2 : ℝ) ^ k) := by
    intro k
    by_cases hk : k % 2 = 0
    · have hspec := (ucdh_step_even hExtend hD₂d (S k) (e₁ (k / 2)).property k).choose_spec
      simpa only [S, step, hk, ↓reduceIte] using hspec.2
    · have hspec := (ucdh_step_odd hExtend hD₁d (S k) (e₂ (k / 2)).property k).choose_spec
      simpa only [S, step, hk, ↓reduceIte] using hspec.2
  have hA_mono : ∀ {m n x}, m ≤ n → x ∈ (S m).A → x ∈ (S n).A ∧ (S n).H x = (S m).H x := by
    intro m n x hmn hx
    induction n, hmn using Nat.le_induction with
    | base => exact ⟨hx, rfl⟩
    | succ k _ ih =>
      obtain ⟨hxk, hHk⟩ := ih
      obtain ⟨hxk1, hHk1⟩ := (hstep_props k).1 x hxk
      exact ⟨hxk1, hHk1.trans hHk⟩
  have hB_mono : ∀ {m n y}, m ≤ n → y ∈ (S m).B →
      y ∈ (S n).B ∧ (S n).H.symm y = (S m).H.symm y := by
    intro m n y hmn hy
    induction n, hmn using Nat.le_induction with
    | base => exact ⟨hy, rfl⟩
    | succ k _ ih =>
      obtain ⟨hyk, hHk⟩ := ih
      obtain ⟨hyk1, hHk1⟩ := (hstep_props k).2.1 y hyk
      exact ⟨hyk1, hHk1.trans hHk⟩
  obtain ⟨f, hf_cont, hf_lim, hf_bd⟩ := exists_uniform_limit
    (fun k ↦ (S k).H.continuous) (fun k x ↦ (hstep_props k).2.2.1 x)
  obtain ⟨g, hg_cont, hg_lim, hg_bd⟩ := exists_uniform_limit
    (fun k ↦ (S k).H.symm.continuous) (fun k y ↦ (hstep_props k).2.2.2 y)
  have hgf : LeftInverse g f := fun x ↦ by
    apply eq_of_forall_dist_le
    intro ε hε
    have htend0 : Tendsto (fun m : ℕ ↦ 2 * (1 / 2 : ℝ) ^ m) atTop (𝓝 0) := by
      simpa using (tendsto_pow_atTop_nhds_zero_of_lt_one (by norm_num)
        (by norm_num : (1 / 2 : ℝ) < 1)).const_mul 2
    obtain ⟨M₁, hM₁⟩ := (Metric.tendsto_atTop.1 htend0) (ε / 2) (half_pos hε)
    obtain ⟨M₂, hM₂⟩ := (Metric.tendsto_atTop.1 (hg_cont.continuousAt.tendsto.comp (hf_lim x)))
      (ε / 2) (half_pos hε)
    let m := max M₁ M₂
    have h1 : dist (g (f x)) (g ((S m).H x)) < ε / 2 := by
      rw [dist_comm]
      exact hM₂ m (le_max_right _ _)
    have h2 : dist (g ((S m).H x)) x ≤ 2 * (1 / 2 : ℝ) ^ m := by
      have := hg_bd m ((S m).H x)
      simpa [dist_comm] using this
    have h3 : 2 * (1 / 2 : ℝ) ^ m < ε / 2 := by
      have := hM₁ m (le_max_left _ _)
      rwa [Real.dist_eq, sub_zero, abs_of_nonneg (by positivity)] at this
    calc dist (g (f x)) x ≤ dist (g (f x)) (g ((S m).H x)) + dist (g ((S m).H x)) x :=
          dist_triangle _ _ _
      _ ≤ ε / 2 + ε / 2 := add_le_add h1.le (h2.trans h3.le)
      _ = ε := add_halves ε
  have hfg : RightInverse g f := fun y ↦ by
    apply eq_of_forall_dist_le
    intro ε hε
    have htend0 : Tendsto (fun m : ℕ ↦ 2 * (1 / 2 : ℝ) ^ m) atTop (𝓝 0) := by
      simpa using (tendsto_pow_atTop_nhds_zero_of_lt_one (by norm_num)
        (by norm_num : (1 / 2 : ℝ) < 1)).const_mul 2
    obtain ⟨M₁, hM₁⟩ := (Metric.tendsto_atTop.1 htend0) (ε / 2) (half_pos hε)
    obtain ⟨M₂, hM₂⟩ := (Metric.tendsto_atTop.1 (hf_cont.continuousAt.tendsto.comp (hg_lim y)))
      (ε / 2) (half_pos hε)
    let m := max M₁ M₂
    have h1 : dist (f (g y)) (f ((S m).H.symm y)) < ε / 2 := by
      rw [dist_comm]
      exact hM₂ m (le_max_right _ _)
    have h2 : dist (f ((S m).H.symm y)) y ≤ 2 * (1 / 2 : ℝ) ^ m := by
      have := hf_bd m ((S m).H.symm y)
      simpa [dist_comm] using this
    have h3 : 2 * (1 / 2 : ℝ) ^ m < ε / 2 := by
      have := hM₁ m (le_max_left _ _)
      rwa [Real.dist_eq, sub_zero, abs_of_nonneg (by positivity)] at this
    calc dist (f (g y)) y ≤ dist (f (g y)) (f ((S m).H.symm y)) + dist (f ((S m).H.symm y)) y :=
          dist_triangle _ _ _
      _ ≤ ε / 2 + ε / 2 := add_le_add h1.le (h2.trans h3.le)
      _ = ε := add_halves ε
  let H : X ≃ₜ X :=
    { toFun := f, invFun := g, left_inv := hgf, right_inv := hfg,
      continuous_toFun := hf_cont, continuous_invFun := hg_cont }
  refine ⟨H, ?_⟩
  ext y
  simp only [mem_image]
  constructor
  · rintro ⟨x, hxD₁, rfl⟩
    obtain ⟨j, hj⟩ := he₁ ⟨x, hxD₁⟩
    have hmem : x ∈ (S (2 * j + 1)).A := by
      have hspec := (ucdh_step_even hExtend hD₂d (S (2 * j)) (e₁ j).property (2 * j)).choose_spec.1
      have hmod : (2 * j) % 2 = 0 := by omega
      have hdiv : (2 * j) / 2 = j := by omega
      have hval : (e₁ j).val = x := congrArg Subtype.val hj
      rw [← hval]
      simpa [S, step, hmod, hdiv] using hspec
    have hconst : ∀ n ≥ 2 * j + 1, (S n).H x = (S (2 * j + 1)).H x :=
      fun n hn ↦ (hA_mono hn hmem).2
    have hfx : f x = (S (2 * j + 1)).H x :=
      tendsto_nhds_unique (hf_lim x) (tendsto_atTop_of_eventually_const hconst)
    change f x ∈ D₂
    rw [hfx]
    exact (S (2 * j + 1)).hBD₂ _ (((S (2 * j + 1)).hmap x).1 hmem)
  · intro hyD₂
    obtain ⟨j, hj⟩ := he₂ ⟨y, hyD₂⟩
    have hmem : y ∈ (S (2 * j + 2)).B := by
      have hspec :=
        (ucdh_step_odd hExtend hD₁d (S (2 * j + 1)) (e₂ j).property (2 * j + 1)).choose_spec.1
      have hmod : (2 * j + 1) % 2 ≠ 0 := by omega
      have hdiv : (2 * j + 1) / 2 = j := by omega
      have hval : (e₂ j).val = y := congrArg Subtype.val hj
      rw [← hval]
      simpa [S, step, hmod, hdiv] using hspec
    have hconst : ∀ n ≥ 2 * j + 2, (S n).H.symm y = (S (2 * j + 2)).H.symm y :=
      fun n hn ↦ (hB_mono hn hmem).2
    have hgy : g y = (S (2 * j + 2)).H.symm y :=
      tendsto_nhds_unique (hg_lim y) (tendsto_atTop_of_eventually_const hconst)
    refine ⟨g y, ?_, hfg y⟩
    rw [hgy]
    exact (S (2 * j + 2)).hAD₁ _
      (((S (2 * j + 2)).hmap _).2 (by simpa using hmem))

end TopologyByExample.PolishSpaces
