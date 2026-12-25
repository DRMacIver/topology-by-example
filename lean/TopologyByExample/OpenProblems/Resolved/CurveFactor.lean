/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch57To70
public import TopologyByExample.OpenProblems.Resolved.OpenCurve
import TopologyByExample.OpenProblems.Resolved.CommonZeros
import TopologyByExample.OpenProblems.Resolved.Basic
import TopologyByExample.OpenProblems.Resolved.GeneralPosition
import TopologyByExample.OpenProblems.Resolved.Splits
import TopologyByExample.Theorems.LightDimension
import Mathlib.Tactic

/-!
# Factorizations through spaces of small dimension

There is an open continuous map of a compact metrizable space of dimension one onto the square with
totally disconnected fibres. An open map of a compact space onto a continuum carries some
nondegenerate continuum of each neighbourhood onto a nondegenerate set, so if a map `g` of the
square to a space of dimension at most one is composed with this open map, then some fibre of the
composition is not totally disconnected. This answers a question on factorizations of maps.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology Filter unitInterval TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.OpenCurve

open DiscValues ClosedUnions

section Approximation

variable {Y : Type} [TopologicalSpace Y] [CompactSpace Y] [MetrizableSpace Y]

/-- The truncations converge uniformly to the identity. -/
theorem eventually_trunc (f : C(Y × (ℕ → Circle), ℂ)) {ε : ℝ} (hε : 0 < ε) :
    ∀ᶠ n in atTop, ∀ x, dist (f (trunc n x)) (f x) < ε := by
  let := metrizableSpaceMetric Y
  have h1 := CompactSpace.uniformContinuous_of_continuous f.continuous
  have h2 : Tendsto (fun q : ℕ × (Y × (ℕ → Circle)) ↦ (trunc q.1 q.2, q.2)) (atTop ×ˢ ⊤)
      (uniformity (Y × (ℕ → Circle))) := by
    rw [uniformity_prod_eq_comap_prod, tendsto_comap_iff]
    refine Tendsto.prodMk ?_ ?_
    · exact tendsto_diag_uniformity (fun q : ℕ × (Y × (ℕ → Circle)) ↦ q.2.1) _
    · rw [Pi.uniformity, tendsto_iInf]
      intro i
      rw [tendsto_comap_iff]
      refine (tendsto_diag_uniformity (fun q : ℕ × (Y × (ℕ → Circle)) ↦ q.2.2 i) _).congr' ?_
      have h3 : ∀ᶠ q : ℕ × (Y × (ℕ → Circle)) in atTop ×ˢ ⊤, i < q.1 :=
        tendsto_fst.eventually (eventually_gt_atTop i)
      filter_upwards [h3] with q hq
      refine Prod.ext ?_ rfl
      change q.2.2 i = if i < q.1 then q.2.2 i else 1
      rw [ite_eq_left hq]
  have h3 := (Tendsto.comp h1 h2).eventually (Metric.dist_mem_uniformity hε)
  obtain ⟨p, hp, q, hq, hpq⟩ := eventually_prod_iff.1 h3
  filter_upwards [hp] with n hn x
  exact hpq hn (eventually_top.1 hq x)

