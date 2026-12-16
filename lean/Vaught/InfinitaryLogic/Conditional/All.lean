/-
Copyright (c) 2026 Cameron Freer, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Cameron Freer, Deklan Webster
-/
module

public import InfinitaryLogic.Descriptive.Part01
public import InfinitaryLogic.Descriptive.Part02
public import InfinitaryLogic.ModelTheory.Part02
public import Mathlib.MeasureTheory.Constructions.Polish.Basic
public import Mathlib.Topology.MetricSpace.Perfect
public import Mathlib.Topology.MetricSpace.Polish

/-!
# `InfinitaryLogic.Conditional.All`

Consolidated from 5 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: InfinitaryLogic.Conditional.SilverBurgess
section _Consolidated_001

/-!
# Silver-Burgess Dichotomy for Borel Equivalence Relations

This file proves the Silver-Burgess splitting lemmas and Silver's theorem for closed
equivalence relations on Polish spaces; the Borel case and the full
`SilverBurgessDichotomy` for standard Borel spaces are derived in
`GandyHarrington.lean` (sorry-free since 2026-06-10).

## Main Results

The perfect-set and Polish-quotient cardinal facts this file used to open with now live in
`InfinitaryLogic/Topology/Perfect.lean` (`Perfect.mk_eq_continuum`) and
`InfinitaryLogic/Descriptive/PerfectAntichain.lean` (`continuum_classes_of_perfect_transversal`,
and the three companions).  The names are the same,
but the statements are not identical: several now assume less than they did here — in
particular `continuum_classes_of_perfect_transversal` no longer requires second countability.
None of them mentions a dichotomy or a splitting hypothesis.

- `splitting_lemma_closed`: Closed equiv relation with uncountably many classes splits
  into disjoint closed pieces, each uncountable, cross-inequivalent.
- `splitting_lemma_closed_small_diam`: the same splitting with diameter ≤ ε control
  (shrink around a condensation point first).
- `silver_core_closed`: Silver's theorem for closed equivalence relations on Polish spaces,
  obtained by feeding `splitting_lemma_closed_small_diam` to the abstract Cantor-antichain
  builder `CantorScheme.exists_antichain_map_of_splitting`
  (`InfinitaryLogic/Descriptive/CantorAntichain.lean`).
- `silver_core_polish` and `silverBurgessDichotomy` live in `GandyHarrington.lean`,
  derived from `gandy_harrington_for_relation` (proved via the category route in
  `SilverCategoryRoute.lean`).

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Cardinal Set MeasureTheory

universe u v

/-! ### Splitting lemma for closed equivalence relations -/

/-- A condensation point for E-classes in U: every open neighborhood meets
uncountably many E-classes. -/
def IsClassCondensationPt (r : Setoid α) [TopologicalSpace α] (U : Set α) (x : α) : Prop :=
  x ∈ U ∧ ∀ V : Set α, IsOpen V → x ∈ V → ¬(Set.Countable {q : Quotient r | ∃ y ∈ U ∩ V, ⟦y⟧ = q})

