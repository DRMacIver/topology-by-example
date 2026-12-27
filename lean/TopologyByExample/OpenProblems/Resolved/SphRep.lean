/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.LieLift
public import TopologyByExample.Theorems.CompactUnitaryKernel
public import Mathlib.Analysis.CStarAlgebra.Matrix
public import Mathlib.LinearAlgebra.UnitaryGroup
import TopologyByExample.OpenProblems.Resolved.MultiCatLayer069
import Mathlib.Topology.Algebra.Group.Quotient

/-!
# Quotients of a compact group by kernels of unitary representations

The kernels of finite-dimensional unitary representations of a compact group are closed under
finite intersections, and by the Peter-Weyl theorem every neighbourhood of the identity contains
one. The quotient by such a kernel has a faithful unitary representation, hence no small subgroups,
and the local estimates of Gleason hold in it. In a first countable group there is a decreasing
sequence of such kernels with trivial intersection.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster. Codex (OpenAI's AI model) extracted the unitary kernel results for reuse
under the direction of David R. MacIver.
-/

public section

open Set Function Filter Topology Matrix
open TopologyByExample.OpenProblems.Solutions.TbeOp0322
open TopologyByExample.OpenProblems.RecentProgress3Part1 (IsNssGroup)
open scoped Matrix.Norms.L2Operator

namespace TopologyByExample.OpenProblems.Resolved.SevenSphere

variable {G : Type} [Group G] [TopologicalSpace G]

/-- Unitary kernels used in the seven-sphere argument. -/
abbrev UnitaryKernel (N : Subgroup G) := CompactGroup.UnitaryKernel N

namespace UnitaryKernel

variable {N N' : Subgroup G}

theorem top : UnitaryKernel (⊤ : Subgroup G) :=
  CompactGroup.UnitaryKernel.top

theorem normal (h : UnitaryKernel N) : N.Normal :=
  CompactGroup.UnitaryKernel.normal h

theorem isClosed (h : UnitaryKernel N) : IsClosed (N : Set G) :=
  CompactGroup.UnitaryKernel.isClosed h

theorem inf (h : UnitaryKernel N) (h' : UnitaryKernel N') : UnitaryKernel (N ⊓ N') :=
  CompactGroup.UnitaryKernel.inf h h'

/-- The quotient by a unitary kernel has a faithful unitary representation. -/
theorem exists_faithful (h : UnitaryKernel N) [N.Normal] :
    ∃ (ι : Type) (_ : Fintype ι) (_ : DecidableEq ι) (σ : G ⧸ N →* Matrix ι ι ℂ),
      Continuous σ ∧ Injective σ ∧ ∀ x, star (σ x) = σ x⁻¹ :=
  CompactGroup.UnitaryKernel.exists_faithful h

theorem exists_mem_nhds [IsTopologicalGroup G] [CompactSpace G] [T2Space G] {U : Set G}
    (hU : U ∈ 𝓝 (1 : G)) : ∃ N : Subgroup G, UnitaryKernel N ∧ (N : Set G) ⊆ U :=
  CompactGroup.UnitaryKernel.exists_mem_nhds hU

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
