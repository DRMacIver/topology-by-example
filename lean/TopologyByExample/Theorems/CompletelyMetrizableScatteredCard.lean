/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Real.Cardinality
public import Mathlib.Topology.MetricSpace.CantorScheme
public import Mathlib.Topology.Perfect
public import TopologyByExample.Theorems.Disconnectedness

/-!
# Non-scattered completely metrizable spaces have cardinality at least the continuum

Every non-scattered completely metrizable topological space `X` has cardinality at least `𝔠`:
failure of scatteredness yields a nonempty preperfect subset whose closure `P` is a nonempty
perfect set; recursively splitting `P` into disjoint nonempty perfect subsets of diameter at most
`2⁻¹ ^ n` produces a vanishing-diameter disjoint Cantor scheme, whose induced map embeds
`ℕ → Bool` into `X`.

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology Cardinal TopologicalSpace

namespace TopologyByExample

private structure PerfectNode (X : Type*) [TopologicalSpace X] where
  carrier : Set X
  perfect : Perfect carrier
  nonempty : carrier.Nonempty

private structure PerfectSplit {X : Type*} [MetricSpace X] (P : PerfectNode X) (r : ℝ) where
  left : PerfectNode X
  right : PerfectNode X
  left_sub : left.carrier ⊆ P.carrier
  right_sub : right.carrier ⊆ P.carrier
  left_ediam : Metric.ediam left.carrier ≤ ENNReal.ofReal r
  right_ediam : Metric.ediam right.carrier ≤ ENNReal.ofReal r
  disjoint : Disjoint left.carrier right.carrier

private noncomputable def perfectSplit {X : Type*} [MetricSpace X] (P : PerfectNode X)
    (r : ℝ) (hr : 0 < r) : PerfectSplit P r := by
  apply Classical.choice
  obtain ⟨x₀, hx₀⟩ := P.nonempty
  obtain ⟨x₁, ⟨_, hx₁⟩, hne⟩ := preperfect_iff_nhds.1 P.perfect.preperfect x₀ hx₀ Set.univ univ_mem
  have hdist : 0 < dist x₀ x₁ := dist_pos.2 (Ne.symm hne)
  let δ : ℝ := min (r / 4) (dist x₀ x₁ / 4)
  have hδ : 0 < δ := lt_min (by linarith) (by linarith)
  let Q₀ : Set X := closure (Metric.ball x₀ δ ∩ P.carrier)
  let Q₁ : Set X := closure (Metric.ball x₁ δ ∩ P.carrier)
  have hQ₀_perf : Perfect Q₀ :=
    (P.perfect.preperfect.open_inter Metric.isOpen_ball).perfect_closure
  have hQ₁_perf : Perfect Q₁ :=
    (P.perfect.preperfect.open_inter Metric.isOpen_ball).perfect_closure
  have hQ₀_ne : Q₀.Nonempty := ⟨x₀, subset_closure ⟨Metric.mem_ball_self hδ, hx₀⟩⟩
  have hQ₁_ne : Q₁.Nonempty := ⟨x₁, subset_closure ⟨Metric.mem_ball_self hδ, hx₁⟩⟩
  have hQ₀_subP : Q₀ ⊆ P.carrier := P.perfect.isClosed.closure_subset_iff.2 inter_subset_right
  have hQ₁_subP : Q₁ ⊆ P.carrier := P.perfect.isClosed.closure_subset_iff.2 inter_subset_right
  have hQ₀_subB : Q₀ ⊆ Metric.closedBall x₀ δ :=
    Metric.isClosed_closedBall.closure_subset_iff.2
      (inter_subset_left.trans Metric.ball_subset_closedBall)
  have hQ₁_subB : Q₁ ⊆ Metric.closedBall x₁ δ :=
    Metric.isClosed_closedBall.closure_subset_iff.2
      (inter_subset_left.trans Metric.ball_subset_closedBall)
  have hediam : ∀ {x : X} {Q : Set X}, Q ⊆ Metric.closedBall x δ →
      Metric.ediam Q ≤ ENNReal.ofReal r := fun {x} {Q} hsub ↦ by
    refine Metric.ediam_le_of_forall_dist_le fun a ha b hb ↦ ?_
    have ha' : dist a x ≤ δ := Metric.mem_closedBall.1 (hsub ha)
    have hb' : dist b x ≤ δ := Metric.mem_closedBall.1 (hsub hb)
    have htri : dist a b ≤ dist a x + dist x b := dist_triangle a x b
    rw [dist_comm x b] at htri
    have hδr : δ ≤ r / 4 := min_le_left _ _
    linarith
  have hdisj : Disjoint Q₀ Q₁ := by
    refine disjoint_left.2 fun z hz₀ hz₁ ↦ ?_
    have h0 : dist z x₀ ≤ δ := Metric.mem_closedBall.1 (hQ₀_subB hz₀)
    have h1 : dist z x₁ ≤ δ := Metric.mem_closedBall.1 (hQ₁_subB hz₁)
    have htri : dist x₀ x₁ ≤ dist x₀ z + dist z x₁ := dist_triangle x₀ z x₁
    rw [dist_comm x₀ z] at htri
    have hδ2 : δ ≤ dist x₀ x₁ / 4 := min_le_right _ _
    linarith
  exact ⟨⟨⟨Q₀, hQ₀_perf, hQ₀_ne⟩, ⟨Q₁, hQ₁_perf, hQ₁_ne⟩,
    hQ₀_subP, hQ₁_subP, hediam hQ₀_subB, hediam hQ₁_subB, hdisj⟩⟩

