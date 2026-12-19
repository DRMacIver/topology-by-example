/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CWGBundleBase
public import Mathlib.Analysis.Normed.Module.Normalize
public import Mathlib.Topology.MetricSpace.IsometricSMul

/-!
# Extending a local section of an orbit map on a sphere

Suppose a group acts continuously and isometrically on the unit sphere.
A continuous section near a point gives a continuous section away from
the opposite point. Bisect the shorter great-circle arc between the given
point and the target. Lift the first half, then use the resulting isometry
to bring the second half back to the starting point before lifting it.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CWGCharts

open Metric Topology CWGBundle
open scoped InnerProductSpace

variable {E : Type} [NormedAddCommGroup E] [InnerProductSpace ℝ E]

omit [InnerProductSpace ℝ E] in
private theorem nonzero {p x : S E} (hx : x ≠ -p) : x.val + p.val ≠ 0 :=
  fun h ↦ hx (Subtype.ext (eq_neg_of_add_eq_zero_left h))

private def mid (p x : S E) : S E := by
  classical
  exact if h : x.val + p.val ≠ 0 then
    ⟨NormedSpace.normalize (x.val + p.val),
      mem_sphere_zero_iff_norm.mpr (NormedSpace.norm_normalize h)⟩ else p

private theorem mid_val {p x : S E} (hx : x ≠ -p) :
    (mid p x).val = NormedSpace.normalize (x.val + p.val) := by
  rw [mid, dite_eq_left (nonzero hx)]

private theorem continuous_mid (p : S E) :
    ContinuousOn (mid p) ({-p}ᶜ : Set (S E)) := by
  apply IsInducing.subtypeVal.continuousOn_iff.mpr
  have ha : Continuous (fun x : S E ↦ x.val + p.val) :=
    continuous_subtypeVal.add continuous_const
  have hi := ha.norm.continuousOn.inv₀ (s := ({-p}ᶜ : Set (S E)))
    (fun _ hx ↦ norm_ne_zero_iff.mpr (nonzero hx))
  exact (hi.smul ha.continuousOn).congr (fun _ hx ↦ mid_val hx)

private theorem dist_sq (p x : S E) : dist x p ^ 2 = 2 - 2 * ⟪x.val, p.val⟫_ℝ := by
  change dist x.val p.val ^ 2 = _
  rw [dist_eq_norm, norm_sub_sq_real, norm_eq_of_mem_sphere, norm_eq_of_mem_sphere]
  ring

private theorem mid_dist {p x : S E} (hx : x ≠ -p) :
    dist (mid p x) p ^ 2 = 2 - ‖x.val + p.val‖ := by
  rw [dist_sq, mid_val hx, NormedSpace.normalize, real_inner_smul_left,
    inner_add_left, real_inner_self_eq_norm_sq, norm_eq_of_mem_sphere]
  have he := norm_add_sq_real x.val p.val
  rw [norm_eq_of_mem_sphere, norm_eq_of_mem_sphere] at he
  have hn := norm_ne_zero_iff.mpr (nonzero hx)
  field_simp
  linarith

private theorem half_dist {p x : S E} (hx : x ≠ -p) :
    dist (mid p x) p ^ 2 = dist x (mid p x) ^ 2 ∧
    dist (mid p x) p ^ 2 ≤ 2 ∧ 2 * dist (mid p x) p ^ 2 ≤ dist x p ^ 2 := by
  have hxp : p ≠ -x := fun h ↦ hx (by rw [h, neg_neg])
  have he : mid p x = mid x p := Subtype.ext (by rw [mid_val hx, mid_val hxp, add_comm])
  refine ⟨?_, ?_, ?_⟩
  · rw [dist_comm x, mid_dist hx, he, mid_dist hxp, add_comm]
  · rw [mid_dist hx]
    exact sub_le_self _ (norm_nonneg _)
  · rw [mid_dist hx, dist_sq]
    have ha := norm_add_sq_real x.val p.val
    rw [norm_eq_of_mem_sphere, norm_eq_of_mem_sphere] at ha
    have h := norm_add_le x.val p.val
    rw [norm_eq_of_mem_sphere, norm_eq_of_mem_sphere] at h
    nlinarith [norm_nonneg (x.val + p.val)]

private theorem ne_neg {p x : S E} (h : dist x p ^ 2 ≤ 2) : x ≠ -p := by
  rintro rfl
  rw [dist_sq, coe_neg_sphere, inner_neg_left, real_inner_self_eq_norm_sq,
    norm_eq_of_mem_sphere] at h
  norm_num at h

variable (G : Type) [Group G] [TopologicalSpace G] [MulAction G (S E)]

/-- A continuous choice, for each point in a given set, of a group element
taking the pole to that point. -/
def HasSection (p : S E) (U : Set (S E)) : Prop :=
  ∃ s : S E → G, ContinuousOn s U ∧ ∀ x ∈ U, s x • p = x

variable {G}

omit [InnerProductSpace ℝ E] in
theorem HasSection.mono {p : S E} {U V : Set (S E)} (h : HasSection G p U) (hV : V ⊆ U) :
    HasSection G p V := by
  obtain ⟨s, hs, he⟩ := h
  exact ⟨s, hs.mono hV, fun x hx ↦ he x (hV hx)⟩

