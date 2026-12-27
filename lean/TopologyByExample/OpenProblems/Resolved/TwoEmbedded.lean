/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.PearlTopologyProceedings1

import Mathlib.Analysis.Normed.Lp.lpSpace
import Mathlib.Analysis.Real.Cardinality
import TopologyByExample.OpenProblems.Resolved.SequentialCube

/-!
# A two-embedded subset of a metrizable space that is not `ω`-embedded

Let `Q` be the Cantor cube whose coordinates are the sets of natural numbers. The metrizable space
consists of a convergent sequence for every convergent sequence of `Q`, a point `v A` for every
point `A` of `Q`, and an arc from every term of one of the convergent sequences to the point `v A`
for the corresponding point `A` of `Q`. The continuous functions from this space to a discrete
space correspond to the functions on `Q` that are sequentially continuous.

Let `S` consist of the points `v (U n)`, where `U n` is the family of the sets that contain `n`.
A function from `S` to `{0, 1}` extends to a continuous function on the space, namely a coordinate
function of `Q`. The function with the value `n` at `v (U n)` has no continuous extension, since
sequentially continuous functions on `Q` have only finitely many values. This settles TBE-OP-1051,
a question of R. Levy.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology Function
open scoped ENNReal

namespace TopologyByExample.OpenProblems.Resolved.TwoEmbedded

/-- The Cantor cube with a coordinate for every set of natural numbers. -/
private abbrev Cube : Type := (ℕ → Bool) → Bool

/-- The distances of the terms of the sequences from the centre. -/
private noncomputable def height : C(OnePoint ℕ, ℝ) :=
  OnePoint.continuousMapMkNat (fun n => 1 / ((n : ℝ) + 1) + 1) 1
    (by simpa using (tendsto_one_div_add_atTop_nhds_zero_nat (𝕜 := ℝ)).add_const 1)

private theorem height_pos (j : OnePoint ℕ) : 0 < height j := by
  induction j using OnePoint.rec with
  | infty => exact one_pos
  | coe n =>
    change 0 < 1 / ((n : ℝ) + 1) + 1
    positivity

