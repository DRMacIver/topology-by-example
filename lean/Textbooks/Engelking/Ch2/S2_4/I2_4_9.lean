import Engelking.Glossary.Ch2
import Engelking.Ch2.S2_4.I2_4_1
open Set Topology
namespace Engelking

universe u

/-- Saturation of a set `A` under `E`: the union of the classes meeting `A`, written `S(A)`
in the comments below. -/
private theorem preimage_mk_image {X : Type u} [TopologicalSpace X] (E : Setoid X) (A : Set X) :
    Quotient.mk E ⁻¹' (Quotient.mk E '' A) = {x : X | ∃ a ∈ A, E a x} := by
  ext x
  simp only [mem_preimage, mem_image, Set.mem_ofPred_eq]
  constructor
  · rintro ⟨a, ha, hax⟩
    exact ⟨a, ha, Quotient.exact hax⟩
  · rintro ⟨a, ha, hax⟩
    exact ⟨a, ha, Quotient.sound hax⟩

/-- The set of points all of whose `E`-equivalents lie in `B`, written `T(B)` below. The
complement of `T(B)` is the saturation of the complement of `B`. -/
private theorem contained_eq_compl {X : Type u} [TopologicalSpace X] (E : Setoid X) (B : Set X) :
    {x : X | ∀ y : X, E x y → y ∈ B} = {x : X | ∃ a ∈ Bᶜ, E a x}ᶜ := by
  ext x
  simp only [Set.mem_ofPred_eq, mem_compl_iff, not_exists, not_and]
  constructor
  · intro h a ha hax
    exact ha (h a (E.symm hax))
  · intro h y hxy
    by_contra hy
    exact h y hy (E.symm hxy)

/-- Engelking 2.4.9. For an equivalence relation `E` on a space `X`, the natural mapping
onto the quotient is closed exactly when the union of the classes meeting a closed set is closed. -/
theorem isClosedEquivalence_iff_closed_meeting {X : Type u} [TopologicalSpace X]
    (E : Setoid X) :
    IsClosedEquivalence E ↔
      ∀ A : Set X, IsClosed A → IsClosed {x : X | ∃ a ∈ A, E a x} :=
  isClosedEquivalence_iff_union

/-- Engelking 2.4.9. For a closed equivalence relation, the union of the classes meeting a
closed set is closed exactly when the union of the classes contained in an open set is open.
Complementation swaps the two conditions. -/
theorem closed_meeting_iff_open_contained {X : Type u} [TopologicalSpace X]
    (E : Setoid X) :
    (∀ A : Set X, IsClosed A → IsClosed {x : X | ∃ a ∈ A, E a x}) ↔
      ∀ A : Set X, IsOpen A → IsOpen {x : X | ∀ y : X, E x y → y ∈ A} := by
  constructor
  · intro H A hA
    rw [contained_eq_compl E A]
    exact (H Aᶜ hA.isClosed_compl).isOpen_compl
  · intro H A hA
    have h1 := H Aᶜ hA.isOpen_compl
    rw [contained_eq_compl E, compl_compl] at h1
    exact isOpen_compl_iff.mp h1

/-- Engelking 2.4.9. For an equivalence relation `E` on a space `X`, the natural mapping
onto the quotient is open exactly when the union of the classes meeting an open set is open. -/
theorem isOpenEquivalence_iff_open_meeting {X : Type u} [TopologicalSpace X]
    (E : Setoid X) :
    IsOpenEquivalence E ↔
      ∀ A : Set X, IsOpen A → IsOpen {x : X | ∃ a ∈ A, E a x} := by
  have hq : IsQuotientMap (Quotient.mk E) := isQuotientMap_quotient_mk' (s := E)
  unfold IsOpenEquivalence IsOpenMapping
  constructor
  · rintro ⟨-, h⟩ A hA
    have h1 : IsOpen (Quotient.mk E ⁻¹' (Quotient.mk E '' A)) :=
      hq.isCoinducing.isOpen_preimage.2 (h A hA)
    rwa [preimage_mk_image] at h1
  · intro h
    refine ⟨continuous_quotient_mk' (s := E), fun A hA => ?_⟩
    apply hq.isCoinducing.isOpen_preimage.1
    rw [preimage_mk_image]
    exact h A hA

/-- Engelking 2.4.9. For an open equivalence relation, the union of the classes meeting an
open set is open exactly when the union of the classes contained in a closed set is closed.
Complementation swaps the two conditions. -/
theorem open_meeting_iff_closed_contained {X : Type u} [TopologicalSpace X]
    (E : Setoid X) :
    (∀ A : Set X, IsOpen A → IsOpen {x : X | ∃ a ∈ A, E a x}) ↔
      ∀ A : Set X, IsClosed A → IsClosed {x : X | ∀ y : X, E x y → y ∈ A} := by
  constructor
  · intro H A hA
    rw [contained_eq_compl E A]
    exact (H Aᶜ hA.isOpen_compl).isClosed_compl
  · intro H A hA
    have h1 := H Aᶜ hA.isClosed_compl
    rw [contained_eq_compl E, compl_compl] at h1
    exact isClosed_compl_iff.mp h1

end Engelking
