/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.Conj5ClosedCoreMapIntervals
public import Mathlib.Topology.MetricSpace.Perfect
public import Mathlib.Analysis.Real.Cardinality
public import Mathlib.Topology.GDelta.MetrizableSpace
public import Mathlib.Topology.Separation.GDelta

/-!
# Compact uncountable real transversals avoiding a countable set

Cantor images in an open interval minus a countable set provide compact
uncountable blocks. Blocks on either side of a common endpoint give a closed
totally disconnected transversal with uncountable interval intersections.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.Conj5PerfectCore

/-- Every nonempty real interval contains a compact uncountable subset avoiding a
prescribed countable set. -/
theorem exists_compact_uncountable_in_Ioo_sdiff {a b : ℝ} (hab : a < b)
    {A : Set ℝ} (hA : A.Countable) :
    ∃ K : Set ℝ, IsCompact K ∧ ¬K.Countable ∧ K ⊆ Ioo a b \ A := by
  let T := Ioo a b \ A
  have hTg : IsGδ T := isOpen_Ioo.isGδ.inter hA.isGδ_compl
  let : PolishSpace T := hTg.polishSpace
  have hT : ¬T.Countable := by
    intro ht
    apply hab.not_ge (Cardinal.Real.Ioo_countable_iff.mp _)
    exact (ht.union hA).mono (by intro x hx; by_cases ha : x ∈ A <;> aesop)
  have hTu : ¬(univ : Set T).Countable := by
    intro hu
    apply hT
    simpa only [image_univ, Subtype.range_coe] using hu.image (Subtype.val : T → ℝ)
  obtain ⟨f, _, hf, hfi⟩ := isClosed_univ.exists_nat_bool_injection_of_not_countable hTu
  let g : (ℕ → Bool) → ℝ := Subtype.val ∘ f
  have hg : Continuous g := continuous_subtypeVal.comp hf
  have hgi : Function.Injective g := Subtype.val_injective.comp hfi
  refine ⟨range g, isCompact_range hg, ?_, ?_⟩
  · intro hc
    let : Uncountable (ℕ → Bool) := Cardinal.aleph0_lt_mk_iff.mp (by
      simpa using Cardinal.aleph0_lt_continuum)
    have hu : (univ : Set (ℕ → Bool)).Countable := by
      simpa only [preimage_range] using hc.preimage hgi
    exact not_countable_univ hu
  · rintro x ⟨z, rfl⟩
    exact (f z).property

/-- A union of closed sets shrinking to one point becomes closed when that point is added. -/
theorem isClosed_insert_iUnion_of_tendsto_bound {K : ℕ → Set ℝ} {c : ℝ} {r : ℕ → ℝ}
    (hK : ∀ n, IsClosed (K n)) (hr : Filter.Tendsto r Filter.atTop (𝓝 0))
    (hb : ∀ n x, x ∈ K n → dist x c ≤ r n) : IsClosed (insert c (⋃ n, K n)) := by
  rw [← isOpen_compl_iff, isOpen_iff_mem_nhds]
  intro x hx
  have hxc : x ≠ c := fun he ↦ hx (Or.inl he)
  have hd : 0 < dist x c := dist_pos.mpr hxc
  obtain ⟨N, hN⟩ := Filter.eventually_atTop.mp
    (hr.eventually (eventually_lt_nhds (half_pos hd)))
  let B : Set ℝ := ⋃ n ∈ Finset.range N, K n
  have hBc : IsClosed B := (Finset.finite_toSet _).isClosed_biUnion fun n _ ↦ hK n
  have hxB : x ∉ B := by
    intro hxB
    obtain ⟨n, _, hn⟩ := mem_iUnion₂.mp hxB
    exact hx (Or.inr (mem_iUnion.mpr ⟨n, hn⟩))
  apply Filter.mem_of_superset
    (Filter.inter_mem
      (Metric.isOpen_ball.mem_nhds (Metric.mem_ball_self (x := x) (half_pos hd)))
      (hBc.isOpen_compl.mem_nhds hxB))
  rintro z ⟨hzball, hzB⟩ (hzc | hzK)
  · have hh := Metric.mem_ball.mp hzball
    rw [hzc, dist_comm] at hh
    linarith
  · obtain ⟨n, hzn⟩ := mem_iUnion.mp hzK
    by_cases hn : n < N
    · exact hzB (mem_iUnion.mpr ⟨n, mem_iUnion.mpr ⟨Finset.mem_range.mpr hn, hzn⟩⟩)
    · have hlate := (hb n z hzn).trans_lt (hN n (Nat.le_of_not_gt hn))
      have hnear := Metric.mem_ball.mp hzball
      have htri := dist_triangle x z c
      rw [dist_comm z x] at hnear
      linarith

/-- A subset of the real line disjoint from a dense set is totally disconnected. -/
theorem totallyDisconnected_of_disjoint_dense {L A : Set ℝ} (hA : Dense A)
    (hd : Disjoint L A) : IsTotallyDisconnected L := by
  intro C hCL hCc x hx y hy
  have helper {a b : ℝ} (ha : a ∈ C) (hb : b ∈ C) (hab : a < b) : False := by
    obtain ⟨z, hzI, hzA⟩ := hA.inter_open_nonempty (Ioo a b) isOpen_Ioo (nonempty_Ioo.mpr hab)
    exact disjoint_left.mp hd (hCL (hCc.Icc_subset ha hb ⟨hzI.1.le, hzI.2.le⟩)) hzA
  exact le_antisymm (le_of_not_gt (helper hy hx)) (le_of_not_gt (helper hx hy))

