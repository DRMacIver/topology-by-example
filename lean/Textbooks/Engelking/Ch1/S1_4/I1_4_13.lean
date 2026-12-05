import Engelking.Glossary.Ch1
import Engelking.Ch1.S1_4.I1_4_12
open Set Topology
namespace Engelking

universe u v

/-- Engelking 1.4.13. A continuous mapping `f : X → Y` is closed exactly when, for every point `y`
of `Y` and every open set `U` of `X` containing the fibre `f⁻¹(y)`, some neighbourhood `V` of `y`
has preimage `f⁻¹(V)` contained in `U`. -/
theorem isClosedMapping_iff_forall_nbhd_preimage_subset {X : Type u} {Y : Type v}
    [TopologicalSpace X] [TopologicalSpace Y] {f : X → Y} (hf : Continuous f) :
    IsClosedMapping f ↔
      ∀ (y : Y) (U : Set X), IsOpen U → f ⁻¹' {y} ⊆ U →
        ∃ V : Set Y, IsNbhd y V ∧ f ⁻¹' V ⊆ U := by
  constructor
  · intro hcm y U hU hsub
    -- apply the criterion of 1.4.12 to the one-point set `{y}`
    obtain ⟨C, hCo, hyC, hpre⟩ :=
      (isClosedMapping_iff_forall_open_preimage_subset f hf).mp hcm {y} U hU hsub
    exact ⟨C, ⟨hCo, singleton_subset_iff.mp hyC⟩, hpre⟩
  · intro h
    refine (isClosedMapping_iff_forall_open_preimage_subset f hf).mpr ?_
    intro B A hA hBA
    -- for each point of `Y` choose a neighbourhood whose preimage lies in `A`, when the point is in `B`
    have hloc : ∀ y : Y, ∃ V : Set Y, y ∈ B → (IsNbhd y V ∧ f ⁻¹' V ⊆ A) := by
      intro y
      by_cases hy : y ∈ B
      · have hfib : f ⁻¹' {y} ⊆ A := fun x hx => hBA (by
          show f x ∈ B
          have : f x = y := hx
          rw [this]; exact hy)
        obtain ⟨V, hV, hVA⟩ := h y A hA hfib
        exact ⟨V, fun _ => ⟨hV, hVA⟩⟩
      · exact ⟨∅, fun h' => absurd h' hy⟩
    choose V hV using hloc
    refine ⟨⋃ y ∈ B, V y, isOpen_biUnion fun y hy => (hV y hy).1.1, ?_, ?_⟩
    · -- every point of `B` lies in its own neighbourhood
      intro y hyB
      exact mem_biUnion hyB (hV y hyB).1.2
    · -- a point of the preimage of the union lies in some `V y` with `y ∈ B`
      intro x hx
      obtain ⟨y, hyB, hxy⟩ := mem_iUnion₂.mp hx
      exact (hV y hyB).2 hxy

end Engelking
