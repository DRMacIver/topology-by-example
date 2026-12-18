/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.Theorems.Consolidated.Sweep30Part03
import Mathlib.Tactic.TypeStar

/-!
# Consolidated module `TopologyByExample.Theorems.Consolidated.Sweep30Part05`

Consolidated from 1 open-problem solution module(s).

This file was consolidated by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: Sweep30F2Witnesses.lean
section _Consolidated_001

/-!
# Shared witness spaces for SWEEP30 F2

Five shared Polish-space constructions used across multiple open rows in SWEEP30 F2:

* `LexIntReal` (`ℤ ⊕ ℝ` with the lexicographic sum order `Sum.Lex ℤ ℝ`): linearly orderable,
  locally compact, locally connected, countable dense homogeneous, not homogeneous, not totally
  disconnected.
* `RealSumCantor` (`ℝ ⊕ (ℕ → Bool)`): embeddable in `ℝ`, no isolated points, not linearly
  orderable, countable dense homogeneous, locally compact, `σ`-compact, not compact, not locally
  connected, not totally disconnected, not totally path-disconnected.
* `Triod` (the T-shaped closed subspace of `ℝ × ℝ`): compact, contractible, locally connected,
  covering dimension at most one, countable dispersion set, not rigid, not embeddable in `ℝ`,
  not linearly orderable.
* `BouquetOfCubes` (shrinking union of finite-dimensional cubes `[0, 1]^(n + 1)` inside the
  Hilbert cube): compact, connected, locally connected, countable-dimensional, weakly
  infinite-dimensional, not finite-dimensional.
* `RigidRP2` (`RigidAttachment RealProjectivePlane rp2DenseSeq`): compact, connected,
  fixed-point property, rigid, not contractible, not totally path-disconnected.

All arguments are short and standard; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function unitInterval
open scoped LinearAlgebra.Projectivization

namespace TopologyByExample.OpenProblems.Solutions.Sweep30F2Witnesses

open TopologyByExample TopologyByExample.PolishSpaces
open TopologyByExample.OpenProblems.Solutions.Sweep30F2Toolkit

/-! ### 1. `ℤ ⊕ ℝ` with the lexicographic sum order (`5469`, `5490`) -/

/-- The lexicographic linear order on `ℤ ⊕ ℝ` (all integers strictly below all reals). -/
@[instance_reducible]
def lexIntRealOrder : LinearOrder (ℤ ⊕ ℝ) :=
  LinearOrder.lift' toLex toLex.injective

/-- The lexicographic linear order on `ℤ ⊕ ℝ` induces the disjoint-sum topology. -/
theorem lexIntReal_orderTopology :
    @OrderTopology (ℤ ⊕ ℝ) _ lexIntRealOrder.toPreorder := by
  let _ : LinearOrder (ℤ ⊕ ℝ) := lexIntRealOrder
  let IoiL (a : ℤ ⊕ ℝ) : Set (ℤ ⊕ ℝ) := @Ioi (ℤ ⊕ ℝ) lexIntRealOrder.toPreorder a
  let IioL (a : ℤ ⊕ ℝ) : Set (ℤ ⊕ ℝ) := @Iio (ℤ ⊕ ℝ) lexIntRealOrder.toPreorder a
  refine @OrderTopology.mk (ℤ ⊕ ℝ) instTopologicalSpaceSum lexIntRealOrder.toPreorder
    (TopologicalSpace.ext_iff.2 fun U ↦ ?_)
  constructor
  · intro hUo
    let τ : TopologicalSpace (ℤ ⊕ ℝ) :=
      TopologicalSpace.generateFrom {t : Set (ℤ ⊕ ℝ) | ∃ a, t = IoiL a ∨ t = IioL a}
    rw [isOpen_sum_iff] at hUo
    change @IsOpen (ℤ ⊕ ℝ) τ U
    rw [@isOpen_iff_forall_mem_open _ τ]
    rintro (n | r) hmem
    · have hIoo : @IsOpen (ℤ ⊕ ℝ) τ (IoiL (Sum.inl (n - 1)) ∩ IioL (Sum.inl (n + 1))) :=
        @IsOpen.inter _ τ _ _
          (TopologicalSpace.isOpen_generateFrom_of_mem ⟨_, Or.inl rfl⟩)
          (TopologicalSpace.isOpen_generateFrom_of_mem ⟨_, Or.inr rfl⟩)
      refine ⟨IoiL (Sum.inl (n - 1)) ∩ IioL (Sum.inl (n + 1)), ?_, hIoo, ?_⟩
      · rintro (m | s) ⟨h1, h2⟩
        · have hm1 : n - 1 < m := Sum.Lex.inl_lt_inl_iff.1 h1
          have hm2 : m < n + 1 := Sum.Lex.inl_lt_inl_iff.1 h2
          have hmn : m = n := by omega
          simpa only [hmn] using hmem
        · exfalso
          exact not_lt_of_ge (show (toLex (Sum.inl (n + 1) : ℤ ⊕ ℝ)) ≤ toLex (Sum.inr s) from
            Sum.Lex.sep _ _) h2
      · exact ⟨Sum.Lex.inl_lt_inl_iff.2 (by omega), Sum.Lex.inl_lt_inl_iff.2 (by omega)⟩
    · obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.1 hUo.2 r hmem
      have hIoo : @IsOpen (ℤ ⊕ ℝ) τ (IoiL (Sum.inr (r - ε)) ∩ IioL (Sum.inr (r + ε))) :=
        @IsOpen.inter _ τ _ _
          (TopologicalSpace.isOpen_generateFrom_of_mem ⟨_, Or.inl rfl⟩)
          (TopologicalSpace.isOpen_generateFrom_of_mem ⟨_, Or.inr rfl⟩)
      refine ⟨IoiL (Sum.inr (r - ε)) ∩ IioL (Sum.inr (r + ε)), ?_, hIoo, ?_⟩
      · rintro (m | s) ⟨h1, h2⟩
        · exfalso
          exact not_lt_of_ge (show (toLex (Sum.inl m : ℤ ⊕ ℝ)) ≤ toLex (Sum.inr (r - ε)) from
            Sum.Lex.sep _ _) h1
        · have hs1 : r - ε < s := Sum.Lex.inr_lt_inr_iff.1 h1
          have hs2 : s < r + ε := Sum.Lex.inr_lt_inr_iff.1 h2
          exact hball (by
            rw [Metric.mem_ball, Real.dist_eq, abs_lt]
            exact ⟨by linarith, by linarith⟩)
      · exact ⟨Sum.Lex.inr_lt_inr_iff.2 (by linarith), Sum.Lex.inr_lt_inr_iff.2 (by linarith)⟩
  · intro hUo
    have hgen : ∀ s ∈ {t : Set (ℤ ⊕ ℝ) | ∃ a, t = IoiL a ∨ t = IioL a}, IsOpen s := by
      rintro s ⟨a | a, rfl | rfl⟩
      · rw [isOpen_sum_iff]
        exact ⟨isOpen_discrete _, by
          have : Sum.inr ⁻¹' IoiL (Sum.inl a) = univ := by
            ext r; simp only [mem_preimage, mem_univ, iff_true]
            exact Sum.Lex.sep a r
          rw [this]; exact isOpen_univ⟩
      · rw [isOpen_sum_iff]
        exact ⟨isOpen_discrete _, by
          have : Sum.inr ⁻¹' IioL (Sum.inl a) = ∅ := by
            ext r; simp only [mem_preimage, mem_empty_iff_false, iff_false]
            exact fun h ↦ not_lt_of_ge
              (show (toLex (Sum.inl a : ℤ ⊕ ℝ)) ≤ toLex (Sum.inr r) from Sum.Lex.sep a r) h
          rw [this]; exact isOpen_empty⟩
      · rw [isOpen_sum_iff]
        exact ⟨isOpen_discrete _, by
          have : Sum.inr ⁻¹' IoiL (Sum.inr a) = Ioi a := by
            ext r; exact Sum.Lex.inr_lt_inr_iff
          rw [this]; exact isOpen_Ioi⟩
      · rw [isOpen_sum_iff]
        exact ⟨isOpen_discrete _, by
          have : Sum.inr ⁻¹' IioL (Sum.inr a) = Iio a := by
            ext r; exact Sum.Lex.inr_lt_inr_iff
          rw [this]; exact isOpen_Iio⟩
    exact GenerateOpen.recOn hUo hgen isOpen_univ (fun _ _ _ _ hs ht ↦ hs.inter ht)
      (fun _ _ hS ↦ isOpen_sUnion hS)

/-- `ℤ ⊕ ℝ` is linearly orderable. -/
theorem lexIntReal_linearlyOrderable :
    ∃ o : LinearOrder (ℤ ⊕ ℝ), @OrderTopology (ℤ ⊕ ℝ) _ o.toPreorder :=
  ⟨lexIntRealOrder, lexIntReal_orderTopology⟩

/-- `ℝ` has no isolated point. -/
theorem real_not_hasIsolatedPoint : ¬HasIsolatedPoint ℝ := by
  rintro ⟨x, hx⟩
  obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.1 hx x rfl
  have hmem : x + ε / 2 ∈ Metric.ball x ε := by
    rw [Metric.mem_ball, Real.dist_eq, add_sub_cancel_left, abs_of_pos (half_pos hε)]
    linarith
  have := hball hmem
  simp only [mem_singleton_iff, add_eq_left, div_eq_zero_iff, OfNat.ofNat_ne_zero, or_false] at this
  linarith

