import Engelking.Glossary.Ch1
open Set Topology
namespace Engelking

universe u v

/-- Engelking 1.4.12. A continuous mapping is closed exactly when, for every set `B` in the
codomain and every open set `A` in the domain containing the preimage of `B`, some open set
`C` containing `B` has preimage inside `A`. -/
theorem isClosedMapping_iff_forall_open_preimage_subset
    {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y]
    (f : X → Y) (hf : Continuous f) :
    IsClosedMapping f ↔
      ∀ B : Set Y, ∀ A : Set X, IsOpen A → f ⁻¹' B ⊆ A →
        ∃ C : Set Y, IsOpen C ∧ B ⊆ C ∧ f ⁻¹' C ⊆ A := by
  constructor
  · intro hfc B A hA hBA
    have hcl : ∀ Z : Set X, IsClosed Z → IsClosed (f '' Z) := hfc.2
    have hAc : IsClosed Aᶜ := isClosed_compl_iff.mpr hA
    -- the candidate `C` is the complement of the image of the complement of `A`
    refine ⟨(f '' Aᶜ)ᶜ, isOpen_compl_iff.mpr (hcl _ hAc), ?_, ?_⟩
    · intro y hyB hyimg
      obtain ⟨x, hxA, hxy⟩ := hyimg
      have hxB : x ∈ f ⁻¹' B := by
        show f x ∈ B
        rw [hxy]; exact hyB
      exact hxA (hBA hxB)
    · intro x hx
      by_contra hxA
      exact hx ⟨x, hxA, rfl⟩
  · intro h
    refine ⟨hf, ?_⟩
    intro F hF
    rw [← isOpen_compl_iff]
    obtain ⟨C, hCo, hBC, hpre⟩ :=
      h (f '' F)ᶜ Fᶜ hF.isOpen_compl (by
        intro x hx hxF
        exact hx ⟨x, hxF, rfl⟩)
    have heq : (f '' F)ᶜ = C := by
      apply Set.Subset.antisymm hBC
      intro y hyC hyimg
      obtain ⟨x, hxF, rfl⟩ := hyimg
      have hxC : x ∈ f ⁻¹' C := hyC
      exact hpre hxC hxF
    rw [heq]
    exact hCo

/-- Engelking 1.4.12. A continuous mapping is open exactly when, for every set `B` in the
codomain and every closed set `A` in the domain containing the preimage of `B`, some closed
set `C` containing `B` has preimage inside `A`. -/
theorem isOpenMapping_iff_forall_closed_preimage_subset
    {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y]
    (f : X → Y) (hf : Continuous f) :
    IsOpenMapping f ↔
      ∀ B : Set Y, ∀ A : Set X, IsClosed A → f ⁻¹' B ⊆ A →
        ∃ C : Set Y, IsClosed C ∧ B ⊆ C ∧ f ⁻¹' C ⊆ A := by
  constructor
  · intro hfo B A hA hBA
    have ho : ∀ Z : Set X, IsOpen Z → IsOpen (f '' Z) := hfo.2
    have hAo : IsOpen Aᶜ := hA.isOpen_compl
    -- the candidate `C` is the complement of the image of the complement of `A`
    refine ⟨(f '' Aᶜ)ᶜ, isClosed_compl_iff.mpr (ho _ hAo), ?_, ?_⟩
    · intro y hyB hyimg
      obtain ⟨x, hxA, hxy⟩ := hyimg
      have hxB : x ∈ f ⁻¹' B := by
        show f x ∈ B
        rw [hxy]; exact hyB
      exact hxA (hBA hxB)
    · intro x hx
      by_contra hxA
      exact hx ⟨x, hxA, rfl⟩
  · intro h
    refine ⟨hf, ?_⟩
    intro U hU
    have hF : IsClosed Uᶜ := hU.isClosed_compl
    obtain ⟨C, hCc, hBC, hpre⟩ :=
      h (f '' U)ᶜ Uᶜ hF (by
        intro x hx hxU
        exact hx ⟨x, hxU, rfl⟩)
    have heq : f '' U = Cᶜ := by
      apply Set.Subset.antisymm
      · rintro y ⟨x, hxU, rfl⟩ hyC
        have hxF : x ∈ f ⁻¹' C := hyC
        exact hpre hxF hxU
      · intro y hyC
        by_contra hyimg
        exact hyC (hBC hyimg)
    rw [heq]
    exact hCc.isOpen_compl

end Engelking
