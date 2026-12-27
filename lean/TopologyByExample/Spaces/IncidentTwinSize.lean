/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.IncidentTwinZero

/-!
# Cardinality and key fibres

Two labelled Cantor points suffice to encode any point. One
extra bit separates all coincidences of the continuous key.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.IncidentTwins.Graph

open Set Cardinal TwinPatches Space

variable (G : Graph)

/-- Remember the endpoints with their labels and duplicate any old point. -/
def record : G.Space → Point × Point
  | old x => (x.val.val, x.val.val)
  | node e i => ((e.val.1.val, i), (e.val.2.val, i))

theorem record_injective : Function.Injective G.record := by
  intro x y he
  cases x with
  | old x =>
    cases y with
    | old y => exact congrArg old (Subtype.ext (System.Space.ext (congrArg Prod.fst he)))
    | node e i =>
      have h : e.val.1.val = e.val.2.val :=
        (congrArg (Prod.fst ∘ Prod.fst) he).symm.trans (congrArg (Prod.fst ∘ Prod.snd) he)
      exact (e.property.1 (Subtype.ext h)).elim
  | node e i =>
    cases y with
    | old y =>
      have h : e.val.1.val = e.val.2.val :=
        (congrArg (Prod.fst ∘ Prod.fst) he).trans (congrArg (Prod.fst ∘ Prod.snd) he).symm
      exact (e.property.1 (Subtype.ext h)).elim
    | node f j =>
      rw [node.injEq]
      exact ⟨Subtype.ext (Prod.ext (Subtype.ext (congrArg (Prod.fst ∘ Prod.fst) he))
        (Subtype.ext (congrArg (Prod.fst ∘ Prod.snd) he))), congrArg (Prod.snd ∘ Prod.fst) he⟩

theorem cardinality : #G.Space = 𝔠 := by
  have hh := mk_le_of_injective G.record_injective
  rw [mk_prod, point_size, lift_id, continuum_mul_self] at hh
  exact le_antisymm hh (G.base.size.symm.trans_le (mk_le_of_injective G.old_embedding.injective))

theorem card_ch (h : (𝔠 : Cardinal.{0}) = ℵ₁) : #G.Space = ℵ₁ := G.cardinality.trans h

theorem card_not_ch (h : (𝔠 : Cardinal.{0}) ≠ ℵ₁) : ¬#G.Space = ℵ₁ :=
  fun e ↦ h (G.cardinality.symm.trans e)

theorem key_small (z : Key) : (G.key ⁻¹' {z}).Countable := by
  refine countable_of_injective_of_countable_image (f := fun x ↦ (G.record x).1.2)
    ?_ (to_countable _)
  intro x hx y hy he
  by_contra hn
  obtain ⟨_, _, _, rfl, rfl, h⟩ :=
    G.anchors_of_eq ((show G.key x = z from hx).trans (show G.key y = z from hy).symm) hn
  exact h he

end TopologyByExample.IncidentTwins.Graph
