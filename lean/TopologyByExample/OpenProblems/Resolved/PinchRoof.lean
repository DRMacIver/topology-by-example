/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.PinchBlock
import TopologyByExample.OpenProblems.Resolved.AttachCut
import TopologyByExample.OpenProblems.Resolved.GeneralPosition
import TopologyByExample.OpenProblems.Resolved.GridBlock
import Mathlib.Tactic

/-!
# The rims of the lifted neighbourhoods

The rim of a lifted neighbourhood has large inductive dimension at most one, and partitions of the
rim in the product of the pinched interval and the interval can be lifted to it.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology unitInterval Filter

namespace TopologyByExample.OpenProblems.Resolved.Pinch.Thread

open Grid Bridge Attach ClosedUnions

variable {ι : Type} {A : Pinch ι} (d : Thread A) (N : Nb A)
  {S : Type} [TopologicalSpace S] [TopologicalSpace ι] {C : ι → Set S}

omit [TopologicalSpace ι] in
theorem mem_times_iff {j : ℕ} (h1 : ∀ τ, d.fst j τ ∈ N.Q ↔ d.x none ∈ N.Q)
    (h2 : ∀ c τ, d.snd j c τ ∈ N.Q ↔ d.x (some c) ∈ N.Q) {c : ι} {τ : I} :
    τ ∈ d.times N j c ↔ ((τ : ℝ) ≤ 1 / 2 → d.x none ∉ N.Q) ∧
      (1 / 2 ≤ (τ : ℝ) → d.x (some c) ∉ N.Q) ∧ d.t ∉ N.S' := by
  change ((τ : ℝ) ≤ 1 / 2 → d.fst j τ ∉ N.Q) ∧ (1 / 2 ≤ (τ : ℝ) → d.snd j c τ ∉ N.Q) ∧ _ ↔ _
  rw [h1, h2]

omit [TopologicalSpace ι] in
theorem bars_eq_empty {j : ℕ} (h : ∀ c, d.times N j c = ∅) : d.bars N C j = ∅ := by
  refine eq_empty_of_forall_notMem ?_
  rintro _ ⟨w, hw, rfl⟩
  have h1 := hw.1
  rw [h, closure_empty] at h1
  exact h1

variable [CompactSpace S] [T2Space S] [DiscreteTopology ι] [Finite ι]

