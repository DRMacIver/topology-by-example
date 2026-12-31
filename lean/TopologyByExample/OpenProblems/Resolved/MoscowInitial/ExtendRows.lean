/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.MoscowInitial.InitialRows

/-!
# Extension from the subgroup of initial segments

At each vector the value of a given continuous real function is constant
on some initial-segment cylinder. Close a countable set of coordinates
under the initial segments needed by its finitely supported vectors. A
single coordinate of the product now suffices to read the function.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/


@[expose] public noncomputable section

open Set Filter Topology Function
open Cardinal hiding univ

namespace TopologyByExample.OpenProblems.Resolved.MoscowInitial

open TopologicalSpace

private theorem countable_rows (D : Set OmegaOne) (hd : D.Countable) :
    {v : V | (v.support : Set OmegaOne) ⊆ D}.Countable := by
  classical
  have : Countable D := hd.to_subtype
  have hi : InjOn (Finsupp.subtypeDomain (· ∈ D))
      {v : V | (v.support : Set OmegaOne) ⊆ D} := by
    intro v hv w hw he
    ext i
    by_cases h : i ∈ D
    · exact DFunLike.congr_fun he (⟨i,h⟩ : D)
    have hv' : v i = 0 := by_contra fun hn ↦ h (hv (Finsupp.mem_support_iff.mpr hn))
    have hw' : w i = 0 := by_contra fun hn ↦ h (hw (Finsupp.mem_support_iff.mpr hn))
    exact hv'.trans hw'.symm
  exact (mapsTo_univ _ _).countable_of_injOn hi countable_univ

private theorem uniform (f : C(H, ℝ)) : ∃ a : OmegaOne, ∀ v : V,
    f (row (v.filter (· ≤ a))) = f (row v) := by
  classical
  have hl (v : V) : ∃ a : OmegaOne, ∀ w : V, (∀ i ≤ a, w i = v i) → f (row w) = f (row v) :=
    bound (U := f ⁻¹' {f (row v)}) (isClosed_singleton.isGδ.preimage f.continuous)
      (mem_singleton _)
  choose b hb using hl
  obtain ⟨D, hd, hc⟩ := close_support Finsupp.support countable_rows
    (fun v ↦ Iic (b v)) fun _ ↦ OmegaOne.countable_Iic _
  obtain ⟨a, ha⟩ := OmegaOne.bddAbove_of_countable hd
  refine ⟨a, fun v ↦ ?_⟩
  let u := v.filter (· ∈ D)
  have hu : (u.support : Set OmegaOne) ⊆ D := by
    intro i hi
    by_contra he
    exact Finsupp.mem_support_iff.mp hi (Finsupp.filter_apply_neg _ _ he)
  have hv (i : OmegaOne) (hi : i ≤ b u) : v i = u i :=
    (Finsupp.filter_apply_pos _ _ (hc u hu hi)).symm
  refine (hb u _ (fun i hi ↦ ?_)).trans (hb u _ hv).symm
  rw [Finsupp.filter_apply, ite_eq_left (show i ≤ a from ha (hc u hu hi))]
  exact hv i hi

theorem embedded : IsCEmbedded (H : Set G) := by
  intro f
  obtain ⟨a, ha⟩ := uniform f
  let h : Factor → ℝ := fun x ↦ f (row (unwrap x))
  refine ⟨⟨fun x ↦ h (x a), (continuous_of_discreteTopology (f := h)).comp
    (continuous_apply a)⟩, ?_⟩
  intro x
  obtain ⟨v,rfl⟩ := row_surj x
  exact ha v

end TopologyByExample.OpenProblems.Resolved.MoscowInitial
