/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.Track

/-!
# Moving lifts along homotopies

If either inclusion of an endpoint in an interval is good,
restriction of function spaces admits path lifting. The lift
can also be prescribed on any subcomplex throughout the move.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

variable {A B C X Y Z : SSet.{0}} {e : A ⟶ B} {d : X ⟶ Y}

/-- Both choices of endpoint admit parametric extensions. -/
def Moves (Z : SSet.{0}) : Prop := ∀ i : Fin 2, Good Z (vertex i)

theorem Moves.power (h : Moves Z) (K : SSet.{0}) : Moves (Maps K Z) :=
  fun i ↦ (h i).power _

namespace Moves

variable (h : Moves Z)

include h

theorem extend [Mono e] (i : Fin 2) (u : Simplex 1 ⊗ A ⟶ Z) (v : B ⟶ Z)
    (he : along i A ≫ u = e ≫ v) :
    ∃ t : Simplex 1 ⊗ B ⟶ Z, Simplex 1 ◁ e ≫ t = u ∧ along i B ≫ t = v := by
  have hw : vertex i ▷ A ≫ u = Simplex 0 ◁ e ≫ snd _ _ ≫ v :=
    congrArg (fun z ↦ snd (Simplex 0) A ≫ z) he
  obtain ⟨t, ht, ht'⟩ := h i e _ _ hw
  exact ⟨t, ht, congrArg (fun z ↦ along (0 : Fin 1) B ≫ z) ht'⟩

variable [Mono d] {a b : B ⟶ Maps X Z}

theorem forward (w : Track a b) (u : B ⟶ Maps Y Z) (hu : u ≫ restrictMap d Z = a) :
    ∃ v : B ⟶ Maps Y Z, v ≫ restrictMap d Z = b ∧
      ∃ t : Track u v, t.hom ≫ restrictMap d Z = w.hom := by
  let j := (⊥ : B.Subcomplex).ι
  let t₀ := snd (Simplex 1) _ ≫ j ≫ u
  have hz : t₀ ≫ restrictMap d Z = Simplex 1 ◁ j ≫ w.hom := by
    apply NatTrans.ext
    funext n
    apply ConcreteCategory.hom_ext
    exact fun x ↦ (show False from x.2.property).elim
  have he := congrArg (fun z ↦ snd (Simplex 0) B ≫ z) (hu.trans w.start.symm)
  obtain ⟨t, _, ht, hp⟩ := (h 0).relative t₀ (snd _ _ ≫ u) w.hom rfl hz he
  refine ⟨along (1 : Fin 2) _ ≫ t, ?_, ⟨t, ?_, rfl⟩, hp⟩
  · rw [Category.assoc, hp, w.finish]
  · exact congrArg (fun z ↦ along (0 : Fin 1) B ≫ z) ht

theorem backward [Mono e] (w : Track a b) (u : A ⟶ Maps Y Z) (v : B ⟶ Maps Y Z)
    (hv : v ≫ restrictMap d Z = b) (s : Track u (e ≫ v))
    (hs : s.hom ≫ restrictMap d Z = Simplex 1 ◁ e ≫ w.hom) :
    ∃ t : B ⟶ Maps Y Z, e ≫ t = u ∧ t ≫ restrictMap d Z = a := by
  have he := congrArg (fun z ↦ snd (Simplex 0) B ≫ z) (hv.trans w.finish.symm)
  obtain ⟨t, ht, _, hp⟩ := (h 1).relative s.hom (snd _ _ ≫ v) w.hom
    (congrArg (fun z ↦ snd (Simplex 0) A ≫ z) s.finish) hs he
  refine ⟨along (0 : Fin 2) _ ≫ t, ?_, ?_⟩
  · rw [← Category.assoc, ← along_map, Category.assoc, ht, s.start]
  · rw [Category.assoc, hp, w.start]

end Moves

end TopologyByExample.CellLike
