import Engelking.Glossary.Ch3
import Engelking.Ch3.S3_1.I3_1_29

open Set Topology

namespace Engelking

universe u

/-- Engelking 3.1.30. A first-countable compact space has cardinality at most the continuum. -/
theorem isCompactSpace_firstCountable_mk_le_continuum (X : Type u) [TopologicalSpace X]
    (hX : Engelking.IsCompactSpace X) (hfc : Engelking.FirstCountable X) :
    Cardinal.mk X ≤ Cardinal.continuum := by
  rcases finite_or_infinite X with hfin | hinf
  · -- A finite space is countable, hence of size at most the continuum.
    exact (Cardinal.lt_aleph0_of_finite X).le.trans Cardinal.aleph0_le_continuum
  · -- Infinite case: `|X| ≤ 2 ^ χ(X)` by 3.1.29, and `χ(X) ≤ ℵ₀`.
    have hfc' : character X ≤ Cardinal.aleph0 := hfc
    have h29 := card_le_exp_character_of_isCompactSpace hX (X := X)
    calc Cardinal.mk X ≤ (2 : Cardinal.{u}) ^ character X := h29
      _ ≤ (2 : Cardinal.{u}) ^ Cardinal.aleph0 :=
          Cardinal.power_le_power_left two_ne_zero hfc'
      _ = Cardinal.continuum := Cardinal.two_power_aleph0

end Engelking
