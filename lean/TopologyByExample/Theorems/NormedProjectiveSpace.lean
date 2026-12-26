/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman, David R. MacIver
-/
module

public import Mathlib.Topology.Algebra.Projectivization
public import Mathlib.LinearAlgebra.Projectivization.Action
public import Mathlib.Analysis.Quaternion
public import TopologyByExample.Spaces.CWConnectedSumSphere

/-!
# Projective spaces over normed division rings

Unit quaternions form a compact group. Two normalized vectors give the
same point of projective space precisely when related by a unit quaternion.
The closedness of this relation gives the Hausdorff property without any
commutativity hypothesis. The same argument works over any proper normed
division ring containing the real numbers isometrically.

The homogeneity argument adapts the proof for the complex projective plane,
written by Codex working under the direction of Lucas Wiman.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Metric Topology Projectivization
open scoped LinearAlgebra.Projectivization

namespace TopologyByExample.NormedProjective

variable (K V : Type) [NormedDivisionRing K] [NormedAlgebra ℝ K]
  [NormedAddCommGroup V] [NormedSpace ℝ V] [Module K V]
  [IsScalarTower ℝ K V]

/-- The scalar action of a real number through the division ring. -/
theorem real_smul (r : ℝ) (v : V) : algebraMap ℝ K r • v = r • v :=
  IsScalarTower.algebraMap_smul K r v

/-- Normalize a representative by a positive real scalar. -/
def unitVector (v : {v : V // v ≠ 0}) : V := ‖v.val‖⁻¹ • v.val

theorem continuous_unitVector : Continuous (unitVector V) :=
  (continuous_subtypeVal.norm.inv₀ fun v ↦ norm_ne_zero_iff.mpr v.property).smul
    continuous_subtypeVal

theorem norm_unitVector (v : {v : V // v ≠ 0}) : ‖unitVector V v‖ = 1 := by
  rw [unitVector, norm_smul, norm_inv, norm_norm, inv_mul_cancel₀ (norm_ne_zero_iff.mpr v.property)]

theorem unitVector_ne (v : {v : V // v ≠ 0}) : unitVector V v ≠ 0 :=
  norm_ne_zero_iff.mp ((norm_unitVector V v).trans_ne one_ne_zero)

theorem mk_unitVector (v : {v : V // v ≠ 0}) :
    mk K (unitVector V v) (unitVector_ne V v) = mk' K v :=
  (mk_eq_mk_iff' K _ _ _ _).mpr ⟨algebraMap ℝ K ‖v.val‖⁻¹, real_smul K V _ _⟩

variable [NormSMulClass K V]

/-- The projective equivalence relation can be tested on the unit sphere. -/
theorem mk_eq_iff_unit (v w : {v : V // v ≠ 0}) :
    mk' K v = mk' K w ↔ ∃ u : sphere (0 : K) 1, u.val • unitVector V w = unitVector V v := by
  rw [← mk_unitVector K V v, ← mk_unitVector K V w, mk_eq_mk_iff']
  refine ⟨?_, fun ⟨u, hu⟩ ↦ ⟨u.val, hu⟩⟩
  rintro ⟨u, hu⟩
  have he := congrArg norm hu
  rw [norm_smul, norm_unitVector, norm_unitVector, mul_one] at he
  exact ⟨⟨u, mem_sphere_zero_iff_norm.mpr he⟩, hu⟩

/-- The projectivization of a normed space over a proper normed division
ring is Hausdorff. -/
theorem t2 [ProperSpace K] : T2Space (ℙ K V) := by
  let P := {v : V // v ≠ 0}
  let S := sphere (0 : K) 1
  have hq := Projectivization.isOpenQuotientMap_mk' (K := K) (V := V)
  have h := (hq.prodMap hq).isQuotientMap
  rw [t2_iff_isClosed_diagonal, ← isOpen_compl_iff, ← h.isOpen_preimage,
    preimage_compl, isOpen_compl_iff]
  let C : Set ((P × P) × S) := {z | z.2.val • unitVector V z.1.2 = unitVector V z.1.1}
  have hc : IsClosed C := isClosed_eq
    ((continuous_subtypeVal.comp continuous_snd).smul
      ((continuous_unitVector V).comp continuous_fst.snd))
    ((continuous_unitVector V).comp continuous_fst.fst)
  have he : (Prod.map (mk' K) (mk' K)) ⁻¹' diagonal (ℙ K V) = Prod.fst '' C := by
    ext ⟨v, w⟩
    change mk' K v = mk' K w ↔ _
    rw [mk_eq_iff_unit]
    refine ⟨fun ⟨u, hu⟩ ↦ ⟨((v, w), u), hu, rfl⟩, ?_⟩
    rintro ⟨⟨⟨x, y⟩, u⟩, hu, hxy⟩
    change (x, y) = (v, w) at hxy
    cases hxy
    exact ⟨u, hu⟩
  rw [he]
  exact isClosedMap_fst_of_compactSpace _ hc

omit [NormSMulClass K V] in
/-- Each projective point has a unit representative. -/
theorem compact [ProperSpace V] : CompactSpace (ℙ K V) := by
  let S := sphere (0 : V) 1
  have hne (v : S) : v.val ≠ 0 := ne_zero_of_mem_unit_sphere v
  let f (v : S) := mk K v.val (hne v)
  have hf : Continuous f := Projectivization.continuous_mk continuous_subtypeVal hne
  have hs : Function.Surjective f := by
    intro p
    obtain ⟨v, rfl⟩ := (Projectivization.isQuotientMap_mk' (K := K) (V := V)).surjective p
    exact ⟨⟨unitVector V v, mem_sphere_zero_iff_norm.mpr (norm_unitVector V v)⟩,
      mk_unitVector K V v⟩
  exact hs.compactSpace hf

omit [NormSMulClass K V] in
/-- Projective linear transformations act transitively. -/
theorem homogeneous [FiniteDimensional ℝ V] : HomogeneousSpace (ℙ K V) := by
  refine ⟨fun x y ↦ ?_⟩
  by_cases h : x = y
  · exact ⟨Homeomorph.refl _, h⟩
  obtain ⟨g, hg, _⟩ := MulAction.is_two_pretransitive_iff.mp
    (Projectivization.linearEquiv_is_two_pretransitive K V) h (Ne.symm h)
  have hcont (f : V ≃ₗ[K] V) : Continuous (fun z : ℙ K V ↦ f • z) :=
    Projectivization.continuous_map (f := f.toLinearMap) f.injective
      (f.toLinearMap.restrictScalars ℝ).continuous_of_finiteDimensional
  exact ⟨⟨MulAction.toPerm g, hcont g, hcont g⁻¹⟩, hg⟩

end TopologyByExample.NormedProjective
