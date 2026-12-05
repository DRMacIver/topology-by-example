import Engelking.Glossary.Ch3
import Engelking.Ch3.S3_6.I3_6_D_ultrafilter_properties
open Set Topology
namespace Engelking

universe u

/-- Engelking 3.6.D.closed-star-identities. For closed sets `A₁, A₂` of `X`, the operation `A ↦ A*` on closed sets
(`starClosed`) commutes with intersections: `(A₁ ∩ A₂)* = A₁* ∩ A₂*`. This is the first half of identity (8). -/
theorem starClosed_inter_eq_inter_starClosed {X : Type u} [TopologicalSpace X] {A₁ A₂ : Set X}
    (hA₁ : IsClosed A₁) (hA₂ : IsClosed A₂) :
    starClosed (A₁ ∩ A₂) = starClosed A₁ ∩ starClosed A₂ := by
  have hc₁ : A₁ ∈ closedFamily X := hA₁
  have hc₂ : A₂ ∈ closedFamily X := hA₂
  ext p
  rcases p with x | F
  · exact Iff.rfl
  · have hF : F.1 ∈ ultrafilterFamily X := F.2.1
    simp only [starClosed, Set.mem_inter_iff]
    constructor
    · intro h
      exact ⟨mem_of_subset_of_mem_ultrafilterFamily hF h hc₁ inter_subset_left,
        mem_of_subset_of_mem_ultrafilterFamily hF h hc₂ inter_subset_right⟩
    · rintro ⟨h₁, h₂⟩
      exact inter_mem_of_mem_ultrafilterFamily hF h₁ h₂

/-- Engelking 3.6.D.closed-star-identities. For closed sets `A₁, A₂` of `X`, the operation `A ↦ A*` on closed sets
(`starClosed`) commutes with unions: `(A₁ ∪ A₂)* = A₁* ∪ A₂*`. This is the second half of identity (8). -/
theorem starClosed_union_eq_union_starClosed {X : Type u} [TopologicalSpace X] {A₁ A₂ : Set X}
    (hA₁ : IsClosed A₁) (hA₂ : IsClosed A₂) :
    starClosed (A₁ ∪ A₂) = starClosed A₁ ∪ starClosed A₂ := by
  have hc₁ : A₁ ∈ closedFamily X := hA₁
  have hc₂ : A₂ ∈ closedFamily X := hA₂
  have hcu : A₁ ∪ A₂ ∈ closedFamily X := hA₁.union hA₂
  ext p
  rcases p with x | F
  · exact Iff.rfl
  · have hF : F.1 ∈ ultrafilterFamily X := F.2.1
    simp only [starClosed, Set.mem_union]
    constructor
    · intro h
      exact mem_or_mem_of_union_mem_ultrafilterFamily hF hc₁ hc₂ h
    · rintro (h | h)
      · exact mem_of_subset_of_mem_ultrafilterFamily hF h hcu subset_union_left
      · exact mem_of_subset_of_mem_ultrafilterFamily hF h hcu subset_union_right

end Engelking
