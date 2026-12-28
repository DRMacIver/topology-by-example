/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.BondExistence
public import TopologyByExample.Theorems.CellLike.Paired

/-!
# Essential finite stages

The initial finite restriction and the paired resolution step
give an endless sequence of essential maps to the chosen sphere.
At every step we retain a compatible geometric companion.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open Poly

variable {m : ℕ}

/-- One ordered flag complex equipped with essential maps. -/
structure EssentialStage (T : Adams.Tower m) where
  /-- Vertex order. -/
  P : Type
  [order : PartialOrder P]
  [finite : Fintype P]
  /-- Simplicial labelling. -/
  f : Flags P ⟶ Sphere m
  test : T.Essential f
  /-- Geometric map to the boundary of the simplex. -/
  A : Poly P → Geo (m + 2)
  visible : Sphere.Visible f A

attribute [instance] EssentialStage.order EssentialStage.finite

namespace EssentialStage

variable {T : Adams.Tower m}

instance (D : EssentialStage T) : Nonempty D.P := D.test.nonempty

theorem exists_first (T : Adams.Tower m) (hm : 2 ≤ m) : Nonempty (EssentialStage T) := by
  obtain ⟨s, h⟩ := T.start_flags hm
  exact ⟨{ P := s, f := _, test := h, A := _, visible := Sphere.Visible.canonical _ }⟩

/-- The subsequent stage carries small bonding maps to the preceding stage. -/
def Next (i : ℕ) (D E : EssentialStage T) : Prop :=
  ∃ B : Bond E.P D.P, B.Small (scale D.P i) ∧ E.A = D.A ∘ B.a

theorem exists_next (hm : 2 ≤ m) (i : ℕ) (D : EssentialStage T) :
    ∃ E, Next i D E := by
  obtain ⟨Q, _, _, B, hB, ht⟩ := Bond.exists_small hm D.test (scale_pos D.P i)
  let E : EssentialStage T := {
    P := Q
    f := Flags.map B.order ≫ D.f
    test := ht
    A := D.A ∘ B.a
    visible := D.visible.pre _ B.bary.continuous B.inside }
  exact ⟨E, B, hB, rfl⟩

theorem sequence (T : Adams.Tower m) (hm : 2 ≤ m) :
    ∃ D : ℕ → EssentialStage T, ∀ i, Next i (D i) (D (i + 1)) := by
  obtain ⟨D⟩ := exists_first T hm
  choose F hF using exists_next (T := T) hm
  exact ⟨fun i ↦ Nat.rec D F i, fun i ↦ hF i _⟩

end EssentialStage

theorem paired_nonempty (hm : 2 ≤ m) : Nonempty (Paired m) := by
  obtain ⟨T⟩ := Adams.tower_nonempty (by omega : 0 < m)
  obtain ⟨D, h⟩ := EssentialStage.sequence T hm
  unfold EssentialStage.Next at h
  choose B hs hc using h
  exact ⟨{
    P := fun i ↦ (D i).P
    B := B
    small := hs
    A := fun i ↦ (D i).A
    cont := fun i ↦ (D i).visible.cont
    comm := hc
    noCover := fun i ↦ (D i).visible.no_cover hm (D i).test }⟩

end TopologyByExample.CellLike
