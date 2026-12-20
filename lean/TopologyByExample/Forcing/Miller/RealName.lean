/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Miller.Poset

/-!
# The Miller real as the union of generic stems

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- The name consists of the ground-model pairs in each condition's stem
attached to that condition. -/
def millerRealName (M : Set ZFSet.{u}) [TransitiveModel M] : ZFSet.{u} :=
  let F := finSeqs ZFSet.omega
  ZFSet.pairSep (fun σ T ↦ ∃ s ∈ T, IsMillerStem T s ∧ ∃ x ∈ s, σ = check F x)
    (dom (check F (ZFSet.sUnion F))) (millerP M)

theorem millerRealName_mem (M : Set ZFSet.{u}) [TransitiveModel M] : millerRealName M ∈ M := by
  have hF : finSeqs ZFSet.omega ∈ M := finSeqs_mem_of_mem omega_mem
  refine pairSep_mem ?_ (dom_mem (check_mem hF (sUnion_mem hF))) millerP_mem
  exact (DefinablePred.bex trans 1 ((DefinablePred.millerStem 2 0).and
    (DefinablePred.bex trans 0 ((definable2_check hF).reindex (fun | 0 => 0 | _ => 2)))))

theorem isName_millerRealName (M : Set ZFSet.{u}) [TransitiveModel M] :
    IsName (millerPoset M).P (millerRealName M) := by
  rw [isName_iff]
  intro p hp
  obtain ⟨σ, -, T, hT, rfl, s, -, -, x, -, rfl⟩ := ZFSet.mem_pairSep.mp hp
  exact ⟨_, T, rfl, hT, isName_check (millerPoset M).one_mem_P x⟩

variable {G : Set ZFSet.{u}} {x s T : ZFSet.{u}}

theorem mem_val_millerRealName (hG : IsGeneric (millerPoset M) G) :
    x ∈ val G (millerRealName M) ↔ ∃ T ∈ G, ∃ s, IsMillerStem T s ∧ x ∈ s := by
  have ho : finSeqs ZFSet.omega ∈ G := hG.one_mem
  rw [mem_val]
  constructor
  · rintro ⟨σ, T, hp, hT, rfl⟩
    obtain ⟨τ, -, U, -, he, s, -, hs, y, hy, rfl⟩ := ZFSet.mem_pairSep.mp hp
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    rw [val_check ho]
    exact ⟨T, hT, s, hs, hy⟩
  · rintro ⟨T, hT, s, hs, hx⟩
    have hP : T ∈ millerP M := hG.subset hT
    have hf := (mem_millerP.mp hP).2.1 hs.1
    refine ⟨check (finSeqs ZFSet.omega) x, T, ZFSet.mem_pairSep.mpr
      ⟨_, ?_, _, hP, rfl, s, hs.1, hs, x, hx, rfl⟩, hT, ?_⟩
    · exact mem_dom.mpr ⟨_, mem_check.mpr ⟨x, ZFSet.mem_sUnion.mpr ⟨s, hf, hx⟩, rfl⟩⟩
    · rw [val_check ho]

/-- Each generic condition's stem is an initial segment of the real. -/
theorem IsMillerStem.subset_real (hs : IsMillerStem T s) (hG : IsGeneric (millerPoset M) G)
    (hT : T ∈ G) : s ⊆ val G (millerRealName M) :=
  fun _ hx ↦ (mem_val_millerRealName hG).mpr ⟨T, hT, s, hs, hx⟩

end TopologyByExample.Forcing