private noncomputable def buildScheme {X : Type*} [MetricSpace X] (P₀ : PerfectNode X) :
    List Bool → PerfectNode X
  | [] => P₀
  | b :: l =>
    let sp := perfectSplit (buildScheme P₀ l) ((1 / 2 : ℝ) ^ (l.length + 1)) (by positivity)
    if b then sp.right else sp.left

/-- Every non-scattered completely metrizable space has cardinality at least `𝔠`. -/
theorem continuum_le_cardinal_of_completelyMetrizable_not_scattered {X : Type*}
    [t : TopologicalSpace X] [hCM : IsCompletelyMetrizableSpace X] (hNS : ¬ ScatteredSpace X) :
    𝔠 ≤ #X := by
  obtain ⟨m, rfl, hcomp⟩ := hCM.complete
  let _ : MetricSpace X := m
  have _ : CompleteSpace X := hcomp
  have hPex : ∃ P : Set X, Perfect P ∧ P.Nonempty := by
    by_contra hno
    push Not at hno
    apply hNS
    refine ⟨fun C hC ↦ ?_⟩
    by_contra hCne
    have hne : C.Nonempty := Set.ne_empty_iff_nonempty.1 hCne
    have hP : Perfect (closure C) := hC.perfect_closure
    exact (hne.mono subset_closure).ne_empty (hno (closure C) hP)
  obtain ⟨P₀, hP₀_perf, hP₀_ne⟩ := hPex
  let root : PerfectNode X := ⟨P₀, hP₀_perf, hP₀_ne⟩
  let A : List Bool → Set X := fun l ↦ (buildScheme root l).carrier
  have hA_anti : CantorScheme.Antitone A := fun l b ↦ by
    change (buildScheme root (b :: l)).carrier ⊆ (buildScheme root l).carrier
    dsimp only [buildScheme]
    split_ifs
    · exact (perfectSplit _ _ _).right_sub
    · exact (perfectSplit _ _ _).left_sub
  have hA_cl_anti : CantorScheme.ClosureAntitone A := fun l b ↦ by
    change closure (buildScheme root (b :: l)).carrier ⊆ (buildScheme root l).carrier
    rw [(buildScheme root (b :: l)).perfect.isClosed.closure_eq]
    exact hA_anti l b
  have hA_disj : CantorScheme.Disjoint A := fun l a b hab ↦ by
    cases a <;> cases b
    · exact absurd rfl hab
    · exact (perfectSplit _ _ _).disjoint
    · exact (perfectSplit _ _ _).disjoint.symm
    · exact absurd rfl hab
  have hA_diam : CantorScheme.VanishingDiam A := fun x ↦ by
    have htend : Tendsto (fun n : ℕ ↦ ENNReal.ofReal ((1 / 2 : ℝ) ^ n)) atTop (𝓝 0) := by
      have h0 := ENNReal.continuous_ofReal.continuousAt.tendsto.comp
        (tendsto_pow_atTop_nhds_zero_of_lt_one (by norm_num) (by norm_num : (1 / 2 : ℝ) < 1))
      simpa only [Function.comp_def, ENNReal.ofReal_zero] using h0
    refine tendsto_of_tendsto_of_tendsto_of_le_of_le' tendsto_const_nhds htend
      (Eventually.of_forall fun _ ↦ bot_le) ?_
    refine eventually_atTop.2 ⟨1, fun n hn ↦ ?_⟩
    cases n with
    | zero => omega
    | succ k =>
      have hlen : (PiNat.res x k).length = k := by simp
      have hres : PiNat.res x (k + 1) = x k :: PiNat.res x k := rfl
      rw [hres]
      change Metric.ediam (buildScheme root (x k :: PiNat.res x k)).carrier ≤
        ENNReal.ofReal ((1 / 2 : ℝ) ^ (k + 1))
      conv_rhs => rw [← hlen]
      dsimp only [buildScheme]
      split_ifs
      · exact (perfectSplit (X := X) (buildScheme root (PiNat.res x k)) _ _).right_ediam
      · exact (perfectSplit (X := X) (buildScheme root (PiNat.res x k)) _ _).left_ediam
  have hne_all : ∀ l, (A l).Nonempty := fun l ↦ (buildScheme root l).nonempty
  have hdom : (CantorScheme.inducedMap A).1 = Set.univ :=
    hA_cl_anti.map_of_vanishingDiam hA_diam hne_all
  let f : (ℕ → Bool) → X := fun x ↦
    (CantorScheme.inducedMap A).2 ⟨x, hdom.symm ▸ trivial⟩
  have hf_inj : Function.Injective f := fun x y hxy ↦ by
    have hsub : (⟨x, hdom.symm ▸ trivial⟩ : (CantorScheme.inducedMap A).1) =
        ⟨y, hdom.symm ▸ trivial⟩ := hA_disj.map_injective hxy
    exact congrArg Subtype.val hsub
  have hcard : #(ULift (ℕ → Bool)) ≤ #X :=
    Cardinal.mk_le_of_injective (hf_inj.comp ULift.down_injective)
  simpa using hcard

end TopologyByExample
