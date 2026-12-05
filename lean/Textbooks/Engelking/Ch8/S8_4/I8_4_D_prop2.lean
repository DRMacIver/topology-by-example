import Engelking.Glossary.Ch8
import Engelking.Ch8.S8_4.I8_4_D_prop1
open Set Topology
namespace Engelking

universe u

/-- Engelking 8.4.D.prop2 (2). For a proximity `δ` on `X`, if sets `A` and `B` have a common point, then
`A` is close to `B`. -/
theorem isProximity_close_of_inter_nonempty {X : Type u} {δ : Set X → Set X → Prop} (hδ : IsProximity δ)
    {A B : Set X} (h : (A ∩ B).Nonempty) :
    δ A B := by
  -- Pick a common point `x`; then `{x} δ {x}` by (P3), and monotonicity (1) carries
  -- closeness up to `A` and `B`, while symmetry (P1) gives `A δ {x}`.
  obtain ⟨x, hxA, hxB⟩ := h
  have h1 : δ {x} {x} := (hδ.singleton x x).2 rfl
  have h2 : δ {x} A := IsProximity.of_close_of_subset_right hδ h1 (Set.singleton_subset_iff.2 hxA)
  have h3 : δ A {x} := hδ.symm _ _ h2
  exact IsProximity.of_close_of_subset_right hδ h3 (Set.singleton_subset_iff.2 hxB)

end Engelking
