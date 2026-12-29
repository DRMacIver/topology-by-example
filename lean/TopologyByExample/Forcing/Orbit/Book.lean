/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Orbit.Plan
public import TopologyByExample.Forcing.Orbit.Rule
public import TopologyByExample.Forcing.Orbit.First
public import TopologyByExample.Forcing.QSetIteration.Lift
public import TopologyByExample.Forcing.SouslinFree.Ground

/-!
# Choosing the iteration

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.Orbit

open TransitiveModel

variable {M : CTM.{u}} {B : Book M} {α β g h ξ : ZFSet.{u}} {G : Set ZFSet.{u}}

local notation "W" => aleph1In M.carrier
local notation "Γ" => finSubsetsIn M.carrier W
local notation "κ" => aleph2In M.carrier

namespace Plan

open IndependentSplitting

/-- All generics at this stage give the prescribed relation. -/
@[expose] def At (p : Plan M) (B : Book M) {α : ZFSet.{u}} (hα : α ∈ κ) : Prop :=
  ∀ G, ∀ hG : IsGeneric (B.poset (B.index_lt hα)) G,
    Rule (M.extend _ hG).carrier (B.rel hα G) (genericSet (B.poset (B.index_lt hα)) G)
      α p.R p.A p.C p.F p.D p.z p.j p.k p.L p.e

/-- A schedule with no other iterands. -/
@[expose] def Follows (p : Plan M) (B : Book M) : Prop :=
  ∀ α, ∀ hα : α ∈ κ, p.At B hα

/-- The family of factors at a stage, indexed by the finite changes. -/
abbrev orders (p : Plan M) (V : Set ZFSet.{u}) [TransitiveModel V] (α H : ZFSet.{u}) : ZFSet.{u} :=
  factors V (fsDomain M.carrier α) p.A (apply p.C α) (apply p.F α)
    p.D p.z p.j (apply p.k α) p.L H

theorem choice (p : Plan M) (hα : α ∈ κ)
    (hG : IsGeneric (B.poset (B.index_lt hα)) G) :
    ∃ S ∈ (M.extend _ hG).carrier, S ⊆ ZFSet.prod W W ∧
      Rule (M.extend _ hG).carrier S (genericSet (B.poset (B.index_lt hα)) G)
        α p.R p.A p.C p.F p.D p.z p.j p.k p.L p.e := by
  let V := (M.extend _ hG).carrier
  have hv : M.carrier ⊆ V := B.subset_ext _ hG
  have ht := p.layout.start
  by_cases hn : α = ∅
  · exact ⟨_, hv ht.mem, ht.sub, .inl ⟨hn, rfl⟩⟩
  have hm := hv (trans aleph2In_mem hα)
  have hl := p.lists
  have h := factors_mem (fsDomain_mem hm) (hv p.table.mem) (apply_mem (hv p.layout.sets) hm)
    (apply_mem (hv hl.mem) hm) (hv ht.table) (hv ht.labels) (hv ht.numbers)
    (apply_mem (hv hl.tag_mem) hm) (hv p.listing.mem)
    (genericSet_mem_genericExtension _ hG.toIsFilter)
  refine ⟨_, OrbitProduct.order_mem aleph1In_mem (finSubsetsIn_mem aleph1In_mem)
    (hv p.layout.codes.mem) h, ?_, .inr ⟨hn, rfl⟩⟩
  rw [← B.aleph1_stage (B.index_lt hα) hG]
  exact OrbitProduct.order_sub _ _ _ _

/-- The rule can be interleaved with other iterands. It ignores the input name. -/
theorem followable_rule (p : Plan M) :
    ∃ L : Book.Rule M, L.Followable ∧ ∀ (B : Book M) F α, ∀ hα : α ∈ κ,
      L B F (apply B.f α) α hα → p.At B hα := by
  obtain ⟨Ψ, hΨ, hspec⟩ := exists_rule.{u}
  have ht := p.layout.start
  have hl := p.lists
  have hm := pack_mem ht.mem p.table.mem p.layout.sets hl.mem ht.table ht.labels ht.numbers
    hl.tag_mem p.listing.mem p.layout.codes.mem
  refine ⟨_, Book.followable_filter hΨ hm ?_, fun B _ α hα hB G hG ↦ ?_⟩
  · intro B α hα G hG
    have hv := B.subset_ext _ hG
    obtain ⟨S, hs, hsub, h⟩ := p.choice hα hG
    rw [← B.aleph1_stage (B.index_lt hα) hG] at hsub ⊢
    exact ⟨S, hs, hsub, (hspec (M.extend _ hG).carrier _ _ _ _ _ _ _ _ _ _ _ _ _ hs
      (genericSet_mem_genericExtension _ hG.toIsFilter) (hv (trans aleph2In_mem hα))
      (hv ht.mem) (hv p.table.mem) (hv p.layout.sets) (hv hl.mem) (hv ht.table)
      (hv ht.labels) (hv ht.numbers) (hv hl.tag_mem) (hv p.listing.mem)
      (hv p.layout.codes.mem)).mpr h⟩
  have hv := B.subset_ext _ hG
  have h := hB G hG
  rw [← B.aleph1_stage (B.index_lt hα) hG] at h
  exact (hspec (M.extend _ hG).carrier _ _ _ _ _ _ _ _ _ _ _ _ _ (B.rel_mem_ext hα hG)
    (genericSet_mem_genericExtension _ hG.toIsFilter) (hv (trans aleph2In_mem hα))
    (hv ht.mem) (hv p.table.mem) (hv p.layout.sets) (hv hl.mem) (hv ht.table)
    (hv ht.labels) (hv ht.numbers) (hv hl.tag_mem) (hv p.listing.mem) (hv p.layout.codes.mem)).mp h

theorem exists_book (p : Plan M) : ∃ B : Book M, p.Follows B := by
  obtain ⟨L, hL, h⟩ := p.followable_rule
  obtain ⟨B, hB⟩ := hL.exists_book
  exact ⟨B, fun α hα ↦ h B _ α hα (hB α hα).choose_spec.2⟩

end Plan

end TopologyByExample.Forcing.Orbit
