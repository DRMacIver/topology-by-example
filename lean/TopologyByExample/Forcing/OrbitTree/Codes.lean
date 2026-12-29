/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.OrbitTree.Tree
public import TopologyByExample.Forcing.OrbitTree.Basic
import TopologyByExample.Forcing.Souslin.Poset
import TopologyByExample.Forcing.Cardinals.CountableCovers
import TopologyByExample.Forcing.Definability.Choice
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Coding a tree by successor ordinals

Give each node a distinct successor code. Decode all unused indices, including
zero, as the root. A flip can then act on labels by a genuine permutation that
fixes zero, even if the root has many names.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.OrbitTree

open TransitiveModel SouslinPair

/-- The successor code determined by an injection `c`. -/
def code (c t : ZFSet.{u}) : ZFSet.{u} := insert (apply c t) (apply c t)

/-- Injective coding and total decoding, with a default value for unused labels. -/
structure Labels (V : Set ZFSet.{u}) [TransitiveModel V] (T c e : ZFSet.{u}) : Prop where
  nodes : T ∈ V
  binary : ∀ {s}, s ∈ T → Bin (dom s) s
  closed : ∀ {t g}, t ∈ T → {x | x ∈ g}.Finite → flip g t ∈ T
  coding : c ∈ V
  inj : IsInjection T (aleph1In V) c
  decoding : e ∈ V
  func : ZFSet.IsFunc (aleph1In V) T e
  dec : ∀ t ∈ T, apply e (code c t) = t
  unused : ∀ i ∈ aleph1In V, (∀ t ∈ T, i ≠ code c t) → apply e i = ∅

variable {V : Set ZFSet.{u}} [TransitiveModel V] {T c e i k s t : ZFSet.{u}}

theorem zero_not_code (c t : ZFSet.{u}) : ∅ ≠ code c t := by
  intro h
  apply ZFSet.notMem_empty (apply c t)
  rw [h]
  exact ZFSet.mem_insert _ _

theorem exists_labels (ht : T ∈ V) (h0 : ∅ ∈ T)
    (hb : ∀ {s}, s ∈ T → Bin (dom s) s)
    (hflip : ∀ {t g}, t ∈ T → {x | x ∈ g}.Finite → flip g t ∈ T)
    (hin : HasInjectionIn V T (aleph1In V)) : ∃ c e, Labels V T c e := by
  obtain ⟨c, hv, hi⟩ := hin
  have h1 := aleph1In_mem (M := V)
  have hu {s t} (hs : s ∈ T) (ht : t ∈ T) (he : code c s = code c t) : s = t :=
    hi.apply_inj hs ht (eq_of_insert_self_eq he)
  let P (i x : ZFSet.{u}) := (∀ t ∈ T, i = code c t → x = t) ∧
    ((∀ t ∈ T, i ≠ code c t) → x = ∅)
  have hp (i) (_ : i ∈ aleph1In V) : ∃ x ∈ T, P i x := by
    by_cases he : ∃ t ∈ T, i = code c t
    · obtain ⟨t, ht, rfl⟩ := he
      exact ⟨_, ht, fun _ h h' ↦ hu ht h h', fun h ↦ (h _ ht rfl).elim⟩
    exact ⟨_, h0, fun t ht hh ↦ (he ⟨t, ht, hh⟩).elim, fun _ ↦ rfl⟩
  obtain ⟨e, he, hf, hd⟩ := exists_selector_of_definable h1 ht (P := P)
    (by unfold P code; zfdef) hp
  exact ⟨c, e, ht, hb, hflip, hv, hi, he, hf, fun t ht ↦ (hd _ (succ_mem_aleph1
    (apply_mem_codomain hi.1 ht))).1 _ ht rfl, fun i hi ↦ (hd i hi).2⟩

