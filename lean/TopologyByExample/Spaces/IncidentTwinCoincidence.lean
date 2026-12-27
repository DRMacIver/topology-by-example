/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.IncidentTwinCode

/-!
# The exceptional fibres of the vertex coordinate

Only old twin pairs can have equal keys. Their two anchors are
distinguished by the incident labels.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.IncidentTwins.Graph

open Set Topology TwinPatches Space

variable (G : Graph)

theorem key_node_old (e : G.Edge) (i : Bool) (x : G.base.Space) :
    G.key (node e i) ≠ G.key (old x) := by
  intro h
  have hp : e.val.1.val = G.base.code x := funext fun k ↦ congrArg Prod.fst (congrFun h k)
  have hq : e.val.2.val = G.base.code x :=
    funext fun k ↦ congrArg (Prod.fst ∘ Prod.snd) (congrFun h k)
  exact e.property.1 (Subtype.ext (hp.trans hq.symm))

theorem key_node {e f : G.Edge} {i j : Bool}
    (h : G.key (node e i) = G.key (node f j)) : node (G := G) e i = node f j := by
  have hp : e.val.1.val = f.val.1.val := funext fun k ↦ congrArg Prod.fst (congrFun h k)
  have hq : e.val.2.val = f.val.2.val :=
    funext fun k ↦ congrArg (Prod.fst ∘ Prod.snd) (congrFun h k)
  obtain rfl : e = f := Subtype.ext (Prod.ext (Subtype.ext hp) (Subtype.ext hq))
  have hij := congrArg (Prod.snd ∘ Prod.snd) (congrFun h (G.level e))
  have : i = j := by simpa [key] using hij
  exact congrArg (node e) this

theorem anchors_of_eq {x y : G.Space} (h : G.key x = G.key y) (hne : x ≠ y) :
    ∃ (a : G.base.extra) (i j : Bool),
      x = old (G.anchor a i) ∧ y = old (G.anchor a j) ∧ i ≠ j := by
  cases x with
  | node e i =>
    cases y with
    | node f j => exact (hne (G.key_node h)).elim
    | old y => exact (G.key_node_old e i y h).elim
  | old x =>
    cases y with
    | node f j => exact (G.key_node_old f j x h.symm).elim
    | old y =>
      have he : G.base.code x = G.base.code y :=
        funext fun k ↦ congrArg Prod.fst (congrFun h k)
      have hn : x ≠ y := fun e ↦ hne (congrArg old e)
      have ha : G.base.code x ∈ G.base.extra := G.base.pair_extra (z := (x, y)) ⟨he, hn⟩
      exact ⟨⟨_, ha⟩, x.val.val.2, y.val.val.2, rfl,
        congrArg old (Subtype.ext (System.Space.ext (Prod.ext he.symm rfl))),
        fun e ↦ hn (Subtype.ext (System.Space.ext (Prod.ext he e)))⟩

end TopologyByExample.IncidentTwins.Graph