/-- In a second-countable space, if U meets uncountably many E-classes,
there exist condensation points in uncountably many classes. -/
theorem exists_classCondensationPt_of_uncountable {α : Type u}
    [TopologicalSpace α] [SecondCountableTopology α]
    (r : Setoid α) {U : Set α}
    (hunc : ¬(Set.Countable {q : Quotient r | ∃ y ∈ U, ⟦y⟧ = q})) :
    ∃ x, IsClassCondensationPt r U x := by
  -- By contradiction: if no condensation point, every class in U is covered
  -- by a countable-basis element witnessing countability, giving a contradiction.
  by_contra h_no_cond
  push Not at h_no_cond
  -- h_no_cond : ∀ x, ¬IsClassCondensationPt r U x
  -- i.e., ∀ x, x ∉ U ∨ ∃ V, IsOpen V ∧ x ∈ V ∧ Countable {q | ∃ y ∈ U ∩ V, ⟦y⟧ = q}
  simp only [IsClassCondensationPt, not_and_or, not_forall, not_not] at h_no_cond
  -- Get a countable topological basis
  obtain ⟨basis, hbasis_count, _, hbasis⟩ := TopologicalSpace.exists_countable_basis α
  -- For each y ∈ U, find a basis element containing y with countably many classes
  have h_cover : ∀ y ∈ U, ∃ B ∈ basis, y ∈ B ∧
      Set.Countable {q : Quotient r | ∃ z ∈ U ∩ B, ⟦z⟧ = q} := by
    intro y hy
    rcases h_no_cond y with h_notU | ⟨V, hV_open, hV_mem, hV_count⟩
    · exact absurd hy h_notU
    · obtain ⟨B, hB_mem, hB_y, hB_sub⟩ := hbasis.exists_subset_of_mem_open hV_mem hV_open
      refine ⟨B, hB_mem, hB_y, hV_count.mono (fun q hq => ?_)⟩
      obtain ⟨z, ⟨hz_U, hz_B⟩, hz_eq⟩ := hq
      exact ⟨z, ⟨hz_U, hB_sub hz_B⟩, hz_eq⟩
  -- The classes meeting U are covered by the countable union over basis elements
  apply hunc
  have h_sub : {q : Quotient r | ∃ y ∈ U, ⟦y⟧ = q} ⊆
      ⋃ B ∈ basis, {q : Quotient r | ∃ z ∈ U ∩ B, ⟦z⟧ = q} := by
    intro q ⟨y, hy_U, hy_eq⟩
    obtain ⟨B, hB_mem, hB_y, _⟩ := h_cover y hy_U
    exact Set.mem_biUnion hB_mem ⟨y, ⟨hy_U, hB_y⟩, hy_eq⟩
  -- Each piece in the union is countable (by the cover property, we only need
  -- that it's a subset of countable sets). Actually, we use the countable union directly.
  -- Define the "countable" basis elements
  set S := {B ∈ basis | Set.Countable {q : Quotient r | ∃ z ∈ U ∩ B, ⟦z⟧ = q}} with hS_def
  -- Refine the subset to use only S
  have h_sub' : {q : Quotient r | ∃ y ∈ U, ⟦y⟧ = q} ⊆
      ⋃ B ∈ S, {q : Quotient r | ∃ z ∈ U ∩ B, ⟦z⟧ = q} := by
    intro q ⟨y, hy_U, hy_eq⟩
    obtain ⟨B, hB_mem, hB_y, hB_count⟩ := h_cover y hy_U
    exact Set.mem_biUnion (show B ∈ S from ⟨hB_mem, hB_count⟩) ⟨y, ⟨hy_U, hB_y⟩, hy_eq⟩
  have hS : S.Countable := hbasis_count.mono (fun _ h => h.1)
  exact (hS.biUnion (fun B hB => hB.2)).mono h_sub'

/-- In a second-countable space, if U meets uncountably many E-classes,
then uncountably many classes have a condensation point representative in U. -/
theorem uncountable_classCondensationPt_classes {α : Type u}
    [TopologicalSpace α] [SecondCountableTopology α]
    (r : Setoid α) {U : Set α}
    (hunc : ¬(Set.Countable {q : Quotient r | ∃ y ∈ U, ⟦y⟧ = q})) :
    ¬(Set.Countable {q : Quotient r | ∃ x, IsClassCondensationPt r U x ∧ ⟦x⟧ = q}) := by
  -- The set of non-condensation classes is countable (same argument as above).
  obtain ⟨basis, hbasis_count, _, hbasis⟩ := TopologicalSpace.exists_countable_basis α
  -- Non-condensation classes: those where every representative in U has a "small" basis nbhd
  set condensClasses := {q : Quotient r | ∃ x, IsClassCondensationPt r U x ∧ ⟦x⟧ = q}
  set allClasses := {q : Quotient r | ∃ y ∈ U, ⟦y⟧ = q}
  -- Show allClasses \ condensClasses is countable
  suffices h : (allClasses \ condensClasses).Countable by
    intro h_cond_count
    exact hunc (h.union h_cond_count |>.mono (Set.subset_union_left.trans
      (by intro q; simp only [Set.mem_union, Set.mem_sdiff]; tauto)))
  -- For each q ∈ allClasses \ condensClasses, every representative y ∈ U of q
  -- is NOT a condensation point, so has a basis nbhd with countably many classes.
  -- Key: allClasses \ condensClasses ⊆ ⋃ (B ∈ "countable" basis elts), classes(U ∩ B)
  suffices h_sub : allClasses \ condensClasses ⊆
      ⋃ (B : Set α) (_ : B ∈ basis ∧ Set.Countable {q : Quotient r | ∃ z ∈ U ∩ B, ⟦z⟧ = q}),
        {q : Quotient r | ∃ z ∈ U ∩ B, ⟦z⟧ = q} by
    have hS_count : Set.Countable {B : Set α | B ∈ basis ∧
        Set.Countable {q : Quotient r | ∃ z ∈ U ∩ B, ⟦z⟧ = q}} :=
      hbasis_count.mono (fun _ h => h.1)
    exact (hS_count.biUnion (fun B hB => hB.2)).mono h_sub
  intro q ⟨hq_all, hq_not_cond⟩
  obtain ⟨y, hy_U, hy_eq⟩ := hq_all
  -- y is not a condensation point
  simp only [condensClasses, Set.mem_ofPred_eq, not_exists, not_and] at hq_not_cond
  have h_not_cond : ¬IsClassCondensationPt r U y := by
    intro h_cond
    exact hq_not_cond y h_cond hy_eq
  simp only [IsClassCondensationPt, not_and_or, not_forall, not_not] at h_not_cond
  rcases h_not_cond with h_notU | ⟨V, hV_open, hV_mem, hV_count⟩
  · exact absurd hy_U h_notU
  · obtain ⟨B, hB_mem, hB_y, hB_sub⟩ := hbasis.exists_subset_of_mem_open hV_mem hV_open
    have hB_count : Set.Countable {q : Quotient r | ∃ z ∈ U ∩ B, ⟦z⟧ = q} := by
      exact hV_count.mono (fun q hq => by
        obtain ⟨z, ⟨hz_U, hz_B⟩, hz_eq⟩ := hq
        exact ⟨z, ⟨hz_U, hB_sub hz_B⟩, hz_eq⟩)
    exact Set.mem_iUnion₂.mpr ⟨B, ⟨hB_mem, hB_count⟩, y, ⟨hy_U, hB_y⟩, hy_eq⟩

/-- **Splitting lemma** for closed equivalence relations on metric spaces.
If a closed set U meets uncountably many classes of a closed equivalence
relation, it contains disjoint closed subsets each meeting uncountably
many classes with no cross-equivalence. -/
theorem splitting_lemma_closed {α : Type u}
    [MetricSpace α] [SecondCountableTopology α]
    (r : Setoid α) (hclosed_r : IsClosed {p : α × α | r.r p.1 p.2})
    {U : Set α} (hU : IsClosed U)
    (hunc : ¬(Set.Countable {q : Quotient r | ∃ y ∈ U, ⟦y⟧ = q})) :
    ∃ U₀ U₁ : Set α,
      IsClosed U₀ ∧ IsClosed U₁ ∧
      U₀ ⊆ U ∧ U₁ ⊆ U ∧
      Disjoint (U₀ : Set α) U₁ ∧
      ¬(Set.Countable {q : Quotient r | ∃ y ∈ U₀, ⟦y⟧ = q}) ∧
      ¬(Set.Countable {q : Quotient r | ∃ y ∈ U₁, ⟦y⟧ = q}) ∧
      (∀ x ∈ U₀, ∀ y ∈ U₁, ¬ r.r x y) := by
  -- Step 1: Get uncountably many condensation classes
  have hunc_cond := uncountable_classCondensationPt_classes r hunc
  -- Step 2: Pick two condensation points in DIFFERENT classes
  -- First pick one condensation point
  have hne : (({q : Quotient r | ∃ x, IsClassCondensationPt r U x ∧ ⟦x⟧ = q})
      : Set _).Nonempty := by
    by_contra h
    rw [Set.not_nonempty_iff_eq_empty] at h
    exact hunc_cond (h ▸ Set.countable_empty)
  obtain ⟨q₀, x₀, hx₀_cond, hx₀_eq⟩ := hne
  -- Now pick a second condensation point in a different class
  have hne2 : ({q : Quotient r | ∃ x, IsClassCondensationPt r U x ∧ ⟦x⟧ = q} \ {q₀}).Nonempty := by
    by_contra h
    rw [Set.not_nonempty_iff_eq_empty] at h
    have : {q : Quotient r | ∃ x, IsClassCondensationPt r U x ∧ ⟦x⟧ = q} ⊆ {q₀} := by
      intro q hq
      by_contra hq_ne
      exact (h ▸ (Set.mem_empty_iff_false q).mp : ¬_) ⟨hq, hq_ne⟩
    exact hunc_cond ((Set.countable_singleton q₀).mono this)
  obtain ⟨q₁, ⟨x₁, hx₁_cond, hx₁_eq⟩, hq₁_ne⟩ := hne2
  simp only [Set.mem_singleton_iff] at hq₁_ne
  -- x₀ and x₁ are in different classes
  have hx₀_mem : x₀ ∈ U := hx₀_cond.1
  have hx₁_mem : x₁ ∈ U := hx₁_cond.1
  have h_not_equiv : ¬ r.r x₀ x₁ := by
    intro h_eq
    apply hq₁_ne
    rw [← hx₀_eq, ← hx₁_eq]
    exact Quotient.sound (r.iseqv.symm h_eq)
  -- Step 3: Since E is closed, Eᶜ is open and contains (x₀, x₁)
  have h_open_compl : IsOpen {p : α × α | r.r p.1 p.2}ᶜ := hclosed_r.isOpen_compl
  have h_mem_compl : (x₀, x₁) ∈ {p : α × α | r.r p.1 p.2}ᶜ := h_not_equiv
  -- Use product topology to get open neighborhoods V₀, V₁
  obtain ⟨V₀, V₁, hV₀_open, hV₁_open, hV₀_mem, hV₁_mem, hV_prod⟩ :=
    isOpen_prod_iff.mp h_open_compl x₀ x₁ h_mem_compl
  -- Step 4: Use metric structure to get ε-balls inside V₀, V₁
  obtain ⟨ε₀, hε₀_pos, hε₀_sub⟩ := Metric.isOpen_iff.mp hV₀_open x₀ hV₀_mem
  obtain ⟨ε₁, hε₁_pos, hε₁_sub⟩ := Metric.isOpen_iff.mp hV₁_open x₁ hV₁_mem
  -- Positive distance between x₀ and x₁ (since they're in different classes, and in a metric space)
  -- Actually, we need x₀ ≠ x₁. Since they're in different classes, they can't be equal.
  have hx_ne : x₀ ≠ x₁ := by
    intro h_eq
    exact h_not_equiv (h_eq ▸ r.iseqv.refl x₀)
  have h_dist_pos : 0 < dist x₀ x₁ := dist_pos.mpr hx_ne
  -- Pick ε strictly less than ε₀, ε₁, and dist/3 for all conditions
  set ε := min (min (ε₀ / 2) (ε₁ / 2)) (dist x₀ x₁ / 4) with hε_def
  have hε_pos : 0 < ε :=
    lt_min (lt_min (half_pos hε₀_pos) (half_pos hε₁_pos)) (div_pos h_dist_pos (by norm_num))
  have hε_lt_ε₀ : ε < ε₀ :=
    lt_of_le_of_lt (min_le_left _ _) (lt_of_le_of_lt (min_le_left _ _) (half_lt_self hε₀_pos))
  have hε_lt_ε₁ : ε < ε₁ :=
    lt_of_le_of_lt (min_le_left _ _) (lt_of_le_of_lt (min_le_right _ _) (half_lt_self hε₁_pos))
  have hε_le_dist4 : ε ≤ dist x₀ x₁ / 4 := min_le_right _ _
  -- Define U₀ and U₁
  refine ⟨U ∩ Metric.closedBall x₀ ε, U ∩ Metric.closedBall x₁ ε, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  -- IsClosed U₀
  · exact hU.inter Metric.isClosed_closedBall
  -- IsClosed U₁
  · exact hU.inter Metric.isClosed_closedBall
  -- U₀ ⊆ U
  · exact Set.inter_subset_left
  -- U₁ ⊆ U
  · exact Set.inter_subset_left
  -- Disjoint U₀ U₁
  · have h_disj : Disjoint (Metric.closedBall x₀ ε) (Metric.closedBall x₁ ε) := by
      apply Metric.closedBall_disjoint_closedBall
      calc ε + ε ≤ dist x₀ x₁ / 4 + dist x₀ x₁ / 4 := add_le_add hε_le_dist4 hε_le_dist4
        _ = dist x₀ x₁ / 2 := by ring
        _ < dist x₀ x₁ := half_lt_self h_dist_pos
    exact h_disj.mono Set.inter_subset_right Set.inter_subset_right
  -- Uncountably many classes in U₀
  · have hball_open₀ : IsOpen (Metric.ball x₀ ε) := Metric.isOpen_ball
    have hball_mem₀ : x₀ ∈ Metric.ball x₀ ε := Metric.mem_ball_self hε_pos
    -- x₀ is a condensation point, so U ∩ ball x₀ ε meets uncountably many classes
    have hunc₀ := hx₀_cond.2 _ hball_open₀ hball_mem₀
    -- classes meeting U ∩ ball x₀ ε ⊆ classes meeting U ∩ closedBall x₀ ε
    exact fun h_count => hunc₀ (h_count.mono (fun q hq => by
      obtain ⟨z, ⟨hz_U, hz_ball⟩, hz_eq⟩ := hq
      exact ⟨z, ⟨hz_U, Metric.ball_subset_closedBall hz_ball⟩, hz_eq⟩))
  -- Uncountably many classes in U₁
  · have hball_open₁ : IsOpen (Metric.ball x₁ ε) := Metric.isOpen_ball
    have hball_mem₁ : x₁ ∈ Metric.ball x₁ ε := Metric.mem_ball_self hε_pos
    have hunc₁ := hx₁_cond.2 _ hball_open₁ hball_mem₁
    exact fun h_count => hunc₁ (h_count.mono (fun q hq => by
      obtain ⟨z, ⟨hz_U, hz_ball⟩, hz_eq⟩ := hq
      exact ⟨z, ⟨hz_U, Metric.ball_subset_closedBall hz_ball⟩, hz_eq⟩))
  -- Cross-disjointness: ∀ a ∈ U₀, ∀ b ∈ U₁, ¬ r.r a b
  · intro a ⟨_, ha_ball⟩ b ⟨_, hb_ball⟩ h_r
    -- a ∈ closedBall x₀ ε ⊆ ball x₀ ε₀ ⊆ V₀
    have ha_V₀ : a ∈ V₀ := hε₀_sub (Metric.closedBall_subset_ball hε_lt_ε₀ ha_ball)
    -- b ∈ closedBall x₁ ε ⊆ ball x₁ ε₁ ⊆ V₁
    have hb_V₁ : b ∈ V₁ := hε₁_sub (Metric.closedBall_subset_ball hε_lt_ε₁ hb_ball)
    -- (a, b) ∈ V₀ ×ˢ V₁ ⊆ Eᶜ, so ¬ r.r a b
    exact hV_prod (Set.mk_mem_prod ha_V₀ hb_V₁) h_r

/-- **Small-diameter splitting** for closed equivalence relations: a closed set meeting
uncountably many classes splits into two disjoint closed pieces of diameter ≤ ε, each
nonempty, each meeting uncountably many classes, with no cross-equivalence. Obtained from
`splitting_lemma_closed` by first shrinking around a condensation point. -/
theorem splitting_lemma_closed_small_diam {α : Type u}
    [MetricSpace α] [SecondCountableTopology α]
    (r : Setoid α) (hclosed_r : IsClosed {p : α × α | r.r p.1 p.2})
    {E : Set α} (hE_cl : IsClosed E)
    (hE_unc : ¬Set.Countable {q : Quotient r | ∃ y ∈ E, ⟦y⟧ = q})
    {ε : ENNReal} (hε : 0 < ε) :
    ∃ E₀ E₁ : Set α,
      (IsClosed E₀ ∧ E₀.Nonempty ∧ E₀ ⊆ E ∧ Metric.ediam E₀ ≤ ε ∧
        ¬Set.Countable {q : Quotient r | ∃ y ∈ E₀, ⟦y⟧ = q}) ∧
      (IsClosed E₁ ∧ E₁.Nonempty ∧ E₁ ⊆ E ∧ Metric.ediam E₁ ≤ ε ∧
        ¬Set.Countable {q : Quotient r | ∃ y ∈ E₁, ⟦y⟧ = q}) ∧
      Disjoint E₀ E₁ ∧
      (∀ x ∈ E₀, ∀ y ∈ E₁, ¬ r.r x y) := by
  -- Pick a condensation point
  obtain ⟨x₀, hx₀_mem, hx₀_cond⟩ :=
    exists_classCondensationPt_of_uncountable r hE_unc
  -- Get a real radius δ > 0 with 2 * ofReal δ ≤ ε
  obtain ⟨δ, hδ_pos, hδ_bound⟩ : ∃ δ : ℝ, 0 < δ ∧ 2 * ENNReal.ofReal δ ≤ ε := by
    by_cases hε_top : ε = ⊤
    · exact ⟨1, one_pos, by simp [hε_top]⟩
    · have hε2_ne : ε / 2 ≠ ⊤ := ENNReal.div_ne_top hε_top (by norm_num)
      have hε2_pos : 0 < ε / 2 := ENNReal.div_pos hε.ne' (by norm_num)
      refine ⟨(ε / 2).toReal, ENNReal.toReal_pos hε2_pos.ne' hε2_ne, ?_⟩
      rw [ENNReal.ofReal_toReal hε2_ne, two_mul, ENNReal.add_halves]
  -- Shrink to E ∩ closedBall x₀ δ; this is still closed and uncountable-classes
  set E' := E ∩ Metric.closedBall x₀ δ with hE'_def
  have hE'_cl : IsClosed E' := hE_cl.inter Metric.isClosed_closedBall
  have hE'_unc : ¬Set.Countable {q : Quotient r | ∃ y ∈ E', ⟦y⟧ = q} := by
    intro h_count
    apply hx₀_cond (Metric.ball x₀ δ) Metric.isOpen_ball (Metric.mem_ball_self hδ_pos)
    exact h_count.mono fun q hq => by
      obtain ⟨y, ⟨hy_E, hy_ball⟩, hy_eq⟩ := hq
      exact ⟨y, ⟨hy_E, Metric.ball_subset_closedBall hy_ball⟩, hy_eq⟩
  -- Split E'
  obtain ⟨U₀, U₁, hU₀_cl, hU₁_cl, hU₀_sub, hU₁_sub, hU_disj,
    hU₀_unc, hU₁_unc, hU_cross⟩ :=
    splitting_lemma_closed r hclosed_r hE'_cl hE'_unc
  -- U₀, U₁ ⊆ E' ⊆ closedBall x₀ δ, so ediam ≤ 2δ ≤ ε
  -- `EMetric.closedBall` moved to `Metric.closedEBall` and `Metric.emetric_closedBall` was
  -- renamed to `Metric.closedEBall_ofReal`.
  have hball_eq : Metric.closedBall x₀ δ = Metric.closedEBall x₀ (ENNReal.ofReal δ) :=
    (Metric.closedEBall_ofReal hδ_pos.le).symm
  have hball_diam : Metric.ediam (Metric.closedBall x₀ δ) ≤ 2 * ENNReal.ofReal δ := by
    rw [hball_eq]; exact Metric.ediam_closedEBall_le
  have hU₀_diam : Metric.ediam U₀ ≤ ε :=
    (Metric.ediam_mono (hU₀_sub.trans Set.inter_subset_right)).trans
      (hball_diam.trans hδ_bound)
  have hU₁_diam : Metric.ediam U₁ ≤ ε :=
    (Metric.ediam_mono (hU₁_sub.trans Set.inter_subset_right)).trans
      (hball_diam.trans hδ_bound)
  have hU₀_ne : U₀.Nonempty := by
    by_contra h; rw [Set.not_nonempty_iff_eq_empty] at h
    exact hU₀_unc (h ▸ by simp [Set.countable_empty])
  have hU₁_ne : U₁.Nonempty := by
    by_contra h; rw [Set.not_nonempty_iff_eq_empty] at h
    exact hU₁_unc (h ▸ by simp [Set.countable_empty])
  exact ⟨U₀, U₁,
    ⟨hU₀_cl, hU₀_ne, hU₀_sub.trans Set.inter_subset_left, hU₀_diam, hU₀_unc⟩,
    ⟨hU₁_cl, hU₁_ne, hU₁_sub.trans Set.inter_subset_left, hU₁_diam, hU₁_unc⟩,
    hU_disj, hU_cross⟩

/-! ### Core Silver theorem -/

/-- **Silver's theorem** (core Polish space version, for closed equivalence
relations): A closed equivalence relation on a Polish space has countably many
equivalence classes, or admits a continuous injection from Cantor space whose
images are pairwise inequivalent. -/
theorem silver_core_closed {α : Type u}
    [MetricSpace α] [CompleteSpace α] [SecondCountableTopology α]
    (r : Setoid α) (hclosed_r : IsClosed {p : α × α | r.r p.1 p.2}) :
    Countable (Quotient r) ∨
      ∃ f : (ℕ → Bool) → α,
        Continuous f ∧ Function.Injective f ∧
        ∀ a b, a ≠ b → ¬ r.r (f a) (f b) := by
  -- Case split: countable or uncountable quotient
  by_cases hcount : Set.Countable {q : Quotient r | ∃ y ∈ Set.univ, ⟦y⟧ = q}
  · left
    have : Set.Countable (Set.univ : Set (Quotient r)) := by
      convert hcount using 1; ext q; simp [Quotient.exists_rep]
    exact Set.countable_univ_iff.mp this
  · right
    -- Instantiate the abstract Cantor-antichain builder with the largeness predicate
    -- "closed and meeting uncountably many classes"; the splitting hypothesis is
    -- `splitting_lemma_closed_small_diam`.
    obtain ⟨f, hcont, hinj, -, hanti⟩ :=
      CantorScheme.exists_antichain_map_of_splitting r
        (P := fun F => IsClosed F ∧
          ¬Set.Countable {q : Quotient r | ∃ y ∈ F, ⟦y⟧ = q})
        (fun F hF => hF.1)
        (fun F hF => by
          by_contra h
          rw [Set.not_nonempty_iff_eq_empty] at h
          exact hF.2 (h ▸ by simp [Set.countable_empty]))
        ⟨isClosed_univ, hcount⟩
        (fun F hF ε hε => by
          obtain ⟨E₀, E₁, ⟨h0cl, -, h0sub, h0diam, h0unc⟩,
            ⟨h1cl, -, h1sub, h1diam, h1unc⟩, -, hcross⟩ :=
            splitting_lemma_closed_small_diam r hclosed_r hF.1 hF.2 hε
          exact ⟨E₀, E₁, ⟨h0cl, h0unc⟩, ⟨h1cl, h1unc⟩,
            h0sub, h1sub, h0diam, h1diam, hcross⟩)
    exact ⟨f, hcont, hinj, hanti⟩

