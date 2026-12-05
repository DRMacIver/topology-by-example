import Engelking.Glossary.Ch2
import Engelking.Ch2.S2_1.I2_1_5

open Set Topology

namespace Engelking

universe u

/-- Engelking 2.1.D.separability-hereditary-open-subsets. Separability is hereditary with respect
to open subsets: in every separable space, every open subspace is separable. -/
theorem isHereditaryWrtOpen_separable' : IsHereditaryWrtOpen (Separable : SpaceProperty.{u}) := by
  -- An open subset `M` of `X` is open-embedded by `Subtype.val`, and an open embedding
  -- carries separability from the target space to the source.
  intro X _ hX M hM
  have : TopologicalSpace.SeparableSpace X := separable_iff.mp hX
  exact separable_iff.mpr hM.isOpenEmbedding_subtypeVal.separableSpace

end Engelking