/-- Every discrete space is countable dense homogeneous. -/
theorem discrete_cdh {D : Type*} [TopologicalSpace D] [DiscreteTopology D] :
    CountableDenseHomogeneousSpace D := by
  refine ⟨fun D₁ D₂ _ hD₁d _ hD₂d ↦ ⟨Homeomorph.refl D, ?_⟩⟩
  have h1 : D₁ = univ := by
    ext x; simp only [mem_univ, iff_true]
    obtain ⟨y, hy1, hy2⟩ := hD₁d.inter_open_nonempty {x} (isOpen_discrete _) ⟨x, rfl⟩
    exact (mem_singleton_iff.1 hy1) ▸ hy2
  have h2 : D₂ = univ := by
    ext x; simp only [mem_univ, iff_true]
    obtain ⟨y, hy1, hy2⟩ := hD₂d.inter_open_nonempty {x} (isOpen_discrete _) ⟨x, rfl⟩
    exact (mem_singleton_iff.1 hy1) ▸ hy2
  simp only [Homeomorph.refl_apply, id_eq, image_id', h1, h2]

/-- `ℤ ⊕ ℝ` is countable dense homogeneous. -/
theorem lexIntReal_cdh : CountableDenseHomogeneousSpace (ℤ ⊕ ℝ) := by
  have _ : CountableDenseHomogeneousSpace ℤ := discrete_cdh
  have _ : CountableDenseHomogeneousSpace ℝ := realLine_countableDenseHomogeneous
  exact (sum_cdh_iff_of_discrete_noIsolatedPoint real_not_hasIsolatedPoint).2
    ⟨inferInstance, inferInstance⟩

/-- `ℤ ⊕ ℝ` is not homogeneous. -/
theorem lexIntReal_not_homogeneous : ¬HomogeneousSpace (ℤ ⊕ ℝ) :=
  sum_not_homogeneous_of_discrete_noIsolatedPoint real_not_hasIsolatedPoint

/-! ### 2. `ℝ ⊕ (ℕ → Bool)` (`5470`, `5477`, `5503`) -/

/-- `ℝ` is not totally disconnected. -/
theorem real_not_totallyDisconnected : ¬TotallyDisconnectedSpace ℝ := fun _ ↦
  zero_ne_one ((subsingleton_of_preconnected_totallyDisconnected (α := ℝ)).elim 0 1)

/-- `ℝ` is not totally path-disconnected. -/
theorem real_not_totallyPathDisconnected : ¬TotallyPathDisconnectedSpace ℝ := fun h ↦
  zero_ne_one (h.eq_of_joined (0 : ℝ) 1 (JoinedIn.joined (JoinedIn.of_segment_subset
    (subset_univ _))))

/-- The Cantor set has no isolated point. Duplicates a lemma from pull request #358
(same contributor). -/
theorem cantor_not_hasIsolatedPoint : ¬HasIsolatedPoint (ℕ → Bool) := piNat_not_hasIsolatedPoint

/-- The Cantor set is not locally connected. Duplicates a lemma from pull request #358
(same contributor). -/
theorem cantor_not_locallyConnected : ¬LocallyConnectedSpace (ℕ → Bool) := fun _ ↦ by
  have _ : DiscreteTopology (ℕ → Bool) := discreteTopology_of_locallyConnectedSpace
  exact cantor_not_hasIsolatedPoint ⟨⟨fun _ ↦ true, isOpen_discrete _⟩⟩

/-- Removing the minimum of a preconnected subset of a linearly ordered topological space leaves a
preconnected subset. -/
private theorem isPreconnected_sdiff_min {α : Type*} [TopologicalSpace α] [LinearOrder α]
    [OrderTopology α] {R : Set α} (hR : IsPreconnected R) {a : α}
    (hmin : ∀ z ∈ R, a ≤ z) : IsPreconnected (R \ {a}) := by
  intro U V hUo hVo hcov ⟨x, ⟨hxR, hxa⟩, hxU⟩ ⟨y, ⟨hyR, hya⟩, hyV⟩
  have hax : a < x := lt_of_le_of_ne (hmin x hxR) (Ne.symm hxa)
  have hay : a < y := lt_of_le_of_ne (hmin y hyR) (Ne.symm hya)
  by_cases hxy : x = y
  · exact ⟨x, ⟨hxR, hxa⟩, hxU, hxy ▸ hyV⟩
  rcases lt_or_gt_of_ne hxy with hlt | hgt
  · by_cases hxV : x ∈ V
    · exact ⟨x, ⟨hxR, hxa⟩, hxU, hxV⟩
    by_cases hyU : y ∈ U
    · exact ⟨y, ⟨hyR, hya⟩, hyU, hyV⟩
    let A : Set α := (U ∩ Iio y) ∪ Iio x
    let B : Set α := (V ∩ Ioi x) ∪ Ioi y
    have hAo : IsOpen A := (hUo.inter isOpen_Iio).union isOpen_Iio
    have hBo : IsOpen B := (hVo.inter isOpen_Ioi).union isOpen_Ioi
    have hRcov : R ⊆ A ∪ B := by
      intro z hzR
      rcases lt_trichotomy z x with hzx | rfl | hxz
      · exact Or.inl (Or.inr hzx)
      · exact Or.inl (Or.inl ⟨hxU, hlt⟩)
      · rcases lt_trichotomy z y with hzy | rfl | hyz
        · rcases hcov ⟨hzR, ne_of_gt (hax.trans hxz)⟩ with hzU | hzV
          · exact Or.inl (Or.inl ⟨hzU, hzy⟩)
          · exact Or.inr (Or.inl ⟨hzV, hxz⟩)
        · exact Or.inr (Or.inl ⟨hyV, hlt⟩)
        · exact Or.inr (Or.inr hyz)
    obtain ⟨z, hzR, hzA, hzB⟩ := hR A B hAo hBo hRcov ⟨x, hxR, Or.inl ⟨hxU, hlt⟩⟩
      ⟨y, hyR, Or.inl ⟨hyV, hlt⟩⟩
    have hzy : z < y := hzA.elim (fun h ↦ h.2) (fun h ↦ h.trans hlt)
    have hxz : x < z := hzB.elim (fun h ↦ h.2) (fun h ↦ hlt.trans h)
    have hzU : z ∈ U := hzA.elim (fun h ↦ h.1) (fun h ↦ (lt_asymm hxz h).elim)
    have hzV : z ∈ V := hzB.elim (fun h ↦ h.1) (fun h ↦ (lt_asymm hzy h).elim)
    exact ⟨z, ⟨hzR, ne_of_gt (hax.trans hxz)⟩, hzU, hzV⟩
  · by_cases hxV : x ∈ V
    · exact ⟨x, ⟨hxR, hxa⟩, hxU, hxV⟩
    by_cases hyU : y ∈ U
    · exact ⟨y, ⟨hyR, hya⟩, hyU, hyV⟩
    let A : Set α := (V ∩ Iio x) ∪ Iio y
    let B : Set α := (U ∩ Ioi y) ∪ Ioi x
    have hAo : IsOpen A := (hVo.inter isOpen_Iio).union isOpen_Iio
    have hBo : IsOpen B := (hUo.inter isOpen_Ioi).union isOpen_Ioi
    have hRcov : R ⊆ A ∪ B := by
      intro z hzR
      rcases lt_trichotomy z y with hzy | rfl | hyz
      · exact Or.inl (Or.inr hzy)
      · exact Or.inl (Or.inl ⟨hyV, hgt⟩)
      · rcases lt_trichotomy z x with hzx | rfl | hxz
        · rcases hcov ⟨hzR, ne_of_gt (hay.trans hyz)⟩ with hzU | hzV
          · exact Or.inr (Or.inl ⟨hzU, hyz⟩)
          · exact Or.inl (Or.inl ⟨hzV, hzx⟩)
        · exact Or.inr (Or.inl ⟨hxU, hgt⟩)
        · exact Or.inr (Or.inr hxz)
    obtain ⟨z, hzR, hzA, hzB⟩ := hR A B hAo hBo hRcov ⟨y, hyR, Or.inl ⟨hyV, hgt⟩⟩
      ⟨x, hxR, Or.inl ⟨hxU, hgt⟩⟩
    have hzx : z < x := hzA.elim (fun h ↦ h.2) (fun h ↦ h.trans hgt)
    have hyz : y < z := hzB.elim (fun h ↦ h.2) (fun h ↦ hgt.trans h)
    have hzV : z ∈ V := hzA.elim (fun h ↦ h.1) (fun h ↦ (lt_asymm hyz h).elim)
    have hzU : z ∈ U := hzB.elim (fun h ↦ h.1) (fun h ↦ (lt_asymm hzx h).elim)
    exact ⟨z, ⟨hzR, ne_of_gt (hay.trans hyz)⟩, hzU, hzV⟩

/-- Removing the maximum of a preconnected subset of a linearly ordered topological space leaves a
preconnected subset. -/
private theorem isPreconnected_sdiff_max {α : Type*} [TopologicalSpace α] [LinearOrder α]
    [OrderTopology α] {R : Set α} (hR : IsPreconnected R) {a : α}
    (hmax : ∀ z ∈ R, z ≤ a) : IsPreconnected (R \ {a}) := by
  exact isPreconnected_sdiff_min (α := αᵒᵈ) hR hmax

/-- Helper on a fresh linearly ordered type homeomorphic to `ℝ ⊕ (ℕ → Bool)`. -/
private theorem not_homeo_real_sum_cantor_of_orderTopology {α : Type*} [TopologicalSpace α]
    [LinearOrder α] [OrderTopology α] (e : α ≃ₜ ℝ ⊕ (ℕ → Bool)) : False := by
  let R : Set α := e.symm '' range Sum.inl
  let C : Set α := e.symm '' range Sum.inr
  have hRC_disj : ∀ z, z ∈ R → z ∈ C → False := by
    rintro z ⟨_, ⟨r, rfl⟩, h1⟩ ⟨_, ⟨c, rfl⟩, h2⟩
    exact Sum.inl_ne_inr (e.symm.injective (h1.trans h2.symm))
  have hRC_cov : ∀ z : α, z ∈ R ∨ z ∈ C := fun z ↦ by
    cases hz : e z with
    | inl r => exact Or.inl ⟨Sum.inl r, ⟨r, rfl⟩, by rw [← hz, e.symm_apply_apply]⟩
    | inr c => exact Or.inr ⟨Sum.inr c, ⟨c, rfl⟩, by rw [← hz, e.symm_apply_apply]⟩
  have hRconn : IsPreconnected R :=
    (isPreconnected_range continuous_inl).image e.symm e.symm.continuous.continuousOn
  have hRord : R.OrdConnected := hRconn.ordConnected
  have hRnoMin : ∀ x ∈ R, ∃ y ∈ R, y < x := by
    rintro x ⟨_, ⟨r, rfl⟩, rfl⟩
    by_contra h; push Not at h
    have hconn' : IsPreconnected (R \ {e.symm (Sum.inl r)}) :=
      isPreconnected_sdiff_min hRconn fun z hz ↦ h z hz
    have hpre : IsPreconnected ({r}ᶜ : Set ℝ) := by
      have himg : (e.symm ∘ Sum.inl) '' ({r}ᶜ : Set ℝ) = R \ {e.symm (Sum.inl r)} := by
        ext z
        simp only [mem_image, mem_compl_iff, mem_singleton_iff, Set.mem_sdiff, R, comp_apply]
        constructor
        · rintro ⟨s, hsr, rfl⟩
          exact ⟨⟨Sum.inl s, ⟨s, rfl⟩, rfl⟩,
            fun hEq ↦ hsr (Sum.inl_injective (e.symm.injective hEq))⟩
        · rintro ⟨⟨_, ⟨s, rfl⟩, rfl⟩, hne⟩
          exact ⟨s, fun hsr ↦ hne (congrArg (e.symm ∘ Sum.inl) hsr), rfl⟩
      exact ((e.symm.isEmbedding.comp IsEmbedding.inl).isInducing.isPreconnected_image).1
        (himg.symm ▸ hconn')
    obtain ⟨s, _, hs1, hs2⟩ := hpre (Iio r) (Ioi r) isOpen_Iio isOpen_Ioi
      (fun s hs ↦ lt_or_gt_of_ne hs)
      ⟨r - 1, by simp [mem_Iio]⟩
      ⟨r + 1, by simp [mem_Ioi]⟩
    exact lt_asymm hs1 hs2
  have hRnoMax : ∀ x ∈ R, ∃ y ∈ R, x < y := by
    rintro x ⟨_, ⟨r, rfl⟩, rfl⟩
    by_contra h; push Not at h
    have hconn' : IsPreconnected (R \ {e.symm (Sum.inl r)}) :=
      isPreconnected_sdiff_max hRconn fun z hz ↦ h z hz
    have hpre : IsPreconnected ({r}ᶜ : Set ℝ) := by
      have himg : (e.symm ∘ Sum.inl) '' ({r}ᶜ : Set ℝ) = R \ {e.symm (Sum.inl r)} := by
        ext z
        simp only [mem_image, mem_compl_iff, mem_singleton_iff, Set.mem_sdiff, R, comp_apply]
        constructor
        · rintro ⟨s, hsr, rfl⟩
          exact ⟨⟨Sum.inl s, ⟨s, rfl⟩, rfl⟩,
            fun hEq ↦ hsr (Sum.inl_injective (e.symm.injective hEq))⟩
        · rintro ⟨⟨_, ⟨s, rfl⟩, rfl⟩, hne⟩
          exact ⟨s, fun hsr ↦ hne (congrArg (e.symm ∘ Sum.inl) hsr), rfl⟩
      exact ((e.symm.isEmbedding.comp IsEmbedding.inl).isInducing.isPreconnected_image).1
        (himg.symm ▸ hconn')
    obtain ⟨s, _, hs1, hs2⟩ := hpre (Iio r) (Ioi r) isOpen_Iio isOpen_Ioi
      (fun s hs ↦ lt_or_gt_of_ne hs)
      ⟨r - 1, by simp [mem_Iio]⟩
      ⟨r + 1, by simp [mem_Ioi]⟩
    exact lt_asymm hs1 hs2
  let r₀ : α := e.symm (Sum.inl 0)
  have hr₀R : r₀ ∈ R := ⟨Sum.inl 0, ⟨0, rfl⟩, rfl⟩
  let CL : Set α := C ∩ Iio r₀
  let CR : Set α := C ∩ Ioi r₀
  have hCL_le : ∀ c ∈ CL, ∀ r ∈ R, c < r := by
    rintro c ⟨hcC, hcr₀⟩ r hrR
    by_contra hle; push Not at hle
    exact hRC_disj c (hRord.out hrR hr₀R ⟨hle, hcr₀.le⟩) hcC
  have hCR_ge : ∀ c ∈ CR, ∀ r ∈ R, r < c := by
    rintro c ⟨hcC, hcr₀⟩ r hrR
    by_contra hle; push Not at hle
    exact hRC_disj c (hRord.out hr₀R hrR ⟨hcr₀.le, hle⟩) hcC
  have hCcmp : IsCompact C := (isCompact_range continuous_inr).image e.symm.continuous
  have hCopen : IsOpen C := e.symm.isOpenMap _ isOpen_range_inr
  have hCL_eq : CL = C ∩ Iic r₀ := by
    ext z; simp only [CL, mem_inter_iff, mem_Iio, mem_Iic]
    refine ⟨fun ⟨hzC, hlt⟩ ↦ ⟨hzC, hlt.le⟩, fun ⟨hzC, hle⟩ ↦ ⟨hzC, lt_of_le_of_ne hle ?_⟩⟩
    rintro rfl; exact hRC_disj r₀ hr₀R hzC
  have hCR_eq : CR = C ∩ Ici r₀ := by
    ext z; simp only [CR, mem_inter_iff, mem_Ioi, mem_Ici]
    refine ⟨fun ⟨hzC, hlt⟩ ↦ ⟨hzC, hlt.le⟩, fun ⟨hzC, hle⟩ ↦ ⟨hzC, lt_of_le_of_ne hle ?_⟩⟩
    rintro rfl; exact hRC_disj r₀ hr₀R hzC
  have hCL_cmp : IsCompact CL := hCL_eq ▸ hCcmp.inter_right isClosed_Iic
  have hCR_cmp : IsCompact CR := hCR_eq ▸ hCcmp.inter_right isClosed_Ici
  let c₀ : α := e.symm (Sum.inr (fun _ ↦ false))
  have hc₀C : c₀ ∈ C := ⟨Sum.inr (fun _ ↦ false), ⟨_, rfl⟩, rfl⟩
  have hc₀_ne : c₀ ≠ r₀ := fun h ↦ hRC_disj c₀ (h ▸ hr₀R) hc₀C
  rcases lt_or_gt_of_ne hc₀_ne with hlt | hgt
  · obtain ⟨m, hmCL, hmMax⟩ := hCL_cmp.exists_isMaxOn ⟨c₀, hc₀C, hlt⟩ continuousOn_id
    obtain ⟨b, hmb, hsub⟩ := exists_Ico_subset_of_mem_nhds (hCopen.mem_nhds hmCL.1) ⟨r₀, hmCL.2⟩
    rcases hRC_cov b with hbR | hbC
    · obtain ⟨r', hr'R, hr'lt⟩ := hRnoMin b hbR
      exact hRC_disj r' hr'R (hsub ⟨(hCL_le m hmCL r' hr'R).le, hr'lt⟩)
    · have hbCR : b ∈ CR := by
        refine ⟨hbC, ?_⟩
        by_contra hle
        exact not_lt_of_ge (hmMax (hCL_eq ▸ ⟨hbC, le_of_not_gt hle⟩)) hmb
      exact hRC_disj r₀ hr₀R (hsub ⟨(hCL_le m hmCL r₀ hr₀R).le, hCR_ge b hbCR r₀ hr₀R⟩)
  · obtain ⟨m, hmCR, hmMin⟩ := hCR_cmp.exists_isMinOn ⟨c₀, hc₀C, hgt⟩ continuousOn_id
    obtain ⟨a, ham, hsub⟩ := exists_Ioc_subset_of_mem_nhds (hCopen.mem_nhds hmCR.1) ⟨r₀, hmCR.2⟩
    rcases hRC_cov a with haR | haC
    · obtain ⟨r', hr'R, hr'gt⟩ := hRnoMax a haR
      exact hRC_disj r' hr'R (hsub ⟨hr'gt, (hCR_ge m hmCR r' hr'R).le⟩)
    · have haCL : a ∈ CL := by
        refine ⟨haC, ?_⟩
        by_contra hle
        exact not_lt_of_ge (hmMin (hCR_eq ▸ ⟨haC, le_of_not_gt hle⟩)) ham
      exact hRC_disj r₀ hr₀R (hsub ⟨hCL_le a haCL r₀ hr₀R, (hCR_ge m hmCR r₀ hr₀R).le⟩)

/-- `ℝ ⊕ (ℕ → Bool)` is not linearly orderable. -/
theorem realSumCantor_not_linearlyOrderable :
    ¬∃ o : LinearOrder (ℝ ⊕ (ℕ → Bool)), @OrderTopology (ℝ ⊕ (ℕ → Bool)) _ o.toPreorder := by
  rintro ⟨o, ho⟩
  exact @not_homeo_real_sum_cantor_of_orderTopology (ℝ ⊕ (ℕ → Bool)) _ o ho (Homeomorph.refl _)

/-! ### 3. The Triod `T ⊆ ℝ × ℝ` (`5466`, `5474`) -/

/-- The T-shaped closed subspace of `ℝ × ℝ`: horizontal arm `[0, 1] × {0}` and vertical bar
`{0} × [-1, 1]`. -/
abbrev Triod : Type :=
  {p : ℝ × ℝ // (p.1 ∈ Icc (0 : ℝ) 1 ∧ p.2 = 0) ∨ (p.1 = 0 ∧ p.2 ∈ Icc (-1 : ℝ) 1)}

namespace Triod

/-- The underlying set of `Triod` is closed in `ℝ × ℝ`. -/
theorem isClosed_carrier :
    IsClosed {p : ℝ × ℝ | (p.1 ∈ Icc (0 : ℝ) 1 ∧ p.2 = 0) ∨ (p.1 = 0 ∧ p.2 ∈ Icc (-1 : ℝ) 1)} :=
  ((isClosed_Icc.preimage continuous_fst).inter (isClosed_eq continuous_snd continuous_const)).union
    ((isClosed_eq continuous_fst continuous_const).inter (isClosed_Icc.preimage continuous_snd))

/-- `Triod` is completely metrizable. -/
theorem isCompletelyMetrizableSpace : IsCompletelyMetrizableSpace Triod :=
  isClosed_carrier.isCompletelyMetrizableSpace

/-- `Triod` is separable. -/
theorem separableSpace : SeparableSpace Triod := inferInstance

/-- `Triod` is compact. -/
theorem compactSpace : CompactSpace Triod := by
  refine isCompact_iff_compactSpace.1 ((isCompact_Icc.prod isCompact_Icc :
      IsCompact (Icc (-1 : ℝ) 1 ×ˢ Icc (-1 : ℝ) 1)).of_isClosed_subset isClosed_carrier ?_)
  rintro ⟨x, y⟩ (⟨⟨hx0, hx1⟩, rfl⟩ | ⟨rfl, hy⟩)
  · exact ⟨⟨by linarith, hx1⟩, by norm_num, by norm_num⟩
  · exact ⟨⟨by norm_num, by norm_num⟩, hy⟩

/-- The origin `(0, 0)` of the triod. -/
def origin : Triod := ⟨(0, 0), Or.inl ⟨⟨le_rfl, zero_le_one⟩, rfl⟩⟩

/-- `Triod` is contractible (straight-line contraction to the origin). -/
theorem contractibleSpace : ContractibleSpace Triod := by
  rw [contractible_iff_id_nullhomotopic]
  have hmem : ∀ p : I × Triod,
      let q : ℝ × ℝ := ((1 - (p.1 : ℝ)) * p.2.val.1, (1 - (p.1 : ℝ)) * p.2.val.2)
      (q.1 ∈ Icc (0 : ℝ) 1 ∧ q.2 = 0) ∨ (q.1 = 0 ∧ q.2 ∈ Icc (-1 : ℝ) 1) := by
    rintro ⟨t, ⟨⟨x, y⟩, hxy⟩⟩
    have ht0 : 0 ≤ 1 - (t : ℝ) := sub_nonneg.2 t.property.2
    have ht1 : 1 - (t : ℝ) ≤ 1 := by linarith [t.property.1]
    rcases hxy with ⟨⟨hx0, hx1⟩, hy0⟩ | ⟨hx0, hy0, hy1⟩
    · left
      dsimp only at hx0 hx1 hy0
      exact ⟨⟨by nlinarith, by nlinarith⟩, by simp only [hy0, mul_zero]⟩
    · right
      dsimp only at hx0 hy0 hy1
      exact ⟨by simp only [hx0, mul_zero], ⟨by nlinarith, by nlinarith⟩⟩
  refine ⟨origin, ⟨{
    toFun := fun p ↦ ⟨((1 - (p.1 : ℝ)) * p.2.val.1, (1 - (p.1 : ℝ)) * p.2.val.2), hmem p⟩
    continuous_toFun := Continuous.subtype_mk
      (((continuous_const.sub (continuous_subtypeVal.comp continuous_fst)).mul
        (continuous_fst.comp (continuous_subtypeVal.comp continuous_snd))).prodMk
      ((continuous_const.sub (continuous_subtypeVal.comp continuous_fst)).mul
        (continuous_snd.comp (continuous_subtypeVal.comp continuous_snd)))) _
    map_zero_left := fun x ↦ by apply Subtype.ext; apply Prod.ext <;> simp
    map_one_left := fun x ↦ by apply Subtype.ext; apply Prod.ext <;> simp [origin] }⟩⟩

/-- `Triod` is locally connected (metric balls in `ℝ × ℝ` restricted to `Triod` are connected). -/
theorem locallyConnectedSpace : LocallyConnectedSpace Triod := by
  rw [locallyConnectedSpace_iff_subsets_isOpen_isConnected]
  intro x U hU
  obtain ⟨ε, hε, hball⟩ := Metric.mem_nhds_iff.1 hU
  by_cases hx0 : x.val = (0, 0)
  · refine ⟨Metric.ball x ε, hball, Metric.isOpen_ball, Metric.mem_ball_self hε,
      ⟨x, Metric.mem_ball_self hε⟩, ?_⟩
    refine isPreconnected_of_forall x fun y hy ↦ ?_
    have hmem_seg : ∀ t : I,
        let q : ℝ × ℝ := ((t : ℝ) * y.val.1, (t : ℝ) * y.val.2)
        (q.1 ∈ Icc (0 : ℝ) 1 ∧ q.2 = 0) ∨ (q.1 = 0 ∧ q.2 ∈ Icc (-1 : ℝ) 1) := by
      intro t
      rcases y.property with ⟨⟨h1, h2⟩, h3⟩ | ⟨h1, h2, h3⟩
      · left; exact ⟨⟨by nlinarith [t.property.1], by nlinarith [t.property.1, t.property.2]⟩,
          by simp only [h3, mul_zero]⟩
      · right; exact ⟨by simp only [h1, mul_zero], ⟨by nlinarith [t.property.1, t.property.2],
          by nlinarith [t.property.1, t.property.2]⟩⟩
    let γ : I → Triod := fun t ↦ ⟨((t : ℝ) * y.val.1, (t : ℝ) * y.val.2), hmem_seg t⟩
    have hγc : Continuous γ := Continuous.subtype_mk
      (((continuous_subtypeVal.mul continuous_const).prodMk
        (continuous_subtypeVal.mul continuous_const))) _
    refine ⟨range γ, ?_, ⟨0, Subtype.ext (by simp [γ, hx0])⟩, ⟨1, Subtype.ext (by simp [γ])⟩,
      isPreconnected_range hγc⟩
    rintro _ ⟨t, rfl⟩
    rw [Metric.mem_ball, Subtype.dist_eq, hx0, Prod.dist_eq] at hy ⊢
    simp only [γ, Real.dist_eq, sub_zero, abs_mul, abs_of_nonneg t.property.1] at hy ⊢
    rw [max_lt_iff] at hy ⊢
    exact ⟨(mul_le_of_le_one_left (abs_nonneg _) t.property.2).trans_lt hy.1,
      (mul_le_of_le_one_left (abs_nonneg _) t.property.2).trans_lt hy.2⟩
  · rcases x.property with ⟨⟨hx1, hx2⟩, hy0⟩ | ⟨hx1, hy1, hy2⟩
    · have hxpos : 0 < x.val.1 := lt_of_le_of_ne hx1 fun h ↦ hx0 (Prod.ext h.symm hy0)
      let δ := min ε x.val.1
      have hδ : 0 < δ := lt_min hε hxpos
      refine ⟨Metric.ball x δ, (Metric.ball_subset_ball (min_le_left _ _)).trans hball,
        Metric.isOpen_ball, Metric.mem_ball_self hδ, ⟨x, Metric.mem_ball_self hδ⟩, ?_⟩
      refine isPreconnected_of_forall x fun y hy ↦ ?_
      have hy_dist : dist y.val x.val < δ := hy
      have hy1_pos : 0 < y.val.1 := by
        have hlt : dist y.val.1 x.val.1 < δ :=
          (le_max_left (dist y.val.1 x.val.1) (dist y.val.2 x.val.2)).trans_lt
            (by simpa only [max_lt_iff, Prod.dist_eq] using hy_dist)
        rw [Real.dist_eq, abs_lt] at hlt
        linarith [min_le_right ε x.val.1]
      have hy2_eq : y.val.2 = 0 := by
        rcases y.property with ⟨_, h⟩ | ⟨h, _⟩
        · exact h
        · linarith
      have hy_mem : y.val.1 ∈ Icc (0 : ℝ) 1 := by
        rcases y.property with ⟨h, _⟩ | ⟨h, _⟩
        · exact h
        · linarith
      let γ : I → Triod := fun t ↦
        ⟨((1 - (t : ℝ)) * x.val.1 + (t : ℝ) * y.val.1, 0), Or.inl ⟨⟨by
          nlinarith [t.property.1, t.property.2, hx1, hy_mem.1],
          by nlinarith [t.property.1, t.property.2, hx2, hy_mem.2]⟩, rfl⟩⟩
      have hγc : Continuous γ := Continuous.subtype_mk
        ((((continuous_const.sub continuous_subtypeVal).mul continuous_const).add
          (continuous_subtypeVal.mul continuous_const)).prodMk continuous_const) _
      refine ⟨range γ, ?_, ⟨0, Subtype.ext (Prod.ext (by simp [γ]) hy0.symm)⟩,
        ⟨1, Subtype.ext (Prod.ext (by simp [γ]) hy2_eq.symm)⟩, isPreconnected_range hγc⟩
      rintro _ ⟨t, rfl⟩
      rw [Metric.mem_ball, Subtype.dist_eq, Prod.dist_eq, max_lt_iff] at hy ⊢
      refine ⟨?_, by simpa only [hy0, dist_self, γ] using hδ⟩
      have hdiff : (1 - (t : ℝ)) * x.val.1 + (t : ℝ) * y.val.1 - x.val.1 =
          (t : ℝ) * (y.val.1 - x.val.1) := by ring
      rw [Real.dist_eq] at hy ⊢
      change |(1 - (t : ℝ)) * x.val.1 + (t : ℝ) * y.val.1 - x.val.1| < δ
      rw [hdiff, abs_mul, abs_of_nonneg t.property.1]
      exact (mul_le_of_le_one_left (abs_nonneg _) t.property.2).trans_lt hy.1
    · have hyne : x.val.2 ≠ 0 := fun h ↦ hx0 (Prod.ext hx1 h)
      let δ := min ε |x.val.2|
      have hδ : 0 < δ := lt_min hε (abs_pos.2 hyne)
      refine ⟨Metric.ball x δ, (Metric.ball_subset_ball (min_le_left _ _)).trans hball,
        Metric.isOpen_ball, Metric.mem_ball_self hδ, ⟨x, Metric.mem_ball_self hδ⟩, ?_⟩
      refine isPreconnected_of_forall x fun y hy ↦ ?_
      have hy_dist : dist y.val x.val < δ := hy
      have hy2_ne : y.val.2 ≠ 0 := by
        intro h0
        have hlt : dist y.val.2 x.val.2 < δ :=
          (le_max_right (dist y.val.1 x.val.1) (dist y.val.2 x.val.2)).trans_lt
            (by simpa only [max_lt_iff, Prod.dist_eq] using hy_dist)
        rw [Real.dist_eq, h0, zero_sub, abs_neg] at hlt
        linarith [min_le_right ε |x.val.2|]
      have hy1_eq : y.val.1 = 0 := by
        rcases y.property with ⟨_, h⟩ | ⟨h, _⟩
        · exact (hy2_ne h).elim
        · exact h
      have hy_mem : y.val.2 ∈ Icc (-1 : ℝ) 1 := by
        rcases y.property with ⟨_, h⟩ | ⟨_, h⟩
        · exact (hy2_ne h).elim
        · exact h
      let γ : I → Triod := fun t ↦
        ⟨(0, (1 - (t : ℝ)) * x.val.2 + (t : ℝ) * y.val.2), Or.inr ⟨rfl, ⟨by
          nlinarith [t.property.1, t.property.2, hy1, hy_mem.1],
          by nlinarith [t.property.1, t.property.2, hy2, hy_mem.2]⟩⟩⟩
      have hγc : Continuous γ := Continuous.subtype_mk
        (continuous_const.prodMk (((continuous_const.sub continuous_subtypeVal).mul
          continuous_const).add (continuous_subtypeVal.mul continuous_const))) _
      refine ⟨range γ, ?_, ⟨0, Subtype.ext (Prod.ext hx1.symm (by simp [γ]))⟩,
        ⟨1, Subtype.ext (Prod.ext hy1_eq.symm (by simp [γ]))⟩, isPreconnected_range hγc⟩
      rintro _ ⟨t, rfl⟩
      rw [Metric.mem_ball, Subtype.dist_eq, Prod.dist_eq, max_lt_iff] at hy ⊢
      refine ⟨by simpa only [hx1, dist_self, γ] using hδ, ?_⟩
      have hdiff : (1 - (t : ℝ)) * x.val.2 + (t : ℝ) * y.val.2 - x.val.2 =
          (t : ℝ) * (y.val.2 - x.val.2) := by ring
      rw [Real.dist_eq] at hy ⊢
      change |(1 - (t : ℝ)) * x.val.2 + (t : ℝ) * y.val.2 - x.val.2| < δ
      rw [hdiff, abs_mul, abs_of_nonneg t.property.1]
      exact (mul_le_of_le_one_left (abs_nonneg _) t.property.2).trans_lt hy.2

/-- `Triod` is not rigid: reflection across the horizontal axis is a nontrivial
autohomeomorphism. -/
theorem not_rigidSpace : ¬RigidSpace Triod := by
  intro h
  have hmem : ∀ p : Triod,
      (p.val.1 ∈ Icc (0 : ℝ) 1 ∧ -p.val.2 = 0) ∨ (p.val.1 = 0 ∧ -p.val.2 ∈ Icc (-1 : ℝ) 1) := by
    rintro ⟨⟨x, y⟩, hxy⟩
    rcases hxy with ⟨hx, hy0⟩ | ⟨hx0, hy1, hy2⟩
    · dsimp only at hx hy0
      exact Or.inl ⟨hx, by simp only [hy0, neg_zero]⟩
    · dsimp only at hx0 hy1 hy2
      exact Or.inr ⟨hx0, by linarith, by linarith⟩
  let f : Triod ≃ₜ Triod :=
    { toFun := fun p ↦ ⟨(p.val.1, -p.val.2), hmem p⟩
      invFun := fun p ↦ ⟨(p.val.1, -p.val.2), hmem p⟩
      left_inv := fun p ↦ Subtype.ext (Prod.ext rfl (neg_neg _))
      right_inv := fun p ↦ Subtype.ext (Prod.ext rfl (neg_neg _))
      continuous_toFun := Continuous.subtype_mk
        ((continuous_fst.comp continuous_subtypeVal).prodMk
          (continuous_snd.comp continuous_subtypeVal).neg) _
      continuous_invFun := Continuous.subtype_mk
        ((continuous_fst.comp continuous_subtypeVal).prodMk
          (continuous_snd.comp continuous_subtypeVal).neg) _ }
  have heq := congrArg (fun g : Triod ≃ₜ Triod ↦ (g ⟨(0, 1), Or.inr ⟨rfl, by norm_num⟩⟩).val.2)
    (h.out f)
  norm_num [f] at heq

/-- `Triod` has a countable dispersion set (the points with both coordinates rational). -/
theorem hasCountableDispersionSet : HasCountableDispersionSet Triod := by
  let Q : Set ℝ := range ((↑) : ℚ → ℝ)
  let D : Set Triod := {p | p.val.1 ∈ Q ∧ p.val.2 ∈ Q}
  have hDc : D.Countable :=
    ((countable_range _).prod (countable_range _)).preimage Subtype.val_injective
  refine ⟨D, hDc, fun s hs hsc a ha b hb ↦ ?_⟩
  apply Subtype.ext; apply Prod.ext
  · by_contra hne
    rcases lt_or_gt_of_ne hne with hlt | hgt
    · obtain ⟨q, hq1, hq2⟩ := exists_rat_btwn hlt
      have hqmem : (q : ℝ) ∈ (fun p : Triod ↦ p.val.1) '' s :=
        (hsc.image _ (continuous_fst.comp continuous_subtypeVal).continuousOn).ordConnected.out
          ⟨a, ha, rfl⟩ ⟨b, hb, rfl⟩ ⟨hq1.le, hq2.le⟩
      obtain ⟨p, hps, hpq⟩ := hqmem
      by_cases hq0 : (q : ℝ) = 0
      · have ha_lt : a.val.1 < 0 := by linarith
        rcases a.property with ⟨⟨ha0, _⟩, _⟩ | ⟨ha0, _⟩ <;> linarith
      · have hp2 : p.val.2 = 0 := by
          rcases p.property with ⟨_, h⟩ | ⟨h, _⟩
          · exact h
          · exact (hq0 (hpq.symm.trans h)).elim
        exact hs hps ⟨⟨q, hpq.symm⟩, ⟨0, by simp only [Rat.cast_zero, hp2]⟩⟩
    · obtain ⟨q, hq1, hq2⟩ := exists_rat_btwn hgt
      have hqmem : (q : ℝ) ∈ (fun p : Triod ↦ p.val.1) '' s :=
        (hsc.image _ (continuous_fst.comp continuous_subtypeVal).continuousOn).ordConnected.out
          ⟨b, hb, rfl⟩ ⟨a, ha, rfl⟩ ⟨hq1.le, hq2.le⟩
      obtain ⟨p, hps, hpq⟩ := hqmem
      by_cases hq0 : (q : ℝ) = 0
      · have hb_lt : b.val.1 < 0 := by linarith
        rcases b.property with ⟨⟨hb0, _⟩, _⟩ | ⟨hb0, _⟩ <;> linarith
      · have hp2 : p.val.2 = 0 := by
          rcases p.property with ⟨_, h⟩ | ⟨h, _⟩
          · exact h
          · exact (hq0 (hpq.symm.trans h)).elim
        exact hs hps ⟨⟨q, hpq.symm⟩, ⟨0, by simp only [Rat.cast_zero, hp2]⟩⟩
  · by_contra hne
    rcases lt_or_gt_of_ne hne with hlt | hgt
    · obtain ⟨q, hq1, hq2⟩ := exists_rat_btwn hlt
      have hqmem : (q : ℝ) ∈ (fun p : Triod ↦ p.val.2) '' s :=
        (hsc.image _ (continuous_snd.comp continuous_subtypeVal).continuousOn).ordConnected.out
          ⟨a, ha, rfl⟩ ⟨b, hb, rfl⟩ ⟨hq1.le, hq2.le⟩
      obtain ⟨p, hps, hpq⟩ := hqmem
      by_cases hq0 : (q : ℝ) = 0
      · obtain ⟨q', hq'1, hq'2⟩ := exists_rat_btwn (show (0 : ℝ) < b.val.2 by linarith)
        have ha_lt_q' : (a.val.2 : ℝ) ≤ (q' : ℝ) := by linarith
        have hq'mem : (q' : ℝ) ∈ (fun p : Triod ↦ p.val.2) '' s :=
          (hsc.image _ (continuous_snd.comp continuous_subtypeVal).continuousOn).ordConnected.out
            ⟨a, ha, rfl⟩ ⟨b, hb, rfl⟩ ⟨ha_lt_q', hq'2.le⟩
        obtain ⟨p', hp's, hp'q⟩ := hq'mem
        have hp'1 : p'.val.1 = 0 := by
          rcases p'.property with ⟨_, h⟩ | ⟨h, _⟩
          · linarith
          · exact h
        exact hs hp's ⟨⟨0, by simp only [Rat.cast_zero, hp'1]⟩, ⟨q', hp'q.symm⟩⟩
      · have hp1 : p.val.1 = 0 := by
          rcases p.property with ⟨_, h⟩ | ⟨h, _⟩
          · exact (hq0 (hpq.symm.trans h)).elim
          · exact h
        exact hs hps ⟨⟨0, by simp only [Rat.cast_zero, hp1]⟩, ⟨q, hpq.symm⟩⟩
    · obtain ⟨q, hq1, hq2⟩ := exists_rat_btwn hgt
      have hqmem : (q : ℝ) ∈ (fun p : Triod ↦ p.val.2) '' s :=
        (hsc.image _ (continuous_snd.comp continuous_subtypeVal).continuousOn).ordConnected.out
          ⟨b, hb, rfl⟩ ⟨a, ha, rfl⟩ ⟨hq1.le, hq2.le⟩
      obtain ⟨p, hps, hpq⟩ := hqmem
      by_cases hq0 : (q : ℝ) = 0
      · obtain ⟨q', hq'1, hq'2⟩ := exists_rat_btwn (show (0 : ℝ) < a.val.2 by linarith)
        have hb_lt_q' : (b.val.2 : ℝ) ≤ (q' : ℝ) := by linarith
        have hq'mem : (q' : ℝ) ∈ (fun p : Triod ↦ p.val.2) '' s :=
          (hsc.image _ (continuous_snd.comp continuous_subtypeVal).continuousOn).ordConnected.out
            ⟨b, hb, rfl⟩ ⟨a, ha, rfl⟩ ⟨hb_lt_q', hq'2.le⟩
        obtain ⟨p', hp's, hp'q⟩ := hq'mem
        have hp'1 : p'.val.1 = 0 := by
          rcases p'.property with ⟨_, h⟩ | ⟨h, _⟩
          · linarith
          · exact h
        exact hs hp's ⟨⟨0, by simp only [Rat.cast_zero, hp'1]⟩, ⟨q', hp'q.symm⟩⟩
      · have hp1 : p.val.1 = 0 := by
          rcases p.property with ⟨_, h⟩ | ⟨h, _⟩
          · exact (hq0 (hpq.symm.trans h)).elim
          · exact h
        exact hs hps ⟨⟨0, by simp only [Rat.cast_zero, hp1]⟩, ⟨q, hpq.symm⟩⟩

