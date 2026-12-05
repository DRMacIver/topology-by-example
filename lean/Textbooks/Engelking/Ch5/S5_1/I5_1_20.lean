import Engelking.Glossary.Ch5
import Engelking.Ch3.S3_10.I3_10_3
open Set Topology
namespace Engelking

universe u

/-- Engelking 5.1.20. A countably compact paracompact space is compact. -/
theorem isCompactSpace_of_isCountablyCompactSpace_of_isParacompact
    {X : Type u} [TopologicalSpace X] (hC : IsCountablyCompactSpace X) (hP : IsParacompact X) :
    IsCompactSpace X := by
  -- Paracompactness includes the Hausdorff property, which is what Theorem 3.10.3 needs.
  obtain ⟨hT2, hPar⟩ := hP
  have := hT2
  -- Theorem 3.10.3: in a countably compact Hausdorff space, every locally finite family of
  -- nonempty sets is finite.
  have h3 := (tfae_isCountablyCompactSpace (X := X)).out 1 2
  have hfinite := h3.1 hC
  -- Show that every open cover has a finite subcover.
  have hcpt : IsCompact (univ : Set X) := by
    rw [isCompact_iff_finite_subcover]
    intro S U hU hcov
    -- Take a locally finite open refinement `B` of the cover `U`.
    obtain ⟨T, B, hBc, hR, hlf⟩ := hPar S U ⟨eq_univ_of_univ_subset hcov, hU⟩
    -- Discard the empty members of `B`; the remaining ones form a locally finite family of
    -- nonempty sets, so there are only finitely many of them.
    have hlfN : LocallyFiniteFamily (fun n : {t : T // (B t).Nonempty} => B n.1) :=
      locallyFiniteFamily_iff.2
        ((locallyFiniteFamily_iff.1 hlf).comp_injective Subtype.val_injective)
    have hNfin : Finite {t : T // (B t).Nonempty} :=
      hfinite _ (fun n : {t : T // (B t).Nonempty} => B n.1) hlfN (fun n => n.2)
    have := hNfin
    -- Each remaining member of `B` lies in a member of `U`; choose one for each.
    choose f hf using fun n : {t : T // (B t).Nonempty} => hR n.1
    refine ⟨(Set.finite_range f).toFinset, ?_⟩
    intro x _
    -- `B` covers `X`, so `x` lies in some member `B t`, which is then nonempty.
    have hcovB : (⋃ t, B t) = univ := hBc.1
    have hxB : x ∈ ⋃ t, B t := by
      rw [hcovB]
      exact mem_univ x
    obtain ⟨t, hxt⟩ := mem_iUnion.1 hxB
    let n : {t : T // (B t).Nonempty} := ⟨t, ⟨x, hxt⟩⟩
    refine mem_iUnion₂.2 ⟨f n, ?_, hf n hxt⟩
    exact (Set.finite_range f).mem_toFinset.2 (mem_range_self n)
  exact isCompactSpace_iff.2 ⟨hT2, isCompact_univ_iff.1 hcpt⟩

end Engelking
