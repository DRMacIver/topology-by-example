/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FreeHechler.Family
public import TopologyByExample.Forcing.FreeNarrow.Projects
import TopologyByExample.Forcing.Capture.Iteration.Basic.GuideFormula
import TopologyByExample.Forcing.FormulaMeta.Tactic
import TopologyByExample.Forcing.FormulaMeta.Lib

/-!
# Presentations of the narrow orders

The levels are a set of pairs of natural numbers, hence fixed by an elementary bridge.
The same holds for the narrow sets carried by conditions in the common countable part.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Narrow

open TransitiveModel TreePoset Elementary Book CaptureFormula

local notation "ω" => ZFSet.omega

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
  {L R R' O e z K θ : ZFSet.{u}}

/-- A presentation records the levels, enumeration and domains of stems and promises. -/
@[expose] def Presentation (V : Set ZFSet.{u}) [TransitiveModel V] (R z : ZFSet.{u}) : Prop :=
  ∃ L ∈ V, ∃ e ∈ V, L ⊆ ZFSet.prod ω ω ∧
    z = ZFSet.pair (ZFSet.pair L e) (ZFSet.pair natSeqs (promises V L)) ∧
    IsCopy V ω natSeqs L R (aleph1In V) e

private theorem uniform_copy : Uniform.{u} fun V _ ρ ↦
    IsCopy V ω natSeqs (ρ 0) (ρ 1) (ρ 2) (ρ 3) := by
  have h : Uniform.{u} fun V _ ρ ↦
      (∀ i ∈ ρ 2, ∃ s ∈ natSeqs, ∃ Y ∈ V, IsNarrow ω natSeqs (ρ 0) Y ∧
        ZFSet.pair i (ZFSet.pair s Y) ∈ ρ 3) ∧
      (∀ s ∈ natSeqs, ∀ Y ∈ V, IsNarrow ω natSeqs (ρ 0) Y →
        ∃ i ∈ ρ 2, ZFSet.pair i (ZFSet.pair s Y) ∈ ρ 3) ∧
      (∀ z ∈ ω, z = ∅ → ZFSet.pair z (ZFSet.pair z z) ∈ ρ 3) ∧
      ∀ i ∈ ρ 2, ∀ j ∈ ρ 2, ∀ s ∈ natSeqs, ∀ t ∈ natSeqs,
        ∀ Y ∈ V, ∀ Z ∈ V, IsNarrow ω natSeqs (ρ 0) Y → IsNarrow ω natSeqs (ρ 0) Z →
          ZFSet.pair i (ZFSet.pair s Y) ∈ ρ 3 → ZFSet.pair j (ZFSet.pair t Z) ∈ ρ 3 →
            (ZFSet.pair i j ∈ ρ 1 ↔ NLe ω s Y t Z) := by
    unfold IsNarrow NLe natSeqs
    uform_auto [CaptureIteration.words_term]
  exact h.of_iff fun _ _ _ _ ↦
    ⟨fun ⟨a, b, c, d⟩ ↦ ⟨a, b, c, d⟩, fun ⟨a, b, c, d⟩ ↦ ⟨a, b, c, d⟩⟩

private theorem term_promises : Term.{u} fun V _ ρ ↦ promises V (ρ 0) := by
  refine Term.of_mem (fun _ _ _ h ↦ promises_mem (h 0)) ?_
  refine Uniform.of_iff (P := fun _ _ ρ ↦ IsNarrow ω natSeqs (ρ 1) (ρ 0))
    (by unfold IsNarrow natSeqs; uform_auto [CaptureIteration.words_term]) fun _ _ _ h ↦ ?_
  exact (mem_promises.trans (and_iff_right (h 0))).symm

private theorem uniform_presentation : Uniform.{u} fun V _ ρ ↦ Presentation V (ρ 1) (ρ 0) := by
  unfold Presentation natSeqs
  uform_auto [term_promises, uniform_copy, CaptureIteration.words_term]

private theorem incompatible (h : Presentation V R z) :
    ∃ i ∈ aleph1In V, HasIncompatible (aleph1In V) (fun k j ↦ ZFSet.pair k j ∈ R) i := by
  obtain ⟨_, -, e, -, -, -, h⟩ := h
  have h₀ := snoc_mem_finSeqs empty_mem_finSeqs_omega (zfNat_mem_omega 0)
  have h₁ := snoc_mem_finSeqs empty_mem_finSeqs_omega (zfNat_mem_omega 1)
  obtain ⟨i, hi, hI⟩ := h.surj _ h₀ _ (empty_mem V) isNarrow_empty
  obtain ⟨j, hj, hJ⟩ := h.surj _ h₁ _ (empty_mem V) isNarrow_empty
  refine ⟨i, hi, j, hj, ?_⟩
  rintro ⟨k, hk, hki, hkj⟩
  obtain ⟨t, ht, A, ha, ha', hK⟩ := h.total _ hk
  have ext (u v) (hv : v ∈ aleph1In V) (hu : u ∈ natSeqs)
      (he : ZFSet.pair v (ZFSet.pair u ∅) ∈ e) (hle : ZFSet.pair k v ∈ R) :=
    ((h.le_iff _ hk _ hv _ ht _ hu _ ha _ (empty_mem V) ha' isNarrow_empty hK he).mp hle).1
  exact Nat.zero_ne_one (zfNat_injective ((finSeqs_isFunction ht).2 _ _ _
    (ext _ _ hi h₀ hI hki (mem_snoc.mpr (.inl rfl)))
    (ext _ _ hj h₁ hJ hkj (mem_snoc.mpr (.inl rfl)))))

private theorem fixed_levels (b : ElemBridge V W θ K) (hk : L ∈ K) (hl : L ⊆ ZFSet.prod ω ω) :
    b.map L = L := by
  have hc := isCountableIn_of_subset (b.source.inside hk) (prod_mem omega_mem omega_mem) hl
    (isCountableIn_prod omega_mem omega_mem isCountableIn_omega isCountableIn_omega)
  refine b.fixed_countable hk hc fun x hx ↦ ?_
  obtain ⟨i, hi, j, hj, rfl⟩ := ZFSet.mem_prod.mp (hl hx)
  rw [b.pair (b.source.omega_sub hi) (b.source.omega_sub hj), b.fixed_omega hi, b.fixed_omega hj]

/-- Copies of the orders avoiding narrow sets admit paired generic filters. -/
def family : PresentationFamily.{u} where
  holds := Presentation
  uniform := uniform_presentation
  incompatible := incompatible
  stem h _ hi := by
    obtain ⟨L, hl, e, he, -, rfl, h⟩ := h
    obtain ⟨t, ht, hc⟩ := h.code hi
    exact ⟨t, trans natSeqs_mem ht, L, hl, e, he, _, natSeqs_mem, _, promises_mem hl, rfl, ht, hc⟩
  projects {V W _ _ θ K R R' z} b hk ho _ hfix hfs hr hr' hpre hpre' hz h h' := by
    obtain ⟨L, hl, e, he, hsub, rfl, h⟩ := h
    obtain ⟨ha, hp⟩ := hk.unpair hz
    obtain ⟨hlk, hek⟩ := hk.unpair ha
    obtain ⟨hF, hP⟩ := hk.unpair hp
    rw [b.pair ha hp, b.pair hlk hek, b.pair hF hP, fixed_levels b hlk hsub] at h' ⊢
    obtain ⟨_, hl', _, he', -, eq, h'⟩ := h'
    simp only [ZFSet.pair_inj] at eq
    obtain ⟨⟨rfl, rfl⟩, hF', hP'⟩ := eq
    rw [← ho] at h'
    have hs : K ∩ aleph1In V ⊆ aleph1In V := fun _ hi ↦ (ZFSet.mem_inter.mp hi).2
    have how : aleph1In V ∈ W := by rw [ho]; exact aleph1In_mem
    have agree (i) (hi : i ∈ K ∩ aleph1In V) :
        ∃ s Y, Code V L e i s Y ∧ Code W L (b.map e) i s Y := by
      obtain ⟨s, -, Y, hy, hc, hc'⟩ := read_code b hF hP hek
        (ZFSet.mem_inter.mp hi).1 (hfix _ hi) (h.code (hs hi))
      obtain ⟨hyv, hys, -⟩ := mem_promises.mp hc.2.1
      have heq := b.fixed_countable hy
        (isCountableIn_of_subset hyv omega_mem hys isCountableIn_omega)
        fun _ hj ↦ b.fixed_omega (hys hj)
      rw [hF', hP', hfs _ hc.1, heq] at hc'
      exact ⟨s, Y, hc, hc'⟩
    refine ⟨Match V W L e (b.map e), projects h h' hl he hr aleph1In_mem hpre hs agree, ?_, ?_, ?_⟩
    · have symm : flip (Match V W L e (b.map e)) = Match W V L (b.map e) e :=
        funext fun _ ↦ funext fun _ ↦ propext
          ⟨fun ⟨s, Y, Z, a, c⟩ ↦ ⟨s, Z, Y, c, a⟩, fun ⟨s, Y, Z, a, c⟩ ↦ ⟨s, Z, Y, c, a⟩⟩
      rw [symm]
      refine projects h' h hl' he' hr' how hpre' hs fun i hi ↦ ?_
      obtain ⟨s, Y, a, c⟩ := agree i hi
      exact ⟨s, Y, c, a⟩
    · intro i hi
      obtain ⟨s, ht, Y, hy, hc⟩ := h.code hi
      obtain ⟨j, hj, hc'⟩ := h'.surj _ ht _ (empty_mem W) isNarrow_empty
      exact ⟨j, hj, s, Y, ∅, ⟨ht, hy, hc⟩, ht, mem_promises.mpr ⟨empty_mem W, isNarrow_empty⟩, hc'⟩
    · intro i s hi hi'
      rw [hF', hP'] at hi'
      obtain ⟨Y, hy, ht, hc⟩ := read_stem hi
      obtain ⟨Z, hz, _, hc'⟩ := read_stem hi'
      exact ⟨s, Y, Z, ⟨ht, hy, hc⟩, ht, hz, hc'⟩

/-- Package a copy as a presentation using its given enumeration. -/
theorem present (hl : L ∈ V) (hs : L ⊆ ZFSet.prod ω ω)
    (h : ∃ e ∈ V, IsCopy V ω natSeqs L R (aleph1In V) e) : ∃ z ∈ V, family.holds V R z := by
  obtain ⟨e, he, h⟩ := h
  exact ⟨_, pair_mem (pair_mem hl he) (pair_mem natSeqs_mem (promises_mem hl)),
    L, hl, e, he, hs, rfl, h⟩

end TopologyByExample.Forcing.Narrow
