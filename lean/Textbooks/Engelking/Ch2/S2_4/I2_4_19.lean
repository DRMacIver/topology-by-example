import Engelking.Glossary.Ch2
import Engelking.Ch2.S2_3.I2_3_29
open Set Topology
namespace Engelking

universe u v

-- LOCAL DEF
/-- Engelking 2.4.19. The mapping `∏ q_s : ∏ X_s / ∏ E_s → ∏ (X_s / E_s)` induced by the product
of the natural mappings `q_s : X_s → X_s / E_s`: the class of `x` is sent to the family of the
classes of its coordinates. -/
def productQuotientMap {S : Type v} {X : S → Type u} [∀ s, TopologicalSpace (X s)]
    (E : ∀ s, Setoid (X s)) :
    Quotient (@piSetoid _ _ E) → ∀ s, Quotient (E s) :=
  Quotient.lift (productMap fun s => Quotient.mk (E s))
    (fun _ _ h => funext fun s => Quotient.sound (h s))

/-- Engelking 2.4.19. If every `E_s` is an open equivalence relation on `X_s`, then the induced
mapping from the quotient of the product by the product relation onto the product of the quotients
is a homeomorphism. -/
theorem isHomeomorphism_productQuotientMap {S : Type v} {X : S → Type u}
    [∀ s, TopologicalSpace (X s)] (E : ∀ s, Setoid (X s))
    (hE : ∀ s, IsOpenEquivalence (E s)) :
    IsHomeomorphism (productQuotientMap E) := by
  -- The product `q` of the natural mappings is continuous, open and surjective (by 2.3.29);
  -- the induced map `Q` on the quotient is then a continuous open bijection.
  set q : (∀ s, X s) → ∀ s, Quotient (E s) := productMap fun s => Quotient.mk (E s) with hqdef
  have hqcont : Continuous q :=
    continuous_productMap fun s => continuous_quotient_mk'
  have hqopen : IsOpenMap q := by
    by_cases hne : ∀ s, Nonempty (X s)
    · have hfo : ∀ s, IsOpenMapping (Quotient.mk (E s)) := fun s => hE s
      have hsurj : ∀ s, s ∉ (∅ : Set S) → (Quotient.mk (E s)) '' univ = univ :=
        fun s _ => Set.image_univ_of_surjective Quotient.mk_surjective
      exact fun A hA => ((isOpenMapping_productMap_iff hne
        (fun s => continuous_quotient_mk')).2 ⟨hfo, ∅, Set.finite_empty, hsurj⟩).2 A hA
    · simp only [not_forall, not_nonempty_iff] at hne
      obtain ⟨s0, hs0⟩ := hne
      intro U _
      have hU : U = ∅ := by
        ext x
        exact ⟨fun _ => (hs0.false (x s0)).elim, fun h => h.elim⟩
      rw [hU, Set.image_empty]
      exact isOpen_empty
  have hcomm : ∀ x : ∀ s, X s,
      productQuotientMap E (Quotient.mk (@piSetoid _ _ E) x) = q x := fun x => rfl
  have hsurjπ : Function.Surjective (Quotient.mk (@piSetoid _ _ E)) := Quotient.mk_surjective
  have hbij : Function.Bijective (productQuotientMap E) := by
    constructor
    · intro a b hab
      obtain ⟨x, rfl⟩ := hsurjπ a
      obtain ⟨y, rfl⟩ := hsurjπ b
      rw [hcomm, hcomm] at hab
      exact Quotient.sound (fun s => Quotient.exact (congrFun hab s))
    · intro y
      refine ⟨Quotient.mk (@piSetoid _ _ E) (fun s => (y s).out), ?_⟩
      rw [hcomm]
      exact funext fun s => Quotient.out_eq (y s)
  have hQc : Continuous (productQuotientMap E) := by
    unfold productQuotientMap
    exact hqcont.quotient_lift _
  have hQo : IsOpenMap (productQuotientMap E) := by
    intro U hU
    have hπU : IsOpen (Quotient.mk (@piSetoid _ _ E) ⁻¹' U) :=
      (isQuotientMap_quotient_mk' (s := @piSetoid _ _ E)).isCoinducing.isOpen_preimage.2 hU
    have key : productQuotientMap E '' U = q '' (Quotient.mk (@piSetoid _ _ E) ⁻¹' U) := by
      ext y
      constructor
      · rintro ⟨u, hu, rfl⟩
        obtain ⟨x, rfl⟩ := hsurjπ u
        exact ⟨x, hu, (hcomm x).symm⟩
      · rintro ⟨x, hx, rfl⟩
        exact ⟨Quotient.mk (@piSetoid _ _ E) x, hx, hcomm x⟩
    rw [key]
    exact hqopen _ hπU
  exact isHomeomorphism_iff_exists_homeomorph.2
    ⟨(Equiv.ofBijective _ hbij).toHomeomorphOfContinuousOpen hQc hQo, rfl⟩

end Engelking
