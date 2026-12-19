/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Theorems.MillerTrees
import Mathlib.Topology.Piecewise

/-!
# Varying a single subtree

One child determines the root mark, while all remaining children are
marked. On each of the two clopen pieces the map is a homeomorphism
onto an open cylinder. This lets us pull back residual sets.

Written by OpenAI Codex (GPT-6) under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.Miller

/-- The tapes in coordinates other than k. -/
abbrev Rest (k : ℕ) := {i : ℕ // i ≠ k} → Tape

/-- Insert an arbitrary tree at k, and make every other child marked. -/
def plug (k : ℕ) (p : Tree × Rest k) : Tree :=
  let z := split.symm ((Homeomorph.funSplitAt Tape k).symm (p.1.2, p.2))
  if p.1.1 then (false, z) else (true, single.symm (k, z))

/-- Insertion reverses the root mark. -/
theorem root_plug (k : ℕ) (x : Tree) (z : Rest k) : (plug k (x,z)).1 = !x.1 := by
  rcases x with ⟨_ | _, t⟩ <;> rfl

/-- The selected child recovers the inserted tree. -/
theorem child_plug (k : ℕ) (x : Tree) (z : Rest k) : child k (plug k (x,z)) = x := by
  rcases x with ⟨_ | _, t⟩ <;>
    simp [child, plug, Homeomorph.funSplitAt_symm_apply]

/-- All other children depend only on the remaining tapes. -/
theorem child_plug_ne {i k : ℕ} (h : i ≠ k) (x : Tree) (z : Rest k) :
    child i (plug k (x,z)) = (true, z ⟨i,h⟩) := by
  rcases x with ⟨_ | _, t⟩ <;>
    simp [child, plug, Homeomorph.funSplitAt_symm_apply, h, h.symm]

/-- Insertion is continuous. -/
theorem continuous_plug (k : ℕ) : Continuous (plug k) := by
  let e := (Homeomorph.funSplitAt Tape k).symm.trans split.symm
  have h : Continuous (fun p : Tree × Rest k ↦ e (p.1.2, p.2)) :=
    e.continuous.comp (continuous_fst.snd.prodMk continuous_snd)
  unfold plug
  refine Continuous.if ?_ (continuous_const.prodMk h)
    (continuous_const.prodMk (single.symm.continuous.comp (continuous_const.prodMk h)))
  have hc : IsClopen {p : Tree × Rest k | p.1.1 = true} :=
    (clopen_root true).preimage continuous_fst
  rw [hc.frontier_eq]
  simp

private theorem open_prepend {D Y : Type} [TopologicalSpace D] [DiscreteTopology D]
    [TopologicalSpace Y] (d : D) : IsOpenMap (fun y : Y ↦ (d, y)) := by
  intro U hU
  rw [show (fun y : Y ↦ (d, y)) '' U = {d} ×ˢ U by ext p; simp; grind]
  exact (isOpen_discrete _).prod hU

/-- In each of the two slices the map identifies an open cylinder. -/
theorem open_plug (k : ℕ) : IsOpenMap (plug k) := by
  let e : (Tape × Rest k) ≃ₜ Tape := (Homeomorph.funSplitAt Tape k).symm.trans split.symm
  let ins (b : Bool) (p : Tape × Rest k) : Tree × Rest k := ((b, p.1), p.2)
  have hins (b : Bool) : Continuous (ins b) :=
    (continuous_const.prodMk continuous_fst).prodMk continuous_snd
  have top : IsOpenMap (plug k ∘ ins true) :=
    (open_prepend false).comp e.isOpenMap
  have bot : IsOpenMap (plug k ∘ ins false) :=
    (open_prepend true).comp (single.symm.isOpenMap.comp ((open_prepend k).comp e.isOpenMap))
  intro U hU
  have he : plug k '' U = (plug k ∘ ins true) '' (ins true ⁻¹' U) ∪
      (plug k ∘ ins false) '' (ins false ⁻¹' U) := by
    ext t
    constructor
    · rintro ⟨⟨⟨_ | _, v⟩, z⟩, hp, rfl⟩
      · exact .inr ⟨(v,z), hp, rfl⟩
      · exact .inl ⟨(v,z), hp, rfl⟩
    · rintro (⟨p, hp, rfl⟩ | ⟨p, hp, rfl⟩)
      · exact ⟨ins true p, hp, rfl⟩
      · exact ⟨ins false p, hp, rfl⟩
  rw [he]
  exact (top _ (hU.preimage (hins true))).union (bot _ (hU.preimage (hins false)))

end TopologyByExample.Miller