omit [InnerProductSpace ℝ E] in
/-- A continuous choice on a subtype gives an unbundled section. -/
theorem hasSection_of_continuous {p : S E} {U : Set (S E)} (s : U → G)
    (hs : Continuous s) (he : ∀ x : U, s x • p = x.val) : HasSection G p U := by
  classical
  let f (x : S E) := if h : x ∈ U then s ⟨x, h⟩ else 1
  have hf : U.domRestrict f = s := funext fun x ↦ dite_eq_left x.property
  refine ⟨f, continuousOn_iff_continuous_domRestrict.mpr (hf.symm ▸ hs), ?_⟩
  intro x hx
  unfold f
  rw [dite_eq_left hx]
  exact he ⟨x, hx⟩

variable [IsTopologicalGroup G] [ContinuousSMul G (S E)] [IsIsometricSMul G (S E)]

private def cap (p : S E) (r : ℝ) : Set (S E) := {x | x ≠ -p ∧ dist x p ^ 2 < r}

private theorem double_cap {p : S E} {r : ℝ} (h : HasSection G p (cap p r)) :
    HasSection G p (cap p (2 * r)) := by
  obtain ⟨s, hs, he⟩ := h
  let U := cap p (2 * r)
  have hm : Set.MapsTo (mid p) U (cap p r) := by
    intro x hx
    have hh := half_dist hx.1
    exact ⟨ne_neg hh.2.1, by linarith [hh.2.2, hx.2]⟩
  let g (x : S E) := s (mid p x)
  have hg : ContinuousOn g U :=
    hs.comp ((continuous_mid p).mono (fun _ hx ↦ hx.1)) hm
  let y (x : S E) := (g x)⁻¹ • x
  have hy : Set.MapsTo y U (cap p r) := by
    intro x hx
    have hd : dist (y x) p ^ 2 = dist (mid p x) p ^ 2 := by
      unfold y
      rw [← dist_smul (g x), show g x • p = mid p x from he _ (hm hx),
        smul_inv_smul, (half_dist hx.1).1]
    exact ⟨ne_neg (hd.le.trans (half_dist hx.1).2.1), hd.trans_lt (hm hx).2⟩
  refine ⟨fun x ↦ g x * s (y x), hg.mul (hs.comp (hg.inv.smul continuousOn_id) hy), ?_⟩
  intro x hx
  rw [mul_smul, he _ (hy hx)]
  exact smul_inv_smul _ _

/-- A section near a pole gives one on the complement of its antipode. -/
theorem extend {p : S E} {U : Set (S E)} (hU : U ∈ 𝓝 p) (h : HasSection G p U) :
    HasSection G p ({-p}ᶜ : Set (S E)) := by
  obtain ⟨ε, hε, hb⟩ := Metric.mem_nhds_iff.mp hU
  have step (k : ℕ) : HasSection G p (cap p (2 ^ k * ε ^ 2)) := by
    induction k with
    | zero =>
      apply h.mono
      intro x hx
      apply hb
      rw [mem_ball]
      have he : dist x p ^ 2 < ε ^ 2 := by simpa using hx.2
      nlinarith
    | succ k ih =>
      rw [pow_succ', mul_assoc]
      exact double_cap ih
  have hp : 0 < ε ^ 2 := by positivity
  obtain ⟨k, hk⟩ := pow_unbounded_of_one_lt (4 / ε ^ 2) (one_lt_two : (1 : ℝ) < 2)
  apply (step k).mono
  intro x hx
  refine ⟨hx, lt_of_le_of_lt ?_ ((div_lt_iff₀ hp).mp hk)⟩
  change dist x.val p.val ^ 2 ≤ _
  rw [dist_eq_norm]
  have hd := norm_sub_le x.val p.val
  rw [norm_eq_of_mem_sphere, norm_eq_of_mem_sphere] at hd
  nlinarith [norm_nonneg (x.val - p.val)]

omit [InnerProductSpace ℝ E] [IsIsometricSMul G (S E)] in
/-- Translate a section by a group element taking the pole to its antipode. -/
theorem opposite {p : S E} (h : HasSection G p ({-p}ᶜ : Set (S E))) (a : G)
    (ha : a • p = -p) : HasSection G p ({p}ᶜ : Set (S E)) := by
  obtain ⟨s, hs, he⟩ := h
  have hm : Set.MapsTo (a • ·) ({p}ᶜ : Set (S E)) ({-p}ᶜ : Set (S E)) := by
    intro x hx
    exact fun e ↦ hx (MulAction.injective a (e.trans ha.symm))
  refine ⟨fun x ↦ a⁻¹ * s (a • x), continuousOn_const.mul
    (hs.comp (continuous_const_smul a).continuousOn hm), ?_⟩
  intro x hx
  rw [mul_smul, he _ (hm hx), inv_smul_smul]

/-- Bundle data obtained by extending a local section to both charts. -/
def fromLocal {p : S E} (h : ∃ U ∈ 𝓝 p, HasSection G p U)
    (a : G) (ha : a • p = -p) : Data G E :=
  let n := extend h.choose_spec.1 h.choose_spec.2
  let s := opposite n a ha
  { pole := p
    north := n.choose
    south := s.choose
    continuous_north := n.choose_spec.1
    continuous_south := s.choose_spec.1
    north_spec := n.choose_spec.2
    south_spec := s.choose_spec.2 }

end TopologyByExample.CWGCharts
