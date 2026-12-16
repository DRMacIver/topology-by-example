/-
Copyright (c) 2026 David R. MacIver, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Deklan Webster
-/
module

public import Mathlib.Analysis.Real.Cardinality
public import Mathlib.Order.Filter.AtTopBot.Archimedean
public import Mathlib.Order.Filter.Cocardinal
public import Mathlib.Topology.MetricSpace.CantorScheme
public import Mathlib.Topology.Order.AtTopBotIxx
import Mathlib.Topology.Order.T5
public import Mathlib.Topology.Perfect
public import Mathlib.Topology.Separation.GDelta
public import Mathlib.Topology.UrysohnsLemma
public import TopologyByExample.Axioms.ConsolidatedPart02
public import TopologyByExample.Operators.Sum
public import TopologyByExample.Spaces.General.Bundle01
public import TopologyByExample.Spaces.OrderAndOrdinal.Bundle01
public import TopologyByExample.Spaces.General.Bundle07
public import TopologyByExample.Spaces.OrderAndOrdinal.Bundle03
public import TopologyByExample.Spaces.CofiniteAndFilter.Bundle04
public import TopologyByExample.Spaces.LongRay
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Spaces.Polish.Bundle05
public import TopologyByExample.Theorems.Compactness.Bundle01
public import TopologyByExample.Theorems.Compactness.Bundle02
public import TopologyByExample.Theorems.Compactness.Bundle03
public import TopologyByExample.Theorems.Connectedness
public import TopologyByExample.Theorems.Disconnectedness
public import TopologyByExample.Theorems.FullNormality
public import TopologyByExample.Theorems.General.Bundle03
public import TopologyByExample.Theorems.KCSquare
public import TopologyByExample.Theorems.MetricAndDimension.Bundle01
public import TopologyByExample.Theorems.Separation.Bundle01
public import TopologyByExample.Theorems.SeparationVariants
public import TopologyByExample.Theorems.SetTheoretic.Bundle04
public import TopologyByExample.Theorems.SmallClasses

/-!
# `TopologyByExample.Theorems.Separation.Bundle02`

Consolidated from 13 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Theorems.ChainFullNormality
section _Consolidated_001

/-!
# Point-star refinements when open sets form a chain

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Set Topology
namespace TopologyByExample

/-- In a chain of open sets covering a nonempty space, every point-star is the whole space. -/
theorem pointStar_eq_univ_of_hereditarilyConnectedSpace {X : Type*} [TopologicalSpace X]
    [HereditarilyConnectedSpace X] {V : Set (Set X)} (hVo : ∀ v ∈ V, IsOpen v)
    (hV : ⋃₀ V = univ) (x y : X) : ∃ v ∈ V, x ∈ v ∧ y ∈ v := by
  obtain ⟨v, hv, hxv⟩ := mem_sUnion.mp (hV ▸ mem_univ x)
  obtain ⟨w, hw, hyw⟩ := mem_sUnion.mp (hV ▸ mem_univ y)
  rcases HereditarilyConnectedSpace.subset_or_subset (hVo v hv) (hVo w hw) with hvw | hwv
  · exact ⟨w, hw, hvw hxv, hyw⟩
  · exact ⟨v, hv, hxv, hwv hyw⟩

/-- A hereditarily connected fully T₄ space is compact. -/
theorem compactSpace_of_hereditarilyConnectedSpace_of_fullyT4Space
    {X : Type*} [TopologicalSpace X] [HereditarilyConnectedSpace X] [FullyT4Space X] :
    CompactSpace X := by
  classical
  rcases isEmpty_or_nonempty X with hX | hX
  · infer_instance
  let x : X := Classical.choice hX
  refine ⟨isCompact_of_finite_subcover fun U hUo hU ↦ ?_⟩
  obtain ⟨V, hVo, hV, hstar⟩ := FullyT4Space.pointStar_refinement (range U)
    (forall_mem_range.mpr hUo) (by rw [sUnion_range]; exact univ_subset_iff.mp hU)
  obtain ⟨_, ⟨i, rfl⟩, hi⟩ := hstar x
  refine ⟨{i}, fun y _ ↦ mem_iUnion₂.mpr ⟨i, Finset.mem_singleton_self i, ?_⟩⟩
  obtain ⟨v, hv, hxv, hyv⟩ := pointStar_eq_univ_of_hereditarilyConnectedSpace hVo hV x y
  exact hi v hv hxv hyv

end TopologyByExample

end

end _Consolidated_001

-- Source: TopologyByExample.Theorems.CompletelyMetrizableScatteredCard
section _Consolidated_002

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

end

end _Consolidated_002

-- Source: TopologyByExample.Theorems.EventuallyConstantFunctionallyHausdorff
section _Consolidated_003

/-!
# Eventually constant functions `ω₁ → ℕ∞` form a functionally Hausdorff space

The space `TopologyByExample.EventuallyConstantOmegaOneENat.Pt` of eventually constant functions
`ω₁ → ℕ∞` is functionally Hausdorff, since the identity onto the topology of pointwise
convergence, a subspace of a product of copies of the completely regular space `ℕ∞`, is a
continuous injection.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.EventuallyConstantOmegaOneENat

/-- The space of eventually constant functions `ω₁ → ℕ∞` is functionally Hausdorff. -/
theorem functionallyHausdorffSpace : FunctionallyHausdorffSpace Pt :=
  FunctionallyHausdorffSpace.of_injective_continuous (Y := OmegaOne → ℕ∞)
    (fun _ _ h ↦ Pt.ext h) continuous_val

end TopologyByExample.EventuallyConstantOmegaOneENat

end

end _Consolidated_003

-- Source: TopologyByExample.Theorems.FleissnerAronszajnNormal
section _Consolidated_004

/-!
# Fleissner: under `MA(ℵ₁)` special Aronszajn trees are normal

An `ω₁`-tree with the tree topology (a point `t` has the neighbourhoods `(s, t]`, `s < t`) is
*special* when it carries a colouring `col : T → ℕ` taking different values at comparable points.
Fleissner proved that under `MA(ℵ₁)` every Aronszajn tree is normal; we prove this for special trees
(`IsSpecialTree.normalSpace_of_martinsAxiom`). Every subset of a special tree is a `G_δ`
(`IsSpecialTree.isGδ`), so under `MA(ℵ₁)` a special tree is perfectly normal and hence, by Dowker's
theorem, countably paracompact (`IsSpecialTree.countablyParacompactSpace_of_martinsAxiom`).

The basic neighbourhoods are `B n t = {s ≤ t | n < col x for all x ∈ [s, t)}`, which are
intervals `[low n t, t]`. Fleissner's poset consists of finite assignments `t ↦ n` on the union of
two disjoint closed sets `H, K` whose `H`-side and `K`-side neighbourhoods (together with `H` and
`K`) are disjoint. The source (Todorcevic's chapter of the *Handbook of Set-Theoretic Topology*,
Thm 5.13) only says that a Δ-system argument gives the countable chain condition; the argument
here is our own: after a Δ-system and a reduction to conditions with the same behaviour on the
root, two conditions whose remaining points are pairwise incomparable are compatible
(`Cond.compatible_of_roles`), and such a pair exists in any uncountable family because the tree has
no uncountable chain (`IsSpecialTree.exists_pair_incomparable`, through a uniform ultrafilter on
the index set).

We also assume that a point at a limit height is determined by the points below it; without this
the tree topology is not Hausdorff.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology Cardinal

namespace TopologyByExample.SpecialAronszajn

