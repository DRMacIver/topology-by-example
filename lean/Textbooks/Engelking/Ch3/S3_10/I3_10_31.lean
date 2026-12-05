import Engelking.Glossary.Ch3

open Set Topology

namespace Engelking

universe u

/-- Engelking 3.10.31. In the class of sequential spaces, sequential compactness and countable
compactness are equivalent. -/
theorem isSequentiallyCompactSpace_iff_isCountablyCompactSpace_of_isSequentialSpace
    {X : Type u} [TopologicalSpace X] (hX : IsSequentialSpace X) :
    IsSequentiallyCompactSpace X ↔ IsCountablyCompactSpace X := by
  -- Sequential compactness always gives countable compactness (3.10.30).
  -- Conversely, a countably compact sequential space is sequentially compact.
  have hs : SequentialSpace X := isSequentialSpace_iff.1 hX
  constructor
  · exact fun h => h.isCountablyCompactSpace
  · intro h
    obtain ⟨h2, hc⟩ := isCountablyCompactSpace_iff.1 h
    exact isSequentiallyCompactSpace_iff.2 ⟨h2, inferInstance⟩

/-- Engelking 3.10.31. In the class of first-countable spaces, sequential compactness and countable
compactness are equivalent. -/
theorem isSequentiallyCompactSpace_iff_isCountablyCompactSpace_of_firstCountable
    {X : Type u} [TopologicalSpace X] (hX : FirstCountable X) :
    IsSequentiallyCompactSpace X ↔ IsCountablyCompactSpace X := by
  -- A first-countable space is sequential, so the previous statement applies.
  have hfc : FirstCountableTopology X := firstCountable_iff.1 hX
  exact isSequentiallyCompactSpace_iff_isCountablyCompactSpace_of_isSequentialSpace
    (isSequentialSpace_iff.2 inferInstance)

end Engelking
