/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Analysis.CStarAlgebra.Matrix
public import Mathlib.LinearAlgebra.UnitaryGroup
import TopologyByExample.Theorems.CompactCharacterGroups
import Mathlib.Topology.Algebra.Group.Quotient

/-!
# Unitary kernels of compact groups

The kernels of finite-dimensional unitary representations are closed under
finite intersections. Peter–Weyl gives such a kernel in every neighbourhood
of the identity in a compact Hausdorff group.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster. Codex (OpenAI's AI model) extracted it from the work on the seven-sphere
under the direction of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology Matrix
open scoped Matrix.Norms.L2Operator

namespace TopologyByExample.CompactGroup

variable {G : Type} [Group G] [TopologicalSpace G]

/-- A kernel of a continuous unitary representation of finite dimension. -/
def UnitaryKernel (N : Subgroup G) : Prop :=
  ∃ (ι : Type) (_ : Fintype ι) (_ : DecidableEq ι) (ρ : G →* unitaryGroup ι ℂ),
    Continuous ρ ∧ ρ.ker = N

namespace UnitaryKernel

variable {N N' : Subgroup G}

theorem top : UnitaryKernel (⊤ : Subgroup G) :=
  ⟨Empty, inferInstance, inferInstance, 1, continuous_const, MonoidHom.ker_one⟩

theorem normal (h : UnitaryKernel N) : N.Normal := by
  obtain ⟨_, _, _, ρ, -, rfl⟩ := h
  infer_instance

theorem isClosed (h : UnitaryKernel N) : IsClosed (N : Set G) := by
  obtain ⟨_, _, _, ρ, hc, rfl⟩ := h
  exact isClosed_eq hc continuous_const

theorem inf (h : UnitaryKernel N) (h' : UnitaryKernel N') : UnitaryKernel (N ⊓ N') := by
  obtain ⟨ι, _, _, ρ, hρ, rfl⟩ := h
  obtain ⟨κ, _, _, τ, hτ, rfl⟩ := h'
  have hu (g : G) : fromBlocks (ρ g).val 0 0 (τ g).val ∈ unitaryGroup (ι ⊕ κ) ℂ := by
    rw [mem_unitaryGroup_iff, star_eq_conjTranspose, fromBlocks_conjTranspose,
      fromBlocks_multiply, ← star_eq_conjTranspose, ← star_eq_conjTranspose,
      mem_unitaryGroup_iff.1 (ρ g).property, mem_unitaryGroup_iff.1 (τ g).property]
    simp
  let σ : G →* unitaryGroup (ι ⊕ κ) ℂ :=
    { toFun := fun g ↦ ⟨fromBlocks (ρ g).val 0 0 (τ g).val, hu g⟩
      map_one' := Subtype.ext (by simp)
      map_mul' := fun a b ↦ Subtype.ext (by simp [fromBlocks_multiply]) }
  refine ⟨ι ⊕ κ, inferInstance, inferInstance, σ, ?_, ?_⟩
  · exact Continuous.subtype_mk (hρ.subtypeVal.matrix_fromBlocks continuous_const
      continuous_const hτ.subtypeVal) _
  · ext g
    rw [Subgroup.mem_inf, MonoidHom.mem_ker, MonoidHom.mem_ker, MonoidHom.mem_ker]
    constructor
    · intro h
      have h1 : fromBlocks (ρ g).val 0 0 (τ g).val = fromBlocks 1 0 0 1 :=
        (congrArg Subtype.val h).trans fromBlocks_one.symm
      obtain ⟨h2, -, -, h3⟩ := fromBlocks_inj.1 h1
      exact ⟨Subtype.ext h2, Subtype.ext h3⟩
    · rintro ⟨h1, h2⟩
      refine Subtype.ext ?_
      change fromBlocks (ρ g).val 0 0 (τ g).val = 1
      rw [h1, h2]
      exact fromBlocks_one

/-- The quotient by a unitary kernel has a faithful unitary representation. -/
theorem exists_faithful (h : UnitaryKernel N) [N.Normal] :
    ∃ (ι : Type) (_ : Fintype ι) (_ : DecidableEq ι) (σ : G ⧸ N →* Matrix ι ι ℂ),
      Continuous σ ∧ Injective σ ∧ ∀ x, star (σ x) = σ x⁻¹ := by
  obtain ⟨ι, _, _, ρ, hρ, rfl⟩ := h
  refine ⟨ι, inferInstance, inferInstance,
    (unitaryGroup ι ℂ).subtype.comp (QuotientGroup.kerLift ρ), ?_, ?_, fun x ↦ ?_⟩
  · exact continuous_subtypeVal.comp (hρ.quotient_lift _)
  · exact Subtype.val_injective.comp (QuotientGroup.kerLift_injective ρ)
  · rw [MonoidHom.comp_apply, MonoidHom.comp_apply, map_inv]
    rfl

theorem exists_mem_nhds [IsTopologicalGroup G] [CompactSpace G] [T2Space G] {U : Set G}
    (hU : U ∈ 𝓝 (1 : G)) : ∃ N : Subgroup G, UnitaryKernel N ∧ (N : Set G) ⊆ U := by
  classical
  obtain ⟨V, hVU, ho, h1⟩ := mem_nhds_iff.mp hU
  let S := {H : Subgroup G // UnitaryKernel H}
  let W (H : S) : Set G := (H.val : Set G)ᶜ
  have hcover : Vᶜ ⊆ ⋃ H, W H := by
    intro x hx
    obtain ⟨n, ρ, hc, he⟩ := CompactGroup.exists_unitary_detector x fun h ↦ hx (h.symm ▸ h1)
    exact mem_iUnion.mpr ⟨⟨ρ.ker, Fin n, inferInstance, inferInstance, ρ, hc, rfl⟩, he⟩
  obtain ⟨s, hs⟩ := ho.isClosed_compl.isCompact.elim_finite_subcover W
    (fun H ↦ H.property.isClosed.isOpen_compl) hcover
  refine ⟨s.inf Subtype.val, ?_, Subset.trans ?_ hVU⟩
  · clear hs
    induction s using Finset.induction_on with
    | empty =>
      rw [Finset.inf_empty]
      exact .top
    | @insert H s _ ih =>
      rw [Finset.inf_insert]
      exact H.property.inf ih
  intro x hx
  by_contra hn
  obtain ⟨H, hH, hout⟩ := mem_iUnion₂.mp (hs hn)
  exact hout ((Finset.inf_le (f := Subtype.val) hH : s.inf Subtype.val ≤ H.val) hx)

end UnitaryKernel

end TopologyByExample.CompactGroup
