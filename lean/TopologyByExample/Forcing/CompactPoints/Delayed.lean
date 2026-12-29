/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CompactPoints.Schedule
public import TopologyByExample.Forcing.CreatureTower.Assembly
import all TopologyByExample.Forcing.CompactPoints.Books

/-!
# A tower after five reserved stages

Use the odd stages after the reservations for the tower. Delay a book
whose entries occur cofinally at odd stages by five. Each delayed entry
then occurs at an unreserved even stage immediately after a tower stage.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.CompactPoints

open TransitiveModel ProperIteration FarRelationRows CreatureTower
open PartitionForcing (small_mem)
open BoundedQSet (tasks)

variable {M : CTM.{u}}

/-- The odd stages after the five reserved stages at each limit. -/
def towerStages (M : CTM.{u}) := freeStages M \ evens (aleph2In M.carrier)

theorem towerStages_mem : towerStages M ∈ M.carrier :=
  sdiff_mem freeStages_mem (evens_mem aleph2In_mem)

/-- All tower stages are unreserved. -/
theorem isFree_of_mem_towerStages {β : ZFSet.{u}} (h : β ∈ towerStages M) : IsFree M β :=
  (ZFSet.mem_sep.mp (ZFSet.mem_sdiff.mp h).1).2

/-- Tower stages occur cofinally below each limit, including the length
of the whole iteration. -/
theorem towerStages_cofinal {γ : ZFSet.{u}} (hγ : γ ⊆ aleph2In M.carrier)
    (hl : ∀ k ∈ γ, insert k k ∈ γ) (c : ZFSet.{u}) (hc : c ∈ γ) :
    ∃ ξ ∈ γ, ξ ∈ towerStages M ∧ c ∈ ξ := by
  have h1 := hl _ hc
  have h2 := hl _ h1
  have h3 := hl _ h2
  have h4 := hl _ h3
  have h5 := hl _ h4
  have h6 := hl _ h5
  have hs {x : ZFSet.{u}} (h : c ∈ x) : c ∈ insert x x := ZFSet.mem_insert_of_mem _ h
  have h5c := hs (hs (hs (hs (ZFSet.mem_insert c c))))
  have h := isFree_of_five (hγ h2) rfl (hγ h3) (hγ h4) rfl (hγ h5)
  by_cases he : zfSucc (zfSucc (zfSucc (zfSucc (zfSucc c)))) ∈ evens (aleph2In M.carrier)
  · exact ⟨_, h6, ZFSet.mem_sdiff.mpr ⟨ZFSet.mem_sep.mpr ⟨hγ h6,
      isFree_of_five (hγ h3) rfl (hγ h4) (hγ h5) rfl (hγ h6)⟩,
      fun ho ↦ (succ_mem_evens (hγ h5) (hγ h6)).mp ho he⟩, hs h5c⟩
  · exact ⟨_, h5, ZFSet.mem_sdiff.mpr ⟨ZFSet.mem_sep.mpr ⟨hγ h5, h⟩, he⟩, h5c⟩

/-- Delay the bookkeeping entries by five stages. The resulting partial
function is only defined at unreserved stages following tower stages. -/
theorem exists_delayed (hGCH : GCHIn M.carrier) :
    ∃ b ∈ M.carrier, FollowsTower M (towerStages M) b ∧ LateOutside M (towerStages M) b ∧
      ∀ β x, ZFSet.pair β x ∈ b → IsFree M β := by
  obtain ⟨b, hb, hbf, hbs⟩ := exists_oddBook hGCH
  have hκ := aleph2In_mem (M := M.carrier)
  have hT := towerStages_mem (M := M)
  have hF := freeStages_mem (M := M)
  let R (β x : ZFSet.{u}) := β ∈ freeStages M ∧
    (∃ δ ∈ towerStages M, β = insert δ δ) ∧
      ∃ γ ∈ aleph2In M.carrier, Fifth β γ ∧ ZFSet.pair γ x ∈ b
  let t := ZFSet.pairSep R (aleph2In M.carrier) (PartitionForcing.Small M.carrier)
  have ht : t ∈ M.carrier := pairSep_mem (by unfold R Fifth Last; zfdef) hκ small_mem
  have hm {β x : ZFSet.{u}} : ZFSet.pair β x ∈ t ↔
      β ∈ aleph2In M.carrier ∧ x ∈ PartitionForcing.Small M.carrier ∧ R β x := pair_mem_pairSep
  refine ⟨t, ht, ⟨⟨fun z hz ↦ ?_, fun β x y hx hy ↦ ?_⟩, fun β _ _ ht ↦ ?_⟩,
    fun x hx α hα ↦ ?_, fun β x h ↦ (ZFSet.mem_sep.mp (hm.mp h).2.2.1).2⟩
  · obtain ⟨β, -, x, -, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ⟨β, x, rfl⟩
  · obtain ⟨-, -, -, -, γ, -, h, hx⟩ := hm.mp hx
    obtain ⟨-, -, -, -, γ', -, h', hy⟩ := hm.mp hy
    obtain rfl := h.unique h'
    exact (isFunction_of_isFunc hbf).2 _ _ _ hx hy
  · obtain ⟨-, x, -, hx, -⟩ := ZFSet.mem_sep.mp ht
    exact (hm.mp hx).2.2.2.1
  · obtain ⟨γ, hγ, hαγ, ho, hγx⟩ := hbs x hx α hα
    obtain ⟨η, -, rfl, -⟩ := exists_pred hγ ho
    have h1 := insert_self_mem_aleph2In hγ
    have h2 := insert_self_mem_aleph2In h1
    have h3 := insert_self_mem_aleph2In h2
    have h4 := insert_self_mem_aleph2In h3
    have h5 := insert_self_mem_aleph2In h4
    have hsub {t : ZFSet.{u}} (h : α ⊆ t) : α ⊆ insert t t :=
      fun _ hx ↦ ZFSet.mem_insert_of_mem _ (h hx)
    have he1 := (succ_mem_evens hγ h1).mpr ho
    have ho2 := fun h ↦ (succ_mem_evens h1 h2).mp h he1
    have he3 := (succ_mem_evens h2 h3).mpr ho2
    have ho4 := fun h ↦ (succ_mem_evens h3 h4).mp h he3
    have he5 := (succ_mem_evens h4 h5).mpr ho4
    refine ⟨_, h5, hsub (hsub (hsub (hsub (hsub hαγ)))),
      fun h ↦ (ZFSet.mem_sdiff.mp h).2 he5, hm.mpr ⟨h5, hx, ZFSet.mem_sep.mpr
        ⟨h5, isFree_of_five h2 rfl h3 h4 rfl h5⟩, ⟨_, ZFSet.mem_sdiff.mpr ⟨ZFSet.mem_sep.mpr
          ⟨h4, isFree_of_five h1 rfl h2 h3 rfl h4⟩, ho4⟩, rfl⟩, _, hγ, fifth_succ _ rfl rfl, hγx⟩⟩

end TopologyByExample.Forcing.CompactPoints
