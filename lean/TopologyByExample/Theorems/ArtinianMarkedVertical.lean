/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianMarkedMotionComponents
import all TopologyByExample.Theorems.ArtinianMarkedMotionProduct
import all TopologyByExample.Theorems.ArtinianMarkedCommutingProduct
import all TopologyByExample.Theorems.ArtinianFiniteUnitMotion
import TopologyByExample.Theorems.ArtinianEnds

/-!
# Marks from a symmetry acting in just one factor

Mark the points moved by a symmetry of the second factor, whose fixed
points will all be doubled. Rigidity in the first factor ensures the
resulting homeomorphism group remains abelian even for a disconnected
first factor.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Function

namespace TopologyByExample.MarkedFibres.Moving

open InfiniteBase

universe u

variable {X Y : Type u} [TopologicalSpace Y]

/-- Mark the product points moved in the second coordinate. -/
abbrev vertical (X : Type u) (g : Y ≃ₜ Y) : X × Y → Prop := stripes (fun _ ↦ False) g

private theorem vertical_iff (g : Y ≃ₜ Y) (z : X × Y) : vertical X g z ↔ g z.2 ≠ z.2 :=
  or_iff_right id

variable [TopologicalSpace X] [Finite X] [Nontrivial X] [T0Space X]
  [ArtinianSpace Y] [Infinite Y] [T0Space Y]

private theorem vertical_marks [HasGenericPoint Y] (g : Y ≃ₜ Y) (hn : g ≠ Homeomorph.refl Y) :
    Marks (vertical X g) False (∃ y, IsClosed ({y} : Set Y) ∧ g y ≠ y)
      (¬∃ y, IsClosed ({y} : Set Y) ∧ g y ≠ y)
      (∀ y, IsClosed ({y} : Set Y) → g y ≠ y) False := by
  have : ArtinianSpace X := inferInstanceAs (WellFoundedLT (Opens X))
  obtain ⟨a, ha, -⟩ := isolated (Classical.arbitrary X)
  obtain ⟨d, -, hd⟩ := closed_above a
  obtain ⟨b, hb, -⟩ := isolated (Classical.arbitrary Y)
  obtain ⟨u, hu⟩ := HasGenericPoint.out (X := Y)
  have ho : IsOpen ({(a, b)} : Set (X × Y)) := by
    rw [← singleton_prod_singleton]
    exact ha.prod hb
  refine ⟨⟨(a, b), fun h ↦ (vertical_iff _ _).mp h (fixes_open g _ hb)⟩,
    ⟨(Homeomorph.refl X).prodCongr g, ?_, ?_, ?_⟩, ⟨(a, b), ho, ?_, False.elim⟩,
    ?_, ?_, ?_, ?_, ?_⟩
  · intro h
    exact hn (Homeomorph.ext fun y ↦ congrArg Prod.snd (DFunLike.congr_fun h (a, y)))
  · intro z
    exact (vertical_iff _ _).trans ((not_congr g.injective.eq_iff).trans
      (vertical_iff _ _).symm)
  · intro z h e
    exact (vertical_iff _ _).mp h (congrArg Prod.snd e)
  · intro hc
    obtain ⟨y, hy⟩ := exists_ne b
    have he : u = b := (hu b).mem_open hb (mem_singleton _)
    have hby : b ⤳ y := he ▸ hu y
    exact hy (hby.mem_closed ((sections _).2 hc).2 (mem_singleton _))
  · intro z h h'
    exact (vertical_iff _ _).mp h' (fixes_open g _ ((sections _).1 h).2)
  · constructor
    · rintro ⟨z, hz, h⟩
      exact ⟨z.2, ((sections _).2 hz).2, (vertical_iff _ _).mp h⟩
    rintro ⟨y, hy, h⟩
    exact ⟨(d, y), closed_pair hd hy, (vertical_iff _ _).mpr h⟩
  · constructor
    · rintro e ⟨y, hy, h⟩
      have hc : IsClosed ({g y} : Set Y) := by simpa using g.isClosedMap _ hy
      have hh := e (d, u) (d, g y) (d, y) (specializes_prod.mpr ⟨specializes_rfl, hu _⟩)
        (specializes_prod.mpr ⟨specializes_rfl, hu _⟩)
        (closed_pair hd hc) ((vertical_iff _ _).mpr (fun he ↦ h (g.injective he)))
        (closed_pair hd hy) ((vertical_iff _ _).mpr h)
      exact h (congrArg Prod.snd hh)
    intro h _ y _ _ _ hy hy' _ _
    exact (h ⟨y.2, ((sections _).2 hy).2, (vertical_iff _ _).mp hy'⟩).elim
  · exact ⟨fun h y hy ↦ (vertical_iff _ _).mp (h (d, y) (closed_pair hd hy)),
      fun h z hz ↦ (vertical_iff _ _).mpr (h z.2 ((sections _).2 hz).2)⟩
  refine iff_false_intro ?_
  rintro ⟨_, z, hz, -⟩
  exact ChainAttachment.product_no_cut (F := X) (Y := Y) ⟨z, hz⟩

/-- Product marks from the second factor alone, with the controls needed
to double the other points while retaining commutativity. -/
theorem vertical_tests [RigidSpace X] [AbelianHomeomorphismGroup Y]
    (hi : InitialChain Y (Nat.card X)) (g : Y ≃ₜ Y) (hn : g ≠ Homeomorph.refl Y)
    (hg : FixedByAll g) :
    Marks (vertical X g) False (∃ y, IsClosed ({y} : Set Y) ∧ g y ≠ y)
      (¬∃ y, IsClosed ({y} : Set Y) ∧ g y ≠ y)
      (∀ y, IsClosed ({y} : Set Y) → g y ≠ y) False ∧
    MarkedFibres.Controlled (vertical X g) ∧
    ({y | g y = y}.Finite → {z | ¬vertical X g z}.Finite) ∧
    (¬TorsionHomeomorphismGroup Y → Nonperiodic (vertical X g)) := by
  have : ArtinianSpace X := inferInstanceAs (WellFoundedLT (Opens X))
  have : AlexandrovDiscrete X := ArtinianSpace.alexandrov
  have : HasGenericPoint Y := ArtinianEnds.End.generic_of_initial hi
  refine ⟨vertical_marks g hn, ?_, omitted_finite g, nonperiodic hg⟩
  obtain ⟨b, hb, -⟩ := isolated (Classical.arbitrary Y)
  refine controlled_components hi.preserves (fun x ↦ ⟨x, id, fun _ _ ↦ rfl⟩)
    ⟨?_, ?_⟩ hg ⟨b, fixes_open g _ hb⟩
  · intro e d _ _
    rw [RigidSpace.out e, RigidSpace.out d]
  intro e _ x _
  exact congrArg (fun p : X ≃ₜ X ↦ p x) (RigidSpace.out e)

end TopologyByExample.MarkedFibres.Moving
