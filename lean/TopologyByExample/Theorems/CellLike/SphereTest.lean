/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.TrackCompose
public import TopologyByExample.Theorems.CellLike.CylinderPass
public import TopologyByExample.Theorems.CellLike.PointedExtension
public import TopologyByExample.Theorems.CellLike.TrackLimit

/-!
# The sphere obstruction

The first coordinate detects the identity of the sphere,
whereas the whole tower becomes constant on objects of
smaller dimension. Test passage preserves nonvanishing under
pullback, and finite samples detect it on order complexes.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

namespace Adams.Tower

open Generators Syzygy

variable {m : ℕ} (T : Tower m) {X Y : SSet.{0}}

/-- The chosen constant value. -/
def origin : Simplex 0 ⟶ T.target := Sphere.point m ≫ T.sphere.desc

/-- The tower detects the given map into the sphere. -/
def Essential (f : X ⟶ Sphere m) : Prop :=
  ¬ Nonempty (Track (f ≫ T.sphere.desc) (toPoint X ≫ T.origin))

theorem sphere_nonzero : T.Essential (𝟙 (Sphere m)) := by
  rintro ⟨t⟩
  let p : T.target ⟶ (one m).space := T.atFloor 0 ≫ T.initial.coord.hom
  let c := (one m).universal.gen.val ()
  have hc : Pure m c.val := (one m).universal.gen.pure ()
  have he : (𝟙 (Sphere m) ≫ T.sphere.desc) ≫ p = startMap m := by
    rw [Category.id_comp]
    exact T.initial.sphere
  have hz := (t.post p).act_eq c
  rw [he, start_gen, Category.assoc, act_comp,
    (Simplex.acyclic 0).zero (pure_act (T.origin ≫ p) hc) T.positive, map_zero] at hz
  exact Sphere.nonzero T.positive hz

variable {T} {f g : X ⟶ Sphere m}

namespace Essential

theorem pre (h : T.Essential f) (e : Y ⟶ X) (he : Passes T.target e) :
    T.Essential (e ≫ f) := by
  unfold Essential at *
  have eq : e ≫ toPoint X = toPoint Y := SSet.stdSimplex.ext₀
  rw [Category.assoc, ← eq, Category.assoc]
  exact fun ⟨t⟩ ↦ h (he.reflect t)

theorem move (h : T.Essential f) (hm : 2 ≤ m) (t : Track f g) : T.Essential g := by
  rintro ⟨s⟩
  exact h (Track.compose (fun _ ↦ T.point_simplex hm _ _) (t.post _) s)

theorem low (h : T.Essential f) [Y.HasDimensionLT m] (u : X ⟶ Y)
    (v : Y ⟶ Sphere m) (e : f = u ≫ v) : False := by
  apply h
  have eq : u ≫ toPoint Y = toPoint X := SSet.stdSimplex.ext₀
  rw [e, Category.assoc, T.target_low (v ≫ T.sphere.desc) (toPoint _ ≫ T.origin),
    ← Category.assoc, eq]
  exact ⟨Track.stay _⟩

theorem finite {P : Type} [PartialOrder P] {f : Flags P ⟶ Sphere m} (h : T.Essential f) :
    ∃ s : Finset P, T.Essential (Flags.incl s ≫ f) := by
  obtain ⟨s, hs⟩ := Flags.finite_obstruction (T := T) h
  refine ⟨s, ?_⟩
  unfold Essential
  have eq : Flags.incl s ≫ toPoint _ = toPoint _ := SSet.stdSimplex.ext₀
  rw [Category.assoc, ← eq, Category.assoc]
  exact hs

end Essential

end Adams.Tower

end TopologyByExample.CellLike
