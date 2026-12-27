/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.GridBlock
public import TopologyByExample.OpenProblems.Resolved.GluedCut
import TopologyByExample.OpenProblems.Resolved.GeneralPosition
import TopologyByExample.OpenProblems.Resolved.TrLDim
import TopologyByExample.OpenProblems.Resolved.Decomposition
import Mathlib.Tactic

/-!
# The unit interval with glued blocks

We glue to the unit interval uncountably many copies of the block of `GridBlock` for each point
`d` and each pair of sequences converging to `d` from both sides. The resulting compact Hausdorff
space is the union of two closed subsets of large inductive dimension at most one.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology unitInterval

namespace TopologyByExample.OpenProblems.Resolved.Grid

open Attach ClosedUnions

/-- Partitions of the interval consisting of finitely many points. -/
theorem exists_grid {K K' : Set I} (hK : IsClosed K) (hK' : IsClosed K') (h : Disjoint K K')
    {D : Set I} (hD : D.Countable) : ∃ R R' : Set I, IsClosed R ∧ IsClosed R' ∧ R ∪ R' = univ ∧
      Disjoint R K' ∧ Disjoint R' K ∧ (R ∩ R').Finite ∧ Disjoint (R ∩ R') D := by
  classical
  obtain ⟨δ, hδ, hδK⟩ := h.exists_thickenings hK.isCompact hK'
  have hdist {x y : I} (hx : x ∈ K) (hy : y ∈ K') : δ ≤ |(x : ℝ) - y| := by
    by_contra! hc
    refine hδK.le_bot ⟨Metric.self_subset_thickening hδ _ hx, ?_⟩
    exact Metric.mem_thickening_iff.2 ⟨y, hy, hc⟩
  let r := δ / 2
  have hr : 0 < r := half_pos hδ
  obtain ⟨θ, hθ, hθD⟩ : ∃ θ ∈ Ioo (0 : ℝ) r, ∀ k : ℤ, ∀ d ∈ D, θ + k * r ≠ d := by
    have h1 : (⋃ k : ℤ, (fun d : I ↦ (d : ℝ) - k * r) '' D).Countable :=
      countable_iUnion fun k ↦ hD.image _
    obtain ⟨θ, hθ, h2⟩ := not_subset.1 fun h2 ↦
      (Cardinal.Real.Ioo_countable_iff.1 (h1.mono h2)).not_gt hr
    exact ⟨θ, hθ, fun k d hd h3 ↦ h2 (mem_iUnion.2 ⟨k, d, hd, by simp [← h3]⟩)⟩
  let cell (k : ℤ) : Set I := {x | θ + k * r ≤ x ∧ x ≤ θ + (k + 1) * r}
  have hcell (k) : IsClosed (cell k) := (isClosed_le continuous_const continuous_subtypeVal).inter
    (isClosed_le continuous_subtypeVal continuous_const)
  let F : Finset ℤ := Finset.Icc (-1) ⌈1 / r⌉
  have hF (x : I) : ∃ k ∈ F, x ∈ cell k := by
    refine ⟨⌊((x : ℝ) - θ) / r⌋, Finset.mem_Icc.2 ⟨?_, ?_⟩, ?_, ?_⟩
    · rw [Int.le_floor, Int.cast_neg, Int.cast_one, le_div_iff₀ hr]
      linarith [x.property.1, hθ.2]
    · refine (Int.floor_le_ceil _).trans (Int.ceil_mono ?_)
      gcongr
      linarith [x.property.2, hθ.1]
    · have := Int.floor_le (((x : ℝ) - θ) / r)
      rw [le_div_iff₀ hr] at this
      linarith
    · have := (Int.lt_floor_add_one (((x : ℝ) - θ) / r)).le
      rw [div_le_iff₀ hr] at this
      linarith
  have hlt {k l : ℤ} (hkl : k < l) {x : I} (hk : x ∈ cell k) (hl : x ∈ cell l) :
      (x : ℝ) = θ + l * r := by
    have h1 : ((k : ℝ) + 1) ≤ l := by exact_mod_cast hkl
    exact le_antisymm (hk.2.trans (by gcongr)) hl.1
  let T : Finset ℤ := F.filter fun k ↦ (cell k ∩ K).Nonempty
  let T' : Finset ℤ := F.filter fun k ↦ ¬(cell k ∩ K).Nonempty
  have hdis {x : I} (hx : x ∈ ⋃ k ∈ T, cell k) (hx' : x ∈ ⋃ k ∈ T', cell k) :
      ∃ k ∈ F, (x : ℝ) = θ + k * r := by
    obtain ⟨k, hk, hxk⟩ := mem_iUnion₂.1 hx
    obtain ⟨l, hl, hxl⟩ := mem_iUnion₂.1 hx'
    have h1 := Finset.mem_filter.1 hk
    have h2 := Finset.mem_filter.1 hl
    rcases lt_trichotomy k l with h3 | rfl | h3
    · exact ⟨l, h2.1, hlt h3 hxk hxl⟩
    · exact (h2.2 h1.2).elim
    · exact ⟨k, h1.1, hlt h3 hxl hxk⟩
  refine ⟨⋃ k ∈ T, cell k, ⋃ k ∈ T', cell k, isClosed_biUnion_finset fun k _ ↦ hcell k,
    isClosed_biUnion_finset fun k _ ↦ hcell k, eq_univ_of_forall fun x ↦ ?_,
    disjoint_left.2 fun x hx hxK ↦ ?_, disjoint_left.2 fun x hx hxK ↦ ?_, ?_,
    disjoint_left.2 fun x hx hxD ↦ ?_⟩
  · obtain ⟨k, hk, hx⟩ := hF x
    by_cases h1 : (cell k ∩ K).Nonempty
    · exact .inl (mem_biUnion (Finset.mem_coe.2 (Finset.mem_filter.2 ⟨hk, h1⟩)) hx)
    · exact .inr (mem_biUnion (Finset.mem_coe.2 (Finset.mem_filter.2 ⟨hk, h1⟩)) hx)
  · obtain ⟨k, hk, hxk⟩ := mem_iUnion₂.1 hx
    obtain ⟨y, hyk, hy⟩ := (Finset.mem_filter.1 hk).2
    have h1 := hdist hy hxK
    have h2 : |(y : ℝ) - x| ≤ r := abs_le.2 ⟨by linarith [hyk.1, hxk.2], by
      linarith [hyk.2, hxk.1]⟩
    linarith [show r = δ / 2 from rfl]
  · obtain ⟨k, hk, hxk⟩ := mem_iUnion₂.1 hx
    exact (Finset.mem_filter.1 hk).2 ⟨x, hxk, hxK⟩
  · refine Finite.of_finite_image (f := Subtype.val)
      ((F.finite_toSet.image fun k : ℤ ↦ θ + k * r).subset ?_) Subtype.val_injective.injOn
    rintro _ ⟨x, hx, rfl⟩
    obtain ⟨k, hk, h1⟩ := hdis hx.1 hx.2
    exact ⟨k, hk, h1.symm⟩
  · obtain ⟨k, -, h1⟩ := hdis hx.1 hx.2
    exact hθD k x hxD h1.symm

/-- Next to each point only one side of a finite partition occurs. -/
theorem exists_side {R R' : Set I} (hR : IsClosed R) (hR' : IsClosed R') (hRR : R ∪ R' = univ)
    (hfin : (R ∩ R').Finite) (d : I) (s : I → Set I) (hs : ∀ x, IsPreconnected (s x))
    (hsd : ∀ x, d ∉ s x) {c : ℕ → I} (hc : Filter.Tendsto c Filter.atTop (𝓝 d))
    (hcs : ∀ O ∈ 𝓝 d, ∃ x, s x ⊆ O ∧ ∀ᶠ j in Filter.atTop, c j ∈ s x) :
    ∃ x, (∀ᶠ j in Filter.atTop, c j ∈ s x) ∧ ((s x ⊆ R ∧ d ∈ R) ∨ s x ⊆ R' ∧ d ∈ R') := by
  have h1 : ((R ∩ R') \ {d})ᶜ ∈ 𝓝 d :=
    (hfin.subset sdiff_subset).isClosed.isOpen_compl.mem_nhds fun h ↦ h.2 rfl
  obtain ⟨x, hx, hxc⟩ := hcs _ h1
  have h2 : s x ∩ (R ∩ R') = ∅ := eq_empty_of_forall_notMem fun y hy ↦
    hx hy.1 ⟨hy.2, fun h ↦ hsd x (h ▸ hy.1)⟩
  refine ⟨x, hxc, ?_⟩
  refine (isPreconnected_iff_subset_of_disjoint_closed.1 (hs x) R R' hR hR'
    (by rw [hRR]; exact subset_univ _) h2).imp (fun h ↦ ⟨h, ?_⟩) fun h ↦ ⟨h, ?_⟩
  · exact hR.mem_of_tendsto hc (hxc.mono fun j hj ↦ h hj)
  · exact hR'.mem_of_tendsto hc (hxc.mono fun j hj ↦ h hj)

variable {t : ℕ → I}

/-- The left and the right part of the block. -/
def half (t : ℕ → I) (τ : Data) (s : Bool) : Set (Blk t) :=
  {x | cond s (lay t τ x ≤ τ.d) (τ.d ≤ lay t τ x)}

theorem isClosed_half (τ : Data) (s : Bool) : IsClosed (half t τ s) := by
  have := continuous_lay (t := t) τ
  cases s
  · exact isClosed_le continuous_const this
  · exact isClosed_le this continuous_const

theorem half_union (τ : Data) : half t τ true ∪ half t τ false = univ :=
  eq_univ_of_forall fun x ↦ le_total (lay t τ x) τ.d

theorem exists_half_extension (τ : Data) (s : Bool) {R R' : Set I} (hR : IsClosed R)
    (hR' : IsClosed R') (hRR : R ∪ R' = univ) (hfin : (R ∩ R').Finite) :
    ∃ Q Q' : Set (Blk t), IsClosed Q ∧ IsClosed Q' ∧ Q ⊆ lay t τ ⁻¹' R ∧ Q' ⊆ lay t τ ⁻¹' R' ∧
      half t τ s ⊆ Q ∪ Q' ∧ ends t ∩ lay t τ ⁻¹' R ⊆ Q ∧ ends t ∩ lay t τ ⁻¹' R' ⊆ Q' ∧
        Cut 1 (half t τ s ∩ (Q ∩ Q')) := by
  have hab (j) := (τ.a_lt j).trans (τ.lt_b j)
  cases s
  · obtain ⟨x, hx, h⟩ := exists_side hR hR' hRR hfin τ.d (fun x ↦ Ioc τ.d x)
      (fun x ↦ ordConnected_Ioc.isPreconnected) (fun x h ↦ lt_irrefl _ h.1) τ.tendsto_b
      fun O hO ↦ by
        obtain ⟨x, -, h1, h2⟩ :=
          exists_Icc_mem_subset_of_mem_nhdsGE (mem_nhdsWithin_of_mem_nhds hO)
        refine ⟨x, Ioc_subset_Icc_self.trans h2, ?_⟩
        have h3 : Filter.Tendsto τ.b Filter.atTop (𝓝[≥] τ.d) := tendsto_nhdsWithin_iff.2
          ⟨τ.tendsto_b, .of_forall fun j ↦ (τ.lt_b j).le⟩
        filter_upwards [h3.eventually_mem h1] with j hj
        exact ⟨τ.lt_b j, hj.2⟩
    obtain ⟨n, hn⟩ := Filter.eventually_atTop.1 hx
    have key {S : Set I} (hS : Ioc τ.d x ⊆ S) (hd : τ.d ∈ S) (j) (hj : j ≥ n) (p : Tee (t j))
        (hp : block _ j p ∈ half t τ false) : lay t τ (block _ j p) ∈ S := by
      have h1 : τ.d ≤ lay t τ (block _ j p) := hp
      rcases h1.eq_or_lt with h1 | h1
      · rwa [← h1]
      · refine hS ⟨h1, ?_⟩
        rw [lay_block]
        exact (mix_mem (hab j).le _).2.trans (hn j hj).2
    refine exists_extension τ hR hR' hRR hfin (isClosed_half τ false) τ.b (fun j p hp hpt ↦ ?_) n
      (h.imp (fun h ↦ ⟨h.2, key h.1 h.2⟩) fun h ↦ ⟨h.2, key h.1 h.2⟩)
    have h1 : τ.d ≤ lay t τ (block _ j p) := hp
    rw [lay_block] at h1 ⊢
    rcases p.property with h2 | h2 | h2
    · rw [h2, mix_zero] at h1
      exact ((τ.a_lt j).not_ge h1).elim
    · rw [h2, mix_one]
    · exact (hpt h2).elim
  · obtain ⟨x, hx, h⟩ := exists_side hR hR' hRR hfin τ.d (fun x ↦ Ico x τ.d)
      (fun x ↦ ordConnected_Ico.isPreconnected) (fun x h ↦ lt_irrefl _ h.2) τ.tendsto_a
      fun O hO ↦ by
        obtain ⟨x, -, h1, h2⟩ :=
          exists_Icc_mem_subset_of_mem_nhdsLE (mem_nhdsWithin_of_mem_nhds hO)
        refine ⟨x, Ico_subset_Icc_self.trans h2, ?_⟩
        have h3 : Filter.Tendsto τ.a Filter.atTop (𝓝[≤] τ.d) := tendsto_nhdsWithin_iff.2
          ⟨τ.tendsto_a, .of_forall fun j ↦ (τ.a_lt j).le⟩
        filter_upwards [h3.eventually_mem h1] with j hj
        exact ⟨hj.1, τ.a_lt j⟩
    obtain ⟨n, hn⟩ := Filter.eventually_atTop.1 hx
    have key {S : Set I} (hS : Ico x τ.d ⊆ S) (hd : τ.d ∈ S) (j) (hj : j ≥ n) (p : Tee (t j))
        (hp : block _ j p ∈ half t τ true) : lay t τ (block _ j p) ∈ S := by
      have h1 : lay t τ (block _ j p) ≤ τ.d := hp
      rcases h1.eq_or_lt with h1 | h1
      · rwa [h1]
      · refine hS ⟨?_, h1⟩
        rw [lay_block]
        exact (hn j hj).1.trans (mix_mem (hab j).le _).1
    refine exists_extension τ hR hR' hRR hfin (isClosed_half τ true) τ.a (fun j p hp hpt ↦ ?_) n
      (h.imp (fun h ↦ ⟨h.2, key h.1 h.2⟩) fun h ↦ ⟨h.2, key h.1 h.2⟩)
    have h1 : lay t τ (block _ j p) ≤ τ.d := hp
    rw [lay_block] at h1 ⊢
    rcases p.property with h2 | h2 | h2
    · rw [h2, mix_zero]
    · rw [h2, mix_one] at h1
      exact ((τ.lt_b j).not_ge h1).elim
    · exact (hpt h2).elim

end TopologyByExample.OpenProblems.Resolved.Grid
