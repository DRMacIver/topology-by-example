---
value: false
status: lean
lean: TopologyByExample.RigidRetraction.isolated_of_cozero
lean_proof: >-
  by
    intro h
    obtain ⟨⟨x, hx⟩⟩ := TopologyByExample.RigidRetraction.isolated_of_cozero
      (X := TopologyByExample.CountableBouquet) h
    have hc : IsClopen ({x} : Set TopologyByExample.CountableBouquet) := ⟨isClosed_singleton, hx⟩
    have he (y : TopologyByExample.CountableBouquet) : y = x :=
      Set.eq_univ_iff_forall.mp (hc.eq_univ (Set.singleton_nonempty x)) y
    have : Subsingleton TopologyByExample.CountableBouquet :=
      ⟨fun y z ↦ (he y).trans (he z).symm⟩
    exact TopologyByExample.CountableBouquet.not_firstCountableTopology inferInstance
---
The bouquet is [perfectly normal](../countable-bouquet-of-circles/perfectly-normal.md)
and [$T_1$](../countable-bouquet-of-circles/t1.md). Cozero
complementation would give an
[isolated point](../../theorems/rigid-extension-cozero-isolated.md)
in the bouquet. By [connectedness](../countable-bouquet-of-circles/path-connected.md)
that point would be the whole bouquet, contradicting
[failure of first countability](../countable-bouquet-of-circles/first-countable.md).
$\blacksquare$
