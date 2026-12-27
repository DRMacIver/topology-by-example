/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BellamyPower.Rectangle
public import Mathlib.Topology.Separation.Regular

/-!
# Parity labels near a separated level set

Two distinct components of a compact level set admit a parity label
locally constant at all points of that set. Count sign changes with
the label of the endpoint on the zero side.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.BellamyPower

open MeanChainable

variable {V : Type*}

/-- A colour that separates two components and is locally constant near
the compact set, though it need not be continuous on the whole space. -/
theorem separating_color [TopologicalSpace V] [T2Space V] [NormalSpace V]
    {S : Set V} (hs : IsCompact S)
    {a b : S} (h : b ∉ connectedComponent a) :
    ∃ χ : V → Bit, χ a = 1 ∧ χ b = 0 ∧
      ∀ x ∈ S, ∃ U ∈ 𝓝 x, ∀ y ∈ U, χ y = χ x := by
  classical
  let := isCompact_iff_compactSpace.mp hs
  rw [connectedComponent_eq_iInter_isClopen, mem_iInter] at h
  obtain ⟨⟨T, ht, ha⟩, hb⟩ := not_forall.mp h
  let A := (Subtype.val : S → V) '' T
  let B := (Subtype.val : S → V) '' Tᶜ
  have hA : IsClosed A := (ht.isClosed.isCompact.image continuous_subtypeVal).isClosed
  have hB : IsClosed B := (ht.isOpen.isClosed_compl.isCompact.image continuous_subtypeVal).isClosed
  have hd : Disjoint A B := by
    apply Set.disjoint_left.mpr
    rintro _ ⟨x, hx, rfl⟩ ⟨y, hy, he⟩
    exact hy (Subtype.ext he ▸ hx)
  obtain ⟨U, W, hu, hw, hlu, hrw, hdw⟩ := normal_separation hA hB hd
  have ha' : a.val ∈ U := hlu (mem_image_of_mem _ ha)
  have hb' : b.val ∉ U := fun h' ↦ Set.disjoint_left.mp hdw h' (hrw (mem_image_of_mem _ hb))
  refine ⟨fun x ↦ if x ∈ U then 1 else 0, ite_eq_left ha', ite_eq_right hb', ?_⟩
  intro x hx
  by_cases h' : (⟨x, hx⟩ : S) ∈ T
  · have hxu : x ∈ U := hlu ⟨⟨x, hx⟩, h', rfl⟩
    exact ⟨U, hu.mem_nhds hxu, fun y hy ↦ (ite_eq_left hy).trans (ite_eq_left hxu).symm⟩
  · have hxw : x ∈ W := hrw ⟨⟨x, hx⟩, h', rfl⟩
    have hn (y) (hy : y ∈ W) : y ∉ U := fun h' ↦ Set.disjoint_left.mp hdw h' hy
    exact ⟨W, hw.mem_nhds hxw, fun y hy ↦
      (ite_eq_right (hn y hy)).trans (ite_eq_right (hn x hxw)).symm⟩

/-- Label a change of sign by the colour at the zero-sign endpoint. -/
def passage (s χ : V → Bit) (x y : V) : Bit :=
  (s x + s y) * (if s x = 0 then χ x else χ y)

theorem exact_sign {s χ : V → Bit} {U : Set V} {c : Bit} (h : ∀ u ∈ U, s u = c) :
    ExactOn (passage s χ) U :=
  ⟨fun _ ↦ 0, fun x hx y hy ↦ by simp [passage, h x hx, h y hy, twice_zero]⟩

theorem exact_color {s χ : V → Bit} {U : Set V} {c : Bit} (h : ∀ u ∈ U, χ u = c) :
    ExactOn (passage s χ) U :=
  ⟨fun x ↦ s x * c, fun x hx y hy ↦ by simp [passage, h x hx, h y hy, add_mul]⟩

end TopologyByExample.BellamyPower