/-- A special `ω₁`-tree: heights in `ω₁` strictly increasing along the order, predecessors at every
lower height and linearly ordered, countable levels, a colouring `col` that differs on comparable
points, and points at limit heights determined by their predecessors. -/
structure IsSpecialTree {T : Type} [PartialOrder T] (ht : T → OmegaOne) (col : T → ℕ) : Prop where
  ht_lt : ∀ ⦃s t : T⦄, s < t → ht s < ht t
  exists_pred : ∀ (t : T) (β : OmegaOne), β < ht t → ∃ s < t, ht s = β
  lin : ∀ ⦃t a b : T⦄, a < t → b < t → a ≤ b ∨ b ≤ a
  countable_level : ∀ α : OmegaOne, (ht ⁻¹' {α}).Countable
  col_ne : ∀ ⦃s t : T⦄, s < t → col s ≠ col t
  eq_of_pred : ∀ ⦃x y : T⦄, ht x = ht y → (∀ s, s < x → s < y) → (∃ s, s < x) →
    (∀ s < x, ∃ z, s < z ∧ z < x) → x = y

/-- The tree topology: `U` is open when each of its points is minimal or has some `(s, t]` inside
`U`. -/
def IsTreeTopology (T : Type) [PartialOrder T] [TopologicalSpace T] : Prop :=
  ∀ U : Set T, IsOpen U ↔ ∀ t ∈ U, (∀ s, ¬ s < t) ∨ ∃ s < t, {x | s < x ∧ x ≤ t} ⊆ U

/-- The tree topology on a partial order in which the predecessors of each point are linearly
ordered. -/
@[instance_reducible]
def treeTopology (T : Type) [PartialOrder T]
    (lin : ∀ ⦃t a b : T⦄, a < t → b < t → a ≤ b ∨ b ≤ a) : TopologicalSpace T where
  IsOpen U := ∀ t ∈ U, (∀ s, ¬ s < t) ∨ ∃ s < t, {x | s < x ∧ x ≤ t} ⊆ U
  isOpen_univ t _ := by
    by_cases hmin : ∀ s, ¬ s < t
    · exact Or.inl hmin
    · push Not at hmin
      obtain ⟨s, hs⟩ := hmin
      exact Or.inr ⟨s, hs, subset_univ _⟩
  isOpen_inter U V hU hV t ht := by
    rcases hU t ht.1 with hmin | ⟨s, hs, hsU⟩
    · exact Or.inl hmin
    rcases hV t ht.2 with hmin | ⟨s', hs', hs'V⟩
    · exact Or.inl hmin
    rcases lin hs hs' with hss' | hs's
    · exact Or.inr ⟨s', hs', fun x hx ↦
        ⟨hsU ⟨hss'.trans_lt hx.1, hx.2⟩, hs'V hx⟩⟩
    · exact Or.inr ⟨s, hs, fun x hx ↦ ⟨hsU hx, hs'V ⟨hs's.trans_lt hx.1, hx.2⟩⟩⟩
  isOpen_sUnion S hS t ht := by
    obtain ⟨U, hUS, htU⟩ := mem_sUnion.1 ht
    rcases hS U hUS t htU with hmin | ⟨s, hs, hsU⟩
    · exact Or.inl hmin
    · exact Or.inr ⟨s, hs, hsU.trans (subset_sUnion_of_mem hUS)⟩

theorem isTreeTopology_treeTopology (T : Type) [PartialOrder T]
    (lin : ∀ ⦃t a b : T⦄, a < t → b < t → a ≤ b ∨ b ≤ a) :
    @IsTreeTopology T _ (treeTopology T lin) := fun _ ↦ Iff.rfl

variable {T : Type} [PartialOrder T] {ht : T → OmegaOne} {col : T → ℕ}

/-- The basic neighbourhood `B n t`: the points `s ≤ t` such that every `x ∈ [s, t)` has colour
above `n`. -/
def B (col : T → ℕ) (n : ℕ) (t : T) : Set T := {s | s ≤ t ∧ ∀ x, s ≤ x → x < t → n < col x}

theorem mem_B_self (n : ℕ) (t : T) : t ∈ B col n t :=
  ⟨le_rfl, fun _ hx hxt ↦ absurd (lt_of_le_of_lt hx hxt) (lt_irrefl _)⟩

namespace IsSpecialTree

variable (h : IsSpecialTree ht col)
include h

theorem ht_le {s t : T} (hst : s ≤ t) : ht s ≤ ht t := by
  rcases hst.eq_or_lt with rfl | hlt
  · exact le_rfl
  · exact (h.ht_lt hlt).le

theorem le_total_of_le {t a b : T} (ha : a ≤ t) (hb : b ≤ t) : a ≤ b ∨ b ≤ a := by
  rcases ha.eq_or_lt with rfl | ha'
  · exact Or.inr hb
  rcases hb.eq_or_lt with rfl | hb'
  · exact Or.inl ha
  exact h.lin ha' hb'

/-- Every chain is countable. -/
theorem countable_of_isChain {S : Set T} (hS : ∀ x ∈ S, ∀ y ∈ S, x ≤ y ∨ y ≤ x) : S.Countable := by
  refine MapsTo.countable_of_injOn (mapsTo_univ col S) (fun x hx y hy hxy ↦ ?_) countable_univ
  by_contra hne
  rcases hS x hx y hy with hle | hle
  · exact h.col_ne (lt_of_le_of_ne hle hne) hxy
  · exact h.col_ne (lt_of_le_of_ne hle (Ne.symm hne)) hxy.symm

/-- Only finitely many points below `t` have colour at most `n`. -/
theorem finite_lt_col_le (t : T) (n : ℕ) : {x | x < t ∧ col x ≤ n}.Finite := by
  refine Finite.of_finite_image (f := col) ((finite_Iic n).subset ?_) fun x hx y hy hxy ↦ ?_
  · rintro _ ⟨x, hx, rfl⟩
    exact hx.2
  · by_contra hne
    rcases h.lin hx.1 hy.1 with hle | hle
    · exact h.col_ne (lt_of_le_of_ne hle hne) hxy
    · exact h.col_ne (lt_of_le_of_ne hle (Ne.symm hne)) hxy.symm

/-- The points of `B (col s) y` lie above `s`, for `s < y`. -/
theorem lt_of_mem_B_col {s y z : T} (hsy : s < y) (hz : z ∈ B col (col s) y) : s < z := by
  rcases h.le_total_of_le hsy.le hz.1 with hle | hle
  · rcases hle.eq_or_lt with rfl | hlt
    · exact absurd (hz.2 s le_rfl hsy) (lt_irrefl _)
    · exact hlt
  · exact absurd (hz.2 s hle hsy) (lt_irrefl _)

end IsSpecialTree

/-- The least point of `B n t`. -/
def low (ht : T → OmegaOne) (col : T → ℕ) (n : ℕ) (t : T) : T :=
  Function.argminOn ht (B col n t) ⟨t, mem_B_self n t⟩

theorem low_mem_B (n : ℕ) (t : T) : low ht col n t ∈ B col n t :=
  Function.argminOn_mem _ _ _

namespace IsSpecialTree

variable (h : IsSpecialTree ht col)
include h

theorem low_le_of_mem_B {n : ℕ} {t s : T} (hs : s ∈ B col n t) : low ht col n t ≤ s := by
  rcases h.le_total_of_le (low_mem_B (ht := ht) n t).1 hs.1 with hle | hle
  · exact hle
  · rcases hle.eq_or_lt with rfl | hlt
    · exact le_rfl
    · exact (Function.not_lt_argminOn ht (B col n t) hs (h.ht_lt hlt)).elim

omit h in
theorem low_le_self (n : ℕ) (t : T) : low ht col n t ≤ t := (low_mem_B (ht := ht) n t).1

/-- `B n t` is the interval `[low n t, t]`. -/
theorem mem_B_iff {n : ℕ} {t s : T} : s ∈ B col n t ↔ low ht col n t ≤ s ∧ s ≤ t := by
  refine ⟨fun hs ↦ ⟨h.low_le_of_mem_B hs, hs.1⟩, fun ⟨hls, hst⟩ ↦ ⟨hst, fun x hx hxt ↦ ?_⟩⟩
  exact (low_mem_B (ht := ht) n t).2 x (hls.trans hx) hxt

/-- Two basic neighbourhoods meet exactly when the least point of one lies in the other. -/
theorem nonempty_inter_B_iff {n m : ℕ} {t t' : T} :
    (B col n t ∩ B col m t').Nonempty ↔
      low ht col m t' ∈ B col n t ∨ low ht col n t ∈ B col m t' := by
  constructor
  · rintro ⟨z, hz, hz'⟩
    rw [h.mem_B_iff] at hz hz' ⊢
    rw [h.mem_B_iff]
    rcases h.le_total_of_le hz.1 hz'.1 with hle | hle
    · exact Or.inl ⟨hle, hz'.1.trans hz.2⟩
    · exact Or.inr ⟨hle, hz.1.trans hz'.2⟩
  · rintro (hz | hz)
    · exact ⟨_, hz, low_mem_B m t'⟩
    · exact ⟨_, low_mem_B n t, hz⟩

variable [TopologicalSpace T] (htop : IsTreeTopology T)
include htop

theorem isOpen_B (n : ℕ) (t : T) : IsOpen (B col n t) := by
  rw [htop]
  intro y hy
  by_cases hmin : ∀ s, ¬ s < y
  · exact Or.inl hmin
  right
  push Not at hmin
  obtain ⟨s₀, hs₀⟩ := hmin
  set S := {x | x < y ∧ col x ≤ n}
  have hS : S.Finite := h.finite_lt_col_le y n
  obtain ⟨s, hsy, hsS⟩ : ∃ s < y, ∀ z ∈ S, ¬ s < z := by
    rcases S.eq_empty_or_nonempty with hSe | hSne
    · exact ⟨s₀, hs₀, fun z hz ↦ by rw [hSe] at hz; exact hz.elim⟩
    · obtain ⟨a, haS, hmax⟩ := hS.exists_maximalFor ht S hSne
      refine ⟨a, haS.1, fun z hz haz ↦ ?_⟩
      have := hmax hz (h.ht_lt haz).le
      exact absurd (h.ht_lt haz) (not_lt.2 this)
  refine ⟨s, hsy, fun x ⟨hsx, hxy⟩ ↦ ⟨hxy.trans hy.1, fun z hxz hzt ↦ ?_⟩⟩
  by_cases hyz : y ≤ z
  · exact hy.2 z hyz hzt
  have hzy : z < y := by
    rcases h.le_total_of_le hzt.le hy.1 with hle | hle
    · exact lt_of_le_of_ne hle fun hzy ↦ hyz (hzy ▸ le_rfl)
    · exact absurd hle hyz
  by_contra hcol
  exact hsS z ⟨hzy, not_lt.1 hcol⟩ (lt_of_lt_of_le hsx hxz)

theorem exists_B_subset {U : Set T} (hU : IsOpen U) {t : T} (ht : t ∈ U) :
    ∃ n, B col n t ⊆ U := by
  rw [htop] at hU
  rcases hU t ht with hmin | ⟨s, hst, hsub⟩
  · refine ⟨0, fun y hy ↦ ?_⟩
    rcases hy.1.eq_or_lt with rfl | hlt
    · exact ht
    · exact absurd hlt (hmin y)
  · exact ⟨col s, fun y hy ↦ hsub ⟨h.lt_of_mem_B_col hst hy, hy.1⟩⟩

theorem isOpen_iff_B {U : Set T} : IsOpen U ↔ ∀ t ∈ U, ∃ n, B col n t ⊆ U := by
  refine ⟨fun hU t ht ↦ h.exists_B_subset htop hU ht, fun hU ↦ ?_⟩
  choose! m hm using hU
  have : U = ⋃ t ∈ U, B col (m t) t := by
    refine Subset.antisymm (fun t ht ↦ mem_biUnion ht (mem_B_self _ t)) ?_
    exact iUnion₂_subset fun t ht ↦ hm t ht
  rw [this]
  exact isOpen_biUnion fun t ht ↦ h.isOpen_B htop _ t

/-- Basic neighbourhoods are closed. -/
theorem isClosed_B (n : ℕ) (t : T) : IsClosed (B col n t) := by
  rw [← isOpen_compl_iff, h.isOpen_iff_B htop]
  intro y hy
  have key : ∃ m, Disjoint (B col m y) (B col n t) := by
    by_cases hyt : y ≤ t
    · have : ∃ x, y ≤ x ∧ x < t ∧ col x ≤ n := by
        by_contra hne
        push Not at hne
        exact hy ⟨hyt, fun x hx hxt ↦ hne x hx hxt⟩
      obtain ⟨x, hyx, hxt, hx⟩ := this
      exact ⟨0, disjoint_left.2 fun z hz hz' ↦
        absurd (hz'.2 x (hz.1.trans hyx) hxt) (not_lt.2 hx)⟩
    by_cases hs : ∃ s < y, ¬ s ≤ t
    · obtain ⟨s, hsy, hst⟩ := hs
      exact ⟨col s, disjoint_left.2 fun z hz hz' ↦
        hst ((h.lt_of_mem_B_col hsy hz).le.trans hz'.1)⟩
    push Not at hs
    by_cases hty : t < y
    · exact ⟨col t, disjoint_left.2 fun z hz hz' ↦
        lt_irrefl t ((h.lt_of_mem_B_col hty hz).trans_le hz'.1)⟩
    -- `y` is minimal or has an immediate predecessor
    have hiso : (∀ s, ¬ s < y) ∨ ∃ s < y, ∀ z, s < z → ¬ z < y := by
      by_contra hne
      push Not at hne
      obtain ⟨⟨s₀, hs₀⟩, hlim⟩ := hne
      have hle : ht y ≤ ht t := by
        by_contra hlt
        push Not at hlt
        obtain ⟨w, hwy, hw⟩ := h.exists_pred y (ht t) hlt
        rcases (hs w hwy).eq_or_lt with rfl | hwt
        · exact hty hwy
        · exact absurd hw (h.ht_lt hwt).ne
      obtain ⟨v, hvt, hv⟩ : ∃ v ≤ t, ht v = ht y := by
        rcases hle.eq_or_lt with heq | hlt
        · exact ⟨t, le_rfl, heq.symm⟩
        · obtain ⟨v, hvt, hv⟩ := h.exists_pred t (ht y) hlt
          exact ⟨v, hvt.le, hv⟩
      have hyv : y = v := by
        refine h.eq_of_pred hv.symm (fun s hsy ↦ ?_) ⟨s₀, hs₀⟩ hlim
        rcases h.le_total_of_le (hs s hsy) hvt with hsv | hvs
        · exact lt_of_le_of_ne hsv fun hsv' ↦
            absurd (hsv' ▸ h.ht_lt hsy) (by rw [hv]; exact lt_irrefl _)
        · exact absurd (h.ht_le hvs) (not_le.2 (hv ▸ h.ht_lt hsy))
      exact hyt (hyv ▸ hvt)
    rcases hiso with hmin | ⟨s, hsy, hnext⟩
    · refine ⟨0, disjoint_left.2 fun z hz hz' ↦ ?_⟩
      rcases hz.1.eq_or_lt with rfl | hlt
      · exact hy hz'
      · exact hmin z hlt
    · refine ⟨col s, disjoint_left.2 fun z hz hz' ↦ ?_⟩
      have hsz := h.lt_of_mem_B_col hsy hz
      rcases hz.1.eq_or_lt with rfl | hlt
      · exact hy hz'
      · exact hnext z hsz hlt
  obtain ⟨m, hm⟩ := key
  exact ⟨m, fun z hz hz' ↦ disjoint_left.1 hm hz hz'⟩

/-- Every subset of a special tree is a `G_δ`. -/
theorem isGδ (F : Set T) : IsGδ F := by
  have hF : F = ⋂ n : ℕ, ⋃ t ∈ F, B col n t := by
    refine Subset.antisymm (fun y hy ↦ mem_iInter.2 fun n ↦ mem_biUnion hy (mem_B_self n y)) ?_
    intro y hy
    obtain ⟨t, htF, hyt⟩ := mem_iUnion₂.1 (mem_iInter.1 hy (col y))
    rcases hyt.1.eq_or_lt with rfl | hlt
    · exact htF
    · exact absurd (hyt.2 y le_rfl hlt) (lt_irrefl _)
  rw [hF]
  exact IsGδ.iInter fun n ↦ (isOpen_biUnion fun t _ ↦ h.isOpen_B htop n t).isGδ

end IsSpecialTree

/-! ### Uncountable families of finite sets -/

namespace IsSpecialTree

variable (h : IsSpecialTree ht col)
include h

/-- The points of height at most `a` form a countable set. -/
theorem countable_ht_le (a : OmegaOne) : {y : T | ht y ≤ a}.Countable :=
  ((OmegaOne.countable_Iic a).biUnion fun β _ ↦ h.countable_level β).mono fun y hy ↦
    mem_iUnion₂.2 ⟨ht y, hy, rfl⟩

/-- **Incomparable pairs.** In an uncountable family of pairwise disjoint finite subsets of a
special tree, all of the same size, there are two members no point of one of which is comparable
with a point of the other. -/
theorem exists_pair_incomparable {ι : Type} [Uncountable ι] {k : ℕ} (F : ι → Set T)
    (hfin : ∀ i, (F i).Finite) (hcard : ∀ i, (F i).ncard = k)
    (hdisj : ∀ i j, i ≠ j → Disjoint (F i) (F j)) :
    ∃ i j, i ≠ j ∧ ∀ x ∈ F i, ∀ y ∈ F j, ¬ (x ≤ y ∨ y ≤ x) := by
  by_contra hcon
  push Not at hcon
  have hen : ∀ i, ∃ e : Fin k → T, (∀ a, e a ∈ F i) ∧ ∀ x ∈ F i, ∃ a, e a = x := by
    intro i
    have : Finite (F i) := (hfin i).to_subtype
    let eq : F i ≃ Fin k :=
      Finite.equivFinOfCardEq (by rw [Nat.card_coe_set_eq]; exact hcard i)
    exact ⟨fun a ↦ (eq.symm a).val, fun a ↦ (eq.symm a).property,
      fun x hx ↦ ⟨eq ⟨x, hx⟩, by simp⟩⟩
  choose e he hsurj using hen
  have : (Filter.cocountable : Filter ι).NeBot := ⟨fun hb ↦ not_countable_univ (by
    have h0 : (∅ : Set ι) ∈ (Filter.cocountable : Filter ι) := hb ▸ Filter.mem_bot
    simpa using Filter.mem_cocountable.1 h0)⟩
  let U : Ultrafilter ι := Ultrafilter.of (Filter.cocountable : Filter ι)
  have hUunc : ∀ s ∈ U, ¬ s.Countable := by
    intro s hs hc
    have hcs : sᶜ ∈ U := Ultrafilter.of_le _ (Filter.mem_cocountable.2 (by simpa using hc))
    have := (U : Filter ι).inter_mem hs hcs
    rw [inter_compl_self] at this
    exact U.neBot.ne (empty_mem_iff_bot.1 this)
  have hUco : ∀ s : Set ι, sᶜ.Countable → s ∈ U := fun s hs ↦
    Ultrafilter.of_le _ (Filter.mem_cocountable.2 hs)
  -- for each `i`, almost every `j` lies above some fixed pair of positions
  have hpos : ∀ i, ∃ c : Fin k × Fin k, {j | e i c.1 < e j c.2} ∈ U := by
    intro i
    set Low : Set T := ⋃ x ∈ F i, {y | ht y ≤ ht x}
    have hLow : Low.Countable := (hfin i).countable.biUnion fun x _ ↦ h.countable_ht_le (ht x)
    have hAbove : {j | j ≠ i ∧ ∀ x ∈ F i, ∀ y ∈ F j, ht x < ht y} ∈ U := by
      refine hUco _ (((countable_singleton i).union (hLow.biUnion fun y _ ↦
        Subsingleton.countable (s := {j | y ∈ F j}) fun j hj j' hj' ↦ ?_)).mono ?_)
      · by_contra hne
        exact disjoint_left.1 (hdisj j j' hne) hj hj'
      · intro j hj
        simp only [mem_compl_iff, mem_ofPred_eq, not_and_or, not_not] at hj
        rcases hj with hj | hj
        · exact Or.inl hj
        · push Not at hj
          obtain ⟨x, hx, y, hy, hyx⟩ := hj
          exact Or.inr (mem_biUnion (mem_biUnion hx hyx) hy)
    have hsub : {j | j ≠ i ∧ ∀ x ∈ F i, ∀ y ∈ F j, ht x < ht y} ⊆
        ⋃ c ∈ (univ : Set (Fin k × Fin k)), {j | e i c.1 < e j c.2} := by
      rintro j ⟨hji, hhts⟩
      obtain ⟨x, hx, y, hy, hxy⟩ := hcon i j (Ne.symm hji)
      have hlt : x < y := by
        rcases hxy with hxy | hyx
        · exact lt_of_le_of_ne hxy fun hxy' ↦ (hhts x hx y hy).ne (by rw [hxy'])
        · exact absurd (h.ht_le hyx) (not_le.2 (hhts x hx y hy))
      obtain ⟨a, rfl⟩ := hsurj i x hx
      obtain ⟨b, rfl⟩ := hsurj j y hy
      exact mem_biUnion (mem_univ (a, b)) hlt
    obtain ⟨c, -, hc⟩ :=
      (Ultrafilter.finite_biUnion_mem_iff finite_univ).1 (U.mem_of_superset hAbove hsub)
    exact ⟨c, hc⟩
  choose c hc using hpos
  obtain ⟨c₀, hc₀⟩ : ∃ c₀, ¬ (c ⁻¹' {c₀}).Countable := by
    by_contra hne
    push Not at hne
    have : (univ : Set ι).Countable := by
      have : (univ : Set ι) = ⋃ c₀, c ⁻¹' {c₀} := by ext i; simp
      rw [this]
      exact countable_iUnion hne
    exact not_countable_univ this
  apply hc₀
  set S := c ⁻¹' {c₀}
  have hinj : InjOn (fun i ↦ e i c₀.1) S := by
    intro i _ i' _ hii'
    by_contra hne
    exact disjoint_left.1 (hdisj i i' hne) (he i c₀.1)
      (by rw [show e i c₀.1 = e i' c₀.1 from hii']; exact he i' c₀.1)
  refine MapsTo.countable_of_injOn (mapsTo_image _ S) hinj (h.countable_of_isChain ?_)
  rintro _ ⟨i, hi, rfl⟩ _ ⟨i', hi', rfl⟩
  have hi₀ : c i = c₀ := hi
  have hi₀' : c i' = c₀ := hi'
  obtain ⟨j, hj, hj'⟩ := Filter.nonempty_of_mem
    ((U : Filter ι).inter_mem (hi₀ ▸ hc i) (hi₀' ▸ hc i'))
  exact h.lin hj hj'

end IsSpecialTree

/-! ### Fleissner's poset -/

/-- The set covered by the `A`-side of an assignment: `A` together with the neighbourhoods
`B (val t) t` of the points `t ∈ dom ∩ A`. -/
def side (col : T → ℕ) (A : Set T) (dom : Finset T) (val : T → ℕ) : Set T :=
  A ∪ ⋃ t ∈ (↑dom ∩ A : Set T), B col (val t) t

theorem subset_side {A : Set T} {dom : Finset T} {val : T → ℕ} {t : T} (ht : t ∈ dom)
    (htA : t ∈ A) : B col (val t) t ⊆ side col A dom val :=
  fun _ hz ↦ Or.inr (mem_biUnion ⟨ht, htA⟩ hz)

/-- Fleissner's conditions for separating `H` and `K`: finite assignments of basic
neighbourhoods to points of `H ∪ K` whose two sides are disjoint. -/
structure Cond (col : T → ℕ) (H K : Set T) where
  /-- The points that have been assigned a neighbourhood. -/
  dom : Finset T
  /-- The index of the neighbourhood assigned to each point of `dom`. -/
  val : T → ℕ
  sub : ∀ t ∈ dom, t ∈ H ∨ t ∈ K
  good : Disjoint (side col H dom val) (side col K dom val)

namespace Cond

variable {H K : Set T}

instance : Preorder (Cond col H K) where
  le p q := p.dom ⊆ q.dom ∧ ∀ t ∈ p.dom, p.val t = q.val t
  le_refl _ := ⟨subset_rfl, fun _ _ ↦ rfl⟩
  le_trans _ _ _ hpq hqr := ⟨hpq.1.trans hqr.1, fun t ht ↦ (hpq.2 t ht).trans (hqr.2 t (hpq.1 ht))⟩

theorem le_def {p q : Cond col H K} :
    p ≤ q ↔ p.dom ⊆ q.dom ∧ ∀ t ∈ p.dom, p.val t = q.val t := Iff.rfl

theorem side_mono {p q : Cond col H K} (hpq : p ≤ q) (A : Set T) :
    side col A p.dom p.val ⊆ side col A q.dom q.val := by
  rintro z (hz | hz)
  · exact Or.inl hz
  · obtain ⟨t, ⟨htd, htA⟩, hz⟩ := mem_iUnion₂.1 hz
    rw [hpq.2 t htd] at hz
    exact subset_side (hpq.1 htd) htA hz

theorem not_mem_both (p : Cond col H K) {z t t' : T} (ht : t ∈ p.dom) (htH : t ∈ H)
    (ht' : t' ∈ p.dom) (ht'K : t' ∈ K) (hz : z ∈ B col (p.val t) t)
    (hz' : z ∈ B col (p.val t') t') : False :=
  disjoint_left.1 p.good (subset_side ht htH hz) (subset_side ht' ht'K hz')

/-- The empty condition. -/
def empty (hHK : Disjoint H K) : Cond col H K where
  dom := ∅
  val := fun _ ↦ 0
  sub := by simp
  good := by
    simp only [side, Finset.coe_empty, empty_inter, mem_empty_iff_false, iUnion_of_empty,
      iUnion_empty, union_empty]
    exact hHK

/-- Two conditions that agree on their common points and whose crossed sides are disjoint are
compatible. -/
theorem compatible_of {p q : Cond col H K}
    (hagree : ∀ t ∈ p.dom, t ∈ q.dom → p.val t = q.val t)
    (h₁ : Disjoint (side col H p.dom p.val) (side col K q.dom q.val))
    (h₂ : Disjoint (side col H q.dom q.val) (side col K p.dom p.val)) :
    SetTheory.Compatible p q := by
  classical
  let val : T → ℕ := fun t ↦ if t ∈ p.dom then p.val t else q.val t
  have hside : ∀ A : Set T, side col A (p.dom ∪ q.dom) val ⊆
      side col A p.dom p.val ∪ side col A q.dom q.val := by
    rintro A z (hz | hz)
    · exact Or.inl (Or.inl hz)
    · obtain ⟨t, ⟨htd, htA⟩, hz⟩ := mem_iUnion₂.1 hz
      by_cases htp : t ∈ p.dom
      · simp only [val, htp, ite_true] at hz
        exact Or.inl (subset_side htp htA hz)
      · simp only [val, htp, ite_false] at hz
        have htq : t ∈ q.dom := by
          rcases Finset.mem_union.1 htd with h | h
          · exact absurd h htp
          · exact h
        exact Or.inr (subset_side htq htA hz)
  let r : Cond col H K :=
    { dom := p.dom ∪ q.dom
      val := val
      sub := fun t ht ↦ by
        rcases Finset.mem_union.1 ht with h | h
        · exact p.sub t h
        · exact q.sub t h
      good := by
        refine Disjoint.mono (hside H) (hside K) ?_
        refine Disjoint.union_left (Disjoint.union_right p.good h₁)
          (Disjoint.union_right h₂ q.good) }
  refine ⟨r, ⟨Finset.subset_union_left, fun t ht ↦ ?_⟩, ⟨Finset.subset_union_right, fun t ht ↦ ?_⟩⟩
  · change p.val t = if t ∈ p.dom then p.val t else q.val t
    simp [ht]
  · change q.val t = if t ∈ p.dom then p.val t else q.val t
    by_cases htp : t ∈ p.dom
    · simp [htp, hagree t htp ht]
    · simp [htp]

/-- The points relevant to a condition: its domain and the least points of its neighbourhoods. -/
def pts (ht : T → OmegaOne) (p : Cond col H K) : Set T :=
  ↑p.dom ∪ (fun t ↦ low ht col (p.val t) t) '' ↑p.dom

theorem finite_pts (p : Cond col H K) : (p.pts ht).Finite :=
  (p.dom.finite_toSet).union (p.dom.finite_toSet.image _)

end Cond

namespace IsSpecialTree

variable (h : IsSpecialTree ht col) {H K : Set T}
include h

/-- The key step of the countable chain condition: two conditions with the same behaviour on a
common finite set `R` of points, and pairwise incomparable points outside `R`, have disjoint crossed
neighbourhoods. -/
theorem Cond.disjoint_of_roles {p q : Cond col H K} {R : Set T}
    (hdom : ∀ r ∈ R, r ∈ p.dom → r ∈ q.dom ∧ p.val r = q.val r)
    (hdom' : ∀ r ∈ R, r ∈ q.dom → r ∈ p.dom ∧ q.val r = p.val r)
    (hlowH : ∀ r ∈ R, (∃ t ∈ p.dom, t ∈ H ∧ low ht col (p.val t) t = r) →
      ∃ t ∈ q.dom, t ∈ H ∧ low ht col (q.val t) t = r)
    (hlowK : ∀ r ∈ R, (∃ t ∈ q.dom, t ∈ K ∧ low ht col (q.val t) t = r) →
      ∃ t ∈ p.dom, t ∈ K ∧ low ht col (p.val t) t = r)
    (hinc : ∀ x ∈ p.pts ht \ R, ∀ y ∈ q.pts ht \ R, ¬ (x ≤ y ∨ y ≤ x))
    {t t' : T} (htd : t ∈ p.dom) (htH : t ∈ H) (ht'd : t' ∈ q.dom) (ht'K : t' ∈ K) :
    Disjoint (B col (p.val t) t) (B col (q.val t') t') := by
  rw [Set.disjoint_iff_inter_eq_empty, ← not_nonempty_iff_eq_empty, h.nonempty_inter_B_iff]
  have hlowp : low ht col (p.val t) t ∈ p.pts ht := Or.inr (mem_image_of_mem _ htd)
  have hlowq : low ht col (q.val t') t' ∈ q.pts ht := Or.inr (mem_image_of_mem _ ht'd)
  rintro (ha' | ha)
  · set a' := low ht col (q.val t') t'
    by_cases ha'R : a' ∈ R
    · obtain ⟨t'', ht''d, ht''K, hlow⟩ := hlowK a' ha'R ⟨t', ht'd, ht'K, rfl⟩
      exact p.not_mem_both htd htH ht''d ht''K ha' (hlow ▸ low_mem_B _ _)
    by_cases htR : t ∈ R
    · obtain ⟨htq, hval⟩ := hdom t htR htd
      rw [hval] at ha'
      exact q.not_mem_both htq htH ht'd ht'K ha' (low_mem_B _ _)
    exact hinc t ⟨Or.inl htd, htR⟩ a' ⟨hlowq, ha'R⟩ (Or.inr ha'.1)
  · set a := low ht col (p.val t) t
    by_cases haR : a ∈ R
    · obtain ⟨t'', ht''d, ht''H, hlow⟩ := hlowH a haR ⟨t, htd, htH, rfl⟩
      exact q.not_mem_both ht''d ht''H ht'd ht'K (hlow ▸ low_mem_B _ _) ha
    by_cases ht'R : t' ∈ R
    · obtain ⟨ht'p, hval⟩ := hdom' t' ht'R ht'd
      rw [hval] at ha
      exact p.not_mem_both htd htH ht'p ht'K (low_mem_B _ _) ha
    exact hinc a ⟨hlowp, haR⟩ t' ⟨Or.inl ht'd, ht'R⟩ (Or.inl ha.1)

end IsSpecialTree

namespace IsSpecialTree

variable (h : IsSpecialTree ht col) {H K : Set T}
include h

/-- Conditions with the same behaviour on `R` and pairwise incomparable points outside `R` are
compatible. -/
theorem Cond.compatible_of_roles {p q : Cond col H K} {R : Set T}
    (hdom : ∀ r ∈ R, r ∈ p.dom → r ∈ q.dom ∧ p.val r = q.val r)
    (hdom' : ∀ r ∈ R, r ∈ q.dom → r ∈ p.dom ∧ q.val r = p.val r)
    (hlowH : ∀ r ∈ R, (∃ t ∈ p.dom, t ∈ H ∧ low ht col (p.val t) t = r) ↔
      ∃ t ∈ q.dom, t ∈ H ∧ low ht col (q.val t) t = r)
    (hlowK : ∀ r ∈ R, (∃ t ∈ p.dom, t ∈ K ∧ low ht col (p.val t) t = r) ↔
      ∃ t ∈ q.dom, t ∈ K ∧ low ht col (q.val t) t = r)
    (hinc : ∀ x ∈ p.pts ht \ R, ∀ y ∈ q.pts ht \ R, ¬ (x ≤ y ∨ y ≤ x)) :
    SetTheory.Compatible p q := by
  have hinc' : ∀ x ∈ q.pts ht \ R, ∀ y ∈ p.pts ht \ R, ¬ (x ≤ y ∨ y ≤ x) :=
    fun x hx y hy hxy ↦ hinc y hy x hx hxy.symm
  have hcross : ∀ {p q : Cond col H K},
      (∀ r ∈ R, r ∈ p.dom → r ∈ q.dom ∧ p.val r = q.val r) →
      (∀ r ∈ R, r ∈ q.dom → r ∈ p.dom ∧ q.val r = p.val r) →
      (∀ r ∈ R, (∃ t ∈ p.dom, t ∈ H ∧ low ht col (p.val t) t = r) →
        ∃ t ∈ q.dom, t ∈ H ∧ low ht col (q.val t) t = r) →
      (∀ r ∈ R, (∃ t ∈ q.dom, t ∈ K ∧ low ht col (q.val t) t = r) →
        ∃ t ∈ p.dom, t ∈ K ∧ low ht col (p.val t) t = r) →
      (∀ x ∈ p.pts ht \ R, ∀ y ∈ q.pts ht \ R, ¬ (x ≤ y ∨ y ≤ x)) →
      Disjoint (side col H p.dom p.val) (side col K q.dom q.val) := by
    intro p q hd hd' hH hK hi
    have hHq : Disjoint H (side col K q.dom q.val) :=
      q.good.mono_left fun z hz ↦ Or.inl hz
    have hKp : Disjoint (side col H p.dom p.val) K :=
      p.good.mono_right fun z hz ↦ Or.inl hz
    refine Disjoint.union_left hHq (disjoint_iUnion₂_left.2 fun t ⟨htd, htH⟩ ↦ ?_)
    refine Disjoint.union_right ((hKp.mono_left (subset_side htd htH)))
      (disjoint_iUnion₂_right.2 fun t' ⟨ht'd, ht'K⟩ ↦ ?_)
    exact Cond.disjoint_of_roles h hd hd' hH hK hi htd htH ht'd ht'K
  refine Cond.compatible_of (fun t htp htq ↦ ?_) ?_ ?_
  · by_cases htR : t ∈ R
    · exact (hdom t htR htp).2
    · exact absurd (hinc t ⟨Or.inl htp, htR⟩ t ⟨Or.inl htq, htR⟩) (by simp)
  · exact hcross hdom hdom' (fun r hr ↦ (hlowH r hr).1) (fun r hr ↦ (hlowK r hr).2) hinc
  · exact hcross hdom' hdom (fun r hr ↦ (hlowH r hr).2) (fun r hr ↦ (hlowK r hr).1) hinc'

/-- **Fleissner's poset has the countable chain condition.** -/
theorem Cond.ccc : SetTheory.CCC (Cond col H K) := by
  classical
  intro A hA
  by_contra hAc
  let E : Cond col H K → Set T := fun p ↦ p.pts ht
  -- a Δ-system of the point sets
  obtain ⟨A₁, hA₁A, hA₁, R, hRfin, hER⟩ : ∃ A₁ ⊆ A, ¬ A₁.Countable ∧ ∃ R : Set T, R.Finite ∧
      ∀ p ∈ A₁, ∀ q ∈ A₁, p ≠ q → E p ∩ E q ⊆ R := by
    by_cases hI : (E '' A).Countable
    · obtain ⟨e, hemem, he⟩ : ∃ e ∈ E '' A, ¬ (A ∩ E ⁻¹' {e}).Countable := by
        by_contra hne
        push Not at hne
        exact hAc ((hI.biUnion hne).mono fun p hp ↦
          mem_biUnion (x := E p) (mem_image_of_mem E hp)
            (show p ∈ A ∩ E ⁻¹' {E p} from ⟨hp, rfl⟩))
      obtain ⟨p₀, -, rfl⟩ := hemem
      refine ⟨A ∩ E ⁻¹' {E p₀}, inter_subset_left, he, E p₀, p₀.finite_pts, fun p hp q _ _ ↦ ?_⟩
      exact inter_subset_left.trans (le_of_eq hp.2)
    · obtain ⟨C, hCsub, hC, Δ, hΔfin, hΔ⟩ := SetTheory.exists_uncountable_delta_system (E '' A)
        (by rintro _ ⟨p, -, rfl⟩; exact p.finite_pts) hI
      have hσ : ∀ c ∈ C, ∃ p ∈ A, E p = c := fun c hc ↦ hCsub hc
      choose σ hσA hσE using hσ
      let s : C → Cond col H K := fun c ↦ σ c.val c.property
      have hsinj : Function.Injective s := fun c c' hcc' ↦
        Subtype.ext ((hσE c.val c.property).symm.trans
          ((congrArg E hcc').trans (hσE c'.val c'.property)))
      refine ⟨range s, by rintro _ ⟨c, rfl⟩; exact hσA _ _, ?_, Δ, hΔfin, ?_⟩
      · intro hcount
        exact hC (@Function.Injective.countable _ _ hcount
          (fun c : C ↦ (⟨s c, c, rfl⟩ : range s)) fun c c' hcc' ↦
            hsinj (congrArg Subtype.val hcc'))
      · rintro _ ⟨c, rfl⟩ _ ⟨c', rfl⟩ hne
        have hcc' : c.val ≠ c'.val := fun hcc ↦ hne (congrArg s (Subtype.ext hcc))
        rw [hσE, hσE, hΔ c.val c.property c'.val c'.property hcc']
  -- the same behaviour on `R`
  let role : Cond col H K → (R → Option ℕ × Bool × Bool) := fun p r ↦
    (if (r : T) ∈ p.dom then some (p.val r) else none,
      decide (∃ t ∈ p.dom, t ∈ H ∧ low ht col (p.val t) t = r),
      decide (∃ t ∈ p.dom, t ∈ K ∧ low ht col (p.val t) t = r))
  have : Finite R := hRfin.to_subtype
  obtain ⟨ρ, hρ⟩ : ∃ ρ, ¬ (A₁ ∩ role ⁻¹' {ρ}).Countable := by
    by_contra hne
    push Not at hne
    exact hA₁ ((countable_iUnion hne).mono fun p hp ↦
      mem_iUnion.2 ⟨role p, show p ∈ A₁ ∩ role ⁻¹' {role p} from ⟨hp, rfl⟩⟩)
  obtain ⟨k, hk⟩ : ∃ k, ¬ (A₁ ∩ role ⁻¹' {ρ} ∩ {p | (E p \ R).ncard = k}).Countable := by
    by_contra hne
    push Not at hne
    exact hρ ((countable_iUnion hne).mono fun p hp ↦ mem_iUnion.2 ⟨(E p \ R).ncard,
      show p ∈ A₁ ∩ role ⁻¹' {ρ} ∩ {p | (E p \ R).ncard = (E p \ R).ncard} from ⟨hp, rfl⟩⟩)
  set A₃ := A₁ ∩ role ⁻¹' {ρ} ∩ {p | (E p \ R).ncard = k}
  have : Uncountable A₃ := not_countable_iff.1 hk
  obtain ⟨i, j, hij, hinc⟩ := h.exists_pair_incomparable (fun i : A₃ ↦ E i.val \ R)
    (fun i ↦ i.val.finite_pts.sdiff) (fun i ↦ i.property.2) (fun i j hij ↦ disjoint_left.2
      fun x hxi hxj ↦ hxi.2 (hER i.val i.property.1.1 j.val j.property.1.1
        (fun e ↦ hij (Subtype.ext e)) ⟨hxi.1, hxj.1⟩))
  have hne : i.val ≠ j.val := fun e ↦ hij (Subtype.ext e)
  have hrole : role i.val = role j.val := i.property.1.2.trans j.property.1.2.symm
  have hr : ∀ (r : T) (hr : r ∈ R), role i.val ⟨r, hr⟩ = role j.val ⟨r, hr⟩ := fun r hr ↦
    congrFun hrole ⟨r, hr⟩
  refine hA i.val (hA₁A i.property.1.1) j.val (hA₁A j.property.1.1) hne
    (Cond.compatible_of_roles h (R := R) (fun r hrR hri ↦ ?_) (fun r hrR hrj ↦ ?_)
      (fun r hrR ↦ ?_) (fun r hrR ↦ ?_) hinc)
  · have := congrArg Prod.fst (hr r hrR)
    by_cases hrj : r ∈ j.val.dom
    · simp only [role, hri, hrj, ite_true, Option.some.injEq] at this
      exact ⟨hrj, this⟩
    · simp [role, hri, hrj] at this
  · have := congrArg Prod.fst (hr r hrR)
    by_cases hri : r ∈ i.val.dom
    · simp only [role, hri, hrj, ite_true, Option.some.injEq] at this
      exact ⟨hri, this.symm⟩
    · simp [role, hri, hrj] at this
  · exact decide_eq_decide.1 (congrArg (fun x ↦ x.2.1) (hr r hrR))
  · exact decide_eq_decide.1 (congrArg (fun x ↦ x.2.2) (hr r hrR))


/-- A special tree has at most `ℵ₁` points. -/
theorem mk_le_aleph_one : #T ≤ ℵ₁ := by
  have hO : #OmegaOne = ℵ₁ := by
    change #(Ordinal.omega 1 : Ordinal.{0}).ToType = ℵ₁
    rw [Cardinal.mk_toType, Ordinal.card_omega]
  have hmul : ℵ₁ * ℵ₀ = ℵ₁ :=
    Cardinal.mul_eq_left (aleph0_le_aleph 1) (aleph0_le_aleph 1) aleph0_ne_zero
  refine (Cardinal.mk_le_mk_mul_of_mk_preimage_le ht fun α ↦
    Cardinal.le_aleph0_iff_set_countable.2 (h.countable_level α)).trans ?_
  rw [hO, hmul]

variable [TopologicalSpace T] (htop : IsTreeTopology T)
include htop

theorem isClosed_side {A : Set T} (hA : IsClosed A) (dom : Finset T) (val : T → ℕ) :
    IsClosed (side col A dom val) :=
  hA.union ((dom.finite_toSet.inter_of_left A).isClosed_biUnion fun t _ ↦
    h.isClosed_B htop (val t) t)

/-- The conditions defined at a given point of `H ∪ K` are cofinal. -/
theorem Cond.isCofinal_dom (hH : IsClosed H) (hK : IsClosed K) (hHK : Disjoint H K) {t : T}
    (htHK : t ∈ H ∪ K) : IsCofinal {p : Cond col H K | t ∈ p.dom} := by
  classical
  intro p
  by_cases htd : t ∈ p.dom
  · exact ⟨p, htd, le_rfl⟩
  have hval : ∀ (n : ℕ) (A : Set T), t ∉ A →
      side col A (insert t p.dom) (Function.update p.val t n) = side col A p.dom p.val := by
    intro n A htA
    simp only [side, Finset.coe_insert, insert_inter_of_notMem htA]
    congr 1
    refine iUnion₂_congr fun s hs ↦ ?_
    rw [Function.update_of_ne (fun hst ↦ htA (by rw [← hst]; exact hs.2))]
  have hval' : ∀ (n : ℕ) (A : Set T), t ∈ A →
      side col A (insert t p.dom) (Function.update p.val t n) ⊆
        side col A p.dom p.val ∪ B col n t := by
    rintro n A htA z (hz | hz)
    · exact Or.inl (Or.inl hz)
    · obtain ⟨s, ⟨hsd, hsA⟩, hz⟩ := mem_iUnion₂.1 hz
      by_cases hst : s = t
      · subst hst
        rw [Function.update_self] at hz
        exact Or.inr hz
      · rw [Function.update_of_ne hst] at hz
        have hsd' : s ∈ p.dom := by
          rcases Finset.mem_insert.1 hsd with h' | h'
          · exact absurd h' hst
          · exact h'
        exact Or.inl (subset_side hsd' hsA hz)
  have hle : ∀ n, p.dom ⊆ insert t p.dom ∧
      ∀ s ∈ p.dom, p.val s = Function.update p.val t n s := fun n ↦
    ⟨Finset.subset_insert _ _, fun s hs ↦
      (Function.update_of_ne (fun hst ↦ htd (by rw [← hst]; exact hs)) _ _).symm⟩
  rcases htHK with htH | htK
  · have htK : t ∉ K := fun htK ↦ disjoint_left.1 hHK htH htK
    have hnot : t ∉ side col K p.dom p.val := fun hmem ↦
      disjoint_left.1 p.good (Or.inl htH) hmem
    obtain ⟨n, hn⟩ := h.exists_B_subset htop (h.isClosed_side htop hK p.dom p.val).isOpen_compl hnot
    refine ⟨⟨insert t p.dom, Function.update p.val t n, fun s hs ↦ ?_, ?_⟩,
      Finset.mem_insert_self _ _, hle n⟩
    · rcases Finset.mem_insert.1 hs with rfl | hs
      · exact Or.inl htH
      · exact p.sub s hs
    · rw [hval n K htK]
      exact Disjoint.mono_left (hval' n H htH)
        (Disjoint.union_left p.good (subset_compl_iff_disjoint_right.1 hn))
  · have htH : t ∉ H := fun htH ↦ disjoint_left.1 hHK htH htK
    have hnot : t ∉ side col H p.dom p.val := fun hmem ↦
      disjoint_left.1 p.good hmem (Or.inl htK)
    obtain ⟨n, hn⟩ := h.exists_B_subset htop (h.isClosed_side htop hH p.dom p.val).isOpen_compl hnot
    refine ⟨⟨insert t p.dom, Function.update p.val t n, fun s hs ↦ ?_, ?_⟩,
      Finset.mem_insert_self _ _, hle n⟩
    · rcases Finset.mem_insert.1 hs with rfl | hs
      · exact Or.inr htK
      · exact p.sub s hs
    · rw [hval n H htH]
      exact Disjoint.mono_right (hval' n K htK)
        (Disjoint.union_right p.good (subset_compl_iff_disjoint_right.1 hn).symm)

/-- **Fleissner.** Under `MA(ℵ₁)` a special tree is normal. -/
theorem normalSpace_of_martinsAxiom (hMA : SetTheory.MartinsAxiomKappa ℵ₁) : NormalSpace T := by
  refine ⟨fun H K hH hK hHK ↦ ?_⟩
  let D : Set (Set (Cond col H K)) := (fun t ↦ {p | t ∈ p.dom}) '' (H ∪ K)
  have : Nonempty (Cond col H K) := ⟨Cond.empty hHK⟩
  obtain ⟨G, ⟨-, hdir, -⟩, hGD⟩ := (SetTheory.martinsAxiomKappa_iff_cofinal _).1 hMA
    (Cond col H K) (Cond.ccc h) D
    (by rintro _ ⟨t, ht, rfl⟩; exact Cond.isCofinal_dom h htop hH hK hHK ht)
    ((Cardinal.mk_image_le).trans ((Cardinal.mk_set_le _).trans h.mk_le_aleph_one))
  have hpt : ∀ t ∈ H ∪ K, ∃ p ∈ G, t ∈ p.dom := fun t ht ↦ by
    obtain ⟨p, hpG, hpt⟩ := hGD _ (mem_image_of_mem _ ht)
    exact ⟨p, hpG, hpt⟩
  choose! P hPG hPt using hpt
  let U := ⋃ t ∈ H, B col ((P t).val t) t
  let V := ⋃ t ∈ K, B col ((P t).val t) t
  refine ⟨U, V, isOpen_biUnion fun t _ ↦ h.isOpen_B htop _ t,
    isOpen_biUnion fun t _ ↦ h.isOpen_B htop _ t,
    fun t ht ↦ mem_biUnion ht (mem_B_self _ t), fun t ht ↦ mem_biUnion ht (mem_B_self _ t), ?_⟩
  refine disjoint_iUnion₂_left.2 fun t htH ↦ disjoint_iUnion₂_right.2 fun t' ht'K ↦ ?_
  obtain ⟨r, -, hpr, hqr⟩ := hdir _ (hPG t (Or.inl htH)) _ (hPG t' (Or.inr ht'K))
  have h₁ := hpr.2 t (hPt t (Or.inl htH))
  have h₂ := hqr.2 t' (hPt t' (Or.inr ht'K))
  rw [h₁, h₂]
  exact r.good.mono (subset_side (hpr.1 (hPt t (Or.inl htH))) htH)
    (subset_side (hqr.1 (hPt t' (Or.inr ht'K))) ht'K)

/-- Under `MA(ℵ₁)` a special tree is perfectly normal. -/
theorem perfectlyNormalSpace_of_martinsAxiom (hMA : SetTheory.MartinsAxiomKappa ℵ₁) :
    PerfectlyNormalSpace T :=
  { h.normalSpace_of_martinsAxiom htop hMA with closed_gdelta := fun F _ ↦ h.isGδ htop F }

/-- Under `MA(ℵ₁)` a special tree is countably paracompact. -/
theorem countablyParacompactSpace_of_martinsAxiom (hMA : SetTheory.MartinsAxiomKappa ℵ₁) :
    CountablyParacompactSpace T :=
  have := h.perfectlyNormalSpace_of_martinsAxiom htop hMA
  countablyParacompactSpace_of_perfectlyNormalSpace

end IsSpecialTree

end TopologyByExample.SpecialAronszajn

end

end _Consolidated_004

-- Source: TopologyByExample.Theorems.FullNormalityTransfers
section _Consolidated_005

/-!
# Closed-subspace inheritance and a divisor obstruction for fully T₄

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Set Topology
namespace TopologyByExample

/-- Fully T₄ passes to closed embedded subspaces. -/
theorem fullyT4Space_of_isClosedEmbedding {X Y : Type*} [TopologicalSpace X]
    [TopologicalSpace Y] [FullyT4Space Y] {e : X → Y} (he : IsClosedEmbedding e) :
    FullyT4Space X := by
  classical
  refine ⟨fun U hUo hU ↦ ?_⟩
  have hex : ∀ u ∈ U, ∃ u' : Set Y, IsOpen u' ∧ e ⁻¹' u' = u :=
    fun u hu ↦ he.isOpen_iff.1 (hUo u hu)
  choose! g hgo hg using hex
  obtain ⟨V, hVo, hV, hstar⟩ := FullyT4Space.pointStar_refinement
    (insert (range e)ᶜ (g '' U))
    (forall_mem_insert.2 ⟨he.isClosed_range.isOpen_compl, forall_mem_image.2 hgo⟩) (by
      refine eq_univ_of_forall fun y ↦ ?_
      by_cases hy : y ∈ range e
      · obtain ⟨x, rfl⟩ := hy
        obtain ⟨u, hu, hxu⟩ := mem_sUnion.1 (hU ▸ mem_univ x)
        have hxg : x ∈ e ⁻¹' g u := by rw [hg u hu]; exact hxu
        exact mem_sUnion.2 ⟨g u, mem_insert_of_mem _ (mem_image_of_mem _ hu), hxg⟩
      · exact mem_sUnion.2 ⟨_, mem_insert _ _, hy⟩)
  refine ⟨(fun v ↦ e ⁻¹' v) '' V, ?_, ?_, ?_⟩
  · rintro _ ⟨v, hv, rfl⟩
    exact (hVo v hv).preimage he.continuous
  · refine eq_univ_of_forall fun x ↦ ?_
    obtain ⟨v, hv, hxv⟩ := mem_sUnion.1 (hV ▸ mem_univ (e x))
    exact mem_sUnion.2 ⟨e ⁻¹' v, mem_image_of_mem _ hv, hxv⟩
  · intro x
    obtain ⟨u', hu', hsub⟩ := hstar (e x)
    rcases mem_insert_iff.1 hu' with rfl | ⟨u, hu, rfl⟩
    · obtain ⟨v, hv, hxv⟩ := mem_sUnion.1 (hV ▸ mem_univ (e x))
      exact ((hsub v hv hxv hxv) (mem_range_self x)).elim
    · refine ⟨u, hu, ?_⟩
      rintro _ ⟨v, hv, rfl⟩ hx y hy
      have h := hsub v hv hx hy
      change y ∈ e ⁻¹' g u at h
      rwa [hg u hu] at h

/-- The divisor cover cannot have a point-star refinement at two. -/
theorem DivisorTopology.not_fullyT4Space : ¬ FullyT4Space DivisorTopology := by
  intro h
  obtain ⟨V, hVo, hV, hstar⟩ := h.pointStar_refinement (range Iic)
    (by rintro _ ⟨a, rfl⟩; exact DivisorTopology.isOpen_Iic a)
    (eq_univ_of_forall fun x ↦ mem_sUnion.2 ⟨Iic x, mem_range_self x, mem_Iic.2 le_rfl⟩)
  obtain ⟨_, ⟨a, rfl⟩, ha⟩ := hstar DivisorTopology.two
  apply DivisorTopology.infinite_Ici_two
  apply (DivisorTopology.finite_Iic a).subset
  intro x hx
  obtain ⟨v, hv, hxv⟩ := mem_sUnion.1 (hV ▸ mem_univ x)
  have htwo : DivisorTopology.two ∈ v :=
    Topology.IsLowerSet.isOpen_iff_isLowerSet.1 (hVo v hv) hx hxv
  exact ha v hv htwo hxv

/-- Fully T₄ passes to continuous retracts. -/
theorem fullyT4Space_of_retract {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    [FullyT4Space Y] {e : X → Y} {r : Y → X} (he : Continuous e) (hr : Continuous r)
    (hre : Function.LeftInverse r e) : FullyT4Space X := by
  refine ⟨fun U hUo hU ↦ ?_⟩
  obtain ⟨V, hVo, hV, hstar⟩ := FullyT4Space.pointStar_refinement
    ((fun u ↦ r ⁻¹' u) '' U)
    (by rintro _ ⟨u, hu, rfl⟩; exact (hUo u hu).preimage hr) (by
      refine eq_univ_of_forall fun y ↦ ?_
      obtain ⟨u, hu, hyu⟩ := mem_sUnion.mp (hU ▸ mem_univ (r y))
      exact mem_sUnion.mpr ⟨r ⁻¹' u, mem_image_of_mem _ hu, hyu⟩)
  refine ⟨(fun v ↦ e ⁻¹' v) '' V, ?_, ?_, ?_⟩
  · rintro _ ⟨v, hv, rfl⟩
    exact (hVo v hv).preimage he
  · refine eq_univ_of_forall fun x ↦ ?_
    obtain ⟨v, hv, hxv⟩ := mem_sUnion.mp (hV ▸ mem_univ (e x))
    exact mem_sUnion.mpr ⟨e ⁻¹' v, mem_image_of_mem _ hv, hxv⟩
  · intro x
    obtain ⟨_, ⟨u, hu, rfl⟩, hs⟩ := hstar (e x)
    refine ⟨u, hu, ?_⟩
    rintro _ ⟨v, hv, rfl⟩ hx y hy
    have hm := hs v hv hx hy
    change r (e y) ∈ u at hm
    rwa [hre y] at hm

/-- A fully T₄ product has a fully T₄ first factor when the second factor is nonempty. -/
theorem fullyT4Space_of_prod_left {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    [Nonempty Y] [FullyT4Space (X × Y)] : FullyT4Space X := by
  let y : Y := Classical.choice ‹Nonempty Y›
  exact fullyT4Space_of_retract (e := fun x ↦ (x, y)) (r := Prod.fst)
    (continuous_id.prodMk continuous_const) continuous_fst (fun _ ↦ rfl)

/-- A fully T₄ product has a fully T₄ second factor when the first factor is nonempty. -/
theorem fullyT4Space_of_prod_right {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    [Nonempty X] [FullyT4Space (X × Y)] : FullyT4Space Y := by
  let x : X := Classical.choice ‹Nonempty X›
  exact fullyT4Space_of_retract (e := fun y ↦ (x, y)) (r := Prod.snd)
    (continuous_const.prodMk continuous_id) continuous_snd (fun _ ↦ rfl)

/-- The open long ray is not fully T₄ because a closed tail is countably compact but noncompact. -/
theorem OpenLongRay.not_fullyT4Space : ¬ FullyT4Space OpenLongRay := by
  intro h
  let : FullyT4Space (Ici (OpenLongRay.r 0)) :=
    fullyT4Space_of_isClosedEmbedding isClosed_Ici.isClosedEmbedding_subtypeVal
  let : CountablyCompactSpace (Ici (OpenLongRay.r 0)) :=
    isCountablyCompact_iff_countablyCompactSpace.mp (OpenLongRay.isCountablyCompact_Ici _)
  exact not_compactSpace_of_noMaxOrder (X := Ici (OpenLongRay.r 0))
    compactSpace_of_countablyCompactSpace_of_fullyT4Space

/-- A closed copy of the first uncountable ordinal obstructs fully T₄
in the Franklin–Rajagopalan initial space. -/
theorem FranklinRajagopalanInitial.not_fullyT4Space :
    ¬ FullyT4Space FranklinRajagopalanInitial := by
  intro h
  let : FullyT4Space OmegaOne := fullyT4Space_of_isClosedEmbedding
    FranklinRajagopalanInitial.isClosedEmbedding_indexPoint
  exact OmegaOne.not_compactSpace compactSpace_of_countablyCompactSpace_of_fullyT4Space

/-- Both summands of a fully T₄ sum are fully T₄. -/
theorem fullyT4Space_of_sum {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    [FullyT4Space (X ⊕ Y)] : FullyT4Space X ∧ FullyT4Space Y :=
  ⟨fullyT4Space_of_isClosedEmbedding (e := (Sum.inl : X → X ⊕ Y)) IsClosedEmbedding.inl,
    fullyT4Space_of_isClosedEmbedding (e := (Sum.inr : Y → X ⊕ Y)) IsClosedEmbedding.inr⟩

end TopologyByExample

end

end _Consolidated_005

-- Source: TopologyByExample.Theorems.NormalCountablyMetacompact
section _Consolidated_006

/-!
# Countable metacompactness in normal spaces

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Set Topology
namespace TopologyByExample

/-- A normal countably metacompact space is countably paracompact. -/
theorem countablyParacompactSpace_of_normal_countablyMetacompact
    {X : Type*} [TopologicalSpace X] [NormalSpace X] [CountablyMetacompactSpace X] :
    CountablyParacompactSpace X := by
  apply countablyParacompactSpace_of_exists_open_iInter_closure_eq_empty
  intro F hFc hFa hF
  obtain ⟨H, hHo, hFH, hH⟩ :=
    exists_open_supersets_of_countablyMetacompactSpace F hFc hFa hF
  choose G hGo hFG hGH using fun n ↦ normal_exists_closure_subset (hFc n) (hHo n) (hFH n)
  exact ⟨G, hGo, hFG, subset_empty_iff.mp (hH ▸ iInter_mono hGH)⟩

end TopologyByExample

end

end _Consolidated_006

-- Source: TopologyByExample.Theorems.NormalParacompactScattered
section _Consolidated_007

/-!
# Strong connectedness of normal, paracompact, connected, scattered spaces

We prove in ZFC that every normal, paracompact, scattered space is ultranormal (every pair of
disjoint closed subsets is separated by a clopen set). Consequently, every normal, paracompact,
connected, scattered space is strongly connected.

The proof proceeds by transfinite induction on the Cantor–Bendixson height `α` of the space.
For a space `Y` with `iteratedDerivedSet univ α = ∅`, covering `Y` by neighbourhoods isolating
each point at its Cantor–Bendixson stage and taking a locally finite open refinement yields, at
every point `x ∈ Y`, an open neighbourhood `N` whose closure `K = closure N` either has strictly
smaller Cantor–Bendixson height (when `α` is a limit ordinal) or meets the top derived set
`iteratedDerivedSet univ β` in only finitely many points (when `α = β + 1`). In the successor
case, Urysohn's lemma separates any two disjoint closed subsets of `K` by a continuous function
`g : C(K, ℝ)`, a closed subinterval `[r₀, r₃] ⊆ (0, 1)` avoids the finite image of the top
derived set, the induction hypothesis yields a clopen separator in `g ⁻¹' [r₀, r₃]`, and gluing
this with `g ⁻¹' (-∞, r₀)` produces a clopen separator in `K`. Finally, the locally finite closed
sum theorem for clopen separation (`exists_isClopen_separator_of_locallyFinite_closed_cover`)
assembles the local clopen separations into ultranormality of `Y`.

## Main statements

* `TopologyByExample.exists_isClopen_separator_of_normalSpace_of_paracompactSpace_of_scatteredSpace`
* `TopologyByExample.stronglyConnectedSpace_of_normalSpace_of_paracompactSpace_of_scatteredSpace`

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

universe u

section Helpers

variable {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]

/-- Every pair of disjoint closed subsets of `X` is separated by a clopen set. -/
private def IsUltranormalP30 (X : Type u) [TopologicalSpace X] : Prop :=
  ∀ {A B : Set X}, IsClosed A → IsClosed B → Disjoint A B →
    ∃ U : Set X, IsClopen U ∧ A ⊆ U ∧ Disjoint U B

private theorem isUltranormalP30_of_isClosedEmbedding {e : X → Y} (he : IsClosedEmbedding e)
    (hY : IsUltranormalP30 Y) : IsUltranormalP30 X := by
  intro A B hA hB hAB
  obtain ⟨U, hUclop, hAU, hUB⟩ := hY (he.isClosedMap A hA) (he.isClosedMap B hB)
    (Set.disjoint_image_of_injective he.injective hAB)
  refine ⟨e ⁻¹' U, hUclop.preimage he.continuous, fun x hx ↦ hAU ⟨x, hx, rfl⟩, ?_⟩
  exact disjoint_left.mpr fun x hxU hxB ↦ disjoint_left.mp hUB hxU ⟨x, hxB, rfl⟩

/-- A closed subspace of a normal space is normal. -/
private theorem normalSpace_of_isClosedP30 {C : Set X} [NormalSpace X] (hC : IsClosed C) :
    NormalSpace C := by
  refine ⟨fun s t hs ht hst ↦ ?_⟩
  have hs' : IsClosed (Subtype.val '' s) := hC.isClosedEmbedding_subtypeVal.isClosedMap _ hs
  have ht' : IsClosed (Subtype.val '' t) := hC.isClosedEmbedding_subtypeVal.isClosedMap _ ht
  have hdisj : Disjoint (Subtype.val '' s) (Subtype.val '' t) :=
    Set.disjoint_image_of_injective Subtype.val_injective hst
  obtain ⟨U, V, hUo, hVo, hsU, htV, hUV⟩ := normal_separation hs' ht' hdisj
  refine ⟨Subtype.val ⁻¹' U, Subtype.val ⁻¹' V, hUo.preimage continuous_subtypeVal,
    hVo.preimage continuous_subtypeVal, fun a ha ↦ hsU ⟨a, ha, rfl⟩,
    fun b hb ↦ htV ⟨b, hb, rfl⟩, hUV.preimage Subtype.val⟩

/-- Transfinite derived sets of a subspace map into the corresponding derived sets of the ambient
space. -/
private theorem image_iteratedDerivedSet_subtype_subset (C : Set X) (α : Ordinal.{u}) :
    Subtype.val '' iteratedDerivedSet (univ : Set C) α ⊆ iteratedDerivedSet (univ : Set X) α := by
  induction α using Ordinal.limitRecOn with
  | zero =>
    simp
  | add_one β ih =>
    rintro _ ⟨x, hx, rfl⟩
    rw [iteratedDerivedSet_succ] at hx ⊢
    obtain ⟨hacc, hmem⟩ := hx
    refine ⟨?_, ih ⟨x, hmem, rfl⟩⟩
    rw [mem_derivedSet, accPt_iff_nhds]
    intro U hU
    have hpre : Subtype.val ⁻¹' U ∈ 𝓝 x :=
      continuous_subtypeVal.continuousAt.preimage_mem_nhds hU
    obtain ⟨y, ⟨hyU, hyD⟩, hyx⟩ := (accPt_iff_nhds.mp hacc) (Subtype.val ⁻¹' U) hpre
    exact ⟨y.val, ⟨hyU, ih ⟨y, hyD, rfl⟩⟩, fun h ↦ hyx (Subtype.ext h)⟩
  | limit α hα ih =>
    rw [iteratedDerivedSet_limit hα]
    rintro _ ⟨x, hx, rfl⟩
    rw [iteratedDerivedSet_limit hα]
    simp only [mem_iInter] at hx ⊢
    intro β hβα
    exact ih β hβα ⟨x, hx β hβα, rfl⟩

/-- If every point of a paracompact space `Y` has an open neighbourhood whose closure is
ultranormal, then `Y` itself is ultranormal. -/
private theorem isUltranormalP30_of_locally_ultranormal [ParacompactSpace X]
    (hloc : ∀ x : X, ∃ N : Set X, IsOpen N ∧ x ∈ N ∧ IsUltranormalP30 (closure N)) :
    IsUltranormalP30 X := by
  classical
  choose N hNo hxN hNu using hloc
  obtain ⟨ι, W, hWo, hWcov, hWf, hWN⟩ := ParacompactSpace.locallyFinite_refinement X N hNo
    (eq_univ_of_forall fun x ↦ mem_iUnion.mpr ⟨x, hxN x⟩)
  intro A B hA hB hAB
  refine exists_isClopen_separator_of_locallyFinite_closed_cover
    (fun i ↦ closure (W i)) (fun _ ↦ isClosed_closure) hWf.closure
    (eq_univ_of_subset (iUnion_mono fun i ↦ subset_closure) hWcov) ?_ hA hB hAB
  intro i A' B'
  obtain ⟨x, hWx⟩ := hWN i
  have hsub : closure (W i) ⊆ closure (N x) := closure_mono hWx
  let e : closure (W i) → closure (N x) := fun y ↦ ⟨y.val, hsub y.property⟩
  have he_inj : Function.Injective e := fun a b hab ↦
    Subtype.ext (congrArg (fun z : closure (N x) ↦ z.val) hab)
  have he_ind : IsInducing e :=
    Topology.IsInducing.of_comp (continuous_subtypeVal.subtype_mk _) continuous_subtypeVal
      Topology.IsInducing.subtypeVal
  have he_range : IsClosed (range e) := by
    have hreq : range e = (Subtype.val : closure (N x) → X) ⁻¹' closure (W i) := by
      ext ⟨z, hz⟩
      constructor
      · rintro ⟨⟨y, hy⟩, hye⟩
        have hyz : y = z := congrArg Subtype.val hye
        exact hyz ▸ hy
      · intro hzW
        exact ⟨⟨z, hzW⟩, rfl⟩
    rw [hreq]
    exact isClosed_closure.preimage continuous_subtypeVal
  exact isUltranormalP30_of_isClosedEmbedding ⟨⟨he_ind, he_inj⟩, he_range⟩ (hNu x)

/-- If a space `Y` has `iteratedDerivedSet univ α = ∅`, then every point `y ∈ Y` has a stage
`γ < α` and an open neighbourhood `U` with `U ∩ iteratedDerivedSet univ γ = {y}`. -/
private theorem exists_stage_open_isolating {α : Ordinal.{u}}
    (hα : iteratedDerivedSet (univ : Set X) α = ∅) (y : X) :
    ∃ γ : Ordinal.{u}, γ < α ∧ y ∈ iteratedDerivedSet (univ : Set X) γ ∧
      ∃ U : Set X, IsOpen U ∧ y ∈ U ∧ U ∩ iteratedDerivedSet (univ : Set X) γ = {y} := by
  have hy_not : y ∉ iteratedDerivedSet (univ : Set X) α := by
    rw [hα]
    exact notMem_empty y
  obtain ⟨γ, hyγ, hyγ1⟩ := exists_derivative_exit y α hy_not
  have hγα : γ < α := by
    by_contra hle
    exact hy_not (iteratedDerivedSet_antitone (univ : Set X) (not_lt.mp hle) hyγ)
  have hnacc : ¬AccPt y (principal (iteratedDerivedSet (univ : Set X) γ)) := by
    intro hacc
    apply hyγ1
    rw [iteratedDerivedSet_succ]
    exact ⟨hacc, hyγ⟩
  rw [accPt_iff_nhds] at hnacc
  push Not at hnacc
  obtain ⟨V, hVnhds, hVy⟩ := hnacc
  obtain ⟨U, hUV, hUo, hyU⟩ := mem_nhds_iff.mp hVnhds
  refine ⟨γ, hγα, hyγ, U, hUo, hyU, ?_⟩
  refine subset_antisymm (fun z ⟨hzU, hzγ⟩ ↦ mem_singleton_iff.mpr (hVy z ⟨hUV hzU, hzγ⟩))
    (singleton_subset_iff.mpr ⟨hyU, hyγ⟩)

/-- If `K` is normal and paracompact, every closed subspace of `K` avoiding
`iteratedDerivedSet univ β` is ultranormal, and `K ∩ iteratedDerivedSet univ β` is finite, then
`K` itself is ultranormal. -/
private theorem isUltranormalP30_of_finite_top_derived {Y : Type u} [TopologicalSpace Y]
    {β : Ordinal.{u}}
    (ih : ∀ (Z : Type u) [TopologicalSpace Z] [NormalSpace Z] [ParacompactSpace Z],
      iteratedDerivedSet (univ : Set Z) β = ∅ → IsUltranormalP30 Z)
    {K : Set Y} [NormalSpace K] [ParacompactSpace K]
    (htop_fin : (K ∩ iteratedDerivedSet (univ : Set Y) β).Finite) :
    IsUltranormalP30 K := by
  classical
  intro A B hA hB hAB
  obtain ⟨g, hgA, hgB, -⟩ := exists_continuous_zero_one_of_isClosed hA hB hAB
  let Dtop : Set K := Subtype.val ⁻¹' iteratedDerivedSet (univ : Set Y) β
  have hDtop_fin : Dtop.Finite := by
    have himg : Subtype.val '' Dtop = K ∩ iteratedDerivedSet (univ : Set Y) β := by
      ext z
      simp only [Dtop, mem_image, mem_preimage, Subtype.exists, exists_and_right, exists_eq_right,
        exists_prop, mem_inter_iff]
    exact (finite_image_iff Subtype.val_injective.injOn).mp (himg ▸ htop_fin)
  let Tpos : Set ℝ := {r ∈ g '' Dtop | 0 < r} ∪ {1}
  have hTpos_fin : Tpos.Finite := ((hDtop_fin.image g).sep _).union (finite_singleton 1)
  have hTpos_ne : hTpos_fin.toFinset.Nonempty :=
    ⟨1, hTpos_fin.mem_toFinset.mpr (Or.inr rfl)⟩
  let t₀ : ℝ := hTpos_fin.toFinset.min' hTpos_ne
  have ht₀_mem : t₀ ∈ Tpos := hTpos_fin.mem_toFinset.mp (Finset.min'_mem _ hTpos_ne)
  have ht₀_pos : 0 < t₀ := by
    rcases ht₀_mem with ⟨-, hpos⟩ | h1
    · exact hpos
    · rw [mem_singleton_iff.mp h1]
      norm_num
  have ht₀_le_one : t₀ ≤ 1 :=
    Finset.min'_le _ 1 (hTpos_fin.mem_toFinset.mpr (Or.inr rfl))
  have ht₀_avoid : ∀ z ∈ Dtop, g z ≤ 0 ∨ t₀ ≤ g z := by
    intro z hz
    by_cases hpos : 0 < g z
    · right
      exact Finset.min'_le _ (g z)
        (hTpos_fin.mem_toFinset.mpr (Or.inl ⟨⟨z, hz, rfl⟩, hpos⟩))
    · exact Or.inl (not_lt.mp hpos)
  let r₀ : ℝ := t₀ / 5
  let r₁ : ℝ := 2 * t₀ / 5
  let r₂ : ℝ := 3 * t₀ / 5
  let r₃ : ℝ := 4 * t₀ / 5
  have hr0_pos : 0 < r₀ := by dsimp [r₀]; linarith
  have hr01 : r₀ < r₁ := by dsimp [r₀, r₁]; linarith
  have hr12 : r₁ < r₂ := by dsimp [r₁, r₂]; linarith
  have hr23 : r₂ < r₃ := by dsimp [r₂, r₃]; linarith
  have hr3_lt : r₃ < t₀ := by dsimp [r₃]; linarith
  let Z : Set K := g ⁻¹' Icc r₀ r₃
  have hZcl : IsClosed Z := isClosed_Icc.preimage g.continuous
  have : NormalSpace Z := normalSpace_of_isClosedP30 hZcl
  have : ParacompactSpace Z := hZcl.isClosedEmbedding_subtypeVal.paracompactSpace
  have hZder : iteratedDerivedSet (univ : Set Z) β = ∅ := by
    refine eq_empty_of_forall_notMem fun z hz ↦ ?_
    have hzK : z.val ∈ iteratedDerivedSet (univ : Set K) β :=
      image_iteratedDerivedSet_subtype_subset Z β ⟨z, hz, rfl⟩
    have hzY : z.val.val ∈ iteratedDerivedSet (univ : Set Y) β :=
      image_iteratedDerivedSet_subtype_subset K β ⟨z.val, hzK, rfl⟩
    have hgz : g z.val ∈ Icc r₀ r₃ := z.property
    rcases ht₀_avoid z.val hzY with hle0 | hget0
    · linarith [hgz.1]
    · linarith [hgz.2]
  have hZu : IsUltranormalP30 Z := ih Z hZder
  let gZ : Z → ℝ := fun z ↦ g z.val
  have hgZ : Continuous gZ := g.continuous.comp continuous_subtypeVal
  have hZA_cl : IsClosed (gZ ⁻¹' Iic r₁) := isClosed_Iic.preimage hgZ
  have hZB_cl : IsClosed (gZ ⁻¹' Ici r₂) := isClosed_Ici.preimage hgZ
  have hZAB : Disjoint (gZ ⁻¹' Iic r₁) (gZ ⁻¹' Ici r₂) :=
    disjoint_left.mpr fun z h1 h2 ↦ by
      change g z.val ≤ r₁ at h1
      change r₂ ≤ g z.val at h2
      linarith
  obtain ⟨D, hDclop, hAD, hDB⟩ := hZu hZA_cl hZB_cl hZAB
  let C : Set K := g ⁻¹' Iio r₀ ∪ Subtype.val '' D
  have hC_eq_cl : C = g ⁻¹' Iic r₀ ∪ Subtype.val '' D := by
    ext z
    constructor
    · rintro (h | h)
      · exact Or.inl (le_of_lt h)
      · exact Or.inr h
    · rintro (h | h)
      · rcases lt_or_eq_of_le h with hlt | heq
        · exact Or.inl hlt
        · have hzZ : z ∈ Z := ⟨heq.ge, by linarith⟩
          have hzD : ⟨z, hzZ⟩ ∈ D := hAD (show g z ≤ r₁ by linarith)
          exact Or.inr ⟨⟨z, hzZ⟩, hzD, rfl⟩
      · exact Or.inr h
  have hC_closed : IsClosed C := by
    rw [hC_eq_cl]
    exact (isClosed_Iic.preimage g.continuous).union
      (hZcl.isClosedEmbedding_subtypeVal.isClosedMap _ hDclop.isClosed)
  have hC_compl_eq : Cᶜ = Subtype.val '' Dᶜ ∪ g ⁻¹' Ici r₃ := by
    ext z
    constructor
    · intro hzC
      have hge : r₀ ≤ g z := not_lt.mp fun hlt ↦ hzC (Or.inl hlt)
      by_cases hle : g z ≤ r₃
      · refine Or.inl ⟨⟨z, hge, hle⟩, fun hzD ↦ hzC (Or.inr ⟨⟨z, hge, hle⟩, hzD, rfl⟩), rfl⟩
      · exact Or.inr (le_of_lt (not_le.mp hle))
    · rintro (⟨y, hyD, rfl⟩ | hge) hzC
      · rcases hzC with hlt | ⟨y', hy'D, hyy'⟩
        · exact not_lt.mpr y.property.1 hlt
        · exact hyD ((Subtype.ext hyy') ▸ hy'D)
      · rcases hzC with hlt | ⟨y, hyD, rfl⟩
        · change g z < r₀ at hlt
          change r₃ ≤ g z at hge
          linarith
        · have hge' : r₂ ≤ g y.val := by
            change r₃ ≤ g y.val at hge
            linarith
          exact disjoint_left.mp hDB hyD hge'
  have hC_open : IsOpen C := by
    rw [← isClosed_compl_iff, hC_compl_eq]
    exact (hZcl.isClosedEmbedding_subtypeVal.isClosedMap _ hDclop.isOpen.isClosed_compl).union
      (isClosed_Ici.preimage g.continuous)
  refine ⟨C, ⟨hC_closed, hC_open⟩, ?_, ?_⟩
  · intro a ha
    have hga : g a = 0 := hgA ha
    exact Or.inl (show g a < r₀ by linarith)
  · refine disjoint_left.mpr fun b hbC hbB ↦ ?_
    have hgb : g b = 1 := hgB hbB
    rcases hbC with hlt | ⟨y, hyD, rfl⟩
    · change g b < r₀ at hlt
      linarith
    · exact disjoint_left.mp hDB hyD (show r₂ ≤ g y.val by linarith)

/-- Transfinite induction on the Cantor–Bendixson height: every normal, paracompact space whose
`α`-th iterated derived set is empty is ultranormal. -/
private theorem isUltranormalP30_of_iteratedDerivedSet_eq_empty (α : Ordinal.{u}) :
    ∀ (Y : Type u) [TopologicalSpace Y] [NormalSpace Y] [ParacompactSpace Y],
      iteratedDerivedSet (univ : Set Y) α = ∅ → IsUltranormalP30 Y := by
  induction α using Ordinal.limitRecOn with
  | zero =>
    intro Y _ _ _ h0 A B _ _ _
    have hY : IsEmpty Y := ⟨fun y ↦ by
      have : y ∈ (∅ : Set Y) := h0 ▸ (by simp : y ∈ iteratedDerivedSet (univ : Set Y) 0)
      exact this⟩
    refine ⟨∅, isClopen_empty, fun x _ ↦ isEmptyElim x, empty_disjoint B⟩
  | add_one β ih =>
    intro Y _ _ _ hβ1
    classical
    choose γ hγlt hyγ U hUo hyU hUiso using exists_stage_open_isolating (X := Y) hβ1
    obtain ⟨ι, V, hVo, hVcov, hVf, hVU⟩ := ParacompactSpace.locallyFinite_refinement Y U hUo
      (eq_univ_of_forall fun y ↦ mem_iUnion.mpr ⟨y, hyU y⟩)
    choose y_of hy_of using hVU
    refine isUltranormalP30_of_locally_ultranormal fun x ↦ ?_
    obtain ⟨t, htnhds, htfin⟩ := hVf x
    obtain ⟨N, hNt, hNo, hxN⟩ := mem_nhds_iff.mp htnhds
    let S : Set ι := {i : ι | (V i ∩ t).Nonempty}
    have hSfin : S.Finite := htfin
    have hcl_sub : closure N ⊆ ⋃ i ∈ S, U (y_of i) := by
      intro z hzcl
      obtain ⟨i, hzi⟩ := mem_iUnion.mp (hVcov.symm ▸ mem_univ z : z ∈ ⋃ i, V i)
      obtain ⟨w, hwV, hwN⟩ := mem_closure_iff.mp hzcl (V i) (hVo i) hzi
      exact mem_biUnion ⟨w, hwV, hNt hwN⟩ (hy_of i hzi)
    let K : Set Y := closure N
    have hKcl : IsClosed K := isClosed_closure
    have : NormalSpace K := normalSpace_of_isClosedP30 hKcl
    have : ParacompactSpace K := hKcl.isClosedEmbedding_subtypeVal.paracompactSpace
    have htop_sub : K ∩ iteratedDerivedSet (univ : Set Y) β ⊆ y_of '' S := by
      intro z ⟨hzK, hzβ⟩
      obtain ⟨i, hiS, hziU⟩ := mem_iUnion₂.mp (hcl_sub hzK)
      have hγle : γ (y_of i) ≤ β := Order.le_of_lt_add_one (hγlt (y_of i))
      have hγeq : γ (y_of i) = β := by
        rcases eq_or_lt_of_le hγle with heq | hlt
        · exact heq
        · exfalso
          have hz_in : z ∈ iteratedDerivedSet (univ : Set Y) (γ (y_of i)) :=
            iteratedDerivedSet_antitone (univ : Set Y) hlt.le hzβ
          have hzy : z = y_of i :=
            mem_singleton_iff.mp ((hUiso (y_of i)).subset ⟨hziU, hz_in⟩)
          have hsucc_le : γ (y_of i) + 1 ≤ β := Order.add_one_le_of_lt hlt
          have hy_in : y_of i ∈ iteratedDerivedSet (univ : Set Y) (γ (y_of i) + 1) :=
            iteratedDerivedSet_antitone (univ : Set Y) hsucc_le (hzy ▸ hzβ)
          rw [iteratedDerivedSet_succ] at hy_in
          have hacc := accPt_iff_nhds.mp hy_in.1 (U (y_of i)) ((hUo _).mem_nhds (hyU _))
          obtain ⟨w, ⟨hwU, hwγ⟩, hwy⟩ := hacc
          exact hwy (mem_singleton_iff.mp ((hUiso (y_of i)).subset ⟨hwU, hwγ⟩))
      have hzy : z = y_of i :=
        mem_singleton_iff.mp ((hUiso (y_of i)).subset ⟨hziU, hγeq.symm ▸ hzβ⟩)
      exact ⟨i, hiS, hzy.symm⟩
    have htop_fin : (K ∩ iteratedDerivedSet (univ : Set Y) β).Finite :=
      (hSfin.image y_of).subset htop_sub
    exact ⟨N, hNo, hxN, isUltranormalP30_of_finite_top_derived ih htop_fin⟩
  | limit α hα ih =>
    intro Y _ _ _ hαempty
    classical
    choose γ hγlt hyγ U hUo hyU hUiso using exists_stage_open_isolating (X := Y) hαempty
    obtain ⟨ι, V, hVo, hVcov, hVf, hVU⟩ := ParacompactSpace.locallyFinite_refinement Y U hUo
      (eq_univ_of_forall fun y ↦ mem_iUnion.mpr ⟨y, hyU y⟩)
    choose y_of hy_of using hVU
    refine isUltranormalP30_of_locally_ultranormal fun x ↦ ?_
    obtain ⟨t, htnhds, htfin⟩ := hVf x
    obtain ⟨N, hNt, hNo, hxN⟩ := mem_nhds_iff.mp htnhds
    let S : Set ι := {i : ι | (V i ∩ t).Nonempty}
    have hSfin : S.Finite := htfin
    have hcl_sub : closure N ⊆ ⋃ i ∈ S, U (y_of i) := by
      intro z hzcl
      obtain ⟨i, hzi⟩ := mem_iUnion.mp (hVcov.symm ▸ mem_univ z : z ∈ ⋃ i, V i)
      obtain ⟨w, hwV, hwN⟩ := mem_closure_iff.mp hzcl (V i) (hVo i) hzi
      exact mem_biUnion ⟨w, hwV, hNt hwN⟩ (hy_of i hzi)
    let K : Set Y := closure N
    have hKcl : IsClosed K := isClosed_closure
    have : NormalSpace K := normalSpace_of_isClosedP30 hKcl
    have : ParacompactSpace K := hKcl.isClosedEmbedding_subtypeVal.paracompactSpace
    have hbound : ∃ β < α, ∀ i ∈ S, γ (y_of i) + 1 ≤ β := by
      rcases hSfin.toFinset.eq_empty_or_nonempty with hemp | hne
      · refine ⟨0, hα.pos, fun i hiS ↦ ?_⟩
        have : i ∈ hSfin.toFinset := hSfin.mem_toFinset.mpr hiS
        rw [hemp] at this
        exact (Finset.notMem_empty i this).elim
      · let f : ι → Ordinal.{u} := fun i ↦ γ (y_of i) + 1
        let M : Ordinal.{u} := (hSfin.toFinset.image f).max' (hne.image f)
        have hMmem : M ∈ hSfin.toFinset.image f := Finset.max'_mem _ (hne.image f)
        obtain ⟨i₀, hi₀, hi₀eq⟩ := Finset.mem_image.mp hMmem
        refine ⟨M, ?_, fun i hiS ↦ Finset.le_max' _ (f i)
          (Finset.mem_image_of_mem f (hSfin.mem_toFinset.mpr hiS))⟩
        rw [← hi₀eq]
        exact hα.succ_lt (hγlt (y_of i₀))
    obtain ⟨β, hβα, hβge⟩ := hbound
    have hKder : iteratedDerivedSet (univ : Set K) β = ∅ := by
      refine eq_empty_of_forall_notMem fun z hz ↦ ?_
      have hzY : z.val ∈ iteratedDerivedSet (univ : Set Y) β :=
        image_iteratedDerivedSet_subtype_subset K β ⟨z, hz, rfl⟩
      obtain ⟨i, hiS, hziU⟩ := mem_iUnion₂.mp (hcl_sub z.property)
      have hle : γ (y_of i) + 1 ≤ β := hβge i hiS
      have hz_succ : z.val ∈ iteratedDerivedSet (univ : Set Y) (γ (y_of i) + 1) :=
        iteratedDerivedSet_antitone (univ : Set Y) hle hzY
      have hz_γ : z.val ∈ iteratedDerivedSet (univ : Set Y) (γ (y_of i)) :=
        iteratedDerivedSet_antitone (univ : Set Y) (Order.le_succ _) hz_succ
      have hzy : z.val = y_of i :=
        mem_singleton_iff.mp ((hUiso (y_of i)).subset ⟨hziU, hz_γ⟩)
      rw [hzy, iteratedDerivedSet_succ] at hz_succ
      have hacc := accPt_iff_nhds.mp hz_succ.1 (U (y_of i)) ((hUo _).mem_nhds (hyU _))
      obtain ⟨w, ⟨hwU, hwγ⟩, hwy⟩ := hacc
      exact hwy (mem_singleton_iff.mp ((hUiso (y_of i)).subset ⟨hwU, hwγ⟩))
    exact ⟨N, hNo, hxN, ih β hβα K hKder⟩

end Helpers

/-- Every normal, paracompact, scattered space separates any two disjoint closed subsets by a
clopen set (ultranormality). -/
theorem exists_isClopen_separator_of_normalSpace_of_paracompactSpace_of_scatteredSpace
    {X : Type u} [TopologicalSpace X] [NormalSpace X] [ParacompactSpace X] [ScatteredSpace X]
    {A B : Set X} (hA : IsClosed A) (hB : IsClosed B) (hAB : Disjoint A B) :
    ∃ U : Set X, IsClopen U ∧ A ⊆ U ∧ Disjoint U B := by
  obtain ⟨α, hα⟩ := iteratedDerivedSet_mem_fixedPoints (univ : Set X)
  have hp : Preperfect (iteratedDerivedSet (univ : Set X) α) :=
    preperfect_iff_eq_relDerivedSet.mpr (Function.mem_fixedPoints_iff.mp hα).symm
  have hempty : iteratedDerivedSet (univ : Set X) α = ∅ :=
    ScatteredSpace.eq_empty_of_preperfect _ hp
  exact isUltranormalP30_of_iteratedDerivedSet_eq_empty α X hempty hA hB hAB

/-- Every normal, paracompact, connected, scattered space is strongly connected. -/
theorem stronglyConnectedSpace_of_normalSpace_of_paracompactSpace_of_scatteredSpace
    {X : Type u} [TopologicalSpace X] [NormalSpace X] [ParacompactSpace X]
    [PreconnectedSpace X] [ScatteredSpace X] : StronglyConnectedSpace X := by
  refine ⟨fun f x y ↦ ?_⟩
  by_contra hne
  have hdisj : Disjoint (f ⁻¹' {f x}) (f ⁻¹' {f y}) :=
    disjoint_left.mpr fun z hzx hzy ↦ hne (hzx.symm.trans hzy)
  obtain ⟨U, hUclop, hxU, hUy⟩ :=
    exists_isClopen_separator_of_normalSpace_of_paracompactSpace_of_scatteredSpace
      (isClosed_singleton.preimage f.continuous)
      (isClosed_singleton.preimage f.continuous) hdisj
  rcases isClopen_iff.mp hUclop with hemp | huniv
  · have : x ∈ (∅ : Set X) := hemp ▸ hxU rfl
    exact this
  · exact disjoint_left.mp hUy (huniv.symm ▸ mem_univ y) rfl

end TopologyByExample

end

end _Consolidated_007

-- Source: TopologyByExample.Theorems.NormalRealProduct
section _Consolidated_008

/-!
# Normal products with the real line

A locally finite closed cover by normal subspaces yields a normal space, by
the closed quotient map from their disjoint sum. Applying this to unit-width
real intervals extends the compact-factor product theorem to the real line.
The ambient carrier may belong to any universe.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

/-- A locally finite closed cover by normal subspaces makes the ambient space normal. -/
theorem normalSpace_of_locallyFinite_closed_cover {X : Type*} {ι : Type*}
    [TopologicalSpace X] (F : ι → Set X) (hF : ∀ i, IsClosed (F i))
    (hlf : LocallyFinite F) (hcover : ⋃ i, F i = univ) [∀ i, NormalSpace (F i)] :
    NormalSpace X := by
  let f : (Σ i, F i) → X := fun p ↦ p.2.val
  have hfc : Continuous f := continuous_sigma fun _ ↦ continuous_subtypeVal
  have hclosed : IsClosedMap f := by
    intro C hC
    let G : ι → Set X := fun i ↦ (Subtype.val : F i → X) ''
      ((fun y : F i ↦ (⟨i, y⟩ : Σ j, F j)) ⁻¹' C)
    have hG : ∀ i, IsClosed (G i) := fun i ↦
      (hF i).isClosedMap_subtypeVal _ (hC.preimage continuous_sigmaMk)
    have hGsub : ∀ i, G i ⊆ F i := by
      rintro i _ ⟨x, _, rfl⟩
      exact x.property
    have he : f '' C = ⋃ i, G i := by
      ext x
      constructor
      · rintro ⟨⟨i, y⟩, hy, rfl⟩
        exact mem_iUnion.2 ⟨i, y, hy, rfl⟩
      · intro hx
        obtain ⟨i, y, hy, rfl⟩ := mem_iUnion.1 hx
        exact ⟨⟨i, y⟩, hy, rfl⟩
    rw [he]
    exact (hlf.subset hGsub).isClosed_iUnion hG
  apply normalSpace_of_closed_continuous_surjective hfc hclosed
  intro x
  obtain ⟨i, hi⟩ := mem_iUnion.1 (hcover.symm ▸ mem_univ x)
  exact ⟨⟨i, x, hi⟩, rfl⟩

universe u

/-- The product of a normal countably paracompact space with the real line is normal. -/
theorem normalSpace_prod_real_of_countablyParacompactSpace {X : Type u}
    [TopologicalSpace X] [NormalSpace X] [CountablyParacompactSpace X] :
    NormalSpace (X × ℝ) := by
  let J : ℤ → Set ℝ := fun n ↦ Icc (n : ℝ) ((n : ℝ) + 1)
  let F : ℤ → Set (X × ℝ) := fun n ↦ univ ×ˢ J n
  have hJlf : LocallyFinite J := locallyFinite_Icc_of_tendsto
    tendsto_intCast_atTop_atTop
    (tendsto_atBot_add_const_right atBot 1 (tendsto_intCast_atBot_iff.2 tendsto_id))
  have hF : ∀ n, IsClosed (F n) := fun _ ↦ isClosed_univ.prod isClosed_Icc
  have hcover : ⋃ n, F n = univ := by
    apply eq_univ_of_forall
    intro p
    exact mem_iUnion.2 ⟨⌊p.2⌋, mem_univ _, Int.floor_le p.2,
      (Int.lt_floor_add_one p.2).le⟩
  have hnormal : ∀ n, NormalSpace (F n) := by
    intro n
    let : CompactSpace (J n) := isCompact_iff_compactSpace.1 isCompact_Icc
    let : NormalSpace (X × ULift.{u} (J n)) :=
      normalSpace_prod_of_countablyParacompactSpace
    let : NormalSpace (X × J n) :=
      ((Homeomorph.refl X).prodCongr (Homeomorph.ulift : ULift.{u} (J n) ≃ₜ J n)).symm
        |>.isClosedEmbedding.normalSpace
    exact ((Homeomorph.Set.prod univ (J n)).trans
      ((Homeomorph.Set.univ X).prodCongr (Homeomorph.refl (J n)))).isClosedEmbedding.normalSpace
  let := hnormal
  exact normalSpace_of_locallyFinite_closed_cover F hF (hJlf.prod_left (fun _ ↦ univ)) hcover

end TopologyByExample

end

end _Consolidated_008

-- Source: TopologyByExample.Theorems.OrderedPerfectNormal
section _Consolidated_009

/-!
# Perfect normality of complete dense ccc orders

Every open order-connected set is a countable union of compact intervals.
Open connected components give a countable decomposition of an arbitrary
open set, so all open sets are sigma compact. Taking complements proves
that closed sets are G-delta.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology

namespace TopologyByExample

variable {X : Type*} [LinearOrder X] [DenselyOrdered X]
  [TopologicalSpace X] [OrderTopology X] [NoMinOrder X] [NoMaxOrder X]
  [CompactIccSpace X]

/-- An open order-connected subset of a ccc order is sigma compact. -/
theorem isSigmaCompact_open_ordConnected_of_ccc
    (hccc : ∀ S : Set (Set X), (∀ U ∈ S, IsOpen U ∧ U.Nonempty) →
      S.PairwiseDisjoint id → S.Countable)
    {U : Set X} (ho : IsOpen U) (hc : U.OrdConnected) : IsSigmaCompact U := by
  have hright : ∀ b ∈ U, ∃ d ∈ U, b < d := by
    intro b hb
    obtain ⟨l, r, ⟨hlb, hbr⟩, hsub⟩ := mem_nhds_iff_exists_Ioo_subset.mp (ho.mem_nhds hb)
    obtain ⟨d, hbd, hdr⟩ := exists_between hbr
    exact ⟨d, hsub ⟨hlb.trans hbd, hdr⟩, hbd⟩
  have hleft : ∀ b ∈ U, ∃ d ∈ U, d < b := by
    intro b hb
    obtain ⟨l, r, ⟨hlb, hbr⟩, hsub⟩ := mem_nhds_iff_exists_Ioo_subset.mp (ho.mem_nhds hb)
    obtain ⟨d, hld, hdb⟩ := exists_between hlb
    exact ⟨d, hsub ⟨hld, hdb.trans hbr⟩, hdb⟩
  obtain ⟨R, hRU, hRc, hR⟩ := exists_countable_cofinal_subset_of_ccc hccc U hright
  obtain ⟨L, hLU, hLc, hL⟩ :=
    exists_countable_cofinal_subset_of_ccc (X := Xᵒᵈ) hccc U hleft
  let : Countable R := hRc.to_subtype
  let : Countable L := hLc.to_subtype
  let K (p : L × R) : Set X := Icc p.1.val p.2.val
  have he : (⋃ p, K p) = U := by
    apply Subset.antisymm
    · exact iUnion_subset fun p ↦ hc.out (hLU p.1.property) (hRU p.2.property)
    · intro x hx
      obtain ⟨l, hl, hlx⟩ := hL x hx
      obtain ⟨r, hr, hxr⟩ := hR x hx
      exact mem_iUnion.mpr ⟨(⟨l, hl⟩, ⟨r, hr⟩), hlx, hxr⟩
  exact he ▸ isSigmaCompact_iUnion_of_isCompact K (fun _ ↦ isCompact_Icc)

/-- Open sets in locally connected ccc orders with compact intervals are sigma compact. -/
theorem isSigmaCompact_open_of_ccc_order [LocallyConnectedSpace X]
    (hccc : ∀ S : Set (Set X), (∀ U ∈ S, IsOpen U ∧ U.Nonempty) →
      S.PairwiseDisjoint id → S.Countable)
    {U : Set X} (ho : IsOpen U) : IsSigmaCompact U := by
  let C : Set (Set X) := {V | ∃ x ∈ U, V = connectedComponentIn U x}
  have hCo : ∀ V ∈ C, IsOpen V ∧ V.Nonempty := by
    rintro V ⟨x, hx, rfl⟩
    exact ⟨ho.connectedComponentIn, ⟨x, mem_connectedComponentIn hx⟩⟩
  have hCd : C.PairwiseDisjoint id := by
    rintro V ⟨x, hx, rfl⟩ W ⟨y, hy, rfl⟩ hne
    apply Set.disjoint_left.mpr
    intro z hxz hyz
    exact hne ((connectedComponentIn_eq hxz).trans (connectedComponentIn_eq hyz).symm)
  have hCc := hccc C hCo hCd
  have he : ⋃₀ C = U := by
    apply Subset.antisymm
    · rintro x ⟨V, ⟨y, hy, rfl⟩, hx⟩
      exact connectedComponentIn_subset U y hx
    · intro x hx
      exact ⟨connectedComponentIn U x, ⟨x, hx, rfl⟩, mem_connectedComponentIn hx⟩
  rw [← he]
  apply isSigmaCompact_sUnion C hCc
  rintro ⟨V, x, hx, rfl⟩
  exact isSigmaCompact_open_ordConnected_of_ccc hccc ho.connectedComponentIn
    isPreconnected_connectedComponentIn.ordConnected

/-- A complete dense endpoint-free ccc order is perfectly normal. -/
theorem perfectlyNormalSpace_of_ccc_complete_order (Y : Type*)
    [ConditionallyCompleteLinearOrder Y] [DenselyOrdered Y] [TopologicalSpace Y]
    [OrderTopology Y] [NoMinOrder Y] [NoMaxOrder Y]
    (hccc : ∀ S : Set (Set Y), (∀ U ∈ S, IsOpen U ∧ U.Nonempty) →
      S.PairwiseDisjoint id → S.Countable) : PerfectlyNormalSpace Y := by
  let : LocallyConnectedSpace Y := locallyConnectedSpace_of_complete_dense_order Y
  refine ⟨?_⟩
  intro F hF
  obtain ⟨K, hK, he⟩ := isSigmaCompact_open_of_ccc_order hccc hF.isOpen_compl
  have hf : F = ⋂ n, (K n)ᶜ := by rw [← compl_iUnion, he, compl_compl]
  rw [hf]
  exact IsGδ.iInter_of_isOpen fun n ↦ (hK n).isClosed.isOpen_compl

end TopologyByExample

end

end _Consolidated_009

-- Source: TopologyByExample.Theorems.OrdinalPerfectNormality
section _Consolidated_010

/-!
# Ordinal obstructions to perfect normality

Copies of the countable ordinals occur among the cuts of a Bell ladder graph
and as an initial segment of the countable-cofinality space. Perfectly normal
orderable spaces are first countable.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

/-- In an order topology, countable intersections of open sets isolating
single points give countable neighbourhood bases. -/
theorem firstCountable_of_linearlyOrderable_perfectlyNormal {X : Type*} [TopologicalSpace X]
    [PerfectlyNormalSpace X] (h : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) :
    FirstCountableTopology X := by
  obtain ⟨o,ht⟩ := h
  constructor
  intro x
  obtain ⟨U,ho,he⟩ := (isClosed_singleton (x := x)).isGδ.eq_iInter_nat
  let V (n : ℕ) := ordConnectedComponent (U n) x
  let F := ⨅ W ∈ range V, 𝓟 W
  have hle : 𝓝 x ≤ F := by
    apply le_iInf₂
    rintro _ ⟨n,rfl⟩
    exact le_principal_iff.mpr (ordConnectedComponent_mem_nhds.mpr
      ((ho n).mem_nhds (mem_iInter.mp (he ▸ mem_singleton _) n)))
  have aux (b : X) (hb : b ≠ x) : ∀ᶠ y in F, b ∉ uIcc x y := by
    obtain ⟨n,hn⟩ := not_forall.mp (fun h ↦ hb (show b ∈ ({x} : Set X) from
      he.symm ▸ mem_iInter.mpr h))
    have hm : V n ∈ F := le_principal_iff.mp (iInf₂_le (V n) (mem_range_self n))
    exact eventually_of_mem hm fun _ hy h ↦ hn (mem_ordConnectedComponent.mp hy h)
  have htend : Tendsto id F (𝓝 x) := by
    refine tendsto_order.mpr ⟨fun b hb ↦ ?_,fun b hb ↦ ?_⟩
    · exact (aux b hb.ne).mono fun _ hy ↦ lt_of_not_ge fun h ↦
        hy (mem_uIcc.mpr (.inr ⟨h,hb.le⟩))
    exact (aux b hb.ne').mono fun _ hy ↦ lt_of_not_ge fun h ↦
      hy (mem_uIcc.mpr (.inl ⟨hb.le,h⟩))
  rw [le_antisymm hle (tendsto_id'.mp htend)]
  exact isCountablyGenerated_biInf_principal (countable_range V)

namespace OpenProblems.Solutions.CountableCofinalityOrdinals

open Ordinal Cardinal

/-- The initial block is homeomorphic to the countable ordinals. -/
theorem not_perfectlyNormalSpace : ¬PerfectlyNormalSpace Space := by
  intro h
  have : PerfectlyNormalSpace Big := homeomorph.symm.isInducing.perfectlyNormalSpace
  have hs : Iio (ω₁ : Ordinal.{0}) ⊆ carrierSet := by
    intro a ha
    refine ⟨le_trans (le_of_lt ha) ?_,(Ordinal.cof_le_card _).trans ?_⟩
    · exact Ordinal.le_mul_left _ omega0_pos
    rw [Ordinal.card_le_iff, succ_aleph0, ord_aleph]
    exact ha
  have : PerfectlyNormalSpace (Iio (ω₁ : Ordinal.{0})) :=
    (IsEmbedding.inclusion hs).isInducing.perfectlyNormalSpace
  exact OmegaOne.not_perfectlyNormalSpace
    OmegaOne.mk.symm.toHomeomorph.isInducing.perfectlyNormalSpace

end OpenProblems.Solutions.CountableCofinalityOrdinals

namespace BellLadder

private noncomputable def pathOfCuts (a : OmegaOne) : boundedSet :=
  ⟨cut (graph ∅) a,cut_mem_boundedSet (subset_closure (mem_range_self _)) _⟩

private theorem cuts_continuous : Continuous pathOfCuts := by
  rw [continuous_induced_rng]
  apply continuous_pi
  rintro (d|⟨b,s⟩)
  · exact continuous_const
  change Continuous fun a : OmegaOne ↦
    if (b : OmegaOne) < a then graph ∅ (Sum.inr (b,s)) else false
  have hc (b : OmegaOne) : IsClopen (Ioi b) :=
    ⟨by simpa using (OmegaOne.isOpen_Iic b).isClosed_compl,isOpen_Ioi⟩
  exact Continuous.if (by
    have he := (hc b).frontier_eq
    intro a ha
    exact (notMem_empty a (he ▸ ha)).elim) continuous_const continuous_const

private theorem bit (a b : OmegaOne) :
    (pathOfCuts a).val (.inr (b,∅)) = true ↔ b < a := by
  have h : graph ∅ (.inr (b,∅)) = true := (graph_positive ∅ b ∅).mpr fun _ _ ↦ rfl
  change (if b < a then graph ∅ (.inr (b,∅)) else false) = true ↔ _
  simp [h]

/-- The truncations of the graph with no zeros embed the countable ordinals. -/
theorem not_perfectlyNormalSpace : ¬PerfectlyNormalSpace BoundedSpace := by
  intro h
  have : PerfectlyNormalSpace boundedSet := h
  apply OmegaOne.not_perfectlyNormalSpace
  apply IsInducing.perfectlyNormalSpace (e := pathOfCuts)
  rw [isInducing_iff_nhds]
  intro a
  refine le_antisymm (map_le_iff_le_comap.mp cuts_continuous.continuousAt) ?_
  have agree (b : OmegaOne) :
      ∀ᶠ c in comap pathOfCuts (𝓝 (pathOfCuts a)), b < c ↔ b < a := by
    let ev : boundedSet → Bool := fun z ↦ z.val (.inr (b,∅))
    have he : Continuous ev := (continuous_apply _).comp continuous_subtypeVal
    have hm := (isOpen_discrete {ev (pathOfCuts a)}).preimage he
    filter_upwards [preimage_mem_comap (hm.mem_nhds (show pathOfCuts a ∈ _ from rfl))]
      with c hc
    rw [← bit,← bit,show (pathOfCuts c).val _ = (pathOfCuts a).val _ from hc]
  apply tendsto_id'.mp
  exact tendsto_order.mpr ⟨fun b hb ↦ (agree b).mono fun _ hc ↦ hc.mpr hb,
    fun b hb ↦ (agree a).mono fun _ hc ↦ (le_of_not_gt (mt hc.mp (lt_irrefl a))).trans_lt hb⟩

end BellLadder

end TopologyByExample

end

end _Consolidated_010

-- Source: TopologyByExample.Theorems.PortAdjunctionSeparation
section _Consolidated_011

/-!
# Separation and countable metacompactness of port adjunctions

Open sets in the common space and in the attached copies glue when their traces agree. Choosing
separations with prescribed traces transfers complete normality, and choosing open envelopes of
decreasing closed sets in the same way transfers countable metacompactness.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.PortAdjunction

variable {B Z Y : Type*} {P : Set Y} {attach : B → P → Z}

local notation "W" => PortAdjunction B Z P attach

/-- The set with prescribed membership on the spine and away from the ports in each copy. -/
def glueSet (U : Set Z) (V : B → Set Y) : Set W :=
  {x | match x with
    | .spine z => z ∈ U
    | .bulk b y => y.val ∈ V b}

private def traceSet (b : B) (U : Set Z) : Set Y :=
  Subtype.val '' ((attach b) ⁻¹' U)

private theorem traceSet_mem (b : B) (p : P) (U : Set Z) :
    p.val ∈ traceSet (attach := attach) b U ↔ attach b p ∈ U := by
  simp [traceSet]

variable [TopologicalSpace Z] [TopologicalSpace Y]

/-- Compatible open sets assemble to an open set of the adjunction. -/
theorem isOpen_glueSet {U : Set Z} {V : B → Set Y} (hU : IsOpen U) (hV : ∀ b, IsOpen (V b))
    (h : ∀ b (p : P), p.val ∈ V b ↔ attach b p ∈ U) :
    IsOpen (glueSet (attach := attach) U V) := by
  refine isOpen_iff.mpr ⟨hU, fun b ↦ ?_⟩
  convert hV b using 1
  ext y
  by_cases hy : y ∈ P
  · rw [mem_preimage, copy_port b (⟨y, hy⟩ : P)]
    exact (h b ⟨y, hy⟩).symm
  · rw [mem_preimage, copy_nonport b (⟨y, hy⟩ : ↥Pᶜ)]
    rfl

omit [TopologicalSpace Z] [TopologicalSpace Y] in
private theorem subset_glueSet {A : Set W} {U : Set Z} {V : B → Set Y}
    (hU : spine ⁻¹' A ⊆ U) (hV : ∀ b, copy b ⁻¹' A ⊆ V b) : A ⊆ glueSet U V := by
  rintro (z | ⟨b, y⟩) hx
  · exact hU hx
  · exact hV b (by simpa using hx : copy b y.val ∈ A)

private theorem glued_separation [CompletelyNormalSpace Y]
    (hP : ∀ s ⊆ P, IsClosed s) {E F : Set W} (hEF : Disjoint (closure E) F)
    (hFE : Disjoint E (closure F)) (hZ : SeparatedNhds (spine ⁻¹' E) (spine ⁻¹' F)) :
    SeparatedNhds E F := by
  obtain ⟨U, V, hU, hV, hEU, hFV, hUV⟩ := hZ
  let S := U \ (spine ⁻¹' closure F)
  let T := V \ (spine ⁻¹' closure E)
  have hES : spine ⁻¹' E ⊆ S := fun _ hx ↦ ⟨hEU hx, disjoint_left.mp hFE hx⟩
  have hFT : spine ⁻¹' F ⊆ T := fun _ hx ↦ ⟨hFV hx, disjoint_right.mp hEF hx⟩
  have hST : Disjoint S T := hUV.mono sdiff_subset sdiff_subset
  have hp (b : B) : ∃ G H : Set Y, IsOpen G ∧ IsOpen H ∧ copy b ⁻¹' E ⊆ G ∧
      copy b ⁻¹' F ⊆ H ∧ Disjoint G H ∧
      (∀ p : P, p.val ∈ G ↔ attach b p ∈ S) ∧ (∀ p : P, p.val ∈ H ↔ attach b p ∈ T) := by
    have hc := continuous_copy (attach := attach) b
    obtain ⟨G, H, hG, hH, hEG, hFH, hGH, hg, hh⟩ := exists_open_separation_with_traces hP
      ((hEF.preimage (copy b)).mono_left (hc.closure_preimage_subset E))
      ((hFE.preimage (copy b)).mono_right (hc.closure_preimage_subset F))
      (S := traceSet (attach := attach) b S) (T := traceSet (attach := attach) b T)
      (fun _ ⟨p, _, he⟩ ↦ he ▸ p.property)
      (fun _ ⟨p, _, he⟩ ↦ he ▸ p.property)
      (fun y ⟨hy, hp⟩ ↦ (traceSet_mem (attach := attach) b ⟨y, hp⟩ S).mpr <| hES <| by
        simpa only [mem_preimage, copy_port b (⟨y, hp⟩ : P)] using hy)
      (fun y ⟨hy, hp⟩ ↦ (traceSet_mem (attach := attach) b ⟨y, hp⟩ T).mpr <| hFT <| by
        simpa only [mem_preimage, copy_port b (⟨y, hp⟩ : P)] using hy)
      (disjoint_left.mpr fun _ ⟨p, hp, he⟩ ht ↦ disjoint_left.mp hST hp
        ((traceSet_mem (attach := attach) b p T).mp (he ▸ ht)))
      (disjoint_left.mpr fun _ ⟨p, hp, he⟩ hf ↦ hp.2 <| by
        have hx := hc.closure_preimage_subset F (he ▸ hf)
        simpa only [mem_preimage, copy_port] using hx)
      (disjoint_right.mpr fun _ ⟨p, hp, he⟩ he' ↦ hp.2 <| by
        have hx := hc.closure_preimage_subset E (he ▸ he')
        simpa only [mem_preimage, copy_port] using hx)
    exact ⟨G, H, hG, hH, hEG, hFH, hGH,
      fun p ↦ (hg p p.property).trans (traceSet_mem (attach := attach) b p S),
      fun p ↦ (hh p p.property).trans (traceSet_mem (attach := attach) b p T)⟩
  choose G H hG hH hEG hFH hGH hg hh using hp
  refine ⟨glueSet S G, glueSet T H,
    isOpen_glueSet (hU.sdiff (isClosed_closure.preimage continuous_spine)) hG hg,
    isOpen_glueSet (hV.sdiff (isClosed_closure.preimage continuous_spine)) hH hh,
    subset_glueSet hES hEG, subset_glueSet hFT hFH, disjoint_left.mpr ?_⟩
  rintro (z | ⟨b, y⟩)
  · exact fun hs ht ↦ disjoint_left.mp hST hs ht
  · exact fun hs ht ↦ disjoint_left.mp (hGH b) hs ht

/-- A normal spine with completely normal copies yields a normal adjunction. -/
theorem normalSpace [NormalSpace Z] [CompletelyNormalSpace Y]
    (hP : ∀ s ⊆ P, IsClosed s) : NormalSpace W where
  normal E F hE hF hd := glued_separation hP (by rwa [hE.closure_eq]) (by rwa [hF.closure_eq])
    (normal_separation (hE.preimage continuous_spine) (hF.preimage continuous_spine)
      (hd.preimage spine))

/-- Complete normality is preserved by attaching along a closed discrete subspace. -/
theorem completelyNormalSpace [CompletelyNormalSpace Z] [CompletelyNormalSpace Y]
    (hP : ∀ s ⊆ P, IsClosed s) : CompletelyNormalSpace W where
  completely_normal E F hEF hFE := separatedNhds_iff_disjoint.mp <| glued_separation hP hEF hFE <|
    separatedNhds_iff_disjoint.mpr (completely_normal
      ((hEF.preimage spine).mono_left (continuous_spine.closure_preimage_subset E))
      ((hFE.preimage spine).mono_right (continuous_spine.closure_preimage_subset F)))

/-- Countable metacompactness is preserved by attaching along a closed discrete subspace. -/
theorem countablyMetacompactSpace [CountablyMetacompactSpace Z] [CountablyMetacompactSpace Y]
    (hP : ∀ s ⊆ P, IsClosed s) : CountablyMetacompactSpace W := by
  apply countablyMetacompactSpace_of_open_envelopes
  intro F hF hm hi
  obtain ⟨S, hS, hFS, hSm, hSi⟩ := exists_antitone_open_envelopes (fun n ↦ spine ⁻¹' F n)
    (fun n ↦ (hF n).preimage continuous_spine) (fun _ _ h ↦ preimage_mono (hm h))
    (by rw [← preimage_iInter, hi, preimage_empty])
  have hp (b : B) := exists_open_envelopes_with_traces hP (fun n ↦ copy b ⁻¹' F n)
    (fun n ↦ traceSet (attach := attach) b (S n)) (fun n ↦ (hF n).preimage (continuous_copy b))
    (fun _ _ h ↦ preimage_mono (hm h)) (by rw [← preimage_iInter, hi, preimage_empty])
    (fun n _ ⟨p, _, he⟩ ↦ he ▸ p.property) (fun n y ⟨hy, hp⟩ ↦
      (traceSet_mem (attach := attach) b ⟨y, hp⟩ (S n)).mpr <| hFS n <| by
        simpa only [mem_preimage, copy_port b (⟨y, hp⟩ : P)] using hy)
    (fun _ _ h ↦ image_mono (preimage_mono (hSm h))) (by
      apply eq_empty_of_forall_notMem
      intro y hy
      obtain ⟨p, _, he⟩ := mem_iInter.mp hy 0
      have hs : attach b p ∈ ⋂ n, S n := mem_iInter.mpr fun n ↦
        (traceSet_mem (attach := attach) b p _).mp (he ▸ mem_iInter.mp hy n)
      simp [hSi] at hs)
  choose V hV hFV hiV hVS using hp
  refine ⟨fun n ↦ glueSet (S n) (fun b ↦ V b n), fun n ↦ isOpen_glueSet (hS n) (hV · n)
    (fun b p ↦ (hVS b n p p.property).trans (traceSet_mem (attach := attach) b p (S n))),
    fun n ↦ subset_glueSet (hFS n) (hFV · n), eq_empty_of_forall_notMem ?_⟩
  rintro (z | ⟨b, y⟩) hx
  · have h : z ∈ ⋂ n, S n := mem_iInter.mpr fun n ↦ mem_iInter.mp hx n
    simp [hSi] at h
  · have h : y.val ∈ ⋂ n, V b n := mem_iInter.mpr fun n ↦ mem_iInter.mp hx n
    simp [hiV b] at h

end TopologyByExample.PortAdjunction

end

end _Consolidated_011

-- Source: TopologyByExample.Theorems.SigmaProductNormality
section _Consolidated_012

/-!
# Finite supports in a Cantor cube

Unit vectors converge to the origin along the cofinite filter, preventing a countable
intersection of open sets from isolating it for an uncountable index set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.SigmaProductCantorCube

variable {ι : Type*}

/-- On an uncountable set of indices the zero function is not a Gδ point. -/
theorem not_perfectlyNormalSpace [Uncountable ι] : ¬PerfectlyNormalSpace (SigmaProduct ι) := by
  classical
  intro h
  let z : SigmaProduct ι := ⟨fun _ ↦ false,by change {i : ι | false = true}.Finite; simp⟩
  have ht : Tendsto (single : ι → SigmaProduct ι) cofinite (𝓝 z) := by
    rw [tendsto_subtype_rng,tendsto_pi_nhds]
    intro i
    apply tendsto_nhds_of_eventually_eq
    filter_upwards [eventually_cofinite_ne i] with j hj
    simp [single_apply,z,hj.symm]
  obtain ⟨U,ho,he⟩ := (isClosed_singleton (x := z)).isGδ.eq_iInter_nat
  have hf (n) : {i : ι | single i ∉ U n}.Finite :=
    ht ((ho n).mem_nhds (mem_iInter.mp (he ▸ mem_singleton _) n))
  obtain ⟨i,hi⟩ := nonempty_compl.mpr (show (⋃ n, {i : ι | single i ∉ U n}) ≠ univ from
    fun h ↦ not_countable_univ (h ▸ countable_iUnion (fun n ↦ (hf n).countable)))
  have h : single i ∈ ({z} : Set (SigmaProduct ι)) := by
    rw [he]
    exact mem_iInter.mpr fun n ↦ by_contra fun hn ↦ hi (mem_iUnion.mpr ⟨n,hn⟩)
  have hh := congrArg (fun a : SigmaProduct ι ↦ a.val i) (show single i = z from h)
  simp [z,single_apply] at hh

/-- In particular, the finite-support cube on the power set of the reals
is not perfectly normal. -/
theorem not_perfectlyNormalSpace_powerset :
    ¬PerfectlyNormalSpace (SigmaProduct (Set ℝ)) := by
  have : Uncountable (Set ℝ) :=
    Function.Injective.uncountable (f := fun x : ℝ ↦ ({x} : Set ℝ)) singleton_injective
  exact not_perfectlyNormalSpace

end TopologyByExample.OpenProblems.Solutions.SigmaProductCantorCube

end

end _Consolidated_012

-- Source: TopologyByExample.Theorems.WeakSeparationSum
section _Consolidated_013

/-!
# Anticompactness and the KC square property of a disjoint sum

The diagonal of a compact set in a sum splits into the diagonals of its two compact parts.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- A sum is anticompact exactly when both summands are anticompact. -/
theorem anticompactSpace_sum_iff :
    AnticompactSpace (X ⊕ Y) ↔ AnticompactSpace X ∧ AnticompactSpace Y := by
  constructor
  · intro h
    exact ⟨⟨fun s hs ↦ (finite_image_iff Sum.inl_injective.injOn).mp
      (h.finite_of_isCompact _ (hs.image continuous_inl))⟩,
      ⟨fun s hs ↦ (finite_image_iff Sum.inr_injective.injOn).mp
      (h.finite_of_isCompact _ (hs.image continuous_inr))⟩⟩
  · rintro ⟨hX, hY⟩
    exact ⟨fun s hs ↦ finite_preimage_inl_and_inr.mp
      ⟨hX.finite_of_isCompact _ (IsClosedEmbedding.inl.isCompact_preimage hs),
       hY.finite_of_isCompact _ (IsClosedEmbedding.inr.isCompact_preimage hs)⟩⟩

/-- Testing only the diagonals of compact sets suffices to test the KC square property. -/
theorem kcSquare_iff_isClosed_diag :
    KCSquare X ↔ ∀ s : Set X, IsCompact s → IsClosed (Function.diag '' s) := by
  constructor
  · intro h s hs
    exact KCSpace.isClosed_of_isCompact (self := h.kc) _
      (hs.image (continuous_id.prodMk continuous_id))
  · intro h
    apply kcSquare_iff.mpr
    intro s hs
    have hc := h s hs
    constructor
    · have hd : Continuous (Function.diag : X → X × X) := continuous_id.prodMk continuous_id
      simpa only [preimage_image_eq _ Function.diag_injective] using hc.preimage hd
    · rw [t2_iff_isClosed_diagonal]
      have he : Prod.map (Subtype.val : s → X) (Subtype.val : s → X) ⁻¹'
          (Function.diag '' s) = diagonal s := by
        ext ⟨⟨x, hx⟩, ⟨y, hy⟩⟩
        simp [diag_image, hx, hy]
      rw [← he]
      exact hc.preimage (continuous_subtypeVal.prodMap continuous_subtypeVal)

private theorem kcSquare_of_isClosedEmbedding {f : X → Y} (hf : IsClosedEmbedding f)
    (h : KCSquare Y) : KCSquare X := by
  have he := hf.prodMap hf
  refine ⟨⟨fun s hs ↦ he.isClosed_iff_image_isClosed.mpr ?_⟩⟩
  exact KCSpace.isClosed_of_isCompact (self := h.kc) _ (hs.image he.continuous)

/-- A sum has KC square exactly when both summands have KC square. -/
theorem kcSquare_sum_iff : KCSquare (X ⊕ Y) ↔ KCSquare X ∧ KCSquare Y := by
  constructor
  · intro h
    exact ⟨kcSquare_of_isClosedEmbedding .inl h, kcSquare_of_isClosedEmbedding .inr h⟩
  · rintro ⟨hX, hY⟩
    apply kcSquare_iff_isClosed_diag.mpr
    intro s hs
    have h₁ := kcSquare_iff_isClosed_diag.mp hX _ (IsClosedEmbedding.inl.isCompact_preimage hs)
    have h₂ := kcSquare_iff_isClosed_diag.mp hY _ (IsClosedEmbedding.inr.isCompact_preimage hs)
    have el : IsClosedEmbedding (Sum.inl : X → X ⊕ Y) := .inl
    have er : IsClosedEmbedding (Sum.inr : Y → X ⊕ Y) := .inr
    have hl := (el.prodMap el).isClosedMap _ h₁
    have hr := (er.prodMap er).isClosedMap _ h₂
    rw [← image_preimage_inl_union_image_preimage_inr s, image_union, image_image, image_image]
    rw [image_image] at hl hr
    exact hl.union hr

end TopologyByExample

end

end _Consolidated_013
