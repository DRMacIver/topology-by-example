/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.Projection

/-!
# The stationary generic selection

The generic union records a relation on the fixed tree. Its
possibilities form a stationary set over each cone, both immediately
and after any proper tail.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.TreePromises

open TransitiveModel ProperIteration ENS

variable {V : Set ZFSet.{u}} [TransitiveModel V]

open CoherentTree SouslinPair PPointLimit PartitionTight

namespace BranchLadder

variable (B : BranchLadder V)
  {s t d r i j p q a b x y z w u v e f α β γ δ : ZFSet.{u}}

open TreeTrace

/-- Each cone has stationarily many ordinals with a sufficiently long label. -/
def Rich : Prop := ∀ r ∈ B.T, IsStationaryIn V (ZFSet.sep
  (fun i ↦ ∃ s ∈ B.T, r ⊆ s ∧ i ⊆ dom s ∧ ZFSet.pair s i ∈ B.X) (aleph1In V))

/-- Marking the height in a given cone. -/
theorem marks (h : B.Thick) (hd : B.Rich) (hr : r ∈ B.T) :
    ClubNames.Marks B.poset (fun i p ↦ ∃ s ∈ B.T, r ⊆ s ∧ ZFSet.pair s i ∈ B.X ∧
      ZFSet.pair s i ∈ p) := by
  intro p hp l hl
  obtain ⟨θ, K, H, hδ, hk⟩ := stationary_model (hd r hr)
    (p :: B.poset.P :: clubsIn V :: B.changes :: B.lengths :: l) (by
      simp only [List.mem_cons, forall_eq_or_imp]
      exact ⟨trans B.poset.P_mem hp, B.poset.P_mem, clubsIn_mem, B.changes_mem, B.lengths_mem, hl⟩)
  simp only [List.mem_cons, forall_eq_or_imp] at hk
  obtain ⟨hpk, hP, hc, hg, hh, hk⟩ := hk
  obtain ⟨-, s, hs, hrs, hle, hx⟩ := ZFSet.mem_sep.mp hδ
  obtain ⟨q, hqp, hq, hm⟩ := B.insert_height h H ⟨hP, hc, hg, hh⟩ hp hpk hx hle
  refine ⟨_, _, H, hk, q, hqp, ⟨hqp.mem_left, ?_⟩, s, hs, hrs, hx, hq⟩
  intro D hD hsub hden t htq
  obtain ⟨w, hw, hwk, hqw⟩ := hm _ hD hsub hden
  exact ⟨w, ZFSet.mem_inter.mpr ⟨hw, hwk⟩, .of_le (htq.trans hqw)⟩

/-- Positive entries in the union of the generic filter. -/
def recorded (G : Set ZFSet.{u}) := ZFSet.sep (fun x ↦ ∃ p ∈ G, x ∈ p) B.X

/-- Membership in the selection. -/
theorem mem_recorded {G : Set ZFSet.{u}} :
    x ∈ B.recorded G ↔ x ∈ B.X ∧ ∃ p ∈ G, x ∈ p := ZFSet.mem_sep

variable {M : CTM.{u}} (C : BranchLadder M.carrier) {G : Set ZFSet.{u}}
  (hg : IsGeneric C.poset G)

include hg

/-- The generic selection belongs to the extension. -/
theorem recorded_mem : C.recorded G ∈ (M.extend C.poset hg).carrier := by
  have := (M.extend C.poset hg).model
  have ht : C.X ∈ (M.extend C.poset hg).carrier :=
    subset_genericExtension C.poset hg.one_mem C.points
  have hv : genericSet C.poset G ∈ (M.extend C.poset hg).carrier :=
    genericSet_mem_genericExtension _ hg.toIsFilter
  suffices he : C.recorded G = ZFSet.sep (fun x ↦ ∃ p ∈ genericSet C.poset G, x ∈ p) C.X by
    rw [he]
    exact sep_mem_of_definable (by zfdef) ht
  ext x
  simp only [mem_recorded, ZFSet.mem_sep, mem_genericSet hg.subset]

/-- In the promise extension all subcones have stationary projections. -/
theorem frequent (h : C.Thick) (hd : C.Rich) (b : ZFSet.{u}) :
    Frequent (M.extend C.poset hg).carrier C.T (C.recorded G) b := by
  have := M.model
  intro r hr _
  rw [proper_preserves_aleph1 M C.poset C.proper hg]
  have ht := C.tree
  have hx := C.points
  have hv := trans ht hr
  refine ClubNames.stationary hg C.proper (by zfdef) (C.marks h hd hr) ZFSet.sep_subset ?_
  rintro i hi q hq ⟨s, hs, hrs, hx, hiq⟩
  exact ZFSet.mem_sep.mpr ⟨hi, s, hs, hrs, s, hs, fun _ h ↦ h,
    C.mem_recorded.mpr ⟨hx, q, hq, hiq⟩⟩

/-- The tree belongs to the promise extension. -/
theorem tree_mem : C.T ∈ (M.extend C.poset hg).carrier :=
  subset_genericExtension C.poset hg.one_mem C.tree

/-- In the tree extension the recorded ordinals on the branch form a stationary set. -/
theorem stationary (h : C.Thick) (hd : C.Rich) {H : Set ZFSet.{u}}
    (hh : IsGeneric (b3SouslinTreePoset C.T (C.tree_mem hg) (C.souslin_extension hg)) H) :
    IsStationaryIn ((M.extend C.poset hg).extend _ hh).carrier
      (traceOf (aleph1In M.carrier) (C.recorded G) H) := by
  have hs := TreeTrace.stationary (C.tree_mem hg) (C.souslin_extension hg) hh
    (C.recorded_mem hg) hh.one_mem (C.frequent hg h hd _)
  rwa [proper_preserves_aleph1 M C.poset C.proper hg] at hs

end BranchLadder

end TopologyByExample.Forcing.TreePromises
