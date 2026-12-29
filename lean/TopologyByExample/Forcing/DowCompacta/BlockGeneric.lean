/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.DowCompacta.BlockOrder
public import TopologyByExample.Forcing.Poset.Generic
import TopologyByExample.Forcing.Model.Elements

/-!
# Reading the new neighbourhood from the generic filter

The complement of the new row is read on fixed labels. Every generic
condition protects its promises against all blocks added later, so the
intersection with any old row is already determined by one finite stem.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.DowCompacta

open TransitiveModel FSFrame

/-- The union of the blocks named by conditions in the filter. -/
def Selected (H : ZFSet.{u}) (G : Set ZFSet.{u}) (t : ZFSet.{u}) : Prop :=
  ∃ s P, ZFSet.pair s P ∈ G ∧ Covered H s t

variable {V : Set ZFSet.{u}} [TransitiveModel V] {d H D s P t : ZFSet.{u}}
  {hd : d ∈ V} {hH : H ∈ V} {hD : D ∈ V}
  {G : Set ZFSet.{u}} (hG : IsGeneric (blockOrder hd hH hD) G)

include hG

theorem stem_mem (hp : ZFSet.pair s P ∈ G) :
    s ∈ finSubsetsIn V (blocks (finSubsetsIn V d) H D) ∧ P ∈ finSubsetsIn V (tags d) :=
  ZFSet.pair_mem_prod.mp (hG.subset hp)

