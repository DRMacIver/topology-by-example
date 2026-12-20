/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.PilotPrism
public import TopologyByExample.Wip.PilotBridgePiece
public import TopologyByExample.Wip.PilotSierpinskiProfile
public import TopologyByExample.Wip.PilotReplacementArcs
public import TopologyByExample.Wip.PilotSpokes
public import TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.AlphaProperties

/-!
# A checked subfamily of the dispersion pilot

The main theorem gives a space for every assignment accepted by the predicate
`supported`. The count is a lower bound. In particular this theorem makes no
claim of impossibility for any assignment that fails the predicate.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology
open scoped unitInterval

namespace TopologyByExample.Pilot

open LocalHomotopy PilotBridge

variable {X : Type} [TopologicalSpace X] {b l m c A C : Prop}

/-- The expanded α₁ condition coincides with the project's named property. -/
theorem alphaOne_iff : AlphaOne X ↔ Alpha.Space .one X := by
  constructor
  · exact fun h ↦ ⟨fun x s hs _ ↦ h x s hs⟩
  · exact fun h x s hs ↦ h.out x s hs (by simp)

/-- The full sixteen coordinates using the library property predicates. -/
theorem row_iff : Row X b l m c A C ↔
    Alpha.Space .one X ∧ (BaireSpace X ↔ b) ∧ CountableDimensionalSpace X ∧
    CountablePiWeight X ∧ FinitelyGeneratedHomologySpace X ∧ ¬HasCountableDispersionSet X ∧
    (LocallyArcConnectedSpace X ↔ l) ∧ (SemiContractible X ↔ m) ∧
    StronglyParacompactSpace X ∧ (SubparacompactSpace X ↔ c) ∧
    TorsionFreeFundamentalGroupSpace X ∧ TrivialFirstHomologySpace X ∧
    WeightAtMostContinuum X ∧ (ArcConnectedSpace X ↔ A) ∧
    FixedPointProperty X ∧ (HasCutPoint X ↔ C) :=
  and_congr alphaOne_iff Iff.rfl

/-- Existence of a witness in the smallest universe. -/
def Realized (b l m c A C : Prop) : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X), Row X b l m c A C

private theorem cut_choice (h : Piece X b l m c A False) {x : X}
    (hx : IsClosed ({x} : Set X)) (C : Prop) : Realized b l m c A C := by
  by_cases he : C
  · exact ⟨Arm x, inferInstance, by simpa only [he] using (h.withInterval hx).row⟩
  exact ⟨X, inferInstance, by simpa only [he] using h.row⟩

private theorem Piece.nonempty (h : Piece X b l m c A C) : Nonempty X := by
  obtain ⟨_, _, _, _, _, _, _, _, _, hs, _⟩ := h
  infer_instance

private theorem no_arcs [T1Space X] (h : Piece X b l m c A C) (k : Prop) :
    Realized b False m c False k := by
  obtain ⟨x⟩ := h.nonempty
  exact cut_choice (PilotSierpinski.piece h)
    (PilotSierpinski.closed_bottom (isClosed_singleton (x := x))) k

private theorem square_choices (b : Prop) :
    ∃ (Z : Type) (_ : TopologicalSpace Z), T1Space Z ∧ Piece Z b True True True True False := by
  by_cases hb : b
  · exact ⟨I × I, inferInstance, inferInstance, by simpa only [hb] using squarePiece⟩
  have h : IsEmbedding (Subtype.val : Prism → (I × I) × PilotTail.Space) :=
    IsEmbedding.subtypeVal
  exact ⟨Prism, inferInstance, h.t1Space, by simpa only [hb] using prismPiece⟩

open PilotCorner in
private theorem single_corner (c A : Prop) (h : c ∨ A) :
    Realized True True False c A False := by
  by_cases hc : c
  · by_cases ha : A
    · exact ⟨Space .plain, inferInstance, by simpa [hc, ha] using cornerRow .plain⟩
    · exact ⟨Space .restricted, inferInstance, by simpa [hc, ha] using cornerRow .restricted⟩
  exact ⟨Space .double, inferInstance, by simpa [hc, h.resolve_left hc] using cornerRow .double⟩

/-- A sufficient criterion on the six variable coordinates of a row. -/
abbrev supported (b l m c A C : Prop) : Prop :=
  (m ∧ c ∧ (A ↔ l)) ∨ (¬m ∧ ((¬l ∧ ¬A) ∨ (l ∧ (C ∨ (b ∧ (c ∨ A))))))

/-- Every accepted assignment has a witness, without extra set-theoretic hypotheses. -/
theorem realize (h : supported b l m c A C) : Realized b l m c A C := by
  rcases h with ⟨hm, hc, he⟩ | ⟨hm, ⟨hl, ha⟩ | ⟨hl, hd⟩⟩
  · obtain ⟨Z, t, h₁, p⟩ := square_choices b
    by_cases hl : l
    · have ha := he.mpr hl
      obtain ⟨x⟩ := p.nonempty
      simpa only [hm, hc, ha, hl] using cut_choice p (isClosed_singleton (x := x)) C
    · have ha := mt he.mp hl
      simpa only [hm, hc, ha, hl] using no_arcs p C
  · obtain ⟨Z, t, h₁, p⟩ := bridgePieces b c True
    simpa only [hm, hl, ha] using no_arcs p C
  · by_cases hC : C
    · simpa only [hl, hm, hC, Realized] using bridgeRows b c A
    obtain ⟨hb, ho⟩ := hd.resolve_left hC
    simpa only [hl, hm, hC, hb] using single_corner c A ho

/-- Sum a count over the two possible values of one coordinate. -/
def both (f : Bool → ℕ) := f false + f true

/-- Count the distinct accepted assignments, with each row counted exactly once. -/
theorem checked_count :
    (both fun b ↦ both fun l ↦ both fun m ↦ both fun c ↦ both fun A ↦ both fun C ↦
      if supported b l m c A C then 1 else 0) = 27 := by
  rfl

end TopologyByExample.Pilot
