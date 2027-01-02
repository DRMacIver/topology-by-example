/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.Condensed.Yoneda
public import Mathlib.CategoryTheory.Subobject.Lattice
public import Mathlib.Condensed.Limits
import Mathlib.Topology.Category.TopCat.EpiMono
import TopologyByExample.Theorems.Condensed.Monomorphisms

/-!
# Subobjects specified by subsets of points

Pulling a subspace back along the adjunction unit gives the entire subsheaf of
sections landing pointwise in the specified subset. This construction commutes
with inverse images, even for subsets which are neither open nor closed.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open CategoryTheory Opposite CondensedSet

universe u

namespace TopologyByExample.CondensedTopology.Ordinary

variable {X Y Z : CondensedSet.{u}}

/-- Factorization through a pulled back subobject is tested on the composite. -/
theorem factors_pullback_iff (f : Y ⟶ X) (S : Subobject X) (g : Z ⟶ Y) :
    ((Subobject.pullback f).obj S).Factors g ↔ S.Factors (g ≫ f) := by
  let P := (Subobject.pullback f).obj S
  have h := Subobject.isPullback f S
  constructor
  · intro hg
    rw [← P.factorThru_arrow g hg, Category.assoc, ← h.w, ← Category.assoc]
    exact Subobject.factors_comp_arrow _
  · intro hg
    exact (P.factors_iff _).mpr
      ⟨h.lift (S.factorThru _ hg) g (S.factorThru_arrow _ hg), h.lift_snd _ _ _⟩

/-- The inclusion of a subspace. -/
def subspaceMap {W : TopCat.{u + 1}} (U : Set W) : TopCat.of U ⟶ W :=
  TopCat.ofHom ⟨Subtype.val, continuous_subtypeVal⟩

/-- Subspace inclusions give monomorphisms. -/
theorem mono_subspaceMap {W : TopCat.{u + 1}} (U : Set W) :
    Mono (topCatToCondensedSet.map (subspaceMap U)) := by
  refine (mono_iff_injective_app _).mpr fun K a b h ↦ ?_
  exact ContinuousMap.ext fun k ↦ Subtype.ext
    (congrArg (fun z : C(K, W) ↦ z k) h)

/-- The subobject of sections with all values in the subset of points `U`. -/
def pointSubobject (U : Set (condensedSetToTopCat.obj X)) : Subobject X :=
  (Subobject.pullback (topCatAdjunctionUnit X)).obj
    (@Subobject.mk _ _ _ _ _ (mono_subspaceMap U))

/-- A continuous map with image in a subspace, viewed as a map to the subspace. -/
def subspaceLift {V W : TopCat.{u + 1}} (U : Set W) (f : V ⟶ W)
    (h : ∀ v, f v ∈ U) : V ⟶ TopCat.of U :=
  TopCat.ofHom ⟨fun v ↦ ⟨f v, h v⟩, f.hom.continuous.subtype_mk _⟩

/-- A map into a condensed set factors through the specified subobject exactly when
its image on points is in the subset. -/
theorem factors_pointSubobject_iff (U : Set (condensedSetToTopCat.obj X)) (f : Y ⟶ X) :
    (pointSubobject U).Factors f ↔ ∀ y : (condensedSetToTopCat.obj Y), toTopCatMap f y ∈ U := by
  let i := subspaceMap U
  unfold pointSubobject
  rw [factors_pullback_iff]
  change (∃ g : Y ⟶ topCatToCondensedSet.obj (TopCat.of U),
    g ≫ topCatToCondensedSet.map i = f ≫ topCatAdjunction.unit.app X) ↔ _
  rw [← topCatAdjunction.homEquiv_id, ← topCatAdjunction.homEquiv_naturality_left,
    Category.comp_id]
  constructor
  · rintro ⟨g, hg⟩ y
    obtain ⟨k, rfl⟩ := (topCatAdjunction.homEquiv Y (TopCat.of U)).surjective g
    rw [← topCatAdjunction.homEquiv_naturality_right] at hg
    have e := (topCatAdjunction.homEquiv Y (condensedSetToTopCat.obj X)).injective hg
    change condensedSetToTopCat.map f y ∈ U
    rw [← e]
    exact (k y).property
  · intro h
    let k : (condensedSetToTopCat.obj Y) ⟶ TopCat.of U :=
      subspaceLift U (condensedSetToTopCat.map f) h
    refine ⟨topCatAdjunction.homEquiv _ _ k, ?_⟩
    rw [← topCatAdjunction.homEquiv_naturality_right]
    rfl

/-- The action on points of a probe of a condensed set. -/
def probePoints {K : CompHaus.{u}} (f : obj K ⟶ X) : K → condensedSetToTopCat.obj X :=
  fun k ↦ toTopCatMap f (point k)

