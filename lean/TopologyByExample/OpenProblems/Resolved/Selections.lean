/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.SymmetricProducts
import Mathlib.Tactic

/-!
# Selections for paths of finite sets

A path in a symmetric product `Fₙ(Y)` of a compact metric space has a continuous selection which
starts at a given point of the first set (`exists_selection`). So `Y` is path connected if `Fₙ(Y)`
is, and the union of the sets of a continuous family over a compact locally path connected space
is locally path connected.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Filter Topology TopologicalSpace unitInterval

namespace TopologyByExample.OpenProblems.Resolved.SymmetricProducts

variable {K Y : Type} [TopologicalSpace K] [MetricSpace Y] {n : ℕ}

/-- The points of a finite set are at a positive distance from each other. -/
theorem exists_separation {s : Set Y} (hs : s.Finite) {ε : ℝ} (hε : 0 < ε) :
    ∃ η > 0, η ≤ ε ∧ ∀ p ∈ s, ∀ q ∈ s, dist p q < 4 * η → p = q := by
  have h1 : ((fun p : Y × Y ↦ dist p.1 p.2) '' ((s ×ˢ s) ∩ {p | p.1 ≠ p.2})).Finite :=
    ((hs.prod hs).inter_of_left _).image _
  have h2 : (0 : ℝ) ∉ (fun p : Y × Y ↦ dist p.1 p.2) '' ((s ×ˢ s) ∩ {p | p.1 ≠ p.2}) := by
    rintro ⟨p, hp, h⟩
    exact hp.2 (dist_eq_zero.1 h)
  obtain ⟨r, hr, h3⟩ := Metric.mem_nhds_iff.1 (h1.isClosed.isOpen_compl.mem_nhds h2)
  refine ⟨min ε (r / 4), lt_min hε (by positivity), min_le_left _ _, fun p hp q hq h ↦ ?_⟩
  by_contra hne
  refine h3 (?_ : dist p q ∈ Metric.ball 0 r) ⟨(p, q), ⟨⟨hp, hq⟩, hne⟩, rfl⟩
  have h4 : 4 * min ε (r / 4) ≤ r := by linarith [min_le_right ε (r / 4)]
  rw [Metric.mem_ball, Real.dist_eq, sub_zero, abs_of_nonneg dist_nonneg]
  linarith

/-- The sets of a continuous family are close to each other. -/
theorem eventually_close {c : K → SymmetricProductSpace Y n} (hc : Continuous c) (z₀ : K) {η : ℝ}
    (hη : 0 < η) : ∀ᶠ z in 𝓝 z₀, (∀ y ∈ pts (c z), ∃ p ∈ pts (c z₀), dist y p < η) ∧
      ∀ p ∈ pts (c z₀), ∃ y ∈ pts (c z), dist y p < η := by
  have h1 : ∀ᶠ z in 𝓝 z₀, pts (c z) ⊆ ⋃ p ∈ pts (c z₀), Metric.ball p η :=
    ((isOpen_subset (isOpen_biUnion fun p _ ↦ Metric.isOpen_ball)).preimage hc).mem_nhds
      fun p hp ↦ mem_iUnion₂.2 ⟨p, hp, Metric.mem_ball_self hη⟩
  have h2 : ∀ᶠ z in 𝓝 z₀, ∀ p ∈ pts (c z₀), (pts (c z) ∩ Metric.ball p η).Nonempty :=
    (pts_finite _).eventually_all.2 fun p hp ↦
      ((isOpen_meets Metric.isOpen_ball).preimage hc).mem_nhds ⟨p, hp, Metric.mem_ball_self hη⟩
  filter_upwards [h1, h2] with z h3 h4
  refine ⟨fun y hy ↦ ?_, fun p hp ↦ ?_⟩
  · obtain ⟨p, hp, h⟩ := mem_iUnion₂.1 (h3 hy)
    exact ⟨p, hp, h⟩
  · obtain ⟨y, hy, h⟩ := h4 p hp
    exact ⟨y, hy, h⟩

/-- The point of a finite set closest to a given point. -/
theorem exists_closest (A : SymmetricProductSpace Y n) (x : Y) :
    ∃ y ∈ pts A, ∀ z ∈ pts A, dist x y ≤ dist x z :=
  Set.exists_min_image (pts A) (fun z ↦ dist x z) (pts_finite A) (pts_nonempty A)