/-- `Triod` has covering dimension at most one (union of two zero-dimensional pieces: rational
points and irrational points). -/
theorem dimAtMostOneSpace : DimAtMostOneSpace Triod := by
  let Q : Set ℝ := range ((↑) : ℚ → ℝ)
  let S₁ : Set Triod := {p | p.val.1 ∈ Q ∧ p.val.2 ∈ Q}
  let S₂ : Set Triod := S₁ᶜ
  have hS₁c : S₁.Countable := ((countable_range _).prod (countable_range _)).preimage
    Subtype.val_injective
  have _ : Countable S₁ := hS₁c.to_subtype
  have _ : ZeroDimensionalSpace S₁ := by
    rw [zeroDimensionalSpace_iff_isTopologicalBasis_isClopen]
    refine isTopologicalBasis_of_isOpen_of_nhds (fun s (hs : IsClopen s) ↦ hs.isOpen)
      fun x U hxU hUo ↦ ?_
    obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.1 hUo x hxU
    have hirr : Dense Qᶜ := by
      have : Qᶜ = {r : ℝ | Irrational r} := rfl
      rw [this]; exact dense_irrational
    obtain ⟨a₁, ha₁_int, ha₁_c⟩ := hirr.inter_open_nonempty
      (Ioo (x.val.val.1 - ε) x.val.val.1) isOpen_Ioo ⟨x.val.val.1 - ε / 2, by linarith, by linarith⟩
    obtain ⟨b₁, hb₁_int, hb₁_c⟩ := hirr.inter_open_nonempty
      (Ioo x.val.val.1 (x.val.val.1 + ε)) isOpen_Ioo ⟨x.val.val.1 + ε / 2, by linarith, by linarith⟩
    obtain ⟨a₂, ha₂_int, ha₂_c⟩ := hirr.inter_open_nonempty
      (Ioo (x.val.val.2 - ε) x.val.val.2) isOpen_Ioo ⟨x.val.val.2 - ε / 2, by linarith, by linarith⟩
    obtain ⟨b₂, hb₂_int, hb₂_c⟩ := hirr.inter_open_nonempty
      (Ioo x.val.val.2 (x.val.val.2 + ε)) isOpen_Ioo ⟨x.val.val.2 + ε / 2, by linarith, by linarith⟩
    let V : Set S₁ := {z | z.val.val.1 ∈ Ioo a₁ b₁ ∧ z.val.val.2 ∈ Ioo a₂ b₂}
    have hVo : IsOpen V :=
      (isOpen_Ioo.preimage (continuous_fst.comp
        (continuous_subtypeVal.comp continuous_subtypeVal))).inter
      (isOpen_Ioo.preimage (continuous_snd.comp
        (continuous_subtypeVal.comp continuous_subtypeVal)))
    have hVc : IsClosed V := by
      have heq : V = {z : S₁ | z.val.val.1 ∈ Icc a₁ b₁ ∧ z.val.val.2 ∈ Icc a₂ b₂} := by
        ext z; simp only [V, mem_ofPred_eq, mem_Ioo, mem_Icc]
        refine ⟨fun ⟨⟨h1, h2⟩, ⟨h3, h4⟩⟩ ↦ ⟨⟨h1.le, h2.le⟩, ⟨h3.le, h4.le⟩⟩,
          fun ⟨⟨h1, h2⟩, ⟨h3, h4⟩⟩ ↦
            ⟨⟨lt_of_le_of_ne h1 fun h ↦ ha₁_c (by rw [h]; exact z.property.1),
              lt_of_le_of_ne h2 fun h ↦ hb₁_c (by rw [← h]; exact z.property.1)⟩,
              ⟨lt_of_le_of_ne h3 fun h ↦ ha₂_c (by rw [h]; exact z.property.2),
              lt_of_le_of_ne h4 fun h ↦ hb₂_c (by rw [← h]; exact z.property.2)⟩⟩⟩
      rw [heq]
      exact (isClosed_Icc.preimage (continuous_fst.comp
        (continuous_subtypeVal.comp continuous_subtypeVal))).inter
        (isClosed_Icc.preimage (continuous_snd.comp
          (continuous_subtypeVal.comp continuous_subtypeVal)))
    refine ⟨V, ⟨hVc, hVo⟩, ⟨⟨ha₁_int.2, hb₁_int.1⟩, ⟨ha₂_int.2, hb₂_int.1⟩⟩, fun z hz ↦ hball ?_⟩
    rw [Metric.mem_ball, Subtype.dist_eq, Subtype.dist_eq, Prod.dist_eq, max_lt_iff,
      Real.dist_eq, Real.dist_eq, abs_lt, abs_lt]
    exact ⟨⟨by linarith [ha₁_int.1, hz.1.1], by linarith [hb₁_int.2, hz.1.2]⟩,
      ⟨by linarith [ha₂_int.1, hz.2.1], by linarith [hb₂_int.2, hz.2.2]⟩⟩
  have hS₂_zd : ZeroDimensionalSpace S₂ := by
    rw [zeroDimensionalSpace_iff_isTopologicalBasis_isClopen]
    refine isTopologicalBasis_of_isOpen_of_nhds (fun s (hs : IsClopen s) ↦ hs.isOpen)
      fun x U hxU hUo ↦ ?_
    obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.1 hUo x hxU
    have hq_dense : Dense Q := Rat.denseRange_cast
    have hzeroQ : (0 : ℝ) ∈ Q := ⟨0, by norm_num⟩
    have hx_not : ¬(x.val.val.1 ∈ Q ∧ x.val.val.2 ∈ Q) := x.property
    rcases x.val.property with ⟨⟨hx1, _⟩, hy0⟩ | ⟨hx0, _, _⟩
    · have hx1_notQ : x.val.val.1 ∉ Q := fun h ↦ hx_not ⟨h, by rw [hy0]; exact hzeroQ⟩
      have hx1_pos : 0 < x.val.val.1 :=
        lt_of_le_of_ne hx1 fun h ↦ hx1_notQ (by rw [← h]; exact hzeroQ)
      let δ := min ε x.val.val.1
      have hδ : 0 < δ := lt_min hε hx1_pos
      obtain ⟨a, ha_int, ha_q⟩ := hq_dense.inter_open_nonempty
        (Ioo (x.val.val.1 - δ) x.val.val.1) isOpen_Ioo
        ⟨x.val.val.1 - δ / 2, by linarith, by linarith⟩
      obtain ⟨b, hb_int, hb_q⟩ := hq_dense.inter_open_nonempty
        (Ioo x.val.val.1 (x.val.val.1 + δ)) isOpen_Ioo
        ⟨x.val.val.1 + δ / 2, by linarith, by linarith⟩
      have ha_pos : 0 < a := by linarith [ha_int.1, min_le_right ε x.val.val.1]
      let V : Set S₂ := {z | z.val.val.1 ∈ Ioo a b}
      have hVo : IsOpen V := isOpen_Ioo.preimage
        (continuous_fst.comp (continuous_subtypeVal.comp continuous_subtypeVal))
      have hVc : IsClosed V := by
        have heq : V = {z : S₂ | z.val.val.1 ∈ Icc a b} := by
          ext z; simp only [V, mem_ofPred_eq, mem_Ioo, mem_Icc]
          refine ⟨fun ⟨h1, h2⟩ ↦ ⟨h1.le, h2.le⟩, fun ⟨h1, h2⟩ ↦ ?_⟩
          have hz1_pos : 0 < z.val.val.1 := lt_of_lt_of_le ha_pos h1
          have hz2_eq : z.val.val.2 = 0 := by
            rcases z.val.property with ⟨_, h⟩ | ⟨h, _⟩
            · exact h
            · linarith
          exact ⟨lt_of_le_of_ne h1 fun h ↦ z.property ⟨by rw [← h]; exact ha_q,
              by rw [hz2_eq]; exact hzeroQ⟩,
            lt_of_le_of_ne h2 fun h ↦ z.property ⟨by rw [h]; exact hb_q,
              by rw [hz2_eq]; exact hzeroQ⟩⟩
        rw [heq]
        exact isClosed_Icc.preimage
          (continuous_fst.comp (continuous_subtypeVal.comp continuous_subtypeVal))
      refine ⟨V, ⟨hVc, hVo⟩, ⟨ha_int.2, hb_int.1⟩, fun z hz ↦ hball ?_⟩
      have hz2_eq : z.val.val.2 = 0 := by
        rcases z.val.property with ⟨_, h⟩ | ⟨h, _⟩
        · exact h
        · linarith [hz.1, ha_pos]
      rw [Metric.mem_ball, Subtype.dist_eq, Subtype.dist_eq, Prod.dist_eq, max_lt_iff,
        Real.dist_eq, Real.dist_eq, hz2_eq, hy0, sub_zero, abs_zero, abs_lt]
      exact ⟨⟨by linarith [ha_int.1, hz.1, min_le_left ε x.val.val.1],
        by linarith [hb_int.2, hz.2, min_le_left ε x.val.val.1]⟩, hε⟩
    · have hx2_notQ : x.val.val.2 ∉ Q := fun h ↦ hx_not ⟨by rw [hx0]; exact hzeroQ, h⟩
      have hx2_ne : x.val.val.2 ≠ 0 := fun h ↦ hx2_notQ (by rw [h]; exact hzeroQ)
      let δ := min ε |x.val.val.2|
      have hδ : 0 < δ := lt_min hε (abs_pos.2 hx2_ne)
      obtain ⟨a, ha_int, ha_q⟩ := hq_dense.inter_open_nonempty
        (Ioo (x.val.val.2 - δ) x.val.val.2) isOpen_Ioo
        ⟨x.val.val.2 - δ / 2, by linarith, by linarith⟩
      obtain ⟨b, hb_int, hb_q⟩ := hq_dense.inter_open_nonempty
        (Ioo x.val.val.2 (x.val.val.2 + δ)) isOpen_Ioo
        ⟨x.val.val.2 + δ / 2, by linarith, by linarith⟩
      have h0not : (0 : ℝ) ∉ Icc a b := by
        rintro ⟨h1, h2⟩
        have hlt : |x.val.val.2| < δ := by
          rw [abs_lt]
          exact ⟨by linarith [hb_int.2, h2], by linarith [ha_int.1, h1]⟩
        linarith [min_le_right ε |x.val.val.2|]
      let V : Set S₂ := {z | z.val.val.2 ∈ Ioo a b}
      have hVo : IsOpen V := isOpen_Ioo.preimage
        (continuous_snd.comp (continuous_subtypeVal.comp continuous_subtypeVal))
      have hVc : IsClosed V := by
        have heq : V = {z : S₂ | z.val.val.2 ∈ Icc a b} := by
          ext z; simp only [V, mem_ofPred_eq, mem_Ioo, mem_Icc]
          refine ⟨fun ⟨h1, h2⟩ ↦ ⟨h1.le, h2.le⟩, fun ⟨h1, h2⟩ ↦ ?_⟩
          have hz2_ne : z.val.val.2 ≠ 0 := fun h ↦ h0not (h ▸ ⟨h1, h2⟩)
          have hz1_eq : z.val.val.1 = 0 := by
            rcases z.val.property with ⟨_, h⟩ | ⟨h, _⟩
            · exact (hz2_ne h).elim
            · exact h
          exact ⟨lt_of_le_of_ne h1 fun h ↦ z.property ⟨by rw [hz1_eq]; exact hzeroQ,
              by rw [← h]; exact ha_q⟩,
            lt_of_le_of_ne h2 fun h ↦ z.property ⟨by rw [hz1_eq]; exact hzeroQ,
              by rw [h]; exact hb_q⟩⟩
        rw [heq]
        exact isClosed_Icc.preimage
          (continuous_snd.comp (continuous_subtypeVal.comp continuous_subtypeVal))
      refine ⟨V, ⟨hVc, hVo⟩, ⟨ha_int.2, hb_int.1⟩, fun z hz ↦ hball ?_⟩
      have hz2_ne : z.val.val.2 ≠ 0 := fun h ↦ h0not (h ▸ ⟨hz.1.le, hz.2.le⟩)
      have hz1_eq : z.val.val.1 = 0 := by
        rcases z.val.property with ⟨_, h⟩ | ⟨h, _⟩
        · exact (hz2_ne h).elim
        · exact h
      rw [Metric.mem_ball, Subtype.dist_eq, Subtype.dist_eq, Prod.dist_eq, max_lt_iff,
        Real.dist_eq, Real.dist_eq, hz1_eq, hx0, sub_zero, abs_zero, abs_lt]
      exact ⟨hε, ⟨by linarith [ha_int.1, hz.1, min_le_left ε |x.val.val.2|],
        by linarith [hb_int.2, hz.2, min_le_left ε |x.val.val.2|]⟩⟩
  exact dimAtMostOne_of_union_two_zeroDimensional S₁ S₂ (union_compl_self S₁)

