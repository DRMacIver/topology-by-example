import Engelking.Glossary.Ch3
import Engelking.Ch3.S3_6.I3_6_D_ultrafilter_properties
open Set Topology
namespace Engelking

universe u

/-- Private helper (the book's (3) applied to a complement): for an open `U` and an ultrafilter `F` in `𝒟(X)`,
some member of `F` lies in `U` exactly when `X ∖ U` is not a member of `F`. -/
private theorem exists_subset_iff_compl_notMem {X : Type u} [TopologicalSpace X] {F : Set (Set X)}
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

/-- Engelking 3.6.D.star-complement. For an open set `U` of a `T₁`-space `X`, the set `U*` in the
Wallman extension is the complement of `(X ∖ U)*`, relative to `wX`. -/
theorem starOpen_eq_univ_diff_starClosed_compl {X : Type u} [TopologicalSpace X] [T1Space X]
    (U : Set X) (hU : IsOpen U) :
    starOpen U = univ \ starClosed Uᶜ := by
  ext p
  rw [mem_sdiff]
  simp only [mem_univ, true_and]
  rcases p with x | F
  · exact not_not.symm
  · exact exists_subset_iff_compl_notMem F.2.1 hU

/-- Engelking 3.6.D.star-complement. For a closed set `A` of a `T₁`-space `X`, the set `A*` in the
Wallman extension is the complement of `(X ∖ A)*`, relative to `wX`. -/
theorem starClosed_eq_univ_diff_starOpen_compl {X : Type u} [TopologicalSpace X] [T1Space X]
    (A : Set X) (hA : IsClosed A) :
    starClosed A = univ \ starOpen Aᶜ := by
  ext p
  rw [mem_sdiff]
  simp only [mem_univ, true_and]
  rcases p with x | F
  · exact not_not.symm
  · have h := exists_subset_iff_compl_notMem F.2.1 hA.isOpen_compl
    rw [compl_compl] at h
    exact not_not.symm.trans (not_congr h.symm)

end Engelking
