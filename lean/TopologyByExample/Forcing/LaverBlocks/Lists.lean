/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Laver.AgreementSlalom
public import TopologyByExample.Forcing.LaverBlocks.Blocks
import TopologyByExample.Forcing.Definability.Choice
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Reading a slalom one coordinate at a time

A Laver tree can be refined so that every immediate successor of a node
above the stem decides the list at the level of that node. The bound on
the size of the lists depends only on the level.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.LaverBlocks

open TransitiveModel AgreementSlalom

variable {M : Set ZFSet.{u}} [TransitiveModel M] {T S s Z w τ : ZFSet.{u}}

/-- A list of the required width, with its deciding condition. -/
def ListAt (M : Set ZFSet.{u}) [TransitiveModel M] (Z w V n k a : ZFSet.{u}) : Prop :=
  HasInjectionIn M a (apply w n) ∧ ZFSet.pair n (ZFSet.pair V (ZFSet.pair k a)) ∈ Z

/-- A decision in a condition containing the cone at a child. -/
def Label (M : Set ZFSet.{u}) [TransitiveModel M] (Z w S t k a : ZFSet.{u}) : Prop :=
  snoc t k ∈ S ∧ ∃ V ∈ laverP M,
    (∀ v ∈ S, v ⊆ snoc t k ∨ snoc t k ⊆ v → v ∈ V) ∧ ListAt M Z w V (dom t) k a

/-- Every child extending the stem has an assigned list. -/
def ReadsLists (M : Set ZFSet.{u}) [TransitiveModel M] (Z w S s : ZFSet.{u}) : Prop :=
  ∀ t ∈ S, s ⊆ t → ∀ k ∈ ZFSet.omega, snoc t k ∈ S →
    ∃ a ∈ powersetIn M ZFSet.omega, Label M Z w S t k a

theorem def_label (hZ : Z ∈ M) (hw : w ∈ M) (hS : S ∈ M) :
    Definable3 M (Label M Z w S) := by
  have hp : laverP M ∈ M := laverP_mem
  unfold Label ListAt snoc HasInjectionIn IsInjection
  zfdef

/-- Pure decision of the last entry of the stem, when there is one. -/
private def Last (M : Set ZFSet.{u}) [TransitiveModel M] (Z w T V : ZFSet.{u}) : Prop :=
  ∀ v ∈ V, (laverPoset M).Le V T ∧ IsLaverStem V v →
    ∀ t ∈ T, ∀ k ∈ ZFSet.omega, snoc t k = v →
      ∃ a ∈ powersetIn M ZFSet.omega, ListAt M Z w V (dom t) k a

private theorem def_last (hZ : Z ∈ M) (hw : w ∈ M) (hT : IsLaverTree M T) :
    Definable1 M (Last M Z w T) := by
  have ht := hT.1
  have h := definable2_laver_le_stem hT
  have hp : powersetIn M ZFSet.omega ∈ M := powersetIn_mem omega_mem
  unfold Last ListAt snoc HasInjectionIn IsInjection
  zfdef [h]

/-- Fusion of the pure decisions. -/
theorem read_lists (hτ : τ ∈ M) (hw : w ∈ omegaFunsIn M)
    (h : ∀ U, (laverPoset M).Le U T → Refinable M τ w U)
    (hT : IsLaverTree M T) (hs : IsLaverStem T s) :
    ∃ S, (laverPoset M).Le S T ∧ IsLaverStem S s ∧ ReadsLists M (decisions M τ) w S s := by
  have hd := def_last (decisions_mem hτ) (mem_omegaFunsIn.mp hw).1 hT
  have hstep (U) (hu : (laverPoset M).Le U T) (u) (hsu : IsLaverStem U u) :
      ∃ V, (laverPoset M).Le V U ∧ IsLaverStem V u ∧ Last M (decisions M τ) w T V := by
    by_cases he : ∃ t ∈ T, ∃ k ∈ ZFSet.omega, snoc t k = u
    · obtain ⟨t, ht, k, hk, rfl⟩ := he
      obtain ⟨V, hv, hvs, a, ha, hd⟩ := decide_in_stem hτ hw h hu hsu
        (finSeqs_dom_mem_omega (hT.2.1 ht)) hk (mem_snoc.mpr (.inl rfl))
      refine ⟨V, hv, hvs, fun v _ hv' r _ l _ hl ↦ ?_⟩
      obtain ⟨he, rfl⟩ := dom_eq_and_eq_of_snoc_eq
        (hl.trans (hv'.2.unique (laverPoset_le_iff.mp hv).1.2.1 hvs))
      rw [he]
      exact ⟨a, ha, hd⟩
    refine ⟨U, (laverPoset M).le_refl U hu.mem_left, hsu, fun v _ hv t ht k hk he' ↦ ?_⟩
    exact (he ⟨t, ht, k, hk, he'.trans (hv.2.unique (laverPoset_le_iff.mp hu).1.2.1 hsu)⟩).elim
  obtain ⟨S, hST, hs', hf⟩ := laver_pure_fusion hT hs _ hd hstep
  refine ⟨S, hST, hs', fun t ht hst k hk hkt ↦ ?_⟩
  obtain ⟨V, hv, hvs, hl, hsub⟩ := hf _ hkt (fun _ hx ↦ subset_snoc t k (hst hx))
  obtain ⟨a, ha, hla⟩ := hl _ hvs.1 ⟨hv, hvs⟩ t ((laverPoset_le_iff.mp hST).2.2 ht) k hk rfl
  exact ⟨a, ha, hkt, V, hv.mem_left, fun _ hx hc ↦ hsub (ZFSet.mem_sep.mpr ⟨hx, hc⟩), hla⟩

end TopologyByExample.Forcing.LaverBlocks