/-- `Triod` does not embed in `ℝ` (by IVT on the three open arms meeting at the origin). -/
theorem not_embeddableInRealLine : ¬EmbeddableInRealLine Triod := by
  rintro ⟨f, hf⟩
  let p₁ : Triod := ⟨(1, 0), Or.inl ⟨⟨zero_le_one, le_rfl⟩, rfl⟩⟩
  let p₂ : Triod := ⟨(0, 1), Or.inr ⟨rfl, by norm_num⟩⟩
  let p₃ : Triod := ⟨(0, -1), Or.inr ⟨rfl, by norm_num⟩⟩
  let A₁ : Set Triod := (fun t : I ↦ (⟨(t.val, 0), Or.inl ⟨t.property, rfl⟩⟩ : Triod)) '' univ
  let A₂ : Set Triod := (fun t : I ↦ (⟨(0, t.val), Or.inr ⟨rfl, by linarith [t.property.1],
    t.property.2⟩⟩ : Triod)) '' univ
  let A₃ : Set Triod := (fun t : I ↦ (⟨(0, -t.val), Or.inr ⟨rfl, by linarith [t.property.2],
    by linarith [t.property.1]⟩⟩ : Triod)) '' univ
  have hA₁ : IsPreconnected A₁ := by
    dsimp only [A₁]; rw [image_univ]
    exact isPreconnected_range (Continuous.subtype_mk
      (continuous_subtypeVal.prodMk continuous_const) _)
  have hA₂ : IsPreconnected A₂ := by
    dsimp only [A₂]; rw [image_univ]
    exact isPreconnected_range (Continuous.subtype_mk
      (continuous_const.prodMk continuous_subtypeVal) _)
  have hA₃ : IsPreconnected A₃ := by
    dsimp only [A₃]; rw [image_univ]
    exact isPreconnected_range (Continuous.subtype_mk
      (continuous_const.prodMk continuous_subtypeVal.neg) _)
  have hne1 : f p₁ ≠ f origin := fun h ↦ by
    have := congrArg (fun z : Triod ↦ z.val.1) (hf.injective h); norm_num [p₁, origin] at this
  have hne2 : f p₂ ≠ f origin := fun h ↦ by
    have := congrArg (fun z : Triod ↦ z.val.2) (hf.injective h); norm_num [p₂, origin] at this
  have hne3 : f p₃ ≠ f origin := fun h ↦ by
    have := congrArg (fun z : Triod ↦ z.val.2) (hf.injective h); norm_num [p₃, origin] at this
  have hpair : ∀ {A B : Set Triod} {a b : Triod}, IsPreconnected A → IsPreconnected B →
      origin ∈ A → a ∈ A → origin ∈ B → b ∈ B →
      (∀ z ∈ A, z ∈ B → z = origin) →
      (f origin < f a ∧ f origin < f b) ∨ (f a < f origin ∧ f b < f origin) → False := by
    intro A B a b hAc hBc h0A haA h0B hbB hmeet hsame
    rcases hsame with ⟨h1, h2⟩ | ⟨h1, h2⟩
    · rcases le_total (f a) (f b) with hab | hba
      · obtain ⟨z, hzB, hfz⟩ := (hBc.image f hf.continuous.continuousOn).ordConnected.out
          ⟨origin, h0B, rfl⟩ ⟨b, hbB, rfl⟩ ⟨h1.le, hab⟩
        have hza : z = a := hf.injective hfz
        have ha0 : a = origin := hmeet a haA (hza ▸ hzB)
        rw [ha0] at h1; exact lt_irrefl _ h1
      · obtain ⟨z, hzA, hfz⟩ := (hAc.image f hf.continuous.continuousOn).ordConnected.out
          ⟨origin, h0A, rfl⟩ ⟨a, haA, rfl⟩ ⟨h2.le, hba⟩
        have hzb : z = b := hf.injective hfz
        have hb0 : b = origin := hmeet b (hzb ▸ hzA) hbB
        rw [hb0] at h2; exact lt_irrefl _ h2
    · rcases le_total (f a) (f b) with hab | hba
      · obtain ⟨z, hzA, hfz⟩ := (hAc.image f hf.continuous.continuousOn).ordConnected.out
          ⟨a, haA, rfl⟩ ⟨origin, h0A, rfl⟩ ⟨hab, h2.le⟩
        have hzb : z = b := hf.injective hfz
        have hb0 : b = origin := hmeet b (hzb ▸ hzA) hbB
        rw [hb0] at h2; exact lt_irrefl _ h2
      · obtain ⟨z, hzB, hfz⟩ := (hBc.image f hf.continuous.continuousOn).ordConnected.out
          ⟨b, hbB, rfl⟩ ⟨origin, h0B, rfl⟩ ⟨hba, h1.le⟩
        have hza : z = a := hf.injective hfz
        have ha0 : a = origin := hmeet a haA (hza ▸ hzB)
        rw [ha0] at h1; exact lt_irrefl _ h1
  have h01 : origin ∈ A₁ := ⟨0, trivial, Subtype.ext (by simp only [Icc.coe_zero, origin])⟩
  have h02 : origin ∈ A₂ := ⟨0, trivial, Subtype.ext (by simp only [Icc.coe_zero, origin])⟩
  have h03 : origin ∈ A₃ := ⟨0, trivial, Subtype.ext (by simp [origin])⟩
  have hp1 : p₁ ∈ A₁ := ⟨1, trivial, Subtype.ext (by simp only [Icc.coe_one, p₁])⟩
  have hp2 : p₂ ∈ A₂ := ⟨1, trivial, Subtype.ext (by simp only [Icc.coe_one, p₂])⟩
  have hp3 : p₃ ∈ A₃ := ⟨1, trivial, Subtype.ext (by simp only [Icc.coe_one, p₃])⟩
  have hm12 : ∀ z ∈ A₁, z ∈ A₂ → z = origin := by
    rintro z ⟨t, _, rfl⟩ ⟨s, _, hs⟩
    have h1 := congrArg (fun w : Triod ↦ w.val.1) hs
    exact Subtype.ext (Prod.ext h1.symm rfl)
  have hm13 : ∀ z ∈ A₁, z ∈ A₃ → z = origin := by
    rintro z ⟨t, _, rfl⟩ ⟨s, _, hs⟩
    have h1 := congrArg (fun w : Triod ↦ w.val.1) hs
    exact Subtype.ext (Prod.ext h1.symm rfl)
  have hm23 : ∀ z ∈ A₂, z ∈ A₃ → z = origin := by
    rintro z ⟨t, _, rfl⟩ ⟨s, _, hs⟩
    have h2 := congrArg (fun w : Triod ↦ w.val.2) hs
    have ht0 : (t : ℝ) = 0 := by linarith [t.property.1, s.property.1]
    exact Subtype.ext (Prod.ext rfl ht0)
  rcases lt_or_gt_of_ne hne1 with h1 | h1 <;>
    rcases lt_or_gt_of_ne hne2 with h2 | h2 <;>
    rcases lt_or_gt_of_ne hne3 with h3 | h3
  · exact hpair hA₁ hA₂ h01 hp1 h02 hp2 hm12 (Or.inr ⟨h1, h2⟩)
  · exact hpair hA₁ hA₂ h01 hp1 h02 hp2 hm12 (Or.inr ⟨h1, h2⟩)
  · exact hpair hA₁ hA₃ h01 hp1 h03 hp3 hm13 (Or.inr ⟨h1, h3⟩)
  · exact hpair hA₂ hA₃ h02 hp2 h03 hp3 hm23 (Or.inl ⟨h2, h3⟩)
  · exact hpair hA₂ hA₃ h02 hp2 h03 hp3 hm23 (Or.inr ⟨h2, h3⟩)
  · exact hpair hA₁ hA₃ h01 hp1 h03 hp3 hm13 (Or.inl ⟨h1, h3⟩)
  · exact hpair hA₁ hA₂ h01 hp1 h02 hp2 hm12 (Or.inl ⟨h1, h2⟩)
  · exact hpair hA₁ hA₂ h01 hp1 h02 hp2 hm12 (Or.inl ⟨h1, h2⟩)

