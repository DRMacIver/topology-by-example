import Engelking.Glossary.Ch6
import Engelking.Ch6.S6_1.I6_1_21
import Engelking.Ch6.S6_2.I6_2_11
open Set Topology
namespace Engelking

universe u

/-- A point of a product, with coordinate `s` replaced by a variable, embeds the factor `X s`. -/
private theorem isEmbedding_update_aux {S : Type u} [DecidableEq S] {X : S → Type u}
    [∀ s, TopologicalSpace (X s)] (x : ∀ s, X s) (s : S) :
    Topology.IsEmbedding (fun y : X s => Function.update x s y) :=
  Function.LeftInverse.isEmbedding (f := fun z : (∀ t, X t) => z s) (by intro y; simp)
    (continuous_apply s) (continuous_const.update s continuous_id)

/-- Zero-dimensionality is invariant under homeomorphisms. -/
private theorem isZeroDimensional_of_homeomorph_aux {A : Type u} {B : Type u}
    [TopologicalSpace A] [TopologicalSpace B] (e : A ≃ₜ B) (hA : IsZeroDimensional A) :
    IsZeroDimensional B := by
  obtain ⟨hne, ht1, hZ⟩ := isZeroDimensional_iff.1 hA
  have hT1 : T1Space B := e.symm.isEmbedding.t1Space
  refine isZeroDimensional_iff.2 ⟨⟨e hne.some⟩, hT1, ?_⟩
  refine ZeroDimensionalSpace.of_isTopologicalBasis ?_
    (e.symm.isInducing.isTopologicalBasis (zeroDimensionalSpace_iff_isTopologicalBasis_isClopen.1 hZ))
  rintro _ ⟨C, hC, rfl⟩
  exact IsClopen.preimage hC e.symm.continuous

/-- Engelking 6.2.14. A product of a nonempty family of nonempty spaces is hereditarily disconnected
exactly when each factor is hereditarily disconnected. (Hereditary disconnectedness is Mathlib's
`TotallyDisconnectedSpace`.) -/
theorem hereditarilyDisconnected_pi_iff {S : Type u} (hS : Nonempty S) (X : S → Type u)
    [∀ s, TopologicalSpace (X s)] (hX : ∀ s, Nonempty (X s)) :
    TotallyDisconnectedSpace (∀ s, X s) ↔ ∀ s, TotallyDisconnectedSpace (X s) := by
  have _ := hS
  classical
  constructor
  · intro h s
    let x : ∀ t, X t := fun t => (hX t).some
    have hg := isEmbedding_update_aux x s
    have hsub := totallyDisconnectedSpace_subtype_of_totallyDisconnectedSpace h
      (Set.range (fun y : X s => Function.update x s y))
    exact Homeomorph.totallyDisconnectedSpace hg.toHomeomorph.symm
  · intro h
    exact Pi.totallyDisconnectedSpace

/-- Engelking 6.2.14. A product of a nonempty family of nonempty spaces is zero-dimensional
exactly when each factor is zero-dimensional (in the glossary sense, `Engelking.IsZeroDimensional`). -/
theorem isZeroDimensional_pi_iff {S : Type u} (hS : Nonempty S) (X : S → Type u)
    [∀ s, TopologicalSpace (X s)] (hX : ∀ s, Nonempty (X s)) :
    IsZeroDimensional (∀ s, X s) ↔ ∀ s, IsZeroDimensional (X s) := by
  have _ := hS
  classical
  constructor
  · intro h s
    let x : ∀ t, X t := fun t => (hX t).some
    have hg := isEmbedding_update_aux x s
    have hsub := isZeroDimensional_subtype_of_isZeroDimensional h
      (Set.range (fun y : X s => Function.update x s y)) (Set.range_nonempty _)
    exact isZeroDimensional_of_homeomorph_aux hg.toHomeomorph.symm hsub
  · intro h
    have hcl : ∀ s, ZeroDimensionalSpace (X s) := fun s => (isZeroDimensional_iff.1 (h s)).2.2
    have ht1 : ∀ s, T1Space (X s) := fun s => (isZeroDimensional_iff.1 (h s)).2.1
    have hne : Nonempty (∀ s, X s) := ⟨fun s => (hX s).some⟩
    refine isZeroDimensional_iff.2 ⟨hne, inferInstance, ?_⟩
    refine ZeroDimensionalSpace.of_isTopologicalBasis ?_
      (isTopologicalBasis_pi (T := fun s => {C : Set (X s) | IsClopen C})
        (fun s => zeroDimensionalSpace_iff_isTopologicalBasis_isClopen.1 (hcl s)))
    rintro S ⟨U, F, hU, rfl⟩
    have hU' : ∀ a ∈ F, IsClopen (U a) := fun a ha => hU a ha
    exact ⟨isClosed_set_pi fun a ha => (hU' a (Finset.mem_coe.1 ha)).isClosed,
      isOpen_set_pi F.finite_toSet fun a ha => (hU' a (Finset.mem_coe.1 ha)).isOpen⟩

end Engelking
