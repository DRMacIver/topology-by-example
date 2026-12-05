import Engelking.Glossary.Ch5
import Engelking.Ch3.S3_8.I3_8_11
open Set Topology
namespace Engelking

universe u

/-- Engelking 5.1.2. A Lindelöf space (in the book's sense, which includes regularity and so the
Hausdorff condition) is paracompact. -/
theorem isParacompact_of_isLindelofSpace {X : Type u} [TopologicalSpace X] (hX : IsLindelofSpace X) :
    IsParacompact X := by
  -- the regular (`T₃`) part gives the Hausdorff condition
  obtain ⟨hT3, -⟩ := isLindelofSpace_iff_mathlib.1 hX
  rw [isParacompact_iff]
  have := hT3
  refine ⟨inferInstance, ⟨fun α s hs hcov => ?_⟩⟩
  -- the family of the cover, as an unindexed open cover
  have hcov' : IsOpenCoverSet (Set.range s) := by
    refine ⟨?_, ?_⟩
    · show ⋃₀ (Set.range s) = univ
      rw [sUnion_range]
      exact hcov
    · rintro _ ⟨a, rfl⟩
      exact hs a
  -- the book's locally finite open refinement (Theorem 3.8.11)
  obtain ⟨𝒱, h𝒱, href, hlf⟩ :=
    exists_locallyFiniteSet_openCoverSet_refinement_of_isLindelofSpace hX (Set.range s) hcov'
  refine ⟨𝒱, fun V : 𝒱 => (V : Set X), fun V => h𝒱.2 V V.2, ?_, ?_, ?_⟩
  · rw [← sUnion_eq_iUnion]
    exact h𝒱.1
  · exact locallyFiniteFamily_iff.1 hlf
  · intro V
    obtain ⟨U, ⟨a, rfl⟩, hVU⟩ := href V V.2
    exact ⟨a, hVU⟩

end Engelking
