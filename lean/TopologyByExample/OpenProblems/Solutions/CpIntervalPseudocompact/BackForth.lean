/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.TkachukCpOpenProblems

/-!
# A back-and-forth lemma for pseudocomplete spaces

* `isPseudocomplete_of_polishSpace`: every Polish space is
  pseudocomplete in the sense of Oxtoby.
* `exists_eq_of_isPseudocomplete`: let `P` and `Q` be regular
  pseudocomplete spaces with `P` nonempty, and let `φ : P → Y` and `ψ : Q → Y` be continuous maps
  into a metrizable space such that the closure of the image of every nonempty open set has
  nonempty interior, and the range of `ψ` is dense. Then the images of `φ` and `ψ` meet.

The second result is proved by a standard back-and-forth argument of Baire type: one builds,
alternately in `P` and in `Q`, nested sequences of members of the two sequences of `π`-bases
witnessing pseudocompleteness, together with a sequence of open sets of `Y` whose diameters tend
to zero and which both images keep meeting densely. The points of the two intersections then have
the same image. The argument was written out here by the agents; no novelty is claimed. It
replaces the steps of the proof of Theorem 4.3 of A. V. Osipov's arXiv preprint
arXiv:2610.04487v1 that cite V. V. Tkachuk, RACSAM 115 (2021), Theorem 3.3, and results of
Banakh–Hryniv and Banakh–Gabriyelyan; those cited sources were not read.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

noncomputable section

open Set Metric Filter Topology

namespace TopologyByExample.CpIntervalPseudocompact

open OpenProblems.TkachukCpOpenProblems

/-- Every Polish space is pseudocomplete. -/
theorem isPseudocomplete_of_polishSpace {P : Type*} [TopologicalSpace P] [PolishSpace P] :
    IsPseudocomplete P := by
  let _ := TopologicalSpace.upgradeIsCompletelyMetrizable P
  refine ⟨fun n => {U | IsOpen U ∧ U.Nonempty ∧ ∃ x, U ⊆ ball x (1 / ((n : ℝ) + 1))},
    fun n => ⟨fun U hU => ⟨hU.1, hU.2.1⟩, fun V hV hne => ?_⟩, fun U hU hcl => ?_⟩
  · obtain ⟨x, hx⟩ := hne
    obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.1 hV x hx
    have hr : 0 < 1 / ((n : ℝ) + 1) := by positivity
    refine ⟨ball x (min ε (1 / ((n : ℝ) + 1))), ⟨isOpen_ball, ⟨x, mem_ball_self
      (lt_min hε hr)⟩, x, ball_subset_ball (min_le_right _ _)⟩,
      (ball_subset_ball (min_le_left _ _)).trans hball⟩
  · have hanti : Antitone U :=
      antitone_nat_of_succ_le fun n => subset_closure.trans (hcl n)
    choose x hx using fun n => (hU n).2.1
    choose c hc using fun n => (hU n).2.2
    have hdist : ∀ N n, N ≤ n → dist (x n) (x N) < 2 / ((N : ℝ) + 1) := by
      intro N n hNn
      have h1 := hc N (hanti hNn (hx n))
      have h2 := hc N (hx N)
      rw [mem_ball] at h1 h2
      calc dist (x n) (x N) ≤ dist (x n) (c N) + dist (x N) (c N) := dist_triangle_right _ _ _
        _ < 1 / ((N : ℝ) + 1) + 1 / ((N : ℝ) + 1) := add_lt_add h1 h2
        _ = 2 / ((N : ℝ) + 1) := by ring
    have hcauchy : CauchySeq x := by
      refine Metric.cauchySeq_iff'.2 fun ε hε => ?_
      obtain ⟨N, hN⟩ := exists_nat_one_div_lt (half_pos hε)
      refine ⟨N, fun n hn => (hdist N n hn).trans ?_⟩
      have h2 : 2 / ((N : ℝ) + 1) = 2 * (1 / ((N : ℝ) + 1)) := by ring
      linarith
    obtain ⟨a, ha⟩ := cauchySeq_tendsto_of_complete hcauchy
    refine ⟨a, mem_iInter.2 fun n => hcl n (mem_closure_of_tendsto ha ?_)⟩
    exact eventually_atTop.2 ⟨n + 1, fun m hm => hanti hm (hx m)⟩

