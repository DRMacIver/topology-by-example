/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.SetTheoreticFlagship
public import TopologyByExample.OpenProblems.RecentProgress3Part1
public import TopologyByExample.OpenProblems.CompactaAndHomogeneity
import TopologyByExample.OpenProblems.Resolved.SequentialOrders
import TopologyByExample.Theorems.CompactHausdorffBatch13NSVOCA

/-!
# Consequences of sequential order ω₁ under CH

Deklan Webster's formalization in `SequentialOrders` realizes every ordinal
up to ω₁ by a scattered compact Hausdorff sequential space under CH. Each
finite iteration lies in the corresponding ordinal stage. In particular
the realization of ω₁ exceeds every finite bound.

For the existence result see also Chiara Baldovino, *Sequential order
under CH*, arXiv:1001.0908v1, Theorem 6.9.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

namespace TopologyByExample.OpenProblems.Resolved.SequentialBounds

open SetTheoreticFlagship RecentProgress3Part1 CompactaAndHomogeneity

private theorem no_bound (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    ∃ (X : Type) (_ : TopologicalSpace X), CompactSpace X ∧ T2Space X ∧
      ScatteredSpace X ∧ SequentialSpace X ∧ ∀ n : ℕ, ¬ HasFiniteSequentialOrderLe X n := by
  obtain ⟨X, t, hc, hh, hs, hq, -, he⟩ := SequentialOrders.realizes_of_ch hCH
    (le_refl (Ordinal.omega 1))
  refine ⟨X, t, hc, hh, hs, hq, fun n hn ↦ ?_⟩
  obtain ⟨A, x, hx, hnot⟩ := he n ((Ordinal.natCast_lt_omega0 n).trans
    Ordinal.omega0_lt_omega_one)
  refine hnot fun F hf hstep _ ↦ ?_
  have hsub (k : ℕ) : seqClosureNat k A ⊆ F k := by
    induction k with
    | zero => simpa only [seqClosureNat, Nat.cast_zero] using hf
    | succ k ih =>
      rw [Nat.cast_succ]
      rintro y ⟨u, hu, ht⟩
      exact hstep k ⟨u, fun j ↦ ih (hu j), ht⟩
  exact hsub n (hn A ▸ hx)

/-- Under CH no finite bound works for all compact Hausdorff sequential spaces. -/
public theorem not_op0064_of_ch (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    ¬ArhangelskiiFranklinSequentialOrder := by
  rintro ⟨n, hn⟩
  obtain ⟨X, _, hc, hh, -, hs, hu⟩ := no_bound hCH
  exact hu n (hn X hc hh hs)

/-- Under CH a compact Hausdorff sequential space can exceed order two. -/
public theorem op0550_of_ch (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    CompactSequentialOrderGtTwo := by
  obtain ⟨X, t, hc, hh, -, hs, hu⟩ := no_bound hCH
  exact ⟨X, t, hc, hh, hs, hu 2⟩

/-- Under CH a compact Hausdorff sequential space can exceed order four. -/
public theorem op1291_of_ch (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    ZfcCompactSequentialOrderGtFour := by
  obtain ⟨X, t, hc, hh, -, hs, hu⟩ := no_bound hCH
  exact ⟨X, t, hc, hh, hs, hu 4⟩

/-- Under CH even a sequentially compact regular sequential space can exceed
every finite order. -/
public theorem op4630_of_ch (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    DowSeqCompactRegularInfiniteSeqOrder := by
  obtain ⟨X, t, hc, hh, -, hs, hu⟩ := no_bound hCH
  exact ⟨X, t, inferInstance, inferInstance,
    CompactHausdorff.seqCompactSpace_of_compactSpace_t2_sequentialSpace, hs, hu⟩

end TopologyByExample.OpenProblems.Resolved.SequentialBounds
