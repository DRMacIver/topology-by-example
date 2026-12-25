/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Topology.PartitionOfUnity
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.OpenProblems.Definitions
import Mathlib.Analysis.Convex.PartitionOfUnity
import Mathlib.Analysis.Normed.Module.Convex
import Mathlib.Analysis.SpecificLimits.Basic
import TopologyByExample.OpenProblems.Resolved.CwnRefine

/-!
# Approximate and exact selections

Tools for continuous selections of lower semicontinuous maps from a normal space `X` to the
nonempty closed convex subsets of a Banach space: gluing of `ε`-approximate selections, approximate
selections from a cover that is point-finite on a closed set, and E. Michael's construction of an
exact selection from approximate ones.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Filter Topology Metric
open scoped Pointwise

namespace TopologyByExample.OpenProblems.Resolved.NearSelection

variable {X E : Type} [NormedAddCommGroup E]

/-- The point `v` has distance less than `ε` from some point of `Φ x`. -/
@[expose] public def Near (Φ : X → Set E) (ε : ℝ) (v : E) (x : X) : Prop :=
  ∃ z ∈ Φ x, ‖v - z‖ < ε

public theorem Near.mono {Φ : X → Set E} {ε δ : ℝ} (h : ε ≤ δ) {v : E} {x : X}
    (hv : Near Φ ε v x) : Near Φ δ v x :=
  hv.imp fun _ hz ↦ ⟨hz.1, hz.2.trans_le h⟩

variable [NormedSpace ℝ E]

public theorem convex_near {Φ : X → Set E} {x : X} (hc : Convex ℝ (Φ x)) (ε : ℝ) :
    Convex ℝ {v | Near Φ ε v x} := by
  have : {v | Near Φ ε v x} = Φ x + ball 0 ε := by
    ext v
    refine ⟨fun ⟨z, hz, hv⟩ ↦ ⟨z, hz, v - z, by simpa using hv, add_sub_cancel _ _⟩, ?_⟩
    rintro ⟨z, hz, w, hw, rfl⟩
    exact ⟨z, hz, by simpa using hw⟩
  rw [this]
  exact hc.add (convex_ball 0 ε)

variable [TopologicalSpace X]

/-- Lower semicontinuous maps with nonempty closed convex values. -/
@[expose] public def Good (Φ : X → Set E) : Prop :=
  (∀ V : Set E, IsOpen V → IsOpen {x | (Φ x ∩ V).Nonempty}) ∧
    ∀ x, (Φ x).Nonempty ∧ IsClosed (Φ x) ∧ Convex ℝ (Φ x)

public theorem Good.isOpen_near {Φ : X → Set E} (hΦ : Good Φ) {s : X → E} (hs : Continuous s)
    (ε : ℝ) : IsOpen {x | Near Φ ε (s x) x} := by
  refine isOpen_iff_mem_nhds.mpr fun x ⟨z, hz, hv⟩ ↦ ?_
  let δ := (ε - ‖s x - z‖) / 2
  have hδ : 0 < δ := by simp only [δ]; linarith
  filter_upwards [(hΦ.1 (ball z δ) isOpen_ball).mem_nhds ⟨z, hz, mem_ball_self hδ⟩,
    hs.continuousAt.eventually (ball_mem_nhds (s x) hδ)] with y ⟨w, hw, hwz⟩ hy
  refine ⟨w, hw, ?_⟩
  have h1 : ‖s y - w‖ ≤ ‖s y - s x‖ + ‖s x - z‖ + ‖z - w‖ := by
    calc ‖s y - w‖ = ‖(s y - s x) + (s x - z) + (z - w)‖ := by congr 1; abel
      _ ≤ _ := norm_add₃_le
  have h2 : ‖s y - s x‖ < δ := by simpa [dist_eq_norm] using hy
  have h3 : ‖z - w‖ < δ := by rw [← dist_eq_norm, dist_comm]; exact hwz
  simp only [δ] at h2 h3
  linarith

