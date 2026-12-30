/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PiBases
public import TopologyByExample.Theorems.MonotoneContractionPairs
public import TopologyByExample.Theorems.LocalCountability
public import Mathlib.SetTheory.Cardinal.Continuum

/-!
# A Jones bound using local π-bases in spaces with the countable chain condition

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.JonesPiCharacter

noncomputable section

open Cardinal Sapirovskii

universe u
variable {X J : Type u} [TopologicalSpace X]

/-- Countably many members of a given family suffice to approximate an open
set at points where the family contains a local π-base. -/
theorem trace (hc : HasCountableChainCondition X) (e : J → X)
    (P : Set (Set X)) (ho : ∀ W ∈ P, IsOpen W)
    (hp : ∀ j U, IsOpen U → e j ∈ U → ∃ W ∈ P, W.Nonempty ∧ W ⊆ U)
    (he : (∅ : Set X) ∈ P) (U : Set X) (hu : IsOpen U) :
    ∃ f : ℕ → P, e ⁻¹' U ⊆ e ⁻¹' closure (⋃ n, (f n).val) ∧
      closure (⋃ n, (f n).val) ⊆ closure U := by
  let Q := {W : P // W.val ⊆ U}
  let q : Q := ⟨⟨∅, he⟩, empty_subset _⟩
  obtain ⟨S, hs, hd⟩ := MonotoneContraction.countable_dense (W := fun W : Q ↦ W.val.val) hc
    (fun W ↦ ho _ W.val.property)
  obtain ⟨g, hg⟩ := (hs.insert q).exists_eq_range (insert_nonempty _ _)
  refine ⟨fun n ↦ (g n).val, ?_,
    closure_mono (iUnion_subset fun n ↦ (g n).property)⟩
  intro j hj
  have hsub : (⋃ W ∈ S, W.val.val) ⊆ ⋃ n, (g n).val.val := by
    refine iUnion₂_subset fun W hw ↦ ?_
    obtain ⟨n, rfl⟩ := show W ∈ range g from hg ▸ mem_insert_of_mem _ hw
    exact subset_iUnion (fun n ↦ (g n).val.val) n
  apply mem_closure_iff.mpr
  intro V hv hjv
  obtain ⟨W, hw, ⟨x, hx⟩, hwu⟩ := hp j _ (hv.inter hu) ⟨hjv, hj⟩
  let w : Q := ⟨⟨W, hw⟩, hwu.trans inter_subset_right⟩
  exact mem_closure_iff.mp (closure_mono hsub (hd w hx)) _ hv (hwu hx).1

/-- On a continuum-sized set of points of countable π-character, at
most continuum many closed sets suffice to cover the trace of any given
open set from inside its closure. -/
theorem traces (hc : HasCountableChainCondition X) (e : J → X)
    (hJ : #J ≤ 𝔠) (hπ : ∀ j, ∃ B, IsLocalPiBase (e j) B ∧ B.Countable) :
    ∃ (T : Type u) (K : T → Set X), #T ≤ 𝔠 ∧ (∀ t, IsClosed (K t)) ∧
      ∀ U : Set X, IsOpen U → ∃ t, e ⁻¹' U ⊆ e ⁻¹' (K t) ∧ K t ⊆ closure U := by
  choose B hb hs using hπ
  let P := ⋃ j, B j
  have hcard : #P ≤ 𝔠 := (mk_iUnion_le B).trans ((mul_le_mul' hJ
    (ciSup_le' fun j ↦ (le_aleph0_iff_set_countable.mpr (hs j)).trans aleph0_le_continuum)).trans_eq
      continuum_mul_self)
  have ho (W : Set X) (hw : W ∈ P) : IsOpen W := by
    obtain ⟨j, hj⟩ := mem_iUnion.mp hw
    exact ((hb j).1 W hj).1
  let Q := insert (∅ : Set X) P
  have hq : #Q ≤ 𝔠 := mk_insert_le.trans ((add_le_add hcard
    (one_le_aleph0.trans aleph0_le_continuum)).trans_eq continuum_add_self)
  have bound : #(ℕ → Q) ≤ 𝔠 := by
    rw [mk_arrow, lift_uzero, mk_nat, lift_aleph0]
    refine (power_le_power_right hq).trans_eq ?_
    rw [← two_power_aleph0, ← Cardinal.power_mul, aleph0_mul_aleph0]
  refine ⟨ℕ → Q, fun f ↦ closure (⋃ n, (f n).val), bound, fun _ ↦ isClosed_closure,
    fun U hu ↦ trace hc e Q ?_ ?_ (mem_insert _ _) U hu⟩
  · exact fun W h ↦ (mem_insert_iff.mp h).elim (fun e ↦ e.symm ▸ isOpen_empty) (ho W)
  intro j V hv hx
  obtain ⟨W, hw, hwu⟩ := (hb j).2 V hv hx
  exact ⟨W, mem_insert_of_mem _ (mem_iUnion.mpr ⟨j, hw⟩), ((hb j).1 W hw).2, hwu⟩

/-- Restrict a large closed discrete set to continuum many points before
choosing local π-bases. -/
theorem restrict [hp : CountablePiCharacter X] (hc : HasCountableChainCondition X)
    (h : ∃ D : Set X, IsClosed D ∧ IsDiscrete D ∧ 𝔠 ≤ #D) :
    ∃ (I : Type u) (e : I → X) (T : Type u) (K : T → Set X), Function.Injective e ∧
      #I = 𝔠 ∧ #T ≤ #I ∧ (∀ A : Set I, IsClosed (e '' A)) ∧
      ∀ U : Set X, IsOpen U → ∃ t, e ⁻¹' U ⊆ e ⁻¹' (K t) ∧ K t ⊆ closure U := by
  obtain ⟨D, hd, hi, hj⟩ := h
  have := hi.to_subtype
  obtain ⟨J, hJ⟩ := le_mk_iff_exists_set.mp hj
  let e : J → X := fun j ↦ j.val.val
  have he : Function.Injective e := Subtype.val_injective.comp Subtype.val_injective
  have hcl (A : Set J) : IsClosed (e '' A) := by
    rw [show e = Subtype.val ∘ (Subtype.val : J → D) from rfl, image_comp]
    exact hd.isClosedMap_subtypeVal _ (isClosed_discrete _)
  obtain ⟨T, K, hb, _, ht⟩ := traces hc e hJ.le (fun j ↦ hp.out (e j))
  exact ⟨J, e, T, K, he, hJ, hb.trans hJ.ge, hcl, ht⟩

end

end TopologyByExample.JonesPiCharacter
