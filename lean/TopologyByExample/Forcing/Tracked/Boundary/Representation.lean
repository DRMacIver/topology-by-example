/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Tracked.Boundary
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Closed sets represented by hits on a clopen algebra

Given a code satisfying the finite cover test, take all points each of
whose basic neighbourhoods has trace in the code. To see that any basic
set with trace in the code meets this closed set, exclude all the other
basic sets. Each finite exclusion is possible even among the old points,
by the test. Compactness gives a point surviving all the exclusions.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Tracked.Boundary

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V] {A : Boundary.{u}} {T : Space.{u}}
  {E U H : ZFSet.{u}}

private theorem exclusion (h : T.Good V) (hB : ∀ B ∈ T.B, B ∩ A.T.K ∈ A.T.B)
    (he : A.Hit E) (hU : U ∈ T.B) (hu : U ∩ A.T.K ∈ E)
    (hH : ∀ D ∈ H, D = U ∨ ∃ B ∈ T.B, B ∩ A.T.K ∉ E ∧ D = T.K \ B)
    (hf : IsFiniteIn V H) : ∃ x ∈ T.K, ∀ D ∈ H, x ∈ D := by
  let F := ZFSet.sep (fun b ↦ b ∉ E ∧ ∃ D ∈ H, b = (T.K \ D) ∩ A.T.K) A.T.B
  have hfin : {z | z ∈ F}.Finite := by
    refine (hf.finite.image fun D ↦ (T.K \ D) ∩ A.T.K).subset fun b hb ↦ ?_
    obtain ⟨D, hd, eq⟩ := (ZFSet.mem_sep.mp hb).2.2
    exact ⟨D, hd, eq.symm⟩
  have hmiss : ∃ x ∈ U ∩ A.T.K, x ∉ ZFSet.sUnion F := by
    by_contra! hn
    obtain ⟨b, hb, hb'⟩ := he.2 _ hu F hfin ZFSet.sep_subset (fun _ hx ↦ hn _ hx)
    exact (ZFSet.mem_sep.mp hb).2.1 hb'
  obtain ⟨x, hx, hx'⟩ := hmiss
  obtain ⟨hxU, hxA⟩ := ZFSet.mem_inter.mp hx
  refine ⟨x, (h.clopen U hU).1.1 hxU, fun D hd ↦ ?_⟩
  rcases hH D hd with rfl | ⟨B, hb, hn, rfl⟩
  · exact hxU
  refine ZFSet.mem_sdiff.mpr ⟨(h.clopen U hU).1.1 hxU, fun hxb ↦ hx' ?_⟩
  refine ZFSet.mem_sUnion.mpr ⟨B ∩ A.T.K, ZFSet.mem_sep.mpr ⟨hB _ hb, hn,
    _, hd, ?_⟩, ZFSet.mem_inter.mpr ⟨hxb, hxA⟩⟩
  have eq : T.K \ (T.K \ B) = B := by
    ext y
    simp only [ZFSet.mem_sdiff]
    have hy : y ∈ B → y ∈ T.K := fun hy ↦ (h.clopen B hb).1.1 hy
    tauto
  rw [eq]

/-- Existence of basic traces in a compact completion suffices to realise
every hit code by a closed set there. -/
theorem represent_hit (hA : A.T.Internal V) (h : T.Good V)
    (hB : ∀ U ∈ T.B, U ∩ A.T.K ∈ A.T.B) (E) (hE : E ∈ V) (he : A.Hit E) :
    ∃ F ∈ V, T.Closed F ∧ ∀ U ∈ T.B, U ∩ A.T.K ∈ E ↔ ∃ x ∈ F, x ∈ U := by
  have hk := h.k_mem
  have hb := h.b_mem
  have ha := hA.k_mem
  let F := ZFSet.sep (fun x ↦ ∀ B ∈ T.B, x ∈ B → B ∩ A.T.K ∈ E) T.K
  have hF : F ∈ V := sep_mem_of_definable (by zfdef) hk
  have hc : T.Closed F := by
    refine ⟨ZFSet.sep_subset, fun x hx ht ↦ ZFSet.mem_sep.mpr ⟨hx, ?_⟩⟩
    intro B hB hxB
    obtain ⟨y, hy, hyB⟩ := ht _ hB hxB
    exact (ZFSet.mem_sep.mp hy).2 B hB hyB
  refine ⟨F, hF, hc, fun U hU ↦ ⟨fun hu ↦ ?_, ?_⟩⟩
  · let C := ZFSet.sep (fun D ↦ ∃ B ∈ T.B, B ∩ A.T.K ∉ E ∧ ∀ x ∈ T.K, x ∈ D ↔ x ∉ B)
      (powersetIn V T.K)
    have hC : C ∈ V := sep_mem_of_definable (by zfdef) (powersetIn_mem hk)
    have hmem (D) (hd : D ∈ insert U C) :
        D = U ∨ ∃ B ∈ T.B, B ∩ A.T.K ∉ E ∧ D = T.K \ B := by
      rcases ZFSet.mem_insert_iff.mp hd with rfl | hd'
      · exact .inl rfl
      obtain ⟨hs, B, hB, hn, hh⟩ := ZFSet.mem_sep.mp hd'
      have hs' := ((mem_powersetIn hk).mp hs).2
      refine .inr ⟨B, hB, hn, ZFSet.ext fun x ↦ ?_⟩
      rw [ZFSet.mem_sdiff]
      exact ⟨fun hx ↦ ⟨hs' hx, (hh x (hs' hx)).mp hx⟩, fun hx ↦ (hh x hx.1).mpr hx.2⟩
    have closed (D) (hd : D ∈ insert U C) : T.Closed D := by
      rcases hmem D hd with rfl | ⟨B, hb, -, rfl⟩
      · exact (h.clopen _ hU).1
      exact (h.clopen _ hb).2
    obtain ⟨x, hx, hh⟩ := h.compact _ (insert_mem (trans hb hU) hC) closed
      fun _ _ hs ↦ exclusion h hB he hU hu (fun _ hd ↦ hmem _ (hs hd))
    refine ⟨x, ZFSet.mem_sep.mpr ⟨hx, fun B hB hxb ↦ ?_⟩, hh _ (ZFSet.mem_insert _ _)⟩
    by_contra hn
    have hbc : T.K \ B ∈ C := ZFSet.mem_sep.mpr ⟨(mem_powersetIn hk).mpr
      ⟨sdiff_mem hk (trans hb hB), fun _ hy ↦ (ZFSet.mem_sdiff.mp hy).1⟩, B, hB, hn,
      fun _ hy ↦ ZFSet.mem_sdiff.trans (and_iff_right hy)⟩
    exact (ZFSet.mem_sdiff.mp (hh _ (ZFSet.mem_insert_of_mem _ hbc))).2 hxb
  · rintro ⟨x, hx, hxu⟩
    exact (ZFSet.mem_sep.mp hx).2 U hU hxu

end TopologyByExample.Forcing.Tracked.Boundary
