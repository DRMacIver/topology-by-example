/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CollapsedErdosInfinity
public import TopologyByExample.Spaces.CompleteErdosInfinityHomeomorphisms
import Mathlib.Tactic.TypeStar

/-!
# Compact-open composition on the collapsed Erdős dispersion space

A homeomorphism fixing every point of the collapsed set descends to the collapse. The collapsed
set is closed and discrete and contains the point at infinity, so its other points have bounded
norm. Conditional coordinate swaps restricted to points with many coordinates equal to one
therefore fix the collapsed set, and the composition argument for the complete Erdős dispersion
space goes through: composition in `Homeo(X)` is not continuous for the compact-open topology.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology Metric
open scoped lp ENNReal

namespace TopologyByExample

namespace Collapse

variable {X : Type*} [TopologicalSpace X] {A : Set X}

omit [TopologicalSpace X] in
/-- A map sending `A` into `A` respects the collapsing relation. -/
theorem rel_of_mapsTo {h : X → X} (hA : MapsTo h A A) :
    ∀ x y, collapseSetoid A x y → collapseSetoid A (h x) (h y) := by
  intro x y hxy
  change x = y ∨ (x ∈ A ∧ y ∈ A) at hxy
  change h x = h y ∨ (h x ∈ A ∧ h y ∈ A)
  rcases hxy with rfl | ⟨hx, hy⟩
  · exact Or.inl rfl
  · exact Or.inr ⟨hA hx, hA hy⟩

/-- A homeomorphism fixing every point of `A` descends to the collapse `X / A`. -/
def homeomorphOfFix (h : X ≃ₜ X) (hA : ∀ a ∈ A, h a = a) : Collapse A ≃ₜ Collapse A where
  toFun := Quotient.map' h (rel_of_mapsTo (by intro a ha; rw [hA a ha]; exact ha))
  invFun := Quotient.map' h.symm (rel_of_mapsTo (by
    intro a ha; rw [h.symm_apply_eq.mpr (hA a ha).symm]; exact ha))
  left_inv z := by
    obtain ⟨x, rfl⟩ := Quotient.mk''_surjective z
    rw [Quotient.map'_mk'', Quotient.map'_mk'', h.symm_apply_apply]
  right_inv z := by
    obtain ⟨x, rfl⟩ := Quotient.mk''_surjective z
    rw [Quotient.map'_mk'', Quotient.map'_mk'', h.apply_symm_apply]
  continuous_toFun := h.continuous.quotient_map' _
  continuous_invFun := h.symm.continuous.quotient_map' _

/-- The descended homeomorphism acts on classes through representatives. -/
@[simp] theorem homeomorphOfFix_mk (h : X ≃ₜ X) (hA : ∀ a ∈ A, h a = a) (x : X) :
    homeomorphOfFix h hA (mk A x) = mk A (h x) := rfl

end Collapse

namespace CollapsedErdosInfinity

open CompleteErdosSpace CompleteErdosInfinity

/-- The points of the collapsed set other than infinity are bounded away from infinity. -/
theorem exists_le_dist_point :
    ∃ r > 0, ∀ s ∈ collapsedSet, s ≠ point → r ≤ dist s point := by
  obtain ⟨U, hU, hUS⟩ := isDiscrete_iff_forall_mem_exists_isOpen.mp collapsedSet_spec.2.2.2.2
    point collapsedSet_spec.1
  obtain ⟨r, hr, hball⟩ := Metric.isOpen_iff.mp hU point (by
    have : point ∈ U ∩ collapsedSet := by rw [hUS]; rfl
    exact this.1)
  refine ⟨r, hr, fun s hs hsp ↦ ?_⟩
  by_contra hlt
  have : s ∈ U ∩ collapsedSet := ⟨hball (mem_ball.mpr (lt_of_not_ge hlt)), hs⟩
  rw [hUS] at this
  exact hsp this

