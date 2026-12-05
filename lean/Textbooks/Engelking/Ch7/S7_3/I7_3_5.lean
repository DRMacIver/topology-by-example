import Engelking.Glossary.Ch7
import Engelking.Ch7.S7_2.I7_2_1
import Engelking.Ch7.S7_2.I7_2_3
import Engelking.Ch7.S7_2.I7_2_D_sigma_locally_finite_sum
import Engelking.Ch7.S7_3.I7_3_2
open Set Topology
namespace Engelking

universe u

/-- Engelking 7.3.5 (σ-locally finite sum theorem): if a metrizable space `X` has a σ-locally finite
closed cover `F` such that every member `F s` has `Ind ≤ n`, then `Ind X ≤ n`. -/
theorem Ind_le_of_isMetrizable_of_isSigmaLocallyFiniteClosedCover {S : Type*} {X : Type u}
    [TopologicalSpace X] (hX : IsMetrizable X) (F : S → Set X)
    (hcov : IsClosedCover F) (hsig : IsSigmaLocallyFiniteFamily F)
    (n : ℕ) (hF : ∀ s, Ind ↥(F s) ≤ ((n : ℤ) : WithTop ℤ)) :
    Ind X ≤ ((n : ℤ) : WithTop ℤ) := by
  -- A metrizable space is normal.
  have hN : IsNormalSpace X := by
    rw [isMetrizable_iff_metrizableSpace] at hX
    exact isNormalSpace_iff.2 ⟨inferInstance, inferInstance⟩
  -- Each member `F s` is metrizable, so `Ind (F s) = dim (F s)` by 7.3.2.
  have hdimF : ∀ s, dim ↥(F s) ≤ ((n : ℤ) : WithTop ℤ) := fun s => by
    rw [← Ind_eq_dim_of_isMetrizable (isMetrizable_subset hX (F s))]
    exact hF s
  -- Index the cover by the family of its members, which lives in `Type u`.
  let G : Set.range F → Set X := fun t => t.1
  have hGcov : IsClosedCover G := by
    refine ⟨?_, ?_⟩
    · have hcov1 : ⋃ s, F s = univ := hcov.1
      refine Set.eq_univ_of_forall fun x => ?_
      have hx : x ∈ ⋃ s, F s := by
        rw [hcov1]
        exact Set.mem_univ x
      obtain ⟨s, hs⟩ := Set.mem_iUnion.1 hx
      exact Set.mem_iUnion.2 ⟨⟨F s, Set.mem_range_self s⟩, hs⟩
    · intro t
      obtain ⟨s, hs⟩ := t.2
      have h := hcov.2 s
      rw [hs] at h
      exact h
  obtain ⟨C, hCl, hCcov⟩ := hsig
  have hGsig : IsSigmaLocallyFiniteFamily G := by
    refine ⟨fun n => {t | ∃ s ∈ C n, F s = t.1}, fun m x => ?_, fun t => ?_⟩
    · obtain ⟨U, hU, hfin⟩ := hCl m x
      refine ⟨U, hU, ?_⟩
      refine Set.Finite.of_finite_image
        (f := fun idx : {t : Set.range F // ∃ s ∈ C m, F s = t.1} => (idx.1.1 : Set X)) ?_ ?_
      · refine (hfin.image (fun s : C m => F s)).subset ?_
        rintro _ ⟨idx, hidx, rfl⟩
        obtain ⟨s, hsC, hs⟩ := idx.2
        refine ⟨⟨s, hsC⟩, ?_, hs⟩
        show (U ∩ F s).Nonempty
        rw [hs]
        exact hidx
      · exact fun a _ b _ h => Subtype.val_injective (Subtype.val_injective h)
    · obtain ⟨s, hs⟩ := t.2
      obtain ⟨m, hm⟩ := hCcov s
      exact ⟨m, s, hm, hs⟩
  have hdimG : ∀ t : Set.range F, dim ↥(G t) ≤ ((n : ℤ) : WithTop ℤ) := by
    intro t
    obtain ⟨s, hs⟩ := t.2
    have h := hdimF s
    rw [hs] at h
    exact h
  -- Sum theorem for dimension (from 7.2.1 and 7.2.3), then 7.3.2 for `X`.
  rw [Ind_eq_dim_of_isMetrizable hX]
  exact dim_le_of_sigmaLocallyFinite_closed_cover hN G hGcov hGsig n hdimG

end Engelking
