/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.DiagonalQ.Compare
public import TopologyByExample.Forcing.DiagonalQ.Table
public import TopologyByExample.Forcing.QSetIteration.Start
import TopologyByExample.Forcing.Iteration.Listing
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.Sequence.Binary
import TopologyByExample.Forcing.Universe.QSet

/-!
# The ground data and the schedule

Reserve the initial stage and cofinally many further stages for the same Cohen
order. At the remaining stages return to every nice name cofinally often.
The set to be made into a Q-set consists of all Cantor reals from the first ground.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.DiagonalQ

open TransitiveModel

variable {M₀ M : CTM.{u}} {d : EscapeData.{u}} {R ρ b : ZFSet.{u}}

local notation "κ" => aleph2In M.carrier
local notation "W" => aleph1In M.carrier
local notation "X" => cantorRealsIn M₀.carrier

/-- The Cohen stages and the proposed names at all other stages. -/
structure Lists (M : CTM.{u}) (J raw : ZFSet.{u}) : Prop where
  stages : J ∈ M.carrier
  names : raw ∈ M.carrier
  zero : ∅ ∈ J
  coins : ∀ α ∈ aleph2In M.carrier, ∃ β ∈ aleph2In M.carrier, α ∈ β ∧ β ∈ J
  visits : ∀ F ∈ fsNicePreorders M.carrier, ∀ α ∈ aleph2In M.carrier,
    ∃ β ∈ aleph2In M.carrier, α ∈ β ∧ β ∉ J ∧ apply raw β = F

private theorem exists_lists (hg : GCHIn M.carrier) : ∃ J raw, Lists M J raw := by
  obtain ⟨raw, hr, tag, ht, _, _, hall⟩ := exists_tagged_listing
    fsNicePreorders_mem FSBook.empty_nice (hasInjectionIn_fsNicePreorders_aleph2_of_gch hg)
    omega_mem ZFSet.omega_zero (hasInjectionIn_of_subset omega_mem (omega_subset_alephNatIn 2))
  let J := insert ∅ (ZFSet.sep (fun β ↦ apply tag β = ∅) κ)
  have hj : J ∈ M.carrier := insert_mem (empty_mem _)
    (sep_mem_of_definable (by zfdef) aleph2In_mem)
  refine ⟨J, raw, hj, hr, ZFSet.mem_insert _ _, fun α hα ↦ ?_, fun F hf α hα ↦ ?_⟩
  · obtain ⟨β, hβ, hαβ, _, h⟩ := hall _ FSBook.empty_nice _ ZFSet.omega_zero _ hα
    exact ⟨_, hβ, hαβ, ZFSet.mem_insert_of_mem _ (ZFSet.mem_sep.mpr ⟨hβ, h⟩)⟩
  obtain ⟨β, hβ, hαβ, he, h⟩ := hall _ hf _ (zfNat_mem_omega 1) _ hα
  refine ⟨_, hβ, hαβ, fun hβ' ↦ ?_, he⟩
  rcases ZFSet.mem_insert_iff.mp hβ' with rfl | h'
  · exact ZFSet.notMem_empty _ hαβ
  exact empty_ne_zfNat_one ((ZFSet.mem_sep.mp h').2.symm.trans h)

/-- The ground parameters of the iteration and its action. -/
structure Plan (M₀ M : CTM.{u}) (d : EscapeData.{u}) where
  /-- The Cohen relation. -/
  R : ZFSet.{u}
  /-- The table of permutations at Cohen coordinates. -/
  ρ : ZFSet.{u}
  /-- The decisions of the distinguished Cohen real. -/
  b : ZFSet.{u}
  /-- The fixed set of Cohen stages. -/
  J : ZFSet.{u}
  /-- The nice names scheduled for separation. -/
  raw : ZFSet.{u}
  /-- Codes of the points of the first ground. -/
  a : ZFSet.{u}
  /-- Numbering of the rows of a separation order. -/
  c : ZFSet.{u}
  /-- The permutation table on the row numbers. -/
  π : ZFSet.{u}
  /-- The enumeration of ordinary separation conditions. -/
  e : ZFSet.{u}
  /-- The permutation table on separation labels. -/
  σ : ZFSet.{u}
  /-- The induced action on the entire iteration domain. -/
  A : ZFSet.{u}
  start : CohenStart M₀ M d
  coin : Cohen M d R ρ b
  lists : Lists M J raw
  codes : a ∈ M.carrier
  inj : IsInjection (cantorRealsIn M₀.carrier) (aleph1In M.carrier) a
  numbering : c ∈ M.carrier
  rows : Rows (finSubsetsIn M.carrier ZFSet.omega) c π
  labels : Labels M.carrier (cantorRealsIn M₀.carrier) e
  trans : Translation (aleph1In M.carrier) (finSubsetsIn M.carrier ZFSet.omega)
    (cantorRealsIn M₀.carrier) e π σ
  table : Table M.carrier (slot J ρ σ) A

theorem exists_plan (h : CohenStart M₀ M d) (hc : Cohen M d R ρ b) :
    ∃ p : Plan M₀ M d, p.R = R := by
  obtain ⟨J, raw, hl⟩ := exists_lists (M := M) h.gch
  have hx := cantorRealsIn_mem (M := M₀.carrier)
  have h1 : HasInjectionIn M.carrier X W := by
    rw [h.aleph1]
    exact (hasInjectionIn_trans hx (powersetIn_mem omega_mem) aleph1In_mem
      hasInjectionIn_cantorRealsIn_powerset_omega h.ch).in_larger_model h.sub
  have h2 : HasInjectionIn M.carrier W X := by
    rw [h.aleph1]
    exact (hasInjectionIn_aleph1_of_not_isCountableIn hx
      not_isCountableIn_cantorRealsIn).in_larger_model h.sub
  obtain ⟨e, he⟩ := exists_labels (h.sub hx) h1 h2
  obtain ⟨a, ha, hi⟩ := h1
  obtain ⟨c, hn, π, hπ, hr⟩ := exists_rows M.carrier
  obtain ⟨σ, hσ, ht⟩ := exists_translation he hπ hr.perm
  obtain ⟨A, hA⟩ := exists_table hl.stages hc.table hσ hc.perm ht.perm
  exact ⟨⟨R, ρ, b, J, raw, a, c, π, e, σ, A, h, hc, hl, ha, hi, hn, hr, he, ht, hA⟩, rfl⟩

end TopologyByExample.Forcing.DiagonalQ