/-- Two approximate selections that are good on complementary parts of a closed set can be
glued. -/
public theorem Good.glue [NormalSpace X] {Φ : X → Set E} (hΦ : Good Φ) {R : Set X}
    (hR : IsClosed R) {ε : ℝ} {s t : X → E} (hs : Continuous s) (ht : Continuous t)
    (hst : ∀ x ∈ R, ¬ Near Φ ε (s x) x → Near Φ ε (t x) x) :
    ∃ u : X → E, Continuous u ∧ ∀ x ∈ R, Near Φ ε (u x) x := by
  obtain ⟨l, hl0, hl1, hl⟩ := exists_continuous_zero_one_of_isClosed
    (hR.sdiff (hΦ.isOpen_near ht ε)) (hR.sdiff (hΦ.isOpen_near hs ε))
    (disjoint_left.mpr fun x hx hx' ↦ hx.2 (hst x hx.1 hx'.2))
  refine ⟨fun x ↦ (1 - l x) • s x + l x • t x, by fun_prop, fun x hx ↦ ?_⟩
  by_cases h1 : Near Φ ε (s x) x
  · by_cases h2 : Near Φ ε (t x) x
    · exact convex_near (hΦ.2 x).2.2 ε h1 h2 (by linarith [(hl x).2]) (hl x).1 (by ring)
    · have : l x = 0 := hl0 ⟨hx, h2⟩
      simpa [this] using h1
  · have : l x = 1 := hl1 ⟨hx, h1⟩
    simpa [this] using hst x hx h1

/-- Approximate selections from a cover by open sets that is point-finite on a closed set. -/
public theorem Good.of_pointFinite (h : IsCollectionwiseNormal X) {Φ : X → Set E} (hΦ : Good Φ)
    {A : Set X} (hA : IsClosed A) {ι : Type} {O : ι → Set X} (hO : ∀ i, IsOpen (O i))
    (hc : A ⊆ ⋃ i, O i) (hf : ∀ x ∈ A, {i | x ∈ O i}.Finite) {ε : ℝ} (v : ι → E)
    (hv : ∀ x ∈ A, ∀ i, x ∈ O i → Near Φ ε (v i) x) :
    ∃ t : X → E, Continuous t ∧ ∀ x ∈ A, Near Φ ε (t x) x := by
  have := CwnRefine.normalSpace h
  obtain ⟨J, W, g, hW, hWO, hWf, hAW⟩ := CwnRefine.exists_refinement h hA hO hc hf
  obtain ⟨f, hfW⟩ := PartitionOfUnity.exists_isSubordinate_of_locallyFinite hA W hW hWf hAW
  refine ⟨fun x ↦ ∑ᶠ j, f j x • v (g j),
    f.continuous_finsum_smul fun j x _ ↦ continuousAt_const, fun x hx ↦ ?_⟩
  exact f.finsum_smul_mem_convex hx (g := fun j _ ↦ v (g j)) (t := {v | Near Φ ε v x})
    (fun j hj ↦ hv x hx _ (hWO j (hfW j (subset_tsupport _ hj)))) (convex_near (hΦ.2 x).2.2 ε)

/-- Approximate selections from a countable cover of a countably paracompact space. -/
public theorem Good.of_countable [NormalSpace X] [CountablyParacompactSpace X] {Φ : X → Set E}
    (hΦ : Good Φ) {ι : Type} [Countable ι] {U : ι → Set X} (hU : ∀ i, IsOpen (U i))
    (hc : ⋃ i, U i = univ) {ε : ℝ} (hs : ∀ i, ∀ H ⊆ U i, IsClosed H →
      ∃ t : X → E, Continuous t ∧ ∀ x ∈ H, Near Φ ε (t x) x) :
    ∃ t : X → E, Continuous t ∧ ∀ x, Near Φ ε (t x) x := by
  obtain ⟨V, hV, hVc, hVf, hVU⟩ := CountablyParacompactSpace.locallyFinite_refinement (range U)
    (countable_range U) (forall_mem_range.mpr hU) hc
  obtain ⟨f, hf⟩ := PartitionOfUnity.exists_isSubordinate_of_locallyFinite isClosed_univ
    (fun v : V ↦ v.val) (fun v ↦ hV v v.property) hVf (by rw [← sUnion_eq_iUnion, hVc])
  have hex (v : V) : ∃ t : X → E, Continuous t ∧ ∀ x ∈ tsupport (f v), Near Φ ε (t x) x := by
    obtain ⟨_, ⟨i, rfl⟩, hi⟩ := hVU v v.property
    exact hs i _ ((hf v).trans hi) (isClosed_tsupport _)
  choose t ht htn using hex
  refine ⟨fun x ↦ ∑ᶠ v, f v x • t v x, f.continuous_finsum_smul fun v x _ ↦ (ht v).continuousAt,
    fun x ↦ ?_⟩
  exact f.finsum_smul_mem_convex (mem_univ x) (t := {v | Near Φ ε v x})
    (fun v hv ↦ htn v x (subset_tsupport _ hv)) (convex_near (hΦ.2 x).2.2 ε)

