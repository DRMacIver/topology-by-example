import Engelking.Glossary.Ch5
import Engelking.Ch5.S5_1.I5_1_4
open Set Topology
namespace Engelking

universe u

/-- Helper: a closed set and a point outside it are separated by disjoint open sets in a
paracompact space. Apply 5.1.4 with the one-point set `{x}` as `A` and the closed set `F` as `B`,
then swap the roles of the two open sets. -/
private theorem separate_closed_point_of_isParacompact {X : Type u} [TopologicalSpace X]
    (hX : IsParacompact X) (F : Set X) (hF : IsClosed F) (x : X) (hx : x ∉ F) :
    ∃ U V : Set X, IsOpen U ∧ IsOpen V ∧ F ⊆ U ∧ x ∈ V ∧ U ∩ V = ∅ := by
  have : T2Space X := hX.1
  have hsep : ∀ y ∈ F, ∃ U V : Set X, IsOpen U ∧ IsOpen V ∧ {x} ⊆ U ∧ y ∈ V ∧ U ∩ V = ∅ := by
    intro y hy
    have hne : x ≠ y := fun h => hx (h ▸ hy)
    obtain ⟨u, v, hu, hv, hxu, hyv, hd⟩ := t2_separation hne
    exact ⟨u, v, hu, hv, singleton_subset_iff.2 hxu, hyv, disjoint_iff_inter_eq_empty.1 hd⟩
  obtain ⟨U, V, hU, hV, hxU, hFV, hUV⟩ :=
    exists_open_separation_of_isParacompact hX {x} F isClosed_singleton hF hsep
  exact ⟨V, U, hV, hU, hFV, singleton_subset_iff.1 hxU, by rw [inter_comm]; exact hUV⟩

/-- Engelking 5.1.5. Every paracompact space is normal, in the book's sense of normality, which
includes the T₁ axiom. -/
theorem isNormalSpace_of_isParacompact {X : Type u} [TopologicalSpace X] (h : IsParacompact X) :
    IsNormalSpace X := by
  have : T2Space X := h.1
  refine isNormalSpace_iff.2 ⟨inferInstance, ⟨fun A B hA hB hd => ?_⟩⟩
  have hsep : ∀ x ∈ B, ∃ U V : Set X, IsOpen U ∧ IsOpen V ∧ A ⊆ U ∧ x ∈ V ∧ U ∩ V = ∅ := by
    intro x hx
    have hxA : x ∉ A := fun hxA => Set.disjoint_left.1 hd hxA hx
    exact separate_closed_point_of_isParacompact h A hA x hxA
  obtain ⟨U, V, hU, hV, hAU, hBV, hUV⟩ :=
    exists_open_separation_of_isParacompact h A B hA hB hsep
  exact ⟨U, V, hU, hV, hAU, hBV, disjoint_iff_inter_eq_empty.2 hUV⟩

end Engelking
