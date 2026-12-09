/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.SeparateContinuity.Basic
public import Mathlib.Analysis.SpecificLimits.Basic
public import Mathlib.Topology.Instances.Int
public import Mathlib.Topology.UniformSpace.Real

/-!
# Products of complete metric spaces are `Δ`-nonmeager

We show that the product `∀ i, M i` of an arbitrary family of nonempty complete (pseudo)metric
spaces, with the product topology, is `Δ`-nonmeager (`deltaNonmeager_pi`). In particular every
power `I → ℝ` of the real line and every power `I → ℤ` of the discrete space of integers is
`Δ`-nonmeager, for an index set `I` of any cardinality.

The argument is a direct one, written for this file, without topological games. Given a
neighbourhood assignment `P` such that every nonempty open set `W` contains nonempty open sets
`A`, `B` with `y ∉ P x` for all `x ∈ A`, `y ∈ B`, we build a decreasing sequence of basic open
cylinders `O n` (each restricting finitely many coordinates to balls) and points `w n ∈ O n`
such that `O (n + 1) ⊆ A n` and `w n ∈ B n`, where `A n`, `B n ⊆ O n` are the sets given for
`W = O n`. The point `w n` agrees with a fixed base point off the coordinates used so far, the
radii tend to zero and the centres of the balls are nested, so by completeness the centres
converge coordinatewise to a point `x` lying in every `O n`, and `w n → x` in the product
topology. Since `P x` is a neighbourhood of `x`, some `w n` lies in `P x` although `x ∈ A n` and
`w n ∈ B n`, a contradiction. The argument is in the spirit of the `Σ`-product argument of
Moors and of Reznichenko's theorem that products of Čech-complete spaces are `Δ`-Baire.

## Main results

* `exists_distCylinder_subset`: every open set of the product contains a basic cylinder
  around each of its points.
* `deltaNonmeager_pi`: a product of nonempty complete pseudometric spaces is `Δ`-nonmeager.
* `deltaNonmeager_pi_real`, `deltaNonmeager_pi_int`: the powers `I → ℝ` and `I → ℤ` are
  `Δ`-nonmeager.

## References

* W. B. Moors, *Any semitopological group that is homeomorphic to a product of Čech-complete
  spaces is a topological group*, Set-Valued Var. Anal. 21 (2013) 627–633, Example 1.
* E. Reznichenko, *Continuity of the inverse*, Moscow Univ. Math. Bull. 77 (2022) 199–203,
  Theorem 3 (products of Čech-complete spaces are `Δ`-Baire; proved there with topological
  games).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.SeparateContinuity

/-- A finite family of positive reals has a positive lower bound. -/
theorem exists_pos_le_of_finset {α : Type*} (s : Finset α) (f : α → ℝ)
    (hf : ∀ a ∈ s, 0 < f a) : ∃ δ > 0, ∀ a ∈ s, δ ≤ f a := by
  classical
  induction s using Finset.induction_on with
  | empty => exact ⟨1, one_pos, by simp⟩
  | insert b s _ ih =>
    obtain ⟨δ, hδ, h⟩ := ih fun a ha => hf a (Finset.mem_insert_of_mem ha)
    refine ⟨min δ (f b), lt_min hδ (hf b (Finset.mem_insert_self b s)), fun a ha => ?_⟩
    rcases Finset.mem_insert.1 ha with rfl | ha
    · exact min_le_right _ _
    · exact (min_le_left _ _).trans (h a ha)

variable {ι : Type*} {M : ι → Type*} [∀ i, PseudoMetricSpace (M i)]

/-- The basic cylinder of the points whose coordinates in the finite set `E` lie within `ρ` of
those of `c`. -/
def distCylinder (E : Finset ι) (c : ∀ i, M i) (ρ : ℝ) : Set (∀ i, M i) :=
  {x | ∀ s ∈ E, dist (x s) (c s) < ρ}

