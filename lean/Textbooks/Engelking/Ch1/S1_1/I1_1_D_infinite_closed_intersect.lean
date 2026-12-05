import Engelking.Glossary.Ch1
import Engelking.Ch1.S1_1.I1_1_8
open Set Topology
namespace Engelking

/-- Engelking 1.1.D.infinite-closed-intersect. In the space of Example 1.1.8 (an infinite set with
the cofinite-at-a-point topology), any two infinite closed sets have a common point. -/
theorem cofiniteAtPoint_infinite_closed_inter_nonempty {X : Type*} [Infinite X] (x₀ : X)
    {F G : Set X} (hF : IsClosed[cofiniteAtPoint x₀] F) (hG : IsClosed[cofiniteAtPoint x₀] G)
    (hFinf : F.Infinite) (hGinf : G.Infinite) : (F ∩ G).Nonempty := by
  -- An infinite closed set must contain `x₀`: its complement is open, so either `x₀` is not in
  -- the complement (i.e. `x₀ ∈ F`) or the complement is cofinite (i.e. `F` is finite).
  have key : ∀ {H : Set X}, IsClosed[cofiniteAtPoint x₀] H → H.Infinite → x₀ ∈ H := by
    intro H hH hHinf
    have hopen : IsOpen[cofiniteAtPoint x₀] Hᶜ := hH.isOpen_compl
    rw [isOpen_cofiniteAtPoint_iff, compl_compl] at hopen
    rcases hopen with h | h
    · exact not_not.mp h
    · exact absurd h hHinf
  exact ⟨x₀, key hF hFinf, key hG hGinf⟩

end Engelking
