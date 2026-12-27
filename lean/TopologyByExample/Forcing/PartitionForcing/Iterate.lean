/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PartitionForcing.OneStepSlalom
public import TopologyByExample.Forcing.PartitionForcing.SlalomLimit
public import TopologyByExample.Forcing.ProperPreservation.Stages

/-!
# Iterations of finitely decisive posets

A countable support iteration whose iterands are finitely decisive has the slalom property at
every stage. We argue by induction on the stage.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.PartitionForcing

open TransitiveModel PPointLimit

variable {M : CTM.{u}} {κ : ZFSet.{u}} {S : CSIterSpec M κ}

theorem slalom_zero {h : ∅ ∈ insert κ κ} {G : Set ZFSet.{u}}
    (hG : IsGeneric (P S h) G) : Slalom M.carrier (M.extend _ hG).carrier := by
  refine slalom_of_hit hG fun c γ _ _ h1 X p D hD hp ↦ ?_
  have hDm := hD.mem
  have hpV : p ∈ M.carrier := trans (P S h).P_mem hp
  let Z := ZFSet.pairSep (fun n x ↦ ZFSet.pair p (ZFSet.pair n x) ∈ D) ZFSet.omega X
  have hi {n x} : ZFSet.pair n x ∈ Z ↔ ZFSet.pair p (ZFSet.pair n x) ∈ D := by
    constructor
    · intro h
      obtain ⟨_, -, _, -, heq, h⟩ := ZFSet.mem_pairSep.mp h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq
      exact h
    · intro h
      exact ZFSet.mem_pairSep.mpr ⟨_, (hD.sub _ _ _ h).2.1, _, (hD.sub _ _ _ h).2.2, rfl, h⟩
  refine ⟨p, .refl hp, Z, ⟨pairSep_mem (by zfdef) omega_mem hD.set, fun z hz ↦ ?_, fun n ↦ ?_⟩,
    fun n hn s hs ↦ ?_⟩
  · obtain ⟨n, hn, y, hy, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hn, hy⟩
  · have : (slice Z n).Subsingleton := fun x hx y hy ↦ hD.uniq _ _ _ _ (hi.mp hx) (hi.mp hy)
    exact (Set.encard_le_one_iff_subsingleton.mpr this).trans (by exact_mod_cast h1 n)
  · obtain ⟨t, ht, x, hx⟩ := hD.dense n hn s hs
    have : t = p := (stage_zero ht.mem_left).trans (stage_zero hp).symm
    exact ⟨t, ht, x, hx, hi.mpr (this ▸ hx)⟩

/-- **Slaloms in iterations.** Extensions by countable support iterations of finitely decisive
posets have the slalom property. -/
theorem slalom_iteration
    (hS : ∀ γ (hγ : γ ∈ κ) K (hK : IsGeneric (P S (ZFSet.mem_insert_of_mem κ hγ)) K),
      FinitelyDecisive (M.extend _ hK).carrier ((csIterStageQ M S hγ).eval hK)) :
    ∀ β (hβ : β ∈ insert κ κ) G (hG : IsGeneric (P S hβ) G),
      Slalom M.carrier (M.extend _ hG).carrier := by
  have hprop : CSIterAllProper M S := fun γ hγ K hK ↦ (hS γ hγ K hK).isProper
  refine stage_induction (fun _ _ hG ↦ slalom_zero hG) (fun γ hγ h ih J hJ ↦ ?_)
    (fun β hβ hne hl ih G hG ↦ slalom_limit hprop hne hl (fun k hk hk' ↦ ih k hk hk') hG) S
  obtain ⟨K, hK, H, hH, he⟩ := exists_split hγ h hJ
  rw [he]
  have := (M.extend _ hK).model
  exact Slalom.trans (W := (M.extend _ hK).carrier) (subset_genericExtension _ hK.one_mem) (ih K hK)
    ((hS γ hγ K hK).slalom hH)

end TopologyByExample.Forcing.PartitionForcing
