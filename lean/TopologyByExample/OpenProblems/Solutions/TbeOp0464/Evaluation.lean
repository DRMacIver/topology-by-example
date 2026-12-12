/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0464.Basic

/-!
# The compact family of quaternionic evaluation representations

Each unit quaternion gives a special unitary matrix. Its first row recovers the quaternion.
Restricting a Chu quasi-representation to the family of two-dimensional evaluations and
retaining the first row therefore recovers a sphere map. This operation is continuous for
the compact-open topologies.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0464

open Opit2Ch38To55

/-- The matrix of the unit quaternion with coordinates `(a,b,c,d)` has first row
`(a + bi, c + di)` and second row `(-c + di, a - bi)`. -/
def quat (x : ThreeSphere) : UnitaryMatrix 2 :=
  ⟨![![⟨x.val.re, x.val.imI⟩, ⟨x.val.imJ, x.val.imK⟩],
      ![⟨-x.val.imJ, x.val.imK⟩, ⟨x.val.re, -x.val.imI⟩]], by
    have h := Quaternion.normSq_eq_norm_mul_self x.val
    rw [Quaternion.normSq_def', norm_eq_of_mem_sphere, one_mul] at h
    intro i j
    fin_cases i <;> fin_cases j <;> apply Complex.ext <;>
      norm_num [Fin.sum_univ_two, Complex.star_def] <;> linarith⟩

/-- The quaternionic representation preserves the unit. -/
theorem quat_one : (quat 1).val = matId 2 := by
  funext i j
  fin_cases i <;> fin_cases j <;> apply Complex.ext <;>
    norm_num [quat, matId]

/-- The quaternionic representation preserves multiplication. -/
theorem quat_mul (x y : ThreeSphere) :
    (quat (x * y)).val = matMul (quat x).val (quat y).val := by
  funext i j
  fin_cases i <;> fin_cases j <;> apply Complex.ext <;>
    simp [quat, matMul, Fin.sum_univ_two] <;> ring

private theorem continuous_pair {X : Type} [TopologicalSpace X] {a b : X → ℝ}
    (ha : Continuous a) (hb : Continuous b) : Continuous fun x ↦ (⟨a x, b x⟩ : ℂ) := by
  exact (ha.ofReal.add (hb.ofReal.mul continuous_const)).congr fun x ↦
    Complex.re_add_im (⟨a x, b x⟩ : ℂ)

/-- Continuity of the unitary representation of the sphere. -/
theorem continuous_quat : Continuous quat := by
  have h : Continuous (fun q : ThreeSphere ↦ q.val) := continuous_subtypeVal
  have ha := Quaternion.continuous_re.comp h
  have hb := Quaternion.continuous_imI.comp h
  have hc := Quaternion.continuous_imJ.comp h
  have hd := Quaternion.continuous_imK.comp h
  refine Continuous.subtype_mk (continuous_pi fun i ↦ continuous_pi fun j ↦ ?_) _
  fin_cases i <;> fin_cases j
  · exact continuous_pair ha hb
  · exact continuous_pair hc hd
  · exact continuous_pair hc.neg hd
  · exact continuous_pair ha hb.neg

/-- Reading the first row as a quaternion maps the full unitary group to the unit sphere. -/
def firstRow : C(UnitaryMatrix 2, ThreeSphere) where
  toFun A :=
    ⟨⟨(A.val 0 0).re, (A.val 0 0).im, (A.val 0 1).re, (A.val 0 1).im⟩, by
      rw [mem_sphere_zero_iff_norm]
      apply (sq_eq_sq₀ (norm_nonneg _) zero_le_one).mp
      rw [sq, ← Quaternion.normSq_eq_norm_mul_self, Quaternion.normSq_def']
      have h := congrArg Complex.re (A.property 0 0)
      norm_num [Fin.sum_univ_two, Complex.star_def] at h
      dsimp
      linarith⟩
  continuous_toFun := by
    let coords : UnitaryMatrix 2 → Fin 4 → ℝ := fun A ↦
      ![(A.val 0 0).re, (A.val 0 0).im, (A.val 0 1).re, (A.val 0 1).im]
    have hc : Continuous coords := by
      apply continuous_pi
      intro i
      have h : ∀ j : Fin 2, Continuous (fun A : UnitaryMatrix 2 ↦ A.val 0 j) :=
        fun j ↦ (continuous_apply j).comp ((continuous_apply 0).comp continuous_subtypeVal)
      fin_cases i
      · exact Complex.continuous_re.comp (h 0)
      · exact Complex.continuous_im.comp (h 0)
      · exact Complex.continuous_re.comp (h 1)
      · exact Complex.continuous_im.comp (h 1)
    exact (Quaternion.linearIsometryEquivTuple.symm.continuous.comp
      ((PiLp.continuous_toLp 2 (fun _ : Fin 4 ↦ ℝ)).comp hc)).subtype_mk _

/-- The first row is a left inverse to the quaternionic representation. -/
@[simp] theorem firstRow_quat (x : ThreeSphere) : firstRow (quat x) = x := rfl

/-- The family of point evaluations into the two-dimensional unitary group. -/
def rho (x : ThreeSphere) : FinUnitaryRep G 2 :=
  ⟨⟨fun g ↦ quat (g.toMap x), continuous_of_discreteTopology⟩,
    quat_one, fun g h ↦ quat_mul (g.toMap x) (h.toMap x)⟩

/-- Evaluation at a sphere point, in matrix coordinates. -/
theorem rho_apply (x : ThreeSphere) (g : G) : (rho x).val g = quat (g.toMap x) := rfl

/-- The compact-open topology for maps out of the discrete group is pointwise. -/
theorem continuous_rho : Continuous rho := by
  have hc : Continuous (fun x : ThreeSphere ↦ fun g : G ↦ quat (g.toMap x)) :=
    continuous_pi fun g ↦ continuous_quat.comp g.toMap.continuous
  exact (ContinuousMap.homeoFnOfDiscrete.symm.continuous.comp hc).subtype_mk _

/-- The family of point evaluations separates the elements of the discrete group. -/
theorem isMAP : IsMAPGroup G := by
  intro g hg
  by_contra! h
  apply hg
  apply G.ext
  intro x
  have he : quat (g.toMap x) = quat 1 := Subtype.ext ((h 2 (rho x)).trans quat_one.symm)
  exact congrArg firstRow he

/-- The sphere map detected by the compact family of evaluation representations. -/
def traceMap : C(ChuQuasiDual G, C(ThreeSphere, ThreeSphere)) where
  toFun p := firstRow.comp ((p.val 2).comp ⟨rho, continuous_rho⟩)
  continuous_toFun :=
    (ContinuousMap.continuous_postcomp firstRow).comp
      ((ContinuousMap.continuous_precomp ⟨rho, continuous_rho⟩).comp
        ((continuous_apply 2).comp continuous_subtypeVal))

/-- Pointwise formula for the sphere map of a quasi-representation. -/
theorem traceMap_apply (p : ChuQuasiDual G) (x : ThreeSphere) :
    traceMap p x = firstRow (p.val 2 (rho x)) := rfl

/-- The sphere map of an evaluation is the null-homotopic map that defines it. -/
theorem traceMap_eval (p : ChuQuasiDual G) (g : G)
    (he : ∀ (n : ℕ) (π : FinUnitaryRep G n), p.val n π = π.val g) :
    traceMap p = g.toMap := by
  ext x : 1
  rw [traceMap_apply, he, rho_apply, firstRow_quat]

/-- The sphere maps that take at least one point to its antipode. -/
def antipodeLocus : Set C(ThreeSphere, ThreeSphere) := {f | ∃ x, f x = -x}

/-- Compactness of the sphere makes the antipode condition closed in the compact-open topology. -/
theorem isClosed_antipodeLocus : IsClosed antipodeLocus := by
  let E := {z : C(ThreeSphere, ThreeSphere) × ThreeSphere | z.1 z.2 = -z.2}
  have hc : IsClosed E := isClosed_eq continuous_eval continuous_snd.neg
  have he : antipodeLocus = Prod.fst '' E := by
    ext f
    constructor
    · rintro ⟨x, hx⟩
      exact ⟨(f, x), hx, rfl⟩
    · rintro ⟨⟨f, x⟩, hx, rfl⟩
      exact ⟨x, hx⟩
  exact he.symm ▸ isClosedMap_fst_of_compactSpace E hc

/-- Every null-homotopic map takes some point to its antipode. Otherwise the identity
would be homotopic to a constant map, contradicting noncontractibility of the sphere. -/
theorem mem_antipodeLocus (g : G) : g.toMap ∈ antipodeLocus := by
  by_contra h
  have hh := homotopic_of_ne_neg g.toMap (ContinuousMap.id ThreeSphere)
    (fun x he ↦ h ⟨x, he⟩)
  exact CWManifolds.threeSphere_not_contractible
    ((contractible_iff_id_nullhomotopic _).mpr ⟨1, hh.symm.trans g.null⟩)

/-- The identity has no antipodal value. -/
theorem id_notMem_antipodeLocus : ContinuousMap.id ThreeSphere ∉ antipodeLocus := by
  rintro ⟨x, hx⟩
  have he : x.val = -x.val := congrArg Subtype.val hx
  have h₀ : x.val = 0 := by
    apply smul_right_injective _ (two_ne_zero : (2 : ℝ) ≠ 0)
    simp only [two_smul ℝ, add_zero]
    exact eq_neg_iff_add_eq_zero.mp he
  have hn := norm_eq_of_mem_sphere x
  rw [h₀, norm_zero] at hn
  exact zero_ne_one hn

/-- A quasi-representation whose trace is the identity cannot be approximated by evaluations. -/
theorem not_dense_of_trace_id (p : ChuQuasiDual G) (hp : traceMap p = ContinuousMap.id _) :
    ¬ Dense {q : ChuQuasiDual G | ∃ g : G, ∀ (n : ℕ) (π : FinUnitaryRep G n),
      q.val n π = π.val g} := by
  intro hd
  have hc := isClosed_antipodeLocus.preimage traceMap.continuous
  have he : traceMap p ∈ antipodeLocus := by
    refine closure_minimal ?_ hc (hd p)
    rintro q ⟨g, hg⟩
    change traceMap q ∈ antipodeLocus
    rw [traceMap_eval q g hg]
    exact mem_antipodeLocus g
  exact id_notMem_antipodeLocus (hp ▸ he)

end TopologyByExample.OpenProblems.Solutions.TbeOp0464
