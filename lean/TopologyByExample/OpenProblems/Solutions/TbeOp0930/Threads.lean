/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Topology.ContinuousMap.Compact
public import Mathlib.Analysis.SpecificLimits.Basic

/-!
# Compatible points for dense bonding maps

In a complete metric space with continuous self-maps of dense range, one
can satisfy a prescribed dense open condition at each level of the inverse
limit. Choose successive open sets whose images under all earlier finite
compositions are small. The limits of the images obey the equations and
remain in the prescribed sets.

This file was written by Codex (OpenAI's AI model) working under the direction
of Deklan Webster.
-/

@[expose] public section

noncomputable section

open Set Function Topology Filter
namespace TopologyByExample.OpenProblems.Bellamy

variable {E : Type*} [MetricSpace E]
variable (b : ℕ → C(E, E)) (D : ℕ → Set E)

/-- The composite from level `n` to level `i`, extended by the identity for `n < i`. -/
private def project (i : ℕ) : ℕ → C(E, E)
  | 0 => ContinuousMap.id E
  | n + 1 => if i ≤ n then (project i n).comp (b n) else ContinuousMap.id E

private theorem project_self (i : ℕ) (x : E) : project b i i x = x := by
  cases i with
  | zero => rfl
  | succ i => simp [project]

private theorem project_step (i n : ℕ) (h : i ≤ n) (x : E) :
    project b i (n + 1) x = project b i n (b n x) := by
  simp [project, h]

private theorem project_bond (i n : ℕ) (h : i + 1 ≤ n) (x : E) :
    b i (project b (i + 1) n x) = project b i n x := by
  induction n, h using Nat.le_induction generalizing x with
  | base => rw [project_self, project_step b i i le_rfl, project_self]
  | succ n h ih => rw [project_step _ _ _ h, project_step b i n (by omega), ih]

private def Good (n : ℕ) (U : Set E) : Prop :=
  IsOpen U ∧ U.Nonempty ∧ closure U ⊆ D n ∧
    ∀ i ≤ n, ∀ x ∈ U, ∀ y ∈ U, dist (project b i n x) (project b i n y) < 1 / (n + 1 : ℝ)

private theorem good_subset (ho : ∀ n, IsOpen (D n)) (hd : ∀ n, Dense (D n))
    (n : ℕ) {V : Set E} (hV : IsOpen V) (hv : V.Nonempty) :
    ∃ U ⊆ V, Good b D n U := by
  obtain ⟨x, hx, hx'⟩ := (hd n).inter_open_nonempty V hV hv
  let r := 1 / (n + 1 : ℝ) / 2
  let T := ⋂ i ∈ Finset.range (n + 1),
    project b i n ⁻¹' Metric.ball (project b i n x) r
  have hT : IsOpen T := isOpen_biInter_finset fun i _ ↦
    Metric.isOpen_ball.preimage (project b i n).continuous
  have htx : x ∈ T := mem_iInter₂.mpr fun i _ ↦
    Metric.mem_ball_self (show 0 < r by dsimp [r]; positivity)
  obtain ⟨K, hk, hkc, hsub⟩ :=
    exists_mem_nhds_isClosed_subset ((ho n).mem_nhds hx')
  let U := V ∩ (interior K ∩ T)
  refine ⟨U, inter_subset_left, hV.inter (isOpen_interior.inter hT),
    ⟨x, hx, mem_interior_iff_mem_nhds.mpr hk, htx⟩,
    (closure_minimal (show U ⊆ K from fun _ h ↦ interior_subset h.2.1) hkc).trans hsub, ?_⟩
  intro i hi y hy z hz
  have h (a) (ha : a ∈ U) : dist (project b i n a) (project b i n x) < r :=
    mem_iInter₂.mp ha.2.2 i (Finset.mem_range.mpr (by omega))
  exact (dist_triangle_right _ _ (project b i n x)).trans_lt
    ((add_lt_add (h y hy) (h z hz)).trans_eq (add_halves _))

private theorem good_sequence [Nonempty E] (hb : ∀ n, DenseRange (b n))
    (ho : ∀ n, IsOpen (D n)) (hd : ∀ n, Dense (D n)) :
    ∃ U : ℕ → Set E, (∀ n, Good b D n (U n)) ∧
      ∀ n, MapsTo (b n) (U (n + 1)) (U n) := by
  let W (n) := {U : Set E // Good b D n U}
  obtain ⟨U₀, _, h₀⟩ := good_subset b D ho hd 0 isOpen_univ univ_nonempty
  have hstep (n) (U : W n) : ∃ V : W (n + 1), MapsTo (b n) V.val U.val := by
    obtain ⟨x, hx⟩ := (hb n).exists_mem_open U.property.1 U.property.2.1
    obtain ⟨V, hv, hv'⟩ := good_subset b D ho hd (n + 1)
      (U.property.1.preimage (b n).continuous) ⟨x, hx⟩
    exact ⟨⟨V, hv'⟩, hv⟩
  choose step h using hstep
  let U : ∀ n, W n := Nat.rec (motive := W) ⟨U₀, h₀⟩ step
  exact ⟨fun n ↦ (U n).val, fun n ↦ (U n).property, fun n ↦ h n (U n)⟩

/-- A sequence of continuous maps of dense range on a nonempty complete metric
space admits a compatible family meeting prescribed dense open sets. -/
theorem compatible_sequence [Nonempty E] [CompleteSpace E] (hb : ∀ n, DenseRange (b n))
    (ho : ∀ n, IsOpen (D n)) (hd : ∀ n, Dense (D n)) :
    ∃ x : ℕ → E, (∀ n, x n ∈ D n) ∧ ∀ n, b n (x (n + 1)) = x n := by
  obtain ⟨U, hU, hmap⟩ := good_sequence b D hb ho hd
  choose x hx using fun n ↦ (hU n).2.1
  let a (i n) := project b i n (x n)
  have hrep (i n) (hi : i ≤ n) (j) (hj : n ≤ j) (y : E) (hy : y ∈ U j) :
      ∃ z ∈ U n, project b i j y = project b i n z := by
    induction j, hj using Nat.le_induction generalizing y with
    | base => exact ⟨y, hy, rfl⟩
    | succ j hj ih =>
      rw [project_step b i j (hi.trans hj)]
      exact ih _ (hmap j hy)
  have hc (i) : CauchySeq (a i) := by
    rw [Metric.cauchySeq_iff']
    intro ε hε
    obtain ⟨n, hi, hn⟩ := ((eventually_ge_atTop i).and
      (tendsto_one_div_add_atTop_nhds_zero_nat.eventually (gt_mem_nhds hε))).exists
    refine ⟨n, fun j hj ↦ ?_⟩
    obtain ⟨z, hz, he⟩ := hrep i n hi j hj _ (hx j)
    dsimp only [a]
    rw [he]
    exact ((hU n).2.2.2 i hi z hz _ (hx n)).trans hn
  choose y hy using fun i ↦ cauchySeq_tendsto_of_complete (hc i)
  refine ⟨y, ?_, ?_⟩
  · intro i
    apply (hU i).2.2.1
    apply mem_closure_of_tendsto (hy i)
    filter_upwards [eventually_ge_atTop i] with j hj
    obtain ⟨z, hz, he⟩ := hrep i i le_rfl j hj _ (hx j)
    rwa [show a i j = _ from he, project_self]
  · intro i
    have h := ((b i).continuous.tendsto _).comp (hy (i + 1))
    have he : (b i ∘ a (i + 1)) =ᶠ[atTop] a i := by
      filter_upwards [eventually_ge_atTop (i + 1)] with n hn
      exact project_bond b i n hn (x n)
    exact tendsto_nhds_unique (h.congr' he) (hy i)

end TopologyByExample.OpenProblems.Bellamy
