/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PuncturedContinuumCube
public import TopologyByExample.Theorems.CompactHausdorffProperties

/-!
# Paths, size and tightness of the punctured continuum cube

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology Cardinal
open unitInterval

namespace TopologyByExample.PuncturedContinuumCube

private theorem ne_zero_of {x : ContinuumCube} {i : I} (h : x i ≠ 0) : x ≠ fun _ ↦ 0 :=
  fun he ↦ h (congrFun he i)

/-- Increasing all coordinates to one joins every point to the constant function one. -/
theorem pathPreconnectedSpace : PathPreconnectedSpace PuncturedContinuumCube := by
  let o : PuncturedContinuumCube := ⟨fun _ ↦ 1, ne_zero_of (i := 0) one_ne_zero⟩
  have h (x : PuncturedContinuumCube) : Joined x o := by
    let g (t : I) : ContinuumCube := fun i ↦ σ (σ t * σ (x.val i))
    have hg : Continuous g := by fun_prop
    have hne (t) : g t ≠ fun _ ↦ 0 := by
      obtain ⟨i, hi⟩ := Function.ne_iff.mp x.property
      refine ne_zero_of (i := i) fun h ↦ hi ?_
      have h1 : σ t * σ (x.val i) = 1 := by
        have := congrArg σ h
        simpa [g] using this
      have h2 : σ (x.val i) = 1 :=
        le_antisymm le_one' (h1 ▸ mul_le_right)
      simpa using congrArg σ h2
    exact ⟨⟨⟨fun t ↦ ⟨g t, hne t⟩, hg.subtype_mk _⟩, Subtype.ext (funext fun i ↦ by simp [g]),
      Subtype.ext (funext fun i ↦ by simp [g, o])⟩⟩
  exact ⟨fun x y ↦ (h x).trans (h y).symm⟩

/-- Removing a point does not change the cardinality of the cube. -/
theorem mk_space : #PuncturedContinuumCube = 2 ^ 𝔠 := by
  have h := ContinuumCube.cardinality
  have : Infinite ContinuumCube := by
    rw [infinite_iff, h]
    exact aleph0_le_continuum.trans (cantor _).le
  rw [← h]
  exact mk_compl_of_infinite {fun _ ↦ 0} (by
    rw [mk_singleton]
    exact one_lt_aleph0.trans_le (aleph0_le_mk _))

/-- The constant function one is a limit of functions with countable support but not of countably
many of them. -/
theorem not_countablyTightSpace : ¬CountablyTightSpace PuncturedContinuumCube := by
  classical
  intro h
  let o : PuncturedContinuumCube := ⟨fun _ ↦ 1, ne_zero_of (i := 0) one_ne_zero⟩
  let A : Set PuncturedContinuumCube := {x | {i | x.val i ≠ 0}.Countable}
  have ho : o ∈ closure A := by
    refine mem_closure_iff.mpr fun O hO hoO ↦ ?_
    obtain ⟨V, hV, rfl⟩ := isOpen_induced_iff.mp hO
    obtain ⟨F, u, hu, hs⟩ := isOpen_pi_iff.mp hV _ hoO
    let y : ContinuumCube := fun i ↦ if i ∈ insert 0 F then 1 else 0
    have hy : y ≠ fun _ ↦ 0 := ne_zero_of (i := 0) (by simp [y])
    refine ⟨⟨y, hy⟩, hs fun i hi ↦ ?_, ?_⟩
    · have : y i = 1 := by simp [y, show i ∈ F from hi]
      exact (show y i ∈ u i from this ▸ (hu i hi).2)
    · refine (insert 0 F).countable_toSet.mono fun i hi ↦ ?_
      by_contra hn
      exact hi (ite_eq_right hn)
  obtain ⟨C, hCA, hC, hoC⟩ := h.out A o ho
  have hU : (⋃ x ∈ C, {i | x.val i ≠ 0}).Countable := hC.biUnion fun x hx ↦ hCA hx
  obtain ⟨j, hj⟩ : ∃ j, j ∉ ⋃ x ∈ C, {i | x.val i ≠ 0} := by
    by_contra! hn
    exact not_countable_univ (hU.mono fun j _ ↦ hn j)
  have hcl : IsClosed {x : PuncturedContinuumCube | x.val j = 0} :=
    isClosed_singleton.preimage ((continuous_apply j).comp continuous_subtypeVal)
  have : (1 : I) = 0 := closure_minimal (fun x hx ↦ not_not.mp fun hn ↦
    hj (mem_iUnion₂.mpr ⟨x, hx, hn⟩)) hcl hoC
  exact one_ne_zero this

end TopologyByExample.PuncturedContinuumCube
