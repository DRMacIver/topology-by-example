/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CWTubeFull
public import TopologyByExample.Spaces.CWTubeLevel
public import TopologyByExample.Theorems.SingularHomologyMayerVietoris
public import TopologyByExample.Spaces.CWCircleBase
public import Mathlib.Analysis.Normed.Module.Normalize

/-!
# The sphere of functions with extrema one and minus one

Subtract the value at one fixed vertex and normalise the remaining
coordinates. Every nonconstant function is uniquely translated and
positively rescaled to attain both extreme values. Thus the space of
functions with the prescribed extrema on n + 2 vertices is an n-sphere.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set NormedSpace Metric

namespace TopologyByExample.CWTube

open CWComplexes

variable {V : Type} {n : ℕ} (e : Option (Fin (n + 1)) ≃ V)

private def diff (x : V → ℝ) : EuclideanSpace ℝ (Fin (n + 1)) :=
  WithLp.toLp 2 fun i ↦ x (e (some i)) - x (e none)

private theorem diff_ne (x : FullLevel V) : diff e x.val ≠ 0 := by
  intro he
  have h (v : V) : x.val v = x.val (e none) := by
    obtain ⟨_ | i, rfl⟩ := e.surjective v
    · rfl
    · exact sub_eq_zero.mp (congrArg (fun z ↦ z i) he)
  obtain ⟨_, ⟨i, hi⟩, j, hj⟩ := x.property
  linarith [h i, h j]

private def radial (x : FullLevel V) : EuclSphere n :=
  ⟨normalize (diff e x.val), mem_sphere_zero_iff_norm.mpr (norm_normalize (diff_ne e x))⟩

private theorem continuous_radial : Continuous (radial e) := by
  have hc : Continuous fun x : FullLevel V ↦ diff e x.val := by
    unfold diff
    exact (PiLp.continuous_toLp 2 _).comp (continuous_pi fun i ↦
      ((continuous_apply (e (some i))).comp continuous_subtypeVal).sub
        ((continuous_apply (e none)).comp continuous_subtypeVal))
  exact Continuous.subtype_mk ((hc.norm.inv₀ fun x ↦ norm_ne_zero_iff.mpr (diff_ne e x)).smul hc) _

