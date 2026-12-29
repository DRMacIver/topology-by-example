/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.DowCompacta.Schedule
public import TopologyByExample.Forcing.Orbit.Plan
public import TopologyByExample.Forcing.OrbitDow.Labels
import TopologyByExample.Forcing.OrbitDow.Schedule

/-!
# A common plan for the finite-change action and the Dow compactum

The tree goes first. All four product tags recur at successor stages.
Other successors handle countable ground sets and the limit stages
specialise the earlier rows.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.OrbitDow

open TransitiveModel

variable {M : CTM.{u}}

local notation "W" => aleph1In M.carrier
local notation "κ" => aleph2In M.carrier

/-- Data connecting two schedules chosen before the iteration starts. -/
structure Prepared (p : Orbit.Plan M) (q : DowCompacta.Layout M.carrier) : Prop where
  plain : p.Y = ∅
  zero : ∅ ∈ q.free
  active : ∀ d ∈ κ, d ∈ q.free ↔ apply p.k d ∈ zfNat 4
  stable : Stable M.carrier p.e q.v
  same : ∀ d ∈ κ, ∀ g, ∅ ∈ g → ∀ h, ∅ ∈ h →
    fsEvalRel M.carrier (apply q.raw d) g = fsEvalRel M.carrier (apply q.raw d) h
  late : ∀ Z ∈ M.carrier, Z ⊆ ZFSet.prod W W → ∀ δ ∈ κ, δ ≠ ∅ →
    ∀ a ∈ κ, ∃ d ∈ κ, a ∈ d ∧ d ∈ q.block ∧ apply q.m d = δ ∧
      ∀ g, ∅ ∈ g → fsEvalRel M.carrier (apply q.raw d) g = Z

theorem exists_prepared (hg : GCHIn M.carrier) (hd : DiamondIn M.carrier) :
    ∃ p : Orbit.Plan M, ∃ q : DowCompacta.Layout M.carrier, Prepared p q := by
  have hκ := aleph2In_mem (M := M.carrier)
  have h₀ := omega_subset_alephNatIn (M := M.carrier) 2 ZFSet.omega_zero
  obtain ⟨p⟩ := Orbit.Plan.exists_plan hg hd
  obtain ⟨m, r, raw, s⟩ := exists_slots hg
  obtain ⟨v, hv, hlabels, hstable⟩ := exists_stable p.layout.codes
  let A := ZFSet.sep (fun d ↦ ¬ IsLimitOrdinal d ∧ apply m d = ∅) κ
  let B := ZFSet.sep (fun d ↦ ¬ IsLimitOrdinal d ∧ apply m d ≠ ∅) κ
  have hm := s.tag_mem
  have hl : Definable1 M.carrier IsLimitOrdinal :=
    ((PureDelta0.isLimitOrdinal 0).toDefinable1 (M := M.carrier) [] (by simp)).of_iff
      fun _ _ ↦ Iff.rfl
  have hA : A ∈ M.carrier := sep_mem_of_definable (by zfdef [hl]) hκ
  have hB : B ∈ M.carrier := sep_mem_of_definable (by zfdef [hl]) hκ
  let q : DowCompacta.Layout M.carrier :=
    ⟨A, B, v, m, raw, hA, hB, hv, hm, s.raw_mem, s.func, hlabels, fun _ h₁ h₂ ↦
      (ZFSet.mem_sep.mp h₁).2.2 (ZFSet.mem_sep.mp h₂).2.2, fun _ h ↦ (ZFSet.mem_sep.mp h).2.1,
        fun _ h ↦ (ZFSet.mem_sep.mp h).2.1⟩
  obtain ⟨F, U, k, c, hlist, hact⟩ := s.lists hg hA fun _ h₁ h₂ h₃ ↦
    ZFSet.mem_sep.mpr ⟨h₁, h₂, h₃⟩
  obtain ⟨C, hc, -, hfix⟩ := OrbitHulls.exists_sets hlist p.layout.start
  have l : Orbit.Layout M.carrier p.R p.D p.π p.N p.z p.j p.e C ∅ :=
    ⟨p.layout.start, p.layout.codes, hc, .empty⟩
  obtain ⟨T, ht⟩ := l.table
  let p' : Orbit.Plan M := {p with
    F := F, U := U, k := k, c := c, C := C, Y := ∅, A := T
    layout := l, table := ht, lists := hlist, fixed := hfix l ht}
  refine ⟨p', q, rfl, show ∅ ∈ A from ZFSet.mem_sep.mpr ⟨h₀, fun hh ↦ hh.2.1 rfl, s.zero⟩,
    hact, hstable, s.same, fun Z hz hs δ hδ hn a ha ↦ ?_⟩
  obtain ⟨d, h, had, hd, -, hm, he⟩ := s.late _ hz hs _ h₀ _ hδ _ ha
  exact ⟨d, h, had, show d ∈ B from ZFSet.mem_sep.mpr ⟨h, hd, fun hh ↦ hn (hm.symm.trans hh)⟩,
    hm, he⟩

end TopologyByExample.Forcing.OrbitDow