/-- The composite of the two swaps moves the framed point far away. -/
private theorem far (M i j : ℕ) (hMi : M < i) (_hij : i < j)
    (g f : CompleteErdosSpace ≃ₜ CompleteErdosSpace)
    (hg : ∀ k, (g (framedPoint M)).val k = (framedPoint M).val (Equiv.swap i j k))
    (hf : ∀ k, (f (g (framedPoint M))).val k = (g (framedPoint M)).val (Equiv.swap 0 j k))
    (hng : ‖(g (framedPoint M)).val‖ = ‖(framedPoint M).val‖)
    (hnf : ‖(f (g (framedPoint M))).val‖ = ‖(g (framedPoint M)).val‖) :
    dist (ofErdos (framedPoint M)) point ^ 2 / 2 ≤
      dist (ofErdos (f (g (framedPoint M)))) (ofErdos (framedPoint M)) := by
  have hnorm : ‖(f (g (framedPoint M))).val‖ = ‖(framedPoint M).val‖ := hnf.trans hng
  rw [dist_ofErdos_of_norm_eq hnorm]
  have hh : NormInfinity.height (f (g (framedPoint M))).val =
      dist (ofErdos (framedPoint M)) point := by
    rw [dist_ofErdos_point, NormInfinity.height, hnorm]
  rw [hh]
  have hw0 : (f (g (framedPoint M))).val 0 = (1 / 2 : ℝ) ^ i := by
    rw [hf, Equiv.swap_apply_left, hg, Equiv.swap_apply_right, framedPoint_apply,
      ite_eq_right (by omega)]
  have ha : (1 / 2 : ℝ) ^ i ≤ 1 / 2 := by
    calc (1 / 2 : ℝ) ^ i ≤ (1 / 2) ^ 1 := pow_le_pow_of_le_one (by norm_num) (by norm_num)
          (by omega)
      _ = 1 / 2 := pow_one _
  have hcoord : 1 / 2 ≤ dist (f (g (framedPoint M))) (framedPoint M) := by
    have h := lp.norm_apply_le_norm (by norm_num : (2 : ℝ≥0∞) ≠ 0)
      ((f (g (framedPoint M))).val - (framedPoint M).val) 0
    have hx0 : (framedPoint M).val 0 = 1 := by simp
    simp only [lp.coeFn_sub, Pi.sub_apply, hw0, hx0, Real.norm_eq_abs] at h
    rw [abs_sub_comm, abs_of_nonneg (by linarith)] at h
    have hd : dist (f (g (framedPoint M))) (framedPoint M) =
        ‖(f (g (framedPoint M))).val - (framedPoint M).val‖ :=
      dist_eq_norm (f (g (framedPoint M))).val (framedPoint M).val
    rw [hd]
    linarith
  have : 0 ≤ dist (ofErdos (framedPoint M)) point ^ 2 := sq_nonneg _
  nlinarith

/-- Near infinity the tested compact sets impose a uniform condition. -/
private theorem exists_radius_near_point
    {P : Set (Set CollapsedErdosInfinity × Set CollapsedErdosInfinity)} (hP : P.Finite)
    (hPp : ∀ p ∈ P, IsCompact p.1 ∧ IsOpen p.2 ∧ p.1 ⊆ p.2) :
    ∃ ρ > 0, ∀ p ∈ P, ∀ z ∈ Collapse.mk collapsedSet ⁻¹' p.1, dist z point < ρ →
      ∀ w, dist w point < ρ → Collapse.mk collapsedSet w ∈ p.2 := by
  let q := Collapse.mk collapsedSet
  have hev : ∀ p ∈ P, ∀ᶠ ρ in 𝓝[>] (0 : ℝ), ∀ z ∈ q ⁻¹' p.1, dist z point < ρ →
      ∀ w, dist w point < ρ → q w ∈ p.2 := by
    intro p hp
    obtain ⟨hK, hU, hKU⟩ := hPp p hp
    by_cases hpU : q point ∈ p.2
    · obtain ⟨ρ₀, hρ₀, hb⟩ := Metric.isOpen_iff.mp (hU.preimage Collapse.continuous_mk)
        point hpU
      filter_upwards [Ioo_mem_nhdsGT hρ₀] with ρ hρ z _ _ w hw
      exact hb (mem_ball.mpr (hw.trans hρ.2))
    · have hpK : point ∉ q ⁻¹' p.1 := fun h ↦ hpU (hKU h)
      obtain ⟨ρ₀, hρ₀, hb⟩ := Metric.isOpen_iff.mp
        ((hK.isClosed.preimage Collapse.continuous_mk).isOpen_compl) point hpK
      filter_upwards [Ioo_mem_nhdsGT hρ₀] with ρ hρ z hz hzρ
      exact absurd hz (hb (mem_ball.mpr (dist_comm z point ▸ hzρ.trans hρ.2)))
  obtain ⟨ρ, hρ, hρ0⟩ := (((hP.eventually_all).mpr hev).and self_mem_nhdsWithin).exists
  exact ⟨ρ, hρ0, hρ⟩