/-- Every promise in a condition limits the final union. -/
theorem protected_by (hp : ZFSet.pair s P ∈ G) {a : ZFSet.{u}} (ha : a ∈ P)
    (ht : t ∈ d) (hf : Forbids H a t) (hu : Selected H G t) : Covered H s t := by
  obtain ⟨r, Q, hq, b, hb, hin⟩ := hu
  obtain ⟨p, hp', hps, hpr⟩ := hG.directed hp hq
  obtain ⟨w, -, R, -, rfl⟩ := ZFSet.mem_prod.mp (hG.subset hp')
  have hbw := ((block_le hd hH hD).mp hpr).2.2.2.2.1 hb
  by_cases hbs : b ∈ s
  · exact ⟨b, hbs, hin⟩
  exact (((block_le hd hH hD).mp hps).2.2.2.2.2.2 b hbw hbs a ha t ht hin hf).elim

theorem selected_iff (ht : t ∈ d) : Selected H G t ↔ probe t ∉ G := by
  have hw := tags_mem hd
  have hat : ZFSet.pair ∅ t ∈ tags d := ZFSet.pair_mem_prod.mpr ⟨ZFSet.omega_zero, ht⟩
  constructor
  · intro h hp
    have hf : Forbids H (ZFSet.pair ∅ t) t := by
      rw [Forbids, pairFst_pair, pairSnd_pair]
      exact .inl ⟨rfl, rfl⟩
    obtain ⟨b, hb, -⟩ := protected_by hG hp (ZFSet.mem_singleton.mpr rfl) ht hf h
    exact ZFSet.notMem_empty _ hb
  intro hn
  by_contra he
  apply hn
  refine hG.mem_of_compat (probe_mem hd hH hD ht) ?_
  intro q hq
  obtain ⟨s, hs, P, hP, rfl⟩ := ZFSet.mem_prod.mp (hG.subset hq)
  have hQ := insert_mem_finSubsetsIn hw hat hP
  refine ⟨_, ZFSet.pair_mem_prod.mpr ⟨hs, hQ⟩, (block_le hd hH hD).mpr
    ⟨hs, hQ, hs, hP, fun _ h ↦ h, fun _ h ↦ ZFSet.mem_insert_of_mem _ h,
      fun _ h hn ↦ (hn h).elim⟩, (block_le hd hH hD).mpr
    ⟨hs, hQ, empty_mem_finSubsetsIn (blocks_mem (finSubsetsIn_mem hd) hH hD),
      singleton_mem_finSubsetsIn hw hat, ZFSet.empty_subset _, ?_, ?_⟩⟩
  · intro a ha
    exact ZFSet.mem_singleton.mp ha ▸ ZFSet.mem_insert _ _
  · intro b hb _ a ha x _ hin hf
    obtain rfl := ZFSet.mem_singleton.mp ha
    rw [Forbids, pairFst_pair, pairSnd_pair] at hf
    rcases hf with ⟨-, rfl⟩ | ⟨h, -⟩
    · exact he ⟨s, P, hq, b, hb, hin⟩
    exact h rfl

/-- One stem determines the trace on an old row. -/
theorem exists_trace {y : ZFSet.{u}} (hy : y ∈ d) :
    ∃ s ∈ finSubsetsIn V (blocks (finSubsetsIn V d) H D),
      (∀ t ∈ d, Covered H s t → Selected H G t) ∧
        ∀ t ∈ d, ZFSet.pair y t ∈ H → Selected H G t → Covered H s t := by
  have hw := tags_mem hd
  have htag : ZFSet.pair (zfNat 1) y ∈ tags d :=
    ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega 1, hy⟩
  have hs' := finSubsetsIn_mem (blocks_mem (finSubsetsIn_mem hd) hH hD)
  have hP' := finSubsetsIn_mem hw
  obtain ⟨_, hp, s, hs, P, _, rfl, ha⟩ := hG.meets_of_refinements
    (F := fun p ↦ ∃ s ∈ finSubsetsIn V (blocks (finSubsetsIn V d) H D),
      ∃ P ∈ finSubsetsIn V (tags d), p = ZFSet.pair s P ∧ ZFSet.pair (zfNat 1) y ∈ P)
    (by have := trans hd hy; have := zfNat_mem (M := V) 1; zfdef) (by
      intro q hq
      obtain ⟨r, hr, Q, hQ, rfl⟩ := ZFSet.mem_prod.mp (hG.subset hq)
      have hP := insert_mem_finSubsetsIn hw htag hQ
      exact ⟨_, ZFSet.pair_mem_prod.mpr ⟨hr, hP⟩, (block_le hd hH hD).mpr
        ⟨hr, hP, hr, hQ, fun _ h ↦ h, fun _ h ↦ ZFSet.mem_insert_of_mem _ h,
          fun _ h hn ↦ (hn h).elim⟩, r, hr, _, hP, rfl, ZFSet.mem_insert _ _⟩)
  refine ⟨s, hs, fun _ _ h ↦ ⟨s, P, hp, h⟩, fun t ht hyt ↦ protected_by hG hp ha ht ?_⟩
  rw [Forbids, pairFst_pair, pairSnd_pair]
  exact .inr ⟨zfNat_one_ne_empty, hyt⟩

/-- The new neighbourhood meets each uncovered old subset of the scheduled set
outside every prescribed finite set. -/
theorem selected_unbounded_of_subset (o : ZFSet.IsOrdinal d) (hR : Rows V d H) (hs : D ⊆ d)
    {E : ZFSet.{u}} (hE : E ∈ V) (he : E ⊆ D) (hu : Uncovered d (finSubsetsIn V d) H E)
    {R : ZFSet.{u}} (hf : R ∈ finSubsetsIn V d) : ∃ t ∈ E, t ∉ R ∧ Selected H G t := by
  have hRV := mem_of_mem_finSubsetsIn hd hf
  have hm := blocks_mem (finSubsetsIn_mem hd) hH hD
  have hsm := finSubsetsIn_mem hm
  have hpm := finSubsetsIn_mem (tags_mem hd)
  obtain ⟨_, hp, s, -, P, -, rfl, x, hx, hnx, hcov⟩ := hG.meets_of_refinements
    (F := fun p ↦ ∃ s ∈ finSubsetsIn V (blocks (finSubsetsIn V d) H D),
      ∃ P ∈ finSubsetsIn V (tags d), p = ZFSet.pair s P ∧ ∃ x ∈ E, x ∉ R ∧ Covered H s x)
    (by unfold Covered Inside Hit pairFst pairSnd; zfdef) (by
      intro q hq
      obtain ⟨s, hsf, P, hP, rfl⟩ := ZFSet.mem_prod.mp (hG.subset hq)
      obtain ⟨b, hb', hr, x, hx, hnx, hin⟩ := exists_block hd o hR (he.trans hs) hu hP hf
      have hb : b ∈ blocks (finSubsetsIn V d) H D := by
        obtain ⟨y, hy, h⟩ := mem_blocks.mp hb'
        exact mem_blocks.mpr ⟨y, he hy, h⟩
      have hw := insert_mem_finSubsetsIn hm hb hsf
      refine ⟨_, ZFSet.pair_mem_prod.mpr ⟨hw, hP⟩, (block_le hd hH hD).mpr
        ⟨hw, hP, hsf, hP, fun _ h ↦ ZFSet.mem_insert_of_mem _ h, fun _ h ↦ h, ?_⟩,
        _, hw, P, hP, rfl, x, hx, hnx, b, ZFSet.mem_insert _ _, hin⟩
      intro a ha hn
      rwa [(ZFSet.mem_insert_iff.mp ha).resolve_right hn])
  exact ⟨x, hx, hnx, s, P, hp, hcov⟩

/-- The new neighbourhood meets the scheduled set outside every prescribed finite set. -/
theorem selected_unbounded (o : ZFSet.IsOrdinal d) (hR : Rows V d H) (hs : D ⊆ d)
    (hu : Uncovered d (finSubsetsIn V d) H D) {R : ZFSet.{u}} (hf : R ∈ finSubsetsIn V d) :
    ∃ t ∈ D, t ∉ R ∧ Selected H G t :=
  selected_unbounded_of_subset hG o hR hs hD (fun _ h ↦ h) hu hf

end TopologyByExample.Forcing.DowCompacta
