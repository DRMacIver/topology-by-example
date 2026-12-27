/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TreeCharts
import Mathlib.Topology.Order.MonotoneConvergence
import Mathlib.Data.Finset.Sort

/-!
# Orbits near a fixed point of a map of a finite tree

Let `q` be a fixed point of a continuous self-map `g` of a finite tree. An orbit which starts very
close to `q` and leaves a given neighbourhood of `q` has to pass twice through the same branch, the
second time farther away from `q` (`exists_climb`). If `g` moves all points of an initial arc of a
branch away from `q`, then every orbit from that arc leaves it (`exists_escape`).

We also show that a connected set has only finitely many boundary points in the good part of an arc
(`finite_frontier`).

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.TreeMaps

variable {X : Type} [TopologicalSpace X] {q : X} {ℓ : ℝ} {ι : Type}

/-- The points of height less than `r`. -/
@[expose] public def Near (β : ι → Branch q ℓ) (r : ℝ) : Set X := {w | ∀ i, (β i).h w < r}

public theorem isOpen_near [Finite ι] (β : ι → Branch q ℓ) (r : ℝ) : IsOpen (Near β r) := by
  have h1 : Near β r = ⋂ i, (β i).h ⁻¹' Iio r := by
    ext w
    simp [Near]
  rw [h1]
  exact isOpen_iInter_of_finite fun i ↦ isOpen_Iio.preimage (β i).cont

public theorem Branch.h_self (β : Branch q ℓ) (hℓ : 0 < ℓ) : β.h q = 0 := by
  have := β.h_b 0 le_rfl hℓ
  rwa [β.zero] at this

public theorem mem_near (β : ι → Branch q ℓ) (hℓ : 0 < ℓ) {r : ℝ} (hr : 0 < r) : q ∈ Near β r :=
  fun i ↦ by rwa [(β i).h_self hℓ]