/-- `Triod` is not linearly orderable. -/
theorem not_linearlyOrderable :
    ¬∃ o : LinearOrder Triod, @OrderTopology Triod _ o.toPreorder := fun h ↦
  not_embeddableInRealLine (secondCountable_linearlyOrderable_embeddableInRealLine h)

end Triod

/-! ### 4. `BouquetOfCubes` (`5461`, `5484`, `5475`) -/

/-- The `n`-th coordinate block of length `n + 1` in `ℕ`. -/
def cubeBlock (n : ℕ) : Set ℕ :=
  {k : ℕ | n * (n + 1) / 2 ≤ k ∧ k < (n + 1) * (n + 2) / 2}

/-- The shrinking bouquet of finite-dimensional cubes `[0, 1]^(n + 1)` inside the Hilbert cube
`ℕ → I`. -/
abbrev BouquetOfCubes : Type :=
  {x : ℕ → I // ∃ n : ℕ, ∀ k : ℕ, k ∉ cubeBlock n → x k = 0}

namespace BouquetOfCubes

/-- Distinct cube blocks are disjoint. -/
theorem disjoint_cubeBlock {m n : ℕ} (hmn : m ≠ n) : Disjoint (cubeBlock m) (cubeBlock n) := by
  rw [disjoint_left]
  intro k hm hn
  have hmono : ∀ a b : ℕ, a < b → (a + 1) * (a + 2) / 2 ≤ b * (b + 1) / 2 := by
    intro a b hab
    have h1 : a + 1 ≤ b := hab
    have h2 : a + 2 ≤ b + 1 := Nat.add_le_add_right hab 1
    exact Nat.div_le_div_right (Nat.mul_le_mul h1 h2)
  rcases lt_or_gt_of_ne hmn with hlt | hgt
  · exact not_le_of_gt hm.2 ((hmono m n hlt).trans hn.1)
  · exact not_le_of_gt hn.2 ((hmono n m hgt).trans hm.1)

/-- The carrier of `BouquetOfCubes` is closed in `ℕ → I`. -/
theorem isClosed_carrier :
    IsClosed {x : ℕ → I | ∃ n : ℕ, ∀ k : ℕ, k ∉ cubeBlock n → x k = 0} := by
  rw [← isOpen_compl_iff, isOpen_iff_forall_mem_open]
  intro x hx
  have hex : ∃ m n i j, m ≠ n ∧ i ∈ cubeBlock m ∧ j ∈ cubeBlock n ∧ x i ≠ 0 ∧ x j ≠ 0 := by
    by_contra hall
    push Not at hall
    apply hx
    by_cases h0 : ∀ k, x k = 0
    · exact ⟨0, fun k _ ↦ h0 k⟩
    · push Not at h0
      obtain ⟨i, hi⟩ := h0
      have hcov : ∀ t : ℕ, ∃ m, t ∈ cubeBlock m := fun t ↦ by
        induction t with
        | zero => exact ⟨0, by norm_num [cubeBlock]⟩
        | succ k ih =>
          obtain ⟨m, hm1, hm2⟩ := ih
          by_cases hlt : k + 1 < (m + 1) * (m + 2) / 2
          · exact ⟨m, by omega, hlt⟩
          · refine ⟨m + 1, ?_, ?_⟩
            · change (m + 1) * (m + 2) / 2 ≤ k + 1; omega
            · have h1 : 2 ∣ (m + 1) * (m + 2) := (Nat.even_mul_succ_self (m + 1)).two_dvd
              have h2 : 2 ∣ (m + 2) * (m + 3) := (Nat.even_mul_succ_self (m + 2)).two_dvd
              have h3 : (m + 2) * (m + 3) = (m + 1) * (m + 2) + 2 * (m + 2) := by ring
              change k + 1 < (m + 2) * (m + 3) / 2
              omega
      obtain ⟨m, him⟩ := hcov i
      refine ⟨m, fun j hj ↦ ?_⟩
      obtain ⟨n, hjn⟩ := hcov j
      have hmn : m ≠ n := fun h ↦ hj (h ▸ hjn)
      exact hall m n i j hmn him hjn hi
  obtain ⟨m, n, i, j, hmn, him, hjn, hxi, hxj⟩ := hex
  refine ⟨{y : ℕ → I | y i ≠ 0 ∧ y j ≠ 0}, ?_,
    (isOpen_ne.preimage (continuous_apply i)).inter (isOpen_ne.preimage (continuous_apply j)),
    ⟨hxi, hxj⟩⟩
  rintro y ⟨hyi, hyj⟩ ⟨r, hr⟩
  by_cases hrm : r = m
  · subst hrm
    exact hyj (hr j (disjoint_right.1 (disjoint_cubeBlock hmn) hjn))
  · exact hyi (hr i (disjoint_right.1 (disjoint_cubeBlock hrm) him))

/-- `BouquetOfCubes` is compact. -/
theorem compactSpace : CompactSpace BouquetOfCubes :=
  isCompact_iff_compactSpace.1 isClosed_carrier.isCompact

/-- `BouquetOfCubes` is completely metrizable. -/
theorem isCompletelyMetrizableSpace : IsCompletelyMetrizableSpace BouquetOfCubes :=
  isClosed_carrier.isCompletelyMetrizableSpace

/-- `BouquetOfCubes` is second-countable. -/
theorem secondCountableTopology : SecondCountableTopology BouquetOfCubes :=
  IsInducing.secondCountableTopology (⟨rfl⟩ : IsInducing (Subtype.val : BouquetOfCubes → ℕ → I))

/-- `BouquetOfCubes` is separable. -/
theorem separableSpace : SeparableSpace BouquetOfCubes :=
  have _ := secondCountableTopology; inferInstance

/-- `BouquetOfCubes` is Polish. -/
theorem polishSpace : PolishSpace BouquetOfCubes := by
  have _ := isCompletelyMetrizableSpace
  have _ := secondCountableTopology
  exact inferInstance

/-- The origin `0` in `BouquetOfCubes`. -/
def origin : BouquetOfCubes := ⟨0, ⟨0, fun _ _ ↦ rfl⟩⟩

/-- Scaling a point of `BouquetOfCubes` by `t : I` stays in `BouquetOfCubes`. -/
def scalePt (t : I) (x : BouquetOfCubes) : BouquetOfCubes :=
  ⟨fun k ↦ ⟨(t : ℝ) * (x.val k : ℝ), mul_nonneg t.property.1 (x.val k).property.1,
      by nlinarith [t.property.1, t.property.2, (x.val k).property.1, (x.val k).property.2]⟩,
    let ⟨n, hn⟩ := x.property
    ⟨n, fun k hk ↦ Subtype.ext (by simp only [hn k hk, Icc.coe_zero, mul_zero])⟩⟩

/-- `BouquetOfCubes` is preconnected (star-shaped at `origin`). -/
theorem preconnectedSpace : PreconnectedSpace BouquetOfCubes := by
  refine ⟨isPreconnected_of_forall origin fun x _ ↦ ?_⟩
  let γ : I → BouquetOfCubes := fun t ↦ scalePt t x
  have hγc : Continuous γ := Continuous.subtype_mk (continuous_pi fun k ↦ Continuous.subtype_mk
    (continuous_subtypeVal.mul continuous_const) _) _
  refine ⟨range γ, subset_univ _,
    ⟨0, Subtype.ext (funext fun k ↦ Subtype.ext (by simp [γ, scalePt, origin]))⟩,
    ⟨1, Subtype.ext (funext fun k ↦ Subtype.ext (by simp [γ, scalePt]))⟩,
    isPreconnected_range hγc⟩

/-- `BouquetOfCubes` is locally connected. -/
theorem locallyConnectedSpace : LocallyConnectedSpace BouquetOfCubes := by
  rw [locallyConnectedSpace_iff_subsets_isOpen_isConnected]
  intro x U hU
  obtain ⟨W, hWo, hWpre⟩ := isOpen_induced_iff.1 (mem_nhds_iff.1 hU).choose_spec.2.1
  have hxW : x.val ∈ W := by
    have : x ∈ (mem_nhds_iff.1 hU).choose := (mem_nhds_iff.1 hU).choose_spec.2.2
    rw [← hWpre] at this; exact this
  obtain ⟨F, u, hu, hFu⟩ := (isOpen_pi_iff.1 hWo) x.val hxW
  have hball : ∀ k : F, ∃ r : ℝ, 0 < r ∧ Metric.ball (x.val k.val) r ⊆ u k.val := fun k ↦
    Metric.mem_nhds_iff.1 ((hu k.val k.property).1.mem_nhds (hu k.val k.property).2)
  choose r hrpos hrsub using hball
  by_cases hx0 : x.val = 0
  · let V : Set BouquetOfCubes := {y | ∀ k : F, (y.val k.val : ℝ) < r k}
    have hVo : IsOpen V := by
      have heq : V = ⋂ k : F, {y : BouquetOfCubes | (y.val k.val : ℝ) < r k} := by
        ext y; simp only [Subtype.forall, mem_ofPred_eq, mem_iInter, V]
      rw [heq]
      exact isOpen_iInter_of_finite fun k ↦ isOpen_lt
        (continuous_subtypeVal.comp ((continuous_apply k.val).comp continuous_subtypeVal))
        continuous_const
    have hxV : x ∈ V := fun k ↦ by simpa only [hx0, Pi.zero_apply, Icc.coe_zero] using hrpos k
    have hVU : V ⊆ U := by
      intro y hy
      apply (mem_nhds_iff.1 hU).choose_spec.1
      rw [← hWpre]
      apply hFu
      intro k hk
      apply hrsub ⟨k, hk⟩
      rw [Metric.mem_ball, Subtype.dist_eq, hx0, Pi.zero_apply, Real.dist_eq,
        show ((0 : I) : ℝ) = 0 from rfl, sub_zero, abs_of_nonneg (y.val k).property.1]
      exact hy ⟨k, hk⟩
    refine ⟨V, hVU, hVo, hxV, ⟨x, hxV⟩, isPreconnected_of_forall x fun y hy ↦ ?_⟩
    let γ : I → BouquetOfCubes := fun t ↦ scalePt t y
    have hγc : Continuous γ := Continuous.subtype_mk (continuous_pi fun k ↦ Continuous.subtype_mk
      (continuous_subtypeVal.mul continuous_const) _) _
    refine ⟨range γ, ?_, ⟨0, Subtype.ext (funext fun k ↦ Subtype.ext (by simp [γ, scalePt, hx0]))⟩,
      ⟨1, Subtype.ext (funext fun k ↦ Subtype.ext (by simp [γ, scalePt]))⟩,
      isPreconnected_range hγc⟩
    rintro _ ⟨t, rfl⟩ k
    change (t : ℝ) * (y.val k.val : ℝ) < r k
    exact (mul_le_of_le_one_left (y.val k.val).property.1 t.property.2).trans_lt (hy k)
  · have hexk : ∃ k₀, x.val k₀ ≠ 0 := by
      by_contra h; push Not at h; exact hx0 (funext h)
    obtain ⟨k₀, hk₀⟩ := hexk
    obtain ⟨n, hn⟩ := x.property
    have hk₀_mem : k₀ ∈ cubeBlock n := by
      by_contra hnot; exact hk₀ (hn k₀ hnot)
    let V : Set BouquetOfCubes :=
      {y | y.val k₀ ≠ 0 ∧ ∀ k : F, |(y.val k.val : ℝ) - (x.val k.val : ℝ)| < r k}
    have hVo : IsOpen V := by
      have hne_open : IsOpen {y : BouquetOfCubes | y.val k₀ ≠ 0} :=
        isOpen_ne_fun ((continuous_apply k₀).comp continuous_subtypeVal) continuous_const
      change IsOpen ({y : BouquetOfCubes | y.val k₀ ≠ 0} ∩
        {y : BouquetOfCubes | ∀ k : F, |(y.val k.val : ℝ) - (x.val k.val : ℝ)| < r k})
      refine hne_open.inter ?_
      have heq : {y : BouquetOfCubes | ∀ k : F,
          |(y.val k.val : ℝ) - (x.val k.val : ℝ)| < r k} =
          ⋂ k : F, {y : BouquetOfCubes | |(y.val k.val : ℝ) - (x.val k.val : ℝ)| < r k} := by
        ext y; simp only [Subtype.forall, mem_ofPred_eq, mem_iInter]
      rw [heq]
      exact isOpen_iInter_of_finite fun k ↦ isOpen_lt
        (((continuous_subtypeVal.comp ((continuous_apply k.val).comp continuous_subtypeVal)).sub
          continuous_const).abs) continuous_const
    have hxV : x ∈ V := ⟨hk₀, fun k ↦ by simpa only [sub_self, abs_zero] using hrpos k⟩
    have hVU : V ⊆ U := by
      intro y hy
      apply (mem_nhds_iff.1 hU).choose_spec.1
      rw [← hWpre]
      apply hFu
      intro k hk
      apply hrsub ⟨k, hk⟩
      rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq]
      exact hy.2 ⟨k, hk⟩
    refine ⟨V, hVU, hVo, hxV, ⟨x, hxV⟩, isPreconnected_of_forall x fun y hy ↦ ?_⟩
    have hyn : ∀ k, k ∉ cubeBlock n → y.val k = 0 := by
      obtain ⟨m, hm⟩ := y.property
      have hmn : m = n := by
        by_contra hne
        exact hy.1 (hm k₀ (disjoint_left.1 (disjoint_cubeBlock hne).symm hk₀_mem))
      exact hmn ▸ hm
    let γ : I → BouquetOfCubes := fun t ↦
      ⟨fun k ↦ ⟨(1 - (t : ℝ)) * (x.val k : ℝ) + (t : ℝ) * (y.val k : ℝ),
          by nlinarith [t.property.1, t.property.2, (x.val k).property.1, (y.val k).property.1],
          by nlinarith [t.property.1, t.property.2, (x.val k).property.2, (y.val k).property.2]⟩,
        ⟨n, fun k hk ↦ Subtype.ext (by simp [hn k hk, hyn k hk])⟩⟩
    have hγc : Continuous γ := Continuous.subtype_mk (continuous_pi fun k ↦ Continuous.subtype_mk
      (((continuous_const.sub continuous_subtypeVal).mul continuous_const).add
        (continuous_subtypeVal.mul continuous_const)) _) _
    refine ⟨range γ, ?_,
      ⟨0, Subtype.ext (funext fun k ↦ Subtype.ext
        (by change (1 - (0 : ℝ)) * _ + (0 : ℝ) * _ = _; ring))⟩,
      ⟨1, Subtype.ext (funext fun k ↦ Subtype.ext
        (by change (1 - (1 : ℝ)) * _ + (1 : ℝ) * _ = _; ring))⟩,
      isPreconnected_range hγc⟩
    rintro _ ⟨t, rfl⟩
    refine ⟨?_, fun k ↦ ?_⟩
    · intro h0
      have hval : (1 - (t : ℝ)) * (x.val k₀ : ℝ) + (t : ℝ) * (y.val k₀ : ℝ) = 0 :=
        congrArg Subtype.val h0
      have hxpos : 0 < (x.val k₀ : ℝ) :=
        lt_of_le_of_ne (x.val k₀).property.1 fun h ↦ hk₀ (Subtype.ext h.symm)
      have hypos : 0 < (y.val k₀ : ℝ) :=
        lt_of_le_of_ne (y.val k₀).property.1 fun h ↦ hy.1 (Subtype.ext h.symm)
      by_cases ht : (t : ℝ) = 0
      · have hx0' : (x.val k₀ : ℝ) = 0 := by simpa only [Icc.coe_eq_zero, ht, sub_zero, one_mul,
          zero_mul, add_zero] using hval
        linarith
      · have htpos : 0 < (t : ℝ) := lt_of_le_of_ne t.property.1 (Ne.symm ht)
        nlinarith [t.property.2]
    · have hdiff : (1 - (t : ℝ)) * (x.val k.val : ℝ) + (t : ℝ) * (y.val k.val : ℝ) -
          (x.val k.val : ℝ) = (t : ℝ) * ((y.val k.val : ℝ) - (x.val k.val : ℝ)) := by ring
      change |(1 - (t : ℝ)) * (x.val k.val : ℝ) + (t : ℝ) * (y.val k.val : ℝ) -
        (x.val k.val : ℝ)| < r k
      rw [hdiff, abs_mul, abs_of_nonneg t.property.1]
      exact (mul_le_of_le_one_left (abs_nonneg _) t.property.2).trans_lt (hy.2 k)

