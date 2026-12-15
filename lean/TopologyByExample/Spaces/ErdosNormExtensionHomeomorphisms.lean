/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ErdosNormExtension
public import TopologyByExample.Spaces.CompleteErdosSpaceSwaps
public import TopologyByExample.Theorems.UniformCompositionHomeoGroups

/-!
# Compact-open composition on the Erdős norm-graph extension

A norm-preserving homeomorphism of complete dyadic Erdős space that is the identity near the
adjoined point extends to the norm-graph extension. Conditional coordinate swaps are of this
kind, and they show that composition in `Homeo(X)` is not continuous for the compact-open
topology.

Let `x` have coordinates `(1 / 2) ^ n`. A swap of two far coordinates `i < j` of `x` leaves the
first coordinates and the norm of every point unchanged, so it is close to the identity in the
product uniformity. A second swap exchanges the coordinates `0` and `j` exactly on the points
whose values there are `1` and `(1 / 2) ^ i`; for `j` far enough out it fixes a prescribed
compact set. The composite replaces the first coordinate `1` of `x` by `(1 / 2) ^ i`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology
open scoped lp ENNReal Uniformity

namespace TopologyByExample.ErdosNormExtension

open CompleteErdosSpace

/-- An entourage of `(ℕ → ℝ) × ℝ` contains every pair agreeing in the second component and in
all sufficiently early coordinates. -/
theorem exists_cylinder_subset_of_mem_uniformity {V : Set (((ℕ → ℝ) × ℝ) × ((ℕ → ℝ) × ℝ))}
    (hV : V ∈ 𝓤 ((ℕ → ℝ) × ℝ)) :
    ∃ N, ∀ p q : (ℕ → ℝ) × ℝ, (∀ n < N, p.1 n = q.1 n) → p.2 = q.2 → (p, q) ∈ V := by
  let A : ℕ → Set (((ℕ → ℝ) × ℝ) × ((ℕ → ℝ) × ℝ)) :=
    fun N ↦ {pq | (∀ n < N, pq.1.1 n = pq.2.1 n) ∧ pq.1.2 = pq.2.2}
  have hA : Antitone A := fun N M hNM pq hpq ↦ ⟨fun n hn ↦ hpq.1 n (by omega), hpq.2⟩
  have hdiag {β : Type} [UniformSpace β]
      (h : ((ℕ → ℝ) × ℝ) × ((ℕ → ℝ) × ℝ) → β × β) (S : Set (((ℕ → ℝ) × ℝ) × ((ℕ → ℝ) × ℝ)))
      (hS : ∀ pq ∈ S, (h pq).1 = (h pq).2) : 𝓟 S ≤ comap h (𝓤 β) := by
    intro s hs
    obtain ⟨U, hU, hUs⟩ := mem_comap.mp hs
    apply mem_principal.mpr
    intro pq hpq
    apply hUs
    change h pq ∈ U
    rw [← Prod.mk.eta (p := h pq), hS pq hpq]
    exact refl_mem_uniformity hU
  have hle : (⨅ N, 𝓟 (A N)) ≤ 𝓤 ((ℕ → ℝ) × ℝ) := by
    rw [uniformity_prod, Pi.uniformity]
    refine le_inf ?_ ?_
    · rw [comap_iInf]
      refine le_iInf fun i ↦ ?_
      rw [comap_comap]
      exact iInf_le_of_le (i + 1) (hdiag _ _ fun pq hpq ↦ hpq.1 i (by omega))
    · exact iInf_le_of_le 0 (hdiag _ _ fun pq hpq ↦ hpq.2)
  obtain ⟨N, -, hN⟩ := (hasBasis_iInf_principal hA.directed_ge).mem_iff.mp (hle hV)
  exact ⟨N, fun p q h1 h2 ↦ hN ⟨h1, h2⟩⟩

/-- The original points are embedded in the extension. -/
theorem isEmbedding_ofErdos : IsEmbedding ofErdos :=
  (IsEmbedding.subtypeVal.of_comp_iff).mp isEmbedding_embed

