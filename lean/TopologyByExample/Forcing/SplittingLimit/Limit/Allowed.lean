/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.SplittingLimit.Frame.Single
public import TopologyByExample.Forcing.SplittingLimit.Limit.Setup
import TopologyByExample.Forcing.PartitionTight.Quotient

/-!
# The allowed extensions at a limit

Keep the current condition and insist that the restriction to the current stage
belongs to its generic filter. This family is available in the extended submodel
and can decide any finite pattern.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.SplittingLimit.AtLimit

open TransitiveModel CSIter FarRelationRows PPointLimit NoNewReals SplittingLimit.Frame

variable {M : CTM.{u}} {κ : ZFSet.{u}} {S : CSIterSpec M κ}
  {H J θ K N a c p q R : ZFSet.{u}} {ha : a ∈ insert κ κ} {hc : c ∈ κ}
  {G : Set ZFSet.{u}}

/-- Extensions of the current condition with the prescribed generic prefix. -/
def allowed (S : CSIterSpec M κ) (ha : a ∈ insert κ κ) (c p : ZFSet.{u}) (G : Set ZFSet.{u}) :=
  ZFSet.sep (fun q ↦ (csIterPoset M S ha).Le q p ∧ restrict q c ∈ G) (csIterPoset M S ha).P

theorem mem_allowed : q ∈ allowed S ha c p G ↔
    (csIterPoset M S ha).Le q p ∧ restrict q c ∈ G :=
  ZFSet.mem_sep.trans (and_iff_right_of_imp fun h ↦ h.1.mem_left)

theorem allowed_sub : allowed S ha c p G ⊆ (csIterPoset M S ha).P := ZFSet.sep_subset

theorem allowed_mem (h : Frame H J (csIterPoset M S ha) R θ K)
    (hG : IsGeneric (before S hc) G)
    (hN : Model (M.extend _ hG).carrier θ N) (hs : K ⊆ N)
    (hcK : c ∈ K) (hpK : p ∈ K) (hgN : genericSet (before S hc) G ∈ N) :
    allowed S ha c p G ∈ N := by
  refine hN.sep (hs h.conditions) ((PureDelta0.pair_mem 0 1 2).and
    (.bex 3 (pureDelta0_isRestrict 0 1 5)))
    [p, (csIterPoset M S ha).le, genericSet (before S hc) G, c]
    (by simp [hs hpK, hs h.order, hgN, hs hcK]) ?_
  intro r _
  exact and_congr_right fun _ ↦ ⟨fun ⟨s, h, he⟩ ↦ he ▸ (mem_genericSet hG.subset).mp h,
    fun h ↦ ⟨_, (mem_genericSet hG.subset).mpr h, rfl⟩⟩

theorem allowed_decides (h : Frame H J (csIterPoset M S ha) R θ K)
    (hca : c ⊆ a) (hG : IsGeneric (before S hc) G)
    (l : Extension M.carrier (M.extend _ hG).carrier) :
    Decides (l.oldPoset (csIterPoset M S ha)) R (allowed S ha c p G) := by
  unfold Decides Fixes
  rw [l.one, l.finite aleph1In_mem]
  intro q hq i hi s hs
  let F (r : ZFSet.{u}) := ∃ t ∈ finSubsetsIn M.carrier (aleph1In M.carrier), t ⊆ s ∧
    Fixes (csIterPoset M S ha) R r i (ZFSet.pair s t)
  have hF : Definable1 M.carrier F := by
    have := trans aleph1In_mem hi
    have := trans (finSubsetsIn_mem aleph1In_mem) hs
    unfold F
    zfdef [h.definable_fixes]
  obtain ⟨hle, hqG⟩ := mem_allowed.mp hq
  obtain ⟨r, hr, hrq, hh⟩ := PartitionTight.quot_dense (S := S) (hβ := ha) hca hG hF
    (PartitionTight.mem_quot.mpr ⟨hle.mem_left, hqG⟩) fun t ht ↦ by
      obtain ⟨u, _, hul, hu⟩ := fixes_extension ht.mem_left R i hs
      exact ⟨u, hul, hu⟩
  exact ⟨r, mem_allowed.mpr ⟨hrq.trans hle, (PartitionTight.mem_quot.mp hr).2⟩, hrq, hh⟩

end TopologyByExample.Forcing.SplittingLimit.AtLimit
