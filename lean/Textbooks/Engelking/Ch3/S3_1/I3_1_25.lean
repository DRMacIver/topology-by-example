import Engelking.Glossary.Ch3
open Set Topology
namespace Engelking

universe u

/-- Engelking 3.1.25. The discrete space `D(𝔪)` of cardinality `𝔪` is compact exactly when `𝔪` is
finite (`𝔪 < ℵ₀`). Compactness is the glossary's `IsCompactSpace`, which includes the Hausdorff
clause; discrete spaces are Hausdorff. This restates 3.1.25.a. -/
theorem isCompactSpace_discreteSpace_iff_lt_aleph0 (m : Cardinal.{u}) :
    Engelking.IsCompactSpace (DiscreteSpace m) ↔ m < Cardinal.aleph0 := by
  rw [isCompactSpace_iff]
  constructor
  · rintro ⟨-, hc⟩
    -- The cover by singletons has a finite subcover, so the space is finite.
    obtain ⟨t, ht⟩ := (isCompact_univ_iff.2 hc).elim_finite_subcover
      (fun x : DiscreteSpace m => ({x} : Set (DiscreteSpace m)))
      (fun x => isOpen_discrete _)
      (fun x _ => mem_iUnion.2 ⟨x, rfl⟩)
    have hsub : (univ : Set (DiscreteSpace m)) ⊆ (t : Set (DiscreteSpace m)) := by
      intro x hx
      obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.1 (ht hx)
      rw [mem_singleton_iff.1 hxi]
      exact_mod_cast hi
    have hfin : Finite (DiscreteSpace m) :=
      Set.finite_univ_iff.1 (t.finite_toSet.subset hsub)
    have := Cardinal.lt_aleph0_iff_finite.2 hfin
    rwa [mk_discreteSpace] at this
  · intro hm
    have hfin : Finite (DiscreteSpace m) :=
      Cardinal.lt_aleph0_iff_finite.1 (by rwa [mk_discreteSpace])
    exact ⟨inferInstance, inferInstance⟩

end Engelking
