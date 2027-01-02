/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module


import TopologyByExample.Forcing.PartitionForcing.Definability
public import TopologyByExample.Forcing.Model.ChoiceRecursion
public import TopologyByExample.Forcing.Cardinals.Countable

/-!
# Reflecting infinite paths into a transitive model

Prune a graph on a set in the model by discarding nodes that lack a successor
of some prescribed colour. Iterate until the sequence of subsets repeats.
A collection of nodes satisfying the extension property survives all rounds
even if the collection is external to the model. The model can therefore
choose paths through these nodes' starting points.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.UniversalBaire

open TransitiveModel


variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {X : ZFSet.{u}} {R : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}

/-- Every externally witnessed family with successors of each colour is contained
in such a family in the model. -/
theorem internal_successors (hX : X ∈ V) (hr : Definable3 V R)
    (C : ZFSet.{u} → Prop) (hc : ∀ x, C x → x ∈ X)
    (hs : ∀ x, C x → ∀ j ∈ ZFSet.omega, ∃ y, C y ∧ R j x y) :
    ∃ Y ∈ V, Y ⊆ X ∧ (∀ x, C x → x ∈ Y) ∧
      ∀ x ∈ Y, ∀ j ∈ ZFSet.omega, ∃ y ∈ Y, R j x y := by
  have hw : ZFSet.omega.{u} ∈ V := omega_mem
  have hp := powersetIn_mem hX
  obtain ⟨κ, hk, ho, hn⟩ := exists_ordinal_not_hasInjectionIn hp
  let Good (α r x : ZFSet.{u}) := ∀ β ∈ α, ∀ j ∈ ZFSet.omega, ∃ y ∈ apply r β, R j x y
  let Step (α r Y : ZFSet.{u}) := ∀ x ∈ X, x ∈ Y ↔ Good α r x
  have hstep : Definable3 V Step := by unfold Step Good; zfdef [hr]
  have hx : X ∈ powersetIn V X := (mem_powersetIn hX).mpr ⟨hX, fun _ h ↦ h⟩
  obtain ⟨f, hf, h⟩ := exists_ord_seq_of_step hk ho hp hx hstep
    (fun α hα r hrv _ _ ↦ by
      have hαv := trans hk hα
      have hy : ZFSet.sep (Good α r) X ∈ V :=
        sep_mem_of_definable (by unfold Good; zfdef [hr]) hX
      refine ⟨_, (mem_powersetIn hX).mpr ⟨hy, ZFSet.sep_subset⟩, fun x hx ↦ ?_⟩
      exact ⟨fun hg ↦ (ZFSet.mem_sep.mp hg).2, fun hg ↦ ZFSet.mem_sep.mpr ⟨hx, hg⟩⟩)
  obtain ⟨hfv, hff⟩ := (mem_funsIn hk hp).mp hf
  have hsub {α} (hα : α ∈ κ) : apply f α ⊆ X :=
    ((mem_powersetIn hX).mp (apply_mem_codomain hff hα)).2
  have he (α) (hα : α ∈ κ) (x) (hx : x ∈ X) : x ∈ apply f α ↔ Good α f x := by
    rw [h α hα x hx]
    refine forall₂_congr fun β hβ ↦ ?_
    rw [apply_restrict (isFunction_of_isFunc hff)
      ((dom_eq_of_isFunc hff).symm ▸ ho.mem_trans hβ hα) hβ]
  have hsurv (α) (hα : α ∈ κ) : ∀ x, C x → x ∈ apply f α := by
    induction α using ZFSet.mem_wf.induction with
    | h α ih =>
      intro x hx
      refine (he α hα x (hc x hx)).mpr fun β hβ j hj ↦ ?_
      obtain ⟨y, hy, hr⟩ := hs x hx j hj
      exact ⟨y, ih β hβ (ho.mem_trans hβ hα) y hy, hr⟩
  obtain ⟨α, hα, β, hβ, hαβ, heq⟩ : ∃ α ∈ κ, ∃ β ∈ κ, α ∈ β ∧ apply f α = apply f β := by
    by_contra hn'
    refine hn ⟨f, hfv, hff, fun α hα β hβ y _ h₁ h₂ ↦ ?_⟩
    have heq := (apply_eq_of_mem (isFunction_of_isFunc hff) h₁).trans
      (apply_eq_of_mem (isFunction_of_isFunc hff) h₂).symm
    rcases (ho.mem hα).mem_trichotomous (ho.mem hβ) with hl | he | hl
    · exact (hn' ⟨α, hα, β, hβ, hl, heq⟩).elim
    · exact he
    exact (hn' ⟨β, hβ, α, hα, hl, heq.symm⟩).elim
  refine ⟨_, apply_mem hfv (trans hk hα), hsub hα, hsurv α hα, fun x hx j hj ↦ ?_⟩
  exact (he β hβ x (hsub hα hx)).mp (heq ▸ hx) α hαβ j hj

/-- Dependent choice inside the model from a possibly external family of nodes. -/
theorem internal_path (hX : X ∈ V) (hr : Definable3 V R)
    (C : ZFSet.{u} → Prop) (hc : ∀ x, C x → x ∈ X)
    (hs : ∀ x, C x → ∀ j ∈ ZFSet.omega, ∃ y, C y ∧ R j x y) {a : ZFSet.{u}} (ha : C a) :
    ∃ f ∈ V, ZFSet.IsFunc ZFSet.omega X f ∧ apply f ∅ = a ∧
      ∀ j ∈ ZFSet.omega, R j (apply f j) (apply f (insert j j)) := by
  obtain ⟨Y, hy, hsub, hc, h⟩ := internal_successors hX hr C hc hs
  obtain ⟨f, hf, hff, h0, hr⟩ := exists_sequence_of_definable hy (hc a ha) hr
    (fun j hj x hx ↦ h x hx j hj)
  refine ⟨f, hf, ⟨fun z hz ↦ ?_, hff.2⟩, h0, hr⟩
  obtain ⟨i, hi, y, hy, rfl⟩ := ZFSet.mem_prod.mp (hff.1 hz)
  exact ZFSet.pair_mem_prod.mpr ⟨hi, hsub hy⟩

end TopologyByExample.Forcing.UniversalBaire
