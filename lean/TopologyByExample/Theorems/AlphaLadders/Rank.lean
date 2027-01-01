/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LadderSystemCompact
public import TopologyByExample.Theorems.WeaklySigmaDiscreteRank
public import TopologyByExample.Theorems.AlphaTypeThreeTight
public import Mathlib.Topology.Compactification.OnePoint.Basic

/-!
# Compactified ladder spaces have countable tightness

Nodes disappear in the first derivative and tips in the second.
Only infinity can survive to that stage. Finite rank in a compact
Hausdorff space gives countable tightness.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace OnePoint

namespace TopologyByExample.LadderSystems.Data

open Space

variable {I N : Type} (A : Data I N)

/-- The second derivative is contained in the singleton at infinity. -/
theorem second_onePoint :
    cbDerivedSetIter 2 (univ : Set (OnePoint A.Space)) ⊆ {∞} := by
  let D := cbDerivedSet (univ : Set (OnePoint A.Space))
  have hn (u : N) : (↑(node u : A.Space) : OnePoint A.Space) ∉ D := by
    have ho := isOpenEmbedding_coe.isOpenMap _ (A.isOpen_node u)
    rw [image_singleton] at ho
    intro h
    obtain ⟨_, h1, _, h2⟩ := mem_closure_iff.mp h.2 _ ho rfl
    exact h2 h1
  intro z hz
  induction z using OnePoint.rec with
  | infty => rfl
  | coe p =>
    cases p with
    | node u => exact (hn u hz.1).elim
    | tip i =>
      have ho := isOpenEmbedding_coe.isOpenMap _ (A.isOpen_basic i 0)
      obtain ⟨_, ⟨q, hq, rfl⟩, hd, hne⟩ := mem_closure_iff.mp hz.2 _ ho
        (mem_image_of_mem _ (tip_mem_basic.mpr rfl))
      cases q with
      | node u => exact (hn u hd).elim
      | tip j => exact (hne (congrArg _ (congrArg tip (tip_mem_basic.mp hq)))).elim

/-- The third derivative is empty, including for systems with empty
or finite index sets. -/
theorem third_onePoint : cbDerivedSetIter 3 (univ : Set (OnePoint A.Space)) = ∅ := by
  refine eq_empty_of_forall_notMem fun z hz ↦ ?_
  have he : z = ∞ := A.second_onePoint hz.1
  obtain ⟨_, -, hw, hne⟩ := mem_closure_iff.mp hz.2 _ isOpen_univ (mem_univ z)
  exact hne ((show _ = ∞ from A.second_onePoint hw).trans he.symm)

/-- Compactified ladder systems have countable tightness. -/
theorem tight_onePoint : CountablyTightSpace (OnePoint A.Space) := by
  have : T2Space A.Space := A.t2
  have : FiniteCantorBendixsonRankSpace (OnePoint A.Space) := ⟨3, A.third_onePoint⟩
  have : WeaklySigmaDiscreteSpace (OnePoint A.Space) := WeaklySigmaDiscreteSpace.of_finiteRank
  have : SigmaDiscreteSpace (OnePoint A.Space) := WeaklySigmaDiscreteSpace.sigmaDiscrete
  exact Alpha.tight_of_discrete

end TopologyByExample.LadderSystems.Data
