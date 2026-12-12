/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Solutions.UnitaryTransversals.Geometry
public import TopologyByExample.OpenProblems.Solutions.UnitaryTransversals.Transitive
public import TopologyByExample.OpenProblems.Solutions.UnitaryTransversals.Neighborhoods
/-!
# Open stabilizers of complex lines

This file was written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Filter Function Topology TopologicalSpace
open TopologyByExample.OpenProblems.Solutions.IsometryGroups
namespace TopologyByExample.OpenProblems.Solutions.UnitaryTransversals
variable {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℂ H]
variable [t : TopologicalSpace (UnitarySOT H)] [IsTopologicalGroup (UnitarySOT H)]
  [T2Space (UnitarySOT H)]

/-- Some line reflection has an open centralizer in the proposed transversal topology. -/
theorem centralizer_open (b : ℕ → H) (hb : Orthonormal ℂ b) (W : Set (UnitarySOT H))
    (hW : W ∈ 𝓝 1) (F : Finset H) (r : ℝ) (hr : 0 < r)
    (hiso : ∀ g ∈ W, (∀ v ∈ F, dist (g v) v < r) → g = 1) :
    ∃ j : ℕ, IsOpen (Subgroup.centralizer {flip (b j)} : Set (UnitarySOT H)) := by
  classical
  obtain ⟨N,hN⟩ := finite_reflection_tests b hb F hr
  let s (i : Fin N) := flip (b i)
  have he (i : Fin N) : ∀ᶠ g : UnitarySOT H in 𝓝 1, s i * g * s i * g⁻¹ ∈ W := by
    have hc : Continuous (fun g : UnitarySOT H => s i * g * s i * g⁻¹) := by fun_prop
    have h := hc.tendsto 1
    simp only [mul_one, inv_one, show s i * s i = 1 from flip_sq _] at h
    exact h hW
  let C (i : Fin N) := Subgroup.centralizer {s i}
  have hn : (⋃ i, (C i : Set (UnitarySOT H))) ∈ 𝓝 1 := by
    filter_upwards [eventually_all.mpr he] with g hg
    obtain ⟨i,hg'⟩ := hN g
    have h := hiso _ (hg i) hg'
    have hi : s i * g * s i = g := by simpa only [one_mul] using (mul_inv_eq_iff_eq_mul.mp h)
    have hc := congrArg (· * s i) hi
    rw [mul_assoc (s i * g),show s i * s i = 1 from flip_sq _,mul_one] at hc
    exact mem_iUnion.mpr ⟨i,Subgroup.mem_centralizer_singleton_iff.mpr hc.symm⟩
  obtain ⟨i,hi⟩ := open_of_finite_cover C (fun i => Set.isClosed_centralizer _) hn
  exact ⟨i,hi⟩

omit t [IsTopologicalGroup (UnitarySOT H)]
  [T2Space (UnitarySOT H)] in
private theorem eig {g : UnitarySOT H} {u : H} (h : g ∈ Subgroup.centralizer {flip u}) :
    ∃ a : ℂ, a • u = g u := by
  have e := DFunLike.congr_fun (Subgroup.mem_centralizer_singleton_iff.mp h).eq u
  change g ((ℂ ∙ u)ᗮ.reflection u) = (ℂ ∙ u)ᗮ.reflection (g u) at e
  rw [Submodule.reflection_orthogonalComplement_singleton_eq_neg,
    Submodule.reflection_orthogonal_apply] at e
  change g.toLIE (-u) = -((ℂ ∙ u).reflection (g u)) at e
  rw [map_neg,neg_inj] at e
  exact Submodule.mem_span_singleton.mp ((Submodule.reflection_eq_self_iff _).mp e.symm)

omit [T2Space (UnitarySOT H)] in
/-- Every line is stabilized by all unitaries in a neighborhood of the identity. -/
theorem eventually_phase (hi : ¬ FiniteDimensional ℂ H) {u : H} (hu : ‖u‖ = 1)
    (ho : IsOpen (Subgroup.centralizer {flip u} : Set (UnitarySOT H))) (v : H) :
    ∀ᶠ g : UnitarySOT H in 𝓝 1, ∃ a : ℂ, ‖a‖ = 1 ∧ a • v = g v := by
  by_cases hv : v = 0
  · subst v
    exact .of_forall fun g => ⟨1,by simp,by rw [one_smul]; exact (g.toLIE.map_zero).symm⟩
  let w := (‖v‖⁻¹ : ℂ) • v
  have hw : ‖w‖ = 1 := norm_smul_inv_norm (𝕜 := ℂ) hv
  obtain ⟨q,hq⟩ := unitary_transitive hi hu hw
  have hc : Continuous (fun g : UnitarySOT H => q⁻¹*g*q) := by fun_prop
  have ht := hc.tendsto 1
  simp only [mul_one,inv_mul_cancel] at ht
  filter_upwards [ht (ho.mem_nhds (Subgroup.one_mem _))] with g hg
  obtain ⟨a,ha⟩ := eig hg
  have e := congrArg (fun y => q y) ha
  change q.toLIE (a • u) = q (q⁻¹ (g (q u))) at e
  rw [map_smul,UnitarySOT.apply_inv_self] at e
  change a • q u = g (q u) at e
  rw [hq] at e
  have hn := congrArg norm e
  rw [norm_smul,UnitarySOT.norm_apply,hw,mul_one] at hn
  refine ⟨a,hn,?_⟩
  have hwv : (‖v‖ : ℂ) • w = v := by
    rw [show w = _ by rfl,smul_smul]
    simp [hv]
  rw [← hwv, smul_comm a, e]
  exact (g.toLIE.map_smul _ _).symm

end TopologyByExample.OpenProblems.Solutions.UnitaryTransversals
