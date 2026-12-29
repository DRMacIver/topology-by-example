/-
Copyright (c) 2026 Lucas Alves de Almeida, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Alves de Almeida, David R. MacIver
-/
module

public import Mathlib.Tactic.IntervalCases
public import TopologyByExample.Theorems.Consolidated.DoubleMidset
import Mathlib.Tactic.TypeStar

/-!
# Consolidated module `TopologyByExample.Theorems.Consolidated.DoubleMidsetPart02`

Consolidated from 9 open-problem solution module(s).

This file was consolidated by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
The sign stability arguments were refactored by Codex (OpenAI's AI model) working
under the direction of David R. MacIver.
-/

-- Source: DoubleMidset/Branch.lean
section _Consolidated_001

/-!
# Branch points under the upper bound (Section 4, Theorem C)

Convention 4.1: `X` is a dendrite with `|M(a, b)| ≤ 2` for all distinct `a, b`.

* **Lemma 4.2** (`exists_arm`, `lemma_4_2`): arms at a point.
* `three_le_of_arms`: two arms with a sign change and a third connected set give three zeros.
* `core_move`: if `f_{a,b}(c) = 0` for a branch point `c` and `a` can be moved along a path so that
  `d(c, ·)` moves off the level `d(c, b)` in either direction, then some midset has three points.
* **Lemma 4.3** (`lemma_4_3`, radial monotonicity), **Lemma 4.4** (`lemma_4_4`, order at most
  four), **Theorem 4.5** (`theorem_4_5`, few branch points), **Corollary 4.6** (`cor_4_6`).

## Provenance

Adapted from Lucas Alves de Almeida, *The Double Midset Conjecture for Metric Continua*
(preprint, Zenodo doi:10.5281/zenodo.24447758, Palomar `PALOMAR-2026-11-22-000025` v1),
repository https://github.com/LucasAlves8Sp/Double-midset-conjecture-for-metric-continua,
commit `b675cf4ad3986e7ae48e7bebefa9d78e93b98d39`,
file `lean/DoubleMidset/Branch.lean`, released under the Apache License 2.0.
Changes: ported from Lean `v4.35.0-rc2` and Mathlib `v4.35.0-rc2` to this repository's pinned Lean
and Mathlib; namespace `DoubleMidset` moved to `TopologyByExample.DoubleMidset`; `push_neg`
updated to `push Not`; deprecated Mathlib names updated; numeric subtype projections replaced by
`.val`/`.property`; goal-changing `show` replaced by `change`; unused section variables omitted
via `omit ... in`; unused bound names prefixed with `_`; long lines wrapped to 100 columns; no
statement of the paper changed.

Per the upstream `AI_DISCLOSURE.md`, the upstream Lean code was written by Claude Opus 5.5 at the
request of Lucas Alves de Almeida (the mathematical proof and paper were developed with extensive
assistance from Claude Opus 5.5, ChatGPT Astra 6.2, and ChatGPT Sol 6.1). This port was made by
Antigravity (Google's AI model) working under the direction of David R. MacIver, following Lucas
Wiman's (`lucaswiman`) identification of the formalization; the upstream author has not reviewed
this port.
-/

@[expose] public section

open Set Topology Function Metric Filter

namespace TopologyByExample.DoubleMidset

universe u

theorem exists_two_same : ∀ σ : Fin 3 → Bool, ∃ i j, i ≠ j ∧ σ i = σ j := by decide

theorem exists_three_same :
    ∀ σ : Fin 5 → Bool, ∃ i j k, i ≠ j ∧ i ≠ k ∧ j ≠ k ∧ σ i = σ j ∧ σ i = σ k := by decide

variable {X : Type u} [MetricSpace X] [CompactSpace X] [ConnectedSpace X]
  [LocallyConnectedSpace X] (hD : ∀ C : Set X, ¬ IsSimpleClosedCurve C)

omit [MetricSpace X] [CompactSpace X] [ConnectedSpace X] [LocallyConnectedSpace X] in
theorem sign_cases {u v : ℝ} (h : u * v < 0) : (u < 0 ∧ 0 < v) ∨ (0 < u ∧ v < 0) := by
  rcases mul_neg_iff.1 h with ⟨h1, h2⟩ | ⟨h1, h2⟩
  · right; exact ⟨h1, h2⟩
  · left; exact ⟨h1, h2⟩

section Arms

include hD

omit [CompactSpace X] [ConnectedSpace X] [LocallyConnectedSpace X] hD in
/-- An arc minus its first end is `g '' (0, 1]`. -/
theorem seg_diff_left_eq {c p : X} {g : ℝ → X} (hg : IsArcParam g) (hgim : g '' Icc 0 1 = seg c p)
    (hg0 : g 0 = c) : seg c p \ {c} = g '' Ioc 0 1 := by
  rw [← hgim]; ext y; constructor
  · rintro ⟨⟨t, ht, rfl⟩, hy⟩
    exact ⟨t, ⟨lt_of_le_of_ne ht.1 (fun e => hy (by rw [← e, hg0]; rfl)), ht.2⟩, rfl⟩
  · rintro ⟨t, ht, rfl⟩
    exact ⟨⟨t, Ioc_subset_Icc_self ht, rfl⟩, fun e => ht.1.ne'
      (hg.2 (Ioc_subset_Icc_self ht) ⟨le_rfl, zero_le_one⟩ (e.trans hg0.symm))⟩

/-- **An arm.** For `y ≠ c`, a closed set `K ∌ c`, `δ > 0` and a continuous `f` with finitely many
zeros other than `c`, there is a short arc `[c, p]` with `p` in the component of `X \ {c}`
containing `y`, disjoint from `K`, inside `B(c, δ)`, on which `f` has a constant strict sign
off `c`. -/
theorem exists_arm {c y : X} (hyc : y ≠ c) {K : Set X} (hK : IsClosed K) (hcK : c ∉ K) {δ : ℝ}
    (hδ : 0 < δ) {f : X → ℝ} (hf : Continuous f) (hfin : (f ⁻¹' {0} \ {c}).Finite) :
    ∃ p, p ≠ c ∧ connectedComponentIn {c}ᶜ p = connectedComponentIn {c}ᶜ y ∧
      seg c p ⊆ ball c δ ∧ Disjoint (seg c p) K ∧
      seg c p \ {c} ⊆ connectedComponentIn {c}ᶜ y ∧
      ((∀ z ∈ seg c p \ {c}, 0 < f z) ∨ (∀ z ∈ seg c p \ {c}, f z < 0)) := by
  obtain ⟨g, hg, hgim, hg0, hg1⟩ := (seg_isArcBetween hyc.symm).exists_param
  set N := ball c δ ∩ Kᶜ ∩ (f ⁻¹' {0} \ {c})ᶜ
  have hNo : IsOpen N := (isOpen_ball.inter hK.isOpen_compl).inter hfin.isClosed.isOpen_compl
  have hcN : c ∈ N := ⟨⟨mem_ball_self hδ, hcK⟩, fun h => h.2 rfl⟩
  have h0N : (0 : ℝ) ∈ g ⁻¹' N := by rw [mem_preimage, hg0]; exact hcN
  obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.1 (hNo.preimage hg.1) 0 h0N
  set t := min (ε / 2) 1
  have ht0 : 0 < t := lt_min (by positivity) one_pos
  have ht1 : t ≤ 1 := min_le_right _ _
  have htε : t < ε := (min_le_left _ _).trans_lt (by linarith)
  obtain ⟨k, hk, hk0, hk1, hkim⟩ := hg.exists_subarc ⟨le_rfl, zero_le_one⟩ ⟨ht0.le, ht1⟩ ht0.ne
  have hseg : seg c (g t) = g '' Icc 0 t := by
    rw [seg_eq hD (show IsArcBetween (k '' Icc 0 1) c (g t) by
      have := hk.isArcBetween; rwa [hk0, hk1, hg0] at this), hkim, uIcc_of_le ht0.le]
  have hsubN : seg c (g t) ⊆ N := by
    rw [hseg]; rintro _ ⟨s, hs, rfl⟩
    have : s ∈ ball (0 : ℝ) ε := by
      rw [mem_ball, Real.dist_eq, sub_zero, abs_of_nonneg hs.1]; exact hs.2.trans_lt htε
    exact hball this
  have hpc : g t ≠ c :=
    fun e => ht0.ne' (hg.2 ⟨ht0.le, ht1⟩ ⟨le_rfl, zero_le_one⟩ (e.trans hg0.symm))
  -- the punctured arm lies in the component of `y`
  have hbig : seg c y \ {c} ⊆ connectedComponentIn {c}ᶜ y := by
    obtain ⟨g', hg', hg'im, hg'0, hg'1⟩ := (seg_isArcBetween hyc.symm).exists_param
    have hpc' : IsPreconnected (seg c y \ {c}) := by
      rw [seg_diff_left_eq hg' hg'im hg'0]; exact hg'.isPreconnected_image_Ioc
    exact hpc'.subset_connectedComponentIn ⟨right_mem_seg hD c y, hyc⟩ (fun z hz => hz.2)
  have harm : seg c (g t) \ {c} ⊆ seg c y \ {c} := by
    rintro z ⟨hz, hzc⟩
    refine ⟨?_, hzc⟩
    rw [hseg] at hz; rw [← hgim]
    exact image_mono (Icc_subset_Icc le_rfl ht1) hz
  have hpcomp : g t ∈ connectedComponentIn {c}ᶜ y := hbig (harm ⟨right_mem_seg hD _ _, hpc⟩)
  refine ⟨g t, hpc, (connectedComponentIn_eq hpcomp).symm, fun z hz => (hsubN hz).1.1,
    disjoint_left.2 fun z hz hzK => (hsubN hz).1.2 hzK, harm.trans hbig, ?_⟩
  -- constant sign on the punctured arm
  have hpcarm : IsPreconnected (seg c (g t) \ {c}) := by
    rw [hseg, show g '' Icc 0 t \ {c} = g '' Ioc 0 t by
      ext z; constructor
      · rintro ⟨⟨s, hs, rfl⟩, hz⟩
        exact ⟨s, ⟨lt_of_le_of_ne hs.1 (fun e => hz (by rw [← e, hg0]; rfl)), hs.2⟩, rfl⟩
      · rintro ⟨s, hs, rfl⟩
        exact ⟨⟨s, Ioc_subset_Icc_self hs, rfl⟩, fun e => hs.1.ne'
          (hg.2 ⟨hs.1.le, hs.2.trans ht1⟩ ⟨le_rfl, zero_le_one⟩ (e.trans hg0.symm))⟩]
    exact isPreconnected_Ioc.image _ hg.1.continuousOn
  have hnz : ∀ z ∈ seg c (g t) \ {c}, f z ≠ 0 := fun z hz h0 =>
    (hsubN hz.1).2 ⟨h0, hz.2⟩
  by_contra hsign
  push Not at hsign
  obtain ⟨⟨z₁, hz₁, h₁⟩, ⟨z₂, hz₂, h₂⟩⟩ := hsign
  obtain ⟨w, hw, hw0⟩ := hpcarm.intermediate_value hz₁ hz₂ hf.continuousOn ⟨h₁, h₂⟩
  exact hnz w hw hw0

/-- **Lemma 4.2 (Arms).** If `c` has order at least `k`, `K ⊆ X \ {c}` is compact, `δ > 0` and
`f` is continuous with finitely many zeros, there are arcs `[c, p_i]`, `i < k`, of diameter less
than `2δ`, disjoint from `K`, whose punctured arms lie in distinct components of `X \ {c}` (so
the arcs pairwise meet only in `c`), on each of which `f` has a constant strict sign off `c`. -/
theorem lemma_4_2 {c : X} {k : ℕ} (hk : (k : ℕ∞) ≤ order c) {K : Set X} (hK : IsCompact K)
    (hcK : c ∉ K) {δ : ℝ} (hδ : 0 < δ) {f : X → ℝ} (hf : Continuous f)
    (hfin : (f ⁻¹' {0}).Finite) :
    ∃ p : Fin k → X, (∀ i, IsArcBetween (seg c (p i)) c (p i)) ∧
      (∀ i j, i ≠ j → connectedComponentIn {c}ᶜ (p i) ≠ connectedComponentIn {c}ᶜ (p j)) ∧
      (∀ i, seg c (p i) \ {c} ⊆ connectedComponentIn {c}ᶜ (p i)) ∧
      (∀ i j, i ≠ j → seg c (p i) ∩ seg c (p j) = {c}) ∧
      (∀ i, seg c (p i) ⊆ ball c δ) ∧ (∀ i, Disjoint (seg c (p i)) K) ∧
      ∀ i, (∀ z ∈ seg c (p i) \ {c}, 0 < f z) ∨ (∀ z ∈ seg c (p i) \ {c}, f z < 0) := by
  obtain ⟨S, hSc, hSk, hSinj⟩ := exists_points_of_le_order hk
  have hSf : S.Finite := finite_of_encard_eq_coe hSk
  have hcard : hSf.toFinset.card = k := by
    have := hSk; rw [hSf.encard_eq_coe_toFinset_card] at this; exact_mod_cast this
  let e : Fin k ≃ hSf.toFinset := (hSf.toFinset.equivFin.trans (finCongr hcard)).symm
  set y : Fin k → X := fun i => (e i : X)
  have hyS : ∀ i, y i ∈ S := fun i => (hSf.mem_toFinset).1 (e i).property
  have hyinj : ∀ i j, i ≠ j → connectedComponentIn {c}ᶜ (y i) ≠ connectedComponentIn {c}ᶜ (y j) :=
    fun i j hij h => hij (e.injective (Subtype.ext (hSinj (hyS i) (hyS j) h)))
  have harm : ∀ i, ∃ p, p ≠ c ∧ connectedComponentIn {c}ᶜ p = connectedComponentIn {c}ᶜ (y i) ∧
      seg c p ⊆ ball c δ ∧ Disjoint (seg c p) K ∧
      seg c p \ {c} ⊆ connectedComponentIn {c}ᶜ (y i) ∧
      ((∀ z ∈ seg c p \ {c}, 0 < f z) ∨ (∀ z ∈ seg c p \ {c}, f z < 0)) := fun i =>
    exists_arm hD (hSc (hyS i)) hK.isClosed hcK hδ hf (hfin.subset sdiff_subset)
  choose p hpc hpcomp hpball hpK hpsub hpsign using harm
  refine ⟨p, fun i => seg_isArcBetween (hpc i).symm, fun i j hij h => hyinj i j hij ?_,
    fun i => (hpcomp i).symm ▸ hpsub i, fun i j hij => ?_, hpball, hpK, hpsign⟩
  · rw [← hpcomp i, ← hpcomp j, h]
  · apply Subset.antisymm
    · intro z ⟨hzi, hzj⟩
      by_contra hzc
      have h1 := hpsub i ⟨hzi, hzc⟩
      have h2 := hpsub j ⟨hzj, hzc⟩
      exact hyinj i j hij ((connectedComponentIn_eq h1).trans (connectedComponentIn_eq h2).symm)
    · rintro z rfl; exact ⟨left_mem_seg _ _, left_mem_seg _ _⟩

end Arms

section Core

include hD

theorem arm_signs {a b c p : X} (h : sgnf a b c * sgnf a b p < 0) :
    (∃ y ∈ seg c p, sgnf a b y < 0) ∧ (∃ y ∈ seg c p, 0 < sgnf a b y) := by
  rcases sign_cases h with ⟨h1, h2⟩ | ⟨h1, h2⟩
  · exact ⟨⟨c, left_mem_seg c p, h1⟩, ⟨p, right_mem_seg hD c p, h2⟩⟩
  · exact ⟨⟨p, right_mem_seg hD c p, h2⟩, ⟨c, left_mem_seg c p, h1⟩⟩

/-- Two arms at `c` on each of which `f_{a,b}` changes sign, meeting only at `c` (not a zero),
and a third connected set disjoint from them on which `f_{a,b}` changes sign, give three
zeros. -/
theorem three_le_of_arms {a b c p₁ p₂ : X} {K : Set X} (hK : IsPreconnected K)
    (hKn : ∃ y ∈ K, sgnf a b y < 0) (hKp : ∃ y ∈ K, 0 < sgnf a b y)
    (h12 : seg c p₁ ∩ seg c p₂ ⊆ {c}) (hK1 : Disjoint (seg c p₁) K)
    (hK2 : Disjoint (seg c p₂) K) (hc : sgnf a b c ≠ 0)
    (hs1 : sgnf a b c * sgnf a b p₁ < 0) (hs2 : sgnf a b c * sgnf a b p₂ < 0) :
    3 ≤ (midset a b).encard := by
  obtain ⟨n₁, p₁'⟩ := arm_signs hD hs1
  obtain ⟨n₂, p₂'⟩ := arm_signs hD hs2
  refine three_le_encard_of_sets (isConnected_seg c p₁).isPreconnected
    (isConnected_seg c p₂).isPreconnected hK n₁ p₁' n₂ p₂' hKn hKp ?_ ?_ ?_
  · refine disjoint_left.2 fun z ⟨hz1, hzM⟩ ⟨hz2, _⟩ => hc ?_
    rw [← mem_singleton_iff.1 (h12 ⟨hz1, hz2⟩)]; exact sgnf_eq_zero_iff.2 hzM
  · exact disjoint_left.2 fun z ⟨hz1, _⟩ ⟨hzK, _⟩ => disjoint_left.1 hK1 hz1 hzK
  · exact disjoint_left.2 fun z ⟨hz1, _⟩ ⟨hzK, _⟩ => disjoint_left.1 hK2 hz1 hzK

/-- Three arms at `c` pairwise meeting only at `c` (not a zero), on each of which `f_{a,b}`
changes sign, give three zeros. -/
theorem three_le_of_three_arms {a b c p₁ p₂ p₃ : X}
    (h12 : seg c p₁ ∩ seg c p₂ ⊆ {c}) (h13 : seg c p₁ ∩ seg c p₃ ⊆ {c})
    (h23 : seg c p₂ ∩ seg c p₃ ⊆ {c}) (hc : sgnf a b c ≠ 0)
    (hs1 : sgnf a b c * sgnf a b p₁ < 0) (hs2 : sgnf a b c * sgnf a b p₂ < 0)
    (hs3 : sgnf a b c * sgnf a b p₃ < 0) : 3 ≤ (midset a b).encard := by
  obtain ⟨n₁, p₁'⟩ := arm_signs hD hs1
  obtain ⟨n₂, p₂'⟩ := arm_signs hD hs2
  obtain ⟨n₃, p₃'⟩ := arm_signs hD hs3
  have key : ∀ {q r : X}, seg c q ∩ seg c r ⊆ {c} →
      Disjoint (seg c q ∩ midset a b) (seg c r ∩ midset a b) := fun h =>
    disjoint_left.2 fun z ⟨hz1, hzM⟩ ⟨hz2, _⟩ => hc (by
      rw [← mem_singleton_iff.1 (h ⟨hz1, hz2⟩)]; exact sgnf_eq_zero_iff.2 hzM)
  exact three_le_encard_of_sets (isConnected_seg c p₁).isPreconnected
    (isConnected_seg c p₂).isPreconnected (isConnected_seg c p₃).isPreconnected n₁ p₁' n₂ p₂'
    n₃ p₃' (key h12) (key h13) (key h23)

omit [CompactSpace X] [ConnectedSpace X] [LocallyConnectedSpace X] hD in
theorem midset_finite (h2 : MidsetsAtMostTwo X) {a b : X} (hab : a ≠ b) :
    (sgnf a b ⁻¹' {0}).Finite := by
  have : sgnf a b ⁻¹' {0} = midset a b := by ext y; exact sgnf_eq_zero_iff
  rw [this]
  exact finite_of_encard_le_coe (h2 a b hab)

variable (h2 : MidsetsAtMostTwo X)
include h2

/-- **The basic perturbation.** Let `c` have order at least three, and let `a = γ(s₀)` and `b`
be sites with `d(c, a) = d(c, b)`, joined by a compact connected set `K ∌ c`. If `s₀` is not a
local extremum of `d(c, γ(·))`, moving `a` along `γ` produces a midset with three points. -/
theorem core_move {c : X} (hc : 3 ≤ order c) {γ : ℝ → X} (hγ : Continuous γ) {s₀ : ℝ}
    (hext : ¬ IsLocalExtr (fun t => dist c (γ t)) s₀) {b : X} (hab : γ s₀ ≠ b)
    (hfc : dist c (γ s₀) = dist c b) {K : Set X} (hK : IsCompact K) (hKpc : IsPreconnected K)
    (ha : γ s₀ ∈ K) (hb : b ∈ K) (hcK : c ∉ K) : False := by
  set a := γ s₀
  obtain ⟨p, harc, -, -, h12, -, hpK, hsign⟩ := lemma_4_2 hD (k := 3) (by exact_mod_cast hc) hK
    hcK one_pos (continuous_sgnf a b) (midset_finite h2 hab)
  have hfp : ∀ i, 0 < sgnf a b (p i) ∨ sgnf a b (p i) < 0 := fun i => by
    have hpi : p i ∈ seg c (p i) \ {c} := ⟨right_mem_seg hD _ _, (harc i).ne.symm⟩
    rcases hsign i with h | h
    · exact Or.inl (h _ hpi)
    · exact Or.inr (h _ hpi)
  obtain ⟨i, j, hij, hσ⟩ := exists_two_same fun i => decide (0 < sgnf a b (p i))
  have hεpos : 0 < min (|sgnf a b (p i)|) (min (|sgnf a b (p j)|) (dist a b)) := by
    refine lt_min ?_ (lt_min ?_ (dist_pos.2 hab))
    · rcases hfp i with h | h
      · exact abs_pos.2 h.ne'
      · exact abs_pos.2 h.ne
    · rcases hfp j with h | h
      · exact abs_pos.2 h.ne'
      · exact abs_pos.2 h.ne
  set ε₀ := min (|sgnf a b (p i)|) (min (|sgnf a b (p j)|) (dist a b))
  obtain ⟨ρ, hρ, hcont⟩ := Metric.continuous_iff.1 hγ s₀ ε₀ hεpos
  obtain ⟨s', hs', s'', hs'', hlt, hgt⟩ := lemma_2_8_iii hext (ball_mem_nhds s₀ hρ)
  -- moving `a` to `a' = γ t`, with `d(a, a') < ε₀`
  have hmove : ∀ t, dist t s₀ < ρ → (dist c (γ t) - dist c b) * sgnf a b (p i) < 0 →
      (dist c (γ t) - dist c b) * sgnf a b (p j) < 0 → False := by
    intro t ht hsi hsj
    set a' := γ t
    have hd : dist a a' < ε₀ := by rw [dist_comm]; exact hcont t ht
    have hdi : dist a a' < |sgnf a b (p i)| := hd.trans_le (min_le_left _ _)
    have hdj : dist a a' < |sgnf a b (p j)| :=
      hd.trans_le ((min_le_right _ _).trans (min_le_left _ _))
    have hdab : dist a a' < dist a b :=
      hd.trans_le ((min_le_right _ _).trans (min_le_right _ _))
    have ha'b : a' ≠ b := fun e => by rw [e] at hdab; exact lt_irrefl _ hdab
    have hfc' : sgnf a' b c = dist c (γ t) - dist c b := rfl
    -- the test signs survive
    have hsurv : ∀ q, dist a a' < |sgnf a b q| → 0 < sgnf a' b q * sgnf a b q := by
      intro q hq
      have := lemma_2_2_a (a := a) (b := b) (a' := a') (b' := b) (t := q)
        (by rw [dist_self, add_zero]; exact hq)
      rcases lt_trichotomy (sgnf a b q) 0 with h | h | h
      · exact mul_pos_of_neg_of_neg (this.2 h) h
      · rw [h, abs_zero] at hq; exact absurd hq (not_lt.2 dist_nonneg)
      · exact mul_pos (this.1 h) h
    have hci : sgnf a' b c * sgnf a' b (p i) < 0 := by
      have h1 := hsurv _ hdi
      rw [hfc']
      nlinarith [mul_pos_iff.1 h1, sq_nonneg (sgnf a b (p i))]
    have hcj : sgnf a' b c * sgnf a' b (p j) < 0 := by
      have h1 := hsurv _ hdj
      rw [hfc']
      nlinarith [mul_pos_iff.1 h1, sq_nonneg (sgnf a b (p j))]
    have hcne : sgnf a' b c ≠ 0 := fun h0 => by rw [h0, zero_mul] at hci; exact lt_irrefl _ hci
    have hKn : ∃ y ∈ K, sgnf a' b y < 0 := ⟨a, ha, by
      unfold sgnf; linarith [dist_comm a a']⟩
    have hKp : ∃ y ∈ K, 0 < sgnf a' b y := ⟨b, hb, by
      unfold sgnf; rw [dist_self, sub_zero]; exact dist_pos.2 (Ne.symm ha'b)⟩
    exact false_of_three ha'b h2 (three_le_of_arms hD hKpc hKn hKp (h12 i j hij).le
      (hpK i) (hpK j) hcne hci hcj)
  rcases hfp i with hpos | hneg
  · -- both test signs positive: move `a` down
    have hpos' : 0 < sgnf a b (p j) := by
      by_contra h; push Not at h
      have : decide (0 < sgnf a b (p i)) = decide (0 < sgnf a b (p j)) := hσ
      rw [decide_eq_true hpos, eq_comm, decide_eq_true_iff] at this; linarith
    refine hmove s' (by rw [← mem_ball]; exact hs') ?_ ?_
    · exact mul_neg_of_neg_of_pos (by linarith) hpos
    · exact mul_neg_of_neg_of_pos (by linarith) hpos'
  · have hneg' : sgnf a b (p j) < 0 := by
      by_contra h; push Not at h
      have : decide (0 < sgnf a b (p i)) = decide (0 < sgnf a b (p j)) := hσ
      rw [decide_eq_false (not_lt.2 hneg.le)] at this
      rcases eq_or_lt_of_le h with h' | h'
      · have hpj : p j ∈ seg c (p j) \ {c} := ⟨right_mem_seg hD _ _, (harc j).ne.symm⟩
        rcases hsign j with hh | hh
        · exact absurd (hh _ hpj) (by rw [← h']; exact lt_irrefl 0)
        · exact absurd (hh _ hpj) (by rw [← h']; exact lt_irrefl 0)
      · rw [decide_eq_true h'] at this; exact Bool.false_ne_true this
    refine hmove s'' (by rw [← mem_ball]; exact hs'') ?_ ?_
    · exact mul_neg_of_pos_of_neg (by linarith) hneg
    · exact mul_neg_of_pos_of_neg (by linarith) hneg'


/-- **Lemma 4.3 (radial monotonicity).** Distances from a branch point `c` are nondecreasing
along every arc having `c` as an end. -/
theorem lemma_4_3 {c : X} (hc : IsBranchPoint c) {α : ℝ → X} (hα : IsArcParam α)
    (h0 : α 0 = c) : MonotoneOn (fun t => dist c (α t)) (Icc 0 1) := by
  intro σ hσ τ hτ hστ
  by_contra hlt
  push Not at hlt
  set g := fun t => dist c (α t)
  have hστ' : σ < τ := lt_of_le_of_ne hστ (fun e => by rw [e] at hlt; exact lt_irrefl _ hlt)
  have hτpos : 0 < g τ := by
    simp only [g]
    refine dist_pos.2 fun e => ?_
    have := hα.2 ⟨le_rfl, zero_le_one⟩ hτ (h0.trans e)
    linarith [hσ.1]
  obtain ⟨l, hl, hlS⟩ := exists_mem_Ioo_notMem (lemma_2_8_i g) hlt
  have hg0 : g 0 = 0 := by simp only [g, h0, dist_self]
  have hgc : Continuous g := continuous_const.dist hα.1
  obtain ⟨α₁, hα₁, hgα₁⟩ := intermediate_value_Icc hσ.1 hgc.continuousOn
    ⟨by rw [hg0]; linarith [hl.1], hl.2.le⟩
  obtain ⟨β₁, hβ₁, hgβ₁⟩ := intermediate_value_Icc' hστ hgc.continuousOn ⟨hl.1.le, hl.2.le⟩
  have hα₁0 : 0 < α₁ := lt_of_le_of_ne hα₁.1 (fun e => by
    rw [← e, hg0] at hgα₁; linarith [hl.1])
  have hα₁σ : α₁ < σ := lt_of_le_of_ne hα₁.2 (fun e => by rw [e] at hgα₁; linarith [hl.2])
  have hβ₁σ : σ < β₁ := lt_of_le_of_ne hβ₁.1 (fun e => by rw [← e] at hgβ₁; linarith [hl.2])
  have hext : ¬ IsLocalExtr g α₁ := fun h => hlS ⟨α₁, h, hgα₁⟩
  have hI : ∀ t ∈ Icc α₁ β₁, t ∈ Icc (0 : ℝ) 1 := fun t ht =>
    ⟨hα₁0.le.trans ht.1, ht.2.trans (hβ₁.2.trans hτ.2)⟩
  have hab : α α₁ ≠ α β₁ := fun e => (hα₁σ.trans hβ₁σ).ne
    (hα.2 (hI α₁ ⟨le_rfl, (hα₁σ.trans hβ₁σ).le⟩) (hI β₁ ⟨(hα₁σ.trans hβ₁σ).le, le_rfl⟩) e)
  refine core_move hD h2 hc hα.1 hext hab (by simp only [g] at hgα₁ hgβ₁; rw [hgα₁, hgβ₁])
    hα.isCompact_image hα.isPreconnected_image ⟨α₁, ⟨le_rfl, (hα₁σ.trans hβ₁σ).le⟩, rfl⟩
    ⟨β₁, ⟨(hα₁σ.trans hβ₁σ).le, le_rfl⟩, rfl⟩ ?_
  rintro ⟨t, ht, hte⟩
  have := hα.2 (hI t ht) ⟨le_rfl, zero_le_one⟩ (hte.trans h0.symm)
  linarith [ht.1]


omit hD h2 [CompactSpace X] [ConnectedSpace X] [LocallyConnectedSpace X] in
/-- The first parameter at which `d(c, g(·))` reaches the level `ρ`. -/
theorem exists_first_level {c : X} {g : ℝ → X} (hg : Continuous g) (h0 : g 0 = c) {ρ : ℝ}
    (hρ : 0 < ρ) (h1 : ρ ≤ dist c (g 1)) :
    ∃ s ∈ Ioc (0 : ℝ) 1, dist c (g s) = ρ ∧ ∀ t ∈ Ico 0 s, dist c (g t) < ρ := by
  have hcl : IsClosed {x : X | ρ ≤ dist c x} := isClosed_le continuous_const
    (continuous_const.dist continuous_id)
  obtain ⟨s, hs, hsK, hbefore⟩ := exists_first_entry hg hcl
    (by simp only [mem_ofPred_eq, h0, dist_self, not_le]; exact hρ) h1
  refine ⟨s, hs, le_antisymm ?_ hsK, fun t ht => not_le.1 (hbefore t ht)⟩
  -- by continuity from the left
  have hle : ∀ t ∈ Ico 0 s, dist c (g t) ≤ ρ := fun t ht => (not_le.1 (hbefore t ht)).le
  have hcont : ContinuousWithinAt (fun t => dist c (g t)) (Ico 0 s) s :=
    (continuous_const.dist hg).continuousWithinAt
  have hmem : s ∈ closure (Ico 0 s) := by
    rw [closure_Ico hs.1.ne]; exact ⟨hs.1.le, le_rfl⟩
  exact hcont.closure_le hmem continuous_const.continuousWithinAt hle |>.trans le_rfl
    |> fun h => by simpa only [ge_iff_le] using h

/-- **Lemma 4.4 (order at most four).** -/
theorem lemma_4_4 (c : X) : order c ≤ 4 := by
  by_contra h4
  have h5 : ((5 : ℕ) : ℕ∞) ≤ order c := by
    have := Order.add_one_le_of_lt (not_le.1 h4); exact_mod_cast this
  -- five arms
  have hfin₀ : ((fun y => dist c y) ⁻¹' {0}).Finite :=
    (finite_singleton c).subset fun y hy => by
      simp only [mem_preimage, mem_singleton_iff, dist_eq_zero] at hy; exact hy.symm
  obtain ⟨p, harc, hcomp, hsub, -, -, -, -⟩ := lemma_4_2 hD h5 isCompact_empty (notMem_empty c)
    one_pos (continuous_const.dist continuous_id) hfin₀
  have hdp : ∀ i, 0 < dist c (p i) := fun i => dist_pos.2 (harc i).ne
  set ρ := min (dist c (p 0)) (dist c (p 1)) / 2
  have hρ : 0 < ρ := by have := lt_min (hdp 0) (hdp 1); positivity
  obtain ⟨g₀, hg₀, hg₀im, hg₀0, hg₀1⟩ := (harc 0).exists_param
  obtain ⟨g₁, hg₁, hg₁im, hg₁0, hg₁1⟩ := (harc 1).exists_param
  obtain ⟨s₁, hs₁, ha, hbefore₀⟩ := exists_first_level hg₀.1 hg₀0 hρ
    (by rw [hg₀1]; simp only [ρ]; linarith [min_le_left (dist c (p 0)) (dist c (p 1)), hdp 0])
  obtain ⟨t₁, ht₁, hb, hbefore₁⟩ := exists_first_level hg₁.1 hg₁0 hρ
    (by rw [hg₁1]; simp only [ρ]; linarith [min_le_right (dist c (p 0)) (dist c (p 1)), hdp 1])
  set a := g₀ s₁
  set b := g₁ t₁
  -- points of the two arms off `c` are distinct
  have harm₀ : ∀ s ∈ Ioc (0 : ℝ) 1, g₀ s ∈ connectedComponentIn {c}ᶜ (p 0) := fun s hs =>
    hsub 0 ⟨by rw [← hg₀im]; exact ⟨s, Ioc_subset_Icc_self hs, rfl⟩, fun e => hs.1.ne'
      (hg₀.2 (Ioc_subset_Icc_self hs) ⟨le_rfl, zero_le_one⟩ (e.trans hg₀0.symm))⟩
  have harm₁ : ∀ s ∈ Ioc (0 : ℝ) 1, g₁ s ∈ connectedComponentIn {c}ᶜ (p 1) := fun s hs =>
    hsub 1 ⟨by rw [← hg₁im]; exact ⟨s, Ioc_subset_Icc_self hs, rfl⟩, fun e => hs.1.ne'
      (hg₁.2 (Ioc_subset_Icc_self hs) ⟨le_rfl, zero_le_one⟩ (e.trans hg₁0.symm))⟩
  have hne01 : ∀ s ∈ Ioc (0 : ℝ) 1, ∀ t ∈ Ioc (0 : ℝ) 1, g₀ s ≠ g₁ t := by
    intro s hs t ht e
    apply hcomp 0 1 (by decide)
    rw [connectedComponentIn_eq (harm₀ s hs), connectedComponentIn_eq (harm₁ t ht), e]
  have hab : a ≠ b := hne01 s₁ hs₁ t₁ ht₁
  -- the shortened arms, with constant signs of `f_{a,b}`
  obtain ⟨q, hqarc, -, -, hq12, -, -, hqsign⟩ := lemma_4_2 hD h5 isCompact_empty (notMem_empty c)
    one_pos (continuous_sgnf a b) (midset_finite h2 hab)
  have hfq : ∀ i, 0 < sgnf a b (q i) ∨ sgnf a b (q i) < 0 := fun i => by
    have hqi : q i ∈ seg c (q i) \ {c} := ⟨right_mem_seg hD _ _, (hqarc i).ne.symm⟩
    rcases hqsign i with h | h
    · exact Or.inl (h _ hqi)
    · exact Or.inr (h _ hqi)
  have hfc : sgnf a b c = 0 := by unfold sgnf; rw [dist_comm c a, dist_comm c b] at *; simp only [
      ha, hb, sub_self]
  obtain ⟨i, j, k, hij, hik, hjk, hσj, hσk⟩ :=
    exists_three_same fun i => decide (0 < sgnf a b (q i))
  have hsame : ∀ l, decide (0 < sgnf a b (q i)) = decide (0 < sgnf a b (q l)) →
      (0 < sgnf a b (q i) → 0 < sgnf a b (q l)) ∧ (sgnf a b (q i) < 0 → sgnf a b (q l) < 0) := by
    intro l hl
    constructor
    · intro h; rw [decide_eq_true h, eq_comm, decide_eq_true_iff] at hl; exact hl
    · intro h
      rw [decide_eq_false (not_lt.2 h.le), eq_comm, decide_eq_false_iff_not, not_lt] at hl
      rcases hfq l with h' | h'
      · exact absurd h' (not_lt.2 hl)
      · exact h'
  have habs : ∀ l, 0 < |sgnf a b (q l)| := fun l => by
    rcases hfq l with h | h
    · exact abs_pos.2 h.ne'
    · exact abs_pos.2 h.ne
  set ε₀ := min (|sgnf a b (q i)|) (min (|sgnf a b (q j)|) (|sgnf a b (q k)|))
  have hε₀ : 0 < ε₀ := lt_min (habs i) (lt_min (habs j) (habs k))
  have hε₀i : ε₀ ≤ |sgnf a b (q i)| := min_le_left _ _
  have hε₀j : ε₀ ≤ |sgnf a b (q j)| := (min_le_right _ _).trans (min_le_left _ _)
  have hε₀k : ε₀ ≤ |sgnf a b (q k)| := (min_le_right _ _).trans (min_le_right _ _)
  -- surviving signs after a small move of one site
  have hsurv : ∀ a' b' : X, dist a a' + dist b b' < ε₀ → ∀ l ∈ ({i, j, k} : Set (Fin 5)),
      0 < sgnf a' b' (q l) * sgnf a b (q l) := by
    intro a' b' hd l hl
    have hlε : ε₀ ≤ |sgnf a b (q l)| := by
      rcases hl with rfl | rfl | rfl
      · exact hε₀i
      · exact hε₀j
      · exact hε₀k
    have := lemma_2_2_a (a := a) (b := b) (a' := a') (b' := b') (t := q l) (hd.trans_le hlε)
    rcases hfq l with h | h
    · exact mul_pos (this.1 h) h
    · exact mul_pos_of_neg_of_neg (this.2 h) h
  have hclose : ∀ {g : ℝ → X} (hg : Continuous g) {s : ℝ} (hs : s ∈ Ioc (0 : ℝ) 1),
      ∃ s' ∈ Ioo (0 : ℝ) s, dist (g s) (g s') < ε₀ := by
    intro g hg s hs
    obtain ⟨r, hr, hcont⟩ := Metric.continuous_iff.1 hg s ε₀ hε₀
    refine ⟨max (s / 2) (s - r / 2), ⟨lt_max_of_lt_left (by linarith [hs.1]),
      max_lt (by linarith [hs.1]) (by linarith)⟩, ?_⟩
    rw [dist_comm]; apply hcont
    rw [Real.dist_eq, abs_lt]; constructor
    · linarith [le_max_right (s / 2) (s - r / 2)]
    · linarith [max_lt (show s / 2 < s by linarith [hs.1]) (show s - r / 2 < s by linarith)]
  have hmeet : ∀ l l' : Fin 5, l ≠ l' → seg c (q l) ∩ seg c (q l') ⊆ {c} := fun l l' h =>
    (hq12 l l' h).le
  rcases hfq i with hpos | hneg
  · -- move `a` towards `c`
    obtain ⟨s', hs', hd⟩ := hclose hg₀.1 hs₁
    set a' := g₀ s'
    have ha'b : a' ≠ b := hne01 s' ⟨hs'.1, hs'.2.le.trans hs₁.2⟩ t₁ ht₁
    have hc' : sgnf a' b c < 0 := by
      unfold sgnf
      have := hbefore₀ s' ⟨hs'.1.le, hs'.2⟩
      linarith
    have hsv := hsurv a' b (by rw [dist_self, add_zero]; exact hd)
    have hpos_l : ∀ l ∈ ({i, j, k} : Set (Fin 5)), 0 < sgnf a b (q l) := by
      rintro l (rfl | rfl | rfl)
      · exact hpos
      · exact (hsame _ hσj).1 hpos
      · exact (hsame _ hσk).1 hpos
    have hs : ∀ l ∈ ({i, j, k} : Set (Fin 5)), sgnf a' b c * sgnf a' b (q l) < 0 := by
      intro l hl
      have h1 := hsv l hl
      have h2 := hpos_l l hl
      have : 0 < sgnf a' b (q l) := pos_of_mul_pos_left h1 h2.le |> fun h => by
        rcases lt_trichotomy (sgnf a' b (q l)) 0 with h' | h' | h'
        · nlinarith
        · rw [h', zero_mul] at h1; exact absurd h1 (lt_irrefl 0)
        · exact h'
      exact mul_neg_of_neg_of_pos hc' this
    exact false_of_three ha'b h2 (three_le_of_three_arms hD (hmeet i j hij) (hmeet i k hik)
      (hmeet j k hjk) hc'.ne (hs i (Or.inl rfl)) (hs j (Or.inr (Or.inl rfl)))
      (hs k (Or.inr (Or.inr rfl))))
  · -- move `b` towards `c`
    obtain ⟨t', ht', hd⟩ := hclose hg₁.1 ht₁
    set b' := g₁ t'
    have hab' : a ≠ b' := hne01 s₁ hs₁ t' ⟨ht'.1, ht'.2.le.trans ht₁.2⟩
    have hc' : 0 < sgnf a b' c := by
      unfold sgnf
      have := hbefore₁ t' ⟨ht'.1.le, ht'.2⟩
      linarith
    have hsv := hsurv a b' (by rw [dist_self, zero_add]; exact hd)
    have hneg_l : ∀ l ∈ ({i, j, k} : Set (Fin 5)), sgnf a b (q l) < 0 := by
      rintro l (rfl | rfl | rfl)
      · exact hneg
      · exact (hsame _ hσj).2 hneg
      · exact (hsame _ hσk).2 hneg
    have hs : ∀ l ∈ ({i, j, k} : Set (Fin 5)), sgnf a b' c * sgnf a b' (q l) < 0 := by
      intro l hl
      have h1 := hsv l hl
      have h2 := hneg_l l hl
      have : sgnf a b' (q l) < 0 := by
        rcases lt_trichotomy (sgnf a b' (q l)) 0 with h' | h' | h'
        · exact h'
        · rw [h', zero_mul] at h1; exact absurd h1 (lt_irrefl 0)
        · nlinarith
      exact mul_neg_of_pos_of_neg hc' this
    exact false_of_three hab' h2 (three_le_of_three_arms hD (hmeet i j hij) (hmeet i k hik)
      (hmeet j k hjk) hc'.ne' (hs i (Or.inl rfl)) (hs j (Or.inr (Or.inl rfl)))
      (hs k (Or.inr (Or.inr rfl))))


omit hD h2 [MetricSpace X] [CompactSpace X] [ConnectedSpace X] [LocallyConnectedSpace X] in
theorem concat_half {g h : ℝ → X} (h1 : g 1 = h 0) {s : ℝ} (hs : s ∈ Icc (0 : ℝ) 1) :
    concat g h ((1 + s) / 2) = h s := by
  rcases eq_or_lt_of_le hs.1 with e | e
  · subst e; rw [concat_of_le (by norm_num)]; norm_num [h1]
  · rw [concat_of_lt (by linarith)]; congr 1; ring

omit h2 in
/-- An arc minus its second end is connected. -/
theorem isPreconnected_seg_diff_right {c v : X} (hcv : c ≠ v) : IsPreconnected (seg c v \ {v}) := by
  rw [seg_symm hD]; exact isPreconnected_seg_diff_left hcv.symm

omit h2 in
theorem seg_diff_subset_cc {c v : X} (hcv : c ≠ v) :
    seg c v \ {v} ⊆ connectedComponentIn {v}ᶜ c :=
  (isPreconnected_seg_diff_right hD hcv).subset_connectedComponentIn
    ⟨left_mem_seg c v, hcv⟩ fun _z hz => hz.2

/-- Along an arc from `v` into a component of `X \ {v}` not containing the branch point `c`, the
distance from `c` is nondecreasing (Lemma 4.3 applied to `[c, v] ∪ I`). -/
theorem monotone_away {c v y : X} (hc : IsBranchPoint c) (hcv : c ≠ v) (hyv : y ≠ v)
    (hcy : connectedComponentIn {v}ᶜ c ≠ connectedComponentIn {v}ᶜ y) {P : ℝ → X}
    (hP : IsArcParam P) (hPim : P '' Icc 0 1 = seg v y) (hP0 : P 0 = v) :
    MonotoneOn (fun t => dist c (P t)) (Icc 0 1) := by
  obtain ⟨g, hg, hgim, hg0, hg1⟩ := (seg_isArcBetween hcv).exists_param
  have hmeet : g '' Icc 0 1 ∩ P '' Icc 0 1 ⊆ {g 1} := by
    rintro z ⟨hz1, hz2⟩
    rw [hg1, mem_singleton_iff]
    by_contra hzv
    rw [hgim] at hz1; rw [hPim] at hz2
    have h1 := seg_diff_subset_cc hD hcv ⟨hz1, hzv⟩
    have h2 : z ∈ connectedComponentIn {v}ᶜ y := by
      have := seg_diff_subset_cc hD hyv ⟨by rw [seg_symm hD]; exact hz2, hzv⟩; exact this
    exact hcy ((connectedComponentIn_eq h1).trans (connectedComponentIn_eq h2).symm)
  have hcat := hg.concat hP (hg1.trans hP0.symm) hmeet
  have hmono := lemma_4_3 hD h2 hc hcat (by rw [concat_zero, hg0])
  intro s hs t ht hst
  have := hmono (show (1 + s) / 2 ∈ Icc (0 : ℝ) 1 from ⟨by linarith [hs.1], by linarith [hs.2]⟩)
    (show (1 + t) / 2 ∈ Icc (0 : ℝ) 1 from ⟨by linarith [ht.1], by linarith [ht.2]⟩)
    (by linarith)
  simp only at this
  rwa [concat_half (hg1.trans hP0.symm) hs, concat_half (hg1.trans hP0.symm) ht] at this

/-- **The claim in Theorem 4.5.** For a branch point `c ≠ v`, the distance from `c` is constant
on all arcs `I_y` into components of `X \ {v}` other than that of `c`, with at most one
exception. -/
theorem not_two_nonconstant {c v y y' : X} (hc : IsBranchPoint c) (hcv : c ≠ v) (hyv : y ≠ v)
    (hy'v : y' ≠ v) (hcy : connectedComponentIn {v}ᶜ c ≠ connectedComponentIn {v}ᶜ y)
    (hcy' : connectedComponentIn {v}ᶜ c ≠ connectedComponentIn {v}ᶜ y')
    (hyy' : connectedComponentIn {v}ᶜ y ≠ connectedComponentIn {v}ᶜ y')
    (hne : ∃ z ∈ seg v y, dist c z ≠ dist c v) (hne' : ∃ z ∈ seg v y', dist c z ≠ dist c v) :
    False := by
  obtain ⟨P, hP, hPim, hP0, hP1⟩ := (seg_isArcBetween hyv.symm).exists_param
  obtain ⟨P', hP', hP'im, hP'0, hP'1⟩ := (seg_isArcBetween hy'v.symm).exists_param
  have hm := monotone_away hD h2 hc hcv hyv hcy hP hPim hP0
  have hm' := monotone_away hD h2 hc hcv hy'v hcy' hP' hP'im hP'0
  set φ := fun t => dist c (P t)
  set φ' := fun t => dist c (P' t)
  -- the far ends are strictly farther than `v`
  have hfar : ∀ {Q : ℝ → X}, IsArcParam Q → Q 0 = v → MonotoneOn (fun t => dist c (Q t)) (Icc 0 1) →
      (∃ z ∈ Q '' Icc 0 1, dist c z ≠ dist c v) → dist c v < dist c (Q 1) := by
    intro Q hQ hQ0 hmQ ⟨z, ⟨t, ht, hzt⟩, hz⟩
    have h1 := hmQ ⟨le_rfl, zero_le_one⟩ ht ht.1
    have h2 := hmQ ht ⟨zero_le_one, le_rfl⟩ ht.2
    simp only at h1 h2; rw [hQ0] at h1; rw [hzt] at h1 h2
    exact lt_of_lt_of_le (lt_of_le_of_ne h1 (Ne.symm hz)) h2
  have hμ := hfar hP hP0 hm (hPim ▸ hne)
  have hμ' := hfar hP' hP'0 hm' (hP'im ▸ hne')
  obtain ⟨l, hl, hlS⟩ := exists_mem_Ioo_notMem ((lemma_2_8_i φ).union (lemma_2_8_i φ'))
    (lt_min hμ hμ')
  have hcont : Continuous φ := continuous_const.dist hP.1
  have hcont' : Continuous φ' := continuous_const.dist hP'.1
  obtain ⟨s, hs, hφs⟩ := intermediate_value_Icc zero_le_one hcont.continuousOn
    ⟨by simp only [φ, hP0]; exact hl.1.le, hl.2.le.trans (min_le_left _ _)⟩
  obtain ⟨s', hs', hφs'⟩ := intermediate_value_Icc zero_le_one hcont'.continuousOn
    ⟨by simp only [φ', hP'0]; exact hl.1.le, hl.2.le.trans (min_le_right _ _)⟩
  have hs0 : 0 < s := lt_of_le_of_ne hs.1 (fun e => by
    rw [← e] at hφs; simp only [φ, hP0] at hφs; linarith [hl.1])
  have hs'0 : 0 < s' := lt_of_le_of_ne hs'.1 (fun e => by
    rw [← e] at hφs'; simp only [φ', hP'0] at hφs'; linarith [hl.1])
  have hext : ¬ IsLocalExtr φ s := fun h => hlS (Or.inl ⟨s, h, hφs⟩)
  -- the two sites lie in different components
  have hPcomp : ∀ {Q : ℝ → X} {w : X}, IsArcParam Q → Q '' Icc 0 1 = seg v w → Q 0 = v → w ≠ v →
      ∀ t ∈ Ioc (0 : ℝ) 1, Q t ∈ connectedComponentIn {v}ᶜ w := by
    intro Q w hQ hQim hQ0 hwv t ht
    have hne : Q t ≠ v := fun e => ht.1.ne' (hQ.2 (Ioc_subset_Icc_self ht) ⟨le_rfl, zero_le_one⟩
      (e.trans hQ0.symm))
    have := seg_diff_subset_cc hD hwv ⟨by rw [seg_symm hD, ← hQim]; exact
      ⟨t, Ioc_subset_Icc_self ht, rfl⟩, hne⟩
    exact this
  have ha := hPcomp hP hPim hP0 hyv s ⟨hs0, hs.2⟩
  have hb := hPcomp hP' hP'im hP'0 hy'v s' ⟨hs'0, hs'.2⟩
  have hab : P s ≠ P' s' := fun e => hyy' ((connectedComponentIn_eq ha).trans
    ((congrArg _ e).trans (connectedComponentIn_eq hb).symm))
  -- the connected set `P[0, s] ∪ P'[0, s']` avoids `c`
  have hK : IsCompact (P '' Icc 0 s ∪ P' '' Icc 0 s') :=
    hP.isCompact_image.union hP'.isCompact_image
  have hKpc : IsPreconnected (P '' Icc 0 s ∪ P' '' Icc 0 s') :=
    IsPreconnected.union v ⟨0, ⟨le_rfl, hs.1⟩, hP0⟩ ⟨0, ⟨le_rfl, hs'.1⟩, hP'0⟩
      hP.isPreconnected_image hP'.isPreconnected_image
  have hcK : c ∉ P '' Icc 0 s ∪ P' '' Icc 0 s' := by
    rintro (⟨t, ht, hte⟩ | ⟨t, ht, hte⟩)
    · rcases eq_or_lt_of_le ht.1 with e | e
      · rw [← e, hP0] at hte; exact hcv hte.symm
      · have := hPcomp hP hPim hP0 hyv t ⟨e, ht.2.trans hs.2⟩
        rw [hte] at this
        exact hcy (connectedComponentIn_eq this).symm
    · rcases eq_or_lt_of_le ht.1 with e | e
      · rw [← e, hP'0] at hte; exact hcv hte.symm
      · have := hPcomp hP' hP'im hP'0 hy'v t ⟨e, ht.2.trans hs'.2⟩
        rw [hte] at this
        exact hcy' (connectedComponentIn_eq this).symm
  exact core_move hD h2 hc hP.1 hext hab (by simp only [φ, φ'] at hφs hφs'; rw [hφs, hφs'])
    hK hKpc (Or.inl ⟨s, ⟨hs.1, le_rfl⟩, rfl⟩) (Or.inr ⟨s', ⟨hs'.1, le_rfl⟩, rfl⟩) hcK

omit hD in
/-- No arc from `v` carries two constant distance functions `d(c, ·)`, `d(c', ·)`. -/
theorem not_two_constant {c c' v y : X} (hcc' : c ≠ c') (hyv : y ≠ v)
    (hc : ∀ z ∈ seg v y, dist c z = dist c v) (hc' : ∀ z ∈ seg v y, dist c' z = dist c' v)
    (hcv : c ≠ v) (hc'v : c' ≠ v) : False := by
  obtain ⟨P, hP, hPim, hP0, hP1⟩ := (seg_isArcBetween hyv.symm).exists_param
  have hmem : ∀ t ∈ Icc (0 : ℝ) 1, P t ∈ seg v y := fun t ht => hPim ▸ ⟨t, ht, rfl⟩
  set p := P (1 / 3)
  set q := P (2 / 3)
  have hpq : p ≠ q := fun e => by
    have := hP.2 ⟨by norm_num, by norm_num⟩ ⟨by norm_num, by norm_num⟩ e; norm_num at this
  have hcp := hc p (hmem _ ⟨by norm_num, by norm_num⟩)
  have hcq := hc q (hmem _ ⟨by norm_num, by norm_num⟩)
  have hc'p := hc' p (hmem _ ⟨by norm_num, by norm_num⟩)
  have hc'q := hc' q (hmem _ ⟨by norm_num, by norm_num⟩)
  have hcM : c ∈ midset p q := by
    change dist c p = dist c q; rw [hcp, hcq]
  have hc'M : c' ∈ midset p q := by
    change dist c' p = dist c' q; rw [hc'p, hc'q]
  -- a zero between `p` and `q` on the arc
  have hpc : IsPreconnected (P '' Icc (1 / 3) (2 / 3)) := hP.isPreconnected_image
  obtain ⟨z, ⟨t, ht, rfl⟩, hz⟩ := hpc.intermediate_value (⟨1 / 3, ⟨le_rfl, by norm_num⟩, rfl⟩ :
    p ∈ P '' Icc (1 / 3) (2 / 3)) (⟨2 / 3, ⟨by norm_num, le_rfl⟩, rfl⟩ :
    q ∈ P '' Icc (1 / 3) (2 / 3)) (continuous_sgnf p q).continuousOn
    ⟨by unfold sgnf; rw [dist_self, zero_sub, neg_nonpos]; exact dist_nonneg,
      by unfold sgnf; rw [dist_self, sub_zero]; exact dist_nonneg⟩
  have hzM : P t ∈ midset p q := sgnf_eq_zero_iff.1 hz
  have hzseg := hmem t ⟨by linarith [ht.1], by linarith [ht.2]⟩
  have hcz : c ≠ P t := fun e => by
    have := hc _ hzseg; rw [← e, dist_self] at this; exact hcv (dist_eq_zero.1 this.symm)
  have hc'z : c' ≠ P t := fun e => by
    have := hc' _ hzseg; rw [← e, dist_self] at this; exact hc'v (dist_eq_zero.1 this.symm)
  exact false_of_three hpq h2 (three_le_encard_midset hcM hc'M hzM hcc' hcz hc'z)

/-- **Theorem 4.5 (few branch points).** If `v` is a branch point of order `m` and `B` is the set
of branch points, then `B` is finite, `(m - 2)(|B| - 1) ≤ m`, and `|B| ≤ 4`. -/
theorem theorem_4_5 {v : X} (hv : IsBranchPoint v) :
    ∃ m : ℕ, order v = m ∧ (branchSet X).Finite ∧
      (m - 2) * ((branchSet X).ncard - 1) ≤ m ∧ (branchSet X).ncard ≤ 4 := by
  classical
  -- the order of `v` is `3` or `4`
  have h4 := lemma_4_4 hD h2 v
  obtain ⟨m, hm⟩ : ∃ m : ℕ, order v = m := ⟨(order v).toNat,
    (ENat.natCast_toNat (ne_top_of_le_ne_top (by decide) h4)).symm⟩
  have hm3 : 3 ≤ m := by have := hv; unfold IsBranchPoint at this; rw [hm] at this
                         exact_mod_cast this
  have hm4 : m ≤ 4 := by rw [hm] at h4; exact_mod_cast h4
  -- one point in each component of `X \ {v}`
  obtain ⟨S, hSv, hSm, hSinj⟩ := exists_points_of_le_order (le_of_eq hm.symm)
  have hSf : S.Finite := finite_of_encard_eq_coe hSm
  have hcover : ∀ x, x ≠ v →
      ∃ y ∈ S, connectedComponentIn {v}ᶜ x = connectedComponentIn {v}ᶜ y := by
    have himg : connectedComponentIn {v}ᶜ '' S = compsAt v := by
      refine (hSf.image _).eq_of_subset_of_encard_le ?_ ?_
      · rintro _ ⟨y, hy, rfl⟩; exact ⟨y, hSv hy, rfl⟩
      · rw [← order_eq, hm, hSinj.encard_image, hSm]
    intro x hx
    have : connectedComponentIn {v}ᶜ x ∈ compsAt v := ⟨x, hx, rfl⟩
    rw [← himg] at this
    obtain ⟨y, hy, he⟩ := this
    exact ⟨y, hy, he.symm⟩
  set Sf := hSf.toFinset
  have hSfcard : Sf.card = m := by
    have := hSm; rw [hSf.encard_eq_coe_toFinset_card] at this; exact_mod_cast this
  set J : X → Finset X := fun c => Sf.filter fun y => ∀ z ∈ seg v y, dist c z = dist c v
  -- each branch point `c ≠ v` has at least `m - 2` constant arcs
  have hJ : ∀ c, IsBranchPoint c → c ≠ v → m - 2 ≤ (J c).card := by
    intro c hc hcv
    obtain ⟨k, hkS, hck⟩ := hcover c hcv
    have hsub : Sf \ J c ⊆ insert k (Sf.filter fun y => y ≠ k ∧ ¬ ∀ z ∈ seg v y,
        dist c z = dist c v) := by
      intro y hy
      rw [Finset.mem_sdiff, Finset.mem_filter] at hy
      by_cases hyk : y = k
      · exact Finset.mem_insert_self _ _ |> fun h => hyk ▸ h
      · exact Finset.mem_insert_of_mem (Finset.mem_filter.2 ⟨hy.1, hyk, fun h => hy.2 ⟨hy.1, h⟩⟩)
    have hle1 : (Sf.filter fun y => y ≠ k ∧ ¬ ∀ z ∈ seg v y, dist c z = dist c v).card ≤ 1 := by
      rw [Finset.card_le_one]
      intro y hy y' hy'
      rw [Finset.mem_filter, Set.Finite.mem_toFinset] at hy hy'
      by_contra hyy
      have hcy : connectedComponentIn {v}ᶜ c ≠ connectedComponentIn {v}ᶜ y := by
        rw [hck]; exact fun e => hy.2.1 (hSinj hkS hy.1 e).symm
      have hcy' : connectedComponentIn {v}ᶜ c ≠ connectedComponentIn {v}ᶜ y' := by
        rw [hck]; exact fun e => hy'.2.1 (hSinj hkS hy'.1 e).symm
      have hyy' : connectedComponentIn {v}ᶜ y ≠ connectedComponentIn {v}ᶜ y' :=
        fun e => hyy (hSinj hy.1 hy'.1 e)
      push Not at hy hy'
      exact not_two_nonconstant hD h2 hc hcv (hSv hy.1) (hSv hy'.1) hcy hcy' hyy' hy.2.2 hy'.2.2
    have h1 := Finset.card_le_card hsub
    have h2' : (Sf \ J c).card = Sf.card - (J c).card :=
      Finset.card_sdiff_of_subset (Finset.filter_subset _ _)
    have h3 := Finset.card_insert_le k (Sf.filter fun y => y ≠ k ∧ ¬ ∀ z ∈ seg v y,
        dist c z = dist c v)
    have h4' : (J c).card ≤ Sf.card := Finset.card_le_card (Finset.filter_subset _ _)
    omega
  -- different branch points have disjoint sets of constant arcs
  have hdisj : ∀ c c', IsBranchPoint c → IsBranchPoint c' → c ≠ v → c' ≠ v → c ≠ c' →
      Disjoint (J c) (J c') := by
    intro c c' hc hc' hcv hc'v hcc'
    rw [Finset.disjoint_left]
    intro y hy hy'
    rw [Finset.mem_filter, Set.Finite.mem_toFinset] at hy hy'
    exact not_two_constant h2 hcc' (hSv hy.1) hy.2 hy'.2 hcv hc'v
  -- counting
  have hcount : ∀ F : Finset X, (↑F : Set X) ⊆ branchSet X \ {v} → F.card * (m - 2) ≤ m := by
    intro F hF
    have hpd : (↑F : Set X).PairwiseDisjoint J := by
      intro c hc c' hc' hcc'
      exact hdisj c c' (hF hc).1 (hF hc').1 (hF hc).2 (hF hc').2 hcc'
    have hbu : (F.biUnion J).card = ∑ c ∈ F, (J c).card := Finset.card_biUnion hpd
    have hle : (F.biUnion J).card ≤ Sf.card :=
      Finset.card_le_card (Finset.biUnion_subset.2 fun c _ => Finset.filter_subset _ _)
    have hsum : F.card * (m - 2) ≤ ∑ c ∈ F, (J c).card := by
      have := Finset.card_nsmul_le_sum F (fun c => (J c).card) (m - 2)
        (fun c hc => hJ c (hF hc).1 (hF hc).2)
      rwa [smul_eq_mul] at this
    omega
  have hfin : (branchSet X \ {v}).Finite := by
    by_contra hinf
    obtain ⟨F, hF, hFc⟩ :=
      Set.Infinite.exists_subset_card_eq (show (branchSet X \ {v}).Infinite from hinf) (m + 1)
    have := hcount F hF
    rw [hFc] at this
    interval_cases m <;> omega
  have hBfin : (branchSet X).Finite := (hfin.union (finite_singleton v)).subset fun x hx => by
    by_cases hxv : x = v
    · exact Or.inr hxv
    · exact Or.inl ⟨hx, hxv⟩
  have hBcard : (branchSet X).ncard = (branchSet X \ {v}).ncard + 1 := by
    rw [ncard_sdiff_singleton_add_one (show v ∈ branchSet X from hv) hBfin]
  have hmain := hcount hfin.toFinset (by simp)
  rw [← ncard_eq_toFinset_card _ hfin] at hmain
  refine ⟨m, hm, hBfin, ?_, ?_⟩
  · rw [hBcard, Nat.add_sub_cancel, mul_comm]; exact hmain
  · rw [hBcard]; interval_cases m <;> omega

end Core

section Statements

variable {Y : Type u} [MetricSpace Y]

/-- **Corollary 4.6.** A dendrite with `|M(a, b)| ≤ 2` for all distinct `a, b` is a finite
tree. -/
theorem cor_4_6 (hY : IsDendrite Y) (h2 : MidsetsAtMostTwo Y) : IsFiniteTree Y := by
  obtain ⟨⟨hc, hconn, hnt, -⟩, hlc, hD⟩ := hY
  refine ⟨⟨⟨hc, hconn, hnt, inferInstance⟩, hlc, hD⟩, ?_, fun p _ =>
    ne_top_of_le_ne_top (by decide) (lemma_4_4 hD h2 p)⟩
  rcases (branchSet Y).eq_empty_or_nonempty with h | ⟨v, hv⟩
  · rw [show {p : Y | IsBranchPoint p} = ∅ from h]; exact finite_empty
  · obtain ⟨m, -, hfin, -⟩ := theorem_4_5 hD h2 hv; exact hfin

/-- **Theorem C.** Let `Y` be a dendrite with a compatible metric such that `|M(a, b)| ≤ 2` for
all distinct `a, b`. Then every point of `Y` has order at most four. If `Y` has a branch point of
order `m`, then the set `B` of branch points satisfies `(m - 2)(|B| - 1) ≤ m`. In particular
`|B| ≤ 4`, and `Y` is a finite tree. -/
theorem theorem_C (hY : IsDendrite Y) (h2 : MidsetsAtMostTwo Y) :
    (∀ p : Y, order p ≤ 4) ∧
    (∀ v : Y, IsBranchPoint v → ∃ m : ℕ, order v = m ∧
      (m - 2) * ({p : Y | IsBranchPoint p}.ncard - 1) ≤ m) ∧
    {p : Y | IsBranchPoint p}.Finite ∧ {p : Y | IsBranchPoint p}.ncard ≤ 4 ∧
    IsFiniteTree Y := by
  have hft := cor_4_6 hY h2
  obtain ⟨⟨hc, hconn, hnt, -⟩, hlc, hD⟩ := hY
  refine ⟨lemma_4_4 hD h2, fun v hv => ?_, hft.2.1, ?_, hft⟩
  · obtain ⟨m, hm, -, h, -⟩ := theorem_4_5 hD h2 hv; exact ⟨m, hm, h⟩
  · rcases (branchSet Y).eq_empty_or_nonempty with h | ⟨v, hv⟩
    · rw [show {p : Y | IsBranchPoint p} = ∅ from h, ncard_empty]; decide
    · obtain ⟨m, -, -, -, h⟩ := theorem_4_5 hD h2 hv; exact h

end Statements

end TopologyByExample.DoubleMidset

end
end _Consolidated_001

-- Source: DoubleMidset/Edges.lean
section _Consolidated_002

/-!
# Edges of a finite tree

The standing hypotheses on a finite tree are bundled in `TreeHyp`. Edges are handled through
*edge parametrizations* (`IsEdgeParam`): arc parametrizations `γ` with `γ 0, γ 1` vertices and
`γ (0, 1)` free of vertices. Every edge point lies in the open arc of such a parametrization,
which is its open edge (`exists_edgeParam`, `IsEdgeParam.image_Ioo_eq`), and images of open
subintervals are open in `T` (`IsEdgeParam.isOpen_image_Ioo`).

This file also proves the remaining assertions of the paragraph after Lemma 2.7: edge points
have order two, the number of odd-degree vertices is even, in a branched tree every edge has a
branch point as an end, the sum of the degrees is `2(|V| - 1)`, and the tip formula (3).

## Provenance

Adapted from Lucas Alves de Almeida, *The Double Midset Conjecture for Metric Continua*
(preprint, Zenodo doi:10.5281/zenodo.24447758, Palomar `PALOMAR-2026-11-22-000025` v1),
repository https://github.com/LucasAlves8Sp/Double-midset-conjecture-for-metric-continua,
commit `b675cf4ad3986e7ae48e7bebefa9d78e93b98d39`,
file `lean/DoubleMidset/Edges.lean`, released under the Apache License 2.0.
Changes: ported from Lean `v4.35.0-rc2` and Mathlib `v4.35.0-rc2` to this repository's pinned Lean
and Mathlib; namespace `DoubleMidset` moved to `TopologyByExample.DoubleMidset`; `push_neg`
updated to `push Not`; deprecated Mathlib names updated; unused section variables omitted via
`omit ... in`; unused `[DecidableEq α]` dropped from helper lemma `sum_mod_two`; explicit set/type
annotations added for Lean 4.37 elaboration; long lines wrapped to 100 columns; no statement of
the paper changed.

Per the upstream `AI_DISCLOSURE.md`, the upstream Lean code was written by Claude Opus 5.5 at the
request of Lucas Alves de Almeida (the mathematical proof and paper were developed with extensive
assistance from Claude Opus 5.5, ChatGPT Astra 6.2, and ChatGPT Sol 6.1). This port was made by
Antigravity (Google's AI model) working under the direction of David R. MacIver, following Lucas
Wiman's (`lucaswiman`) identification of the formalization; the upstream author has not reviewed
this port.
-/

@[expose] public section

open Set Topology Function Metric

namespace TopologyByExample.DoubleMidset

universe u

/-- The standing hypotheses on a finite tree (besides the instances). -/
structure TreeHyp (T : Type u) [MetricSpace T] : Prop where
  noSCC : ∀ C : Set T, ¬ IsSimpleClosedCurve C
  bfin : (branchSet T).Finite
  bord : ∀ p : T, IsBranchPoint p → order p ≠ ⊤

/-- An *edge parametrization*: an arc parametrization with vertices at `0` and `1` and no vertex
in between. -/
structure IsEdgeParam {T : Type u} [TopologicalSpace T] (γ : ℝ → T) : Prop where
  arc : IsArcParam γ
  end0 : γ 0 ∈ vertices T
  end1 : γ 1 ∈ vertices T
  interior : ∀ t ∈ Ioo (0 : ℝ) 1, γ t ∉ vertices T

variable {T : Type u} [MetricSpace T] [CompactSpace T] [ConnectedSpace T]
  [LocallyConnectedSpace T] [Nontrivial T] (hT : TreeHyp T)
include hT

theorem TreeHyp.vertices_finite : (vertices T).Finite :=
  TopologyByExample.DoubleMidset.vertices_finite hT.noSCC hT.bfin hT.bord

theorem isClosed_vertices : IsClosed (vertices T) := hT.vertices_finite.isClosed

theorem isOpen_openEdge (x : T) : IsOpen (connectedComponentIn (vertices T)ᶜ x) :=
  (isClosed_vertices hT).isOpen_compl.connectedComponentIn

/-- **Edge points have order two.** -/
theorem order_eq_two_of_notMem {x : T} (hx : x ∉ vertices T) : order x = 2 := by
  have hxB : x ∉ branchSet T := fun h => hx (branchSet_subset_vertices h)
  obtain ⟨a, b, hab, hK⟩ := exists_ends hT.noSCC hT.bfin hxB
  have ha := end_mem_vertices_left hT.noSCC hT.bfin hxB hab hK
  have hb := end_mem_vertices_right hT.noSCC hT.bfin hxB hab hK
  exact order_eq_two_of_ne_ends hT.noSCC hxB hab hK (subset_closure (mem_bcomp hxB))
    (fun e => hx (e ▸ ha)) (fun e => hx (e ▸ hb))

/-- Every edge point lies in the open arc of an edge parametrization, which is its open edge. -/
theorem exists_edgeParam {x : T} (hx : x ∉ vertices T) :
    ∃ γ : ℝ → T, ∃ s ∈ Ioo (0 : ℝ) 1, IsEdgeParam γ ∧ γ s = x ∧
      γ '' Ioo 0 1 = connectedComponentIn (vertices T)ᶜ x ∧
      γ '' Icc 0 1 = closure (connectedComponentIn (vertices T)ᶜ x) := by
  have hxB : x ∉ branchSet T := fun h => hx (branchSet_subset_vertices h)
  obtain ⟨a, b, hab, hK⟩ := exists_ends hT.noSCC hT.bfin hxB
  have ha := end_mem_vertices_left hT.noSCC hT.bfin hxB hab hK
  have hb := end_mem_vertices_right hT.noSCC hT.bfin hxB hab hK
  obtain ⟨γ, hγ, hγim, hγ0, hγ1⟩ := (seg_isArcBetween hab).exists_param
  have hW := cc_vertices_eq hT.noSCC hT.bfin hx hab hK
  have hIoo := seg_diff_ends_eq hγ hγim hγ0 hγ1
  have hxW : x ∈ γ '' Ioo 0 1 := by rw [← hIoo, ← hW]; exact mem_connectedComponentIn hx
  obtain ⟨s, hs, rfl⟩ := hxW
  refine ⟨γ, s, hs, ⟨hγ, hγ0 ▸ ha, hγ1 ▸ hb, fun t ht => ?_⟩, rfl, by rw [hW, hIoo], ?_⟩
  · have : γ t ∈ connectedComponentIn (vertices T)ᶜ (γ s) := by rw [hW, hIoo]; exact ⟨t, ht, rfl⟩
    exact connectedComponentIn_subset _ _ this
  · rw [hW, closure_seg_diff_ends hab, hγim]

/-- The open arc of an edge parametrization is the open edge of each of its points, and its
closed arc is an edge. -/
theorem IsEdgeParam.image_Ioo_eq {γ : ℝ → T} (hγ : IsEdgeParam γ) {t : ℝ}
    (ht : t ∈ Ioo (0 : ℝ) 1) : γ '' Ioo 0 1 = connectedComponentIn (vertices T)ᶜ (γ t) := by
  have hx := hγ.interior t ht
  obtain ⟨γ', s, hs, hγ', hγ's, hW', hcl'⟩ := exists_edgeParam hT hx
  -- `γ [0,1]` is the edge of `γ t`
  have hsub : γ '' Ioo 0 1 ⊆ connectedComponentIn (vertices T)ᶜ (γ t) :=
    hγ.arc.isPreconnected_image_Ioo.subset_connectedComponentIn ⟨t, ht, rfl⟩
      (by rintro _ ⟨r, hr, rfl⟩; exact hγ.interior r hr)
  have hsubcl : γ '' Icc 0 1 ⊆ γ' '' Icc 0 1 := by
    rw [hcl']
    calc γ '' Icc 0 1 ⊆ closure (γ '' Ioo 0 1) := by
          rw [← closure_Ioo (zero_ne_one' ℝ)]; exact image_closure_subset_closure_image hγ.arc.1
      _ ⊆ _ := closure_mono hsub
  have hends : ∀ r ∈ ({0, 1} : Set ℝ), γ r = γ' 0 ∨ γ r = γ' 1 := by
    intro r hr
    have hrI : r ∈ Icc (0 : ℝ) 1 := by rcases hr with rfl | rfl <;> norm_num
    obtain ⟨q, hq, hqe⟩ := hsubcl ⟨r, hrI, rfl⟩
    have hV : γ r ∈ vertices T := by
      rcases hr with rfl | rfl
      · exact hγ.end0
      · exact hγ.end1
    rcases eq_or_lt_of_le hq.1 with e | e
    · left; rw [← hqe, ← e]
    rcases eq_or_lt_of_le hq.2 with e' | e'
    · right; rw [← hqe, e']
    exact (hγ'.interior q ⟨e, e'⟩ (hqe ▸ hV)).elim
  have hne : γ 0 ≠ γ 1 := hγ.arc.ne
  have hne' : γ' 0 ≠ γ' 1 := hγ'.arc.ne
  have hseg : γ '' Icc 0 1 = γ' '' Icc 0 1 := by
    have h1 := seg_eq hT.noSCC hγ.arc.isArcBetween
    have h2 := seg_eq hT.noSCC hγ'.arc.isArcBetween
    rcases hends 0 (Or.inl rfl) with e0 | e0 <;> rcases hends 1 (Or.inr rfl) with e1 | e1
    · exact (hne (e0.trans e1.symm)).elim
    · rw [← h1, ← h2, e0, e1]
    · rw [← h1, ← h2, e0, e1, seg_symm hT.noSCC]
    · exact (hne (e0.trans e1.symm)).elim
  -- the open arcs agree
  refine Subset.antisymm hsub fun y hy => ?_
  have hyV : y ∉ vertices T := connectedComponentIn_subset _ _ hy
  rw [← hW'] at hy
  have : y ∈ γ '' Icc 0 1 := hseg ▸ image_mono Ioo_subset_Icc_self hy
  obtain ⟨r, hr, rfl⟩ := this
  refine ⟨r, ⟨lt_of_le_of_ne hr.1 fun e => hyV (e ▸ hγ.end0), lt_of_le_of_ne hr.2
    fun e => hyV (e ▸ hγ.end1)⟩, rfl⟩

/-- The closed arc of an edge parametrization is an edge. -/
theorem IsEdgeParam.isEdge {γ : ℝ → T} (hγ : IsEdgeParam γ) : IsEdge (γ '' Icc 0 1) := by
  refine ⟨_, ⟨γ (1 / 2), hγ.interior _ ⟨by norm_num, by norm_num⟩, rfl⟩, ?_⟩
  rw [← hγ.image_Ioo_eq hT ⟨by norm_num, by norm_num⟩]
  apply Subset.antisymm
  · calc γ '' Icc 0 1 = γ '' closure (Ioo 0 1) := by rw [closure_Ioo (zero_ne_one' ℝ)]
      _ ⊆ closure (γ '' Ioo 0 1) := image_closure_subset_closure_image hγ.arc.1
  · exact closure_minimal (image_mono Ioo_subset_Icc_self) hγ.arc.isCompact_image.isClosed

omit hT [CompactSpace T] [ConnectedSpace T] [LocallyConnectedSpace T] [Nontrivial T] in
/-- The image of an open subinterval under an arc parametrization, intersected with the open
arc, is the open arc minus two compact pieces. -/
theorem IsArcParam.image_Ioo_eq_diff {γ : ℝ → T} (hγ : IsArcParam γ) {c d : ℝ} (hc : 0 ≤ c)
    (hcd : c < d) (hd : d ≤ 1) :
    γ '' Ioo c d = γ '' Ioo 0 1 \ (γ '' Icc 0 c ∪ γ '' Icc d 1) := by
  ext y; constructor
  · rintro ⟨t, ht, rfl⟩
    refine ⟨⟨t, ⟨hc.trans_lt ht.1, ht.2.trans_le hd⟩, rfl⟩, ?_⟩
    have ht1 : t ∈ Icc (0 : ℝ) 1 := ⟨(hc.trans_lt ht.1).le, (ht.2.trans_le hd).le⟩
    rintro (⟨r, hr, hre⟩ | ⟨r, hr, hre⟩)
    · have := hγ.2 ⟨hr.1, hr.2.trans (hcd.le.trans hd)⟩ ht1 hre
      linarith [hr.2, ht.1]
    · have := hγ.2 ⟨(hc.trans hcd.le).trans hr.1, hr.2⟩ ht1 hre
      linarith [hr.1, ht.2]
  · rintro ⟨⟨t, ht, rfl⟩, hy⟩
    refine ⟨t, ⟨?_, ?_⟩, rfl⟩
    · by_contra h; push Not at h; exact hy (Or.inl ⟨t, ⟨ht.1.le, h⟩, rfl⟩)
    · by_contra h; push Not at h; exact hy (Or.inr ⟨t, ⟨h, ht.2.le⟩, rfl⟩)

/-- Images of open subintervals under an edge parametrization are open in `T`. -/
theorem IsEdgeParam.isOpen_image_Ioo {γ : ℝ → T} (hγ : IsEdgeParam γ) {c d : ℝ} (hc : 0 ≤ c)
    (hd : d ≤ 1) : IsOpen (γ '' Ioo c d) := by
  rcases le_or_gt d c with hdc | hcd
  · rw [Ioo_eq_empty (not_lt.2 hdc), image_empty]; exact isOpen_empty
  rw [hγ.arc.image_Ioo_eq_diff hc hcd hd, hγ.image_Ioo_eq hT ⟨by norm_num, by norm_num⟩
    (t := 1 / 2)]
  exact (isOpen_openEdge hT _).sdiff
    ((hγ.arc.isCompact_image).union (hγ.arc.isCompact_image)).isClosed

/-- The degree of a vertex: its order, as a natural number. -/
noncomputable def degree {X : Type u} [TopologicalSpace X] (x : X) : ℕ := (order x).toNat

theorem TreeHyp.edges_finite : {ℓ : Set T | IsEdge ℓ}.Finite :=
  TopologyByExample.DoubleMidset.edges_finite hT.noSCC hT.bfin hT.bord

open Classical in
/-- The degree of a vertex is its number of edges. -/
theorem degree_eq_card {u : T} (hu : u ∈ vertices T) :
    degree u = (hT.edges_finite.toFinset.filter (u ∈ ·)).card := by
  have h := order_eq_encard_edges hT.noSCC hT.bfin hT.bord hu
  have hfin : {ℓ : Set T | IsEdge ℓ ∧ u ∈ ℓ}.Finite :=
    hT.edges_finite.subset fun ℓ hℓ => hℓ.1
  have : {ℓ : Set T | IsEdge ℓ ∧ u ∈ ℓ} = ↑(hT.edges_finite.toFinset.filter (u ∈ ·)) := by
    ext ℓ; simp only [mem_ofPred_eq, Finset.coe_filter, Finite.mem_toFinset]
  rw [degree, h, this, encard_coe_eq_coe_finsetCard]; rfl

theorem order_eq_degree {u : T} (hu : u ∈ vertices T) : order u = degree u := by
  rw [degree, ENat.natCast_toNat]
  rw [order_eq_encard_edges hT.noSCC hT.bfin hT.bord hu]
  exact (hT.edges_finite.subset (t := {ℓ : Set T | IsEdge ℓ ∧ u ∈ ℓ})
    fun _ hℓ => hℓ.1).encard_lt_top.ne

omit hT in
/-- Parity of a sum. -/
theorem sum_mod_two {α : Type*} (s : Finset α) (f : α → ℕ) :
    (∑ x ∈ s, f x) % 2 = (s.filter fun x => Odd (f x)).card % 2 := by
  classical
  induction s using Finset.induction_on with
  | empty => simp only [Finset.sum_empty, Nat.zero_mod, Finset.filter_empty, Finset.card_empty]
  | insert a s ha ih =>
    rw [Finset.sum_insert ha, Finset.filter_insert]
    by_cases hodd : Odd (f a)
    · rw [ite_eq_left hodd, Finset.card_insert_of_notMem (fun h => ha (Finset.mem_filter.1 h).1)]
      obtain ⟨k, hk⟩ := hodd; omega
    · rw [ite_eq_right hodd]
      rw [Nat.not_odd_iff_even] at hodd; obtain ⟨k, hk⟩ := hodd; omega

/-- **The handshake identity.** The degrees of the vertices sum to twice the number of
edges. -/
theorem sum_degree :
    ∑ u ∈ hT.vertices_finite.toFinset, degree u = 2 * hT.edges_finite.toFinset.card := by
  classical
  set Vf := hT.vertices_finite.toFinset
  set Ef := hT.edges_finite.toFinset
  have h1 : ∑ u ∈ Vf, degree u = ∑ u ∈ Vf, ∑ ℓ ∈ Ef, if u ∈ ℓ then 1 else 0 := by
    refine Finset.sum_congr rfl fun u hu => ?_
    rw [degree_eq_card hT ((Set.Finite.mem_toFinset _).1 hu), Finset.card_filter]
  have h2 : ∀ ℓ ∈ Ef, (∑ u ∈ Vf, if u ∈ ℓ then 1 else 0) = 2 := by
    intro ℓ hℓ
    rw [← Finset.card_filter]
    obtain ⟨a, b, hab, -, hV⟩ := edge_isArc hT.noSCC hT.bfin (hT.edges_finite.mem_toFinset.1 hℓ)
    have : Vf.filter (· ∈ ℓ) = {a, b} := by
      ext u
      simp only [Finset.mem_filter, Set.Finite.mem_toFinset, Finset.mem_insert,
        Finset.mem_singleton, Vf]
      constructor
      · rintro ⟨huV, huℓ⟩
        have : u ∈ ℓ ∩ vertices T := ⟨huℓ, huV⟩
        rw [hV] at this; exact this
      · intro h
        have : u ∈ ({a, b} : Set T) := h
        rw [← hV] at this; exact ⟨this.2, this.1⟩
    rw [this, Finset.card_pair hab]
  rw [h1, Finset.sum_comm, Finset.sum_congr rfl h2, Finset.sum_const, smul_eq_mul, mul_comm]

/-- The degrees sum to `2(|V| - 1)`. -/
theorem sum_degree' :
    ∑ u ∈ hT.vertices_finite.toFinset, degree u = 2 * ((vertices T).ncard - 1) := by
  rw [sum_degree hT, ← ncard_eq_toFinset_card _ hT.edges_finite,
    ← ncard_edges_add_one hT.noSCC hT.bfin hT.bord, Nat.add_sub_cancel]

/-- **The number of odd-degree vertices is even.** -/
theorem even_ncard_oddVertices : Even (oddVertices T).ncard := by
  classical
  have h := sum_mod_two hT.vertices_finite.toFinset degree
  rw [sum_degree hT, Nat.mul_mod_right] at h
  have hodd : oddVertices T = ↑(hT.vertices_finite.toFinset.filter fun u => Odd (degree u)) := by
    ext u
    simp only [oddVertices, mem_ofPred_eq, Finset.coe_filter, Set.Finite.mem_toFinset]
    constructor
    · rintro ⟨hu, n, hn, hodd⟩
      refine ⟨hu, ?_⟩
      rw [degree, hn]; exact hodd
    · rintro ⟨hu, hodd⟩
      exact ⟨hu, degree u, order_eq_degree hT hu, hodd⟩
  rw [hodd, ncard_coe_finset, Nat.even_iff]; omega

/-- In a branched finite tree every edge has an end that is a branch point. -/
theorem edge_has_branch_end (hbr : (branchSet T).Nonempty) {ℓ : Set T} (hℓ : IsEdge ℓ) :
    ∃ a b : T, a ≠ b ∧ seg a b = ℓ ∧ ℓ ∩ vertices T = {a, b} ∧ IsBranchPoint a := by
  obtain ⟨x, hx, rfl⟩ := (isEdge_iff hT.noSCC hT.bfin).1 hℓ
  obtain ⟨a, b, hab, hK⟩ := exists_ends hT.noSCC hT.bfin hx
  obtain ⟨a', b', hab', hK', hV⟩ := edge_isArc hT.noSCC hT.bfin hℓ
  -- if neither end is a branch point, the component is clopen
  by_cases ha : a ∈ branchSet T
  · refine ⟨a, b, hab, hK, ?_, ha⟩
    have h1 := (edge_isArc hT.noSCC hT.bfin hℓ)
    have e : seg a' b' = seg a b := hK'.trans hK.symm
    rw [hV]
    have ha'' : a ∈ closure (bcomp x) ∩ vertices T :=
      ⟨end_mem_closure_left hK,
        end_mem_vertices_left hT.noSCC hT.bfin hx hab hK⟩
    have hb'' : b ∈ closure (bcomp x) ∩ vertices T :=
      ⟨end_mem_closure_right hT.noSCC hK,
        end_mem_vertices_right hT.noSCC hT.bfin hx hab hK⟩
    rw [hV] at ha'' hb''
    ext y; simp only [mem_insert_iff, mem_singleton_iff]
    rcases ha'' with rfl | rfl <;> rcases hb'' with rfl | rfl
    · exact (hab rfl).elim
    · rfl
    · constructor <;> rintro (h | h) <;> simp [h]
    · exact (hab rfl).elim
  by_cases hb : b ∈ branchSet T
  · refine ⟨b, a, hab.symm, by rw [seg_symm hT.noSCC]; exact hK, ?_, hb⟩
    have ha'' : a ∈ closure (bcomp x) ∩ vertices T :=
      ⟨end_mem_closure_left hK,
        end_mem_vertices_left hT.noSCC hT.bfin hx hab hK⟩
    have hb'' : b ∈ closure (bcomp x) ∩ vertices T :=
      ⟨end_mem_closure_right hT.noSCC hK,
        end_mem_vertices_right hT.noSCC hT.bfin hx hab hK⟩
    rw [hV] at ha'' hb'' ⊢
    ext y; simp only [mem_insert_iff, mem_singleton_iff]
    rcases ha'' with rfl | rfl <;> rcases hb'' with rfl | rfl
    · exact (hab rfl).elim
    · constructor <;> rintro (h | h) <;> simp [h]
    · rfl
    · exact (hab rfl).elim
  exfalso
  have hcl : closure (bcomp x) ⊆ bcomp x := by
    intro y hy
    by_contra hyW
    have hyB : y ∈ branchSet T := by
      by_contra h; exact hyW (mem_bcomp_of_mem_closure hx hy h)
    by_cases hya : y = a
    · exact ha (hya ▸ hyB)
    by_cases hyb : y = b
    · exact hb (hyb ▸ hyB)
    exact hyW (mem_bcomp_of_ne_ends hT.noSCC hx hab hK hy hya hyb)
  have := IsClopen.eq_univ ⟨closure_subset_iff_isClosed.1 hcl, isOpen_bcomp hT.bfin x⟩
    ⟨x, mem_bcomp hx⟩
  obtain ⟨v, hv⟩ := hbr
  exact bcomp_subset x (this ▸ mem_univ v) hv

/-- **The tip formula (3)**: `t = 2 + ∑_{u branch point} (deg u - 2)`. -/
theorem tips_formula :
    {p : T | IsTip p}.ncard = 2 + ∑ u ∈ hT.bfin.toFinset, (degree u - 2) := by
  classical
  have htf : {p : T | IsTip p}.Finite := hT.vertices_finite.subset fun p hp => Or.inl hp
  set Vf := hT.vertices_finite.toFinset
  set Bf := hT.bfin.toFinset
  set Tf := htf.toFinset
  have hVsplit : Vf = Tf ∪ Bf := by
    ext u; simp only [Finset.mem_union, Set.Finite.mem_toFinset, Vf, Tf, Bf]; rfl
  have hdisj : Disjoint Tf Bf := by
    rw [Finset.disjoint_left]
    intro u hu hu'
    simp only [Set.Finite.mem_toFinset, Tf, Bf] at hu hu'
    have h' : (3 : ℕ∞) ≤ 1 := (show order u = 1 from hu) ▸ hu'
    exact absurd h' (by decide)
  have hsum : ∑ u ∈ Vf, degree u = 2 * ((vertices T).ncard - 1) := sum_degree' hT
  rw [hVsplit, Finset.sum_union hdisj] at hsum
  have htips : ∑ u ∈ Tf, degree u = Tf.card := by
    rw [Finset.card_eq_sum_ones]
    refine Finset.sum_congr rfl fun u hu => ?_
    simp only [Set.Finite.mem_toFinset, Tf] at hu
    rw [degree, show order u = 1 from hu]; rfl
  have hVcard : (vertices T).ncard = Tf.card + Bf.card := by
    rw [ncard_eq_toFinset_card _ hT.vertices_finite, show hT.vertices_finite.toFinset = Tf ∪ Bf
      from hVsplit, Finset.card_union_of_disjoint hdisj]
  have hge : ∀ u ∈ Bf, 3 ≤ degree u := by
    intro u hu
    simp only [Set.Finite.mem_toFinset, Bf] at hu
    have h3 : (3 : ℕ∞) ≤ order u := hu
    rw [order_eq_degree hT (Or.inr hu)] at h3; exact_mod_cast h3
  have hsub : ∑ u ∈ Bf, (degree u - 2) + 2 * Bf.card = ∑ u ∈ Bf, degree u := by
    rw [Finset.card_eq_sum_ones, Finset.mul_sum, ← Finset.sum_add_distrib]
    refine Finset.sum_congr rfl fun u hu => ?_
    have := hge u hu; omega
  rw [htips, hVcard] at hsum
  rw [ncard_eq_toFinset_card _ htf]
  change Tf.card = _
  have hBpos : 0 < Tf.card + Bf.card := by
    by_contra h0
    push Not at h0
    have : (vertices T).ncard = 0 := by omega
    -- a finite tree has at least two vertices
    have hne := sum_degree hT
    have hE : 0 < hT.edges_finite.toFinset.card := by
      rw [Finset.card_pos]
      obtain ⟨y⟩ := (inferInstance : Nonempty T)
      obtain ⟨ℓ, hℓ, -⟩ : y ∈ ⋃₀ {ℓ : Set T | IsEdge ℓ} := by
        rw [sUnion_edges hT.noSCC hT.bfin hT.bord]; exact mem_univ y
      exact ⟨ℓ, (Set.Finite.mem_toFinset _).2 hℓ⟩
    have := ncard_edges_add_one hT.noSCC hT.bfin hT.bord
    rw [ncard_eq_toFinset_card _ hT.edges_finite] at this
    omega
  omega

end TopologyByExample.DoubleMidset

end
end _Consolidated_002

-- Source: DoubleMidset/ParamParity.lean
section _Consolidated_003

/-!
# Sign changes of a real function on an interval

`IsParamCrossing h s`: `s` is a zero of `h` at which `h` changes sign; `IsParamTouch h s`: a zero
at which the sign is the same on both sides. The main result (`param_parity`): if `h` is
continuous on `[α, β]` with finitely many zeros there and none at the ends, the number of sign
changes in `(α, β)` has the parity of `[h α < 0] + [h β < 0]`. This is the edge-by-edge count in
the proof of Lemma 5.4.

## Provenance

Adapted from Lucas Alves de Almeida, *The Double Midset Conjecture for Metric Continua*
(preprint, Zenodo doi:10.5281/zenodo.24447758, Palomar `PALOMAR-2026-11-22-000025` v1),
repository https://github.com/LucasAlves8Sp/Double-midset-conjecture-for-metric-continua,
commit `b675cf4ad3986e7ae48e7bebefa9d78e93b98d39`,
file `lean/DoubleMidset/ParamParity.lean`, released under the Apache License 2.0.
Changes: ported from Lean `v4.35.0-rc2` and Mathlib `v4.35.0-rc2` to this repository's pinned Lean
and Mathlib; namespace `DoubleMidset` moved to `TopologyByExample.DoubleMidset`; `push_neg`
updated to `push Not`; deprecated Mathlib names updated; long lines wrapped to 100 columns; no
statement of the paper changed.

Per the upstream `AI_DISCLOSURE.md`, the upstream Lean code was written by Claude Opus 5.5 at the
request of Lucas Alves de Almeida (the mathematical proof and paper were developed with extensive
assistance from Claude Opus 5.5, ChatGPT Astra 6.2, and ChatGPT Sol 6.1). This port was made by
Antigravity (Google's AI model) working under the direction of David R. MacIver, following Lucas
Wiman's (`lucaswiman`) identification of the formalization; the upstream author has not reviewed
this port.
-/

@[expose] public section

open Set Topology Function Metric Filter

namespace TopologyByExample.DoubleMidset

/-- `s` is a zero of `h` at which `h` changes sign. -/
def IsParamCrossing (h : ℝ → ℝ) (s : ℝ) : Prop :=
  h s = 0 ∧ ∃ ε > 0, ∀ t ∈ Ioo (s - ε) s, ∀ t' ∈ Ioo s (s + ε), h t * h t' < 0

/-- `s` is a zero of `h` with the same sign of `h` on both sides. -/
def IsParamTouch (h : ℝ → ℝ) (s : ℝ) : Prop :=
  h s = 0 ∧ ∃ ε > 0, ∀ t ∈ Ioo (s - ε) s, ∀ t' ∈ Ioo s (s + ε), 0 < h t * h t'

/-- A continuous function without zeros on a preconnected set has a constant sign there. -/
theorem const_sign {h : ℝ → ℝ} {S : Set ℝ} (hS : IsPreconnected S) (hc : ContinuousOn h S)
    (h0 : ∀ x ∈ S, h x ≠ 0) : ∀ x ∈ S, ∀ y ∈ S, 0 < h x * h y := by
  intro x hx y hy
  by_contra hneg
  push Not at hneg
  rcases le_total (h x) 0 with hx0 | hx0
  · have hy0 : 0 ≤ h y := by
      by_contra hy0; push Not at hy0
      have := mul_pos_of_neg_of_neg (lt_of_le_of_ne hx0 (h0 x hx)) hy0; linarith
    obtain ⟨z, hz, hz0⟩ := hS.intermediate_value hx hy hc ⟨hx0, hy0⟩
    exact h0 z hz hz0
  · have hy0 : h y ≤ 0 := by
      by_contra hy0; push Not at hy0
      have := mul_pos (lt_of_le_of_ne hx0 (Ne.symm (h0 x hx))) hy0; linarith
    obtain ⟨z, hz, hz0⟩ := hS.intermediate_value hy hx hc ⟨hy0, hx0⟩
    exact h0 z hz hz0

theorem mul_pos_iff_same {a b : ℝ} (ha : a ≠ 0) (hb : b ≠ 0) :
    0 < a * b ↔ (a < 0 ↔ b < 0) := by
  rcases lt_or_gt_of_ne ha with ha | ha <;> rcases lt_or_gt_of_ne hb with hb | hb
  · exact ⟨fun _ => ⟨fun _ => hb, fun _ => ha⟩, fun _ => mul_pos_of_neg_of_neg ha hb⟩
  · exact ⟨fun h => absurd h (not_lt.2 (mul_neg_of_neg_of_pos ha hb).le),
      fun h => absurd (h.1 ha) (not_lt.2 hb.le)⟩
  · exact ⟨fun h => absurd h (not_lt.2 (mul_neg_of_pos_of_neg ha hb).le),
      fun h => absurd (h.2 hb) (not_lt.2 ha.le)⟩
  · exact ⟨fun _ => ⟨fun h => absurd h (not_lt.2 ha.le), fun h => absurd h (not_lt.2 hb.le)⟩,
      fun _ => mul_pos ha hb⟩

/-- **Parity of sign changes on an interval.** -/
theorem param_parity {h : ℝ → ℝ} :
    ∀ (n : ℕ) {α β : ℝ}, α < β → ContinuousOn h (Icc α β) →
      {s | s ∈ Icc α β ∧ h s = 0}.Finite → {s | s ∈ Icc α β ∧ h s = 0}.ncard = n →
      h α ≠ 0 → h β ≠ 0 →
      ({s | s ∈ Ioo α β ∧ IsParamCrossing h s}.ncard + (if h α < 0 then 1 else 0) +
        (if h β < 0 then 1 else 0)) % 2 = 0 := by
  intro n
  induction n using Nat.strong_induction_on with
  | _ n ih =>
  intro α β hαβ hc hfin hcard hα hβ
  set Z := {s | s ∈ Icc α β ∧ h s = 0}
  have hcrossZ : ∀ s ∈ Ioo α β, IsParamCrossing h s → s ∈ Z := fun s hs hcr =>
    ⟨Ioo_subset_Icc_self hs, hcr.1⟩
  rcases Z.eq_empty_or_nonempty with hZ | hZne
  · -- constant sign
    have h0 : ∀ x ∈ Icc α β, h x ≠ 0 := fun x hx hx0 => by
      have : x ∈ Z := ⟨hx, hx0⟩; rw [hZ] at this; exact this
    have hcr : {s | s ∈ Ioo α β ∧ IsParamCrossing h s} = ∅ := by
      ext s; simp only [mem_ofPred_eq, mem_empty_iff_false, iff_false, not_and]
      intro hs hcr; exact h0 s (Ioo_subset_Icc_self hs) hcr.1
    have hsame := (mul_pos_iff_same hα hβ).1 (const_sign isPreconnected_Icc hc h0 α
      ⟨le_rfl, hαβ.le⟩ β ⟨hαβ.le, le_rfl⟩)
    rw [hcr, ncard_empty]
    by_cases h1 : h α < 0
    · rw [ite_eq_left h1, ite_eq_left (hsame.1 h1)]
    · rw [ite_eq_right h1, ite_eq_right (fun h2 => h1 (hsame.2 h2))]
  · -- the largest zero `z`, and a point `w` between the previous zero (or `α`) and `z`
    have hZc : IsCompact Z := hfin.isCompact
    set z := sSup Z
    have hzZ : z ∈ Z := hZc.sSup_mem hZne
    have hzmax : ∀ s ∈ Z, s ≤ z := fun s hs => le_csSup hZc.bddAbove hs
    have hzα : α < z := lt_of_le_of_ne hzZ.1.1 fun e => hα (e ▸ hzZ.2)
    have hzβ : z < β := lt_of_le_of_ne hzZ.1.2 fun e => hβ (e.symm ▸ hzZ.2)
    set Z' := Z \ {z}
    have hZ'f : Z'.Finite := hfin.subset sdiff_subset
    set m := sSup (insert α Z')
    have hmZ : m ∈ insert α Z' := (hZ'f.insert α).isCompact.sSup_mem (insert_nonempty _ _)
    have hmmax : ∀ s ∈ insert α Z', s ≤ m := fun s hs =>
      le_csSup (hZ'f.insert α).isCompact.bddAbove hs
    have hmz : m < z := by
      rcases hmZ with e | ⟨hm, hmz⟩
      · rw [e]; exact hzα
      · exact lt_of_le_of_ne (hzmax m hm) hmz
    have hαm : α ≤ m := hmmax α (mem_insert _ _)
    set w := (m + z) / 2
    have hmw : m < w := by simp only [w]; linarith
    have hwz : w < z := by simp only [w]; linarith
    -- no zeros in `(m, z)` and `(z, β]`
    have hnoz1 : ∀ x ∈ Ioo m z, h x ≠ 0 := by
      intro x hx hx0
      have hxZ : x ∈ Z := ⟨⟨hαm.trans hx.1.le, hx.2.le.trans hzβ.le⟩, hx0⟩
      have := hmmax x (mem_insert_of_mem _ ⟨hxZ, fun e => hx.2.ne (mem_singleton_iff.1 e)⟩)
      linarith [hx.1]
    have hnoz2 : ∀ x ∈ Ioc z β, h x ≠ 0 := by
      intro x hx hx0
      have := hzmax x ⟨⟨hzα.le.trans hx.1.le, hx.2⟩, hx0⟩; linarith [hx.1]
    have hw0 : h w ≠ 0 := hnoz1 w ⟨hmw, hwz⟩
    -- induction hypothesis on `[α, w]`
    have hZw : {s | s ∈ Icc α w ∧ h s = 0} = Z' := by
      ext s; constructor
      · rintro ⟨hs, hs0⟩
        refine ⟨⟨⟨hs.1, hs.2.trans (hwz.trans hzβ).le⟩, hs0⟩, fun e => ?_⟩
        rw [mem_singleton_iff] at e; linarith [hs.2]
      · rintro ⟨⟨hs, hs0⟩, hsz⟩
        have := hmmax s (mem_insert_of_mem _ ⟨⟨hs, hs0⟩, hsz⟩)
        exact ⟨⟨hs.1, this.trans hmw.le⟩, hs0⟩
    have hcardZ' : Z'.ncard < n := by
      rw [← hcard]; exact ncard_lt_ncard (sdiff_singleton_ssubset.2 hzZ) hfin
    have hIH := ih _ hcardZ' (hαm.trans_lt hmw) (hc.mono (Icc_subset_Icc le_rfl
      (hwz.trans hzβ).le)) (hZw ▸ hZ'f) (by rw [hZw]) hα hw0
    -- the crossings in `(α, β)` are those in `(α, w)`, plus `z` if it is one
    have hz_iff : IsParamCrossing h z ↔ h w * h β < 0 := by
      have hs1 := const_sign isPreconnected_Ioo (hc.mono fun x hx =>
        ⟨hαm.trans hx.1.le, hx.2.le.trans hzβ.le⟩) hnoz1
      have hs2 := const_sign isPreconnected_Ioc (hc.mono fun x hx =>
        ⟨hzα.le.trans hx.1.le, hx.2⟩) hnoz2
      constructor
      · rintro ⟨-, ε, hε, hside⟩
        set t := max w (z - ε / 2)
        set t' := min β (z + ε / 2)
        have ht : t ∈ Ioo (z - ε) z := ⟨lt_max_of_lt_right (by linarith), max_lt hwz (by linarith)⟩
        have ht' : t' ∈ Ioo z (z + ε) := ⟨lt_min hzβ (by linarith), min_lt_of_right_lt
          (by linarith)⟩
        have h1 := hside t ht t' ht'
        have h2 := hs1 w ⟨hmw, hwz⟩ t ⟨hmw.trans_le (le_max_left _ _), ht.2⟩
        have h3 := hs2 t' ⟨ht'.1, min_le_left _ _⟩ β ⟨hzβ, le_rfl⟩
        nlinarith [sq_nonneg (h t), sq_nonneg (h t'), mul_pos h2 h3]
      · intro hneg
        refine ⟨hzZ.2, min (z - m) (β - z), lt_min (by linarith) (by linarith), ?_⟩
        intro t ht t' ht'
        have h2 := hs1 w ⟨hmw, hwz⟩ t ⟨by linarith [ht.1, min_le_left (z - m) (β - z)], ht.2⟩
        have h3 := hs2 t' ⟨ht'.1, by linarith [ht'.2, min_le_right (z - m) (β - z)]⟩ β
          ⟨hzβ, le_rfl⟩
        nlinarith [sq_nonneg (h w), sq_nonneg (h β), mul_pos h2 h3]
    have hcrossings : {s | s ∈ Ioo α β ∧ IsParamCrossing h s} =
        {s | s ∈ Ioo α w ∧ IsParamCrossing h s} ∪
          (if h w * h β < 0 then {z} else ∅) := by
      ext s; constructor
      · rintro ⟨hs, hcr⟩
        by_cases hsz : s = z
        · subst hsz; right; rw [ite_eq_left (hz_iff.1 hcr)]; rfl
        · left
          have hsZ' : s ∈ Z' := ⟨hcrossZ s hs hcr, hsz⟩
          have := hmmax s (mem_insert_of_mem _ hsZ')
          exact ⟨⟨hs.1, this.trans_lt hmw⟩, hcr⟩
      · rintro (⟨hs, hcr⟩ | hs)
        · exact ⟨⟨hs.1, hs.2.trans (hwz.trans hzβ)⟩, hcr⟩
        · split_ifs at hs with hneg
          · rw [mem_singleton_iff.1 hs]; exact ⟨⟨hzα, hzβ⟩, hz_iff.2 hneg⟩
          · exact hs.elim
    have hdisj : Disjoint {s | s ∈ Ioo α w ∧ IsParamCrossing h s}
        (if h w * h β < 0 then ({z} : Set ℝ) else ∅) := by
      split_ifs
      · rw [disjoint_singleton_right]; rintro ⟨hz, -⟩; exact (lt_asymm hz.2 hwz).elim
      · exact disjoint_empty _
    have hZwf : {s | s ∈ Icc α w ∧ h s = 0}.Finite := by rw [hZw]; exact hZ'f
    have hfinw : {s | s ∈ Ioo α w ∧ IsParamCrossing h s}.Finite :=
      hZwf.subset fun s ⟨hs, hcr⟩ => ⟨Ioo_subset_Icc_self hs, hcr.1⟩
    rw [hcrossings, ncard_union_eq hdisj hfinw (by split_ifs <;> simp)]
    have hsame : 0 < h w * h β ∨ h w * h β < 0 := by
      rcases lt_trichotomy (h w * h β) 0 with h' | h' | h'
      · exact Or.inr h'
      · exact absurd h' (mul_ne_zero hw0 hβ)
      · exact Or.inl h'
    rcases hsame with hpos | hneg
    · rw [ite_eq_right (not_lt.2 hpos.le), ncard_empty, add_zero]
      have := (mul_pos_iff_same hw0 hβ).1 hpos
      by_cases hw' : h w < 0
      · rw [ite_eq_left hw'] at hIH; rw [ite_eq_left (this.1 hw')]; omega
      · rw [ite_eq_right hw'] at hIH; rw [ite_eq_right (fun h' => hw' (this.2 h'))]; omega
    · rw [ite_eq_left hneg, ncard_singleton]
      have : ¬ (h w < 0 ↔ h β < 0) := fun hh =>
        absurd hneg (not_lt.2 ((mul_pos_iff_same hw0 hβ).2 hh).le)
      by_cases hw' : h w < 0
      · rw [ite_eq_left hw'] at hIH
        rw [ite_eq_right (fun h' => this ⟨fun _ => h', fun _ => hw'⟩)]; omega
      · rw [ite_eq_right hw'] at hIH
        rw [ite_eq_left (show h β < 0 by by_contra h'; exact this ⟨fun h'' => (hw' h'').elim,
          fun h'' => (h' h'').elim⟩)]
        omega

end TopologyByExample.DoubleMidset

end
end _Consolidated_003

-- Source: DoubleMidset/Crossing.lean
section _Consolidated_004

/-!
# Crossings and touches (Definition 5.3)

* `IsCrossing.along`, `IsTouch.along`: along any arc through a crossing (touch) `y`, the function
  changes (keeps) its sign at `y`. The two sides of the arc lie in different components of
  `T \ {y}` (Lemma 2.4), hence in different components of `J \ {y}`.
* `isCrossing_of_param`, `isTouch_of_param`: a sign change (no sign change) at an isolated zero
  along an edge parametrization makes the point a crossing (touch); the open arc `J` is the image
  of a small parameter interval.
* `isCrossing_or_isTouch`: an isolated zero at an edge point is a crossing or a touch, and not
  both (`not_isCrossing_and_isTouch`).

## Provenance

Adapted from Lucas Alves de Almeida, *The Double Midset Conjecture for Metric Continua*
(preprint, Zenodo doi:10.5281/zenodo.24447758, Palomar `PALOMAR-2026-11-22-000025` v1),
repository https://github.com/LucasAlves8Sp/Double-midset-conjecture-for-metric-continua,
commit `b675cf4ad3986e7ae48e7bebefa9d78e93b98d39`,
file `lean/DoubleMidset/Crossing.lean`, released under the Apache License 2.0.
Changes: ported from Lean `v4.35.0-rc2` and Mathlib `v4.35.0-rc2` to this repository's pinned Lean
and Mathlib; namespace `DoubleMidset` moved to `TopologyByExample.DoubleMidset`; `push_neg`
updated to `push Not`; deprecated Mathlib names updated; numeric subtype projections replaced by
`.val`/`.property`; unused section variables omitted via `omit ... in`; long lines wrapped to 100
columns; no statement of the paper changed.

Per the upstream `AI_DISCLOSURE.md`, the upstream Lean code was written by Claude Opus 5.5 at the
request of Lucas Alves de Almeida (the mathematical proof and paper were developed with extensive
assistance from Claude Opus 5.5, ChatGPT Astra 6.2, and ChatGPT Sol 6.1). This port was made by
Antigravity (Google's AI model) working under the direction of David R. MacIver, following Lucas
Wiman's (`lucaswiman`) identification of the formalization; the upstream author has not reviewed
this port.
-/

@[expose] public section

open Set Topology Function Metric Filter

namespace TopologyByExample.DoubleMidset

universe u

/-- Open intervals are homeomorphic. -/
theorem nonempty_homeomorph_Ioo {a b c d : ℝ} (hab : a < b) (hcd : c < d) :
    Nonempty (Ioo a b ≃ₜ Ioo c d) := by
  have hba : 0 < b - a := by linarith
  have hdc : 0 < d - c := by linarith
  let f : Ioo a b → Ioo c d := fun x => ⟨c + (x - a) / (b - a) * (d - c), by
    obtain ⟨x, hx1, hx2⟩ := x
    have h1 : 0 < (x - a) / (b - a) := div_pos (by linarith) hba
    have h2 : (x - a) / (b - a) < 1 := (div_lt_one hba).2 (by linarith)
    constructor <;> nlinarith⟩
  let g : Ioo c d → Ioo a b := fun y => ⟨a + (y - c) / (d - c) * (b - a), by
    obtain ⟨y, hy1, hy2⟩ := y
    have h1 : 0 < (y - c) / (d - c) := div_pos (by linarith) hdc
    have h2 : (y - c) / (d - c) < 1 := (div_lt_one hdc).2 (by linarith)
    constructor <;> nlinarith⟩
  have hfg : ∀ x, g (f x) = x := fun x => by
    apply Subtype.ext; simp only [f, g]; field_simp; ring
  have hgf : ∀ y, f (g y) = y := fun y => by
    apply Subtype.ext; simp only [f, g]; field_simp; ring
  have hfc : Continuous f := Continuous.subtype_mk (continuous_const.add
    (((continuous_subtypeVal.sub continuous_const).div_const _).mul continuous_const)) _
  have hgc : Continuous g := Continuous.subtype_mk (continuous_const.add
    (((continuous_subtypeVal.sub continuous_const).div_const _).mul continuous_const)) _
  exact ⟨⟨⟨f, g, hfg, hgf⟩, hfc, hgc⟩⟩

variable {T : Type u} [MetricSpace T] [CompactSpace T] [ConnectedSpace T]
  [LocallyConnectedSpace T] [Nontrivial T] (hT : TreeHyp T)
include hT

/-- The image of an open subinterval of `(0, 1)` under an edge parametrization is an open
arc. -/
theorem IsEdgeParam.isOpenArc_image {γ : ℝ → T} (hγ : IsEdgeParam γ) {a b : ℝ} (ha : 0 ≤ a)
    (hab : a < b) (hb : b ≤ 1) : IsOpenArc (γ '' Ioo a b) := by
  refine ⟨hγ.isOpen_image_Ioo hT ha hb, ?_⟩
  -- `γ` is an embedding of `[a, b]`
  have hinj : InjOn γ (Icc a b) := hγ.arc.2.mono (Icc_subset_Icc ha hb)
  have hemb : IsEmbedding fun t : Ioo a b => γ t := by
    have hc : Continuous fun t : Icc a b => γ t := hγ.arc.1.comp continuous_subtypeVal
    have hce :=
      (hc.isClosedEmbedding fun x y h => Subtype.ext (hinj x.property y.property h)).isEmbedding
    have hi : IsEmbedding fun t : Ioo a b => (⟨t, Ioo_subset_Icc_self t.property⟩ : Icc a b) :=
      IsEmbedding.inclusion Ioo_subset_Icc_self
    exact hce.comp hi
  have hr : range (fun t : Ioo a b => γ t) = γ '' Ioo a b := by
    ext y; constructor
    · rintro ⟨t, rfl⟩; exact ⟨t, t.property, rfl⟩
    · rintro ⟨t, ht, rfl⟩; exact ⟨⟨t, ht⟩, rfl⟩
  obtain ⟨e⟩ := nonempty_homeomorph_Ioo hab (zero_lt_one' ℝ)
  exact ⟨(Homeomorph.setCongr hr).symm.trans (hemb.toHomeomorph.symm.trans e)⟩

omit [Nontrivial T] [ConnectedSpace T] in
/-- **Along an arc through a crossing, the function changes sign.** -/
theorem IsCrossing.along {g : T → ℝ} {y : T} (hcr : IsCrossing g y) {k : ℝ → T}
    (hk : IsArcParam k) {s₀ : ℝ} (hs₀ : s₀ ∈ Ioo (0 : ℝ) 1) (hky : k s₀ = y) :
    ∃ ε > 0, ∀ t ∈ Ioo (s₀ - ε) s₀, ∀ t' ∈ Ioo s₀ (s₀ + ε), g (k t) * g (k t') < 0 := by
  obtain ⟨-, -, J, hJ, hyJ, -, -, hside⟩ := hcr
  obtain ⟨ε₁, hε₁, hball⟩ := Metric.isOpen_iff.1 (hJ.1.preimage hk.1) s₀
    (by rw [mem_preimage, hky]; exact hyJ)
  refine ⟨min ε₁ (min s₀ (1 - s₀)), lt_min hε₁ (lt_min hs₀.1 (by linarith [hs₀.2])),
    fun t ht t' ht' => ?_⟩
  have hm1 := min_le_left ε₁ (min s₀ (1 - s₀))
  have hm2 := (min_le_right ε₁ (min s₀ (1 - s₀))).trans (min_le_left _ _)
  have hm3 := (min_le_right ε₁ (min s₀ (1 - s₀))).trans (min_le_right _ _)
  have htJ : k t ∈ J := hball (by rw [mem_ball, Real.dist_eq, abs_lt]; constructor <;>
    linarith [ht.1, ht.2])
  have ht'J : k t' ∈ J := hball (by rw [mem_ball, Real.dist_eq, abs_lt]; constructor <;>
    linarith [ht'.1, ht'.2])
  have ht01 : t ∈ Icc (0 : ℝ) 1 := ⟨by linarith [ht.1], by linarith [ht.2, hs₀.2]⟩
  have ht'01 : t' ∈ Icc (0 : ℝ) 1 := ⟨by linarith [ht'.1, hs₀.1], by linarith [ht'.2]⟩
  have hs01 : s₀ ∈ Icc (0 : ℝ) 1 := Ioo_subset_Icc_self hs₀
  have hty : k t ≠ y := fun e => ht.2.ne (hk.2 ht01 hs01 (e.trans hky.symm))
  have ht'y : k t' ≠ y := fun e => ht'.1.ne' (hk.2 ht'01 hs01 (e.trans hky.symm))
  have hsep := sides_separate hT.noSCC hk ht01.1 ht.2 ht'.1 ht'01.2
  rw [hky] at hsep
  refine hside (k t) ⟨htJ, hty⟩ (k t') ⟨ht'J, ht'y⟩ fun he => hsep ?_
  have hmem : k t' ∈ connectedComponentIn (J \ {y}) (k t) := he ▸ mem_connectedComponentIn
    ⟨ht'J, ht'y⟩
  have hsub : connectedComponentIn (J \ {y}) (k t) ⊆ connectedComponentIn {y}ᶜ (k t) :=
    isPreconnected_connectedComponentIn.subset_connectedComponentIn
      (mem_connectedComponentIn ⟨htJ, hty⟩) ((connectedComponentIn_subset _ _).trans
        fun z hz => hz.2)
  exact connectedComponentIn_eq (hsub hmem)

omit [ConnectedSpace T] [Nontrivial T] in
/-- **Along an arc through a touch, the function keeps its sign.** -/
theorem IsTouch.along {g : T → ℝ} {y : T} (hto : IsTouch g y) {k : ℝ → T}
    (hk : IsArcParam k) {s₀ : ℝ} (hs₀ : s₀ ∈ Ioo (0 : ℝ) 1) (hky : k s₀ = y) :
    ∃ ε > 0, ∀ t ∈ Ioo (s₀ - ε) s₀, ∀ t' ∈ Ioo s₀ (s₀ + ε), 0 < g (k t) * g (k t') := by
  obtain ⟨-, -, J, hJ, hyJ, -, -, hside⟩ := hto
  obtain ⟨ε₁, hε₁, hball⟩ := Metric.isOpen_iff.1 (hJ.1.preimage hk.1) s₀
    (by rw [mem_preimage, hky]; exact hyJ)
  refine ⟨min ε₁ (min s₀ (1 - s₀)), lt_min hε₁ (lt_min hs₀.1 (by linarith [hs₀.2])),
    fun t ht t' ht' => ?_⟩
  have hm1 := min_le_left ε₁ (min s₀ (1 - s₀))
  have hm2 := (min_le_right ε₁ (min s₀ (1 - s₀))).trans (min_le_left _ _)
  have hm3 := (min_le_right ε₁ (min s₀ (1 - s₀))).trans (min_le_right _ _)
  have htJ : k t ∈ J := hball (by rw [mem_ball, Real.dist_eq, abs_lt]; constructor <;>
    linarith [ht.1, ht.2])
  have ht'J : k t' ∈ J := hball (by rw [mem_ball, Real.dist_eq, abs_lt]; constructor <;>
    linarith [ht'.1, ht'.2])
  have ht01 : t ∈ Icc (0 : ℝ) 1 := ⟨by linarith [ht.1], by linarith [ht.2, hs₀.2]⟩
  have ht'01 : t' ∈ Icc (0 : ℝ) 1 := ⟨by linarith [ht'.1, hs₀.1], by linarith [ht'.2]⟩
  have hs01 : s₀ ∈ Icc (0 : ℝ) 1 := Ioo_subset_Icc_self hs₀
  have hty : k t ≠ y := fun e => ht.2.ne (hk.2 ht01 hs01 (e.trans hky.symm))
  have ht'y : k t' ≠ y := fun e => ht'.1.ne' (hk.2 ht'01 hs01 (e.trans hky.symm))
  have hsep := sides_separate hT.noSCC hk ht01.1 ht.2 ht'.1 ht'01.2
  rw [hky] at hsep
  refine hside (k t) ⟨htJ, hty⟩ (k t') ⟨ht'J, ht'y⟩ fun he => hsep ?_
  have hmem : k t' ∈ connectedComponentIn (J \ {y}) (k t) := he ▸ mem_connectedComponentIn
    ⟨ht'J, ht'y⟩
  have hsub : connectedComponentIn (J \ {y}) (k t) ⊆ connectedComponentIn {y}ᶜ (k t) :=
    isPreconnected_connectedComponentIn.subset_connectedComponentIn
      (mem_connectedComponentIn ⟨htJ, hty⟩) ((connectedComponentIn_subset _ _).trans
        fun z hz => hz.2)
  exact connectedComponentIn_eq (hsub hmem)

omit hT [CompactSpace T] [ConnectedSpace T] [LocallyConnectedSpace T] [Nontrivial T] in
/-- Zeros of a function with finitely many zeros are isolated along an arc. -/
theorem exists_isolated {g : T → ℝ} (hfin : (g ⁻¹' {0}).Finite) {k : ℝ → T} (hk : IsArcParam k)
    {s : ℝ} (hs : s ∈ Ioo (0 : ℝ) 1) :
    ∃ ε > 0, ∀ t ∈ Ioo (s - ε) (s + ε), t ≠ s → g (k t) ≠ 0 := by
  have hZ : {t | t ∈ Icc (0 : ℝ) 1 ∧ g (k t) = 0}.Finite :=
    Finite.of_finite_image (hfin.subset (by rintro _ ⟨t, ht, rfl⟩; exact ht.2))
      (hk.2.mono fun t ht => ht.1)
  set F := {t | t ∈ Icc (0 : ℝ) 1 ∧ g (k t) = 0} \ {s}
  have hFc : IsClosed F := (hZ.subset sdiff_subset).isClosed
  have hsF : s ∉ F := fun h => h.2 rfl
  obtain ⟨ε₁, hε₁, hball⟩ := Metric.isOpen_iff.1 hFc.isOpen_compl s hsF
  refine ⟨min ε₁ (min s (1 - s)), lt_min hε₁ (lt_min hs.1 (by linarith [hs.2])),
    fun t ht hts h0 => ?_⟩
  have hm1 := min_le_left ε₁ (min s (1 - s))
  have hm2 := (min_le_right ε₁ (min s (1 - s))).trans (min_le_left _ _)
  have hm3 := (min_le_right ε₁ (min s (1 - s))).trans (min_le_right _ _)
  refine hball (show t ∈ ball s ε₁ by rw [mem_ball, Real.dist_eq, abs_lt]; constructor <;>
    linarith [ht.1, ht.2]) ⟨⟨⟨by linarith [ht.1], by linarith [ht.2]⟩, h0⟩, hts⟩

/-- An isolated zero with a sign change along an edge parametrization is a crossing. -/
theorem isCrossing_of_param {γ : ℝ → T} (hγ : IsEdgeParam γ) {g : T → ℝ}
    (hfin : (g ⁻¹' {0}).Finite) {s : ℝ} (hs : s ∈ Ioo (0 : ℝ) 1)
    (hcr : IsParamCrossing (g ∘ γ) s) : IsCrossing g (γ s) := by
  obtain ⟨ε₀, hε₀, hiso⟩ := exists_isolated hfin hγ.arc hs
  obtain ⟨h0, ε₁, hε₁, hside⟩ := hcr
  set ε := min (min ε₀ ε₁) (min s (1 - s))
  have hε : 0 < ε := lt_min (lt_min hε₀ hε₁) (lt_min hs.1 (by linarith [hs.2]))
  have hm0 : ε ≤ ε₀ := (min_le_left _ _).trans (min_le_left _ _)
  have hm1 : ε ≤ ε₁ := (min_le_left _ _).trans (min_le_right _ _)
  have hm2 : ε ≤ s := (min_le_right _ _).trans (min_le_left _ _)
  have hm3 : ε ≤ 1 - s := (min_le_right _ _).trans (min_le_right _ _)
  set J := γ '' Ioo (s - ε) (s + ε)
  have hJs : ∀ t ∈ Ioo (s - ε) (s + ε), t ∈ Ioo (0 : ℝ) 1 := fun t ht =>
    ⟨by linarith [ht.1], by linarith [ht.2]⟩
  refine ⟨hγ.interior s hs, h0, J, hγ.isOpenArc_image hT (by linarith) (by linarith)
    (by linarith), ⟨s, ⟨by linarith, by linarith⟩, rfl⟩,
    ⟨_, ⟨γ s, hγ.interior s hs, rfl⟩, by
      rw [← hγ.image_Ioo_eq hT hs]; exact image_mono fun t ht => hJs t ht⟩, ?_, ?_⟩
  · ext z; simp only [mem_inter_iff, mem_preimage, mem_singleton_iff]
    constructor
    · rintro ⟨⟨t, ht, rfl⟩, hz⟩
      by_contra hts
      exact hiso t ⟨by linarith [ht.1], by linarith [ht.2]⟩ (fun e => hts (e ▸ rfl)) hz
    · rintro rfl; exact ⟨⟨s, ⟨by linarith, by linarith⟩, rfl⟩, h0⟩
  · rintro _ ⟨⟨t₁, ht₁, rfl⟩, hz₁⟩ _ ⟨⟨t₂, ht₂, rfl⟩, hz₂⟩ hne
    have ht₁s : t₁ ≠ s := fun e => hz₁ (e ▸ rfl)
    have ht₂s : t₂ ≠ s := fun e => hz₂ (e ▸ rfl)
    -- points on the same side lie in one component of `J \ {γ s}`
    have hsame : ∀ a ∈ Ioo (s - ε) (s + ε), ∀ b ∈ Ioo (s - ε) (s + ε), a ≠ s → b ≠ s →
        (a < s ↔ b < s) → connectedComponentIn (J \ {γ s}) (γ a) =
          connectedComponentIn (J \ {γ s}) (γ b) := by
      intro a ha b hb has hbs hab
      have hsub : γ '' uIcc a b ⊆ J \ {γ s} := by
        rintro _ ⟨c, hc, rfl⟩
        have hcI : c ∈ Ioo (s - ε) (s + ε) := by
          rw [mem_uIcc] at hc
          rcases hc with ⟨h1, h2⟩ | ⟨h1, h2⟩ <;>
            exact ⟨by linarith [ha.1, hb.1], by linarith [ha.2, hb.2]⟩
        refine ⟨⟨c, hcI, rfl⟩, fun e => ?_⟩
        have hcs : c = s := hγ.arc.2 (Ioo_subset_Icc_self (hJs c hcI))
          (Ioo_subset_Icc_self hs) e
        rw [hcs, mem_uIcc] at hc
        rcases lt_or_gt_of_ne has with h | h
        · have := hab.1 h; rcases hc with ⟨-, h2⟩ | ⟨-, h2⟩ <;> linarith
        · have : s < b := lt_of_le_of_ne (not_lt.1 fun h' => absurd (hab.2 h')
            (not_lt.2 h.le)) (Ne.symm hbs)
          rcases hc with ⟨h1, -⟩ | ⟨h1, -⟩ <;> linarith
      have hpc : IsPreconnected (γ '' uIcc a b) := isPreconnected_uIcc.image _
        hγ.arc.1.continuousOn
      exact connectedComponentIn_eq (hpc.subset_connectedComponentIn ⟨a, left_mem_uIcc, rfl⟩
        hsub ⟨b, right_mem_uIcc, rfl⟩)
    have hopp : ¬ (t₁ < s ↔ t₂ < s) := fun h => hne (hsame t₁ ht₁ t₂ ht₂ ht₁s ht₂s h)
    rcases lt_or_gt_of_ne ht₁s with h1 | h1
    · have h2 : s < t₂ := lt_of_le_of_ne (not_lt.1 fun h => hopp ⟨fun _ => h,
        fun _ => h1⟩) (Ne.symm ht₂s)
      exact hside t₁ ⟨by linarith [ht₁.1], h1⟩ t₂ ⟨h2, by linarith [ht₂.2]⟩
    · have h2 : t₂ < s := by
        by_contra h; push Not at h
        exact hopp ⟨fun h' => absurd h' (not_lt.2 h1.le),
          fun h' => absurd h' (not_lt.2 h)⟩
      rw [mul_comm]
      exact hside t₂ ⟨by linarith [ht₂.1], h2⟩ t₁ ⟨h1, by linarith [ht₁.2]⟩

/-- An isolated zero without a sign change along an edge parametrization is a touch. -/
theorem isTouch_of_param {γ : ℝ → T} (hγ : IsEdgeParam γ) {g : T → ℝ}
    (hfin : (g ⁻¹' {0}).Finite) {s : ℝ} (hs : s ∈ Ioo (0 : ℝ) 1)
    (hcr : IsParamTouch (g ∘ γ) s) : IsTouch g (γ s) := by
  obtain ⟨ε₀, hε₀, hiso⟩ := exists_isolated hfin hγ.arc hs
  obtain ⟨h0, ε₁, hε₁, hside⟩ := hcr
  set ε := min (min ε₀ ε₁) (min s (1 - s))
  have hε : 0 < ε := lt_min (lt_min hε₀ hε₁) (lt_min hs.1 (by linarith [hs.2]))
  have hm0 : ε ≤ ε₀ := (min_le_left _ _).trans (min_le_left _ _)
  have hm1 : ε ≤ ε₁ := (min_le_left _ _).trans (min_le_right _ _)
  have hm2 : ε ≤ s := (min_le_right _ _).trans (min_le_left _ _)
  have hm3 : ε ≤ 1 - s := (min_le_right _ _).trans (min_le_right _ _)
  set J := γ '' Ioo (s - ε) (s + ε)
  have hJs : ∀ t ∈ Ioo (s - ε) (s + ε), t ∈ Ioo (0 : ℝ) 1 := fun t ht =>
    ⟨by linarith [ht.1], by linarith [ht.2]⟩
  refine ⟨hγ.interior s hs, h0, J, hγ.isOpenArc_image hT (by linarith) (by linarith)
    (by linarith), ⟨s, ⟨by linarith, by linarith⟩, rfl⟩,
    ⟨_, ⟨γ s, hγ.interior s hs, rfl⟩, by
      rw [← hγ.image_Ioo_eq hT hs]; exact image_mono fun t ht => hJs t ht⟩, ?_, ?_⟩
  · ext z; simp only [mem_inter_iff, mem_preimage, mem_singleton_iff]
    constructor
    · rintro ⟨⟨t, ht, rfl⟩, hz⟩
      by_contra hts
      exact hiso t ⟨by linarith [ht.1], by linarith [ht.2]⟩ (fun e => hts (e ▸ rfl)) hz
    · rintro rfl; exact ⟨⟨s, ⟨by linarith, by linarith⟩, rfl⟩, h0⟩
  · rintro _ ⟨⟨t₁, ht₁, rfl⟩, hz₁⟩ _ ⟨⟨t₂, ht₂, rfl⟩, hz₂⟩ hne
    have ht₁s : t₁ ≠ s := fun e => hz₁ (e ▸ rfl)
    have ht₂s : t₂ ≠ s := fun e => hz₂ (e ▸ rfl)
    -- points on the same side lie in one component of `J \ {γ s}`
    have hsame : ∀ a ∈ Ioo (s - ε) (s + ε), ∀ b ∈ Ioo (s - ε) (s + ε), a ≠ s → b ≠ s →
        (a < s ↔ b < s) → connectedComponentIn (J \ {γ s}) (γ a) =
          connectedComponentIn (J \ {γ s}) (γ b) := by
      intro a ha b hb has hbs hab
      have hsub : γ '' uIcc a b ⊆ J \ {γ s} := by
        rintro _ ⟨c, hc, rfl⟩
        have hcI : c ∈ Ioo (s - ε) (s + ε) := by
          rw [mem_uIcc] at hc
          rcases hc with ⟨h1, h2⟩ | ⟨h1, h2⟩ <;>
            exact ⟨by linarith [ha.1, hb.1], by linarith [ha.2, hb.2]⟩
        refine ⟨⟨c, hcI, rfl⟩, fun e => ?_⟩
        have hcs : c = s := hγ.arc.2 (Ioo_subset_Icc_self (hJs c hcI))
          (Ioo_subset_Icc_self hs) e
        rw [hcs, mem_uIcc] at hc
        rcases lt_or_gt_of_ne has with h | h
        · have := hab.1 h; rcases hc with ⟨-, h2⟩ | ⟨-, h2⟩ <;> linarith
        · have : s < b := lt_of_le_of_ne (not_lt.1 fun h' => absurd (hab.2 h')
            (not_lt.2 h.le)) (Ne.symm hbs)
          rcases hc with ⟨h1, -⟩ | ⟨h1, -⟩ <;> linarith
      have hpc : IsPreconnected (γ '' uIcc a b) := isPreconnected_uIcc.image _
        hγ.arc.1.continuousOn
      exact connectedComponentIn_eq (hpc.subset_connectedComponentIn ⟨a, left_mem_uIcc, rfl⟩
        hsub ⟨b, right_mem_uIcc, rfl⟩)
    have hopp : ¬ (t₁ < s ↔ t₂ < s) := fun h => hne (hsame t₁ ht₁ t₂ ht₂ ht₁s ht₂s h)
    rcases lt_or_gt_of_ne ht₁s with h1 | h1
    · have h2 : s < t₂ := lt_of_le_of_ne (not_lt.1 fun h => hopp ⟨fun _ => h,
        fun _ => h1⟩) (Ne.symm ht₂s)
      exact hside t₁ ⟨by linarith [ht₁.1], h1⟩ t₂ ⟨h2, by linarith [ht₂.2]⟩
    · have h2 : t₂ < s := by
        by_contra h; push Not at h
        exact hopp ⟨fun h' => absurd h' (not_lt.2 h1.le),
          fun h' => absurd h' (not_lt.2 h)⟩
      rw [mul_comm]
      exact hside t₂ ⟨by linarith [ht₂.1], h2⟩ t₁ ⟨h1, by linarith [ht₁.2]⟩

/-- **Dichotomy.** A zero of `g` at an edge point, `g` continuous with finitely many zeros, is a
crossing or a touch. -/
theorem isCrossing_or_isTouch {g : T → ℝ} (hg : Continuous g) (hfin : (g ⁻¹' {0}).Finite)
    {y : T} (hy : y ∉ vertices T) (hy0 : g y = 0) : IsCrossing g y ∨ IsTouch g y := by
  obtain ⟨γ, s, hs, hγ, rfl, -, -⟩ := exists_edgeParam hT hy
  obtain ⟨ε, hε, hiso⟩ := exists_isolated hfin hγ.arc hs
  have hc : Continuous (g ∘ γ) := hg.comp hγ.arc.1
  have hL := const_sign isPreconnected_Ioo hc.continuousOn fun t ht =>
    hiso t ⟨ht.1, by linarith [ht.2]⟩ ht.2.ne
  have hR := const_sign isPreconnected_Ioo hc.continuousOn fun t ht =>
    hiso t ⟨by linarith [ht.1], ht.2⟩ ht.1.ne'
  set t₁ := s - ε / 2
  set t₂ := s + ε / 2
  have ht₁ : t₁ ∈ Ioo (s - ε) s := ⟨by simp only [t₁]; linarith, by simp only [t₁]; linarith⟩
  have ht₂ : t₂ ∈ Ioo s (s + ε) := ⟨by simp only [t₂]; linarith, by simp only [t₂]; linarith⟩
  have hne : (g ∘ γ) t₁ * (g ∘ γ) t₂ ≠ 0 := mul_ne_zero
    (hiso t₁ ⟨ht₁.1, by linarith [ht₁.2]⟩ ht₁.2.ne) (hiso t₂ ⟨by linarith [ht₂.1], ht₂.2⟩ ht₂.1.ne')
  rcases lt_or_gt_of_ne hne with hneg | hpos
  · left
    refine isCrossing_of_param hT hγ hfin hs ⟨hy0, ε, hε, fun t ht t' ht' => ?_⟩
    have h1 := hL t ht t₁ ht₁
    have h2 := hR t' ht' t₂ ht₂
    nlinarith [mul_pos h1 h2, sq_nonneg ((g ∘ γ) t₁), sq_nonneg ((g ∘ γ) t₂)]
  · right
    refine isTouch_of_param hT hγ hfin hs ⟨hy0, ε, hε, fun t ht t' ht' => ?_⟩
    have h1 := hL t ht t₁ ht₁
    have h2 := hR t' ht' t₂ ht₂
    nlinarith [mul_pos h1 h2, sq_nonneg ((g ∘ γ) t₁), sq_nonneg ((g ∘ γ) t₂)]

/-- A zero is not both a crossing and a touch. -/
theorem not_isCrossing_and_isTouch {g : T → ℝ} {y : T} (hcr : IsCrossing g y)
    (hto : IsTouch g y) : False := by
  obtain ⟨γ, s, hs, hγ, rfl, -, -⟩ := exists_edgeParam hT hcr.1
  obtain ⟨ε₁, hε₁, h1⟩ := hcr.along hT hγ.arc hs rfl
  obtain ⟨ε₂, hε₂, h2⟩ := hto.along hT hγ.arc hs rfl
  set ε := min ε₁ ε₂
  have hε : 0 < ε := lt_min hε₁ hε₂
  have a1 := h1 (s - ε / 2) ⟨by linarith [min_le_left ε₁ ε₂], by linarith⟩ (s + ε / 2)
    ⟨by linarith, by linarith [min_le_left ε₁ ε₂]⟩
  have a2 := h2 (s - ε / 2) ⟨by linarith [min_le_right ε₁ ε₂], by linarith⟩ (s + ε / 2)
    ⟨by linarith, by linarith [min_le_right ε₁ ε₂]⟩
  linarith

end TopologyByExample.DoubleMidset

end
end _Consolidated_004

-- Source: DoubleMidset/Parity.lean
section _Consolidated_005

/-!
# Lemma 5.4 (parity) and the edge parametrization of edges

`edgeParam ℓ` is a chosen edge parametrization of an edge `ℓ` (`exists_param_of_isEdge`).
**Lemma 5.4** (`lemma_5_4`): on a finite tree, if `g` is continuous with finitely many zeros,
none of them a vertex, then the number of crossings of `g` has the parity of the number of
odd-degree vertices where `g < 0`.

## Provenance

Adapted from Lucas Alves de Almeida, *The Double Midset Conjecture for Metric Continua*
(preprint, Zenodo doi:10.5281/zenodo.24447758, Palomar `PALOMAR-2026-11-22-000025` v1),
repository https://github.com/LucasAlves8Sp/Double-midset-conjecture-for-metric-continua,
commit `b675cf4ad3986e7ae48e7bebefa9d78e93b98d39`,
file `lean/DoubleMidset/Parity.lean`, released under the Apache License 2.0.
Changes: ported from Lean `v4.35.0-rc2` and Mathlib `v4.35.0-rc2` to this repository's pinned Lean
and Mathlib; namespace `DoubleMidset` moved to `TopologyByExample.DoubleMidset`; deprecated
Mathlib names updated; goal-changing `show` replaced by `change`; unused section variables omitted
via `omit ... in`; long lines wrapped to 100 columns; no statement of the paper changed.

Per the upstream `AI_DISCLOSURE.md`, the upstream Lean code was written by Claude Opus 5.5 at the
request of Lucas Alves de Almeida (the mathematical proof and paper were developed with extensive
assistance from Claude Opus 5.5, ChatGPT Astra 6.2, and ChatGPT Sol 6.1). This port was made by
Antigravity (Google's AI model) working under the direction of David R. MacIver, following Lucas
Wiman's (`lucaswiman`) identification of the formalization; the upstream author has not reviewed
this port.
-/

@[expose] public section

open Set Topology Function Metric Filter

namespace TopologyByExample.DoubleMidset

universe u

variable {T : Type u} [MetricSpace T] [CompactSpace T] [ConnectedSpace T]
  [LocallyConnectedSpace T] [Nontrivial T] (hT : TreeHyp T)
include hT

/-- Every edge has an edge parametrization. -/
theorem exists_param_of_isEdge {ℓ : Set T} (hℓ : IsEdge ℓ) :
    ∃ γ : ℝ → T, IsEdgeParam γ ∧ γ '' Icc 0 1 = ℓ := by
  obtain ⟨W, ⟨x, hx, rfl⟩, rfl⟩ := hℓ
  obtain ⟨γ, s, hs, hγ, -, -, hcl⟩ := exists_edgeParam hT hx
  exact ⟨γ, hγ, hcl⟩

omit [CompactSpace T] [ConnectedSpace T] [LocallyConnectedSpace T] [Nontrivial T] hT in
/-- The vertices on an edge are the two ends of any edge parametrization of it. -/
theorem IsEdgeParam.inter_vertices {γ : ℝ → T} (hγ : IsEdgeParam γ) :
    γ '' Icc 0 1 ∩ vertices T = {γ 0, γ 1} := by
  ext y; constructor
  · rintro ⟨⟨t, ht, rfl⟩, hV⟩
    rcases eq_or_lt_of_le ht.1 with e | e
    · left; rw [← e]
    rcases eq_or_lt_of_le ht.2 with e' | e'
    · right; rw [e']; rfl
    exact (hγ.interior t ⟨e, e'⟩ hV).elim
  · rintro (rfl | rfl)
    · exact ⟨⟨0, ⟨le_rfl, zero_le_one⟩, rfl⟩, hγ.end0⟩
    · exact ⟨⟨1, ⟨zero_le_one, le_rfl⟩, rfl⟩, hγ.end1⟩

omit [CompactSpace T] [ConnectedSpace T] [LocallyConnectedSpace T] [Nontrivial T] hT in
/-- An edge point lies in the open arc of any edge parametrization of its edge. -/
theorem IsEdgeParam.mem_Ioo {γ : ℝ → T} (hγ : IsEdgeParam γ) {y : T} (hy : y ∈ γ '' Icc 0 1)
    (hyV : y ∉ vertices T) : ∃ s ∈ Ioo (0 : ℝ) 1, γ s = y := by
  obtain ⟨s, hs, rfl⟩ := hy
  exact ⟨s, ⟨lt_of_le_of_ne hs.1 fun e => hyV (e ▸ hγ.end0),
    lt_of_le_of_ne hs.2 fun e => hyV (e ▸ hγ.end1)⟩, rfl⟩

omit [CompactSpace T] [ConnectedSpace T] [LocallyConnectedSpace T] [Nontrivial T] hT in
/-- The closure of the open edge of an edge point is an edge containing it. -/
theorem isEdge_closure_cc {y : T} (hy : y ∉ vertices T) :
    IsEdge (closure (connectedComponentIn (vertices T)ᶜ y)) :=
  ⟨_, ⟨y, hy, rfl⟩, rfl⟩

omit hT [CompactSpace T] [ConnectedSpace T] [LocallyConnectedSpace T] [Nontrivial T] in
theorem finite_paramZeros {g : T → ℝ} (hfin : (g ⁻¹' {0}).Finite) {k : ℝ → T}
    (hk : IsArcParam k) : {s | s ∈ Icc (0 : ℝ) 1 ∧ g (k s) = 0}.Finite :=
  Finite.of_finite_image (hfin.subset (by rintro _ ⟨t, ht, rfl⟩; exact ht.2))
    (hk.2.mono fun t ht => ht.1)

/-- **Lemma 5.4 (Parity).** -/
theorem lemma_5_4 {g : T → ℝ} (hg : Continuous g) (hfin : (g ⁻¹' {0}).Finite)
    (hV : ∀ u ∈ vertices T, g u ≠ 0) :
    {y | IsCrossing g y}.ncard % 2 = {u | u ∈ oddVertices T ∧ g u < 0}.ncard % 2 := by
  classical
  have hne : Nonempty (ℝ → T) := ⟨fun _ => Classical.arbitrary T⟩
  have hP : ∀ ℓ ∈ {ℓ : Set T | IsEdge ℓ}, ∃ γ : ℝ → T, IsEdgeParam γ ∧ γ '' Icc 0 1 = ℓ :=
    fun ℓ hℓ => exists_param_of_isEdge hT hℓ
  choose! P hPe hPim using hP
  set Ef := hT.edges_finite.toFinset
  set Vf := hT.vertices_finite.toFinset
  have hEf : ∀ ℓ, ℓ ∈ Ef ↔ IsEdge ℓ := fun ℓ => hT.edges_finite.mem_toFinset
  set C : Set T → Set ℝ := fun ℓ => {s | s ∈ Ioo (0 : ℝ) 1 ∧ IsParamCrossing (g ∘ P ℓ) s}
  have hCf : ∀ ℓ ∈ Ef, (C ℓ).Finite := fun ℓ hℓ =>
    (finite_paramZeros hfin (hPe ℓ ((hEf ℓ).1 hℓ)).arc).subset fun s hs =>
      ⟨Ioo_subset_Icc_self hs.1, hs.2.1⟩
  -- the crossings are the images of the parameter crossings, edge by edge
  have hcross : {y | IsCrossing g y} =
      ↑(Ef.biUnion fun ℓ => if h : ℓ ∈ Ef then (hCf ℓ h).toFinset.image (P ℓ) else ∅) := by
    ext y
    simp only [mem_ofPred_eq, Finset.coe_biUnion, Finset.mem_coe, mem_iUnion, exists_prop]
    constructor
    · intro hcr
      set ℓ := closure (connectedComponentIn (vertices T)ᶜ y)
      have hℓ : IsEdge ℓ := isEdge_closure_cc hcr.1
      have hyℓ : y ∈ P ℓ '' Icc 0 1 := by
        rw [hPim ℓ hℓ]; exact subset_closure (mem_connectedComponentIn hcr.1)
      obtain ⟨s, hs, hsy⟩ := (hPe ℓ hℓ).mem_Ioo hyℓ hcr.1
      refine ⟨ℓ, (hEf ℓ).2 hℓ, ?_⟩
      rw [dite_eq_left ((hEf ℓ).2 hℓ), Finset.mem_image]
      refine ⟨s, (Finite.mem_toFinset _).2 ⟨hs, ?_, hcr.along hT (hPe ℓ hℓ).arc hs hsy⟩, hsy⟩
      change g (P ℓ s) = 0; rw [hsy]; exact hcr.2.1
    · rintro ⟨ℓ, hℓ, hy⟩
      rw [dite_eq_left hℓ, Finset.mem_image] at hy
      obtain ⟨s, hs, rfl⟩ := hy
      rw [Finite.mem_toFinset] at hs
      exact isCrossing_of_param hT (hPe ℓ ((hEf ℓ).1 hℓ)) hfin hs.1 hs.2
  have hdisj : (↑Ef : Set (Set T)).PairwiseDisjoint fun ℓ =>
      if h : ℓ ∈ Ef then (hCf ℓ h).toFinset.image (P ℓ) else ∅ := by
    intro ℓ hℓ ℓ' hℓ' hne'
    simp only [Finset.mem_coe] at hℓ hℓ'
    rw [Function.onFun, dite_eq_left hℓ, dite_eq_left hℓ', Finset.disjoint_left]
    intro y hy hy'
    rw [Finset.mem_image] at hy hy'
    obtain ⟨s, hs, rfl⟩ := hy
    obtain ⟨s', hs', he⟩ := hy'
    rw [Finite.mem_toFinset] at hs hs'
    have h1 : P ℓ s ∈ ℓ := by
      have := (show P ℓ s ∈ P ℓ '' Icc 0 1 from ⟨s, Ioo_subset_Icc_self hs.1, rfl⟩)
      rwa [hPim ℓ ((hEf ℓ).1 hℓ)] at this
    have h2 : P ℓ s ∈ ℓ' := by
      have := (show P ℓ' s' ∈ P ℓ' '' Icc 0 1 from ⟨s', Ioo_subset_Icc_self hs'.1, rfl⟩)
      rwa [hPim ℓ' ((hEf ℓ').1 hℓ'), he] at this
    exact (hPe ℓ ((hEf ℓ).1 hℓ)).interior s hs.1
      (edge_inter_subset hT.noSCC hT.bfin ((hEf ℓ).1 hℓ) ((hEf ℓ').1 hℓ') hne' ⟨h1, h2⟩)
  have hcard : {y | IsCrossing g y}.ncard = ∑ ℓ ∈ Ef, (C ℓ).ncard := by
    rw [hcross, ncard_coe_finset, Finset.card_biUnion hdisj]
    refine Finset.sum_congr rfl fun ℓ hℓ => ?_
    rw [dite_eq_left hℓ, Finset.card_image_of_injOn, ← ncard_eq_toFinset_card _ (hCf ℓ hℓ)]
    intro s hs s' hs' he
    rw [Finset.mem_coe, Finite.mem_toFinset] at hs hs'
    exact (hPe ℓ ((hEf ℓ).1 hℓ)).arc.2 (Ioo_subset_Icc_self hs.1) (Ioo_subset_Icc_self hs'.1) he
  -- the parity of each edge
  have hedge : ∀ ℓ ∈ Ef, ((C ℓ).ncard + (if g (P ℓ 0) < 0 then 1 else 0) +
      (if g (P ℓ 1) < 0 then 1 else 0)) % 2 = 0 := by
    intro ℓ hℓ
    have hγ := hPe ℓ ((hEf ℓ).1 hℓ)
    exact param_parity _ zero_lt_one (hg.comp hγ.arc.1).continuousOn
      (finite_paramZeros hfin hγ.arc) rfl (hV _ hγ.end0) (hV _ hγ.end1)
  -- regrouping the end terms by vertices
  have hends : ∀ ℓ ∈ Ef, (if g (P ℓ 0) < 0 then 1 else 0) + (if g (P ℓ 1) < 0 then 1 else 0) =
      ∑ u ∈ Vf, if u ∈ ℓ ∧ g u < 0 then 1 else 0 := by
    intro ℓ hℓ
    have hγ := hPe ℓ ((hEf ℓ).1 hℓ)
    have hint := hγ.inter_vertices
    rw [hPim ℓ ((hEf ℓ).1 hℓ)] at hint
    have hne01 : P ℓ 0 ≠ P ℓ 1 := hγ.arc.ne
    rw [← Finset.sum_filter]
    have : Vf.filter (fun u => u ∈ ℓ ∧ g u < 0) =
        ({P ℓ 0, P ℓ 1} : Finset T).filter (fun u => g u < 0) := by
      ext u
      simp only [Finset.mem_filter, Finite.mem_toFinset, Finset.mem_insert,
        Finset.mem_singleton, Vf]
      constructor
      · rintro ⟨huV, huℓ, hgu⟩
        have : u ∈ ℓ ∩ vertices T := ⟨huℓ, huV⟩
        rw [hint] at this; exact ⟨this, hgu⟩
      · rintro ⟨hu, hgu⟩
        have : u ∈ ({P ℓ 0, P ℓ 1} : Set T) := hu
        rw [← hint] at this; exact ⟨this.2, this.1, hgu⟩
    rw [this, Finset.filter_insert, Finset.filter_singleton]
    by_cases h0 : g (P ℓ 0) < 0 <;> by_cases h1 : g (P ℓ 1) < 0 <;>
      simp [h0, h1, hne01, Finset.card_insert_of_notMem]
  have hswap : ∑ ℓ ∈ Ef, ∑ u ∈ Vf, (if u ∈ ℓ ∧ g u < 0 then 1 else 0) =
      ∑ u ∈ Vf, if g u < 0 then degree u else 0 := by
    rw [Finset.sum_comm]
    refine Finset.sum_congr rfl fun u hu => ?_
    rw [degree_eq_card hT ((Finite.mem_toFinset _).1 hu)]
    by_cases hgu : g u < 0
    · rw [ite_eq_left hgu, Finset.card_filter]
      exact Finset.sum_congr rfl fun ℓ _ => by simp only [hgu, and_true]
    · rw [ite_eq_right hgu]; simp only [hgu, and_false, ↓reduceIte, Finset.sum_const_zero]
  have hodd : {u | u ∈ oddVertices T ∧ g u < 0} =
      ↑(Vf.filter fun u => Odd (if g u < 0 then degree u else 0)) := by
    ext u
    simp only [mem_ofPred_eq, oddVertices, Finset.coe_filter, Finite.mem_toFinset, Vf]
    constructor
    · rintro ⟨⟨hu, n, hn, hodd⟩, hgu⟩
      refine ⟨hu, ?_⟩
      rw [ite_eq_left hgu, degree, hn]; exact hodd
    · rintro ⟨hu, hodd⟩
      by_cases hgu : g u < 0
      · rw [ite_eq_left hgu] at hodd
        exact ⟨⟨hu, degree u, order_eq_degree hT hu, hodd⟩, hgu⟩
      · rw [ite_eq_right hgu] at hodd; exact absurd hodd (by decide)
  have hsum := sum_mod_two Vf fun u => if g u < 0 then degree u else 0
  rw [hodd, ncard_coe_finset, ← hsum, hcard]
  have htot : (∑ ℓ ∈ Ef, ((C ℓ).ncard + ((if g (P ℓ 0) < 0 then 1 else 0) +
      (if g (P ℓ 1) < 0 then 1 else 0)))) % 2 = 0 := by
    rw [Finset.sum_nat_mod, Finset.sum_eq_zero]
    · rfl
    · intro ℓ hℓ; rw [← add_assoc]; exact hedge ℓ hℓ
  rw [Finset.sum_add_distrib, Finset.sum_congr rfl hends, hswap] at htot
  omega

end TopologyByExample.DoubleMidset

end
end _Consolidated_005

-- Source: DoubleMidset/Types.lean
section _Consolidated_006

/-!
# Two types of strict pairs and the stability of a touch (Corollary 5.5, Lemma 5.6)

Standing assumption (Convention 5.1): `T` is a finite tree with a metric having the DMP.

## Provenance

Adapted from Lucas Alves de Almeida, *The Double Midset Conjecture for Metric Continua*
(preprint, Zenodo doi:10.5281/zenodo.24447758, Palomar `PALOMAR-2026-11-22-000025` v1),
repository https://github.com/LucasAlves8Sp/Double-midset-conjecture-for-metric-continua,
commit `b675cf4ad3986e7ae48e7bebefa9d78e93b98d39`,
file `lean/DoubleMidset/Types.lean`, released under the Apache License 2.0.
Changes: ported from Lean `v4.35.0-rc2` and Mathlib `v4.35.0-rc2` to this repository's pinned Lean
and Mathlib; namespace `DoubleMidset` moved to `TopologyByExample.DoubleMidset`; `push_neg`
updated to `push Not`; deprecated Mathlib names updated; long lines wrapped to 100 columns; no
statement of the paper changed.

Per the upstream `AI_DISCLOSURE.md`, the upstream Lean code was written by Claude Opus 5.5 at the
request of Lucas Alves de Almeida (the mathematical proof and paper were developed with extensive
assistance from Claude Opus 5.5, ChatGPT Astra 6.2, and ChatGPT Sol 6.1). This port was made by
Antigravity (Google's AI model) working under the direction of David R. MacIver, following Lucas
Wiman's (`lucaswiman`) identification of the formalization; the upstream author has not reviewed
this port.
-/

@[expose] public section

open Set Topology Function Metric Filter

namespace TopologyByExample.DoubleMidset

universe u

variable {T : Type u} [MetricSpace T] [CompactSpace T] [ConnectedSpace T]
  [LocallyConnectedSpace T] [Nontrivial T] (hT : TreeHyp T)
include hT

omit [CompactSpace T] [ConnectedSpace T] [LocallyConnectedSpace T] [Nontrivial T] hT in
theorem sgnf_preimage_zero (a b : T) : sgnf a b ⁻¹' {0} = midset a b := by
  ext y; exact sgnf_eq_zero_iff

omit [CompactSpace T] [ConnectedSpace T] [LocallyConnectedSpace T] [Nontrivial T] hT in
theorem midset_finite_of_dmp (hDMP : HasDMP T) {a b : T} (hab : a ≠ b) :
    (sgnf a b ⁻¹' {0}).Finite := by
  rw [sgnf_preimage_zero]; exact finite_of_encard_eq_coe (hDMP a b hab)

omit [CompactSpace T] [ConnectedSpace T] [LocallyConnectedSpace T] [Nontrivial T] hT in
theorem IsStrictPair.notMem_vertices {a b : T} (h : IsStrictPair a b) {y : T}
    (hy : y ∈ midset a b) : y ∉ vertices T := fun hV => h.2 y hV (sgnf_eq_zero_iff.2 hy)

omit [CompactSpace T] [ConnectedSpace T] [LocallyConnectedSpace T] [Nontrivial T] hT in
theorem sgnf_left_neg {a b : T} (hab : a ≠ b) : sgnf a b a < 0 := by
  unfold sgnf; rw [dist_self, zero_sub, neg_neg_iff_pos]; exact dist_pos.2 hab

omit [CompactSpace T] [ConnectedSpace T] [LocallyConnectedSpace T] [Nontrivial T] hT in
theorem sgnf_right_pos {a b : T} (hab : a ≠ b) : 0 < sgnf a b b := by
  unfold sgnf; rw [dist_self, sub_zero]; exact dist_pos.2 hab.symm

/-- The crossings of `f_{a,b}` along an arc from `a` to `b` correspond to the sign changes along
a parametrization of it. -/
theorem crossings_on_arc (hDMP : HasDMP T) {a b : T} (h : IsStrictPair a b) {k : ℝ → T}
    (hk : IsArcParam k) (hk0 : k 0 = a) (hk1 : k 1 = b) :
    {y | y ∈ k '' Icc 0 1 ∧ IsCrossing (sgnf a b) y} =
      k '' {s | s ∈ Ioo (0 : ℝ) 1 ∧ IsParamCrossing (sgnf a b ∘ k) s} := by
  have hfin := midset_finite_of_dmp hDMP h.1
  ext y; constructor
  · rintro ⟨⟨s, hs, rfl⟩, hcr⟩
    have hs0 : s ≠ 0 := fun e => by
      have := hcr.2.1; rw [e, hk0] at this; exact (sgnf_left_neg h.1).ne this
    have hs1 : s ≠ 1 := fun e => by
      have := hcr.2.1; rw [e, hk1] at this; exact (sgnf_right_pos h.1).ne' this
    have hsI : s ∈ Ioo (0 : ℝ) 1 := ⟨lt_of_le_of_ne hs.1 (Ne.symm hs0), lt_of_le_of_ne hs.2 hs1⟩
    exact ⟨s, ⟨hsI, hcr.2.1, hcr.along hT hk hsI rfl⟩, rfl⟩
  · rintro ⟨s, ⟨hs, hcr⟩, rfl⟩
    refine ⟨⟨s, Ioo_subset_Icc_self hs, rfl⟩, ?_⟩
    have hzero : k s ∈ midset a b := sgnf_eq_zero_iff.1 hcr.1
    rcases isCrossing_or_isTouch hT (continuous_sgnf a b) hfin (h.notMem_vertices hzero) hcr.1
      with hc | ht
    · exact hc
    · obtain ⟨ε₁, hε₁, h1⟩ := ht.along hT hk hs rfl
      obtain ⟨-, ε₂, hε₂, h2⟩ := hcr
      set ε := min ε₁ ε₂
      have a1 := h1 (s - ε / 2) ⟨by linarith [min_le_left ε₁ ε₂, lt_min hε₁ hε₂], by
        linarith [lt_min hε₁ hε₂]⟩ (s + ε / 2) ⟨by linarith [lt_min hε₁ hε₂], by
        linarith [min_le_left ε₁ ε₂, lt_min hε₁ hε₂]⟩
      have a2 := h2 (s - ε / 2) ⟨by linarith [min_le_right ε₁ ε₂, lt_min hε₁ hε₂], by
        linarith [lt_min hε₁ hε₂]⟩ (s + ε / 2) ⟨by linarith [lt_min hε₁ hε₂], by
        linarith [min_le_right ε₁ ε₂, lt_min hε₁ hε₂]⟩
      exact absurd a1 (not_lt.2 a2.le)

/-- An arc from `a` to `b` contains an odd number of crossings of `f_{a,b}`. -/
theorem odd_crossings_on_arc (hDMP : HasDMP T) {a b : T} (h : IsStrictPair a b) {A : Set T}
    (hA : IsArcBetween A a b) : Odd {y | y ∈ A ∧ IsCrossing (sgnf a b) y}.ncard := by
  obtain ⟨k, hk, rfl, hk0, hk1⟩ := hA.exists_param
  rw [crossings_on_arc hT hDMP h hk hk0 hk1, (hk.2.mono fun s hs =>
    Ioo_subset_Icc_self hs.1 : InjOn k {s | s ∈ Ioo (0 : ℝ) 1 ∧
      IsParamCrossing (sgnf a b ∘ k) s}).ncard_image]
  have hpar := param_parity (h := sgnf a b ∘ k) _ zero_lt_one
    ((continuous_sgnf a b).comp hk.1).continuousOn
    (finite_paramZeros (midset_finite_of_dmp hDMP h.1) hk) rfl
    (by simp only [comp_apply, hk0]; exact (sgnf_left_neg h.1).ne)
    (by simp only [comp_apply, hk1]; exact (sgnf_right_pos h.1).ne')
  simp only [comp_apply, hk0, hk1, ite_eq_left (sgnf_left_neg h.1),
    ite_eq_right (not_lt.2 (sgnf_right_pos h.1).le)] at hpar
  rw [Nat.odd_iff]; omega

/-- **Corollary 5.5 (two types of strict pairs).** -/
theorem cor_5_5 (hDMP : HasDMP T) {a b : T} (h : IsStrictPair a b) :
    (∃ y₁ y₂, y₁ ≠ y₂ ∧ midset a b = {y₁, y₂} ∧ y₁ ∉ vertices T ∧ y₂ ∉ vertices T) ∧
    (∀ A, IsArcBetween A a b → Odd {y | y ∈ A ∧ IsCrossing (sgnf a b) y}.ncard) ∧
    (Even (oddCount a b) → ∀ y ∈ midset a b, IsCrossing (sgnf a b) y) ∧
    (Odd (oddCount a b) → ∃ y₁ y₂, midset a b = {y₁, y₂} ∧
      IsCrossing (sgnf a b) y₁ ∧ IsTouch (sgnf a b) y₂) := by
  have hfin := midset_finite_of_dmp hDMP h.1
  obtain ⟨y₁, y₂, hne, hM⟩ := encard_eq_two.1 (hDMP a b h.1)
  have hy₁ : y₁ ∈ midset a b := hM ▸ Or.inl rfl
  have hy₂ : y₂ ∈ midset a b := hM ▸ Or.inr rfl
  refine ⟨⟨y₁, y₂, hne, hM, h.notMem_vertices hy₁, h.notMem_vertices hy₂⟩,
    fun A hA => odd_crossings_on_arc hT hDMP h hA, ?_⟩
  -- the parity of the number of crossings
  have hpar := lemma_5_4 hT (continuous_sgnf a b) hfin fun u hu => h.2 u hu
  have hcsub : {y | IsCrossing (sgnf a b) y} ⊆ {y₁, y₂} := fun y hy =>
    hM ▸ sgnf_eq_zero_iff.1 hy.2.1
  have hpos : 1 ≤ {y | IsCrossing (sgnf a b) y}.ncard := by
    obtain ⟨A, hA⟩ := exists_arc (X := T) h.1
    have := (odd_crossings_on_arc hT hDMP h hA).pos
    exact this.trans_le (ncard_le_ncard (fun y hy => hy.2) ((toFinite {y₁, y₂}).subset hcsub))
  have hle : {y | IsCrossing (sgnf a b) y}.ncard ≤ 2 :=
    (ncard_le_ncard hcsub (toFinite _)).trans (ncard_pair hne).le
  have htype : ∀ y ∈ midset a b, IsCrossing (sgnf a b) y ∨ IsTouch (sgnf a b) y := fun y hy =>
    isCrossing_or_isTouch hT (continuous_sgnf a b) hfin (h.notMem_vertices hy)
      (sgnf_eq_zero_iff.2 hy)
  have hN : oddCount a b = {u | u ∈ oddVertices T ∧ sgnf a b u < 0}.ncard := rfl
  constructor
  · intro heven
    rw [← hN] at hpar
    have h2 : {y | IsCrossing (sgnf a b) y}.ncard = 2 := by
      rw [Nat.even_iff] at heven; omega
    have heq : {y | IsCrossing (sgnf a b) y} = {y₁, y₂} :=
      eq_of_subset_of_ncard_le hcsub (by rw [ncard_pair hne, h2]) (toFinite _)
    intro y hy
    have : y ∈ ({y₁, y₂} : Set T) := hM ▸ hy
    rw [← heq] at this; exact this
  · intro hodd
    rw [← hN] at hpar
    have h1 : {y | IsCrossing (sgnf a b) y}.ncard = 1 := by
      rw [Nat.odd_iff] at hodd; omega
    obtain ⟨y, hy⟩ := ncard_eq_one.1 h1
    have hyc : IsCrossing (sgnf a b) y := by
      have : y ∈ ({y} : Set T) := rfl
      rw [← hy] at this; exact this
    have hyM : y ∈ ({y₁, y₂} : Set T) := hcsub (by rw [hy]; rfl)
    -- the other point is a touch
    have hother : ∀ z ∈ midset a b, z ≠ y → IsTouch (sgnf a b) z := by
      intro z hz hzy
      rcases htype z hz with hc | ht
      · have : z ∈ ({y} : Set T) := by rw [← hy]; exact hc
        exact (hzy this).elim
      · exact ht
    rcases hyM with rfl | rfl
    · exact ⟨y, y₂, hM, hyc, hother y₂ hy₂ hne.symm⟩
    · exact ⟨y, y₁, by rw [hM, pair_comm], hyc, hother y₁ hy₁ hne⟩

omit [CompactSpace T] [ConnectedSpace T] [LocallyConnectedSpace T] [Nontrivial T] hT in
theorem signs_of_sigma {σ x z : ℝ} (hσ : σ = 1 ∨ σ = -1) (hx : 0 < σ * x) (hz : σ * z < 0) :
    (∃ w ∈ ({x, z} : Set ℝ), w < 0) ∧ (∃ w ∈ ({x, z} : Set ℝ), 0 < w) := by
  rcases hσ with rfl | rfl
  · simp only [one_mul] at hx hz
    exact ⟨⟨z, Or.inr rfl, hz⟩, ⟨x, Or.inl rfl, hx⟩⟩
  · simp only [neg_one_mul, neg_pos, neg_neg_iff_pos] at hx hz
    exact ⟨⟨x, Or.inl rfl, hx⟩, ⟨z, Or.inr rfl, hz⟩⟩

/-- **The stability core of Lemma 5.6.** Let `(a, b)` be a strict pair, `t` a touch and `y` a
crossing of `f_{a,b}`, `t ≠ y`. Then there are a sign `σ` and `ε > 0` such that moving `a` (or
`b`) by less than `ε` never moves `σ · d(t, ·)` below its value at `a` (above its value at
`b`). -/
theorem touch_stable_core (hDMP : HasDMP T) {a b t y : T} (h : IsStrictPair a b)
    (ht : IsTouch (sgnf a b) t) (hy : IsCrossing (sgnf a b) y) (hty : t ≠ y) :
    ∃ σ : ℝ, (σ = 1 ∨ σ = -1) ∧ ∃ ε > 0,
      (∀ a', dist a a' < ε → 0 ≤ σ * (dist t a' - dist t a)) ∧
      (∀ b', dist b b' < ε → 0 ≤ σ * (dist t b - dist t b')) := by
  have h2 : MidsetsAtMostTwo T := fun p q hpq => (hDMP p q hpq).le
  set f := sgnf a b
  have htM : t ∈ midset a b := sgnf_eq_zero_iff.1 ht.2.1
  have htab : dist t a = dist t b := htM
  obtain ⟨γ, s, hs, hγ, rfl, -, -⟩ := exists_edgeParam hT ht.1
  obtain ⟨κ, r, hr, hκ, rfl, -, -⟩ := exists_edgeParam hT hy.1
  obtain ⟨ε₁, hε₁, hT1⟩ := ht.along hT hγ.arc hs rfl
  obtain ⟨ε₂, hε₂, hY1⟩ := hy.along hT hκ.arc hr rfl
  set d := dist (γ s) (κ r)
  have hd : 0 < d := dist_pos.2 hty
  obtain ⟨ρ₁, hρ₁, hc1⟩ := Metric.continuous_iff.1 hγ.arc.1 s (d / 3) (by positivity)
  obtain ⟨ρ₂, hρ₂, hc2⟩ := Metric.continuous_iff.1 hκ.arc.1 r (d / 3) (by positivity)
  set m := min (min (min ε₁ ε₂) (min ρ₁ ρ₂)) (min (min s (1 - s)) (min r (1 - r)))
  have hm : 0 < m := lt_min (lt_min (lt_min hε₁ hε₂) (lt_min hρ₁ hρ₂))
    (lt_min (lt_min hs.1 (by linarith [hs.2])) (lt_min hr.1 (by linarith [hr.2])))
  have hm1 : m ≤ ε₁ := (min_le_left _ _).trans ((min_le_left _ _).trans (min_le_left _ _))
  have hm2 : m ≤ ε₂ := (min_le_left _ _).trans ((min_le_left _ _).trans (min_le_right _ _))
  have hm3 : m ≤ ρ₁ := (min_le_left _ _).trans ((min_le_right _ _).trans (min_le_left _ _))
  have hm4 : m ≤ ρ₂ := (min_le_left _ _).trans ((min_le_right _ _).trans (min_le_right _ _))
  have hm5 : m ≤ s := (min_le_right _ _).trans ((min_le_left _ _).trans (min_le_left _ _))
  have hm6 : m ≤ 1 - s := (min_le_right _ _).trans ((min_le_left _ _).trans (min_le_right _ _))
  have hm7 : m ≤ r := (min_le_right _ _).trans ((min_le_right _ _).trans (min_le_left _ _))
  have hm8 : m ≤ 1 - r := (min_le_right _ _).trans ((min_le_right _ _).trans (min_le_right _ _))
  set δ := m / 2
  have hδ : 0 < δ := by positivity
  have hδm : δ < m := by simp only [δ]; linarith
  set tm := γ (s - δ); set tp := γ (s + δ)
  set ym := κ (r - δ); set yp := κ (r + δ)
  have hftm_tp : 0 < f tm * f tp :=
    hT1 _ ⟨by linarith, by linarith⟩ _ ⟨by linarith, by linarith⟩
  have hfy : f ym * f yp < 0 := hY1 _ ⟨by linarith, by linarith⟩ _ ⟨by linarith, by linarith⟩
  have hftm : f tm ≠ 0 := fun e => by rw [e, zero_mul] at hftm_tp; exact lt_irrefl _ hftm_tp
  have hftp : f tp ≠ 0 := fun e => by rw [e, mul_zero] at hftm_tp; exact lt_irrefl _ hftm_tp
  have hfym : f ym ≠ 0 := fun e => by rw [e, zero_mul] at hfy; exact lt_irrefl _ hfy
  have hfyp : f yp ≠ 0 := fun e => by rw [e, mul_zero] at hfy; exact lt_irrefl _ hfy
  set σ : ℝ := if 0 < f tm then 1 else -1
  have hσ1 : σ = 1 ∨ σ = -1 := by simp only [σ]; split_ifs <;> simp
  have hσ : 0 < σ * f tm ∧ 0 < σ * f tp := by
    by_cases hpos : 0 < f tm
    · simp only [σ, ite_eq_left hpos, one_mul]
      exact ⟨hpos, pos_of_mul_pos_right hftm_tp hpos.le⟩
    · have hneg : f tm < 0 := lt_of_le_of_ne (not_lt.1 hpos) hftm
      simp only [σ, ite_eq_right hpos]
      have : f tp < 0 := by
        by_contra hh; push Not at hh
        have := mul_nonpos_of_nonpos_of_nonneg hneg.le hh; linarith
      constructor <;> linarith
  set ε₀ := min (min (|f tm|) (|f tp|)) (min (|f ym|) (|f yp|))
  have hε₀ : 0 < ε₀ := lt_min (lt_min (abs_pos.2 hftm) (abs_pos.2 hftp))
    (lt_min (abs_pos.2 hfym) (abs_pos.2 hfyp))
  have hε₀1 : ε₀ ≤ |f tm| := (min_le_left _ _).trans (min_le_left _ _)
  have hε₀2 : ε₀ ≤ |f tp| := (min_le_left _ _).trans (min_le_right _ _)
  have hε₀3 : ε₀ ≤ |f ym| := (min_le_right _ _).trans (min_le_left _ _)
  have hε₀4 : ε₀ ≤ |f yp| := (min_le_right _ _).trans (min_le_right _ _)
  -- the three pieces
  set A₁ := γ '' Icc (s - δ) s
  set A₂ := γ '' Icc s (s + δ)
  set A₃ := κ '' Icc (r - δ) (r + δ)
  have hI1 : Icc (s - δ) (s + δ) ⊆ Icc (0 : ℝ) 1 := fun u hu =>
    ⟨by linarith [hu.1], by linarith [hu.2]⟩
  have hA12 : A₁ ∩ A₂ ⊆ {γ s} := by
    rintro _ ⟨⟨u, hu, rfl⟩, ⟨v, hv, he⟩⟩
    have := hγ.arc.2 (hI1 ⟨hu.1, hu.2.trans (by linarith)⟩) (hI1 ⟨by linarith [hv.1], hv.2⟩) he.symm
    have hu' : u = s := le_antisymm hu.2 (this ▸ hv.1)
    rw [hu']; rfl
  have hnear1 : ∀ u ∈ Icc (s - δ) (s + δ), dist (γ u) (γ s) < d / 3 := fun u hu =>
    hc1 u (by rw [Real.dist_eq, abs_lt]; constructor <;> linarith [hu.1, hu.2])
  have hnear2 : ∀ u ∈ Icc (r - δ) (r + δ), dist (κ u) (κ r) < d / 3 := fun u hu =>
    hc2 u (by rw [Real.dist_eq, abs_lt]; constructor <;> linarith [hu.1, hu.2])
  have hfar : ∀ u ∈ Icc (s - δ) (s + δ), ∀ v ∈ Icc (r - δ) (r + δ), γ u ≠ κ v := by
    intro u hu v hv he
    have h1 := hnear1 u hu; have h2 := hnear2 v hv
    rw [he] at h1
    have := dist_triangle (γ s) (κ v) (κ r)
    rw [dist_comm] at h1; linarith
  have hA13 : Disjoint A₁ A₃ := disjoint_left.2 fun _ ⟨u, hu, hue⟩ ⟨v, hv, hve⟩ =>
    hfar u ⟨hu.1, hu.2.trans (by linarith)⟩ v hv (hue.trans hve.symm)
  have hA23 : Disjoint A₂ A₃ := disjoint_left.2 fun _ ⟨u, hu, hue⟩ ⟨v, hv, hve⟩ =>
    hfar u ⟨by linarith [hu.1], hu.2⟩ v hv (hue.trans hve.symm)
  -- the contradiction for a moved site pair `(a', b')` close to `(a, b)`
  have key : ∀ a' b', dist a a' + dist b b' < min ε₀ (dist a b) → a' ≠ b' →
      ¬ σ * sgnf a' b' (γ s) < 0 := by
    intro a' b' hab' hne' hneg
    have hsurv : ∀ q, ε₀ ≤ |f q| → (0 < f q → 0 < sgnf a' b' q) ∧ (f q < 0 → sgnf a' b' q < 0) :=
      fun q hq => lemma_2_2_a (lt_of_lt_of_le hab' ((min_le_left _ _).trans hq))
    have hsσ : ∀ q, ε₀ ≤ |f q| → 0 < σ * f q → 0 < σ * sgnf a' b' q := by
      intro q hq hσq
      rcases hσ1 with h1 | h1 <;> rw [h1] at hσq ⊢
      · simp only [one_mul] at hσq ⊢; exact (hsurv q hq).1 hσq
      · simp only [neg_one_mul, neg_pos] at hσq ⊢; exact (hsurv q hq).2 hσq
    have hs1 := hsσ tm hε₀1 hσ.1
    have hs2 := hsσ tp hε₀2 hσ.2
    have hy' : sgnf a' b' ym * sgnf a' b' yp < 0 := by
      rcases sign_cases hfy with ⟨n, p⟩ | ⟨p, n⟩
      · exact mul_neg_of_neg_of_pos ((hsurv ym hε₀3).2 n) ((hsurv yp hε₀4).1 p)
      · exact mul_neg_of_pos_of_neg ((hsurv ym hε₀3).1 p) ((hsurv yp hε₀4).2 n)
    obtain ⟨n1, p1⟩ := signs_of_sigma hσ1 hs1 hneg
    obtain ⟨n2, p2⟩ := signs_of_sigma hσ1 hs2 hneg
    have hmem1 : ∀ w ∈ ({sgnf a' b' tm, sgnf a' b' (γ s)} : Set ℝ), ∃ z ∈ A₁, sgnf a' b' z = w := by
      rintro w (rfl | rfl)
      · exact ⟨tm, ⟨s - δ, ⟨le_rfl, by linarith⟩, rfl⟩, rfl⟩
      · exact ⟨γ s, ⟨s, ⟨by linarith, le_rfl⟩, rfl⟩, rfl⟩
    have hmem2 : ∀ w ∈ ({sgnf a' b' tp, sgnf a' b' (γ s)} : Set ℝ), ∃ z ∈ A₂, sgnf a' b' z = w := by
      rintro w (rfl | rfl)
      · exact ⟨tp, ⟨s + δ, ⟨by linarith, le_rfl⟩, rfl⟩, rfl⟩
      · exact ⟨γ s, ⟨s, ⟨le_rfl, by linarith⟩, rfl⟩, rfl⟩
    have hneg1 : ∃ z ∈ A₁, sgnf a' b' z < 0 := by
      obtain ⟨w, hw, hw0⟩ := n1; obtain ⟨z, hz, rfl⟩ := hmem1 w hw; exact ⟨z, hz, hw0⟩
    have hpos1 : ∃ z ∈ A₁, 0 < sgnf a' b' z := by
      obtain ⟨w, hw, hw0⟩ := p1; obtain ⟨z, hz, rfl⟩ := hmem1 w hw; exact ⟨z, hz, hw0⟩
    have hneg2 : ∃ z ∈ A₂, sgnf a' b' z < 0 := by
      obtain ⟨w, hw, hw0⟩ := n2; obtain ⟨z, hz, rfl⟩ := hmem2 w hw; exact ⟨z, hz, hw0⟩
    have hpos2 : ∃ z ∈ A₂, 0 < sgnf a' b' z := by
      obtain ⟨w, hw, hw0⟩ := p2; obtain ⟨z, hz, rfl⟩ := hmem2 w hw; exact ⟨z, hz, hw0⟩
    have hy3 : (∃ z ∈ A₃, sgnf a' b' z < 0) ∧ (∃ z ∈ A₃, 0 < sgnf a' b' z) := by
      have hym : ym ∈ A₃ := ⟨r - δ, ⟨le_rfl, by linarith⟩, rfl⟩
      have hyp : yp ∈ A₃ := ⟨r + δ, ⟨by linarith, le_rfl⟩, rfl⟩
      rcases sign_cases hy' with ⟨n, p⟩ | ⟨p, n⟩
      · exact ⟨⟨ym, hym, n⟩, ⟨yp, hyp, p⟩⟩
      · exact ⟨⟨yp, hyp, n⟩, ⟨ym, hym, p⟩⟩
    have hsne : sgnf a' b' (γ s) ≠ 0 := fun e => by rw [e, mul_zero] at hneg; exact lt_irrefl _ hneg
    refine false_of_three hne' h2 (three_le_encard_of_sets hγ.arc.isPreconnected_image
      hγ.arc.isPreconnected_image hκ.arc.isPreconnected_image hneg1 hpos1 hneg2 hpos2 hy3.1 hy3.2
      ?_ ?_ ?_)
    · refine disjoint_left.2 fun z ⟨hz1, hzM⟩ ⟨hz2, _⟩ => hsne ?_
      rw [← mem_singleton_iff.1 (hA12 ⟨hz1, hz2⟩)]; exact sgnf_eq_zero_iff.2 hzM
    · exact disjoint_left.2 fun z ⟨hz1, _⟩ ⟨hz3, _⟩ => disjoint_left.1 hA13 hz1 hz3
    · exact disjoint_left.2 fun z ⟨hz1, _⟩ ⟨hz3, _⟩ => disjoint_left.1 hA23 hz1 hz3
  refine ⟨σ, hσ1, min ε₀ (dist a b), lt_min hε₀ (dist_pos.2 h.1), fun a' ha' => ?_,
    fun b' hb' => ?_⟩
  · have hne' : a' ≠ b := fun e => by
      rw [e] at ha'; exact (lt_irrefl _ (ha'.trans_le (min_le_right _ _)))
    have := key a' b (by rw [dist_self, add_zero]; exact ha') hne'
    push Not at this
    have hval : sgnf a' b (γ s) = dist (γ s) a' - dist (γ s) a := by
      unfold sgnf; rw [htab]
    rwa [hval] at this
  · have hne' : a ≠ b' := fun e => by
      rw [← e, dist_comm] at hb'; exact (lt_irrefl _ (hb'.trans_le (min_le_right _ _)))
    have := key a b' (by rw [dist_self, zero_add]; exact hb') hne'
    push Not at this
    have hval : sgnf a b' (γ s) = dist (γ s) b - dist (γ s) b' := by
      unfold sgnf; rw [htab]
    rwa [hval] at this

/-- Global form of Lemma 5.6 (what the proof actually gives): both sites are local extrema of
`h_t` on all of `T`. -/
theorem touch_isLocalExtr (hDMP : HasDMP T) {a b t : T} (h : IsStrictPair a b)
    (hodd : Odd (oddCount a b)) (ht : IsTouch (sgnf a b) t) :
    IsLocalExtr (dist t) a ∧ IsLocalExtr (dist t) b := by
  obtain ⟨-, -, -, h4⟩ := cor_5_5 hT hDMP h
  obtain ⟨y₁, y₂, hM, hy₁, hy₂⟩ := h4 hodd
  have hty : t ≠ y₁ := fun e => not_isCrossing_and_isTouch hT (e ▸ hy₁) ht
  obtain ⟨σ, hσ, ε, hε, hA, hB⟩ := touch_stable_core hT hDMP h ht hy₁ hty
  have hloc : ∀ σ' : ℝ, (σ' = 1 ∨ σ' = -1) → ∀ c : T,
      (∀ c', dist c c' < ε → 0 ≤ σ' * (dist t c' - dist t c)) → IsLocalExtr (dist t) c := by
    intro σ' hσ' c hc
    have hev : ∀ᶠ c' in 𝓝 c, dist c c' < ε := by
      filter_upwards [ball_mem_nhds c hε] with c' hc'; rw [mem_ball, dist_comm] at hc'; exact hc'
    rcases hσ' with rfl | rfl
    · left; filter_upwards [hev] with c' hc'; have := hc c' hc'; linarith
    · right; filter_upwards [hev] with c' hc'; have := hc c' hc'; linarith
  refine ⟨hloc σ hσ a hA, hloc (-σ) ?_ b fun b' hb' => ?_⟩
  · rcases hσ with h | h <;> rw [h] <;> norm_num
  · have := hB b' hb'; linarith

/-- **Lemma 5.6 (stability of a touch).** Let `(a, b)` be a strict pair with `N(a, b)` odd and
`t` the touch in `M(a, b)`. If `a` is an edge point, then `a` is a local extremum of `h_t`
restricted to the open edge containing `a`; the same holds for `b`. -/
theorem lemma_5_6 (hDMP : HasDMP T) {a b t : T} (h : IsStrictPair a b)
    (hodd : Odd (oddCount a b)) (ht : IsTouch (sgnf a b) t) :
    (a ∉ vertices T → IsLocalExtrOn (dist t) (connectedComponentIn (vertices T)ᶜ a) a) ∧
    (b ∉ vertices T → IsLocalExtrOn (dist t) (connectedComponentIn (vertices T)ᶜ b) b) :=
  ⟨fun _ => (touch_isLocalExtr hT hDMP h hodd ht).1.isLocalExtrOn _,
    fun _ => (touch_isLocalExtr hT hDMP h hodd ht).2.isLocalExtrOn _⟩

end TopologyByExample.DoubleMidset

end
end _Consolidated_006

-- Source: DoubleMidset/Spherical.lean
section _Consolidated_007

/-!
# Spherical arcs (Lemma 6.2) and off-sphere parity (Lemma 6.3)

The core statements are about parameter intervals of arc parametrizations:

* `sphere_strictMonoOn`: if `k [c, d]` lies on a sphere `S(x, r)`, `r > 0`, and `y` is neither
  `x` nor on `k [c, d]`, then `d(y, k(·))` is strictly monotone on `[c, d]` (Lemma 6.2 (a));
* `no_vertex_inside`: no interior point of a spherical arc is a vertex (Lemma 6.2 (c));
* `centers_countable`: the set of centers of spherical arcs is countable (Lemma 6.2 (d));
* `lemma_6_3`: Lemma 6.3 (off-sphere parity).

## Provenance

Adapted from Lucas Alves de Almeida, *The Double Midset Conjecture for Metric Continua*
(preprint, Zenodo doi:10.5281/zenodo.24447758, Palomar `PALOMAR-2026-11-22-000025` v1),
repository https://github.com/LucasAlves8Sp/Double-midset-conjecture-for-metric-continua,
commit `b675cf4ad3986e7ae48e7bebefa9d78e93b98d39`,
file `lean/DoubleMidset/Spherical.lean`, released under the Apache License 2.0.
Changes: ported from Lean `v4.35.0-rc2` and Mathlib `v4.35.0-rc2` to this repository's pinned Lean
and Mathlib; namespace `DoubleMidset` moved to `TopologyByExample.DoubleMidset`; `push_neg`
updated to `push Not`; goal-changing `show` replaced by `change`; unused section variables omitted
via `omit ... in`; long lines wrapped to 100 columns; no statement of the paper changed.

Per the upstream `AI_DISCLOSURE.md`, the upstream Lean code was written by Claude Opus 5.5 at the
request of Lucas Alves de Almeida (the mathematical proof and paper were developed with extensive
assistance from Claude Opus 5.5, ChatGPT Astra 6.2, and ChatGPT Sol 6.1). This port was made by
Antigravity (Google's AI model) working under the direction of David R. MacIver, following Lucas
Wiman's (`lucaswiman`) identification of the formalization; the upstream author has not reviewed
this port.
-/

@[expose] public section

open Set Topology Function Metric Filter

namespace TopologyByExample.DoubleMidset

universe u

variable {T : Type u} [MetricSpace T]

section Sphere

variable (h2 : MidsetsAtMostTwo T)
include h2

/-- **Lemma 6.2 (a)**, parametric form. -/
theorem sphere_strictMonoOn {k : ℝ → T} (hk : IsArcParam k) {c d : ℝ} (hc : 0 ≤ c)
    (hcd : c ≤ d) (hd : d ≤ 1) {x : T} {r : ℝ} (hr : 0 < r)
    (hsph : ∀ t ∈ Icc c d, dist x (k t) = r) {y : T} (hyI : ∀ t ∈ Icc c d, k t ≠ y)
    (hyx : y ≠ x) :
    StrictMonoOn (fun t => dist y (k t)) (Icc c d) ∨
      StrictAntiOn (fun t => dist y (k t)) (Icc c d) := by
  refine (continuous_const.dist hk.1).continuousOn.strictMonoOn_of_injOn_Icc' hcd ?_
  intro u hu v hv he
  by_contra huv
  wlog hlt : u < v generalizing u v
  · exact this hv hu he.symm (Ne.symm huv) (lt_of_le_of_ne (not_lt.1 hlt) (Ne.symm huv))
  have hI : ∀ t ∈ Icc c d, t ∈ Icc (0 : ℝ) 1 := fun t ht => ⟨hc.trans ht.1, ht.2.trans hd⟩
  set p := k u
  set q := k v
  have hpq : p ≠ q := fun e => huv (hk.2 (hI u hu) (hI v hv) e)
  have hxM : x ∈ midset p q := by
    change dist x p = dist x q; rw [hsph u hu, hsph v hv]
  have hyM : y ∈ midset p q := he
  -- a zero between `p` and `q`
  have hpc : IsPreconnected (k '' Icc u v) := hk.isPreconnected_image
  obtain ⟨z, ⟨w, hw, rfl⟩, hz⟩ := hpc.intermediate_value (⟨u, ⟨le_rfl, hlt.le⟩, rfl⟩ :
    p ∈ k '' Icc u v) (⟨v, ⟨hlt.le, le_rfl⟩, rfl⟩ : q ∈ k '' Icc u v)
    (continuous_sgnf p q).continuousOn
    ⟨by unfold sgnf; rw [dist_self, zero_sub, neg_nonpos]; exact dist_nonneg,
      by unfold sgnf; rw [dist_self, sub_zero]; exact dist_nonneg⟩
  have hwI : w ∈ Icc c d := ⟨hu.1.trans hw.1, hw.2.trans hv.2⟩
  have hxk : x ≠ k w := fun e => by
    have := hsph w hwI; rw [← e, dist_self] at this; exact hr.ne this
  have hyk : y ≠ k w := fun e => hyI w hwI e.symm
  exact false_of_three hpq h2 (three_le_encard_midset hxM hyM (sgnf_eq_zero_iff.1 hz)
    (Ne.symm hyx) hxk hyk)

/-- **Lemma 6.2 (b)**, parametric form: a second center would be a point off the arc at constant
distance. -/
theorem sphere_center_unique {k : ℝ → T} (hk : IsArcParam k) {c d : ℝ} (hc : 0 ≤ c)
    (hcd : c < d) (hd : d ≤ 1) {x : T} {r : ℝ} (hr : 0 < r)
    (hsph : ∀ t ∈ Icc c d, dist x (k t) = r) {x' : T} {r' : ℝ} (hr' : 0 < r')
    (hsph' : ∀ t ∈ Icc c d, dist x' (k t) = r') : x' = x := by
  by_contra hne
  have hx'I : ∀ t ∈ Icc c d, k t ≠ x' := fun t ht e => by
    have := hsph' t ht; rw [e, dist_self] at this; exact hr'.ne this
  rcases sphere_strictMonoOn h2 hk hc hcd.le hd hr hsph hx'I hne with h | h
  · have := h ⟨le_rfl, hcd.le⟩ ⟨hcd.le, le_rfl⟩ hcd
    simp only [hsph' c ⟨le_rfl, hcd.le⟩, hsph' d ⟨hcd.le, le_rfl⟩] at this
    exact lt_irrefl _ this
  · have := h ⟨le_rfl, hcd.le⟩ ⟨hcd.le, le_rfl⟩ hcd
    simp only [hsph' c ⟨le_rfl, hcd.le⟩, hsph' d ⟨hcd.le, le_rfl⟩] at this
    exact lt_irrefl _ this


omit h2 in
/-- In a connected space, a point lies in the closure of every component of its complement. -/
theorem mem_closure_cc [ConnectedSpace T] [LocallyConnectedSpace T] {y z : T} (hzy : z ≠ y) :
    y ∈ closure (connectedComponentIn {y}ᶜ z) := by
  by_contra hcl
  have hsub : closure (connectedComponentIn {y}ᶜ z) ⊆ connectedComponentIn {y}ᶜ z := by
    intro w hw
    have hwy : w ≠ y := fun e => hcl (e ▸ hw)
    have hpc : IsPreconnected (insert w (connectedComponentIn {y}ᶜ z)) :=
      isPreconnected_connectedComponentIn.subset_closure (subset_insert _ _)
        (insert_subset hw subset_closure)
    exact hpc.subset_connectedComponentIn (mem_insert_of_mem _ (mem_connectedComponentIn hzy))
      (insert_subset hwy (connectedComponentIn_subset _ _)) (mem_insert w _)
  have := IsClopen.eq_univ ⟨closure_subset_iff_isClosed.1 hsub,
    isOpen_compl_singleton.connectedComponentIn⟩ ⟨z, mem_connectedComponentIn hzy⟩
  exact (connectedComponentIn_subset _ _ (this ▸ mem_univ y : y ∈ _) : y ∈ ({y}ᶜ : Set T)) rfl

/-- **Lemma 6.2 (c)**, parametric form: no interior point of a spherical arc is a vertex. -/
theorem no_vertex_inside [CompactSpace T] [ConnectedSpace T] [LocallyConnectedSpace T]
    (hD : ∀ C : Set T, ¬ IsSimpleClosedCurve C) {k : ℝ → T} (hk : IsArcParam k) {c d : ℝ}
    (hc : 0 ≤ c) (hcd : c < d) (hd : d ≤ 1) {x : T} {r : ℝ} (hr : 0 < r)
    (hsph : ∀ t ∈ Icc c d, dist x (k t) = r) {t₀ : ℝ} (ht₀ : t₀ ∈ Ioo c d) :
    k t₀ ∉ vertices T := by
  have hI : ∀ t ∈ Icc c d, t ∈ Icc (0 : ℝ) 1 := fun t ht => ⟨hc.trans ht.1, ht.2.trans hd⟩
  have ht₀I : t₀ ∈ Icc c d := Ioo_subset_Icc_self ht₀
  set y := k t₀
  have hne : ∀ t ∈ Icc c d, t ≠ t₀ → k t ≠ y := fun t ht htt e =>
    htt (hk.2 (hI t ht) (hI t₀ ht₀I) e)
  rintro (htip | hbr)
  · -- an interior point of an arc has order at least two
    have hy0 : y ≠ k 0 := fun e => by
      have := hk.2 (hI t₀ ht₀I) ⟨le_rfl, zero_le_one⟩ e; linarith [ht₀.1]
    have hy1 : y ≠ k 1 := fun e => by
      have := hk.2 (hI t₀ ht₀I) ⟨zero_le_one, le_rfl⟩ e; linarith [ht₀.2]
    have := two_le_order_of_mem_arc hD hk.isArcBetween ⟨t₀, hI t₀ ht₀I, rfl⟩ hy0 hy1
    rw [show order y = 1 from htip] at this; exact absurd this (by decide)
  · -- a third component, approached by points off the arc
    have hcy := hne c ⟨le_rfl, hcd.le⟩ ht₀.1.ne
    have hdy := hne d ⟨hcd.le, le_rfl⟩ ht₀.2.ne'
    obtain ⟨S, hSy, hS3, hSinj⟩ := exists_points_of_le_order (show ((3 : ℕ) : ℕ∞) ≤ order y
      from hbr)
    obtain ⟨w, hwS, hw1, hw2⟩ : ∃ w ∈ S, connectedComponentIn {y}ᶜ w ≠
        connectedComponentIn {y}ᶜ (k c) ∧ connectedComponentIn {y}ᶜ w ≠
        connectedComponentIn {y}ᶜ (k d) := by
      by_contra hall
      push Not at hall
      have hsub : connectedComponentIn {y}ᶜ '' S ⊆
          {connectedComponentIn {y}ᶜ (k c), connectedComponentIn {y}ᶜ (k d)} := by
        rintro _ ⟨w, hw, rfl⟩
        by_cases h1 : connectedComponentIn {y}ᶜ w = connectedComponentIn {y}ᶜ (k c)
        · exact Or.inl h1
        · exact Or.inr (hall w hw h1)
      have := encard_le_encard hsub
      rw [hSinj.encard_image, hS3] at this
      have h2' : ((3 : ℕ) : ℕ∞) ≤ 2 := this.trans ((encard_insert_le _ _).trans
        (by rw [encard_singleton]; rfl))
      exact absurd h2' (by decide)
    have hwy : w ≠ y := hSy hwS
    have hxy : x ≠ y := fun e => hr.ne (by rw [← hsph t₀ ht₀I, e]; exact (dist_self _).symm)
    set m := min (dist y (k c)) (dist y (k d))
    have hm : 0 < m := lt_min (dist_pos.2 (Ne.symm hcy)) (dist_pos.2 (Ne.symm hdy))
    obtain ⟨z, hzC, hzy⟩ := Metric.mem_closure_iff.1 (mem_closure_cc hwy)
      (min (m / 2) (dist y x)) (lt_min (by positivity) (dist_pos.2 (Ne.symm hxy)))
    have hzy' : dist z y < m / 2 := by rw [dist_comm]; exact hzy.trans_le (min_le_left _ _)
    have hzx : z ≠ x := fun e => by
      rw [e] at hzy; exact lt_irrefl _ (hzy.trans_le (min_le_right _ _))
    -- `z` is not on the arc: the two halves lie in the components of its ends
    have hhalf : ∀ t ∈ Icc c d, t ≠ t₀ → connectedComponentIn {y}ᶜ (k t) =
        connectedComponentIn {y}ᶜ (k c) ∨ connectedComponentIn {y}ᶜ (k t) =
        connectedComponentIn {y}ᶜ (k d) := by
      intro t ht htt
      rcases lt_or_gt_of_ne htt with h | h
      · left
        have hpc : IsPreconnected (k '' Icc c t) := hk.isPreconnected_image
        have hsub : k '' Icc c t ⊆ {y}ᶜ := by
          rintro _ ⟨u, hu, rfl⟩
          exact hne u ⟨hu.1, hu.2.trans ht.2⟩ (by linarith [hu.2])
        exact (connectedComponentIn_eq (hpc.subset_connectedComponentIn
          ⟨c, ⟨le_rfl, ht.1⟩, rfl⟩ hsub ⟨t, ⟨ht.1, le_rfl⟩, rfl⟩)).symm
      · right
        have hpc : IsPreconnected (k '' Icc t d) := hk.isPreconnected_image
        have hsub : k '' Icc t d ⊆ {y}ᶜ := by
          rintro _ ⟨u, hu, rfl⟩
          exact hne u ⟨ht.1.trans hu.1, hu.2⟩ (by linarith [hu.1])
        exact connectedComponentIn_eq (hpc.subset_connectedComponentIn
          ⟨t, ⟨le_rfl, ht.2⟩, rfl⟩ hsub ⟨d, ⟨ht.2, le_rfl⟩, rfl⟩)
    have hzI : ∀ t ∈ Icc c d, k t ≠ z := by
      intro t ht e
      by_cases htt : t = t₀
      · rw [htt] at e; exact (connectedComponentIn_subset _ _ hzC : z ∈ ({y}ᶜ : Set T)) e.symm
      have hz' : connectedComponentIn {y}ᶜ z = connectedComponentIn {y}ᶜ w :=
        (connectedComponentIn_eq hzC).symm
      rcases hhalf t ht htt with h | h <;> rw [e, hz'] at h
      · exact hw1 h
      · exact hw2 h
    rcases sphere_strictMonoOn h2 hk hc hcd.le hd hr hsph hzI hzx with hmono | hanti
    · have := hmono ⟨le_rfl, hcd.le⟩ ht₀I ht₀.1
      simp only at this
      have h1 := dist_triangle y z (k c)
      have h3 : m ≤ dist y (k c) := min_le_left _ _
      rw [dist_comm y z] at h1; linarith
    · have := hanti ht₀I ⟨hcd.le, le_rfl⟩ ht₀.2
      simp only at this
      have h1 := dist_triangle y z (k d)
      have h3 : m ≤ dist y (k d) := min_le_right _ _
      rw [dist_comm y z] at h1; linarith

end Sphere

section Tree

variable [CompactSpace T] [ConnectedSpace T] [LocallyConnectedSpace T] [Nontrivial T]
  (hT : TreeHyp T) (h2 : MidsetsAtMostTwo T)
include hT h2

omit [Nontrivial T] in
/-- **Lemma 6.2 (c)**, second part: a spherical arc lies in one edge. -/
theorem sphere_in_edge {k : ℝ → T} (hk : IsArcParam k) {c d : ℝ} (hc : 0 ≤ c) (hcd : c < d)
    (hd : d ≤ 1) {x : T} {r : ℝ} (hr : 0 < r) (hsph : ∀ t ∈ Icc c d, dist x (k t) = r) :
    ∃ ℓ, IsEdge ℓ ∧ k '' Icc c d ⊆ ℓ := by
  set t₀ := (c + d) / 2
  have ht₀ : t₀ ∈ Ioo c d := ⟨by simp only [t₀]; linarith, by simp only [t₀]; linarith⟩
  have hV := no_vertex_inside h2 hT.noSCC hk hc hcd hd hr hsph ht₀
  refine ⟨_, isEdge_closure_cc hV, ?_⟩
  have hsub : k '' Ioo c d ⊆ connectedComponentIn (vertices T)ᶜ (k t₀) :=
    hk.isPreconnected_image_Ioo.subset_connectedComponentIn ⟨t₀, ht₀, rfl⟩
      (by rintro _ ⟨t, ht, rfl⟩; exact no_vertex_inside h2 hT.noSCC hk hc hcd hd hr hsph ht)
  calc k '' Icc c d = k '' closure (Ioo c d) := by rw [closure_Ioo hcd.ne]
    _ ⊆ closure (k '' Ioo c d) := image_closure_subset_closure_image hk.1
    _ ⊆ _ := closure_mono hsub

omit [Nontrivial T] h2 in
/-- An arc parametrization of a spherical arc contains, inside a fixed edge parametrization,
a spherical subarc with rational parameters. -/
theorem exists_rational_subarc {γ : ℝ → T} (hγ : IsEdgeParam γ) {A : Set T}
    (hA : IsPreconnected A) (hAℓ : A ⊆ γ '' Icc 0 1) {p q : T} (hp : p ∈ A) (hq : q ∈ A)
    (hpq : p ≠ q) : ∃ q₁ q₂ : ℚ, 0 ≤ (q₁ : ℝ) ∧ (q₁ : ℝ) < q₂ ∧ (q₂ : ℝ) ≤ 1 ∧
      γ '' Icc (q₁ : ℝ) q₂ ⊆ A := by
  obtain ⟨α, hα, rfl⟩ := hAℓ hp
  obtain ⟨β, hβ, rfl⟩ := hAℓ hq
  have hαβ : α ≠ β := fun e => hpq (e ▸ rfl)
  obtain ⟨k, hk, hk0, hk1, hkim⟩ := hγ.arc.exists_subarc hα hβ hαβ
  have hseg : seg (γ α) (γ β) = γ '' uIcc α β := by
    rw [← hkim, seg_eq hT.noSCC (show IsArcBetween (k '' Icc 0 1) (γ α) (γ β) by
      have := hk.isArcBetween; rwa [hk0, hk1] at this)]
  have hsub : γ '' uIcc α β ⊆ A := hseg ▸ seg_subset hT.noSCC hA hp hq
  rcases lt_or_gt_of_ne hαβ with h | h
  · obtain ⟨q₁, hq₁⟩ := exists_rat_btwn h
    obtain ⟨q₂, hq₂⟩ := exists_rat_btwn hq₁.2
    refine ⟨q₁, q₂, hα.1.trans hq₁.1.le, hq₂.1, hq₂.2.le.trans hβ.2, ?_⟩
    refine (image_mono fun t ht => ?_).trans hsub
    rw [uIcc_of_le h.le]; exact ⟨hq₁.1.le.trans ht.1, ht.2.trans hq₂.2.le⟩
  · obtain ⟨q₁, hq₁⟩ := exists_rat_btwn h
    obtain ⟨q₂, hq₂⟩ := exists_rat_btwn hq₁.2
    refine ⟨q₁, q₂, hβ.1.trans hq₁.1.le, hq₂.1, hq₂.2.le.trans hα.2, ?_⟩
    refine (image_mono fun t ht => ?_).trans hsub
    rw [uIcc_of_ge h.le]; exact ⟨hq₁.1.le.trans ht.1, ht.2.trans hq₂.2.le⟩

/-- **Lemma 6.2 (d)**: the set of centers of spherical arcs is countable. -/
theorem centers_countable : {x : T | ∃ I r, IsSphericalArc I x r}.Countable := by
  classical
  have hne : Nonempty (ℝ → T) := ⟨fun _ => Classical.arbitrary T⟩
  have hP : ∀ ℓ ∈ {ℓ : Set T | IsEdge ℓ}, ∃ γ : ℝ → T, IsEdgeParam γ ∧ γ '' Icc 0 1 = ℓ :=
    fun ℓ hℓ => exists_param_of_isEdge hT hℓ
  choose! P hPe hPim using hP
  set Cent : Set T × ℚ × ℚ → Set T := fun e => {x | ∃ r > 0, ∀ t ∈ Icc (e.2.1 : ℝ) e.2.2,
    dist x (P e.1 t) = r}
  have hsub : {x : T | ∃ I r, IsSphericalArc I x r} ⊆
      ⋃ e ∈ {e : Set T × ℚ × ℚ | IsEdge e.1 ∧ 0 ≤ (e.2.1 : ℝ) ∧ (e.2.1 : ℝ) < e.2.2 ∧
        (e.2.2 : ℝ) ≤ 1}, Cent e := by
    rintro x ⟨I, r, ⟨hI, hr, hIs⟩⟩
    obtain ⟨p, q, hpq⟩ := hI.exists_isArcBetween
    obtain ⟨k, hk, hkim, hk0, hk1⟩ := hpq.exists_param
    have hsph : ∀ t ∈ Icc (0 : ℝ) 1, dist x (k t) = r := fun t ht => by
      have := hIs (hkim ▸ ⟨t, ht, rfl⟩ : k t ∈ I); rw [mem_sphere, dist_comm] at this; exact this
    obtain ⟨ℓ, hℓ, hIℓ⟩ := sphere_in_edge hT h2 hk le_rfl zero_lt_one le_rfl hr hsph
    rw [hkim, ← hPim ℓ hℓ] at hIℓ
    obtain ⟨q₁, q₂, h1, h12, h2', hsubI⟩ := exists_rational_subarc hT (hPe ℓ hℓ)
      (hkim ▸ hk.isPreconnected_image) hIℓ hpq.left_mem hpq.right_mem hpq.ne
    refine mem_biUnion (x := (ℓ, q₁, q₂)) ⟨hℓ, h1, h12, h2'⟩ ⟨r, hr, fun t ht => ?_⟩
    have := hIs (hsubI ⟨t, ht, rfl⟩); rw [mem_sphere, dist_comm] at this; exact this
  refine Countable.mono hsub (Countable.biUnion ?_ fun e he => (Subsingleton.countable ?_))
  · have hE : {ℓ : Set T | IsEdge ℓ}.Countable := hT.edges_finite.countable
    refine Countable.mono ?_ (hE.prod (Set.countable_univ.prod Set.countable_univ))
    intro e he
    exact ⟨he.1, mem_univ _, mem_univ _⟩
  · rintro x ⟨r, hr, hx⟩ x' ⟨r', hr', hx'⟩
    exact (sphere_center_unique h2 (hPe e.1 he.1).arc he.2.1 he.2.2.1 he.2.2.2 hr hx hr' hx').symm


omit hT h2 in
/-- A function strictly monotone (or antitone) on `[c, d]` has no local extremum inside. -/
theorem not_isLocalExtr_of_strictMono {f : ℝ → ℝ} {c d s : ℝ} (hs : s ∈ Ioo c d)
    (hf : StrictMonoOn f (Icc c d) ∨ StrictAntiOn f (Icc c d)) : ¬ IsLocalExtr f s := by
  intro hloc
  have key : ∃ ε > 0, ∀ y, dist y s < ε → y ∈ Icc c d := by
    refine ⟨min (s - c) (d - s), lt_min (by linarith [hs.1]) (by linarith [hs.2]), fun y hy => ?_⟩
    rw [Real.dist_eq, abs_lt] at hy
    exact ⟨by linarith [min_le_left (s - c) (d - s)], by linarith [min_le_right (s - c) (d - s)]⟩
  obtain ⟨ε₀, hε₀, hI⟩ := key
  have hsI : s ∈ Icc c d := Ioo_subset_Icc_self hs
  -- two test points on both sides inside any given radius
  have test : ∀ ε₁ > 0, ∃ y₁ y₂, y₁ < s ∧ s < y₂ ∧ y₁ ∈ Icc c d ∧ y₂ ∈ Icc c d ∧
      dist y₁ s < ε₁ ∧ dist y₂ s < ε₁ := by
    intro ε₁ hε₁
    set ε := min ε₀ ε₁ / 2
    have hε : 0 < ε := by positivity
    have hεlt : ε < min ε₀ ε₁ := by simp only [ε]; linarith [lt_min hε₀ hε₁]
    have d1 : dist (s - ε) s < min ε₀ ε₁ := by
      rw [Real.dist_eq, show s - ε - s = -ε by ring, abs_neg, abs_of_pos hε]; exact hεlt
    have d2 : dist (s + ε) s < min ε₀ ε₁ := by
      rw [Real.dist_eq, show s + ε - s = ε by ring, abs_of_pos hε]; exact hεlt
    exact ⟨s - ε, s + ε, by linarith, by linarith, hI _ (d1.trans_le (min_le_left _ _)),
      hI _ (d2.trans_le (min_le_left _ _)), d1.trans_le (min_le_right _ _),
      d2.trans_le (min_le_right _ _)⟩
  rcases hloc with h | h
  · obtain ⟨ε₁, hε₁, hb⟩ := Metric.eventually_nhds_iff.1 h
    obtain ⟨y₁, y₂, l1, l2, m1, m2, d1, d2⟩ := test ε₁ hε₁
    have b1 : f s ≤ f y₁ := hb d1
    have b2 : f s ≤ f y₂ := hb d2
    rcases hf with hf | hf
    · exact not_le.2 (hf m1 hsI l1) b1
    · exact not_le.2 (hf hsI m2 l2) b2
  · obtain ⟨ε₁, hε₁, hb⟩ := Metric.eventually_nhds_iff.1 h
    obtain ⟨y₁, y₂, l1, l2, m1, m2, d1, d2⟩ := test ε₁ hε₁
    have b1 : f y₁ ≤ f s := hb d1
    have b2 : f y₂ ≤ f s := hb d2
    rcases hf with hf | hf
    · exact not_le.2 (hf hsI m2 l2) b2
    · exact not_le.2 (hf m1 hsI l1) b1

/-- **Lemma 6.2** (intrinsic form). Let `I` be a spherical arc with center `x` and radius `r`.
(a) for every `y ∉ I ∪ {x}`, `h_y` is injective (equivalently, strictly monotone) on `I`;
(b) the center is unique, and every nondegenerate subarc of `I` is spherical with the same center;
(c) no point of `I` other than its ends is a vertex, and `I` lies in one edge;
(d) the set of centers of spherical arcs is countable. -/
theorem lemma_6_2 {I : Set T} {x : T} {r : ℝ} (hI : IsSphericalArc I x r) :
    (∀ y, y ∉ I → y ≠ x → InjOn (dist y) I) ∧
    ((∀ x' r', I ⊆ sphere x' r' → x' = x) ∧ ∀ J ⊆ I, IsArc J → IsSphericalArc J x r) ∧
    ((∀ p q, IsArcBetween I p q → ∀ z ∈ I, z ≠ p → z ≠ q → z ∉ vertices T) ∧
      ∃ ℓ, IsEdge ℓ ∧ I ⊆ ℓ) ∧
    {x : T | ∃ I r, IsSphericalArc I x r}.Countable := by
  obtain ⟨hIa, hr, hIs⟩ := hI
  obtain ⟨p, q, hpq⟩ := hIa.exists_isArcBetween
  obtain ⟨k, hk, hkim, hk0, hk1⟩ := hpq.exists_param
  have hsph : ∀ t ∈ Icc (0 : ℝ) 1, dist x (k t) = r := fun t ht => by
    have := hIs (hkim ▸ ⟨t, ht, rfl⟩ : k t ∈ I); rw [mem_sphere, dist_comm] at this; exact this
  refine ⟨?_, ⟨?_, fun J hJ hJa => ⟨hJa, hr, hJ.trans hIs⟩⟩, ⟨?_, ?_⟩, centers_countable hT h2⟩
  · intro y hy hyx
    have hyI : ∀ t ∈ Icc (0 : ℝ) 1, k t ≠ y := fun t ht e => hy (hkim ▸ ⟨t, ht, e⟩)
    have hmono := sphere_strictMonoOn h2 hk le_rfl zero_le_one le_rfl hr hsph hyI hyx
    rw [← hkim]
    rintro _ ⟨u, hu, rfl⟩ _ ⟨v, hv, rfl⟩ huv
    rcases hmono with h | h
    · exact congrArg k (h.injOn hu hv huv)
    · exact congrArg k (h.injOn hu hv huv)
  · intro x' r' hx'
    by_cases hr' : 0 < r'
    · have hsph' : ∀ t ∈ Icc (0 : ℝ) 1, dist x' (k t) = r' := fun t ht => by
        have := hx' (hkim ▸ ⟨t, ht, rfl⟩ : k t ∈ I); rw [mem_sphere, dist_comm] at this
        exact this
      exact sphere_center_unique h2 hk le_rfl zero_lt_one le_rfl hr hsph hr' hsph'
    · exfalso
      have h0 := hx' (hkim ▸ ⟨0, ⟨le_rfl, zero_le_one⟩, rfl⟩ : k 0 ∈ I)
      have h1 := hx' (hkim ▸ ⟨1, ⟨zero_le_one, le_rfl⟩, rfl⟩ : k 1 ∈ I)
      rw [mem_sphere] at h0 h1
      have e0 : k 0 = x' := dist_le_zero.1 (h0.le.trans (not_lt.1 hr'))
      have e1 : k 1 = x' := dist_le_zero.1 (h1.le.trans (not_lt.1 hr'))
      exact zero_ne_one (hk.2 ⟨le_rfl, zero_le_one⟩ ⟨zero_le_one, le_rfl⟩ (e0.trans e1.symm))
  · intro p' q' hpq' z hz hzp hzq
    obtain ⟨k', hk', hkim', hk0', hk1'⟩ := hpq'.exists_param
    have hsph' : ∀ t ∈ Icc (0 : ℝ) 1, dist x (k' t) = r := fun t ht => by
      have := hIs (hkim' ▸ ⟨t, ht, rfl⟩ : k' t ∈ I); rw [mem_sphere, dist_comm] at this
      exact this
    obtain ⟨s, hs, rfl⟩ : z ∈ k' '' Icc 0 1 := hkim' ▸ hz
    have hs' : s ∈ Ioo (0 : ℝ) 1 := ⟨lt_of_le_of_ne hs.1 (fun e => hzp (by rw [← e, hk0'])),
      lt_of_le_of_ne hs.2 (fun e => hzq (by rw [e, hk1']))⟩
    exact no_vertex_inside h2 hT.noSCC hk' le_rfl zero_lt_one le_rfl hr hsph' hs'
  · rw [← hkim]; exact sphere_in_edge hT h2 hk le_rfl zero_lt_one le_rfl hr hsph

omit h2 in
/-- **Lemma 6.3 (off-sphere parity).** Let `I` be a spherical arc with center `x` and radius `r`,
`p` an interior point of `I`, and `b ≠ p` with `h_x(b) ≠ r`. If `(p, b)` is strict, then
`N(p, b)` is even. -/
theorem lemma_6_3 (hDMP : HasDMP T) {I : Set T} {x : T} {r : ℝ} (hI : IsSphericalArc I x r)
    {e₁ e₂ : T} (hIe : IsArcBetween I e₁ e₂) {p : T} (hp : p ∈ I) (hp1 : p ≠ e₁) (hp2 : p ≠ e₂)
    {b : T} (hb : dist x b ≠ r) (h : IsStrictPair p b) : Even (oddCount p b) := by
  by_contra hodd
  rw [Nat.not_even_iff_odd] at hodd
  have h2 : MidsetsAtMostTwo T := fun p q hpq => (hDMP p q hpq).le
  obtain ⟨-, -, -, h4⟩ := cor_5_5 hT hDMP h
  obtain ⟨y₁, t, -, -, ht⟩ := h4 hodd
  have htM : dist t p = dist t b := sgnf_eq_zero_iff.1 ht.2.1
  have hxp : dist x p = r := by rw [dist_comm]; exact hI.2.2 hp
  have htp : t ≠ p := by
    intro e; subst e; exact (sgnf_left_neg h.1).ne ht.2.1
  have htx : t ≠ x := by
    intro e; subst e; exact hb (htM.symm.trans hxp)
  have hloc : IsLocalExtr (dist t) p := (touch_isLocalExtr hT hDMP h hodd ht).1
  obtain ⟨k, hk, hkim, hk0, hk1⟩ := hIe.exists_param
  obtain ⟨s₀, hs₀, rfl⟩ : p ∈ k '' Icc 0 1 := hkim ▸ hp
  have hs₀' : s₀ ∈ Ioo (0 : ℝ) 1 := ⟨lt_of_le_of_ne hs₀.1 (fun e => hp1 (by rw [← e, hk0])),
    lt_of_le_of_ne hs₀.2 (fun e => hp2 (by rw [e, hk1]))⟩
  have hev : ∀ᶠ s in 𝓝 s₀, k s ≠ t := hk.1.continuousAt.eventually_ne (Ne.symm htp)
  obtain ⟨δ, hδ, hball⟩ := Metric.eventually_nhds_iff.1 hev
  set δ' := min (δ / 2) (min (s₀ / 2) ((1 - s₀) / 2))
  have hδ' : 0 < δ' := lt_min (by linarith) (lt_min (by linarith [hs₀'.1]) (by linarith [hs₀'.2]))
  have hδ1 : δ' ≤ δ / 2 := min_le_left _ _
  have hδ2 : δ' ≤ s₀ / 2 := (min_le_right _ _).trans (min_le_left _ _)
  have hδ3 : δ' ≤ (1 - s₀) / 2 := (min_le_right _ _).trans (min_le_right _ _)
  have hc : 0 ≤ s₀ - δ' := by linarith
  have hd : s₀ + δ' ≤ 1 := by linarith
  have hcd : s₀ - δ' ≤ s₀ + δ' := by linarith
  have hsph : ∀ s ∈ Icc (s₀ - δ') (s₀ + δ'), dist x (k s) = r := fun s hs => by
    have := hI.2.2 (hkim ▸ ⟨s, ⟨hc.trans hs.1, hs.2.trans hd⟩, rfl⟩ : k s ∈ I)
    rw [mem_sphere, dist_comm] at this; exact this
  have hyI : ∀ s ∈ Icc (s₀ - δ') (s₀ + δ'), k s ≠ t := fun s hs => hball (by
    rw [Real.dist_eq, abs_lt]; constructor <;> linarith [hs.1, hs.2])
  have hmono := sphere_strictMonoOn h2 hk hc hcd hd hI.2.1 hsph hyI htx
  exact not_isLocalExtr_of_strictMono ⟨by linarith, by linarith⟩ hmono
    (hloc.comp_continuous hk.1.continuousAt)

end Tree

end TopologyByExample.DoubleMidset

end
end _Consolidated_007

-- Source: DoubleMidset/OddBox.lean
section _Consolidated_008

/-!
# Odd boxes lie on a sphere (Lemma 6.6, Proposition 6.5, Corollary 6.7)

The proof follows the paper's five stages.

* (S1) Baire category in the parameter square gives uniform separation `ρ` of the two midset
  points on a smaller square.
* (S2)–(S3) Near a fixed pair the midset has one point near the crossing `y₀` and one near the
  touch `t₀`; the point near `y₀` is protected (opposite signs at two test points) and hence a
  crossing, so the point near `t₀` is the touch. It is the unique zero of a jointly continuous
  function on a compact parameter interval, hence depends continuously on the pair
  (`continuousOn_of_unique_zero`; this replaces the Hausdorff continuity of (S2)).
* (S4) The grid lemma forces the touch to be constant.
* (S5) Off-sphere parity (Lemma 6.3) extends the sphere to the whole box.

## Provenance

Adapted from Lucas Alves de Almeida, *The Double Midset Conjecture for Metric Continua*
(preprint, Zenodo doi:10.5281/zenodo.24447758, Palomar `PALOMAR-2026-11-22-000025` v1),
repository https://github.com/LucasAlves8Sp/Double-midset-conjecture-for-metric-continua,
commit `b675cf4ad3986e7ae48e7bebefa9d78e93b98d39`,
file `lean/DoubleMidset/OddBox.lean`, released under the Apache License 2.0.
Changes: ported from Lean `v4.35.0-rc2` and Mathlib `v4.35.0-rc2` to this repository's pinned Lean
and Mathlib; namespace `DoubleMidset` moved to `TopologyByExample.DoubleMidset`; `push_neg`
updated to `push Not`; deprecated Mathlib names updated; numeric subtype projections replaced by
`.val`/`.property`; goal-changing `show` replaced by `change`; `haveI`/`letI` replaced by
`have`/`let`; unused section variables omitted via `omit ... in`; `set_option
linter.longDeclaration false in` added to declarations over 200 lines; long lines wrapped to 100
columns; no statement of the paper changed.

Per the upstream `AI_DISCLOSURE.md`, the upstream Lean code was written by Claude Opus 5.5 at the
request of Lucas Alves de Almeida (the mathematical proof and paper were developed with extensive
assistance from Claude Opus 5.5, ChatGPT Astra 6.2, and ChatGPT Sol 6.1). This port was made by
Antigravity (Google's AI model) working under the direction of David R. MacIver, following Lucas
Wiman's (`lucaswiman`) identification of the formalization; the upstream author has not reviewed
this port.
-/

@[expose] public section

open Set Topology Function Metric Filter

namespace TopologyByExample.DoubleMidset

universe u

section Generic

/-- Projection along a compact set preserves closedness. -/
theorem isClosed_fst_image_inter {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    {Z : Set (X × Y)} (hZ : IsClosed Z) {K : Set Y} (hK : IsCompact K) :
    IsClosed (Prod.fst '' (Z ∩ univ ×ˢ K)) := by
  have : CompactSpace K := isCompact_iff_compactSpace.1 hK
  set Z' : Set (X × K) := (fun p : X × K => (p.1, (p.2 : Y))) ⁻¹' Z
  have hZ' : IsClosed Z' := hZ.preimage (continuous_fst.prodMk (continuous_subtypeVal.comp
    continuous_snd))
  have := isClosedMap_fst_of_compactSpace (X := X) (Y := K) Z' hZ'
  convert this using 1
  ext x; constructor
  · rintro ⟨⟨x, y⟩, ⟨hz, -, hy⟩, rfl⟩; exact ⟨(x, ⟨y, hy⟩), hz, rfl⟩
  · rintro ⟨⟨x, ⟨y, hy⟩⟩, hz, rfl⟩; exact ⟨(x, y), ⟨hz, mem_univ _, hy⟩, rfl⟩

/-- The unique zero, in a compact set, of a jointly continuous function depends continuously on
the parameter. -/
theorem continuousOn_of_unique_zero {X : Type*} [TopologicalSpace X] {F : X → ℝ → ℝ}
    (hF : Continuous fun p : X × ℝ => F p.1 p.2) {K : Set ℝ} (hK : IsCompact K) {R : Set X}
    {q : X → ℝ} (hq : ∀ p ∈ R, q p ∈ K ∧ F p (q p) = 0)
    (huniq : ∀ p ∈ R, ∀ x ∈ K, F p x = 0 → x = q p) : ContinuousOn q R := by
  rw [continuousOn_iff_isClosed]
  intro t ht
  set Z : Set (X × ℝ) := {p | F p.1 p.2 = 0}
  have hZ : IsClosed Z := isClosed_eq hF continuous_const
  refine ⟨_, isClosed_fst_image_inter hZ (hK.inter_left ht), ?_⟩
  ext p; constructor
  · rintro ⟨hpt, hpR⟩
    exact ⟨⟨(p, q p), ⟨(hq p hpR).2, mem_univ _, hpt, (hq p hpR).1⟩, rfl⟩, hpR⟩
  · rintro ⟨⟨⟨p', x⟩, ⟨hz, -, hxt, hxK⟩, rfl⟩, hpR⟩
    refine ⟨?_, hpR⟩
    rw [mem_preimage, ← huniq p' hpR x hxK hz]; exact hxt

theorem neg_of_signs {a b c d : ℝ} (h1 : 0 < a * c) (h2 : 0 < b * d) (h3 : c * d < 0) :
    a * b < 0 := by
  refine lt_of_not_ge fun h => (mul_pos h1 h2).not_ge ?_
  rw [mul_mul_mul_comm]
  exact mul_nonpos_of_nonneg_of_nonpos h h3.le

end Generic

variable {T : Type u} [MetricSpace T] [CompactSpace T] [ConnectedSpace T]
  [LocallyConnectedSpace T] [Nontrivial T] (hT : TreeHyp T)
include hT

omit [CompactSpace T] [ConnectedSpace T] [LocallyConnectedSpace T] [Nontrivial T] hT in
theorem continuous_sgnf_param {X : Type*} [TopologicalSpace X] {A B : X → T} (hA : Continuous A)
    (hB : Continuous B) {Y : X → T} (hY : Continuous Y) :
    Continuous fun x => sgnf (A x) (B x) (Y x) :=
  (hY.dist hA).sub (hY.dist hB)

omit [CompactSpace T] [ConnectedSpace T] [LocallyConnectedSpace T] [Nontrivial T] hT in
theorem IsStrictPair.symm {a b : T} (h : IsStrictPair a b) : IsStrictPair b a :=
  ⟨h.1.symm, fun u hu e => h.2 u hu (by unfold sgnf at e ⊢; linarith)⟩

/-- **(5.2)**: `N(b, a) ≡ N(a, b) (mod 2)` for a strict pair. -/
theorem odd_oddCount_swap {a b : T} (h : IsStrictPair a b) (hodd : Odd (oddCount a b)) :
    Odd (oddCount b a) := by
  have hfin : (oddVertices T).Finite := hT.vertices_finite.subset fun u hu => hu.1
  have hsplit : oddVertices T = {u | u ∈ oddVertices T ∧ sgnf a b u < 0} ∪
      {u | u ∈ oddVertices T ∧ sgnf b a u < 0} := by
    ext u; constructor
    · intro hu
      rcases lt_or_gt_of_ne (h.2 u hu.1) with hl | hg
      · exact Or.inl ⟨hu, hl⟩
      · exact Or.inr ⟨hu, by unfold sgnf at hg ⊢; linarith⟩
    · rintro (hu | hu) <;> exact hu.1
  have hdisj : Disjoint {u | u ∈ oddVertices T ∧ sgnf a b u < 0}
      {u | u ∈ oddVertices T ∧ sgnf b a u < 0} := by
    rw [Set.disjoint_left]; rintro u ⟨-, h1⟩ ⟨-, h2⟩; unfold sgnf at h1 h2; linarith
  have hcard := ncard_union_eq hdisj (hfin.subset fun u hu => hu.1) (hfin.subset fun u hu => hu.1)
  rw [← hsplit] at hcard
  have hev := even_ncard_oddVertices hT
  unfold oddCount at hodd ⊢
  rw [hcard] at hev
  rcases hodd with ⟨k, hk⟩
  rcases hev with ⟨m, hm⟩
  exact ⟨m - k - 1, by omega⟩

omit hT [CompactSpace T] [ConnectedSpace T] [LocallyConnectedSpace T] [Nontrivial T] in
/-- An open edge contains no vertex. -/
theorem IsOpenEdge.notMem_vertices {W : Set T} (hW : IsOpenEdge W) {x : T} (hx : x ∈ W) :
    x ∉ vertices T := by
  obtain ⟨y, -, rfl⟩ := hW; exact connectedComponentIn_subset _ _ hx

/-- A point of an open set of edge points lies in a parameter interval of an edge
parametrization whose image is in the set. -/
theorem exists_param_interval {U : Set T} (hU : IsOpen U) {a : T} (ha : a ∈ U)
    (hav : a ∉ vertices T) : ∃ γ : ℝ → T, IsEdgeParam γ ∧
      γ '' Ioo 0 1 = connectedComponentIn (vertices T)ᶜ a ∧ ∃ α β : ℝ, 0 ≤ α ∧ α < β ∧ β ≤ 1 ∧
      a ∈ γ '' Ioo α β ∧ γ '' Ioo α β ⊆ U := by
  obtain ⟨γ, s, hs, hγ, rfl, hW, -⟩ := exists_edgeParam hT hav
  obtain ⟨δ, hδ, hball⟩ := Metric.isOpen_iff.1 (hU.preimage hγ.arc.1) s ha
  set δ' := min (δ / 2) (min s (1 - s))
  have hδ' : 0 < δ' := lt_min (by linarith) (lt_min hs.1 (by linarith [hs.2]))
  have h1 : δ' ≤ δ / 2 := min_le_left _ _
  have h2 : δ' ≤ s := (min_le_right _ _).trans (min_le_left _ _)
  have h3 : δ' ≤ 1 - s := (min_le_right _ _).trans (min_le_right _ _)
  refine ⟨γ, hγ, hW, s - δ', s + δ', by linarith, by linarith, by linarith,
    ⟨s, ⟨by linarith, by linarith⟩, rfl⟩, ?_⟩
  rintro _ ⟨t, ht, rfl⟩
  exact hball (by rw [mem_ball, Real.dist_eq, abs_lt]; constructor <;> linarith [ht.1, ht.2])

set_option linter.longDeclaration false in
/-- **Lemma 6.6 (continuous selection of the touch)**, parametric form: on a parameter square
of an odd box there is a continuous parameter `q` of the touch, ranging in an open parameter
interval of an edge. -/
theorem param_selection (hDMP : HasDMP T) {γ κ : ℝ → T} (hγ : IsEdgeParam γ)
    (hκ : IsEdgeParam κ) {α₁ β₁ α₂ β₂ : ℝ} (hαβ₁ : α₁ < β₁) (hαβ₂ : α₂ < β₂)
    (hodd : ∀ s ∈ Ioo α₁ β₁, ∀ u ∈ Ioo α₂ β₂,
      IsStrictPair (γ s) (κ u) ∧ Odd (oddCount (γ s) (κ u))) :
    ∃ s₁ s₂ u₁ u₂ : ℝ, s₁ < s₂ ∧ u₁ < u₂ ∧ Ioo s₁ s₂ ⊆ Ioo α₁ β₁ ∧ Ioo u₁ u₂ ⊆ Ioo α₂ β₂ ∧
      ∃ ψ : ℝ → T, IsEdgeParam ψ ∧ ∃ j₁ j₂ : ℝ, 0 ≤ j₁ ∧ j₁ < j₂ ∧ j₂ ≤ 1 ∧
      ∃ q : T × T → ℝ, ContinuousOn q ((γ '' Ioo s₁ s₂) ×ˢ (κ '' Ioo u₁ u₂)) ∧
        ∀ s ∈ Ioo s₁ s₂, ∀ u ∈ Ioo u₁ u₂, q (γ s, κ u) ∈ Ioo j₁ j₂ ∧
          IsTouch (sgnf (γ s) (κ u)) (ψ (q (γ s, κ u))) := by
  classical
  ------------------------------------------------------------------
  -- (S1) uniform separation by Baire category in the parameter square
  set B : Set (ℝ × ℝ) := Ioo α₁ β₁ ×ˢ Ioo α₂ β₂
  have hBo : IsOpen B := isOpen_Ioo.prod isOpen_Ioo
  set Φ : ℝ × ℝ → T × T := fun p => (γ p.1, κ p.2)
  have hΦ : Continuous Φ :=
    (hγ.arc.1.comp continuous_fst).prodMk (hκ.arc.1.comp continuous_snd)
  set Z : ℕ → Set ((ℝ × ℝ) × (T × T)) := fun n => {z | sgnf (Φ z.1).1 (Φ z.1).2 z.2.1 = 0 ∧
    sgnf (Φ z.1).1 (Φ z.1).2 z.2.2 = 0 ∧ 1 / ((n : ℝ) + 1) ≤ dist z.2.1 z.2.2}
  have hA1 : Continuous fun z : (ℝ × ℝ) × (T × T) => (Φ z.1).1 := (hΦ.comp continuous_fst).fst
  have hA2 : Continuous fun z : (ℝ × ℝ) × (T × T) => (Φ z.1).2 := (hΦ.comp continuous_fst).snd
  have hZc : ∀ n, IsClosed (Z n) := fun n =>
    (isClosed_eq (continuous_sgnf_param hA1 hA2 continuous_snd.fst) continuous_const).inter
    ((isClosed_eq (continuous_sgnf_param hA1 hA2 continuous_snd.snd) continuous_const).inter
    (isClosed_le continuous_const (continuous_snd.fst.dist continuous_snd.snd)))
  set A : ℕ → Set (ℝ × ℝ) := fun n => Prod.fst '' Z n
  have hAc : ∀ n, IsClosed (A n) := fun n => isClosedMap_fst_of_compactSpace _ (hZc n)
  have htwo : ∀ p ∈ B, ∃ y z, y ≠ z ∧ midset (Φ p).1 (Φ p).2 = {y, z} := fun p hp =>
    encard_eq_two.1 (hDMP _ _ (hodd p.1 hp.1 p.2 hp.2).1.1)
  have hcover : ⋃ n, (A n ∪ Bᶜ) = univ := by
    refine eq_univ_of_forall fun p => ?_
    by_cases hp : p ∈ B
    · obtain ⟨y, z, hyz, hM⟩ := htwo p hp
      obtain ⟨n, hn⟩ := exists_nat_one_div_lt (dist_pos.2 hyz)
      have hy : y ∈ midset (Φ p).1 (Φ p).2 := hM ▸ (mem_insert _ _)
      have hz : z ∈ midset (Φ p).1 (Φ p).2 := hM ▸ (mem_insert_of_mem _ rfl)
      exact mem_iUnion.2 ⟨n, Or.inl ⟨(p, y, z),
        ⟨sgnf_eq_zero_iff.2 hy, sgnf_eq_zero_iff.2 hz, hn.le⟩, rfl⟩⟩
    · exact mem_iUnion.2 ⟨0, Or.inr hp⟩
  have hdense := dense_iUnion_interior_of_closed
    (fun n => (hAc n).union hBo.isClosed_compl) hcover
  have hBne : B.Nonempty :=
    ⟨((α₁ + β₁) / 2, (α₂ + β₂) / 2), ⟨by linarith, by linarith⟩, ⟨by linarith, by linarith⟩⟩
  obtain ⟨p0, hp0B, hp0U⟩ := hdense.inter_open_nonempty B hBo hBne
  obtain ⟨n, hn⟩ := mem_iUnion.1 hp0U
  set O := interior (A n ∪ Bᶜ) ∩ B
  have hOo : IsOpen O := isOpen_interior.inter hBo
  have hOA : O ⊆ A n := fun p hp =>
    (interior_subset hp.1 : p ∈ A n ∪ Bᶜ).resolve_right fun h => h hp.2
  set ρ : ℝ := 1 / ((n : ℝ) + 1)
  have hρ : 0 < ρ := by positivity
  have hsep : ∀ p ∈ O, ∃ y z, midset (Φ p).1 (Φ p).2 = {y, z} ∧ ρ ≤ dist y z := by
    intro p hp
    obtain ⟨⟨p', y, z⟩, ⟨hy, hz, hd⟩, hpe⟩ := hOA hp
    simp only at hpe
    subst hpe
    have hyz : y ≠ z := fun e => by rw [e, dist_self] at hd; linarith
    refine ⟨y, z, ?_, hd⟩
    have hsub : ({y, z} : Set T) ⊆ midset (Φ p').1 (Φ p').2 := by
      rintro w (rfl | rfl)
      · exact sgnf_eq_zero_iff.1 hy
      · exact sgnf_eq_zero_iff.1 hz
    refine ((toFinite _).eq_of_subset_of_encard_le hsub ?_).symm
    rw [hDMP _ _ (hodd p'.1 hp.2.1 p'.2 hp.2.2).1.1, encard_pair hyz]
  have hp0O : p0 ∈ O := ⟨hn, hp0B⟩
  ------------------------------------------------------------------
  -- the base pair: a crossing `y₀` and a touch `t₀`
  obtain ⟨hstr, hoddp⟩ := hodd p0.1 hp0B.1 p0.2 hp0B.2
  obtain ⟨-, -, -, h4⟩ := cor_5_5 hT hDMP hstr
  obtain ⟨y₀, t₀, hM₀, hy₀, ht₀⟩ := h4 hoddp
  have hρ₀ : ρ ≤ dist y₀ t₀ := by
    obtain ⟨y, z, hM, hd⟩ := hsep p0 hp0O
    change midset (γ p0.1) (κ p0.2) = {y, z} at hM
    rw [hM₀] at hM
    rcases pair_eq_pair_iff.1 hM with ⟨h1, h2⟩ | ⟨h1, h2⟩
    · rw [h1, h2]; exact hd
    · rw [h1, h2, dist_comm]; exact hd
  -- protecting the crossing
  obtain ⟨κ', r₀, hr₀, hκ', hκ'r₀, -, -⟩ := exists_edgeParam hT hy₀.1
  obtain ⟨ε₁, hε₁, hside⟩ := hy₀.along hT hκ'.arc hr₀ hκ'r₀
  obtain ⟨δκ, hδκ, hκball⟩ := Metric.continuous_iff.1 hκ'.arc.1 r₀ (ρ / 3) (by positivity)
  set η := min (min (ε₁ / 2) (δκ / 2)) (min (r₀ / 2) ((1 - r₀) / 2)) with hηdef
  have hη : 0 < η := lt_min (lt_min (by linarith) (by linarith))
    (lt_min (by linarith [hr₀.1]) (by linarith [hr₀.2]))
  have hη1 : η ≤ ε₁ / 2 := (min_le_left _ _).trans (min_le_left _ _)
  have hη2 : η ≤ δκ / 2 := (min_le_left _ _).trans (min_le_right _ _)
  have hη3 : η ≤ r₀ / 2 := (min_le_right _ _).trans (min_le_left _ _)
  have hη4 : η ≤ (1 - r₀) / 2 := (min_le_right _ _).trans (min_le_right _ _)
  have hsign₀ : sgnf (γ p0.1) (κ p0.2) (κ' (r₀ - η)) * sgnf (γ p0.1) (κ p0.2) (κ' (r₀ + η)) < 0 :=
    hside _ ⟨by linarith, by linarith⟩ _ ⟨by linarith, by linarith⟩
  have hκIcc : κ' '' Icc (r₀ - η) (r₀ + η) ⊆ ball y₀ (ρ / 3) := by
    rintro _ ⟨r, hr, rfl⟩
    rw [← hκ'r₀]
    exact hκball r (by rw [Real.dist_eq, abs_lt]; constructor <;> linarith [hr.1, hr.2])
  -- the touch side
  obtain ⟨ψ, q₀, hq₀, hψ, hψq₀, -, -⟩ := exists_edgeParam hT ht₀.1
  obtain ⟨δψ, hδψ, hψball⟩ := Metric.continuous_iff.1 hψ.arc.1 q₀ (ρ / 3) (by positivity)
  set η' := min (δψ / 2) (min (q₀ / 4) ((1 - q₀) / 4)) with hη'def
  have hη' : 0 < η' := lt_min (by linarith) (lt_min (by linarith [hq₀.1]) (by linarith [hq₀.2]))
  have hη'1 : η' ≤ δψ / 2 := min_le_left _ _
  have hη'2 : η' ≤ q₀ / 4 := (min_le_right _ _).trans (min_le_left _ _)
  have hη'3 : η' ≤ (1 - q₀) / 4 := (min_le_right _ _).trans (min_le_right _ _)
  have hψK : ψ '' Icc (q₀ - η') (q₀ + η') ⊆ ball t₀ (ρ / 3) := by
    rintro _ ⟨r, hr, rfl⟩
    rw [← hψq₀]
    exact hψball r (by rw [Real.dist_eq, abs_lt]; constructor <;> linarith [hr.1, hr.2])
  have hO1 : IsOpen (κ' '' Ioo (r₀ - η) (r₀ + η)) :=
    hκ'.isOpen_image_Ioo hT (by linarith) (by linarith)
  have hO2 : IsOpen (ψ '' Ioo (q₀ - η') (q₀ + η')) :=
    hψ.isOpen_image_Ioo hT (by linarith) (by linarith)
  obtain ⟨e1, he1, hb1⟩ := Metric.isOpen_iff.1 hO1 y₀
    ⟨r₀, ⟨by linarith, by linarith⟩, hκ'r₀⟩
  obtain ⟨e2, he2, hb2⟩ := Metric.isOpen_iff.1 hO2 t₀
    ⟨q₀, ⟨by linarith, by linarith⟩, hψq₀⟩
  set ε := min (min e1 e2) (ρ / 3) with hεdef
  have hε : 0 < ε := lt_min (lt_min he1 he2) (by positivity)
  have hεe1 : ε ≤ e1 := (min_le_left _ _).trans (min_le_left _ _)
  have hεe2 : ε ≤ e2 := (min_le_left _ _).trans (min_le_right _ _)
  have hερ : ε ≤ ρ / 3 := min_le_right _ _
  ------------------------------------------------------------------
  -- (S2) the midset stays near `{y₀, t₀}`; the signs at the test points persist
  set Bad : Set (ℝ × ℝ) := Prod.fst '' {z : (ℝ × ℝ) × T |
    sgnf (Φ z.1).1 (Φ z.1).2 z.2 = 0 ∧ z.2 ∈ (ball y₀ ε ∪ ball t₀ ε)ᶜ}
  have hBadc : IsClosed Bad := isClosedMap_fst_of_compactSpace _
    ((isClosed_eq (continuous_sgnf_param (hΦ.comp continuous_fst).fst
      (hΦ.comp continuous_fst).snd continuous_snd) continuous_const).inter
      ((isOpen_ball.union isOpen_ball).isClosed_compl.preimage continuous_snd))
  have hp0Bad : p0 ∉ Bad := by
    rintro ⟨⟨p, y⟩, ⟨hy, hyb⟩, hpe⟩
    simp only at hpe
    subst hpe
    have hyM : y ∈ midset (γ p.1) (κ p.2) := sgnf_eq_zero_iff.1 hy
    rw [hM₀] at hyM
    rcases hyM with rfl | hyM
    · exact hyb (Or.inl (mem_ball_self hε))
    · rw [mem_singleton_iff] at hyM; subst hyM; exact hyb (Or.inr (mem_ball_self hε))
  have hcs : Continuous fun p : ℝ × ℝ =>
      sgnf (Φ p).1 (Φ p).2 (κ' (r₀ - η)) * sgnf (Φ p).1 (Φ p).2 (κ' (r₀ + η)) :=
    (continuous_sgnf_param hΦ.fst hΦ.snd continuous_const).mul
      (continuous_sgnf_param hΦ.fst hΦ.snd continuous_const)
  have hN : O ∩ Badᶜ ∩ {p | sgnf (Φ p).1 (Φ p).2 (κ' (r₀ - η)) *
      sgnf (Φ p).1 (Φ p).2 (κ' (r₀ + η)) < 0} ∈ 𝓝 p0 :=
    inter_mem (inter_mem (hOo.mem_nhds hp0O) (hBadc.isOpen_compl.mem_nhds hp0Bad))
      ((isOpen_lt hcs continuous_const).mem_nhds hsign₀)
  obtain ⟨δ, hδ, hδball⟩ := Metric.mem_nhds_iff.1 hN
  have hsq : ∀ s ∈ Ioo (p0.1 - δ) (p0.1 + δ), ∀ u ∈ Ioo (p0.2 - δ) (p0.2 + δ),
      (s, u) ∈ ball p0 δ := by
    intro s hs u hu
    rw [mem_ball, Prod.dist_eq, max_lt_iff, Real.dist_eq, Real.dist_eq, abs_lt, abs_lt]
    exact ⟨⟨by linarith [hs.1], by linarith [hs.2]⟩, ⟨by linarith [hu.1], by linarith [hu.2]⟩⟩
  have hdisj : ∀ w, w ∈ ball y₀ (ρ / 3) → w ∈ ball t₀ (ρ / 3) → False := fun w h1 h2 => by
    rw [mem_ball] at h1 h2
    have := dist_triangle_left y₀ t₀ w
    linarith
  have hsame : ∀ c w w' : T, w ∈ ball c ε → w' ∈ ball c ε → dist w w' < ρ := fun c w w' h1 h2 => by
    rw [mem_ball] at h1 h2
    have := dist_triangle_right w w' c
    linarith
  ------------------------------------------------------------------
  -- (S3) the point near `t₀` is the touch, and the unique zero in `ψ [q₀ - η', q₀ + η']`
  have key : ∀ s ∈ Ioo (p0.1 - δ) (p0.1 + δ), ∀ u ∈ Ioo (p0.2 - δ) (p0.2 + δ),
      ∃ x ∈ Ioo (q₀ - η') (q₀ + η'), IsTouch (sgnf (γ s) (κ u)) (ψ x) ∧
        ∀ x' ∈ Icc (q₀ - η') (q₀ + η'), sgnf (γ s) (κ u) (ψ x') = 0 → x' = x := by
    intro s hs u hu
    obtain ⟨⟨hpO, hpBad⟩, hpsign⟩ := hδball (hsq s hs u hu)
    have hpB : (s, u) ∈ B := hpO.2
    obtain ⟨hstr', hodd'⟩ := hodd s hpB.1 u hpB.2
    obtain ⟨y, z, hM, hd⟩ := hsep _ hpO
    change midset (γ s) (κ u) = {y, z} at hM
    have hin : ∀ w ∈ midset (γ s) (κ u), w ∈ ball y₀ ε ∪ ball t₀ ε := fun w hw => by
      by_contra hc; exact hpBad ⟨((s, u), w), ⟨sgnf_eq_zero_iff.2 hw, hc⟩, rfl⟩
    have hy := hin y (hM ▸ mem_insert _ _)
    have hz := hin z (hM ▸ mem_insert_of_mem _ rfl)
    obtain ⟨y', z', hM', hy', hz'⟩ : ∃ y' z', midset (γ s) (κ u) = {y', z'} ∧
        y' ∈ ball y₀ ε ∧ z' ∈ ball t₀ ε := by
      rcases hy with hy | hy <;> rcases hz with hz | hz
      · exact absurd (hsame _ _ _ hy hz) (not_lt.2 hd)
      · exact ⟨y, z, hM, hy, hz⟩
      · exact ⟨z, y, by rw [hM, pair_comm], hz, hy⟩
      · exact absurd (hsame _ _ _ hy hz) (not_lt.2 hd)
    have hεb : ∀ c : T, ball c ε ⊆ ball c (ρ / 3) := fun c => ball_subset_ball hερ
    obtain ⟨r', hr', rfl⟩ := hb1 (ball_subset_ball hεe1 hy')
    set g := sgnf (γ s) (κ u) with hgdef
    have hfin : (g ⁻¹' {0}).Finite := by
      exact midset_finite_of_dmp hDMP hstr'.1
    have hz'K : z' ∉ κ' '' Icc (r₀ - η) (r₀ + η) := fun h => hdisj z' (hκIcc h) (hεb _ hz')
    have hzeros : ∀ r ∈ Icc (r₀ - η) (r₀ + η), g (κ' r) = 0 → r = r' := by
      intro r hr hr0
      have hrM : κ' r ∈ midset (γ s) (κ u) := sgnf_eq_zero_iff.1 hr0
      rw [hM'] at hrM
      rcases hrM with h | h
      · exact hκ'.arc.2 ⟨by linarith [hr.1], by linarith [hr.2]⟩
          ⟨by linarith [hr'.1], by linarith [hr'.2]⟩ h
      · rw [mem_singleton_iff] at h
        exact absurd (h ▸ ⟨r, hr, rfl⟩ : z' ∈ κ' '' Icc (r₀ - η) (r₀ + η)) hz'K
    have hgc : Continuous (g ∘ κ') := (continuous_sgnf _ _).comp hκ'.arc.1
    have hleft : ∀ t ∈ Ico (r₀ - η) r', 0 < (g ∘ κ') t * (g ∘ κ') (r₀ - η) :=
      fun t ht => const_sign isPreconnected_Ico hgc.continuousOn
        (fun x hx e => by
          have := hzeros x ⟨hx.1, by linarith [hx.2, hr'.2]⟩ e; linarith [hx.2])
        t ht (r₀ - η) ⟨le_rfl, hr'.1⟩
    have hright : ∀ t ∈ Ioc r' (r₀ + η), 0 < (g ∘ κ') t * (g ∘ κ') (r₀ + η) :=
      fun t ht => const_sign isPreconnected_Ioc hgc.continuousOn
        (fun x hx e => by
          have := hzeros x ⟨by linarith [hx.1, hr'.1], hx.2⟩ e; linarith [hx.1])
        t ht (r₀ + η) ⟨hr'.2, le_rfl⟩
    have hy'0 : g (κ' r') = 0 := sgnf_eq_zero_iff.2 (hM' ▸ mem_insert _ _)
    have hpc : IsParamCrossing (g ∘ κ') r' := by
      refine ⟨hy'0, min (r' - (r₀ - η)) (r₀ + η - r'),
        lt_min (by linarith [hr'.1]) (by linarith [hr'.2]), fun t ht t' ht' => ?_⟩
      have m1 : min (r' - (r₀ - η)) (r₀ + η - r') ≤ r' - (r₀ - η) := min_le_left _ _
      have m2 : min (r' - (r₀ - η)) (r₀ + η - r') ≤ r₀ + η - r' := min_le_right _ _
      exact neg_of_signs (hleft t ⟨by linarith [ht.1], ht.2⟩)
        (hright t' ⟨ht'.1, by linarith [ht'.2]⟩) hpsign
    have hr'01 : r' ∈ Ioo (0 : ℝ) 1 := ⟨by linarith [hr'.1], by linarith [hr'.2]⟩
    have hcross : IsCrossing g (κ' r') := isCrossing_of_param hT hκ' hfin hr'01 hpc
    obtain ⟨-, -, -, h4'⟩ := cor_5_5 hT hDMP hstr'
    obtain ⟨c₁, t₁, hM₁, -, ht₁⟩ := h4' hodd'
    have hz'touch : IsTouch g z' := by
      rw [hM'] at hM₁
      rcases pair_eq_pair_iff.1 hM₁ with ⟨-, h2⟩ | ⟨h1, -⟩
      · rw [h2]; exact ht₁
      · rw [← h1] at ht₁; exact absurd ht₁ fun ht => not_isCrossing_and_isTouch hT hcross ht
    obtain ⟨x, hx, rfl⟩ := hb2 (ball_subset_ball hεe2 hz')
    refine ⟨x, hx, hz'touch, fun x' hx' hx'0 => ?_⟩
    have hxM : ψ x' ∈ midset (γ s) (κ u) := sgnf_eq_zero_iff.1 hx'0
    rw [hM'] at hxM
    rcases hxM with h | h
    · exfalso
      exact hdisj (ψ x') (by rw [h]; exact hκIcc ⟨r', Ioo_subset_Icc_self hr', rfl⟩)
        (hψK ⟨x', hx', rfl⟩)
    · rw [mem_singleton_iff] at h
      exact hψ.arc.2 ⟨by linarith [hx'.1], by linarith [hx'.2]⟩
        ⟨by linarith [hx.1], by linarith [hx.2]⟩ h
  ------------------------------------------------------------------
  -- the selection and its continuity
  set K := Icc (q₀ - η') (q₀ + η') with hKdef
  let q : T × T → ℝ := fun p =>
    if h : ∃ x ∈ K, sgnf p.1 p.2 (ψ x) = 0 then h.choose else 0
  have hq : ∀ s ∈ Ioo (p0.1 - δ) (p0.1 + δ), ∀ u ∈ Ioo (p0.2 - δ) (p0.2 + δ),
      q (γ s, κ u) ∈ Ioo (q₀ - η') (q₀ + η') ∧
        IsTouch (sgnf (γ s) (κ u)) (ψ (q (γ s, κ u))) ∧
        ∀ x' ∈ K, sgnf (γ s) (κ u) (ψ x') = 0 → x' = q (γ s, κ u) := by
    intro s hs u hu
    obtain ⟨x, hx, htouch, huniq⟩ := key s hs u hu
    have hex : ∃ x ∈ K, sgnf (γ s) (κ u) (ψ x) = 0 := ⟨x, Ioo_subset_Icc_self hx, htouch.2.1⟩
    have hqx : q (γ s, κ u) = x := by
      change (if h : ∃ x ∈ K, sgnf (γ s) (κ u) (ψ x) = 0 then h.choose else 0) = x
      rw [dite_eq_left hex]
      exact huniq _ hex.choose_spec.1 hex.choose_spec.2
    rw [hqx]; exact ⟨hx, htouch, huniq⟩
  have hcont : ContinuousOn q ((γ '' Ioo (p0.1 - δ) (p0.1 + δ)) ×ˢ
      (κ '' Ioo (p0.2 - δ) (p0.2 + δ))) := by
    refine continuousOn_of_unique_zero (F := fun p x => sgnf p.1 p.2 (ψ x))
      (continuous_sgnf_param continuous_fst.fst continuous_fst.snd
        (hψ.arc.1.comp continuous_snd)) (isCompact_Icc (a := q₀ - η') (b := q₀ + η')) ?_ ?_
    · rintro ⟨a, b⟩ ⟨⟨s, hs, rfl⟩, ⟨u, hu, rfl⟩⟩
      obtain ⟨h1, h2, -⟩ := hq s hs u hu
      exact ⟨Ioo_subset_Icc_self h1, h2.2.1⟩
    · rintro ⟨a, b⟩ ⟨⟨s, hs, rfl⟩, ⟨u, hu, rfl⟩⟩
      exact (hq s hs u hu).2.2
  refine ⟨p0.1 - δ, p0.1 + δ, p0.2 - δ, p0.2 + δ, by linarith, by linarith,
    fun s hs => (hδball (hsq s hs p0.2 ⟨by linarith, by linarith⟩)).1.1.2.1,
    fun u hu => (hδball (hsq p0.1 ⟨by linarith, by linarith⟩ u hu)).1.1.2.2,
    ψ, hψ, q₀ - 2 * η', q₀ + 2 * η', by linarith, by linarith, by linarith, q, hcont,
    fun s hs u hu => ?_⟩
  obtain ⟨h1, h2, -⟩ := hq s hs u hu
  exact ⟨⟨by linarith [h1.1], by linarith [h1.2]⟩, h2⟩

omit [ConnectedSpace T] [LocallyConnectedSpace T] [Nontrivial T] hT [CompactSpace T] in
/-- If `h_z` is constant along a nondegenerate parameter interval of an arc, then `z` is the
center of a spherical arc. -/
theorem mem_centers_of_const {k : ℝ → T} (hk : IsArcParam k) {c d : ℝ} (hc : 0 ≤ c)
    (hcd : c < d) (hd : d ≤ 1) {z : T}
    (hconst : ∀ y ∈ Ioo c d, ∀ y' ∈ Ioo c d, dist z (k y) = dist z (k y')) :
    ∃ I r, IsSphericalArc I z r := by
  set c' := (2 * c + d) / 3
  set d' := (c + 2 * d) / 3
  have hc' : c' ∈ Ioo c d := ⟨by simp only [c']; linarith, by simp only [c']; linarith⟩
  have hd' : d' ∈ Ioo c d := ⟨by simp only [d']; linarith, by simp only [d']; linarith⟩
  have hcd' : c' < d' := by simp only [c', d']; linarith
  have h01 : ∀ y ∈ Ioo c d, y ∈ Icc (0 : ℝ) 1 :=
    fun y hy => ⟨by linarith [hy.1], by linarith [hy.2]⟩
  obtain ⟨k', hk', -, -, him⟩ := hk.exists_subarc (h01 c' hc') (h01 d' hd') hcd'.ne
  refine ⟨k' '' Icc 0 1, dist z (k c'), hk'.isArcBetween.isArc, ?_, ?_⟩
  · rcases (dist_nonneg (x := z) (y := k c')).lt_or_eq with h | h
    · exact h
    · exfalso
      have e1 : k c' = z := (dist_eq_zero.1 h.symm).symm
      have e2 : k d' = z := (dist_eq_zero.1 ((hconst d' hd' c' hc').trans h.symm)).symm
      exact hcd'.ne (hk.2 (h01 c' hc') (h01 d' hd') (e1.trans e2.symm))
  · rw [him, uIcc_of_le hcd'.le]
    rintro _ ⟨y, hy, rfl⟩
    rw [mem_sphere, dist_comm]
    exact hconst y ⟨by linarith [hy.1, hc'.1], by linarith [hy.2, hd'.2]⟩ c' hc'

/-- **Proposition 6.5, parametric core (S4).** On a parameter square of an odd box there is a
smaller square whose two sides lie on one sphere `S(c, r)`, `r > 0`. -/
theorem param_box_sphere (hDMP : HasDMP T) {γ κ : ℝ → T} (hγ : IsEdgeParam γ)
    (hκ : IsEdgeParam κ) {α₁ β₁ α₂ β₂ : ℝ} (h0₁ : 0 ≤ α₁) (hαβ₁ : α₁ < β₁) (h1₁ : β₁ ≤ 1)
    (h0₂ : 0 ≤ α₂) (hαβ₂ : α₂ < β₂) (h1₂ : β₂ ≤ 1)
    (hodd : ∀ s ∈ Ioo α₁ β₁, ∀ u ∈ Ioo α₂ β₂,
      IsStrictPair (γ s) (κ u) ∧ Odd (oddCount (γ s) (κ u))) :
    ∃ s₁ s₂ u₁ u₂ : ℝ, s₁ < s₂ ∧ u₁ < u₂ ∧ Ioo s₁ s₂ ⊆ Ioo α₁ β₁ ∧ Ioo u₁ u₂ ⊆ Ioo α₂ β₂ ∧
      ∃ c : T, ∃ r : ℝ, 0 < r ∧ (∀ s ∈ Ioo s₁ s₂, dist c (γ s) = r) ∧
        ∀ u ∈ Ioo u₁ u₂, dist c (κ u) = r := by
  have h2 : MidsetsAtMostTwo T := fun p q hpq => (hDMP p q hpq).le
  obtain ⟨s₁, s₂, u₁, u₂, hs, hu, hsS, huS, ψ, hψ, j₁, j₂, hj₁, hj, hj₂, q, hqc, hq⟩ :=
    param_selection hT hDMP hγ hκ hαβ₁ hαβ₂ hodd
  set Sq := Ioo s₁ s₂ ×ˢ Ioo u₁ u₂
  set g : ℝ × ℝ → ℝ := fun p => q (γ p.1, κ p.2)
  have hgc : ContinuousOn g Sq := hqc.comp
    ((hγ.arc.1.comp continuous_fst).prodMk (hκ.arc.1.comp continuous_snd)).continuousOn
    fun p hp => ⟨⟨p.1, hp.1, rfl⟩, ⟨p.2, hp.2, rfl⟩⟩
  have hs01 : ∀ s ∈ Ioo s₁ s₂, s ∈ Icc (0 : ℝ) 1 := fun s hs' =>
    ⟨by linarith [(hsS hs').1], by linarith [(hsS hs').2]⟩
  have hu01 : ∀ u ∈ Ioo u₁ u₂, u ∈ Icc (0 : ℝ) 1 := fun u hu' =>
    ⟨by linarith [(huS hu').1], by linarith [(huS hu').2]⟩
  have hsb := (Ioo_subset_Ioo_iff hs).1 hsS
  have hub := (Ioo_subset_Ioo_iff hu).1 huS
  -- (S4) the touch is constant
  have main : ∀ p ∈ Sq, ∀ p' ∈ Sq, g p < g p' → False := by
    intro p hp p' hp' hlt
    set Cen := {x : T | ∃ I r, IsSphericalArc I x r}
    have hCen : Cen.Countable := centers_countable hT h2
    set S := {x ∈ Icc (0 : ℝ) 1 | ψ x ∈ Cen}
    have hS : S.Countable := MapsTo.countable_of_injOn (f := ψ) (t := Cen)
      (fun x hx => hx.2) (hψ.arc.2.mono fun x hx => hx.1) hCen
    obtain ⟨q', hq', hq'S⟩ := exists_mem_Ioo_notMem hS hlt
    have hgp := (hq p.1 hp.1 p.2 hp.2).1
    have hgp' := (hq p'.1 hp'.1 p'.2 hp'.2).1
    have hq'01 : q' ∈ Icc (0 : ℝ) 1 :=
      ⟨by linarith [hgp.1, hq'.1], by linarith [hgp'.2, hq'.2]⟩
    set z := ψ q'
    have hzC : z ∉ Cen := fun h => hq'S ⟨hq'01, h⟩
    have hnc : ∀ k : ℝ → T, IsArcParam k → ∀ σ₁ σ₂ : ℝ, 0 ≤ σ₁ → σ₂ ≤ 1 →
        ∀ c d, c < d → Ioo c d ⊆ Ioo σ₁ σ₂ →
          ∃ y ∈ Ioo c d, ∃ y' ∈ Ioo c d, (dist z ∘ k) y ≠ (dist z ∘ k) y' := by
      intro k hk σ₁ σ₂ h0 h1 c d hcd hsub
      by_contra hall
      push Not at hall
      have hcd' := (Ioo_subset_Ioo_iff hcd).1 hsub
      exact hzC (mem_centers_of_const hk (by linarith [hcd'.1]) hcd (by linarith [hcd'.2])
        fun y hy y' hy' => hall y hy y' hy')
    set E := {s | s ∈ Ioo s₁ s₂ ∧ IsLocalExtr (dist z ∘ γ) s}
    set F := {u | u ∈ Ioo u₁ u₂ ∧ IsLocalExtr (dist z ∘ κ) u}
    have hEm : IsMeagre E := lemma_2_8_ii (continuous_const.dist hγ.arc.1).continuousOn
      (hnc γ hγ.arc s₁ s₂ (by linarith [hsb.1]) (by linarith [hsb.2]))
    have hFm : IsMeagre F := lemma_2_8_ii (continuous_const.dist hκ.arc.1).continuousOn
      (hnc κ hκ.arc u₁ u₂ (by linarith [hub.1]) (by linarith [hub.2]))
    have hgrid := (lemma_2_9 hs hu (E := E) (F := F) (fun s hs' => hs'.1) (fun u hu' => hu'.1)
      hEm hFm).2.2 (fun p => g p - q') (hgc.sub continuousOn_const) (by
        rintro ⟨s, u⟩ hp0 hzero
        have hsq : (s, u) ∈ Sq := by
          rcases hp0 with ⟨h1, h2⟩ | ⟨h1, h2⟩
          · exact ⟨h1.1, h2⟩
          · exact ⟨h1, h2.1⟩
        have hgq : g (s, u) = q' := by linarith
        obtain ⟨-, htouch⟩ := hq s hsq.1 u hsq.2
        change IsTouch (sgnf (γ s) (κ u)) (ψ (g (s, u))) at htouch
        rw [hgq] at htouch
        obtain ⟨hstr, hodd'⟩ := hodd s (hsS hsq.1) u (huS hsq.2)
        obtain ⟨hla, hlb⟩ := touch_isLocalExtr hT hDMP hstr hodd' htouch
        have hsE : s ∈ E := ⟨hsq.1, hla.comp_continuous hγ.arc.1.continuousAt⟩
        have huF : u ∈ F := ⟨hsq.2, hlb.comp_continuous hκ.arc.1.continuousAt⟩
        rcases hp0 with ⟨h1, -⟩ | ⟨-, h2⟩
        · exact h1.2 hsE
        · exact h2.2 huF)
    rcases hgrid with h | h
    · have := h p hp; linarith [hq'.1]
    · have := h p' hp'; linarith [hq'.2]
  have hconst : ∀ p ∈ Sq, ∀ p' ∈ Sq, g p = g p' := by
    intro p hp p' hp'
    by_contra hne
    rcases lt_or_gt_of_ne hne with h | h
    · exact main p hp p' hp' h
    · exact main p' hp' p hp h
  -- a sphere on the subsquare
  set sm := (s₁ + s₂) / 2
  set um := (u₁ + u₂) / 2
  have hsm : sm ∈ Ioo s₁ s₂ := ⟨by simp only [sm]; linarith, by simp only [sm]; linarith⟩
  have hum : um ∈ Ioo u₁ u₂ := ⟨by simp only [um]; linarith, by simp only [um]; linarith⟩
  set c := ψ (g (sm, um))
  have hmid : ∀ s ∈ Ioo s₁ s₂, ∀ u ∈ Ioo u₁ u₂, dist c (γ s) = dist c (κ u) := by
    intro s hs' u hu'
    have htouch := (hq s hs' u hu').2
    change IsTouch (sgnf (γ s) (κ u)) (ψ (g (s, u))) at htouch
    rw [hconst (s, u) ⟨hs', hu'⟩ (sm, um) ⟨hsm, hum⟩] at htouch
    exact sgnf_eq_zero_iff.1 htouch.2.1
  set r := dist c (κ um)
  have hr : 0 < r := by
    rcases (dist_nonneg (x := c) (y := κ um)).lt_or_eq with h | h
    · exact h
    · exfalso
      set s' := (sm + s₂) / 2
      have hs' : s' ∈ Ioo s₁ s₂ :=
        ⟨by simp only [s', sm]; linarith, by simp only [s', sm]; linarith⟩
      have e1 : γ sm = c := (dist_eq_zero.1 ((hmid sm hsm um hum).trans h.symm)).symm
      have e2 : γ s' = c := (dist_eq_zero.1 ((hmid s' hs' um hum).trans h.symm)).symm
      have : sm = s' := hγ.arc.2 (hs01 sm hsm) (hs01 s' hs') (e1.trans e2.symm)
      simp only [s', sm] at this; linarith
  refine ⟨s₁, s₂, u₁, u₂, hs, hu, hsS, huS, c, r, hr, fun s hs' => hmid s hs' um hum,
    fun u hu' => ?_⟩
  rw [← hmid sm hsm u hu', hmid sm hsm um hum]

omit hT [CompactSpace T] [ConnectedSpace T] [LocallyConnectedSpace T] [Nontrivial T] in
theorem IsOpenArc.nonempty {U : Set T} (hU : IsOpenArc U) : U.Nonempty := by
  obtain ⟨e⟩ := hU.2
  exact ⟨(e.symm ⟨1 / 2, by norm_num, by norm_num⟩).val, (e.symm _).property⟩

/-- Parameter intervals inside an odd box. -/
theorem oddBox_params {U V : Set T} (hUV : IsOddBox U V) :
    ∃ γ κ : ℝ → T, IsEdgeParam γ ∧ IsEdgeParam κ ∧ ∃ α₁ β₁ α₂ β₂ : ℝ,
      0 ≤ α₁ ∧ α₁ < β₁ ∧ β₁ ≤ 1 ∧ 0 ≤ α₂ ∧ α₂ < β₂ ∧ β₂ ≤ 1 ∧
      γ '' Ioo α₁ β₁ ⊆ U ∧ κ '' Ioo α₂ β₂ ⊆ V ∧
      ∀ s ∈ Ioo α₁ β₁, ∀ u ∈ Ioo α₂ β₂, IsStrictPair (γ s) (κ u) ∧ Odd (oddCount (γ s) (κ u)) := by
  obtain ⟨⟨hU, hV, -, ⟨W₁, hW₁, hUW⟩, ⟨W₂, hW₂, hVW⟩⟩, hpairs⟩ := hUV
  obtain ⟨a, ha⟩ := hU.nonempty
  obtain ⟨b, hb⟩ := hV.nonempty
  obtain ⟨γ, hγ, -, α₁, β₁, h1, h2, h3, -, hγU⟩ :=
    exists_param_interval hT hU.1 ha (hW₁.notMem_vertices (hUW ha))
  obtain ⟨κ, hκ, -, α₂, β₂, h4, h5, h6, -, hκV⟩ :=
    exists_param_interval hT hV.1 hb (hW₂.notMem_vertices (hVW hb))
  exact ⟨γ, κ, hγ, hκ, α₁, β₁, α₂, β₂, h1, h2, h3, h4, h5, h6, hγU, hκV,
    fun s hs u hu => hpairs _ (hγU ⟨s, hs, rfl⟩) _ (hκV ⟨u, hu, rfl⟩)⟩

/-- The image of an open parameter subinterval of an edge parametrization is an open arc in an
open edge. -/
theorem IsEdgeParam.inOpenEdge {γ : ℝ → T} (hγ : IsEdgeParam γ) {a b : ℝ} (ha : 0 ≤ a)
    (hab : a < b) (hb : b ≤ 1) : ∃ W, IsOpenEdge W ∧ γ '' Ioo a b ⊆ W := by
  have hm : (a + b) / 2 ∈ Ioo (0 : ℝ) 1 := ⟨by linarith, by linarith⟩
  refine ⟨_, ⟨γ ((a + b) / 2), hγ.interior _ hm, rfl⟩, ?_⟩
  rw [← hγ.image_Ioo_eq hT hm]
  exact image_mono (Ioo_subset_Ioo ha hb)

/-- **Lemma 6.6 (continuous selection of the touch).** Let `U × V` be an odd box. There are a
nonempty box `U₁ × V₁ ⊆ U × V`, an open arc `J` in an open edge, and a map `w`, continuous on
`U₁ × V₁`, such that `w(a, b) ∈ J` is the touch of `M(a, b)` for every `(a, b) ∈ U₁ × V₁`. -/
theorem lemma_6_6 (hDMP : HasDMP T) {U V : Set T} (hUV : IsOddBox U V) :
    ∃ U₁ V₁ : Set T, IsBox U₁ V₁ ∧ U₁ ⊆ U ∧ V₁ ⊆ V ∧
      ∃ J : Set T, IsOpenArc J ∧ (∃ W, IsOpenEdge W ∧ J ⊆ W) ∧
      ∃ w : T × T → T, ContinuousOn w (U₁ ×ˢ V₁) ∧
        ∀ a ∈ U₁, ∀ b ∈ V₁, w (a, b) ∈ J ∧ IsTouch (sgnf a b) (w (a, b)) := by
  obtain ⟨γ, κ, hγ, hκ, α₁, β₁, α₂, β₂, h1, h2, h3, h4, h5, h6, hγU, hκV, hodd⟩ :=
    oddBox_params hT hUV
  obtain ⟨s₁, s₂, u₁, u₂, hs, hu, hsS, huS, ψ, hψ, j₁, j₂, hj₁, hj, hj₂, q, hqc, hq⟩ :=
    param_selection hT hDMP hγ hκ h2 h5 hodd
  have hsb := (Ioo_subset_Ioo_iff hs).1 hsS
  have hub := (Ioo_subset_Ioo_iff hu).1 huS
  have hUsub : γ '' Ioo s₁ s₂ ⊆ U := (image_mono hsS).trans hγU
  have hVsub : κ '' Ioo u₁ u₂ ⊆ V := (image_mono huS).trans hκV
  refine ⟨γ '' Ioo s₁ s₂, κ '' Ioo u₁ u₂,
    ⟨hγ.isOpenArc_image hT (by linarith) hs (by linarith),
      hκ.isOpenArc_image hT (by linarith) hu (by linarith),
      hUV.1.2.2.1.mono hUsub hVsub,
      hγ.inOpenEdge hT (by linarith) hs (by linarith),
      hκ.inOpenEdge hT (by linarith) hu (by linarith)⟩,
    hUsub, hVsub, ψ '' Ioo j₁ j₂, hψ.isOpenArc_image hT hj₁ hj hj₂,
    hψ.inOpenEdge hT hj₁ hj hj₂, fun p => ψ (q p), hψ.arc.1.comp_continuousOn hqc, ?_⟩
  rintro _ ⟨s, hs', rfl⟩ _ ⟨u, hu', rfl⟩
  obtain ⟨h1', h2'⟩ := hq s hs' u hu'
  exact ⟨⟨_, h1', rfl⟩, h2'⟩

omit [ConnectedSpace T] [LocallyConnectedSpace T] [Nontrivial T] hT [CompactSpace T] in
/-- A spherical parameter interval contains a spherical arc with an interior point. -/
theorem exists_sphericalArc_of_param {k : ℝ → T} (hk : IsArcParam k) {s₁ s₂ : ℝ} (h0 : 0 ≤ s₁)
    (h12 : s₁ < s₂) (h1 : s₂ ≤ 1) {c : T} {r : ℝ} (hr : 0 < r)
    (hsph : ∀ s ∈ Ioo s₁ s₂, dist c (k s) = r) :
    ∃ I e₁ e₂, IsSphericalArc I c r ∧ IsArcBetween I e₁ e₂ ∧ I ⊆ k '' Ioo s₁ s₂ ∧
      k ((s₁ + s₂) / 2) ∈ I ∧ k ((s₁ + s₂) / 2) ≠ e₁ ∧ k ((s₁ + s₂) / 2) ≠ e₂ := by
  set a := (3 * s₁ + s₂) / 4
  set b := (s₁ + 3 * s₂) / 4
  set m := (s₁ + s₂) / 2
  have ha : a ∈ Icc (0 : ℝ) 1 := ⟨by simp only [a]; linarith, by simp only [a]; linarith⟩
  have hb : b ∈ Icc (0 : ℝ) 1 := ⟨by simp only [b]; linarith, by simp only [b]; linarith⟩
  have hm : m ∈ Icc (0 : ℝ) 1 := ⟨by simp only [m]; linarith, by simp only [m]; linarith⟩
  have hab : a < b := by simp only [a, b]; linarith
  obtain ⟨k', hk', hk0, hk1, him⟩ := hk.exists_subarc ha hb hab.ne
  have hI : k' '' Icc 0 1 = k '' Icc a b := by rw [him, uIcc_of_le hab.le]
  have hsub : Icc a b ⊆ Ioo s₁ s₂ := fun y hy =>
    ⟨by simp only [a] at hy; linarith [hy.1], by simp only [b] at hy; linarith [hy.2]⟩
  refine ⟨k '' Icc a b, k a, k b, ⟨?_, hr, ?_⟩, ?_, image_mono hsub,
    ⟨m, ⟨by simp only [a, m]; linarith, by simp only [b, m]; linarith⟩, rfl⟩, ?_, ?_⟩
  · rw [← hI]; exact hk'.isArcBetween.isArc
  · rintro _ ⟨y, hy, rfl⟩; rw [mem_sphere, dist_comm]; exact hsph y (hsub hy)
  · have := hk'.isArcBetween; rwa [hk0, hk1, hI] at this
  · intro e; have := hk.2 hm ha e; simp only [a, m] at this; linarith
  · intro e; have := hk.2 hm hb e; simp only [b, m] at this; linarith

/-- **Proposition 6.5 (odd boxes lie on a sphere).** Let `U × V` be an odd box. Then there are
`c ∈ T` and `r > 0` with `U ∪ V ⊆ S(c, r)`. The point `c` is unique. -/
theorem prop_6_5 (hDMP : HasDMP T) {U V : Set T} (hUV : IsOddBox U V) :
    ∃ c : T, ∃ r : ℝ, 0 < r ∧ U ∪ V ⊆ sphere c r ∧ ∀ c' r', U ∪ V ⊆ sphere c' r' → c' = c := by
  have h2 : MidsetsAtMostTwo T := fun p q hpq => (hDMP p q hpq).le
  obtain ⟨γ, κ, hγ, hκ, α₁, β₁, α₂, β₂, h1, h2', h3, h4, h5, h6, hγU, hκV, hodd⟩ :=
    oddBox_params hT hUV
  obtain ⟨s₁, s₂, u₁, u₂, hs, hu, hsS, huS, c, r, hr, hsU, hsV⟩ :=
    param_box_sphere hT hDMP hγ hκ h1 h2' h3 h4 h5 h6 hodd
  have hsb := (Ioo_subset_Ioo_iff hs).1 hsS
  have hub := (Ioo_subset_Ioo_iff hu).1 huS
  obtain ⟨I, e₁, e₂, hI, hIe, hIsub, hpI, hp1, hp2⟩ :=
    exists_sphericalArc_of_param hγ.arc (by linarith) hs (by linarith) hr hsU
  obtain ⟨I', e₁', e₂', hI', hIe', -, hpI', hp1', hp2'⟩ :=
    exists_sphericalArc_of_param hκ.arc (by linarith) hu (by linarith) hr hsV
  have hpU : γ ((s₁ + s₂) / 2) ∈ U := hγU ⟨_, hsS ⟨by linarith, by linarith⟩, rfl⟩
  have hpV : κ ((u₁ + u₂) / 2) ∈ V := hκV ⟨_, huS ⟨by linarith, by linarith⟩, rfl⟩
  -- (S5) extension to the whole box
  have hVs : V ⊆ sphere c r := by
    intro b hb
    rw [mem_sphere, dist_comm]
    by_contra hne
    obtain ⟨hstr, hoddc⟩ := hUV.2 _ hpU b hb
    exact (Nat.not_even_iff_odd.2 hoddc) (lemma_6_3 hT hDMP hI hIe hpI hp1 hp2 hne hstr)
  have hUs : U ⊆ sphere c r := by
    intro a ha
    rw [mem_sphere, dist_comm]
    by_contra hne
    obtain ⟨hstr, hoddc⟩ := hUV.2 a ha _ hpV
    exact (Nat.not_even_iff_odd.2 (odd_oddCount_swap hT hstr hoddc))
      (lemma_6_3 hT hDMP hI' hIe' hpI' hp1' hp2' hne hstr.symm)
  refine ⟨c, r, hr, union_subset hUs hVs, fun c' r' hc' => ?_⟩
  exact (lemma_6_2 hT h2 hI).2.1.1 c' r'
    ((hIsub.trans ((image_mono hsS).trans hγU)).trans (subset_union_left.trans hc'))

omit [CompactSpace T] [ConnectedSpace T] [LocallyConnectedSpace T] [Nontrivial T] hT in
/-- Signs at finitely many points persist for nearby sites. -/
theorem sign_persist {F : Set T} (hF : F.Finite) {a b : T} (h : ∀ u ∈ F, sgnf a b u ≠ 0) :
    ∀ᶠ p : T × T in 𝓝 (a, b), ∀ u ∈ F, 0 < sgnf p.1 p.2 u * sgnf a b u := by
  refine (eventually_all_finite hF).2 fun u hu => ?_
  have hc : Continuous fun p : T × T => sgnf p.1 p.2 u * sgnf a b u :=
    (continuous_sgnf_param continuous_fst continuous_snd continuous_const).mul continuous_const
  exact hc.continuousAt.eventually (lt_mem_nhds (mul_self_pos.2 (h u hu)))

/-- Strictness and `N` are locally constant. -/
theorem strict_nhds {a b : T} (h : IsStrictPair a b) :
    {p : T × T | IsStrictPair p.1 p.2 ∧ oddCount p.1 p.2 = oddCount a b} ∈ 𝓝 (a, b) := by
  have hfin := hT.vertices_finite
  have hev : ∀ᶠ p : T × T in 𝓝 (a, b), p.1 ≠ p.2 ∧
      ∀ u ∈ vertices T, 0 < sgnf p.1 p.2 u * sgnf a b u := by
    have hne : ∀ᶠ p : T × T in 𝓝 (a, b), p.1 ≠ p.2 :=
      (isOpen_ne_fun continuous_fst continuous_snd).mem_nhds h.1
    exact hne.and (sign_persist hfin h.2)
  filter_upwards [hev] with p hp
  refine ⟨⟨hp.1, fun u hu => left_ne_zero_of_mul (hp.2 u hu).ne'⟩, ?_⟩
  unfold oddCount
  congr 1
  ext u
  simp only [mem_ofPred_eq]
  refine and_congr_right fun hu => ?_
  exact neg_iff_neg_of_mul_pos (hp.2 u hu.1)

/-- **Corollary 6.7.** Let `(a, b)` be a strict pair of edge points with `N(a, b)` odd. Then there
are a unique `c ∈ T`, a radius `r > 0`, and open arcs `U ∋ a` and `V ∋ b` in open edges with
`U ∪ V ⊆ S(c, r)`. Moreover `c ∈ M(a', b')` for all `(a', b') ∈ U × V`; in particular `c` is an
edge point. -/
theorem cor_6_7 (hDMP : HasDMP T) {a b : T} (h : IsStrictPair a b) (ha : a ∉ vertices T)
    (hb : b ∉ vertices T) (hodd : Odd (oddCount a b)) :
    ∃ c : T, (∃ r : ℝ, 0 < r ∧ ∃ U V : Set T, IsOpenArc U ∧ IsOpenArc V ∧ a ∈ U ∧ b ∈ V ∧
        (∃ W, IsOpenEdge W ∧ U ⊆ W) ∧ (∃ W, IsOpenEdge W ∧ V ⊆ W) ∧ U ∪ V ⊆ sphere c r ∧
        (∀ a' ∈ U, ∀ b' ∈ V, c ∈ midset a' b')) ∧
      c ∉ vertices T ∧
      ∀ c' : T, ∀ r' : ℝ, ∀ U' V' : Set T, IsOpenArc U' → IsOpenArc V' → a ∈ U' → b ∈ V' →
        U' ∪ V' ⊆ sphere c' r' → c' = c := by
  have h2 : MidsetsAtMostTwo T := fun p q hpq => (hDMP p q hpq).le
  -- an odd box around `(a, b)`
  obtain ⟨N₁, hN₁, N₂, hN₂, hN⟩ := mem_nhds_prod_iff.1 (strict_nhds hT h)
  have hd : 0 < dist a b := dist_pos.2 h.1
  set O₁ := interior N₁ ∩ ball a (dist a b / 2)
  set O₂ := interior N₂ ∩ ball b (dist a b / 2)
  have hO₁ : IsOpen O₁ := isOpen_interior.inter isOpen_ball
  have hO₂ : IsOpen O₂ := isOpen_interior.inter isOpen_ball
  have haO : a ∈ O₁ := ⟨mem_interior_iff_mem_nhds.2 hN₁, mem_ball_self (by linarith)⟩
  have hbO : b ∈ O₂ := ⟨mem_interior_iff_mem_nhds.2 hN₂, mem_ball_self (by linarith)⟩
  obtain ⟨γ, hγ, -, α₁, β₁, h1, h2', h3, haU, hγU⟩ := exists_param_interval hT hO₁ haO ha
  obtain ⟨κ, hκ, -, α₂, β₂, h4, h5, h6, hbV, hκV⟩ := exists_param_interval hT hO₂ hbO hb
  set U := γ '' Ioo α₁ β₁
  set V := κ '' Ioo α₂ β₂
  have hdisj : Disjoint U V := by
    rw [Set.disjoint_left]
    intro x hxU hxV
    have h1 := (hγU hxU).2; have h2 := (hκV hxV).2
    rw [mem_ball] at h1 h2
    have := dist_triangle_left a b x
    linarith
  have hbox : IsOddBox U V := by
    refine ⟨⟨hγ.isOpenArc_image hT h1 h2' h3, hκ.isOpenArc_image hT h4 h5 h6, hdisj,
      hγ.inOpenEdge hT h1 h2' h3, hκ.inOpenEdge hT h4 h5 h6⟩, fun a' ha' b' hb' => ?_⟩
    obtain ⟨hs, hn⟩ := hN (mk_mem_prod (interior_subset (hγU ha').1)
      (interior_subset (hκV hb').1))
    exact ⟨hs, hn ▸ hodd⟩
  obtain ⟨c, r, hr, hsph, -⟩ := prop_6_5 hT hDMP hbox
  have hmid : ∀ a' ∈ U, ∀ b' ∈ V, c ∈ midset a' b' := fun a' ha' b' hb' => by
    have e1 := hsph (Or.inl ha'); have e2 := hsph (Or.inr hb')
    rw [mem_sphere, dist_comm] at e1 e2
    change dist c a' = dist c b'
    rw [e1, e2]
  refine ⟨c, ⟨r, hr, U, V, hbox.1.1, hbox.1.2.1, haU, hbV, hbox.1.2.2.2.1, hbox.1.2.2.2.2,
    hsph, hmid⟩, h.notMem_vertices (hmid a haU b hbV), ?_⟩
  -- uniqueness: a common spherical subarc around `a`
  intro c' r' U' V' hU' _ haU' _ hc'
  obtain ⟨γ', hγ', -, α, β, h7, h8, h9, -, hγ'U⟩ :=
    exists_param_interval hT ((hγ.isOpenArc_image hT h1 h2' h3).1.inter hU'.1) ⟨haU, haU'⟩ ha
  have hsph' : ∀ s ∈ Ioo α β, dist c (γ' s) = r := fun s hs => by
    have := hsph (Or.inl (hγ'U ⟨s, hs, rfl⟩).1); rw [mem_sphere, dist_comm] at this; exact this
  obtain ⟨I, -, -, hI, -, hIsub, -⟩ := exists_sphericalArc_of_param hγ'.arc h7 h8 h9 hr hsph'
  exact (lemma_6_2 hT h2 hI).2.1.1 c' r'
    (fun x hx => hc' (Or.inl (hγ'U (hIsub hx)).2))

end TopologyByExample.DoubleMidset

end
end _Consolidated_008

-- Source: DoubleMidset/EdgeTools.lean
section _Consolidated_009

/-!
# Tools on edges and arcs of a finite tree (used in Sections 7–11)

* `IsArcParam.seg_image`: the arc between two points of a parametrized arc is the image of the
  parameter interval;
* `exists_zero_Ioo`, `isCrossing_of_unique_zero`, `isCrossing_of_arc`: zeros with a sign change
  along an arc through an edge point are crossings;
* `exists_Icc_of_subset_edge`: a closed connected nondegenerate subset of an edge is a parameter
  subarc;
* `isEdgeParam_of_isEdge`: every parametrization of an edge is an edge parametrization;
* `tip_nhds`: a tip has small neighbourhoods inside any arc issuing from it;
* `exists_exit`: the arc from an outside point to a subarc of an edge enters it at an end.

## Provenance

Adapted from Lucas Alves de Almeida, *The Double Midset Conjecture for Metric Continua*
(preprint, Zenodo doi:10.5281/zenodo.24447758, Palomar `PALOMAR-2026-11-22-000025` v1),
repository https://github.com/LucasAlves8Sp/Double-midset-conjecture-for-metric-continua,
commit `b675cf4ad3986e7ae48e7bebefa9d78e93b98d39`,
file `lean/DoubleMidset/EdgeTools.lean`, released under the Apache License 2.0.
Changes: ported from Lean `v4.35.0-rc2` and Mathlib `v4.35.0-rc2` to this repository's pinned Lean
and Mathlib; namespace `DoubleMidset` moved to `TopologyByExample.DoubleMidset`; `push_neg`
updated to `push Not`; deprecated Mathlib names updated; unused section variables omitted via
`omit ... in`; long lines wrapped to 100 columns; no statement of the paper changed.

Per the upstream `AI_DISCLOSURE.md`, the upstream Lean code was written by Claude Opus 5.5 at the
request of Lucas Alves de Almeida (the mathematical proof and paper were developed with extensive
assistance from Claude Opus 5.5, ChatGPT Astra 6.2, and ChatGPT Sol 6.1). This port was made by
Antigravity (Google's AI model) working under the direction of David R. MacIver, following Lucas
Wiman's (`lucaswiman`) identification of the formalization; the upstream author has not reviewed
this port.
-/

@[expose] public section

open Set Topology Function Metric Filter

namespace TopologyByExample.DoubleMidset

universe u

theorem sub_neg_iff_of_strictMono {f : ℝ → ℝ} {S : Set ℝ}
    (hf : StrictMonoOn f S ∨ StrictAntiOn f S) {a b c d : ℝ} (ha : a ∈ S) (hb : b ∈ S)
    (hc : c ∈ S) (hd : d ∈ S) (hab : a ≠ b) (hcd : c ≠ d) (horder : a < b ↔ c < d) :
    f a - f b < 0 ↔ f c - f d < 0 := by
  rcases lt_or_gt_of_ne hab with h1 | h1 <;> rcases lt_or_gt_of_ne hcd with h2 | h2
  · rcases hf with hf | hf
    · exact ⟨fun _ => by linarith [hf hc hd h2], fun _ => by linarith [hf ha hb h1]⟩
    · exact ⟨fun h => by linarith [hf ha hb h1], fun h => by linarith [hf hc hd h2]⟩
  · exact absurd (horder.1 h1) (not_lt.2 h2.le)
  · exact absurd (horder.2 h2) (not_lt.2 h1.le)
  · rcases hf with hf | hf
    · exact ⟨fun h => by linarith [hf hb ha h1], fun h => by linarith [hf hd hc h2]⟩
    · exact ⟨fun _ => by linarith [hf hd hc h2], fun _ => by linarith [hf hb ha h1]⟩

section General

variable {X : Type u} [MetricSpace X]

theorem exists_zero_Ioo {g : X → ℝ} (hg : Continuous g) {k : ℝ → X} (hk : Continuous k)
    {σ τ : ℝ} (hστ : σ < τ) (hs : g (k σ) * g (k τ) < 0) : ∃ ρ ∈ Ioo σ τ, g (k ρ) = 0 := by
  have hc : ContinuousOn (g ∘ k) (Icc σ τ) := (hg.comp hk).continuousOn
  have h0 : g (k σ) ≠ 0 := fun h => by rw [h, zero_mul] at hs; exact lt_irrefl _ hs
  rcases lt_or_gt_of_ne h0 with h1 | h1
  · have h2 : 0 < g (k τ) := by
      by_contra h; push Not at h; nlinarith
    obtain ⟨ρ, hρ, e⟩ := intermediate_value_Ioo hστ.le hc ⟨h1, h2⟩
    exact ⟨ρ, hρ, e⟩
  · have h2 : g (k τ) < 0 := by
      by_contra h; push Not at h; nlinarith
    obtain ⟨ρ, hρ, e⟩ := intermediate_value_Ioo' hστ.le hc ⟨h2, h1⟩
    exact ⟨ρ, hρ, e⟩

theorem IsArcParam.isArcBetween_Icc {k : ℝ → X} (hk : IsArcParam k) {a b : ℝ} (ha : 0 ≤ a)
    (hab : a < b) (hb : b ≤ 1) : IsArcBetween (k '' Icc a b) (k a) (k b) := by
  obtain ⟨k', hk', hk0, hk1, him⟩ := hk.exists_subarc ⟨ha, by linarith⟩ ⟨by linarith, hb⟩ hab.ne
  have := hk'.isArcBetween
  rwa [hk0, hk1, him, uIcc_of_le hab.le] at this

end General

variable {T : Type u} [MetricSpace T] [CompactSpace T] [ConnectedSpace T]
  [LocallyConnectedSpace T] [Nontrivial T] (hT : TreeHyp T)
include hT

omit [Nontrivial T] in
theorem IsArcParam.seg_image {k : ℝ → T} (hk : IsArcParam k) {σ τ : ℝ}
    (hσ : σ ∈ Icc (0 : ℝ) 1) (hτ : τ ∈ Icc (0 : ℝ) 1) : seg (k σ) (k τ) = k '' uIcc σ τ := by
  rcases eq_or_ne σ τ with rfl | hne
  · rw [seg_self, uIcc_self, image_singleton]
  · obtain ⟨k', hk', hk0, hk1, him⟩ := hk.exists_subarc hσ hτ hne
    rw [← him]
    have := hk'.isArcBetween
    rw [hk0, hk1] at this
    exact seg_eq hT.noSCC this

omit [Nontrivial T] in
theorem IsArcParam.seg_image_Icc {k : ℝ → T} (hk : IsArcParam k) {σ τ : ℝ} (hσ : 0 ≤ σ)
    (hστ : σ ≤ τ) (hτ : τ ≤ 1) : seg (k σ) (k τ) = k '' Icc σ τ := by
  rw [hk.seg_image hT ⟨hσ, by linarith⟩ ⟨by linarith, hτ⟩, uIcc_of_le hστ]

/-- A zero with a sign change and no other zero on a parameter interval of an edge
parametrization is a crossing. -/
theorem isCrossing_of_unique_zero {γ : ℝ → T} (hγ : IsEdgeParam γ) {g : T → ℝ}
    (hg : Continuous g) (hfin : (g ⁻¹' {0}).Finite) {σ ρ τ : ℝ} (hσ : 0 ≤ σ) (hσρ : σ < ρ)
    (hρτ : ρ < τ) (hτ : τ ≤ 1) (hs : g (γ σ) * g (γ τ) < 0) (hz : g (γ ρ) = 0)
    (huniq : ∀ t ∈ Icc σ τ, g (γ t) = 0 → t = ρ) : IsCrossing g (γ ρ) := by
  have hgc : Continuous (g ∘ γ) := hg.comp hγ.arc.1
  have hleft : ∀ t ∈ Ico σ ρ, 0 < (g ∘ γ) t * (g ∘ γ) σ := fun t ht =>
    const_sign isPreconnected_Ico hgc.continuousOn
      (fun x hx e => by have := huniq x ⟨hx.1, by linarith [hx.2]⟩ e; linarith [hx.2])
      t ht σ ⟨le_rfl, hσρ⟩
  have hright : ∀ t ∈ Ioc ρ τ, 0 < (g ∘ γ) t * (g ∘ γ) τ := fun t ht =>
    const_sign isPreconnected_Ioc hgc.continuousOn
      (fun x hx e => by have := huniq x ⟨by linarith [hx.1], hx.2⟩ e; linarith [hx.1])
      t ht τ ⟨hρτ, le_rfl⟩
  have hpc : IsParamCrossing (g ∘ γ) ρ := by
    refine ⟨hz, min (ρ - σ) (τ - ρ), lt_min (by linarith) (by linarith), fun t ht t' ht' => ?_⟩
    have m1 : min (ρ - σ) (τ - ρ) ≤ ρ - σ := min_le_left _ _
    have m2 : min (ρ - σ) (τ - ρ) ≤ τ - ρ := min_le_right _ _
    exact neg_of_signs (hleft t ⟨by linarith [ht.1], ht.2⟩)
      (hright t' ⟨ht'.1, by linarith [ht'.2]⟩) hs
  exact isCrossing_of_param hT hγ hfin ⟨by linarith, by linarith⟩ hpc

/-- **Crossings along an arbitrary arc.** A zero at an edge point with a sign change and no
other zero along any arc through it is a crossing. -/
theorem isCrossing_of_arc {k : ℝ → T} (hk : IsArcParam k) {g : T → ℝ} (hg : Continuous g)
    (hfin : (g ⁻¹' {0}).Finite) {σ ρ τ : ℝ} (hσ : 0 ≤ σ) (hσρ : σ < ρ) (hρτ : ρ < τ)
    (hτ : τ ≤ 1) (hs : g (k σ) * g (k τ) < 0) (hz : g (k ρ) = 0) (hV : k ρ ∉ vertices T)
    (huniq : ∀ t ∈ Icc σ τ, g (k t) = 0 → t = ρ) : IsCrossing g (k ρ) := by
  obtain ⟨γ, s, hs₀, hγ, hγs, hW, -⟩ := exists_edgeParam hT hV
  obtain ⟨ε₀, hε₀, hball⟩ := Metric.isOpen_iff.1 ((isOpen_openEdge hT _).preimage hk.1) ρ
    (mem_connectedComponentIn hV)
  set ε := min (ε₀ / 2) (min (ρ - σ) (τ - ρ))
  have hε : 0 < ε := lt_min (by linarith) (lt_min (by linarith) (by linarith))
  have e1 : ε ≤ ε₀ / 2 := min_le_left _ _
  have e2 : ε ≤ ρ - σ := (min_le_right _ _).trans (min_le_left _ _)
  have e3 : ε ≤ τ - ρ := (min_le_right _ _).trans (min_le_right _ _)
  have hLW : ∀ t ∈ Icc (ρ - ε) (ρ + ε), k t ∈ γ '' Ioo 0 1 := fun t ht => by
    rw [hW]
    exact hball (by rw [mem_ball, Real.dist_eq, abs_lt]; constructor <;> linarith [ht.1, ht.2])
  obtain ⟨a', ha', hka'⟩ := hLW (ρ - ε) ⟨le_rfl, by linarith⟩
  obtain ⟨b', hb', hkb'⟩ := hLW (ρ + ε) ⟨by linarith, le_rfl⟩
  have h01 : ∀ t ∈ Icc (ρ - ε) (ρ + ε), t ∈ Icc (0 : ℝ) 1 := fun t ht =>
    ⟨by linarith [ht.1], by linarith [ht.2]⟩
  have hseg : γ '' uIcc a' b' = k '' Icc (ρ - ε) (ρ + ε) := by
    rw [← hγ.arc.seg_image hT (Ioo_subset_Icc_self ha') (Ioo_subset_Icc_self hb'), hka', hkb',
      hk.seg_image_Icc hT (by linarith) (by linarith) (by linarith)]
  have hgc : Continuous (g ∘ k) := hg.comp hk.1
  have hl : 0 < g (k (ρ - ε)) * g (k σ) :=
    const_sign isPreconnected_Ico hgc.continuousOn
      (fun x hx e => by have := huniq x ⟨hx.1, by linarith [hx.2]⟩ e; linarith [hx.2])
      (ρ - ε) ⟨by linarith, by linarith⟩ σ ⟨le_rfl, hσρ⟩
  have hr : 0 < g (k (ρ + ε)) * g (k τ) :=
    const_sign isPreconnected_Ioc hgc.continuousOn
      (fun x hx e => by have := huniq x ⟨by linarith [hx.1], hx.2⟩ e; linarith [hx.1])
      (ρ + ε) ⟨by linarith, by linarith⟩ τ ⟨hρτ, le_rfl⟩
  have hsign : g (γ a') * g (γ b') < 0 := by rw [hka', hkb']; exact neg_of_signs hl hr hs
  have hsuniq : ∀ t ∈ uIcc a' b', g (γ t) = 0 → t = s := by
    intro t ht h0
    obtain ⟨t', ht', he⟩ : γ t ∈ k '' Icc (ρ - ε) (ρ + ε) := hseg ▸ ⟨t, ht, rfl⟩
    have := huniq t' ⟨by linarith [ht'.1], by linarith [ht'.2]⟩ (he ▸ h0)
    subst this
    have ht01 : t ∈ Icc (0 : ℝ) 1 := by
      rcases le_total a' b' with h | h
      · rw [uIcc_of_le h] at ht; exact ⟨by linarith [ha'.1, ht.1], by linarith [hb'.2, ht.2]⟩
      · rw [uIcc_of_ge h] at ht; exact ⟨by linarith [hb'.1, ht.1], by linarith [ha'.2, ht.2]⟩
    exact hγ.arc.2 ht01 (Ioo_subset_Icc_self hs₀) (he.symm.trans hγs.symm)
  have hsmem : s ∈ uIcc a' b' := by
    obtain ⟨t, ht, he⟩ : k ρ ∈ γ '' uIcc a' b' := hseg ▸ ⟨ρ, ⟨by linarith, by linarith⟩, rfl⟩
    have := hsuniq t ht (by rw [he]; exact hz)
    exact this ▸ ht
  have hsa : s ≠ a' := fun e => by
    have := hk.2 (h01 ρ ⟨by linarith, by linarith⟩) (h01 (ρ - ε) ⟨le_rfl, by linarith⟩)
      (hγs.symm.trans ((congrArg γ e).trans hka'))
    linarith
  have hsb : s ≠ b' := fun e => by
    have := hk.2 (h01 ρ ⟨by linarith, by linarith⟩) (h01 (ρ + ε) ⟨by linarith, le_rfl⟩)
      (hγs.symm.trans ((congrArg γ e).trans hkb'))
    linarith
  rw [← hγs]
  rcases le_total a' b' with h | h
  · rw [uIcc_of_le h] at hsmem hsuniq
    exact isCrossing_of_unique_zero hT hγ hg hfin ha'.1.le (lt_of_le_of_ne hsmem.1 (Ne.symm hsa))
      (lt_of_le_of_ne hsmem.2 hsb) hb'.2.le hsign (hγs ▸ hz) hsuniq
  · rw [uIcc_of_ge h] at hsmem hsuniq
    exact isCrossing_of_unique_zero hT hγ hg hfin hb'.1.le (lt_of_le_of_ne hsmem.1 (Ne.symm hsb))
      (lt_of_le_of_ne hsmem.2 hsa) ha'.2.le (by rw [mul_comm]; exact hsign) (hγs ▸ hz) hsuniq

/-- An edge point lies in exactly one edge. -/
theorem edge_unique {ℓ ℓ' : Set T} (hℓ : IsEdge ℓ) (hℓ' : IsEdge ℓ') {z : T} (hz : z ∈ ℓ)
    (hz' : z ∈ ℓ') (hzV : z ∉ vertices T) : ℓ = ℓ' := by
  by_contra hne; exact hzV (edge_inter_subset hT.noSCC hT.bfin hℓ hℓ' hne ⟨hz, hz'⟩)

theorem edge_eq_closure_cc {ℓ : Set T} (hℓ : IsEdge ℓ) {z : T} (hz : z ∈ ℓ)
    (hzV : z ∉ vertices T) : ℓ = closure (connectedComponentIn (vertices T)ᶜ z) :=
  edge_unique hT hℓ (isEdge_closure_cc hzV) hz
    (subset_closure (mem_connectedComponentIn hzV)) hzV

omit [CompactSpace T] [ConnectedSpace T] [LocallyConnectedSpace T] [Nontrivial T] hT in
theorem IsOpenEdge.eq_cc {W : Set T} (hW : IsOpenEdge W) {z : T} (hz : z ∈ W) :
    W = connectedComponentIn (vertices T)ᶜ z := by
  obtain ⟨x, -, rfl⟩ := hW; exact connectedComponentIn_eq hz

omit [CompactSpace T] [ConnectedSpace T] [LocallyConnectedSpace T] [Nontrivial T] hT in
theorem IsOpenEdge.eq_of_mem {W W' : Set T} (hW : IsOpenEdge W) (hW' : IsOpenEdge W') {z : T}
    (hz : z ∈ W) (hz' : z ∈ W') : W = W' := by
  rw [hW.eq_cc hz, hW'.eq_cc hz']

omit [Nontrivial T] in
/-- A closed connected subset of a parametrized arc containing two points is a parameter
subarc. -/
theorem exists_Icc_of_subset_edge {γ : ℝ → T} (hγ : IsArcParam γ) {K : Set T}
    (hK : IsClosed K) (hKc : IsPreconnected K) (hKℓ : K ⊆ γ '' Icc 0 1) {p q : T} (hp : p ∈ K)
    (hq : q ∈ K) (hpq : p ≠ q) : ∃ α β : ℝ, 0 ≤ α ∧ α < β ∧ β ≤ 1 ∧ K = γ '' Icc α β := by
  set P := Icc (0 : ℝ) 1 ∩ γ ⁻¹' K
  have hPc : IsCompact P := isCompact_Icc.inter_right (hK.preimage hγ.1)
  obtain ⟨tp, htp, rfl⟩ := hKℓ hp
  obtain ⟨tq, htq, rfl⟩ := hKℓ hq
  have hPne : P.Nonempty := ⟨tp, htp, hp⟩
  have hbdd : BddBelow P := ⟨0, fun t ht => ht.1.1⟩
  have hbdd' : BddAbove P := ⟨1, fun t ht => ht.1.2⟩
  have hα : sInf P ∈ P := hPc.sInf_mem hPne
  have hβ : sSup P ∈ P := hPc.sSup_mem hPne
  have hαt : ∀ t ∈ P, sInf P ≤ t := fun t ht => csInf_le hbdd ht
  have htβ : ∀ t ∈ P, t ≤ sSup P := fun t ht => le_csSup hbdd' ht
  have hne : tp ≠ tq := fun e => hpq (congrArg γ e)
  have hαβ : sInf P < sSup P := by
    rcases lt_or_gt_of_ne hne with h | h
    · exact lt_of_le_of_lt (hαt tp ⟨htp, hp⟩) (lt_of_lt_of_le h (htβ tq ⟨htq, hq⟩))
    · exact lt_of_le_of_lt (hαt tq ⟨htq, hq⟩) (lt_of_lt_of_le h (htβ tp ⟨htp, hp⟩))
  refine ⟨sInf P, sSup P, hα.1.1, hαβ, hβ.1.2, Subset.antisymm ?_ ?_⟩
  · intro z hz
    obtain ⟨t, ht, rfl⟩ := hKℓ hz
    exact ⟨t, ⟨hαt t ⟨ht, hz⟩, htβ t ⟨ht, hz⟩⟩, rfl⟩
  · have := seg_subset hT.noSCC hKc hα.2 hβ.2
    rwa [hγ.seg_image_Icc hT hα.1.1 hαβ.le hβ.1.2] at this

/-- Every arc parametrization of an edge is an edge parametrization. -/
theorem isEdgeParam_of_isEdge {ℓ : Set T} (hℓ : IsEdge ℓ) {k : ℝ → T} (hk : IsArcParam k)
    (him : k '' Icc 0 1 = ℓ) : IsEdgeParam k := by
  obtain ⟨a, b, hab, hseg, hV⟩ := edge_isArc hT.noSCC hT.bfin hℓ
  have hint : ∀ t ∈ Ioo (0 : ℝ) 1, k t ∉ vertices T := by
    intro t ht hkV
    have hmem : k t ∈ ℓ ∩ vertices T := ⟨him ▸ ⟨t, Ioo_subset_Icc_self ht, rfl⟩, hkV⟩
    rw [hV] at hmem
    have hk01 : k 0 ≠ k t ∧ k 1 ≠ k t := ⟨fun e => by
        have := hk.2 ⟨le_rfl, zero_le_one⟩ (Ioo_subset_Icc_self ht) e; linarith [ht.1],
      fun e => by have := hk.2 ⟨zero_le_one, le_rfl⟩ (Ioo_subset_Icc_self ht) e; linarith [ht.2]⟩
    have hsep :=
      ends_separate hT.noSCC (him ▸ hk.isArcBetween) (him ▸ ⟨t, Ioo_subset_Icc_self ht, rfl⟩)
      hk01.1.symm hk01.2.symm
    -- `ℓ` minus an end is connected
    have hconn : ∀ c : T, (c = a ∨ c = b) → IsPreconnected (ℓ \ {c}) := by
      rintro c hc
      have hcd : ∃ d, d ≠ c ∧ seg c d = ℓ := by
        rcases hc with rfl | rfl
        · exact ⟨b, hab.symm, hseg⟩
        · exact ⟨a, hab, by rw [seg_symm hT.noSCC]; exact hseg⟩
      obtain ⟨d, hdc, hcd⟩ := hcd
      obtain ⟨g, hg, hgim, hg0, -⟩ := (seg_isArcBetween hdc.symm).exists_param
      have : ℓ \ {c} = g '' Ioc 0 1 := by
        rw [← hcd, ← hgim]; ext z; constructor
        · rintro ⟨⟨u, hu, rfl⟩, hz⟩
          refine ⟨u, ⟨lt_of_le_of_ne hu.1 fun e => hz ?_, hu.2⟩, rfl⟩
          rw [← e, hg0]; rfl
        · rintro ⟨u, hu, rfl⟩
          refine ⟨⟨u, Ioc_subset_Icc_self hu, rfl⟩, fun hz => ?_⟩
          have := hg.2 (Ioc_subset_Icc_self hu) ⟨le_rfl, zero_le_one⟩ (hz.trans hg0.symm)
          linarith [hu.1]
      rw [this]; exact hg.isPreconnected_image_Ioc
    have hc : k t = a ∨ k t = b := by
      rcases hmem with h | h
      · exact Or.inl h
      · exact Or.inr h
    apply hsep
    have hsub : ℓ \ {k t} ⊆ {k t}ᶜ := sdiff_subset_iff.2 (fun z _ => by
      by_cases h : z = k t
      · exact Or.inl h
      · exact Or.inr h)
    have h0 : k 0 ∈ ℓ \ {k t} := ⟨him ▸ ⟨0, ⟨le_rfl, zero_le_one⟩, rfl⟩, hk01.1⟩
    have h1 : k 1 ∈ ℓ \ {k t} := ⟨him ▸ ⟨1, ⟨zero_le_one, le_rfl⟩, rfl⟩, hk01.2⟩
    rw [connectedComponentIn_eq ((hconn _ hc).subset_connectedComponentIn h0 hsub h1)]
  have hends : ∀ c ∈ ({a, b} : Set T), c = k 0 ∨ c = k 1 := by
    intro c hc
    have hcℓ : c ∈ ℓ ∩ vertices T := hV ▸ hc
    obtain ⟨t, ht, rfl⟩ := him ▸ hcℓ.1
    rcases eq_or_lt_of_le ht.1 with e | e
    · left; rw [← e]
    rcases eq_or_lt_of_le ht.2 with e' | e'
    · right; rw [e']
    exact absurd hcℓ.2 (hint t ⟨e, e'⟩)
  have hab' : ({a, b} : Set T) = {k 0, k 1} := by
    have ha := hends a (mem_insert _ _)
    have hb := hends b (mem_insert_of_mem _ rfl)
    rcases ha with rfl | rfl <;> rcases hb with rfl | rfl
    · exact absurd rfl hab
    · rfl
    · exact pair_comm _ _
    · exact absurd rfl hab
  have hV' : ∀ c ∈ ({k 0, k 1} : Set T), c ∈ vertices T := fun c hc => (hV ▸ (hab' ▸ hc :
    c ∈ ({a, b} : Set T)) : c ∈ ℓ ∩ vertices T).2
  exact ⟨hk, hV' _ (mem_insert _ _), hV' _ (mem_insert_of_mem _ rfl), hint⟩

/-- **A tip has small neighbourhoods inside any arc issuing from it**, which avoid the other
vertices. -/
theorem tip_nhds {x : T} (hx : IsTip x) {k : ℝ → T} (hk : IsArcParam k) (hk0 : k 0 = x)
    {τ : ℝ} (hτ0 : 0 < τ) (hτ1 : τ ≤ 1) :
    ∃ δ > 0, ball x δ ⊆ k '' Ico 0 τ ∧ ∀ u ∈ vertices T, u ≠ x → δ ≤ dist x u := by
  have hτI : τ ∈ Icc (0 : ℝ) 1 := ⟨hτ0.le, hτ1⟩
  have hkτ : k τ ≠ x := fun e => by
    have := hk.2 hτI ⟨le_rfl, zero_le_one⟩ (e.trans hk0.symm); linarith
  set F : Set T := (vertices T \ {x}) ∪ {k τ}
  have hF : F.Finite := (hT.vertices_finite.sdiff).union (finite_singleton _)
  have hxF : x ∉ F := by
    rintro (⟨-, h⟩ | h)
    · exact h rfl
    · exact hkτ (mem_singleton_iff.1 h).symm
  obtain ⟨δ₀, hδ₀, hball₀⟩ := Metric.isOpen_iff.1 hF.isClosed.isOpen_compl x hxF
  set N := connectedComponentIn (ball x δ₀) x
  have hNo : IsOpen N := isOpen_ball.connectedComponentIn
  have hxN : x ∈ N := mem_connectedComponentIn (mem_ball_self hδ₀)
  have hNF : N ⊆ Fᶜ := (connectedComponentIn_subset _ _).trans hball₀
  obtain ⟨δ, hδ, hballN⟩ := Metric.isOpen_iff.1 hNo x hxN
  refine ⟨δ, hδ, ?_, fun u hu hux => ?_⟩
  swap
  · by_contra hlt
    push Not at hlt
    exact hNF (hballN (by rw [mem_ball, dist_comm]; exact hlt)) (Or.inl ⟨hu, hux⟩)
  intro z hz
  have hzN := hballN hz
  set A := k '' Icc 0 τ
  have hAc : IsClosed A := hk.isCompact_image.isClosed
  have hxA : x ∈ A := ⟨0, ⟨le_rfl, hτ0.le⟩, hk0⟩
  have hkτF : k τ ∈ F := Or.inr rfl
  by_cases hzA : z ∈ A
  · obtain ⟨t, ht, rfl⟩ := hzA
    refine ⟨t, ⟨ht.1, lt_of_le_of_ne ht.2 fun e => ?_⟩, rfl⟩
    rw [e] at hzN; exact hNF hzN hkτF
  exfalso
  have hzx : z ≠ x := fun e => hzA (e ▸ hxA)
  obtain ⟨m, hm, hmim, hm0, hm1⟩ := (seg_isArcBetween hzx).exists_param
  have hsegN : seg z x ⊆ N := seg_subset hT.noSCC isPreconnected_connectedComponentIn hzN hxN
  obtain ⟨s, hs, hmsA, hfirst⟩ := exists_first_entry hm.1 hAc (by rw [hm0]; exact hzA)
    (by rw [hm1]; exact hxA)
  have hsI : s ∈ Icc (0 : ℝ) 1 := Ioc_subset_Icc_self hs
  obtain ⟨tw, htw, hktw⟩ := hmsA
  have hwN : m s ∈ N := hsegN (hmim ▸ ⟨s, hsI, rfl⟩)
  have hB : IsArcBetween (m '' Icc 0 s) z (m s) := by
    have := hm.isArcBetween_Icc le_rfl hs.1 hs.2; rwa [hm0] at this
  have hBA : m '' Icc 0 s ∩ A = {m s} := by
    ext w; constructor
    · rintro ⟨⟨t, ht, rfl⟩, hwA⟩
      rcases eq_or_lt_of_le ht.2 with e | e
      · rw [e]; rfl
      · exact absurd hwA (hfirst t ⟨ht.1, e⟩)
    · rintro rfl; exact ⟨⟨s, ⟨hs.1.le, le_rfl⟩, rfl⟩, ⟨tw, htw, hktw⟩⟩
  have htwτ : tw ≠ τ := fun e => by rw [e] at hktw; rw [hktw] at hkτF; exact hNF hwN hkτF
  rcases eq_or_lt_of_le htw.1 with e | e
  · -- the first entry is the tip itself: `x` is interior to an arc
    have hw : m s = x := by rw [← hktw, ← e, hk0]
    have hA : IsArcBetween A x (k τ) := by
      have := hk.isArcBetween_Icc le_rfl hτ0 hτ1; rwa [hk0] at this
    have hBA' : m '' Icc 0 s ∩ A = {x} := hw ▸ hBA
    have hU := IsArcBetween.union (hw ▸ hB) hA hBA'.le
    have h2 := two_le_order_of_mem_arc hT.noSCC hU (Or.inr hxA) hzx.symm hkτ.symm
    have h1 : order x = 1 := hx
    rw [h1] at h2
    exact absurd h2 (by decide)
  · -- the first entry is an interior point of `A`: a triod
    have htw' : tw < τ := lt_of_le_of_ne htw.2 htwτ
    have hA₁ : IsArcBetween (k '' Icc 0 tw) (k tw) x := by
      have := hk.isArcBetween_Icc le_rfl e (by linarith); rw [hk0] at this; exact this.symm
    have hA₂ : IsArcBetween (k '' Icc tw τ) (k tw) (k τ) :=
      hk.isArcBetween_Icc e.le htw' hτ1
    have hA₃ : IsArcBetween (m '' Icc 0 s) (k tw) z := hktw ▸ hB.symm
    have h01 : ∀ t ∈ Icc (0 : ℝ) τ, t ∈ Icc (0 : ℝ) 1 := fun t ht => ⟨ht.1, ht.2.trans hτ1⟩
    have h12 : k '' Icc 0 tw ∩ k '' Icc tw τ = {k tw} := by
      ext w; constructor
      · rintro ⟨⟨t, ht, rfl⟩, ⟨t', ht', he⟩⟩
        have := hk.2 (h01 t' ⟨by linarith [ht'.1], ht'.2⟩) (h01 t ⟨ht.1, by linarith [ht.2]⟩) he
        rw [mem_singleton_iff]; congr 1; linarith [ht.2, ht'.1]
      · rintro rfl; exact ⟨⟨tw, ⟨e.le, le_rfl⟩, rfl⟩, ⟨tw, ⟨le_rfl, htw'.le⟩, rfl⟩⟩
    have hsubA : ∀ a b, 0 ≤ a → b ≤ τ → k '' Icc a b ⊆ A := fun a b ha hb =>
      image_mono (Icc_subset_Icc ha hb)
    have h13 : k '' Icc 0 tw ∩ m '' Icc 0 s = {k tw} := by
      rw [inter_comm]
      refine Subset.antisymm (fun w hw => ?_) ?_
      · have : w ∈ m '' Icc 0 s ∩ A := ⟨hw.1, hsubA 0 tw le_rfl htw'.le hw.2⟩
        rw [hBA, ← hktw] at this; exact this
      · rintro _ rfl; exact ⟨hktw ▸ ⟨s, ⟨hs.1.le, le_rfl⟩, rfl⟩, ⟨tw, ⟨e.le, le_rfl⟩, rfl⟩⟩
    have h23 : k '' Icc tw τ ∩ m '' Icc 0 s = {k tw} := by
      rw [inter_comm]
      refine Subset.antisymm (fun w hw => ?_) ?_
      · have : w ∈ m '' Icc 0 s ∩ A := ⟨hw.1, hsubA tw τ e.le le_rfl hw.2⟩
        rw [hBA, ← hktw] at this; exact this
      · rintro _ rfl; exact ⟨hktw ▸ ⟨s, ⟨hs.1.le, le_rfl⟩, rfl⟩, ⟨tw, ⟨le_rfl, htw'.le⟩, rfl⟩⟩
    have h3 := three_le_order_of_triod hT.noSCC hA₁ hA₂ hA₃ h12 h13 h23
    have hwx : k tw ≠ x := fun e' => by
      have := hk.2 (h01 tw ⟨e.le, htw'.le⟩) ⟨le_rfl, zero_le_one⟩ (e'.trans hk0.symm); linarith
    exact hNF (hktw ▸ hwN) (Or.inl ⟨Or.inr h3, hwx⟩)

/-- **Exit point.** The arc from a point `x` outside a subarc `γ [α, β]` of an edge to `γ α`
first meets the subarc at one of its ends. -/
theorem exists_exit {γ : ℝ → T} (hγ : IsEdgeParam γ) {α β : ℝ} (hα : 0 ≤ α) (hαβ : α < β)
    (hβ : β ≤ 1) {x : T} (hx : x ∉ γ '' Icc α β) :
    ∃ τq, (τq = α ∨ τq = β) ∧ ∃ k : ℝ → T, IsArcParam k ∧ k 0 = x ∧ k 1 = γ τq ∧
      k '' Icc 0 1 = seg x (γ τq) ∧ ∀ t ∈ Ico (0 : ℝ) 1, k t ∉ γ '' Icc α β := by
  set K := γ '' Icc α β
  have hKc : IsClosed K := hγ.arc.isCompact_image.isClosed
  have hαK : γ α ∈ K := ⟨α, ⟨le_rfl, hαβ.le⟩, rfl⟩
  have hxα : x ≠ γ α := fun e => hx (e ▸ hαK)
  obtain ⟨m, hm, hmim, hm0, hm1⟩ := (seg_isArcBetween hxα).exists_param
  obtain ⟨s, hs, hmsK, hfirst⟩ := exists_first_entry hm.1 hKc (by rw [hm0]; exact hx)
    (by rw [hm1]; exact hαK)
  obtain ⟨tw, htw, hktw⟩ := hmsK
  have hend : tw = α ∨ tw = β := by
    by_contra hne
    push Not at hne
    have htw' : tw ∈ Ioo α β := ⟨lt_of_le_of_ne htw.1 (Ne.symm hne.1),
      lt_of_le_of_ne htw.2 hne.2⟩
    have hO : IsOpen (γ '' Ioo α β) := hγ.isOpen_image_Ioo hT hα hβ
    obtain ⟨η, hη, hball⟩ := Metric.isOpen_iff.1 (hO.preimage hm.1) s
      (show m s ∈ γ '' Ioo α β from hktw ▸ ⟨tw, htw', rfl⟩)
    set t := s - min (η / 2) (s / 2)
    have h1 : min (η / 2) (s / 2) ≤ η / 2 := min_le_left _ _
    have h2 : min (η / 2) (s / 2) ≤ s / 2 := min_le_right _ _
    have h3 : 0 < min (η / 2) (s / 2) := lt_min (by linarith) (by linarith [hs.1])
    have hmt : m t ∈ γ '' Ioo α β := hball (by
      rw [mem_ball, Real.dist_eq, abs_lt]; constructor <;> linarith)
    exact hfirst t ⟨by linarith, by linarith⟩ (image_mono Ioo_subset_Icc_self hmt)
  have hsI : s ∈ Icc (0 : ℝ) 1 := Ioc_subset_Icc_self hs
  refine ⟨tw, hend, fun u => m (0 + u * (s - 0)), hm.sub le_rfl hs.1 hs.2, by simp [hm0],
    by simp [hktw], ?_, fun t ht => ?_⟩
  · rw [IsArcParam.sub_image m hs.1.le, hktw, ← hm0, hm.seg_image_Icc hT le_rfl hs.1.le hs.2]
  · simp only [zero_add, sub_zero]
    exact hfirst (t * s) ⟨mul_nonneg ht.1 hs.1.le, by nlinarith [ht.2, hs.1]⟩

end TopologyByExample.DoubleMidset

end
end _Consolidated_009
