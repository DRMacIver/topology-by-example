/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.HoustonAndNadlerContinua
import TopologyByExample.OpenProblems.Resolved.SlopeFan
import Mathlib.Tactic

/-!
# Extracting arcs from connected subsets of the harmonic fan

In the harmonic fan every connected set of diameter greater than `ε` which misses the vertex is
a segment containing an arc of diameter greater than `ε`. Among pairwise disjoint sets at most
one contains the vertex. So the harmonic fan, which is not locally connected, satisfies the
hypothesis of Problem 71 of the Houston Problem Book (E. D. Tymchatyn).

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Topology Filter

namespace TopologyByExample.OpenProblems.Resolved.HarmonicFanArcs

open SlopeFan

private abbrev X : Type := Fan harmonic

private theorem slope_mem {p : X} (hp : 0 < p.val.1) : p.val.2 / p.val.1 ∈ harmonic := by
  obtain ⟨-, -, s, hs, h⟩ := p.property
  rwa [h, mul_div_cancel_left₀ _ hp.ne']

private theorem const {C : Set X} (hC : IsPreconnected C) (hpos : ∀ p ∈ C, 0 < p.val.1) {p q : X}
    (hp : p ∈ C) (hq : q ∈ C) : p.val.2 / p.val.1 = q.val.2 / q.val.1 := by
  refine slope_const countable_harmonic (hC.image _ continuous_subtypeVal.continuousOn) ?_
    (mem_image_of_mem _ hp) (mem_image_of_mem _ hq)
  rintro _ ⟨r, hr, rfl⟩
  exact ⟨hpos r hr, slope_mem (hpos r hr)⟩

private theorem eq_of_fst {p q : X} (h : p.val.1 = q.val.1)
    (h' : p.val.2 / p.val.1 = q.val.2 / q.val.1) (hp : 0 < p.val.1) : p = q := by
  refine Subtype.ext (Prod.ext h ?_)
  rw [← h, div_left_inj₀ hp.ne'] at h'
  exact h'

/-- Two points of a connected set missing the vertex are joined by an arc in the set. -/
private theorem exists_arc {C : Set X} (hC : IsConnected C) (hpos : ∀ p ∈ C, 0 < p.val.1)
    {p q : X} (hp : p ∈ C) (hq : q ∈ C) (hlt : p.val.1 < q.val.1) :
    ∃ A ⊆ C, Nonempty (A ≃ₜ unitInterval) ∧ p ∈ A ∧ q ∈ A := by
  have hpr : IsPreconnected ((fun r : X ↦ r.val.1) '' C) :=
    hC.isPreconnected.image _ (by fun_prop)
  have hsub := hpr.Icc_subset (mem_image_of_mem _ hp) (mem_image_of_mem _ hq)
  have hr (t : unitInterval) : p.val.1 + t.val * (q.val.1 - p.val.1) ∈ Icc p.val.1 q.val.1 := by
    have h0 := t.property.1
    have h1 := t.property.2
    constructor <;> nlinarith
  have ex (t : unitInterval) : ∃ c ∈ C, c.val.1 = p.val.1 + t.val * (q.val.1 - p.val.1) :=
    hsub (hr t)
  choose c hc hc1 using ex
  have hc2 (t) : (c t).val.2 = (c t).val.1 * (p.val.2 / p.val.1) := by
    rw [const hC.isPreconnected hpos hp (hc t), mul_div_cancel₀ _ (hpos _ (hc t)).ne']
  have hcont : Continuous c := by
    refine Continuous.subtype_mk (f := fun t ↦ (c t).val) (Continuous.prodMk ?_ ?_) _
    · simp only [hc1]; fun_prop
    · simp only [hc2, hc1]; fun_prop
  have hinj : Function.Injective c := by
    intro s t h
    have h1 := hc1 s
    rw [h, hc1 t] at h1
    have : t.val * (q.val.1 - p.val.1) = s.val * (q.val.1 - p.val.1) := by linarith
    exact (Subtype.ext (mul_right_cancel₀ (sub_pos.2 hlt).ne' this)).symm
  have hemb := (hcont.isClosedEmbedding hinj).isEmbedding
  refine ⟨range c, range_subset_iff.2 hc, ⟨hemb.toHomeomorph.symm⟩, ⟨0, ?_⟩, ⟨1, ?_⟩⟩
  · exact eq_of_fst (by rw [hc1]; simp) (const hC.isPreconnected hpos (hc 0) hp) (hpos _ (hc 0))
  · exact eq_of_fst (by rw [hc1]; simp) (const hC.isPreconnected hpos (hc 1) hq) (hpos _ (hc 1))

private theorem not_locallyConnected : ¬ LocallyConnectedSpace X := by
  intro hlc
  let a (s : ℝ) (hs : s ∈ harmonic) : X := ⟨(1, s), zero_le_one, le_rfl, s, hs, by simp⟩
  let x : X := a 0 (mem_insert _ _)
  let U : Set X := {p | 0 < p.val.1}
  have hU : IsOpen U := isOpen_lt continuous_const (by fun_prop)
  have hx : x ∈ U := one_pos (α := ℝ)
  have hopen := hU.connectedComponentIn (x := x)
  let y (n : ℕ) : X := a (1 / ((n : ℝ) + 1)) (Or.inr ⟨n, rfl⟩)
  have hy : Tendsto y atTop (𝓝 x) := by
    rw [tendsto_subtype_rng]
    exact tendsto_const_nhds.prodMk_nhds tendsto_one_div_add_atTop_nhds_zero_nat
  obtain ⟨n, hn⟩ := (hy.eventually (hopen.mem_nhds (mem_connectedComponentIn hx))).exists
  have h := const isPreconnected_connectedComponentIn
    (fun p hp ↦ connectedComponentIn_subset _ _ hp) hn (mem_connectedComponentIn hx)
  simp only [y, x, a, div_one] at h
  have : 0 < 1 / ((n : ℝ) + 1) := by positivity
  exact this.ne' h

/-- The harmonic fan satisfies the hypothesis on extraction of arcs, but is not locally
connected. -/
public theorem op4675 :
    ¬ HoustonAndNadlerContinua.TymchatynMutuallySeparatedArcExtractionLocallyConnected := by
  intro H
  refine not_locallyConnected
    (H X (isMetricContinuum_fan isCompact_harmonic ⟨0, mem_insert _ _⟩) ?_)
  intro ε C hε hC hsep _
  have hcomp : CompactSpace X := isCompact_iff_compactSpace.1 (isCompact_fanSet isCompact_harmonic)
  have disj (m n : ℕ) (h : m ≠ n) : Disjoint (C m) (C n) :=
    (hsep m n h).1.mono_left subset_closure
  obtain ⟨N, hN⟩ : ∃ N, ∀ n, N ≤ n → ∀ p ∈ C n, 0 < p.val.1 := by
    by_cases h : ∃ n, ∃ p ∈ C n, p.val.1 = 0
    · obtain ⟨n₀, v, hv, hv0⟩ := h
      refine ⟨n₀ + 1, fun n hn p hp ↦ lt_of_le_of_ne p.property.1 fun h0 ↦ ?_⟩
      have hpv : p = v := by
        obtain ⟨-, -, s, -, h1⟩ := p.property
        obtain ⟨-, -, s', -, h2⟩ := v.property
        refine Subtype.ext (Prod.ext (h0.symm.trans hv0.symm) ?_)
        rw [h1, h2, ← h0, hv0, zero_mul, zero_mul]
      exact Set.disjoint_left.1 (disj n n₀ (by omega)) hp (hpv ▸ hv)
    · push Not at h
      exact ⟨0, fun n _ p hp ↦ lt_of_le_of_ne p.property.1 (h n p hp).symm⟩
  have ex (i : ℕ) : ∃ A ⊆ C (N + i), Nonempty (A ≃ₜ unitInterval) ∧ ε < Metric.diam A := by
    have hpos := hN (N + i) (by omega)
    obtain ⟨hc, hd⟩ := hC (N + i)
    obtain ⟨p, hp, q, hq, hpq⟩ : ∃ p ∈ C (N + i), ∃ q ∈ C (N + i), ε < dist p q := by
      by_contra! h
      exact hd.not_ge (Metric.diam_le_of_forall_dist_le_of_nonempty hc.nonempty h)
    wlog hlt : p.val.1 < q.val.1 generalizing p q
    · refine this q hq p hp (by rwa [dist_comm]) (lt_of_le_of_ne (not_lt.1 hlt) fun h ↦ ?_)
      have := eq_of_fst h (const hc.isPreconnected hpos hq hp) (hpos q hq)
      rw [this, dist_self] at hpq
      exact hε.not_gt hpq
    obtain ⟨A, hA, hh, hpA, hqA⟩ := exists_arc hc hpos hp hq hlt
    exact ⟨A, hA, hh, hpq.trans_le
      (Metric.dist_le_diam_of_mem
      (isCompact_univ.isBounded.subset (subset_univ _)) hpA hqA)⟩
  choose A hA hh hd using ex
  exact ⟨fun i ↦ N + i, A, fun i j h ↦ by simpa using h,
    fun i j h ↦ (disj _ _ (by omega)).mono (hA i) (hA j), fun i ↦ ⟨hA i, hh i, hd i⟩⟩

end TopologyByExample.OpenProblems.Resolved.HarmonicFanArcs
