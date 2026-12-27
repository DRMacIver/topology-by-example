/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.AlgebraicTopology.FundamentalGroupoid.FundamentalGroup
public import Mathlib.Topology.Homotopy.Contractible
import Mathlib.AlgebraicTopology.FundamentalGroupoid.InducedMaps

/-!
# Sections of maps on fundamental groups

Homotopy sections split the induced map on fundamental groups. Keeping track of
base points makes this compatible with *other* maps which are nullhomotopic
on the section. This is convenient for families of retracts with different centres.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

noncomputable section

open Function CategoryTheory FundamentalGroup

namespace TopologyByExample

namespace FundamentalSections

variable {X Y Z : Type*} [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace Z]

/-- The composition formula with the actual images as base points. -/
theorem map_comp (g : C(Y, Z)) (f : C(X, Y)) (x : X) (a : FundamentalGroup X x) :
    FundamentalGroup.map (g.comp f) x a =
      FundamentalGroup.map g (f x) (FundamentalGroup.map f x a) := by
  rcases a with ⟨b⟩
  exact Quotient.inductionOn b fun _ ↦ rfl

/-- Maps homotopic without fixing a base point induce the same homomorphism
after transport by an isomorphism in the target. -/
theorem homotopic {f g : C(X, Y)} (h : f.Homotopic g) (x : X) :
    ∃ e : FundamentalGroup Y (f x) ≃* FundamentalGroup Y (g x),
      ∀ a, e (FundamentalGroup.map f x a) = FundamentalGroup.map g x a := by
  obtain ⟨H⟩ := h
  let α := asIso (FundamentalGroupoidFunctor.homotopicMapsNatIso H)
  refine ⟨(α.app (FundamentalGroupoid.mk x)).conj, fun a ↦ ?_⟩
  apply congrArg CategoryTheory.End.of
  change (α.inv.app _) ≫ (FundamentalGroupoid.map f).map a.asHom ≫ α.hom.app _ =
    (FundamentalGroupoid.map g).map a.asHom
  rw [α.hom.naturality, Iso.inv_hom_id_app_assoc]

/-- In particular, nullhomotopic maps kill every loop class. -/
theorem map_one_of_nullhomotopic {f : C(X, Y)} (h : f.Nullhomotopic)
    (x : X) (a : FundamentalGroup X x) : FundamentalGroup.map f x a = 1 := by
  obtain ⟨y, h⟩ := h
  obtain ⟨e, he⟩ := homotopic h x
  apply e.injective
  rw [he, map_one]
  rcases a with ⟨p⟩
  refine Quotient.inductionOn p fun γ ↦ ?_
  apply congrArg CategoryTheory.End.of
  apply Quotient.sound
  exact ⟨(Path.Homotopy.refl (Path.refl y)).cast (by ext; rfl) rfl⟩

/-- Changing the base point in the source can also be absorbed into the target. -/
theorem transport (f : C(X, Y)) {x x' : X} (p : Path x x') :
    ∃ e : FundamentalGroup Y (f x) ≃* FundamentalGroup Y (f x'),
      ∀ a, FundamentalGroup.map f x' (fundamentalGroupMulEquivOfPath p a) =
        e (FundamentalGroup.map f x a) := by
  let α : FundamentalGroupoid.mk x ≅ FundamentalGroupoid.mk x' :=
    (Groupoid.isoEquivHom ..).symm ⟦p⟧
  let F := FundamentalGroupoid.map f
  exact ⟨(F.mapIso α).conj, fun a ↦ congrArg CategoryTheory.End.of (F.map_conj α a)⟩

variable [PathConnectedSpace X]

/-- Map a loop by a section, then transport it to a chosen base point. -/
def lift (s : C(Y, X)) (x : X) (y : Y) :
    FundamentalGroup Y y →* FundamentalGroup X x :=
  (fundamentalGroupMulEquivOfPathConnected (s y) x).toMonoidHom.comp (FundamentalGroup.map s y)

/-- The image of a lifted class under another map is given, up to isomorphism,
by the composition on spaces. -/
theorem map_lift (r : C(X, Z)) (s : C(Y, X)) (x : X) (y : Y) :
    ∃ e : FundamentalGroup Z (r (s y)) ≃* FundamentalGroup Z (r x),
      ∀ a, FundamentalGroup.map r x (lift s x y a) =
        e (FundamentalGroup.map (r.comp s) y a) := by
  obtain ⟨e, he⟩ := transport r (PathConnectedSpace.somePath (s y) x)
  refine ⟨e, fun a ↦ ?_⟩
  rw [map_comp]
  exact he _

/-- A map homotopically constant on the section kills the corresponding subgroup. -/
theorem map_lift_one {r : C(X, Z)} {s : C(Y, X)} (h : (r.comp s).Nullhomotopic)
    (x : X) (y : Y) (a : FundamentalGroup Y y) :
    FundamentalGroup.map r x (lift s x y a) = 1 := by
  obtain ⟨_, he⟩ := map_lift r s x y
  rw [he, map_one_of_nullhomotopic h, map_one]

/-- After a suitable change of base point the projection splits the lifted homomorphism. -/
theorem split {r : C(X, Y)} {s : C(Y, X)}
    (h : (r.comp s).Homotopic (ContinuousMap.id Y)) (x : X) (y : Y) :
    ∃ e : FundamentalGroup Y (r x) ≃* FundamentalGroup Y y,
      LeftInverse (e.toMonoidHom.comp (FundamentalGroup.map r x)) (lift s x y) := by
  obtain ⟨e, he⟩ := map_lift r s x y
  obtain ⟨d, hd⟩ := homotopic h y
  refine ⟨e.symm.trans d, fun a ↦ ?_⟩
  change d (e.symm (FundamentalGroup.map r x (lift s x y a))) = a
  rw [he, e.symm_apply_apply, hd]
  rcases a with ⟨b⟩
  exact Quotient.inductionOn b fun _ ↦ rfl


open Filter Set

/-- If maps eventually contract on each compact set, every fixed loop class
is eventually killed. The contractions need not have a common centre. -/
theorem eventually_map_one {ι X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    {l : Filter ι} (r : ι → C(X, Y))
    (h : ∀ K : Set X, IsCompact K → ∀ᶠ i in l, ((r i).restrict K).Nullhomotopic)
    (x : X) (a : FundamentalGroup X x) :
    ∀ᶠ i in l, FundamentalGroup.map (r i) x a = 1 := by
  rcases a with ⟨b⟩
  refine Quotient.inductionOn b fun γ ↦ ?_
  let K := range γ
  let y : K := ⟨x, 0, γ.source⟩
  let δ : Path y y := {
    toFun t := ⟨γ t, mem_range_self t⟩
    continuous_toFun := γ.continuous.subtype_mk _
    source' := Subtype.ext γ.source
    target' := Subtype.ext γ.target }
  filter_upwards [h K (isCompact_range γ.continuous)] with i hi
  exact map_one_of_nullhomotopic hi y (.fromPath (.mk δ))

end FundamentalSections


end TopologyByExample
