import Engelking.Glossary.Ch6
import Engelking.Ch6.S6_2.I6_2_14
open Set Topology
namespace Engelking

universe u v

/-- A product of zero-dimensional spaces, each nonempty, is zero-dimensional. This is the second half of
Engelking 6.2.14, stated without the non-emptiness of the index set. -/
private theorem isZeroDimensional_pi_aux {S : Type v} (X : S → Type u)
    [∀ s, TopologicalSpace (X s)] (hX : ∀ s, IsZeroDimensional (X s)) (hne : ∀ s, Nonempty (X s)) :
    IsZeroDimensional (∀ s, X s) := by
  have hcl : ∀ s, ZeroDimensionalSpace (X s) := fun s => (isZeroDimensional_iff.1 (hX s)).2.2
  have ht1 : ∀ s, T1Space (X s) := fun s => (isZeroDimensional_iff.1 (hX s)).2.1
  have hn : Nonempty (∀ s, X s) := ⟨fun s => (hne s).some⟩
  refine isZeroDimensional_iff.2 ⟨hn, inferInstance, ?_⟩
  refine ZeroDimensionalSpace.of_isTopologicalBasis ?_
    (isTopologicalBasis_pi (T := fun s => {C : Set (X s) | IsClopen C})
      (fun s => zeroDimensionalSpace_iff_isTopologicalBasis_isClopen.1 (hcl s)))
  rintro _ ⟨U, F, hU, rfl⟩
  have hU' : ∀ a ∈ F, IsClopen (U a) := fun a ha => hU a ha
  exact ⟨isClosed_set_pi fun a ha => (hU' a (Finset.mem_coe.1 ha)).isClosed,
    isOpen_set_pi F.finite_toSet fun a ha => (hU' a (Finset.mem_coe.1 ha)).isOpen⟩

/-- Engelking 6.2.15. The limit of an inverse system whose spaces are all hereditarily disconnected
is hereditarily disconnected. -/
theorem totallyDisconnectedSpace_limit_inverseSystem {Idx : Type v} [Preorder Idx] {X : Idx → Type u}
    [∀ σ, TopologicalSpace (X σ)] (S : InverseSystem Idx X)
    (hX : ∀ σ, TotallyDisconnectedSpace (X σ)) :
    TotallyDisconnectedSpace S.Limit := by
  -- The limit is a subspace of the product, and a product of hereditarily disconnected spaces is
  -- hereditarily disconnected (Theorem 6.1.21 via Mathlib's `Pi` instance).
  have : ∀ σ, TotallyDisconnectedSpace (X σ) := hX
  have : TotallyDisconnectedSpace (∀ σ, X σ) := Pi.totallyDisconnectedSpace
  exact totallyDisconnectedSpace_subtype_of_totallyDisconnectedSpace inferInstance {x | S.IsThread x}

/-- Engelking 6.2.15. The limit of an inverse system whose spaces are all zero-dimensional is either
empty or zero-dimensional. -/
theorem isEmpty_or_isZeroDimensional_limit_inverseSystem {Idx : Type v} [Preorder Idx] {X : Idx → Type u}
    [∀ σ, TopologicalSpace (X σ)] (S : InverseSystem Idx X)
    (hX : ∀ σ, IsZeroDimensional (X σ)) :
    IsEmpty S.Limit ∨ IsZeroDimensional S.Limit := by
  by_cases hemp : ∃ σ, IsEmpty (X σ)
  · -- Some factor is empty, so the product is empty and so is its subspace `S.Limit`.
    obtain ⟨σ, hσ⟩ := hemp
    left
    have : IsEmpty (∀ τ, X τ) := ⟨fun f => hσ.false (f σ)⟩
    exact ⟨fun x => IsEmpty.false x.1⟩
  · -- All factors are nonempty, so the product is zero-dimensional.
    have hne : ∀ σ, Nonempty (X σ) := fun σ => not_isEmpty_iff.1 (fun h => hemp ⟨σ, h⟩)
    have hprod : IsZeroDimensional (∀ σ, X σ) := isZeroDimensional_pi_aux X hX hne
    by_cases hL : Nonempty S.Limit
    · obtain ⟨x⟩ := hL
      right
      exact isZeroDimensional_subtype_of_isZeroDimensional hprod {x | S.IsThread x} ⟨x.1, x.2⟩
    · exact Or.inl (not_nonempty_iff.1 hL)

end Engelking
