import Engelking.Glossary.Ch3
import Engelking.Ch3.S3_6.I3_6_D_closed_star_identities
import Engelking.Ch3.S3_6.I3_6_D_ultrafilter_properties
open Set Topology
namespace Engelking

universe u

/-- Private helper (the book's (7) for open sets, proved without any separation assumption): for an open `U` and a
free ultrafilter `F`, some member of `F` lies in `U` exactly when `X ∖ U` is not a member of `F`. -/
private theorem exists_subset_iff_compl_notMem_open {X : Type u} [TopologicalSpace X] {F : Set (Set X)}
    (hF : F ∈ ultrafilterFamily X) {U : Set X} (hU : IsOpen U) :
    (∃ A ∈ F, A ⊆ U) ↔ Uᶜ ∉ F := by
  have hFf : IsFilterIn (closedFamily X) F := hF.1
  have hUc : Uᶜ ∈ closedFamily X := hU.isClosed_compl
  constructor
  · rintro ⟨A, hA, hAU⟩ hC
    have hempty : Uᶜ ∩ A = ∅ := by
      ext y
      simp only [mem_inter_iff, mem_compl_iff, mem_empty_iff_false, iff_false, not_and]
      exact fun hyU hyA => hyU (hAU hyA)
    have hmem : Uᶜ ∩ A ∈ F := hFf.inter_mem Uᶜ hC A hA
    rw [hempty] at hmem
    exact hFf.empty_notMem hmem
  · intro hC
    by_contra hne
    apply hC
    apply mem_of_inter_nonempty_of_mem_ultrafilterFamily hF hUc
    intro A hA
    by_contra hempty
    apply hne
    refine ⟨A, hA, fun y hy => ?_⟩
    by_contra hyU
    exact hempty ⟨y, hyU, hy⟩

/-- Private helper (identity (7) for open sets): for an open `U` of `X`, `U* = (X ∖ (X ∖ U)*)`, where the
complement is taken in `wX`. -/
private theorem starOpen_eq_compl_starClosed_compl {X : Type u} [TopologicalSpace X] {U : Set X}
    (hU : IsOpen U) :
    starOpen U = (starClosed Uᶜ)ᶜ := by
  ext p
  rcases p with x | F
  · show x ∈ U ↔ ¬ x ∈ Uᶜ
    simp
  · have h := exists_subset_iff_compl_notMem_open F.2.1 hU
    show (∃ A ∈ F.1, A ⊆ U) ↔ ¬ (Uᶜ ∈ F.1)
    exact h

/-- Engelking 3.6.D.open-star-identities. For open sets `U₁`, `U₂` of a space `X`, the star operation of
the Wallman extension (defined on open sets as `U* = U ∪ {𝓕 ∈ 𝓕₀(X) : A ⊆ U for some A ∈ 𝓕}`) commutes with
finite unions of open sets. This is identity (9), the union half. -/
theorem starOpen_union_of_isOpen {X : Type u} [TopologicalSpace X] (U₁ U₂ : Set X)
    (hU₁ : IsOpen U₁) (hU₂ : IsOpen U₂) :
    starOpen (U₁ ∪ U₂) = starOpen U₁ ∪ starOpen U₂ := by
  rw [starOpen_eq_compl_starClosed_compl (hU₁.union hU₂), compl_union,
    starClosed_inter_eq_inter_starClosed hU₁.isClosed_compl hU₂.isClosed_compl, compl_inter,
    ← starOpen_eq_compl_starClosed_compl hU₁, ← starOpen_eq_compl_starClosed_compl hU₂]

/-- Engelking 3.6.D.open-star-identities. For open sets `U₁`, `U₂` of a space `X`, the star operation of
the Wallman extension commutes with finite intersections of open sets. This is identity (9), the
intersection half. -/
theorem starOpen_inter_of_isOpen {X : Type u} [TopologicalSpace X] (U₁ U₂ : Set X)
    (hU₁ : IsOpen U₁) (hU₂ : IsOpen U₂) :
    starOpen (U₁ ∩ U₂) = starOpen U₁ ∩ starOpen U₂ := by
  rw [starOpen_eq_compl_starClosed_compl (hU₁.inter hU₂), compl_inter,
    starClosed_union_eq_union_starClosed hU₁.isClosed_compl hU₂.isClosed_compl, compl_union,
    ← starOpen_eq_compl_starClosed_compl hU₁, ← starOpen_eq_compl_starClosed_compl hU₂]

end Engelking
