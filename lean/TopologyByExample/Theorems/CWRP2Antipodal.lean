/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CWRP2Lift

/-!
# The real projective plane is not an H-space

On the two-sphere the antipodal map cannot be homotopic to the identity.
View the sphere as the unit imaginary quaternions. A homotopy from the
identity to the antipodal map would transport each point to its negative
by a continuous family of quaternionic conjugations. The imaginary parts
of the conjugating quaternions would be a nowhere vanishing tangent field.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public noncomputable section

open Set Topology Metric
open scoped unitInterval

namespace TopologyByExample.CWComplexes

local notation "S²" => EuclSphere 2
local notation "E₃" => EuclideanSpace ℝ (Fin 3)
local notation "Q" => Quaternion ℝ

private def imag (x : S²) : Q := ⟨0, x.val 0, x.val 1, x.val 2⟩

private lemma continuous_imag : Continuous imag := by
  have h : Continuous (fun x : S² ↦ (WithLp.toLp 2
      ![0, x.val 0, x.val 1, x.val 2] : EuclideanSpace ℝ (Fin 4))) := by
    refine (PiLp.continuous_toLp 2 (fun _ : Fin 4 ↦ ℝ)).comp (continuous_pi fun i ↦ ?_)
    fin_cases i
    · exact continuous_const
    · exact (EuclideanSpace.proj 0).continuous.comp continuous_subtypeVal
    · exact (EuclideanSpace.proj 1).continuous.comp continuous_subtypeVal
    · exact (EuclideanSpace.proj 2).continuous.comp continuous_subtypeVal
  exact Quaternion.linearIsometryEquivTuple.symm.continuous.comp h

private lemma imag_sq (x : S²) : imag x * imag x = -1 := by
  have hn : ‖(x : E₃)‖ ^ 2 = 1 := by rw [norm_eq_of_mem_sphere x, one_pow]
  rw [EuclideanSpace.norm_sq_eq, Fin.sum_univ_three] at hn
  simp only [Real.norm_eq_abs, sq_abs] at hn
  apply Quaternion.ext <;> simp [imag] <;> nlinarith

private def step (x y : S²) : Q := 1 - imag y * imag x

private lemma step_mul (x y : S²) : step x y * imag x = imag y * step x y := by
  unfold step
  rw [sub_mul, mul_sub, one_mul, mul_one, mul_assoc, imag_sq, ← mul_assoc, imag_sq]
  simp [add_comm]

private lemma step_ne (x : S²) : step x x ≠ 0 := by
  rw [step, imag_sq]
  intro h
  have := congrArg (fun q : Q ↦ q.re) h
  change (1 : ℝ) - -1 = 0 at this
  norm_num at this

/-- Along a homotopy, local conjugations between close points of the sphere
combine to give a continuous family of conjugations between its endpoints. -/
private lemma transport (F : C(I × S², S²)) :
    ∃ q : C(S², Q), ∀ x, q x ≠ 0 ∧ q x * imag (F (0, x)) = imag (F (1, x)) * q x := by
  let P : Set I := {t | ∃ q : C(S², Q), ∀ x, q x ≠ 0 ∧
    q x * imag (F (0, x)) = imag (F (t, x)) * q x}
  have move (s t : I) (hst : ∀ x, step (F (s, x)) (F (t, x)) ≠ 0) (hs : s ∈ P) :
      t ∈ P := by
    obtain ⟨q, hq⟩ := hs
    let r : C(S², Q) :=
      ⟨fun x ↦ step (F (s, x)) (F (t, x)),
        continuous_const.sub ((continuous_imag.comp
          (F.continuous.comp (continuous_const.prodMk continuous_id))).mul
          (continuous_imag.comp (F.continuous.comp (continuous_const.prodMk continuous_id))))⟩
    refine ⟨r * q, fun x ↦ ⟨mul_ne_zero (hst x) (hq x).1, ?_⟩⟩
    change step _ _ * q x * _ = _ * (step _ _ * q x)
    rw [mul_assoc, (hq x).2, ← mul_assoc, step_mul, mul_assoc]
  have nearby (s : I) : ∀ᶠ t in 𝓝 s, s ∈ P ↔ t ∈ P := by
    let O : Set (I × S²) := {z | step (F (s, z.2)) (F z) ≠ 0 ∧
      step (F z) (F (s, z.2)) ≠ 0}
    have h₁ := continuous_imag.comp F.continuous
    have h₂ : Continuous (fun z : I × S² ↦ imag (F (s, z.2))) :=
      h₁.comp ((continuous_const (y := s)).prodMk continuous_snd)
    have ho : IsOpen O :=
      (isOpen_ne_fun (continuous_const.sub (h₁.mul h₂)) continuous_const).inter
        (isOpen_ne_fun (continuous_const.sub (h₂.mul h₁)) continuous_const)
    have hsub : {s} ×ˢ (univ : Set S²) ⊆ O := by
      rintro ⟨a, x⟩ ⟨ha, _⟩
      change a = s at ha
      subst a
      exact ⟨step_ne _, step_ne _⟩
    obtain ⟨U, V, hU, _, hs, hV, hUV⟩ :=
      generalized_tube_lemma isCompact_singleton isCompact_univ ho hsub
    filter_upwards [hU.mem_nhds (hs rfl)] with t ht
    have h (x : S²) : (t, x) ∈ O := hUV (mk_mem_prod ht (hV (mem_univ x)))
    exact ⟨move s t (fun x ↦ (h x).1), move t s (fun x ↦ (h x).2)⟩
  have hp : IsClopen P := by
    constructor
    · rw [← isOpen_compl_iff, isOpen_iff_mem_nhds]
      exact fun s hs ↦ (nearby s).mono fun _ h ↦ mt h.mpr hs
    · rw [isOpen_iff_mem_nhds]
      exact fun s hs ↦ (nearby s).mono fun _ h ↦ h.mp hs
  have h0 : (0 : I) ∈ P := ⟨1, by intro x; simp⟩
  exact (show (1 : I) ∈ P by rw [hp.eq_univ ⟨0, h0⟩]; trivial)

