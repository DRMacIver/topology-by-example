/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Base.Positive
public import TopologyByExample.Forcing.Capture.Frame.Base.Stored

/-!
# Packing countably many binary tests into one

Use a natural number to identify a test in the family, then give a
parameter to that test. A parameter without such a representation
gives the full set of letters. This also applies to tests imposing
additional requirements before they are known to form a scheme.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Capture.Trace

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V] {S B I b e i D : ZFSet.{u}}
  {R : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}

/-- A single test containing exactly the rows of the given family, allowing
extra rows containing all letters. -/
structure Packs (S I b : ZFSet.{u}) (R : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop) : Prop where
  /-- Every required row occurs. -/
  covers : ∀ i ∈ I, ∀ t ∈ S, ∃ u ∈ S, ∀ z ∈ S, row b u z ↔ R i t z
  /-- Each resulting row is full or a single input row. -/
  rows : ∀ u ∈ S, (∀ z ∈ S, row b u z) ∨ ∃ i ∈ I, ∃ t ∈ S, ∀ z ∈ S, row b u z ↔ R i t z

theorem Packs.refines (h : Packs S I b R) (hd : D ⊆ S) (hi : i ∈ I) :
    Refines S (row b) (R i) D := by
  intro t ht
  obtain ⟨u, hu, he⟩ := h.covers _ hi _ ht
  exact ⟨_, hu, fun _ hz ↦ (he _ (hd hz)).mp⟩

/-- A property of rows inherited by supersets is preserved by packing. -/
theorem Packs.preserve (h : Packs S I b R) {W : (ZFSet.{u} → Prop) → Prop}
    (h₀ : W fun _ ↦ True) (hm : ∀ ⦃P Q⦄, W P → (∀ z ∈ S, P z → Q z) → W Q)
    (hw : ∀ i ∈ I, ∀ t ∈ S, W (R i t)) : ∀ u ∈ S, W (row b u) := by
  intro u hu
  rcases h.rows u hu with ht | ⟨i, hi, t, ht, he⟩
  · exact hm h₀ fun _ hz _ ↦ ht _ hz
  exact hm (hw _ hi _ ht) fun _ hz ↦ (he _ hz).mpr

namespace Stored

private def fails (S e : ZFSet.{u}) (R : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop)
    (i w : ZFSet.{u}) :=
  ∃ n ∈ ZFSet.omega, ZFSet.pair i n ∈ e ∧ ∃ t ∈ S, ∃ z ∈ S,
    w = ZFSet.pair (ZFSet.pair n t) z ∧ ¬ R i t z

private theorem fails_test (a : Algebra S B) (hR : Binary S B (R i)) (hi : i ∈ I)
    (he : ZFSet.IsFunc I ZFSet.omega e) : Test S B (fails S e R i) := by
  obtain ⟨n, hn, hu⟩ := he.2 i hi
  have hh := (ZFSet.pair_mem_prod.mp (he.1 hn)).2
  have hn' := a.nat hh
  have ht : Unary S B fun w ↦ ∃ t ∈ S, ∃ z ∈ S,
      w = ZFSet.pair (ZFSet.pair n t) z ∧ ¬ R i t z := by trace_def a [hR]
  refine ht.test.of_iff fun _ _ ↦ ⟨fun h ↦ ⟨n, hh, hn, h⟩, ?_⟩
  rintro ⟨j, _, hj, h⟩
  exact hu j hj ▸ h

/-- Pack an internal countable family of tests, preserving their individual rows. -/
theorem pack (hs : Stored V S B) (a : Algebra S B) (hI : I ∈ V) (hc : IsCountableIn V I)
    (hd : Definable3 V R) (hR : ∀ i ∈ I, Binary S B (R i)) : ∃ b ∈ B, Packs S I b R := by
  obtain ⟨e, he, hf, hinj⟩ := hc
  have hS := hs.domain
  have hω := omega_mem (M := V)
  have hx : Definable2 V (fails S e R) := by unfold fails; zfdef [hd]
  let b := ZFSet.sep (fun w ↦ ¬ ∃ i ∈ I, fails S e R i w) S
  have hb : b ∈ B := a.neg (hs.union hI ⟨e, he, hf, hinj⟩ hx
    fun i hi ↦ fails_test a (hR i hi) hi hf)
  have heq {i n t z} (hi : i ∈ I) (hn : ZFSet.pair i n ∈ e) (ht : t ∈ S) (hz : z ∈ S) :
      row b (ZFSet.pair n t) z ↔ R i t z := by
    have hh := (ZFSet.pair_mem_prod.mp (hf.1 hn)).2
    rw [row, ZFSet.mem_sep, and_iff_right (a.pair (a.pair (a.nat hh) ht) hz)]
    constructor
    · intro h
      by_contra h'
      exact h ⟨i, hi, n, hh, hn, t, ht, z, hz, rfl, h'⟩
    rintro h ⟨j, hj, m, _, hm, u, _, w, _, he, h'⟩
    obtain ⟨hu, rfl⟩ := ZFSet.pair_inj.mp he
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hu
    exact h' (hinj _ hi _ hj _ hh hn hm ▸ h)
  refine ⟨b, hb, ?_, ?_⟩
  · intro i hi t ht
    obtain ⟨n, hn, _⟩ := hf.2 i hi
    exact ⟨_, a.pair (a.nat (ZFSet.pair_mem_prod.mp (hf.1 hn)).2) ht,
      fun _ hz ↦ heq hi hn ht hz⟩
  intro u hu
  by_cases h : ∃ i ∈ I, ∃ n ∈ ZFSet.omega, ZFSet.pair i n ∈ e ∧ ∃ t ∈ S, u = ZFSet.pair n t
  · obtain ⟨i, hi, _, _, hn, t, ht, rfl⟩ := h
    exact .inr ⟨i, hi, t, ht, fun _ hz ↦ heq hi hn ht hz⟩
  refine .inl fun z hz ↦ ZFSet.mem_sep.mpr ⟨a.pair hu hz, ?_⟩
  rintro ⟨i, hi, n, hn, he, t, ht, _, _, eq, _⟩
  exact h ⟨i, hi, n, hn, he, t, ht, (ZFSet.pair_inj.mp eq).1⟩

end Stored

end TopologyByExample.Forcing.Capture.Trace
