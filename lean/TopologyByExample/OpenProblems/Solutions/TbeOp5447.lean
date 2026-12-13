/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Polish
public import TopologyByExample.OpenProblems.Solutions.Sweep30F2Toolkit

/-!
# TBE-OP-5447: non-compact, locally compact, linearly orderable, not LC, not TPD Polish space

We prove
`FrontierMined.PolishSpacesRowMUA5x096NotLocallyConnectedAndNotTotallyPathDisconnectedAnHC6CAD6`
using the closed subset `S = {0} ∪ {1 / (n + 1) | n : ℕ} ∪ [2, ∞)` of `ℝ`. As a closed subset of
`ℝ`, `S` is locally compact and Polish; it is unbounded (non-compact), contains `[2, 3]` (not
totally path-disconnected), fails local connectedness at `0` (every neighborhood of `0` contains
isolated points `1 / (n + 1)`), and its subspace topology coincides with the order topology
inherited from `ℝ`.
A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5447

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.PolishSpaces
open TopologyByExample.OpenProblems.Solutions.Sweep30F2Toolkit
open Set Filter

/-- The subset `{0} ∪ {1 / (n + 1) | n : ℕ} ∪ [2, ∞)` of `ℝ`. -/
noncomputable def seqRaySet : Set ℝ :=
  {0} ∪ range (fun n : ℕ ↦ (1 : ℝ) / (n + 1 : ℝ)) ∪ Ici (2 : ℝ)

/-- Subspace `seqRaySet` of `ℝ`. -/
abbrev SeqRay : Type := seqRaySet

private theorem seqRaySet_nonneg {x : ℝ} (hx : x ∈ seqRaySet) : 0 ≤ x := by
  rcases hx with (rfl | ⟨n, rfl⟩) | hx
  · exact le_rfl
  · positivity
  · linarith [mem_Ici.1 hx]

private theorem seqRaySet_not_Ioo_one_two {x : ℝ} (hx : x ∈ seqRaySet) : ¬(1 < x ∧ x < 2) := by
  rintro ⟨h1, h2⟩
  rcases hx with (rfl | ⟨n, rfl⟩) | hx
  · linarith
  · have : (1 : ℝ) / (n + 1 : ℝ) ≤ 1 := by
      rw [div_le_one (by positivity)]; linarith
    linarith
  · linarith [mem_Ici.1 hx]

