/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Tracked.Minimal
public import TopologyByExample.Forcing.Tracked.Joint

/-!
# Attainable limits of decisions

A decision has a terminal value and is subject to tests in the second
coordinate. The tests bound the level and constrain the new points to a set
around a listed ultrafilter. At a fixed ultrafilter the closures of the sets of
possible values form a directed family. Their intersection is the fibre of
attainable limits there.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Tracked

open TransitiveModel FarRelationRows CompactPoints CompactPoints.Cells

variable {V : Set ZFSet.{u}} [TransitiveModel V] {T : Space.{u}} {R k I δ ξ η α β U W x : ZFSet.{u}}
  {L : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}

/-- Points in every level before the indicated ordinal. -/
def Early (I δ ξ : ZFSet.{u}) : Prop := ∀ α ∈ δ, At I ξ α

/-- Available values of a decision with level and neighbourhood restrictions. -/
def values (T : Space.{u}) (L : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop)
    (α W : ZFSet.{u}) : ZFSet.{u} := ZFSet.sep (L α W) T.X

/-- Adherence to the available values. -/
def Approaches (T : Space.{u}) (L : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop)
    (α W t : ZFSet.{u}) : Prop :=
  ∀ b ∈ T.B, t ∈ b → ∃ x ∈ T.X, x ∈ b ∧ L α W x

theorem approaches_iff : Approaches T L α W x ↔ T.Adh (values T L α W) x := by
  unfold Approaches Space.Adh values
  constructor
  · intro h b hb hxb
    obtain ⟨y, hy, hyb, hyL⟩ := h b hb hxb
    exact ⟨y, ZFSet.mem_sep.mpr ⟨hy, hyL⟩, hyb⟩
  · intro h b hb hxb
    obtain ⟨y, hy, hyb⟩ := h b hb hxb
    obtain ⟨hyX, hyL⟩ := ZFSet.mem_sep.mp hy
    exact ⟨y, hyX, hyb, hyL⟩

/-- All possible limits at one ultrafilter. -/
def kernel (V : Set ZFSet.{u}) [TransitiveModel V] (T : Space.{u}) (R k δ : ZFSet.{u})
    (L : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop) (ξ : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun t ↦ ∀ α ∈ δ, ∀ W ∈ realsIn V, Inside V R k ξ W → Approaches T L α W t) T.K

theorem mem_kernel : x ∈ kernel V T R k δ L ξ ↔ x ∈ T.K ∧
    ∀ α ∈ δ, ∀ W ∈ realsIn V, Inside V R k ξ W → Approaches T L α W x := ZFSet.mem_sep

/-- Conditions on a table of values with a level and a neighbourhood restriction. -/
structure Decisions (V : Set ZFSet.{u}) [TransitiveModel V] (T : Space.{u}) (R k I δ : ZFSet.{u})
    (L : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop) : Prop where
  /-- Internal description of the available terminal values. -/
  definable : Definable3 V L
  /-- Every neighbourhood at a point in the first levels allows a decision. -/
  available : ∀ α ∈ δ, ∀ ξ ∈ aleph1In V, Early I δ ξ → ∀ W ∈ realsIn V, Inside V R k ξ W →
    ∃ x ∈ T.X, L α W x
  /-- Lowering the level and relaxing the neighbourhood preserves availability. -/
  mono : ∀ α ∈ δ, ∀ β ∈ δ, α ⊆ β → ∀ U ∈ realsIn V, ∀ W ∈ realsIn V, Below V k I U β W →
    ∀ x ∈ T.X, L β U x → L α W x

/-- Shrink a neighbourhood far enough to put every point containing it inside
the original neighbourhood. -/
theorem shrink_inside (S : PointSetting V R k I) (hW : W ∈ realsIn V)
    (hi : Inside V R k ξ W) :
    ∃ U ∈ realsIn V, Inside V R k ξ U ∧ ∀ η, In k η U → Inside V R k η W := by
  obtain ⟨F, hF, hf, h⟩ := hi
  obtain ⟨U, hU, hu, hu'⟩ := S.between (co_mem hW) hF h
  exact ⟨U, hU, ⟨F, hF, hf, hu'⟩, fun η hη ↦ ⟨U, hU, hη, hu⟩⟩

theorem inside_omega (S : PointSetting V R k I) (hξ : ξ ∈ aleph1In V) :
    Inside V R k ξ ZFSet.omega := by
  have h0 : co (ZFSet.omega : ZFSet.{u}) = ∅ :=
    (ZFSet.eq_empty _).mpr fun _ h ↦ (mem_co.mp h).2 (mem_co.mp h).1
  exact ⟨_, omega_reals, S.in_omega hξ, h0 ▸ S.far_empty⟩

namespace Decisions

variable (h : Decisions V T R k I δ L) (S : PointSetting V R k I)
  (hT : T.Good V) (hδ : δ ∈ aleph1In V)

include h hT in
theorem values_mem (hα : α ∈ V) (hW : W ∈ realsIn V) : values T L α W ∈ V := by
  have hW' := trans realsIn_mem hW
  exact sep_mem_of_definable (by zfdef [h.definable]) hT.x_mem

include h hT in
theorem def_approaches : Definable3 V (Approaches T L) := by
  have hX := hT.x_mem
  have hB := hT.b_mem
  unfold Approaches
  zfdef [h.definable]

include h S hT hδ in
theorem def_kernel : Definable2 V fun ξ t ↦ t ∈ kernel V T R k δ L ξ := by
  have hK := hT.k_mem
  have hW := realsIn_mem (V := V)
  have hd := trans aleph1In_mem hδ
  simp only [mem_kernel]
  zfdef [S.definable_inside, h.def_approaches hT]

end Decisions

theorem closed_kernel : T.Closed (kernel V T R k δ L ξ) := by
  refine ⟨ZFSet.sep_subset, fun t ht ha ↦ mem_kernel.mpr ⟨ht, fun α hα W hW hξ ↦
    approaches_iff.mpr (ha.of_dense fun y hy ↦ ?_)⟩⟩
  exact approaches_iff.mp ((mem_kernel.mp hy).2 α hα W hW hξ)

end TopologyByExample.Forcing.Tracked
