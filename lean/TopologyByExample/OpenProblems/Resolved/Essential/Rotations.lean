/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SparseTwin014
import Mathlib.Analysis.Real.Cardinality

/-!
# A torus indexed by finite restrictions of Boolean functions

A Boolean function chooses one circle parameter at each coordinate using a
finite restriction. The coordinates repeat every finite test uncountably
often. Consequently a nonzero linear combination can be made nonzero at
just one coordinate outside an arbitrary countable set by varying the
parameters. Kronecker's theorem makes all parameter values accessible in
the closure of a single orbit.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/


@[expose] public noncomputable section

open Set Function Topology Cardinal

namespace TopologyByExample.OpenProblems.Resolved.Essential

/-- The compact group with the Boolean quotient. -/
abbrev K := ℝ → UnitAddCircle × ZMod 2

/-- All patterns for the Boolean coordinates. -/
abbrev Y := ℝ → ZMod 2

/-- One circle parameter per coordinate and finite restriction. -/
abbrev Index := ℝ × Finset (ℝ × ZMod 2)

/-- The parameter space. -/
abbrev Table := Index → UnitAddCircle

/-- Finite integral combinations of the generators. -/
abbrev Coeff := Y →₀ ℤ

/-- Repeat each finite test along a real line of indices. -/
def code : (ℝ × Finset ℝ) ≃ ℝ := by
  refine Classical.choice (Cardinal.eq.mp ?_)
  rw [mk_prod, lift_id, lift_id, mk_finset_of_infinite, mk_real]
  exact mul_eq_self aleph0_le_continuum

/-- The test assigned to a coordinate. -/
def sample (i : ℝ) := (code.symm i).2

/-- The parameter selected by the restriction. -/
def label (i : ℝ) (b : Y) : Index :=
  (i, (sample i).image fun j ↦ (j, b j))

private theorem separate (b : Y) (s : Finset Y) {D : Set ℝ} (hd : D.Countable) :
    ∃ i ∉ D, ∀ y ∈ s, y ≠ b → label i y ≠ label i b := by
  have he (y : Y) : ∃ j, y ≠ b → y j ≠ b j := by
    by_cases h : y ≠ b
    · obtain ⟨j, hj⟩ := Function.ne_iff.mp h
      exact ⟨j, fun _ ↦ hj⟩
    exact ⟨0, fun h' ↦ (h h').elim⟩
  choose f hf using he
  let a := s.image f
  have hr : ∃ r, r ∉ (fun i ↦ (code.symm i).1) '' D := by
    by_contra! h
    exact not_countable (countable_univ_iff.mp
      ((hd.image _).mono
        (show Set.univ ⊆ (fun i ↦ (code.symm i).1) '' D from fun r _ ↦ h r)))
  obtain ⟨r, hr⟩ := hr
  let i := code (r,a)
  have h : sample i = a := by simp [sample, i]
  refine ⟨i, fun hi ↦ hr ⟨i, hi, by simp [i]⟩, ?_⟩
  intro y hy hn heq
  have hm : (f y, y (f y)) ∈ (label i y).2 :=
    Finset.mem_image.mpr ⟨f y, by rw [h]; exact Finset.mem_image_of_mem _ hy, rfl⟩
  rw [heq] at hm
  obtain ⟨j, -, hj⟩ := Finset.mem_image.mp hm
  obtain ⟨rfl, hv⟩ := Prod.mk.inj hj.symm
  exact hf y hn hv

/-- The lift of a Boolean function at a given parameter. -/
def gen (t : Table) (b : Y) : K := fun i ↦ (t (label i b), b i)

/-- Form a finite integral combination of the lifts. -/
def combine (t : Table) : Coeff →+ K :=
  Finsupp.liftAddHom fun b ↦ (smulAddHom ℤ K).flip (gen t b)

theorem combine_single (t : Table) (b : Y) : combine t (Finsupp.single b 1) = gen t b := by
  rw [combine, Finsupp.liftAddHom_apply_single, AddMonoidHom.flip_apply, smulAddHom_apply, one_smul]

/-- Doubling kills the Boolean component. -/
def twice (c : Coeff) (t : Table) : K := (2 : ℤ) • combine t c