/-- Closed embedding of the `(n + 1)`-cube `Fin (n + 1) → I` into `BouquetOfCubes` as the `n`-th
block. -/
def blockEmbed (n : ℕ) (p : Fin (n + 1) → I) : BouquetOfCubes :=
  ⟨fun k ↦ if h : n * (n + 1) / 2 ≤ k ∧ k < (n + 1) * (n + 2) / 2 then
      p ⟨k - n * (n + 1) / 2, by
        have h1 : 2 ∣ n * (n + 1) := (Nat.even_mul_succ_self n).two_dvd
        have h2 : 2 ∣ (n + 1) * (n + 2) := (Nat.even_mul_succ_self (n + 1)).two_dvd
        have h3 : (n + 1) * (n + 2) = n * (n + 1) + 2 * (n + 1) := by ring
        omega⟩
    else 0,
    ⟨n, fun k hk ↦ dite_eq_right hk⟩⟩

/-- `blockEmbed n` is a closed embedding. -/
theorem isClosedEmbedding_blockEmbed (n : ℕ) : IsClosedEmbedding (blockEmbed n) := by
  have hcont : Continuous (blockEmbed n) := Continuous.subtype_mk (continuous_pi fun k ↦ by
    by_cases h : n * (n + 1) / 2 ≤ k ∧ k < (n + 1) * (n + 2) / 2
    · simp only [h]
      exact continuous_apply _
    · simp only [h, ↓reduceDIte]
      exact continuous_const) _
  have hinj : Injective (blockEmbed n) := fun p q hpq ↦ by
    funext i
    have hidx : n * (n + 1) / 2 ≤ n * (n + 1) / 2 + i.val ∧
        n * (n + 1) / 2 + i.val < (n + 1) * (n + 2) / 2 := by
      have h1 : 2 ∣ n * (n + 1) := (Nat.even_mul_succ_self n).two_dvd
      have h2 : 2 ∣ (n + 1) * (n + 2) := (Nat.even_mul_succ_self (n + 1)).two_dvd
      have h3 : (n + 1) * (n + 2) = n * (n + 1) + 2 * (n + 1) := by ring
      omega
    have hval := congrFun (congrArg Subtype.val hpq) (n * (n + 1) / 2 + i.val)
    simp only [blockEmbed, hidx, Nat.add_sub_cancel_left] at hval
    exact hval
  exact hcont.isClosedEmbedding hinj