-- silver_core_polish and silverBurgessDichotomy are in GandyHarrington.lean
-- (which imports this file and provides the Borel→closed reduction).

-- silverBurgessDichotomy is in GandyHarrington.lean

end

end _Consolidated_001

-- Source: InfinitaryLogic.Conditional.SilverCategoryRoute
section _Consolidated_002

/-!
# Silver via the classical category route (Miller): interface layer

This file holds the route to `gandy_harrington_for_relation` (now fully proved):
Benjamin Miller's classical, forcing-free, effective-DST-free proof of
Silver's theorem ["The graph-theoretic approach to descriptive set theory", BSL 18(4), 2012,
Theorem 11; also "Forceless, ineffective, powerless proofs of descriptive dichotomy theorems,
Lecture I"]. The proof composes:

1. **KST `G₀`-dichotomy** (classical proof via the σ-ideal of Borel `G`-independent sets):
   for the graph `G = ¬E` off the diagonal, either there is a Borel ℵ₀-coloring — giving
   countably many classes — or a continuous homomorphism `φ : 2^ℕ → α` from `G_S(2^ℕ)` to `G`.
2. **Pullback + Kuratowski–Ulam**: every class of `E' = (φ × φ)⁻¹(E)` is `G_S`-independent,
   hence meager (for dense `S`); Kuratowski–Ulam then makes `E'` itself meager.