/-- The points of `Φ x` close to `f x`. -/
@[expose] public def trim (Φ : X → Set E) (f : X → E) (r : ℝ) (x : X) : Set E :=
  closure (Φ x ∩ ball (f x) r)

public theorem Good.trim {Φ : X → Set E} (hΦ : Good Φ) {f : X → E} (hf : Continuous f) {r : ℝ}
    (hn : ∀ x, Near Φ r (f x) x) : Good (trim Φ f r) := by
  refine ⟨fun V hV ↦ isOpen_iff_mem_nhds.mpr fun x hx ↦ ?_, fun x ↦ ⟨?_, isClosed_closure,
    ((hΦ.2 x).2.2.inter (convex_ball _ _)).closure⟩⟩
  · obtain ⟨z, hz, hzV⟩ := hx
    obtain ⟨w, hwV, hwΦ, hwf⟩ := mem_closure_iff.mp hz V hV hzV
    obtain ⟨δ, hδ, hδV⟩ := Metric.isOpen_iff.mp hV w hwV
    let η := min δ ((r - dist w (f x)) / 2)
    have hη : 0 < η := lt_min hδ (by have := mem_ball.mp hwf; linarith)
    filter_upwards [(hΦ.1 (ball w η) isOpen_ball).mem_nhds ⟨w, hwΦ, mem_ball_self hη⟩,
      hf.continuousAt.eventually (ball_mem_nhds (f x) hη)] with y ⟨u, hu, huw⟩ hy
    refine ⟨u, subset_closure ⟨hu, ?_⟩, hδV (ball_subset_ball (min_le_left _ _) huw)⟩
    have h1 := dist_triangle4 u w (f x) (f y)
    have h2 : dist (f x) (f y) < η := by rw [dist_comm]; exact hy
    have h3 : dist u w < η := huw
    have h4 : η ≤ (r - dist w (f x)) / 2 := min_le_right _ _
    exact mem_ball.mpr (by linarith)
  · obtain ⟨z, hz, hzr⟩ := hn x
    exact ⟨z, subset_closure ⟨hz, by rwa [mem_ball, dist_comm, dist_eq_norm]⟩⟩

