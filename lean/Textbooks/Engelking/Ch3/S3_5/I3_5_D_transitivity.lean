import Engelking.Glossary.Ch3
open Set Topology
namespace Engelking

universe u

/-- Engelking 3.5.D.transitivity. The order between compactifications of a space `X` is transitive:
if the first compactification is below the second and the second is below the third, then the first
is below the third. In `CompactificationLE K₁ K₂` the arrow is the glossary's order `K₁ ≤ K₂`, which
matches the book's `c₂X ≤ c₁X`. -/
theorem compactificationLE_transitivity {X : Type u} [TopologicalSpace X]
    (K₁ K₂ K₃ : Compactification X)
    (h₁ : CompactificationLE K₁ K₂) (h₂ : CompactificationLE K₂ K₃) :
    CompactificationLE K₁ K₃ := by
  -- Unfold both relations: `f : K₂.Y → K₁.Y` and `g : K₃.Y → K₂.Y` are continuous and fix `X`.
  obtain ⟨f, hf, hfc⟩ := h₁
  obtain ⟨g, hg, hgc⟩ := h₂
  -- Their composite maps `K₃` onto `K₁`, still continuous, and still fixes `X`.
  refine ⟨f ∘ g, hf.comp hg, fun x => ?_⟩
  show f (g (K₃.c x)) = K₁.c x
  rw [hgc x, hfc x]

end Engelking
