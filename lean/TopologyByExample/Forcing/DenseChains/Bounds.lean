/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Combinatorics.InfiniteSets

/-!
# Strict lower bounds for short decreasing families

Below the tower number, every strictly decreasing family has an infinite
pseudointersection. Splitting this set in two leaves a witness to strict descent even
after taking an arbitrary infinite subset of one half.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.DenseChain

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- A strict lower bound in the order modulo finite sets. -/
@[expose] def Below (α T B : ZFSet.{u}) : Prop :=
  IsInfiniteSubOmega B ∧ ∀ β ∈ α, AlmostSubset B (apply T β) ∧ ¬ AlmostSubset (apply T β) B

/-- A sequence of infinite sets strictly decreasing modulo finite sets has a cone of
strict lower bounds when its length is below the tower number. -/
theorem exists_below (ht : TowerNumberEqContinuumIn M) (hc : ContinuumEqAleph2In M)
    {α T : ZFSet.{u}} (ha : α ∈ aleph2In M) (hT : T ∈ M)
    (hf : ZFSet.IsFunc α (powersetIn M ZFSet.omega) T)
    (h : ∀ β ∈ α, Below β T (apply T β)) :
    ∃ A ∈ powersetIn M ZFSet.omega, IsInfiniteSubOmega A ∧
      ∀ B, IsInfiniteSubOmega B → B ⊆ A → Below α T B := by
  have haM := trans aleph2In_mem ha
  have ho := isOrdinal_aleph2In.mem ha
  obtain ⟨P, hP, hi, hlow⟩ :
      ∃ P ∈ powersetIn M ZFSet.omega,
        IsInfiniteSubOmega P ∧ ∀ β ∈ α, AlmostSubset P (apply T β) := by
    by_contra! hn
    have hTower : IsTowerIn M α T :=
      ⟨ho, hf, fun β hb ↦ (h β hb).1, fun β _ γ hg hbg ↦ (h γ hg).2 β hbg, hn⟩
    exact isCardinalIn_aleph2In.2 α ha
      (hasInjectionIn_trans aleph2In_mem (powersetIn_mem omega_mem) haM hc.1
        (ht α haM ho ⟨T, hT, hTower⟩))
  obtain ⟨A, hA, Y, -, haP, hyP, hay, hai, hyi⟩ :=
    exists_disjoint_infinite_split (trans (powersetIn_mem omega_mem) hP) hi
  refine ⟨A, (mem_powersetIn omega_mem).mpr ⟨hA, hai.1⟩, hai, fun B hb hba ↦
    ⟨hb, fun β hβ ↦ ⟨?_, fun he ↦ ?_⟩⟩⟩
  · exact (AlmostSubset.of_subset (fun _ hz ↦ haP (hba hz))).trans (hlow β hβ) hb.1
  · have hy := (AlmostSubset.of_subset hyP).trans (hlow β hβ) hyi.1
    exact hyi.not_almostSubset_of_inter hay
      ((hy.trans he hyi.1).trans (.of_subset hba) hyi.1) (.of_subset subset_rfl)

end TopologyByExample.Forcing.DenseChain
