/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0316.Arc.Determinant
public import Mathlib.Topology.Algebra.ContinuousMonoidHom
public import Mathlib.Analysis.SpecialFunctions.Complex.Circle

/-!
# Passing from an eigenvalue to a character on a compact abelian subgroup

The closure of the powers of the chosen element acts on its eigenspace by commuting
operators. A common eigenvector gives a circle character with the prescribed value.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0316.Arc

open Set Topology Module Module.End

open TopologyByExample.OpenProblems.Solutions.CompactAbelian

variable {G V : Type*} [Group G] [TopologicalSpace G] [IsTopologicalGroup G] [T2Space G]
  [NormedAddCommGroup V] [InnerProductSpace ℂ V] [FiniteDimensional ℂ V]

/-- A continuous family of isometries respecting multiplication and moving an eigenline
nontrivially gives an infinite-order character on the closure of a cyclic subgroup. -/
public theorem exists_cyclic_character [ConnectedSpace G] (L : G → Module.End ℂ V)
    (hL : ∀ v, Continuous fun x => L x v) (he : ∀ v, L 1 v = v)
    (hm : ∀ x y v, L (x * y) v = L x (L y v))
    (hn : ∀ x v, ‖L x v‖ = ‖v‖)
    {g : G} {c : ℂ} (hc : c ≠ 1) (hg : (L g).HasEigenvalue c) :
    ∃ x : G, ∃ χ : ContinuousMonoidHom (Subgroup.zpowers x).topologicalClosure Circle,
      ∀ n : ℕ, n ≠ 0 → ∃ a, χ a ^ n ≠ 1 := by
  obtain ⟨x, z, hz, hz'⟩ := exists_nontorsion_eigenvalue L hL he hc hg
  let H := (Subgroup.zpowers x).topologicalClosure
  let a₀ : H := ⟨x, (Subgroup.zpowers x).le_topologicalClosure (Subgroup.mem_zpowers x)⟩
  let M (a : H) := L a.val
  have hcomm (a b : H) (v : V) : M a (M b v) = M b (M a v) := by
    change L a.val (L b.val v) = L b.val (L a.val v)
    rw [← hm, ← hm, ← Subgroup.coe_mul, ← Subgroup.coe_mul, mul_comm' a b]
  let W := eigenspace (M a₀) z
  have hinv (a : H) (w : V) (hw : w ∈ W) : M a w ∈ W := by
    rw [mem_eigenspace_iff] at hw ⊢
    rw [hcomm, hw, map_smul]
  obtain ⟨v, hv, hv0, f, hf⟩ := exists_common_eigenvector_of_commute M hcomm W hz hinv
  have hvz : f a₀ = z :=
    smul_left_injective ℂ hv0 ((hf a₀).symm.trans (mem_eigenspace_iff.mp hv))
  have hnorm (a : H) : ‖f a‖ = 1 := by
    have h : ‖M a v‖ = ‖v‖ := hn a.val v
    rw [hf, norm_smul] at h
    exact mul_right_cancel₀ (norm_ne_zero_iff.mpr hv0) (h.trans (one_mul _).symm)
  have hcont : Continuous f := by
    have hformula : f = fun a => inner ℂ v (M a v) / inner ℂ v v := by
      funext a
      rw [hf, inner_smul_right, mul_div_cancel_right₀ _ (inner_self_ne_zero.mpr hv0)]
    rw [hformula]
    exact (continuous_const.inner ((hL v).comp continuous_subtypeVal)).div_const _
  have hone : f 1 = 1 := by
    apply smul_left_injective ℂ hv0
    exact (hf 1).symm.trans ((he v).trans (one_smul ℂ v).symm)
  have hmul (a b : H) : f (a * b) = f a * f b := by
    apply smul_left_injective ℂ hv0
    have hab : M (a * b) v = M a (M b v) := hm a.val b.val v
    change f (a * b) • v = (f a * f b) • v
    rw [← hf, hab, hf, map_smul, hf, smul_smul, mul_comm]
  let χ : ContinuousMonoidHom H Circle :=
    { toFun := fun a => ⟨f a, mem_sphere_zero_iff_norm.mpr (hnorm a)⟩
      map_one' := Circle.ext hone
      map_mul' := fun a b => Circle.ext (hmul a b)
      continuous_toFun := hcont.subtype_mk _ }
  refine ⟨x, χ, fun n hn => ⟨a₀, ?_⟩⟩
  intro h
  apply hz' n hn
  rw [← hvz, show f a₀ = (χ a₀ : ℂ) from rfl, ← Circle.coe_pow, h, Circle.coe_one]

end TopologyByExample.OpenProblems.Solutions.TbeOp0316.Arc