3. **Mycielski**: a meager equivalence relation on Cantor space admits a continuous map
   `ψ : 2^ℕ → 2^ℕ` with distinct points inequivalent.
4. `f = φ ∘ ψ` is the desired perfect antichain.

Steps 1–2 are packaged here as `CategoryReductionHypothesis`, step 3 as
`MycielskiCantorHypothesis`, and step 4 is **proved**: `gandy_harrington_of_category_route`
derives the exact statement of `gandy_harrington_for_relation` from the two hypotheses.

## Design note (audit outcome)

An earlier candidate design — a Gandy–Harrington-style forcing layer
(`Cond`/`split`/`fusion` on subsets of `α`) feeding `CantorScheme.exists_antichain_map` — does
NOT match this route: in Miller's proof the forcing-style largeness lives on spaces of finite
partial homomorphisms `2^n → α` (the `I_n`-positive sets inside the classical `G₀`-dichotomy
proof), not on subsets of `α`, and the final antichain is a composite `φ ∘ ψ` rather than the
limit of a scheme on `α`. Sibling cross-avoidance at finite stages is impossible for dense
relations (e.g. the pullback of `E₀`), so `exists_antichain_map` is *not* the assembly point
for this route; it remains the assembly point for the closed case (`silver_core_closed`).

## Route decomposition (all classical; no effective DST; all proved)

* `MycielskiCantorHypothesis` — proved as `mycielskiCantorHypothesis_holds`, via
  `mycielski_cantor` in `InfinitaryLogic/Descriptive/Mycielski.lean`.
* `CategoryReductionHypothesis` — decomposes into: Kuratowski–Ulam
  (`isMeagre_of_isMeagre_sections` in `InfinitaryLogic/Descriptive/KuratowskiUlam.lean`);
  the `G_S(2^ℕ)` graphs with the dense-`S` independence lemma
  (`exists_gSGraph_edge_of_not_isMeagre` and `isMeagre_pullback_class_of_gSGraph_hom` in
  `InfinitaryLogic/Descriptive/GSGraph.lean`); and the classical `G₀`-dichotomy (Miller's
  proof of KST via `I_n`-positive sets of partial homomorphisms — the hard core, proved by
  the fusion construction `G0Fusion.exists_gsGraph_hom` over the positivity machinery of
  `InfinitaryLogic/Descriptive/G0Dichotomy.lean`). The wiring
  `categoryReductionHypothesis_of_gSGraphHom` reduces it to the single Prop
  `GSGraphHomHypothesis` — a continuous homomorphism from `GSGraph canonicalS` (dense and
  sparse, see `denseWords_canonicalS` / `sparseWords_canonicalS`) into `¬r` whenever `r` is
  Borel with uncountable quotient — proved below as `gSGraphHomHypothesis_holds`, so the
  whole chain through `gandy_harrington_of_gSGraphHom` is unconditional.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

private theorem analyticCases {X : Type*} [TopologicalSpace X] {s : Set X} (hs
    : MeasureTheory.AnalyticSet s) :
      s = ∅ ∨ ∃ f : (ℕ → ℕ) → X, Continuous f ∧ Set.range f = s := by
    obtain ⟨Y, _, _, f, hf, rfl⟩ := MeasureTheory.analyticSet_iff_exists_polishSpace_range.mp hs
    cases isEmpty_or_nonempty Y
    · exact Or.inl (Set.range_eq_empty _)
    · obtain ⟨g, hg, h⟩ := PolishSpace.exists_nat_nat_continuous_surjective Y
      exact Or.inr ⟨f ∘ g, hf.comp hg, h.range_comp f⟩

universe u

open Set

/-- **Mycielski's theorem for Cantor space** (hypothesis form). A meager equivalence relation
on `ℕ → Bool` admits a continuous map of Cantor space into it with distinct points pairwise
inequivalent. Classical content: Kechris, CDST 19.1 (specialized); provable by a Cantor scheme
of basic clopen boxes avoiding, at level `n`, the first `n` nowhere dense closed sets covering
the relation. Injectivity is omitted: it follows from the antichain property and reflexivity
(see `gandy_harrington_of_category_route`). -/
def MycielskiCantorHypothesis : Prop :=
  ∀ E : Setoid (ℕ → Bool),
    IsMeagre {p : (ℕ → Bool) × (ℕ → Bool) | E.r p.1 p.2} →
    ∃ ψ : (ℕ → Bool) → (ℕ → Bool), Continuous ψ ∧
      ∀ a b : ℕ → Bool, a ≠ b → ¬ E.r (ψ a) (ψ b)

/-- **Category reduction** (hypothesis form): a Borel equivalence relation with uncountably
many classes on a Polish space admits a continuous `φ : 2^ℕ → α` whose pullback relation is
meager. This packages steps 1–2 of Miller's classical proof of Silver's theorem: the
`G₀`-dichotomy applied to the complement graph `¬r` (the coloring side is impossible with
uncountably many classes), followed by `G_S`-independence of the pullback classes and
Kuratowski–Ulam. -/
def CategoryReductionHypothesis : Prop :=
  ∀ {α : Type u} [MetricSpace α] [CompleteSpace α] [SecondCountableTopology α]
    [MeasurableSpace α] [BorelSpace α] (r : Setoid α),
    MeasurableSet {p : α × α | r.r p.1 p.2} → ¬ Countable (Quotient r) →
    ∃ φ : (ℕ → Bool) → α, Continuous φ ∧
      IsMeagre {p : (ℕ → Bool) × (ℕ → Bool) | r.r (φ p.1) (φ p.2)}