theorem mem_of_closure {q₀ : S} {K : Set S} (hK : IsClosed K) (h0 : ∀ y,
    base (sgs C) y ∈ d.roof N C q₀ → y ∈ K) {j₀ : ℕ} (h : ∀ j ≥ j₀, ∀ b ∈ d.lift N C j ∪
      d.bars N C j, sg b ∈ K) {y : S} (hy : base (sgs C) y ∈ closure (d.roof N C q₀)) : y ∈ K := by
  have h1 : IsClosed (pieces (sgs C) K fun j ↦ closure (d.lift N C j)) :=
    isClosed_pieces continuous_sgs (fun j ↦ isClosed_closure) fun z hz ↦
      ⟨Kᶜ, Finset.range j₀, hK.isOpen_compl, hz, fun _ h ↦ h, fun j hj b hb hb' ↦
        hb (h j (by simpa using hj) b (d.closure_lift N j hb'))⟩
  refine base_mem_pieces.1 (closure_minimal (pieces_ext (fun z hz ↦ ?_) fun j b hb ↦ ?_) h1 hy)
  · exact base_mem_pieces.2 (h0 z hz)
  · exact block_mem_pieces.2 (subset_closure (block_mem_pieces.1 hb))

/-- The description of the rim. -/
theorem rim_spec (hC : ∀ c, IsClosed (C c)) (hC2 : ∀ c, Cut 2 (C c)) (q₀ : S) :
    ∃ (K : Set S) (j₀ : ℕ), IsClosed K ∧ Cut 2 K ∧
      (∀ y, base (sgs C) y ∈ closure (d.roof N C q₀) → base (sgs C) y ∉ d.roof N C q₀ → y ∈ K) ∧
      ∀ j ≥ j₀, ∀ b ∈ d.bars N C j, sg b ∈ K ∧ d.gl j b = (A.q (d.x none), d.t) := by
  obtain ⟨j₀, hj₀⟩ := d.eventually_side N
  have hempty : Cut 2 (∅ : Set S) :=
    GeneralPosition.cut_le (Nat.zero_le 2) (show Cut 0 (∅ : Set S) from rfl)
  by_cases h : d.t ∈ N.S' ∨ ∀ o, d.x o ∈ N.Q
  · have h1 (j) (hj : j ≥ j₀) (c) : d.times N j c = ∅ := by
      refine eq_empty_of_forall_notMem fun τ hτ ↦ ?_
      obtain ⟨h2, h3, h4⟩ := (d.mem_times_iff N (hj₀ j hj).1 (hj₀ j hj).2).1 hτ
      rcases h with h | h
      · exact h4 h
      · rcases le_total (τ : ℝ) (1 / 2) with h5 | h5
        · exact h2 h5 (h _)
        · exact h3 h5 (h _)
    have h2 (j) (hj : j ≥ j₀) (b) (hb : b ∈ d.bars N C j) : False := by
      rwa [d.bars_eq_empty N (h1 j hj)] at hb
    refine ⟨∅, j₀, isClosed_empty, hempty, fun y hy _ ↦ d.mem_of_closure N isClosed_empty
      (fun z hz ↦ ?_) (j₀ := j₀) (fun j hj b hb ↦ ?_) hy, fun j hj b hb ↦ (h2 j hj b hb).elim⟩
    · obtain ⟨h3, h4, -⟩ := base_mem_pieces.1 hz
      exact (h.elim h4 fun h ↦ h3 none (h none)).elim
    · rcases hb with ⟨w, hw, rfl⟩ | hb
      · exact ((h1 j hj _).le hw).elim
      · exact (h2 j hj b hb).elim
  push Not at h
  obtain ⟨ht, o, ho⟩ := h
  rcases d.trichotomy N with h | h | ⟨c, hc, h⟩
  · refine ⟨{q₀}, j₀, isClosed_singleton,
      GeneralPosition.cut_succ (Grid.cut_one_of_countable
        (countable_singleton q₀) isClosed_singleton), fun y _ hy ↦ ?_,
        fun j hj b hb ↦ ?_⟩
    · by_contra hyq
      exact hy (base_mem_pieces.2 ⟨h, ht, fun h ↦ (hyq h).elim⟩)
    · obtain ⟨w, hw, rfl⟩ := hb
      exact (hw.2 ((d.mem_times_iff N (hj₀ j hj).1 (hj₀ j hj).2).2
        ⟨fun _ ↦ h _, fun _ ↦ h _, ht⟩)).elim
  · exact (ho (h o)).elim
  · have h1 {j} (hj : j ≥ j₀) {c'} {τ} : τ ∈ d.times N j c' ↔ c' = c ∧ 1 / 2 < (τ : ℝ) := by
      rw [d.mem_times_iff N (hj₀ j hj).1 (hj₀ j hj).2]
      constructor
      · rintro ⟨h2, h3, -⟩
        have h4 : 1 / 2 < (τ : ℝ) := by
          by_contra h4
          exact h2 (not_lt.1 h4) (h none (Option.some_ne_none c).symm)
        refine ⟨?_, h4⟩
        by_contra h5
        exact h3 h4.le (h _ fun h6 ↦ h5 (Option.some_injective _ h6))
      · rintro ⟨rfl, h2⟩
        exact ⟨fun h3 ↦ (h2.not_ge h3).elim, fun _ ↦ hc, ht⟩
    have h2 {j} (hj : j ≥ j₀) {w : Pre C} (hw : tau w ∈ closure (d.times N j (arm w)) \
        d.times N j (arm w)) : arm w = c ∧ (tau w : ℝ) = 1 / 2 := by
      obtain ⟨τ, hτ⟩ := closure_nonempty_iff.1 ⟨_, hw.1⟩
      have h3 := ((h1 hj).1 hτ).1
      refine ⟨h3, le_antisymm (not_lt.1 fun h4 ↦ hw.2 ((h1 hj).2 ⟨h3, h4⟩)) ?_⟩
      exact closure_minimal (t := {τ : I | 1 / 2 ≤ (τ : ℝ)}) (fun τ hτ ↦ ((h1 hj).1 hτ).2.le)
        (isClosed_le continuous_const continuous_subtypeVal) hw.1
    have h3 (j) (hj : j ≥ j₀) (b) (hb : b ∈ d.bars N C j) :
        sg b ∈ C c ∧ d.gl j b = (A.q (d.x none), d.t) := by
      obtain ⟨w, hw, rfl⟩ := hb
      obtain ⟨h4, h5⟩ := h2 hj hw
      exact ⟨h4 ▸ rho_mem hC w, Prod.ext (d.path_half j _ h5) rfl⟩
    refine ⟨C c, j₀, hC c, hC2 c, fun y hy _ ↦ d.mem_of_closure N (hC c) (fun z hz ↦ ?_)
      (j₀ := j₀) (fun j hj b hb ↦ ?_) hy, h3⟩
    · exact ((base_mem_pieces.1 hz).1 none (h none (Option.some_ne_none c).symm)).elim
    · rcases hb with ⟨w, hw, rfl⟩ | hb
      · exact ((h1 hj).1 hw).1 ▸ rho_mem hC w
      · exact (h3 j hj b hb).1

theorem block_mem_closure {q₀ : S} {j : ℕ} {b : Br C}
    (h : block (sgs C) j b ∈ closure (d.roof N C q₀)) : b ∈ d.lift N C j ∪ d.bars N C j := by
  refine d.closure_lift N j ?_
  have h1 := (isOpenEmbedding_block (g := sgs C) continuous_sgs j).isOpenMap
    |>.preimage_closure_eq_closure_preimage (continuous_block continuous_sgs j) (d.roof N C q₀)
  have h2 : block (sgs C) j ⁻¹' d.roof N C q₀ = d.lift N C j := by
    ext
    exact block_mem_pieces
  rw [← h2, ← h1]
  exact h

theorem block_mem_rim {q₀ : S} {j : ℕ} {b : Br C}
    (h : block (sgs C) j b ∈ closure (d.roof N C q₀) \ d.roof N C q₀) : b ∈ d.bars N C j :=
  (d.block_mem_closure N h.1).resolve_left fun h1 ↦ h.2 (block_mem_pieces.2 h1)

/-- The rim meets the seam in at most one point. -/
theorem rim_inter_seam (q₀ : S) :
    (seam C q₀ ∩ (closure (d.roof N C q₀) \ d.roof N C q₀)).Subsingleton := by
  have h : ∀ x ∈ seam C q₀ ∩ (closure (d.roof N C q₀) \ d.roof N C q₀), x = base (sgs C) q₀ := by
    rintro x ⟨hx, hx'⟩
    rcases Attach.cases _ x with ⟨y, rfl⟩ | ⟨j, b, rfl⟩
    · exact congrArg _ (base_mem_pieces.1 hx)
    · obtain ⟨w, hw, rfl⟩ := d.block_mem_rim N hx'
      rcases (block_mem_pieces.1 hx).1 with h1 | h1
      · have h2 : tau w = 0 := h1
        rw [mem_ofPred_eq, h2] at hw
        exact (d.zero_notMem N j _ hw).elim
      · have h2 : tau w = 1 := h1
        rw [mem_ofPred_eq, h2] at hw
        exact (d.one_notMem N j _ hw).elim
  exact fun x hx y hy ↦ (h x hx).trans (h y hy).symm

theorem rim_mapsTo (q₀ : S) : closure (d.roof N C q₀) \ d.roof N C q₀ ⊆ d.g ⁻¹' N.rim :=
  fun _ hx ↦ ⟨closure_minimal (d.roof_subset_up N q₀) (N.isClosed_up.preimage d.continuous_g) hx.1,
    fun h ↦ hx.2 (d.low_subset_roof N q₀ h)⟩

theorem cut_rim (hC : ∀ c, IsClosed (C c)) (hC2 : ∀ c, Cut 2 (C c)) (q₀ : S) :
    Cut 2 (closure (d.roof N C q₀) \ d.roof N C q₀) := by
  obtain ⟨K, j₀, hK, hK2, h1, h2⟩ := d.rim_spec N hC hC2 q₀
  let Y := pieces (sgs C) K (d.bars N C)
  have hY : IsClosed Y := isClosed_pieces continuous_sgs (fun j ↦ (d.bars_spec N j).1) fun z hz ↦
    ⟨Kᶜ, Finset.range j₀, hK.isOpen_compl, hz, fun _ h ↦ h, fun j hj b hb hb' ↦
      hb (h2 j (by simpa using hj) b hb').1⟩
  have hYb : base (sgs C) ⁻¹' Y = K := by
    ext y
    exact base_mem_pieces
  have hYj (j) : block (sgs C) j ⁻¹' Y = d.bars N C j := by
    ext t
    exact block_mem_pieces
  have h3 : ∀ j ∉ Finset.range j₀, d.bars N C j ⊆ sgs C j ⁻¹' K := fun j hj b hb ↦
    (h2 j (by simpa using hj) b hb).1
  refine (Glued.cut_two_attached continuous_sgs hY (by rwa [hYb]) (fun j ↦ ?_) (Finset.range j₀)
    (fun j hj ↦ by rw [hYj, hYb]; exact h3 j hj) fun j hj ↦ ?_).mono
      (pieces_ext (fun y hy ↦ base_mem_pieces.2 (h1 y hy.1 hy.2)) fun j b hb ↦
        block_mem_pieces.2 (d.block_mem_rim N hb))
  · rw [hYj]
    exact GeneralPosition.cut_succ (d.bars_spec N j).2
  · rw [hYj, hYb]
    exact .of_cut_one (continuous_sgs j) (d.bars_spec N j).2 (h3 j hj)

theorem lifts_rim (hC : ∀ c, IsClosed (C c)) (hC2 : ∀ c, Cut 2 (C c)) (q₀ : S) :
    Lifts d.g N.rim (closure (d.roof N C q₀) \ d.roof N C q₀) := by
  classical
  obtain ⟨K, j₀, hK, hK2, h1, h2⟩ := d.rim_spec N hC hC2 q₀
  intro R R' hR hR' hRR _
  set H := closure (d.roof N C q₀) \ d.roof N C q₀ with hH
  have hHc : IsClosed H := isClosed_closure.sdiff (d.isOpen_roof N q₀)
  let p := (A.q (d.x none), d.t)
  let Ha := pieces (sgs C) K fun j ↦ if j < j₀ then ∅ else d.bars N C j
  let Hb : Set (Bk C) := ⋃ j ∈ Finset.range j₀, block (sgs C) j '' d.bars N C j
  have hHa : IsClosed Ha := isClosed_pieces continuous_sgs (fun j ↦ by
    split_ifs
    · exact isClosed_empty
    · exact (d.bars_spec N j).1) fun z hz ↦
    ⟨Kᶜ, Finset.range j₀, hK.isOpen_compl, hz, fun _ h ↦ h, fun j hj b hb hb' ↦ by
      have hj' : ¬j < j₀ := by simpa using hj
      rw [ite_eq_right hj'] at hb'
      exact hb (h2 j (not_lt.1 hj') b hb').1⟩
  have hbl (j) : IsClosed (block (sgs C) j '' d.bars N C j) :=
    (isClosedEmbedding_block continuous_sgs j).isClosedMap _ (d.bars_spec N j).1
  have hHb : IsClosed Hb := isClosed_biUnion_finset fun j _ ↦ hbl j
  have hHb1 : Cut 1 Hb := Splits.cut_one_biUnion_finset _ (fun j _ ↦ hbl j) fun j _ ↦
    Splits.cut_image (isClosedEmbedding_block continuous_sgs j) (d.bars_spec N j).2
  have hHab : H ⊆ Ha ∪ Hb := pieces_ext (fun y hy ↦ .inl (base_mem_pieces.2 (h1 y hy.1 hy.2)))
    fun j b hb ↦ by
      have h3 := d.block_mem_rim N hb
      by_cases hj : j < j₀
      · exact .inr (mem_iUnion₂.2 ⟨j, Finset.mem_range.2 hj, b, h3, rfl⟩)
      · exact .inl (block_mem_pieces.2 (by rwa [ite_eq_right hj]))
  have hga : ∀ x ∈ Ha, d.g x = p := by
    intro x hx
    rcases Attach.cases _ x with ⟨y, rfl⟩ | ⟨j, b, rfl⟩
    · rfl
    · have h3 := block_mem_pieces.1 hx
      by_cases hj : j < j₀
      · rw [ite_eq_left hj] at h3
        exact h3.elim
      · rw [ite_eq_right hj] at h3
        exact (h2 j (not_lt.1 hj) b h3).2
  have hgR (x) (hx : x ∈ H) : d.g x ∈ R ∪ R' := hRR (d.rim_mapsTo N q₀ hx)
  have hg := d.continuous_g (C := C)
  by_cases hpR : p ∈ R
  · refine ⟨d.g ⁻¹' R, d.g ⁻¹' R' ∩ Hb, hR.preimage hg, (hR'.preimage hg).inter hHb, subset_rfl,
      inter_subset_left, fun x hx ↦ ?_, hHb1.mono fun x hx ↦ hx.2.2.2⟩
    rcases hHab hx with h3 | h3
    · exact .inl (show d.g x ∈ R from hga x h3 ▸ hpR)
    · exact (hgR x hx).imp id fun h4 ↦ ⟨h4, h3⟩
  · refine ⟨d.g ⁻¹' R ∩ Hb, d.g ⁻¹' R', (hR.preimage hg).inter hHb, hR'.preimage hg,
      inter_subset_left, subset_rfl, fun x hx ↦ ?_, hHb1.mono fun x hx ↦ hx.2.1.2⟩
    rcases hHab hx with h3 | h3
    · exact .inr ((hgR x hx).resolve_left fun h4 ↦ hpR (hga x h3 ▸ h4))
    · exact (hgR x hx).imp (fun h4 ↦ ⟨h4, h3⟩) id

end TopologyByExample.OpenProblems.Resolved.Pinch.Thread