private theorem height_injective : Injective height := by
  have h (n : ℕ) : height n = 1 / ((n : ℝ) + 1) + 1 := rfl
  have h' : height OnePoint.infty = 1 := rfl
  have hpos (n : ℕ) : 0 < 1 / ((n : ℝ) + 1) := by positivity
  intro i j hij
  induction i using OnePoint.rec with
  | infty =>
    induction j using OnePoint.rec with
    | infty => rfl
    | coe n =>
      rw [h, h'] at hij
      linarith [hpos n]
  | coe m =>
    induction j using OnePoint.rec with
    | infty =>
      rw [h, h'] at hij
      linarith [hpos m]
    | coe n =>
      rw [h, h, add_left_inj, one_div, one_div, inv_inj, add_left_inj, Nat.cast_inj] at hij
      rw [hij]

private theorem isEmbedding_height : IsEmbedding height :=
  (height.continuous.isClosedEmbedding height_injective).isEmbedding

/-- The points of the arcs, given by a sequence, a term and a parameter. -/
private structure Pre : Type where
  /-- The convergent sequence. -/
  seq : C(OnePoint ℕ, Cube)
  /-- The place in the sequence. -/
  idx : OnePoint ℕ
  /-- The parameter in the arc. -/
  par : unitInterval

/-- The bounded functions on a set. -/
private abbrev Bdd (J : Type) : Type := lp (fun _ : J => ℝ) ∞

/-- The position of a point. -/
private noncomputable def pos (p : Pre) : Bdd C(OnePoint ℕ, Cube) × Bdd Cube := by
  classical
  exact (lp.single ∞ p.seq ((1 - p.par) * height p.idx), lp.single ∞ (p.seq p.idx) (p.par : ℝ))

private noncomputable instance : PseudoMetricSpace Pre := .induced pos inferInstance

private theorem isInducing_pos : IsInducing pos := ⟨rfl⟩

private theorem continuous_single {J : Type} [DecidableEq J] (i : J) :
    Continuous fun r : ℝ => (lp.single ∞ i r : Bdd J) :=
  (lp.isometry_single (E := fun _ : J => ℝ) i).continuous

private theorem continuous_eval {J : Type} (i : J) : Continuous fun f : Bdd J => f i := by
  refine continuous_iff_continuousAt.mpr fun f => ?_
  refine tendsto_iff_norm_sub_tendsto_zero.mpr ?_
  refine squeeze_zero (fun _ => norm_nonneg _) (fun g => ?_)
    (tendsto_iff_norm_sub_tendsto_zero.mp (continuous_id.tendsto f))
  exact lp.norm_apply_le_norm (by simp) (g - f) i

private theorem continuous_par (σ : C(OnePoint ℕ, Cube)) (j : OnePoint ℕ) :
    Continuous fun s : unitInterval => (⟨σ, j, s⟩ : Pre) := by
  classical
  refine isInducing_pos.continuous_iff.mpr ?_
  refine Continuous.prodMk ((continuous_single σ).comp 
    (f := fun s : unitInterval => (1 - s) * height j) ?_)
    ((continuous_single (σ j)).comp continuous_subtypeVal)
  fun_prop

private theorem continuous_idx (σ : C(OnePoint ℕ, Cube)) :
    Continuous fun j : OnePoint ℕ => (⟨σ, j, 0⟩ : Pre) := by
  classical
  refine isInducing_pos.continuous_iff.mpr ?_
  have h : (pos ∘ fun j : OnePoint ℕ => (⟨σ, j, 0⟩ : Pre)) =
      fun j => ((lp.single ∞ σ (height j) : Bdd _), (0 : Bdd Cube)) := by
    ext1 j
    simp [pos]
  rw [h]
  exact ((continuous_single σ).comp height.continuous).prodMk continuous_const

/-- The end points of the arcs depend only on the point of the cube. -/
private theorem inseparable_end (σ τ : C(OnePoint ℕ, Cube)) (j i : OnePoint ℕ) (h : σ j = τ i) :
    Inseparable (⟨σ, j, 1⟩ : Pre) ⟨τ, i, 1⟩ := by
  classical
  refine isInducing_pos.inseparable_iff.mp ?_
  rw [show pos ⟨σ, j, 1⟩ = pos ⟨τ, i, 1⟩ by simp [pos, h]]

/-- A continuous function on the cube gives a continuous function on the space. -/
private theorem continuous_comp {Ψ : Cube → Bool} (hΨ : Continuous Ψ) :
    Continuous fun p : Pre => Ψ (p.seq p.idx) := by
  classical
  refine continuous_iff_continuousAt.mpr fun p => ?_
  rw [ContinuousAt, nhds_discrete Bool, tendsto_pure, isInducing_pos.nhds_eq_comap,
    eventually_comap]
  obtain ⟨σ, j, s⟩ := p
  rcases eq_or_ne s 0 with rfl | hs
  · have hp : pos ⟨σ, j, 0⟩ = ((lp.single ∞ σ (height j) : Bdd _), (0 : Bdd Cube)) := by
      simp [pos]
    rw [hp]
    have h1 : ∀ᶠ r in 𝓝 (height j), ∀ i, height i = r → Ψ (σ i) = Ψ (σ j) := by
      rw [← eventually_comap, ← isEmbedding_height.isInducing.nhds_eq_comap]
      have h := (hΨ.comp σ.continuous).continuousAt (x := j)
      rwa [ContinuousAt, nhds_discrete Bool, tendsto_pure] at h
    let x₀ : Bdd C(OnePoint ℕ, Cube) × Bdd Cube := (lp.single ∞ σ (height j), 0)
    have h2 : ContinuousAt (fun x : Bdd C(OnePoint ℕ, Cube) × Bdd Cube => x.1 σ / (1 - ‖x.2‖))
        x₀ := by
      refine ContinuousAt.div ((continuous_eval σ).comp continuous_fst).continuousAt
        (by fun_prop) ?_
      simp [x₀]
    have h3 : x₀.1 σ / (1 - ‖x₀.2‖) = height j := by simp [x₀]
    have h4 : ∀ᶠ x in 𝓝 x₀, 0 < x.1 σ :=
      ((continuous_eval σ).comp continuous_fst).continuousAt.eventually
        (lt_mem_nhds (by simpa [x₀] using height_pos j))
    rw [ContinuousAt, h3] at h2
    filter_upwards [h2.eventually h1, h4] with x hx hx'
    rintro ⟨τ, i, t⟩ rfl
    have h5 : σ = τ := by
      by_contra h
      simp [pos, h] at hx'
    subst h5
    have h6 : 0 < (1 - (t : ℝ)) * height i := by simpa [pos] using hx'
    have h7 : (1 - (t : ℝ)) ≠ 0 := left_ne_zero_of_mul h6.ne'
    refine hx i ?_
    have h8 : ‖(lp.single ∞ (σ i) (t : ℝ) : Bdd Cube)‖ = t := by
      rw [lp.norm_single (by simp), Real.norm_of_nonneg t.property.1]
    simp only [pos, h8, lp.single_apply_self]
    rw [mul_div_cancel_left₀ _ h7]
  · have h1 : ∀ᶠ x in 𝓝 (pos ⟨σ, j, s⟩), 0 < x.2 (σ j) := by
      refine ((continuous_eval (σ j)).comp continuous_snd).continuousAt.eventually
        (lt_mem_nhds ?_)
      simpa [pos] using unitInterval.pos_iff_ne_zero.mpr hs
    filter_upwards [h1] with x hx
    rintro ⟨τ, i, t⟩ rfl
    by_contra h
    have h2 : σ j ≠ τ i := fun h2 => h (by simp only [h2])
    simp [pos, h2] at hx

/-- The families `U n`. -/
private def fam (n : ℕ) : Cube := fun t => t n

/-- The points of the subset. -/
private noncomputable def pt (n : ℕ) : SeparationQuotient Pre :=
  SeparationQuotient.mk ⟨.const _ (fam n), OnePoint.infty, 1⟩

/-- A continuous function with discrete values is given by a function on the cube. -/
private theorem seqLocallyConstant {g : SeparationQuotient Pre → ℕ} (hg : Continuous g) :
    SequentialCube.SeqLocallyConstant fun A : Cube =>
      g (.mk ⟨.const _ A, OnePoint.infty, 1⟩) := by
  intro u a hu
  let σ : C(OnePoint ℕ, Cube) := OnePoint.continuousMapMkNat u a hu
  have h (j : OnePoint ℕ) :
      g (.mk ⟨.const _ (σ j), OnePoint.infty, 1⟩) = g (.mk ⟨σ, j, 0⟩) := by
    have h1 : SeparationQuotient.mk (⟨.const _ (σ j), OnePoint.infty, 1⟩ : Pre) = .mk ⟨σ, j, 1⟩ :=
      SeparationQuotient.mk_eq_mk.mpr (inseparable_end _ _ _ _ rfl)
    rw [h1]
    exact (hg.comp (SeparationQuotient.continuous_mk.comp
      (continuous_par σ j))).isConst_of_preconnectedSpace 1 0
  have h2 : Continuous fun j => g (.mk ⟨σ, j, 0⟩) :=
    hg.comp (SeparationQuotient.continuous_mk.comp (continuous_idx σ))
  have h3 := (OnePoint.continuous_iff_from_nat _).mp h2
  rw [nhds_discrete, tendsto_pure] at h3
  filter_upwards [h3] with k hk
  exact (h k).trans (hk.trans (h OnePoint.infty).symm)

/-- **TBE-OP-1051.** There is a metrizable space with a subset `S` such that every continuous
function from `S` to `{0, 1}` extends to a continuous function on the space, but some continuous
function from `S` to `ℕ` has no continuous extension. -/
theorem op1051 : PearlTopologyProceedings1.PearlO13MetricSpaceTwoEmbeddedNotOmegaEmbedZfc := by
  classical
  have hext (f : ℕ → Bool) : ∃ g : SeparationQuotient Pre → Bool, Continuous g ∧
      ∀ n, g (pt n) = f n := by
    have h := continuous_comp (Ψ := fun A => A f) (continuous_apply f)
    exact ⟨SeparationQuotient.lift _ fun _ _ h' => (h'.map h).eq,
      SeparationQuotient.continuous_lift_iff.mpr h, fun n => rfl⟩
  have hinj : Injective pt := by
    intro m n hmn
    by_contra h
    obtain ⟨g, -, hg⟩ := hext fun k => decide (k = n)
    have h1 := hg m
    rw [hmn, hg n] at h1
    simp [h] at h1
  refine ⟨SeparationQuotient Pre, inferInstance, range pt, inferInstance, fun f hf => ?_, ?_⟩
  · obtain ⟨g, hg, h⟩ := hext fun n => f ⟨pt n, n, rfl⟩
    refine ⟨g, hg, ?_⟩
    rintro ⟨_, n, rfl⟩
    exact h n
  · intro h
    let f (x : range pt) : ℕ := x.property.choose
    have hf (n : ℕ) (hn : pt n ∈ range pt) : f ⟨pt n, hn⟩ = n := hinj hn.choose_spec
    have hcont : Continuous f := by
      refine continuous_iff_continuousAt.mpr ?_
      rintro ⟨_, n, rfl⟩
      rw [ContinuousAt, nhds_discrete ℕ, tendsto_pure]
      obtain ⟨g, hg, h1⟩ := hext fun k => decide (k = n)
      have h2 : ∀ᶠ x : range pt in 𝓝 ⟨pt n, n, rfl⟩, g x = g (pt n) := by
        have h3 := (hg.comp continuous_subtypeVal).continuousAt (x := (⟨pt n, n, rfl⟩ : range pt))
        rwa [ContinuousAt, nhds_discrete Bool, tendsto_pure] at h3
      filter_upwards [h2]
      rintro ⟨_, m, rfl⟩ hm
      rw [hf m ⟨m, rfl⟩, hf n ⟨n, rfl⟩]
      simpa [h1] using hm
    obtain ⟨g, hg, h1⟩ := h f hcont
    obtain ⟨G, hG, h2⟩ := SequentialCube.exists_finite_support
      (Cardinal.cantorFunction_injective (c := 1 / 3) (by norm_num) (by norm_num))
      (seqLocallyConstant hg)
    have : Finite G := hG
    obtain ⟨m, n, hmn, h3⟩ :=
      Finite.exists_ne_map_eq_of_infinite fun (n : ℕ) (t : G) => fam n t
    refine hmn ?_
    have h4 := h2 (fam m) (fam n) fun t ht => congrFun h3 ⟨t, ht⟩
    have h5 (k : ℕ) : g (pt k) = k := (h1 ⟨pt k, k, rfl⟩).trans (hf k _)
    exact (h5 m).symm.trans (h4.trans (h5 n))

end TopologyByExample.OpenProblems.Resolved.TwoEmbedded
