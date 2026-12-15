/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.LargePowerBranch
public import TopologyByExample.Cardinals.LargePowerSingularMerge
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Ordered tests at the first height beyond the continuum

At the first height where the binary tree has more than continuum many
branches, there are only continuum many countably generated nodes. Retain
all nodes approached by the given family of branches.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Cardinal Set Function

namespace TopologyByExample.Cardinals.BranchTests

open NodeTree (Node Near)

theorem mk_restrictions (t : I) : #(Iic t → Bool) ≤ 𝔠 := by
  let g (u : Iic t → Bool) : Node I :=
    ⟨Iic t, (fun i ↦ if h : i ∈ Iic t then u ⟨i, h⟩ else false),
      ⟨fun _ ↦ t, fun i ↦ ⟨fun hi ↦ ⟨0, hi⟩, fun ⟨_, h⟩ ↦ h⟩⟩,
      fun _ h ↦ dite_eq_right h⟩
  have hi : Injective g := by
    intro x y he
    funext i
    simpa [g, i.property] using congrFun (congrArg Node.bits he) i.val
  exact (mk_le_of_injective hi).trans_eq NodeTree.mk_node

/-- The ordered system of neighbourhood tests associated with a branch family. -/
def scheme (f : Family) : Layers.Scheme 𝔠 (Order.succ 𝔠) :=
  Layers.Branches.scheme {
    I := I
    color := f.color
    B := f.B
    infinite := aleph0_le_continuum
    le := Order.le_succ _
    mk_I := NodeTree.mk_coord.le.trans (BranchCube.height_le _)
    mk_B := f.mk_B
    prefixes := fun i ↦ (mk_set_le _).trans (mk_restrictions i)
    rich := f.rich
    anchors := {s | ∀ i ∈ s.dom, ∃ b : f.B, Near s i b.val}
    mk_anchors := (mk_set_le _).trans_eq NodeTree.mk_node
    approach := fun _ h ↦ h
    capture := by
      intro E he
      have hE := aleph0_le_mk_iff.mp (aleph0_le_continuum.trans he.le)
      have hinf : E.Infinite := infinite_coe_iff.mp hE
      obtain ⟨s, hs⟩ := NodeTree.exists_accumulation_node
        (hinf.image Subtype.val_injective.injOn)
      refine ⟨s, ?_, ?_⟩
      · intro i hi
        obtain ⟨_, ⟨b, _, rfl⟩, hb⟩ := hs i hi
        exact ⟨b, hb⟩
      intro i hi
      obtain ⟨_, ⟨b, hb, rfl⟩, h⟩ := hs i hi
      exact ⟨b, hb, h⟩ }

assert_standard_axioms scheme

end TopologyByExample.Cardinals.BranchTests
