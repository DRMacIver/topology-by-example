/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FarRelationRows.Setting
public import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Promises

A promise is an uncountable family of pairs `(α, W)` such that some ultrafilter inside `W` contains
the set with number `α` of the decreasing sequence.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.FarRelationRows

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V] {R k B : ZFSet.{u}}
variable {A C F O W W' X δ ξ α β f g p : ZFSet.{u}}

/-- For uncountably many `α` the family `f` contains a pair `(α, W)` with the property `P`. -/
@[expose] def Often (V : Set ZFSet.{u}) [TransitiveModel V] (P : ZFSet.{u} → Prop)
    (f : ZFSet.{u}) : Prop :=
  ∀ γ ∈ aleph1In V, ∃ α ∈ aleph1In V, ∃ W ∈ reals V, ZFSet.pair α W ∈ f ∧ P W ∧ γ ∈ α

/-- A promise: an uncountable family of pairs `(α, W)` such that some ultrafilter inside `W`
contains the set with number `α` of the sequence. -/
@[expose] def IsPromise (V : Set ZFSet.{u}) [TransitiveModel V] (R k B f : ZFSet.{u}) : Prop :=
  (∀ α ∈ aleph1In V, ∀ W ∈ reals V, ZFSet.pair α W ∈ f →
    ∃ ξ ∈ aleph1In V, In k ξ (apply B α) ∧ Inside V R k ξ W) ∧ Often V (fun _ ↦ True) f

theorem Often.mono {P Q : ZFSet.{u} → Prop} (h : Often V P f)
    (hs : ∀ α W, W ∈ reals V → ZFSet.pair α W ∈ f → P W → ZFSet.pair α W ∈ g ∧ Q W) :
    Often V Q g := fun γ hγ ↦ by
  obtain ⟨α, hα, W, hW, h, hP, h'⟩ := h γ hγ
  obtain ⟨h1, h2⟩ := hs α W hW h hP
  exact ⟨α, hα, W, hW, h1, h2, h'⟩

theorem IsPromise.mono (hf : IsPromise V R k B f) (hs : g ⊆ f) (hg : Often V (fun _ ↦ True) g) :
    IsPromise V R k B g := ⟨fun α hα W hW h ↦ hf.1 α hα W hW (hs h), hg⟩

/-- For a definable property it is definable that it holds often. -/
theorem definable_often {P : ZFSet.{u} → ZFSet.{u} → Prop} (hP : Definable2 V P) :
    Definable2 V fun f x ↦ Often V (P x) f := by
  have h1 := aleph1In_mem (M := V)
  have h2 := reals_mem (V := V)
  unfold Often
  zfdef [hP]

theorem Setting.definable_isPromise (S : Setting V R k B) : Definable1 V (IsPromise V R k B) := by
  have h1 := aleph1In_mem (M := V)
  have h2 := reals_mem (V := V)
  have h3 := S.definable_inside
  have h4 := S.filt_mem
  have h5 := S.seq_mem
  have h6 := definable_apply h5
  have h7 : ∀ x ∈ V, apply B x ∈ V := fun x hx ↦ apply_mem h5 hx
  unfold IsPromise Often In
  zfdef [h3, h6]
  exact h7

end TopologyByExample.Forcing.FarRelationRows
