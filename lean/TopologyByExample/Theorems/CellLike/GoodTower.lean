/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.WallExtension
public import TopologyByExample.Theorems.CellLike.TowerTarget
public import TopologyByExample.Theorems.CellLike.ExtensionLaws

/-!
# Parametric extensions into the inverse limit

The product boundary is the pushout of the maps prescribing
the domain and the parameter boundary. Relative extensions
from these pushouts solve all parametric problems.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

open SSet.Subcomplex

variable {X Y Z : SSet.{0}}

theorem extendPair_of_union (U : X.Subcomplex) (V : Y.Subcomplex)
    (h : ∀ u : (U.unionProd V : SSet.{0}) ⟶ Z, ∃ w, (U.unionProd V).ι ≫ w = u) :
    ExtendPair Z U.ι V.ι := by
  intro u v he
  let s := unionProd.isPushout U V
  obtain ⟨w, hw⟩ := h (s.desc u v he)
  refine ⟨w, ?_, ?_⟩
  · rw [← unionProd.ι₁_ι U V, Category.assoc, hw, s.inl_desc]
  · rw [← unionProd.ι₂_ι U V, Category.assoc, hw, s.inr_desc]

namespace Adams.Tower

variable {m : ℕ} (T : Tower m) (hm : 2 ≤ m)

include hm

theorem good_subcomplex {A : X.Subcomplex} (hx : Acyclic X)
    (ha : ScalarZero A) (hr : Resolves A) : Good T.target A.ι := by
  apply Good.boundary
  intro p
  apply extendPair_of_union
  intro u
  obtain ⟨w, hw⟩ := extends_wall hm hx ha hr p (T.canonical.pre u)
  exact ⟨w.desc, by rw [← Assignment.desc_pre, hw, canonical_pre]⟩

theorem good_mono (f : X ⟶ Y) [Mono f] (hy : Acyclic Y)
    (hx : ScalarZero X) (hr : Resolves X) : Good T.target f := by
  have he (x : H (SSet.Subcomplex.range f)) :
      act (inv (toRange f)) (act (toRange f) x) = x := by
    rw [← act_comp, IsIso.inv_hom_id, act_id]
  rw [← toRange_ι f]
  apply Good.comp (Good.iso _)
  apply T.good_subcomplex hm hy
  · exact hx.retract he
  · exact hr.retract he

theorem good_acyclic (f : X ⟶ Y) [Mono f] (hx : Acyclic X) (hy : Acyclic Y) :
    Good T.target f := T.good_mono hm f hy hx.scalar hx.resolves

theorem good_projective (f : Space 1 ⟶ Y) [Mono f] (hy : Acyclic Y) :
    Good T.target f :=
  T.good_mono hm f hy (Space.scalar_zero 0) Space.projective_resolves

end Adams.Tower

end TopologyByExample.CellLike
