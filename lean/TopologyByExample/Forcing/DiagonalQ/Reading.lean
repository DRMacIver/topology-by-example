/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.DiagonalQ.Active
public import TopologyByExample.Forcing.DiagonalQ.Columns
public import TopologyByExample.Forcing.DiagonalQ.Separate

/-!
# Reading the zeroth row of a scheduled name

A single witnessing condition is fixed by every change disjoint from some
initial interval. Thus a point read positively has active identity rows
from then on. A point read negatively has none, since the empty change
participates in every identity row.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.DiagonalQ

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V] {μ : ZFSet.{u} → ZFSet.{u}}
  {c a π A X Z F G : ZFSet.{u}}

local notation "ω" => ZFSet.omega
local notation "Γ" => finSubsetsIn V ω

theorem Table.hits (t : Table V μ A) (hr : Rows Γ c π) (ha : IsInjection X (aleph1In V) a)
    (hG : G ⊆ fsDomain V (aleph2In V))
    (hz : ∀ x ∈ X, x ∈ Z ↔ ZFSet.pair ∅ (apply a x) ∈ fsEvalRel V F G) :
    Hits c X Z (mask Γ c a A F G X) := by
  have h0 : ∅ ∈ Γ := empty_mem_finSubsetsIn omega_mem
  constructor
  · intro x hx hin
    obtain ⟨_, _, p, hp, hp'⟩ := mem_fsEvalRel.mp ((hz x hx).mp hin)
    obtain ⟨b, hb, ht⟩ := t.fixed (hG hp')
    refine ⟨b, hb, fun m hm hbm ↦ mem_mask.mpr ⟨hr.val hm h0, hx, (hr.active hm h0).mpr ?_⟩⟩
    exact fun g hg he ↦ ⟨p, hp', by rwa [ht _ hg (disjoint_mono he hbm)]⟩
  intro x hx hout m hm hm'
  obtain ⟨p, hp, hp'⟩ := (hr.active hm h0).mp (mem_mask.mp hm').2.2 _ h0 (by ext; simp)
  rw [t.id (hG hp)] at hp'
  exact hout ((hz _ hx).mpr (mem_fsEvalRel.mpr ⟨omega_subset_aleph1In ZFSet.omega_zero,
    apply_mem_codomain ha.1 hx, p, hp', hp⟩))

end TopologyByExample.Forcing.DiagonalQ
