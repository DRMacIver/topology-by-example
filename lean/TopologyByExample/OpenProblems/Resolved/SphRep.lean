/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.LieLift
public import Mathlib.Analysis.CStarAlgebra.Matrix
public import Mathlib.LinearAlgebra.UnitaryGroup
import TopologyByExample.OpenProblems.Resolved.MultiCatLayer069
import TopologyByExample.Theorems.CompactCharacterGroups
import Mathlib.Topology.Algebra.Group.Quotient

/-!
# Quotients of a compact group by kernels of unitary representations

The kernels of finite-dimensional unitary representations of a compact group are closed under
finite intersections, and by the Peter-Weyl theorem every neighbourhood of the identity contains
one. The quotient by such a kernel has a faithful unitary representation, hence no small subgroups,
and the local estimates of Gleason hold in it. In a first countable group there is a decreasing
sequence of such kernels with trivial intersection.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Function Filter Topology Matrix
open TopologyByExample.OpenProblems.Solutions.TbeOp0322
open TopologyByExample.OpenProblems.RecentProgress3Part1 (IsNssGroup)
open scoped Matrix.Norms.L2Operator

namespace TopologyByExample.OpenProblems.Resolved.SevenSphere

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

/-- A decreasing sequence of unitary kernels with trivial intersection. -/
theorem exists_tower [IsTopologicalGroup G] [CompactSpace G] [T2Space G]
    [FirstCountableTopology G] (h : UnitaryKernel N) :
    ∃ M : ℕ → Subgroup G, M 0 = N ∧ (∀ k, M (k + 1) ≤ M k) ∧ (∀ k, UnitaryKernel (M k)) ∧
      ∀ g, (∀ k, g ∈ M k) → g = 1 := by
  obtain ⟨U, hU, -⟩ := (𝓝 (1 : G)).exists_antitone_basis
  choose H hH hHU using fun k ↦ exists_mem_nhds (hU.mem_of_mem (i := k) trivial)
  let M : ℕ → Subgroup G := Nat.rec N fun k K ↦ K ⊓ H k
  refine ⟨M, rfl, fun k ↦ inf_le_left, fun k ↦ ?_, fun g hg ↦ ?_⟩
  · induction k with
    | zero => exact h
    | succ k ih => exact ih.inf (hH k)
  · by_contra hg1
    obtain ⟨n, -, hn⟩ := hU.mem_iff.mp (compl_singleton_mem_nhds (Ne.symm hg1))
    exact hn (hHU n (hg (n + 1)).2) rfl

end UnitaryKernel

/-- A group with an injective continuous homomorphism to a normed algebra has no small
subgroups. -/
theorem nss_of_faithful {A : Type} [NormedRing A] [NormedAlgebra ℝ A] {σ : G →* A}
    (hσ : Continuous σ) (hi : Injective σ) : IsNssGroup G := by
  refine ⟨{g | ‖σ g - 1‖ < 1 / 2}, isOpen_lt (hσ.sub continuous_const).norm continuous_const,
    ?_, fun H hH ↦ ?_⟩
  · rw [mem_ofPred_eq, map_one, sub_self, norm_zero]
    norm_num
  · refine Subset.antisymm (fun g hg ↦ hi ?_) (singleton_subset_iff.2 H.one_mem)
    rw [map_one]
    exact trivial_of_small_image (σ.comp H.subtype) (fun x ↦ hH x.property) ⟨g, hg⟩

/-- The local estimates in a locally compact group without small subgroups. -/
theorem exists_control [IsTopologicalGroup G] [T2Space G] [LocallyCompactSpace G]
    (h : IsNssGroup G) : ∃ L : EscapeLength G, Nonempty (Flat.Control L) := by
  obtain ⟨L⟩ := exists_length weighted h
  exact ⟨L, Flat.control L (commBound_of_tests L (hasTests L))⟩

end TopologyByExample.OpenProblems.Resolved.SevenSphere
