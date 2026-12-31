/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.MixedGroups.Stage
import Mathlib.Topology.Baire.LocallyCompactRegular

/-!
# Bohr convergence is trivial

On a compact character group, pointwise convergence of a sequence of
evaluations to zero implies uniform convergence. Baire gives the estimate
on one open set and compactness reduces the rest to finitely many translates.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function Cardinal Topology

namespace TopologyByExample.OpenProblems.Resolved.Fibres

open TopologicalSpace

variable {G : Type} [AddCommGroup G]

theorem bohr {x : ℕ → G}
    (hx : ∀ φ : G →+ UnitAddCircle, Tendsto (φ ∘ x) atTop (𝓝 0)) :
    ∀ᶠ n in atTop, x n = 0 := by
  let D := G →+ UnitAddCircle
  let e : D →+ (G → UnitAddCircle) := {
    toFun := fun φ ↦ φ
    map_zero' := rfl
    map_add' := fun _ _ ↦ rfl }
  let t := induced e inferInstance
  have he : IsClosedEmbedding e :=
    ⟨⟨⟨rfl⟩, DFunLike.coe_injective⟩, AddMonoidHom.isClosed_range_coe _ _⟩
  have : IsTopologicalAddGroup D := isTopologicalAddGroup_induced e
  have := he.isEmbedding.t2Space
  have := he.compactSpace
  let ε := (1 : ℝ) / 128
  let F (n : ℕ) := ⋂ k ≥ n, {φ : D | ‖φ (x k)‖ ≤ ε}
  have hc (n) : IsClosed (F n) := isClosed_iInter fun k ↦ isClosed_iInter fun _ ↦
    isClosed_le ((continuous_apply _).comp he.continuous).norm continuous_const
  have hs (φ : D) : ∀ᶠ k in atTop, ‖φ (x k)‖ ≤ ε := by
    have h : Tendsto (fun k ↦ ‖φ (x k)‖) atTop (𝓝 0) := by simpa using (hx φ).norm
    exact h.eventually (ge_mem_nhds (by norm_num [ε]))
  have hcov : ⋃ n, F n = Set.univ := by
    refine eq_univ_of_forall fun φ ↦ ?_
    obtain ⟨n, hn⟩ := eventually_atTop.1 (hs φ)
    exact mem_iUnion.mpr ⟨n, mem_iInter.mpr fun k ↦ mem_iInter.mpr (hn k)⟩
  obtain ⟨n, φ, hφ⟩ := nonempty_interior_of_iUnion_of_closed hc hcov
  let U (ψ : D) := (fun χ ↦ χ - ψ + φ) ⁻¹' interior (F n)
  have ho (ψ : D) : IsOpen (U ψ) :=
    isOpen_interior.preimage ((continuous_id.sub continuous_const).add continuous_const)
  have hU : Set.univ ⊆ ⋃ ψ, U ψ := by
    intro ψ _
    exact mem_iUnion.mpr ⟨ψ, by simpa [U] using hφ⟩
  obtain ⟨s, hS⟩ := isCompact_univ.elim_finite_subcover U ho hU
  have hfin : ∀ᶠ k in atTop, ∀ ψ ∈ s, ‖ψ (x k)‖ ≤ ε :=
    (Filter.eventually_all_finite s.finite_toSet).mpr fun ψ _ ↦ hs ψ
  filter_upwards [eventually_ge_atTop n, hfin, hs φ] with k hk hψ hφ'
  by_contra hn
  obtain ⟨χ, hχ⟩ := MixedGroups.initial_character hn
  obtain ⟨ψ, hψ', hh⟩ := mem_iUnion₂.mp (hS (mem_univ χ))
  have hh' : χ - ψ + φ ∈ F n := interior_subset hh
  have h0 : ‖χ (x k) - ψ (x k) + φ (x k)‖ ≤ ε :=
    mem_iInter.mp (mem_iInter.mp hh' k) hk
  have heq : χ (x k) = χ (x k) - ψ (x k) + φ (x k) - φ (x k) + ψ (x k) := by abel
  have hl : ‖χ (x k)‖ ≤ ε + ε + ε := by
    rw [heq]
    exact (norm_add_le _ _).trans (add_le_add
      ((norm_sub_le _ _).trans (add_le_add h0 hφ')) (hψ _ hψ'))
  exact hχ.not_ge (hl.trans (by norm_num [ε]))

end TopologyByExample.OpenProblems.Resolved.Fibres
