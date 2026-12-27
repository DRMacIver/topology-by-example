/-
Copyright (c) 2026 Deklan Webster, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster, David R. MacIver
-/
module

public import TopologyByExample.Theorems.EndpointCharts
import TopologyByExample.Theorems.ChartWalks
import Mathlib.Topology.TietzeExtension
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Linarith

/-!
# Relative approximate lifting through an interval coordinate

Suppose the compact connected metric space K has arbitrarily fine
interval charts with endpoints a,b. If X is compact Hausdorff with
intersecting subcontinua nested, a map X → [0,1] lifts approximately
through any interval coordinate on K carrying a,b to 0,1. The lift
can agree with a prescribed lift on a subcontinuum if the latter
takes the value a somewhere.

The refinement argument is adapted from Deklan Webster's proof of the
Cook–Knaster retraction theorem. Keeping a fixed lift on a closed
connected set allows both extension and uniform control.

The original proof was written by Claude Opus 5.6 (Anthropic's AI model)
working under the direction of Deklan Webster. This file was written by
Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

open Set Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- Extend an interval-valued perturbation on a closed set to a perturbation
of the whole map with the same uniform bound. -/
public theorem extend_interval_perturbation [NormalSpace X] {A : Set X} (hA : IsClosed A)
    {N δ : ℝ} (hδ : 0 ≤ δ) {f g : X → ℝ} (hf : Continuous f)
    (hfI : ∀ x, f x ∈ Icc (0 : ℝ) N) (hg : ContinuousOn g A)
    (hgI : ∀ x ∈ A, g x ∈ Icc (0 : ℝ) N) (he : ∀ x ∈ A, |g x - f x| ≤ δ) :
    ∃ v : X → ℝ, Continuous v ∧ (∀ x, v x ∈ Icc (0 : ℝ) N) ∧
      EqOn v g A ∧ ∀ x, |v x - f x| ≤ δ := by
  let j : C(A, ℝ) := ⟨A.domRestrict g, continuousOn_iff_continuous_domRestrict.mp hg⟩
  obtain ⟨h, hh⟩ := j.exists_restrict_eq hA
  let l (x : X) := max 0 (f x - δ)
  let u (x : X) := min N (f x + δ)
  have hlu (x) : l x ≤ u x := by
    obtain ⟨ho, ht⟩ := hfI x
    exact (max_le ho (sub_le_self _ hδ)).trans (le_min ht (le_add_of_nonneg_right hδ))
  let v (x : X) := max (l x) (min (u x) (h x))
  have hl (x) : l x ≤ v x := le_max_left _ _
  have hu (x) : v x ≤ u x := max_le (hlu x) (min_le_left _ _)
  have hc : Continuous v := by
    exact (continuous_const.max (hf.sub continuous_const)).max
      ((continuous_const.min (hf.add continuous_const)).min h.continuous)
  refine ⟨v, hc, fun x => ⟨(le_max_left _ _).trans (hl x), (hu x).trans (min_le_left _ _)⟩,
    fun x hx => ?_, fun x => ?_⟩
  · have hhx : h x = g x := DFunLike.congr_fun hh ⟨x, hx⟩
    have h₁ : l x ≤ g x := max_le (hgI x hx).1 (by linarith [(abs_le.mp (he x hx)).1])
    have h₂ : g x ≤ u x := le_min (hgI x hx).2 (by linarith [(abs_le.mp (he x hx)).2])
    unfold v
    rw [hhx, min_eq_right h₂, max_eq_right h₁]
  have h₁ : f x - δ ≤ v x := (le_max_right _ _).trans (hl x)
  have h₂ : v x ≤ f x + δ := (hu x).trans (min_le_right _ _)
  exact abs_le.mpr ⟨by linarith, by linarith⟩

namespace HasEndpointCharts

variable {K : Type*} [MetricSpace K] {a b : K} {A : Set X} {π : X → K}

/-- A pair of coordinates and their allowed error. Each pair already
agrees exactly under the prescribed lift on the closed set. -/
private structure Stage (a b : K) (A : Set X) (π : X → K) where
  u : K → ℝ
  v : X → ℝ
  r : ℝ
  hu : Continuous u
  huI : ∀ y, u y ∈ Icc (0 : ℝ) 1
  ha : u a = 0
  hb : u b = 1
  hv : Continuous v
  hvI : ∀ x, v x ∈ Icc (0 : ℝ) 1
  agree : ∀ x ∈ A, u (π x) = v x
  pos : 0 < r

private def Stage.fibre (s : Stage a b A π) (x : X) : Set K := {p | |s.u p - s.v x| ≤ s.r}

private theorem Stage.nonempty [PreconnectedSpace K] (s : Stage a b A π) (x : X) :
    (s.fibre x).Nonempty := by
  have hi : Icc (0 : ℝ) 1 ⊆ range s.u :=
    (isPreconnected_range s.hu).Icc_subset ⟨a, s.ha⟩ ⟨b, s.hb⟩
  obtain ⟨y, hy⟩ := hi (s.hvI x)
  exact ⟨y, show |s.u y - s.v x| ≤ s.r by simpa [hy] using s.pos.le⟩

private theorem Stage.control (s : Stage a b A π) {x y : X}
    {p q : K} (hp : p ∈ s.fibre x) (hq : q ∈ s.fibre y)
    (h : |s.v x - s.v y| < s.r) : |s.u p - s.u q| ≤ 3 * s.r := by
  have h₁ := abs_le.mp (show |s.u p - s.v x| ≤ s.r from hp)
  have h₂ := abs_le.mp (show |s.u q - s.v y| ≤ s.r from hq)
  have h₃ := abs_lt.mp h
  rw [abs_le]
  constructor <;> linarith [h₁.1, h₁.2, h₂.1, h₂.2, h₃.1, h₃.2]

variable [CompactSpace K] [PreconnectedSpace K]

private theorem Stage.limit (s₀ : Stage a b A π)
    (refineStage : ∀ (s : Stage a b A π) (δ : ℝ), 0 < δ → ∃ t : Stage a b A π,
      (∀ x, t.fibre x ⊆ s.fibre x) ∧ ∀ p q, |t.u p - t.u q| ≤ 3 * t.r → dist p q < δ) :
    ∃ r : X → K, Continuous r ∧ EqOn r π A ∧ ∀ x, r x ∈ s₀.fibre x := by
  choose step hsub hdiam using fun (n : ℕ) s =>
    refineStage s _ (Nat.one_div_pos_of_nat (α := ℝ) (n := n))
  let s : ℕ → Stage a b A π := Nat.rec s₀ step
  have hd (n : ℕ) : ∀ p q, |(s (n + 1)).u p - (s (n + 1)).u q| ≤ 3 * (s (n + 1)).r →
      dist p q < 1 / ((n : ℝ) + 1) := hdiam n (s n)
  have hex (x : X) : (⋂ n, (s n).fibre x).Nonempty := by
    have hc (n : ℕ) : IsClosed ((s n).fibre x) :=
      isClosed_le ((s n).hu.sub continuous_const).abs continuous_const
    exact IsCompact.nonempty_iInter_of_sequence_nonempty_isCompact_isClosed _
      (fun n => hsub n (s n) x) (fun n => (s n).nonempty x) (hc 0).isCompact hc
  choose r hr using hex
  have hm (x : X) (n : ℕ) : r x ∈ (s n).fibre x := mem_iInter.mp (hr x) n
  refine ⟨r, continuous_iff_continuousAt.mpr fun x => Metric.tendsto_nhds.mpr fun ε hε => ?_,
    fun x hx => ?_, fun x => hm x 0⟩
  · obtain ⟨n, hn⟩ := exists_nat_one_div_lt hε
    let t := s (n + 1)
    have hnear : {y | |t.v y - t.v x| < t.r} ∈ 𝓝 x :=
      (isOpen_lt (t.hv.sub continuous_const).abs continuous_const).mem_nhds
        (show |t.v x - t.v x| < t.r by simpa using t.pos)
    filter_upwards [hnear] with y hy
    exact (hd n _ _ (t.control (hm y (n + 1)) (hm x (n + 1)) hy)).trans hn
  apply eq_of_forall_dist_le
  intro ε hε
  obtain ⟨n, hn⟩ := exists_nat_one_div_lt hε
  let t := s (n + 1)
  have hπ : π x ∈ t.fibre x := by
    change |t.u (π x) - t.v x| ≤ t.r
    rw [t.agree x hx, sub_self, abs_zero]
    exact t.pos.le
  exact ((hd n _ _ (t.control (hm x (n + 1)) hπ (by simpa using t.pos))).trans hn).le


open OpenProblems.Resolved.Walks

variable [CompactSpace X] [T2Space X]

omit [PreconnectedSpace K] in
private theorem Stage.improve (s : Stage a b A π) (hn : HasNestedSubcontinua X)
    (hA : IsClosed A) (hc : IsPreconnected A) {x₀ : X} (hx : x₀ ∈ A)
    (hπ : ContinuousOn π A) (h₀ : π x₀ = a) (hk : HasEndpointCharts a b)
    (δ : ℝ) (hδ : 0 < δ) :
    ∃ t : Stage a b A π, (∀ x, t.fibre x ⊆ s.fibre x) ∧
      ∀ p q, |t.u p - t.u q| ≤ 3 * t.r → dist p q < δ := by
  obtain ⟨n, hn'⟩ := exists_nat_gt (max 2 (21 / s.r))
  have hn2 : 2 ≤ n := by exact_mod_cast ((le_max_left _ _).trans_lt hn').le
  have hnr : 21 < n * s.r := (div_lt_iff₀ s.pos).mp ((le_max_right _ _).trans_lt hn')
  obtain ⟨η, hη, hw⟩ := exists_walk_chart s.hu s.huI s.ha s.hb hn2
  obtain ⟨ψ, hψ, hψI, hψs, hψa, hψb, hψf⟩ := hk (min η δ) (lt_min hη hδ)
  obtain ⟨M, w, hwalk, hwu⟩ := hw ψ hψ hψI hψs hψa hψb fun p q h =>
    (hψf p q h).trans_le (min_le_left _ _)
  have hN : 0 < 2 * n := by omega
  have hN' : (0 : ℝ) < (2 * n : ℕ) := by exact_mod_cast hN
  have hM : (0 : ℝ) < M := by exact_mod_cast hwalk.pos_length hN
  let L (p : K) := (M : ℝ) * ψ p
  have hL : Continuous L := continuous_const.mul hψ
  have hLI (p) : L p ∈ Icc (0 : ℝ) M :=
    ⟨mul_nonneg hM.le (hψI p).1, mul_le_of_le_one_right hM.le (hψI p).2⟩
  have hwL : Continuous (w ∘ L) := by
    refine Metric.continuous_iff.mpr fun p ε hε => ?_
    obtain ⟨d, hd, hc⟩ := Metric.continuous_iff.mp hL p ε hε
    exact ⟨d, hd, fun q hq => (hwalk.abs_le (hLI q) (hLI p)).trans_lt (hc q hq)⟩
  let f (x : X) := ((2 * n : ℕ) : ℝ) * s.v x
  have hf : Continuous f := continuous_const.mul s.hv
  have hfI (x) : f x ∈ Icc (0 : ℝ) (2 * n : ℕ) :=
    ⟨mul_nonneg hN'.le (s.hvI x).1, mul_le_of_le_one_right hN'.le (s.hvI x).2⟩
  obtain ⟨F, hF, hFI, hFA, hFf⟩ := extend_interval_perturbation hA
    (show (0 : ℝ) ≤ 10 by norm_num) hf hfI (hwL.comp_continuousOn hπ)
    (fun x _ => hwalk.mem_Icc (hLI (π x))) (by
      intro x hx
      unfold f
      rw [← s.agree x hx]
      exact hwu (π x))
  obtain ⟨h, hh, hhI, hhA, hhF⟩ := OpenProblems.Resolved.Walks.exists_lift hn hA hc hx
    hN M w hwalk 1 one_pos F (L ∘ π) hF hFI (hL.comp_continuousOn hπ)
    (fun x _ => hLI (π x)) (fun _ hx => (hFA hx).symm)
    (by simp [L, h₀, hψa])
  obtain ⟨ρ, hρ, hψρ⟩ := exists_radius hψ hψf
  let r := min (ρ / 3) (n * s.r / M)
  have hr : 0 < r :=
    lt_min (by positivity) (div_pos (mul_pos (by exact_mod_cast (by omega : 0 < n)) s.pos) hM)
  refine ⟨⟨ψ, fun x => h x / M, r, hψ, hψI, hψa, hψb, hh.div_const _,
    fun x => ⟨div_nonneg (hhI x).1 hM.le, (div_le_one hM).mpr (hhI x).2⟩, ?_, hr⟩,
    fun x p hp => ?_, fun p q hpq => ?_⟩
  · intro x hx
    simp only [hhA x hx, Function.comp_apply, L, mul_div_cancel_left₀ _ hM.ne']
  · have he : |ψ p - h x / M| ≤ n * s.r / M :=
      (show |ψ p - h x / M| ≤ r from hp).trans (min_le_right _ _)
    have he' : |L p - h x| ≤ n * s.r := by
      rw [le_div_iff₀ hM] at he
      have hm := (abs_mul (ψ p - h x / M) M).le
      rw [abs_of_pos hM, sub_mul, div_mul_cancel₀ _ hM.ne', mul_comm (ψ p)] at hm
      exact hm.trans he
    have h₁ := abs_le.mp ((hwalk.abs_le (hLI p) (hhI x)).trans he')
    have h₂ := abs_le.mp (hhF x)
    have h₃ := abs_le.mp (hFf x)
    have h₄ := abs_le.mp (hwu p)
    change |s.u p - s.v x| ≤ s.r
    apply le_of_mul_le_mul_left _ hN'
    rw [← abs_of_pos hN', ← abs_mul, abs_of_pos hN', mul_sub, abs_le]
    change -(((2 * n : ℕ) : ℝ) * s.r) ≤ (2 * n : ℕ) * s.u p - f x ∧
      (2 * n : ℕ) * s.u p - f x ≤ (2 * n : ℕ) * s.r
    have hmul : ((2 * n : ℕ) : ℝ) * s.r = 2 * (n * s.r) := by
      push_cast
      rw [mul_assoc]
    rw [hmul]
    unfold L at h₁
    constructor <;> linarith only [hnr, h₁.1, h₁.2, h₂.1, h₂.2, h₃.1, h₃.2, h₄.1, h₄.2]
  refine (hψρ p q (hpq.trans ?_)).trans_le (min_le_right _ _)
  change 3 * r ≤ ρ
  linarith only [show r ≤ ρ / 3 from min_le_left _ _]

/-- A continuous map out of a compact space with nested intersecting
subcontinua lifts approximately through any interval coordinate preserving
the two ends. The lift extends a given lift on a subcontinuum containing
a point sent to the first end. -/
public theorem approximate_lift (hk : HasEndpointCharts a b) (hn : HasNestedSubcontinua X)
    (hA : IsClosed A) (hc : IsPreconnected A) {x₀ : X} (hx : x₀ ∈ A)
    (hπ : ContinuousOn π A) (h₀ : π x₀ = a)
    {u : K → ℝ} (hu : Continuous u) (huI : ∀ p, u p ∈ Icc (0 : ℝ) 1)
    (ha : u a = 0) (hb : u b = 1) {v : X → ℝ} (hv : Continuous v)
    (hvI : ∀ x, v x ∈ Icc (0 : ℝ) 1) (he : ∀ x ∈ A, u (π x) = v x)
    {ε : ℝ} (hε : 0 < ε) :
    ∃ r : X → K, Continuous r ∧ EqOn r π A ∧ ∀ x, |u (r x) - v x| ≤ ε := by
  let s : Stage a b A π := ⟨u, v, ε, hu, huI, ha, hb, hv, hvI, he, hε⟩
  exact s.limit fun t => t.improve hn hA hc hx hπ h₀ hk

end HasEndpointCharts

end TopologyByExample
