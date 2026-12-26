/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Traces.Words
public import TopologyByExample.Forcing.Capture.Frame.Configurations.Atomic

/-!
# Borel words from individual letter tests

A definable table of tests gives a word whenever each column is a
partition. In the more general case one can repair the table without
changing any column where a unique letter is selected.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureTraces

open TransitiveModel CaptureTraces CaptureVertices

open CaptureFrame PartitionForcing
open Capture.Trace (Alphabet)

variable {U V : Set ZFSet.{u}} [TransitiveModel U] [TransitiveModel V]
  {X m Y H : ZFSet.{u}} {P : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}

/-- Form a Borel word by assembling the unique allowed letter at each position. -/
theorem Words.of_letters (hx : X ∈ V) (hm : m ∈ ZFSet.omega) (hy : Y ∈ V) (hh : H ∈ V)
    (hs : H ⊆ ZFSet.prod ZFSet.omega Y) (hd : Definable3 V P)
    (hb : ∀ j ∈ ZFSet.omega, ∀ y, ZFSet.pair j y ∈ H → Test V X m (fun t ↦ P t j y))
    (hp : ∀ t ∈ tuples V X m, ∀ j ∈ ZFSet.omega, ∃! y, ZFSet.pair j y ∈ H ∧ P t j y) :
    ∃ F, Words V X m Y H F ∧ ∀ t ∈ tuples V X m, ∀ j ∈ ZFSet.omega,
      ∀ y, ZFSet.pair j y ∈ H → P t j y → apply (apply F t) j = y := by
  have hv := trans (omega_mem (M := V)) hm
  have ht := tuples_mem _ hx _ hv
  let R t j y := ZFSet.pair j y ∈ H ∧ P t j y
  have hr : Definable3 V R := by unfold R; zfdef [hd]
  have hr' : Definable2 V fun t f ↦ ∀ j ∈ ZFSet.omega, R t j (apply f j) := by
    zfdef [hr, def_app, app_mem]
  obtain ⟨F, hf, hff, he⟩ := exists_selector_of_definable ht (funsIn_mem omega_mem hy) hr'
    fun t ht' ↦ by
      have htv := trans ht ht'
      have hu : Definable2 V (R t) := by zfdef [hr]
      obtain ⟨g, hg, hgf, hg'⟩ := exists_selector_of_definable omega_mem hy hu fun j hj ↦ by
        obtain ⟨y, ha, -⟩ := hp _ ht' _ hj
        exact ⟨y, (ZFSet.pair_mem_prod.mp (hs ha.1)).2, ha⟩
      exact ⟨_, (mem_funsIn omega_mem hy).mpr ⟨hg, hgf⟩, hg'⟩
  refine ⟨_, ⟨hf, hff, fun t ht p h ↦ ?_, fun j hj y _ ↦ ?_⟩,
    fun t ht j hj y hy h ↦ (hp _ ht _ hj).unique (he _ ht _ hj) ⟨hy, h⟩⟩
  · have hg := ((mem_funsIn omega_mem hy).mp (apply_mem_codomain hff ht)).2
    obtain ⟨j, hj, y, -, rfl⟩ := ZFSet.mem_prod.mp (hg.1 h)
    rw [← apply_eq_of_mem (isFunction_of_isFunc hg) h]
    exact (he _ ht _ hj).1
  by_cases ha : ZFSet.pair j y ∈ H
  · refine (hb _ hj _ ha).of_iff fun t ht ↦
      ⟨fun h ↦ (hp _ ht _ hj).unique (he _ ht _ hj) ⟨ha, h⟩, fun h ↦ ?_⟩
    rw [← h]
    exact (he _ ht _ hj).2
  exact (Test.const hx hv False).of_iff fun t ht ↦
    ⟨False.elim, fun h ↦ ha (h ▸ (he _ ht _ hj).1)⟩

