/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.FiniteT0.PromotedCorePart01
import Mathlib.GroupTheory.FreeGroup.NielsenSchreier
import Mathlib.Tactic.TypeStar

/-!
# Free fundamental groups for arbitrary posets of height at most one

The labels of strict inequalities lift independently to a free group,
since two such inequalities cannot compose. The resulting functor on
the groupoid completion embeds the vertex group in a free group.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open CategoryTheory Topology

namespace TopologyByExample.FinitePoset

variable {X : Type*} [PartialOrder X]

private noncomputable def labelFunctor (h : HeightAtMostOne X) (x : FreeGroupoid X) :
    X ⥤ SingleObj (FreeGroup (End x)) := by
  classical
  let L {a b : X} (f : a ⟶ b) : FreeGroup (End x) :=
    if a = b then 1 else FreeGroup.of (retractionValue x (FreeGroupoid.homMk f))
  have hi {a : X} (f : a ⟶ a) : L f = 1 := ite_eq_left rfl
  refine ⟨fun _ ↦ SingleObj.star _, fun f ↦ L f, fun _ ↦ hi _, ?_⟩
  intro a b c f g
  change L (f ≫ g) = L g * L f
  by_cases hab : a = b
  · subst b
    rw [hi, mul_one, Subsingleton.elim (f ≫ g) g]
  by_cases hbc : b = c
  · subst c
    rw [hi, one_mul, Subsingleton.elim (f ≫ g) f]
  exact (h a b c (lt_of_le_of_ne f.le hab) (lt_of_le_of_ne g.le hbc)).elim

private theorem labelFunctor_project (h : HeightAtMostOne X) (x : FreeGroupoid X) :
    FreeGroupoid.lift (labelFunctor h x) ⋙
      SingleObj.mapHom _ _ (FreeGroup.lift (id : End x → End x)) = vertexRetraction x := by
  apply FreeGroupoid.lift_unique'
  rw [← Functor.assoc, FreeGroupoid.lift_spec]
  apply Functor.hext (fun _ ↦ Subsingleton.elim _ _)
  intro a b f
  apply heq_of_eq
  change FreeGroup.lift (id : End x → End x) ((labelFunctor h x).map f) =
    retractionValue x (FreeGroupoid.homMk f)
  by_cases hab : a = b
  · subst b
    rw [Subsingleton.elim f (𝟙 a), CategoryTheory.Functor.map_id, SingleObj.id_as_one, map_one]
    change (1 : End x) = retractionValue x ((FreeGroupoid.of X).map (𝟙 a))
    rw [CategoryTheory.Functor.map_id, retractionValue_id]
  simp [labelFunctor, hab]

/-- The vertex groups of the groupoid completion are free, even for an infinite poset. -/
theorem free_vertex_group (h : HeightAtMostOne X) (x : FreeGroupoid X) :
    IsFreeGroup (End x) := by
  let F := FreeGroupoid.lift (labelFunctor h x)
  let φ : End x →* FreeGroup (End x) :=
    { toFun := fun g ↦ F.map g.asHom
      map_one' := F.map_id _
      map_mul' := fun a b ↦ F.map_comp b.asHom a.asHom }
  have hinj : Function.Injective φ := by
    refine (injective_iff_map_eq_one φ).mpr fun g hg ↦ ?_
    apply End.ext
    apply eq_one_of_retractionValue_eq_one x
    have he := congrArg (fun K : FreeGroupoid X ⥤ SingleObj (End x) ↦ (K.map g.asHom : End x))
      (labelFunctor_project h x)
    change FreeGroup.lift (id : End x → End x) (φ g) = retractionValue x g.asHom at he
    rw [hg, map_one] at he
    exact he.symm
  exact IsFreeGroup.ofMulEquiv (MonoidHom.ofInjective hinj).symm

/-- The fundamental groups of a poset of height at most one in its upper-set
topology are free, with no finiteness assumption. -/
theorem free_fundamentalGroup (h : HeightAtMostOne X) (x : X) :
    IsFreeGroup (FundamentalGroup (WithUpperSet X) (WithUpperSet.toUpperSet x)) := by
  have := free_vertex_group h (FreeGroupoid.mk x)
  exact IsFreeGroup.ofMulEquiv (withUpperSetFundamentalGroupMulEquiv x).symm

end TopologyByExample.FinitePoset