/-- **Assembly of the category route** (proved): the two hypotheses above compose to give
exactly the statement of `gandy_harrington_for_relation`. Pull `r` back along `φ` to a meager
equivalence relation on Cantor space, apply Mycielski to get `ψ`, and take `f = φ ∘ ψ`;
injectivity follows from the antichain property and reflexivity of `r`. -/
theorem gandy_harrington_of_category_route
    (hred : CategoryReductionHypothesis.{u}) (hmyc : MycielskiCantorHypothesis)
    {α : Type u} [MetricSpace α] [CompleteSpace α] [SecondCountableTopology α]
    [MeasurableSpace α] [BorelSpace α]
    (r : Setoid α) (hr : MeasurableSet {p : α × α | r.r p.1 p.2})
    (hunc : ¬ Countable (Quotient r)) :
    ∃ f : (ℕ → Bool) → α,
      Continuous f ∧ Function.Injective f ∧
      ∀ a b, a ≠ b → ¬ r.r (f a) (f b) := by
  obtain ⟨φ, hφ_cont, hφ_meager⟩ := hred r hr hunc
  -- Pull r back to Cantor space along φ
  let E : Setoid (ℕ → Bool) :=
    ⟨fun x y => r.r (φ x) (φ y),
      ⟨fun _ => r.iseqv.refl _,
       fun h => r.iseqv.symm h,
       fun h h' => r.iseqv.trans h h'⟩⟩
  obtain ⟨ψ, hψ_cont, hψ_anti⟩ := hmyc E hφ_meager
  refine ⟨φ ∘ ψ, hφ_cont.comp hψ_cont, ?_, fun a b hab => hψ_anti a b hab⟩
  intro a b hfab
  by_contra hne
  apply hψ_anti a b hne
  show r.r (φ (ψ a)) (φ (ψ b))
  rw [show φ (ψ a) = φ (ψ b) from hfab]

/-- `MycielskiCantorHypothesis` holds: proved by the level-scheduled Cantor scheme in
`InfinitaryLogic/Descriptive/Mycielski.lean`. -/
theorem mycielskiCantorHypothesis_holds : MycielskiCantorHypothesis := by
  intro E hE
  obtain ⟨ψ, hψ_cont, hψ_anti⟩ := mycielski_cantor hE
  exact ⟨ψ, hψ_cont, fun a b hab => hψ_anti a b hab⟩

/-- **Assembly, Mycielski discharged**: the category route to
`gandy_harrington_for_relation` now reduces to `CategoryReductionHypothesis` alone
(`G₀`-dichotomy + `G_S`-independence + Kuratowski–Ulam). -/
theorem gandy_harrington_of_categoryReduction
    (hred : CategoryReductionHypothesis.{u})
    {α : Type u} [MetricSpace α] [CompleteSpace α] [SecondCountableTopology α]
    [MeasurableSpace α] [BorelSpace α]
    (r : Setoid α) (hr : MeasurableSet {p : α × α | r.r p.1 p.2})
    (hunc : ¬ Countable (Quotient r)) :
    ∃ f : (ℕ → Bool) → α,
      Continuous f ∧ Function.Injective f ∧
      ∀ a b, a ≠ b → ¬ r.r (f a) (f b) :=
  gandy_harrington_of_category_route hred mycielskiCantorHypothesis_holds r hr hunc

/-- **The `G₀`-dichotomy input** (hypothesis form; proved below as
`gSGraphHomHypothesis_holds`): a Borel equivalence relation with uncountably many classes on
a Polish space admits a continuous graph homomorphism from `GSGraph canonicalS` into its
complement. This is the homomorphism half of the Kechris–Solecki–Todorcevic `G₀`-dichotomy
applied to the graph `¬r` (the coloring half is impossible: a Borel ℵ₀-coloring of `¬r`
would make the quotient countable); `canonicalS` is dense (consumed by
`isMeagre_pullback_class_of_gSGraph_hom`) and sparse (required for the dichotomy itself;
see `sparseWords_canonicalS`). -/
def GSGraphHomHypothesis : Prop :=
  ∀ {α : Type u} [MetricSpace α] [CompleteSpace α] [SecondCountableTopology α]
    [MeasurableSpace α] [BorelSpace α] (r : Setoid α),
    MeasurableSet {p : α × α | r.r p.1 p.2} → ¬ Countable (Quotient r) →
    ∃ φ : (ℕ → Bool) → α, Continuous φ ∧
      ∀ y z : ℕ → Bool, GSGraph canonicalS y z → ¬ r.r (φ y) (φ z)

/-- **2C-a wiring (proved)**: the `G₀`-dichotomy input discharges
`CategoryReductionHypothesis`. Given the homomorphism `φ`, every pullback section is meager
(`isMeagre_pullback_class_of_gSGraph_hom`, density of `canonicalS`), the pullback relation
is Baire measurable (Borel, as a continuous preimage), and Kuratowski–Ulam
(`isMeagre_of_isMeagre_sections`) makes it meager. -/
theorem categoryReductionHypothesis_of_gSGraphHom (h : GSGraphHomHypothesis.{u}) :
    CategoryReductionHypothesis.{u} := by
  intro α _ _ _ _ _ r hr hunc
  obtain ⟨φ, hφ_cont, hhom⟩ := h r hr hunc
  refine ⟨φ, hφ_cont, ?_⟩
  have hsec : ∀ a : ℕ → Bool, IsMeagre {b : ℕ → Bool | r.r (φ a) (φ b)} := fun a =>
    isMeagre_pullback_class_of_gSGraph_hom r hr denseWords_canonicalS hφ_cont hhom a
  have hmeas : Measurable fun p : (ℕ → Bool) × (ℕ → Bool) => (φ p.1, φ p.2) :=
    ((hφ_cont.comp continuous_fst).prodMk (hφ_cont.comp continuous_snd)).measurable
  exact isMeagre_of_isMeagre_sections ((hmeas hr).baireMeasurableSet) hsec

/-- **The full chain**: the `G₀`-dichotomy input alone yields the exact statement of
`gandy_harrington_for_relation`; it is fed `gSGraphHomHypothesis_holds` below. -/
theorem gandy_harrington_of_gSGraphHom (h : GSGraphHomHypothesis.{u})
    {α : Type u} [MetricSpace α] [CompleteSpace α] [SecondCountableTopology α]
    [MeasurableSpace α] [BorelSpace α]
    (r : Setoid α) (hr : MeasurableSet {p : α × α | r.r p.1 p.2})
    (hunc : ¬ Countable (Quotient r)) :
    ∃ f : (ℕ → Bool) → α,
      Continuous f ∧ Function.Injective f ∧
      ∀ a b, a ≠ b → ¬ r.r (f a) (f b) :=
  gandy_harrington_of_categoryReduction (categoryReductionHypothesis_of_gSGraphHom h) r hr hunc

/-- **The `G₀`-dichotomy input holds** (2C-b complete): proved by the fusion construction
`G0Fusion.exists_gsGraph_hom` over the positivity machinery of `G0Dichotomy.lean`. The
complement graph is Borel hence analytic, nonempty (else the quotient is a singleton), and
mathlib's `AnalyticSet` definition provides the continuous parametrization `g` whose
witnesses drive the fusion. -/
theorem gSGraphHomHypothesis_holds : GSGraphHomHypothesis.{u} := by
  intro α _ _ _ _ _ r hr hunc
  classical
  set G : Set (α × α) := {p : α × α | ¬ r.r p.1 p.2} with hGdef
  have hGm : MeasurableSet G := hr.compl
  have hGa : MeasureTheory.AnalyticSet G := hGm.analyticSet
  -- G is nonempty: otherwise the quotient is a singleton, hence countable
  have hGne : G.Nonempty := by
    by_contra h
    rw [Set.not_nonempty_iff_eq_empty] at h
    apply hunc
    have hall : ∀ a b : α, r.r a b := by
      intro a b
      by_contra hab
      have hmem : (a, b) ∈ G := hab
      rw [h] at hmem
      exact hmem
    have : Subsingleton (Quotient r) :=
      ⟨fun q₁ q₂ => Quotient.inductionOn₂ q₁ q₂ fun a b => Quotient.sound (hall a b)⟩
    infer_instance
  -- the continuous parametrization of G
  have hGa2 := hGa
  have hGa2 := analyticCases hGa2
  rcases hGa2 with hempty | ⟨g, hgc, hgr⟩
  · exact absurd hempty (Set.ne_empty_iff_nonempty.mpr hGne)
  have : Nonempty α := ⟨hGne.some.1⟩
  have hpos := not_smallFam_univ (ι := Fin 0 → Bool) r hunc
  have hsymm : ∀ a b : α, (a, b) ∈ G → (b, a) ∈ G := by
    intro a b hab hba
    exact hab (r.iseqv.symm hba)
  obtain ⟨φ, hφc, hφhom⟩ := G0Fusion.exists_gsGraph_hom hGa hgc hgr hpos hsymm
  exact ⟨φ, hφc, fun y z hyz => hφhom y z hyz⟩

end

end _Consolidated_002

-- Source: InfinitaryLogic.Conditional.GandyHarrington
section _Consolidated_003

/-!
# Silver's Theorem for Borel Equivalence Relations