/-- A compact totally disconnected set avoiding a prescribed countable set except at c,
and meeting every nontrivial interval accumulating at c uncountably. -/
theorem exists_compact_uncountable_transversal (c : ℝ) {A : Set ℝ} (hA : A.Countable) :
    ∃ L : Set ℝ, IsCompact L ∧ IsTotallyDisconnected L ∧ L ∩ A ⊆ {c} ∧
      ∀ s : Set ℝ, IsPreconnected s → s.Nontrivial → c ∈ closure s → ¬(s ∩ L).Countable := by
  classical
  let Q := range (Rat.cast : ℚ → ℝ)
  have hAQ : (A ∪ Q).Countable := hA.union (countable_range _)
  let r (n : ℕ) := 1 / ((n : ℝ) + 1)
  have hrpos (n : ℕ) : 0 < r n := by dsimp [r]; positivity
  have hrle (n : ℕ) : r n ≤ 1 := by
    dsimp [r]
    exact (div_le_one (by positivity)).mpr (by have := Nat.cast_nonneg (α := ℝ) n; linarith)
  have hrdec (n : ℕ) : r (n + 1) < r n := by
    apply one_div_lt_one_div_of_lt (by positivity)
    push_cast
    linarith
  have hr : Filter.Tendsto r Filter.atTop (𝓝 0) := tendsto_one_div_add_atTop_nhds_zero_nat
  choose P hPc hPu hPs using fun n ↦
    exists_compact_uncountable_in_Ioo_sdiff (add_lt_add_left (hrdec n) c) hAQ
  choose M hMc hMu hMs using fun n ↦
    exists_compact_uncountable_in_Ioo_sdiff (sub_lt_sub_left (hrdec n) c) hAQ
  let K (n : ℕ) := P n ∪ M n
  let L := insert c (⋃ n, K n)
  have hKc (n : ℕ) : IsCompact (K n) := (hPc n).union (hMc n)
  have hKb (n : ℕ) (z : ℝ) (hz : z ∈ K n) : dist z c ≤ r n := by
    rw [Real.dist_eq, abs_le]
    rcases hz with hz | hz
    · obtain ⟨hlo, hhi⟩ := (hPs n hz).1
      have hpos0 := hrpos n
      have hpos := hrpos (n + 1)
      constructor <;> linarith
    · obtain ⟨hlo, hhi⟩ := (hMs n hz).1
      have hpos0 := hrpos n
      have hpos := hrpos (n + 1)
      constructor <;> linarith
  have hLc : IsClosed L := isClosed_insert_iUnion_of_tendsto_bound
    (fun n ↦ (hKc n).isClosed) hr hKb
  have hLb : L ⊆ Icc (c - 1) (c + 1) := by
    rintro z (rfl | hz)
    · constructor <;> linarith
    · obtain ⟨n, hn⟩ := mem_iUnion.mp hz
      have hb := (hKb n z hn).trans (hrle n)
      rw [Real.dist_eq, abs_le] at hb
      constructor <;> linarith
  have hLAQ : L ∩ (A ∪ Q) ⊆ {c} := by
    rintro z ⟨rfl | hz, hza⟩
    · rfl
    · obtain ⟨n, hn | hn⟩ := mem_iUnion.mp hz
      · exact False.elim ((hPs n hn).2 hza)
      · exact False.elim ((hMs n hn).2 hza)
  have htd : IsTotallyDisconnected L := by
    apply totallyDisconnected_of_disjoint_dense
      (Rat.denseRange_cast.inter_of_isOpen_right (dense_compl_singleton c)
        isClosed_singleton.isOpen_compl)
    exact disjoint_left.mpr fun z hz ⟨hzq, hzc⟩ ↦ hzc (hLAQ ⟨hz, Or.inr hzq⟩)
  refine ⟨L, isCompact_Icc.of_isClosed_subset hLc hLb, htd,
    fun z hz ↦ hLAQ ⟨hz.1, Or.inl hz.2⟩, ?_⟩
  intro s hsc hsn hcl hcount
  obtain ⟨x, hx, hxc⟩ := hsn.exists_ne c
  rcases lt_or_gt_of_ne hxc with hxc | hcx
  · obtain ⟨n, hn⟩ := (hr.eventually (eventually_lt_nhds (sub_pos.mpr hxc))).exists
    apply hMu n
    apply hcount.mono
    intro z hz
    obtain ⟨hlo, hhi⟩ := (hMs n hz).1
    have hpos := hrpos (n + 1)
    have hzc : z < c := by linarith
    have hxz : x < z := by linarith
    obtain ⟨y, hy, hys⟩ := mem_closure_iff.mp hcl (Ioi z) isOpen_Ioi hzc
    exact ⟨hsc.Icc_subset hx hys ⟨hxz.le, hy.le⟩,
      Or.inr (mem_iUnion.mpr ⟨n, Or.inr hz⟩)⟩
  · obtain ⟨n, hn⟩ := (hr.eventually (eventually_lt_nhds (sub_pos.mpr hcx))).exists
    apply hPu n
    apply hcount.mono
    intro z hz
    obtain ⟨hlo, hhi⟩ := (hPs n hz).1
    have hpos := hrpos (n + 1)
    have hcz : c < z := by linarith
    have hzx : z < x := by linarith
    obtain ⟨y, hy, hys⟩ := mem_closure_iff.mp hcl (Iio z) isOpen_Iio hcz
    exact ⟨hsc.Icc_subset hys hx ⟨hy.le, hzx.le⟩,
      Or.inr (mem_iUnion.mpr ⟨n, Or.inl hz⟩)⟩

end TopologyByExample.Conj5PerfectCore
