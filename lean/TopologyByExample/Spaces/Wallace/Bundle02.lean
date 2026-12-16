/-
Copyright (c) 2026 Juliane Trianon Fraga et al. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Juliane Trianon Fraga, Vinicius de Oliveira Rodrigues, Lucas Wiman
-/
module

public import Mathlib.Algebra.Category.Grp.Injective
public import Mathlib.Algebra.Group.Subgroup.Ker
public import Mathlib.Algebra.Module.CharacterModule
public import Mathlib.Analysis.Fourier.AddCircleMulti
public import Mathlib.Analysis.Normed.Group.AddCircle
public import Mathlib.Analysis.SpecificLimits.Basic
public import Mathlib.Data.Fin.Tuple.Basic
public import Mathlib.Data.Finset.Lattice.Basic
public import Mathlib.Data.Finset.SDiff
public import Mathlib.MeasureTheory.Group.Integral
public import Mathlib.MeasureTheory.Integral.BoundedContinuousFunction
public import Mathlib.MeasureTheory.Measure.Haar.Basic
public import Mathlib.Topology.Algebra.Group.ClosedSubgroup
public import Mathlib.Topology.ContinuousMap.Bounded.ArzelaAscoli
public import Mathlib.Topology.MetricSpace.Closeds
public import Mathlib.Topology.MetricSpace.UniformConvergence
public import Mathlib.Topology.Separation.CompletelyRegular
public import Mathlib.Topology.Sets.VietorisTopology
public import TopologyByExample.Spaces.Wallace.Bundle01

/-!
# `TopologyByExample.Spaces.Wallace.Bundle02`

Consolidated from 11 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Spaces.Wallace.UniformKronecker
section _Consolidated_001

/-!
# Algebraic foundations for the uniform Kronecker lemma

This file isolates the exact (non-quantitative) character-extension argument used in the paper.
The remaining quantitative statement is developed on top of these declarations.

## Provenance

Adapted from the Lean companion of J. T. Fraga and V. de O. Rodrigues, *The Wallace problem and
countably compact torsion-free Abelian groups in ZFC* (arXiv:2608.17317, preprint), repository
https://github.com/vo-rodrigues/wallace-problem-zfc-paper,
commit `23756864de1f14e272dafb070b97fcdc7cbc75c5`,
file `lean/Wallace/UniformKronecker.lean`, released under the Apache License 2.0.
Changes: ported from Lean 4.30 and Mathlib `v4.30.0` to this repository's pinned Lean and
Mathlib and to the module system; namespace `Wallace` moved to `TopologyByExample.Wallace`;
proofs repaired for Mathlib API changes (`AddCircle.fourier`, `continuous_subtypeVal`, `simp`
normal forms), an import added for `integral_add_left_eq_self`, subtype projections
written as `.val`/`.property` and `letI` replaced in proofs; no statement changed.

