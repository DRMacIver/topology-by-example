/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CofinalitySpectrum.Reverse
public import TopologyByExample.Theorems.CofinalitySpectrum.Cofinal
public import TopologyByExample.Theorems.CofinalitySpectrum.Asymmetric

/-!
# Passing from sequences to arbitrary cuts

A failure of interpolation has no endpoint on either side. Index cofinal sequences by the
two cofinalities, and put the larger cofinality on the right, reversing the order if needed.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.CofinalitySpectrum

universe u

open Set Cardinal

open Order

variable {B X : Type u} [LinearOrder B] [BoundedOrder B] [LinearOrder X] [BoundedOrder X]
  {T : Tree B X} {κ μ : Cardinal.{u}} {L U : Set X}

private theorem no_last (sep : ∀ l ∈ L, ∀ b ∈ U, l ≤ b) (hn : ¬Fills L U) :
    Nonempty L ∧ NoMaxOrder L := by
  constructor
  · by_contra! he
    exact hn ⟨⊥, fun l hl ↦ (he.false ⟨l, hl⟩).elim, fun _ _ ↦ bot_le⟩
  constructor
  intro l
  by_contra! h
  exact hn ⟨l.val, fun x hx ↦ h ⟨x, hx⟩, sep l.val l.property⟩

omit [BoundedOrder X] in
theorem Tree.Treetops.mono (h : T.Treetops κ) (hle : μ ≤ κ) : T.Treetops μ :=
  by
    intro I _ _ hI
    exact h (hI.trans hle)

omit [BoundedOrder X] in
theorem Below.mono (h : Below X κ) (hle : μ ≤ κ) : Below X μ :=
  fun L U hl hu ↦ h L U (hl.trans_le hle) (hu.trans_le hle)

omit [BoundedOrder X] in
private theorem of_sequences (hT : T.Treetops κ) (hB : Below B κ)
    {Y Z : Type u} [LinearOrder Y] [LinearOrder Z]
    [Nonempty Y] [Nonempty Z] [NoMaxOrder Y]
    (hcof : cof Y ≤ cof Z) (hz : cof Z ≤ κ)
    (f : Y → X) (g : Z → X) (hf : Monotone f) (hg : StrictAnti g)
    (sep : ∀ y z, f y ≤ g z) :
    ∃ x, (∀ y, f y ≤ x) ∧ ∀ z, x ≤ g z := by
  obtain ⟨a, ha, ha'⟩ := cofinal_sequence (Y := Y) rfl
  obtain ⟨b, hb, hb'⟩ := cofinal_sequence (Y := Z) rfl
  obtain ⟨x, hl, hu⟩ := Tree.directed (hT.mono hz) (hB.mono hz) aleph0_le_cof hcof
    (f ∘ a) (g ∘ b) (hf.comp ha.monotone) (hg.comp_strictMono hb)
    (fun i j ↦ sep _ _)
  refine ⟨x, fun y ↦ ?_, fun z ↦ ?_⟩
  · obtain ⟨i, h⟩ := ha' y
    exact (hf h).trans (hl i)
  obtain ⟨i, h⟩ := hb' z
  exact (hu i).trans (hg.antitone h)

/-- Interpolation at κ in the value order follows from treetops through κ and
interpolation strictly below κ in the length order alone. -/
theorem Tree.interpolate (hT : T.Treetops κ) (hB : Below B κ) (hl : #L ≤ κ) (hu : #U ≤ κ)
    (sep : ∀ l ∈ L, ∀ b ∈ U, l ≤ b) : Fills L U := by
  by_contra hn
  obtain ⟨hL, hL'⟩ := no_last sep hn
  have hn' : ¬@Fills Xᵒᵈ _ U L := fun ⟨x, h, k⟩ ↦ hn ⟨x, k, h⟩
  obtain ⟨hU, hU'⟩ := no_last (X := Xᵒᵈ) (L := U) (U := L)
    (fun u hu l hl ↦ sep l hl u hu) hn'
  let Y := ↥L
  let Z := (↥U)ᵒᵈ
  have : Nonempty Z := hU
  have : NoMaxOrder Z := hU'
  have htt : cof Z ≤ κ := (cof_le_cardinalMk Z).trans hu
  have hll : cof Y ≤ κ := (cof_le_cardinalMk Y).trans hl
  rcases le_total (cof Y) (cof Z) with h | h
  · obtain ⟨x, hx, hy⟩ := of_sequences hT hB h htt
      (fun y : Y ↦ y.val) (fun z : Z ↦ z.val) (fun _ _ h ↦ h) (fun _ _ h ↦ h)
      (fun y z ↦ sep y.val y.property z.val z.property)
    exact hn ⟨x, fun l hl ↦ hx ⟨l, hl⟩, fun u hu ↦ hy ⟨u, hu⟩⟩
  obtain ⟨x, hx, hy⟩ := of_sequences hT.reverse hB h hll
    (fun z : Z ↦ z.val) (fun y : Y ↦ y.val) (fun _ _ h ↦ h) (fun _ _ h ↦ h)
    (fun z y ↦ sep y.val y.property z.val z.property)
  exact hn ⟨x, fun l hl ↦ hy ⟨l, hl⟩, fun u hu ↦ hx ⟨u, hu⟩⟩

end TopologyByExample.CofinalitySpectrum
