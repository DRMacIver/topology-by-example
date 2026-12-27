/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.RelativeTrack

/-!
# Cancellation and descent of extensions

If a composite extends in all parameters, it suffices for
cancellation of the last map that maps to all powers of the
target descend along it up to homotopy. Cancellation of the
first map uses comparison of two extensions instead.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

variable {A B C X Y Z : SSet.{0}} {e : A ⟶ B} {d : X ⟶ Y} {g : B ⟶ C}

/-- Every map to a power of the target descends up to homotopy. -/
def Descends (Z : SSet.{0}) (f : B ⟶ C) : Prop :=
  ∀ (K : SSet.{0}) (u : B ⟶ Maps K Z), ∃ v : C ⟶ Maps K Z, Nonempty (Track u (f ≫ v))

namespace Good

theorem of_lifts (h : ∀ ⦃X Y : SSet.{0}⦄ (d : X ⟶ Y) [Mono d]
    (u : A ⟶ Maps Y Z) (v : B ⟶ Maps X Z), u ≫ restrictMap d Z = e ≫ v →
    ∃ w : B ⟶ Maps Y Z, e ≫ w = u ∧ w ≫ restrictMap d Z = v) : Good Z e := by
  intro X Y d _
  apply ExtendPair.symm
  rw [extendPair_iff_lifting]
  constructor
  intro u v sq
  obtain ⟨w, hw, hw'⟩ := h d u v sq.w
  exact ⟨⟨⟨w, hw, hw'⟩⟩⟩

theorem descend [Mono e] (h : Good Z (e ≫ g)) (hz : Moves Z) (hg : Descends Z g) :
    Good Z e := by
  apply of_lifts
  intro X Y d _ u v he
  obtain ⟨v', ⟨t⟩⟩ := hg X v
  obtain ⟨u', hu', s, hs⟩ := hz.forward (t.pre e) u he
  rw [← Category.assoc] at hu'
  obtain ⟨w, hw, hw'⟩ := h.lift u' v' hu'
  rw [Category.assoc] at hw
  subst u'
  exact hz.backward t u (g ≫ w) (by rw [Category.assoc, hw']) s hs

theorem cancel_first [Mono g] (h : Good Z (e ≫ g)) (hz : Moves Z) (he : Good Z e) :
    Good Z g := by
  apply of_lifts
  intro X Y d _ u v hu
  obtain ⟨w, hw, hw'⟩ := h.lift (e ≫ u) v (by rw [Category.assoc, hu, Category.assoc])
  obtain ⟨s, hs⟩ := he.compare (u := u) (v := g ≫ w) (d := d)
    (by rw [← Category.assoc, hw]) (by rw [Category.assoc, hw', hu])
  apply hz.backward (Track.stay v) u w hw' s
  rw [hs, hu]
  rfl

end Good

end TopologyByExample.CellLike