The upstream file was generated with assistance from OpenAI Codex (powered by the GPT-5.6 Sol
model) under the direction of J. T. Fraga and V. de O. Rodrigues. This port was made by Claude
(Anthropic's AI model) working under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

open scoped BigOperators

noncomputable section

universe u

namespace TopologyByExample.Wallace

open Filter Set TopologicalSpace Topology

/-- The homomorphism which evaluates an integer relation on a finite tuple. -/
def relationMap {G : Type u} [AddCommGroup G] {m : ℕ} (z : Fin m → G) :
    (Fin m → ℤ) →+ G where
  toFun a := ∑ i, a i • z i
  map_zero' := by simp
  map_add' a b := by
    simp only [Pi.add_apply, add_zsmul]
    exact Finset.sum_add_distrib

@[simp]
theorem relationMap_single {G : Type u} [AddCommGroup G] {m : ℕ}
    (z : Fin m → G) (i : Fin m) :
    relationMap z (Pi.single i 1) = z i := by
  classical
  simp [relationMap]

/-- Evaluation of an integer vector on a tuple in the unit additive torus. -/
def torusRelationMap {m : ℕ} (t : Fin m → UnitAddCircle) :
    (Fin m → ℤ) →+ UnitAddCircle :=
  relationMap t

@[simp]
theorem torusRelationMap_single {m : ℕ} (t : Fin m → UnitAddCircle) (i : Fin m) :
    torusRelationMap t (Pi.single i 1) = t i :=
  relationMap_single t i

/-- The subgroup of integer relations on a tuple. -/
abbrev relationGroup {G : Type u} [AddCommGroup G] {m : ℕ} (z : Fin m → G) :
    AddSubgroup (Fin m → ℤ) :=
  (relationMap z).ker

theorem mem_relationGroup_iff {G : Type u} [AddCommGroup G] {m : ℕ}
    (z : Fin m → G) (a : Fin m → ℤ) :
    a ∈ relationGroup z ↔ ∑ i, a i • z i = 0 := by
  rfl

/-- A target tuple respects every relation of `z`. -/
def RespectsRelations {G : Type u} [AddCommGroup G] {m : ℕ}
    (z : Fin m → G) (t : Fin m → UnitAddCircle) : Prop :=
  (relationMap z).ker ≤ (torusRelationMap t).ker

theorem respectsRelations_iff {G : Type u} [AddCommGroup G] {m : ℕ}
    (z : Fin m → G) (t : Fin m → UnitAddCircle) :
    RespectsRelations z t ↔
      ∀ a : Fin m → ℤ, (∑ i, a i • z i = 0) → (∑ i, a i • t i = 0) := by
  rfl

/-- Supremum norm (height) of an integer vector with finite index type. -/
def intVectorHeight {m : ℕ} (a : Fin m → ℤ) : ℕ :=
  Finset.univ.sup fun i => (a i).natAbs

theorem natAbs_le_intVectorHeight {m : ℕ} (a : Fin m → ℤ) (i : Fin m) :
    (a i).natAbs ≤ intVectorHeight a := by
  exact Finset.le_sup (f := fun j => (a j).natAbs) (Finset.mem_univ i)

/-- A target tuple respects all relations of height at most `q`. -/
def RespectsRelationsUpTo {G : Type u} [AddCommGroup G] {m : ℕ}
    (q : ℕ) (z : Fin m → G) (t : Fin m → UnitAddCircle) : Prop :=
  ∀ a : Fin m → ℤ, intVectorHeight a ≤ q →
    relationMap z a = 0 → torusRelationMap t a = 0

theorem RespectsRelations.respectsRelationsUpTo
    {G : Type u} [AddCommGroup G] {m : ℕ}
    {z : Fin m → G} {t : Fin m → UnitAddCircle}
    (h : RespectsRelations z t) (q : ℕ) :
    RespectsRelationsUpTo q z t := by
  intro a _ha haz
  exact h haz

/-- `q` is a uniform Kronecker bound for tuples of length `m` and error `ε`. -/
def IsUniformKroneckerBound (m : ℕ) (ε : ℝ) (q : ℕ) : Prop :=
  ∀ {G : Type u} [AddCommGroup G] (z : Fin m → G) (t : Fin m → UnitAddCircle),
    RespectsRelationsUpTo q z t →
      ∃ χ : G →+ UnitAddCircle, ∀ i, ‖χ (z i) - t i‖ < ε

/-- A target which respects all relations defines a homomorphism on the range generated by the
tuple. -/
def homOnTupleRange {G : Type u} [AddCommGroup G] {m : ℕ}
    (z : Fin m → G) (t : Fin m → UnitAddCircle)
    (h : RespectsRelations z t) : (relationMap z).range →+ UnitAddCircle := by
  let inv : (relationMap z).range → (Fin m → ℤ) :=
    Function.surjInv (relationMap z).rangeRestrict_surjective
  exact (relationMap z).rangeRestrict.liftOfRightInverse inv
    (Function.rightInverse_surjInv (relationMap z).rangeRestrict_surjective)
    ⟨torusRelationMap t, by simp only [AddMonoidHom.ker_rangeRestrict]; exact h⟩

theorem homOnTupleRange_comp {G : Type u} [AddCommGroup G] {m : ℕ}
    (z : Fin m → G) (t : Fin m → UnitAddCircle)
    (h : RespectsRelations z t) :
    (homOnTupleRange z t h).comp (relationMap z).rangeRestrict = torusRelationMap t := by
  let inv : (relationMap z).range → (Fin m → ℤ) :=
    Function.surjInv (relationMap z).rangeRestrict_surjective
  exact (relationMap z).rangeRestrict.liftOfRightInverse_comp inv
    (Function.rightInverse_surjInv (relationMap z).rangeRestrict_surjective)
    ⟨torusRelationMap t, by simp only [AddMonoidHom.ker_rangeRestrict]; exact h⟩

/-- Exact finite Kronecker extension: a target tuple which respects all integer relations is the
restriction of a character of the ambient Abelian group. -/
theorem exists_character_of_respectsRelations
    {G : Type u} [AddCommGroup G] {m : ℕ}
    (z : Fin m → G) (t : Fin m → UnitAddCircle)
    (h : RespectsRelations z t) :
    ∃ χ : G →+ UnitAddCircle, ∀ i, χ (z i) = t i := by
  obtain ⟨χ, hχ⟩ := (Module.Baer.of_divisible UnitAddCircle).extension_property_addMonoidHom
    (relationMap z).range.subtype (relationMap z).range.subtype_injective
    (homOnTupleRange z t h)
  refine ⟨χ, fun i => ?_⟩
  have hcomp : χ.comp (relationMap z).range.subtype = homOnTupleRange z t h := hχ
  have hrange := DFunLike.congr_fun hcomp ((relationMap z).rangeRestrict (Pi.single i 1))
  have htuple := DFunLike.congr_fun (homOnTupleRange_comp z t h) (Pi.single i 1)
  simpa only [AddMonoidHom.comp_apply, AddSubgroup.coe_subtype,
    AddMonoidHom.coe_rangeRestrict, relationMap_single, torusRelationMap_single] using
      hrange.trans htuple

/-- Characters into the unit additive circle separate points of every torsion-free Abelian
group. -/
theorem exists_character_ne_zero {G : Type u} [AddCommGroup G] [IsAddTorsionFree G]
    {x : G} (hx : x ≠ 0) :
    ∃ χ : G →+ UnitAddCircle, χ x ≠ 0 := by
  let z : Fin 1 → G := fun _ => x
  let t : Fin 1 → UnitAddCircle := fun _ => (1 / 2 : ℝ)
  have hrel : RespectsRelations z t := by
    rw [respectsRelations_iff]
    intro a ha
    have ha0 : a 0 = 0 := by
      have : a 0 • x = 0 := by simpa [z] using ha
      exact (IsAddTorsionFree.zsmul_eq_zero_iff_left hx).mp this
    simp [t, ha0]
  obtain ⟨χ, hχ⟩ := exists_character_of_respectsRelations z t hrel
  refine ⟨χ, ?_⟩
  have hχx : χ x = ((1 / 2 : ℝ) : UnitAddCircle) := by simpa [z, t] using hχ 0
  rw [hχx]
  intro hzero
  rw [AddCircle.coe_eq_zero_iff] at hzero
  obtain ⟨n, hn⟩ := hzero
  have hnR : (n : ℝ) = 1 / 2 := by simpa using hn
  have hn' : (2 : ℝ) * (n : ℝ) = 1 := by linarith
  have hnInt : (2 : ℤ) * n = 1 := by exact_mod_cast hn'
  omega

/-! ## Algebraic separation into the real unit circle -/

/-- The embedding of the rational additive circle into the real additive circle. -/
noncomputable def rationalCircleToUnit : AddCircle (1 : ℚ) →+ UnitAddCircle :=
  QuotientAddGroup.map (AddSubgroup.zmultiples (1 : ℚ))
    (AddSubgroup.zmultiples (1 : ℝ)) (Rat.castHom ℝ).toAddMonoidHom (by
      rintro x hx
      rw [AddSubgroup.mem_comap]
      rw [AddSubgroup.mem_zmultiples_iff] at hx ⊢
      obtain ⟨n, rfl⟩ := hx
      exact ⟨n, by simp⟩)

private theorem rationalCircleToUnit_eq_zero
    (x : AddCircle (1 : ℚ)) (hx : rationalCircleToUnit x = 0) : x = 0 := by
  induction x using QuotientAddGroup.induction_on
  rename_i q
  change (((q : ℝ) : UnitAddCircle) = 0) at hx
  rw [AddCircle.coe_eq_zero_iff] at hx ⊢
  obtain ⟨n, hn⟩ := hx
  refine ⟨n, ?_⟩
  norm_num at hn ⊢
  exact_mod_cast hn

theorem rationalCircleToUnit_injective : Function.Injective rationalCircleToUnit := by
  intro x y hxy
  rw [← sub_eq_zero]
  apply rationalCircleToUnit_eq_zero
  simpa using sub_eq_zero.mpr hxy

/-- Characters into the real unit circle separate points of every Abelian group.  The
`CharacterModule` theorem supplies a rational-circle character and the preceding embedding changes
the codomain without losing its nonzero value. -/
theorem exists_unit_character_apply_ne_zero
    {A : Type u} [AddCommGroup A] {a : A} (ha : a ≠ 0) :
    ∃ c : A →+ UnitAddCircle, c a ≠ 0 := by
  obtain ⟨c, hc⟩ := CharacterModule.exists_character_apply_ne_zero_of_ne_zero ha
  refine ⟨rationalCircleToUnit.comp c, ?_⟩
  intro hz
  apply hc
  apply rationalCircleToUnit_injective
  rw [map_zero]; exact hz

/-! ## Relation annihilators and their distance functions -/

/-- The annihilator in the finite torus of a subgroup of integer relations. -/
def integerAnnihilator {m : ℕ} (R : AddSubgroup (Fin m → ℤ)) :
    AddSubgroup (UnitAddTorus (Fin m)) where
  carrier := {x | ∀ a ∈ R, torusRelationMap x a = 0}
  zero_mem' := by
    intro a _ha
    simp [torusRelationMap, relationMap]
  add_mem' {x y} hx hy a ha := by
    change (∀ a ∈ R, ∑ i, a i • x i = 0) at hx
    change (∀ a ∈ R, ∑ i, a i • y i = 0) at hy
    change ∑ i, a i • (x i + y i) = 0
    simp_rw [smul_add, Finset.sum_add_distrib, hx a ha, hy a ha, add_zero]
  neg_mem' {x} hx a ha := by
    change (∀ a ∈ R, ∑ i, a i • x i = 0) at hx
    change ∑ i, a i • (-x i) = 0
    simp_rw [smul_neg, Finset.sum_neg_distrib, hx a ha, neg_zero]

@[simp]
theorem mem_integerAnnihilator_iff {m : ℕ} {R : AddSubgroup (Fin m → ℤ)}
    {x : UnitAddTorus (Fin m)} :
    x ∈ integerAnnihilator R ↔ ∀ a ∈ R, torusRelationMap x a = 0 :=
  Iff.rfl

theorem isClosed_integerAnnihilator {m : ℕ} (R : AddSubgroup (Fin m → ℤ)) :
    IsClosed (integerAnnihilator R : Set (UnitAddTorus (Fin m))) := by
  rw [show (integerAnnihilator R : Set (UnitAddTorus (Fin m))) =
      ⋂ a : Fin m → ℤ, ⋂ (_ha : a ∈ R), {x | torusRelationMap x a = 0} by
    ext x
    simp [integerAnnihilator]]
  refine isClosed_biInter fun a _ha ↦ ?_
  change IsClosed {x : UnitAddTorus (Fin m) | (∑ i, a i • x i) = 0}
  exact isClosed_singleton.preimage (by fun_prop)

/-- The annihilator, bundled as a nonempty compact subset of the finite torus. -/
def integerAnnihilatorCompact {m : ℕ} (R : AddSubgroup (Fin m → ℤ)) :
    NonemptyCompacts (UnitAddTorus (Fin m)) :=
  ⟨⟨integerAnnihilator R,
      (isClosed_integerAnnihilator R).isCompact⟩,
    ⟨0, (integerAnnihilator R).zero_mem⟩⟩

@[simp]
theorem coe_integerAnnihilatorCompact {m : ℕ} (R : AddSubgroup (Fin m → ℤ)) :
    (integerAnnihilatorCompact R : Set (UnitAddTorus (Fin m))) = integerAnnihilator R :=
  rfl

/-- Distance to the relation annihilator, as a bounded continuous real-valued function. -/
def annihilatorDistance {m : ℕ} (R : AddSubgroup (Fin m → ℤ)) :
    BoundedContinuousFunction (UnitAddTorus (Fin m)) ℝ :=
  BoundedContinuousFunction.mkOfCompact
    (⟨fun x ↦ Metric.infDist x (integerAnnihilator R),
      Metric.continuous_infDist_pt _⟩ : C(UnitAddTorus (Fin m), ℝ))

@[simp]
theorem annihilatorDistance_apply {m : ℕ} (R : AddSubgroup (Fin m → ℤ))
    (x : UnitAddTorus (Fin m)) :
    annihilatorDistance R x = Metric.infDist x (integerAnnihilator R) :=
  rfl

theorem annihilatorDistance_lipschitz {m : ℕ} (R : AddSubgroup (Fin m → ℤ)) :
    LipschitzWith 1 (annihilatorDistance R) :=
  Metric.lipschitz_infDist_pt _

private theorem intTuple_eq_sum_single {m : ℕ} (a : Fin m → ℤ) :
    (∑ i, a i • Pi.single i 1) = a := by
  classical
  exact (pi_eq_sum_univ' a).symm

/-- The algebraic double-annihilator direction needed below: if an integer vector is not in
`R`, some point of `R⁺` detects it. -/
theorem exists_mem_integerAnnihilator_not_annihilate {m : ℕ}
    (R : AddSubgroup (Fin m → ℤ)) {a : Fin m → ℤ} (ha : a ∉ R) :
    ∃ x ∈ integerAnnihilator R, torusRelationMap x a ≠ 0 := by
  have hqa : QuotientAddGroup.mk' R a ≠ 0 := by
    intro hzero
    exact ha ((QuotientAddGroup.eq_zero_iff a).mp hzero)
  obtain ⟨c, hc⟩ := exists_unit_character_apply_ne_zero hqa
  let z : Fin m → (Fin m → ℤ) ⧸ R :=
    fun i ↦ QuotientAddGroup.mk' R (Pi.single i 1)
  have hz (b : Fin m → ℤ) : relationMap z b = QuotientAddGroup.mk' R b := by
    change (∑ i, b i • QuotientAddGroup.mk' R (Pi.single i 1)) =
      QuotientAddGroup.mk' R b
    calc
      _ = QuotientAddGroup.mk' R (∑ i, b i • Pi.single i 1) := by
        rw [map_sum]
        simp
      _ = QuotientAddGroup.mk' R b := congrArg _ (intTuple_eq_sum_single b)
  let x : UnitAddTorus (Fin m) := fun i ↦ c (z i)
  have heval (b : Fin m → ℤ) : torusRelationMap x b = c (QuotientAddGroup.mk' R b) := by
    change (∑ i, b i • c (z i)) = c (QuotientAddGroup.mk' R b)
    calc
      _ = c (∑ i, b i • z i) := by
        rw [map_sum]
        simp
      _ = c (relationMap z b) := rfl
      _ = c (QuotientAddGroup.mk' R b) := congrArg c (hz b)
  refine ⟨x, ?_, ?_⟩
  · intro b hb
    rw [heval]
    have hb0 : QuotientAddGroup.mk' R b = 0 :=
      (QuotientAddGroup.eq_zero_iff b).mpr hb
    rw [hb0, map_zero]
  · simpa only [heval] using hc

theorem mem_iff_annihilates_integerAnnihilator {m : ℕ}
    (R : AddSubgroup (Fin m → ℤ)) (a : Fin m → ℤ) :
    a ∈ R ↔ ∀ x ∈ integerAnnihilator R, torusRelationMap x a = 0 := by
  constructor
  · intro ha x hx
    exact hx a ha
  · contrapose!
    exact exists_mem_integerAnnihilator_not_annihilate R

theorem mFourier_eq_toCircle_relation {m : ℕ} (a : Fin m → ℤ)
    (x : UnitAddTorus (Fin m)) :
    UnitAddTorus.mFourier a x = (AddCircle.toCircle (torusRelationMap x a) : ℂ) := by
  simp only [UnitAddTorus.mFourier, ContinuousMap.coe_mk, AddCircle.fourier_apply]
  have hprod (s : Finset (Fin m)) :
      (∏ i ∈ s, (AddCircle.toCircle (a i • x i) : ℂ)) =
        (AddCircle.toCircle (∑ i ∈ s, a i • x i) : ℂ) := by
    induction s using Finset.induction_on with
    | empty => simp
    | @insert i s hi ih =>
        rw [Finset.prod_insert hi, Finset.sum_insert hi, AddCircle.toCircle_add, ih]
        simp only [Circle.coe_mul]
  exact hprod Finset.univ

/-- The family of all distance-to-annihilator functions for a fixed tuple length. -/
def annihilatorDistanceFamily (m : ℕ) :
    Set (BoundedContinuousFunction (UnitAddTorus (Fin m)) ℝ) :=
  Set.range annihilatorDistance

/-- Arzelà--Ascoli makes the closure of the family of annihilator-distance functions compact.
All functions are `1`-Lipschitz and their ranges lie in one compact interval. -/
theorem isCompact_closure_annihilatorDistanceFamily (m : ℕ) :
    IsCompact (closure (annihilatorDistanceFamily m)) := by
  let D : ℝ := Metric.diam (Set.univ : Set (UnitAddTorus (Fin m)))
  apply BoundedContinuousFunction.arzela_ascoli (Set.Icc 0 D) isCompact_Icc
  · rintro f x ⟨R, rfl⟩
    refine ⟨Metric.infDist_nonneg, ?_⟩
    calc
      Metric.infDist x (integerAnnihilator R) ≤ dist x 0 :=
        Metric.infDist_le_dist_of_mem (integerAnnihilator R).zero_mem
      _ ≤ D := Metric.dist_le_diam_of_mem isCompact_univ.isBounded
        (mem_univ x) (mem_univ 0)
  · apply UniformEquicontinuous.equicontinuous
    apply LipschitzWith.uniformEquicontinuous _ 1
    rintro ⟨f, R, rfl⟩
    exact annihilatorDistance_lipschitz R

/-- Regard a bounded real-valued continuous function on the compact torus as a complex-valued
continuous function. -/
def complexifyDistanceFunction {m : ℕ}
    (f : BoundedContinuousFunction (UnitAddTorus (Fin m)) ℝ) :
    C(UnitAddTorus (Fin m), ℂ) :=
  ⟨fun x ↦ (f x : ℂ), Complex.continuous_ofReal.comp f.continuous⟩

/-- The family occurring in the paper's uniform-frequency-set lemma: real-valued functions on
the finite torus which are `1`-Lipschitz and take their values in `[0, 1 / 2]`. -/
def oneLipschitzHalfRangeFamily (m : ℕ) :
    Set (BoundedContinuousFunction (UnitAddTorus (Fin m)) ℝ) :=
  {f | LipschitzWith 1 f ∧ ∀ x, f x ∈ Set.Icc (0 : ℝ) (1 / 2)}

/-- Arzelà--Ascoli compactness for the family in the uniform-frequency-set lemma.  We retain
the closure in the statement because that is exactly the form supplied by Mathlib's version of
Arzelà--Ascoli; membership of the original family is enough for every application below. -/
theorem isCompact_closure_oneLipschitzHalfRangeFamily (m : ℕ) :
    IsCompact (closure (oneLipschitzHalfRangeFamily m)) := by
  apply BoundedContinuousFunction.arzela_ascoli (Set.Icc (0 : ℝ) (1 / 2)) isCompact_Icc
  · intro f x hf
    exact hf.2 x
  · apply UniformEquicontinuous.equicontinuous
    apply LipschitzWith.uniformEquicontinuous _ 1
    rintro ⟨f, hf⟩
    exact hf.1

/-- A compact family of real-valued continuous functions on a finite torus admits one finite
Fourier support which works, with error `2 * δ`, for every member of the family. -/
private theorem exists_finite_frequency_approximation_of_compact
    (m : ℕ) (A : Set (BoundedContinuousFunction (UnitAddTorus (Fin m)) ℝ))
    (hA : IsCompact A) {δ : ℝ} (hδ : 0 < δ) :
    ∃ S : Finset (Fin m → ℤ), ∀ f ∈ A,
      ∃ c : (Fin m → ℤ) →₀ ℂ, c.support ⊆ S ∧
        ∀ x : UnitAddTorus (Fin m),
          ‖(c.sum fun a z ↦ z • UnitAddTorus.mFourier a) x - (f x : ℂ)‖ < 2 * δ := by
  classical
  obtain ⟨T, hTA, hTfin, hcover⟩ := hA.finite_cover_balls hδ
  have hpoly (g : A) : ∃ c : (Fin m → ℤ) →₀ ℂ,
      ∀ x : UnitAddTorus (Fin m),
        ‖(c.sum fun a z ↦ z • UnitAddTorus.mFourier a) x -
          (complexifyDistanceFunction g.val) x‖ < δ := by
    let V : Submodule ℂ C(UnitAddTorus (Fin m), ℂ) :=
      Submodule.span ℂ (Set.range UnitAddTorus.mFourier)
    have hg_top : complexifyDistanceFunction g.val ∈ V.topologicalClosure := by
      rw [show V.topologicalClosure = ⊤ from UnitAddTorus.span_mFourier_closure_eq_top]
      exact Submodule.mem_top
    have hg_closure : complexifyDistanceFunction g.val ∈ closure (V : Set _) :=
      (Submodule.mem_closure_iff).mpr hg_top
    obtain ⟨P, hPV, hgP⟩ := (Metric.mem_closure_iff.mp hg_closure) δ hδ
    obtain ⟨c, rfl⟩ := Finsupp.mem_span_range_iff_exists_finsupp.mp hPV
    refine ⟨c, fun x ↦ ?_⟩
    calc
      ‖(c.sum fun a z ↦ z • UnitAddTorus.mFourier a) x -
          (complexifyDistanceFunction g.val) x‖ =
          ‖((c.sum fun a z ↦ z • UnitAddTorus.mFourier a) -
            complexifyDistanceFunction g.val) x‖ := rfl
      _ ≤ ‖(c.sum fun a z ↦ z • UnitAddTorus.mFourier a) -
            complexifyDistanceFunction g.val‖ :=
        ContinuousMap.norm_coe_le_norm _ x
      _ = dist (c.sum fun a z ↦ z • UnitAddTorus.mFourier a)
            (complexifyDistanceFunction g.val) := by rw [dist_eq_norm]
      _ < δ := by simpa only [dist_comm] using hgP
  let : Fintype T := hTfin.fintype
  choose coeff hcoeff using fun g : T ↦ hpoly ⟨g.val, hTA g.property⟩
  let S : Finset (Fin m → ℤ) := Finset.univ.biUnion fun g : T ↦ (coeff g).support
  refine ⟨S, fun f hfA ↦ ?_⟩
  obtain ⟨g, hgT, hfg⟩ := Set.mem_iUnion₂.mp (hcover hfA)
  let gT : T := ⟨g, hgT⟩
  refine ⟨coeff gT, ?_, fun x ↦ ?_⟩
  · intro a ha
    exact Finset.mem_biUnion.mpr ⟨gT, Finset.mem_univ _, ha⟩
  · calc
      ‖((coeff gT).sum (fun a z ↦ z • UnitAddTorus.mFourier a)) x - (f x : ℂ)‖ ≤
          ‖((coeff gT).sum (fun a z ↦ z • UnitAddTorus.mFourier a)) x -
            (g x : ℂ)‖ + ‖(g x : ℂ) - (f x : ℂ)‖ := by
        rw [show
          ((coeff gT).sum (fun a z ↦ z • UnitAddTorus.mFourier a)) x - (f x : ℂ) =
            (((coeff gT).sum (fun a z ↦ z • UnitAddTorus.mFourier a)) x -
              (g x : ℂ)) + ((g x : ℂ) - (f x : ℂ)) by ring]
        exact norm_add_le _ _
      _ < δ + δ := add_lt_add (hcoeff gT x) (by
        calc
          ‖(g x : ℂ) - (f x : ℂ)‖ = |g x - f x| := by
            rw [← Complex.ofReal_sub, Complex.norm_real, Real.norm_eq_abs]
          _ < δ := by
            simpa only [abs_sub_comm, Real.dist_eq] using lt_of_le_of_lt
              (BoundedContinuousFunction.dist_coe_le_dist x) hfg)
      _ = 2 * δ := by ring

/-- **Uniform finite frequency set (paper, Lemma `uniform-frequency-set`).**

For every dimension and every positive error there is a finite set of integer frequencies such
that every real-valued `1`-Lipschitz function with values in `[0, 1 / 2]` is uniformly approximated
by a trigonometric polynomial supported on that same set.  The paper assumes `1 ≤ m`; the
formal statement is slightly stronger, since it also holds for `m = 0`. -/
theorem exists_uniform_frequency_set (m : ℕ) {η : ℝ} (hη : 0 < η) :
    ∃ S : Finset (Fin m → ℤ),
      ∀ f : BoundedContinuousFunction (UnitAddTorus (Fin m)) ℝ,
        LipschitzWith 1 f →
        (∀ x, f x ∈ Set.Icc (0 : ℝ) (1 / 2)) →
        ∃ c : (Fin m → ℤ) →₀ ℂ, c.support ⊆ S ∧
          ∀ x : UnitAddTorus (Fin m),
            ‖(c.sum fun a z ↦ z • UnitAddTorus.mFourier a) x - (f x : ℂ)‖ < η := by
  let δ : ℝ := η / 2
  have hδ : 0 < δ := by
    dsimp [δ]
    positivity
  let A := closure (oneLipschitzHalfRangeFamily m)
  have hA : IsCompact A := isCompact_closure_oneLipschitzHalfRangeFamily m
  obtain ⟨S, hS⟩ := exists_finite_frequency_approximation_of_compact m A hA hδ
  refine ⟨S, fun f hfLip hfRange ↦ ?_⟩
  have hfA : f ∈ A := subset_closure ⟨hfLip, hfRange⟩
  obtain ⟨c, hcS, hc⟩ := hS f hfA
  refine ⟨c, hcS, fun x ↦ ?_⟩
  have htwo : 2 * δ = η := by
    dsimp [δ]
    ring
  simpa only [htwo] using hc x

/-- Uniform finite Fourier approximation for all annihilator-distance functions of a fixed
dimension.  Compactness is used only here: it turns the frequency support, initially depending on
the subgroup, into one finite set. -/
theorem exists_finite_frequency_approximation (m : ℕ) {δ : ℝ} (hδ : 0 < δ) :
    ∃ S : Finset (Fin m → ℤ), ∀ R : AddSubgroup (Fin m → ℤ),
      ∃ c : (Fin m → ℤ) →₀ ℂ, c.support ⊆ S ∧
        ∀ x : UnitAddTorus (Fin m),
          ‖(c.sum fun a z ↦ z • UnitAddTorus.mFourier a) x -
            (annihilatorDistance R x : ℂ)‖ < 2 * δ := by
  have htwoδ : 0 < 2 * δ := by positivity
  obtain ⟨S, hS⟩ := exists_uniform_frequency_set m htwoδ
  refine ⟨S, fun R ↦ hS (annihilatorDistance R) (annihilatorDistance_lipschitz R) ?_⟩
  intro x
  refine ⟨Metric.infDist_nonneg, ?_⟩
  calc
    Metric.infDist x (integerAnnihilator R) ≤ dist x 0 :=
      Metric.infDist_le_dist_of_mem (integerAnnihilator R).zero_mem
    _ ≤ 1 / 2 := by
      refine (dist_pi_le_iff (by positivity)).2 fun i ↦ ?_
      simpa only [Pi.zero_apply, dist_zero_right, abs_one] using
        (AddCircle.norm_le_half_period (p := (1 : ℝ)) (x := x i) one_ne_zero)

/-! ## Averaging over a relation annihilator -/

private noncomputable def annihilatorHaarMeasure {m : ℕ}
    (R : AddSubgroup (Fin m → ℤ)) : MeasureTheory.Measure (integerAnnihilator R) :=
  letI : CompactSpace (integerAnnihilator R) :=
    isCompact_iff_compactSpace.mp (isClosed_integerAnnihilator R).isCompact
  MeasureTheory.Measure.addHaarMeasure ⊤

private instance annihilatorHaar_isProbability {m : ℕ}
    (R : AddSubgroup (Fin m → ℤ)) :
    MeasureTheory.IsProbabilityMeasure (annihilatorHaarMeasure R) := by
  let : CompactSpace (integerAnnihilator R) :=
    isCompact_iff_compactSpace.mp (isClosed_integerAnnihilator R).isCompact
  constructor
  change MeasureTheory.Measure.addHaarMeasure (⊤ : PositiveCompacts (integerAnnihilator R))
      Set.univ = 1
  rw [← PositiveCompacts.coe_top]
  exact MeasureTheory.Measure.addHaarMeasure_self

private theorem integral_mFourier_translate {m : ℕ}
    (R : AddSubgroup (Fin m → ℤ)) (a : Fin m → ℤ)
    (x : UnitAddTorus (Fin m)) :
    (∫ h : integerAnnihilator R, UnitAddTorus.mFourier a (x + h.val)
        ∂(annihilatorHaarMeasure R)) =
      UnitAddTorus.mFourier a x *
        ∫ h : integerAnnihilator R, UnitAddTorus.mFourier a h.val
          ∂(annihilatorHaarMeasure R) := by
  let : CompactSpace (integerAnnihilator R) :=
    isCompact_iff_compactSpace.mp (isClosed_integerAnnihilator R).isCompact
  rw [← MeasureTheory.integral_const_mul]
  apply MeasureTheory.integral_congr_ae
  filter_upwards [] with h
  change (∏ i, AddCircle.fourier (a i) (x i + h.val i)) =
    (∏ i, AddCircle.fourier (a i) (x i)) * ∏ i, AddCircle.fourier (a i) (h.val i)
  simp only [AddCircle.fourier_apply, zsmul_add, AddCircle.toCircle_add,
    Circle.coe_mul, Finset.prod_mul_distrib]

private theorem integral_mFourier_eq_zero_of_not_mem {m : ℕ}
    (R : AddSubgroup (Fin m → ℤ)) {a : Fin m → ℤ} (ha : a ∉ R) :
    (∫ h : integerAnnihilator R, UnitAddTorus.mFourier a h.val
        ∂(annihilatorHaarMeasure R)) = 0 := by
  let : CompactSpace (integerAnnihilator R) :=
    isCompact_iff_compactSpace.mp (isClosed_integerAnnihilator R).isCompact
  obtain ⟨x, hxR, hxa⟩ := exists_mem_integerAnnihilator_not_annihilate R ha
  let xR : integerAnnihilator R := ⟨x, hxR⟩
  let I : ℂ := ∫ h : integerAnnihilator R, UnitAddTorus.mFourier a h.val
      ∂(annihilatorHaarMeasure R)
  let K : PositiveCompacts (integerAnnihilator R) := ⊤
  have hmeasure : annihilatorHaarMeasure R =
      MeasureTheory.Measure.addHaarMeasure K := rfl
  have : (annihilatorHaarMeasure R).IsAddLeftInvariant := by
    rw [hmeasure]
    infer_instance
  have hinv : (∫ h : integerAnnihilator R,
      UnitAddTorus.mFourier a (xR.val + h.val) ∂(annihilatorHaarMeasure R)) = I := by
    have htranslate := MeasureTheory.integral_add_left_eq_self
      (fun h : integerAnnihilator R ↦ UnitAddTorus.mFourier a h.val) xR
      (μ := annihilatorHaarMeasure R)
    simpa only [I, AddSubgroup.coe_add] using htranslate
  have hscalar : UnitAddTorus.mFourier a x * I = I := by
    rw [← integral_mFourier_translate R a x]
    exact hinv
  have hfactor : UnitAddTorus.mFourier a x ≠ 1 := by
    intro hone
    have hcirc : AddCircle.toCircle (torusRelationMap x a) = 1 := by
      apply Subtype.ext
      simpa [mFourier_eq_toCircle_relation] using hone
    exact hxa <| AddCircle.injective_toCircle one_ne_zero <| by
      simpa using hcirc
  by_contra hI
  apply hfactor
  exact mul_right_cancel₀ hI (by simpa only [one_mul] using hscalar)

private theorem integral_mFourier_eq_one_of_mem {m : ℕ}
    (R : AddSubgroup (Fin m → ℤ)) {a : Fin m → ℤ} (ha : a ∈ R) :
    (∫ h : integerAnnihilator R, UnitAddTorus.mFourier a h.val
        ∂(annihilatorHaarMeasure R)) = 1 := by
  let : CompactSpace (integerAnnihilator R) :=
    isCompact_iff_compactSpace.mp (isClosed_integerAnnihilator R).isCompact
  have hone : ∀ h : integerAnnihilator R, UnitAddTorus.mFourier a h.val = 1 := by
    intro h
    rw [mFourier_eq_toCircle_relation, h.property a ha, AddCircle.toCircle_zero]
    rfl
  simp_rw [hone]
  simp

/-- Averaging a finite Fourier polynomial over a translated annihilator deletes exactly the
frequencies which are not relations. -/
private noncomputable def filteredFourierTerm {m : ℕ}
    (R : AddSubgroup (Fin m → ℤ)) (a : Fin m → ℤ) (z : ℂ)
    (x : UnitAddTorus (Fin m)) : ℂ := by
  classical
  exact if a ∈ R then z * UnitAddTorus.mFourier a x else 0

private theorem integral_fourierPolynomial_translate {m : ℕ}
    (R : AddSubgroup (Fin m → ℤ)) (c : (Fin m → ℤ) →₀ ℂ)
    (x : UnitAddTorus (Fin m)) :
    (∫ h : integerAnnihilator R,
        (c.sum fun a z ↦ z • UnitAddTorus.mFourier a) (x + h.val)
        ∂(annihilatorHaarMeasure R)) =
      c.sum fun a z ↦ filteredFourierTerm R a z x := by
  classical
  let : CompactSpace (integerAnnihilator R) :=
    isCompact_iff_compactSpace.mp (isClosed_integerAnnihilator R).isCompact
  rw [Finsupp.sum_of_support_subset c (s := c.support) Subset.rfl _ (by
    intro a _ha
    exact zero_smul ℂ (UnitAddTorus.mFourier a))]
  simp_rw [ContinuousMap.sum_apply]
  rw [Finsupp.sum_of_support_subset c (s := c.support) Subset.rfl _ (by
    intro a _ha
    simp [filteredFourierTerm])]
  rw [MeasureTheory.integral_finsetSum c.support]
  · apply Finset.sum_congr rfl
    intro a ha
    simp_rw [ContinuousMap.smul_apply, smul_eq_mul]
    rw [MeasureTheory.integral_const_mul, integral_mFourier_translate R a x]
    by_cases haR : a ∈ R
    · rw [filteredFourierTerm, ite_eq_left haR,
        integral_mFourier_eq_one_of_mem R haR, mul_one]
    · rw [filteredFourierTerm, ite_eq_right haR,
        integral_mFourier_eq_zero_of_not_mem R haR, mul_zero, mul_zero]
  · intro a _ha
    apply MeasureTheory.Integrable.const_mul
    exact (UnitAddTorus.mFourier a).continuous.comp
      (continuous_const.add continuous_subtypeVal)
      |>.continuousOn.integrableOn_compact isCompact_univ |>
        MeasureTheory.integrableOn_univ.mp

/-- A target satisfying all frequencies in `c.support` is close to the corresponding annihilator.
This is the quantitative conclusion extracted from the averaged finite Fourier approximation. -/
theorem infDist_integerAnnihilator_lt_of_finite_relations {m : ℕ} {δ : ℝ} (_hδ : 0 < δ)
    {S : Finset (Fin m → ℤ)}
    (hS : ∀ R : AddSubgroup (Fin m → ℤ),
      ∃ c : (Fin m → ℤ) →₀ ℂ, c.support ⊆ S ∧
        ∀ x : UnitAddTorus (Fin m),
          ‖(c.sum fun a z ↦ z • UnitAddTorus.mFourier a) x -
            (annihilatorDistance R x : ℂ)‖ < 2 * δ)
    (R : AddSubgroup (Fin m → ℤ)) (t : UnitAddTorus (Fin m))
    (ht : ∀ a ∈ S, a ∈ R → torusRelationMap t a = 0) :
    Metric.infDist t (integerAnnihilator R) ≤ 4 * δ := by
  classical
  let : CompactSpace (integerAnnihilator R) :=
    isCompact_iff_compactSpace.mp (isClosed_integerAnnihilator R).isCompact
  obtain ⟨c, hcS, hc⟩ := hS R
  let P : C(UnitAddTorus (Fin m), ℂ) := c.sum fun a z ↦ z • UnitAddTorus.mFourier a
  have haverage :
      (∫ h : integerAnnihilator R, P (t + h.val) ∂(annihilatorHaarMeasure R)) =
        ∫ h : integerAnnihilator R, P h.val ∂(annihilatorHaarMeasure R) := by
    rw [integral_fourierPolynomial_translate]
    have hzero := integral_fourierPolynomial_translate R c 0
    simp only [zero_add] at hzero
    rw [hzero]
    apply Finsupp.sum_congr
    intro a ha
    have haS : a ∈ S := hcS ha
    by_cases haR : a ∈ R
    · simp only [filteredFourierTerm, ite_eq_left haR]
      have hat : torusRelationMap t a = 0 := ht a haS haR
      rw [mFourier_eq_toCircle_relation, hat, AddCircle.toCircle_zero]
      simp [UnitAddTorus.mFourier]
    · simp only [filteredFourierTerm, ite_eq_right haR]
  have hdistInvariant : ∀ h : integerAnnihilator R,
      annihilatorDistance R (t + h.val) = annihilatorDistance R t := by
    intro h
    simp only [annihilatorDistance_apply]
    rw [← QuotientAddGroup.norm_mk (S := integerAnnihilator R),
      ← QuotientAddGroup.norm_mk (S := integerAnnihilator R)]
    congr 1
    exact (QuotientAddGroup.eq_iff_sub_mem).mpr (by simp [h.property])
  have hdistZero : ∀ h : integerAnnihilator R,
      annihilatorDistance R h.val = 0 := by
    intro h
    rw [annihilatorDistance_apply]
    exact Metric.infDist_zero_of_mem h.property
  let It : ℂ := ∫ h : integerAnnihilator R, P (t + h.val)
      ∂(annihilatorHaarMeasure R)
  let I0 : ℂ := ∫ h : integerAnnihilator R, P h.val
      ∂(annihilatorHaarMeasure R)
  have hIt : ‖It - (annihilatorDistance R t : ℂ)‖ ≤ 2 * δ := by
    have hPint : MeasureTheory.Integrable
        (fun h : integerAnnihilator R ↦ P (t + h.val))
        (annihilatorHaarMeasure R) :=
      (P.continuous.comp (continuous_const.add continuous_subtypeVal)).continuousOn
        |>.integrableOn_compact isCompact_univ |>
          (MeasureTheory.integrableOn_univ.mp)
    have hconstint : MeasureTheory.Integrable
        (fun _ : integerAnnihilator R ↦ (annihilatorDistance R t : ℂ))
        (annihilatorHaarMeasure R) := MeasureTheory.integrable_const _
    have hconst :
        (∫ _ : integerAnnihilator R, (annihilatorDistance R t : ℂ)
            ∂(annihilatorHaarMeasure R)) = (annihilatorDistance R t : ℂ) := by
      simp
    have hsub :
        (∫ h : integerAnnihilator R,
            (P (t + h.val) - (annihilatorDistance R t : ℂ))
              ∂(annihilatorHaarMeasure R)) =
          It - (annihilatorDistance R t : ℂ) := by
      rw [MeasureTheory.integral_sub hPint hconstint, hconst]
    rw [← hsub]
    simpa using MeasureTheory.norm_integral_le_of_norm_le_const
      (μ := annihilatorHaarMeasure R) (Eventually.of_forall fun h ↦
        (by simpa [hdistInvariant h] using (hc (t + h.val)).le))
  have hI0 : ‖I0‖ ≤ 2 * δ := by
    rw [show I0 = ∫ h : integerAnnihilator R, P h.val - 0
        ∂(annihilatorHaarMeasure R) by simp [I0]]
    simpa using MeasureTheory.norm_integral_le_of_norm_le_const
      (μ := annihilatorHaarMeasure R) (Eventually.of_forall fun h ↦ by
        simpa [hdistZero h] using (hc h.val).le)
  have hII : It = I0 := haverage
  have hnorm : ‖(annihilatorDistance R t : ℂ)‖ ≤ 4 * δ := by
    calc
      ‖(annihilatorDistance R t : ℂ)‖ ≤
          ‖It - (annihilatorDistance R t : ℂ)‖ + ‖It‖ := by
        calc
          ‖(annihilatorDistance R t : ℂ)‖ =
              ‖((annihilatorDistance R t : ℂ) - It) + It‖ := by ring_nf
          _ ≤ ‖(annihilatorDistance R t : ℂ) - It‖ + ‖It‖ := norm_add_le _ _
          _ = ‖It - (annihilatorDistance R t : ℂ)‖ + ‖It‖ := by
            rw [norm_sub_rev]
      _ ≤ 2 * δ + 2 * δ := by
        exact add_le_add hIt (by simpa [hII] using hI0)
      _ = 4 * δ := by ring
  simpa [annihilatorDistance_apply, Complex.norm_real, Real.norm_eq_abs,
    abs_of_nonneg Metric.infDist_nonneg] using hnorm

/-- A uniform Kronecker bound remains valid when the permitted relation height is increased. -/
theorem IsUniformKroneckerBound.mono {m q q' : ℕ} {ε : ℝ}
    (h : IsUniformKroneckerBound.{u} m ε q) (hqq' : q ≤ q') :
    IsUniformKroneckerBound.{u} m ε q' := by
  intro G _ z t ht
  apply h (G := G) z t
  intro a ha haz
  exact ht a (ha.trans hqq') haz

/-- Unconditional uniform finite-dimensional Kronecker theorem.

For every tuple length and every positive error, a single finite height bound detects enough
integer relations to guarantee approximation by a character of every Abelian group. -/
theorem exists_uniform_kronecker_bound (m : ℕ) {ε : ℝ} (hε : 0 < ε) :
    ∃ q : ℕ, IsUniformKroneckerBound.{u} m ε q := by
  classical
  let δ : ℝ := ε / 8
  have hδ : 0 < δ := by
    dsimp [δ]
    positivity
  obtain ⟨S, hS⟩ := exists_finite_frequency_approximation m hδ
  let q : ℕ := max 1 (S.sup intVectorHeight)
  refine ⟨q, ?_⟩
  intro G _ z t ht
  let R : AddSubgroup (Fin m → ℤ) := relationGroup z
  have hfinite : ∀ a ∈ S, a ∈ R → torusRelationMap t a = 0 := by
    intro a haS haR
    apply ht a
    · exact (Finset.le_sup haS).trans (Nat.le_max_right 1 _)
    · exact haR
  have hdist : Metric.infDist t (integerAnnihilator R) ≤ 4 * δ :=
    infDist_integerAnnihilator_lt_of_finite_relations hδ hS R t hfinite
  have hdistlt : Metric.infDist t (integerAnnihilator R) < ε := by
    apply hdist.trans_lt
    dsimp [δ]
    linarith
  have hnonempty : (integerAnnihilator R : Set (UnitAddTorus (Fin m))).Nonempty :=
    ⟨0, (integerAnnihilator R).zero_mem⟩
  obtain ⟨x, hx, htx⟩ := (Metric.infDist_lt_iff hnonempty).mp hdistlt
  have hrelations : RespectsRelations z x := by
    intro a ha
    exact hx a ha
  obtain ⟨χ, hχ⟩ := exists_character_of_respectsRelations z x hrelations
  refine ⟨χ, fun i ↦ ?_⟩
  have hi : dist (t i) (x i) < ε := (dist_pi_lt_iff hε).mp htx i
  simpa only [hχ i, ← dist_eq_norm, dist_comm] using hi

/-- Camel-case compatibility spelling for downstream modules. -/
theorem exists_uniformKroneckerBound (m : ℕ) {ε : ℝ} (hε : 0 < ε) :
    ∃ q : ℕ, IsUniformKroneckerBound.{u} m ε q :=
  exists_uniform_kronecker_bound m hε

end TopologyByExample.Wallace

end
end

end _Consolidated_001

-- Source: TopologyByExample.Spaces.Wallace.FusionSchedule
section _Consolidated_002

/-!
# A concrete schedule for the Wallace fusion

This file fixes, once and for all, the numerical parameters used by the character-fusion
construction.  At stage `l`, `accumulatedSize l` is the total size allotted to all earlier
blocks, `protectedBound l` bounds the finite set whose character values must be protected, and
`blockSize l` is the size of the new block.  The identity

`blockSize l = (l + 2) * protectedBound l`

makes the discarded proportion tend to zero.  The errors form a geometric series of total mass
`1 / 32`, leaving a large margin around an initial character value of `1 / 2`.

## Provenance

Adapted from the Lean companion of J. T. Fraga and V. de O. Rodrigues, *The Wallace problem and
countably compact torsion-free Abelian groups in ZFC* (arXiv:2608.17317, preprint), repository
https://github.com/vo-rodrigues/wallace-problem-zfc-paper,
commit `23756864de1f14e272dafb070b97fcdc7cbc75c5`,
file `lean/Wallace/FusionSchedule.lean`, released under the Apache License 2.0.
Changes: ported from Lean 4.30 and Mathlib `v4.30.0` to this repository's pinned Lean and
Mathlib and to the module system; namespace `Wallace` moved to `TopologyByExample.Wallace`;
one `simpa` repaired for a changed `simp` behaviour (unfolding an unapplied definition); no
statement changed.

The upstream file was generated with assistance from OpenAI Codex (powered by the GPT-5.6 Sol
model) under the direction of J. T. Fraga and V. de O. Rodrigues. This port was made by Claude
(Anthropic's AI model) working under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Filter Topology

namespace TopologyByExample.Wallace
namespace FusionSchedule

noncomputable section

open FiniteCombinatorics

/-- Total number of positions allotted to blocks strictly before stage `l`. -/
def accumulatedSize : ℕ → ℕ
  | 0 => 0
  | l + 1 =>
      accumulatedSize l + (l + 2) * (accumulatedSize l + 2 * l + 2)

/-- Cardinality bound for the protected set at stage `l`. -/
def protectedBound (l : ℕ) : ℕ :=
  accumulatedSize l + 2 * l + 2

/-- Size of the fresh finite block at stage `l`. -/
def blockSize (l : ℕ) : ℕ :=
  (l + 2) * protectedBound l

@[simp]
theorem accumulatedSize_zero : accumulatedSize 0 = 0 := rfl

@[simp]
theorem accumulatedSize_succ (l : ℕ) :
    accumulatedSize (l + 1) = accumulatedSize l + blockSize l := by
  rfl

/-- `accumulatedSize` is exactly the sum of all preceding block sizes. -/
theorem sum_blockSize (l : ℕ) :
    ∑ i ∈ Finset.range l, blockSize i = accumulatedSize l := by
  induction l with
  | zero => simp
  | succ l ih =>
      rw [Finset.sum_range_succ, ih, accumulatedSize_succ]

theorem protectedBound_pos (l : ℕ) : 0 < protectedBound l := by
  simp only [protectedBound]
  omega

theorem accumulatedSize_add_le_protectedBound (l : ℕ) :
    accumulatedSize l + l + 2 ≤ protectedBound l := by
  simp only [protectedBound]
  omega

theorem protectedBound_ne_zero (l : ℕ) : protectedBound l ≠ 0 :=
  Nat.ne_of_gt (protectedBound_pos l)

theorem blockSize_pos (l : ℕ) : 0 < blockSize l := by
  simp only [blockSize]
  exact Nat.mul_pos (by omega) (protectedBound_pos l)

theorem blockSize_ne_zero (l : ℕ) : blockSize l ≠ 0 :=
  Nat.ne_of_gt (blockSize_pos l)

/-- The exact discarded-proportion identity behind the density-one argument. -/
theorem protectedBound_div_blockSize (l : ℕ) :
    (protectedBound l : ℝ) / (blockSize l : ℝ) =
      1 / ((l : ℝ) + 2) := by
  rw [blockSize, Nat.cast_mul, Nat.cast_add, Nat.cast_ofNat]
  field_simp [protectedBound_ne_zero l]

/-- The proportion of a block which bounded deletion may discard tends to zero. -/
theorem tendsto_protectedBound_div_blockSize :
    Tendsto (fun l : ℕ ↦ (protectedBound l : ℝ) / (blockSize l : ℝ))
      atTop (nhds 0) := by
  have hshift := (tendsto_one_div_add_atTop_nhds_zero_nat (𝕜 := ℝ)).comp
    (tendsto_add_atTop_nat 1)
  have hmain : Tendsto (fun l : ℕ ↦ 1 / ((l : ℝ) + 2)) atTop (nhds 0) := by
    convert hshift using 1
    ext l
    simp only [Function.comp_def, Nat.cast_add, Nat.cast_one]
    ring
  exact hmain.congr' (Eventually.of_forall fun l ↦ (protectedBound_div_blockSize l).symm)

/-- Stage error.  In elementary notation this is `2^(-(l+6))`. -/
def stageError (l : ℕ) : ℝ :=
  (1 / 32 : ℝ) / 2 / 2 ^ l

theorem stageError_pos (l : ℕ) : 0 < stageError l := by
  simp only [stageError]
  positivity

theorem stageError_ne_zero (l : ℕ) : stageError l ≠ 0 :=
  ne_of_gt (stageError_pos l)

/-- Exact geometric-tail identity, convenient for the completeness estimate. -/
theorem stageError_add (L n : ℕ) :
    stageError (L + n) = stageError L / 2 ^ n := by
  simp only [stageError, pow_add]
  ring

/-- The tail beginning at stage `L` has total mass exactly `2 * stageError L`. -/
theorem hasSum_stageError_add (L : ℕ) :
    HasSum (fun n : ℕ ↦ stageError (L + n)) (2 * stageError L) := by
  convert hasSum_geometric_two' (2 * stageError L) using 1
  ext n
  rw [stageError_add]
  ring

theorem summable_stageError_add (L : ℕ) :
    Summable (fun n : ℕ ↦ stageError (L + n)) :=
  (hasSum_stageError_add L).summable

theorem tsum_stageError_add (L : ℕ) :
    ∑' n : ℕ, stageError (L + n) = 2 * stageError L :=
  (hasSum_stageError_add L).tsum_eq

theorem summable_stageError : Summable stageError := by
  simpa only [zero_add] using summable_stageError_add 0

theorem tendsto_stageError : Tendsto stageError atTop (nhds 0) :=
  summable_stageError.tendsto_atTop_zero

/-- The total perturbation budget of the entire fusion is `1/32`. -/
theorem tsum_stageError : ∑' l : ℕ, stageError l = (1 / 32 : ℝ) := by
  simpa only [stageError] using tsum_geometric_two' (1 / 32 : ℝ)

theorem tsum_stageError_pos : 0 < ∑' l : ℕ, stageError l := by
  rw [tsum_stageError]
  norm_num

/-- Even twice the full error budget is far below the initial value `1/2`. -/
theorem two_mul_tsum_stageError_lt_half :
    2 * (∑' l : ℕ, stageError l) < (1 / 2 : ℝ) := by
  rw [tsum_stageError]
  norm_num

/-- The pointwise-limit estimate from the zeroth stage also preserves a nonzero half-turn. -/
theorem two_mul_stageError_zero_lt_half :
    2 * stageError 0 < (1 / 2 : ℝ) := by
  norm_num [stageError]

/-- Independence threshold used before the bounded-deletion step. -/
def independenceBound (l Q : ℕ) : ℕ :=
  deletionIndependenceBound (protectedBound l) Q

/-! ## Uniform Kronecker and deletion bounds -/

/-- Maximum tuple length which can occur at stage `l`. -/
def tupleLengthBound (l : ℕ) : ℕ :=
  protectedBound l + blockSize l

/-- One uniform Kronecker bound for a fixed tuple length.  All groups in the Wallace
construction live in universe zero, so fixing that universe here makes the numerical schedule
literally a single sequence of natural numbers. -/
noncomputable def rawKroneckerBound (l m : ℕ) : ℕ :=
  Classical.choose (exists_uniformKroneckerBound.{0} m (stageError_pos l))

theorem rawKroneckerBound_spec (l m : ℕ) :
    IsUniformKroneckerBound.{0} m (stageError l) (rawKroneckerBound l m) :=
  Classical.choose_spec (exists_uniformKroneckerBound.{0} m (stageError_pos l))

/-- A single relation-height bound which works for every *positive* tuple length possible at
stage `l`.  This is the paper's maximum over `1 ≤ m ≤ R_l + N_l`; the maximum with `1` is used
by the finite disjointness argument.  The empty-tuple case is handled separately below and does
not enter the numerical schedule. -/
noncomputable def kroneckerBound (l : ℕ) : ℕ :=
  max 1 ((Finset.Icc 1 (tupleLengthBound l)).sup (rawKroneckerBound l))

theorem one_le_kroneckerBound (l : ℕ) : 1 ≤ kroneckerBound l := by
  exact Nat.le_max_left _ _

theorem rawKroneckerBound_le (l m : ℕ) (hm0 : 0 < m)
    (hm : m ≤ tupleLengthBound l) :
    rawKroneckerBound l m ≤ kroneckerBound l := by
  apply le_trans _ (Nat.le_max_right 1 _)
  apply Finset.le_sup
  exact Finset.mem_Icc.mpr ⟨hm0, hm⟩

/-- The uniform Kronecker assertion is vacuous for an empty tuple, so no value `q(0, ε_l)` is
needed in the paper's maximum. -/
theorem kroneckerBound_spec_zero (l : ℕ) :
    IsUniformKroneckerBound.{0} 0 (stageError l) (kroneckerBound l) := by
  intro G _inst z t _ht
  exact ⟨0, fun i ↦ Fin.elim0 i⟩

/-- The scheduled height bound is valid for every tuple that can occur at this stage. -/
theorem kroneckerBound_spec (l m : ℕ) (hm : m ≤ tupleLengthBound l) :
    IsUniformKroneckerBound.{0} m (stageError l) (kroneckerBound l) :=
  by
    rcases m with _ | m
    · exact kroneckerBound_spec_zero l
    · exact IsUniformKroneckerBound.mono (rawKroneckerBound_spec l (m + 1))
        (rawKroneckerBound_le l (m + 1) (Nat.succ_pos m) hm)

/-- The independence threshold `M_l` used in the preprocessing of stage `l`. -/
noncomputable def stageIndependenceBound (l : ℕ) : ℕ :=
  independenceBound l (kroneckerBound l)

theorem card_union_le_tupleLengthBound {G : Type*} [DecidableEq G]
    {l : ℕ} {A Y : Finset G}
    (hA : A.card ≤ protectedBound l) (hY : Y.card ≤ blockSize l) :
    (A ∪ Y).card ≤ tupleLengthBound l := by
  calc
    (A ∪ Y).card ≤ A.card + Y.card := Finset.card_union_le A Y
    _ ≤ protectedBound l + blockSize l := Nat.add_le_add hA hY
    _ = tupleLengthBound l := rfl

/-- The bounded-deletion lemma specialized to the numerical schedule. -/
theorem exists_stage_deletion {G : Type*} [AddCommGroup G] [IsAddTorsionFree G]
    [DecidableEq G]
    {l : ℕ} (A X : Finset G) (hA : A.card ≤ protectedBound l)
    (hX : BoundedIndependent (stageIndependenceBound l) X) :
    ∃ Y : Finset G, Y ⊆ X ∧ (X \ Y).card ≤ A.card ∧
      MixedRelationFree (kroneckerBound l) A Y := by
  classical
  simpa only [stageIndependenceBound, independenceBound] using
    bounded_deletion (protectedBound l) (kroneckerBound l) A X hA hX

end

end FusionSchedule
end TopologyByExample.Wallace

end

end _Consolidated_002

-- Source: TopologyByExample.Spaces.Wallace.BlockLimit
section _Consolidated_003

/-!
# Limits along block-density ultrafilters

A free ultrafilter cannot remain in finitely many finite blocks.  Consequently the block label
of an ultrafilter-generic position tends to infinity.  This turns the vanishing geometric error
on a retained member of the ultrafilter into convergence to zero in the circle.

## Provenance

Adapted from the Lean companion of J. T. Fraga and V. de O. Rodrigues, *The Wallace problem and
countably compact torsion-free Abelian groups in ZFC* (arXiv:2608.17317, preprint), repository
https://github.com/vo-rodrigues/wallace-problem-zfc-paper,
commit `23756864de1f14e272dafb070b97fcdc7cbc75c5`,
file `lean/Wallace/BlockLimit.lean`, released under the Apache License 2.0.
Changes: ported from Lean 4.30 and Mathlib `v4.30.0` to this repository's pinned Lean and
Mathlib and to the module system; namespace `Wallace` moved to `TopologyByExample.Wallace`;
deprecated `Set.mem_setOf_eq`/`Set.compl_setOf` replaced by `Set.mem_ofPred_eq`/
`Set.compl_ofPred`; no statement changed.

The upstream file was generated with assistance from OpenAI Codex (powered by the GPT-5.6 Sol
model) under the direction of J. T. Fraga and V. de O. Rodrigues. This port was made by Claude
(Anthropic's AI model) working under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Filter Set Topology

namespace TopologyByExample.Wallace

noncomputable section

open TriangularPreprocess

/-- Along a free ultrafilter, the label of the finite block containing `n` tends to infinity. -/
theorem tendsto_blockOf_atTop
    (N : ℕ → ℕ) (hN : ∀ l, 0 < N l) {p : Ultrafilter ℕ}
    (hp : (p : Filter ℕ) ≤ cofinite) :
    Tendsto (blockOf N hN) p atTop := by
  rw [Filter.tendsto_atTop]
  intro L
  have hfinite : {n : ℕ | blockOf N hN n < L}.Finite := by
    have heq : {n : ℕ | blockOf N hN n < L} =
        ⋃ l ∈ Set.Iio L, {n : ℕ | blockOf N hN n = l} := by
      ext n
      simp only [Set.mem_ofPred_eq, Set.mem_iUnion, exists_prop]
      constructor
      · intro hn
        exact ⟨blockOf N hN n, hn, rfl⟩
      · rintro ⟨l, hl, hnl⟩
        simpa [hnl] using hl
    rw [heq]
    exact (Set.finite_Iio L).biUnion fun l _hl ↦ blockFiber_finite N hN l
  have hcompl : {n : ℕ | ¬ blockOf N hN n < L} ∈ (cofinite : Filter ℕ) := by
    simpa only [Set.compl_ofPred] using hfinite.compl_mem_cofinite
  have hlarge : {n : ℕ | L ≤ blockOf N hN n} ∈ (cofinite : Filter ℕ) := by
    simpa only [not_lt] using hcompl
  exact hp hlarge

/-- The scheduled error evaluated at the block label tends to zero along every free
ultrafilter. -/
theorem tendsto_stageError_blockOf
    (N : ℕ → ℕ) (hN : ∀ l, 0 < N l) {p : Ultrafilter ℕ}
    (hp : (p : Filter ℕ) ≤ cofinite) :
    Tendsto (fun n ↦ FusionSchedule.stageError (blockOf N hN n)) p (nhds 0) :=
  FusionSchedule.tendsto_stageError.comp (tendsto_blockOf_atTop N hN hp)

/-- If a circle-valued sequence is bounded by twice the scheduled error on a member of a free
ultrafilter, then it converges to zero along that ultrafilter. -/
theorem tendsto_zero_of_norm_le_stageError_on_mem
    (N : ℕ → ℕ) (hN : ∀ l, 0 < N l) {p : Ultrafilter ℕ}
    (hp : (p : Filter ℕ) ≤ cofinite)
    {f : ℕ → UnitAddCircle} {U : Set ℕ} (hU : U ∈ p)
    (hbound : ∀ n ∈ U,
      ‖f n‖ ≤ 2 * FusionSchedule.stageError (blockOf N hN n)) :
    Tendsto f p (nhds 0) := by
  rw [tendsto_zero_iff_norm_tendsto_zero]
  have hupper : Tendsto
      (fun n ↦ 2 * FusionSchedule.stageError (blockOf N hN n)) p (nhds 0) := by
    simpa using
      ((tendsto_const_nhds : Tendsto (fun _ : ℕ ↦ (2 : ℝ)) p (nhds 2)).mul
        (tendsto_stageError_blockOf N hN hp))
  apply tendsto_of_tendsto_of_tendsto_of_le_of_le'
      (tendsto_const_nhds : Tendsto (fun _ : ℕ ↦ (0 : ℝ)) p (nhds 0)) hupper
  · exact Eventually.of_forall fun n ↦ norm_nonneg (f n)
  · filter_upwards [hU] with n hn
    exact hbound n hn

end

end TopologyByExample.Wallace

end

end _Consolidated_003

-- Source: TopologyByExample.Spaces.Wallace.ConcreteLocalSetup
section _Consolidated_004

/-!
# The concrete countable block schedule around one nonzero vector

For one nonzero vector `x`, only codes whose fresh coordinates lie in its dependency closure
matter to the local fusion.  They form a countable type.  This module disjointizes their fixed
almost-disjoint labels, selects the unique active code at each block label, and defines the
finite independent set presented to bounded deletion at that stage.

## Provenance

Adapted from the Lean companion of J. T. Fraga and V. de O. Rodrigues, *The Wallace problem and
countably compact torsion-free Abelian groups in ZFC* (arXiv:2608.17317, preprint), repository
https://github.com/vo-rodrigues/wallace-problem-zfc-paper,
commit `23756864de1f14e272dafb070b97fcdc7cbc75c5`,
file `lean/Wallace/ConcreteLocalSetup.lean`, released under the Apache License 2.0.
Changes: ported from Lean 4.30 and Mathlib `v4.30.0` to this repository's pinned Lean and
Mathlib and to the module system; namespace `Wallace` moved to `TopologyByExample.Wallace`;
since a `Set` is no longer coerced to a predicate, `Function.Embedding.subtype`
and `Finsupp.subtypeDomain` are applied to `(· ∈ closure N hN M x)` (in `closureInclusion`,
`closureInclusion_apply` and `localDifference`); `relevantLabels_pairwise` made public (it is
used in the exposed body of `refinedLabel`); proofs repaired, numeric subtype projections
replaced by `.val`/`.property`, and `letI` replaced by `have` in proofs.

The upstream file was generated with assistance from OpenAI Codex (powered by the GPT-5.6 Sol
model) under the direction of J. T. Fraga and V. de O. Rodrigues. This port was made by Claude
(Anthropic's AI model) working under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set

namespace TopologyByExample.Wallace
namespace ConcreteLocalSetup

noncomputable section

open TriangularPreprocess
open ConcreteData
open ConcreteClosure
open FiniteCombinatorics

variable (N : ℕ → ℕ) (hN : ∀ l, 0 < N l) (M : ℕ → ℕ)

/-- Codes whose prescribed basis coordinate belongs to the local dependency closure of `x`. -/
abbrev RelevantCode (x : ContinuumFreeGroup) :=
  {a : ContinuumIndex // codeIndex a ∈ closure N hN M x}

theorem relevantCode_countable (x : ContinuumFreeGroup) :
    Countable (RelevantCode N hN M x) := by
  exact (countable_preimage_of_injective codeIndex (closure_countable N hN M x)).to_subtype

theorem relevantLabels_pairwise (x : ContinuumFreeGroup) :
    Pairwise fun a b : RelevantCode N hN M x ↦
      (label a.val ∩ label b.val).Finite := by
  intro a b hab
  apply label_inter_finite
  intro heq
  apply hab
  exact Subtype.ext heq

/-- Pairwise disjoint labels obtained by deleting finitely many points from each relevant
almost-disjoint label. -/
def refinedLabel (x : ContinuumFreeGroup) : RelevantCode N hN M x → Set ℕ := by
  letI : Countable (RelevantCode N hN M x) := relevantCode_countable N hN M x
  exact Classical.choose
    (exists_disjoint_refinement_countable
      (fun a : RelevantCode N hN M x ↦ label a.val)
      (relevantLabels_pairwise N hN M x))

theorem refinedLabel_pairwise (x : ContinuumFreeGroup) :
    Pairwise fun a b : RelevantCode N hN M x ↦
      Disjoint (refinedLabel N hN M x a) (refinedLabel N hN M x b) := by
  have : Countable (RelevantCode N hN M x) := relevantCode_countable N hN M x
  exact (Classical.choose_spec
    (exists_disjoint_refinement_countable
      (fun a : RelevantCode N hN M x ↦ label a.val)
      (relevantLabels_pairwise N hN M x))).1

theorem refinedLabel_subset (x : ContinuumFreeGroup) (a : RelevantCode N hN M x) :
    refinedLabel N hN M x a ⊆ label a.val := by
  have : Countable (RelevantCode N hN M x) := relevantCode_countable N hN M x
  exact (Classical.choose_spec
    (exists_disjoint_refinement_countable
      (fun a : RelevantCode N hN M x ↦ label a.val)
      (relevantLabels_pairwise N hN M x))).2 a |>.1

theorem label_diff_refinedLabel_finite
    (x : ContinuumFreeGroup) (a : RelevantCode N hN M x) :
    (label a.val \ refinedLabel N hN M x a).Finite := by
  have : Countable (RelevantCode N hN M x) := relevantCode_countable N hN M x
  exact (Classical.choose_spec
    (exists_disjoint_refinement_countable
      (fun a : RelevantCode N hN M x ↦ label a.val)
      (relevantLabels_pairwise N hN M x))).2 a |>.2

theorem refinedLabel_unique (x : ContinuumFreeGroup) {l : ℕ}
    {a b : RelevantCode N hN M x}
    (ha : l ∈ refinedLabel N hN M x a)
    (hb : l ∈ refinedLabel N hN M x b) : a = b := by
  by_contra hab
  exact Set.disjoint_left.mp (refinedLabel_pairwise N hN M x hab) ha hb

/-- The unique relevant code scheduled at label `l`, if there is one. -/
def activeCode (x : ContinuumFreeGroup) (l : ℕ) :
    Option (RelevantCode N hN M x) := by
  classical
  exact if h : ∃ a, l ∈ refinedLabel N hN M x a then
    some (Classical.choose h) else none

theorem activeCode_eq_some_of_mem (x : ContinuumFreeGroup) (l : ℕ)
    (a : RelevantCode N hN M x) (ha : l ∈ refinedLabel N hN M x a) :
    activeCode N hN M x l = some a := by
  classical
  unfold activeCode
  split
  · rename_i h
    congr 1
    exact refinedLabel_unique N hN M x (Classical.choose_spec h) ha
  · rename_i h
    exact (h ⟨a, ha⟩).elim

theorem mem_refinedLabel_of_activeCode_eq_some
    (x : ContinuumFreeGroup) (l : ℕ) (a : RelevantCode N hN M x)
    (h : activeCode N hN M x l = some a) :
    l ∈ refinedLabel N hN M x a := by
  classical
  unfold activeCode at h
  split at h
  · rename_i hex
    have hchosen : Classical.choose hex = a := Option.some.inj h
    simpa only [hchosen] using Classical.choose_spec hex
  · simp at h

theorem activeCode_eq_some_iff
    (x : ContinuumFreeGroup) (l : ℕ) (a : RelevantCode N hN M x) :
    activeCode N hN M x l = some a ↔ l ∈ refinedLabel N hN M x a :=
  ⟨mem_refinedLabel_of_activeCode_eq_some N hN M x l a,
    activeCode_eq_some_of_mem N hN M x l a⟩

/-- The fresh shifted set presented to bounded deletion at stage `l`. -/
def activeBlock (x : ContinuumFreeGroup) (l : ℕ) : Finset ContinuumFreeGroup :=
  match activeCode N hN M x l with
  | none => ∅
  | some a => differenceBlock N hN M a.val l

theorem activeBlock_eq_of_mem (x : ContinuumFreeGroup) (l : ℕ)
    (a : RelevantCode N hN M x) (ha : l ∈ refinedLabel N hN M x a) :
    activeBlock N hN M x l = differenceBlock N hN M a.val l := by
  simp [activeBlock, activeCode_eq_some_of_mem N hN M x l a ha]

theorem activeBlock_boundedIndependent (x : ContinuumFreeGroup) (l : ℕ) :
    BoundedIndependent (M l) (activeBlock N hN M x l) := by
  unfold activeBlock
  split
  · simp [BoundedIndependent]
  · rename_i a hactive
    exact differenceBlock_boundedIndependent N hN M a.val l

theorem activeBlock_card_le (x : ContinuumFreeGroup) (l : ℕ) :
    (activeBlock N hN M x l).card ≤ N l := by
  unfold activeBlock
  split
  · simp
  · rename_i a hactive
    calc
      (differenceBlock N hN M a.val l).card ≤ (blockPositions N hN l).card := by
        exact Finset.card_image_le
      _ = N l := blockPositions_card N hN l

/-! ## Restriction to the countable local free group -/

/-- Inclusion of the free group on the closure coordinates into the ambient free group. -/
def closureInclusion (x : ContinuumFreeGroup) :
    (closure N hN M x →₀ ℤ) →+ ContinuumFreeGroup :=
  by
    classical
    exact Finsupp.embDomain.addMonoidHom (.subtype (· ∈ closure N hN M x))

theorem closureInclusion_apply (x : ContinuumFreeGroup)
    (z : closure N hN M x →₀ ℤ) :
    closureInclusion N hN M x z =
      Finsupp.embDomain (.subtype (· ∈ closure N hN M x)) z := by
  classical
  rfl

theorem closureInclusion_injective (x : ContinuumFreeGroup) :
    Function.Injective (closureInclusion N hN M x) := by
  intro y z h
  rw [closureInclusion_apply, closureInclusion_apply] at h
  exact Finsupp.embDomain_injective _ h

/-- The shifted prepared value, restricted to the local closure. -/
def localDifference (x : ContinuumFreeGroup)
    (a : RelevantCode N hN M x) (n : ℕ) : closure N hN M x →₀ ℤ :=
  by
    classical
    exact Finsupp.subtypeDomain (· ∈ closure N hN M x)
      (prepared N hN M a.val n - codeBasisVector a.val)

private theorem difference_support_subset_closure
    (x : ContinuumFreeGroup) (a : RelevantCode N hN M x) (n : ℕ) :
    ∀ i ∈ (prepared N hN M a.val n - codeBasisVector a.val).support,
      i ∈ closure N hN M x := by
  intro i hi
  by_contra hiD
  have hprep0 : prepared N hN M a.val n i = 0 := by
    by_contra hne
    apply hiD
    exact prepared_support_mem_closure N hN M x a.val a.property n i
      (Finsupp.mem_support_iff.mpr hne)
  have hbasis0 : codeBasisVector a.val i = 0 := by
    by_cases hai : codeIndex a.val = i
    · apply (hiD (hai ▸ a.property)).elim
    · simp [codeBasisVector, hai]
  have hne :
      (prepared N hN M a.val n - codeBasisVector a.val) i ≠ 0 :=
    Finsupp.mem_support_iff.mp hi
  exact hne (by simp [hprep0, hbasis0])

theorem closureInclusion_localDifference
    (x : ContinuumFreeGroup) (a : RelevantCode N hN M x) (n : ℕ) :
    closureInclusion N hN M x (localDifference N hN M x a n) =
      prepared N hN M a.val n - codeBasisVector a.val := by
  classical
  rw [closureInclusion_apply, ← Finsupp.extendDomain_eq_embDomain_subtype]
  exact Finsupp.extendDomain_subtypeDomain
    (prepared N hN M a.val n - codeBasisVector a.val)
    (difference_support_subset_closure N hN M x a n)

theorem localDifference_injective
    (x : ContinuumFreeGroup) (a : RelevantCode N hN M x) :
    Function.Injective (localDifference N hN M x a) := by
  intro m n hmn
  apply preparedDifference_injective N hN M a.val
  change prepared N hN M a.val m - codeBasisVector a.val =
    prepared N hN M a.val n - codeBasisVector a.val
  rw [← closureInclusion_localDifference N hN M x a m,
    ← closureInclusion_localDifference N hN M x a n, hmn]

/-- The independent shifted set in one block, now inside the countable local group. -/
def localDifferenceBlock (x : ContinuumFreeGroup)
    (a : RelevantCode N hN M x) (l : ℕ) :
    Finset (closure N hN M x →₀ ℤ) :=
  (blockPositions N hN l).image (localDifference N hN M x a)

theorem localDifferenceBlock_card
    (x : ContinuumFreeGroup) (a : RelevantCode N hN M x) (l : ℕ) :
    (localDifferenceBlock N hN M x a l).card = N l := by
  rw [localDifferenceBlock,
    Finset.card_image_iff.mpr (localDifference_injective N hN M x a).injOn,
    blockPositions_card]

theorem localDifferenceBlock_image_inclusion
    (x : ContinuumFreeGroup) (a : RelevantCode N hN M x) (l : ℕ) :
    (localDifferenceBlock N hN M x a l).image (closureInclusion N hN M x) =
      differenceBlock N hN M a.val l := by
  rw [localDifferenceBlock, differenceBlock, Finset.image_image]
  apply Finset.image_congr
  intro n hn
  exact closureInclusion_localDifference N hN M x a n

theorem localDifferenceBlock_boundedIndependent
    (x : ContinuumFreeGroup) (a : RelevantCode N hN M x) (l : ℕ) :
    BoundedIndependent (M l) (localDifferenceBlock N hN M x a l) := by
  apply boundedIndependent_of_image (closureInclusion N hN M x)
    (closureInclusion_injective N hN M x)
  rw [localDifferenceBlock_image_inclusion]
  exact differenceBlock_boundedIndependent N hN M a.val l

/-- The active finite set inside the local free group. -/
def localActiveBlock (x : ContinuumFreeGroup) (l : ℕ) :
    Finset (closure N hN M x →₀ ℤ) :=
  match activeCode N hN M x l with
  | none => ∅
  | some a => localDifferenceBlock N hN M x a l

theorem localActiveBlock_eq_of_mem (x : ContinuumFreeGroup) (l : ℕ)
    (a : RelevantCode N hN M x) (ha : l ∈ refinedLabel N hN M x a) :
    localActiveBlock N hN M x l = localDifferenceBlock N hN M x a l := by
  simp [localActiveBlock, activeCode_eq_some_of_mem N hN M x l a ha]

theorem localActiveBlock_boundedIndependent (x : ContinuumFreeGroup) (l : ℕ) :
    BoundedIndependent (M l) (localActiveBlock N hN M x l) := by
  unfold localActiveBlock
  split
  · simp [BoundedIndependent]
  · rename_i a hactive
    exact localDifferenceBlock_boundedIndependent N hN M x a l

theorem localActiveBlock_card_le (x : ContinuumFreeGroup) (l : ℕ) :
    (localActiveBlock N hN M x l).card ≤ N l := by
  unfold localActiveBlock
  split
  · simp
  · rename_i a hactive
    rw [localDifferenceBlock_card]

theorem localActiveBlock_card_eq_of_mem (x : ContinuumFreeGroup) (l : ℕ)
    (a : RelevantCode N hN M x) (ha : l ∈ refinedLabel N hN M x a) :
    (localActiveBlock N hN M x l).card = N l := by
  rw [localActiveBlock_eq_of_mem N hN M x l a ha,
    localDifferenceBlock_card]

end

end ConcreteLocalSetup
end TopologyByExample.Wallace

end

end _Consolidated_004

-- Source: TopologyByExample.Spaces.Wallace.FusionStage
section _Consolidated_005

/-!
# One finite character-fusion stage

This module turns the bounded-deletion conclusion into the exact short-relation compatibility
required by the uniform Kronecker lemma.  It is the finite algebraic heart of one fusion stage.

## Provenance

Adapted from the Lean companion of J. T. Fraga and V. de O. Rodrigues, *The Wallace problem and
countably compact torsion-free Abelian groups in ZFC* (arXiv:2608.17317, preprint), repository
https://github.com/vo-rodrigues/wallace-problem-zfc-paper,
commit `23756864de1f14e272dafb070b97fcdc7cbc75c5`,
file `lean/Wallace/FusionStage.lean`, released under the Apache License 2.0.
Changes: ported from Lean 4.30 and Mathlib `v4.30.0` to this repository's pinned Lean and
Mathlib and to the module system; namespace `Wallace` moved to `TopologyByExample.Wallace`;
`unionEquiv`, `unionTuple` and `stageTarget` made public (with docstrings) because the
public theorem `stageTarget_respectsRelationsUpTo` mentions them, the unused `[DecidableEq G]`
omitted from `disjoint_of_mixedRelationFree`, and a deprecated lemma replaced; otherwise no
statement changed.

The upstream file was generated with assistance from OpenAI Codex (powered by the GPT-5.6 Sol
model) under the direction of J. T. Fraga and V. de O. Rodrigues. This port was made by Claude
(Anthropic's AI model) working under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

open scoped BigOperators

universe u

namespace TopologyByExample.Wallace

noncomputable section

open FiniteCombinatorics

variable {G : Type u} [AddCommGroup G] [DecidableEq G]

omit [DecidableEq G] in
/-- A short-relation-free old/new pair is disjoint as soon as the height bound contains `1`. -/
theorem disjoint_of_mixedRelationFree {A Y : Finset G} {Q : ℕ} (hQ : 1 ≤ Q)
    (hfree : MixedRelationFree Q A Y) : Disjoint A Y := by
  classical
  rw [Finset.disjoint_left]
  intro x hxA hxY
  apply hfree
  let b : G → ℤ := fun z ↦ if z = x then 1 else 0
  let c : G → ℤ := fun z ↦ if z = x then -1 else 0
  refine ⟨b, c, ?_, ?_, ⟨x, hxA, by simp [b]⟩, ⟨x, hxY, by simp [c]⟩, ?_⟩
  · intro a _ha
    by_cases hax : a = x <;> simp [b, hax, hQ]
  · intro y _hy
    by_cases hyx : y = x <;> simp [c, hyx, hQ]
  · simp [b, c, hxA, hxY]

section Coefficients

variable (A Y : Finset G)

/-- The enumeration of `A ∪ Y` used to view it as a tuple. -/
abbrev unionEquiv : Fin (A ∪ Y).card ≃ (A ∪ Y : Finset G) :=
  (A ∪ Y).equivFin.symm

/-- The elements of `A ∪ Y`, as a tuple indexed by `Fin (A ∪ Y).card`. -/
def unionTuple : Fin (A ∪ Y).card → G :=
  fun i ↦ (unionEquiv A Y i : G)

private def unionCoefficient (a : Fin (A ∪ Y).card → ℤ) (x : G) : ℤ := by
  classical
  exact if hx : x ∈ A ∪ Y then a ((unionEquiv A Y).symm ⟨x, hx⟩) else 0

omit [AddCommGroup G] in
private theorem unionCoefficient_of_mem
    (a : Fin (A ∪ Y).card → ℤ) {x : G} (hx : x ∈ A ∪ Y) :
    unionCoefficient A Y a x = a ((unionEquiv A Y).symm ⟨x, hx⟩) := by
  classical
  simp only [unionCoefficient, dite_eq_left hx]

omit [AddCommGroup G] in
private theorem unionCoefficient_tuple
    (a : Fin (A ∪ Y).card → ℤ) (i : Fin (A ∪ Y).card) :
    unionCoefficient A Y a (unionTuple A Y i) = a i := by
  classical
  have hm : ((unionEquiv A Y i : (A ∪ Y : Finset G)) : G) ∈ A ∪ Y :=
    (unionEquiv A Y i).property
  unfold unionTuple
  rw [unionCoefficient_of_mem A Y a hm]
  simp

private theorem sum_unionCoefficient
    (a : Fin (A ∪ Y).card → ℤ) :
    ∑ i, a i • unionTuple A Y i =
      ∑ x ∈ A ∪ Y, unionCoefficient A Y a x • x := by
  classical
  calc
    ∑ i, a i • unionTuple A Y i =
        ∑ i, unionCoefficient A Y a (unionTuple A Y i) • unionTuple A Y i := by
          simp only [unionCoefficient_tuple]
    _ = ∑ x : (A ∪ Y : Finset G), unionCoefficient A Y a x • (x : G) := by
          exact (unionEquiv A Y).sum_comp
            (fun x : (A ∪ Y : Finset G) ↦ unionCoefficient A Y a x • (x : G))
    _ = ∑ x ∈ A ∪ Y, unionCoefficient A Y a x • x := by
          simpa only using Finset.sum_coe_sort (A ∪ Y)
            (fun x ↦ unionCoefficient A Y a x • x)

end Coefficients

/-- The target which keeps the old character on `A` and is zero on the new set `Y`. -/
def stageTarget (A Y : Finset G) (old : G →+ UnitAddCircle) :
    Fin (A ∪ Y).card → UnitAddCircle := by
  classical
  exact fun i ↦ if unionTuple A Y i ∈ A then old (unionTuple A Y i) else 0

/-- Reindexing the target sum over `A ∪ Y` leaves only the contribution from `A`. -/
private theorem sum_stageTarget_eq_sum_old
    (A Y : Finset G) (old : G →+ UnitAddCircle) (hdisj : Disjoint A Y)
    (a : Fin (A ∪ Y).card → ℤ) :
    ∑ i, a i • stageTarget A Y old i =
      ∑ x ∈ A, unionCoefficient A Y a x • old x := by
  classical
  calc
    ∑ i, a i • stageTarget A Y old i =
        ∑ i, unionCoefficient A Y a (unionTuple A Y i) •
          (if unionTuple A Y i ∈ A then old (unionTuple A Y i) else 0) := by
            simp only [unionCoefficient_tuple, stageTarget]
    _ = ∑ x : (A ∪ Y : Finset G),
          unionCoefficient A Y a (x : G) •
            (if (x : G) ∈ A then old (x : G) else 0) := by
          exact (unionEquiv A Y).sum_comp
            (fun x : (A ∪ Y : Finset G) ↦
              unionCoefficient A Y a (x : G) •
                (if (x : G) ∈ A then old (x : G) else 0))
    _ = ∑ x ∈ A ∪ Y, unionCoefficient A Y a x •
          (if x ∈ A then old x else 0) := by
          simpa only using Finset.sum_coe_sort (A ∪ Y)
            (fun x ↦ unionCoefficient A Y a x •
              (if x ∈ A then old x else 0))
    _ = ∑ x ∈ A, unionCoefficient A Y a x • old x := by
          rw [Finset.sum_union hdisj]
          have hYA : ∀ y ∈ Y, y ∉ A := by
            intro y hyY hyA
            exact Finset.disjoint_left.mp hdisj hyA hyY
          have hsumA :
              (∑ x ∈ A, unionCoefficient A Y a x •
                (if x ∈ A then old x else 0)) =
                ∑ x ∈ A, unionCoefficient A Y a x • old x := by
            apply Finset.sum_congr rfl
            intro x hx
            rw [ite_eq_left hx]
          have hsumY :
              (∑ x ∈ Y, unionCoefficient A Y a x •
                (if x ∈ A then old x else 0)) = 0 := by
            apply Finset.sum_eq_zero
            intro y hy
            rw [ite_eq_right (hYA y hy), smul_zero]
          rw [hsumA, hsumY, add_zero]

/-- Bounded deletion makes the finite fusion target compatible with every relation up to `Q`. -/
theorem stageTarget_respectsRelationsUpTo
    {A Y : Finset G} {Q : ℕ} (hQ : 1 ≤ Q)
    (hfree : MixedRelationFree Q A Y) (old : G →+ UnitAddCircle) :
    RespectsRelationsUpTo Q (unionTuple A Y) (stageTarget A Y old) := by
  classical
  have hdisj : Disjoint A Y := disjoint_of_mixedRelationFree hQ hfree
  intro a haQ hrel
  have hcoeffQ (x : G) (hx : x ∈ A ∪ Y) :
      Int.natAbs (unionCoefficient A Y a x) ≤ Q := by
    rw [unionCoefficient_of_mem A Y a hx]
    exact (natAbs_le_intVectorHeight a _).trans haQ
  have hsumUnion :
      (∑ x ∈ A, unionCoefficient A Y a x • x) +
        ∑ y ∈ Y, unionCoefficient A Y a y • y = 0 := by
    rw [← Finset.sum_union hdisj]
    rw [← sum_unionCoefficient A Y a]
    exact hrel
  by_cases hold : ∃ x ∈ A, unionCoefficient A Y a x ≠ 0
  · by_cases hnew : ∃ y ∈ Y, unionCoefficient A Y a y ≠ 0
    · exfalso
      apply hfree
      exact ⟨unionCoefficient A Y a, unionCoefficient A Y a,
        fun x hx ↦ hcoeffQ x (Finset.mem_union_left Y hx),
        fun y hy ↦ hcoeffQ y (Finset.mem_union_right A hy), hold, hnew, hsumUnion⟩
    · push Not at hnew
      have hsumY : ∑ y ∈ Y, unionCoefficient A Y a y • y = 0 := by
        apply Finset.sum_eq_zero
        intro y hy
        simp [hnew y hy]
      have hsumA : ∑ x ∈ A, unionCoefficient A Y a x • x = 0 := by
        simpa [hsumY] using hsumUnion
      change ∑ i, a i • stageTarget A Y old i = 0
      calc
        ∑ i, a i • stageTarget A Y old i =
            old (∑ x ∈ A, unionCoefficient A Y a x • x) := by
              rw [sum_stageTarget_eq_sum_old A Y old hdisj]
              rw [map_sum]
              simp_rw [map_zsmul]
        _ = 0 := by rw [hsumA, map_zero]
  · push Not at hold
    change ∑ i, a i • stageTarget A Y old i = 0
    rw [sum_stageTarget_eq_sum_old A Y old hdisj]
    apply Finset.sum_eq_zero
    intro x hx
    simp [hold x hx]

/-- One application of uniform Kronecker performs a finite fusion stage. -/
theorem exists_character_fusion_stage
    {A Y : Finset G} {Q : ℕ} (hQ : 1 ≤ Q)
    (hfree : MixedRelationFree Q A Y) (old : G →+ UnitAddCircle)
    {eps : ℝ} (hbound : IsUniformKroneckerBound.{u} (A ∪ Y).card eps Q) :
    ∃ next : G →+ UnitAddCircle,
      (∀ x ∈ A, ‖next x - old x‖ < eps) ∧
      (∀ y ∈ Y, ‖next y‖ < eps) := by
  classical
  obtain ⟨next, hnext⟩ := hbound (unionTuple A Y) (stageTarget A Y old)
    (stageTarget_respectsRelationsUpTo hQ hfree old)
  refine ⟨next, ?_, ?_⟩
  · intro x hxA
    have hxU : x ∈ A ∪ Y := Finset.mem_union_left Y hxA
    let i : Fin (A ∪ Y).card := (unionEquiv A Y).symm ⟨x, hxU⟩
    have hzi : unionTuple A Y i = x := by simp [i, unionTuple, unionEquiv]
    simpa [stageTarget, hzi, hxA] using hnext i
  · intro y hyY
    have hyU : y ∈ A ∪ Y := Finset.mem_union_right A hyY
    let i : Fin (A ∪ Y).card := (unionEquiv A Y).symm ⟨y, hyU⟩
    have hzi : unionTuple A Y i = y := by simp [i, unionTuple, unionEquiv]
    have hyA : y ∉ A := fun hyA ↦ Finset.disjoint_left.mp
      (disjoint_of_mixedRelationFree hQ hfree) hyA hyY
    simpa [stageTarget, hzi, hyA, norm_eq_zero] using hnext i

/-- **One fusion step** (the complete form used in Section 4 of the paper).

`Q` is a uniform Kronecker bound for every positive tuple length that can occur.  Bounded
deletion first produces `Y`, including the no-mixed-relation certificate, and one application
of the uniform Kronecker lemma then produces the next homomorphism.  The empty union is handled
directly, exactly as in the paper, so no artificial bound for zero-length tuples is required. -/
theorem exists_one_fusion_step
    [IsAddTorsionFree G]
    (r Q : ℕ) (hQ : 1 ≤ Q) (A X : Finset G) (hAr : A.card ≤ r)
    (hX : BoundedIndependent (deletionIndependenceBound r Q) X)
    (old : G →+ UnitAddCircle) {eps : ℝ}
    (hbound : ∀ m, 0 < m → m ≤ r + X.card →
      IsUniformKroneckerBound.{u} m eps Q) :
    ∃ (Y : Finset G) (next : G →+ UnitAddCircle),
      Y ⊆ X ∧
      (X \ Y).card ≤ A.card ∧
      MixedRelationFree Q A Y ∧
      (∀ a ∈ A, ‖next a - old a‖ < eps) ∧
      (∀ y ∈ Y, ‖next y‖ < eps) := by
  classical
  obtain ⟨Y, hYX, hdeleted, hfree⟩ := bounded_deletion r Q A X hAr hX
  by_cases hempty : A ∪ Y = ∅
  · have hA : A = ∅ := (Finset.union_eq_empty.mp hempty).1
    have hY : Y = ∅ := (Finset.union_eq_empty.mp hempty).2
    subst A
    subst Y
    exact ⟨∅, old, by simp, hdeleted, hfree, by simp, by simp⟩
  · have hcardPos : 0 < (A ∪ Y).card :=
      Finset.card_pos.mpr (Finset.ne_empty_iff_nonempty.mp hempty)
    have hcardLe : (A ∪ Y).card ≤ r + X.card := by
      calc
        (A ∪ Y).card ≤ A.card + Y.card := Finset.card_union_le A Y
        _ ≤ r + X.card := Nat.add_le_add hAr (Finset.card_le_card hYX)
    obtain ⟨next, hold, hnew⟩ := exists_character_fusion_stage
      hQ hfree old (hbound (A ∪ Y).card hcardPos hcardLe)
    exact ⟨Y, next, hYX, hdeleted, hfree, hold, hnew⟩

end

end TopologyByExample.Wallace

end

end _Consolidated_005

-- Source: TopologyByExample.Spaces.Wallace.InitialCharacter
section _Consolidated_006

/-!
# A character with a prescribed half-turn value

The local fusion starts from a character taking a chosen nonzero element to the half-turn of the
circle.  Torsion-freeness makes this one-point prescription compatible with every integer
relation, and divisibility of the circle extends it to the ambient group.

## Provenance

Adapted from the Lean companion of J. T. Fraga and V. de O. Rodrigues, *The Wallace problem and
countably compact torsion-free Abelian groups in ZFC* (arXiv:2608.17317, preprint), repository
https://github.com/vo-rodrigues/wallace-problem-zfc-paper,
commit `23756864de1f14e272dafb070b97fcdc7cbc75c5`,
file `lean/Wallace/InitialCharacter.lean`, released under the Apache License 2.0.
Changes: ported from Lean 4.30 and Mathlib `v4.30.0` to this repository's pinned Lean and
Mathlib and to the module system; namespace `Wallace` moved to `TopologyByExample.Wallace`;
no other change was needed; no statement changed.

The upstream file was generated with assistance from OpenAI Codex (powered by the GPT-5.6 Sol
model) under the direction of J. T. Fraga and V. de O. Rodrigues. This port was made by Claude
(Anthropic's AI model) working under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.Wallace

noncomputable section

universe u

/-- Every nonzero element of a torsion-free Abelian group can be sent exactly to `1/2` in the
unit additive circle. -/
theorem exists_character_apply_eq_half
    {G : Type u} [AddCommGroup G] [IsAddTorsionFree G]
    {x : G} (hx : x ≠ 0) :
    ∃ χ : G →+ UnitAddCircle, χ x = ((1 / 2 : ℝ) : UnitAddCircle) := by
  let z : Fin 1 → G := fun _ ↦ x
  let t : Fin 1 → UnitAddCircle := fun _ ↦ ((1 / 2 : ℝ) : UnitAddCircle)
  have hrel : RespectsRelations z t := by
    rw [respectsRelations_iff]
    intro a ha
    have ha0 : a 0 = 0 := by
      have : a 0 • x = 0 := by simpa [z] using ha
      exact (IsAddTorsionFree.zsmul_eq_zero_iff_left hx).mp this
    simp [t, ha0]
  obtain ⟨χ, hχ⟩ := exists_character_of_respectsRelations z t hrel
  exact ⟨χ, by simpa [z, t] using hχ 0⟩

/-- The half-turn is nonzero. -/
theorem half_ne_zero : (((1 / 2 : ℝ) : UnitAddCircle)) ≠ 0 := by
  intro hzero
  rw [AddCircle.coe_eq_zero_iff] at hzero
  obtain ⟨n, hn⟩ := hzero
  have hnR : (n : ℝ) = 1 / 2 := by simpa using hn
  have hn' : (2 : ℝ) * (n : ℝ) = 1 := by linarith
  have hnInt : (2 : ℤ) * n = 1 := by exact_mod_cast hn'
  omega

end

end TopologyByExample.Wallace

end

end _Consolidated_006

-- Source: TopologyByExample.Spaces.Wallace.LocalFusion
section _Consolidated_007

/-!
# A local character-fusion core

This file packages the analytic part of the countable fusion separately from the finite stage
constructor.  A `FusionRun` records exactly the output of successive applications of bounded
deletion and `exists_character_fusion_stage`: characters, protected finite sets, and retained
new sets.  From these *proved finite-stage certificates* we construct the pointwise limit
character and derive:

* extension/detection of the distinguished element;
* estimates on every retained block;
* local ultrafilter admissibility.

The second half of the file carries out the scheduling induction for the concrete Wallace data.

## Provenance

Adapted from the Lean companion of J. T. Fraga and V. de O. Rodrigues, *The Wallace problem and
countably compact torsion-free Abelian groups in ZFC* (arXiv:2608.17317, preprint), repository
https://github.com/vo-rodrigues/wallace-problem-zfc-paper,
commit `23756864de1f14e272dafb070b97fcdc7cbc75c5`,
file `lean/Wallace/LocalFusion.lean`, released under the Apache License 2.0.
Changes: ported from Lean 4.30 and Mathlib `v4.30.0` to this repository's pinned Lean and Mathlib
and to the module system; namespace `Wallace` moved to `TopologyByExample.Wallace`; the auxiliary
abbreviations `states` and `step` made public (they occur in public statements); since a `Set` is no
longer coerced to a predicate, `Finsupp.subtypeDomain` is applied to `(· ∈ closure N hN M x)` in
`ConcreteCodeBlocks.tendsto_prepared` and `LocalRunCertificate`; one `simpa` proof repaired, long
lines wrapped and numeric subtype projections replaced by `.val`/`.property`. For this repository's
linters, docstrings were added to the data fields of `DeletionStage`, `CodeBlocks`, `FusionState`,
`FusionStep`, `ScheduledRunCertificate`, `ConcreteCodeBlocks` and `LocalRunCertificate`.

The upstream file was generated with assistance from OpenAI Codex (powered by the GPT-5.6 Sol
model) under the direction of J. T. Fraga and V. de O. Rodrigues. This port was made by Claude
(Anthropic's AI model) working under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Filter Set Topology

namespace TopologyByExample.Wallace
namespace LocalFusion

noncomputable section

universe u

open FiniteCombinatorics

/-! ## The bounded-deletion input to one stage -/

/-- A retained finite subset of `X` supplied by the bounded-deletion theorem. -/
structure DeletionStage {G : Type u} [AddCommGroup G] [DecidableEq G]
    (A X : Finset G) (Q : ℕ) where
  /-- The retained subset. -/
  retained : Finset G
  retained_subset : retained ⊆ X
  deleted_card_le : (X \ retained).card ≤ A.card
  mixedRelationFree : MixedRelationFree Q A retained

/-- The existing bounded-deletion theorem produces a complete stage certificate. -/
theorem exists_deletionStage {G : Type u} [AddCommGroup G] [IsAddTorsionFree G]
    [DecidableEq G]
    (r Q : ℕ) (A X : Finset G) (hAr : A.card ≤ r)
    (hX : BoundedIndependent (deletionIndependenceBound r Q) X) :
    Nonempty (DeletionStage A X Q) := by
  classical
  obtain ⟨Y, hYX, hcard, hfree⟩ := bounded_deletion r Q A X hAr hX
  exact ⟨⟨Y, hYX, hcard, hfree⟩⟩

/-- A scheduled bounded-deletion and finite-fusion stage. -/
theorem exists_character_after_deletion
    {G : Type} [AddCommGroup G] [IsAddTorsionFree G] [DecidableEq G]
    (l : ℕ) (A X : Finset G)
    (hA : A.card ≤ FusionSchedule.protectedBound l)
    (hXcard : X.card ≤ FusionSchedule.blockSize l)
    (hX : BoundedIndependent (FusionSchedule.stageIndependenceBound l) X)
    (old : G →+ UnitAddCircle) :
    ∃ (Y : Finset G) (next : G →+ UnitAddCircle),
      Y ⊆ X ∧ (X \ Y).card ≤ A.card ∧
      (∀ a ∈ A, ‖next a - old a‖ < FusionSchedule.stageError l) ∧
      (∀ y ∈ Y, ‖next y‖ < FusionSchedule.stageError l) := by
  classical
  obtain ⟨Y, hYX, hcard, hfree⟩ := FusionSchedule.exists_stage_deletion A X hA hX
  have hYcard : Y.card ≤ FusionSchedule.blockSize l := by
    exact (Finset.card_le_card hYX).trans hXcard
  have htuple := FusionSchedule.card_union_le_tupleLengthBound hA hYcard
  obtain ⟨next, hold, hzero⟩ := exists_character_fusion_stage
    (FusionSchedule.one_le_kroneckerBound l) hfree old
    (FusionSchedule.kroneckerBound_spec l (A ∪ Y).card htuple)
  exact ⟨Y, next, hYX, hcard, hold, hzero⟩

/-! ## Certified countable runs and their pointwise limits -/

/-- Data produced by the local fusion induction.  Every field is a checkable mathematical
certificate: there is no assertion that an arbitrary run exists.  The finite scheduling
induction and the uniform Kronecker theorem populate these fields directly. -/
structure FusionRun (G : Type u) [AddCommGroup G] where
  /-- The character after stage `l`. -/
  character : ℕ → G →+ UnitAddCircle
  /-- The finite set protected while passing from stage `l` to `l+1`. -/
  guardSet : ℕ → Finset G
  /-- New points retained after bounded deletion at stage `l`. -/
  retained : ℕ → Finset G
  /-- Every element is protected at all sufficiently late stages. -/
  eventually_protected : ∀ g : G, ∀ᶠ l in atTop, g ∈ guardSet l
  /-- Consecutive characters are close on protected points. -/
  protected_step : ∀ l g, g ∈ guardSet l →
    dist (character l g) (character (l + 1) g) ≤ FusionSchedule.stageError l
  /-- A retained point is nearly annihilated when it is introduced. -/
  retained_at_stage : ∀ l g, g ∈ retained l →
    ‖character (l + 1) g‖ ≤ FusionSchedule.stageError l
  /-- Once introduced, retained points are protected forever. -/
  retained_protected : ∀ l g, g ∈ retained l →
    ∀ k, l + 1 ≤ k → g ∈ guardSet k

namespace FusionRun

variable {G : Type u} [AddCommGroup G]

/-- A pointwise tail of a certified fusion has the geometric step estimate. -/
theorem tail_step_le (R : FusionRun G) (g : G) :
    ∃ L : ℕ, ∀ n : ℕ,
      dist (R.character (L + n) g) (R.character (L + n + 1) g) ≤
        FusionSchedule.stageError (L + n) := by
  obtain ⟨L, hL⟩ := eventually_atTop.1 (R.eventually_protected g)
  refine ⟨L, fun n ↦ ?_⟩
  have hmem : g ∈ R.guardSet (L + n) := hL _ (Nat.le_add_right L n)
  simpa only [Nat.add_assoc] using R.protected_step (L + n) g hmem

/-- Every coordinate of a certified fusion is Cauchy. -/
theorem cauchySeq (R : FusionRun G) (g : G) :
    CauchySeq (fun l ↦ R.character l g) := by
  obtain ⟨L, hstep⟩ := R.tail_step_le g
  rw [← cauchySeq_shift L]
  have hcauchy : CauchySeq (fun n ↦ R.character (L + n) g) :=
    cauchySeq_of_dist_le_of_summable
      (fun n ↦ FusionSchedule.stageError (L + n)) hstep
      (FusionSchedule.summable_stageError_add L)
  simpa only [Nat.add_comm] using hcauchy

/-- The local character obtained as the pointwise limit of a certified run. -/
def limitCharacter (R : FusionRun G) : G →+ UnitAddCircle :=
  pointwiseLimitCharacter R.character R.cauchySeq

theorem tendsto_limitCharacter (R : FusionRun G) (g : G) :
    Tendsto (fun l ↦ R.character l g) atTop (nhds (R.limitCharacter g)) :=
  tendsto_pointwiseLimitCharacter R.character R.cauchySeq g

/-- The final value of a retained point is bounded by twice the stage error: one stage error
when the point is introduced, plus the subsequent geometric tail. -/
theorem norm_limitCharacter_le_of_mem_retained (R : FusionRun G)
    (l : ℕ) {g : G} (hg : g ∈ R.retained l) :
    ‖R.limitCharacter g‖ ≤ 2 * FusionSchedule.stageError l := by
  have htail : ∀ n : ℕ,
      dist (R.character (l + 1 + n) g) (R.character (l + 1 + n + 1) g) ≤
        FusionSchedule.stageError (l + 1 + n) := by
    intro n
    apply R.protected_step
    apply R.retained_protected l g hg
    omega
  have hconv : Tendsto (fun n ↦ R.character (l + 1 + n) g) atTop
      (nhds (R.limitCharacter g)) := by
    refine ((R.tendsto_limitCharacter g).comp (tendsto_add_atTop_nat (l + 1))).congr
      fun n ↦ ?_
    rw [Function.comp_apply, Nat.add_comm n]
  have hdist : dist (R.character (l + 1) g) (R.limitCharacter g) ≤
      2 * FusionSchedule.stageError (l + 1) := by
    have := dist_le_tsum_of_dist_le_of_tendsto₀
      (fun n ↦ FusionSchedule.stageError (l + 1 + n)) htail
      (FusionSchedule.summable_stageError_add (l + 1)) hconv
    simpa only [FusionSchedule.tsum_stageError_add] using this
  calc
    ‖R.limitCharacter g‖ ≤
        ‖R.character (l + 1) g‖ +
          dist (R.character (l + 1) g) (R.limitCharacter g) := by
      simpa [dist_eq_norm, norm_sub_rev] using
        norm_add_le (R.character (l + 1) g)
          (R.limitCharacter g - R.character (l + 1) g)
    _ ≤ FusionSchedule.stageError l +
          2 * FusionSchedule.stageError (l + 1) :=
      add_le_add (R.retained_at_stage l g hg) hdist
    _ = 2 * FusionSchedule.stageError l := by
      have herr : FusionSchedule.stageError (l + 1) =
          FusionSchedule.stageError l / 2 := by
        simpa using FusionSchedule.stageError_add l 1
      rw [herr]
      ring

/-! ## Initial detection -/

/-- If a distinguished point is protected at every stage and has prescribed initial value, its
limit remains close to that value. -/
theorem dist_limitCharacter_le_initial (R : FusionRun G) (x : G)
    (hprotect : ∀ l, x ∈ R.guardSet l) :
    dist (R.character 0 x) (R.limitCharacter x) ≤
      ∑' l, FusionSchedule.stageError l := by
  have h := dist_le_tsum_of_dist_le_of_tendsto
    FusionSchedule.stageError (fun l ↦ R.protected_step l x (hprotect l))
    FusionSchedule.summable_stageError (R.tendsto_limitCharacter x) 0
  simpa only [zero_add] using h

/-- Starting at the half-period and protecting `x` throughout makes the limiting character
nonzero. -/
theorem limitCharacter_ne_zero_of_initial_half (R : FusionRun G) {x : G}
    (hhalf : R.character 0 x = ((1 / 2 : ℝ) : UnitAddCircle))
    (hprotect : ∀ l, x ∈ R.guardSet l) :
    R.limitCharacter x ≠ 0 := by
  intro hzero
  have hdist := R.dist_limitCharacter_le_initial x hprotect
  rw [hhalf, hzero, dist_zero_right, AddCircle.norm_half_period_eq,
    FusionSchedule.tsum_stageError] at hdist
  norm_num at hdist

/-! ## Retained blocks imply local ultrafilter admissibility -/

/-- Abstract block data associated with one relevant code in the local closure. -/
structure CodeBlocks (R : FusionRun G) where
  /-- The ultrafilter. -/
  p : Ultrafilter ℕ
  /-- The blocks. -/
  block : ℕ → Finset ℕ
  /-- The labels of the blocks used. -/
  labels : Set ℕ
  /-- The positions deleted from each block. -/
  deletions : ℕ → Finset ℕ
  /-- The difference sequence. -/
  difference : ℕ → G
  retained_mem : (⋃ l ∈ labels, ↑(block l \ deletions l)) ∈ p
  retained_in_stage : ∀ l n, l ∈ labels → n ∈ block l \ deletions l →
    difference n ∈ R.retained l

/-- On every retained index, the norm of the limiting character is controlled by twice the
stage error of the unique block containing that index. -/
theorem norm_limit_difference_le_on_retained (R : FusionRun G) (B : CodeBlocks R)
    {n : ℕ} (hn : n ∈ ⋃ l ∈ B.labels, ↑(B.block l \ B.deletions l)) :
    ∃ l ∈ B.labels, n ∈ B.block l \ B.deletions l ∧
      ‖R.limitCharacter (B.difference n)‖ ≤
        2 * FusionSchedule.stageError l := by
  simp only [Set.mem_iUnion] at hn
  obtain ⟨l, hl⟩ := hn
  obtain ⟨hlab, hnblock⟩ := hl
  refine ⟨l, hlab, hnblock, ?_⟩
  exact R.norm_limitCharacter_le_of_mem_retained
    l (B.retained_in_stage l n hlab hnblock)

/-- If retained indices determine block labels tending to infinity, the limiting character of
the difference sequence tends to zero along the fixed ultrafilter. -/
theorem tendsto_limit_difference_zero (R : FusionRun G) (B : CodeBlocks R)
    (blockOf : ℕ → ℕ)
    (hblockOf : ∀ l n, n ∈ B.block l → blockOf n = l)
    (hblockTendsto : Tendsto blockOf B.p atTop) :
    Tendsto (fun n ↦ R.limitCharacter (B.difference n)) B.p (nhds 0) := by
  rw [Metric.tendsto_nhds]
  intro ε hε
  have herr : Tendsto (fun l ↦ 2 * FusionSchedule.stageError l) atTop (nhds 0) := by
    simpa using FusionSchedule.tendsto_stageError.const_mul 2
  have hevent : ∀ᶠ l in atTop, 2 * FusionSchedule.stageError l < ε :=
    (Metric.tendsto_nhds.mp herr ε hε).mono fun l hl ↦ by
      simpa [abs_of_pos (FusionSchedule.stageError_pos l)] using hl
  have heventP : ∀ᶠ n in B.p, 2 * FusionSchedule.stageError (blockOf n) < ε :=
    hblockTendsto hevent
  filter_upwards [B.retained_mem, heventP] with n hnret hnerr
  obtain ⟨l, _hlab, hnblock, hnorm⟩ :=
    R.norm_limit_difference_le_on_retained B hnret
  have hlabel : blockOf n = l := hblockOf l n (Finset.mem_sdiff.mp hnblock).1
  rw [dist_zero_right]
  exact hnorm.trans_lt (by simpa [hlabel] using hnerr)

/-- Concrete block-position version of `tendsto_limit_difference_zero`.  Here freeness of the
ultrafilter and the partition theorem for `blockPositions` supply the required divergence of
block labels automatically. -/
theorem tendsto_limit_difference_zero_of_blockPositions (R : FusionRun G)
    (B : CodeBlocks R) (N : ℕ → ℕ) (hN : ∀ l, 0 < N l)
    (hp : (B.p : Filter ℕ) ≤ cofinite)
    (hblock : ∀ l, B.block l = TriangularPreprocess.blockPositions N hN l) :
    Tendsto (fun n ↦ R.limitCharacter (B.difference n)) B.p (nhds 0) := by
  apply tendsto_zero_of_norm_le_stageError_on_mem N hN hp B.retained_mem
  intro n hn
  obtain ⟨l, _hlab, hnblock, hnorm⟩ :=
    R.norm_limit_difference_le_on_retained B hn
  have hnposition : n ∈ TriangularPreprocess.blockPositions N hN l := by
    simpa only [← hblock l] using (Finset.mem_sdiff.mp hnblock).1
  have hlabel : TriangularPreprocess.blockOf N hN n = l :=
    (TriangularPreprocess.mem_blockPositions_iff N hN).mp hnposition
  simpa only [hlabel] using hnorm

/-- Additivity turns convergence of the differences into the required local admissibility
equation. -/
theorem tendsto_limit_prepared (R : FusionRun G) (B : CodeBlocks R)
    (prepared : ℕ → G) (basis : G)
    (hdifference : ∀ n, B.difference n = prepared n - basis)
    (hzero : Tendsto (fun n ↦ R.limitCharacter (B.difference n)) B.p (nhds 0)) :
    Tendsto (fun n ↦ R.limitCharacter (prepared n)) B.p
      (nhds (R.limitCharacter basis)) := by
  have heq : ∀ n, R.limitCharacter (prepared n) =
      R.limitCharacter (B.difference n) + R.limitCharacter basis := by
    intro n
    have hgroup : prepared n = B.difference n + basis := by
      rw [hdifference]
      abel
    rw [hgroup, map_add]
  have hadd : Tendsto
      (fun n ↦ R.limitCharacter (B.difference n) + R.limitCharacter basis) B.p
      (nhds (R.limitCharacter basis)) := by
    simpa using hzero.add_const (R.limitCharacter basis)
  exact hadd.congr' (Eventually.of_forall fun n ↦ (heq n).symm)

end FusionRun

/-! ## A generic concrete scheduling recursion -/

/-- The finite state before stage `l`: its character and the union of every set retained at
earlier stages.  The cardinality invariant is the exact invariant used by `protectedBound`. -/
structure FusionState (G : Type) [AddCommGroup G] (l : ℕ) where
  /-- The character before the stage. -/
  character : G →+ UnitAddCircle
  /-- The union of the sets retained at earlier stages. -/
  pastRetained : Finset G
  pastRetained_card_le : pastRetained.card ≤ FusionSchedule.accumulatedSize l

/-- The stage guard contains the distinguished point, an initial segment of a surjective
enumeration, and every point retained before the stage. -/
def stageGuard {G : Type} [AddCommGroup G] [DecidableEq G]
    (enumeration : ℕ → G) (x : G) (l : ℕ) (S : FusionState G l) : Finset G :=
  S.pastRetained ∪ {x} ∪ (Finset.range (l + 1)).image enumeration

theorem stageGuard_card_le {G : Type} [AddCommGroup G] [DecidableEq G]
    (enumeration : ℕ → G) (x : G) (l : ℕ) (S : FusionState G l) :
    (stageGuard enumeration x l S).card ≤ FusionSchedule.protectedBound l := by
  calc
    (stageGuard enumeration x l S).card ≤
        (S.pastRetained ∪ {x}).card +
          ((Finset.range (l + 1)).image enumeration).card :=
      Finset.card_union_le _ _
    _ ≤ (S.pastRetained.card + 1) + (l + 1) := by
      apply Nat.add_le_add
      · exact (Finset.card_union_le S.pastRetained {x}).trans_eq (by simp)
      · exact (Finset.card_image_le.trans_eq (Finset.card_range (l + 1)))
    _ = S.pastRetained.card + l + 2 := by omega
    _ ≤ FusionSchedule.accumulatedSize l + l + 2 := by
      exact Nat.add_le_add_right
        (Nat.add_le_add_right S.pastRetained_card_le l) 2
    _ ≤ FusionSchedule.protectedBound l :=
      FusionSchedule.accumulatedSize_add_le_protectedBound l

/-- All data selected at one fusion stage. -/
structure FusionStep {G : Type} [AddCommGroup G] [DecidableEq G]
    (fresh : ℕ → Finset G) (enumeration : ℕ → G) (x : G)
    (l : ℕ) (S : FusionState G l) where
  /-- The set retained at this stage. -/
  retained : Finset G
  /-- The character after this stage. -/
  next : G →+ UnitAddCircle
  retained_subset : retained ⊆ fresh l
  deleted_card_le : (fresh l \ retained).card ≤ (stageGuard enumeration x l S).card
  protected_closeness : ∀ g ∈ stageGuard enumeration x l S,
    dist (S.character g) (next g) ≤ FusionSchedule.stageError l
  retained_small : ∀ g ∈ retained, ‖next g‖ ≤ FusionSchedule.stageError l

/-- The finite deletion/fusion theorem supplies the next state at every stage. -/
theorem fusionStep_nonempty
    {G : Type} [AddCommGroup G] [IsAddTorsionFree G] [DecidableEq G]
    (fresh : ℕ → Finset G) (enumeration : ℕ → G) (x : G)
    (hfresh_card : ∀ l, (fresh l).card ≤ FusionSchedule.blockSize l)
    (hfresh_independent : ∀ l,
      BoundedIndependent (FusionSchedule.stageIndependenceBound l) (fresh l))
    (l : ℕ) (S : FusionState G l) :
    Nonempty (FusionStep fresh enumeration x l S) := by
  classical
  obtain ⟨Y, next, hsubset, hdeleted, hprotected, hsmall⟩ :=
    exists_character_after_deletion l (stageGuard enumeration x l S) (fresh l)
      (stageGuard_card_le enumeration x l S) (hfresh_card l)
      (hfresh_independent l) S.character
  exact ⟨⟨Y, next, hsubset, hdeleted,
    fun g hg ↦ by
      simpa [dist_eq_norm, norm_sub_rev] using le_of_lt (hprotected g hg),
    fun g hg ↦ le_of_lt (hsmall g hg)⟩⟩

/-- A stage choice, fixed once and reused by both the state recursion and its certificate. -/
def chosenFusionStep
    {G : Type} [AddCommGroup G] [IsAddTorsionFree G] [DecidableEq G]
    (fresh : ℕ → Finset G) (enumeration : ℕ → G) (x : G)
    (hfresh_card : ∀ l, (fresh l).card ≤ FusionSchedule.blockSize l)
    (hfresh_independent : ∀ l,
      BoundedIndependent (FusionSchedule.stageIndependenceBound l) (fresh l))
    (l : ℕ) (S : FusionState G l) : FusionStep fresh enumeration x l S :=
  Classical.choice
    (fusionStep_nonempty fresh enumeration x hfresh_card hfresh_independent l S)

/-- Update the state using the single chosen stage certificate. -/
def nextFusionState
    {G : Type} [AddCommGroup G] [IsAddTorsionFree G] [DecidableEq G]
    (fresh : ℕ → Finset G) (enumeration : ℕ → G) (x : G)
    (hfresh_card : ∀ l, (fresh l).card ≤ FusionSchedule.blockSize l)
    (hfresh_independent : ∀ l,
      BoundedIndependent (FusionSchedule.stageIndependenceBound l) (fresh l))
    (l : ℕ) (S : FusionState G l) : FusionState G (l + 1) where
  character :=
    (chosenFusionStep fresh enumeration x hfresh_card hfresh_independent l S).next
  pastRetained := S.pastRetained ∪
    (chosenFusionStep fresh enumeration x hfresh_card hfresh_independent l S).retained
  pastRetained_card_le := by
    calc
      (S.pastRetained ∪
          (chosenFusionStep fresh enumeration x hfresh_card hfresh_independent l S).retained).card
          ≤ S.pastRetained.card +
            (chosenFusionStep fresh enumeration x hfresh_card hfresh_independent l
              S).retained.card :=
        Finset.card_union_le _ _
      _ ≤ FusionSchedule.accumulatedSize l + FusionSchedule.blockSize l := by
        apply Nat.add_le_add S.pastRetained_card_le
        exact (Finset.card_le_card
          (chosenFusionStep fresh enumeration x hfresh_card hfresh_independent l
            S).retained_subset).trans (hfresh_card l)
      _ = FusionSchedule.accumulatedSize (l + 1) :=
        (FusionSchedule.accumulatedSize_succ l).symm

/-- The dependent natural-number recursion starting from `initial`. -/
def fusionStates
    {G : Type} [AddCommGroup G] [IsAddTorsionFree G] [DecidableEq G]
    (fresh : ℕ → Finset G) (enumeration : ℕ → G) (x : G)
    (hfresh_card : ∀ l, (fresh l).card ≤ FusionSchedule.blockSize l)
    (hfresh_independent : ∀ l,
      BoundedIndependent (FusionSchedule.stageIndependenceBound l) (fresh l))
    (initial : G →+ UnitAddCircle) : (l : ℕ) → FusionState G l
  | 0 => ⟨initial, ∅, by simp⟩
  | l + 1 => nextFusionState fresh enumeration x hfresh_card hfresh_independent l
      (fusionStates fresh enumeration x hfresh_card hfresh_independent initial l)

@[simp] theorem fusionStates_zero
    {G : Type} [AddCommGroup G] [IsAddTorsionFree G] [DecidableEq G]
    (fresh : ℕ → Finset G) (enumeration : ℕ → G) (x : G)
    (hfresh_card : ∀ l, (fresh l).card ≤ FusionSchedule.blockSize l)
    (hfresh_independent : ∀ l,
      BoundedIndependent (FusionSchedule.stageIndependenceBound l) (fresh l))
    (initial : G →+ UnitAddCircle) :
    (fusionStates fresh enumeration x hfresh_card hfresh_independent initial 0).character =
      initial := rfl

@[simp] theorem fusionStates_succ
    {G : Type} [AddCommGroup G] [IsAddTorsionFree G] [DecidableEq G]
    (fresh : ℕ → Finset G) (enumeration : ℕ → G) (x : G)
    (hfresh_card : ∀ l, (fresh l).card ≤ FusionSchedule.blockSize l)
    (hfresh_independent : ∀ l,
      BoundedIndependent (FusionSchedule.stageIndependenceBound l) (fresh l))
    (initial : G →+ UnitAddCircle) (l : ℕ) :
    fusionStates fresh enumeration x hfresh_card hfresh_independent initial (l + 1) =
      nextFusionState fresh enumeration x hfresh_card hfresh_independent l
        (fusionStates fresh enumeration x hfresh_card hfresh_independent initial l) := rfl

/- The rest of the construction uses shorter local names. -/
section ScheduledConstruction

variable {G : Type} [AddCommGroup G] [IsAddTorsionFree G] [DecidableEq G]
variable (fresh : ℕ → Finset G) (enumeration : ℕ → G) (x : G)
variable (hfresh_card : ∀ l, (fresh l).card ≤ FusionSchedule.blockSize l)
variable (hfresh_independent : ∀ l,
  BoundedIndependent (FusionSchedule.stageIndependenceBound l) (fresh l))
variable (initial : G →+ UnitAddCircle)

/-- The state before stage `l` of the scheduled recursion. -/
abbrev states (l : ℕ) : FusionState G l :=
  fusionStates fresh enumeration x hfresh_card hfresh_independent initial l

/-- The stage certificate chosen at stage `l` of the scheduled recursion. -/
abbrev step (l : ℕ) : FusionStep fresh enumeration x l (states fresh enumeration x
    hfresh_card hfresh_independent initial l) :=
  chosenFusionStep fresh enumeration x hfresh_card hfresh_independent l
    (states fresh enumeration x hfresh_card hfresh_independent initial l)

theorem fusionStates_pastRetained_subset_succ (l : ℕ) :
    (states fresh enumeration x hfresh_card hfresh_independent initial l).pastRetained ⊆
      (states fresh enumeration x hfresh_card hfresh_independent initial (l + 1)).pastRetained := by
  intro g hg
  change g ∈ (nextFusionState fresh enumeration x hfresh_card hfresh_independent l
    (states fresh enumeration x hfresh_card hfresh_independent initial l)).pastRetained
  exact Finset.mem_union_left _ hg

theorem fusionStates_pastRetained_mono : Monotone fun l ↦
    (states fresh enumeration x hfresh_card hfresh_independent initial l).pastRetained :=
  monotone_nat_of_le_succ
    (fusionStates_pastRetained_subset_succ fresh enumeration x hfresh_card
      hfresh_independent initial)

/-- The fully scheduled run associated with a chosen initial character. -/
def scheduledRun (henumeration : Function.Surjective enumeration) : FusionRun G where
  character := fun l ↦
    (states fresh enumeration x hfresh_card hfresh_independent initial l).character
  guardSet := fun l ↦ stageGuard enumeration x l
    (states fresh enumeration x hfresh_card hfresh_independent initial l)
  retained := fun l ↦ (step fresh enumeration x hfresh_card hfresh_independent initial l).retained
  eventually_protected := by
    intro g
    obtain ⟨n, rfl⟩ := henumeration g
    rw [eventually_atTop]
    refine ⟨n, fun l hl ↦ ?_⟩
    exact Finset.mem_union_right _
      (Finset.mem_image.mpr
        ⟨n, Finset.mem_range.mpr (Nat.lt_succ_of_le hl), rfl⟩)
  protected_step := by
    intro l g hg
    change dist
      ((states fresh enumeration x hfresh_card hfresh_independent initial l).character g)
      ((step fresh enumeration x hfresh_card hfresh_independent initial l).next g) ≤ _
    exact (step fresh enumeration x hfresh_card hfresh_independent initial
      l).protected_closeness g hg
  retained_at_stage := by
    intro l g hg
    change ‖(step fresh enumeration x hfresh_card hfresh_independent initial l).next g‖ ≤ _
    exact (step fresh enumeration x hfresh_card hfresh_independent initial l).retained_small g hg
  retained_protected := by
    intro l g hg k hlk
    have hgNext : g ∈
        (states fresh enumeration x hfresh_card hfresh_independent initial
          (l + 1)).pastRetained := by
      change g ∈
        (states fresh enumeration x hfresh_card hfresh_independent initial l).pastRetained ∪
          (step fresh enumeration x hfresh_card hfresh_independent initial l).retained
      exact Finset.mem_union_right _ hg
    have hgPast : g ∈
        (states fresh enumeration x hfresh_card hfresh_independent initial k).pastRetained :=
      fusionStates_pastRetained_mono fresh enumeration x hfresh_card
        hfresh_independent initial hlk hgNext
    exact Finset.mem_union_left _ (Finset.mem_union_left _ hgPast)

/-- Public certificate exported by the scheduling recursion. -/
structure ScheduledRunCertificate where
  /-- The fusion run. -/
  run : FusionRun G
  initial_half : run.character 0 x = ((1 / 2 : ℝ) : UnitAddCircle)
  distinguished_protected : ∀ l, x ∈ run.guardSet l
  retained_subset : ∀ l, run.retained l ⊆ fresh l
  deleted_card_le : ∀ l,
    (fresh l \ run.retained l).card ≤ (run.guardSet l).card
  guard_card_le : ∀ l,
    (run.guardSet l).card ≤ FusionSchedule.protectedBound l

/-- Starting with the exact half-turn character and applying the dependent recursion produces a
complete certified run; no run is assumed as input. -/
theorem exists_scheduledRunCertificate_of_initial_half
    (hfresh_card : ∀ l, (fresh l).card ≤ FusionSchedule.blockSize l)
    (hfresh_independent : ∀ l,
      BoundedIndependent (FusionSchedule.stageIndependenceBound l) (fresh l))
    (hinitial : initial x = ((1 / 2 : ℝ) : UnitAddCircle))
    (henumeration : Function.Surjective enumeration) :
    Nonempty (ScheduledRunCertificate fresh x) := by
  classical
  -- The parameter `initial` is replaced below by the character chosen from `hx`; this theorem
  -- is stated in its more useful existential form just after the section.
  exact ⟨{
    run := scheduledRun fresh enumeration x hfresh_card hfresh_independent initial henumeration
    initial_half := by
      simpa only [scheduledRun, fusionStates_zero] using hinitial
    distinguished_protected := by
      intro l
      exact Finset.mem_union_left _ (Finset.mem_union_right _ (Finset.mem_singleton_self x))
    retained_subset := by
      intro l
      exact (step fresh enumeration x hfresh_card hfresh_independent initial l).retained_subset
    deleted_card_le := by
      intro l
      exact (step fresh enumeration x hfresh_card hfresh_independent initial l).deleted_card_le
    guard_card_le := by
      intro l
      exact stageGuard_card_le enumeration x l
        (states fresh enumeration x hfresh_card hfresh_independent initial l) }⟩

end ScheduledConstruction

/-- Fully existential form of the generic scheduling recursion. -/
theorem exists_scheduledRunCertificate
    {G : Type} [AddCommGroup G] [IsAddTorsionFree G] [DecidableEq G]
    (fresh : ℕ → Finset G) (enumeration : ℕ → G) (x : G)
    (hx : x ≠ 0)
    (hfresh_card : ∀ l, (fresh l).card ≤ FusionSchedule.blockSize l)
    (hfresh_independent : ∀ l,
      BoundedIndependent (FusionSchedule.stageIndependenceBound l) (fresh l))
    (henumeration : Function.Surjective enumeration) :
    Nonempty (ScheduledRunCertificate fresh x) := by
  obtain ⟨initial, hinitial⟩ := exists_character_apply_eq_half hx
  exact exists_scheduledRunCertificate_of_initial_half
    (fresh := fresh) (enumeration := enumeration) (x := x)
    (initial := initial) hfresh_card hfresh_independent hinitial henumeration

/-! ## Interface from concrete runs to the global assembly -/

open TriangularPreprocess ConcreteData ConcreteClosure ConcreteLocalSetup

/-- The block certificate for one code in the countable closure.  In addition to the analytic
`CodeBlocks` data it identifies the abstract fields with the concrete prepared sequence,
ultrafilter, and block partition. -/
structure ConcreteCodeBlocks
    (N : ℕ → ℕ) (hN : ∀ l, 0 < N l) (M : ℕ → ℕ)
    (x : ContinuumFreeGroup)
    (R : FusionRun (closure N hN M x →₀ ℤ))
    (a : RelevantCode N hN M x) where
  /-- The abstract block data. -/
  blocks : R.CodeBlocks
  p_eq : blocks.p = ultrafilter N hN a.val
  block_eq : ∀ l, blocks.block l = blockPositions N hN l
  difference_eq : ∀ n,
    blocks.difference n = localDifference N hN M x a n

namespace ConcreteCodeBlocks

/-- A concrete retained-block certificate gives precisely the local admissibility equation for
its relevant code. -/
theorem tendsto_prepared
    {N : ℕ → ℕ} {hN : ∀ l, 0 < N l} {M : ℕ → ℕ}
    {x : ContinuumFreeGroup}
    {R : FusionRun (closure N hN M x →₀ ℤ)}
    {a : RelevantCode N hN M x}
    (C : ConcreteCodeBlocks N hN M x R a) :
    Tendsto
      (fun n ↦ R.limitCharacter
        (Finsupp.subtypeDomain (· ∈ closure N hN M x) (prepared N hN M a.val n)))
      (ultrafilter N hN a.val)
      (nhds (R.limitCharacter (Finsupp.single ⟨codeIndex a.val, a.property⟩ 1))) := by
  have hp : (C.blocks.p : Filter ℕ) ≤ cofinite := by
    rw [C.p_eq]
    exact ultrafilter_free N hN a.val
  have hzero := R.tendsto_limit_difference_zero_of_blockPositions
    C.blocks N hN hp C.block_eq
  have hdifference : ∀ n, C.blocks.difference n =
      Finsupp.subtypeDomain (· ∈ closure N hN M x) (prepared N hN M a.val n) -
        Finsupp.single ⟨codeIndex a.val, a.property⟩ 1 := by
    intro n
    rw [C.difference_eq]
    simp only [localDifference, Finsupp.subtypeDomain_sub]
    congr 1
    ext i
    by_cases hi : (i : ContinuumIndex) = codeIndex a.val
    · have hisub : i = ⟨codeIndex a.val, a.property⟩ := Subtype.ext hi
      subst i
      simp [codeBasisVector, Finsupp.subtypeDomain_apply]
    · have hisub : i ≠ ⟨codeIndex a.val, a.property⟩ := by
        intro heq
        exact hi (congrArg Subtype.val heq)
      simp [codeBasisVector, Finsupp.subtypeDomain_apply, hi, hisub]
  have hprepared := R.tendsto_limit_prepared C.blocks
    (fun n ↦ Finsupp.subtypeDomain (· ∈ closure N hN M x) (prepared N hN M a.val n))
    (Finsupp.single ⟨codeIndex a.val, a.property⟩ 1) hdifference hzero
  simpa only [C.p_eq] using hprepared

end ConcreteCodeBlocks

/-- Complete local output for one distinguished nonzero vector.  This is a deliberately small
interface: a concrete scheduling recursion supplies the run and one block certificate for each
relevant code; all limiting arguments are discharged above. -/
structure LocalRunCertificate
    (N : ℕ → ℕ) (hN : ∀ l, 0 < N l) (M : ℕ → ℕ)
    (x : {x : ContinuumFreeGroup // x ≠ 0}) where
  /-- The fusion run. -/
  run : FusionRun (closure N hN M x.val →₀ ℤ)
  self_ne_zero :
    run.limitCharacter
      (Finsupp.subtypeDomain (· ∈ closure N hN M x.val) x.val) ≠ 0
  /-- The block data for each relevant code. -/
  codeBlocks : ∀ a : RelevantCode N hN M x.val,
    ConcreteCodeBlocks N hN M x.val run a

/-- The concrete run certificate satisfies the exact local interface consumed by the
transfinite-extension and global-assembly modules. -/
theorem LocalRunCertificate.locallyAdmissible
    {N : ℕ → ℕ} {hN : ∀ l, 0 < N l} {M : ℕ → ℕ}
    {x : {x : ContinuumFreeGroup // x ≠ 0}}
    (C : LocalRunCertificate N hN M x) :
    TransfiniteExtension.LocallyAdmissible
      (transfiniteData N hN M) (closure N hN M x.val) C.run.limitCharacter := by
  intro a ha
  exact (C.codeBlocks ⟨a, ha⟩).tendsto_prepared

/-- It is enough to construct a certified concrete fusion run for every nonzero vector. -/
theorem hasLocalSeparatingCharacters_of_certificates
    (N : ℕ → ℕ) (hN : ∀ l, 0 < N l) (M : ℕ → ℕ)
    (H : ∀ x : {x : ContinuumFreeGroup // x ≠ 0},
      Nonempty (LocalRunCertificate N hN M x)) :
    GlobalAssembly.HasLocalSeparatingCharacters N hN M := by
  intro x
  let C : LocalRunCertificate N hN M x := Classical.choice (H x)
  exact ⟨C.run.limitCharacter, C.self_ne_zero, C.locallyAdmissible⟩

end

end LocalFusion
end TopologyByExample.Wallace

end

end _Consolidated_007

-- Source: TopologyByExample.Spaces.Wallace.ConcreteFusionRun
section _Consolidated_008

/-!
# The unconditional concrete local fusion

For each nonzero vector this module instantiates the generic scheduling recursion with the
prepared local blocks.  It then converts the bounded deletion at every stage into a
block-density certificate for every relevant code.  No marker sequence is used.

## Provenance

Adapted from the Lean companion of J. T. Fraga and V. de O. Rodrigues, *The Wallace problem and
countably compact torsion-free Abelian groups in ZFC* (arXiv:2608.17317, preprint), repository
https://github.com/vo-rodrigues/wallace-problem-zfc-paper,
commit `23756864de1f14e272dafb070b97fcdc7cbc75c5`,
file `lean/Wallace/ConcreteFusionRun.lean`, released under the Apache License 2.0.
Changes: ported from Lean 4.30 and Mathlib `v4.30.0` to this repository's pinned Lean and
Mathlib and to the module system; namespace `Wallace` moved to `TopologyByExample.Wallace`;
since a `Set` is no longer coerced to a predicate, `Finsupp.subtypeDomain` is
applied to `(· ∈ localCarrier x)` in `distinguished`; numeric subtype projections replaced
by `.val`/`.property`; no statement changed.

The upstream file was generated with assistance from OpenAI Codex (powered by the GPT-5.6 Sol
model) under the direction of J. T. Fraga and V. de O. Rodrigues. This port was made by Claude
(Anthropic's AI model) working under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Filter Set Topology

namespace TopologyByExample.Wallace
namespace ConcreteFusionRun

noncomputable section

open TriangularPreprocess
open ConcreteData
open ConcreteClosure
open ConcreteLocalSetup
open FiniteCombinatorics
open LocalFusion

/-! ## Specialization of the numerical schedule -/

/-- The block sizes of the numerical fusion schedule. -/
abbrev blockSize : ℕ → ℕ := FusionSchedule.blockSize

theorem blockSize_pos (l : ℕ) : 0 < blockSize l :=
  FusionSchedule.blockSize_pos l

/-- The bounded-independence parameters of the numerical fusion schedule. -/
abbrev independenceBound : ℕ → ℕ := FusionSchedule.stageIndependenceBound

/-- The countable coordinate closure of `x` for the concrete schedule. -/
abbrev localCarrier (x : ContinuumFreeGroup) : Set ContinuumIndex :=
  closure blockSize blockSize_pos independenceBound x

/-- The free Abelian group on the local coordinate closure of `x`. -/
abbrev LocalGroup (x : ContinuumFreeGroup) := localCarrier x →₀ ℤ

/-- The fresh finite set presented at each stage of the local fusion around `x`. -/
abbrev fresh (x : ContinuumFreeGroup) : ℕ → Finset (LocalGroup x) :=
  localActiveBlock blockSize blockSize_pos independenceBound x

/-- The fixed surjective enumeration of the local group of `x`. -/
abbrev enumeration (x : ContinuumFreeGroup) : ℕ → LocalGroup x :=
  groupEnumeration blockSize blockSize_pos independenceBound x

/-- The restriction of `x` to its local coordinate closure. -/
def distinguished (x : ContinuumFreeGroup) : LocalGroup x := by
  classical
  exact Finsupp.subtypeDomain (· ∈ localCarrier x) x

theorem distinguished_ne_zero {x : ContinuumFreeGroup} (hx : x ≠ 0) :
    distinguished x ≠ 0 := by
  classical
  intro hzero
  apply hx
  exact (Finsupp.subtypeDomain_eq_zero_iff
    (support_subset_closure blockSize blockSize_pos independenceBound x)).mp hzero

/-! ## The scheduled run -/

/-- The generic recursion, instantiated with the concrete local blocks. -/
def scheduledCertificate (x : {x : ContinuumFreeGroup // x ≠ 0}) :
    ScheduledRunCertificate (fresh x.val) (distinguished x.val) :=
  Classical.choice <| exists_scheduledRunCertificate
    (fresh x.val) (enumeration x.val) (distinguished x.val)
    (distinguished_ne_zero x.property)
    (localActiveBlock_card_le blockSize blockSize_pos independenceBound x.val)
    (localActiveBlock_boundedIndependent blockSize blockSize_pos independenceBound x.val)
    (groupEnumeration_surjective blockSize blockSize_pos independenceBound x.val)

/-- The certified fusion run for a nonzero vector. -/
abbrev run (x : {x : ContinuumFreeGroup // x ≠ 0}) :
    FusionRun (LocalGroup x.val) :=
  (scheduledCertificate x).run

/-! ## Deleted positions and their density estimate -/

/-- Positions discarded from the block of a relevant code.  Away from that code's refined
label this definition is harmless; only labelled stages enter its density certificate. -/
def deletedPositions (x : {x : ContinuumFreeGroup // x ≠ 0})
    (a : RelevantCode blockSize blockSize_pos independenceBound x.val) (l : ℕ) :
    Finset ℕ :=
  (blockPositions blockSize blockSize_pos l).filter fun n ↦
    localDifference blockSize blockSize_pos independenceBound x.val a n ∉
      (run x).retained l

theorem deletedPositions_subset_block (x : {x : ContinuumFreeGroup // x ≠ 0})
    (a : RelevantCode blockSize blockSize_pos independenceBound x.val) (l : ℕ) :
    deletedPositions x a l ⊆ blockPositions blockSize blockSize_pos l := by
  intro n hn
  exact (Finset.mem_filter.mp hn).1

private theorem image_deletedPositions (x : {x : ContinuumFreeGroup // x ≠ 0})
    (a : RelevantCode blockSize blockSize_pos independenceBound x.val) (l : ℕ) :
    (deletedPositions x a l).image
        (localDifference blockSize blockSize_pos independenceBound x.val a) =
      localDifferenceBlock blockSize blockSize_pos independenceBound x.val a l \
        (run x).retained l := by
  classical
  ext g
  constructor
  · intro hg
    obtain ⟨n, hn, rfl⟩ := Finset.mem_image.mp hg
    have hn' := Finset.mem_filter.mp hn
    exact Finset.mem_sdiff.mpr
      ⟨Finset.mem_image_of_mem _ hn'.1, hn'.2⟩
  · intro hg
    have hg' := Finset.mem_sdiff.mp hg
    obtain ⟨n, hn, hng⟩ := Finset.mem_image.mp hg'.1
    subst g
    exact Finset.mem_image.mpr
      ⟨n, Finset.mem_filter.mpr ⟨hn, hg'.2⟩, rfl⟩

theorem deletedPositions_card_le (x : {x : ContinuumFreeGroup // x ≠ 0})
    (a : RelevantCode blockSize blockSize_pos independenceBound x.val)
    (l : ℕ)
    (hl : l ∈ refinedLabel blockSize blockSize_pos independenceBound x.val a) :
    (deletedPositions x a l).card ≤ FusionSchedule.protectedBound l := by
  classical
  let f := localDifference blockSize blockSize_pos independenceBound x.val a
  have hinj : Function.Injective f :=
    localDifference_injective blockSize blockSize_pos independenceBound x.val a
  calc
    (deletedPositions x a l).card =
        ((deletedPositions x a l).image f).card := by
          exact (Finset.card_image_of_injective _ hinj).symm
    _ = (localDifferenceBlock blockSize blockSize_pos independenceBound x.val a l \
          (run x).retained l).card := by
          rw [image_deletedPositions]
    _ = (fresh x.val l \ (run x).retained l).card := by
          change (localDifferenceBlock blockSize blockSize_pos independenceBound x.val a l \
              (run x).retained l).card =
            (localActiveBlock blockSize blockSize_pos independenceBound x.val l \
              (run x).retained l).card
          rw [localActiveBlock_eq_of_mem blockSize blockSize_pos independenceBound x.val l a hl]
    _ ≤ ((run x).guardSet l).card :=
      (scheduledCertificate x).deleted_card_le l
    _ ≤ FusionSchedule.protectedBound l :=
      (scheduledCertificate x).guard_card_le l

theorem retainedPositions_mem_ultrafilter
    (x : {x : ContinuumFreeGroup // x ≠ 0})
    (a : RelevantCode blockSize blockSize_pos independenceBound x.val) :
    (BlockSystem.ofBlockPositions blockSize blockSize_pos).retainedBlocks
        (refinedLabel blockSize blockSize_pos independenceBound x.val a)
        (deletedPositions x a) ∈
      ultrafilter blockSize blockSize_pos a.val := by
  apply ultrafilter_le_density blockSize blockSize_pos a.val
  apply BlockSystem.retainedBlocks_mem_densityFilter_ofBlockPositions
      blockSize blockSize_pos (deletedPositions x a)
      FusionSchedule.protectedBound
  · exact label_diff_refinedLabel_finite
      blockSize blockSize_pos independenceBound x.val a
  · exact deletedPositions_subset_block x a
  · exact deletedPositions_card_le x a
  · exact FusionSchedule.tendsto_protectedBound_div_blockSize

/-! ## Concrete block certificates and the local output -/

/-- The concrete retained-block certificate for one relevant code. -/
def codeBlocks (x : {x : ContinuumFreeGroup // x ≠ 0})
    (a : RelevantCode blockSize blockSize_pos independenceBound x.val) :
    ConcreteCodeBlocks blockSize blockSize_pos independenceBound x.val (run x) a where
  blocks := {
    p := ultrafilter blockSize blockSize_pos a.val
    block := blockPositions blockSize blockSize_pos
    labels := refinedLabel blockSize blockSize_pos independenceBound x.val a
    deletions := deletedPositions x a
    difference := localDifference blockSize blockSize_pos independenceBound x.val a
    retained_mem := by
      simpa only [BlockSystem.retainedBlocks,
        BlockSystem.ofBlockPositions_block] using
        retainedPositions_mem_ultrafilter x a
    retained_in_stage := by
      intro l n hl hn
      have hnparts := Finset.mem_sdiff.mp hn
      by_contra hnot
      exact hnparts.2 (Finset.mem_filter.mpr ⟨hnparts.1, hnot⟩)
  }
  p_eq := rfl
  block_eq := fun _ ↦ rfl
  difference_eq := fun _ ↦ rfl

/-- A complete local fusion certificate for a fixed nonzero vector. -/
def localRunCertificate (x : {x : ContinuumFreeGroup // x ≠ 0}) :
    LocalRunCertificate blockSize blockSize_pos independenceBound x where
  run := run x
  self_ne_zero := by
    apply (run x).limitCharacter_ne_zero_of_initial_half
    · exact (scheduledCertificate x).initial_half
    · exact (scheduledCertificate x).distinguished_protected
  codeBlocks := codeBlocks x

theorem exists_localRunCertificate
    (x : {x : ContinuumFreeGroup // x ≠ 0}) :
    Nonempty (LocalRunCertificate blockSize blockSize_pos independenceBound x) :=
  ⟨localRunCertificate x⟩

/-- The local character required by the transfinite extension exists for every nonzero vector. -/
theorem hasLocalSeparatingCharacters :
    GlobalAssembly.HasLocalSeparatingCharacters
      blockSize blockSize_pos independenceBound :=
  hasLocalSeparatingCharacters_of_certificates
    blockSize blockSize_pos independenceBound exists_localRunCertificate

end

end ConcreteFusionRun
end TopologyByExample.Wallace

end

end _Consolidated_008

-- Source: TopologyByExample.Spaces.Wallace.FullTopologyMain
section _Consolidated_009

/-!
# The full free-Abelian group theorem

This module applies the unconditional fusion construction to the generic topological results in
`Wallace.FullTopology`.  The resulting theorem has no hypotheses.

## Provenance

Adapted from the Lean companion of J. T. Fraga and V. de O. Rodrigues, *The Wallace problem and
countably compact torsion-free Abelian groups in ZFC* (arXiv:2608.17317, preprint), repository
https://github.com/vo-rodrigues/wallace-problem-zfc-paper,
commit `23756864de1f14e272dafb070b97fcdc7cbc75c5`,
file `lean/Wallace/FullTopologyMain.lean`, released under the Apache License 2.0.
Changes: ported from Lean 4.30 and Mathlib `v4.30.0` to this repository's pinned Lean and
Mathlib and to the module system; namespace `Wallace` moved to `TopologyByExample.Wallace`;
no further changes were needed; no statement changed.

The upstream file was generated with assistance from OpenAI Codex (powered by the GPT-5.6 Sol
model) under the direction of J. T. Fraga and V. de O. Rodrigues. This port was made by Claude
(Anthropic's AI model) working under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.Wallace

noncomputable section

open TriangularPreprocess
open Filter Topology

/-- The fully constructed character package on the canonical free Abelian group of rank
continuum. -/
def continuumFullSeparationPackage : SeparationPackage ContinuumIndex :=
  GlobalAssembly.separationPackage
    ConcreteFusionRun.blockSize ConcreteFusionRun.blockSize_pos
    ConcreteFusionRun.independenceBound
    ConcreteFusionRun.hasLocalSeparatingCharacters

/-- **Free-Abelian specialization of the main theorem.**  The free Abelian group of rank
continuum admits a Hausdorff
precompact countably compact group topology in which every convergent sequence is eventually
constant.  Precompactness is certified by a compatible totally bounded uniform group
structure. -/
theorem continuumFreeAbelianGroup_mainTheorem :
    FreeAbelianGroupConclusion ContinuumIndex :=
  continuumFullSeparationPackage.freeAbelianGroupConclusion

/-- The witness-level form of the free-Abelian specialization, kept as a convenient public API. -/
theorem continuumFreeAbelianGroup_mainTheorem_explicit :
    ∃ (topology : TopologicalSpace ContinuumFreeGroup)
      (uniformity : UniformSpace ContinuumFreeGroup),
      uniformity.toTopologicalSpace = topology ∧
      @IsUniformAddGroup ContinuumFreeGroup uniformity _ ∧
      @IsTopologicalAddGroup ContinuumFreeGroup topology _ ∧
      @T2Space ContinuumFreeGroup topology ∧
      @CountablyCompactSpace ContinuumFreeGroup topology ∧
      @TotallyBounded ContinuumFreeGroup uniformity Set.univ ∧
      (∀ (s : ℕ → ContinuumFreeGroup) (x : ContinuumFreeGroup),
        Tendsto s Filter.atTop (@nhds ContinuumFreeGroup topology x) →
          ∀ᶠ n in Filter.atTop, s n = x) :=
  continuumFreeAbelianGroup_mainTheorem

end

end TopologyByExample.Wallace

end

end _Consolidated_009

-- Source: TopologyByExample.Spaces.Wallace.Main
section _Consolidated_010

/-!
# The concrete Wallace counterexample

This file closes the construction.  All numerical parameters, subsequences, filters,
ultrafilters, finite character approximations, countable fusions, transfinite extensions, and
the final topology have been constructed in the imported modules.  The theorem below has no
mathematical hypothesis.

## Provenance

Adapted from the Lean companion of J. T. Fraga and V. de O. Rodrigues, *The Wallace problem and
countably compact torsion-free Abelian groups in ZFC* (arXiv:2608.17317, preprint), repository
https://github.com/vo-rodrigues/wallace-problem-zfc-paper,
commit `23756864de1f14e272dafb070b97fcdc7cbc75c5`,
file `lean/Wallace/Main.lean`, released under the Apache License 2.0.
Changes: ported from Lean 4.30 and Mathlib `v4.30.0` to this repository's pinned Lean and
Mathlib and to the module system; namespace `Wallace` moved to `TopologyByExample.Wallace`;
`letI` replaced by `let` (data) or `have` (propositional instances) in proofs; no
statement changed.

The upstream file was generated with assistance from OpenAI Codex (powered by the GPT-5.6 Sol
model) under the direction of J. T. Fraga and V. de O. Rodrigues. This port was made by Claude
(Anthropic's AI model) working under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.Wallace

open TriangularPreprocess

/-- A closed, witness-level form of the main construction.

There is a Hausdorff group topology on the canonical free Abelian group of rank continuum for
which the nonnegative cone, with its induced topology, is countably compact and is a Wallace
semigroup.  The explicit `CountablyCompactSpace` conjunct records the principal topological
conclusion separately, although it is also contained in `IsWallaceSemigroup`. -/
theorem continuumFreeGroup_positiveCone_isWallace :
    ∃ topology : TopologicalSpace ContinuumFreeGroup,
      @IsTopologicalAddGroup ContinuumFreeGroup topology _ ∧
      @T2Space ContinuumFreeGroup topology ∧
      @CountablyCompactSpace (positiveCone ContinuumIndex)
        (TopologicalSpace.induced
          (fun z : positiveCone ContinuumIndex ↦ (z : ContinuumFreeGroup)) topology) ∧
      @IsWallaceSemigroup (positiveCone ContinuumIndex)
        (TopologicalSpace.induced
          (fun z : positiveCone ContinuumIndex ↦ (z : ContinuumFreeGroup)) topology) _ := by
  let C : SeparationPackage ContinuumIndex := continuumFullSeparationPackage
  let topology : TopologicalSpace ContinuumFreeGroup := C.initialTopology
  let : TopologicalSpace ContinuumFreeGroup := topology
  have : IsTopologicalAddGroup ContinuumFreeGroup := C.initial_isTopologicalAddGroup
  have : T2Space ContinuumFreeGroup := C.initial_t2Space
  have : Infinite ContinuumIndex := continuumIndex_infinite
  let i : ContinuumIndex := Classical.choice inferInstance
  have hwallace : IsWallaceSemigroup (positiveCone ContinuumIndex) :=
    positiveCone_isWallace_of_limitProperty ContinuumIndex i
      C.positiveCone_hasWallaceLimitProperty
  refine ⟨topology, C.initial_isTopologicalAddGroup, C.initial_t2Space, ?_, hwallace⟩
  exact hwallace.2.2.2.1

/-- There exists a Hausdorff countably compact cancellative topological additive monoid which is
not a group.  The stronger public theorem in `TychonoffWallace.lean` also exposes commutativity
and Tychonoffness in its proposition. -/
theorem wallaceCounterexampleExists : WallaceCounterexampleExists :=
  by
    have : Infinite ContinuumIndex := continuumIndex_infinite
    exact continuumFullSeparationPackage.wallaceCounterexampleExists

end TopologyByExample.Wallace

end

end _Consolidated_010

-- Source: TopologyByExample.Spaces.Wallace.TychonoffWallace
section _Consolidated_011

/-!
# The commutative Tychonoff Wallace semigroup

The original Wallace interface records Hausdorffness, countable compactness, cancellation and a
noninvertible element.  The paper's printed corollary also says that the witness is commutative
and Tychonoff.  This module makes both properties part of the public proposition.

## Provenance

Adapted from the Lean companion of J. T. Fraga and V. de O. Rodrigues, *The Wallace problem and
countably compact torsion-free Abelian groups in ZFC* (arXiv:2608.17317, preprint), repository
https://github.com/vo-rodrigues/wallace-problem-zfc-paper,
commit `23756864de1f14e272dafb070b97fcdc7cbc75c5`,
file `lean/Wallace/TychonoffWallace.lean`, released under the Apache License 2.0.
Changes: ported from Lean 4.30 and Mathlib `v4.30.0` to this repository's pinned Lean and
Mathlib and to the module system; namespace `Wallace` moved to `TopologyByExample.Wallace`;
`letI` replaced by `let` (data) or `have` (propositional instances) in proofs;
no statement changed.

The upstream file was generated with assistance from OpenAI Codex (powered by the GPT-5.6 Sol
model) under the direction of J. T. Fraga and V. de O. Rodrigues. This port was made by Claude
(Anthropic's AI model) working under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.Wallace

noncomputable section

open TriangularPreprocess

namespace FullCharacterPackage

variable {G : Type*} [AddCommGroup G]

/-- The initial topology is Tychonoff (`T₃.₅` in mathlib), since evaluation embeds the group into
a product of circles. -/
theorem initial_t35Space (C : FullCharacterPackage G) :
    @T35Space G C.initialTopology := by
  let : TopologicalSpace G := C.initialTopology
  exact C.evaluation_injective.isEmbedding_induced.t35Space

end FullCharacterPackage

namespace SeparationPackage

variable {I : Type*}

theorem initial_t35Space (C : SeparationPackage I) :
    @T35Space (I →₀ ℤ) C.initialTopology :=
  C.toFullCharacterPackage.initial_t35Space

end SeparationPackage

/-- The exact existential content of the paper's Wallace corollary.  The algebraic structure is
explicitly commutative and the separation property is explicitly Tychonoff. -/
def CommutativeTychonoffWallaceCounterexampleExists : Prop :=
  ∃ (S : Type) (topology : TopologicalSpace S) (monoid : AddCommMonoid S),
    @T35Space S topology ∧
      @IsWallaceSemigroup S topology monoid.toAddMonoid

/-- The concrete nonnegative cone, with all properties in the printed corollary visible. -/
theorem continuumPositiveCone_isCommutativeTychonoffWallace :
    ∃ topology : TopologicalSpace (positiveCone ContinuumIndex),
      @T35Space (positiveCone ContinuumIndex) topology ∧
        @IsWallaceSemigroup (positiveCone ContinuumIndex) topology _ := by
  let C : SeparationPackage ContinuumIndex := continuumFullSeparationPackage
  let ambientTopology : TopologicalSpace ContinuumFreeGroup := C.initialTopology
  let : TopologicalSpace ContinuumFreeGroup := ambientTopology
  have : IsTopologicalAddGroup ContinuumFreeGroup := C.initial_isTopologicalAddGroup
  have : T2Space ContinuumFreeGroup := C.initial_t2Space
  have : T35Space ContinuumFreeGroup := C.initial_t35Space
  have : Infinite ContinuumIndex := continuumIndex_infinite
  let coneTopology : TopologicalSpace (positiveCone ContinuumIndex) :=
    TopologicalSpace.induced
      (fun z : positiveCone ContinuumIndex ↦ (z : ContinuumFreeGroup)) ambientTopology
  let : TopologicalSpace (positiveCone ContinuumIndex) := coneTopology
  let i : ContinuumIndex := Classical.choice inferInstance
  have hwallace : IsWallaceSemigroup (positiveCone ContinuumIndex) :=
    positiveCone_isWallace_of_limitProperty ContinuumIndex i
      C.positiveCone_hasWallaceLimitProperty
  exact ⟨coneTopology, inferInstance, hwallace⟩

/-- **Formal counterpart of the paper's Wallace corollary.**  There exists a commutative
Tychonoff countably compact topological semigroup with two-sided cancellation which is not a
group.  `Wallace.Audit` records the standard classical Lean foundations used by the proof. -/
theorem commutativeTychonoffWallaceCounterexampleExists :
    CommutativeTychonoffWallaceCounterexampleExists := by
  obtain ⟨topology, hT35, hwallace⟩ :=
    continuumPositiveCone_isCommutativeTychonoffWallace
  exact ⟨positiveCone ContinuumIndex, topology, inferInstance, hT35, hwallace⟩

end

end TopologyByExample.Wallace

end

end _Consolidated_011