section BackForth

variable {P Q Y : Type*} [TopologicalSpace P] [TopologicalSpace Q] [TopologicalSpace Y]

/-- A nonempty open set contained in the closure of `s` meets `s`. -/
lemma inter_nonempty_of_subset_closure {O s : Set Y} (hO : IsOpen O) (hne : O.Nonempty)
    (hsub : O ⊆ closure s) : (O ∩ s).Nonempty := by
  obtain ⟨y, hy⟩ := hne
  exact mem_closure_iff.1 (hsub hy) O hO hy

omit [TopologicalSpace P] in
/-- If a nonempty open set `O` lies in the closure of `f '' V`, then `V` meets `f ⁻¹' O`. -/
lemma inter_preimage_nonempty {f : P → Y} {V : Set P} {O : Set Y} (hO : IsOpen O)
    (hne : O.Nonempty) (hsub : O ⊆ closure (f '' V)) : (V ∩ f ⁻¹' O).Nonempty := by
  obtain ⟨y, hyO, v, hv, rfl⟩ := inter_nonempty_of_subset_closure hO hne hsub
  exact ⟨v, hv, hyO⟩

/-- In a regular space, a family of nonempty open sets that is a `π`-base has a member whose
closure lies in any given nonempty open set. -/
lemma exists_mem_closure_subset [RegularSpace P] {B : Set (Set P)}
    (hB : ∀ V : Set P, IsOpen V → V.Nonempty → ∃ U ∈ B, U ⊆ V) {G : Set P} (hG : IsOpen G)
    (hne : G.Nonempty) : ∃ U ∈ B, closure U ⊆ G := by
  obtain ⟨x, hx⟩ := hne
  obtain ⟨t, ht, htc, htG⟩ := exists_mem_nhds_isClosed_subset (hG.mem_nhds hx)
  obtain ⟨U, hUB, hU⟩ := hB (interior t) isOpen_interior ⟨x, mem_interior_iff_mem_nhds.2 ht⟩
  exact ⟨U, hUB, (closure_mono (hU.trans interior_subset)).trans (htc.closure_subset.trans htG)⟩

omit [TopologicalSpace P] in
/-- If `f '' V ⊆ O`, and the interior of the closure of `f '' V` is nonempty,
then that interior meets `O` in a nonempty open set. -/
lemma interior_closure_inter_nonempty {f : P → Y} {V : Set P} {O : Set Y}
    (hVO : f '' V ⊆ O) (hne : (interior (closure (f '' V))).Nonempty) :
    (interior (closure (f '' V)) ∩ O).Nonempty :=
  inter_nonempty_of_subset_closure isOpen_interior hne
    (interior_subset.trans (closure_mono hVO))

/-- The metric version of `exists_eq_of_isPseudocomplete`. -/
theorem exists_eq_of_isPseudocomplete_of_metricSpace {M : Type*} [MetricSpace M]
    [RegularSpace P] [RegularSpace Q] [Nonempty P] (hP : IsPseudocomplete P)
    (hQ : IsPseudocomplete Q) {φ : P → M} {ψ : Q → M} (hφ : Continuous φ) (hψ : Continuous ψ)
    (sdφ : ∀ V : Set P, IsOpen V → V.Nonempty → (interior (closure (φ '' V))).Nonempty)
    (sdψ : ∀ W : Set Q, IsOpen W → W.Nonempty → (interior (closure (ψ '' W))).Nonempty)
    (hψd : Dense (Set.range ψ)) : ∃ p q, φ p = ψ q := by
  obtain ⟨BP, hBP, hBPc⟩ := hP
  obtain ⟨BQ, hBQ, hBQc⟩ := hQ
  -- The invariant at stage `n`.
  let Inv : ℕ → Set P × Set Q × Set M → Prop := fun n t =>
    t.1 ∈ BP n ∧ t.2.1 ∈ BQ n ∧ IsOpen t.2.2 ∧ t.2.2.Nonempty ∧
      t.2.2 ⊆ closure (φ '' t.1) ∧ t.2.2 ⊆ closure (ψ '' t.2.1)
  -- The relation between consecutive stages.
  let Rel : ℕ → Set P × Set Q × Set M → Set P × Set Q × Set M → Prop := fun n t t' =>
    closure t'.1 ⊆ t.1 ∧ closure t'.2.1 ⊆ t.2.1 ∧ φ '' t'.1 ⊆ t.2.2 ∧ ψ '' t'.2.1 ⊆ t.2.2 ∧
      ∃ y, t'.2.2 ⊆ ball y (1 / ((n : ℝ) + 1))
  have init : ∃ t, Inv 0 t := by
    obtain ⟨V, hVB, -⟩ := (hBP 0).2 univ isOpen_univ univ_nonempty
    obtain ⟨hVo, hVne⟩ := (hBP 0).1 V hVB
    set O₁ := interior (closure (φ '' V))
    have hO₁ : (ψ ⁻¹' O₁).Nonempty := by
      obtain ⟨-, ⟨q, rfl⟩, hq⟩ := hψd.exists_mem_open isOpen_interior (sdφ V hVo hVne)
      exact ⟨q, hq⟩
    obtain ⟨W, hWB, hWsub⟩ := (hBQ 0).2 _ (isOpen_interior.preimage hψ) hO₁
    obtain ⟨hWo, hWne⟩ := (hBQ 0).1 W hWB
    have hWO : ψ '' W ⊆ O₁ := image_subset_iff.2 hWsub
    refine ⟨(V, W, interior (closure (ψ '' W)) ∩ O₁), hVB, hWB,
      isOpen_interior.inter isOpen_interior,
      interior_closure_inter_nonempty hWO (sdψ W hWo hWne),
      inter_subset_right.trans interior_subset, inter_subset_left.trans interior_subset⟩
  have step : ∀ n t, Inv n t → ∃ t', Inv (n + 1) t' ∧ Rel n t t' := by
    rintro n ⟨V, W, O⟩ ⟨hVB, hWB, hOo, hOne, hOV, hOW⟩
    obtain ⟨V', hV'B, hV'cl⟩ := exists_mem_closure_subset (hBP (n + 1)).2
      (hVB |> (hBP n).1 V |>.1 |>.inter (hOo.preimage hφ))
      (inter_preimage_nonempty hOo hOne hOV)
    obtain ⟨hV'o, hV'ne⟩ := (hBP (n + 1)).1 V' hV'B
    have hV'O : φ '' V' ⊆ O :=
      image_subset_iff.2 (subset_closure.trans (hV'cl.trans inter_subset_right))
    set O₁ := interior (closure (φ '' V'))
    obtain ⟨y, hy⟩ := interior_closure_inter_nonempty hV'O (sdφ V' hV'o hV'ne)
    have hr : 0 < 1 / ((n : ℝ) + 1) := by positivity
    set O₂ := O₁ ∩ O ∩ ball y (1 / ((n : ℝ) + 1))
    have hO₂o : IsOpen O₂ := (isOpen_interior.inter hOo).inter isOpen_ball
    have hO₂ne : O₂.Nonempty := ⟨y, hy, mem_ball_self hr⟩
    have hO₂O : O₂ ⊆ O := inter_subset_left.trans inter_subset_right
    obtain ⟨W', hW'B, hW'cl⟩ := exists_mem_closure_subset (hBQ (n + 1)).2
      (hWB |> (hBQ n).1 W |>.1 |>.inter (hO₂o.preimage hψ))
      (inter_preimage_nonempty hO₂o hO₂ne (hO₂O.trans hOW))
    obtain ⟨hW'o, hW'ne⟩ := (hBQ (n + 1)).1 W' hW'B
    have hW'O : ψ '' W' ⊆ O₂ :=
      image_subset_iff.2 (subset_closure.trans (hW'cl.trans inter_subset_right))
    refine ⟨(V', W', interior (closure (ψ '' W')) ∩ O₂), ⟨hV'B, hW'B,
      isOpen_interior.inter hO₂o,
      interior_closure_inter_nonempty hW'O (sdψ W' hW'o hW'ne),
      inter_subset_right.trans (inter_subset_left.trans (inter_subset_left.trans
        interior_subset)),
      inter_subset_left.trans interior_subset⟩,
      hV'cl.trans inter_subset_left, hW'cl.trans inter_subset_left, hV'O,
      hW'O.trans hO₂O, y, inter_subset_right.trans inter_subset_right⟩
  -- Build the sequence of stages.
  let next : ∀ n, {t // Inv n t} → {t // Inv (n + 1) t} := fun n s =>
    ⟨Classical.choose (step n s.val s.property),
      (Classical.choose_spec (step n s.val s.property)).1⟩
  let seq : ∀ n, {t // Inv n t} := fun n =>
    Nat.rec ⟨Classical.choose init, Classical.choose_spec init⟩ next n
  have hrel : ∀ n, Rel n (seq n).val (seq (n + 1)).val := fun n =>
    (Classical.choose_spec (step n (seq n).val (seq n).property)).2
  obtain ⟨p, hp⟩ := hBPc (fun n => (seq n).val.1) (fun n => (seq n).property.1)
    fun n => (hrel n).1
  obtain ⟨q, hq⟩ := hBQc (fun n => (seq n).val.2.1) (fun n => (seq n).property.2.1)
    fun n => (hrel n).2.1
  rw [mem_iInter] at hp hq
  refine ⟨p, q, eq_of_forall_dist_le fun ε hε => ?_⟩
  obtain ⟨n, hn⟩ := exists_nat_one_div_lt (half_pos hε)
  obtain ⟨y, hy⟩ := (hrel n).2.2.2.2
  have h1 : φ p ∈ ball y (1 / ((n : ℝ) + 1)) :=
    hy ((hrel (n + 1)).2.2.1 (mem_image_of_mem φ (hp (n + 2))))
  have h2 : ψ q ∈ ball y (1 / ((n : ℝ) + 1)) :=
    hy ((hrel (n + 1)).2.2.2.1 (mem_image_of_mem ψ (hq (n + 2))))
  rw [mem_ball] at h1 h2
  linarith [dist_triangle_right (φ p) (ψ q) y]

/-- Let `P` and `Q` be regular pseudocomplete spaces, `P` nonempty, and let `φ : P → Y` and
`ψ : Q → Y` be continuous maps into a metrizable space such that the closure of the image of each
nonempty open set has nonempty interior. If the range of `ψ` is dense, then some point of `P` and
some point of `Q` have the same image. -/
theorem exists_eq_of_isPseudocomplete [RegularSpace P] [RegularSpace Q]
    [TopologicalSpace.MetrizableSpace Y] [Nonempty P] (hP : IsPseudocomplete P)
    (hQ : IsPseudocomplete Q) {φ : P → Y} {ψ : Q → Y} (hφ : Continuous φ) (hψ : Continuous ψ)
    (sdφ : ∀ V : Set P, IsOpen V → V.Nonempty → (interior (closure (φ '' V))).Nonempty)
    (sdψ : ∀ W : Set Q, IsOpen W → W.Nonempty → (interior (closure (ψ '' W))).Nonempty)
    (hψd : Dense (Set.range ψ)) : ∃ p q, φ p = ψ q := by
  let _ := TopologicalSpace.metrizableSpaceMetric Y
  exact exists_eq_of_isPseudocomplete_of_metricSpace hP hQ hφ hψ sdφ sdψ hψd

end BackForth

end TopologyByExample.CpIntervalPseudocompact
