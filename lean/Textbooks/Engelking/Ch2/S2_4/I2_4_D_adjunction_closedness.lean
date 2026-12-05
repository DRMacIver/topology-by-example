import Engelking.Glossary.Ch2

open Set Topology

namespace Engelking

universe u v

/-- Engelking 2.4.D.adjunction-closedness. In an adjunction space built from a closed set `M` of `X`
and a continuous map `f : M → Y`, the natural quotient mapping `q : X ⊕ Y → X ∪_f Y` is a closed
mapping if and only if `f` is a closed mapping. -/
theorem isClosedMapping_quotientMk_adjunction_iff {X : Type u} [TopologicalSpace X]
    {Y : Type v} [TopologicalSpace Y] (M : Set X) (hM : IsClosed M) (f : M → Y)
    (hf : Continuous f) :
    IsClosedMapping (Quotient.mk (Setoid.ker (adjunctionMap M f))) ↔ IsClosedMapping f := by
  -- Facts about the map `φ = adjunctionMap M f` whose kernel defines the adjunction space.
  have hinlM : ∀ (x : X) (h : x ∈ M), adjunctionMap M f (Sum.inl x) = Sum.inr (f ⟨x, h⟩) := by
    intro x h
    simp [adjunctionMap, h]
  have hinlN : ∀ (x : X), x ∉ M → adjunctionMap M f (Sum.inl x) = Sum.inl x := by
    intro x h
    simp [adjunctionMap, h]
  have hinr : ∀ y : Y, adjunctionMap M f (Sum.inr y) = Sum.inr y := fun y => rfl
  -- Two points have the same image in the quotient iff they have the same image under `φ`.
  have key : ∀ p q : X ⊕ Y,
      Quotient.mk (Setoid.ker (adjunctionMap M f)) p =
        Quotient.mk (Setoid.ker (adjunctionMap M f)) q ↔
      adjunctionMap M f p = adjunctionMap M f q :=
    fun p q => ⟨fun h => Quotient.exact h, fun h => Quotient.sound h⟩
  have hk : Continuous (adjunctionK M f) := continuous_quotient_mk'.comp continuous_inr
  have hmk : Continuous (Quotient.mk (Setoid.ker (adjunctionMap M f))) := continuous_quotient_mk'
  constructor
  · -- The quotient is closed, so the closed set `F ⊆ M` is sent by `f` to a closed set.
    intro hq
    obtain ⟨-, hqcl⟩ := hq
    refine ⟨hf, fun F hF => ?_⟩
    have hS : IsClosed (Subtype.val '' F : Set X) := hM.isClosedEmbedding_subtypeVal.isClosedMap F hF
    have hA : IsClosed (Sum.inl '' (Subtype.val '' F) : Set (X ⊕ Y)) :=
      IsClosedEmbedding.inl.isClosedMap _ hS
    have hC : IsClosed (adjunctionK M f ⁻¹'
        (Quotient.mk (Setoid.ker (adjunctionMap M f)) '' (Sum.inl '' (Subtype.val '' F)))) :=
      IsClosed.preimage hk (hqcl _ hA)
    have heq : adjunctionK M f ⁻¹'
        (Quotient.mk (Setoid.ker (adjunctionMap M f)) '' (Sum.inl '' (Subtype.val '' F))) =
        f '' F := by
      ext y
      simp only [Set.mem_preimage, Set.mem_image, adjunctionK]
      constructor
      · rintro ⟨a, ⟨b, ⟨m, hm, rfl⟩, rfl⟩, hab⟩
        have hφ := (key _ _).1 hab
        rw [hinlM _ m.2, hinr] at hφ
        exact ⟨m, hm, Sum.inr_injective hφ⟩
      · rintro ⟨m, hm, rfl⟩
        refine ⟨Sum.inl (m : X), ⟨(m : X), ⟨m, hm, rfl⟩, rfl⟩, ?_⟩
        rw [key, hinlM _ m.2, hinr]
    rw [heq] at hC
    exact hC
  · -- If `f` is closed, the adjunction space is closed under the criterion for closed sets.
    intro hfc
    obtain ⟨hfcont, hfcl⟩ := hfc
    refine ⟨hmk, fun A hA => ?_⟩
    obtain ⟨B, hBdef⟩ : ∃ B : Set Y, B = (Sum.inr ⁻¹' A : Set Y) ∪
        f '' (Subtype.val ⁻¹' (Sum.inl ⁻¹' A : Set X) : Set M) := ⟨_, rfl⟩
    have hBmem : ∀ y : Y, y ∈ B ↔ Sum.inr y ∈ A ∨ ∃ m : M, Sum.inl (m : X) ∈ A ∧ f m = y := by
      intro y
      subst hBdef
      exact Iff.rfl
    have hA₁ : IsClosed (Sum.inl ⁻¹' A : Set X) := hA.preimage continuous_inl
    have hA₂ : IsClosed (Sum.inr ⁻¹' A : Set Y) := hA.preimage continuous_inr
    have hBc : IsClosed B := by
      rw [hBdef]
      exact hA₂.union (hfcl _ (hA₁.preimage continuous_subtype_val))
    -- The `k`-preimage of the image of `A` is `B`.
    have hkset : adjunctionK M f ⁻¹'
        (Quotient.mk (Setoid.ker (adjunctionMap M f)) '' A) = B := by
      ext y
      simp only [Set.mem_preimage, Set.mem_image, adjunctionK]
      rw [hBmem]
      constructor
      · rintro ⟨a, ha, hay⟩
        have hφ := (key _ _).1 hay
        simp only [hinr] at hφ
        rcases a with x | y'
        · by_cases h : x ∈ M
          · rw [hinlM x h] at hφ
            exact Or.inr ⟨⟨x, h⟩, ha, Sum.inr_injective hφ⟩
          · rw [hinlN x h] at hφ
            exact absurd hφ Sum.inl_ne_inr
        · left
          rw [← Sum.inr_injective hφ]
          exact ha
      · rintro (hy | ⟨m, hm, rfl⟩)
        · exact ⟨Sum.inr y, hy, rfl⟩
        · refine ⟨Sum.inl (m : X), hm, ?_⟩
          rw [key, hinlM _ m.2, hinr]
    -- The `j`-preimage of the image of `A` is `A₁ ∪ f⁻¹(B)` (viewed in `X`).
    have hjset : adjunctionJ M f ⁻¹'
        (Quotient.mk (Setoid.ker (adjunctionMap M f)) '' A) =
        (Sum.inl ⁻¹' A : Set X) ∪ Subtype.val '' (f ⁻¹' B) := by
      ext x
      simp only [Set.mem_preimage, Set.mem_image, Set.mem_union, adjunctionJ]
      constructor
      · rintro ⟨a, ha, hax⟩
        have hφ := (key _ _).1 hax
        rcases a with x' | y'
        · by_cases hx : x ∈ M
          · rw [hinlM x hx] at hφ
            by_cases hx' : x' ∈ M
            · rw [hinlM x' hx'] at hφ
              have hfe := Sum.inr_injective hφ
              exact Or.inr ⟨⟨x, hx⟩, (hBmem _).2 (Or.inr ⟨⟨x', hx'⟩, ha, hfe⟩), rfl⟩
            · rw [hinlN x' hx'] at hφ
              exact absurd hφ Sum.inl_ne_inr
          · rw [hinlN x hx] at hφ
            by_cases hx' : x' ∈ M
            · rw [hinlM x' hx'] at hφ
              exact absurd hφ Sum.inr_ne_inl
            · rw [hinlN x' hx'] at hφ
              left
              rw [← Sum.inl_injective hφ]
              exact ha
        · simp only [hinr] at hφ
          by_cases hx : x ∈ M
          · rw [hinlM x hx] at hφ
            have e := Sum.inr_injective hφ
            refine Or.inr ⟨⟨x, hx⟩, (hBmem _).2 (Or.inl ?_), rfl⟩
            rw [← e]
            exact ha
          · rw [hinlN x hx] at hφ
            exact absurd hφ Sum.inr_ne_inl
      · rintro (hx | ⟨m, hm, rfl⟩)
        · exact ⟨Sum.inl x, hx, rfl⟩
        · rcases (hBmem (f m)).1 hm with hy | ⟨m', hm', hfe⟩
          · exact ⟨Sum.inr (f m), hy, by rw [key, hinlM _ m.2, hinr]⟩
          · refine ⟨Sum.inl (m' : X), hm', ?_⟩
            rw [key, hinlM _ m'.2, hinlM _ m.2]
            exact congrArg Sum.inr hfe
    have hJc : IsClosed (adjunctionJ M f ⁻¹'
        (Quotient.mk (Setoid.ker (adjunctionMap M f)) '' A)) := by
      rw [hjset]
      exact hA₁.union (hM.isClosedEmbedding_subtypeVal.isClosedMap _
        (IsClosed.preimage hfcont hBc))
    rw [isClosed_adjunction_iff]
    refine ⟨hJc, ?_⟩
    rw [hkset]
    exact hBc

end Engelking
