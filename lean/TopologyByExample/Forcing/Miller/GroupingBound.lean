/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Miller.Limit
public import TopologyByExample.Forcing.Miller.Keep
public import TopologyByExample.Forcing.Miller.Width
import TopologyByExample.Forcing.Internal.Selector

/-!
# Bounding splitting extensions in a Miller tree

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.MillerGrouping

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M] {T n : ZFSet.{u}}

/-- Each protected splitting node admits a large child with a splitting
extension bounded by the prescribed number. -/
def Bound (T n m : ZFSet.{u}) :=
  ∀ t ∈ T, MillerProtected n T t →
    ∃ l ∈ ZFSet.omega, n ∈ l ∧ ∃ v ∈ T, v = snoc t l ∧
      ∃ u ∈ T, v ⊆ u ∧ MillerSplit T u ∧ MillerBounded m u

private theorem bound_def (ht : T ∈ M) : Definable2 M (Bound T) := by
  open PureDelta0 in
    exact ((ball 0 ((millerProtected 2 3 1 0).imp
      (bex 2 ((mem 4 0).and (bex 2 ((isSnoc 2 1 0).and
        (bex 3 ((subset 1 0).and
          ((millerSplit 5 4 0).and (millerBounded 7 0)))))))))).toDefinablePred.spec ht).spec
            omega_mem

private theorem exists_bound (hT : IsMillerTree M T) (hn : n ∈ ZFSet.omega) :
    ∃ m ∈ ZFSet.omega, Bound T n m := by
  obtain ⟨j, rfl⟩ := mem_omega_iff.mp hn
  obtain ⟨g, hg⟩ := miller_protected_nodes hT j
  have hh (i : Fin ((j + 1) ^ j)) : ∃ m : ℕ, ∃ l ∈ ZFSet.omega, zfNat j ∈ l ∧
      ∃ u ∈ T, snoc (g i) l ⊆ u ∧ MillerSplit T u ∧ MillerBounded (zfNat m) u := by
    have hp := (hg _).mp ⟨i, rfl⟩
    obtain ⟨l, hl, hj, hv⟩ := hp.split _ hn
    obtain ⟨u, hu, hs, hsp⟩ := hT.exists_split hv
    obtain ⟨m, hm, hb⟩ := exists_millerBounded (hT.2.1 hu)
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hm
    exact ⟨k, l, hl, hj, u, hu, hs, hsp, hb⟩
  choose m hm using hh
  refine ⟨_, zfNat_mem_omega (Finset.univ.sup m), fun t _ hp ↦ ?_⟩
  obtain ⟨i, rfl⟩ := (hg t).mpr hp
  obtain ⟨l, hl, hj, u, hu, hs, hsp, hb⟩ := hm i
  exact ⟨l, hl, hj, _, hT.prefix_mem hu (snoc_mem_finSeqs (hT.2.1 hp.mem) hl) hs,
    rfl, u, hu, hs, hsp, hb.mono (zfNat_subset_iff.mpr (Finset.le_sup (Finset.mem_univ i)))⟩

/-- A single ground function bounds all the finite lists of extensions. -/
theorem bound_function (hT : IsMillerTree M T) :
    ∃ f ∈ omegaFunsIn M, ∀ n ∈ ZFSet.omega, Bound T n (apply f n) := by
  obtain ⟨f, hf, hff, hsel⟩ := exists_selector_of_definable omega_mem omega_mem
    (bound_def hT.1) (fun _ hn ↦ exists_bound hT hn)
  exact ⟨f, mem_omegaFunsIn.mpr ⟨hf, hff⟩, hsel⟩

end TopologyByExample.Forcing.MillerGrouping