private theorem radial_inj : Function.Injective (radial e) := by
  intro x y h
  have he : normalize (diff e x.val) = normalize (diff e y.val) := congrArg Subtype.val h
  let r := ‖diff e x.val‖ * ‖diff e y.val‖⁻¹
  have hr : 0 < r :=
    mul_pos (norm_pos_iff.mpr (diff_ne e x)) (inv_pos.mpr (norm_pos_iff.mpr (diff_ne e y)))
  have hx : diff e x.val = r • diff e y.val := by
    calc
      _ = ‖diff e x.val‖ • normalize (diff e x.val) := (norm_smul_normalize _).symm
      _ = _ := by rw [he, NormedSpace.normalize, smul_smul]
  let c := x.val (e none) - r * y.val (e none)
  have ha (i : V) : x.val i = r * y.val i + c := by
    obtain ⟨_ | j, rfl⟩ := e.surjective i
    · unfold c
      ring
    · have hj : x.val (e (some j)) - x.val (e none) =
          r * (y.val (e (some j)) - y.val (e none)) := congrArg (fun z ↦ z j) hx
      unfold c
      linarith
  obtain ⟨bx, ⟨i, hi⟩, j, hj⟩ := x.property
  obtain ⟨by', ⟨k, hk⟩, l, hl⟩ := y.property
  have top : 1 = r + c := by
    apply le_antisymm
    · linarith [ha i, mul_le_mul_of_nonneg_left (abs_le.mp (by' i)).2 hr.le]
    · have := ha k
      rw [hk] at this
      linarith [(abs_le.mp (bx k)).2]
  have bot : -1 = -r + c := by
    apply le_antisymm
    · have := ha l
      rw [hl] at this
      linarith [(abs_le.mp (bx l)).1]
    · linarith [ha j, mul_le_mul_of_nonneg_left (abs_le.mp (by' j)).1 hr.le]
  apply Subtype.ext
  funext v
  rw [ha v, show r = 1 by linarith, show c = 0 by linarith, one_mul, add_zero]

private theorem radial_surj : Function.Surjective (radial e) := by
  let _ : Fintype V := Fintype.ofEquiv _ e
  intro y
  let z : V → ℝ := fun v ↦ Option.elim (e.symm v) 0 y.val
  have hz : diff e z = y.val := by
    ext i
    change z (e (some i)) - z (e none) = _
    simp [z]
  have : Nonempty V := ⟨e none⟩
  obtain ⟨i, _, hi⟩ := Finset.exists_min_image Finset.univ z Finset.univ_nonempty
  obtain ⟨j, _, hj⟩ := Finset.exists_max_image Finset.univ z Finset.univ_nonempty
  have hlt : z i < z j := by
    by_contra! h
    have he (v : V) : z v = z i :=
      le_antisymm ((hj v (Finset.mem_univ _)).trans h) (hi v (Finset.mem_univ _))
    have h0 : diff e z = 0 := by
      ext l
      change z (e (some l)) - z (e none) = 0
      rw [he, he (e none), sub_self]
    have h1 := mem_sphere_zero_iff_norm.mp y.property
    rw [← hz, h0, norm_zero] at h1
    exact zero_ne_one h1
  let r := 2 / (z j - z i)
  have hr : 0 < r := div_pos (by norm_num) (sub_pos.mpr hlt)
  have he : r * (z j - z i) = 2 := div_mul_cancel₀ _ (sub_pos.mpr hlt).ne'
  let x := fun v ↦ r * (z v - z i) - 1
  have hx : x ∈ FullLevel V := by
    refine ⟨fun v ↦ abs_le.mpr ⟨?_, ?_⟩, ⟨j, ?_⟩, i, by simp [x]⟩
    · unfold x
      linarith [mul_nonneg hr.le (sub_nonneg.mpr (hi v (Finset.mem_univ _)))]
    · unfold x
      linarith [mul_le_mul_of_nonneg_left (hj v (Finset.mem_univ _)) hr.le]
    · unfold x
      linarith
  have hy : diff e x = r • y.val := by
    rw [← hz]
    ext l
    change x (e (some l)) - x (e none) = r * (z (e (some l)) - z (e none))
    unfold x
    ring
  refine ⟨⟨x, hx⟩, Subtype.ext ?_⟩
  change normalize (diff e x) = y.val
  rw [hy, normalize_smul_of_pos hr]
  exact normalize_eq_self_of_norm_eq_one (mem_sphere_zero_iff_norm.mp y.property)

/-- Subtracting one coordinate and normalising identifies the ambient
polyhedron with the sphere of dimension two less than the vertex count. -/
private def fullSphere [CompactSpace (FullLevel V)] : FullLevel V ≃ₜ EuclSphere n :=
  Continuous.homeoOfEquivCompactToT2
    (f := Equiv.ofBijective (radial e) ⟨radial_inj e, radial_surj e⟩) (continuous_radial e)

open CWManifolds

/-- The ambient order has torsion-free integral homology. -/
theorem ambient_homology (V : Type) [Fintype V] (h : 3 ≤ Fintype.card V) :
    TorsionFreeHomologySpace (McCord.Realization (Ambient V)) := by
  let k := Fintype.card V - 2
  have hk : 1 ≤ k := by omega
  let e : Option (Fin (k + 1)) ≃ V := Fintype.equivOfCardEq (by
    rw [Fintype.card_option, Fintype.card_fin]
    omega)
  have : CompactSpace (McCord.Realization (Ambient V)) := McCord.compactSpace_realization
  have : CompactSpace (FullLevel V) := (fullHomeo V).compactSpace
  let f := (fullHomeo V).trans (fullSphere e)
  apply (torsionFreeHomologySpace_iff_of_homotopyEquiv f.toHomotopyEquiv).mpr
  refine ⟨fun j ↦ ?_⟩
  by_cases hj : j = 0
  · subst j
    exact torsionFree_of_linearEquiv_int (singularHomologyEuclSphereZeroEquiv ℤ k hk)
  by_cases htop : j = k
  · subst j
    exact torsionFree_of_linearEquiv_int (singularHomologyEuclSphereTopEquiv ℤ k hk)
  exact torsionFree_of_subsingleton (singularHomology_euclSphere_subsingleton ℤ k hk j hj htop)

end TopologyByExample.CWTube
