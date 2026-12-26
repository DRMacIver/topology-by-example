/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.NowhereMonotone
public import TopologyByExample.OpenProblems.Resolved.TieStage
import TopologyByExample.OpenProblems.Resolved.ContinuumTools
import Mathlib.Tactic

/-!
# The limit of arcs with ties

The stages of `TieStage` over a nowhere monotone function `φ` have a compact limit `M`, with
a time function `f`. The preimages of intervals under `f` are connected, and a proper closed
subset of `M` does not have this property if `f` maps it onto the unit interval.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Topology Filter

namespace TopologyByExample.OpenProblems.Resolved.TieLimit

open NowhereMonotone TieStage

/-- There is no approximate section of `φ` over `[p, q]` with connected level sets and error at
most `η`. -/
private def NoSec (φ : ℝ → ℝ) (p q η : ℝ) : Prop :=
  ∀ (D : Set Seq) (f ρ : Seq → ℝ), ContinuousOn ρ (D ∩ f ⁻¹' Icc p q) →
    (∀ d ∈ D ∩ f ⁻¹' Icc p q, ρ d ∈ Icc (0 : ℝ) 1 ∧ |φ (ρ d) - f d| ≤ η) →
    (∀ c e, p ≤ c → c ≤ e → e ≤ q → IsPreconnected (D ∩ f ⁻¹' Icc c e)) →
    (∀ t ∈ Icc p q, ∃ d ∈ D, f d = t) → False

/-- A sequence of stages whose cells shrink fast enough. -/
private structure Stages (φ : ℝ → ℝ) where
  N : ℕ → ℕ
  G : ℕ → ℕ → Set Seq
  stage : ∀ n, Stage φ n (N n) (G n)
  step : ∀ n, Step φ n (N n) (G n) (N (n + 1)) (G (n + 1))
  big : ∀ n, 33 * N n ≤ N (n + 1)
  noSec : ∀ n, ∀ i < N n, NoSec φ ((i : ℝ) / N n + 1 / (4 * N n)) (i / N n + 3 / (4 * N n))
    (9 / N (n + 1))

private theorem exists_factor {φ : ℝ → ℝ} (hφ : Continuous φ) (hd : Dips φ) {N : ℕ} (hN : 0 < N) :
    ∃ k : ℕ, 33 ≤ k ∧ ∀ i < N, NoSec φ ((i : ℝ) / N + 1 / (4 * N)) (i / N + 3 / (4 * N))
      (9 / (k * N : ℕ)) := by
  have hN' : (0 : ℝ) < N := by exact_mod_cast hN
  have h (i : ℕ) : ∃ k : ℕ, ∀ k' ≥ k, NoSec φ ((i : ℝ) / N + 1 / (4 * N)) (i / N + 3 / (4 * N))
      (9 / (k' * N : ℕ)) := by
    obtain ⟨η, hη, H⟩ := exists_no_section hφ hd (p := (i : ℝ) / N + 1 / (4 * N))
      (q := (i : ℝ) / N + 3 / (4 * N)) (by gcongr; norm_num)
    obtain ⟨m, hm⟩ := exists_nat_gt (9 / η)
    refine ⟨m, fun k' hk' D f ρ h1 h2 h3 h4 ↦ H D f ρ h1 (fun d hd ↦ ⟨(h2 d hd).1,
      (h2 d hd).2.trans ?_⟩) h3 h4⟩
    have hk : (m : ℝ) ≤ (k' * N : ℕ) := by
      exact_mod_cast hk'.trans (Nat.le_mul_of_pos_right _ hN)
    have h5 : 9 / η < (k' * N : ℕ) := hm.trans_le hk
    have h6 : (0 : ℝ) < (k' * N : ℕ) := (by positivity : (0 : ℝ) < 9 / η).trans h5
    rw [div_lt_iff₀ hη] at h5
    rw [div_le_iff₀ h6]; linarith
  choose k hk using h
  refine ⟨33 + ∑ i ∈ Finset.range N, k i, by omega, fun i hi ↦ hk i _ ?_⟩
  exact (Finset.single_le_sum (f := k) (fun _ _ ↦ Nat.zero_le _)
    (Finset.mem_range.2 hi)).trans (Nat.le_add_left _ _)

private theorem exists_stages {φ : ℝ → ℝ} (hφ : Continuous φ) (hd : Dips φ)
    (h01 : φ '' Icc 0 1 = Icc 0 1) : Nonempty (Stages φ) := by
  let S (n : ℕ) := {s : ℕ × (ℕ → Set Seq) // Stage φ n s.1 s.2}
  have hnext (n : ℕ) (s : S n) : ∃ t : S (n + 1), Step φ n s.val.1 s.val.2 t.val.1 t.val.2 ∧
      33 * s.val.1 ≤ t.val.1 ∧ ∀ i < s.val.1, NoSec φ ((i : ℝ) / s.val.1 + 1 / (4 * s.val.1))
        (i / s.val.1 + 3 / (4 * s.val.1)) (9 / t.val.1) := by
    obtain ⟨⟨N, G⟩, hs⟩ := s
    obtain ⟨k, hk, hks⟩ := exists_factor hφ hd hs.pos
    obtain ⟨G', h1, h2⟩ := exists_step hφ h01 hs (k := k) (by omega)
    exact ⟨⟨(k * N, G'), h1⟩, h2, Nat.mul_le_mul_right N hk, hks⟩
  choose next h1 h2 h3 using hnext
  let s (n : ℕ) : S n := Nat.rec
    ⟨(1, _), stage_zero hφ fun q hq ↦ h01 ▸ mem_image_of_mem φ hq⟩ (fun n s ↦ next n s) n
  exact ⟨⟨fun n ↦ (s n).val.1, fun n ↦ (s n).val.2, fun n ↦ (s n).property,
    fun n ↦ h1 n (s n), fun n ↦ h2 n (s n), fun n ↦ h3 n (s n)⟩⟩

namespace Stages

variable {φ : ℝ → ℝ} (S : Stages φ)

/-- The points of the stage `n`. -/
private def C (n : ℕ) : Set Seq := carrier (S.N n) (S.G n)

/-- The limit space. -/
private def M : Set Seq := {x | ∀ n, tr n x ∈ S.C n}

private theorem N_pos (n : ℕ) : (0 : ℝ) < S.N n := by exact_mod_cast (S.stage n).pos

private theorem N_ge (n : ℕ) : n + 1 ≤ S.N n := by
  induction n with
  | zero => exact (S.stage 0).pos
  | succ n ih => have := S.big n; omega

private theorem N_mono : Monotone S.N := monotone_nat_of_le_succ fun n ↦ by
  have := S.big n; omega

private theorem inv_le (n : ℕ) : 1 / (S.N (n + 1) : ℝ) ≤ 1 / 33 * (1 / S.N n) := by
  have h : (33 : ℝ) * S.N n ≤ S.N (n + 1) := by exact_mod_cast S.big n
  have h0 := S.N_pos n
  exact (one_div_le_one_div_of_le (by positivity) h).trans (by field_simp; rfl)

private theorem tendsto_inv : Tendsto (fun n ↦ 1 / (S.N n : ℝ)) atTop (𝓝 0) := by
  refine squeeze_zero (fun n ↦ by positivity) (fun n ↦ ?_)
    (tendsto_one_div_add_atTop_nhds_zero_nat (𝕜 := ℝ))
  exact one_div_le_one_div_of_le (by positivity) (by exact_mod_cast S.N_ge n)

private theorem isCompact_C (n : ℕ) : IsCompact (S.C n) := by
  have : S.C n = ⋃ i ∈ Finset.range (S.N n), S.G n i := by
    ext x; simp [C, carrier]
  rw [this]
  exact (Finset.range _).isCompact_biUnion fun i hi ↦
    ((S.stage n).good i (Finset.mem_range.1 hi)).isCompact

private theorem supp {n : ℕ} {x : Seq} (hx : x ∈ S.C n) : tr n x = x := by
  obtain ⟨i, hi, hx⟩ := mem_iUnion₂.1 hx
  exact (S.stage n).supp i hi x hx

private theorem arc_mem (h01 : φ '' Icc 0 1 = Icc 0 1) {q : ℝ} (hq : q ∈ Icc (0 : ℝ) 1) :
    arc φ q ∈ S.M := by
  intro n
  obtain ⟨i, hi, h⟩ := exists_cell (S.stage n).pos (h01 ▸ mem_image_of_mem φ hq)
  exact mem_iUnion₂.2 ⟨i, hi, (S.stage n).arc_mem q hq i hi h⟩

private theorem isClosed_M : IsClosed S.M := by
  have : S.M = ⋂ n, tr n ⁻¹' S.C n := by ext x; simp [M]
  rw [this]
  exact isClosed_iInter fun n ↦ (S.isCompact_C n).isClosed.preimage (continuous_tr n)

/-- A compact box which contains the limit space and all stages. -/
private def Box : Set Seq := Set.pi univ fun n ↦ insert 0 ((fun x : Seq ↦ x n) '' S.C n)

private theorem isCompact_Box : IsCompact S.Box :=
  isCompact_univ_pi fun n ↦ ((S.isCompact_C n).image (continuous_apply n)).insert 0

private theorem M_subset_Box : S.M ⊆ S.Box := fun x hx n _ ↦
  Or.inr ⟨tr n x, hx n, by change tr n x n = x n; unfold tr; rw [ite_eq_left le_rfl]⟩

private theorem isCompact_M : IsCompact S.M :=
  S.isCompact_Box.of_isClosed_subset S.isClosed_M S.M_subset_Box

/-- Earlier stages are truncations of later ones, with a small change of time. -/
private theorem tr_mem {m n : ℕ} (h : m ≤ n) {x : Seq} (hx : x ∈ S.C n) :
    tr m x ∈ S.C m ∧ |time m x - time n x| ≤ 8 / S.N m - 8 / S.N n := by
  induction h generalizing x with
  | refl => exact ⟨by rwa [S.supp hx], by simp⟩
  | @step n h ih =>
    obtain ⟨h1, h2⟩ := ih ((S.step n).map x hx)
    rw [tr_tr h] at h1
    rw [time_tr h, time_tr le_rfl] at h2
    refine ⟨h1, ?_⟩
    have h3 := abs_le.1 ((S.step n).time_near x hx)
    have h4 := abs_le.1 h2
    have h5 := S.inv_le n
    have h6 : 0 < 1 / (S.N n : ℝ) := one_div_pos.2 (S.N_pos n)
    have e1 : (8 : ℝ) / S.N n = 8 * (1 / S.N n) := by ring
    have e2 : (8 : ℝ) / S.N (n + 1) = 8 * (1 / S.N (n + 1)) := by ring
    have e3 : (4 : ℝ) / S.N n = 4 * (1 / S.N n) := by ring
    rw [e1] at h4; rw [e3] at h3; rw [e2, abs_le]
    constructor <;> linarith [h3.1, h3.2, h4.1, h4.2]

private theorem Box_of_C {n : ℕ} {x : Seq} (hx : x ∈ S.C n) : x ∈ S.Box := by
  intro m _
  by_cases h : m ≤ n
  · exact Or.inr ⟨tr m x, (S.tr_mem h hx).1, by
      change tr m x m = x m; unfold tr; rw [ite_eq_left le_rfl]⟩
  · left
    rw [← S.supp hx]; unfold tr; rw [ite_eq_right h]

/-- The time function on the limit space. -/
private theorem exists_time : ∃ f : Seq → ℝ, ∀ x ∈ S.M, ∀ n, |f x - time n x| ≤ 8 / S.N n := by
  have h (x : Seq) : ∃ t, x ∈ S.M → ∀ n, |t - time n x| ≤ 8 / S.N n := by
    by_cases hx : x ∈ S.M
    · have h8 (n : ℕ) : 0 < 8 / (S.N n : ℝ) := div_pos (by norm_num) (S.N_pos n)
      have key (m n : ℕ) : time m x - 8 / S.N m ≤ time n x + 8 / S.N n := by
        rcases le_total m n with h | h
        · have := abs_le.1 (S.tr_mem h (hx n)).2
          rw [time_tr h, time_tr le_rfl] at this
          linarith [this.2, h8 n]
        · have := abs_le.1 (S.tr_mem h (hx m)).2
          rw [time_tr h, time_tr le_rfl] at this
          linarith [this.1, h8 m]
      refine ⟨⨆ m, (time m x - 8 / S.N m), fun _ n ↦ abs_le.2 ⟨?_, ?_⟩⟩
      · have := le_ciSup (f := fun m ↦ time m x - 8 / S.N m)
          ⟨time 0 x + 8 / S.N 0, by rintro _ ⟨m, rfl⟩; exact key m 0⟩ n
        linarith
      · linarith [ciSup_le fun m ↦ key m n]
    · exact ⟨0, fun h ↦ absurd h hx⟩
  choose f hf using h
  exact ⟨f, hf⟩

variable {S} {f : Seq → ℝ}

private theorem continuousOn_time (hf : ∀ x ∈ S.M, ∀ n, |f x - time n x| ≤ 8 / S.N n) :
    ContinuousOn f S.M := by
  refine TendstoUniformlyOn.continuousOn (F := fun n ↦ time n) (p := atTop) ?_
    (Frequently.of_forall fun n ↦ (continuous_time n).continuousOn)
  rw [Metric.tendstoUniformlyOn_iff]
  intro ε hε
  have h0 : Tendsto (fun n ↦ 8 * (1 / (S.N n : ℝ))) atTop (𝓝 0) := by
    simpa using S.tendsto_inv.const_mul 8
  filter_upwards [h0.eventually (gt_mem_nhds hε)] with n hn x hx
  exact (hf x hx n).trans_lt (by rwa [mul_one_div] at hn)

/-- A number which is within `c / N n` of the limits `p`, `q` for all `n` lies between them. -/
private theorem mem_of_near {t p q c : ℝ} (h : ∀ n, p - c * (1 / S.N n) ≤ t ∧
    t ≤ q + c * (1 / S.N n)) : t ∈ Icc p q := by
  have h0 : Tendsto (fun n ↦ c * (1 / (S.N n : ℝ))) atTop (𝓝 0) := by
    simpa using S.tendsto_inv.const_mul c
  constructor
  · have := le_of_tendsto' (tendsto_const_nhds.sub h0) fun n ↦ (h n).1
    simpa using this
  · have := ge_of_tendsto' (tendsto_const_nhds.add h0) fun n ↦ (h n).2
    simpa using this

private theorem time_arc (h01 : φ '' Icc 0 1 = Icc 0 1)
    (hf : ∀ x ∈ S.M, ∀ n, |f x - time n x| ≤ 8 / S.N n) {q : ℝ} (hq : q ∈ Icc (0 : ℝ) 1) :
    f (arc φ q) = φ q := by
  have := mem_of_near (S := S) (t := f (arc φ q)) (p := φ q) (q := φ q) (c := 8) fun n ↦ by
    have h := abs_le.1 (hf _ (S.arc_mem h01 hq) n)
    change -(8 / _) ≤ f _ - φ q ∧ f _ - φ q ≤ _ at h
    rw [mul_one_div]; constructor <;> linarith [h.1, h.2]
  exact le_antisymm this.2 this.1

private theorem time_mem (hf : ∀ x ∈ S.M, ∀ n, |f x - time n x| ≤ 8 / S.N n) {x : Seq}
    (hx : x ∈ S.M) : f x ∈ Icc (0 : ℝ) 1 := by
  refine mem_of_near (S := S) (c := 12) fun n ↦ ?_
  obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.1 (hx n)
  have h1 := abs_le.1 (hf x hx n)
  have h2 := abs_le.1 ((S.stage n).time_near i hi _ hxi)
  rw [time_tr le_rfl] at h2
  have h3 : (i : ℝ) / S.N n ≤ 1 := (div_le_one (S.N_pos n)).2 (by exact_mod_cast hi.le)
  have h4 : 0 ≤ (i : ℝ) / S.N n := by positivity
  have h5 : 0 < 1 / (S.N n : ℝ) := one_div_pos.2 (S.N_pos n)
  have e1 : (8 : ℝ) / S.N n = 8 * (1 / S.N n) := by ring
  have e3 : (3 : ℝ) / S.N n = 3 * (1 / S.N n) := by ring
  rw [e1] at h1; rw [e3] at h2
  constructor <;> linarith [h1.1, h1.2, h2.1, h2.2]

/-- The preimages of intervals under the time function are connected. -/
private theorem isPreconnected_preimage (h01 : φ '' Icc 0 1 = Icc 0 1)
    (hf : ∀ x ∈ S.M, ∀ n, |f x - time n x| ≤ 8 / S.N n) (c e : ℝ) :
    IsPreconnected (S.M ∩ f ⁻¹' Icc c e) := by
  refine isPreconnected_of_forall_pair fun x hx y hy ↦ ?_
  -- the parts of the stages with nearly the right times
  let Q (n : ℕ) : Set ℕ := {i | i < S.N n ∧ c - 11 * (1 / S.N n) ≤ (i : ℝ) / S.N n ∧
    (i : ℝ) / S.N n ≤ e + 11 * (1 / S.N n)}
  let A (n : ℕ) : Set Seq := ⋃ i ∈ Q n, S.G n i
  have hQ (n : ℕ) : OrdConnected (Q n) := ⟨fun i hi j hj l hl ↦
    ⟨hl.2.trans_lt hj.1, hi.2.1.trans (by gcongr; exact hl.1),
      (show (l : ℝ) / S.N n ≤ j / S.N n by gcongr; exact hl.2).trans hj.2.2⟩⟩
  have hA (n : ℕ) : IsPreconnected (A n) := by
    refine IsPreconnected.biUnion_of_chain (hQ n)
      (fun i hi ↦ ((S.stage n).good i hi.1).isPathConnected.isConnected.isPreconnected)
      fun i hi hi' ↦ ?_
    have hi1 : i + 1 < S.N n := hi'.1
    have hpos := S.N_pos n
    obtain ⟨q, hq, hφq⟩ : ((i + 1 : ℕ) : ℝ) / S.N n ∈ φ '' Icc 0 1 := by
      rw [h01]; exact ⟨by positivity, (div_le_one hpos).2 (by exact_mod_cast hi1.le)⟩
    refine ⟨_, (S.stage n).arc_mem q hq i hi.1 ?_, (S.stage n).arc_mem q hq (i + 1) hi1 ?_⟩
    · rw [hφq]; push_cast; exact ⟨by gcongr; linarith, le_rfl⟩
    · rw [hφq]; push_cast; exact ⟨le_rfl, by gcongr; linarith⟩
  have hAC (n : ℕ) : A n ⊆ S.C n := fun z hz ↦ by
    obtain ⟨i, hi, hz⟩ := mem_iUnion₂.1 hz
    exact mem_iUnion₂.2 ⟨i, hi.1, hz⟩
  have hmem {x : Seq} (hx : x ∈ S.M ∩ f ⁻¹' Icc c e) (n : ℕ) : tr n x ∈ A n := by
    obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.1 (hx.1 n)
    refine mem_iUnion₂.2 ⟨i, ⟨hi, ?_⟩, hxi⟩
    have h1 := abs_le.1 (hf x hx.1 n)
    have h2 := abs_le.1 ((S.stage n).time_near i hi _ hxi)
    rw [time_tr le_rfl] at h2
    have h3 : c ≤ f x ∧ f x ≤ e := hx.2
    have e1 : (8 : ℝ) / S.N n = 8 * (1 / S.N n) := by ring
    have e3 : (3 : ℝ) / S.N n = 3 * (1 / S.N n) := by ring
    rw [e1] at h1; rw [e3] at h2
    constructor <;> linarith [h1.1, h1.2, h2.1, h2.2, h3.1, h3.2]
  have hlim (x : Seq) : Tendsto (fun n ↦ tr n x) atTop (𝓝 x) := by
    refine tendsto_pi_nhds.2 fun j ↦ tendsto_const_nhds.congr' ?_
    filter_upwards [eventually_ge_atTop j] with n hn
    unfold tr; rw [ite_eq_left hn]
  -- the limit in the box
  have : CompactSpace S.Box := isCompact_iff_compactSpace.1 S.isCompact_Box
  let U : Ultrafilter ℕ := hyperfilter ℕ
  have hU : (U : Filter ℕ) ≤ atTop := Nat.hyperfilter_le_atTop
  have hrange (n : ℕ) : A n ⊆ range (Subtype.val : S.Box → Seq) := by
    rw [Subtype.range_coe]; exact fun z hz ↦ S.Box_of_C (hAC n hz)
  have hlim' {x : Seq} (hx : x ∈ S.M ∩ f ⁻¹' Icc c e) :
      Tendsto (fun n ↦ (⟨tr n x, S.Box_of_C (hx.1 n)⟩ : S.Box)) U
        (𝓝 ⟨x, S.M_subset_Box hx.1⟩) :=
    tendsto_subtype_rng.2 ((hlim x).mono_left hU)
  obtain ⟨L, -, hLc, hLm, hLs⟩ := ContinuumTools.exists_limit U
    (fun n ↦ (Subtype.val ⁻¹' A n : Set S.Box)) (Eventually.of_forall fun n ↦ by
      rw [← IsInducing.subtypeVal.isPreconnected_image, image_preimage_eq_of_subset (hrange n)]
      exact hA n) (Eventually.of_forall fun n ↦ hmem hx n) (hlim' hx)
  refine ⟨Subtype.val '' L, ?_, ⟨_, hLm _ _ (Eventually.of_forall fun n ↦ hmem hx n) (hlim' hx),
    rfl⟩, ⟨_, hLm _ _ (Eventually.of_forall fun n ↦ hmem hy n) (hlim' hy), rfl⟩,
    hLc.isPreconnected.image _ continuous_subtypeVal.continuousOn⟩
  rintro _ ⟨z, hz, rfl⟩
  have hzM : z.val ∈ S.M := fun m ↦ by
    refine hLs (Subtype.val ⁻¹' (tr m ⁻¹' S.C m)) (((S.isCompact_C m).isClosed.preimage
      (continuous_tr m)).preimage continuous_subtypeVal) (hU ?_) hz
    filter_upwards [eventually_ge_atTop m] with n hn w hw
    exact (S.tr_mem hn (hAC n hw)).1
  refine ⟨hzM, mem_of_near (S := S) (c := 30) fun m ↦ ?_⟩
  have h1 : z ∈ Subtype.val ⁻¹' (time m ⁻¹' Icc (c - 22 * (1 / S.N m)) (e + 22 * (1 / S.N m))) := by
    refine hLs _ ((isClosed_Icc.preimage (continuous_time m)).preimage continuous_subtypeVal)
      (hU ?_) hz
    filter_upwards [eventually_ge_atTop m] with n hn w hw
    have h2 := abs_le.1 (S.tr_mem hn (hAC n hw)).2
    obtain ⟨i, hi, hwi⟩ := mem_iUnion₂.1 hw
    have h3 := abs_le.1 ((S.stage n).time_near i hi.1 _ hwi)
    have h4 : 1 / (S.N n : ℝ) ≤ 1 / S.N m :=
      one_div_le_one_div_of_le (S.N_pos m) (by exact_mod_cast S.N_mono hn)
    have e1 : (8 : ℝ) / S.N n = 8 * (1 / S.N n) := by ring
    have e2 : (8 : ℝ) / S.N m = 8 * (1 / S.N m) := by ring
    have e3 : (3 : ℝ) / S.N n = 3 * (1 / S.N n) := by ring
    rw [e1, e2] at h2; rw [e3] at h3
    have h5 : 0 < 1 / (S.N n : ℝ) := one_div_pos.2 (S.N_pos n)
    constructor <;> linarith [h2.1, h2.2, h3.1, h3.2, hi.2.1, hi.2.2]
  have h2 := abs_le.1 (hf _ hzM m)
  have e2 : (8 : ℝ) / S.N m = 8 * (1 / S.N m) := by ring
  rw [e2] at h2
  constructor <;> linarith [h1.1, h1.2, h2.1, h2.2]

/-- The time function is minimal: no proper closed subset has connected preimages of intervals. -/
private theorem minimal (hf : ∀ x ∈ S.M, ∀ n, |f x - time n x| ≤ 8 / S.N n)
    {D : Set Seq} (hD : IsClosed D) (hDM : D ⊆ S.M)
    (hcon : ∀ c e, 0 ≤ c → c ≤ e → e ≤ 1 → IsPreconnected (D ∩ f ⁻¹' Icc c e))
    (honto : ∀ t ∈ Icc (0 : ℝ) 1, ∃ d ∈ D, f d = t) : S.M ⊆ D := by
  intro x hx
  by_contra hxD
  obtain ⟨n, hn⟩ : ∃ n, ∀ y ∈ D, tr n y ≠ tr n x := by
    by_contra! h
    choose y hy hyx using h
    refine hxD (hD.mem_of_tendsto (b := atTop) (tendsto_pi_nhds.2 fun j ↦ ?_)
      (Eventually.of_forall hy))
    refine tendsto_const_nhds.congr' ?_
    filter_upwards [eventually_ge_atTop j] with n hn
    have := congrFun (hyx n) j
    unfold tr at this
    rw [ite_eq_left hn, ite_eq_left hn] at this
    exact this.symm
  obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.1 (hx n)
  obtain ⟨ρ, hρ, hρ'⟩ := (S.step n).retract i hi _ hxi
  have hpos := S.N_pos n
  have h8 : (8 : ℝ) / S.N (n + 1) < 1 / (4 * S.N n) := by
    have h1 := S.inv_le n
    have h2 : 0 < 1 / (S.N n : ℝ) := one_div_pos.2 hpos
    have e1 : (8 : ℝ) / S.N (n + 1) = 8 * (1 / S.N (n + 1)) := by ring
    have e2 : 1 / (4 * (S.N n : ℝ)) = 1 / 4 * (1 / S.N n) := by field_simp
    rw [e1, e2]; linarith
  have hq0 : 0 < 1 / (4 * (S.N n : ℝ)) := by positivity
  have e3 : 3 / (4 * (S.N n : ℝ)) = 3 * (1 / (4 * S.N n)) := by ring
  have e4 : ((i : ℝ) + 1) / S.N n = i / S.N n + 4 * (1 / (4 * S.N n)) := by field_simp
  have hY {d : Seq} (hd : d ∈ D ∩ f ⁻¹' Icc ((i : ℝ) / S.N n + 1 / (4 * S.N n))
      (i / S.N n + 3 / (4 * S.N n))) : tr (n + 1) d ∈ S.C (n + 1) ∧ tr n (tr (n + 1) d) ≠ tr n x ∧
        time (n + 1) (tr (n + 1) d) ∈ Ioo ((i : ℝ) / S.N n) ((i + 1) / S.N n) := by
    refine ⟨hDM hd.1 _, by rw [tr_tr (Nat.le_succ n)]; exact hn d hd.1, ?_⟩
    have h1 := abs_le.1 (hf d (hDM hd.1) (n + 1))
    have h2 : _ ≤ f d ∧ f d ≤ _ := hd.2
    rw [time_tr le_rfl, e4]; rw [e3] at h2
    constructor <;> linarith [h1.1, h1.2, h2.1, h2.2]
  have hi1 : ((i : ℝ) + 1) / S.N n ≤ 1 := (div_le_one hpos).2 (by exact_mod_cast hi)
  have hi0 : 0 ≤ (i : ℝ) / S.N n := by positivity
  rw [e4] at hi1
  refine S.noSec n i hi D f (ρ ∘ tr (n + 1)) ?_ (fun d hd ↦ ?_) (fun c e hc hce he ↦ ?_)
    fun t ht ↦ ?_
  · exact hρ.comp (continuous_tr _).continuousOn fun d hd ↦ hY hd
  · obtain ⟨h1, h2, h3⟩ := hY hd
    obtain ⟨h4, h5⟩ := hρ' _ h1 h2 h3
    refine ⟨h4, ?_⟩
    rw [time_tr le_rfl] at h5
    have h6 := abs_le.1 h5
    have h7 := abs_le.1 (hf d (hDM hd.1) (n + 1))
    have e5 : (9 : ℝ) / S.N (n + 1) = 8 / S.N (n + 1) + 1 / S.N (n + 1) := by ring
    change |φ (ρ (tr (n + 1) d)) - f d| ≤ _
    rw [e5, abs_le]
    constructor <;> linarith [h6.1, h6.2, h7.1, h7.2]
  · rw [e3] at he
    exact hcon c e (by linarith) hce (by linarith)
  · rw [e3] at ht
    exact honto t ⟨by linarith [ht.1], by linarith [ht.2]⟩

end Stages

/-- The limit of arcs with ties: a compact set with a time function whose preimages of intervals
are connected, and which is minimal with this property, while an arc in it has all times. -/
public theorem exists_limit_space : ∃ (φ : ℝ → ℝ) (M : Set Seq) (f : Seq → ℝ),
    Continuous φ ∧ Dips φ ∧ φ '' Icc 0 1 = Icc 0 1 ∧ IsCompact M ∧ ContinuousOn f M ∧
    MapsTo f M (Icc 0 1) ∧ (∀ q ∈ Icc (0 : ℝ) 1, arc φ q ∈ M ∧ f (arc φ q) = φ q) ∧
    (∀ c e, IsPreconnected (M ∩ f ⁻¹' Icc c e)) ∧
    ∀ D ⊆ M, IsClosed D → (∀ c e, 0 ≤ c → c ≤ e → e ≤ 1 → IsPreconnected (D ∩ f ⁻¹' Icc c e)) →
      (∀ t ∈ Icc (0 : ℝ) 1, ∃ d ∈ D, f d = t) → D = M := by
  obtain ⟨φ, hφ, hd, h01⟩ := exists_dips
  obtain ⟨S⟩ := exists_stages hφ hd h01
  obtain ⟨f, hf⟩ := S.exists_time
  exact ⟨φ, S.M, f, hφ, hd, h01, S.isCompact_M, Stages.continuousOn_time hf,
    fun x hx ↦ Stages.time_mem hf hx, fun q hq ↦ ⟨S.arc_mem h01 hq, Stages.time_arc h01 hf hq⟩,
    Stages.isPreconnected_preimage h01 hf, fun D hDM hD hcon honto ↦
      hDM.antisymm (Stages.minimal hf hD hDM hcon honto)⟩

end TopologyByExample.OpenProblems.Resolved.TieLimit
