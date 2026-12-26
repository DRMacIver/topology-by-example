/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.SphRep

/-!
# One-parameter subgroups of a quotient of a compact group

Let `N` be the kernel of a finite-dimensional unitary representation of a compact first countable
group `G`. Every one-parameter subgroup of `G ⧸ N` is the image of one of `G`: it lifts step by step
along a decreasing sequence of kernels with trivial intersection, and `G` is the inverse limit of
the corresponding quotients.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Function Filter Topology
open TopologyByExample.OpenProblems.Solutions.TbeOp0322
open TopologyByExample.OpenProblems.Resolved.LieGroups
open scoped Matrix.Norms.L2Operator

namespace TopologyByExample.OpenProblems.Resolved.SevenSphere

variable {G : Type} [Group G] [TopologicalSpace G]

theorem continuous_quotient_map {C N : Subgroup G} [C.Normal] [N.Normal] (h : C ≤ N) :
    Continuous (QuotientGroup.map C N (MonoidHom.id G) h) :=
  QuotientGroup.continuous_mk.quotient_lift _

theorem isOpenMap_quotient_map [IsTopologicalGroup G] {C N : Subgroup G} [C.Normal] [N.Normal]
    (h : C ≤ N) : IsOpenMap (QuotientGroup.map C N (MonoidHom.id G) h) := fun O hO ↦ by
  have h1 := QuotientGroup.isOpenMap_coe (N := N) _ (hO.preimage QuotientGroup.continuous_mk)
  convert h1 using 1
  refine Subset.antisymm ?_ ?_
  · rintro _ ⟨a, ha, rfl⟩
    obtain ⟨p, rfl⟩ := QuotientGroup.mk_surjective a
    exact ⟨p, ha, rfl⟩
  · rintro _ ⟨p, hp, rfl⟩
    exact ⟨p, hp, rfl⟩

variable [IsTopologicalGroup G] [CompactSpace G] [T2Space G]

namespace UnitaryKernel

/-- The quotient by a unitary kernel satisfies the local estimates. -/
theorem exists_control {N : Subgroup G} [N.Normal] (h : UnitaryKernel N) :
    ∃ L : EscapeLength (G ⧸ N), Nonempty (Flat.Control L) := by
  have := h.isClosed
  obtain ⟨ι, _, _, σ, hσ, hi, -⟩ := h.exists_faithful
  exact SevenSphere.exists_control (nss_of_faithful hσ hi)

theorem exists_lift_step {C N : Subgroup G} [C.Normal] [N.Normal] (hC : UnitaryKernel C)
    (hN : UnitaryKernel N) (h : C ≤ N) (X : OneParam (G ⧸ N)) :
    ∃ Y : OneParam (G ⧸ C), ∀ t, QuotientGroup.map C N (MonoidHom.id G) h (Y t) = X t := by
  have := hC.isClosed
  have := hN.isClosed
  obtain ⟨L, ⟨D⟩⟩ := hC.exists_control
  obtain ⟨L', ⟨D'⟩⟩ := hN.exists_control
  obtain ⟨Y, hY⟩ := Lie.exists_lift (D := D) (D' := D') (continuous_quotient_map h)
    (isOpenMap_quotient_map h) X
  exact ⟨Y, fun t ↦ congrArg (fun Z : Lie D' ↦ Z t) hY⟩

/-- One-parameter subgroups of the quotient by a unitary kernel lift to the group. -/
theorem exists_lift [FirstCountableTopology G] {N : Subgroup G} [N.Normal] (hN : UnitaryKernel N)
    (X : OneParam (G ⧸ N)) : ∃ Y : OneParam G, ∀ t, ((Y t : G) : G ⧸ N) = X t := by
  obtain ⟨M, h0, hle, hM, htriv⟩ := hN.exists_tower
  subst h0
  have hn (k : ℕ) : (M k).Normal := (hM k).normal
  have hcl (k : ℕ) : IsClosed (M k : Set G) := (hM k).isClosed
  choose step hstep using fun k ↦ exists_lift_step (hM (k + 1)) (hM k) (hle k)
  let Z : ∀ k, OneParam (G ⧸ M k) := Nat.rec X step
  have hZ (k : ℕ) (t : ℝ) :
      QuotientGroup.map (M (k + 1)) (M k) (MonoidHom.id G) (hle k) (Z (k + 1) t) = Z k t :=
    hstep k (Z k) t
  have hex (t : ℝ) : ∃ g : G, ∀ k, (g : G ⧸ M k) = Z k t := by
    let S (k : ℕ) : Set G := {g | (g : G ⧸ M k) = Z k t}
    have hS (k : ℕ) : IsClosed (S k) := isClosed_eq QuotientGroup.continuous_mk continuous_const
    obtain ⟨g, hg⟩ := IsCompact.nonempty_iInter_of_sequence_nonempty_isCompact_isClosed S
      (fun k g hg ↦ by
        have h := hZ k t
        rw [← show (g : G ⧸ M (k + 1)) = Z (k + 1) t from hg] at h
        exact h)
      (fun k ↦ QuotientGroup.mk_surjective (Z k t)) (hS 0).isCompact hS
    exact ⟨g, fun k ↦ mem_iInter.1 hg k⟩
  choose Y hY using hex
  let j (g : G) (k : ℕ) : G ⧸ M k := g
  have hj : Continuous j := continuous_pi fun k ↦ QuotientGroup.continuous_mk
  have hji : Injective j := fun a b h ↦ by
    have h1 := htriv (a⁻¹ * b) fun k ↦ QuotientGroup.eq.1 (congrFun h k)
    exact inv_mul_eq_one.1 h1
  have hje : IsEmbedding j := (hj.isClosedEmbedding hji).isEmbedding
  refine ⟨⟨Y, hje.continuous_iff.2 (continuous_pi fun k ↦ ?_), fun s t ↦ hji ?_⟩, fun t ↦ hY t 0⟩
  · convert (Z k).continuous using 1
    exact funext fun t ↦ hY t k
  · funext k
    change ((Y (s + t) : G) : G ⧸ M k) = ((Y s : G) : G ⧸ M k) * ((Y t : G) : G ⧸ M k)
    rw [hY, hY, hY]
    exact (Z k).map_add s t

end UnitaryKernel

end TopologyByExample.OpenProblems.Resolved.SevenSphere
