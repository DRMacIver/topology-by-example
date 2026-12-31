/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.LindelofPGroups.Open
public import Mathlib.Topology.Algebra.FilterBasis

/-!
# Refining a P-group by opening a subgroup

Adjoin a subgroup and all its conjugates to the neighbourhoods of the
identity. If every finite intersection of these conjugates is uncountable,
it meets each old open subgroup nontrivially, since that subgroup has only
countably many cosets. Thus the finer group topology remains nondiscrete.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Cardinal Function

namespace TopologyByExample.OpenProblems.Resolved.LindelofPGroups

open Solutions.TbeOp2343 Topology

variable {G : Type} [Group G] [t : TopologicalSpace G]

/-- Intersect an old open subgroup and finitely many conjugates. -/
private def basic (H N : Subgroup G) (F : Set G) : Set G :=
  {x | x ∈ N ∧ ∀ g ∈ F, g * x * g⁻¹ ∈ H}

variable [IsTopologicalGroup G]

@[instance_reducible] private def basis (H : Subgroup G) : GroupFilterBasis G where
  sets := {U | ∃ N : Subgroup G, IsOpen (N : Set G) ∧ ∃ F : Set G, F.Finite ∧ U = basic H N F}
  nonempty := ⟨_, ⊤, isOpen_univ, ∅, finite_empty, rfl⟩
  inter_sets := by
    rintro _ _ ⟨N, hn, F, hf, rfl⟩ ⟨M, hm, E, he, rfl⟩
    refine ⟨_, ⟨N ⊓ M, hn.inter hm, F ∪ E, hf.union he, rfl⟩, fun x hx ↦ ?_⟩
    exact ⟨⟨hx.1.1, fun g hg ↦ hx.2 g (Or.inl hg)⟩,
      ⟨hx.1.2, fun g hg ↦ hx.2 g (Or.inr hg)⟩⟩
  one' := by
    rintro _ ⟨N, -, F, -, rfl⟩
    exact ⟨N.one_mem, fun g _ ↦ by simp⟩
  mul' := by
    rintro _ ⟨N, hn, F, hf, rfl⟩
    refine ⟨_, ⟨N, hn, F, hf, rfl⟩, ?_⟩
    rintro _ ⟨x, hx, y, hy, rfl⟩
    exact ⟨N.mul_mem hx.1 hy.1, fun g hg ↦ by
      simpa [mul_assoc] using H.mul_mem (hx.2 g hg) (hy.2 g hg)⟩
  inv' := by
    rintro _ ⟨N, hn, F, hf, rfl⟩
    refine ⟨_, ⟨N, hn, F, hf, rfl⟩, fun x hx ↦ ?_⟩
    exact ⟨N.inv_mem hx.1, fun g hg ↦ by
      simpa [mul_assoc] using H.inv_mem (hx.2 g hg)⟩
  conj' := by
    rintro g _ ⟨N, hn, F, hf, rfl⟩
    have ho : IsOpen (N.comap (MulAut.conj g).toMonoidHom : Set G) := by
      change IsOpen ((fun x : G ↦ g * x * g⁻¹) ⁻¹' (N : Set G))
      exact hn.preimage (show Continuous (fun x : G ↦ g * x * g⁻¹) from
        (continuous_const.mul continuous_id).mul continuous_const)
    refine ⟨_, ⟨_, ho, (fun a ↦ a * g) '' F, hf.image _, rfl⟩, fun x hx ↦ ⟨hx.1, ?_⟩⟩
    intro a ha
    simpa [mul_assoc] using hx.2 _ (mem_image_of_mem _ ha)

/-- Every finite intersection of conjugates of `H` is uncountable. -/
def Large (H : Subgroup G) : Prop :=
  ∀ F : Set G, F.Finite → ∃ S : Set G, ¬ S.Countable ∧
    ∀ x ∈ S, ∀ g ∈ F, g * x * g⁻¹ ∈ H

variable [LindelofSpace G]

/-- Opening a nonopen large subgroup gives a proper nondiscrete refinement. -/
theorem refine_by (hP : IsPSpace G) (H : Subgroup G) (hH : Large H)
    (hn : ¬ IsOpen (H : Set G)) :
    ∃ t' : TopologicalSpace G, t' < t ∧ @IsTopologicalGroup G t' _ ∧
      ∀ x : G, ¬ @IsOpen G t' {x} := by
  let B := basis H
  refine ⟨B.topology, lt_of_le_not_ge ?_ ?_, B.isTopologicalGroup, ?_⟩
  · intro U hU
    apply (@isOpen_iff_mem_nhds G B.topology U).mpr
    intro x hx
    have ho := (hU.preimage (continuous_const.mul continuous_id)).mem_nhds
      (show (1 : G) ∈ (fun y ↦ x * y) ⁻¹' U by simpa using hx)
    obtain ⟨N, hN, hsub⟩ := exists_openSubgroup_subset hP ho
    refine (B.nhds_hasBasis x).mem_iff.mpr ⟨_, ⟨N, hN, ∅, finite_empty, rfl⟩, ?_⟩
    rintro _ ⟨y, hy, rfl⟩
    exact hsub hy.1
  · intro h
    apply hn
    apply H.isOpen_of_mem_nhds (g := 1)
    have le : @nhds G t 1 ≤ @nhds G B.topology 1 := nhds_mono h
    apply le
    refine B.nhds_one_hasBasis.mem_iff.mpr
      ⟨_, ⟨⊤, isOpen_univ, {1}, finite_singleton _, rfl⟩, fun x hx ↦ ?_⟩
    simpa using hx.2 1 rfl
  · intro x hx
    obtain ⟨_, ⟨N, hN, F, hF, rfl⟩, hsub⟩ :=
      (B.nhds_hasBasis x).mem_iff.mp ((@isOpen_iff_mem_nhds G B.topology {x}).mp hx x rfl)
    obtain ⟨S, hs, hS⟩ := hH F hF
    obtain ⟨R, hr, hR⟩ := transversal N hN
    have inside (r) : (S ∩ coset N r).Subsingleton := by
      rintro y ⟨hy, hy'⟩ z ⟨hz, hz'⟩
      have eq : coset N y = coset N z :=
        (coset_eq.mpr hy').symm.trans (coset_eq.mpr hz')
      have hdir : y⁻¹ * z ∈ basic H N F := by
        refine ⟨coset_eq.mp eq, fun g hg ↦ ?_⟩
        simpa [mul_assoc] using H.mul_mem (H.inv_mem (hS y hy g hg)) (hS z hz g hg)
      have he : x * (y⁻¹ * z) = x := hsub (mem_image_of_mem _ hdir)
      exact (inv_mul_eq_one.mp (mul_left_cancel (he.trans (mul_one x).symm)))
    refine hs ((hr.biUnion fun r _ ↦ (inside r).countable).mono fun y hy ↦ ?_)
    obtain ⟨r, hr', hy'⟩ := hR y
    exact mem_iUnion₂.mpr ⟨r, hr', hy, hy'⟩

end TopologyByExample.OpenProblems.Resolved.LindelofPGroups
