import Engelking.Glossary.Ch1
open Set Topology
namespace Engelking

universe u

/-- Engelking 1.5.D.normal-De-Morgan. For a `T₁`-space, normality is equivalent to the following
covering property: whenever two open sets cover the space, there are two closed sets, each inside
the corresponding open set, that also cover the space. -/
theorem isNormalSpace_iff_closed_cover_of_open_cover {X : Type u} [TopologicalSpace X] [T1Space X] :
    IsNormalSpace X ↔
      ∀ U V : Set X, IsOpen U → IsOpen V → U ∪ V = univ →
        ∃ A B : Set X, IsClosed A ∧ IsClosed B ∧ A ⊆ U ∧ B ⊆ V ∧ A ∪ B = univ := by
  constructor
  · intro hN U V hU hV hcov
    obtain ⟨-, hsep⟩ := hN
    -- The complements of `U` and `V` are disjoint closed sets, since `U ∪ V = X`.
    have hd : Uᶜ ∩ Vᶜ = ∅ := by
      rw [← compl_union, hcov, compl_univ]
    obtain ⟨G, H, hG, hH, hUG, hVH, hGH⟩ := hsep Uᶜ Vᶜ hU.isClosed_compl hV.isClosed_compl hd
    -- Their complements `Gᶜ ⊆ U` and `Hᶜ ⊆ V` are closed and still cover `X`, as `G ∩ H = ∅`.
    refine ⟨Gᶜ, Hᶜ, hG.isClosed_compl, hH.isClosed_compl, ?_, ?_, ?_⟩
    · intro x hx
      by_contra hxU
      exact hx (hUG hxU)
    · intro x hx
      by_contra hxV
      exact hx (hVH hxV)
    · rw [eq_univ_iff_forall]
      intro x
      by_contra h
      simp only [mem_union, mem_compl_iff, not_or, not_not] at h
      have hx : x ∈ G ∩ H := ⟨h.1, h.2⟩
      rw [hGH] at hx
      exact hx
  · intro h
    refine ⟨inferInstance, ?_⟩
    intro A' B' hA' hB' hd
    -- The complements of two disjoint closed sets form a cover by open sets.
    have hcov : A'ᶜ ∪ B'ᶜ = univ := by
      rw [← compl_inter, hd, compl_empty]
    obtain ⟨A, B, hA, hB, hAU, hBV, hAB⟩ :=
      h A'ᶜ B'ᶜ hA'.isOpen_compl hB'.isOpen_compl hcov
    -- The complements of the closed cover `A ∪ B = X` give the required disjoint open sets.
    refine ⟨Aᶜ, Bᶜ, hA.isOpen_compl, hB.isOpen_compl, ?_, ?_, ?_⟩
    · intro x hx
      exact fun hxA => hAU hxA hx
    · intro x hx
      exact fun hxB => hBV hxB hx
    · rw [← compl_union, hAB, compl_univ]

end Engelking
