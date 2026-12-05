import Engelking.Glossary.Ch3

open Set Topology

namespace Engelking

universe u

/-- Engelking 3.10.1. A space is compact exactly when it is countably compact and has the
Lindelöf property. -/
theorem isCompactSpace_iff_countablyCompact_and_lindelof {X : Type u} [TopologicalSpace X] :
    IsCompactSpace X ↔ IsCountablyCompactSpace X ∧ IsLindelofSpace X := by
  constructor
  · -- A compact space is countably compact (glossary 3.10.D) and is Lindelöf, being
    -- Hausdorff and quasi-compact hence regular, and every cover has a finite subcover.
    intro h
    obtain ⟨h2, hc⟩ := isCompactSpace_iff.1 h
    have : T2Space X := h2
    have : CompactSpace X := hc
    exact ⟨h.isCountablyCompactSpace, isLindelofSpace_iff_mathlib.2 ⟨inferInstance, inferInstance⟩⟩
  · -- Lindelöf gives countable subcovers; countable compactness turns those into finite ones.
    rintro ⟨hcc, hl⟩
    obtain ⟨h2, hcc'⟩ := isCountablyCompactSpace_iff.1 hcc
    obtain ⟨_, hl'⟩ := isLindelofSpace_iff_mathlib.1 hl
    have : CountablyCompactSpace X := hcc'
    have : LindelofSpace X := hl'
    exact isCompactSpace_iff.2 ⟨h2, LindelofSpace.compactSpace⟩

end Engelking
