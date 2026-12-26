/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Rank.Thin
public import TopologyByExample.Forcing.PPoint.Recursion

/-!
# Iterating a definable operator through the countable ordinals

Each approximation collects all conclusions of earlier steps. Taking
a union, even for predicates on conditions, is deliberate. This way a
point in the approximation always has a strictly earlier witness. The
operator itself may take a regular open hull before testing its input.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureRank

open TransitiveModel CaptureVertices CaptureTraces

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
  {I X m n l f g t A B C D σ α β γ : ZFSet.{u}}
  {R : ZFSet.{u} → ZFSet.{u} → Prop}

variable {T H s : ZFSet.{u}} {F : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}

/-- A countable-ordinal chain of sets of pairs, with the second argument of
each pair treated as a parameter by the operator. -/
structure Chain (V : Set ZFSet.{u}) [TransitiveModel V] (I T : ZFSet.{u})
    (F : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop) (H : ZFSet.{u}) : Prop where
  /-- The indices. -/
  indices : I ∈ V
  /-- The parameter domain. -/
  params : T ∈ V
  /-- Definability of the step. -/
  step : Definable3 V F
  /-- Membership of the sequence. -/
  mem : H ∈ V
  /-- The sequence codes subsets of the product. -/
  func : ZFSet.IsFunc (aleph1In V) (powersetIn V (ZFSet.prod I T)) H
  /-- The recursion equation. -/
  iff : ∀ α ∈ aleph1In V, ∀ s ∈ I, ∀ t ∈ T, ZFSet.pair s t ∈ apply H α ↔
    ∃ β ∈ α, F (apply H β) s t

/-- The sequence of approximations is internal. -/
theorem chain (hi : I ∈ V) (ht : T ∈ V) (hf : Definable3 V F) :
    ∃ H, Chain V I T F H := by
  have hp := prod_mem hi ht
  have h1 := aleph1In_mem (M := V)
  let R (α h A : ZFSet.{u}) := ∀ s ∈ I, ∀ t ∈ T, ZFSet.pair s t ∈ A ↔ ∃ β ∈ α, F (apply h β) s t
  have hd : Definable3 V R := by unfold R; zfdef [hf, def_app, app_mem]
  obtain ⟨H, hh, hhf, he⟩ := exists_recursion_of_definable h1 isOrdinal_aleph1In
    (powersetIn_mem hp) ((mem_powersetIn hp).mpr ⟨empty_mem V, ZFSet.empty_subset _⟩) hd
  refine ⟨_, hi, ht, hf, hh, hhf, fun α hα s hs t ht' ↦ ?_⟩
  have hαv := trans h1 hα
  have hr := restrict_mem hh hαv
  let P s t := ∃ β ∈ α, F (apply (restrict H α) β) s t
  have hP : Definable2 V P := by unfold P; zfdef [hf, def_app, app_mem]
  have hm := pairSep_mem hP hi ht
  have h : R α (restrict H α) (apply H α) := he α hα
    ⟨_, (mem_powersetIn hp).mpr ⟨hm, Filling.pairSep_subset⟩, fun _ hs _ ht ↦
      Filling.pair_mem_pairSep.trans (and_iff_right hs |>.trans (and_iff_right ht))⟩
  refine (h s hs t ht').trans (exists_congr fun β ↦ and_congr_right fun hβ ↦ ?_)
  rw [apply_restrict (isFunction_of_isFunc hhf)
    ((dom_eq_of_isFunc hhf).symm ▸ smaller hα hβ) hβ]

namespace Chain

variable (h : Chain V I T F H)
include h

/-- Each approximation is an internal set. -/
theorem stage (hα : α ∈ aleph1In V) : apply H α ∈ V :=
  ((mem_powersetIn (prod_mem h.indices h.params)).mp (apply_mem_codomain h.func hα)).1

/-- The domain of a stage. -/
theorem sub (hα : α ∈ aleph1In V) : apply H α ⊆ ZFSet.prod I T :=
  ((mem_powersetIn (prod_mem h.indices h.params)).mp (apply_mem_codomain h.func hα)).2

/-- The sets accumulate. -/
theorem mono (hβ : β ∈ aleph1In V) (hα : α ∈ β) : apply H α ⊆ apply H β := by
  intro x hx
  obtain ⟨s, hs, t, ht, rfl⟩ := ZFSet.mem_prod.mp (h.sub (smaller hβ hα) hx)
  obtain ⟨γ, hγ, hh⟩ := (h.iff _ (smaller hβ hα) _ hs _ ht).mp hx
  exact (h.iff _ hβ _ hs _ ht).mpr ⟨_, sub_stage hβ hα hγ, hh⟩

omit h in
/-- A stagewise induction principle for statements about whole slices. -/
theorem induction {P : ZFSet.{u} → Prop} (hα : α ∈ aleph1In V)
    (hs : ∀ α ∈ aleph1In V, (∀ β ∈ α, P (apply H β)) → P (apply H α)) : P (apply H α) := by
  revert hα
  induction α using ZFSet.inductionOn with
  | h α ih =>
    intro hα
    exact hs α hα fun _ hβ ↦ ih _ hβ (smaller hα hβ)

end Chain

end TopologyByExample.Forcing.CaptureRank