private theorem isClosed_seqRaySet : IsClosed seqRaySet := by
  have hconv : IsClosed ({0} ∪ range (fun n : ℕ ↦ (1 : ℝ) / (n + 1 : ℝ))) := by
    rw [← isSeqClosed_iff_isClosed]
    intro u x hu hx
    by_cases h0 : x = 0
    · exact Or.inl h0
    · right
      have hpos : 0 < |x| := abs_pos.2 h0
      have hev : ∀ᶠ k in atTop, dist (u k) x < |x| / 2 :=
        hx.eventually (Metric.ball_mem_nhds x (half_pos hpos))
      have hgt : ∀ k, dist (u k) x < |x| / 2 → u k ≠ 0 := fun k hk h0k ↦ by
        rw [h0k, Real.dist_eq, zero_sub, abs_neg] at hk
        linarith
      obtain ⟨N, hN⟩ := eventually_atTop.1 hev
      have hbd : ∀ k ≥ N, ∃ n : ℕ, u k = 1 / (n + 1 : ℝ) ∧ (n + 1 : ℝ) ≤ 2 / |x| := by
        intro k hk
        have hne := hgt k (hN k hk)
        rcases hu k with hzero | ⟨n, hn⟩
        · exact (hne hzero).elim
        · refine ⟨n, hn.symm, ?_⟩
          have hdist := hN k hk
          rw [← hn, Real.dist_eq] at hdist
          have hlb : |x| / 2 < (1 : ℝ) / (n + 1 : ℝ) := by
            have h1 : |x| - |(1 : ℝ) / (n + 1 : ℝ)| ≤ |(1 : ℝ) / (n + 1 : ℝ) - x| := by
              have := abs_sub_abs_le_abs_sub x ((1 : ℝ) / (n + 1 : ℝ))
              rwa [abs_sub_comm] at this
            have h2 : 0 ≤ (1 : ℝ) / (n + 1 : ℝ) := by positivity
            rw [abs_of_nonneg h2] at h1
            linarith
          have hn_pos : (0 : ℝ) < (n + 1 : ℝ) := by positivity
          have : (n + 1 : ℝ) * (|x| / 2) < 1 := by
            have hmul := (lt_div_iff₀ hn_pos).1 hlb
            linarith
          rw [le_div_iff₀ hpos]
          linarith
      let M : ℕ := Nat.ceil (2 / |x|)
      have hfin : (range (fun i : Fin (M + 1) ↦ (1 : ℝ) / (i.val + 1 : ℝ))).Finite :=
        finite_range _
      have hcl : IsClosed (range (fun i : Fin (M + 1) ↦ (1 : ℝ) / (i.val + 1 : ℝ))) :=
        hfin.isClosed
      have hmem : x ∈ range (fun i : Fin (M + 1) ↦ (1 : ℝ) / (i.val + 1 : ℝ)) := by
        refine hcl.mem_of_tendsto hx (eventually_atTop.2 ⟨N, fun k hk ↦ ?_⟩)
        obtain ⟨n, hnk, hnbd⟩ := hbd k hk
        have hnM : n < M + 1 := by
          have hle : (n : ℝ) ≤ M := by
            have : (n : ℝ) ≤ 2 / |x| := by linarith
            exact this.trans (Nat.le_ceil _)
          have : n ≤ M := by exact_mod_cast hle
          omega
        exact ⟨⟨n, hnM⟩, hnk.symm⟩
      rcases hmem with ⟨i, hi⟩
      exact ⟨i.val, hi⟩
  exact hconv.union isClosed_Ici

private theorem seqRay_not_compact : ¬CompactSpace SeqRay := fun _ ↦ by
  have hc : IsCompact seqRaySet := isCompact_iff_compactSpace.2 inferInstance
  obtain ⟨C, hC⟩ := hc.isBounded.subset_closedBall (0 : ℝ)
  have hmem : max 2 (|C| + 1) ∈ seqRaySet := Or.inr (le_max_left _ _)
  have hb := hC hmem
  rw [Metric.mem_closedBall, Real.dist_eq, sub_zero,
    abs_of_pos (lt_of_lt_of_le (by norm_num) (le_max_left 2 _))] at hb
  linarith [le_max_right 2 (|C| + 1), le_abs_self C]

