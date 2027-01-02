/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.SingularSplit.OrbitCode
import TopologyByExample.Forcing.Boolean.ChangeGround.Names
import TopologyByExample.Forcing.Model.Elements

/-!
# Parameters from a fixed earlier forcing

If the action fixes a complete suborder pointwise, every value in its
extension has a fixed name. A cylinder gap and an old trace bound can
both be transferred to the tail by the same truth argument.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.OpenProblems.CondensedTopology.SplitModel

open Forcing Forcing.TransitiveModel Filter
open Forcing.TreePoset (Uniform)

variable {M : CTM.{u}} {P R : ForcingPoset M.carrier} (A : Symmetries P)
  {G : Set ZFSet.{u}} {i : CompleteEmbedding R P} {σ s E D Y : ZFSet.{u}}

/-- Earlier parameters with a name fixed under every flip. -/
def Fixed (G : Set ZFSet.{u}) (x : ZFSet.{u}) : Prop :=
  ∃ τ ∈ M.carrier, IsName P.P τ ∧ val G τ = x ∧ ∀ n, (A.move n).autName τ = τ

/-- The earlier order is fixed pointwise in the symmetric forcing. -/
def Fixes (i : CompleteEmbedding R P) : Prop :=
  ∀ n, ∀ p ∈ R.P, apply (A.move n).fn (apply i.fn p) = apply i.fn p

theorem fixed_ground (hG : IsGeneric P G) (hs : s ∈ M.carrier) : Fixed A G s :=
  ⟨_, check_mem P.one_mem hs, isName_check P.one_mem_P _, val_check hG.one_mem _,
    fun n ↦ (A.move n).autName_check _⟩

theorem Fixes.names (h : Fixes A i) (n : ℕ) (σ : ZFSet.{u}) :
    (A.move n).autName (i.mapName σ) = i.mapName σ := by
  let e := (A.move n).toCompleteEmbedding
  have he : e.comp i = i := by
    refine CompleteEmbedding.ext fun p hp ↦ ?_
    rw [e.comp_apply i hp]
    exact h n p hp
  exact (i.mapName_comp e σ).symm.trans (congrArg (fun j ↦ j.mapName σ) he)

theorem Fixes.fixed (h : Fixes A i) (hG : IsGeneric P G)
    (hs : s ∈ (M.extend R (i.preimage_isGeneric hG)).carrier) : Fixed A G s := by
  obtain ⟨τ, hm, hn, rfl⟩ := hs
  exact ⟨_, i.mapName_mem hm, i.isName_mapName hn, i.val_mapName hn, fun n ↦ h.names A n τ⟩

/-- Any uniform property of three parameters persists eventually along the orbit. -/
theorem Symmetries.eventual_uniform
    {H : ∀ (V : Set ZFSet.{u}) [TransitiveModel V], (ℕ → ZFSet.{u}) → Prop}
    (hH : Uniform H) (hG : IsGeneric P G) (ρ : ℕ → P.Name)
    (h : H (M.extend P hG).carrier (fun j ↦ val G (ρ j).code)) :
    ∀ᶠ n in atTop, H (M.extend P hG).carrier (fun j ↦ A.orbit G (ρ j).code n) := by
  let V := (M.extend P hG).carrier
  have ht := (hH.choose_spec V _ (fun j ↦ (ρ j).mem_extend hG)).2 h
  have he := A.eventual_truth hG hH.choose (ρ := fun j ↦ (ρ j).code)
    (fun j ↦ (ρ j).mem) (fun j ↦ (ρ j).isName) ht
  filter_upwards [he] with n hn
  exact (hH.choose_spec V _ (fun j ↦
    ⟨_, (A.move n).autName_mem (ρ j).mem, (A.move n).isName_autName (ρ j).isName, rfl⟩)).1 hn

namespace TraceFamily

theorem eventually_covered (hG : IsGeneric P G) (hE : Fixed A G E) (hD : Fixed A G D)
    (hm : σ ∈ M.carrier) (hn : IsName P.P σ) (h : Covers E D (val G σ)) :
    ∀ᶠ n in atTop, Covers E D (A.orbit G σ n) := by
  obtain ⟨e, hem, hen, rfl, he⟩ := hE
  obtain ⟨d, hdm, hdn, rfl, hd⟩ := hD
  let ρ : ℕ → P.Name := fun | 0 => ⟨e, hem, hen⟩ | 1 => ⟨d, hdm, hdn⟩ | _ => ⟨σ, hm, hn⟩
  filter_upwards [A.eventual_uniform uniform_covers hG ρ h] with n ht
  change Covers (A.orbit G e n) (A.orbit G d n) (A.orbit G σ n) at ht
  unfold Symmetries.orbit at ht
  rwa [he, hd] at ht

theorem eventually_gap (hG : IsGeneric P G) (hm : σ ∈ M.carrier) (hn : IsName P.P σ)
    (hs : s ∈ rndBinSeqs) (h : Gap (val G σ) s) :
    ∀ᶠ n in atTop, Gap (A.orbit G σ n) s := by
  have hsM : s ∈ M.carrier := trans rndBinSeqs_mem hs
  let ρ : ℕ → P.Name := fun | 0 => ⟨σ, hm, hn⟩ | _ => P.checkName hsM
  have hv : Gap (val G (ρ 0).code) (val G (ρ 1).code) := by
    change Gap (val G σ) (val G (check P.one s))
    rwa [val_check hG.one_mem]
  filter_upwards [A.eventual_uniform uniform_gap hG ρ hv] with n ht
  change Gap (A.orbit G σ n) (val G ((A.move n).autName (check P.one s))) at ht
  rwa [(A.move n).autName_check, val_check hG.one_mem] at ht

theorem eventually_member (hG : IsGeneric P G) (hE : Fixed A G E) (hY : Fixed A G Y)
    (hm : σ ∈ M.carrier) (hn : IsName P.P σ)
    (h : val G σ ∈ family (M.extend P hG).carrier E Y) :
    ∀ᶠ n in atTop, A.orbit G σ n ∈ family (M.extend P hG).carrier E Y := by
  obtain ⟨e, hem, hen, rfl, he⟩ := hE
  obtain ⟨y, hym, hyn, rfl, hy⟩ := hY
  let ρ : ℕ → P.Name := fun | 0 => ⟨e, hem, hen⟩ | 1 => ⟨y, hym, hyn⟩ | _ => ⟨σ, hm, hn⟩
  filter_upwards [A.eventual_uniform uniform_member hG ρ h] with n ht
  change A.orbit G σ n ∈ family (M.extend P hG).carrier (A.orbit G e n) (A.orbit G y n) at ht
  unfold Symmetries.orbit at ht
  rwa [he, hy] at ht

end TraceFamily

end TopologyByExample.OpenProblems.CondensedTopology.SplitModel