/-- **Selections.** A path of finite sets has a continuous selection starting at a given point of
the first set. -/
public theorem exists_selection [CompactSpace Y] {c : I → SymmetricProductSpace Y n}
    (hc : Continuous c) {x : Y} (hx : x ∈ pts (c 0)) :
    ∃ s : I → Y, Continuous s ∧ s 0 = x ∧ ∀ t, s t ∈ pts (c t) := by
  classical
  -- chains with small steps in time
  let τ : ℕ → ℕ → I := fun N i ↦ projIcc 0 1 zero_le_one ((i : ℝ) / (N + 1))
  let u : ℕ → ℕ → Y := fun N i ↦ Nat.rec x (fun i y ↦ (exists_closest (c (τ N (i + 1))) y).choose) i
  have hu0 : ∀ N, u N 0 = x := fun N ↦ rfl
  have huS : ∀ N i, u N (i + 1) ∈ pts (c (τ N (i + 1))) ∧
      ∀ z ∈ pts (c (τ N (i + 1))), dist (u N i) (u N (i + 1)) ≤ dist (u N i) z := fun N i ↦
    (exists_closest (c (τ N (i + 1))) (u N i)).choose_spec
  have hτ0 : ∀ N, τ N 0 = 0 := fun N ↦ by
    simp only [τ, Nat.cast_zero, zero_div]
    exact projIcc_of_le_left zero_le_one le_rfl
  have hum : ∀ N i, u N i ∈ pts (c (τ N i)) := fun N i ↦ by
    cases i with
    | zero => rw [hτ0, hu0]; exact hx
    | succ i => exact (huS N i).1
  -- close to a given time the chains stay close to one point
  have key : ∀ t : I, ∀ ε > 0, ∃ η > 0, η ≤ ε ∧ ∃ δ > 0, ∀ N i j, i ≤ j →
      (∀ k, i ≤ k → k ≤ j → dist (τ N k) t < δ) →
      ∃ p ∈ pts (c t), dist (u N i) p < η ∧ dist (u N j) p < η := by
    intro t ε hε
    obtain ⟨η, hη, hηε, hsep⟩ := exists_separation (pts_finite (c t)) hε
    obtain ⟨δ, hδ, h1⟩ := Metric.eventually_nhds_iff.1 (eventually_close hc t hη)
    refine ⟨η, hη, hηε, δ, hδ, fun N i j hij ↦ ?_⟩
    induction j, hij using Nat.le_induction with
    | base =>
      intro h
      obtain ⟨p, hp, h2⟩ := (h1 (h i le_rfl le_rfl)).1 _ (hum N i)
      exact ⟨p, hp, h2, h2⟩
    | succ j hij ih =>
      intro h
      obtain ⟨p, hp, h2, h3⟩ := ih fun k hk hk' ↦ h k hk (hk'.trans j.le_succ)
      have h4 := h1 (h (j + 1) (hij.trans j.le_succ) le_rfl)
      obtain ⟨y, hy, h5⟩ := h4.2 p hp
      obtain ⟨q, hq, h6⟩ := h4.1 _ (hum N (j + 1))
      have h7 := (huS N j).2 y hy
      have h8 := dist_triangle_right (u N j) y p
      have h9 : dist p q < 4 * η := by
        calc dist p q ≤ dist p (u N j) + dist (u N j) (u N (j + 1)) + dist (u N (j + 1)) q :=
              dist_triangle4 _ _ _ _
          _ < 4 * η := by rw [dist_comm p]; linarith
      exact ⟨p, hp, h2, hsep p hp q hq h9 ▸ h6⟩
  -- the limit
  let v : ℕ → I → Y := fun N t ↦ u N ⌊(t : ℝ) * (N + 1)⌋₊
  let s : I → Y := fun t ↦ (Ultrafilter.map (fun N ↦ v N t) (hyperfilter ℕ)).lim
  have hs : ∀ t, Tendsto (fun N ↦ v N t) (hyperfilter ℕ) (𝓝 (s t)) := fun t ↦
    Ultrafilter.le_nhds_lim _
  have hev : ∀ t : I, ∀ δ > 0, ∀ᶠ N : ℕ in hyperfilter ℕ, ∀ t₁ t₂ : I, t₁ ≤ t₂ →
      dist t₁ t < δ / 2 → dist t₂ t < δ / 2 → ∀ k, ⌊(t₁ : ℝ) * (N + 1)⌋₊ ≤ k →
      k ≤ ⌊(t₂ : ℝ) * (N + 1)⌋₊ → dist (τ N k) t < δ := by
    intro t δ hδ
    have h1 : ∀ᶠ N : ℕ in atTop, 1 / ((N : ℝ) + 1) < δ / 2 :=
      tendsto_one_div_add_atTop_nhds_zero_nat.eventually_lt_const (half_pos hδ)
    have h2 : ∀ᶠ N : ℕ in hyperfilter ℕ, 1 / ((N : ℝ) + 1) < δ / 2 :=
      Nat.hyperfilter_le_atTop h1
    filter_upwards [h2] with N hN t₁ t₂ _ ht₁ ht₂ k hk₁ hk₂
    have hN0 : (0 : ℝ) < N + 1 := by positivity
    have h3 : (t₁ : ℝ) - 1 / (N + 1) < k / (N + 1) := by
      rw [sub_lt_iff_lt_add, ← add_div, lt_div_iff₀ hN0]
      have := Nat.lt_floor_add_one ((t₁ : ℝ) * (N + 1))
      have h5 : ((⌊(t₁ : ℝ) * (N + 1)⌋₊ : ℕ) : ℝ) ≤ k := Nat.cast_le.2 hk₁
      linarith
    have h4 : (k : ℝ) / (N + 1) ≤ t₂ := by
      rw [div_le_iff₀ hN0]
      exact (Nat.cast_le.2 hk₂).trans (Nat.floor_le (mul_nonneg t₂.property.1 hN0.le))
    have h5 : (k : ℝ) / (N + 1) ∈ Icc (0 : ℝ) 1 :=
      ⟨by positivity, h4.trans t₂.property.2⟩
    rw [Subtype.dist_eq, Real.dist_eq] at ht₁ ht₂ ⊢
    have h6 : ((τ N k : I) : ℝ) = k / (N + 1) := by
      simp only [τ]
      rw [projIcc_of_mem zero_le_one h5]
    rw [h6, abs_lt]
    rw [abs_lt] at ht₁ ht₂
    constructor <;> linarith
  refine ⟨s, ?_, ?_, fun t ↦ ?_⟩
  · refine Metric.continuous_iff'.2 fun t ε hε ↦ ?_
    obtain ⟨η, hη, hηε, δ, hδ, h1⟩ := key t (ε / 4) (by positivity)
    filter_upwards [Metric.ball_mem_nhds t (half_pos hδ)] with t' ht'
    have h2 : dist (s t') (s t) ≤ 2 * η := by
      refine le_of_tendsto ((hs t').dist (hs t)) ?_
      filter_upwards [hev t δ hδ] with N hN
      have htt : dist t t < δ / 2 := by rw [dist_self]; positivity
      rcases le_total t t' with h | h
      · obtain ⟨p, -, h3, h4⟩ := h1 N _ _ (Nat.floor_mono (by
          exact mul_le_mul_of_nonneg_right (Subtype.coe_le_coe.2 h) (by positivity)))
          (hN t t' h htt ht')
        have := dist_triangle_right (v N t') (v N t) p
        linarith
      · obtain ⟨p, -, h3, h4⟩ := h1 N _ _ (Nat.floor_mono (by
          exact mul_le_mul_of_nonneg_right (Subtype.coe_le_coe.2 h) (by positivity)))
          (hN t' t h ht' htt)
        have := dist_triangle_right (v N t') (v N t) p
        linarith
    linarith
  · refine tendsto_nhds_unique (hs 0) ?_
    have : ∀ N, v N 0 = x := fun N ↦ by simp [v, hu0]
    simp only [this]
    exact tendsto_const_nhds
  · refine (pts_finite (c t)).isClosed.closure_subset_iff.2 subset_rfl
      (Metric.mem_closure_iff.2 fun ε hε ↦ ?_)
    obtain ⟨η, hη, hηε, δ, hδ, h1⟩ := key t (ε / 2) (half_pos hε)
    have htt : dist t t < δ / 2 := by rw [dist_self]; positivity
    obtain ⟨N, h2, h3⟩ := ((hev t δ hδ).and
      ((hs t).eventually (Metric.ball_mem_nhds _ (half_pos hε)))).exists
    obtain ⟨p, hp, h4, -⟩ := h1 N _ _ le_rfl (h2 t t le_rfl htt htt)
    refine ⟨p, hp, ?_⟩
    have h5 := dist_triangle_left (s t) p (v N t)
    have h6 : dist (v N t) (s t) < ε / 2 := h3
    have h7 : dist (v N t) p < η := h4
    linarith

/-- If a symmetric product is path connected, then so is the factor. -/
public theorem pathConnectedSpace_factor [CompactSpace Y] [Nonempty Y] [NeZero n]
    [PathConnectedSpace (SymmetricProductSpace Y n)] : PathConnectedSpace Y := by
  refine ⟨inferInstance, fun a b ↦ ?_⟩
  obtain ⟨γ⟩ := PathConnectedSpace.joined (tuple (n := n) fun _ ↦ a) (tuple fun _ ↦ b)
  obtain ⟨s, hs, h0, h1⟩ := exists_selection γ.continuous (x := a) (by
    rw [γ.source, pts_tuple, range_const]; rfl)
  have h2 := h1 1
  rw [γ.target, pts_tuple, range_const] at h2
  exact ⟨⟨⟨s, hs⟩, h0, h2⟩⟩

/-- The union of the sets of a continuous family over a compact locally path connected space is
locally path connected. -/
public theorem locallyPathConnectedSpace_union [CompactSpace Y] [CompactSpace K]
    [LocallyPathConnectedSpace K] {c : K → SymmetricProductSpace Y n} (hc : Continuous c)
    {D : Set Y} (hD : D = ⋃ z, pts (c z)) : LocallyPathConnectedSpace D := by
  classical
  subst hD
  suffices h : ∀ x : ↥(⋃ z, pts (c z)), ∀ U ∈ 𝓝 x, pathComponentIn U x ∈ 𝓝 x from
    ⟨fun x ↦ ⟨fun t ↦ ⟨fun ht ↦ ⟨pathComponentIn t x, ⟨h x t ht,
      isPathConnected_pathComponentIn (mem_of_mem_nhds ht)⟩, pathComponentIn_subset⟩,
      fun ⟨s, hs, hst⟩ ↦ mem_of_superset hs.1 hst⟩⟩⟩
  intro x U hU
  obtain ⟨ε, hε, hεU⟩ := Metric.mem_nhds_iff.1 hU
  have h1 : ∀ z : K, ∃ η > 0, η ≤ ε ∧ ∃ W ∈ 𝓝 z, ∀ z' ∈ W, ∀ y : ↥(⋃ z, pts (c z)),
      y.val ∈ pts (c z') → dist y x < η → JoinedIn U x y := by
    intro z
    obtain ⟨η, hη, hηε, hsep⟩ := exists_separation ((pts_finite (c z)).insert x.val) hε
    obtain ⟨W, ⟨hW, hWp⟩, hWc⟩ := (path_connected_basis z).mem_iff.1 (eventually_close hc z hη)
    refine ⟨η, hη, hηε, W, hW, fun z' hz' y hy hyx ↦ ?_⟩
    obtain ⟨γ, hγ⟩ := hWp.joinedIn z' hz' z (mem_of_mem_nhds hW)
    obtain ⟨s, hs, h0, hsm⟩ := exists_selection (hc.comp γ.continuous) (x := y.val) (by
      rw [Function.comp_apply, γ.source]
      exact hy)
    have hnear : ∀ t, dist (s t) x.val < η ∨ 3 * η < dist (s t) x.val := by
      intro t
      obtain ⟨p, hp, h2⟩ := (hWc (hγ t)).1 _ (hsm t)
      by_cases hpx : p = x.val
      · exact Or.inl (hpx ▸ h2)
      · refine Or.inr ?_
        have h3 : ¬ dist p x.val < 4 * η := fun h3 ↦
          hpx (hsep p (mem_insert_of_mem _ hp) _ (mem_insert _ _) h3)
        have h4 := dist_triangle_left p x.val (s t)
        linarith
    have hall : {t | dist (s t) x.val < η} = univ := by
      refine IsClopen.eq_univ ⟨?_, isOpen_lt (hs.dist continuous_const) continuous_const⟩
        ⟨0, by rw [mem_ofPred_eq, h0]; exact hyx⟩
      have h2 : {t | dist (s t) x.val < η} = {t | dist (s t) x.val ≤ 3 * η} := by
        ext t
        rw [mem_ofPred_eq, mem_ofPred_eq]
        exact ⟨fun h ↦ by linarith, fun h ↦ (hnear t).resolve_right h.not_gt⟩
      rw [h2]
      exact isClosed_le (hs.dist continuous_const) continuous_const
    have h2 : ∀ t, dist (s t) x.val < η := fun t ↦ by
      have : t ∈ {t | dist (s t) x.val < η} := by rw [hall]; exact mem_univ t
      exact this
    have h3 : s 1 = x.val := by
      have h4 := hsm 1
      rw [Function.comp_apply, γ.target] at h4
      exact hsep _ (mem_insert_of_mem _ h4) _ (mem_insert _ _) (by linarith [h2 1])
    have h4 : ∀ t, s t ∈ ⋃ z, pts (c z) := fun t ↦ mem_iUnion.2 ⟨γ t, hsm t⟩
    refine JoinedIn.symm ⟨⟨⟨fun t ↦ ⟨s t, h4 t⟩, hs.subtype_mk _⟩, Subtype.ext h0,
      Subtype.ext h3⟩, fun t ↦ hεU ?_⟩
    exact (h2 t).trans_le hηε
  choose η hη _ W hW hj using h1
  obtain ⟨T, hT⟩ := isCompact_univ.elim_nhds_subcover W fun z _ ↦ hW z
  refine mem_of_superset ((Filter.biInter_finset_mem T).2 fun z _ ↦
    Metric.ball_mem_nhds x (hη z)) fun y hy ↦ ?_
  obtain ⟨z', hz'⟩ := mem_iUnion.1 y.property
  obtain ⟨z, hz, hzW⟩ := mem_iUnion₂.1 (hT.2 (mem_univ z'))
  exact hj z z' hzW y hz' (mem_iInter₂.1 hy z hz)

end TopologyByExample.OpenProblems.Resolved.SymmetricProducts