private theorem seqRay_not_totallyPathDisconnected : ¬TotallyPathDisconnectedSpace SeqRay := by
  intro h
  let a : SeqRay := ⟨2, Or.inr le_rfl⟩
  let b : SeqRay := ⟨3, Or.inr (by norm_num)⟩
  let γ : Path a b :=
    { toFun := fun t ↦ ⟨2 + (t : ℝ), Or.inr (mem_Ici.2 (by linarith [t.property.1]))⟩
      continuous_toFun := (continuous_const.add continuous_subtypeVal).subtype_mk _
      source' := by ext; simp [a]
      target' := by ext; norm_num [b] }
  have hab : a = b := h.eq_of_joined a b ⟨γ⟩
  have := congrArg Subtype.val hab
  norm_num [a, b] at this

private theorem seqRay_rec_singleton_eq_Ioo (n : ℕ) :
    ∃ a b : SeqRay, Ioo a b = {⟨(1 : ℝ) / (n + 1 : ℝ), Or.inl (Or.inr ⟨n, rfl⟩)⟩} := by
  cases n with
  | zero =>
    refine ⟨⟨(1 : ℝ) / 2, Or.inl (Or.inr ⟨1, by norm_num⟩)⟩, ⟨2, Or.inr le_rfl⟩, ?_⟩
    ext y
    simp only [mem_Ioo, mem_singleton_iff, Subtype.ext_iff]
    constructor
    · rintro ⟨h1, h2⟩
      have h1' : (1 : ℝ) / 2 < y.val := h1
      have h2' : y.val < 2 := h2
      rcases y.property with (hy | ⟨m, hm⟩) | hy
      · rw [hy] at h1'; norm_num at h1'
      · rw [← hm] at h1' ⊢
        have hm0 : m = 0 := by
          by_contra hm0
          have hm1 : (2 : ℝ) ≤ (m + 1 : ℝ) := by
            exact_mod_cast Nat.succ_le_succ (Nat.pos_of_ne_zero hm0)
          have : (1 : ℝ) / (m + 1 : ℝ) ≤ 1 / 2 :=
            one_div_le_one_div_of_le (by norm_num) hm1
          linarith
        simp [hm0]
      · linarith [mem_Ici.1 hy]
    · intro hy
      constructor
      · change (1 : ℝ) / 2 < y.val; rw [hy]; norm_num
      · change y.val < 2; rw [hy]; norm_num
  | succ k =>
    refine ⟨⟨(1 : ℝ) / (k + 3 : ℝ), Or.inl (Or.inr ⟨k + 2, by push_cast; ring⟩)⟩,
      ⟨(1 : ℝ) / (k + 1 : ℝ), Or.inl (Or.inr ⟨k, rfl⟩)⟩, ?_⟩
    ext y
    simp only [mem_Ioo, mem_singleton_iff, Subtype.ext_iff]
    constructor
    · rintro ⟨h1, h2⟩
      have h1' : (1 : ℝ) / (k + 3 : ℝ) < y.val := h1
      have h2' : y.val < (1 : ℝ) / (k + 1 : ℝ) := h2
      rcases y.property with (hy | ⟨m, hm⟩) | hy
      · rw [mem_singleton_iff] at hy
        have hpos : (0 : ℝ) < (1 : ℝ) / (k + 3 : ℝ) := by positivity
        linarith
      · rw [← hm] at h1' h2' ⊢
        have hlt1 : (m + 1 : ℝ) < (k + 3 : ℝ) :=
          (one_div_lt_one_div (by positivity) (by positivity)).1 h1'
        have hlt2 : (k + 1 : ℝ) < (m + 1 : ℝ) :=
          (one_div_lt_one_div (by positivity) (by positivity)).1 h2'
        have h1n : m + 1 < k + 3 := by exact_mod_cast hlt1
        have h2n : k + 1 < m + 1 := by exact_mod_cast hlt2
        have hm_eq : m = k + 1 := by omega
        simp [hm_eq]
      · have : (1 : ℝ) / (k + 1 : ℝ) ≤ 1 := by
          rw [div_le_one (by positivity)]; linarith
        linarith [mem_Ici.1 hy]
    · intro hy
      constructor
      · change (1 : ℝ) / (k + 3 : ℝ) < y.val
        rw [hy]; push_cast
        exact one_div_lt_one_div_of_lt (by positivity) (by linarith)
      · change y.val < (1 : ℝ) / (k + 1 : ℝ)
        rw [hy]; push_cast
        exact one_div_lt_one_div_of_lt (by positivity) (by linarith)

private theorem seqRay_not_locallyConnected : ¬LocallyConnectedSpace SeqRay := by
  intro hlc
  let z0 : SeqRay := ⟨0, Or.inl (Or.inl rfl)⟩
  obtain ⟨U, ⟨hUo, hz0U, hUc⟩, _⟩ :=
    (hlc.open_connected_basis z0).mem_iff.1 Filter.univ_mem
  obtain ⟨r, hr, hball⟩ := Metric.isOpen_iff.1 hUo z0 hz0U
  obtain ⟨n, hn⟩ := exists_nat_one_div_lt hr
  let p : SeqRay := ⟨(1 : ℝ) / (n + 1 : ℝ), Or.inl (Or.inr ⟨n, rfl⟩)⟩
  have hpU : p ∈ U := by
    apply hball
    rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq, sub_zero, abs_of_pos (by positivity)]
    exact hn
  obtain ⟨a, b, hab⟩ := seqRay_rec_singleton_eq_Ioo n
  have hp_open : IsOpen ({p} : Set SeqRay) := by
    rw [← hab]
    have hEq : Ioo a b = Subtype.val ⁻¹' Ioo a.val b.val := rfl
    rw [hEq]
    exact isOpen_Ioo.preimage continuous_subtypeVal
  have hcl : IsClopen ({p} : Set SeqRay) := ⟨isClosed_singleton, hp_open⟩
  have hne : (U ∩ {p}).Nonempty := ⟨p, hpU, rfl⟩
  have hne' : (U ∩ {p}ᶜ).Nonempty := ⟨z0, hz0U, fun h ↦ by
    have := congrArg Subtype.val h
    have hpos : (0 : ℝ) < (1 : ℝ) / (n + 1 : ℝ) := by positivity
    linarith⟩
  obtain ⟨x, _, hx1, hx2⟩ := hUc.isPreconnected {p} {p}ᶜ hcl.isOpen hcl.isClosed.isOpen_compl
    (fun x _ ↦ by by_cases h : x ∈ ({p} : Set SeqRay) <;> simp) hne hne'
  exact hx2 hx1