This file provides:
1. `gandy_harrington_for_relation`: Silver's theorem for Borel equivalence
   relations on Polish spaces — a Borel equivalence relation with uncountably
   many classes contains a perfect set of pairwise-inequivalent points.
2. `silver_core_polish`: the dichotomy form (countable quotient or perfect
   set of inequivalent points), derived as a thin wrapper.
3. `silverBurgessDichotomy`: the full dichotomy for standard Borel spaces.

## Status

**PROVED (2026-06-10).** `gandy_harrington_for_relation` is now sorry-free: it is the
endpoint of Miller's classical category route, fully formalized in this project
(see `docs/silver-phase2-route.md` for the development record):

* `G0Fusion.exists_gsGraph_hom` — the classical Kechris–Solecki–Todorcevic
  `G₀`-dichotomy construction (positivity ideals, Lusin separation, fusion);
* `gSGraphHomHypothesis_holds` — the homomorphism input, in `SilverCategoryRoute.lean`;
* `isMeagre_pullback_class_of_gSGraph_hom` (Miller Prop. 6), `isMeagre_of_isMeagre_sections`
  (Kuratowski–Ulam), and `mycielski_cantor` (Mycielski) — the category glue;
* `gandy_harrington_of_gSGraphHom` — the assembly used below.

Consequently `silver_core_polish`, `silverBurgessDichotomy`, and the instantiation of
`morley_counting` are unconditional, with axioms exactly
`[propext, Classical.choice, Quot.sound]`.

The **equality case** `gandy_harrington_for_eq` (via Cantor–Bendixson) is kept as a simple
direct proof of the smooth end of the dichotomy.

**Why there was no easy reduction to a "closed relation" case.** A tempting plan is to refine
the Polish topology so the Borel relation becomes *closed* and then run a Cantor scheme. This
is invalid in general: a closed equivalence relation on a Polish space is *smooth* (the class
map `x ↦ [x]` into the Effros–Borel space is Borel), so "potentially closed ⟹ smooth". But
`E₀` (eventual equality on `2^ℕ`) is a Borel equivalence relation with continuum-many classes
— so Silver applies — that is **not** smooth (Glimm–Effros), hence not potentially closed. So
the hard core of Silver is exactly the non-smooth relations — the `G₀`-dichotomy content of
the category route.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

universe u v

open Set Cardinal Topology MeasureTheory

/-! ### Status

Audited invariant (axioms confirmed via `#print axioms`): the project's descriptive-set-theory
chain is **sorry-free**. `gandy_harrington_for_relation`, `silver_core_polish`,
`silverBurgessDichotomy`, and the unconditional instantiation of `morley_counting` all report
exactly `[propext, Classical.choice, Quot.sound]`. -/

/-- **Silver's theorem for Borel equivalence relations.** A Borel equivalence
relation on a Polish space with uncountably many classes contains a perfect set
of pairwise-inequivalent points: there is a continuous injection
`f : (ℕ → Bool) → α` such that distinct inputs produce r-inequivalent outputs.

Proved via Miller's classical category route: the `G₀`-dichotomy homomorphism
(`gSGraphHomHypothesis_holds`, by the fusion construction `G0Fusion.exists_gsGraph_hom`),
Miller's independence lemma, Kuratowski–Ulam, and Mycielski's theorem, assembled by
`gandy_harrington_of_gSGraphHom`. -/
theorem gandy_harrington_for_relation {α : Type u}
    [MetricSpace α] [CompleteSpace α] [SecondCountableTopology α]
    [MeasurableSpace α] [BorelSpace α]
    (r : Setoid α) (hr : MeasurableSet {p : α × α | r.r p.1 p.2})
    (hunc : ¬ Countable (Quotient r)) :
    ∃ f : (ℕ → Bool) → α,
      Continuous f ∧ Function.Injective f ∧
      ∀ a b, a ≠ b → ¬ r.r (f a) (f b) :=
  gandy_harrington_of_gSGraphHom gSGraphHomHypothesis_holds r hr hunc

/-- **[Equality case, unconditional]** Silver's theorem when the relation is *equality*
(`r = ⊥`): an uncountable Polish space already contains a continuous injection
`(ℕ → Bool) → α`, so distinct inputs give distinct (hence `⊥`-inequivalent) outputs.

This is exactly `gandy_harrington_for_relation` instantiated at `r = ⊥` — but, unlike the
general Borel case, it needs no descriptive-set-theory machinery beyond mathlib's
Cantor–Bendixson theorem (`IsClosed.exists_nat_bool_injection_of_not_countable` applied to
`Set.univ`). It is the *smooth* end of the dichotomy; the hard content of Silver lives
entirely in the non-smooth relations (see the `E₀` note on `gandy_harrington_for_relation`). -/
theorem gandy_harrington_for_eq {α : Type u}
    [MetricSpace α] [CompleteSpace α] [SecondCountableTopology α]
    [MeasurableSpace α] [BorelSpace α]
    (hunc : ¬ Countable α) :
    ∃ f : (ℕ → Bool) → α,
      Continuous f ∧ Function.Injective f ∧ ∀ a b, a ≠ b → f a ≠ f b := by
  have hnc : ¬ (Set.univ : Set α).Countable := by
    rwa [Set.countable_univ_iff]
  obtain ⟨f, _, hcont, hinj⟩ :=
    isClosed_univ.exists_nat_bool_injection_of_not_countable hnc
  exact ⟨f, hcont, hinj, fun _ _ hab => hinj.ne hab⟩

/-- **Silver's theorem** (dichotomy form) for Borel equivalence relations on
Polish spaces. Either the quotient is countable, or there exists a perfect set
of pairwise-inequivalent points. -/
theorem silver_core_polish {α : Type u}
    [MetricSpace α] [CompleteSpace α] [SecondCountableTopology α]
    [MeasurableSpace α] [BorelSpace α]
    (r : Setoid α) (hr : MeasurableSet {p : α × α | r.r p.1 p.2}) :
    Countable (Quotient r) ∨
      ∃ f : (ℕ → Bool) → α,
        Continuous f ∧ Function.Injective f ∧
        ∀ a b, a ≠ b → ¬ r.r (f a) (f b) := by
  by_cases hcount : Countable (Quotient r)
  · exact Or.inl hcount
  · exact Or.inr (gandy_harrington_for_relation r hr hcount)

/-! ### Silver-Burgess dichotomy -/

namespace FirstOrder.Language

/-- The Silver-Burgess dichotomy for Borel equivalence relations on standard Borel
spaces, derived from `silver_core_polish`. -/

theorem silverBurgessDichotomy : SilverBurgessDichotomy.{v} := by
  intro X _ _ r hr
  -- Upgrade the standard Borel space to a Polish topology
  let := upgradeStandardBorel X
  -- Further upgrade to a compatible complete metric
  let := TopologicalSpace.upgradeIsCompletelyMetrizable X
  rcases silver_core_polish r hr with h_count | ⟨f, hf_cont, hf_inj, hf_ineq⟩
  · left; exact mk_le_aleph0
  · right
    apply le_antisymm
    · have : Nonempty X := ⟨f (fun _ => false)⟩
      exact mk_quotient_le_continuum_of_polish r
    · have hinj : Function.Injective (fun x : ULift.{v} (ℕ → Bool) =>
          Quotient.mk r (f x.down)) := by
        intro ⟨a⟩ ⟨b⟩ h
        apply ULift.ext
        by_contra hab
        exact hf_ineq a b hab (Quotient.exact h)
      calc Cardinal.continuum
          = lift.{v} #(ℕ → Bool) := by
            rw [show #(ℕ → Bool) = Cardinal.continuum from
              (Cardinal.power_def Bool ℕ).symm.trans (by rw [Cardinal.mk_bool, Cardinal.mk_nat,
                Cardinal.two_power_aleph0])
            , Cardinal.lift_continuum]
        _ = #(ULift.{v} (ℕ → Bool)) := (Cardinal.mk_uLift _).symm
        _ ≤ #(Quotient r) := mk_le_of_injective hinj

end FirstOrder.Language

end

end _Consolidated_003

-- Source: InfinitaryLogic.Conditional.SilverAntichain
section _Consolidated_004

/-!
# Silver's dichotomy delivered as an ambient Cantor antichain

`silver_core_polish` speaks about a Polish space and an equivalence relation on all of it.  The
consumers here have neither: the relation of interest lives on a *Borel subset* `A` of a Polish
space, and the antichain has to end up in the *ambient* space, since that is where perfectness is
a meaningful notion (see `Descriptive/StructureIsoSetoid.lean`).  Bridging that gap is the same
four-step argument every time, so it is factored once:

