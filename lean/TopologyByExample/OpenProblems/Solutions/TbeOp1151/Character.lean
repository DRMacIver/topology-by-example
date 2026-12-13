/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0464.Evaluation
public import TopologyByExample.OpenProblems.Solutions.TbeOp1944
public import Mathlib.Topology.LocallyConstant.Basic

/-!
# A character detecting the identity map of the quaternionic sphere

Modulo null-homotopic maps, pointwise multiplication is commutative. Indeed each map can
be replaced in its homotopy class by one trivial on a prescribed hemisphere, so two maps
have representatives with disjoint nonidentity sets. The identity map has nontrivial
class. A character of the quotient detects it, and local constancy of the quotient map
gives continuity.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1151

open Set TbeOp0464
open scoped Quaternion Topology

private abbrev Maps := C(ThreeSphere, ThreeSphere)

/-! ### Compressing a hemisphere to one point -/

private def northVec (x : ThreeSphere) : ℍ :=
  1 + max 0 (-2 * x.val.re) • x.val

private theorem northVec_ne (x : ThreeSphere) {r : ℝ} (hr : 0 ≤ r) :
    northVec x ≠ r • (-x.val) := by
  intro he
  let a := max 0 (-2 * x.val.re)
  have ha : 0 ≤ a := le_max_left _ _
  have h₁ : (1 : ℍ) = (r + a) • (-x.val) := by
    rw [add_smul, smul_neg a, ← sub_eq_add_neg]
    exact eq_sub_of_add_eq he
  have h₂ := congrArg norm h₁
  rw [norm_one, norm_smul, norm_neg, norm_eq_of_mem_sphere, mul_one,
    Real.norm_of_nonneg (add_nonneg hr ha)] at h₂
  rw [← h₂, one_smul] at h₁
  have hx : x.val = -1 := by rw [h₁, neg_neg]
  simp [a, hx] at h₂
  linarith

private theorem northVec_ne_zero (x : ThreeSphere) : northVec x ≠ 0 := by
  simpa using northVec_ne x (le_refl (0 : ℝ))

private def north : Maps where
  toFun x := ⟨NormedSpace.normalize (northVec x), mem_sphere_zero_iff_norm.mpr
    (NormedSpace.norm_normalize (northVec_ne_zero x))⟩
  continuous_toFun := by
    have h : Continuous northVec := by
      have hx : Continuous (fun x : ThreeSphere ↦ x.val) := continuous_subtypeVal
      exact continuous_const.add
        ((continuous_const.max
          (continuous_const.mul (Quaternion.continuous_re.comp hx))).smul hx)
    exact ((h.norm.inv₀ fun x ↦ norm_ne_zero_iff.mpr (northVec_ne_zero x)).smul h).subtype_mk _

private def south : Maps := ⟨fun x ↦ -north (-x), (north.continuous.comp continuous_neg).neg⟩

private theorem north_eq (x : ThreeSphere) (hx : 0 ≤ x.val.re) : north x = 1 := by
  apply Subtype.ext
  change NormedSpace.normalize (northVec x) = 1
  rw [northVec, max_eq_left (by linarith : -2 * x.val.re ≤ 0), zero_smul, add_zero]
  exact NormedSpace.normalize_eq_self_of_norm_eq_one norm_one

private theorem south_eq (x : ThreeSphere) (hx : x.val.re ≤ 0) : south x = -1 := by
  change -north (-x) = -1
  exact congrArg Neg.neg (north_eq _ (by simpa))

private theorem north_ne (x : ThreeSphere) : north x ≠ -x := by
  intro h
  apply northVec_ne x (norm_nonneg (northVec x))
  have hn : NormedSpace.normalize (northVec x) = -x.val := congrArg Subtype.val h
  simpa only [hn] using (NormedSpace.norm_smul_normalize (northVec x)).symm

private theorem north_homotopic : north.Homotopic (ContinuousMap.id ThreeSphere) :=
  homotopic_of_ne_neg _ _ north_ne

private theorem south_homotopic : south.Homotopic (ContinuousMap.id ThreeSphere) := by
  apply homotopic_of_ne_neg
  intro x h
  exact north_ne (-x) (by rw [neg_neg]; exact neg_inj.mp h)

/-! ### The quotient by null-homotopic maps -/

private instance nullNormal : nullGroup.Normal where
  conj_mem := by
    rintro f ⟨H⟩ g
    exact ⟨{
      toFun := fun z ↦ g z.2 * H z * (g z.2)⁻¹
      continuous_toFun := by fun_prop
      map_zero_left := by simp
      map_one_left := by simp
    }⟩

private abbrev Q := Maps ⧸ nullGroup

private def project : Maps →* Q := QuotientGroup.mk' nullGroup

