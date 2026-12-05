import Engelking.Glossary.Ch3

open Set Topology

namespace Engelking

universe u

/-- Engelking 3.1.17 (cited, not proved here; Problem 3.12.14(a)). A slight change in the proof of
3.1.16 (iii) ⇒ (i): for every Hausdorff space `X` that is not compact there is a compact space `Y` with
`w(Y) ≤ w(X)` such that the projection `X × Y → Y` is not closed. (Corrected, D4: the earlier version
only asserted that some compact `Y` with `w(Y) ≤ w(X)` exists.) -/
def Cited.exists_compact_weight_le_not_isClosedMapping_snd : Prop :=
  ∀ (X : Type u) [TopologicalSpace X], T2Space X → ¬ IsCompactSpace X →
    ∃ (Y : Type u) (_ : TopologicalSpace Y), IsCompactSpace Y ∧ weight Y ≤ weight X ∧
      ¬ IsClosedMapping (Prod.snd : X × Y → Y)

/-- Compact `X` gives closed projections along every space `Y`: the projection is closed when the
first factor is compact (Mathlib's `isClosedMap_snd_of_compactSpace`). -/
private theorem forward_isClosedMapping_snd {X : Type u} [TopologicalSpace X]
    (hX : IsCompactSpace X) (Y : Type u) [TopologicalSpace Y] :
    IsClosedMapping (Prod.snd : X × Y → Y) := by
  obtain ⟨_, _⟩ := hX
  rw [isClosedMapping_iff]
  exact ⟨continuous_snd, isClosedMap_snd_of_compactSpace⟩

/-- Engelking 3.1.17. For a Hausdorff space `X`, compactness is equivalent to the closedness of
the projections `X × Y → Y` along all compact spaces `Y` of weight at most `w(X)`. The
converse direction uses the cited test space (`Cited.exists_compact_weight_le_not_isClosedMapping_snd`),
and the forward direction is the implication (i) ⇒ (ii) of 3.1.16. -/
theorem isCompactSpace_iff_forall_isClosedMapping_snd_of_weight_le {X : Type u}
    [TopologicalSpace X] [T2Space X] (hY : Cited.exists_compact_weight_le_not_isClosedMapping_snd.{u}) :
    IsCompactSpace X ↔
      ∀ (Y : Type u) [TopologicalSpace Y], IsCompactSpace Y → weight Y ≤ weight X →
        IsClosedMapping (Prod.snd : X × Y → Y) := by
  constructor
  · intro hX Y _ _ _
    exact forward_isClosedMapping_snd hX Y
  · intro h
    -- Contrapositive: if `X` is not compact, the cited test space `Y` has `w(Y) ≤ w(X)` and
    -- the projection is not closed, which contradicts the hypothesis `h`.
    by_contra hX
    obtain ⟨Y, tY, hYc, hw, hnot⟩ := hY X inferInstance hX
    exact hnot (h Y hYc hw)

end Engelking