/-- E. Michael's construction of a selection from approximate selections, for a class `P` of maps
that is closed under `trim`. -/
public theorem exists_selection [CompleteSpace E] (P : (X → Set E) → Prop)
    (hP : ∀ Φ, P Φ → Good Φ)
    (ha : ∀ Φ, P Φ → ∀ ε > 0, ∃ f : X → E, Continuous f ∧ ∀ x, Near Φ ε (f x) x)
    (ht : ∀ Φ f r, P Φ → Continuous f → (∀ x, Near Φ r (f x) x) → P (trim Φ f r))
    {Φ : X → Set E} (hΦ : P Φ) : ∃ f : X → E, Continuous f ∧ ∀ x, f x ∈ Φ x := by
  have hpos (n : ℕ) : (0 : ℝ) < (1 / 2) ^ n := by positivity
  let T (n : ℕ) := {p : (X → Set E) × (X → E) // P p.1 ∧ Continuous p.2 ∧
    (∀ x, Near p.1 ((1 / 2) ^ n) (p.2 x) x)}
  have hstep (n : ℕ) (p : T n) : ∃ q : T (n + 1), q.val.1 = trim p.val.1 p.val.2 ((1 / 2) ^ n) := by
    have h1 := ht _ _ _ p.property.1 p.property.2.1 p.property.2.2
    obtain ⟨f, hf, hfn⟩ := ha _ h1 _ (hpos (n + 1))
    exact ⟨⟨(_, f), h1, hf, hfn⟩, rfl⟩
  choose q hq using hstep
  obtain ⟨f₀, hf₀, hfn₀⟩ := ha Φ hΦ _ (hpos 0)
  let S (n : ℕ) : T n := Nat.rec ⟨(Φ, f₀), hΦ, hf₀, hfn₀⟩ q n
  let Ψ (n : ℕ) : X → Set E := (S n).val.1
  let f (n : ℕ) : X → E := (S n).val.2
  have hΨ (n : ℕ) : Ψ (n + 1) = trim (Ψ n) (f n) ((1 / 2) ^ n) := hq n (S n)
  have hf (n : ℕ) : Continuous (f n) := (S n).property.2.1
  have hn (n : ℕ) (x) : Near (Ψ n) ((1 / 2) ^ n) (f n x) x := (S n).property.2.2 x
  have hsub (n : ℕ) (x) : Ψ n x ⊆ Φ x := by
    induction n with
    | zero => exact subset_rfl
    | succ n ih =>
      rw [hΨ]
      exact (closure_minimal inter_subset_left ((hP _ (S n).property.1).2 x).2.1).trans ih
  have hdist (x) (n : ℕ) : dist (f n x) (f (n + 1) x) ≤ 2 * (1 / 2) ^ n := by
    obtain ⟨z, hz, hzn⟩ := hn (n + 1) x
    rw [hΨ] at hz
    have h1 : dist z (f n x) ≤ (1 / 2) ^ n :=
      closure_ball_subset_closedBall (closure_mono inter_subset_right hz)
    have h2 := dist_triangle_right (f n x) (f (n + 1) x) z
    rw [dist_comm] at h1
    rw [dist_eq_norm (f (n + 1) x)] at h2
    rw [pow_succ] at hzn
    linarith [hpos n]
  have hr : (1 / 2 : ℝ) < 1 := by norm_num
  choose g hg using fun x ↦ cauchySeq_tendsto_of_complete
    (cauchySeq_of_le_geometric (1 / 2) 2 hr (hdist x))
  have hgd (x) (n : ℕ) : dist (f n x) (g x) ≤ 4 * (1 / 2) ^ n := by
    have := dist_le_of_le_geometric_of_tendsto (1 / 2) 2 hr (hdist x) (hg x) n
    norm_num at this ⊢
    linarith
  have hlim : Tendsto (fun n : ℕ ↦ (4 : ℝ) * (1 / 2) ^ n) atTop (𝓝 0) := by
    simpa using (tendsto_pow_atTop_nhds_zero_of_lt_one (by norm_num) hr).const_mul (4 : ℝ)
  have hu : TendstoUniformly f g atTop := Metric.tendstoUniformly_iff.mpr fun ε hε ↦ by
    filter_upwards [hlim.eventually (gt_mem_nhds hε)] with n hn x
    rw [dist_comm]
    exact (hgd x n).trans_lt hn
  refine ⟨g, hu.continuous (.of_forall hf), fun x ↦ ?_⟩
  refine ((hP _ hΦ).2 x).2.1.closure_subset (Metric.mem_closure_iff.mpr fun ε hε ↦ ?_)
  obtain ⟨n, hnε⟩ := (hlim.eventually (gt_mem_nhds (half_pos hε))).exists
  obtain ⟨z, hz, hzn⟩ := hn n x
  refine ⟨z, hsub n x hz, ?_⟩
  have h1 := dist_triangle_left (g x) z (f n x)
  rw [dist_eq_norm (f n x) z] at h1
  linarith [hgd x n, hpos n]

end TopologyByExample.OpenProblems.Resolved.NearSelection