/-- Finitely many compact sets inside open sets have a common margin. -/
private theorem exists_uniform_margin {α ι : Type*} [MetricSpace α] {P : Set ι}
    (hP : P.Finite) (Q U : ι → Set α) (hQ : ∀ p ∈ P, IsCompact (Q p))
    (hU : ∀ p ∈ P, IsOpen (U p)) (hQU : ∀ p ∈ P, Q p ⊆ U p) :
    ∃ η > 0, ∀ p ∈ P, ∀ z ∈ Q p, ∀ w, dist w z < η → w ∈ U p := by
  have hev : ∀ p ∈ P, ∀ᶠ η in 𝓝[>] (0 : ℝ), ∀ z ∈ Q p, ∀ w, dist w z < η → w ∈ U p := by
    intro p hp
    obtain ⟨δ, hδ, hth⟩ := (hQ p hp).exists_thickening_subset_open (hU p hp) (hQU p hp)
    filter_upwards [Ioo_mem_nhdsGT hδ] with η hη z hz w hw
    exact hth (Metric.mem_thickening_iff.mpr ⟨z, hz, hw.trans hη.2⟩)
  obtain ⟨η, hη, hη0⟩ := (((hP.eventually_all).mpr hev).and self_mem_nhdsWithin).exists
  exact ⟨η, hη0, hη⟩

