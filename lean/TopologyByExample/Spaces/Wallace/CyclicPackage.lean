/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.Wallace.FullTopologyMain
import Mathlib.Analysis.Real.Cardinality
import Mathlib.Topology.Instances.AddCircle.Real

/-!
# Separating characters independent at a basis vector

The Fraga–Rodrigues construction codes the injective sequences of the free Abelian group of rank
continuum. A character is *compatible* if it takes the prescribed ultrafilter limit at each code.
The compatible characters form a group, they separate points, and they take every value at the
least basis vector, whose index is not used by any code. No proper subgroup of the circle that has
fewer than continuum many generators up to torsion exhausts these values. So a transfinite
recursion chooses a compatible separating character for each nonzero vector in such a way that the
values at the least basis vector are linearly independent over the integers.

## Main results

* `TopologyByExample.Wallace.exists_cyclicPackage`
* `TopologyByExample.Wallace.continuumCyclicPackage`
* `TopologyByExample.Wallace.continuumCyclicPackage_independent`

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology Cardinal

namespace TopologyByExample.Wallace

noncomputable section

open TriangularPreprocess

/-- A character takes the limit prescribed by a separation package at each code. -/
private def Compatible {I : Type*} (C : SeparationPackage I) (φ : (I →₀ ℤ) →+ UnitAddCircle) :
    Prop :=
  ∀ c : C.Code, Tendsto (fun n ↦ φ ((C.codeEquiv c).val (C.subsequence c n))) (C.ultrafilter c)
    (𝓝 (φ (Finsupp.single (C.codeIndex c) 1)))

private theorem Compatible.add {I : Type*} {C : SeparationPackage I}
    {φ ψ : (I →₀ ℤ) →+ UnitAddCircle} (hφ : Compatible C φ) (hψ : Compatible C ψ) :
    Compatible C (φ + ψ) := fun c ↦ (hφ c).add (hψ c)

