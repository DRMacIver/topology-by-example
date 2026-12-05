import Engelking.Glossary.Ch3
import Engelking.Ch3.S3_10.I3_10_2
open Set Topology
namespace Engelking

universe u

/-- Engelking 3.10.4. A closed subspace of a countably compact space is countably compact
(a consequence of Theorem 3.10.2). -/
theorem isCountablyCompactSpace_of_isClosed {X : Type u} [TopologicalSpace X]
    (hX : IsCountablyCompactSpace X) (M : Set X) (hM : IsClosed M) :
    IsCountablyCompactSpace M := by
  -- Work with the characterization (iii) of Theorem 3.10.2: decreasing sequences of
  -- non-empty closed sets have non-empty intersection.
  have : T2Space X := hX.1
  have h3X := (tfae_countablyCompact_closed_fip_decreasing (X := X)).out 1 3
  have h3M := (tfae_countablyCompact_closed_fip_decreasing (X := M)).out 3 1
  refine h3M.1 ?_
  intro F hFcl hFne hFdec
  -- Images in X of the closed subsets of M are closed in X, since M is closed in X.
  have hXcl : ∀ n, IsClosed (Subtype.val '' F n) := fun n =>
    hM.isClosedEmbedding_subtypeVal.isClosedMap (F n) (hFcl n)
  have hXne : ∀ n, (Subtype.val '' F n).Nonempty := fun n => (hFne n).image _
  have hXdec : ∀ n, Subtype.val '' F (n + 1) ⊆ Subtype.val '' F n := fun n =>
    Set.image_mono (hFdec n)
  obtain ⟨x, hx⟩ := h3X.1 hX _ hXcl hXne hXdec
  obtain ⟨y, hy0, hyx⟩ := Set.mem_iInter.1 hx 0
  refine ⟨y, Set.mem_iInter.2 fun n => ?_⟩
  obtain ⟨z, hz, hzx⟩ := Set.mem_iInter.1 hx n
  have hzy : z = y := Subtype.ext (hzx.trans hyx.symm)
  rwa [hzy] at hz

end Engelking