private theorem project_eq {f g : Maps} (h : f.Homotopic g) : project f = project g := by
  obtain ⟨H⟩ := h.symm
  apply QuotientGroup.eq.mpr
  exact ⟨{
    toFun := fun z ↦ (f z.2)⁻¹ * H z
    continuous_toFun := by fun_prop
    map_zero_left := by simp
    map_one_left := by simp
  }⟩

private theorem project_const (a : ThreeSphere) : project (ContinuousMap.const _ a) = 1 := by
  have := CWManifolds.threeSphere_pathConnectedSpace
  apply QuotientGroup.eq_one_iff _ |>.mpr
  exact ContinuousMap.homotopic_const_iff.mpr (PathConnectedSpace.joined a 1)

private def based (f u : Maps) (a : ThreeSphere) : Maps :=
  f.comp u * (ContinuousMap.const _ (f a))⁻¹

private theorem project_based (f u : Maps) (a : ThreeSphere)
    (hu : u.Homotopic (ContinuousMap.id ThreeSphere)) : project (based f u a) = project f := by
  rw [based, map_mul, map_inv, project_const, inv_one, mul_one]
  exact project_eq ((ContinuousMap.Homotopic.refl f).comp hu)

private theorem project_comm (f g : Maps) : project f * project g = project g * project f := by
  have hc : based f north 1 * based g south (-1) = based g south (-1) * based f north 1 := by
    ext x : 1
    rcases le_total 0 x.val.re with h | h
    · simp [based, north_eq x h]
    · simp [based, south_eq x h]
  rw [← project_based f north 1 north_homotopic, ← project_based g south (-1) south_homotopic,
    ← map_mul, hc, map_mul]

private instance quotientComm : CommGroup Q where
  mul_comm a b := by
    obtain ⟨f, rfl⟩ := QuotientGroup.mk'_surjective nullGroup a
    obtain ⟨g, rfl⟩ := QuotientGroup.mk'_surjective nullGroup b
    exact project_comm f g

private theorem project_locallyConstant : IsLocallyConstant project := by
  rw [IsLocallyConstant.iff_eventually_eq]
  intro f
  have h : ∀ᶠ g : Maps in 𝓝 f, ∀ x ∈ (univ : Set ThreeSphere), g x ≠ -(f x) := by
    apply isCompact_univ.eventually_forall_of_forall_eventually
    intro x _
    have ho : IsOpen {z : Maps × ThreeSphere | z.1 z.2 ≠ -(f z.2)} :=
      isOpen_ne_fun continuous_eval (f.continuous.comp continuous_snd).neg
    exact ho.mem_nhds (fun he ↦ id_notMem_antipodeLocus ⟨f x, he⟩)
  filter_upwards [h] with g hg
  exact project_eq (homotopic_of_ne_neg g f fun x ↦ hg x (mem_univ _))

private theorem project_id_ne : project (ContinuousMap.id ThreeSphere) ≠ 1 := by
  intro h
  have h₀ : (ContinuousMap.id ThreeSphere).Homotopic 1 := (QuotientGroup.eq_one_iff _).mp h
  exact CWManifolds.threeSphere_not_contractible
    ((contractible_iff_id_nullhomotopic _).mpr ⟨1, h₀⟩)

/-- A continuous homomorphism to a compact Hausdorff abelian group kills all the
null-homotopic maps and detects the identity map of the sphere. We take the circle as
the target, using the separating characters from the solution to TBE-OP-1944. -/
theorem exists_character :
    ∃ (K : Type) (_ : CommGroup K) (_ : TopologicalSpace K) (f : C(ThreeSphere, ThreeSphere) →* K),
      IsTopologicalGroup K ∧ T2Space K ∧ CompactSpace K ∧ Continuous f ∧
        (∀ g : G, f g.toMap = 1) ∧ f (ContinuousMap.id ThreeSphere) ≠ 1 := by
  let a := Additive.ofMul (project (ContinuousMap.id ThreeSphere))
  have ha : a ≠ 0 := project_id_ne
  let c : Additive Q →+ AddCircle (1 : ℚ) := TbeOp1944.separatingCharacter a
  let ψ : Q →* Multiplicative (AddCircle (1 : ℝ)) :=
    AddMonoidHom.toMultiplicativeRight (TbeOp1944.ratCircleToRealCircle.comp c)
  refine ⟨Multiplicative (AddCircle (1 : ℝ)), inferInstance, inferInstance, ψ.comp project,
    inferInstance, inferInstance, inferInstance, (project_locallyConstant.comp ψ).continuous,
    ?_, ?_⟩
  · intro g
    have hg : project g.toMap = 1 := (QuotientGroup.eq_one_iff _).mpr g.null
    rw [MonoidHom.comp_apply, hg, map_one]
  · change TbeOp1944.ratCircleToRealCircle (c a) ≠ 0
    rw [Ne, map_eq_zero_iff _ TbeOp1944.ratCircleToRealCircle_injective]
    exact TbeOp1944.separatingCharacter_apply_self ha

end TopologyByExample.OpenProblems.Solutions.TbeOp1151
