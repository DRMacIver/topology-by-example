/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Internal.Reals.Mp
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.Sequence.Binary
import TopologyByExample.Forcing.CantorSpace.Basic

/-!
# Finite selections in a sequence of cylinder covers

A bound on length in a fixed row gives a finite selection. We use this
formulation both for individual points and for covering sets of exceptions.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Internal

open TransitiveModel

namespace Cylinders

/-- Some cylinder of length at most `k` in row `n` of `U` covers `x`. -/
@[expose] def Hits (U x n k : ZFSet.{u}) : Prop :=
  ∃ s ∈ rndBinSeqs, ZFSet.pair n s ∈ U ∧ s ⊆ x ∧ dom s ⊆ k

derive_zf Hits

variable {M : Set ZFSet.{u}} [TransitiveModel M] {x s i : ZFSet.{u}}

/-- Every coordinate belongs to the domain of some prefix of the given real. -/
theorem exists_prefix (hx : x ∈ cantorRealsIn M) (hi : i ∈ ZFSet.omega) :
    ∃ s ∈ rndBinSeqs, s ⊆ x ∧ i ∈ dom s := by
  obtain ⟨i, rfl⟩ := mem_omega_iff.mp hi
  have hxf := (mem_cantorRealsIn.mp hx).2
  refine ⟨_, restrict_mem_rndBinSeqs_of_cantor hxf (i + 1), fun _ hz ↦ (mem_restrict.mp hz).1,
    mem_dom.mpr ⟨apply x (zfNat i), pair_mem_restrict.mpr
      ⟨?_, zfNat_mem_iff.mpr (Nat.lt_succ_self i)⟩⟩⟩
  exact pair_apply_mem (isFunction_of_isFunc hxf) ((dom_eq_of_isFunc hxf).symm ▸ hi)

/-- A prefix agrees with its extension throughout its domain. -/
theorem agree (hx : x ∈ cantorRealsIn M) (hs : s ∈ rndBinSeqs) (hsx : s ⊆ x)
    (hi : i ∈ dom s) : apply s i = apply x i := by
  obtain ⟨d, -, hf⟩ := mem_finSeqs.mp hs
  exact (apply_eq_of_mem (isFunction_of_isFunc (mem_cantorRealsIn.mp hx).2)
    (hsx (pair_apply_mem (isFunction_of_isFunc hf) hi))).symm

end Cylinders

end TopologyByExample.Forcing.Internal
