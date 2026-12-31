/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LuzinBoolean
public import TopologyByExample.Theorems.TsabanSelection.Hulls
import Mathlib.Data.ZMod.Basic

/-!
# A cardinality obstruction to the Hurewicz property

A nonmeagre Hurewicz subset of a locally compact Hausdorff space must meet
every countable dense set. In a separable group it must therefore meet every
translate of a fixed countable dense set. The Luzin group is too small for
this in its ambient cube.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.LuzinBoolean

open Cardinal SelectionPrinciples

private theorem hits_dense {X : Type*} [TopologicalSpace X] [LocallyCompactSpace X]
    [T2Space X] {S : Set X} (h : Hurewicz S) (hn : ¬ IsMeagre S)
    {z : ℕ → X} (hz : DenseRange z) : ∃ n, z n ∈ S := by
  by_contra! hmiss
  let U := ⋂ n, ({z n} : Set X)ᶜ
  have hg : IsGδ U := IsGδ.iInter fun _ ↦ isClosed_singleton.isOpen_compl.isGδ
  have hs : S ⊆ U :=
    fun x hx ↦ mem_iInter.mpr fun n he ↦ hmiss n (mem_singleton_iff.mp he ▸ hx)
  obtain ⟨F, ⟨K, hk, rfl⟩, hsub, hF⟩ := h.exists_sigmaCompact_between hg hs
  refine hn (IsMeagre.mono hsub (isMeagre_iUnion fun n ↦ IsNowhereDense.isMeagre ?_))
  rw [IsNowhereDense, (hk n).isClosed.closure_eq, interior_eq_empty_iff_dense_compl]
  exact Dense.mono (range_subset_iff.mpr fun i hi ↦
    mem_iInter.mp (hF (mem_iUnion.mpr ⟨n, hi⟩)) i rfl) hz

/-- A nonmeagre Hurewicz subset in a separable locally compact Hausdorff group
covers the group by countably many right translates. -/
theorem hurewicz_translates {X : Type*} [TopologicalSpace X] [LocallyCompactSpace X]
    [T2Space X] [AddGroup X] [IsTopologicalAddGroup X] [SeparableSpace X]
    {S : Set X} (h : Hurewicz S) (hn : ¬ IsMeagre S) :
    ∃ d : ℕ → X, Function.Surjective (fun p : S × ℕ ↦ p.1.val + d p.2) := by
  refine ⟨fun n ↦ -denseSeq X n, fun x ↦ ?_⟩
  have hd : DenseRange (fun n ↦ x + denseSeq X n) :=
    (add_left_surjective x).denseRange.comp (denseRange_denseSeq X)
      (continuous_const.add continuous_id)
  obtain ⟨n, hx⟩ := hits_dense h hn hd
  exact ⟨(⟨_, hx⟩, n), add_neg_cancel_right x _⟩

/-- The Luzin Boolean group fails the Hurewicz property despite hereditary
Rothberger selection in all finite powers. -/
theorem not_hurewicz (h : continuum.{0} = ℵ₁) : ¬ Hurewicz (Space h) := by
  have := separable_cube
  let S : Set Cube := subgroup (rows h)
  have hL : IsLuzinSet S := (dense_luzin h).2
  have hn : ¬ IsMeagre S := by
    intro hm
    exact hL.not_countable (by simpa only [inter_self] using hL.countable_inter S hm)
  intro hh
  obtain ⟨d, hd⟩ := hurewicz_translates (S := S) hh hn
  have hc : #Cube ≤ #(Space h × ℕ) := mk_le_of_surjective hd
  rw [mk_prod, lift_uzero, lift_uzero, cardinality, mk_nat,
    mul_eq_left aleph0_lt_aleph_one.le aleph0_lt_aleph_one.le aleph0_ne_zero] at hc
  rw [mk_arrow, lift_uzero, lift_uzero, mk_fintype, ZMod.card, Nat.cast_ofNat, mk_index] at hc
  exact (cantor _).not_ge hc

end TopologyByExample.LuzinBoolean
