/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.DowCompacta.Escape

/-!
# Continuity of the row added by blocks

At an old point only finitely many chosen blocks affect its row. Agreement
with all their centres and deleted rows makes membership in the new row
locally constant. In the other direction the finitely many centres cover
the intersection, so the new point can be separated from each old row.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.DowCompacta

open TransitiveModel FSFrame

/-- Conditions on the old points `U` in the new row. -/
def Ready (V : Set ZFSet.{u}) [TransitiveModel V] (d H : ZFSet.{u}) (U : ZFSet.{u} → Prop) : Prop :=
  (∃ K ∈ V, IsCountableIn V K ∧ ∀ t ∈ d, U t → t ∈ K) ∧
  (∀ x ∈ d, ∃ F ∈ finSubsetsIn V d, Trim H x F ∧
    ∀ t ∈ d, ZFSet.pair x t ∈ H → ¬ Hit H F t → (U t ↔ U x)) ∧
  ∀ y ∈ d, ∃ F ∈ finSubsetsIn V d, (∀ z ∈ F, U z) ∧
    ∀ t ∈ d, ZFSet.pair y t ∈ H → U t → Hit H F t

variable {V : Set ZFSet.{u}} [TransitiveModel V] {d H D s x : ZFSet.{u}}

theorem ready_empty (hd : d ∈ V) {H : ZFSet.{u}} : Ready V d H (fun _ ↦ False) := by
  refine ⟨⟨∅, empty_mem V, isCountableIn_of_isFiniteIn (empty_mem V) isFiniteIn_empty,
    fun _ _ h ↦ h.elim⟩, fun _ _ ↦ ⟨∅, empty_mem_finSubsetsIn hd,
      ⟨ZFSet.empty_subset _, fun _ h ↦ (ZFSet.notMem_empty _ h).elim⟩, fun _ _ _ _ ↦ Iff.rfl⟩,
    fun _ _ ↦ ⟨∅, empty_mem_finSubsetsIn hd, fun _ h ↦ (ZFSet.notMem_empty _ h).elim,
      fun _ _ _ h ↦ h.elim⟩⟩

/-- Membership in a finite union of blocks is locally constant. -/
theorem covered_local (hd : d ∈ V) (hH : H ∈ V) (hD : D ∈ V) (o : ZFSet.IsOrdinal d)
    (hR : Rows V d H) (hs : D ⊆ d)
    (hf : s ∈ finSubsetsIn V (blocks (finSubsetsIn V d) H D)) (hx : x ∈ d) :
    ∃ F ∈ finSubsetsIn V d, Trim H x F ∧ ∀ t ∈ d, ZFSet.pair x t ∈ H → ¬ Hit H F t →
      (Covered H s t ↔ Covered H s x) := by
  have hm := blocks_mem (finSubsetsIn_mem hd) hH hD
  obtain ⟨hu, hfin⟩ := (mem_finSubsetsIn_iff hm).mp hf
  let tests (b : ZFSet.{u}) : Set ZFSet.{u} := insert (pairFst b) {z | z ∈ pairSnd b}
  have he : ∀ b ∈ s, (tests b).Finite ∧ ∀ y ∈ tests b, y ∈ d := by
    intro b hb
    obtain ⟨a, ha, F, hF, rfl, -⟩ := mem_blocks.mp (hu hb)
    unfold tests
    rw [pairFst_pair, pairSnd_pair]
    exact ⟨(finite_of_mem_finSubsetsIn hd hF).insert _,
      fun _ h ↦ (Set.mem_insert_iff.mp h).elim (· ▸ hs ha) (subset_of_mem_finSubsetsIn hd hF ·)⟩
  obtain ⟨F, hF, ht, hc⟩ := hR.common hd o hx (hfin.biUnion (t := tests) fun b hb ↦ (he b hb).1)
    (by
      intro y hy
      obtain ⟨b, hb, hm⟩ := Set.mem_iUnion₂.mp hy
      exact (he b hb).2 y hm)
  refine ⟨F, hF, ht, fun t htd hxt hn ↦ ?_⟩
  have htst (b) (hb : b ∈ s) (z) (hz : z ∈ tests b) :
      ZFSet.pair z t ∈ H ↔ ZFSet.pair z x ∈ H :=
    hc _ (Set.mem_iUnion₂.mpr ⟨b, hb, hz⟩) _ htd hxt hn
  refine exists_congr fun b ↦ and_congr_right fun hb ↦ ?_
  refine and_congr (htst b hb _ (Set.mem_insert _ _)) (not_congr ?_)
  exact exists_congr fun z ↦ and_congr_right fun hz ↦ htst b hb z (Set.mem_insert_of_mem _ hz)

/-- A countable set of centres gives a countable union of rows in the model. -/
theorem hits_countable (hd : d ∈ V) (hH : H ∈ V) (hD : D ∈ V)
    (hR : Rows V d H) (hs : D ⊆ d) (hc : IsCountableIn V D) :
    IsCountableIn V (ZFSet.sep (Hit H D) d) := by
  refine isCountableIn_biUnion hD hd hc (R := fun x t ↦ ZFSet.pair x t ∈ H) (by zfdef)
    fun x hx ↦ ?_
  have hxV := trans hD hx
  obtain ⟨K, hK, hk, hcov⟩ := hR.small (hs hx)
  refine isCountableIn_of_subset (sep_mem_of_definable (by zfdef) hd) hK ?_ hk
  intro t ht
  exact hcov t (ZFSet.mem_sep.mp ht).1 (ZFSet.mem_sep.mp ht).2

theorem ready_selected {hd : d ∈ V} {hH : H ∈ V} {hD : D ∈ V}
    {G : Set ZFSet.{u}} (hG : IsGeneric (blockOrder hd hH hD) G)
    (o : ZFSet.IsOrdinal d) (hR : Rows V d H) (hs : D ⊆ d) (hc : IsCountableIn V D) :
    Ready V d H (Selected H G) := by
  refine ⟨⟨_, sep_mem_of_definable (by unfold Hit; zfdef) hd,
    hits_countable hd hH hD hR hs hc, ?_⟩, ?_, ?_⟩
  · rintro t ht ⟨s, P, hp, b, hb, hin⟩
    have hm := blocks_mem (finSubsetsIn_mem hd) hH hD
    obtain ⟨x, hx, F, -, rfl, -⟩ := mem_blocks.mp
      (subset_of_mem_finSubsetsIn hm (stem_mem hG hp).1 hb)
    exact ZFSet.mem_sep.mpr ⟨ht, x, hx, (inside_pair.mp hin).1⟩
  · intro x hx
    obtain ⟨s, hf, hu, ht⟩ := exists_trace hG hx
    obtain ⟨F, hF, htrim, h⟩ := covered_local hd hH hD o hR hs hf hx
    exact ⟨F, hF, htrim, fun t htd hxt hn ↦
      (show Selected H G t ↔ Covered H s t from ⟨ht t htd hxt, hu _ htd⟩).trans
        ((h t htd hxt hn).trans ⟨hu x hx, ht x hx (hR.self hx)⟩)⟩
  intro y hy
  obtain ⟨s, hf, hu, ht⟩ := exists_trace hG hy
  obtain ⟨F, hF, hc', hh⟩ := centres hd hH hD o hR hs hf
  exact ⟨F, hF, fun z hz ↦ hu _ (subset_of_mem_finSubsetsIn hd hF hz) (hc' _ hz),
    fun t htd hyt h ↦ hh _ (ht _ htd hyt h)⟩

end TopologyByExample.Forcing.DowCompacta
