/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Internal.Hereditary
public import TopologyByExample.Forcing.Internal.Cube.Compact
public import TopologyByExample.Forcing.Internal.Cube.TowerSpace
import TopologyByExample.Forcing.Cardinals.Injection
import TopologyByExample.Forcing.Definability.Choice
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Large sequentially compact closures in Cantor cubes

Each chain of a tower family gives a common cluster point of its subsequences of
the incidence sequence. Almost disjoint witnesses separate the points of different
chains. Thus every model with a large tower family has a counterexample to V.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.InternalCube

open TransitiveModel

open Internal TowerFamily

variable {M : Set ZFSet.{u}} [TransitiveModel M] {A B : ZFSet.{u}} {hA : A ∈ M}
    {d : (cube hA).Sequence}

/-- Each chain gives a point of the closure clustering along all its members. -/
theorem exists_chainPoint (hB : B ∈ M) (hT : IsTowerFamilyIn M A B)
    (d : (cube hA).Sequence) {C : ZFSet.{u}} (hC : C ∈ B) :
    ∃ y ∈ d.range.closure.val, ∀ a ∈ C, ClusterAlong (opens M A) d.graph a y := by
  by_cases hn : ∃ a, a ∈ C
  · have hi : ∀ a ∈ C, IsInfiniteSubOmega a :=
      fun _ ha ↦ hT.infinite _ (hT.subset C hC ha)
    have hdir : ∀ a ∈ C, ∀ b ∈ C, ∃ c ∈ C, AlmostSubset c a ∧ AlmostSubset c b := by
      intro a ha b hb
      rcases hT.chain C hC a ha b hb with h | h
      · exact ⟨_, ha, AlmostSubset.of_subset subset_rfl, h⟩
      · exact ⟨_, hb, h, AlmostSubset.of_subset subset_rfl⟩
    obtain ⟨y, hy, hc⟩ := (compact hA).common_cluster (powersetIn_mem hA) (opens_mem hA)
      d.mem_funs (trans hB hC) hn hi hdir
    obtain ⟨a, ha⟩ := hn
    exact ⟨y, d.range.mem_closure_val.mpr ⟨hy, (hc a ha).adherent
      (fun _ hn ↦ d.mem_range ((hi a ha).1 hn))⟩, hc⟩
  · exact ⟨_, d.range.subset_closure (d.mem_range ZFSet.omega_zero),
      fun a ha ↦ (hn ⟨a, ha⟩).elim⟩

/-- One point per chain, with no collisions. -/
theorem tower_injection (hB : B ∈ M) (hT : IsTowerFamilyIn M A B)
    (hd : ∀ a ∈ A, Column d.graph a a) : HasInjectionIn M B d.range.closure.val := by
  have hu := opens_mem hA
  have hf := d.mem
  refine hasInjectionIn_of_selector hB d.range.closure.mem
    (P := fun C y ↦ ∀ a ∈ C, ClusterAlong (opens M A) d.graph a y)
    (by unfold ClusterAlong; zfdef)
    (fun _ hC ↦ exists_chainPoint hB hT d hC) ?_
  intro C hC D hD y hy h h'
  by_contra hne
  obtain ⟨a, ha, b, hb, k, hk, hdj⟩ := hT.separated C hC D hD hne
  have haA := hT.subset C hC ha
  have hbA := hT.subset D hD hb
  have hu := cylinder_open hA (singleton_mem_finSubsetsIn hA haA) (d.range.closure.subset hy)
  have hyu := self_mem_cylinder ({a} : ZFSet.{u}) (d.range.closure.subset hy)
  obtain ⟨n, hn, -, hu'⟩ := h a ha _ hu hyu k hk
  obtain ⟨m, hm, hkm, hu''⟩ := h' b hb _ hu hyu k hk
  have ha' : a ∈ ({a} : ZFSet.{u}) := ZFSet.mem_singleton.mpr rfl
  have he := ((mem_cylinder.mp hu').2 a ha').trans ((mem_cylinder.mp hu'').2 a ha').symm
  exact hdj m ((hd a haA m ((hT.infinite b hbA).1 hm)).mpr
    (he.mp ((hd a haA n ((hT.infinite a haA).1 hn)).mp hn))) hkm hm

/-- A large tower family supplies a counterexample to V in its own model. -/
theorem not_V_of_largeTowerFamily (h : LargeTowerFamilyIn M) : ¬ V M := by
  obtain ⟨A, hA, B, hB, hT, hlarge⟩ := h
  obtain ⟨d, hd⟩ := exists_incidence hA
  intro hv
  have hc := Compact.closed_subspace (S := cube hA) (compact hA) d.range.isClosed_closure
  have hh := Hausdorff.subspace (S := cube hA) (hausdorff hA) d.range.closure
  have hs := hv _ d.range.closure.mem _ d.range.closure.traces_mem d.range.closure.traces_topology
    hc hh (d.range.separable_closure d.countable_range) (tower_seqCompact hT hd)
  exact hlarge (hasInjectionIn_trans hB d.range.closure.mem (powersetIn_mem omega_mem)
    (tower_injection hB hT hd) hs)

end TopologyByExample.Forcing.InternalCube
