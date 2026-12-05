import Engelking.Glossary.Ch2
import Engelking.Ch1.S1_4.I1_4_D_composition_closed_open
open Set Topology
namespace Engelking

universe u v

/-- Engelking 2.1.D.restriction-of-closed-open-mapping.
The restriction of a closed mapping to a closed subset of its domain is a closed mapping. -/
theorem isClosedMapping_domRestrict_of_isClosedMapping_of_isClosed
    {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y]
    {f : X → Y} (hf : IsClosedMapping f) {M : Set X} (hM : IsClosed M) :
    IsClosedMapping (M.domRestrict f) := by
  -- The inclusion of a closed subspace is a closed mapping; composing with `f` gives the
  -- restriction, since `M.domRestrict f` is definitionally `f ∘ Subtype.val`.
  have hincl : IsClosedMapping (Subtype.val : M → X) :=
    isClosedMapping_iff.mpr ⟨continuous_subtype_val, hM.isClosedEmbedding_subtypeVal.isClosedMap⟩
  exact isClosedMapping_comp hincl hf

/-- Engelking 2.1.D.restriction-of-closed-open-mapping.
The restriction of an open mapping to an open subset of its domain is an open mapping. -/
theorem isOpenMapping_domRestrict_of_isOpenMapping_of_isOpen
    {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y]
    {f : X → Y} (hf : IsOpenMapping f) {M : Set X} (hM : IsOpen M) :
    IsOpenMapping (M.domRestrict f) := by
  -- Same argument: the inclusion of an open subspace is an open mapping.
  have hincl : IsOpenMapping (Subtype.val : M → X) :=
    isOpenMapping_iff.mpr ⟨continuous_subtype_val, hM.isOpenEmbedding_subtypeVal.isOpenMap⟩
  exact isOpenMapping_comp hincl hf

end Engelking
