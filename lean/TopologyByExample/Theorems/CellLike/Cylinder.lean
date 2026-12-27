/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.Prism

/-!
# The simplicial mapping cylinder

Represent a simplex over the top of the interval by a simplex
of the codomain. Everywhere else retain the time and a simplex
of the domain. This makes both inclusions visibly injective.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

variable {E B : SSet.{0}} (f : E ⟶ B) {k l m : SimplexCategoryᵒᵖ}

namespace Cyl

/-- Time coordinates outside the copy of the codomain. -/
abbrev Time (k : SimplexCategoryᵒᵖ) :=
  {t : (Simplex 1).obj k // t ≠ SSet.stdSimplex.const 1 1 k}

/-- The simplices of the cylinder. -/
abbrev Obj (E B : SSet.{0}) (k : SimplexCategoryᵒᵖ) :=
  B.obj k ⊕ (Time k × E.obj k)

/-- Identify the last end of the prism with its image. -/
def put (t : (Simplex 1).obj k) (x : E.obj k) : Obj E B k := by
  classical
  exact if h : t = SSet.stdSimplex.const 1 1 k then Sum.inl (f.app k x)
    else Sum.inr (⟨t, h⟩, x)

theorem put_top (x : E.obj k) :
    put f (SSet.stdSimplex.const 1 1 k) x = Sum.inl (f.app k x) := by
  simp [put]

theorem put_time (t : Time k) (x : E.obj k) :
    put f t.val x = Sum.inr (t, x) := by
  simp [put, t.property]

/-- Restriction along a simplex operator. -/
def act (d : k ⟶ l) : Obj E B k → Obj E B l
  | .inl y => .inl (B.map d y)
  | .inr (t, x) => put f ((Simplex 1).map d t.val) (E.map d x)

theorem act_put (d : k ⟶ l) (t : (Simplex 1).obj k) (x : E.obj k) :
    act f d (put f t x) = put f ((Simplex 1).map d t) (E.map d x) := by
  by_cases h : t = SSet.stdSimplex.const 1 1 k
  · subst t
    rw [put_top]
    change Sum.inl (B.map d (f.app k x)) = put f (SSet.stdSimplex.const 1 1 l) _
    rw [put_top, NatTrans.naturality_apply]
  · rw [show put f t x = Sum.inr (⟨t, h⟩, x) from put_time f ⟨t, h⟩ x]
    rfl

theorem act_id (x : Obj E B k) : act f (𝟙 k) x = x := by
  rcases x with y | ⟨t, x⟩
  · simp [act]
  · simpa [act] using put_time f t x

theorem act_comp (d : k ⟶ l) (e : l ⟶ m) (x : Obj E B k) :
    act f (d ≫ e) x = act f e (act f d x) := by
  rcases x with y | ⟨t, x⟩
  · simp [act]
  · change put f ((Simplex 1).map (d ≫ e) t.val) (E.map (d ≫ e) x) =
      act f e (put f ((Simplex 1).map d t.val) (E.map d x))
    rw [act_put, Functor.map_comp, Functor.map_comp]
    rfl

end Cyl

/-- The mapping cylinder, with the domain at time zero. -/
def Cyl : SSet.{0} where
  obj := Cyl.Obj E B
  map d := ↾(Cyl.act f d)
  map_id _ := ConcreteCategory.hom_ext _ _ (Cyl.act_id f)
  map_comp d e := ConcreteCategory.hom_ext _ _ (Cyl.act_comp f d e)

namespace Cyl

/-- The top inclusion. -/
def tip : B ⟶ Cyl f where
  app _ := ↾Sum.inl
  naturality _ _ _ := rfl

/-- The prism on the domain maps to the cylinder. -/
def body : Simplex 1 ⊗ E ⟶ Cyl f where
  app _ := ↾fun x ↦ put f x.1 x.2
  naturality _ _ d := ConcreteCategory.hom_ext _ _ fun x ↦ (act_put f d x.1 x.2).symm

/-- The bottom inclusion. -/
def base : E ⟶ Cyl f := along (0 : Fin 2) _ ≫ body f

theorem end_body : along (1 : Fin 2) _ ≫ body f = f ≫ tip f :=
  NatTrans.ext (funext fun _ ↦ ConcreteCategory.hom_ext _ _ (put_top f))

/-- Time zero lies off the top. -/
def zero (k : SimplexCategoryᵒᵖ) : Time k :=
  ⟨SSet.stdSimplex.const 1 0 k, by
    obtain ⟨⟨n⟩⟩ := k
    exact fun h ↦ zero_ne_one (α := Fin 2) (congrArg (fun t : Simplex 1 _⦋n⦌ ↦ t 0) h)⟩

theorem base_app (x : E.obj k) : (base f).app _ x = Sum.inr (zero k, x) :=
  put_time f (zero _) x

instance : Mono (tip f) := by
  rw [NatTrans.mono_iff_mono_app]
  intro k
  rw [mono_iff_injective]
  exact fun _ _ h ↦ Sum.inl.inj h

instance : Mono (base f) := by
  rw [NatTrans.mono_iff_mono_app]
  intro k
  rw [mono_iff_injective]
  intro x y h
  rw [base_app, base_app] at h
  exact (Prod.mk.inj (Sum.inr.inj h)).2

end Cyl

end TopologyByExample.CellLike
