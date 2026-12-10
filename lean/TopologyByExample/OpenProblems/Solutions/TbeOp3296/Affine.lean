/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.RecentProgress3Part1
public import TopologyByExample.OpenProblems.Solutions.TbeOp3296.Centralizers
public import Mathlib.Analysis.Normed.Operator.Banach
public import Mathlib.Analysis.Normed.Operator.NormedSpace
public import Mathlib.Analysis.Normed.Algebra.Spectrum
public import Mathlib.Topology.Algebra.Group.Units

/-!
# Large commuting reflections in an affine group

Equicontinuity of conjugation by linear isometries follows from invariance of the operator
norm under the two isometric factors. A reflection in the centralizer of a finite family is
separated from the identity in operator norm.

This file was written by Codex (OpenAI's AI model, GPT-6.2 Astra) and checked and edited by
Claude (Anthropic's AI model), working under the direction of Lucas Wiman (lucaswiman).
-/

public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3296

private abbrev EndOp (V : Type) [NormedAddCommGroup V] [NormedSpace ℝ V] := V →L[ℝ] V

private structure Aff (V : Type) [NormedAddCommGroup V] [NormedSpace ℝ V] where
  v : V
  T : (EndOp V)ˣ

variable {V : Type} [NormedAddCommGroup V] [NormedSpace ℝ V]

@[ext] private lemma aff_ext {x y : Aff V} (hv : x.v = y.v) (ht : x.T = y.T) : x = y := by
  cases x
  cases y
  simp_all

private noncomputable instance : Group (Aff V) where
  one := ⟨0, 1⟩
  mul x y := ⟨x.v + x.T.val y.v, x.T * y.T⟩
  inv x := ⟨-x.T.inv x.v, x.T⁻¹⟩
  one_mul x := aff_ext (by change 0 + (1 : EndOp V) x.v = x.v; simp) (one_mul _)
  mul_one x := aff_ext (by change x.v + x.T.val 0 = x.v; simp) (mul_one _)
  mul_assoc x y z := aff_ext (by
    change x.v + x.T.val y.v + (x.T * y.T).val z.v = x.v + x.T.val (y.v + y.T.val z.v)
    simp [add_assoc]) (mul_assoc ..)
  inv_mul_cancel x := aff_ext (by change -x.T.inv x.v + x.T.inv x.v = 0; simp) (inv_mul_cancel _)

@[simp] private lemma v_mul (x y : Aff V) : (x * y).v = x.v + x.T.val y.v := rfl
@[simp] private lemma T_mul (x y : Aff V) : (x * y).T = x.T * y.T := rfl
@[simp] private lemma v_one : (1 : Aff V).v = 0 := rfl
@[simp] private lemma T_one : (1 : Aff V).T = 1 := rfl
@[simp] private lemma v_inv (x : Aff V) : (x⁻¹).v = -x.T.inv x.v := rfl
@[simp] private lemma T_inv (x : Aff V) : (x⁻¹).T = x.T⁻¹ := rfl

private def coords : Aff V ≃ V × (EndOp V)ˣ where
  toFun x := (x.v, x.T)
  invFun x := ⟨x.1, x.2⟩
  left_inv _ := rfl
  right_inv _ := rfl

private instance : TopologicalSpace (Aff V) := TopologicalSpace.induced coords inferInstance

private def coordsH : Aff V ≃ₜ V × (EndOp V)ˣ :=
  coords.toHomeomorphOfIsInducing ⟨rfl⟩

private lemma cont_v : Continuous (Aff.v (V := V)) := continuous_fst.comp coordsH.continuous

private lemma cont_T : Continuous (Aff.T (V := V)) := continuous_snd.comp coordsH.continuous

private instance : IsTopologicalGroup (Aff V) where
  continuous_mul := coordsH.isInducing.continuous_iff.mpr <|
    ((cont_v.comp continuous_fst).add
      (((Units.continuous_val.comp cont_T).comp continuous_fst).clm_apply
        (cont_v.comp continuous_snd))).prodMk
      ((cont_T.comp continuous_fst).mul (cont_T.comp continuous_snd))
  continuous_inv := coordsH.isInducing.continuous_iff.mpr <|
    (((Units.continuous_val.comp cont_T.inv).clm_apply cont_v).neg).prodMk cont_T.inv

private noncomputable def opHomeo [CompleteSpace V] :
    (EndOp V)ˣ ≃ₜ {A : EndOp V // Bijective A} :=
  Units.isOpenEmbedding_val.toIsEmbedding.toHomeomorph.trans (Homeomorph.setCongr
      (s := range (Units.val : (EndOp V)ˣ → EndOp V))
      (t := {A : EndOp V | Bijective A}) (by
    ext (A : EndOp V)
    exact A.isUnit_iff_bijective))

private noncomputable def affineHomeo [CompleteSpace V] :
    Aff V ≃ₜ V × {A : EndOp V // Bijective A} :=
  coordsH.trans ((Homeomorph.refl V).prodCongr opHomeo)

private noncomputable def opUnit (e : V ≃ₗᵢ[ℝ] V) : (EndOp V)ˣ :=
  (ContinuousLinearEquiv.unitsEquiv ℝ V).symm e.toContinuousLinearEquiv

private noncomputable def rot : (V ≃ₗᵢ[ℝ] V) →* Aff V where
  toFun e := ⟨0, opUnit e⟩
  map_one' := by apply aff_ext rfl; exact Units.ext rfl
  map_mul' e d := by apply aff_ext (by simp); exact Units.ext rfl

@[simp] private lemma rot_v (e : V ≃ₗᵢ[ℝ] V) : (rot e).v = 0 := rfl

@[simp] private lemma rot_T (e : V ≃ₗᵢ[ℝ] V) :
    (rot e).T.val = (e : EndOp V) := rfl

@[simp] private lemma rot_T_inv (e : V ≃ₗᵢ[ℝ] V) :
    ((rot e).T⁻¹ : (EndOp V)ˣ).val = (e.symm : EndOp V) := rfl

private lemma conj_v (e : V ≃ₗᵢ[ℝ] V) (a : Aff V) : (rot e * a * (rot e)⁻¹).v = e a.v := by
  simp

private lemma conj_norm (e : V ≃ₗᵢ[ℝ] V) (a : Aff V) :
    ‖(rot e * a * (rot e)⁻¹).T.val - 1‖ = ‖a.T.val - 1‖ := by
  have he : (e : EndOp V) * (e.symm : EndOp V) = 1 := ContinuousLinearMap.ext fun x => by simp
  calc
    _ = ‖(e : EndOp V) * (a.T.val - 1) * (e.symm : EndOp V)‖ := by
      change ‖(e : EndOp V) * a.T.val * (e.symm : EndOp V) - 1‖ = _
      rw [mul_sub, mul_one, sub_mul, he]
    _ = _ := by rw [ContinuousLinearMap.opNorm_mul_linearIsometryEquiv,
      ContinuousLinearMap.opNorm_linearIsometryEquiv_mul]

private def raw (a : Aff V) : V × EndOp V := (a.v, a.T.val)

private lemma inducing_raw [CompleteSpace V] : IsInducing (raw (V := V)) :=
  (IsInducing.id.prodMap Units.isOpenEmbedding_val.isInducing).comp coordsH.isInducing

private lemma affine_equi [CompleteSpace V] (U : Set (Aff V)) (hu : U ∈ 𝓝 1) :
    ∃ D ∈ 𝓝 (1 : Aff V), ∀ k ∈ (rot (V := V)).range, ∀ v ∈ D, k * v * k⁻¹ ∈ U := by
  rw [inducing_raw.nhds_eq_comap] at hu
  obtain ⟨W, hW, hWU⟩ := hu
  obtain ⟨ε, hε, hball⟩ := Metric.mem_nhds_iff.mp hW
  let D := raw ⁻¹' Metric.ball (raw (1 : Aff V)) ε
  have hD : D ∈ 𝓝 (1 : Aff V) :=
    inducing_raw.continuous.continuousAt (Metric.ball_mem_nhds _ hε)
  refine ⟨D, hD, ?_⟩
  rintro _ ⟨e, rfl⟩ v hv
  apply hWU
  apply hball
  have heq : dist (raw (rot e * v * (rot e)⁻¹)) (raw 1) = dist (raw v) (raw 1) := by
    change max (dist _ (0 : V)) (dist _ (1 : EndOp V)) =
      max (dist v.v 0) (dist v.T.val 1)
    rw [dist_zero_right, dist_zero_right, dist_eq_norm_sub, dist_eq_norm_sub]
    dsimp only [raw]
    rw [conj_v,
      e.norm_map, conj_norm]
  change dist _ _ < ε
  rw [heq]
  exact hv

private lemma affine_center (x : Aff V) (hc : ∀ g, g * x = x * g) : x = 1 := by
  have hfix (v : V) : x.T.val v = v := by
    have h := congrArg Aff.v (hc ⟨v, 1⟩)
    apply add_left_cancel (a := x.v)
    simpa only [v_mul, Units.val_one, one_apply_eq_self, add_comm v x.v] using h.symm
  have hx := congrArg Aff.v (hc ⟨0, -1⟩)
  apply aff_ext
  · have h : -x.v = x.v := by simpa using hx
    apply (smul_eq_zero_iff_right (by norm_num : (2 : ℝ) ≠ 0)).mp
    rw [two_smul]
    exact (congrArg (· + x.v) h.symm).trans (neg_add_cancel _)
  · exact Units.ext (ContinuousLinearMap.ext hfix)

private lemma bad_rotations
    (hr : ∀ (S : Finset V) (T : Finset (EndOp V)), ∃ e : V ≃ₗᵢ[ℝ] V,
      (∀ v ∈ S, e v = v) ∧ (∀ t ∈ T, ∀ v, e (t v) = t (e v)) ∧
      ∃ z, ‖z‖ = 1 ∧ e z = -z) :
    ∃ U ∈ 𝓝 (1 : Aff V), ∀ F : Finset (Aff V), ∃ k ∈ (rot (V := V)).range,
      (∀ g ∈ F, g * k = k * g) ∧ k ∉ U := by
  classical
  let U := {g : Aff V | ‖g.T.val - 1‖ < 1}
  have ho : IsOpen U := isOpen_lt
    ((Units.continuous_val.comp cont_T).sub continuous_const).norm continuous_const
  refine ⟨U, ho.mem_nhds (by simp [U]), ?_⟩
  intro F
  obtain ⟨e, hs, ht, z, hz, hez⟩ := hr (F.image Aff.v) (F.image fun g => g.T.val)
  refine ⟨rot e, ⟨e, rfl⟩, ?_, ?_⟩
  · intro g hg
    apply aff_ext
    · simp [hs g.v (Finset.mem_image_of_mem _ hg)]
    · apply Units.ext
      ext v
      exact (ht g.T.val (Finset.mem_image_of_mem _ hg) v).symm
  · intro hmem
    have hp := ((rot e).T.val - 1).le_opNorm z
    have hn : ‖(e z - z)‖ = 2 := by
      have hez' : e z - z = -((2 : ℝ) • z) := by rw [hez, two_smul]; abel
      rw [hez', norm_neg, norm_smul, hz, mul_one]
      norm_num
    change ‖e z - z‖ ≤ ‖(rot e).T.val - 1‖ * ‖z‖ at hp
    rw [hn, hz, mul_one] at hp
    exact (show ‖(rot e).T.val - 1‖ < 1 from hmem).not_ge (by linarith)

/-- A Banach space with large isometric reflections in the simultaneous centralizers of finite
families of vectors and operators refutes the universal affine minimality assertion. -/
theorem disprove_of_reflections [CompleteSpace V]
    (hr : ∀ (S : Finset V) (T : Finset (V →L[ℝ] V)), ∃ e : V ≃ₗᵢ[ℝ] V,
      (∀ v ∈ S, e v = v) ∧ (∀ t ∈ T, ∀ v, e (t v) = t (e v)) ∧
      ∃ z, ‖z‖ = 1 ∧ e z = -z) : ¬ RecentProgress3Part1.AffineGroupBanachSpaceIsMinimal := by
  intro h
  have hmin := h V inferInstance (Aff V) affineHomeo inferInstance (fun a b => ⟨rfl, fun _ => rfl⟩)
  have : T2Space (Aff V) := hmin.2.1
  exact not_minimal_of_large_centralizers rot.range affine_equi affine_center
    (bad_rotations hr) hmin

end TopologyByExample.OpenProblems.Solutions.TbeOp3296
