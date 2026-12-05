import Engelking.Glossary.Ch8
open Set Topology
namespace Engelking

universe u

/-- Engelking 8.4.D.prop1 (1). Under the proximity axioms, closeness is preserved when the second set is
enlarged: if `A` is close to `B` and `B ⊆ C`, then `A` is close to `C`. -/
theorem IsProximity.of_close_of_subset_right {X : Type u} {δ : Set X → Set X → Prop} (hδ : IsProximity δ)
    {A B C : Set X} (h : δ A B) (hBC : B ⊆ C) :
    δ A C := by
  -- Since `B ⊆ C`, we have `B ∪ C = C`; then (P2) turns `A δ B` into `A δ (B ∪ C)`, i.e. `A δ C`.
  have hBC' : B ∪ C = C := Set.union_eq_right.2 hBC
  have h2 : δ A (B ∪ C) := (hδ.union_right A B C).2 (Or.inl h)
  rwa [hBC'] at h2

end Engelking
