import Engelking.Glossary.Ch6
import Engelking.Ch6.S6_1.I6_1_7
open Set Topology
namespace Engelking

universe u

/-- Engelking 6.1.22. For every point `x` of a topological space `X`, the connected component of `x`
is contained in the quasi-component of `x`. -/
theorem connectedComponent_subset_quasiComponent_of_point {X : Type u} [TopologicalSpace X]
    (x : X) :
    connectedComponent x ⊆ quasiComponent x := by
  intro y hy
  rw [mem_quasiComponent]
  intro F hF hxF
  -- Let `C` be the component of `x` and `F` a closed-and-open set containing `x`.
  -- The pieces `C ∩ F` and `C \ F` are separated, and cover the connected set `C`.
  set C := connectedComponent x with hCdef
  have hxC : x ∈ C := mem_connectedComponent
  have hFclosed : IsClosed F := hF.isClosed
  have hFopen : IsOpen F := hF.isOpen
  have hsep : AreSeparated (C ∩ F) (C \ F) := by
    constructor
    · -- `closure (C \ F)` lies in the closed set `Fᶜ`, so it misses `C ∩ F`.
      rw [Set.eq_empty_iff_forall_notMem]
      rintro z ⟨hz1, hz2⟩
      have hsub : closure (C \ F) ⊆ Fᶜ :=
        closure_minimal (fun _ hw => hw.2) hFopen.isClosed_compl
      exact hsub hz2 hz1.2
    · -- `closure (C ∩ F)` lies in the closed set `F`, so it misses `C \ F`.
      rw [Set.eq_empty_iff_forall_notMem]
      rintro z ⟨hz1, hz2⟩
      have hsub : closure (C ∩ F) ⊆ F :=
        closure_minimal Set.inter_subset_right hFclosed
      exact hz2.2 (hsub hz1)
  have hcov : C = (C ∩ F) ∪ (C \ F) := (Set.inter_union_sdiff C F).symm
  rcases (isPreconnected_iff_of_areSeparated_union C).mp
      (isPreconnected_connectedComponent (x := x)) (C ∩ F) (C \ F) hsep hcov with h | h
  · -- `x` lies in `C ∩ F`, so this piece is nonempty.
    have hmem : x ∈ C ∩ F := ⟨hxC, hxF⟩
    simp [h] at hmem
  · -- Hence `C \ F` is empty, so every point of `C` lies in `F`.
    by_contra hyF
    have hmem : y ∈ C \ F := ⟨hy, hyF⟩
    simp [h] at hmem

end Engelking