/-- `Fin m → I` is countable-dimensional for every `m : ℕ`. -/
private theorem finCube_countableDimensional : ∀ m : ℕ, CountableDimensionalSpace (Fin m → I)
  | 0 => zeroDimensional_countableDimensional
  | m + 1 => by
    have _ : CountableDimensionalSpace (Fin m → I) := finCube_countableDimensional m
    have _ : CountableDimensionalSpace I :=
      have _ : DimAtMostOneSpace I := unitInterval_dimAtMostOne
      dimAtMostOne_secondCountable_regular_t1_countableDimensional
    have _ : CountableDimensionalSpace (I × (Fin m → I)) := prod_countableDimensional
    let e : (Fin (m + 1) → I) ≃ₜ I × (Fin m → I) :=
      { toFun := fun f ↦ (f 0, fun i ↦ f i.succ)
        invFun := fun p ↦ Fin.cons p.1 p.2
        left_inv := fun f ↦ by funext i; cases i using Fin.cases <;> simp
        right_inv := fun p ↦ by ext <;> simp
        continuous_toFun := (continuous_apply 0).prodMk (continuous_pi fun i ↦ continuous_apply _)
        continuous_invFun := continuous_pi fun i ↦ by
          cases i using Fin.cases with
          | zero => simp only [Fin.cons_zero]; exact continuous_fst
          | succ j => simp only [Fin.cons_succ]; exact (continuous_apply j).comp continuous_snd }
    exact (Homeomorph.countableDimensionalSpace_iff e).2 inferInstance

