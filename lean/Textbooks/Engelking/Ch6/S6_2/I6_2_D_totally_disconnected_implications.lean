import Engelking.Glossary.Ch6
open Set Topology
namespace Engelking

universe u

/-- Engelking 6.2.D.totally-disconnected-implications. Every zero-dimensional space is totally disconnected
(in the book's quasi-component sense). -/
theorem isTotallyDisconnectedQC_of_isZeroDimensional {X : Type u} [TopologicalSpace X]
    (hX : IsZeroDimensional X) : IsTotallyDisconnectedQC X := by
  obtain ⟨hne, ht1, hZ⟩ := isZeroDimensional_iff.1 hX
  rw [isTotallyDisconnectedQC_iff]
  intro x y hy
  by_contra hxy
  have hopen : IsOpen ({y}ᶜ : Set X) := isOpen_compl_singleton
  obtain ⟨V, hV, hxV, hVsub⟩ :=
    exists_isClopen_mem_of_isOpen hopen (show x ∈ ({y}ᶜ : Set X) from fun h => hxy h.symm)
  exact hVsub (hy V hV hxV) (Set.mem_singleton y)

/-- Engelking 6.2.D.totally-disconnected-implications. Every totally disconnected space (in the book's
quasi-component sense) is hereditarily disconnected, that is Mathlib's `TotallyDisconnectedSpace`. -/
theorem totallyDisconnectedSpace_of_isTotallyDisconnectedQC {X : Type u} [TopologicalSpace X]
    (hX : IsTotallyDisconnectedQC X) : TotallyDisconnectedSpace X := by
  refine hereditarilyDisconnected_iff.2 ?_
  intro A hA x hx y hy
  have key : ∀ F : Set X, IsClopen F → x ∈ F → y ∈ F :=
    fun F hF hxF => hA.subset_isClopen hF ⟨x, hx, hxF⟩ hy
  exact ((isTotallyDisconnectedQC_iff.1 hX) x y key).symm

/-- Engelking 6.2.D.totally-disconnected-implications. Every hereditarily disconnected space (Mathlib's
`TotallyDisconnectedSpace`) is punctiform. -/
theorem isPunctiform_of_totallyDisconnectedSpace {X : Type u} [TopologicalSpace X]
    (hX : TotallyDisconnectedSpace X) : IsPunctiform X := by
  intro C hC
  obtain ⟨_, hpc⟩ := hC
  exact hereditarilyDisconnected_iff.1 hX C (isPreconnected_iff_preconnectedSpace.2 hpc)

end Engelking
