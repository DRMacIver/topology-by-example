/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0306.Resolution
public import Mathlib.Topology.MetricSpace.HausdorffDistance
public import Mathlib.Topology.MetricSpace.PiNat
public import Mathlib.Data.Fintype.Order

/-!
# Monotone resolutions of compact subsets of a metric space

We prove the direction of the compact-resolution criterion of Christensen that
is needed here. If a subset of a metric space admits a monotone family of closed
subsets cofinal for closed subsets of the ambient space lying inside it, then
it is a Gδ. We then apply the criterion to the remainder of a metrizable image,
as in the bounded-resolution argument of Ferrando, Kąkol and Śliwa.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.AnalyticHost

variable {M : Type} [MetricSpace M]

private theorem closed_shrinking (x : M) (K : ℕ → Set M) (hk : ∀ n, IsClosed (K n))
    (hsub : ∀ n, K n ⊆ Metric.ball x (1 / ((n : ℝ) + 1))) :
    IsClosed (insert x (⋃ n, K n)) := by
  refine isClosed_iff_frequently.mpr fun y hy ↦ ?_
  by_cases h : y = x
  · exact h.symm ▸ mem_insert _ _
  let r := dist y x / 2
  have hr : 0 < r := half_pos (dist_pos.mpr h)
  obtain ⟨N, hN⟩ := eventually_atTop.mp
    ((tendsto_one_div_add_atTop_nhds_zero_nat (𝕜 := ℝ)).eventually (gt_mem_nhds hr))
  have ho : {z | r < dist z x} ∈ 𝓝 y :=
    (isOpen_lt continuous_const (continuous_id.dist continuous_const)).mem_nhds
      (show r < dist y x from half_lt_self (dist_pos.mpr h))
  have hf : ∃ᶠ z in 𝓝 y, z ∈ ⋃ n ∈ Iio N, K n := by
    apply (hy.and_eventually ho).mono
    rintro z ⟨hz, hz'⟩
    change r < dist z x at hz'
    rcases hz with rfl | hz
    · simp [hr.not_gt] at hz'
    obtain ⟨n, hn⟩ := mem_iUnion.mp hz
    refine mem_iUnion₂.mpr ⟨n, show n < N from lt_of_not_ge fun hle ↦ ?_, hn⟩
    exact hz'.not_ge ((Metric.mem_ball.mp (hsub n hn)).le.trans (hN n hle).le)
  have hc := (finite_Iio N).isClosed_biUnion fun n _ ↦ hk n
  obtain ⟨i, -, hi⟩ := mem_iUnion₂.mp (isClosed_iff_frequently.mp hc _ hf)
  exact mem_insert_of_mem _ (mem_iUnion.mpr ⟨i, hi⟩)

private def initial (n : ℕ) (p : ℕ → ℕ) : Fin n → ℕ := fun i ↦ p i

private theorem bound_along_branch (p a : ℕ → ℕ → ℕ)
    (hp : ∀ n, initial n (p (n + 1)) = initial n (p n))
    (ha : ∀ n, initial n (a n) = initial n (p n)) :
    ∃ b : ℕ → ℕ, ∀ n, a n ≤ b := by
  have hbound (k : ℕ) : ∃ N, ∀ n, a n k ≤ N := by
    obtain ⟨L, hL⟩ := ((finite_Iic k).image (fun n ↦ a n k)).exists_le
    refine ⟨max L (p (k + 1) k), fun n ↦ ?_⟩
    rcases le_or_gt n k with h | h
    · exact (hL _ (mem_image_of_mem _ h)).trans (le_max_left _ _)
    have he : p n k = p (k + 1) k := by
      induction n, h using Nat.le_induction with
      | base => rfl
      | succ n hn ih => exact (congrFun (hp n) ⟨k, hn⟩).trans ih
    exact ((congrFun (ha n) ⟨k, h⟩).trans he).le.trans (le_max_right _ _)
  choose b hb using hbound
  exact ⟨b, fun n k ↦ hb k n⟩

variable (R : Set M) (C : (ℕ → ℕ) → Set M)

/-- A prescribed initial segment still allows all closed subsets locally. -/
private def good {n : ℕ} (s : Fin n → ℕ) : Set M :=
  {x | ∃ V, IsOpen V ∧ x ∈ V ∧ ∀ D : Set M, IsClosed D → D ⊆ R ∩ V →
    ∃ p, initial n p = s ∧ D ⊆ C p}

private theorem good_open {n : ℕ} (s : Fin n → ℕ) : IsOpen (good R C s) := by
  apply isOpen_iff_forall_mem_open.mpr
  rintro x ⟨V, ho, hx, h⟩
  exact ⟨V, fun _ hy ↦ ⟨V, ho, hy, h⟩, ho, hx⟩

private def nextGood {n : ℕ} (s : Fin n → ℕ) : Set M :=
  {x | ∃ p, initial n p = s ∧ x ∈ good R C (initial (n + 1) p)}

