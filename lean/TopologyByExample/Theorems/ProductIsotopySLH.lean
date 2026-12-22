/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.Product
public import TopologyByExample.Theorems.PowerLocallyEuclideanSLH
import all TopologyByExample.Theorems.PowerLocallyEuclideanSLH
import all TopologyByExample.Theorems.EuclideanCharts

/-!
# Strong local homogeneity of products with locally Euclidean spaces

We introduce local isotopy homogeneity (`IsotopySLHSpace X`): every open neighbourhood of a point
contains an open neighbourhood `U` within which any two points are linked by a continuous isotopy
of self-homeomorphisms supported in `U`. Completely regular locally Euclidean spaces and arbitrary
powers of connected, completely regular, locally Euclidean spaces satisfy `IsotopySLHSpace`, and
`IsotopySLHSpace` is closed under binary products of completely regular spaces. In particular, the
product of a completely regular isotopy-SLH space (such as the countable torus `(S^1)^ω`) with any
completely regular locally Euclidean space is strongly locally homogeneous.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Metric Topology
open scoped unitInterval

namespace TopologyByExample.ProductIsotopySLH

open PowerLocallyEuclideanSLH

/-- A continuous isotopy of self-homeomorphisms of `X` supported in `U` and ending at the identity
at `t = 1`. -/
structure SupportedIsotopy (X : Type*) [TopologicalSpace X] (U : Set X) where
  /-- Forward evaluation `(t, x) ↦ H_t(x)`. -/
  toFun : I × X → X
  /-- Inverse evaluation `(t, x) ↦ H_t⁻¹(x)`. -/
  invFun : I × X → X
  /-- Forward map is jointly continuous. -/
  continuous_toFun : Continuous toFun
  /-- Inverse map is jointly continuous. -/
  continuous_invFun : Continuous invFun
  /-- `invFun (t, ·)` is a left inverse to `toFun (t, ·)`. -/
  left_inv : ∀ t z, invFun (t, toFun (t, z)) = z
  /-- `invFun (t, ·)` is a right inverse to `toFun (t, ·)`. -/
  right_inv : ∀ t z, toFun (t, invFun (t, z)) = z
  /-- At `t = 1`, the map is the identity. -/
  at_one : ∀ z, toFun (1, z) = z
  /-- Outside `U`, the isotopy is the identity at all times. -/
  fixed_outside : ∀ t z, z ∉ U → toFun (t, z) = z

namespace SupportedIsotopy

variable {X : Type*} [TopologicalSpace X] {U : Set X}

/-- Inverse of a supported isotopy also fixes the complement of `U`. -/
lemma inv_fixed_outside (H : SupportedIsotopy X U) (t : I) {z : X} (hz : z ∉ U) :
    H.invFun (t, z) = z := by
  have := H.left_inv t z
  rwa [H.fixed_outside t z hz] at this

/-- Inverse of a supported isotopy is the identity at `t = 1`. -/
lemma inv_at_one (H : SupportedIsotopy X U) (z : X) : H.invFun (1, z) = z := by
  have := H.left_inv 1 z
  rwa [H.at_one] at this

/-- Reflexive (constant identity) supported isotopy. -/
def refl (X : Type*) [TopologicalSpace X] (U : Set X) : SupportedIsotopy X U where
  toFun p := p.2
  invFun p := p.2
  continuous_toFun := continuous_snd
  continuous_invFun := continuous_snd
  left_inv _ _ := rfl
  right_inv _ _ := rfl
  at_one _ := rfl
  fixed_outside _ _ _ := rfl

/-- Composition of two supported isotopies on the same open support `U`. -/
def trans (H₁ H₂ : SupportedIsotopy X U) : SupportedIsotopy X U where
  toFun p := H₂.toFun (p.1, H₁.toFun p)
  invFun p := H₁.invFun (p.1, H₂.invFun p)
  continuous_toFun := H₂.continuous_toFun.comp (continuous_fst.prodMk H₁.continuous_toFun)
  continuous_invFun := H₁.continuous_invFun.comp (continuous_fst.prodMk H₂.continuous_invFun)
  left_inv t z := by simp only [H₂.left_inv, H₁.left_inv]
  right_inv t z := by simp only [H₁.right_inv, H₂.right_inv]
  at_one z := by simp only [H₁.at_one, H₂.at_one]
  fixed_outside t z hz := by rw [H₁.fixed_outside t z hz, H₂.fixed_outside t z hz]

/-- Inverse supported isotopy. -/
def symm (H : SupportedIsotopy X U) : SupportedIsotopy X U where
  toFun := H.invFun
  invFun := H.toFun
  continuous_toFun := H.continuous_invFun
  continuous_invFun := H.continuous_toFun
  left_inv := H.right_inv
  right_inv := H.left_inv
  at_one := H.inv_at_one
  fixed_outside t _ hz := H.inv_fixed_outside t hz