1. `A` is Borel, hence clopenable: there is a finer Polish topology `t'` making `A` clopen.
2. Closed in a Polish topology makes the subtype `↥A` Polish, and `t' ≤ t` means the two
   topologies have the same Borel sets — so the *given* measurable structure is still the Borel
   one, and the relation's measurability hypothesis is unaffected by the refinement.
3. `silver_core_polish` applies on `↥A`, giving either a countable quotient or a Cantor antichain
   there.
4. The antichain returns to the ambient space in two moves: along the inclusion
   (`HasCantorAntichainOn.of_subtype`) and then down to the coarser ambient topology
   (`HasCantorAntichainOn.mono_topology`).

Step 4 is why nothing here needs perfectness to survive coarsening — which it does not.  Only the
*Cantor* form is coarsened, where continuity is the single topological clause; perfectness is
recovered afterwards, ambiently, by `HasCantorAntichainOn.hasPerfectAntichainOn`.

The relation Silver is applied to need not be the one the antichain is claimed for.  It may be any
*coarser* relation `s` on the subtype, with `hrs` recording that the ambient relation refines it;
the antichain then transfers by `HasCantorAntichainOn.mono_relation`.  That slack is not
decoration — it is exactly the Scott-height stratification's shape, where the Borel relation Silver
sees is back-and-forth equivalence at some level and the antichain is wanted for isomorphism.
Taking `s` to be the pullback itself and `hrs := fun _ _ => id` recovers the plain case.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open MeasureTheory

universe u

variable {X : Type u}

/-- **Silver for a closed subset**, with the antichain delivered in the ambient space.

The refinement-free half of the pipeline: `A` is already closed, so the subtype is Polish outright
and no topology has to be moved afterwards. -/
theorem silver_countable_or_cantorAntichain_of_isClosed
    [TopologicalSpace X] [PolishSpace X] [MeasurableSpace X] [BorelSpace X]
    {A : Set X} (hA : IsClosed A) (R : Setoid X) (s : Setoid ↥A)
    (hrs : ∀ x y : ↥A, R.r x.1 y.1 → s.r x y)
    (hs : MeasurableSet {p : ↥A × ↥A | s.r p.1 p.2}) :
    Countable (Quotient s) ∨ HasCantorAntichainOn R A := by
  have : PolishSpace ↥A := hA.polishSpace
  -- a metric, not just metrizability, is what `silver_core_polish` asks for; the topology is
  -- unchanged, so the witness it returns is continuous for the subspace topology as required
  let := TopologicalSpace.upgradeIsCompletelyMetrizable ↥A
  rcases silver_core_polish s hs with hcount | ⟨f, hcont, -, hineq⟩
  · exact Or.inl hcount
  · exact Or.inr (HasCantorAntichainOn.of_subtype
      (HasCantorAntichainOn.mono_relation hrs ⟨f, hcont, fun _ => Set.mem_univ _, hineq⟩))

/-- **Silver for a Borel subset**, with the antichain delivered in the ambient space.

