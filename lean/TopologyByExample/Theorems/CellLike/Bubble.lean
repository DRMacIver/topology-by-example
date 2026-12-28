/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.Probe
public import TopologyByExample.Theorems.CellLike.Whisker

/-!
# Realizations of chains by based squares

A square represents a given chain if all probes read its
class as the evaluation of that chain. This condition is
preserved by moving the basepoint, and compatible with
addition and negation.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open scoped unitInterval
open Function

namespace TopologyByExample.CellLike

open ChainData Weights

variable {P : Type} [Fintype P] {s : Finset P} {a b : P} {x y : Triangles P}
  {u v : I → I → Weights P}

/-- A realization by a based square, tested simultaneously
against all maps collapsing the edges. -/
structure Bubble (s : Finset P) (a : P) (x : Triangles P) (u : I → I → Weights P) : Prop where
  based : BasedSquare (vertex a) u
  mem : SquareIn (Skel 3 s) u
  reads : ∀ {Z : Type} [TopologicalSpace Z] {p : Z} {Q : Weights P → Z}, Probe s p Q →
    squareClass p (postSquare Q u) = measure p Q x

namespace Bubble

theorem post (h : Bubble s a x u) {Z : Type} [TopologicalSpace Z] {p : Z}
    {Q : Weights P → Z} (hQ : Probe s p Q) (ha : a ∈ s) :
    BasedSquare p (postSquare Q u) := h.mem.post h.based hQ.cont (hQ.vertex ha)

theorem zero (ha : a ∈ s) : Bubble s a 0 (fun _ _ ↦ vertex a) := by
  refine ⟨BasedSquare.const _, fun _ _ ↦ Skel.enlarge (by decide) (vertex_mem ha), ?_⟩
  intro Z _ p Q hQ
  have e : postSquare Q (fun _ _ ↦ vertex a) = fun _ _ ↦ p :=
    funext fun _ ↦ funext fun _ ↦ hQ.vertex ha
  rw [e, BasedSquare.class_const, map_zero]

theorem neg (h : Bubble s a x u) (ha : a ∈ s) :
    Bubble s a (-x) (fun s t ↦ u (σ s) t) := by
  refine ⟨h.based.reverse_first, h.mem.reverse, ?_⟩
  intro Z _ p Q hQ
  exact ((h.post hQ ha).neg_first.trans (congrArg Neg.neg (h.reads hQ))).trans (map_neg _ _).symm

theorem add (h : Bubble s a x u) (k : Bubble s a y v) (ha : a ∈ s) :
    Bubble s a (x + y) (pasteS u v) := by
  refine ⟨h.based.paste_first k.based, h.mem.first k.mem, ?_⟩
  intro Z _ p Q hQ
  rw [postSquare_first, (h.post hQ ha).add_first (k.post hQ ha),
    h.reads hQ, k.reads hQ, map_add]

theorem move (h : Bubble s a x u) (ha : a ∈ s) (hb : b ∈ s) :
    Bubble s b x (whisker (path b a) (vertex a) u) := by
  have e := strip_matching (continuous_path b a)
    (fun t ↦ Skel.enlarge (show 2 ≤ 3 by decide) (path_mem hb ha t))
    (path_zero _ _) (path_one _ _) h.based h.mem
  refine ⟨e.based, e.mem, ?_⟩
  intro Z _ p Q hQ
  rw [class_whisker (hQ.along hb ha) (hQ.vertex ha) (h.post hQ ha), h.reads hQ]

/-- All chains with a simultaneous square realization. -/
def subgroup (ha : a ∈ s) : AddSubgroup (Triangles P) where
  carrier := {x | ∃ u, Bubble s a x u}
  zero_mem' := ⟨_, zero ha⟩
  neg_mem' := fun ⟨_, h⟩ ↦ ⟨_, h.neg ha⟩
  add_mem' := fun ⟨_, h⟩ ⟨_, k⟩ ↦ ⟨_, h.add k ha⟩

end Bubble

end TopologyByExample.CellLike
