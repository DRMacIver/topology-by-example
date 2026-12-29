/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.OrbitReserve.Schedule

/-!
# Constructing a book with the specified decisions

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.OrbitReserve

open TransitiveModel

variable {M : CTM.{u}} {B : Book M} {α β g h ξ : ZFSet.{u}} {G : Set ZFSet.{u}}

local notation "W" => aleph1In M.carrier
local notation "Γ" => finSubsetsIn M.carrier W
local notation "κ" => aleph2In M.carrier

open Orbit.Plan OrbitProduct

namespace Scheme

variable {p : Orbit.Plan M} {q : Scheme p} {hα : α ∈ aleph2In M.carrier}

local notation "P" => B.poset (B.index_lt hα)

open IndependentSplitting

theorem choice (q : Scheme p) (hα : α ∈ κ) (hg : IsGeneric (B.poset (B.index_lt hα)) G) :
    ∃ S ∈ (M.extend _ hg).carrier, S ⊆ ZFSet.prod W W ∧
      Rule (M.extend _ hg).carrier S (genericSet (B.poset (B.index_lt hα)) G)
        α p.R p.A p.C p.F p.D p.z p.j p.k p.L p.e q.t q.X q.w q.d := by
  have hv : M.carrier ⊆ (M.extend _ hg).carrier := B.subset_ext _ hg
  obtain ⟨r, hr, hs, he⟩ := p.choice hα hg
  have hw := B.aleph1_stage _ hg
  by_cases hn : α = ∅ ∨ apply p.k α ∈ zfNat 3
  · exact ⟨_, hr, hs, r, hr, he, .inl ⟨hn, rfl⟩⟩
  have hne := fun h ↦ hn (.inl h)
  by_cases hk : apply p.k α ∈ zfNat 4
  · have h₃ := (ZFSet.mem_insert_iff.mp hk).resolve_right fun h ↦ hn (.inr h)
    by_cases ha : Allowed (M.extend _ hg).carrier W q.t q.X r
    · refine ⟨_, hr, hs, r, hr, he, ?_⟩
      rw [hw]
      exact .inr (.inl ⟨hne, h₃, .inl ⟨ha, rfl⟩⟩)
    refine ⟨_, hv (prod_mem aleph1In_mem aleph1In_mem), fun _ h ↦ h, r, hr, he, ?_⟩
    rw [hw]
    exact .inr (.inl ⟨hne, h₃, .inr ⟨ha, rfl⟩⟩)
  have hd := trans q.mem (q.visits _ hα)
  refine ⟨_, hv (copy_mem aleph1In_mem q.values hd),
    (q.labels.pre (q.pre _ (q.visits _ hα))).sub, r, hr, he, ?_⟩
  rw [hw]
  exact .inr (.inr ⟨hne, hk, rfl⟩)

/-- Choose the entire iteration at once. -/
theorem exists_run (q : Scheme p) : ∃ B : Book M, q.Runs B := by
  obtain ⟨Ψ, hΨ, hspec⟩ := exists_rule.{u}
  have ht := p.layout.start
  have hl := p.lists
  have hm := pack_mem ht.mem p.table.mem p.layout.sets hl.mem ht.table ht.labels ht.numbers
    hl.tag_mem p.listing.mem p.layout.codes.mem q.flag q.mem q.values q.schedule
  suffices h : (Book.FilterRule (M := M) Ψ
      (pack p.R p.A p.C p.F p.D p.z p.j p.k p.L p.e q.t q.X q.w q.d)).Followable by
    obtain ⟨B, hb⟩ := h.exists_book
    refine ⟨B, fun α hα G hG ↦ ?_⟩
    have hv := B.subset_ext _ hG
    have h := (hb α hα).choose_spec.2 G hG
    rw [← B.aleph1_stage (B.index_lt hα) hG] at h
    exact (hspec (M.extend _ hG).carrier _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
      (B.rel_mem_ext hα hG) (genericSet_mem_genericExtension _ hG.toIsFilter)
      (hv (trans aleph2In_mem hα)) (hv ht.mem) (hv p.table.mem) (hv p.layout.sets)
      (hv hl.mem) (hv ht.table) (hv ht.labels) (hv ht.numbers) (hv hl.tag_mem) (hv p.listing.mem)
      (hv p.layout.codes.mem) (hv q.flag) (hv q.mem) (hv q.values) (hv q.schedule)).mp h
  refine Book.followable_filter hΨ hm ?_
  intro B α hα G hG
  have hv := B.subset_ext _ hG
  obtain ⟨S, hs, hsub, h⟩ := q.choice hα hG
  rw [← B.aleph1_stage (B.index_lt hα) hG] at hsub ⊢
  exact ⟨S, hs, hsub, (hspec (M.extend _ hG).carrier _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ hs
    (genericSet_mem_genericExtension _ hG.toIsFilter) (hv (trans aleph2In_mem hα))
    (hv ht.mem) (hv p.table.mem) (hv p.layout.sets) (hv hl.mem) (hv ht.table)
    (hv ht.labels) (hv ht.numbers) (hv hl.tag_mem) (hv p.listing.mem)
    (hv p.layout.codes.mem) (hv q.flag) (hv q.mem) (hv q.values) (hv q.schedule)).mpr h⟩

end Scheme

end TopologyByExample.Forcing.OrbitReserve