/-- Give ambiguous or empty columns a fixed default, leaving unambiguous
columns unchanged. The alphabet can come from an earlier model. -/
theorem Words.complete (hx : X ∈ V) (hm : m ∈ ZFSet.omega) (hu : U ⊆ V)
    (ha : Alphabet U Y H) (hd : Definable3 V P)
    (hb : ∀ j ∈ ZFSet.omega, ∀ y, ZFSet.pair j y ∈ H → Test V X m (fun t ↦ P t j y))
    (hp : ∀ t ∈ tuples V X m, ∀ j ∈ ZFSet.omega, ∃ y, ZFSet.pair j y ∈ H) :
    ∃ F, Words V X m Y H F ∧ ∀ t ∈ tuples V X m, ∀ j ∈ ZFSet.omega,
      ∀ y, ZFSet.pair j y ∈ H → P t j y →
      (∀ z, ZFSet.pair j z ∈ H → P t j z → z = y) → apply (apply F t) j = y := by
  have hv := trans (omega_mem (M := V)) hm
  have hy := hu ha.values
  have hh := hu ha.mem
  have hfix : Definable2 V fun j y ↦ ZFSet.pair j y ∈ H := by zfdef
  obtain ⟨d, hd', -, hdefault⟩ := exists_selector_of_definable (dom_mem hh) hy hfix fun j hj ↦ by
    obtain ⟨y, hy⟩ := mem_dom.mp hj
    exact ⟨_, (ZFSet.pair_mem_prod.mp (ha.sub hy)).2, hy⟩
  let A t j y := P t j y ∧ ¬ ∃ z ∈ Y, ZFSet.pair j z ∈ H ∧ P t j z ∧ z ≠ y
  let B t j := ∃ y ∈ Y, ZFSet.pair j y ∈ H ∧ A t j y
  let R t j y := A t j y ∨ ¬ B t j ∧ apply d j = y
  have had : Definable3 V A := by unfold A; zfdef [hd]
  have hbd : Definable2 V B := by unfold B; zfdef [had]
  have hrd : Definable3 V R := by unfold R; zfdef [had, hbd, def_app, app_mem]
  have inY {j y} (h : ZFSet.pair j y ∈ H) := (ZFSet.pair_mem_prod.mp (ha.sub h)).2
  have htest (j) (hj : j ∈ ZFSet.omega) (y) (hy : ZFSet.pair j y ∈ H) :
      Test V X m (fun t ↦ R t j y) := by
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hj
    have hex {Q : ZFSet.{u} → ZFSet.{u} → Prop}
        (h : ∀ z, ZFSet.pair (zfNat k) z ∈ H → Test V X m (Q z)) :
        Test V X m fun t ↦ ∃ z ∈ Y, ZFSet.pair (zfNat k) z ∈ H ∧ Q z t :=
      (finite_ex hx hv (ha.finite k) h).of_iff fun _ _ ↦
        ⟨fun ⟨z, hz, h⟩ ↦ ⟨_, inY hz, hz, h⟩, fun ⟨z, _, hz, h⟩ ↦ ⟨_, hz, h⟩⟩
    have hA (y) (hy : ZFSet.pair (zfNat k) y ∈ H) : Test V X m (fun t ↦ A t (zfNat k) y) :=
      (hb _ hj _ hy).and ((hex fun z hz ↦
        (hb _ hj _ hz).and (Test.const hx hv (z ≠ y)) hx hv).not hx hv) hx hv
    have hB : Test V X m (fun t ↦ B t (zfNat k)) := hex hA
    exact (hA _ hy).or ((hB.not hx hv).and (Test.const hx hv _) hx hv) hx hv
  have huni (t) (ht : t ∈ tuples V X m) (j) (hj : j ∈ ZFSet.omega) :
      ∃! y, ZFSet.pair j y ∈ H ∧ R t j y := by
    by_cases h : B t j
    · obtain ⟨y, _, hy, hA⟩ := h
      refine ⟨y, ⟨hy, .inl hA⟩, fun z hz ↦ ?_⟩
      have h' := hz.2.resolve_right fun hn ↦ hn.1 ⟨_, inY hy, hy, hA⟩
      exact Classical.byContradiction fun hn ↦ hA.2 ⟨_, inY hz.1, hz.1, h'.1, hn⟩
    exact ⟨_, ⟨hdefault j (mem_dom.mpr (hp _ ht _ hj)), .inr ⟨h, rfl⟩⟩,
      fun _ hz ↦ (hz.2.resolve_left fun he ↦ h ⟨_, inY hz.1, hz.1, he⟩).2.symm⟩
  obtain ⟨F, hf, he⟩ := Words.of_letters hx hm hy hh ha.sub hrd htest huni
  refine ⟨_, hf, fun t ht j hj y hy h hu ↦ he _ ht _ hj _ hy (.inl ⟨h, ?_⟩)⟩
  rintro ⟨z, -, hz, h, hn⟩
  exact hn (hu z hz h)

end TopologyByExample.Forcing.CaptureTraces