/-- The original points fill the complement of the adjoined point. -/
def puncture : CompleteErdosSpace ≃ₜ {z : ErdosNormExtension // z ≠ point} :=
  IsEmbedding.toHomeomorphOfSurjective
    (f := fun x ↦ ⟨ofErdos x, ofErdos_ne_point x⟩)
    ((IsEmbedding.subtypeVal.of_comp_iff).mp isEmbedding_ofErdos)
    (fun z ↦ by
      obtain h | ⟨x, hx⟩ := eq_point_or_mem_range z.val
      · exact (z.property h).elim
      · exact ⟨x, Subtype.ext hx⟩)

/-- The punctured identification sends a point to its original copy. -/
@[simp] theorem puncture_apply (x : CompleteErdosSpace) :
    (puncture x).val = ofErdos x := rfl

/-- The inverse identification recovers the original point. -/
@[simp] theorem puncture_symm_ofErdos (x : CompleteErdosSpace) :
    puncture.symm ⟨ofErdos x, ofErdos_ne_point x⟩ = x :=
  puncture.symm_apply_eq.mpr rfl

open Classical in
/-- The extension of a self-map of complete dyadic Erdős space fixing the adjoined point. -/
def extendFun (T : CompleteErdosSpace → CompleteErdosSpace) (z : ErdosNormExtension) :
    ErdosNormExtension :=
  if h : z = point then point else ofErdos (T (puncture.symm ⟨z, h⟩))

/-- The extended map fixes the adjoined point. -/
@[simp] theorem extendFun_point (T : CompleteErdosSpace → CompleteErdosSpace) :
    extendFun T point = point := by
  simp [extendFun]

/-- The extended map acts as the given map on original points. -/
@[simp] theorem extendFun_ofErdos (T : CompleteErdosSpace → CompleteErdosSpace)
    (x : CompleteErdosSpace) : extendFun T (ofErdos x) = ofErdos (T x) := by
  simp [extendFun, ofErdos_ne_point]

/-- The extension of a continuous map that is the identity near the adjoined point is
continuous. -/
theorem continuous_extendFun {T : CompleteErdosSpace → CompleteErdosSpace} (hT : Continuous T)
    {O : Set ErdosNormExtension} (hO : IsOpen O) (hpO : point ∈ O)
    (hid : ∀ x, ofErdos x ∈ O → T x = x) : Continuous (extendFun T) := by
  apply continuous_iff_continuousAt.mpr
  intro z
  by_cases hz : z = point
  · subst hz
    have he : extendFun T =ᶠ[𝓝 point] id := by
      filter_upwards [hO.mem_nhds hpO] with w hw
      obtain rfl | ⟨x, rfl⟩ := eq_point_or_mem_range w
      · simp
      · simp [hid x hw]
    exact continuousAt_id.congr he.symm
  · have ho : IsOpen {w : ErdosNormExtension | w ≠ point} := isOpen_ne
    have hc : ContinuousOn (extendFun T) {w | w ≠ point} := by
      rw [continuousOn_iff_continuous_domRestrict]
      have he : domRestrict {w | w ≠ point} (extendFun T) =
          fun w : {w : ErdosNormExtension // w ≠ point} ↦ ofErdos (T (puncture.symm w)) := by
        funext w
        have hw : w.val ≠ point := w.property
        simp [domRestrict, extendFun, hw]
      rw [he]
      exact continuous_ofErdos.comp (hT.comp puncture.symm.continuous)
    exact hc.continuousAt (ho.mem_nhds hz)

/-- A homeomorphism of complete dyadic Erdős space that is the identity near the adjoined
point extends to a homeomorphism of the extension fixing that point. -/
def extend (T : CompleteErdosSpace ≃ₜ CompleteErdosSpace) {O : Set ErdosNormExtension}
    (hO : IsOpen O) (hpO : point ∈ O) (hid : ∀ x, ofErdos x ∈ O → T x = x) :
    ErdosNormExtension ≃ₜ ErdosNormExtension where
  toFun := extendFun T
  invFun := extendFun T.symm
  left_inv z := by
    obtain rfl | ⟨x, rfl⟩ := eq_point_or_mem_range z
    · simp
    · simp
  right_inv z := by
    obtain rfl | ⟨x, rfl⟩ := eq_point_or_mem_range z
    · simp
    · simp
  continuous_toFun := continuous_extendFun T.continuous hO hpO hid
  continuous_invFun := continuous_extendFun T.symm.continuous hO hpO fun x hx ↦ by
    rw [Homeomorph.symm_apply_eq, hid x hx]

/-- The extended homeomorphism fixes the adjoined point. -/
@[simp] theorem extend_point (T : CompleteErdosSpace ≃ₜ CompleteErdosSpace)
    {O : Set ErdosNormExtension} (hO : IsOpen O) (hpO : point ∈ O)
    (hid : ∀ x, ofErdos x ∈ O → T x = x) : extend T hO hpO hid point = point :=
  extendFun_point T

/-- The extended homeomorphism acts as the given one on original points. -/
@[simp] theorem extend_ofErdos (T : CompleteErdosSpace ≃ₜ CompleteErdosSpace)
    {O : Set ErdosNormExtension} (hO : IsOpen O) (hpO : point ∈ O)
    (hid : ∀ x, ofErdos x ∈ O → T x = x) (x : CompleteErdosSpace) :
    extend T hO hpO hid (ofErdos x) = ofErdos (T x) :=
  extendFun_ofErdos T x

/-- Each coordinate is continuous on the extension. -/
theorem continuous_coordinate (n : ℕ) : Continuous fun z : ErdosNormExtension ↦ z.val.1 n :=
  (continuous_apply n).comp (continuous_fst.comp continuous_subtypeVal)

/-- The neighbourhood of the adjoined point where the `p`-th coordinate is below `c`. -/
theorem isOpen_coordinate_lt (p : ℕ) (c : ℝ) :
    IsOpen {z : ErdosNormExtension | |z.val.1 p| < c} :=
  isOpen_lt (continuous_abs.comp (continuous_coordinate p)) continuous_const

/-- A conditional swap guarded in the coordinate `p` is the identity near the adjoined point. -/
theorem condSwap_eq_self_of_coordinate_lt {p q m n : ℕ} {x : CompleteErdosSpace}
    (hx : |x.val p| < min ((1 / 2 : ℝ) ^ m) ((1 / 2 : ℝ) ^ n)) : condSwap p q m n x = x := by
  apply condSwap_of_notMem
  have hm : (0 : ℝ) < (1 / 2) ^ m := by positivity
  have hn : (0 : ℝ) < (1 / 2) ^ n := by positivity
  rintro (⟨h, _⟩ | ⟨h, _⟩) <;> rw [h] at hx
  · rw [abs_of_pos hm] at hx
    exact (min_le_left _ _).not_gt hx
  · rw [abs_of_pos hn] at hx
    exact (min_le_right _ _).not_gt hx

/-- The extension of the conditional swap of the coordinates `p` and `q`. -/
def extendCondSwap (p q m n : ℕ) : ErdosNormExtension ≃ₜ ErdosNormExtension :=
  extend (condSwap p q m n) (isOpen_coordinate_lt p (min ((1 / 2 : ℝ) ^ m) ((1 / 2 : ℝ) ^ n)))
    (by
      change |(0 : ℕ → ℝ) p| < _
      simp only [Pi.zero_apply, abs_zero]
      positivity)
    (fun _ hx ↦ condSwap_eq_self_of_coordinate_lt hx)

/-- The extended conditional swap acts as the swap on original points. -/
@[simp] theorem extendCondSwap_ofErdos (p q m n : ℕ) (x : CompleteErdosSpace) :
    extendCondSwap p q m n (ofErdos x) = ofErdos (condSwap p q m n x) :=
  extend_ofErdos _ _ _ _ x

/-- The extended conditional swap fixes the adjoined point. -/
@[simp] theorem extendCondSwap_point (p q m n : ℕ) :
    extendCondSwap p q m n point = point :=
  extend_point _ _ _ _

/-- The Erdős norm-graph extension does not have a compact-open topological homeomorphism
group: composition is discontinuous. -/
theorem not_compactOpenHomeoGroup : ¬ CompactOpenHomeoGroup ErdosNormExtension := by
  let x₀ := geometricPoint
  have hx₀ (n : ℕ) : (ofErdos x₀).val.1 n = (1 / 2 : ℝ) ^ n := geometricPoint_apply n
  refine HomeoGroups.not_compactOpenHomeoGroup_of_uniform_composition IsInducing.subtypeVal
    (ofErdos x₀) (W := {z | 1 / 2 < z.val.1 0})
    (isOpen_lt continuous_const (continuous_coordinate 0)) (by
      change 1 / 2 < (ofErdos x₀).val.1 0
      rw [hx₀]
      norm_num) ?_
  intro K hK V hV
  obtain ⟨N, hN⟩ := exists_cylinder_subset_of_mem_uniformity hV
  set i := N + 1 with hi
  set a : ℝ := (1 / 2) ^ i with ha
  have ha_pos : 0 < a := by positivity
  have ha_half : a ≤ 1 / 2 := by
    calc a = (1 / 2) ^ N * (1 / 2) := by rw [ha, hi, pow_succ]
      _ ≤ 1 * (1 / 2) := by
        gcongr
        exact pow_le_one₀ (by norm_num) (by norm_num)
      _ = 1 / 2 := one_mul _
  -- The points of `K` with first coordinate `1` or `a` form a compact family.
  let K' : Set ErdosNormExtension := K ∩ {z | z.val.1 0 = 1 ∨ z.val.1 0 = a}
  have hK' : IsCompact K' := hK.inter_right
    ((isClosed_eq (continuous_coordinate 0) continuous_const).union
      (isClosed_eq (continuous_coordinate 0) continuous_const))
  let S : Set {z : ErdosNormExtension // z ≠ point} := Subtype.val ⁻¹' K'
  have hS : IsCompact S := by
    apply Subtype.isCompact_iff.mpr
    change IsCompact (Subtype.val '' (Subtype.val ⁻¹' K'))
    rwa [image_preimage_eq_inter_range, Subtype.range_coe_subtype, inter_eq_left.mpr]
    rintro z ⟨_, hz⟩ rfl
    change (0 : ℕ → ℝ) 0 = 1 ∨ (0 : ℕ → ℝ) 0 = a at hz
    simp only [Pi.zero_apply] at hz
    rcases hz with h | h
    · norm_num at h
    · linarith
  have hC : IsCompact (puncture.symm '' S) := hS.image puncture.symm.continuous
  obtain ⟨N', hN'⟩ := exists_coordinate_lt_of_isCompact hC (show 0 < a / 2 by positivity)
  set j := max N' (i + 1) with hj
  have hij : i < j := by omega
  have hj0 : j ≠ 0 := by omega
  have hi0 : i ≠ 0 := by omega
  let g := extendCondSwap i j i j
  let f := extendCondSwap 0 j 0 i
  refine ⟨g, f, ?_, ?_, ?_⟩
  · intro k _
    apply hN
    · intro n hn
      obtain rfl | ⟨c, rfl⟩ := eq_point_or_mem_range k
      · simp [g]
      · rw [show g (ofErdos c) = ofErdos (condSwap i j i j c) from
          extendCondSwap_ofErdos _ _ _ _ c]
        change (condSwap i j i j c).val n = c.val n
        by_cases hc : c ∈ swapGuard i j ((1 / 2 : ℝ) ^ i) ((1 / 2 : ℝ) ^ j)
        · rw [condSwap_apply_of_mem hc, Equiv.swap_apply_of_ne_of_ne (by omega) (by omega)]
        · rw [condSwap_of_notMem hc]
    · obtain rfl | ⟨c, rfl⟩ := eq_point_or_mem_range k
      · simp [g]
      · rw [show g (ofErdos c) = ofErdos (condSwap i j i j c) from
          extendCondSwap_ofErdos _ _ _ _ c]
        change ‖(condSwap i j i j c).val‖ = ‖c.val‖
        exact norm_condSwap i j i j c
  · intro k hk
    have hfk : f k = k := by
      obtain rfl | ⟨c, rfl⟩ := eq_point_or_mem_range k
      · simp [f]
      · change extendCondSwap 0 j 0 i (ofErdos c) = ofErdos c
        rw [extendCondSwap_ofErdos]
        congr 1
        apply condSwap_of_notMem
        intro hc
        have h0 : c.val 0 = 1 ∨ c.val 0 = a := by
          rcases hc with ⟨h, _⟩ | ⟨h, _⟩
          · left; rw [h, pow_zero]
          · right; rw [h]
        have hcC : c ∈ puncture.symm '' S :=
          ⟨⟨ofErdos c, ofErdos_ne_point c⟩, ⟨hk, h0⟩, puncture_symm_ofErdos c⟩
        have hsmall := hN' c hcC j (le_max_left _ _)
        rcases hc with ⟨_, h⟩ | ⟨_, h⟩
        · rw [h, ← ha, abs_of_pos ha_pos] at hsmall
          linarith
        · rw [h, pow_zero, abs_one] at hsmall
          linarith
    rw [hfk]
    exact refl_mem_uniformity hV
  · -- The composite replaces the first coordinate of `x₀` by `a`.
    have hgx : x₀ ∈ swapGuard i j ((1 / 2 : ℝ) ^ i) ((1 / 2 : ℝ) ^ j) :=
      Or.inl ⟨geometricPoint_apply i, geometricPoint_apply j⟩
    set y := condSwap i j i j x₀ with hy
    have hy0 : y.val 0 = 1 := by
      rw [hy, condSwap_apply_of_mem hgx, Equiv.swap_apply_of_ne_of_ne (Ne.symm hi0)
        (Ne.symm hj0)]
      simp [x₀]
    have hyj : y.val j = a := by
      rw [hy, condSwap_apply_of_mem hgx, Equiv.swap_apply_right]
      simp [x₀, ha]
    have hfy : y ∈ swapGuard 0 j ((1 / 2 : ℝ) ^ 0) ((1 / 2 : ℝ) ^ i) :=
      Or.inl ⟨by rw [hy0, pow_zero], by rw [hyj]⟩
    set w := condSwap 0 j 0 i y with hw
    have hw0 : w.val 0 = a := by
      rw [hw, condSwap_apply_of_mem hfy, Equiv.swap_apply_left, hyj]
    have hfg : f (g (ofErdos x₀)) = ofErdos w := by
      simp [f, g, hw, hy]
    rw [hfg]
    change ¬ 1 / 2 < w.val 0
    rw [hw0]
    linarith

end TopologyByExample.ErdosNormExtension
