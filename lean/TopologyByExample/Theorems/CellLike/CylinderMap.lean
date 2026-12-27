/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.Cylinder

/-!
# Mapping cylinders of commutative squares

The cylinder construction respects inclusions. A simplex in
the bottom retains its time coordinate under every cylinder map.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

namespace Cyl

variable {E B E' B' E'' B'' : SSet.{0}} {f : E ⟶ B} {f' : E' ⟶ B'} {f'' : E'' ⟶ B''}
  (e : E ⟶ E') (b : B ⟶ B') (h : e ≫ f' = f ≫ b)

/-- Apply the two sides of the square in the two summands. -/
def send (n : SimplexCategoryᵒᵖ) : Obj E B n → Obj E' B' n :=
  Sum.map (b.app _) (Prod.map id (e.app _))

include h in
theorem send_put {n : SimplexCategoryᵒᵖ} (t : (Simplex 1).obj n) (x : E.obj n) :
    send e b _ (put f t x) = put f' t (e.app _ x) := by
  by_cases ht : t = SSet.stdSimplex.const 1 1 n
  · subst t
    rw [put_top, put_top]
    exact congrArg Sum.inl (congr_hom (NatTrans.congr_app h n) x).symm
  · simp [put, ht, send]

/-- The map induced by a square. -/
def map : Cyl f ⟶ Cyl f' where
  app n := ↾(send e b n)
  naturality n m d := by
    apply ConcreteCategory.hom_ext
    rintro (y | ⟨t, x⟩)
    · exact congrArg Sum.inl (congr_hom (b.naturality d) y)
    · change send e b _ (put f ((Simplex 1).map d t.val) (E.map d x)) =
        put f' _ (E'.map d (e.app n x))
      rw [send_put e b h, NatTrans.naturality_apply]
      rfl

theorem tip_map : tip f ≫ map e b h = b ≫ tip f' := rfl

theorem body_map : body f ≫ map e b h = Simplex 1 ◁ e ≫ body f' :=
  NatTrans.ext (funext fun _ ↦ ConcreteCategory.hom_ext _ _ fun x ↦ send_put e b h x.1 x.2)

theorem base_map : base f ≫ map e b h = e ≫ base f' := by
  rw [base, Category.assoc, body_map, ← Category.assoc, along_map, Category.assoc, base]

instance [Mono e] [Mono b] : Mono (map e b h) := by
  rw [NatTrans.mono_iff_mono_app]
  intro n
  rw [mono_iff_injective]
  rintro (x | ⟨t, x⟩) (y | ⟨s, y⟩) hxy
  · exact congrArg Sum.inl ((mono_iff_injective (b.app _)).mp inferInstance (Sum.inl.inj hxy))
  · contradiction
  · contradiction
  · obtain ⟨rfl, hy⟩ := Prod.mk.inj (Sum.inr.inj hxy)
    exact congrArg (fun z ↦ Sum.inr (t, z))
      ((mono_iff_injective (e.app _)).mp inferInstance hy)

theorem comp (e' : E' ⟶ E'') (b' : B' ⟶ B'') (h' : e' ≫ f'' = f' ≫ b') :
    map e b h ≫ map e' b' h' =
      map (e ≫ e') (b ≫ b') (f := f) (f' := f'')
        (by rw [Category.assoc, h', ← Category.assoc, h, Category.assoc]) := by
  apply NatTrans.ext
  funext n
  apply ConcreteCategory.hom_ext
  rintro (x | x) <;> rfl

end Cyl

end TopologyByExample.CellLike
