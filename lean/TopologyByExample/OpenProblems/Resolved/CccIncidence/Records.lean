/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module


public import TopologyByExample.OpenProblems.Resolved.CccIncidence.Discrete

/-!
# Records for the simultaneous space forcing

A record consists of basic sets D, a closed row relation F, and a
choice of a sequence of inner tests at each row. We can enumerate
all records even when CH fails. Under CH each space of interest has
a record.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.ENS

open TransitiveModel ProperIteration

variable {V : Set ZFSet.{u}} [TransitiveModel V]
namespace BasicSpace

variable {D A B U W K S F H E a c f g x y w α β γ δ κ : ZFSet.{u}}

open SpaceData

/-- Possible bases on the point ordinal. -/
def bases (V : Set ZFSet.{u}) [TransitiveModel V] := powersetIn V (sections V)

/-- Possible row relations. -/
def filters (V : Set ZFSet.{u}) [TransitiveModel V] :=
  powersetIn V (ZFSet.prod (aleph1In V) (aleph1In V))

/-- Possible sequences of open sets. -/
def sequences (V : Set ZFSet.{u}) [TransitiveModel V] :=
  powersetIn V (ZFSet.prod ZFSet.omega (sections V))

/-- Possible tables of inner sequences. -/
def choices (V : Set ZFSet.{u}) [TransitiveModel V] :=
  powersetIn V (ZFSet.prod (aleph1In V) (sequences V))

/-- Bases are bounded by an internal set. -/
theorem bases_mem : bases V ∈ V := powersetIn_mem sections_mem

/-- Row relations are bounded by an internal set. -/
theorem filters_mem : filters V ∈ V := powersetIn_mem (prod_mem aleph1In_mem aleph1In_mem)

/-- Sequences are bounded by an internal set. -/
theorem sequences_mem : sequences V ∈ V := powersetIn_mem (prod_mem omega_mem sections_mem)

/-- Choices of sequences are bounded by an internal set. -/
theorem choices_mem : choices V ∈ V := powersetIn_mem (prod_mem aleph1In_mem sequences_mem)

/-- All the local laws needed of one record. -/
def Good (V : Set ZFSet.{u}) [TransitiveModel V] (D F H : ZFSet.{u}) : Prop :=
  Cores (aleph1In V) D F ∧ Refines D ∧ Selection V D ∧ Decides V D F ∧
    ZFSet.IsFunc (aleph1In V) (sequences V) H ∧
      ∀ β ∈ aleph1In V, ∀ c ∈ sequences V, ZFSet.pair β c ∈ H → Converges (aleph1In V) D F β c

/-- A record with specified fields. -/
def Record (V : Set ZFSet.{u}) [TransitiveModel V] (r : ZFSet.{u}) : Prop :=
  ∃ D ∈ bases V, ∃ F ∈ filters V, ∃ H ∈ choices V,
    r = ZFSet.pair D (ZFSet.pair F H) ∧ Good V D F H

/-- Membership of a point set in a base gives its domain and internality. -/
theorem basic_mem (hd : D ∈ bases V) (hu : U ∈ D) : U ∈ sections V :=
  ((mem_powersetIn sections_mem).mp hd).2 hu

/-- A good record provides a convergent sequence at each row. -/
theorem Good.at_row (h : Good V D F H) (hb : β ∈ aleph1In V) :
    Converges (aleph1In V) D F β (apply H β) := by
  have hf := h.2.2.2.2.1
  exact h.2.2.2.2.2 _ hb _ (apply_mem_codomain hf hb) (edge hf hb)

/-- A good record specifies a unique basic set for every stage and number. -/
theorem Good.open_mem (h : Good V D F H) (hb : β ∈ aleph1In V) (hn : x ∈ ZFSet.omega) :
    apply (apply H β) x ∈ D := apply_mem_codomain (h.at_row hb).1 hn

/-- Construct a record for a given basic space. -/
theorem record (h : BasicSpace V D) (hd : D ∈ V) (hc : CHIn V) :
    D ∈ bases V ∧ ∃ F ∈ filters V, ∃ H ∈ choices V, Good V D F H := by
  obtain ⟨F, hf, hF, ht⟩ := h.exists_cores hd hc
  have h1 : aleph1In V ∈ V := aleph1In_mem
  have hv := trans filters_mem hf
  have hw : ZFSet.omega ∈ V := omega_mem
  have hd' : D ∈ bases V := (mem_powersetIn sections_mem).mpr ⟨hd, fun U hu ↦
    (mem_powersetIn h1).mpr ⟨trans hd hu, h.subset U hu⟩⟩
  have hr : Definable2 V (Converges (aleph1In V) D F) := by
    unfold Converges
    zfdef
  obtain ⟨H, hm, hfun, hs⟩ := exists_selector_of_definable h1 sequences_mem hr fun β hb ↦ by
    obtain ⟨c, hc, hs⟩ := converges hF h.selection hd hv hb
    obtain ⟨hcv, hsub⟩ := (mem_powersetIn (prod_mem hw hd)).mp hc
    refine ⟨c, (mem_powersetIn (prod_mem hw sections_mem)).mpr ⟨hcv, fun t hh ↦ ?_⟩, hs⟩
    obtain ⟨n, hn, U, hu, rfl⟩ := ZFSet.mem_prod.mp (hsub hh)
    exact ZFSet.pair_mem_prod.mpr ⟨hn, basic_mem hd' hu⟩
  refine ⟨hd', F, hf, H, (mem_powersetIn (prod_mem h1 sequences_mem)).mpr ⟨hm, hfun.1⟩,
    hF, h.refine, h.selection, ht, hfun, fun β hb c _ he ↦ ?_⟩
  rw [← apply_eq_of_mem (isFunction_of_isFunc hfun) he]
  exact hs _ hb

end BasicSpace

end TopologyByExample.Forcing.ENS
