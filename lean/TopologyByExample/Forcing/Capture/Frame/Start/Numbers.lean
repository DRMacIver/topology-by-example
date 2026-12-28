/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Base.Numbering
public import TopologyByExample.Forcing.Capture.Frame.Traces.Words
public import TopologyByExample.Forcing.Model.FunctionValues

/-!
# Numbering the letters in a Borel map

Number the letters separately at each position. This preserves Borel
measurability because each number has at most one preimage in that
position. The numerical bounds can come from a smaller model.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureStart

open TransitiveModel CaptureVertices CaptureTraces
open PartitionForcing
open Capture.Trace (Budget Alphabet)

variable {V : Set ZFSet.{u}} [TransitiveModel V] {X m Y H F D : ZFSet.{u}}
  {b : ℕ → ℕ} {R : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}

/-- Recode a Borel family of words into a prescribed numerical alphabet. -/
theorem number_words (hx : X ∈ V) (hm : m ∈ ZFSet.omega) (ha : Alphabet V Y H)
    (hf : Words V X m Y H F) (hr : Capture.Trace.Numbering V Y H b R)
    (hd : ∀ n : ℕ, ∀ k, Capture.Trace.row D (zfNat n) k ↔ k ∈ zfNat (b n)) :
    ∃ E, Words V X m ZFSet.omega D E ∧ ∀ t ∈ tuples V X m, ∀ j ∈ ZFSet.omega,
      R j (apply (apply F t) j) (apply (apply E t) j) := by
  have hv := trans (omega_mem (M := V)) hm
  have ht := tuples_mem _ hx _ hv
  have hω := omega_mem (M := V)
  have hF := hf.mem
  have hs (t) (ht : t ∈ tuples V X m) (j) (hj : j ∈ ZFSet.omega) :=
    apply_mem_codomain (hf.value ha.values ht) hj
  have hh : Definable2 V fun t g ↦ ∀ j ∈ ZFSet.omega,
      R j (apply (apply F t) j) (apply g j) := by
    zfdef [hr.defn]
  obtain ⟨E, he, hef, he'⟩ := exists_selector_of_definable ht (funsIn_mem hω hω) hh
    fun t ht' ↦ by
      have htv := trans ht ht'
      have hu : Definable2 V fun j k ↦ R j (apply (apply F t) j) k := by
        zfdef [hr.defn]
      obtain ⟨g, hg, hgf, he⟩ := exists_selector_of_definable hω hω hu fun j hj ↦
        hr.total _ hj _ (hs _ ht' _ hj)
          (hf.allowed _ ht' (pair_apply_mem_of_isFunc (hf.value ha.values ht') hj))
      exact ⟨_, (mem_funsIn hω hω).mpr ⟨hg, hgf⟩, he⟩
  refine ⟨_, ⟨he, hef, fun t ht p hp ↦ ?_, fun j hj k hk ↦ ?_⟩, he'⟩
  · have hg := ((mem_funsIn hω hω).mp (apply_mem_codomain hef ht)).2
    obtain ⟨j, hj, k, -, rfl⟩ := ZFSet.mem_prod.mp (hg.1 hp)
    rw [← apply_eq_of_mem (isFunction_of_isFunc hg) hp]
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hj
    exact (hd _ _).mpr (hr.bound _ _ _ (he' _ ht _ hj))
  by_cases h : ∃ y ∈ Y, R j y k
  · obtain ⟨y, hy, he⟩ := h
    refine (hf.fibres _ hj _ hy).of_iff fun t ht ↦ ?_
    have hh := he' _ ht _ hj
    exact ⟨fun eq ↦ hr.unique _ hj _ _ _ hh (eq.symm ▸ he),
      fun eq ↦ hr.inj _ hj _ _ _ (eq ▸ hh) he⟩
  exact (Test.const hx hv False).of_iff fun t ht ↦
    ⟨False.elim, fun eq ↦ h ⟨_, hs _ ht _ hj, eq ▸ he' _ ht _ hj⟩⟩

end TopologyByExample.Forcing.CaptureStart