/-- The sets of points of small height form a neighbourhood basis. -/
public theorem exists_near_subset [CompactSpace X] [Finite ι] (β : ι → Branch q ℓ)
    (hcov : ∀ w, w ≠ q → ∃ i, 0 < (β i).h w) {U : Set X} (hU : IsOpen U) (hq : q ∈ U) :
    ∃ r > 0, Near β r ⊆ U := by
  have := Fintype.ofFinite ι
  have hS : Continuous fun w ↦ ∑ i, (β i).h w := continuous_finsetSum _ fun i _ ↦ (β i).cont
  have hS0 : ∀ w, w ≠ q → 0 < ∑ i, (β i).h w := fun w hw ↦ by
    obtain ⟨i, hi⟩ := hcov w hw
    exact Finset.sum_pos' (fun j _ ↦ (β j).nonneg w) ⟨i, Finset.mem_univ i, hi⟩
  rcases eq_empty_or_nonempty Uᶜ with h1 | h1
  · refine ⟨1, one_pos, fun w _ ↦ ?_⟩
    by_contra h2
    exact (h1 ▸ h2 : w ∈ (∅ : Set X))
  obtain ⟨w₀, hw₀, hmin⟩ := hU.isClosed_compl.isCompact.exists_isMinOn h1 hS.continuousOn
  have hpos := hS0 w₀ fun h ↦ hw₀ (h ▸ hq)
  refine ⟨(∑ i, (β i).h w₀) / (Fintype.card ι + 1), by positivity, fun w hw ↦ ?_⟩
  by_contra hwU
  have h2 : ∑ i, (β i).h w₀ ≤ ∑ i, (β i).h w := hmin hwU
  have h3 : ∑ i, (β i).h w ≤ Fintype.card ι * ((∑ i, (β i).h w₀) / (Fintype.card ι + 1)) := by
    refine (Finset.sum_le_sum fun i _ ↦ (hw i).le).trans ?_
    rw [Finset.sum_const, Finset.card_univ, nsmul_eq_mul]
  have h4 : (Fintype.card ι : ℝ) * ((∑ i, (β i).h w₀) / (Fintype.card ι + 1)) <
      ∑ i, (β i).h w₀ := by
    rw [mul_div_assoc', div_lt_iff₀ (by positivity)]
    linarith
  linarith

/-- Induction for `exists_climb` on the number of branches which the orbit visits. -/
theorem exists_climb_aux [CompactSpace X] [Finite ι] (β : ι → Branch q ℓ) (hℓ : 0 < ℓ)
    (hcov : ∀ w, w ≠ q → ∃ i, 0 < (β i).h w)
    (hdis : ∀ i j w, 0 < (β i).h w → 0 < (β j).h w → i = j) {g : X → X} (hg : Continuous g)
    (hgq : g q = q) {ζ : ℝ} (hζ : 0 < ζ) (k : ℕ) :
    ∃ δ > 0, ∀ S : Finset ι, S.card ≤ k → ∀ (z : ℕ → X) (n : ℕ), (∀ i, z (i + 1) = g (z i)) →
      z 0 ∈ Near β δ → (∀ i ≤ n, ∃ σ ∈ S, 0 < (β σ).h (z i)) →
      (∀ a b σ, a < b → b ≤ n → 0 < (β σ).h (z a) → (β σ).h (z b) ≤ (β σ).h (z a)) →
      z n ∈ Near β ζ := by
  classical
  induction k with
  | zero =>
    refine ⟨1, one_pos, fun S hS z n _ _ h1 _ ↦ ?_⟩
    obtain ⟨σ, hσ, -⟩ := h1 0 n.zero_le
    rw [Finset.card_eq_zero.1 (Nat.le_zero.1 hS)] at hσ
    exact absurd hσ (Finset.notMem_empty σ)
  | succ k ih =>
    obtain ⟨δ, hδ, h1⟩ := ih
    obtain ⟨r, hr, hrδ⟩ := exists_near_subset β hcov ((isOpen_near β δ).preimage hg)
      (show g q ∈ _ by rw [hgq]; exact mem_near β hℓ hδ)
    refine ⟨min ζ r, lt_min hζ hr, fun S hS z n hz h0 hvis hdec ↦ ?_⟩
    obtain ⟨σ, hσS, hσ⟩ := hvis 0 n.zero_le
    -- the last visit to the first branch
    have hne : ((Finset.range (n + 1)).filter fun i ↦ 0 < (β σ).h (z i)).Nonempty :=
      ⟨0, Finset.mem_filter.2 ⟨Finset.mem_range.2 n.succ_pos, hσ⟩⟩
    obtain ⟨a, ha, hmax⟩ := Finset.exists_max_image _ id hne
    rw [Finset.mem_filter, Finset.mem_range, Nat.lt_succ_iff] at ha
    have hza : z a ∈ Near β (min ζ r) := by
      intro τ
      rcases ((β τ).nonneg (z a)).eq_or_lt with h2 | h2
      · rw [← h2]
        exact lt_min hζ hr
      · obtain rfl := hdis _ _ _ h2 ha.2
        rcases a.eq_zero_or_pos with h3 | h3
        · rw [h3]
          exact h0 τ
        · exact (hdec 0 a τ h3 ha.1 hσ).trans_lt (h0 τ)
    rcases ha.1.eq_or_lt with h2 | h2
    · rw [← h2]
      exact fun τ ↦ (hza τ).trans_le (min_le_left _ _)
    · have h3 := h1 (S.erase σ) (by rw [Finset.card_erase_of_mem hσS]; omega)
        (fun i ↦ z (a + 1 + i)) (n - (a + 1)) (fun i ↦ hz (a + 1 + i))
        (by
          change z (a + 1) ∈ _
          rw [hz a]
          exact hrδ fun τ ↦ (hza τ).trans_le (min_le_right _ _))
        (fun i hi ↦ by
          obtain ⟨τ, hτS, hτ⟩ := hvis (a + 1 + i) (by omega)
          refine ⟨τ, Finset.mem_erase.2 ⟨?_, hτS⟩, hτ⟩
          rintro rfl
          have h4 := hmax (a + 1 + i) (Finset.mem_filter.2 ⟨Finset.mem_range.2 (by omega), hτ⟩)
          rw [id, id] at h4
          omega)
        (fun i j τ hij hj ↦ hdec _ _ τ (by omega) (by omega))
      have h4 : a + 1 + (n - (a + 1)) = n := by omega
      rwa [h4] at h3

/-- An orbit which starts near `q` and leaves a neighbourhood of `q` climbs in some branch. -/
public theorem exists_climb [CompactSpace X] [Finite ι] (β : ι → Branch q ℓ) (hℓ : 0 < ℓ)
    (hcov : ∀ w, w ≠ q → ∃ i, 0 < (β i).h w)
    (hdis : ∀ i j w, 0 < (β i).h w → 0 < (β j).h w → i = j) {g : X → X} (hg : Continuous g)
    (hgq : g q = q) {ζ : ℝ} (hζ : 0 < ζ) :
    ∃ δ > 0, ∀ (z : ℕ → X) (n : ℕ), (∀ i, z (i + 1) = g (z i)) → z 0 ∈ Near β δ →
      z n ∉ Near β ζ →
      ∃ a b σ, a < b ∧ b ≤ n ∧ 0 < (β σ).h (z a) ∧ (β σ).h (z a) < (β σ).h (z b) := by
  have := Fintype.ofFinite ι
  obtain ⟨δ, hδ, h1⟩ := exists_climb_aux β hℓ hcov hdis hg hgq hζ (Fintype.card ι)
  refine ⟨δ, hδ, fun z n hz h0 hn ↦ ?_⟩
  by_contra hcon
  push Not at hcon
  refine hn (h1 Finset.univ le_rfl z n hz h0 (fun i hi ↦ ?_) hcon)
  have hne : z i ≠ q := by
    intro h2
    have h3 : ∀ j, z (i + j) = q := by
      intro j
      induction j with
      | zero => exact h2
      | succ j ih => rw [← add_assoc, hz, ih, hgq]
    have h4 := h3 (n - i)
    rw [Nat.add_sub_cancel' hi] at h4
    exact hn (h4 ▸ mem_near β hℓ hζ)
  obtain ⟨σ, hσ⟩ := hcov _ hne
  exact ⟨σ, Finset.mem_univ σ, hσ⟩

/-- If a map moves the points of an arc upwards, all orbits leave the arc. -/
public theorem exists_escape (β : Branch q ℓ) {G : X → X} (hG : Continuous G) {ρ : ℝ} (hρ : ρ < ℓ)
    (hexp : ∀ s ∈ Ioc 0 ρ, s < β.h (G (β.b s))) {s : ℝ} (hs : s ∈ Ioc 0 ρ) :
    ∃ e, ρ < β.h (G^[e] (β.b s)) := by
  by_contra hcon
  push Not at hcon
  have h1 : ∀ e, 0 < β.h (G^[e] (β.b s)) := by
    intro e
    induction e with
    | zero =>
      rw [Function.iterate_zero_apply, β.h_b s hs.1.le (hs.2.trans_lt hρ)]
      exact hs.1
    | succ e ih =>
      have h2 := β.fib _ ih ((hcon e).trans_lt hρ) _ rfl
      rw [Function.iterate_succ_apply', h2]
      exact ih.trans (hexp _ ⟨ih, hcon e⟩)
  have h2 : ∀ e, G^[e] (β.b s) = β.b (β.h (G^[e] (β.b s))) := fun e ↦
    β.fib _ (h1 e) ((hcon e).trans_lt hρ) _ rfl
  have h3 : Monotone fun e ↦ β.h (G^[e] (β.b s)) := monotone_nat_of_le_succ fun e ↦ by
    rw [Function.iterate_succ_apply']
    nth_rw 2 [h2 e]
    exact (hexp _ ⟨h1 e, hcon e⟩).le
  have hbdd : BddAbove (range fun e ↦ β.h (G^[e] (β.b s))) :=
    ⟨ρ, by rintro _ ⟨e, rfl⟩; exact hcon e⟩
  have h4 := tendsto_atTop_ciSup h3 hbdd
  set v := ⨆ e, β.h (G^[e] (β.b s))
  have hv : v ∈ Ioc 0 ρ := ⟨(h1 0).trans_le (le_ciSup hbdd 0), ciSup_le hcon⟩
  have h5 : Tendsto (fun e ↦ β.h (G^[e + 1] (β.b s))) atTop (𝓝 (β.h (G (β.b v)))) := by
    refine (((β.cont.comp (hG.comp β.contb)).tendsto v).comp h4).congr fun e ↦ ?_
    rw [Function.iterate_succ_apply', Function.comp_apply, Function.comp_apply,
      Function.comp_apply, ← h2 e]
  exact (hexp v hv).ne (tendsto_nhds_unique (h4.comp (tendsto_add_atTop_nat 1)) h5)

/-- A connected set which meets a branch and its complement contains `q`. -/
public theorem Branch.mem_of_connected (β : Branch q ℓ) {Z : Set X} (hZ : IsPreconnected Z)
    {w z : X} (hw : w ∈ Z) (hz : z ∈ Z) (h0 : β.h w = 0) (h1 : 0 < β.h z) : q ∈ Z := by
  by_contra hq
  obtain ⟨y, -, h2, h3⟩ := hZ (β.h ⁻¹' Ioi 0) (β.h ⁻¹' {0} \ {q}) (isOpen_Ioi.preimage β.cont)
    β.opn (fun y hy ↦ by
      rcases (β.nonneg y).eq_or_lt with h2 | h2
      · exact Or.inr ⟨h2.symm, fun h ↦ hq (mem_singleton_iff.1 h ▸ hy)⟩
      · exact Or.inl h2)
    ⟨z, hz, h1⟩ ⟨w, hw, h0, fun h ↦ hq (mem_singleton_iff.1 h ▸ hw)⟩
  exact absurd h3.1 (ne_of_gt h2)

/-- A connected set which contains `q` and a point of height `≥ t` contains the arc up to `t`. -/
public theorem Branch.arc_subset (β : Branch q ℓ) {Z : Set X} (hZ : IsPreconnected Z)
    (hq : q ∈ Z) {t : ℝ} (htℓ : t < ℓ) {z : X} (hz : z ∈ Z) (h1 : t ≤ β.h z) :
    β.b '' Icc 0 t ⊆ Z := by
  rintro _ ⟨s, hs, rfl⟩
  rcases hs.1.eq_or_lt with h0 | h0
  · rwa [← h0, β.zero]
  · obtain ⟨w, hw, hws⟩ := hZ.intermediate_value hq hz β.cont.continuousOn
      ⟨(β.h_self (h0.trans (hs.2.trans_lt htℓ))).trans_le hs.1, hs.2.trans h1⟩
    exact β.fib s h0 (hs.2.trans_lt htℓ) w hws ▸ hw

/-- An infinite set of reals contains a point between two others. -/
theorem exists_between_of_infinite {S : Set ℝ} (hS : S.Infinite) :
    ∃ a ∈ S, ∃ b ∈ S, ∃ c ∈ S, a < b ∧ b < c := by
  obtain ⟨t, htS, ht⟩ := hS.exists_subset_card_eq 3
  let e := t.orderEmbOfFin ht
  have he : ∀ i, e i ∈ S := fun i ↦ htS (t.orderEmbOfFin_mem ht i)
  exact ⟨e 0, he 0, e 1, he 1, e 2, he 2, e.strictMono (by decide), e.strictMono (by decide)⟩

/-- A connected set has only finitely many boundary points in the good part of an arc. -/
public theorem finite_frontier {h : X → ℝ} {γ : ℝ → X} (hh : Continuous h) {B : Set ℝ}
    (hB : B.Finite) (hhγ : ∀ s ∈ Icc (0 : ℝ) 1, h (γ s) = s)
    (hfib : ∀ s ∈ Icc (0 : ℝ) 1, s ∉ B → ∀ w, h w = s → w = γ s) {D : Set X}
    (hD : IsPreconnected D) :
    {s | s ∈ Icc (0 : ℝ) 1 ∧ s ∉ B ∧ γ s ∈ frontier D}.Finite := by
  by_contra hinf
  obtain ⟨a, ⟨ha, -, haD⟩, b, ⟨hb, hbB, hbD⟩, c, ⟨hc, -, hcD⟩, hab, hbc⟩ :=
    exists_between_of_infinite hinf
  have h1 : ∀ᶠ e : ℝ in 𝓝[>] 0, e < (b - a) / 2 ∧ e < (c - b) / 2 ∧ Metric.ball b e ⊆ Bᶜ := by
    obtain ⟨e, he, h2⟩ := Metric.isOpen_iff.1 hB.isClosed.isOpen_compl b hbB
    filter_upwards [nhdsWithin_le_nhds (Iio_mem_nhds (show 0 < (b - a) / 2 by linarith)),
      nhdsWithin_le_nhds (Iio_mem_nhds (show 0 < (c - b) / 2 by linarith)),
      nhdsWithin_le_nhds (Iio_mem_nhds he)] with r h3 h4 h5
    exact ⟨h3, h4, (Metric.ball_subset_ball (le_of_lt h5)).trans h2⟩
  obtain ⟨e, ⟨he1, he2, he3⟩, he0 : 0 < e⟩ := (h1.and self_mem_nhdsWithin).exists
  have hnear : ∀ r ∈ Icc (0 : ℝ) 1, γ r ∈ frontier D → ∃ d ∈ D, |h d - r| < e := by
    intro r hr hrD
    have h2 : h ⁻¹' Metric.ball r e ∈ 𝓝 (γ r) := by
      refine hh.continuousAt.preimage_mem_nhds ?_
      rw [hhγ r hr]
      exact Metric.ball_mem_nhds r he0
    obtain ⟨d, hd, hdD⟩ := mem_closure_iff_nhds.1 (frontier_subset_closure hrD) _ h2
    exact ⟨d, hdD, by simpa [Real.dist_eq] using hd⟩
  obtain ⟨d₁, hd₁, h2⟩ := hnear a ha haD
  obtain ⟨d₂, hd₂, h3⟩ := hnear c hc hcD
  rw [abs_lt] at h2 h3
  refine hbD.2 (mem_interior_iff_mem_nhds.2 ?_)
  have h4 : h ⁻¹' Metric.ball b e ∈ 𝓝 (γ b) := by
    refine hh.continuousAt.preimage_mem_nhds ?_
    rw [hhγ b hb]
    exact Metric.ball_mem_nhds b he0
  filter_upwards [h4] with w hw
  have hw2 : |h w - b| < e := by simpa [Real.dist_eq] using hw
  rw [abs_lt] at hw2
  have hwB : h w ∉ B := he3 hw
  have hw01 : h w ∈ Icc (0 : ℝ) 1 := ⟨by linarith [ha.1], by linarith [hc.2]⟩
  obtain ⟨d, hd, hdw⟩ := hD.intermediate_value hd₁ hd₂ hh.continuousOn
    ⟨show h d₁ ≤ h w by linarith, show h w ≤ h d₂ by linarith⟩
  rw [hfib _ hw01 hwB w rfl, ← hfib _ hw01 hwB d hdw]
  exact hd

end TopologyByExample.OpenProblems.Resolved.TreeMaps