/-- Pairs of functions on the curve can be approximated by pairs without common zeros. -/
theorem coveringDimLe_curve {h : ℕ → C(Y × (ℕ → Circle), ℂ)} (hd : DenseRange h) :
    OpenProblems.CoveringDimLe 1 (Curve h) := by
  have hc := isClosed_curve h
  have : CompactSpace (Curve h) := isCompact_iff_compactSpace.1 hc.isCompact
  refine CommonZeros.coveringDimLe_one fun f₁ f₂ ε hε ↦ ?_
  obtain ⟨F₁, hF₁⟩ := ContinuousMap.exists_restrict_eq hc f₁
  obtain ⟨F₂, hF₂⟩ := ContinuousMap.exists_restrict_eq hc f₂
  have hη : 0 < ε / 3 := by positivity
  let F : C(Y × (ℕ → Circle), ℂ) :=
    ⟨fun x ↦ ((ε / 3)⁻¹ : ℝ) * ((F₁ x : ℂ) + F₂ x * Complex.I), by fun_prop⟩
  obtain ⟨i, hi⟩ := hd.exists_dist_lt F (ε := 1 / 2) (by norm_num)
  obtain ⟨N, hN⟩ := eventually_atTop.1 (eventually_trunc (h i) (ε := 1 / 2) (by norm_num))
  let n := Nat.pair i N
  have hn : ∀ x, ‖h i (trunc n x) - F x‖ ≤ 1 := fun x ↦ by
    have h1 := hN n (Nat.right_le_pair i N) x
    have h2 := (ContinuousMap.dist_apply_le_dist (f := F) (g := h i) x).trans_lt hi
    rw [← dist_eq_norm]
    rw [dist_comm] at h2
    linarith [dist_triangle (h i (trunc n x)) (h i x) (F x)]
  let p : Curve h → ℂ := fun x ↦
    ((ε / 3 * max 1 ‖h i (trunc n x.val)‖ : ℝ) : ℂ) * (x.val.2 n : ℂ)
  have hp : Continuous p := by
    have h1 : Continuous fun x : Curve h ↦ h i (trunc n x.val) :=
      (h i).continuous.comp ((continuous_trunc n).comp continuous_subtypeVal)
    have h2 : Continuous fun x : Curve h ↦ (x.val.2 n : ℂ) :=
      continuous_subtypeVal.comp ((continuous_apply n).comp continuous_subtypeVal.snd)
    exact (Complex.continuous_ofReal.comp (continuous_const.mul
      (continuous_const.max h1.norm))).mul h2
  have hp0 (x) : p x ≠ 0 := by
    refine mul_ne_zero (Complex.ofReal_ne_zero.2 ?_) (Circle.coe_ne_zero _)
    exact (mul_pos hη (lt_of_lt_of_le one_pos (le_max_left _ _))).ne'
  have hpf (x : Curve h) : ‖p x - ((f₁ x : ℂ) + f₂ x * Complex.I)‖ ≤ ε := by
    have h1 : Rel (ret (h i (trunc n x.val))) (x.val.2 n) := by
      have := x.property n
      rwa [dsc, Nat.unpair_pair] at this
    have h2 := norm_rel_sub_le h1
    have h3 := hn x.val
    have h4 : F₁ x.val = f₁ x := DFunLike.congr_fun hF₁ x
    have h5 : F₂ x.val = f₂ x := DFunLike.congr_fun hF₂ x
    have h6 : p x - ((f₁ x : ℂ) + f₂ x * Complex.I) = ((ε / 3 : ℝ) : ℂ) *
        ((((max 1 ‖h i (trunc n x.val)‖ : ℝ) : ℂ) * (x.val.2 n : ℂ) - h i (trunc n x.val)) +
          (h i (trunc n x.val) - F x.val)) := by
      have h7 : ((ε / 3 : ℝ) : ℂ) * F x.val = (f₁ x : ℂ) + f₂ x * Complex.I := by
        change ((ε / 3 : ℝ) : ℂ) * (((ε / 3)⁻¹ : ℝ) * ((F₁ x.val : ℂ) + F₂ x.val * Complex.I)) = _
        rw [← mul_assoc, ← Complex.ofReal_mul, mul_inv_cancel₀ hη.ne', Complex.ofReal_one, one_mul,
          h4, h5]
      rw [← h7]
      simp only [p, Complex.ofReal_mul]
      ring
    rw [h6, norm_mul, Complex.norm_real, Real.norm_of_nonneg hη.le]
    have h8 := norm_add_le (((max 1 ‖h i (trunc n x.val)‖ : ℝ) : ℂ) * (x.val.2 n : ℂ) -
      h i (trunc n x.val)) (h i (trunc n x.val) - F x.val)
    calc _ ≤ ε / 3 * 3 := mul_le_mul_of_nonneg_left (by linarith) hη.le
      _ = ε := by ring
  refine ⟨⟨fun x ↦ (p x).re, Complex.continuous_re.comp hp⟩,
    ⟨fun x ↦ (p x).im, Complex.continuous_im.comp hp⟩, fun x ↦ ?_, fun x ↦ ?_, fun x hx ↦ ?_⟩
  · refine le_trans (le_of_eq ?_) ((Complex.abs_re_le_norm _).trans (hpf x))
    simp
  · refine le_trans (le_of_eq ?_) ((Complex.abs_im_le_norm _).trans (hpf x))
    simp
  · exact hp0 x (Complex.ext hx.1 hx.2)

end Approximation

