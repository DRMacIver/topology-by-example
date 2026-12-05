import Engelking.Glossary.Ch3
open Set Topology
namespace Engelking

universe u

/-- Engelking 3.1.25.a. For a cardinal `m`, the discrete space `D(m)` is compact exactly when `m` is
finite (`m < ℵ₀`). Compactness here is the glossary's `IsCompactSpace`, which includes the Hausdorff
clause; discrete spaces are Hausdorff, so this is the same as quasi-compactness. -/
theorem isCompactSpace_discreteSpace_iff (m : Cardinal.{u}) :
    Engelking.IsCompactSpace (DiscreteSpace m) ↔ m < Cardinal.aleph0 := by
  rw [isCompactSpace_iff]
  constructor
  · rintro ⟨_, hc⟩
    have hfin : Finite (DiscreteSpace m) := finite_of_compact_of_discrete
    have h := Cardinal.lt_aleph0_iff_finite.mpr hfin
    rwa [mk_discreteSpace] at h
  · intro h
    have hfin : Finite (DiscreteSpace m) :=
      Cardinal.lt_aleph0_iff_finite.mp (by rwa [mk_discreteSpace])
    exact ⟨inferInstance, inferInstance⟩

end Engelking
