/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.Condensed.Comparison

/-!
# Compact Hausdorff spaces represent evaluation

The condensation of a small compact Hausdorff space represents evaluation on that space.
Evaluation at the identity section gives the correspondence despite the lift in `Ordinary.obj`.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open CategoryTheory Opposite

universe u

namespace TopologyByExample.CondensedTopology.Ordinary

variable (K : CompHaus.{u}) (X : CondensedSet.{u})

/-- The map represented by a section pulls it back along each probe. -/
noncomputable def ofSection (x : X.obj.obj (op K)) : obj K ⟶ X where
  hom :=
    { app := fun T ↦ ↾fun g ↦
        X.obj.map (CompHausLike.ofHom _ ((sectionEquiv K T.unop).symm g)).op x
      naturality := by
        intro S T f
        ext g
        let e : S.unop ⟶ K := CompHausLike.ofHom _ ((sectionEquiv K S.unop).symm g)
        change X.obj.map (e.op ≫ f) x = X.obj.map f (X.obj.map e.op x)
        rw [Functor.map_comp]
        rfl }

/-- Evaluating at the identity identifies maps out of a compact Hausdorff space with sections. -/
noncomputable def homEquiv : (obj K ⟶ X) ≃ X.obj.obj (op K) where
  toFun f := f.hom.app (op K) (sectionEquiv K K (ContinuousMap.id K))
  invFun := ofSection K X
  left_inv f := by
    apply Condensed.hom_ext
    intro T
    ext g
    let e : T.unop ⟶ K := CompHausLike.ofHom _ ((sectionEquiv K T.unop).symm g)
    exact (f.hom.naturality_apply e.op (sectionEquiv K K (ContinuousMap.id K))).symm
  right_inv x := by
    change X.obj.map (𝟙 (op K)) x = x
    rw [X.obj.map_id]
    rfl

variable {X} {Y : CondensedSet.{u}}

/-- Postcomposition acts on the represented section by the corresponding component. -/
theorem homEquiv_comp (f : obj K ⟶ X) (g : X ⟶ Y) :
    homEquiv K Y (f ≫ g) = g.hom.app (op K) (homEquiv K X f) :=
  rfl

/-- Precomposition pulls the represented section back along the test map. -/
theorem homEquiv_precomp {K L : CompHaus.{u}} (e : K ⟶ L) (f : obj L ⟶ X) :
    homEquiv K X (map e.hom.hom ≫ f) = X.obj.map e.op (homEquiv L X f) :=
  f.hom.naturality_apply e.op (sectionEquiv L L (ContinuousMap.id L))

/-- Condensation gives a bijection on maps out of a compact Hausdorff space. -/
theorem map_bijective (X : Type u) [TopologicalSpace X] :
    Function.Bijective (map (Y := K) (X := X)) := by
  rw [← (homEquiv K (obj X)).bijective.of_comp_iff' (map (Y := K) (X := X))]
  exact (sectionEquiv X K).bijective

/-- Every condensed map from a compact Hausdorff space to a space is induced by a map of spaces. -/
theorem map_surjective (X : Type u) [TopologicalSpace X] :
    Function.Surjective (map (Y := K) (X := X)) :=
  (map_bijective K X).2

end TopologyByExample.CondensedTopology.Ordinary
