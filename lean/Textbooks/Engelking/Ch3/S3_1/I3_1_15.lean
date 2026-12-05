import Engelking.Glossary.Ch3
import Engelking.Ch3.S3_1.I3_1_3
open Set Topology
namespace Engelking

universe u v

/-- Engelking 3.1.15. If a compact set `A` in `X` and a point `y` of `Y` lie inside an open set `W`
of the product, then `A × {y}` lies in a box `U × V` of open sets contained in `W`. -/
theorem exists_open_prod_between_isCompact_prod_singleton {X : Type u} {Y : Type v}
    [TopologicalSpace X] [TopologicalSpace Y]
    {A : Set X} (hA : IsCompact A) (y : Y)
    {W : Set (X × Y)} (hW : IsOpen W) (hAW : A ×ˢ ({y} : Set Y) ⊆ W) :
    ∃ U : Set X, ∃ V : Set Y, IsOpen U ∧ IsOpen V ∧
      A ×ˢ ({y} : Set Y) ⊆ U ×ˢ V ∧ U ×ˢ V ⊆ W := by
  -- The book covers `A` by finitely many boxes `U_x × V_x` and takes unions of the `U_x` and
  -- intersections of the `V_x`. Mathlib's generalized tube lemma packages exactly this argument.
  obtain ⟨U, V, hU, hV, hAU, hyV, hUVW⟩ :=
    generalized_tube_lemma hA (isCompact_singleton (x := y)) hW hAW
  refine ⟨U, V, hU, hV, ?_, hUVW⟩
  rintro ⟨x, z⟩ ⟨hxA, hzy⟩
  exact ⟨hAU hxA, hyV (Set.mem_singleton_iff.1 hzy ▸ Set.mem_singleton y)⟩

end Engelking