/-- Enlarge the recorded support of a supported isotopy. -/
def mono {V : Set X} (H : SupportedIsotopy X U) (hUV : U ⊆ V) : SupportedIsotopy X V where
  toFun := H.toFun
  invFun := H.invFun
  continuous_toFun := H.continuous_toFun
  continuous_invFun := H.continuous_invFun
  left_inv := H.left_inv
  right_inv := H.right_inv
  at_one := H.at_one
  fixed_outside t z hz := H.fixed_outside t z fun h ↦ hz (hUV h)

/-- Evaluation at `t = 0` as a self-homeomorphism supported in `U`. -/
def atZero (H : SupportedIsotopy X U) : X ≃ₜ X where
  toFun z := H.toFun (0, z)
  invFun z := H.invFun (0, z)
  left_inv := H.left_inv 0
  right_inv := H.right_inv 0
  continuous_toFun := H.continuous_toFun.comp (continuous_const.prodMk continuous_id)
  continuous_invFun := H.continuous_invFun.comp (continuous_const.prodMk continuous_id)

/-- Conjugate a supported isotopy along a homeomorphism. -/
def conj {Y : Type*} [TopologicalSpace Y] (e : X ≃ₜ Y) (H : SupportedIsotopy X U) :
    SupportedIsotopy Y (e '' U) where
  toFun p := e (H.toFun (p.1, e.symm p.2))
  invFun p := e (H.invFun (p.1, e.symm p.2))
  continuous_toFun := e.continuous.comp
    (H.continuous_toFun.comp (continuous_fst.prodMk (e.symm.continuous.comp continuous_snd)))
  continuous_invFun := e.continuous.comp
    (H.continuous_invFun.comp (continuous_fst.prodMk (e.symm.continuous.comp continuous_snd)))
  left_inv t y := by simp only [e.symm_apply_apply, H.left_inv, e.apply_symm_apply]
  right_inv t y := by simp only [e.symm_apply_apply, H.right_inv, e.apply_symm_apply]
  at_one y := by simp only [H.at_one, e.apply_symm_apply]
  fixed_outside t y hy := by
    have hnot : e.symm y ∉ U := fun h ↦ hy ⟨e.symm y, h, e.apply_symm_apply y⟩
    rw [H.fixed_outside t (e.symm y) hnot, e.apply_symm_apply]

end SupportedIsotopy

/-- A space is isotopy strongly locally homogeneous if every open neighbourhood of a point
contains an open neighbourhood `U` within which any two points are linked by a supported isotopy. -/
class IsotopySLHSpace (X : Type*) [TopologicalSpace X] : Prop where
  /-- Local isotopy transitivity basis at each point. -/
  out : ∀ x (W : Set X), IsOpen W → x ∈ W →
    ∃ U, IsOpen U ∧ x ∈ U ∧ U ⊆ W ∧
      ∀ a ∈ U, ∀ b ∈ U, ∃ H : SupportedIsotopy X U, H.toFun (0, a) = b

/-- Every isotopy-SLH space is strongly locally homogeneous. -/
theorem slh_of_isotopySLH {X : Type*} [TopologicalSpace X] [h : IsotopySLHSpace X] :
    StronglyLocallyHomogeneousSpace X := by
  refine ⟨fun x W hWo hxW ↦ ?_⟩
  obtain ⟨U, hUo, hxU, hUW, htr⟩ := h.out x W hWo hxW
  refine ⟨U, hUo, hxU, hUW, fun a ha b hb ↦ ?_⟩
  obtain ⟨H, hHab⟩ := htr a ha b hb
  exact ⟨H.atZero, hHab, fun z hz ↦ H.fixed_outside 0 z hz⟩

