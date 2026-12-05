import Engelking.Glossary.Ch2
import Engelking.Ch2.S2_1.I2_1_4
import Engelking.Ch2.S2_4.I2_4_9
open Set Topology
namespace Engelking

universe u

/-- Engelking 2.4.12. The union of the equivalence classes meeting a closed set `F` is
`F` together with those pieces `A i` that meet `F`. -/
theorem classes_meeting_closed_eq_union {X : Type u} [TopologicalSpace X] {k : ℕ}
    (A : Fin k → Set X) (hA_disj : ∀ i j, i ≠ j → Disjoint (A i) (A j))
    (hA_closed : ∀ i, IsClosed (A i)) (E : Setoid X)
    (hE : ∀ x y, E.r x y ↔ (x = y ∨ ∃ i, x ∈ A i ∧ y ∈ A i))
    (F : Set X) (hF : IsClosed F) :
    {y : X | ∃ x ∈ F, E.r x y} =
      F ∪ ⋃ (i : Fin k) (_ : (A i ∩ F).Nonempty), A i := by
  -- The identity holds without the disjointness, closedness and `F`-closedness hypotheses,
  -- which are kept in the statement for the setting of the book.
  have _u1 := hA_disj
  have _u2 := hA_closed
  have _u3 := hF
  ext y
  constructor
  · rintro ⟨x, hxF, hxy⟩
    rcases (hE x y).1 hxy with h | ⟨i, hxi, hyi⟩
    · exact Or.inl (h ▸ hxF)
    · refine Or.inr (mem_iUnion.2 ⟨i, mem_iUnion.2 ⟨⟨x, hxi, hxF⟩, hyi⟩⟩)
  · rintro (hyF | hy)
    · exact ⟨y, hyF, (hE y y).2 (Or.inl rfl)⟩
    · obtain ⟨i, hi⟩ := mem_iUnion.1 hy
      obtain ⟨⟨x, hxi, hxF⟩, hyi⟩ := mem_iUnion.1 hi
      exact ⟨x, hxF, (hE x y).2 (Or.inr ⟨i, hxi, hyi⟩)⟩

/-- Engelking 2.4.12. The union of the equivalence classes meeting a closed set `F` is closed. -/
theorem isClosed_classes_meeting_closed {X : Type u} [TopologicalSpace X] {k : ℕ}
    (A : Fin k → Set X) (hA_disj : ∀ i j, i ≠ j → Disjoint (A i) (A j))
    (hA_closed : ∀ i, IsClosed (A i)) (E : Setoid X)
    (hE : ∀ x y, E.r x y ↔ (x = y ∨ ∃ i, x ∈ A i ∧ y ∈ A i))
    (F : Set X) (hF : IsClosed F) :
    IsClosed {y : X | ∃ x ∈ F, E.r x y} := by
  rw [classes_meeting_closed_eq_union A hA_disj hA_closed E hE F hF]
  have hcl : ∀ i, IsClosed (⋃ (_ : (A i ∩ F).Nonempty), A i) := fun i => by
    by_cases h : (A i ∩ F).Nonempty
    · simp [h, hA_closed i]
    · simp [h]
  exact hF.union (isClosed_iUnion_of_finite hcl)

/-- Engelking 2.4.12. For a decomposition of `X` into pairwise disjoint closed sets
`A 0, …, A (k-1)` and singletons, the natural map onto the quotient space is a closed mapping. -/
theorem isClosedEquivalence_of_disjoint_closed {X : Type u} [TopologicalSpace X] {k : ℕ}
    (A : Fin k → Set X) (hA_disj : ∀ i j, i ≠ j → Disjoint (A i) (A j))
    (hA_closed : ∀ i, IsClosed (A i)) (E : Setoid X)
    (hE : ∀ x y, E.r x y ↔ (x = y ∨ ∃ i, x ∈ A i ∧ y ∈ A i)) :
    IsClosedEquivalence E :=
  isClosedEquivalence_iff_union.2 fun F hF =>
    isClosed_classes_meeting_closed A hA_disj hA_closed E hE F hF

/-- Engelking 2.4.12. Removing the pieces `A i` from `X` gives a space homeomorphic to
removing their images (the points `q(A i)`) from the quotient space `X/E`. -/
theorem homeomorphic_complement_union_disjoint_closed {X : Type u} [TopologicalSpace X]
    {k : ℕ} (A : Fin k → Set X) (hA_disj : ∀ i j, i ≠ j → Disjoint (A i) (A j))
    (hA_closed : ∀ i, IsClosed (A i)) (E : Setoid X)
    (hE : ∀ x y, E.r x y ↔ (x = y ∨ ∃ i, x ∈ A i ∧ y ∈ A i)) :
    Homeomorphic (↥(⋃ i, A i)ᶜ) (↥(⋃ i, Quotient.mk E '' A i)ᶜ) := by
  -- If a point of a piece `A i` is equivalent to `x`, then `x` lies in `A i` too.
  have hsat : ∀ x a i, a ∈ A i → E.r x a → x ∈ A i := by
    intro x a i ha hxa
    rcases (hE x a).1 hxa with h | ⟨j, hxj, haj⟩
    · rw [h]; exact ha
    · by_cases hij : i = j
      · subst hij; exact hxj
      · exact (Set.disjoint_left.1 (hA_disj i j hij) ha haj).elim
  have hqmap : ∀ U : Set X, IsClosed U → IsClosed (Quotient.mk E '' U) :=
    (isClosedEquivalence_of_disjoint_closed A hA_disj hA_closed E hE).2
  have hWclosed : IsClosed (⋃ i, Quotient.mk E '' A i) :=
    isClosed_iUnion_of_finite fun i => hqmap (A i) (hA_closed i)
  -- The preimage of the complement of the images is the complement of the union.
  have hpre : Quotient.mk E ⁻¹' (⋃ i, Quotient.mk E '' A i)ᶜ = (⋃ i, A i)ᶜ := by
    ext x
    constructor
    · intro hx hx'
      obtain ⟨i, hi⟩ := mem_iUnion.1 hx'
      exact hx (mem_iUnion.2 ⟨i, mem_image_of_mem _ hi⟩)
    · intro hx hx'
      obtain ⟨i, hi⟩ := mem_iUnion.1 hx'
      obtain ⟨a, ha, hax⟩ := hi
      exact hx (mem_iUnion.2 ⟨i, hsat x a i ha (Quotient.exact hax.symm)⟩)
  have hqW : IsQuotientMap
      ((⋃ i, Quotient.mk E '' A i)ᶜ.restrictPreimage (Quotient.mk E)) :=
    isQuotientMap_quotient_mk'.restrictPreimage_isOpen hWclosed.isOpen_compl
  have hinj : Function.Injective
      ((⋃ i, Quotient.mk E '' A i)ᶜ.restrictPreimage (Quotient.mk E)) := by
    rintro ⟨a, ha⟩ ⟨b, hb⟩ hab
    have hmk : Quotient.mk E a = Quotient.mk E b := congrArg Subtype.val hab
    rcases (hE a b).1 (Quotient.exact hmk) with h | ⟨i, hai, hbi⟩
    · exact Subtype.ext h
    · exact ((Set.ext_iff.1 hpre b).1 hb (mem_iUnion.2 ⟨i, hbi⟩)).elim
  have hhom := isHomeomorph_iff_isQuotientMap_injective.2 ⟨hqW, hinj⟩
  refine ⟨_, isHomeomorphism_iff.2 (hhom.comp (Homeomorph.setCongr hpre).symm.isHomeomorph)⟩

end Engelking
