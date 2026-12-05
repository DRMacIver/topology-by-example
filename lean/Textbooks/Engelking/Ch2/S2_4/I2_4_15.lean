import Engelking.Glossary.Ch2
open Set Topology
namespace Engelking

universe u v

/-- Engelking 2.4.15. The mapping `q|A : A/(E|A) → q(A)` induced by the natural mapping `q` of
an equivalence relation `E` on `X`, for a subset `A ⊆ X`: the class of a point `a ∈ A` in
`A/(E|A)` is sent to its class in `X/E`, which lies in the subspace `q(A)`.
-- LOCAL DEF -/
def restrictedQuotientMap {X : Type u} [TopologicalSpace X] (E : Setoid X) (A : Set X) :
    Quotient (Setoid.comap (Subtype.val : A → X) E) → ↥(Quotient.mk E '' A) :=
  Quotient.lift (fun a : A => (⟨Quotient.mk E a.1, a.1, a.2, rfl⟩ : ↥(Quotient.mk E '' A)))
    (fun _ _ h => Subtype.ext (Quotient.sound h))

/-- Engelking 2.4.15. The restriction of a quotient mapping to the preimage of a closed or open
set `B` is again a quotient mapping onto `B`. -/
theorem isQuotientMapping_restrictPreimage_of_isClosed_or_isOpen {X : Type u} {Y : Type v}
    [TopologicalSpace X] [TopologicalSpace Y] (f : X → Y) (hf : IsQuotientMapping f)
    (B : Set Y) (hB : IsClosed B ∨ IsOpen B) :
    IsQuotientMapping (B.restrictPreimage f) := by
  obtain ⟨hc, hq⟩ := isQuotientMapping_iff.1 hf
  refine isQuotientMapping_iff.2 ⟨hc.restrictPreimage, ?_⟩
  rcases hB with hB | hB
  · -- For closed `B`, a set `S ⊆ B` is closed iff its preimage is closed in `f⁻¹(B)`: the
    -- preimage in `X` of the image of `S` in `Y` is a closed subset of `X` once `f⁻¹(B)` is.
    refine (isQuotientMap_iff _).2
      ⟨Topology.IsCoinducing.of_isClosed_preimage_iff_isClosed fun s => ⟨fun hs' => ?_,
        fun hs => hs.preimage hc.restrictPreimage⟩, hq.surjective.restrictPreimage B⟩
    obtain ⟨t, ht, hts⟩ := isClosed_induced_iff.1 hs'
    have hmem : ∀ x (hx : f x ∈ B), x ∈ t ↔ (⟨f x, hx⟩ : ↥B) ∈ s := by
      intro x hx
      exact Set.ext_iff.1 hts ⟨x, hx⟩
    have hCclosed : IsClosed (Subtype.val '' s) := by
      apply hq.isCoinducing.isClosed_preimage.1
      have hset : f ⁻¹' (Subtype.val '' s) = t ∩ f ⁻¹' B := by
        ext x
        constructor
        · rintro ⟨y, hy, hyx⟩
          have hxB : f x ∈ B := hyx ▸ y.2
          refine ⟨?_, hxB⟩
          rw [hmem x hxB]
          have : (⟨f x, hxB⟩ : ↥B) = y := Subtype.ext hyx.symm
          rw [this]
          exact hy
        · rintro ⟨hxt, hxB⟩
          exact ⟨⟨f x, hxB⟩, (hmem x hxB).1 hxt, rfl⟩
      rw [hset]
      exact ht.inter (hB.preimage hc)
    have hs_eq : s = Subtype.val ⁻¹' (Subtype.val '' s) := by
      ext y
      constructor
      · intro hy
        exact ⟨y, hy, rfl⟩
      · rintro ⟨z, hz, hzy⟩
        obtain rfl : z = y := Subtype.ext hzy
        exact hz
    rw [hs_eq]
    exact hCclosed.preimage continuous_subtype_val
  · exact hq.restrictPreimage_isOpen hB