/-- Lift a single ball isotopy inside a chart to a `SupportedIsotopy`. -/
private theorem chart_ball_supported_isotopy {X : Type*} [TopologicalSpace X]
    {n : ℕ} (e : OpenPartialHomeomorph X (Fin n → ℝ)) {p : X} (hpe : p ∈ e.source)
    {r : ℝ} (hr : 0 < r) (hFsub : closure (e.symm '' ball (e p) r) ⊆ e.source)
    (htar : ball (e p) r ⊆ e.target) {q : X} (hqe : q ∈ e.source)
    (hdist : dist (e q) (e p) < r / 2) :
    ∃ H : SupportedIsotopy X (e.source ∩ e ⁻¹' ball (e p) r), H.toFun (0, p) = q := by
  classical
  have hnorm : ‖e q - e p‖ ≤ r / 2 := by
    rw [← dist_eq_norm]
    exact hdist.le
  obtain ⟨G₀, hG₀0, hG₀fix⟩ := originBallIsotopy (e q - e p) hr hnorm
  let G : Isotopy (Fin n → ℝ) :=
    { toFun := fun pair ↦ G₀.toFun (pair.1, pair.2 - e p) + e p
      invFun := fun pair ↦ G₀.invFun (pair.1, pair.2 - e p) + e p
      continuous_toFun :=
        (G₀.continuous_toFun.comp
          (continuous_fst.prodMk (continuous_snd.sub continuous_const))).add continuous_const
      continuous_invFun :=
        (G₀.continuous_invFun.comp
          (continuous_fst.prodMk (continuous_snd.sub continuous_const))).add continuous_const
      left_inv := fun t z ↦ by simp only [add_sub_cancel_right, G₀.left_inv, sub_add_cancel]
      right_inv := fun t z ↦ by simp only [add_sub_cancel_right, G₀.right_inv, sub_add_cancel]
      at_one := fun z ↦ by simp only [G₀.at_one, sub_add_cancel] }
  have hG0 : G.toFun (0, e p) = e q := by
    simp only [G, sub_self, hG₀0, sub_add_cancel]
  have hGfix : ∀ t z, z ∉ ball (e p) r → G.toFun (t, z) = z := by
    intro t z hz
    have hz0 : z - e p ∉ ball (0 : Fin n → ℝ) r := by
      simpa [Metric.mem_ball, dist_eq_norm] using hz
    simp only [G, hG₀fix t (z - e p) hz0, sub_add_cancel]
  have hGfix_inv : ∀ t z, z ∉ ball (e p) r → G.invFun (t, z) = z := by
    intro t z hz
    have := G.left_inv t z
    rwa [hGfix t z hz] at this
  have hGball : ∀ t z, z ∈ ball (e p) r → G.toFun (t, z) ∈ ball (e p) r := by
    intro t z hz
    by_contra hnot
    have h1 := hGfix_inv t (G.toFun (t, z)) hnot
    rw [G.left_inv] at h1
    exact hnot (h1 ▸ hz)
  have hGball_inv : ∀ t z, z ∈ ball (e p) r → G.invFun (t, z) ∈ ball (e p) r := by
    intro t z hz
    by_contra hnot
    have h1 := hGfix t (G.invFun (t, z)) hnot
    rw [G.right_inv] at h1
    exact hnot (h1 ▸ hz)
  have hGtar : ∀ t z, z ∈ e.source → G.toFun (t, e z) ∈ e.target := by
    intro t z hzs
    by_cases hzb : e z ∈ ball (e p) r
    · exact htar (hGball t (e z) hzb)
    · rw [hGfix t (e z) hzb]
      exact e.map_source hzs
  have hGtar_inv : ∀ t z, z ∈ e.source → G.invFun (t, e z) ∈ e.target := by
    intro t z hzs
    by_cases hzb : e z ∈ ball (e p) r
    · exact htar (hGball_inv t (e z) hzb)
    · rw [hGfix_inv t (e z) hzb]
      exact e.map_source hzs
  let toF : I × X → X := fun pair ↦
    if pair.2 ∈ e.source then e.symm (G.toFun (pair.1, e pair.2)) else pair.2
  let invF : I × X → X := fun pair ↦
    if pair.2 ∈ e.source then e.symm (G.invFun (pair.1, e pair.2)) else pair.2
  let O₁ : Set (I × X) := univ ×ˢ e.source
  let O₂ : Set (I × X) := univ ×ˢ (closure (e.symm '' ball (e p) r))ᶜ
  have hO₁ : IsOpen O₁ := isOpen_univ.prod e.open_source
  have hO₂ : IsOpen O₂ := isOpen_univ.prod isClosed_closure.isOpen_compl
  have hOcov : ∀ pair : I × X, pair ∈ O₁ ∨ pair ∈ O₂ := fun pair ↦ by
    by_cases h : pair.2 ∈ closure (e.symm '' ball (e p) r)
    · exact Or.inl ⟨trivial, hFsub h⟩
    · exact Or.inr ⟨trivial, h⟩
  have hcont_toF : Continuous toF := by
    refine continuous_iff_continuousAt.mpr fun pair ↦ ?_
    rcases hOcov pair with hp₁ | hp₂
    · have heq : toF =ᶠ[𝓝 pair] fun p' ↦ e.symm (G.toFun (p'.1, e p'.2)) :=
        Filter.eventuallyEq_of_mem (hO₁.mem_nhds hp₁) fun p' hp' ↦ by
          simp only [toF, hp'.2, ↓reduceIte]
      refine ContinuousAt.congr ?_ heq.symm
      have he_at : ContinuousAt (fun p' : I × X ↦ e p'.2) pair :=
        (e.continuousOn_toFun.continuousAt (e.open_source.mem_nhds hp₁.2)).comp
          continuous_snd.continuousAt
      have hG_at : ContinuousAt (fun p' : I × X ↦ G.toFun (p'.1, e p'.2)) pair :=
        G.continuous_toFun.continuousAt.comp (continuous_fst.continuousAt.prodMk he_at)
      exact ContinuousAt.comp (g := e.symm) (f := fun p' : I × X ↦ G.toFun (p'.1, e p'.2))
        (e.continuousOn_invFun.continuousAt (e.open_target.mem_nhds (hGtar pair.1 pair.2 hp₁.2)))
        hG_at
    · have heq : toF =ᶠ[𝓝 pair] Prod.snd := by
        refine Filter.eventuallyEq_of_mem (hO₂.mem_nhds hp₂) fun p' hp' ↦ ?_
        dsimp only [toF]
        split_ifs with hqs
        · have hnot : e p'.2 ∉ ball (e p) r := fun hb ↦
            hp'.2 (subset_closure ⟨e p'.2, hb, e.left_inv hqs⟩)
          rw [hGfix p'.1 (e p'.2) hnot, e.left_inv hqs]
        · rfl
      exact continuous_snd.continuousAt.congr heq.symm
  have hcont_invF : Continuous invF := by
    refine continuous_iff_continuousAt.mpr fun pair ↦ ?_
    rcases hOcov pair with hp₁ | hp₂
    · have heq : invF =ᶠ[𝓝 pair] fun p' ↦ e.symm (G.invFun (p'.1, e p'.2)) :=
        Filter.eventuallyEq_of_mem (hO₁.mem_nhds hp₁) fun p' hp' ↦ by
          simp only [invF, hp'.2, ↓reduceIte]
      refine ContinuousAt.congr ?_ heq.symm
      have he_at : ContinuousAt (fun p' : I × X ↦ e p'.2) pair :=
        (e.continuousOn_toFun.continuousAt (e.open_source.mem_nhds hp₁.2)).comp
          continuous_snd.continuousAt
      have hG_at : ContinuousAt (fun p' : I × X ↦ G.invFun (p'.1, e p'.2)) pair :=
        G.continuous_invFun.continuousAt.comp (continuous_fst.continuousAt.prodMk he_at)
      exact ContinuousAt.comp (g := e.symm) (f := fun p' : I × X ↦ G.invFun (p'.1, e p'.2))
        (e.continuousOn_invFun.continuousAt
          (e.open_target.mem_nhds (hGtar_inv pair.1 pair.2 hp₁.2)))
        hG_at
    · have heq : invF =ᶠ[𝓝 pair] Prod.snd := by
        refine Filter.eventuallyEq_of_mem (hO₂.mem_nhds hp₂) fun p' hp' ↦ ?_
        dsimp only [invF]
        split_ifs with hqs
        · have hnot : e p'.2 ∉ ball (e p) r := fun hb ↦
            hp'.2 (subset_closure ⟨e p'.2, hb, e.left_inv hqs⟩)
          rw [hGfix_inv p'.1 (e p'.2) hnot, e.left_inv hqs]
        · rfl
      exact continuous_snd.continuousAt.congr heq.symm
  refine ⟨{
    toFun := toF
    invFun := invF
    continuous_toFun := hcont_toF
    continuous_invFun := hcont_invF
    left_inv := fun t z ↦ by
      dsimp only [toF, invF]
      by_cases hzs : z ∈ e.source
      · have hmem : e.symm (G.toFun (t, e z)) ∈ e.source := e.map_target (hGtar t z hzs)
        simp only [hzs, hmem, ↓reduceIte, e.right_inv (hGtar t z hzs), G.left_inv, e.left_inv hzs]
      · simp only [hzs, ↓reduceIte]
    right_inv := fun t z ↦ by
      dsimp only [toF, invF]
      by_cases hzs : z ∈ e.source
      · have hmem : e.symm (G.invFun (t, e z)) ∈ e.source := e.map_target (hGtar_inv t z hzs)
        simp only [hzs, hmem, ↓reduceIte, e.right_inv (hGtar_inv t z hzs), G.right_inv,
          e.left_inv hzs]
      · simp only [hzs, ↓reduceIte]
    at_one := fun z ↦ by
      dsimp only [toF]
      split_ifs with hzs
      · rw [G.at_one, e.left_inv hzs]
      · rfl
    fixed_outside := fun t z hz ↦ by
      dsimp only [toF]
      split_ifs with hzs
      · have hnot : e z ∉ ball (e p) r := fun hb ↦ hz ⟨hzs, hb⟩
        rw [hGfix t (e z) hnot, e.left_inv hzs]
      · rfl
  }, ?_⟩
  simp only [toF, hpe, ↓reduceIte, hG0, e.left_inv hqe]

/-- Every regular locally Euclidean space is isotopy strongly locally homogeneous. -/
theorem isotopySLH_of_locallyEuclidean {X : Type*} [TopologicalSpace X] [RegularSpace X]
    (he : LocalModels.Variable false X) : IsotopySLHSpace X := by
  refine ⟨fun x W hWo hxW ↦ ?_⟩
  obtain ⟨n, hn⟩ := he.out x
  obtain ⟨e, hxe⟩ := (show LocalModels.At x (Fin n → ℝ) from hn)
  have h1o : IsOpen (e.source ∩ W) := e.open_source.inter hWo
  obtain ⟨F, hFnhds, hFc, hFsub⟩ := exists_mem_nhds_isClosed_subset (h1o.mem_nhds ⟨hxe, hxW⟩)
  have hFint_o : IsOpen (interior F) := isOpen_interior
  have hxFi : x ∈ interior F := mem_interior_iff_mem_nhds.mpr hFnhds
  have htar_o : IsOpen (e.symm ⁻¹' interior F ∩ e.target) := by
    rw [inter_comm]
    exact e.continuousOn_invFun.isOpen_inter_preimage e.open_target hFint_o
  have hxe_tar : e x ∈ e.symm ⁻¹' interior F ∩ e.target :=
    ⟨by simpa [e.left_inv hxe] using hxFi, e.map_source hxe⟩
  obtain ⟨r, hr, hball⟩ := Metric.isOpen_iff.mp htar_o (e x) hxe_tar
  let U : Set X := e.source ∩ e ⁻¹' ball (e x) r
  have hUo : IsOpen U := e.continuousOn_toFun.isOpen_inter_preimage e.open_source isOpen_ball
  have hxU : x ∈ U := ⟨hxe, mem_ball_self hr⟩
  have hUsub_F : U ⊆ F := fun z ⟨hzs, hzb⟩ ↦
    interior_subset (by
      have hmem := hball hzb
      simpa [e.left_inv hzs] using hmem.1)
  have hUsub : U ⊆ W := fun z hz ↦ (hFsub (hUsub_F hz)).2
  have himg_F : e.symm '' ball (e x) r ⊆ F := by
    rintro _ ⟨v, hv, rfl⟩
    exact interior_subset (hball hv).1
  have hcl_sub : closure (e.symm '' ball (e x) r) ⊆ e.source :=
    (closure_minimal himg_F hFc).trans (hFsub.trans inter_subset_left)
  have htar_sub : ball (e x) r ⊆ e.target := fun _ hv ↦ (hball hv).2
  refine ⟨U, hUo, hxU, hUsub, fun a ha b hb ↦ ?_⟩
  -- Equivalence class of `a` under `SupportedIsotopy X U` is clopen in the connected set `U`.
  let V : Set U := {u : U | ∃ H : SupportedIsotopy X U, H.toFun (0, a) = u.val}
  have local_step : ∀ u : U, ∃ O : Set U, IsOpen O ∧ u ∈ O ∧
      ∀ v ∈ O, (u ∈ V ↔ v ∈ V) := by
    intro u
    have hu_ball : e u.val ∈ ball (e x) r := u.property.2
    let ru : ℝ := r - dist (e u.val) (e x)
    have hru : 0 < ru := sub_pos.mpr (Metric.mem_ball.mp hu_ball)
    have hball_u : ball (e u.val) ru ⊆ ball (e x) r := fun v hv ↦ by
      rw [Metric.mem_ball] at hv ⊢
      have := dist_triangle v (e u.val) (e x)
      linarith
    have hcl_u : closure (e.symm '' ball (e u.val) ru) ⊆ e.source :=
      (closure_mono (image_mono hball_u)).trans hcl_sub
    have htar_u : ball (e u.val) ru ⊆ e.target := hball_u.trans htar_sub
    let O_X : Set X := e.source ∩ e ⁻¹' ball (e u.val) (ru / 2)
    have hO_X_o : IsOpen O_X :=
      e.continuousOn_toFun.isOpen_inter_preimage e.open_source isOpen_ball
    refine ⟨Subtype.val ⁻¹' O_X, hO_X_o.preimage continuous_subtypeVal,
      ⟨u.property.1, mem_ball_self (by linarith)⟩, fun v hv ↦ ?_⟩
    obtain ⟨Hloc, hHloc⟩ := chart_ball_supported_isotopy e u.property.1 hru hcl_u htar_u
      v.property.1 (Metric.mem_ball.mp hv.2)
    have hsub_U : e.source ∩ e ⁻¹' ball (e u.val) ru ⊆ U := fun z ⟨hzs, hzb⟩ ↦
      ⟨hzs, hball_u hzb⟩
    let H' : SupportedIsotopy X U := Hloc.mono hsub_U
    constructor
    · rintro ⟨H, hHa⟩
      exact ⟨H.trans H', by change Hloc.toFun (0, H.toFun (0, a)) = v.val; rw [hHa, hHloc]⟩
    · rintro ⟨H, hHa⟩
      refine ⟨H.trans H'.symm, ?_⟩
      change Hloc.invFun (0, H.toFun (0, a)) = u.val
      rw [hHa, ← hHloc, Hloc.left_inv]
  have hVo : IsOpen V := isOpen_iff_forall_mem_open.mpr fun u hu ↦ by
    obtain ⟨O, hOo, huO, hO⟩ := local_step u
    exact ⟨O, fun v hv ↦ (hO v hv).mp hu, hOo, huO⟩
  have hVco : IsOpen Vᶜ := isOpen_iff_forall_mem_open.mpr fun u hu ↦ by
    obtain ⟨O, hOo, huO, hO⟩ := local_step u
    exact ⟨O, fun v hv hvV ↦ hu ((hO v hv).mpr hvV), hOo, huO⟩
  have hclopen : IsClopen V := ⟨isOpen_compl_iff.mp hVco, hVo⟩
  -- `U` is homeomorphic to the convex (hence preconnected) ball `ball (e x) r`.
  have hU_conn : PreconnectedSpace U := by
    have hball_pre : IsPreconnected (ball (e x) r) := (convex_ball (e x) r).isPreconnected
    have himg_eq : e.symm '' ball (e x) r = U := by
      ext z
      constructor
      · rintro ⟨v, hv, rfl⟩
        exact ⟨e.map_target (htar_sub hv), by simpa [e.right_inv (htar_sub hv)] using hv⟩
      · rintro ⟨hzs, hzb⟩
        exact ⟨e z, hzb, e.left_inv hzs⟩
    have hU_pre : IsPreconnected U := by
      rw [← himg_eq]
      exact hball_pre.image e.symm (e.continuousOn_invFun.mono htar_sub)
    exact isPreconnected_iff_preconnectedSpace.mp hU_pre
  have hVne : V.Nonempty := ⟨⟨a, ha⟩, SupportedIsotopy.refl X U, rfl⟩
  have hVuniv : V = univ := (isClopen_iff.mp hclopen).resolve_left hVne.ne_empty
  exact show (⟨b, hb⟩ : U) ∈ V from hVuniv.symm ▸ mem_univ _

/-- Binary products of completely regular isotopy-SLH spaces are isotopy-SLH. -/
theorem isotopySLH_prod {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    [CompletelyRegularSpace X] [CompletelyRegularSpace Y]
    [hX : IsotopySLHSpace X] [hY : IsotopySLHSpace Y] :
    IsotopySLHSpace (X × Y) := by
  refine ⟨fun p W hWo hpW ↦ ?_⟩
  obtain ⟨W₁, W₂, hW₁o, hW₂o, hp₁, hp₂, hWsub⟩ := isOpen_prod_iff.mp hWo p.1 p.2 hpW
  obtain ⟨U₁, hU₁o, hpU₁, hU₁W₁, htr₁⟩ := hX.out p.1 W₁ hW₁o hp₁
  obtain ⟨U₂, hU₂o, hpU₂, hU₂W₂, htr₂⟩ := hY.out p.2 W₂ hW₂o hp₂
  refine ⟨U₁ ×ˢ U₂, hU₁o.prod hU₂o, ⟨hpU₁, hpU₂⟩, (prod_mono hU₁W₁ hU₂W₂).trans hWsub,
    fun a ha b hb ↦ ?_⟩
  obtain ⟨H₁, hH₁⟩ := htr₁ a.1 ha.1 b.1 hb.1
  obtain ⟨H₂, hH₂⟩ := htr₂ a.2 ha.2 b.2 hb.2
  obtain ⟨u, hu, hua, huout⟩ := completelyRegularSpace_iff_isOpen.mp inferInstance a.1 U₁ hU₁o ha.1
  obtain ⟨v, hv, hvb, hvout⟩ := completelyRegularSpace_iff_isOpen.mp inferInstance b.2 U₂ hU₂o hb.2
  let Φ₁ : SupportedIsotopy (X × Y) (U₁ ×ˢ U₂) :=
    { toFun := fun q ↦ (q.2.1, H₂.toFun (max q.1 (u q.2.1), q.2.2))
      invFun := fun q ↦ (q.2.1, H₂.invFun (max q.1 (u q.2.1), q.2.2))
      continuous_toFun := (continuous_fst.comp continuous_snd).prodMk
        (H₂.continuous_toFun.comp
          ((continuous_fst.max (hu.comp (continuous_fst.comp continuous_snd))).prodMk
            (continuous_snd.comp continuous_snd)))
      continuous_invFun := (continuous_fst.comp continuous_snd).prodMk
        (H₂.continuous_invFun.comp
          ((continuous_fst.max (hu.comp (continuous_fst.comp continuous_snd))).prodMk
            (continuous_snd.comp continuous_snd)))
      left_inv := fun t z ↦ Prod.ext rfl (H₂.left_inv _ _)
      right_inv := fun t z ↦ Prod.ext rfl (H₂.right_inv _ _)
      at_one := fun z ↦ Prod.ext rfl (by
        have hmax : max (1 : I) (u z.1) = 1 := max_eq_left (u z.1).property.2
        rw [hmax, H₂.at_one])
      fixed_outside := fun t z hz ↦ Prod.ext rfl (by
        by_cases hz₁ : z.1 ∈ U₁
        · have hz₂ : z.2 ∉ U₂ := fun h ↦ hz ⟨hz₁, h⟩
          exact H₂.fixed_outside _ _ hz₂
        · have hmax : max t (u z.1) = 1 := by rw [huout hz₁]; exact max_eq_right t.property.2
          rw [hmax, H₂.at_one]) }
  let Φ₂ : SupportedIsotopy (X × Y) (U₁ ×ˢ U₂) :=
    { toFun := fun q ↦ (H₁.toFun (max q.1 (v q.2.2), q.2.1), q.2.2)
      invFun := fun q ↦ (H₁.invFun (max q.1 (v q.2.2), q.2.1), q.2.2)
      continuous_toFun :=
        (H₁.continuous_toFun.comp
          ((continuous_fst.max (hv.comp (continuous_snd.comp continuous_snd))).prodMk
            (continuous_fst.comp continuous_snd))).prodMk (continuous_snd.comp continuous_snd)
      continuous_invFun :=
        (H₁.continuous_invFun.comp
          ((continuous_fst.max (hv.comp (continuous_snd.comp continuous_snd))).prodMk
            (continuous_fst.comp continuous_snd))).prodMk (continuous_snd.comp continuous_snd)
      left_inv := fun t z ↦ Prod.ext (H₁.left_inv _ _) rfl
      right_inv := fun t z ↦ Prod.ext (H₁.right_inv _ _) rfl
      at_one := fun z ↦ Prod.ext (by
        have hmax : max (1 : I) (v z.2) = 1 := max_eq_left (v z.2).property.2
        rw [hmax, H₁.at_one]) rfl
      fixed_outside := fun t z hz ↦ Prod.ext (by
        by_cases hz₂ : z.2 ∈ U₂
        · have hz₁ : z.1 ∉ U₁ := fun h ↦ hz ⟨h, hz₂⟩
          exact H₁.fixed_outside _ _ hz₁
        · have hmax : max t (v z.2) = 1 := by rw [hvout hz₂]; exact max_eq_right t.property.2
          rw [hmax, H₁.at_one]) rfl }
  refine ⟨Φ₁.trans Φ₂, ?_⟩
  have h1 : Φ₁.toFun (0, a) = (a.1, b.2) := by
    refine Prod.ext rfl ?_
    change H₂.toFun (max (0 : I) (u a.1), a.2) = b.2
    rw [hua, max_self, hH₂]
  change Φ₂.toFun (0, Φ₁.toFun (0, a)) = b
  rw [h1]
  refine Prod.ext ?_ rfl
  change H₁.toFun (max (0 : I) (v b.2), a.1) = b.1
  rw [hvb, max_self, hH₁]

/-- Every power of a connected, completely regular, locally Euclidean space is isotopy-SLH. -/
theorem isotopySLH_pi {ι X : Type*} [TopologicalSpace X] [PreconnectedSpace X]
    [CompletelyRegularSpace X] (he : LocalModels.Variable false X) :
    IsotopySLHSpace (ι → X) := by
  classical
  refine ⟨fun x W hw hx ↦ ?_⟩
  obtain ⟨F, V, hv, hs⟩ := isOpen_pi_iff.mp hw x hx
  let A := (↥F → X)
  let J := {i : ι // i ∉ F}
  let e : (ι → X) ≃ₜ A × (J → X) := _root_.Homeomorph.piEquivPiSubtypeProd (· ∈ F) (fun _ ↦ X)
  let B : Set A := univ.pi fun i ↦ V i.val
  have hb : IsOpen B := isOpen_set_pi finite_univ fun i _ ↦ (hv i i.property).1
  have ha : (e x).1 ∈ B := fun i _ ↦ (hv i i.property).2
  have hA_iso : IsotopySLHSpace A :=
    isotopySLH_of_locallyEuclidean (GroupPowerCharts.finitePower he)
  obtain ⟨U, hu, hxu, hub, ht⟩ := hA_iso.out (e x).1 B hb ha
  let U' : Set (A × (J → X)) := U ×ˢ univ
  have hU'o : IsOpen U' := hu.prod isOpen_univ
  refine ⟨e ⁻¹' U', hU'o.preimage e.continuous, ⟨hxu, trivial⟩, ?_, fun a ha' b hb' ↦ ?_⟩
  · exact fun v hv' ↦ hs fun i hi ↦ hub hv'.1 ⟨i, hi⟩ trivial
  · obtain ⟨HA, hHA⟩ := ht (e a).1 ha'.1 (e b).1 hb'.1
    obtain ⟨u, hu_cont, huz, huout⟩ :=
      completelyRegularSpace_iff_isOpen.mp inferInstance (e b).1 U hu hb'.1
    choose HJ hHJ using fun j : J ↦ exists_isotopy_connected he ((e a).2 j) ((e b).2 j)
    let Φ₁ : SupportedIsotopy (A × (J → X)) U' :=
      { toFun := fun q ↦ (HA.toFun (q.1, q.2.1), q.2.2)
        invFun := fun q ↦ (HA.invFun (q.1, q.2.1), q.2.2)
        continuous_toFun :=
          (HA.continuous_toFun.comp
            (continuous_fst.prodMk (continuous_fst.comp continuous_snd))).prodMk
            (continuous_snd.comp continuous_snd)
        continuous_invFun :=
          (HA.continuous_invFun.comp
            (continuous_fst.prodMk (continuous_fst.comp continuous_snd))).prodMk
            (continuous_snd.comp continuous_snd)
        left_inv := fun t z ↦ Prod.ext (HA.left_inv t z.1) rfl
        right_inv := fun t z ↦ Prod.ext (HA.right_inv t z.1) rfl
        at_one := fun z ↦ Prod.ext (HA.at_one z.1) rfl
        fixed_outside := fun t z hz ↦
          Prod.ext (HA.fixed_outside t z.1 fun h ↦ hz ⟨h, trivial⟩) rfl }
    let Φ₂ : SupportedIsotopy (A × (J → X)) U' :=
      { toFun := fun q ↦ (q.2.1, fun j ↦ (HJ j).toFun (max q.1 (u q.2.1), q.2.2 j))
        invFun := fun q ↦ (q.2.1, fun j ↦ (HJ j).invFun (max q.1 (u q.2.1), q.2.2 j))
        continuous_toFun := (continuous_fst.comp continuous_snd).prodMk (continuous_pi fun j ↦
          (HJ j).continuous_toFun.comp
            ((continuous_fst.max (hu_cont.comp (continuous_fst.comp continuous_snd))).prodMk
              ((continuous_apply j).comp (continuous_snd.comp continuous_snd))))
        continuous_invFun := (continuous_fst.comp continuous_snd).prodMk (continuous_pi fun j ↦
          (HJ j).continuous_invFun.comp
            ((continuous_fst.max (hu_cont.comp (continuous_fst.comp continuous_snd))).prodMk
              ((continuous_apply j).comp (continuous_snd.comp continuous_snd))))
        left_inv := fun t z ↦ Prod.ext rfl (funext fun j ↦ (HJ j).left_inv _ _)
        right_inv := fun t z ↦ Prod.ext rfl (funext fun j ↦ (HJ j).right_inv _ _)
        at_one := fun z ↦ Prod.ext rfl (funext fun j ↦ by
          change (HJ j).toFun (max (1 : I) (u z.1), z.2 j) = z.2 j
          have hmax : max (1 : I) (u z.1) = 1 := max_eq_left (u z.1).property.2
          rw [hmax, (HJ j).at_one])
        fixed_outside := fun t z hz ↦ Prod.ext rfl (funext fun j ↦ by
          change (HJ j).toFun (max t (u z.1), z.2 j) = z.2 j
          have hz1 : z.1 ∉ U := fun h ↦ hz ⟨h, trivial⟩
          have hmax : max t (u z.1) = 1 := by rw [huout hz1]; exact max_eq_right t.property.2
          rw [hmax, (HJ j).at_one]) }
    have hcomb : (Φ₁.trans Φ₂).toFun (0, e a) = e b := by
      have h1 : Φ₁.toFun (0, e a) = ((e b).1, (e a).2) := Prod.ext hHA rfl
      change Φ₂.toFun (0, Φ₁.toFun (0, e a)) = e b
      rw [h1]
      refine Prod.ext rfl (funext fun j ↦ ?_)
      change (HJ j).toFun (max (0 : I) (u (e b).1), (e a).2 j) = (e b).2 j
      rw [huz, max_self, hHJ j]
    have himg : e.symm '' U' = e ⁻¹' U' := by
      ext z
      constructor
      · rintro ⟨w, hw, rfl⟩; simpa using hw
      · intro hz; exact ⟨e z, hz, e.symm_apply_apply z⟩
    refine ⟨((Φ₁.trans Φ₂).conj e.symm).mono (by rw [himg]), ?_⟩
    change e.symm ((Φ₁.trans Φ₂).toFun (0, e a)) = b
    rw [hcomb, e.symm_apply_apply]

/-- The countable torus `ℕ → Circle` is isotopy strongly locally homogeneous. -/
theorem countableTorus_isotopySLH : IsotopySLHSpace (ℕ → Circle) :=
  isotopySLH_pi (LocalModels.real_fixed LocalModels.circle).variable

/-- Product of a completely regular isotopy-SLH space and a completely regular locally Euclidean
space is strongly locally homogeneous. -/
theorem prod_slh_of_isotopySLH_left {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    [CompletelyRegularSpace X] [IsotopySLHSpace X]
    [CompletelyRegularSpace Y] (heY : LocalModels.Variable false Y) :
    StronglyLocallyHomogeneousSpace (X × Y) := by
  have _ : IsotopySLHSpace Y := isotopySLH_of_locallyEuclidean heY
  have _ : IsotopySLHSpace (X × Y) := isotopySLH_prod
  exact slh_of_isotopySLH

/-- Product of a completely regular locally Euclidean space and a completely regular isotopy-SLH
space is strongly locally homogeneous. -/
theorem prod_slh_of_isotopySLH_right {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    [CompletelyRegularSpace X] (heX : LocalModels.Variable false X)
    [CompletelyRegularSpace Y] [IsotopySLHSpace Y] :
    StronglyLocallyHomogeneousSpace (X × Y) := by
  have _ : IsotopySLHSpace X := isotopySLH_of_locallyEuclidean heX
  have _ : IsotopySLHSpace (X × Y) := isotopySLH_prod
  exact slh_of_isotopySLH

end TopologyByExample.ProductIsotopySLH