/-- Each compact metrizable space is the image of a curve under an open light map. -/
theorem exists_open_light (Y : Type) [TopologicalSpace Y] [CompactSpace Y] [MetrizableSpace Y] :
    ∃ (X : Type) (_ : TopologicalSpace X) (f : X → Y), CompactSpace X ∧ MetrizableSpace X ∧
      OpenProblems.CoveringDimLe 1 X ∧ Continuous f ∧ IsOpenMap f ∧ Function.Surjective f ∧
        ∀ y, IsTotallyDisconnected (f ⁻¹' {y}) := by
  let h := denseSeq C(Y × (ℕ → Circle), ℂ)
  exact ⟨Curve h, inferInstance, prj h, isCompact_iff_compactSpace.1 (isClosed_curve h).isCompact,
    inferInstance, coveringDimLe_curve (denseRange_denseSeq _), continuous_prj h, isOpenMap_prj h,
    surjective_prj h, isTotallyDisconnected_fibre h⟩

/-- The preimage of a nondegenerate continuum under an open map is not totally disconnected. -/
theorem subsingleton_of_open {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y] [CompactSpace X]
    [T2Space X] [T2Space Y] {f : X → Y} (hf : Continuous f) (ho : IsOpenMap f)
    (hs : Function.Surjective f) {T : Set Y} (hT : IsClosed T) (hTp : IsPreconnected T)
    (hd : IsTotallyDisconnected (f ⁻¹' T)) : T.Subsingleton := by
  intro a ha b hb
  by_contra hab
  obtain ⟨x, rfl⟩ := hs a
  have : CompactSpace (f ⁻¹' T) := isCompact_iff_compactSpace.1 (hT.preimage hf).isCompact
  have : TotallyDisconnectedSpace (f ⁻¹' T) := totallyDisconnectedSpace_subtype_iff.2 hd
  have : PreconnectedSpace T := isPreconnected_iff_preconnectedSpace.1 hTp
  let r : f ⁻¹' T → T := T.restrictPreimage f
  have hr : Continuous r := hf.restrictPreimage
  have hro : IsOpenMap r := ho.restrictPreimage T
  have hne : r ⟨x, ha⟩ ≠ ⟨b, hb⟩ := fun h ↦ hab (Subtype.ext_iff.1 h)
  obtain ⟨c, hc, hxc, hcb⟩ := exists_isClopen_mem_of_isOpen
    (((isClosed_singleton (x := (⟨b, hb⟩ : T))).isOpen_compl).preimage hr) (x := ⟨x, ha⟩) hne
  have h1 : IsClopen (r '' c) := ⟨(hc.1.isCompact.image hr).isClosed, hro _ hc.2⟩
  have h2 := h1.eq_univ ⟨_, _, hxc, rfl⟩
  obtain ⟨z, hz, hzb⟩ := h2.ge (mem_univ (⟨b, hb⟩ : T))
  exact hcb hz hzb

/-- Refutation of 1647: an open light map of a curve onto the square has no factorization through a
space of dimension at most one with zero-dimensional fibres. -/
theorem op1647 : ¬Opit2Ch57To70.NorthBayFactorizeKDimMapThroughCodimCompactum := by
  intro H
  obtain ⟨X, _, f, h1, h2, h3, hf, ho, hs, hl⟩ := exists_open_light (Fin 2 → I)
  have hdim {T : Set X} (hT : IsClosed T) :
      OpenProblems.CoveringDimLe 0 T ↔ IsTotallyDisconnected T := by
    rw [DimBasic.coveringDimLe_iff, ← GeneralPosition.cut_iff_covering hT, Splits.cut_one_iff hT]
  obtain ⟨Z, _, g, h4, h5, h6, hg, h7⟩ := H X (Fin 2 → I) 1 0 h1 h2 inferInstance inferInstance h3
    zero_le_one f hf hs fun y ↦ (hdim (isClosed_singleton.preimage hf)).2 (hl y)
  refine DimBasic.not_coveringDimLe_one_of_square (f := id) continuous_id Function.injective_id
    (DimBasic.coveringDimLe_iff.2 (MonotoneLight.coveringDimLe_of_light ⟨g, hg⟩ (fun z ↦ ?_)
      (DimBasic.coveringDimLe_iff.1 h6)))
  intro T hT hTp
  have hz : IsClosed (g ⁻¹' {z}) := isClosed_singleton.preimage hg
  have h8 := (hdim ((isClosed_singleton (x := z)).preimage (hg.comp hf))).1 (h7 z)
  refine (subsingleton_of_open hf ho hs isClosed_closure hTp.closure fun t ht ↦ h8 t (ht.trans ?_)
    ).anti subset_closure
  exact preimage_mono (closure_minimal hT hz)

end TopologyByExample.OpenProblems.Resolved.OpenCurve