/-- The collapsed Erdős dispersion space does not have a compact-open topological
homeomorphism group: composition is discontinuous. -/
theorem not_compactOpenHomeoGroup : ¬ CompactOpenHomeoGroup CollapsedErdosInfinity := by
  let q := Collapse.mk collapsedSet
  have hSc : IsClosed collapsedSet := collapsedSet_spec.2.2.2.1
  -- A frame avoiding the collapsed set.
  obtain ⟨r, hr, hrS⟩ := exists_le_dist_point
  set M := ⌈(1 / r) ^ 2⌉₊ + 1 with hM
  have hframe (c : CompleteErdosSpace) (hc : ofErdos c ∈ collapsedSet) :
      c ∉ prefixFrame M := by
    intro hcF
    have h1 := le_norm_sq_of_mem_prefixFrame hcF
    have h2 := hrS _ hc (ofErdos_ne_point c)
    rw [dist_ofErdos_point] at h2
    have hn : ‖c.val‖ ≤ 1 / r := by
      have := (le_inv_comm₀ hr (by positivity)).mp h2
      rw [one_div]
      linarith
    have h3 : ‖c.val‖ ^ 2 ≤ (1 / r) ^ 2 := pow_le_pow_left₀ (norm_nonneg _) hn 2
    have h4 : (1 / r) ^ 2 ≤ ⌈(1 / r) ^ 2⌉₊ := Nat.le_ceil _
    have h5 : (M : ℝ) = ⌈(1 / r) ^ 2⌉₊ + 1 := by rw [hM]; push_cast; ring
    linarith
  have hfixS (T : CompleteErdosSpace ≃ₜ CompleteErdosSpace) (hn : ∀ x, ‖(T x).val‖ = ‖x.val‖)
      (hT : ∀ c, c ∉ prefixFrame M → T c = c) : ∀ s ∈ collapsedSet, extend T hn s = s := by
    intro s hs
    obtain rfl | ⟨c, rfl⟩ := eq_point_or_mem_range s
    · exact extend_point T hn
    · rw [extend_ofErdos, hT c (hframe c hs)]
  -- The base point and the target neighbourhood.
  set x₀ := framedPoint M with hx₀
  have hx₀S : ofErdos x₀ ∉ collapsedSet := fun h ↦ hframe x₀ h (framedPoint_mem_prefixFrame M)
  set h₀ := dist (ofErdos x₀) point with hh₀
  have hh₀pos : 0 < h₀ := dist_pos.mpr (ofErdos_ne_point x₀)
  obtain ⟨r₁, hr₁, hball₁⟩ := Metric.isOpen_iff.mp hSc.isOpen_compl _ hx₀S
  set rW := min r₁ (h₀ ^ 2 / 2) with hrW
  have hrW : 0 < rW := lt_min hr₁ (by positivity)
  have hdisj : Disjoint (ball (ofErdos x₀) rW) collapsedSet := by
    rw [disjoint_left]
    intro z hz hzS
    exact hball₁ (ball_subset_ball (min_le_left _ _) hz) hzS
  have hWo : IsOpen (q '' ball (ofErdos x₀) rW) :=
    Collapse.isOpen_image_mk isOpen_ball fun z hz hzS ↦ absurd hzS (hdisj.notMem_of_mem_left hz)
  refine HomeoGroups.not_compactOpenHomeoGroup_of_composition (q (ofErdos x₀)) hWo
    ⟨ofErdos x₀, mem_ball_self hrW, rfl⟩ ?_
  intro P hP hPp
  -- Points of the tested compact sets close to infinity.
  obtain ⟨ρ, hρ0, hρ⟩ := exists_radius_near_point hP hPp
  -- The saturated open set where the swaps are harmless.
  let B : Set CompleteErdosInfinity :=
    {z | dist z point < ρ} ∪ ofErdos '' (prefixFrame M)ᶜ
  have hBo : IsOpen B := (isOpen_lt (continuous_id.dist continuous_const) continuous_const).union
    (isOpenEmbedding_ofErdos.isOpenMap _ (isClopen_prefixFrame M).isClosed.isOpen_compl)
  have hSB : collapsedSet ⊆ B := by
    intro s hs
    obtain rfl | ⟨c, rfl⟩ := eq_point_or_mem_range s
    · left
      change dist point point < ρ
      rw [dist_self]
      exact hρ0
    · exact Or.inr ⟨c, hframe c hs, rfl⟩
  have hqB : IsOpen (q '' B) := Collapse.isOpen_image_mk hBo fun _ _ _ ↦ hSB
  have hqBpre : q ⁻¹' (q '' B) = B := Collapse.preimage_image_mk_of_subset hSB
  -- The remaining compact parts.
  let e : ↥(collapsedSetᶜ) → CollapsedErdosInfinity := fun z ↦ q z.val
  have he := Collapse.isOpenEmbedding_compl hSc
  let Q : Set CollapsedErdosInfinity × Set CollapsedErdosInfinity → Set CompleteErdosInfinity :=
    fun p ↦ Subtype.val '' (e ⁻¹' (p.1 \ q '' B))
  have hQc : ∀ p ∈ P, IsCompact (Q p) := by
    intro p hp
    apply IsCompact.image _ continuous_subtypeVal
    apply he.isInducing.isCompact_preimage' ((hPp p hp).1.diff hqB)
    rw [Collapse.range_compl collapsedSet_spec.1]
    rintro y ⟨_, hyB⟩ rfl
    exact hyB ⟨point, Or.inl (by simpa using hρ0), rfl⟩
  have hQU : ∀ p ∈ P, Q p ⊆ q ⁻¹' p.2 := by
    rintro p hp _ ⟨z, hz, rfl⟩
    exact (hPp p hp).2.2 hz.1
  have hQ : ∀ p ∈ P, ∀ z ∈ q ⁻¹' p.1, z ∉ B → z ∈ Q p := by
    intro p _ z hz hzB
    have hzS : z ∉ collapsedSet := fun h ↦ hzB (hSB h)
    refine ⟨⟨z, hzS⟩, ⟨hz, fun h ↦ hzB ?_⟩, rfl⟩
    rw [← hqBpre]
    exact h
  have hQB : ∀ p ∈ P, ∀ z ∈ Q p, z ∉ B := by
    rintro p _ _ ⟨z, hz, rfl⟩ hzB
    exact hz.2 ⟨z.val, hzB, rfl⟩
  -- A uniform margin around the compact parts.
  obtain ⟨η, hη0, hη⟩ := exists_uniform_margin hP Q (fun p ↦ q ⁻¹' p.2) hQc
    (fun p hp ↦ (hPp p hp).2.1.preimage Collapse.continuous_mk) hQU
  -- The compact family of original points whose coordinates must be small.
  let C : Set CompleteErdosSpace := ⋃ p ∈ P, ofErdos ⁻¹' Q p
  have hC : IsCompact C := by
    apply hP.isCompact_biUnion
    intro p hp
    apply isOpenEmbedding_ofErdos.isInducing.isCompact_preimage' (hQc p hp)
    intro z hz
    obtain hzp | hr := eq_point_or_mem_range z
    · refine absurd (Or.inl ?_) (hQB p hp z hz)
      change dist z point < ρ
      rw [hzp, dist_self]
      exact hρ0
    · exact hr
  have hCmem : ∀ p ∈ P, ∀ c, ofErdos c ∈ Q p → c ∈ C := fun p hp c hc ↦
    mem_iUnion₂.mpr ⟨p, hp, hc⟩
  -- The coordinates.
  obtain ⟨n, hn⟩ := exists_pow_lt_of_lt_one (show 0 < η / 2 by positivity)
    (show (1 / 2 : ℝ) < 1 by norm_num)
  set i := n + M + 1 with hi
  set a : ℝ := (1 / 2) ^ i with ha
  have ha_pos : 0 < a := by positivity
  have ha_le : a ≤ 1 := pow_le_one₀ (by norm_num) (by norm_num)
  have ha_lt : a < η / 2 := by
    calc a ≤ (1 / 2) ^ n := pow_le_pow_of_le_one (by norm_num) (by norm_num) (by omega)
      _ < η / 2 := hn
  obtain ⟨N, hN⟩ := exists_coordinate_lt_of_isCompact hC (show 0 < a / 2 by positivity)
  set j := max N (i + 1) with hj
  have hij : i < j := by omega
  have hMi : M < i := by omega
  let g₀ := frameSwap i j i j (prefixFrame M) (isClopen_prefixFrame M)
    (fun _ hx ↦ permute_mem_prefixFrame (Or.inr hMi) (Or.inr (by omega)) hx)
  let f₀ := frameSwap 0 j 0 i (prefixFrame M) (isClopen_prefixFrame M)
    (fun _ hx ↦ permute_mem_prefixFrame (Or.inl rfl) (Or.inr (by omega)) hx)
  let gZ := extend g₀ norm_frameSwap
  let fZ := extend f₀ norm_frameSwap
  have hgS := hfixS g₀ norm_frameSwap fun _ hc ↦ frameSwap_of_notMem_frame hc
  have hfS := hfixS f₀ norm_frameSwap fun _ hc ↦ frameSwap_of_notMem_frame hc
  -- Common part of the two compact-open checks.
  have hcheck (T : CompleteErdosSpace ≃ₜ CompleteErdosSpace) (hn : ∀ x, ‖(T x).val‖ = ‖x.val‖)
      (hT : ∀ c, c ∉ prefixFrame M → T c = c)
      (hQT : ∀ p ∈ P, ∀ c, ofErdos c ∈ Q p → q (ofErdos (T c)) ∈ p.2) (p) (hp : p ∈ P) :
      MapsTo (Collapse.homeomorphOfFix (extend T hn) (hfixS T hn hT)) p.1 p.2 := by
    intro y hy
    obtain ⟨z, rfl⟩ := Collapse.surjective_mk y
    rw [Collapse.homeomorphOfFix_mk]
    change q (extend T hn z) ∈ p.2
    by_cases hzB : z ∈ B
    · rcases hzB with hzρ | ⟨c, hc, rfl⟩
      · exact hρ p hp z hy hzρ _ ((dist_extend_point T hn z).trans_lt hzρ)
      · rw [extend_ofErdos, hT c hc]
        exact (hPp p hp).2.2 hy
    · have hzQ := hQ p hp z hy hzB
      obtain rfl | ⟨c, rfl⟩ := eq_point_or_mem_range z
      · exact absurd (Or.inl (by simpa using hρ0)) hzB
      · rw [extend_ofErdos]
        exact hQT p hp c hzQ
  refine ⟨Collapse.homeomorphOfFix gZ hgS, Collapse.homeomorphOfFix fZ hfS, ?_, ?_, ?_⟩
  · intro p hp
    refine hcheck g₀ norm_frameSwap (fun _ hc ↦ frameSwap_of_notMem_frame hc) ?_ p hp
    intro p hp c hc
    apply hη p hp _ hc
    rw [← extend_ofErdos g₀ norm_frameSwap, dist_extend_ofErdos]
    have h1 := dist_frameSwap_le i j i j (prefixFrame M) (isClopen_prefixFrame M)
      (fun _ hx ↦ permute_mem_prefixFrame (Or.inr hMi) (Or.inr (by omega)) hx) c
    have h2 : |(1 / 2 : ℝ) ^ i - (1 / 2) ^ j| ≤ a := by
      rw [abs_of_nonneg (sub_nonneg.mpr (pow_le_pow_of_le_one (by norm_num) (by norm_num)
        hij.le))]
      have : (0 : ℝ) ≤ (1 / 2) ^ j := by positivity
      linarith
    have h3 := dist_point_le_one (ofErdos c)
    have h4 : dist (ofErdos c) point ^ 2 ≤ 1 := by
      have := dist_nonneg (x := ofErdos c) (y := point); nlinarith
    have h5 := dist_nonneg (x := g₀ c) (y := c)
    change dist (ofErdos c) point ^ 2 * dist (g₀ c) c < η
    nlinarith
  · intro p hp
    refine hcheck f₀ norm_frameSwap (fun _ hc ↦ frameSwap_of_notMem_frame hc) ?_ p hp
    intro p hp c hc
    have hcC := hCmem p hp c hc
    have hsmall := hN c hcC j (le_max_left _ _)
    have hng : c ∉ swapGuard 0 j ((1 / 2 : ℝ) ^ 0) ((1 / 2 : ℝ) ^ i) := by
      rintro (⟨_, h2⟩ | ⟨_, h2⟩)
      · rw [h2, ← ha, abs_of_pos ha_pos] at hsmall
        linarith
      · rw [h2, pow_zero, abs_one] at hsmall
        linarith
    change q (ofErdos (f₀ c)) ∈ p.2
    rw [frameSwap_of_notMem hng]
    exact hQU p hp hc
  · -- The composite moves the base point far away.
    have hx₀F : x₀ ∈ prefixFrame M := framedPoint_mem_prefixFrame M
    have hgx : x₀ ∈ swapGuard i j ((1 / 2 : ℝ) ^ i) ((1 / 2 : ℝ) ^ j) := by
      left
      rw [hx₀, framedPoint_apply, framedPoint_apply, ite_eq_right (by omega),
        ite_eq_right (by omega)]
      exact ⟨rfl, rfl⟩
    have hg (k : ℕ) : (g₀ x₀).val k = x₀.val (Equiv.swap i j k) :=
      frameSwap_apply_of_mem hgx hx₀F k
    have hgF : g₀ x₀ ∈ prefixFrame M := by
      intro k hk1 hkM
      rw [hg, Equiv.swap_apply_of_ne_of_ne (by omega) (by omega)]
      exact hx₀F k hk1 hkM
    have hfx : g₀ x₀ ∈ swapGuard 0 j ((1 / 2 : ℝ) ^ 0) ((1 / 2 : ℝ) ^ i) := by
      left
      rw [hg, hg, Equiv.swap_apply_of_ne_of_ne (by omega) (by omega), Equiv.swap_apply_right,
        hx₀, framedPoint_apply, framedPoint_apply, ite_eq_left (by omega), ite_eq_right (by omega),
        pow_zero]
      exact ⟨rfl, rfl⟩
    have hf (k : ℕ) : (f₀ (g₀ x₀)).val k = (g₀ x₀).val (Equiv.swap 0 j k) :=
      frameSwap_apply_of_mem hfx hgF k
    have hfar := far M i j hMi hij g₀ f₀ hg hf (norm_frameSwap _) (norm_frameSwap _)
    rintro ⟨z, hz, hzq⟩
    have hzS : z ∉ collapsedSet := hdisj.notMem_of_mem_left hz
    change q z = q (fZ (gZ (ofErdos x₀))) at hzq
    have hzeq := Collapse.eq_of_mk_eq_mk_of_notMem hzq hzS
    rw [show fZ (gZ (ofErdos x₀)) = ofErdos (f₀ (g₀ x₀)) by simp [fZ, gZ]] at hzeq
    rw [hzeq, mem_ball] at hz
    have : rW ≤ h₀ ^ 2 / 2 := min_le_right _ _
    linarith

end CollapsedErdosInfinity

end TopologyByExample