/-- Pull the tree order back to all condition labels. -/
def order (W e : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.pairSep (fun i k ↦ apply e k ⊆ apply e i) W W

theorem pair_order {W : ZFSet.{u}} : ZFSet.pair i k ∈ order W e ↔
    i ∈ W ∧ k ∈ W ∧ apply e k ⊆ apply e i := pair_mem_pairSep

namespace Labels

variable (h : Labels V T c e)
include h

theorem code_mem (ht : t ∈ T) : code c t ∈ aleph1In V :=
  succ_mem_aleph1 (apply_mem_codomain h.inj.1 ht)

theorem top : apply e ∅ = ∅ :=
  h.unused _ (omega_subset_aleph1In ZFSet.omega_zero) fun t _ ↦ zero_not_code c t

theorem order_mem : order (aleph1In V) e ∈ V := by
  have he := h.decoding
  exact pairSep_mem (by zfdef) aleph1In_mem aleph1In_mem

end Labels

/-- A labelling of a merging Souslin tree. -/
structure Codes (V : Set ZFSet.{u}) [TransitiveModel V] (T c e : ZFSet.{u}) : Prop
    extends Merging V T, Labels V T c e

theorem Merging.exists_codes (h : Merging V T) (hc : CHIn V) : ∃ c e, Codes V T c e := by
  have ht := h.mem
  have h0 := empty_mem_souslinTree h.tree
  have hin : HasInjectionIn V T (aleph1In V) := hasInjectionIn_trans ht binSeqsIn_mem
    aleph1In_mem (hasInjectionIn_of_subset ht fun x hx ↦ mem_binSeqsIn.mpr
      ⟨trans ht hx, _, h.level hx⟩) (hasInjectionIn_binSeqsIn_aleph1 hc)
  obtain ⟨c, e, l⟩ := exists_labels ht h0 (fun hu ↦ (h.level hu).2)
    (fun hu ↦ h.flip_finite hu) hin
  exact ⟨c, e, h, l⟩

namespace Codes

variable (h : Codes V T c e)
include h

theorem isCountablePreorder : StageRule.IsCountablePreorder V (order (aleph1In V) e) := by
  refine ⟨fun _ hi ↦ pair_order.mpr ⟨hi, hi, fun _ h ↦ h⟩,
    fun _ hi ↦ pair_order.mpr ⟨hi, omega_subset_aleph1In ZFSet.omega_zero, ?_⟩,
    fun _ hi _ _ _ hk h₁ h₂ ↦ pair_order.mpr ⟨hi, hk,
      fun _ hp ↦ (pair_order.mp h₁).2.2 ((pair_order.mp h₂).2.2 hp)⟩, ?_⟩
  · rw [h.top]
    exact ZFSet.empty_subset _
  intro A ha hs hn
  let C := ZFSet.sep (fun t ↦ ∃ i ∈ A, apply e i = t) T
  have he := h.decoding
  have hc : C ∈ V := sep_mem_of_definable (by zfdef) h.mem
  have hu {i k} (hi : i ∈ A) (hk : k ∈ A) (hki : apply e i ⊆ apply e k) : i = k := by
    by_contra hne
    exact hn i hi k hk hne ⟨k, hs hk, pair_order.mpr ⟨hs hk, hs hi, hki⟩,
      pair_order.mpr ⟨hs hk, hs hk, fun _ h ↦ h⟩⟩
  have hcc : IsCountableIn V C := by
    refine h.tree.2.2.2.2.2 C hc ZFSet.sep_subset ?_
    intro t ht u hu' hne htu
    obtain ⟨-, i, hi, rfl⟩ := ZFSet.mem_sep.mp ht
    obtain ⟨-, k, hk, rfl⟩ := ZFSet.mem_sep.mp hu'
    exact hne (congrArg _ (hu hi hk htu))
  refine isCountableIn_of_injective ha hc hcc (R := fun t i ↦ apply e i = t) (by zfdef)
    (fun i hi ↦ ⟨_, ZFSet.mem_sep.mpr ⟨apply_mem_codomain h.func (hs hi), i, hi, rfl⟩, rfl⟩) ?_
  intro t _ i hi k hk he₁ he₂
  exact hu hi hk ((he₁.trans he₂.symm) ▸ fun _ h ↦ h)

end Codes

end TopologyByExample.Forcing.OrbitTree