/-- Engelking 2.4.15. For an equivalence relation `E` on `X` and a closed or open subset `A` of
`X` that is saturated (`q⁻¹(q(A)) = A`), the mapping `q|A` from `A/(E|A)` onto the subspace
`q(A)` of `X/E` is a homeomorphism. -/
theorem isHomeomorphism_restrictedQuotientMap_of_saturated {X : Type u} [TopologicalSpace X]
    (E : Setoid X) (A : Set X) (hA : IsClosed A ∨ IsOpen A)
    (hsat : Quotient.mk E ⁻¹' (Quotient.mk E '' A) = A) :
    IsHomeomorphism (restrictedQuotientMap E A) := by
  have hqQ : IsQuotientMap (Quotient.mk E : X → Quotient E) := isQuotientMap_quotient_mk' (s := E)
  have hqM : IsQuotientMapping (Quotient.mk E : X → Quotient E) :=
    isQuotientMapping_iff.2 ⟨continuous_quotient_mk' (s := E), hqQ⟩
  -- `q(A)` is closed (resp. open) since `q⁻¹(q(A)) = A` and `q` is a quotient map.
  have hB : IsClosed (Quotient.mk E '' A) ∨ IsOpen (Quotient.mk E '' A) := by
    rcases hA with hA | hA
    · left
      exact hqQ.isCoinducing.isClosed_preimage.1 (by rw [hsat]; exact hA)
    · right
      exact hqQ.isCoinducing.isOpen_preimage.1 (by rw [hsat]; exact hA)
  -- The restriction of `q` to `q⁻¹(q(A)) = A` is a quotient map onto `q(A)`.
  have hr := (isQuotientMapping_iff.1
    (isQuotientMapping_restrictPreimage_of_isClosed_or_isOpen (Quotient.mk E) hqM _ hB)).2
  have hh : IsQuotientMap (fun a : A => (⟨Quotient.mk E a.1, a.1, a.2, rfl⟩ :
      ↥(Quotient.mk E '' A))) := by
    have heq : (fun a : A => (⟨Quotient.mk E a.1, a.1, a.2, rfl⟩ : ↥(Quotient.mk E '' A))) =
        (Quotient.mk E '' A).restrictPreimage (Quotient.mk E) ∘
          (Homeomorph.setCongr hsat).symm := rfl
    rw [heq]
    exact hr.comp (Homeomorph.isQuotientMap _)
  have hπ : IsQuotientMap (Quotient.mk (Setoid.comap (Subtype.val : A → X) E)) :=
    isQuotientMap_quotient_mk' (s := Setoid.comap (Subtype.val : A → X) E)
  -- Bijectivity: classes of `E|A` correspond exactly to points of `q(A)`.
  have hbij : Function.Bijective (restrictedQuotientMap E A) := by
    constructor
    · intro x y hxy
      obtain ⟨a, rfl⟩ := Quotient.exists_rep x
      obtain ⟨b, rfl⟩ := Quotient.exists_rep y
      have h1 : Quotient.mk E a.1 = Quotient.mk E b.1 := congrArg Subtype.val hxy
      have h2 : E a.1 b.1 := Quotient.exact h1
      exact Quotient.sound h2
    · rintro ⟨y, a, ha, hay⟩
      exact ⟨Quotient.mk _ ⟨a, ha⟩, Subtype.ext hay⟩
  let e := Equiv.ofBijective (restrictedQuotientMap E A) hbij
  have hcomp : e.symm ∘ (fun a : A => (⟨Quotient.mk E a.1, a.1, a.2, rfl⟩ :
      ↥(Quotient.mk E '' A))) = Quotient.mk (Setoid.comap (Subtype.val : A → X) E) := by
    funext a
    exact e.symm_apply_eq.2 rfl
  have hinv : Continuous e.symm := by
    apply hh.continuous_iff.2
    rw [hcomp]
    exact hπ.continuous
  exact ⟨hπ.continuous_iff.2 hh.continuous, hbij, e.symm, fun x => e.symm_apply_apply x, hinv⟩

end Engelking
