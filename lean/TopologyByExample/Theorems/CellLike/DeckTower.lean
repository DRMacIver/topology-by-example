/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.DeckPass
public import TopologyByExample.Theorems.CellLike.ShadeCone
public import TopologyByExample.Theorems.CellLike.SphereTest

/-!
# Detecting the sphere test on a finite order complex

The last-vertex map from decorated subdivision passes the
tower test. Thus an essential map from any simplicial set
remains essential on the order complex of a finite set of its
decorated simplices.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

namespace Adams.Tower

variable {m : ℕ} (T : Tower m) (hm : 2 ≤ m)

include hm in
theorem deck (X : SSet.{0}) : Passes T.target (Deck.last X) := by
  have h : Moves T.target := fun _ ↦ T.point_simplex hm _ _
  apply Deck.passes h
  intro n
  obtain ⟨p⟩ := (Deck.acyclic n).point
  let := point_mono p
  exact Passes.of_point h (T.point_acyclic hm (Deck.acyclic n) p) (T.point_simplex hm _ _)

variable {T} {P : Type} [PartialOrder P] {X : SSet.{0}}

namespace Essential

theorem nonempty {f : Flags P ⟶ Sphere m} (h : T.Essential f) : Nonempty P := by
  by_contra hp
  have he : f ≫ T.sphere.desc = toPoint _ ≫ T.origin := by
    apply NatTrans.ext
    funext k
    apply ConcreteCategory.hom_ext
    intro x
    change Vtx k →o P at x
    exact (hp ⟨x 0⟩).elim
  apply h
  rw [he]
  exact ⟨Track.stay _⟩

include hm in
theorem reduce {f : X ⟶ Sphere m} (h : T.Essential f) :
    ∃ s : Finset (Shade X), T.Essential (Flags.incl s ≫ Deck.last X ≫ f) :=
  (h.pre _ (T.deck hm X)).finite

end Essential

include hm in
theorem start_flags (T : Tower m) :
    ∃ s : Finset (Shade (Sphere m)), T.Essential (Flags.incl s ≫ Deck.last (Sphere m)) := by
  obtain ⟨s, hs⟩ := T.sphere_nonzero.reduce hm
  rw [Category.comp_id] at hs
  exact ⟨s, hs⟩

end Adams.Tower

end TopologyByExample.CellLike
