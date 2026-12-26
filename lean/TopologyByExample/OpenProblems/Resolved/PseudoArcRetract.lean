/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.ChartWalks
public import TopologyByExample.OpenProblems.PearlTopologyProceedings2
import TopologyByExample.Spaces.PseudoArcNotPseudoContractible
import TopologyByExample.OpenProblems.Resolved.Opit2Ch18To37
import Mathlib.Topology.TietzeExtension
import Mathlib.Tactic

/-!
# The pseudo-arc is a retract of the hereditarily indecomposable continua which contain it

Let `P` be a compact connected metric space with two points `a` and `b` such that for each `ε` there
is a map of `P` onto the unit interval with fibres of diameter less than `ε`, which has the value
`0` at `a` and `1` at `b`. Let `X` be a compact Hausdorff space which contains `P`, and in which any
two subcontinua which meet are nested. Then `P` is a retract of `X`. For this we extend the maps of
`P` to maps of `X`, one after the other, such that they satisfy the same approximate factorizations
through walks.

The pseudo-arc has such maps, which answers a question of Cook and Knaster (Rudin's Lecture Notes,
Problem G9).

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology

namespace TopologyByExample.OpenProblems.Resolved.PseudoArcRetract

open Resolved.Walks FoldLift

variable {P X : Type*} [MetricSpace P] [CompactSpace P] [TopologicalSpace X] [CompactSpace X]
  [T2Space X]

/-- A chart of the subspace, an extension to the whole space, and a tolerance. -/
structure State (e : P → X) (a b : P) where
  /-- The chart. -/
  φ : P → ℝ
  /-- The extension. -/
  f : X → ℝ
  /-- The tolerance. -/
  r : ℝ
  /-- The chart is continuous. -/
  contφ : Continuous φ
  /-- The chart has values in the unit interval. -/
  memφ : ∀ p, φ p ∈ Icc (0 : ℝ) 1
  /-- The chart is onto the unit interval. -/
  surj : ∀ t ∈ Icc (0 : ℝ) 1, ∃ p, φ p = t
  /-- The value at the first point. -/
  left : φ a = 0
  /-- The value at the last point. -/
  right : φ b = 1
  /-- The extension is continuous. -/
  contf : Continuous f
  /-- The extension has values in the unit interval. -/
  memf : ∀ x, f x ∈ Icc (0 : ℝ) 1
  /-- It is an extension. -/
  ext : ∀ p, f (e p) = φ p
  /-- The tolerance is positive. -/
  pos : 0 < r

/-- The hypothesis on the maps of the subspace. -/
def HasCharts (P : Type*) [MetricSpace P] (a b : P) : Prop :=
  ∀ ε : ℝ, 0 < ε → ∃ φ : P → ℝ, Continuous φ ∧ (∀ p, φ p ∈ Icc (0 : ℝ) 1) ∧
    (∀ t ∈ Icc (0 : ℝ) 1, ∃ p, φ p = t) ∧ φ a = 0 ∧ φ b = 1 ∧ ∀ p q, φ p = φ q → dist p q < ε

