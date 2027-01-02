/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Internal.Cube.Branch
import TopologyByExample.Forcing.Model.FunctionValues
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# The lower bound for a compact Hausdorff space with a bad sequence

If every tower in the model has length at least a nonzero ordinal `κ`, every branch
of the decreasing tree of height `κ` has a cluster point common to all its levels.
Different branches have disjoint sets of such points. Selecting a point on each branch
in the model gives an internal injection of the binary cube on `κ` into the space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.InternalCube

open TransitiveModel

open Internal

variable {M : Set ZFSet.{u}} [TransitiveModel M] {X τ f κ r e b x : ZFSet.{u}}

/-- Every decreasing branch has a point clustering at all its levels. -/
theorem Decreasing.common_cluster (h : Decreasing κ r) (hc : Compact M X τ)
    (hX : X ∈ M) (hτ : τ ∈ M) (hf : f ∈ funsIn M ZFSet.omega X)
    (hk : κ.IsOrdinal) (hne : ∃ α, α ∈ κ)
    (hr : r ∈ M) (hrf : ZFSet.IsFunc κ (powersetIn M ZFSet.omega) r) :
    ∃ z ∈ X, ∀ α ∈ κ, ClusterAlong τ f (apply r α) z := by
  have hne' : ∃ A, A ∈ ran r := by
    obtain ⟨α, hα⟩ := hne
    exact ⟨_, apply_mem_ran_of_isFunc hrf hα⟩
  have he {A} (hA : A ∈ ran r) : ∃ α ∈ κ, A = apply r α := by
    rwa [mem_ran_iff (isFunction_of_isFunc hrf), dom_eq_of_isFunc hrf] at hA
  have hi (A) (hA : A ∈ ran r) : IsInfiniteSubOmega A := by
    obtain ⟨α, hα, rfl⟩ := he hA
    exact h.1 α hα
  have hd : ∀ A ∈ ran r, ∀ B ∈ ran r, ∃ C ∈ ran r, AlmostSubset C A ∧ AlmostSubset C B := by
    intro A hA B hB
    obtain ⟨α, hα, rfl⟩ := he hA
    obtain ⟨β, hβ, rfl⟩ := he hB
    rcases (hk.mem hα).mem_trichotomous (hk.mem hβ) with hlt | rfl | hlt
    · exact ⟨_, hB, (h.2 α hα β hβ hlt).1, AlmostSubset.of_subset fun _ h ↦ h⟩
    · exact ⟨_, hA, AlmostSubset.of_subset (fun _ h ↦ h), AlmostSubset.of_subset fun _ h ↦ h⟩
    · exact ⟨_, hA, AlmostSubset.of_subset (fun _ h ↦ h), (h.2 β hβ α hα hlt).1⟩
  obtain ⟨z, hz, he⟩ := hc.common_cluster hX hτ hf (ran_mem hr) hne' hi hd
  exact ⟨z, hz, fun _ hα ↦ he _ (apply_mem_ran_of_isFunc hrf hα)⟩

/-- The point `x` clusters along all the subsequences of the branch `b`. -/
def BranchPoint (M : Set ZFSet.{u}) [TransitiveModel M] (X τ f e κ b x : ZFSet.{u}) : Prop :=
  ∃ r ∈ funsIn M κ (powersetIn M ZFSet.omega), Runs M X τ f e b κ r ∧
    ∀ α ∈ κ, ClusterAlong τ f (apply r α) x

/-- A point for every branch, chosen by the compactness test belonging to the same model. -/
theorem Rule.exists_branchPoint (he : Rule M X τ f κ e) (h : BadSequence M X τ f)
    (hκ : κ ∈ M) (hk : κ.IsOrdinal) (hne : ∃ α, α ∈ κ) (heM : e ∈ M) (hb : b ∈ M) :
    ∃ x ∈ X, BranchPoint M X τ f e κ b x := by
  obtain ⟨r, hr, hu⟩ := he.exists_run hκ hk h.carrier_mem h.opens_mem h.mem heM hb
  obtain ⟨hrM, hrf⟩ := (mem_funsIn hκ (powersetIn_mem omega_mem)).mp hr
  obtain ⟨x, hx, hx'⟩ := (hu.decreasing hk hrf).common_cluster h.compact h.carrier_mem
    h.opens_mem h.seq hk hne hrM hrf
  exact ⟨x, hx, r, hr, hu, hx'⟩

/-- The whole binary cube injects into a compact Hausdorff space with a bad sequence. -/
theorem injection_of_badSequence (h : BadSequence M X τ f) (hκ : κ ∈ M)
    (hk : κ.IsOrdinal) (hne : ∃ α, α ∈ κ) (ht : BelowTower M κ) :
    HasInjectionIn M (powersetIn M κ) X := by
  obtain ⟨e, heM, he⟩ := exists_rule h hκ hk ht
  have hX := h.carrier_mem
  have hτ := h.opens_mem
  have hf := h.mem
  have hR := powersetIn_mem (M := M) omega_mem
  have hF := funsIn_mem hκ hR
  refine hasInjectionIn_of_selector (P := BranchPoint M X τ f e κ) (powersetIn_mem hκ) hX ?_
    (fun _ hb ↦ he.exists_branchPoint h hκ hk hne heM (trans (powersetIn_mem hκ) hb)) ?_
  · unfold BranchPoint Runs Step Siblings Refines ClusterAlong IsInfiniteSubOmega AlmostSubset
    zfdef
  · rintro b hb c hc x hx ⟨r, hr, hu, ha⟩ ⟨s, hs, hv, hd⟩
    exact hu.unique hv hk ((mem_powersetIn hκ).mp hb).2 ((mem_powersetIn hκ).mp hc).2
      ((mem_funsIn hκ hR).mp hr).2 ((mem_funsIn hκ hR).mp hs).2 hx ha hd

/-- A compact Hausdorff space failing sequential compactness has size at least `2^κ`
whenever all shorter decreasing chains admit infinite pseudointersections. -/
theorem injection_of_not_seqCompact (hκ : κ ∈ M) (hk : κ.IsOrdinal)
    (hne : ∃ α, α ∈ κ) (ht : BelowTower M κ) (hX : X ∈ M) (hτ : τ ∈ M)
    (ho : IsTopology M X τ) (hc : Compact M X τ) (hh : Hausdorff X τ)
    (hn : ¬ Internal.SeqCompact M X τ) : HasInjectionIn M (powersetIn M κ) X := by
  unfold Internal.SeqCompact at hn
  push Not at hn
  obtain ⟨f, hf, hb⟩ := hn
  exact injection_of_badSequence ⟨hX, hτ, ho, hc, hh, hf, hb⟩ hκ hk hne ht

end TopologyByExample.Forcing.InternalCube
