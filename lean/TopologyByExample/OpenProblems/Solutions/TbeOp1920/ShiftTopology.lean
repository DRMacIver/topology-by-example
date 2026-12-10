/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.Algebra.BigOperators.Finsupp.Basic
public import Mathlib.Topology.UrysohnsLemma

/-!
# The free abelian group with the final topology of translated generators

For a compact Hausdorff space, its generators embed in the group; the topology is Hausdorff
because integration against continuous real functions separates finite integral combinations.

The proofs in this file were written by an AI model (OpenAI's Codex, GPT-6.2 Astra) and checked
by Claude agents and by Lean.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

public noncomputable section

open Set Function Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1920

/-- A generator of the free abelian group on a space. -/
@[expose] def atom {K : Type} (t : K) : K →₀ ℤ := Finsupp.single t 1

/-- A translate of the generating copy of the space. -/
@[expose] def shift {K : Type} (a : K →₀ ℤ) (t : K) : K →₀ ℤ := a + atom t

/-- The final topology of all translates of the generators. -/
@[expose, instance_reducible] def shiftTopology (K : Type) [TopologicalSpace K] :
    TopologicalSpace (K →₀ ℤ) where
  IsOpen U := ∀ a, IsOpen (shift a ⁻¹' U)
  isOpen_univ := fun _ => isOpen_univ
  isOpen_inter := fun U V hU hV a => (hU a).inter (hV a)
  isOpen_sUnion := by
    intro F hF a
    rw [preimage_sUnion]
    exact isOpen_biUnion fun U hU => hF U hU a

variable {K : Type} [TopologicalSpace K]

/-- Every generating map is continuous. -/
theorem continuous_shift (a : K →₀ ℤ) :
    @Continuous K (K →₀ ℤ) _ (shiftTopology K) (shift a) := by
  let _ := shiftTopology K
  exact ⟨fun _ h => h a⟩

/-- A map on the free group is continuous if it is continuous on every translate of the
basis. -/
theorem continuous_of_shifts {Z : Type} [TopologicalSpace Z] (g : (K →₀ ℤ) → Z)
    (h : ∀ a, Continuous (g ∘ shift a)) : @Continuous _ _ (shiftTopology K) _ g := by
  let _ := shiftTopology K
  exact ⟨fun V hV a => (h a).isOpen_preimage V hV⟩

/-- Every translation acts continuously on the free abelian group. -/
theorem continuous_shift_add (a : K →₀ ℤ) :
    @Continuous _ _ (shiftTopology K) (shiftTopology K) (fun b => a + b) := by
  let _ : TopologicalSpace (K →₀ ℤ) := shiftTopology K
  apply continuous_of_shifts
  intro b
  have h := continuous_shift (a + b)
  change Continuous (fun t => (a + b) + atom t) at h
  simpa only [comp_def, shift, add_assoc] using h

/-- The map from the base space into the generators is continuous. -/
theorem continuous_atom : @Continuous K (K →₀ ℤ) _ (shiftTopology K) atom := by
  let _ := shiftTopology K
  have h := continuous_shift (0 : K →₀ ℤ)
  change Continuous (fun t => 0 + atom t) at h
  simpa only [zero_add] using h

omit [TopologicalSpace K] in
/-- Distinct generators are different as integer-valued functions. -/
theorem injective_atom : Injective (atom (K := K)) := by
  classical
  intro x y he
  by_contra h
  have := congrArg (fun z : K →₀ ℤ => z x) he
  simp [atom, Ne.symm h] at this

private def weight (f : C(K, ℝ)) : (K →₀ ℤ) →+ ℝ := Finsupp.liftAddHom
  (fun x => ⟨⟨fun n : ℤ => (n : ℝ) * f x, by simp⟩, fun a b => by simp [add_mul]⟩)

private theorem weight_atom (f : C(K, ℝ)) (x : K) : weight f (atom x) = f x := by
  classical
  simp [weight, atom]

private theorem continuous_weight (f : C(K, ℝ)) :
    @Continuous _ _ (shiftTopology K) _ (weight f) := by
  apply continuous_of_shifts
  intro a
  simp only [comp_def, shift, map_add, weight_atom]
  exact continuous_const.add f.continuous

/-- The final topology is Hausdorff when the base is normal and T1. -/
theorem t2_shiftTopology [NormalSpace K] [T1Space K] : @T2Space _ (shiftTopology K) := by
  classical
  let _ : TopologicalSpace (K →₀ ℤ) := shiftTopology K
  constructor
  intro a b hab
  let w := a - b
  have hw : w ≠ 0 := sub_ne_zero.mpr hab
  obtain ⟨x, hx⟩ := Finsupp.support_nonempty_iff.mpr hw
  let E : Finset K := w.support.erase x
  obtain ⟨f, hE, h1, -⟩ := exists_continuous_zero_one_of_isClosed E.finite_toSet.isClosed
    (isClosed_singleton (x := x)) (disjoint_singleton_right.mpr (Finset.notMem_erase x _))
  have nz : weight f w ≠ 0 := by
    have eq : weight f w = (w x : ℝ) := by
      change (∑ z ∈ w.support, (w z : ℝ) * f z) = _
      rw [Finset.sum_eq_single x]
      · simp [show f x = 1 from h1 rfl]
      · intro z hz hzx
        simp [show f z = 0 from hE (Finset.mem_erase.mpr ⟨hzx, hz⟩)]
      · exact fun h => (h hx).elim
    rw [eq]
    exact_mod_cast Finsupp.mem_support_iff.mp hx
  apply separated_by_continuous (continuous_weight f)
  exact fun he => nz (by simp [w, map_sub, he])

end TopologyByExample.OpenProblems.Solutions.TbeOp1920
