import Engelking.Glossary.Ch6
import Engelking.Ch3.S3_6.I3_6_5
import Engelking.Ch6.S6_1.I6_1_12
open Set Topology
namespace Engelking

universe u

/-- Engelking 6.1.14. For a Tychonoff space `X`, the Čech–Stone compactification `βX` is connected
if and only if `X` is connected. -/
theorem preconnectedSpace_betaCompactification_iff {X : Type u} [TopologicalSpace X] (hX : IsTychonoff X) :
    PreconnectedSpace (betaCompactification X hX) ↔ PreconnectedSpace X := by
  constructor
  · -- If `βX` is connected, every clopen `U ⊆ X` has clopen closure in `βX` (3.6.5), which must be
    -- empty or everything; pulling back along the embedding recovers `U`.
    intro hβ
    rw [preconnectedSpace_iff_clopen]
    intro U hU
    have hK := isClopen_closure_image_betaCompactification_of_isClopen hX U hU
    have hU_eq : U = (betaCompactification X hX).c ⁻¹' closure ((betaCompactification X hX).c '' U) := by
      have h := (betaCompactification X hX).isEmbedding.closure_eq_preimage_closure_image (s := U)
      rwa [hU.isClosed.closure_eq] at h
    rcases preconnectedSpace_iff_clopen.mp hβ _ hK with h | h
    · left
      rw [hU_eq, h, preimage_empty]
    · right
      rw [hU_eq, h, preimage_univ]
  · -- If `X` is connected, its image in `βX` is a connected dense subspace, so `βX` is connected
    -- by 6.1.12.
    intro hX'
    have hcont : Continuous (betaCompactification X hX).c :=
      (betaCompactification X hX).isEmbedding.continuous
    have hdense : Dense (range (betaCompactification X hX).c) :=
      (betaCompactification X hX).dense
    exact preconnectedSpace_of_isPreconnected_dense _ (isPreconnected_range hcont) hdense

end Engelking