theorem twice_apply (c : Coeff) (t : Table) (i : ℝ) :
    twice c t i = ∑ b ∈ c.support, (((2 : ℤ) * c b) • t (label i b), (0 : ZMod 2)) := by
  rw [twice, combine, Finsupp.liftAddHom_apply]
  unfold Finsupp.sum
  rw [Finset.smul_sum, Finset.sum_apply]
  apply Finset.sum_congr rfl
  intro b _
  change ((2 : ℤ) • (c b • gen t b)) i = _
  rw [← mul_smul, Pi.smul_apply]
  ext
  · rfl
  · simp [gen, zsmul_eq_mul, show (2 : ZMod 2) = 0 by decide]

theorem continuous_twice (c : Coeff) : Continuous (twice c) := by
  refine continuous_pi fun i ↦ ?_
  simp only [twice_apply]
  exact continuous_finsetSum _ fun b _ ↦
    ((continuous_apply (label i b)).zsmul _).prodMk continuous_const

theorem twice_smul (c : Coeff) (n : ℕ) (t : Table) : twice c (n • t) = n • twice c t := by
  funext i
  rw [Pi.smul_apply, twice_apply, twice_apply, Finset.smul_sum]
  apply Finset.sum_congr rfl
  intro b _
  rw [Pi.smul_apply, smul_comm]
  simp

/-- A parameter choice realising a vector supported at one fresh coordinate. -/
theorem isolate {c : Coeff} (hc : c ≠ 0) {D : Set ℝ} (hd : D.Countable) :
    ∃ (i : ℝ) (t : Table), i ∉ D ∧ twice c t i ≠ 0 ∧ ∀ j ≠ i, twice c t j = 0 := by
  obtain ⟨b, hb⟩ := Finsupp.support_nonempty_iff.mpr hc
  obtain ⟨i, hi, he⟩ := separate b c.support hd
  have hn : (2 : ℤ) * c b ≠ 0 := mul_ne_zero (by decide) (Finsupp.mem_support_iff.mp hb)
  obtain ⟨z, hz⟩ := exists_ne (0 : UnitAddCircle)
  let u := DivisibleBy.div z ((2 : ℤ) * c b)
  let t (j : Index) := if j = label i b then u else 0
  refine ⟨i, t, hi, ?_, fun j hj ↦ ?_⟩
  · rw [twice_apply, Finset.sum_eq_single_of_mem b hb]
    · rw [show t (label i b) = u from ite_eq_left rfl, show _ • u = z from
        DivisibleBy.div_cancel _ hn]
      exact fun h ↦ hz (congrArg Prod.fst h)
    intro y hy hne
    simp only [t, ite_eq_right (he y hy hne), smul_zero]
    rfl
  rw [twice_apply]
  apply Finset.sum_eq_zero
  intro y _
  have h : label j y ≠ label i b := fun h' ↦ hj (congrArg Prod.fst h')
  simp only [t, ite_eq_right h, smul_zero]
  rfl

open TopologyByExample.OpenProblems.Solutions.MooreLSpace

/-- A single parameter with dense multiples. -/
theorem dense_parameters : ∃ t : Table, DenseRange (fun n : ℕ ↦ n • t) := by
  have hI : #Index ≤ 𝔠 := by
    rw [mk_prod, lift_id, lift_id, mk_finset_of_infinite, mk_prod, lift_id, lift_id, mk_real]
    exact mul_le_of_le aleph0_le_continuum le_rfl
      (mul_le_of_le aleph0_le_continuum le_rfl (mk_le_aleph0.trans aleph0_le_continuum))
  obtain ⟨θ, hθ⟩ := exists_linearIndependent_of_mk_le hI
  let t (i : Index) : UnitAddCircle := θ i
  refine ⟨t, dense_iff_inter_open.mpr fun U ho hu ↦ ?_⟩
  obtain ⟨x, hx⟩ := hu
  obtain ⟨s, v, hv, hs⟩ := isOpen_pi_iff.mp ho x hx
  let V : Set (↥s → UnitAddCircle) := univ.pi fun i ↦ v i
  have hV : IsOpen V := isOpen_set_pi finite_univ (fun i _ ↦ (hv i i.property).1)
  have hne : V.Nonempty := ⟨fun i ↦ x i, fun i _ ↦ (hv i i.property).2⟩
  obtain ⟨m, -, hm⟩ := exists_ge_mem_of_isOpen (kroneckerIndependent_finset hθ s) hV hne 0
  refine ⟨m • t, hs (fun i hi ↦ ?_), m, rfl⟩
  rw [Pi.smul_apply]
  change m • (θ i : UnitAddCircle) ∈ _
  rw [← AddCircle.coe_nsmul, nsmul_eq_mul]
  exact hm ⟨i, hi⟩ (mem_univ _)

end TopologyByExample.OpenProblems.Resolved.Essential
