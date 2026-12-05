import Engelking.Glossary.Ch8
open Set Topology
namespace Engelking

universe u

/-- Engelking 8.1.D.distance-properties (1). For an entourage `V` of the diagonal, the distance
`|x - x|` from a point to itself is less than `V`. -/
theorem distLT_self_of_mem_diagEntourages {X : Type u} (V : Set (X × X))
    (hV : V ∈ diagEntourages X) (x : X) : DistLT V x x := by
  have hdiag : (x, x) ∈ (SetRel.id : Set (X × X)) := rfl
  exact hV.1 hdiag

/-- Engelking 8.1.D.distance-properties (2). For an entourage `V` of the diagonal, `|x - y| < V`
holds exactly when `|y - x| < V` does. -/
theorem distLT_comm_iff_of_mem_diagEntourages {X : Type u} (V : Set (X × X))
    (hV : V ∈ diagEntourages X) (x y : X) : DistLT V x y ↔ DistLT V y x := by
  have h : (x, y) ∈ SetRel.inv V ↔ (x, y) ∈ V := by rw [hV.2]
  exact h.symm

/-- Engelking 8.1.D.distance-properties (3). If `|x - y| < V₁` and `|y - z| < V₂` for entourages
`V₁`, `V₂` of the diagonal, then `|x - z| < V₁ + V₂`, where `V₁ + V₂` is the composition
`SetRel.comp V₁ V₂`. -/
theorem distLT_comp_of_distLT {X : Type u} (V₁ V₂ : Set (X × X))
    (hV₁ : V₁ ∈ diagEntourages X) (hV₂ : V₂ ∈ diagEntourages X) (x y z : X)
    (h₁ : DistLT V₁ x y) (h₂ : DistLT V₂ y z) : DistLT (SetRel.comp V₁ V₂) x z := by
  -- The entourage hypotheses are not needed: composition of the two relations already works.
  have _unused₁ := hV₁
  have _unused₂ := hV₂
  exact ⟨y, h₁, h₂⟩

end Engelking
