import Engelking.Glossary.Ch3
import Engelking.Ch2.S2_3.I2_3_11
import Engelking.Ch3.S3_1.I3_1_10

open Set Topology

namespace Engelking

universe u

/-- Engelking 3.2.4 (Tychonoff theorem, one direction and the converse): a Cartesian product of
non-empty spaces is compact (in Engelking's sense: Hausdorff, and every open cover has a finite
subcover) if and only if every factor is compact. -/
theorem isCompactSpace_pi_iff {S : Type u} {X : S → Type u} [∀ s, TopologicalSpace (X s)]
    (hne : ∀ s, Nonempty (X s)) :
    IsCompactSpace (∀ s, X s) ↔ ∀ s, IsCompactSpace (X s) := by
  classical
  constructor
  · -- Each factor is Hausdorff (2.3.11) and is a continuous surjective image of the product.
    intro h s
    obtain ⟨hT2, hC⟩ := isCompactSpace_iff.mp h
    have hP : Nonempty (∀ t, X t) := ⟨fun t => (hne t).some⟩
    have : ∀ t, Nonempty (X t) := hne
    refine isCompactSpace_iff.mpr ⟨t2Space_of_pi_t2Space hP hT2 s, ?_⟩
    exact Function.Surjective.compactSpace (continuous_apply s) (Function.surjective_eval s)
  · -- The product of compact Hausdorff factors is Hausdorff (2.3.11) and compact (Tychonoff).
    intro h
    have hT2 : T2Space (∀ s, X s) := t2Space_pi (fun s => (isCompactSpace_iff.mp (h s)).1)
    have hC : ∀ s, CompactSpace (X s) := fun s => (isCompactSpace_iff.mp (h s)).2
    have : ∀ s, CompactSpace (X s) := hC
    exact isCompactSpace_iff.mpr ⟨hT2, inferInstance⟩

end Engelking