`A` is only assumed Borel, so a clopenable refinement `t'` is taken first.  The three instance
arguments handed to the closed case are the ones that actually change with the topology:
`PolishSpace` at `t'` comes from the refinement, and `BorelSpace` at `t'` holds because a finer
Polish topology has the same Borel sets.  The measurable structure itself never moves, which is
why `hs` — a statement about the subtype's measurable space, not its topology — needs no
adjustment. -/
theorem silver_countable_or_cantorAntichain
    [t : TopologicalSpace X] [hX : PolishSpace X] [MeasurableSpace X] [BorelSpace X]
    {A : Set X} (hA : MeasurableSet A) (R : Setoid X) (s : Setoid ↥A)
    (hrs : ∀ x y : ↥A, R.r x.1 y.1 → s.r x y)
    (hs : MeasurableSet {p : ↥A × ↥A | s.r p.1 p.2}) :
    Countable (Quotient s) ∨ HasCantorAntichainOn R A := by
  obtain ⟨t', hle, ht', hclosed, -⟩ := hA.isClopenable
  have hborel : ‹MeasurableSpace X› = @borel X t' := by
    rw [borel_eq_borel_of_le ht' hX hle]
    exact BorelSpace.measurable_eq
  -- supplied by `@`-application rather than by `letI`: a local topology instance would be picked
  -- up by every later elaboration, including the goal's own `HasCantorAntichainOn`
  rcases @silver_countable_or_cantorAntichain_of_isClosed X t' ht' _ ⟨hborel⟩ A hclosed R s hrs hs
    with hcount | hcantor
  · exact Or.inl hcount
  · exact Or.inr (hcantor.mono_topology hle)

end

end _Consolidated_004

-- Source: InfinitaryLogic.Conditional.MorleyPerfect
section _Consolidated_005

/-!
# Morley counting, with a witness in the second alternative

`morley_counting` says the number of isomorphism classes of countable models is `≤ ℵ₁` or exactly
`2^{ℵ₀}`.  Its second alternative is a bare cardinal equation: it asserts that continuum-many
classes exist without exhibiting them, and it cannot do better, because its
`SilverBurgessDichotomy` hypothesis carries only cardinal information.

Here the proved Silver route is used directly instead, through `silver_core_polish`, and the
second alternative becomes a **perfect set** of pairwise non-isomorphic models.  That is strictly
more information: continuum-many classes follows from a perfect antichain
(`HasPerfectSetOfPairwiseNonisomorphicNatModels.continuum_le`), so the cardinal form is recovered
as `morley_counting_or_perfect_cardinal` below, while the converse fails — a cardinal equation
gives no set.

## Two tiers, one pipeline

Countable models come in tiers: carrier `ℕ`, and carrier `Fin n` for each `n`.  The finite tier is
not a formality.  An infinite language can have continuum-many `Fin n`-models and no `ℕ`-models at
all, so a statement offering only an `ℕ`-tier perfect set would be false; hence the third
alternative.

Both tiers run through `silver_countable_or_cantorAntichain`, which handles the fact that the
model class is a *Borel* subset of the structure space and so is not Polish as a subtype.  They
differ only in which relation Silver is applied to:

* at `ℕ`, Silver sees back-and-forth equivalence at a level `α < ω₁` — the relation the Scott
  stratification makes Borel — and the antichain is transferred to isomorphism, which refines it;
* at `Fin n`, isomorphism is itself Borel (a finite union of permutation graphs), so Silver is
  applied to it directly.

`morley_counting` itself is left untouched: it remains the statement parameterized by the
dichotomy, and nothing here is a replacement for it.

## References

* M. Morley, "The number of countable models", *J. Symbolic Logic* 35 (1970), 14–18 (the
  level-by-level analysis of the back-and-forth stratification; here each level is handled by
  Silver's dichotomy, in `Sentenceω.countable_bfClasses_of_isThinOnNatModels`).
* J. H. Silver, "Counting the number of equivalence classes of Borel and coanalytic equivalence
  relations", *Ann. Math. Logic* 18 (1980), 1–28.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Cardinal

universe u v

namespace FirstOrder.Language

variable {L : Language.{u, v}} [L.IsRelational] [Countable (Σ l, L.Relations l)]

/-! ### The per-level Silver step -/

/-- **A thin sentence has countably many back-and-forth classes at every countable level.**  If
`φ` is thin on its coded models, then for every `η < ω₁` the coded models of `φ` fall into
countably many classes of `bfEquivSetoid φ η`.

This is the only place Silver's theorem enters the `ℕ`-tier counting chain.  At each level,
`silver_countable_or_cantorAntichain` (hence `silver_core_polish`) is applied to the Borel
relation `bfEquivSetoid φ η` (`bfEquivSetoid_measurableSet`) on the Borel set `ModelsOf φ`, a
relation that isomorphism refines; the alternative, a Cantor antichain for isomorphism, gives a
perfect set of pairwise non-isomorphic models and contradicts thinness.  Both
`morley_counting_coded_or_perfect` and `Sentenceω.bfScattered_of_isThinOnNatModels`
(`Conditional/BFScatteredSilver.lean`) quote this lemma rather than repeating the step.  The
`Fin n` tier is separate: it applies Silver to isomorphism itself
(`counting_fin_models_countable_or_perfect`).

The levels are those of `BFScattered` (`Descriptive/BFScattered.lean`): an `Ordinal.{0}` below
`Ordinal.omega 1`, with no lift and no offset, and `bfEquivSetoid φ η` is by definition the
restriction to `ModelsOf φ` of the level-`η` relation there (`bfEquivSetoid_eq_comap`,
`Descriptive/BFScatteredSentence.lean`).  The conclusion is the hypothesis of the converse,
`Sentenceω.isThinOnNatModels_of_bfScattered`. -/
theorem Sentenceω.countable_bfClasses_of_isThinOnNatModels {φ : L.Sentenceω}
    (h : φ.IsThinOnNatModels) :
    ∀ η : Ordinal.{0}, η < Ordinal.omega 1 → Countable (Quotient (bfEquivSetoid φ η)) := by
  intro η hη
  rcases silver_countable_or_cantorAntichain (modelsOf_measurableSet φ) (structureIsoSetoid L)
      (bfEquivSetoid φ η) (fun _ _ h ↦ isoSetoid_refines_bfEquivSetoid φ η h)
      (bfEquivSetoid_measurableSet φ η hη) with hcount | hcantor
  · exact hcount
  · exact absurd (Sentenceω.hasPerfectSet_of_ambient_cantorAntichain hcantor) h

/-! ### The two tiers -/

/-- **Morley counting for `ℕ`-coded models, with a witness.**  Either at most `ℵ₁` isomorphism
classes, or a perfect set of pairwise non-isomorphic models.

The case split is on the conclusion itself rather than on a cardinal: if no perfect set exists,
then no level of the stratification can produce a Cantor antichain, so every level has a countable
quotient and the Scott-height bound applies. -/

theorem morley_counting_coded_or_perfect (φ : L.Sentenceω) :
    #(Quotient (isoSetoid φ)) ≤ Cardinal.aleph 1 ∨
      φ.HasPerfectSetOfPairwiseNonisomorphicNatModels := by
  by_cases hperf : φ.HasPerfectSetOfPairwiseNonisomorphicNatModels
  · exact Or.inr hperf
  refine Or.inl (mk_isoSetoid_quotient_le_aleph_one φ fun α hα => ?_)
  have := Sentenceω.countable_bfClasses_of_isThinOnNatModels
    (Sentenceω.isThinOnNatModels_iff.mpr hperf) α hα
  exact Cardinal.mk_le_aleph0

/-- **Finite-carrier counting, with a witness.**  Either countably many isomorphism classes among
the `Fin n`-models, or a perfect set of pairwise non-isomorphic ones.

Unlike the `ℕ` tier this needs no stratification: isomorphism of `Fin n`-structures is the orbit
relation of a finite group, hence Borel outright, so Silver applies to it directly and the
relation-refinement step is the identity. -/

theorem counting_fin_models_countable_or_perfect (φ : L.Sentenceω) (n : ℕ) :
    #(Quotient (isoSetoidOn φ n)) ≤ ℵ₀ ∨
      φ.HasPerfectSetOfPairwiseNonisomorphicFinModels n := by
  rcases silver_countable_or_cantorAntichain (modelsOfOn_measurableSet φ)
      (structureIsoSetoidOn L n) (isoSetoidOn φ n) (fun _ _ h => h)
      (isoSetoidOn_measurableSet φ n) with hcount | hcantor
  · have := hcount
    exact Or.inl Cardinal.mk_le_aleph0
  · exact Or.inr (Sentenceω.hasPerfectSetFin_of_ambient_cantorAntichain hcantor)

/-! ### The tiered theorem -/

/-- **Morley's counting theorem, with a witness in the second alternative.**

Either at most `ℵ₁` isomorphism classes of countable models, or a perfect set of pairwise
non-isomorphic models at one of the two tiers.

The `ℕ`-tier and `Fin n`-tier alternatives are kept separate because they are genuinely different
statements about different spaces, and because neither implies the other: a sentence may have a
perfect set of finite models and no infinite models whatsoever. -/

theorem morley_counting_or_perfect (φ : L.Sentenceω) :
    #(AllCodedIsoClasses φ) ≤ Cardinal.aleph 1 ∨
      φ.HasPerfectSetOfPairwiseNonisomorphicNatModels ∨
      ∃ n, φ.HasPerfectSetOfPairwiseNonisomorphicFinModels n := by
  rcases morley_counting_coded_or_perfect φ with hN | hN
  swap
  · exact Or.inr (Or.inl hN)
  by_cases hFin : ∃ n, φ.HasPerfectSetOfPairwiseNonisomorphicFinModels n
  · exact Or.inr (Or.inr hFin)
  push Not at hFin
  have hfin : ∀ n, #(Quotient (isoSetoidOn φ n)) ≤ ℵ₀ := fun n =>
    (counting_fin_models_countable_or_perfect φ n).resolve_right (hFin n)
  refine Or.inl ?_
  show #(Quotient (isoSetoid φ) ⊕ Σ n, Quotient (isoSetoidOn φ n)) ≤ Cardinal.aleph 1
  rw [Cardinal.mk_sum, Cardinal.lift_id, Cardinal.lift_id]
  refine Cardinal.add_le_of_le (Cardinal.aleph0_le_aleph 1) hN ?_
  calc #(Σ n, Quotient (isoSetoidOn φ n))
      ≤ ℵ₀ * ℵ₀ := mk_sigma_isoSetoidOn_le φ _ hfin
    _ = ℵ₀ := Cardinal.aleph0_mul_aleph0
    _ ≤ Cardinal.aleph 1 := Cardinal.aleph0_le_aleph 1

/-! ### The cardinal form as a corollary

Recovering `morley_counting`'s conclusion from the witnessed one, which is the sense in which the
perfect alternatives carry more information rather than merely restating it.  The upper bound
`≤ 2^{ℵ₀}` is not part of the witnessed statement and is supplied here: every tier's quotient is a
quotient of a `Bool`-valued function space on a countable index. -/

/-- Each tier has at most continuum-many isomorphism classes. -/
private theorem mk_quotient_tiers_le_continuum (φ : L.Sentenceω) :
    #(Quotient (isoSetoid φ)) ≤ Cardinal.continuum ∧
      ∀ n, #(Quotient (isoSetoidOn φ n)) ≤ Cardinal.continuum := by
  refine ⟨?_, fun n => ?_⟩
  · exact Cardinal.mk_quotient_le.trans
      ((Cardinal.mk_subtype_le _).trans mk_structureSpaceOn_le_continuum)
  · exact Cardinal.mk_quotient_le.trans
      ((Cardinal.mk_subtype_le _).trans mk_structureSpaceOn_le_continuum)

/-- **The cardinal alternative, as a corollary of the witnessed one.**

This is `morley_counting`'s conclusion, obtained without assuming the Silver–Burgess dichotomy:
either alternative's perfect set forces continuum-many classes, and the ambient space supplies the
matching upper bound. -/
theorem morley_counting_or_perfect_cardinal (φ : L.Sentenceω) :
    #(AllCodedIsoClasses φ) ≤ Cardinal.aleph 1 ∨
      #(AllCodedIsoClasses φ) = Cardinal.continuum := by
  obtain ⟨hNle, hFinle⟩ := mk_quotient_tiers_le_continuum φ
  -- the upper bound holds in every branch, so it is established once
  have hupper : #(AllCodedIsoClasses φ) ≤ Cardinal.continuum := by
    show #(Quotient (isoSetoid φ) ⊕ Σ n, Quotient (isoSetoidOn φ n)) ≤ Cardinal.continuum
    rw [Cardinal.mk_sum, Cardinal.lift_id, Cardinal.lift_id]
    refine Cardinal.add_le_of_le Cardinal.aleph0_le_continuum hNle ?_
    calc #(Σ n, Quotient (isoSetoidOn φ n))
        ≤ ℵ₀ * Cardinal.continuum := mk_sigma_isoSetoidOn_le φ _ hFinle
      _ = Cardinal.continuum := Cardinal.aleph0_mul_eq Cardinal.aleph0_le_continuum
  -- a perfect set at either tier gives the matching lower bound, through that tier's summand
  have hlower : ∀ {c : Cardinal.{v}}, Cardinal.continuum ≤ c →
      c ≤ #(AllCodedIsoClasses φ) → #(AllCodedIsoClasses φ) = Cardinal.continuum :=
    fun hc hle => le_antisymm hupper (hc.trans hle)
  rcases morley_counting_or_perfect φ with h | h | ⟨n, h⟩
  · exact Or.inl h
  · refine Or.inr (hlower h.continuum_le ?_)
    show #(Quotient (isoSetoid φ)) ≤ #(Quotient (isoSetoid φ) ⊕ Σ n, Quotient (isoSetoidOn φ n))
    rw [Cardinal.mk_sum, Cardinal.lift_id, Cardinal.lift_id]
    exact le_self_add
  · refine Or.inr (hlower h.continuum_le ?_)
    show #(Quotient (isoSetoidOn φ n)) ≤
      #(Quotient (isoSetoid φ) ⊕ Σ m, Quotient (isoSetoidOn φ m))
    rw [Cardinal.mk_sum, Cardinal.lift_id, Cardinal.lift_id]
    exact le_add_self.trans' ⟨⟨fun x => ⟨n, x⟩, fun a b h => eq_of_heq (Sigma.mk.inj h).2⟩⟩

end FirstOrder.Language

end

end _Consolidated_005