/-- Factorization for a section tests every value on its compact domain. -/
theorem factors_probe_iff (U : Set (condensedSetToTopCat.obj X)) {K : CompHaus.{u}}
    (f : obj K ⟶ X) : (pointSubobject U).Factors f ↔ ∀ k, probePoints f k ∈ U := by
  rw [factors_pointSubobject_iff]
  exact (pointEquiv K).surjective.forall

/-- The map defined by an arbitrary section returns its point values. -/
theorem probePoints_ofSection {K : CompHaus.{u}} (x : X.obj.obj (op K)) (k : K) :
    probePoints (ofSection K X x) k = X.obj.map ((CompHaus.of PUnit.{u + 1}).const k).op x :=
  rfl

/-- Subobjects specified by points are stable under arbitrary base change. -/
theorem pullback_pointSubobject (f : Y ⟶ X) (U : Set (condensedSetToTopCat.obj X)) :
    (Subobject.pullback f).obj (pointSubobject U) =
      pointSubobject (condensedSetToTopCat.map f ⁻¹' U) := by
  have h {T : CondensedSet.{u}} (g : T ⟶ Y) :
      ((Subobject.pullback f).obj (pointSubobject U)).Factors g ↔
        (pointSubobject (condensedSetToTopCat.map f ⁻¹' U)).Factors g := by
    rw [factors_pullback_iff, factors_pointSubobject_iff, factors_pointSubobject_iff]
    rfl
  exact le_antisymm (Subobject.le_of_factors ((h _).mp (Subobject.factors_self _)))
    (Subobject.le_of_factors ((h _).mpr (Subobject.factors_self _)))

/-- The image of a subobject on the one-point test space. -/
def subobjectPoints (S : Subobject X) : Set (condensedSetToTopCat.obj X) :=
  Set.range (condensedSetToTopCat.map S.arrow)

/-- Among all subobjects with image in a given subset, the one specified by the
point test is largest. -/
theorem pointSubobject_gc (X : CondensedSet.{u}) :
    GaloisConnection (subobjectPoints (X := X)) pointSubobject := by
  intro S U
  change Set.range (condensedSetToTopCat.map S.arrow) ⊆ U ↔ _
  rw [Set.range_subset_iff]
  exact (factors_pointSubobject_iff U S.arrow).symm.trans
    ⟨Subobject.le_of_factors, fun h ↦ Subobject.factors_of_le _ h (Subobject.factors_self _)⟩

/-- Taking the subobject specified by a subset and then taking points recovers that
subset. The opposite composite is a closure operator on the ambient subobject order. -/
def pointSubobjectGI (X : CondensedSet.{u}) :
    GaloisInsertion (subobjectPoints (X := X)) pointSubobject :=
  (pointSubobject_gc X).toGaloisInsertion fun U x hx ↦ by
    let K := CompHaus.of PUnit.{u + 1}
    let f : obj K ⟶ X := ofSection K X x
    have e (k : K) : probePoints f k = x := (homEquiv K X).apply_symm_apply x
    let S := pointSubobject U
    have hf : S.Factors f :=
      (factors_probe_iff U f).mpr fun k ↦ (e k).symm ▸ hx
    refine ⟨probePoints (S.factorThru f hf) PUnit.unit, ?_⟩
    change probePoints (S.factorThru f hf ≫ S.arrow) PUnit.unit = x
    rw [S.factorThru_arrow]
    exact e _

/-- The value of the specified subobject on points is precisely the original subset. -/
theorem subobjectPoints_pointSubobject (U : Set (condensedSetToTopCat.obj X)) :
    subobjectPoints (pointSubobject U) = U :=
  (pointSubobjectGI X).l_u_eq U

/-- Inclusion of arbitrary subsets is reflected and preserved by their subobjects. -/
theorem pointSubobject_le_iff (U V : Set (condensedSetToTopCat.obj X)) :
    pointSubobject U ≤ pointSubobject V ↔ U ⊆ V :=
  (pointSubobjectGI X).u_le_u_iff

/-- Binary intersections are computed in the full subobject order. -/
theorem pointSubobject_inter (U V : Set (condensedSetToTopCat.obj X)) :
    pointSubobject (U ∩ V) = pointSubobject U ⊓ pointSubobject V :=
  (pointSubobject_gc X).u_inf

/-- The empty intersection gives the largest subobject. -/
theorem pointSubobject_univ : pointSubobject (Set.univ : Set (condensedSetToTopCat.obj X)) = ⊤ :=
  (pointSubobject_gc X).u_top

end TopologyByExample.CondensedTopology.Ordinary