/-- A basic cylinder is open. -/
theorem isOpen_distCylinder (E : Finset ι) (c : ∀ i, M i) (ρ : ℝ) :
    IsOpen (distCylinder E c ρ) := by
  have : distCylinder E c ρ = ⋂ s ∈ E, (fun x : ∀ i, M i => x s) ⁻¹' Metric.ball (c s) ρ := by
    ext x
    simp [distCylinder, Metric.mem_ball]
  rw [this]
  exact isOpen_biInter_finset fun s _ => Metric.isOpen_ball.preimage (continuous_apply s)

/-- A cylinder of positive radius contains its centre. -/
theorem mem_distCylinder_self (E : Finset ι) (c : ∀ i, M i) {ρ : ℝ} (hρ : 0 < ρ) :
    c ∈ distCylinder E c ρ := fun s _ => by simpa using hρ

/-- Cylinders shrink when coordinates are added or the radius decreases. -/
theorem distCylinder_mono {E E' : Finset ι} {c : ∀ i, M i} {ρ ρ' : ℝ} (hE : E ⊆ E')
    (hρ : ρ' ≤ ρ) : distCylinder E' c ρ' ⊆ distCylinder E c ρ :=
  fun _ hx s hs => (hx s (hE hs)).trans_le hρ

/-- Every open subset of the product contains a basic cylinder around each of its points. -/
theorem exists_distCylinder_subset {U : Set (∀ i, M i)} (hU : IsOpen U) {x : ∀ i, M i}
    (hx : x ∈ U) : ∃ E : Finset ι, ∃ ε > 0, distCylinder E x ε ⊆ U := by
  obtain ⟨I, u, hu, hIu⟩ := isOpen_pi_iff.1 hU x hx
  have : ∀ i ∈ I, ∃ ε > 0, Metric.ball (x i) ε ⊆ u i := fun i hi =>
    Metric.isOpen_iff.1 (hu i hi).1 _ (hu i hi).2
  choose! ε hε hεu using this
  obtain ⟨δ, hδ, hδε⟩ := exists_pos_le_of_finset I ε hε
  exact ⟨I, δ, hδ, fun y hy => hIu fun i hi =>
    hεu i hi (Metric.mem_ball.2 ((hy i hi).trans_le (hδε i hi)))⟩

/-- A stage of the construction: a basic cylinder given by a finite set of coordinates, a centre
and a positive radius. -/
structure CylinderStage (M : ι → Type*) where
  /-- The finite set of restricted coordinates. -/
  E : Finset ι
  /-- The centre. -/
  c : ∀ i, M i
  /-- The radius. -/
  ρ : ℝ
  /-- The radius is positive. -/
  ρ_pos : 0 < ρ

/-- One step of the construction. If every nonempty open set `W` contains nonempty open sets
`A`, `B` with `y ∉ P x` for `x ∈ A`, `y ∈ B`, then from a stage `S` we get a smaller stage `T`
whose centre is nested in that of `S`, and a point `w` of the cylinder of `S`, equal to `a` off
the coordinates of `T`, with `w ∉ P x` for every `x` in the cylinder of `T`. -/
theorem exists_next_stage (a : ∀ i, M i) (P : (∀ i, M i) → Set (∀ i, M i))
    (H : ∀ W : Set (∀ i, M i), IsOpen W → W.Nonempty → ∃ A B : Set (∀ i, M i),
      IsOpen A ∧ IsOpen B ∧ A.Nonempty ∧ B.Nonempty ∧ A ⊆ W ∧ B ⊆ W ∧
        ∀ x ∈ A, ∀ y ∈ B, y ∉ P x)
    (S : CylinderStage M) :
    ∃ T : CylinderStage M, ∃ w : ∀ i, M i, S.E ⊆ T.E ∧
      (∀ s ∈ S.E, dist (T.c s) (S.c s) + T.ρ < S.ρ) ∧ T.ρ ≤ S.ρ / 2 ∧
      (∀ s ∉ T.E, w s = a s) ∧ w ∈ distCylinder S.E S.c S.ρ ∧
      ∀ x ∈ distCylinder T.E T.c T.ρ, w ∉ P x := by
  classical
  obtain ⟨A, B, hA, hB, ⟨p, hp⟩, ⟨q, hq⟩, hAO, hBO, hAB⟩ :=
    H _ (isOpen_distCylinder S.E S.c S.ρ) ⟨S.c, mem_distCylinder_self _ _ S.ρ_pos⟩
  obtain ⟨J, δ, hδ, hJ⟩ := exists_distCylinder_subset hB hq
  obtain ⟨I, ε, hε, hI⟩ := exists_distCylinder_subset hA hp
  obtain ⟨η, hη, hηle⟩ := exists_pos_le_of_finset S.E (fun s => S.ρ - dist (p s) (S.c s))
    fun s hs => sub_pos.2 (hAO hp s hs)
  obtain ⟨w, hwB, hwa⟩ : ∃ w : ∀ i, M i, w ∈ B ∧ ∀ s ∉ J, w s = a s :=
    ⟨fun s => if s ∈ J then q s else a s, hJ fun s hs => by simp [hs, hδ],
      fun s hs => by simp [hs]⟩
  have hρpos : 0 < min (min ε (S.ρ / 2)) (η / 2) :=
    lt_min (lt_min hε (half_pos S.ρ_pos)) (half_pos hη)
  refine ⟨⟨S.E ∪ I ∪ J, p, min (min ε (S.ρ / 2)) (η / 2), hρpos⟩, w, ?_, ?_, ?_, ?_,
    hBO hwB, ?_⟩
  · intro s hs
    simp [hs]
  · intro s hs
    have h1 := hηle s hs
    have h2 : min (min ε (S.ρ / 2)) (η / 2) ≤ η / 2 := min_le_right _ _
    dsimp only at h1 ⊢
    linarith
  · exact (min_le_left _ _).trans (min_le_right _ _)
  · intro s hs
    exact hwa s fun h => hs (Finset.mem_union_right _ h)
  · intro x hx hwx
    refine hAB x (hI ?_) w hwB hwx
    exact distCylinder_mono (fun s hs => by simp [hs])
      ((min_le_left _ _).trans (min_le_left _ _)) hx

section Stages

variable {S : ℕ → CylinderStage M}

omit [∀ i, PseudoMetricSpace (M i)] in
/-- The radii of a halving sequence of stages starting at radius at most `1` are at most
`(1 / 2) ^ n`. -/
theorem stage_ρ_le (h0 : (S 0).ρ ≤ 1) (hρ : ∀ n, (S (n + 1)).ρ ≤ (S n).ρ / 2) (n : ℕ) :
    (S n).ρ ≤ (1 / 2) ^ n := by
  induction n with
  | zero => simpa using h0
  | succ n ih =>
    rw [pow_succ]
    linarith [hρ n]

omit [∀ i, PseudoMetricSpace (M i)] in
/-- The radii of a halving sequence of stages tend to zero. -/
theorem tendsto_stage_ρ (h0 : (S 0).ρ ≤ 1) (hρ : ∀ n, (S (n + 1)).ρ ≤ (S n).ρ / 2) :
    Tendsto (fun n => (S n).ρ) atTop (𝓝 0) :=
  squeeze_zero (fun n => (S n).ρ_pos.le) (stage_ρ_le h0 hρ)
    (tendsto_pow_atTop_nhds_zero_of_lt_one (by norm_num) (by norm_num))

/-- The balls of a nested sequence of stages are nested: from stage `m` on, the ball around
`(S k).c s` of radius `(S k).ρ` lies in the closed ball around `(S m).c s` of radius `(S m).ρ`. -/
theorem stage_dist_add_ρ_le (hE : ∀ n, (S n).E ⊆ (S (n + 1)).E)
    (hc : ∀ n, ∀ s ∈ (S n).E, dist ((S (n + 1)).c s) ((S n).c s) + (S (n + 1)).ρ < (S n).ρ)
    {m k : ℕ} (hmk : m ≤ k) {s : ι} (hs : s ∈ (S m).E) :
    dist ((S k).c s) ((S m).c s) + (S k).ρ ≤ (S m).ρ := by
  induction k, hmk using Nat.le_induction with
  | base => simp
  | succ k hmk ih =>
    have hsk : s ∈ (S k).E := monotone_nat_of_le_succ hE hmk hs
    have := hc k s hsk
    have := dist_triangle ((S (k + 1)).c s) ((S k).c s) ((S m).c s)
    linarith

/-- Each restricted coordinate of the centres of a nested sequence of stages with radii tending
to zero is a Cauchy sequence. -/
theorem cauchySeq_stage_c (h0 : (S 0).ρ ≤ 1) (hρ : ∀ n, (S (n + 1)).ρ ≤ (S n).ρ / 2)
    (hE : ∀ n, (S n).E ⊆ (S (n + 1)).E)
    (hc : ∀ n, ∀ s ∈ (S n).E, dist ((S (n + 1)).c s) ((S n).c s) + (S (n + 1)).ρ < (S n).ρ)
    {m : ℕ} {s : ι} (hs : s ∈ (S m).E) : CauchySeq fun n => (S n).c s := by
  rw [Metric.cauchySeq_iff']
  intro ε hε
  obtain ⟨N, hNε, hmN⟩ :=
    (((tendsto_stage_ρ h0 hρ).eventually (gt_mem_nhds hε)).and (eventually_ge_atTop m)).exists
  refine ⟨N, fun n hn => ?_⟩
  have := stage_dist_add_ρ_le hE hc hn (monotone_nat_of_le_succ hE hmN hs)
  linarith [(S n).ρ_pos]

/-- A limit of the centres in a restricted coordinate lies in each closed ball of the stages. -/
theorem dist_limit_le (hE : ∀ n, (S n).E ⊆ (S (n + 1)).E)
    (hc : ∀ n, ∀ s ∈ (S n).E, dist ((S (n + 1)).c s) ((S n).c s) + (S (n + 1)).ρ < (S n).ρ)
    {s : ι} {y : M s} (hy : Tendsto (fun n => (S n).c s) atTop (𝓝 y)) {m : ℕ}
    (hs : s ∈ (S m).E) : dist y ((S m).c s) ≤ (S m).ρ := by
  refine le_of_tendsto (hy.dist tendsto_const_nhds) (eventually_atTop.2 ⟨m, fun k hk => ?_⟩)
  have := stage_dist_add_ρ_le hE hc hk hs
  linarith [(S k).ρ_pos]

/-- The contradiction at the end of the construction: a sequence of stages and points with the
properties produced by `exists_next_stage` cannot exist. -/
theorem false_of_stages [∀ i, CompleteSpace (M i)] (a : ∀ i, M i)
    (P : (∀ i, M i) → Set (∀ i, M i)) (hP : ∀ x, P x ∈ 𝓝 x) (w : ℕ → ∀ i, M i)
    (h0 : (S 0).ρ ≤ 1) (hE : ∀ n, (S n).E ⊆ (S (n + 1)).E)
    (hc : ∀ n, ∀ s ∈ (S n).E, dist ((S (n + 1)).c s) ((S n).c s) + (S (n + 1)).ρ < (S n).ρ)
    (hρ : ∀ n, (S (n + 1)).ρ ≤ (S n).ρ / 2) (hwa : ∀ n, ∀ s ∉ (S (n + 1)).E, w n s = a s)
    (hwO : ∀ n, w n ∈ distCylinder (S n).E (S n).c (S n).ρ)
    (hwP : ∀ n, ∀ x ∈ distCylinder (S (n + 1)).E (S (n + 1)).c (S (n + 1)).ρ, w n ∉ P x) :
    False := by
  have hlim : ∀ s, ∃ y : M s, ((∃ m, s ∈ (S m).E) →
      Tendsto (fun n => (S n).c s) atTop (𝓝 y)) ∧ ((¬ ∃ m, s ∈ (S m).E) → y = a s) := by
    intro s
    by_cases hs : ∃ m, s ∈ (S m).E
    · obtain ⟨m, hm⟩ := hs
      obtain ⟨y, hy⟩ := cauchySeq_tendsto_of_complete (cauchySeq_stage_c h0 hρ hE hc hm)
      exact ⟨y, fun _ => hy, fun h => (h ⟨m, hm⟩).elim⟩
    · exact ⟨a s, fun h => (hs h).elim, fun _ => rfl⟩
  choose x hxlim hxa using hlim
  -- `x` lies in every cylinder.
  have hxO : ∀ m, x ∈ distCylinder (S m).E (S m).c (S m).ρ := by
    intro m s hs
    have h1 := dist_limit_le hE hc (hxlim s ⟨m + 1, hE m hs⟩) (hE m hs)
    have h2 := hc m s hs
    have h3 := dist_triangle (x s) ((S (m + 1)).c s) ((S m).c s)
    linarith
  -- `w n → x` in the product topology.
  have hwx : Tendsto w atTop (𝓝 x) := by
    refine tendsto_pi_nhds.2 fun s => ?_
    by_cases hs : ∃ m, s ∈ (S m).E
    · obtain ⟨m, hm⟩ := hs
      rw [tendsto_iff_dist_tendsto_zero]
      refine squeeze_zero' (Eventually.of_forall fun _ => dist_nonneg)
        (eventually_atTop.2 ⟨m, fun n hn => ?_⟩)
        (by simpa using (tendsto_stage_ρ h0 hρ).const_mul 2)
      have hsn : s ∈ (S n).E := monotone_nat_of_le_succ hE hn hm
      have h1 := hwO n s hsn
      have h2 := dist_limit_le hE hc (hxlim s ⟨m, hm⟩) hsn
      have h3 := dist_triangle_right (w n s) (x s) ((S n).c s)
      change dist (w n s) (x s) ≤ 2 * (S n).ρ
      linarith
    · rw [hxa s hs]
      exact tendsto_const_nhds.congr fun n => (hwa n s fun h => hs ⟨n + 1, h⟩).symm
  obtain ⟨n, hn⟩ := (hwx.eventually (hP x)).exists
  exact hwP n x (hxO (n + 1)) hn

end Stages

/-- An arbitrary product of nonempty complete pseudometric spaces is `Δ`-nonmeager. -/
theorem deltaNonmeager_pi [∀ i, CompleteSpace (M i)] [∀ i, Nonempty (M i)] :
    DeltaNonmeager (∀ i, M i) := by
  intro P hP
  by_contra hcon
  have H : ∀ W : Set (∀ i, M i), IsOpen W → W.Nonempty → ∃ A B : Set (∀ i, M i),
      IsOpen A ∧ IsOpen B ∧ A.Nonempty ∧ B.Nonempty ∧ A ⊆ W ∧ B ⊆ W ∧
        ∀ x ∈ A, ∀ y ∈ B, y ∉ P x := by
    intro W hW hWne
    by_contra hAB
    refine hcon ⟨W, hW, hWne, fun A B hA hB hAne hBne hAW hBW => ?_⟩
    by_contra h
    push Not at h
    exact hAB ⟨A, B, hA, hB, hAne, hBne, hAW, hBW, h⟩
  let a : ∀ i, M i := Classical.arbitrary _
  choose next w hEsub hc hρ hwa hwO hwP using exists_next_stage a P H
  let S : ℕ → CylinderStage M := fun n =>
    Nat.rec ⟨∅, a, 1, one_pos⟩ (fun _ T => next T) n
  exact false_of_stages (S := S) a P hP (fun n => w (S n)) le_rfl (fun n => hEsub (S n))
    (fun n => hc (S n)) (fun n => hρ (S n)) (fun n => hwa (S n)) (fun n => hwO (S n))
    (fun n => hwP (S n))

/-- Every power `I → ℝ` of the real line is `Δ`-nonmeager. -/
theorem deltaNonmeager_pi_real (I : Type*) : DeltaNonmeager (I → ℝ) :=
  deltaNonmeager_pi

/-- Every power `I → ℤ` of the discrete space of integers is `Δ`-nonmeager. -/
theorem deltaNonmeager_pi_int (I : Type*) : DeltaNonmeager (I → ℤ) :=
  deltaNonmeager_pi

end TopologyByExample.SeparateContinuity