private theorem next_open {n : ℕ} (s : Fin n → ℕ) : IsOpen (nextGood R C s) := by
  apply isOpen_iff_forall_mem_open.mpr
  rintro x ⟨p, hp, hx⟩
  exact ⟨_, fun _ hy ↦ ⟨p, hp, hy⟩, good_open R C (initial (n + 1) p), hx⟩

private theorem good_step {x : M} (hx : x ∈ R) {n : ℕ} (s : Fin n → ℕ)
    (h : x ∈ good R C s) : x ∈ nextGood R C s := by
  classical
  obtain ⟨V, hv, hxv, hV⟩ := h
  by_contra hn
  have bad (k : ℕ) : ∃ D : Set M, IsClosed D ∧
      D ⊆ R ∩ (V ∩ Metric.ball x (1 / ((k : ℝ) + 1))) ∧
      ∀ p, initial n p = s → p n = k → ¬ D ⊆ C p := by
    by_contra! hbad
    let p : ℕ → ℕ := fun i ↦ if hi : i < n then s ⟨i, hi⟩ else k
    have hp : initial n p = s := by ext i; simp [initial, p]
    refine hn ⟨p, hp, _, hv.inter Metric.isOpen_ball,
      ⟨hxv, Metric.mem_ball_self (show 0 < 1 / ((k : ℝ) + 1) by positivity)⟩, ?_⟩
    intro D hd hs
    obtain ⟨q, hq, he, hsub⟩ := hbad D hd hs
    refine ⟨q, ?_, hsub⟩
    funext i
    rcases lt_or_eq_of_le (Nat.le_of_lt_succ i.isLt) with hi | hi
    · exact congrFun (hq.trans hp.symm) ⟨i, hi⟩
    · simpa [initial, hi, p] using he
  choose K hk hs hbad using bad
  have hc := closed_shrinking x K hk fun k _ h ↦ (hs k h).2.2
  obtain ⟨p, hp, hsub⟩ := hV _ hc (by
    rintro _ (rfl | hy)
    · exact ⟨hx, hxv⟩
    · obtain ⟨k, hk'⟩ := mem_iUnion.mp hy
      exact ⟨(hs k hk').1, (hs k hk').2.1⟩)
  exact hbad (p n) p hp rfl fun y hy ↦ hsub (mem_insert_of_mem _ (mem_iUnion.mpr ⟨p n, hy⟩))

private theorem follow {x : M} (h₀ : x ∈ good R C (initial 0 0))
    (hstep : ∀ n (s : Fin n → ℕ), x ∈ good R C s → x ∈ nextGood R C s) :
    ∃ p : ℕ → ℕ → ℕ, (∀ n, x ∈ good R C (initial n (p n))) ∧
      ∀ n, initial n (p (n + 1)) = initial n (p n) := by
  classical
  have step (n : ℕ) (a : ℕ → ℕ) :
      ∃ p, x ∈ good R C (initial n a) →
        initial n p = initial n a ∧ x ∈ good R C (initial (n + 1) p) := by
    by_cases ha : x ∈ good R C (initial n a)
    · obtain ⟨p, hp⟩ := hstep n _ ha
      exact ⟨p, fun _ ↦ hp⟩
    · exact ⟨a, fun h ↦ (ha h).elim⟩
  choose f hf using step
  let p := Nat.rec (motive := fun _ ↦ ℕ → ℕ) 0 f
  have hp (n : ℕ) : x ∈ good R C (initial n (p n)) := by
    induction n with
    | zero => exact h₀
    | succ n ih => exact (hf n (p n) ih).2
  exact ⟨p, hp, fun n ↦ (hf n (p n) (hp n)).1⟩