theorem exists_extend {e : P → X} (he : IsEmbedding e) {u : P → ℝ} (hu : Continuous u) {c d : ℝ}
    (hcd : c ≤ d) (h : ∀ p, u p ∈ Icc c d) :
    ∃ v : X → ℝ, Continuous v ∧ (∀ p, v (e p) = u p) ∧ ∀ x, v x ∈ Icc c d := by
  have he' : IsClosedEmbedding e := ⟨he, (isCompact_range he.continuous).isClosed⟩
  obtain ⟨g, hg⟩ := ContinuousMap.exists_extension he' ⟨u, hu⟩
  have hg' : ∀ p, g (e p) = u p := fun p ↦ congrArg (fun f ↦ f p) hg
  refine ⟨fun x ↦ max c (min d (g x)), by fun_prop, fun p ↦ ?_, fun x ↦
    ⟨le_max_left _ _, max_le hcd (min_le_left _ _)⟩⟩
  change max c (min d (g (e p))) = u p
  rw [hg', min_eq_right (h p).2, max_eq_right (h p).1]

/-- The inductive step. -/
theorem State.exists_next [PreconnectedSpace P] (hN : HasNestedSubcontinua X) {e : P → X}
    (he : IsEmbedding e) {a b : P} (hP : HasCharts P a b) (s : State e a b) {ε : ℝ} (hε : 0 < ε) :
    ∃ s' : State e a b, (∀ p x, |s'.φ p - s'.f x| ≤ s'.r → |s.φ p - s.f x| ≤ s.r) ∧
      ∀ p q, |s'.φ p - s'.φ q| ≤ 3 * s'.r → dist p q < ε := by
  obtain ⟨n, hn⟩ := exists_nat_gt (max 2 (21 / s.r))
  have hn2 : 2 ≤ n := by exact_mod_cast ((le_max_left _ _).trans_lt hn).le
  have hnr : 21 < n * s.r := (div_lt_iff₀ s.pos).1 ((le_max_right _ _).trans_lt hn)
  obtain ⟨η, hη, hwalk⟩ := exists_walk_chart s.contφ s.memφ s.left s.right hn2
  obtain ⟨ψ, hψ, hψI, hψs, hψa, hψb, hψf⟩ := hP (min η ε) (lt_min hη hε)
  obtain ⟨M, g, hg, hgφ⟩ := hwalk ψ hψ hψI hψs hψa hψb fun p q h ↦
    (hψf p q h).trans_le (min_le_left _ _)
  have hNpos : 0 < 2 * n := by omega
  have hM := hg.pos_length hNpos
  have hM' : (0 : ℝ) < M := by exact_mod_cast hM
  have hψM : ∀ p, M * ψ p ∈ Icc (0 : ℝ) M := fun p ↦
    ⟨mul_nonneg hM'.le (hψI p).1, mul_le_of_le_one_right hM'.le (hψI p).2⟩
  have hgc : Continuous fun p ↦ g (M * ψ p) := by
    refine Metric.continuous_iff.2 fun p ε hε ↦ ?_
    obtain ⟨δ, hδ, h⟩ := Metric.continuous_iff.1 (continuous_const.mul hψ : Continuous fun p ↦
      (M : ℝ) * ψ p) p ε hε
    exact ⟨δ, hδ, fun q hq ↦ (hg.abs_le (hψM q) (hψM p)).trans_lt (h q hq)⟩
  -- the map to be lifted
  obtain ⟨v, hv, hve, hvI⟩ := exists_extend he (u := fun p ↦ g (M * ψ p) - (2 * n : ℕ) * s.φ p)
    (hgc.sub (continuous_const.mul s.contφ)) (c := -10) (d := 10) (by norm_num)
    fun p ↦ abs_le.1 (hgφ p)
  let F : X → ℝ := fun x ↦ max 0 (min (2 * n : ℕ) ((2 * n : ℕ) * s.f x + v x))
  have hN0 : (0 : ℝ) < (2 * n : ℕ) := by exact_mod_cast hNpos
  have hF : Continuous F := by
    have := s.contf
    fun_prop
  have hFI : ∀ x, F x ∈ Icc (0 : ℝ) (2 * n : ℕ) := fun x ↦
    ⟨le_max_left _ _, max_le hN0.le (min_le_left _ _)⟩
  have hFf : ∀ x, |F x - (2 * n : ℕ) * s.f x| ≤ 10 := fun x ↦ by
    have h1 : 0 ≤ ((2 * n : ℕ) : ℝ) * s.f x := mul_nonneg hN0.le (s.memf x).1
    have h2 : ((2 * n : ℕ) : ℝ) * s.f x ≤ (2 * n : ℕ) := mul_le_of_le_one_right hN0.le (s.memf x).2
    obtain ⟨h3, h4⟩ := hvI x
    rw [abs_le]
    constructor
    · have : ((2 * n : ℕ) : ℝ) * s.f x - 10 ≤ F x :=
        le_max_of_le_right (le_min (by linarith) (by linarith))
      linarith
    · have : F x ≤ (2 * n : ℕ) * s.f x + 10 :=
        max_le (by linarith) ((min_le_right _ _).trans (by linarith))
      linarith
  have hFe : ∀ p, F (e p) = g (M * ψ p) := fun p ↦ by
    obtain ⟨h1, h2⟩ := hg.mem_Icc (hψM p)
    change max 0 (min _ _) = _
    rw [hve, s.ext, add_sub_cancel, min_eq_right h2, max_eq_right h1]
  obtain ⟨π, hπ, hπe, -⟩ := exists_extend he (u := fun p ↦ M * ψ p) (continuous_const.mul hψ)
    (c := 0) (d := M) hM'.le hψM
  obtain ⟨h, hh, hhM, hhe, hhF⟩ := Walks.exists_lift hN (C := range e)
    (isCompact_range he.continuous).isClosed (isPreconnected_range he.continuous)
    (x₀ := e a) (mem_range_self a) hNpos M g hg 1 one_pos F π hF hFI hπ.continuousOn
    (by rintro _ ⟨p, rfl⟩; rw [hπe]; exact hψM p)
    (by rintro _ ⟨p, rfl⟩; rw [hπe, hFe])
    (by rw [hπe, hψa, mul_zero])
  obtain ⟨ρ, hρ, hψρ⟩ := exists_radius hψ hψf
  have hr : 0 < min (ρ / 3) (n * s.r / M) :=
    lt_min (by positivity) (div_pos (mul_pos (by exact_mod_cast (by omega : 0 < n)) s.pos) hM')
  refine ⟨⟨ψ, fun x ↦ h x / M, min (ρ / 3) (n * s.r / M), hψ, hψI, hψs, hψa, hψb,
    hh.div_const _, fun x ↦ ⟨div_nonneg (hhM x).1 hM'.le, (div_le_one hM').2 (hhM x).2⟩,
    fun p ↦ ?_, hr⟩, fun p x hpx ↦ ?_, fun p q hpq ↦ ?_⟩
  · rw [hhe _ (mem_range_self p), hπe, mul_div_cancel_left₀ _ hM'.ne']
  · have h1 : |M * ψ p - h x| ≤ n * s.r := by
      have h2 : |ψ p - h x / M| ≤ n * s.r / M := hpx.trans (min_le_right _ _)
      rw [le_div_iff₀ hM'] at h2
      calc |M * ψ p - h x| = |(ψ p - h x / M) * M| := by
            congr 1
            field_simp
        _ = |ψ p - h x / M| * M := by rw [abs_mul, abs_of_pos hM']
        _ ≤ n * s.r := h2
    have h2 := (hg.abs_le (hψM p) (hhM x)).trans h1
    have h3 := hhF x
    have h4 := hFf x
    have h5 := hgφ p
    have h6 : (2 * n : ℕ) * |s.φ p - s.f x| ≤ (2 * n : ℕ) * s.r := by
      rw [← abs_of_pos hN0, ← abs_mul, abs_of_pos hN0, mul_sub, abs_le]
      rw [abs_le] at h2 h3 h4 h5
      have h7 : ((2 * n : ℕ) : ℝ) * s.r = 2 * (n * s.r) := by
        push_cast
        ring
      rw [h7]
      constructor <;> linarith [h2.1, h2.2, h3.1, h3.2, h4.1, h4.2, h5.1, h5.2]
    exact le_of_mul_le_mul_left h6 hN0
  · refine (hψρ p q (hpq.trans ?_)).trans_le (min_le_right _ _)
    change 3 * min (ρ / 3) _ ≤ ρ
    linarith [min_le_left (ρ / 3) (n * s.r / M)]

/-- A chainable continuum with small charts which preserve two points is a retract. -/
theorem exists_retraction [PreconnectedSpace P] (hN : HasNestedSubcontinua X) {e : P → X}
    (he : IsEmbedding e) {a b : P} (hP : HasCharts P a b) :
    ∃ r : X → P, Continuous r ∧ ∀ p, r (e p) = p := by
  obtain ⟨φ, hφ, hφI, hφs, hφa, hφb, -⟩ := hP 1 one_pos
  obtain ⟨f, hf, hfe, hfI⟩ := exists_extend he hφ zero_le_one hφI
  let s₀ : State e a b := ⟨φ, f, 1, hφ, hφI, hφs, hφa, hφb, hf, hfI, hfe, one_pos⟩
  choose next h1 h2 using fun (n : ℕ) (s : State e a b) ↦
    s.exists_next hN he hP (Nat.one_div_pos_of_nat (α := ℝ) (n := n))
  let s : ℕ → State e a b := fun n ↦ Nat.rec s₀ (fun n s ↦ next n s) n
  have hs1 : ∀ n p x, |(s (n + 1)).φ p - (s (n + 1)).f x| ≤ (s (n + 1)).r →
      |(s n).φ p - (s n).f x| ≤ (s n).r := fun n ↦ h1 n (s n)
  have hs2 : ∀ n p q, |(s (n + 1)).φ p - (s (n + 1)).φ q| ≤ 3 * (s (n + 1)).r →
      dist p q < 1 / ((n : ℝ) + 1) := fun n ↦ h2 n (s n)
  have hex : ∀ x, (⋂ n, {p | |(s n).φ p - (s n).f x| ≤ (s n).r}).Nonempty := fun x ↦ by
    have hcl : ∀ n, IsClosed {p | |(s n).φ p - (s n).f x| ≤ (s n).r} := fun n ↦
      isClosed_le ((s n).contφ.sub continuous_const).abs continuous_const
    refine IsCompact.nonempty_iInter_of_sequence_nonempty_isCompact_isClosed _
      (fun n p hp ↦ hs1 n p x hp) (fun n ↦ ?_) (hcl 0).isCompact hcl
    obtain ⟨p, hp⟩ := (s n).surj _ ((s n).memf x)
    exact ⟨p, by rw [mem_ofPred_eq, hp, sub_self, abs_zero]; exact (s n).pos.le⟩
  choose r hr using hex
  have hr' : ∀ x n, |(s n).φ (r x) - (s n).f x| ≤ (s n).r := fun x n ↦ mem_iInter.1 (hr x) n
  refine ⟨r, continuous_iff_continuousAt.2 fun x ↦ Metric.tendsto_nhds.2 fun ε hε ↦ ?_, fun p ↦ ?_⟩
  · obtain ⟨n, hn⟩ := exists_nat_one_div_lt hε
    have hnhds : {y | |(s (n + 1)).f y - (s (n + 1)).f x| < (s (n + 1)).r} ∈ 𝓝 x :=
      (isOpen_lt ((s (n + 1)).contf.sub continuous_const).abs continuous_const).mem_nhds
        (by
          change |(s (n + 1)).f x - (s (n + 1)).f x| < _
          rw [sub_self, abs_zero]
          exact (s (n + 1)).pos)
    filter_upwards [hnhds] with y hy
    refine (hs2 n _ _ ?_).trans hn
    have h3 := abs_le.1 (hr' x (n + 1))
    have h4 := abs_le.1 (hr' y (n + 1))
    have h5 := abs_lt.1 (hy : |(s (n + 1)).f y - (s (n + 1)).f x| < (s (n + 1)).r)
    rw [abs_le]
    constructor <;> linarith [h3.1, h3.2, h4.1, h4.2, h5.1, h5.2]
  · refine eq_of_forall_dist_le fun ε hε ↦ ?_
    obtain ⟨n, hn⟩ := exists_nat_one_div_lt hε
    refine ((hs2 n _ _ ?_).trans hn).le
    have h3 := hr' (e p) (n + 1)
    rw [(s (n + 1)).ext] at h3
    linarith [(s (n + 1)).pos]

/-- TBE-OP-1663: the pseudo-arc is a retract of every hereditarily indecomposable metric continuum
in which it is embedded. -/
theorem op1663 : PearlTopologyProceedings2.RudinG9PseudoArcRetractOfEveryContainingHiContinuum := by
  intro X _ e hX hHI he
  have : CompactSpace X := hX.1.2.1
  have : T2Space X := hX.1.2.2.2
  refine exists_retraction (Bellamy.nested_of_hi hHI) he
    (a := PseudoArcPseudoContraction.p) (b := PseudoArcPseudoContraction.q) fun ε hε ↦ ?_
  obtain ⟨f, hs, hp, hq, hf⟩ := PseudoArcPseudoContraction.charts hε
  refine ⟨fun p ↦ f p, continuous_subtypeVal.comp f.continuous, fun p ↦ (f p).property,
    fun t ht ↦ ?_, congrArg Subtype.val hp, congrArg Subtype.val hq,
    fun p q h ↦ hf p q (Subtype.ext h)⟩
  obtain ⟨p, hp⟩ := hs ⟨t, ht⟩
  exact ⟨p, congrArg Subtype.val hp⟩

end TopologyByExample.OpenProblems.Resolved.PseudoArcRetract