/-- `BouquetOfCubes` is countable-dimensional. -/
theorem countableDimensionalSpace : CountableDimensionalSpace BouquetOfCubes := by
  refine countableDimensional_of_iUnion (A := fun n ↦ range (blockEmbed n)) ?_ ?_
  · ext x
    simp only [mem_iUnion, mem_range, mem_univ, iff_true]
    obtain ⟨n, hn⟩ := x.property
    refine ⟨n, fun i ↦ x.val (n * (n + 1) / 2 + i.val), ?_⟩
    apply Subtype.ext
    funext k
    by_cases hk : n * (n + 1) / 2 ≤ k ∧ k < (n + 1) * (n + 2) / 2
    · simp only [blockEmbed, hk, and_self, ↓reduceDIte]
      exact congrArg x.val (Nat.add_sub_cancel' hk.1)
    · simp only [blockEmbed, hk, ↓reduceDIte]
      exact (hn k hk).symm
  · intro n
    have _ : CountableDimensionalSpace (Fin (n + 1) → I) := finCube_countableDimensional (n + 1)
    exact (Homeomorph.countableDimensionalSpace_iff
      (isClosedEmbedding_blockEmbed n).isEmbedding.toHomeomorph).1 inferInstance

/-- `BouquetOfCubes` is weakly infinite-dimensional. -/
theorem weaklyInfiniteDimensionalSpace : WeaklyInfiniteDimensionalSpace BouquetOfCubes := by
  have _ := countableDimensionalSpace
  have _ := isCompletelyMetrizableSpace
  have _ := secondCountableTopology
  exact countableDimensional_secondCountable_completelyNormal_weaklyInfiniteDimensional

/-- `BouquetOfCubes` is not finite-dimensional (it contains closed copies of `[0, 1]^(n + 1)`
for every `n`). -/
theorem not_finiteDimensionalSpace : ¬FiniteDimensionalSpace BouquetOfCubes := by
  rintro ⟨n, hn⟩
  exact not_coveringDimLe_fin_unitInterval n (PolishSpaces.coveringDimLe_of_isClosedEmbedding
    (isClosedEmbedding_blockEmbed n) hn)

end BouquetOfCubes

/-! ### 5. `RigidRP2`: rigid attachment on `RealProjectivePlane` (`5450`, `5452`) -/

/-- Removing any single point from `RealProjectivePlane` leaves a preconnected subspace. -/
theorem realProjectivePlane_isPreconnected_compl (p : RealProjectivePlane) :
    IsPreconnected ({p}ᶜ : Set RealProjectivePlane) := by
  let e₀ : EuclideanSpace ℝ (Fin 3) := WithLp.toLp 2 ![1, 0, 0]
  have he₀ : e₀ ≠ 0 := fun h ↦ by
    have := congrArg (fun v : EuclideanSpace ℝ (Fin 3) ↦ v 0) h
    norm_num [e₀] at this
  let p₀ : RealProjectivePlane := Projectivization.mk ℝ e₀ he₀
  have hp₀ : IsPreconnected ({p₀}ᶜ : Set RealProjectivePlane) := by
    let v : ℝ × ℝ → EuclideanSpace ℝ (Fin 3) :=
      fun q ↦ (EuclideanSpace.equiv (Fin 3) ℝ).symm ![q.1, Real.cos q.2, Real.sin q.2]
    have hv_ne : ∀ q : ℝ × ℝ, v q ≠ 0 := fun q h ↦ by
      have h1 : Real.cos q.2 = 0 := congrArg (fun w : EuclideanSpace ℝ (Fin 3) ↦ w 1) h
      have h2 : Real.sin q.2 = 0 := congrArg (fun w : EuclideanSpace ℝ (Fin 3) ↦ w 2) h
      have hsq := Real.sin_sq_add_cos_sq q.2
      rw [h1, h2] at hsq; norm_num at hsq
    let φ : ℝ × ℝ → RealProjectivePlane := fun q ↦ Projectivization.mk ℝ (v q) (hv_ne q)
    have hv_cont : Continuous v :=
      (EuclideanSpace.equiv (Fin 3) ℝ).symm.continuous.comp (continuous_pi fun i ↦ by
        fin_cases i
        · exact continuous_fst
        · exact Real.continuous_cos.comp continuous_snd
        · exact Real.continuous_sin.comp continuous_snd)
    have hφ_cont : Continuous φ :=
      continuous_quotient_mk'.comp (hv_cont.subtype_mk hv_ne)
    have hrange : range φ = ({p₀}ᶜ : Set RealProjectivePlane) := by
      ext q
      simp only [mem_range, mem_compl_iff, mem_singleton_iff]
      constructor
      · rintro ⟨⟨t, θ⟩, rfl⟩ hEq
        obtain ⟨c, hc⟩ := (Projectivization.mk_eq_mk_iff ℝ (v (t, θ)) e₀ (hv_ne _) he₀).1 hEq
        have h1 : (c : ℝ) * 0 = Real.cos θ := by
          have := congrArg (fun w : EuclideanSpace ℝ (Fin 3) ↦ w 1) hc
          simpa [v, e₀] using this
        have h2 : (c : ℝ) * 0 = Real.sin θ := by
          have := congrArg (fun w : EuclideanSpace ℝ (Fin 3) ↦ w 2) hc
          simpa [v, e₀] using this
        have hsq := Real.sin_sq_add_cos_sq θ
        rw [← h1, ← h2] at hsq; norm_num at hsq
      · intro hqp₀
        induction q using Projectivization.ind with
        | h w hw =>
          have hyz : w 1 ≠ 0 ∨ w 2 ≠ 0 := by
            by_contra hall; push Not at hall
            have hw0 : w 0 ≠ 0 := fun h0 ↦ hw (PiLp.ext fun i ↦ by
              fin_cases i <;> simp [h0, hall.1, hall.2])
            apply hqp₀
            rw [Projectivization.mk_eq_mk_iff]
            refine ⟨Units.mk0 (w 0) hw0, PiLp.ext fun i ↦ ?_⟩
            fin_cases i <;> simp [e₀, hall.1, hall.2]
          set r : ℝ := Real.sqrt (w 1 ^ 2 + w 2 ^ 2)
          have hrpos : 0 < r := Real.sqrt_pos.2 (by
            rcases hyz with h1 | h2
            · positivity
            · positivity)
          have hnorm : (w 1 / r) ^ 2 + (w 2 / r) ^ 2 = 1 := by
            have hr2 : r ^ 2 = w 1 ^ 2 + w 2 ^ 2 := Real.sq_sqrt (by positivity)
            field_simp [hrpos.ne']
            linarith
          let z : ℂ := ⟨w 1 / r, w 2 / r⟩
          have hz_norm : ‖z‖ = 1 := by
            rw [Complex.norm_def, Complex.normSq_apply]
            change Real.sqrt ((w 1 / r) * (w 1 / r) + (w 2 / r) * (w 2 / r)) = 1
            rw [← sq, ← sq, hnorm, Real.sqrt_one]
          refine ⟨(w 0 / r, Complex.arg z), ?_⟩
          rw [Projectivization.mk_eq_mk_iff]
          refine ⟨Units.mk0 r⁻¹ (inv_ne_zero hrpos.ne'), PiLp.ext fun i ↦ ?_⟩
          have hcos : Real.cos (Complex.arg z) = w 1 / r := by
            have := Complex.cos_arg (show z ≠ 0 by intro h; simp [h] at hz_norm)
            simpa only [Fin.isValue, hz_norm, div_one] using this
          have hsin : Real.sin (Complex.arg z) = w 2 / r := by
            have := Complex.sin_arg z
            simpa only [Fin.isValue, hz_norm, div_one] using this
          fin_cases i
          · simp only [Units.smul_mk0, Fin.zero_eta, Fin.isValue, PiLp.smul_apply, smul_eq_mul,
              PiLp.continuousLinearEquiv_symm_apply, div_eq_inv_mul, Matrix.cons_val_zero, v]
          · simp only [Units.smul_mk0, Fin.mk_one, Fin.isValue, PiLp.smul_apply, smul_eq_mul,
              PiLp.continuousLinearEquiv_symm_apply, div_eq_inv_mul, hcos, Matrix.cons_val_one,
              Matrix.cons_val_zero, v]
          · simp only [Units.smul_mk0, Fin.reduceFinMk, PiLp.smul_apply, Fin.isValue, smul_eq_mul,
              PiLp.continuousLinearEquiv_symm_apply, div_eq_inv_mul, hsin, Matrix.cons_val, v]
    rw [← hrange]
    exact isPreconnected_range hφ_cont
  have _ : HomogeneousSpace RealProjectivePlane := realProjectivePlane_homogeneous
  obtain ⟨h, hh⟩ := HomogeneousSpace.out p₀ p
  have himg : h '' ({p₀}ᶜ : Set RealProjectivePlane) = {p}ᶜ := by
    ext q
    simp only [mem_image, mem_compl_iff, mem_singleton_iff]
    constructor
    · rintro ⟨x, hx, rfl⟩ hqp
      exact hx (h.injective (hqp.trans hh.symm))
    · intro hqp
      exact ⟨h.symm q, fun h0 ↦ hqp (by rw [← h.apply_symm_apply q, h0, hh]), h.apply_symm_apply q⟩
  rw [← himg]
  exact hp₀.image h h.continuous.continuousOn

/-- Existence of an injective dense sequence in `RealProjectivePlane`. -/
theorem exists_rp2DenseSeq :
    ∃ d : ℕ → RealProjectivePlane, Injective d ∧ Dense (range d) := by
  have _ : CompactSpace RealProjectivePlane := RealProjectivePlane.compactSpace
  have _ : MetrizableSpace RealProjectivePlane := RealProjectivePlane.metrizableSpace
  have _ : SecondCountableTopology RealProjectivePlane := inferInstance
  have _ : Infinite RealProjectivePlane :=
    not_finite_iff_infinite.1 RealProjectivePlane.not_finite
  exact exists_dense_injection

/-- A chosen injective dense sequence in `RealProjectivePlane`. -/
def rp2DenseSeq : ℕ → RealProjectivePlane := exists_rp2DenseSeq.choose

/-- `RigidRP2`: the rigid dendrite attachment over `RealProjectivePlane`. -/
abbrev RigidRP2 : Type := RigidAttachment RealProjectivePlane rp2DenseSeq

namespace RigidRP2

/-- `RigidRP2` is Polish. -/
theorem polishSpace : PolishSpace RigidRP2 := by
  have _ : CompactSpace RealProjectivePlane := RealProjectivePlane.compactSpace
  have _ : MetrizableSpace RealProjectivePlane := RealProjectivePlane.metrizableSpace
  let _ := metrizableSpaceMetric RealProjectivePlane
  exact RigidAttachment.polishSpace

/-- `RigidRP2` is completely metrizable. -/
theorem isCompletelyMetrizableSpace : IsCompletelyMetrizableSpace RigidRP2 :=
  have _ := polishSpace; inferInstance

/-- `RigidRP2` is separable. -/
theorem separableSpace : SeparableSpace RigidRP2 :=
  have _ := polishSpace; inferInstance

/-- `RigidRP2` has the fixed-point property. -/
theorem fixedPointProperty : FixedPointProperty RigidRP2 := by
  have _ : CompactSpace RealProjectivePlane := RealProjectivePlane.compactSpace
  have _ : MetrizableSpace RealProjectivePlane := RealProjectivePlane.metrizableSpace
  have _ : FixedPointProperty RealProjectivePlane := realProjectivePlane_fixedPointProperty
  exact RigidAttachment.fixedPointProperty

/-- `RigidRP2` is connected. -/
theorem preconnectedSpace : PreconnectedSpace RigidRP2 :=
  have _ : FixedPointProperty RigidRP2 := fixedPointProperty
  fixedPointProperty_preconnected

/-- `RigidRP2` is rigid. -/
theorem rigidSpace : RigidSpace RigidRP2 := by
  have _ : MetrizableSpace RealProjectivePlane := RealProjectivePlane.metrizableSpace
  have _ : PathPreconnectedSpace RealProjectivePlane := RealProjectivePlane.pathPreconnectedSpace
  have _ : PreconnectedSpace RealProjectivePlane := inferInstance
  exact RigidAttachment.rigidSpace realProjectivePlane_isPreconnected_compl
    exists_rp2DenseSeq.choose_spec.1 exists_rp2DenseSeq.choose_spec.2

/-- `RigidRP2` is not contractible. -/
theorem not_contractibleSpace : ¬ContractibleSpace RigidRP2 :=
  rigidAttachment_not_contractible realProjectivePlane_not_contractible

/-- `RigidRP2` is not totally path-disconnected. -/
theorem not_totallyPathDisconnectedSpace : ¬TotallyPathDisconnectedSpace RigidRP2 := by
  refine rigidAttachment_not_totallyPathDisconnected fun h ↦ ?_
  have _ : PathPreconnectedSpace RealProjectivePlane :=
    RealProjectivePlane.pathPreconnectedSpace
  have _ : Infinite RealProjectivePlane :=
    not_finite_iff_infinite.1 RealProjectivePlane.not_finite
  obtain ⟨a, b, hab⟩ := exists_pair_ne RealProjectivePlane
  exact hab (h.eq_of_joined a b (PathPreconnectedSpace.joined a b))

end RigidRP2

end TopologyByExample.OpenProblems.Solutions.Sweep30F2Witnesses

end
end _Consolidated_001
