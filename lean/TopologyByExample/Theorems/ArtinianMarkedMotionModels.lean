/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianMarkedMotionCap
import TopologyByExample.Theorems.ArtinianEnds

/-!
# Products and predecessors carrying moving marks

Collect the marking, separation and action properties for products
with a fixed point of the second-coordinate action. Adding predecessors
over the closed points retains the same action data.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Function
open Cardinal hiding univ

namespace TopologyByExample.MarkedFibres.Moving

open InfiniteBase

universe u

variable {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
  {P : X → Prop} {A B H D C : Prop}


open ChainAttachment

variable [Finite X] [T0Space X] [T0Space Y] [Infinite Y] [ArtinianSpace Y]
  [CollectionwiseHausdorffSpace Y]

/-- Marks on the product, with the corresponding tests for separation,
the number of omitted points and the restricted group. -/
theorem product_tests (f : Motion P A B H D C) (g : Y ≃ₜ Y) (hi : InitialChain Y (Nat.card X)) :
    Marks (stripes P g) A (B ∧ HasClosedPoint Y) (H ∨ ¬HasClosedPoint Y)
      (D ∨ ¬HasClosedPoint Y) False ∧
    ({z | ¬stripes P g z}.Finite ↔ {y | g y = y}.Finite) ∧
    (¬B → Escapes (stripes P (Homeomorph.refl Y))) ∧
    (B → (¬∀ S : Set Y, IsClosed S → S.Nonempty → ¬S.Countable) → Conflict (stripes P g)) ∧
    (FixedByAll g → ¬TorsionHomeomorphismGroup Y → Nonperiodic (stripes P g)) ∧
    (FixedByAll g → (PreconnectedSpace X ∨ RigidSpace Y) →
      AbelianHomeomorphismGroup Y → MarkedFibres.Controlled P →
      MarkedFibres.Controlled (stripes P g)) := by
  have : HasGenericPoint Y := ArtinianEnds.End.generic_of_initial hi
  obtain ⟨a, _⟩ := f.omitted
  have : Nonempty X := ⟨a⟩
  have : ArtinianSpace X := inferInstanceAs (WellFoundedLT (Opens X))
  have : AlexandrovDiscrete X := ArtinianSpace.alexandrov
  refine ⟨product f g, ⟨fun h ↦ by_contra fun hn ↦ omitted_infinite f g hn h,
    omitted_finite g⟩, escapes f, fun h ↦ conflict f h g, nonperiodic, ?_⟩
  intro hg hc _ hp
  obtain ⟨b, hb⟩ := HasGenericPoint.out (X := Y)
  have hh : g b ⤳ b := by simpa using (hb (g.symm b)).map g.continuous
  exact controlled hi.preserves hc hp hg ⟨b, (hh.antisymm (hb _)).eq⟩

omit [CollectionwiseHausdorffSpace Y] in
/-- In a connected product with a closed point add one predecessor to
each closed point, keeping the marks and preserving the indicated tests. -/
theorem capped_product [PreconnectedSpace (X × Y)] [Nontrivial X] [HasClosedPoint Y]
    {M : X × Y → Prop} (f : Marks M A B H D C) (hi : InitialChain Y (Nat.card X)) :
    Agreement (Cap (X × Y)) (X × Y) ∧
    Marks (capMarks M) (A ∨ B) B H D B ∧ Extension M (capMarks M) ∧
    (Escapes M → Escapes (capMarks M)) ∧ (Conflict M → Conflict (capMarks M)) ∧
    HasClosedPoint (Cap (X × Y)) ∧ HasCutPoint (Cap (X × Y)) ∧
    ¬ExtremallyDisconnected (Cap (X × Y)) ∧
    (NormalSpace (Cap (X × Y)) ↔ NormalSpace (X × Y)) ∧
    (PseudonormalSpace (Cap (X × Y)) ↔ PseudonormalSpace (X × Y)) ∧
    (CollectionwiseHausdorffSpace (Cap (X × Y)) ↔ CollectionwiseHausdorffSpace (X × Y)) ∧
    (DimAtMostOneSpace (Cap (X × Y)) ↔ DimAtMostOneSpace (X × Y)) := by
  have : ArtinianSpace X := inferInstanceAs (WellFoundedLT (Opens X))
  have : ArtinianSpace (X × Y) := ArtinianSpace.prod
  have : Nonempty (closedPoints (X × Y)) := closed_product_nonempty
  have : AlexandrovDiscrete (X × Y) := ArtinianSpace.alexandrov
  let a := (Subtype.val : closedPoints (X × Y) → X × Y)
  obtain ⟨he, hw, hp, hd, hk, hi'⟩ := predecessor (a := a) fun i ↦ i.property
  obtain ⟨ha, hm, ht, hg, hc⟩ := cap f product_no_cut (hi' (isolated_specialisation hi))
  obtain ⟨x⟩ := ‹Nonempty (closedPoints (X × Y))›
  refine ⟨ha, hm, ht, hg, hc, he.mpr ⟨x.val, x.property⟩, hk inferInstance, ?_, normal_iff rfl,
    hp, hw, ⟨fun h ↦ ⟨(hd 1).mp h.out⟩, fun h ↦ ⟨(hd 1).mpr h.out⟩⟩⟩
  intro h
  exact InfiniteBase.no_clopen x.val ⟨x.property, isolated_mark (a := a) (m := (0 : Fin 1)) x⟩

end TopologyByExample.MarkedFibres.Moving