/-- The elements of the circle with a nonzero multiple in a small subgroup do not exhaust it. -/
private theorem exists_free_of_small {A : Set UnitAddCircle} (hA : #A < 𝔠) :
    ∃ t : UnitAddCircle, ∀ k : ℤ, k ≠ 0 → k • t ∉ AddSubgroup.closure A := by
  by_contra! h
  let B := AddSubgroup.closure A
  have hB : #B < 𝔠 := by
    have hlt : #(List (A × Bool)) < 𝔠 := by
      refine (mk_list_le_max _).trans_lt (max_lt aleph0_lt_continuum ?_)
      rw [mk_prod, lift_id, lift_id]
      exact mul_lt_of_lt aleph0_le_continuum hA
        ((mk_le_aleph0 (α := Bool)).trans_lt aleph0_lt_continuum)
    refine lt_of_le_of_lt ?_ hlt
    have hle : #B ≤ #(FreeAddGroup A) := by
      have hr : (B : Set UnitAddCircle) = range (FreeAddGroup.lift ((↑) : A → UnitAddCircle)) := by
        rw [← AddMonoidHom.coe_range, FreeAddGroup.range_lift_eq_closure, Subtype.range_coe]
      change #(B : Set UnitAddCircle) ≤ _
      rw [hr]
      exact mk_range_le
    exact hle.trans (mk_le_of_surjective (f := FreeAddGroup.mk) Quot.mk_surjective)
  choose k hk hkB using h
  let f : B × ℤ × ℤ → UnitAddCircle := fun p ↦
    (((Quotient.out p.1.val + p.2.1 : ℝ) / p.2.2 : ℝ) : UnitAddCircle)
  have hf : Function.Surjective f := by
    intro t
    obtain ⟨x, rfl⟩ := QuotientAddGroup.mk_surjective t
    let b : B := ⟨_, hkB x⟩
    have he : ((Quotient.out b.val : ℝ) : UnitAddCircle) = ((k x * x : ℝ) : UnitAddCircle) := by
      rw [← zsmul_eq_mul, AddCircle.coe_zsmul]
      exact Quotient.out_eq b.val
    obtain ⟨n, hn⟩ := AddCircle.coe_eq_zero_iff (1 : ℝ) |>.mp
      (show ((k x * x - Quotient.out b.val : ℝ) : UnitAddCircle) = 0 by
        rw [AddCircle.coe_sub, he, sub_self])
    refine ⟨(b, n, k x), congrArg (fun y : ℝ ↦ (y : UnitAddCircle)) ?_⟩
    have hx : (k x : ℝ) ≠ 0 := Int.cast_ne_zero.mpr (hk x)
    rw [div_eq_iff hx]
    simp only [zsmul_eq_mul, mul_one] at hn
    linarith
  have hc : #UnitAddCircle = 𝔠 := by
    rw [(AddCircle.equivIco (1 : ℝ) 0).cardinal_eq]
    exact mk_Ico_real (by norm_num)
  have hle := mk_le_of_surjective hf
  rw [hc, mk_prod, mk_prod] at hle
  simp only [lift_id, mk_int, aleph0_mul_aleph0] at hle
  exact hle.not_gt (mul_lt_of_lt aleph0_le_continuum hB aleph0_lt_continuum)

/-- Extend a list of values by a compatible separating character with a value independent of
the earlier ones. -/
private theorem exists_step {I : Type} (C : SeparationPackage I) (i : I)
    (hi : ∀ t : UnitAddCircle, ∃ φ, Compatible C φ ∧ φ (Finsupp.single i 1) = t)
    {A : Set UnitAddCircle} (hA : #A < 𝔠) (x : {x : I →₀ ℤ // x ≠ 0}) :
    ∃ φ, Compatible C φ ∧ φ x ≠ 0 ∧
      ∀ k : ℤ, k ≠ 0 → k • φ (Finsupp.single i 1) ∉ AddSubgroup.closure A := by
  obtain ⟨t, ht⟩ := exists_free_of_small hA
  obtain ⟨ψ, hψ, rfl⟩ := hi t
  have hC : Compatible C (C.character x) := fun c ↦ C.character_limit c x
  by_cases hx : ψ x = 0
  · by_cases hk : ∃ k : ℤ, k ≠ 0 ∧ k • C.character x (Finsupp.single i 1) ∈ AddSubgroup.closure A
    · obtain ⟨k, hk, hkA⟩ := hk
      refine ⟨C.character x + ψ, hC.add hψ, ?_, fun m hm hmA ↦ ht (k * m) (mul_ne_zero hk hm) ?_⟩
      · rw [AddMonoidHom.add_apply, hx, add_zero]
        exact C.character_self_ne_zero x
      · have h := sub_mem (AddSubgroup.zsmul_mem _ hmA k) (AddSubgroup.zsmul_mem _ hkA m)
        rwa [AddMonoidHom.add_apply, zsmul_add, zsmul_add, smul_comm k m, add_sub_cancel_left,
          smul_smul] at h
    · push Not at hk
      exact ⟨_, hC, C.character_self_ne_zero x, hk⟩
  · exact ⟨ψ, hψ, hx, ht⟩

/-- If compatible characters take every value at one basis vector, then the separating characters
can be chosen with linearly independent values at this vector, keeping all the codes. -/
theorem exists_cyclicPackage (C : SeparationPackage ContinuumIndex) (i : ContinuumIndex)
    (hi : ∀ t : UnitAddCircle, ∃ φ : ContinuumFreeGroup →+ UnitAddCircle,
      (∀ c : C.Code, Tendsto (fun n ↦ φ ((C.codeEquiv c).val (C.subsequence c n)))
        (C.ultrafilter c) (𝓝 (φ (Finsupp.single (C.codeIndex c) 1)))) ∧
      φ (Finsupp.single i 1) = t) :
    ∃ C' : SeparationPackage ContinuumIndex,
      LinearIndependent ℤ fun x ↦ C'.character x (Finsupp.single i 1) := by
  classical
  have hcard : #ContinuumIndex = #{x : ContinuumFreeGroup // x ≠ 0} := by
    have hinf : Infinite ContinuumFreeGroup := by
      rw [infinite_iff, mk_continuumFreeGroup]
      exact aleph0_le_continuum
    rw [mk_continuumIndex, ← mk_continuumFreeGroup]
    exact (mk_compl_of_infinite {(0 : ContinuumFreeGroup)}
      ((mk_singleton _).trans_lt (one_lt_aleph0.trans_le (infinite_iff.mp hinf)))).symm
  obtain ⟨e⟩ := Cardinal.eq.mp hcard
  let v (φ : ContinuumFreeGroup →+ UnitAddCircle) := φ (Finsupp.single i 1)
  have hsmall (a : ContinuumIndex)
      (f : ∀ b, b < a → ContinuumFreeGroup →+ UnitAddCircle) :
      #(range fun b : Iio a ↦ v (f b b.property)) < 𝔠 := by
    refine mk_range_le.trans_lt ?_
    have h := mk_Iio_lt a (by simp)
    rwa [mk_continuumIndex] at h
  choose g hg using fun a f ↦ exists_step C i hi (hsmall a f) (e a)
  let F : ContinuumIndex → ContinuumFreeGroup →+ UnitAddCircle := WellFoundedLT.fix g
  have hF (a) : F a = g a fun b _ ↦ F b := WellFoundedLT.fix_eq g a
  have hF' (a) := hg a fun b _ ↦ F b
  simp only [← hF] at hF'
  refine ⟨{ C with
    character := fun x ↦ F (e.symm x)
    character_self_ne_zero := fun x ↦ by
      have h := (hF' (e.symm x)).2.1
      rwa [e.apply_symm_apply] at h
    character_limit := fun c x ↦ (hF' (e.symm x)).1 c }, ?_⟩
  suffices h : LinearIndependent ℤ fun a ↦ v (F a) from h.comp _ e.symm.injective
  rw [linearIndependent_iff']
  intro s c hs
  by_contra! hne
  obtain ⟨a, ha, hac⟩ := hne
  let s' := s.filter fun b ↦ c b ≠ 0
  have hs' : s'.Nonempty := ⟨a, Finset.mem_filter.mpr ⟨ha, hac⟩⟩
  have hm := s'.max'_mem hs'
  refine (hF' (s'.max' hs')).2.2 (c (s'.max' hs')) (Finset.mem_filter.mp hm).2 ?_
  have hsum : ∑ b ∈ s', c b • v (F b) = 0 := by
    rw [← hs, Finset.sum_filter_of_ne]
    intro b _ hb hz
    exact hb (by rw [hz, zero_smul])
  rw [← Finset.add_sum_erase _ _ hm] at hsum
  change c (s'.max' hs') • v (F (s'.max' hs')) ∈ _
  rw [eq_neg_of_add_eq_zero_left hsum]
  refine neg_mem (sum_mem fun b hb ↦ AddSubgroup.zsmul_mem _ (AddSubgroup.subset_closure ?_) _)
  have hb' := Finset.mem_erase.mp hb
  exact ⟨⟨b, lt_of_le_of_ne (s'.le_max' b hb'.2) hb'.1⟩, rfl⟩

/-- The least index of the free Abelian group. -/
def baseIndex : ContinuumIndex :=
  wellFounded_lt.min (univ : Set ContinuumIndex)
    (have := continuumIndex_infinite; univ_nonempty)

private theorem codeIndex_ne_base (a : ContinuumIndex) : codeIndex a ≠ baseIndex := fun h ↦
  wellFounded_lt.not_lt_min _ (mem_univ (supportBound a))
    (((freshIndex_spec supportBound a).1).trans_eq h)

private theorem exists_compatible_base (t : UnitAddCircle) :
    ∃ φ : ContinuumFreeGroup →+ UnitAddCircle, Compatible continuumFullSeparationPackage φ ∧
      φ (Finsupp.single baseIndex 1) = t := by
  let E := ConcreteData.transfiniteData ConcreteFusionRun.blockSize ConcreteFusionRun.blockSize_pos
    ConcreteFusionRun.independenceBound
  let D : Set ContinuumIndex := {baseIndex}
  let χ : (D →₀ ℤ) →+ UnitAddCircle := finsuppAddHomOfBasis fun _ ↦ t
  have hD (c : E.Code) : E.codeIndex c ∉ D := codeIndex_ne_base c
  refine ⟨TransfiniteExtension.globalCharacter E D χ,
    TransfiniteExtension.globalCharacter_admissible E D χ (fun c hc ↦ (hD c hc).elim)
      fun c hc ↦ (hD c hc).elim, ?_⟩
  rw [TransfiniteExtension.globalCharacter_single_one,
    TransfiniteExtension.globalBasisValue_of_mem E D χ (mem_singleton baseIndex)]
  simp [χ]

/-- A separation package on the free Abelian group of rank continuum whose characters take
linearly independent values at the least basis vector. -/
def continuumCyclicPackage : SeparationPackage ContinuumIndex :=
  (exists_cyclicPackage continuumFullSeparationPackage baseIndex exists_compatible_base).choose

/-- The characters of the package take linearly independent values at the least basis vector. -/
theorem continuumCyclicPackage_independent : LinearIndependent ℤ fun x ↦
    continuumCyclicPackage.character x (Finsupp.single baseIndex 1) :=
  (exists_cyclicPackage continuumFullSeparationPackage baseIndex exists_compatible_base).choose_spec

end

end TopologyByExample.Wallace
