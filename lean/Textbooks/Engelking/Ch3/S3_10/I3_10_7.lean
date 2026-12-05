import Engelking.Glossary.Ch3

open Set Topology Filter

namespace Engelking

universe u

/-- Engelking 3.10.7. If `X` is countably compact and `Y` is a sequential space, then the projection
of `X × Y` onto `Y` is a closed mapping. -/
theorem isClosedMapping_snd_of_isCountablyCompactSpace_of_isSequentialSpace
    {X : Type u} {Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    (hX : IsCountablyCompactSpace X) (hY : IsSequentialSpace Y) :
    IsClosedMapping (Prod.snd : X × Y → Y) := by
  refine ⟨continuous_snd, fun F hF => ?_⟩
  -- Engelking's sequential property: a set is closed once it contains the limits of all its sequences.
  refine (hY (Prod.snd '' F)).2 fun s hs y hy => ?_
  have : CountablyCompactSpace X := (isCountablyCompactSpace_iff.1 hX).2
  -- Choose, for each `n`, a point of `F` lying over `s n`.
  choose f hfF hfs using hs
  -- The first coordinates have a cluster point, by countable compactness.
  obtain ⟨a, -, ha⟩ := isCountablyCompact_iff_seq_clusterPt.1
    (CountablyCompactSpace.isCountablyCompact_univ (E := X)) (fun n => (f n).1)
    (Eventually.of_forall fun n => mem_univ _)
  -- The point `(a, y)` lies in the closure of `F`, hence in `F`.
  have hmem : (a, y) ∈ closure F := by
    rw [mem_closure_iff_nhds]
    intro U hU
    obtain ⟨W, hW, V, hV, hWV⟩ := mem_nhds_prod_iff.1 hU
    have hev : ∀ᶠ n in atTop, s n ∈ V := (mem_seqLim_iff.1 hy) hV
    have hfreq : ∃ᶠ n in atTop, (f n).1 ∈ W := ha.frequently hW
    obtain ⟨n, hnW, hnV⟩ := (hfreq.and_eventually hev).exists
    refine ⟨f n, hWV ⟨hnW, ?_⟩, hfF n⟩
    rw [hfs n]
    exact hnV
  rw [hF.closure_eq] at hmem
  exact ⟨(a, y), hmem, rfl⟩

/-- Engelking 3.10.7. A first-countable space is sequential. -/
theorem isSequentialSpace_of_firstCountable
    {Y : Type u} [TopologicalSpace Y] (hY : FirstCountable Y) :
    IsSequentialSpace Y := by
  have : FirstCountableTopology Y := firstCountable_iff.1 hY
  exact isSequentialSpace_iff.2 inferInstance

/-- Engelking 3.10.7. If `X` is countably compact and `Y` is first-countable, then the projection
of `X × Y` onto `Y` is a closed mapping. -/
theorem isClosedMapping_snd_of_isCountablyCompactSpace_of_firstCountable
    {X : Type u} {Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    (hX : IsCountablyCompactSpace X) (hY : FirstCountable Y) :
    IsClosedMapping (Prod.snd : X × Y → Y) :=
  isClosedMapping_snd_of_isCountablyCompactSpace_of_isSequentialSpace hX
    (isSequentialSpace_of_firstCountable hY)

end Engelking