private def vec (q : Q) : E₃ := WithLp.toLp 2 ![q.imI, q.imJ, q.imK]

private lemma continuous_vec : Continuous vec := by
  refine (PiLp.continuous_toLp 2 (fun _ : Fin 3 ↦ ℝ)).comp (continuous_pi fun i ↦ ?_)
  fin_cases i
  · exact Quaternion.continuous_imI
  · exact Quaternion.continuous_imJ
  · exact Quaternion.continuous_imK

private lemma vec_tangent (x : S²) (q : Q) (h : q * imag x = -imag x * q) :
    inner ℝ (vec q) (x : E₃) = 0 := by
  have h₀ := congrArg (fun q : Q ↦ q.re) h
  rw [EuclideanSpace.inner_eq_star_dotProduct, star_trivial, dotProduct, Fin.sum_univ_three]
  change x.val 0 * q.imI + x.val 1 * q.imJ + x.val 2 * q.imK = 0
  simp [imag] at h₀
  nlinarith

private lemma vec_ne (x : S²) (q : Q) (hq : q ≠ 0) (h : q * imag x = -imag x * q) :
    vec q ≠ 0 := by
  intro he
  have hi : q.imI = 0 := congrArg (fun y : E₃ ↦ y 0) he
  have hj : q.imJ = 0 := congrArg (fun y : E₃ ↦ y 1) he
  have hk : q.imK = 0 := congrArg (fun y : E₃ ↦ y 2) he
  have hc : q * imag x = imag x * q := by
    apply Quaternion.ext <;> simp [hi, hj, hk, mul_comm]
  rw [neg_mul, ← hc] at h
  have hz : q * imag x = 0 := by
    have hsum := eq_neg_iff_add_eq_zero.mp h
    rw [← two_mul] at hsum
    apply (mul_eq_zero.mp hsum).resolve_left
    intro h₂
    rw [← one_add_one_eq_two] at h₂
    have := congrArg (fun z : Q ↦ z.re) h₂
    change (1 : ℝ) + 1 = 0 at this
    norm_num at this
  have hh := congrArg (fun y : Q ↦ y * imag x) hz
  simp only [mul_assoc, imag_sq, mul_neg, mul_one, zero_mul, neg_eq_zero] at hh
  exact hq hh

/-- The antipodal map of the two-sphere is not homotopic to the identity. -/
theorem sphere_not_homotopic_antipodal (d : C(S², S²))
    (hd : ∀ x, (d x).val = -x.val) : ¬d.Homotopic (ContinuousMap.id S²) := by
  rintro ⟨H⟩
  obtain ⟨q, hq⟩ := transport H.symm.toContinuousMap
  have hac (x : S²) : q x * imag x = -imag x * q x := by
    have h := (hq x).2
    change q x * imag (H.symm (0, x)) = imag (H.symm (1, x)) * q x at h
    rw [H.symm.apply_zero, H.symm.apply_one] at h
    have hneg : imag (d x) = -imag x := by
      apply Quaternion.ext <;> simp [imag, hd x]
    rw [hneg] at h
    exact h
  obtain ⟨x, hx⟩ := PolishSpaces.hairy_ball_sphere2 _ (continuous_vec.comp q.continuous)
    (fun y ↦ vec_tangent y (q y) (hac y))
  exact vec_ne x (q x) (hq x).1 (hac x) hx

/-- The real projective plane has no H-space structure, as the antipodal deck
transformation of its universal covering is not homotopic to the identity. -/
theorem realProjectivePlane_not_hSpace : ¬AdmitsHSpaceStructure RealProjectivePlane := by
  intro h
  have := CWManifolds.sphere_simplyConnected
  have := CWManifolds.sphere_cwComplexSpace
  have := cw_locallyPathConnected (X := S²)
  have hn (x : S²) : -x.val ∈ sphere (0 : E₃) 1 := by
    rw [mem_sphere_zero_iff_norm, norm_neg, norm_eq_of_mem_sphere x]
  let d : C(S², S²) := ⟨fun x ↦ ⟨-x.val, hn x⟩, continuous_subtypeVal.neg.subtype_mk hn⟩
  apply sphere_not_homotopic_antipodal d (fun _ ↦ rfl)
  exact deck_homotopic_id isCoveringMap_ofSphere RealProjectivePlane.surjective_ofSphere d
    (fun x ↦ (RealProjectivePlane.ofSphere_eq_iff _ _).mpr (Or.inr rfl))

end TopologyByExample.CWComplexes