private theorem seqRay_orderTopology : @OrderTopology SeqRay _ inferInstance := by
  constructor
  have hle : (inferInstance : TopologicalSpace SeqRay) ≤ Preorder.topology SeqRay := by
    refine le_generateFrom ?_
    rintro s ⟨a, rfl | rfl⟩
    · exact (isOpen_Ioi (a := a.val)).preimage continuous_subtypeVal
    · exact (isOpen_Iio (a := a.val)).preimage continuous_subtypeVal
  have hge : Preorder.topology SeqRay ≤ (inferInstance : TopologicalSpace SeqRay) := by
    intro U hUo
    rw [@isOpen_iff_forall_mem_open SeqRay (Preorder.topology SeqRay)]
    intro x hxU
    obtain ⟨r, hr, hball⟩ := Metric.isOpen_iff.1 hUo x hxU
    have hsub_ball : ∀ y : SeqRay, |y.val - x.val| < r → y ∈ U := fun y hy ↦
      hball (by simpa [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq] using hy)
    have hisOpen_Iio : ∀ a : SeqRay, @IsOpen SeqRay (Preorder.topology SeqRay) (Iio a) := fun a ↦
      TopologicalSpace.isOpen_generateFrom_of_mem ⟨a, Or.inr rfl⟩
    have hisOpen_Ioi : ∀ a : SeqRay, @IsOpen SeqRay (Preorder.topology SeqRay) (Ioi a) := fun a ↦
      TopologicalSpace.isOpen_generateFrom_of_mem ⟨a, Or.inl rfl⟩
    have hisOpen_Ioo : ∀ a b : SeqRay, @IsOpen SeqRay (Preorder.topology SeqRay) (Ioo a b) :=
      fun a b ↦ @IsOpen.inter SeqRay (Preorder.topology SeqRay) _ _ (hisOpen_Ioi a) (hisOpen_Iio b)
    rcases x.property with (hx0 | ⟨n, hn⟩) | hx2
    · obtain ⟨n, hn⟩ := exists_nat_one_div_lt hr
      let b : SeqRay := ⟨(1 : ℝ) / (n + 1 : ℝ), Or.inl (Or.inr ⟨n, rfl⟩)⟩
      refine ⟨Iio b, fun y hy ↦ hsub_ball y ?_, hisOpen_Iio b, ?_⟩
      · have hy0 : 0 ≤ y.val := seqRaySet_nonneg y.property
        have hyb : y.val < (1 : ℝ) / (n + 1 : ℝ) := hy
        rw [hx0, sub_zero, abs_of_nonneg hy0]
        exact hyb.trans hn
      · change x.val < b.val
        rw [hx0]; positivity
    · obtain ⟨a, b, hab⟩ := seqRay_rec_singleton_eq_Ioo n
      have hx_eq : x = ⟨(1 : ℝ) / (n + 1 : ℝ), Or.inl (Or.inr ⟨n, rfl⟩)⟩ := Subtype.ext hn.symm
      refine ⟨Ioo a b, ?_, hisOpen_Ioo a b, by rw [hab, hx_eq]; rfl⟩
      rw [hab, ← hx_eq]; exact singleton_subset_iff.2 hxU
    · rcases eq_or_lt_of_le (mem_Ici.1 hx2) with hx_eq2 | hx_gt2
      · let a : SeqRay := ⟨1, Or.inl (Or.inr ⟨0, by norm_num⟩)⟩
        let b : SeqRay := ⟨2 + r, Or.inr (mem_Ici.2 (by linarith))⟩
        refine ⟨Ioo a b, fun y ⟨hya, hyb⟩ ↦ hsub_ball y ?_, hisOpen_Ioo a b,
          ⟨by change (1 : ℝ) < x.val; linarith, by change x.val < 2 + r; linarith⟩⟩
        have hy2 : 2 ≤ y.val := by
          by_contra hlt
          push Not at hlt
          exact seqRaySet_not_Ioo_one_two y.property ⟨hya, hlt⟩
        have hyb' : y.val < 2 + r := hyb
        rw [← hx_eq2, abs_lt]
        constructor <;> linarith
      · let δ : ℝ := min r (x.val - 2)
        have hδ : 0 < δ := lt_min hr (by linarith)
        let a : SeqRay :=
          ⟨x.val - δ / 2, Or.inr (mem_Ici.2 (by linarith [min_le_right r (x.val - 2)]))⟩
        let b : SeqRay := ⟨x.val + δ / 2, Or.inr (mem_Ici.2 (by linarith))⟩
        refine ⟨Ioo a b, fun y ⟨hya, hyb⟩ ↦ hsub_ball y ?_, hisOpen_Ioo a b,
          ⟨by change x.val - δ / 2 < x.val; linarith,
           by change x.val < x.val + δ / 2; linarith⟩⟩
        have hya' : x.val - δ / 2 < y.val := hya
        have hyb' : y.val < x.val + δ / 2 := hyb
        rw [abs_lt]
        constructor <;> linarith [min_le_left r (x.val - 2)]
  exact le_antisymm hle hge

/-- TBE-OP-5447: `SeqRay = {0} ∪ {1 / (n + 1) | n : ℕ} ∪ [2, ∞)` is a non-compact, locally
compact, linearly orderable, not locally connected, not totally path-disconnected Polish space. -/
theorem proved :
  FrontierMined.PolishSpacesRowMUA5x096NotLocallyConnectedAndNotTotallyPathDisconnectedAnHC6CAD6 :=
  by
  have _ : TopologicalSpace.IsCompletelyMetrizableSpace SeqRay :=
    isClosed_seqRaySet.isCompletelyMetrizableSpace
  have _ : LocallyCompactSpace SeqRay :=
    locallyCompact_of_isClosedEmbedding isClosed_seqRaySet.isClosedEmbedding_subtypeVal
  exact ⟨SeqRay, inferInstance, seqRay_not_compact, inferInstance,
    ⟨inferInstance, seqRay_orderTopology⟩, inferInstance, seqRay_not_locallyConnected,
    inferInstance, seqRay_not_totallyPathDisconnected⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5447
