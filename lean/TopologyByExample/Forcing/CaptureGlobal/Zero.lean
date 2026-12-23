/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureWords.Bounds

/-!
# Reading the lower word at the empty cut

An iteration at the empty cut has only its top condition.
Thus each Borel word name at this cut can be evaluated in the
ground model.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWords

open TransitiveModel CaptureTraces CaptureStart CaptureBorel CaptureLists
open CaptureIteration CaptureIteration.Plan CaptureEvents CapturePatterns
open PartitionForcing
open Filter (atTop)
open Capture.Trace (Alphabet Budget)
open CaptureVertices (def_app app_mem graph)

variable {M : CTM.{u}} {C : Plan M.carrier} {R : Requirement.{u}}
  {X Y H S A B U Z L E D F T m n p q r z t x y a b i j k l s u v w d f : ZFSet.{u}}
  {G K W : Set ZFSet.{u}} {I : C.Iter f i} {I₀ : C.Iter f ∅} {J : C.Iter f j} {c : ℕ → ℕ}

/-- The trivial forcing adds no sets. -/
theorem zero_sub (hg : IsGeneric I₀.poset G) : (M.extend _ hg).carrier ⊆ M.carrier := by
  have he : genericSet I₀.poset G = I₀.poset.P := by
    ext z
    rw [mem_genericSet hg.subset]
    exact ⟨fun h ↦ hg.subset h, fun h ↦ (zero_trivial I₀ _ h).symm ▸ hg.one_mem⟩
  refine genericExtension_subset_of_mem _ hg.subset (Set.Subset.refl _) ?_
  rw [he]
  exact I₀.poset.P_mem

/-- At the empty cut each name reads a ground Borel word. -/
theorem zero_word (hx : X ∈ M.carrier) (hm : m ∈ ZFSet.omega) (ha : Alphabet M.carrier Y H)
    (he : Names I₀.poset X m H E) :
    ∃ F, Words M.carrier X m Y H F ∧ ∀ t ∈ tuples M.carrier X m,
      ∀ j ∈ ZFSet.omega, ∀ y, ZFSet.pair j y ∈ H →
        CaptureEvents.Forces I₀.poset (apply E (ZFSet.pair j y)) ∅ t →
          apply (apply F t) j = y := by
  obtain ⟨G, hg, -⟩ := exists_generic M I₀.poset I₀.poset.one_mem_P
  have heq (A t : ZFSet.{u}) : Happens A G t ↔ At A ∅ t := by
    refine ⟨fun ⟨p, hp, h⟩ ↦ ?_, fun h ↦ ⟨_, hg.one_mem, h⟩⟩
    rwa [zero_trivial I₀ _ (hg.subset hp)] at h
  have hv := trans (omega_mem (M := M.carrier)) hm
  have ht := tuples_mem _ hx _ hv
  have hY := ha.values
  have hH := ha.mem
  have hE := he.mem
  have hω := omega_mem (M := M.carrier)
  let R t j y := ZFSet.pair j y ∈ H ∧ At (apply E (ZFSet.pair j y)) ∅ t
  have hd : Definable3 M.carrier R := by unfold R; zfdef [def_at, def_app, app_mem]
  have hu (t) (ht : t ∈ tuples M.carrier X m) (j) (hj : j ∈ ZFSet.omega) :
      ∃! y, R t j y := by
    unfold R
    simp only [← heq]
    exact he.reads _ hg _ ht _ hj
  have hh : Definable2 M.carrier fun t f ↦ ∀ j ∈ ZFSet.omega, R t j (apply f j) := by
    zfdef [hd, def_app, app_mem]
  obtain ⟨F, hf, hff, hf'⟩ := exists_selector_of_definable ht (funsIn_mem hω hY) hh
    fun t ht' ↦ by
      have htv := trans ht ht'
      have hu' : Definable2 M.carrier (R t) := by zfdef [hd]
      obtain ⟨g, hg, hgf, hg'⟩ := exists_selector_of_definable hω hY hu' fun j hj ↦ by
        obtain ⟨y, hy, -⟩ := hu _ ht' _ hj
        exact ⟨y, (ZFSet.pair_mem_prod.mp (ha.sub hy.1)).2, hy⟩
      exact ⟨_, (mem_funsIn hω hY).mpr ⟨hg, hgf⟩, hg'⟩
  refine ⟨_, ⟨hf, hff, fun t ht p hp ↦ ?_, fun j hj y _ ↦ ?_⟩,
    fun t ht' j hj y hy h ↦ ?_⟩
  · have hg := ((mem_funsIn hω hY).mp (apply_mem_codomain hff ht)).2
    obtain ⟨j, hj, y, -, rfl⟩ := ZFSet.mem_prod.mp (hg.1 hp)
    rw [← apply_eq_of_mem (isFunction_of_isFunc hg) hp]
    exact (hf' _ ht _ hj).1
  · by_cases hy : ZFSet.pair j y ∈ H
    · have hv : M.carrier ⊆ (M.extend _ hg).carrier := subset_genericExtension _ hg.one_mem
      have ht := CaptureSucc.test_up (zero_sub hg) (hv hx) hm ((he.borel _ hy).happens hx hm hg)
      refine ht.of_iff fun t ht ↦ ⟨fun h ↦ (hu _ ht _ hj).unique (hf' _ ht _ hj)
        ⟨hy, (heq _ _).mp h⟩, fun h ↦ ?_⟩
      rw [← h]
      exact (heq _ _).mpr (hf' _ ht _ hj).2
    exact (Test.const hx hv False).of_iff fun t ht ↦
      ⟨False.elim, fun h ↦ hy (h ▸ (hf' _ ht _ hj).1)⟩
  exact (hu _ ht' _ hj).unique (hf' _ ht' _ hj)
    ⟨hy, (heq _ _).mp (h.truth (he.borel _ hy).mem (trans ht ht') hg hg.one_mem)⟩

end TopologyByExample.Forcing.CaptureWords
