/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.OrbitCover
public import TopologyByExample.Forcing.Logic.ForcedPowerset
public import TopologyByExample.Forcing.Logic.ForcedCollection

/-!
# Power Set and Collection bounds for symmetric names

A name built from children of a fixed name is encoded by a
predicate on its listing and the conditions. For Collection
an index is just a position in the listing and a condition.
Both are small, so orbit covers suffice.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u v

namespace TopologyByExample.Forcing

open ZFFormula

namespace ForcingOrder

namespace Symmetries

variable {P : ForcingOrder.{u}} {K : P.Symmetries} {g k : P.Aut} {x y z : P.Name}

/-- The labels attached to each possible child. -/
def code (a y : K.Name) : (P.listing a.val).Index → P.Condition → Prop :=
  fun i p => P.edge y.val (children a i).val p

private theorem subset_edge {a y z : K.Name}
    (h : ∀ x, K.entries.Child x y → K.entries.Child x a) (he : code a y = code a z)
    {x : P.Name} {p : P.Condition} (hx : P.edge y.val x p) : P.edge z.val x p := by
  let u : K.Name := ⟨x, y.property.child ⟨p, hx⟩⟩
  have hy : K.entries.Child u y := ⟨p, p, hx, P.refl p⟩
  obtain ⟨i, hi⟩ := (child_iff a u).mp (h u hy)
  have e : (children a i).val = x := congrArg (fun v : K.Name => v.val) hi
  have hk : code a y i p := by unfold code; rwa [e]
  rw [he] at hk
  unfold code at hk
  rwa [e] at hk

theorem subsets (K : P.Symmetries) : K.entries.BoundsSubsets := by
  intro a
  let R := fun c (y : K.Name) =>
    (∀ x, K.entries.Child x y → K.entries.Child x a) ∧ code a y = c
  obtain ⟨b, hb⟩ := K.cover_relation R
  refine ⟨b, fun y hy => ?_⟩
  obtain ⟨z, ⟨hz, he⟩, h⟩ := hb (code a y) ⟨y, hy, rfl⟩
  have e : z = y := Subtype.ext (name_ext fun _ _ =>
    ⟨subset_edge hz he, subset_edge hy he.symm⟩)
  exact e ▸ h

open MembershipModel

theorem witnesses (K : P.Symmetries) : K.entries.BoundsWitnesses := by
  intro a φ ρ
  let R := fun (i : (P.listing a.val).Index × P.Condition) y =>
    K.model.force i.2 φ (cons (children a i.1) (cons y ρ))
  obtain ⟨b, hb⟩ := K.cover_relation R
  refine ⟨b, fun x hx p hp => ?_⟩
  obtain ⟨i, rfl⟩ := (child_iff a x).mp hx
  obtain ⟨y, hy, h⟩ := hb (i, p) hp
  exact ⟨y, h p, hy⟩

end Symmetries

end ForcingOrder

end TopologyByExample.Forcing