/-- A monotone family of closed sets, cofinal for all closed subsets of the remainder,
makes the remainder a Gδ. -/
public theorem isGδ_of_cofinal (hclosed : ∀ a, IsClosed (C a)) (hsub : ∀ a, C a ⊆ R)
    (hmono : Monotone C)
    (hcof : ∀ D : Set M, IsClosed D → D ⊆ R → ∃ a, D ⊆ C a) : IsGδ R := by
  classical
  have he : R = closure R ∩ ⋂ n, ⋂ s : Fin n → ℕ,
      ((good R C s)ᶜ ∪ nextGood R C s) := by
    ext x
    constructor
    · intro hx
      refine ⟨subset_closure hx, mem_iInter₂.mpr fun n s ↦ ?_⟩
      exact or_iff_not_imp_left.mpr fun h ↦ good_step R C hx s (not_not.mp h)
    · rintro ⟨hx, hs⟩
      have h₀ : x ∈ good R C (initial 0 0) := by
        refine ⟨univ, isOpen_univ, mem_univ _, fun D hd hr ↦ ?_⟩
        obtain ⟨a, ha⟩ := hcof D hd (hr.trans inter_subset_left)
        exact ⟨a, Subsingleton.elim _ _, ha⟩
      obtain ⟨p, hp, hp'⟩ := follow R C h₀ fun n s h ↦
        (mem_iInter₂.mp hs n s).resolve_left fun h' ↦ h' h
      have near (n : ℕ) : ∃ a, initial n a = initial n (p n) ∧
          ∃ y ∈ C a, dist x y < 1 / ((n : ℝ) + 1) := by
        obtain ⟨V, hv, hxv, hv'⟩ := hp n
        have hn := Metric.ball_mem_nhds x (show 0 < 1 / ((n : ℝ) + 1) by positivity)
        obtain ⟨y, ⟨hy, hdist⟩, hyr⟩ := mem_closure_iff_nhds.mp hx _
          (inter_mem (hv.mem_nhds hxv) hn)
        obtain ⟨a, ha, hm⟩ := hv' {y} isClosed_singleton (singleton_subset_iff.mpr ⟨hyr, hy⟩)
        exact ⟨a, ha, y, hm rfl, by rw [dist_comm]; exact hdist⟩
      choose a ha y hy hd using near
      obtain ⟨b, hb⟩ := bound_along_branch p a hp' ha
      apply hsub b
      rw [← (hclosed b).closure_eq]
      refine Metric.mem_closure_iff.mpr fun ε hε ↦ ?_
      obtain ⟨n, hn⟩ := exists_nat_one_div_lt hε
      exact ⟨y n, hmono (hb n) (hy n), (hd n).trans hn⟩
  rw [he]
  exact isClosed_closure.isGδ.inter (IsGδ.iInter fun _ ↦ IsGδ.iInter fun s ↦
    (good_open R C s).isClosed_compl.isGδ.union (next_open R C s).isGδ)

variable {X : Type} [TopologicalSpace X]

private theorem range_in_compact [CompactSpace M] (hr : HasResolution X)
    {f : X → M} (hf : Continuous f) : IsSigmaCompact (range f) := by
  obtain ⟨B, hB, hdom⟩ := hr
  let K := fun a ↦ {y : M | ∀ x, 1 ≤ dist (f x) y * B a x}
  have hc (a) : IsClosed (K a) := by
    unfold K
    rw [ofPred_forall]
    exact isClosed_iInter fun x ↦ isClosed_le continuous_const
      ((continuous_const.dist continuous_id).mul continuous_const)
  have hs (a) : K a ⊆ (range f)ᶜ := by
    rintro _ hy ⟨x, rfl⟩
    have := hy x
    norm_num at this
  have hm : Monotone K := by
    intro a b hab y hy x
    exact (hy x).trans (mul_le_mul_of_nonneg_left (by exact_mod_cast hB hab x) dist_nonneg)
  have hg : IsGδ (range f)ᶜ := by
    refine isGδ_of_cofinal _ K hc hs hm fun D hd hD ↦ ?_
    rcases D.eq_empty_or_nonempty with h | hn
    · exact ⟨0, by rw [h]; exact empty_subset _⟩
    have hp (x : X) : 0 < Metric.infDist (f x) D := by
      rw [← Metric.infDist_pos_iff_notMem_closure hn, hd.closure_eq]
      exact fun h ↦ hD h (mem_range_self _)
    have hcont : Continuous (fun x ↦ 1 / Metric.infDist (f x) D) :=
      continuous_const.div ((Metric.continuous_infDist_pt D).comp hf) fun x ↦ (hp x).ne'
    obtain ⟨a, ha⟩ := hdom _ hcont
    refine ⟨a, fun y hy x ↦ ?_⟩
    rw [mul_comm]
    exact ((div_le_iff₀ (hp x)).mp (ha x)).trans
      (mul_le_mul_of_nonneg_left (Metric.infDist_le_dist_of_mem hy) (by positivity))
  obtain ⟨U, hU, he⟩ := hg.eq_iInter_nat
  refine ⟨fun n ↦ (U n)ᶜ, fun n ↦ (hU n).isClosed_compl.isCompact, ?_⟩
  rw [← compl_iInter, ← he, compl_compl]

/-- Every continuous image in a second-countable metrizable space is σ-compact. -/
public theorem sigma_image {Y : Type} [TopologicalSpace Y] [MetrizableSpace Y]
    [SecondCountableTopology Y] (hr : HasResolution X) {f : X → Y} (hf : Continuous f) :
    IsSigmaCompact (range f) := by
  let := metrizableSpaceMetric Y
  obtain ⟨e, he⟩ := Metric.PiNatEmbed.exists_embedding_to_hilbert_cube (X := Y)
  let := metrizableSpaceMetric (ℕ → unitInterval)
  rw [he.isSigmaCompact_iff, ← range_comp]
  exact range_in_compact hr (he.continuous.comp hf)

end TopologyByExample.OpenProblems.AnalyticHost
