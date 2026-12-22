/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianTipSplit
public import TopologyByExample.Theorems.ArtinianAttachmentActions

/-!
# Fixed points and stabilisers after collapsing closed fibres

A fixed point in the first factor lifts a fixed point from the
second. To detect nontrivial stabilisers of closed points it
suffices to have a nonclosed point below just that closed point.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.TipProduct

universe u

variable {F Y : Type u} [TopologicalSpace F] [TopologicalSpace Y]

open ChainAttachment (Stabilizers)

/-- Each closed point has a nonclosed predecessor that lies below no other closed point. -/
@[expose] def Linked (Y : Type u) [TopologicalSpace Y] : Prop :=
  ∀ t : closedPoints Y, ∃ y : Base Y, y.val ⤳ t.val ∧
    ∀ s : closedPoints Y, y.val ⤳ s.val → s = t

private theorem on_line (p : (F ≃ₜ F) × (Y ≃ₜ Y)) (f : F) (y : Y) :
    action p (line f y) = line (p.1 f) (p.2 y) := by
  by_cases hc : IsClosed ({y} : Set Y)
  · let t : closedPoints Y := ⟨y, hc⟩
    rw [line_tip f t]
    exact (line_tip _ (onTips p.2 t)).symm
  let d : Base Y := ⟨y, hc⟩
  rw [line_old f d]
  exact (line_old _ (onBase p.2 d)).symm

private theorem lift_stabilizers [Nonempty F] [Nonempty (Base Y)]
    (h : Stabilizers F ∨ Stabilizers Y) : Stabilizers (TipProduct F Y) := by
  intro x
  obtain ⟨⟨f, y⟩, rfl⟩ := surjective x
  change ∃ e : TipProduct F Y ≃ₜ TipProduct F Y, e (line f y) = line f y ∧ _
  have hs : ∃ p : (F ≃ₜ F) × (Y ≃ₜ Y), p.1 f = f ∧ p.2 y = y ∧ p ≠ 1 := by
    rcases h with h | h
    · obtain ⟨a, ha, hn⟩ := h f
      exact ⟨(a, 1), ha, rfl, fun he ↦ hn (congrArg Prod.fst he)⟩
    obtain ⟨b, hb, hn⟩ := h y
    exact ⟨(1, b), rfl, hb, fun he ↦ hn (congrArg Prod.snd he)⟩
  obtain ⟨p, hf, hy, hn⟩ := hs
  refine ⟨action p, ?_, fun he ↦ hn (injective (he.trans action.map_one.symm))⟩
  rw [on_line, hf, hy]

variable [ArtinianSpace F] [ArtinianSpace Y] [Finite F] [T0Space F] [ConnectedSpace F]
  [T0Space Y] [ConnectedSpace (Base Y)]

/-- With the fixed-point property for homeomorphisms on the first factor,
the test for the thickening reduces to the second factor. -/
theorem homeoFixed_iff [hf : HomeomorphismFixedPointProperty F]
    (h : InitialChains (Base Y) (Nat.card F)) :
    HomeomorphismFixedPointProperty (TipProduct F Y) ↔ HomeomorphismFixedPointProperty Y := by
  constructor
  · intro he
    refine ⟨fun g ↦ ?_⟩
    obtain ⟨x, hx⟩ := he.out (action (Homeomorph.refl F, g))
    exact ⟨proj x, (proj_action _ _).symm.trans (congrArg proj hx)⟩
  intro hy
  refine ⟨fun e ↦ ?_⟩
  obtain ⟨p, rfl⟩ := split h e
  obtain ⟨f, ha⟩ := hf.out p.1
  obtain ⟨y, hb⟩ := hy.out p.2
  exact ⟨line f y, by rw [on_line, ha, hb]⟩

/-- Nontriviality of all stabilisers is detected by the two factors. -/
theorem stabilizers_iff (h : InitialChains (Base Y) (Nat.card F)) (hl : Linked Y) :
    Stabilizers (TipProduct F Y) ↔ Stabilizers F ∨ Stabilizers Y := by
  refine ⟨fun hs ↦ or_iff_not_imp_left.mpr fun hn ↦ ?_, lift_stabilizers⟩
  obtain ⟨a, ha⟩ := not_forall.mp hn
  have hv (d : Base Y) : ∃ g : Y ≃ₜ Y, g d.val = d.val ∧ g ≠ Homeomorph.refl _ := by
    obtain ⟨e, he, hn⟩ := hs (old (a, d))
    obtain ⟨⟨f, g⟩, rfl⟩ := split h e
    have hp : (f a, onBase g d) = (a, d) := old.inj he
    have hf : f = Homeomorph.refl _ := by
      by_contra hne
      exact ha ⟨f, congrArg Prod.fst hp, hne⟩
    refine ⟨g, congrArg Subtype.val (congrArg Prod.snd hp), fun hg ↦ hn ?_⟩
    rw [hf, hg]
    exact action.map_one
  intro y
  by_cases hc : IsClosed ({y} : Set Y)
  · let t : closedPoints Y := ⟨y, hc⟩
    obtain ⟨d, hd, ht⟩ := hl t
    obtain ⟨g, hg, hn⟩ := hv d
    have he := hd.map g.continuous
    rw [hg] at he
    exact ⟨g, congrArg Subtype.val (ht (onTips g t) he), hn⟩
  exact hv ⟨y, hc⟩

end TopologyByExample.TipProduct
