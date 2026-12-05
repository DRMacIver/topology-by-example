import Engelking.Glossary.Ch3
import Engelking.Ch3.S3_3.I3_3_18
open Set Topology
namespace Engelking

universe u

/-- Engelking 3.3.19. A Hausdorff space is a k-space if and only if a set is open as soon as its
intersection with every compact subspace is open in that subspace. This is the open-set form of
3.3.18. It uses the glossary's `IsKSpace` and the compact-subspace notion `IsCompactSpace` (§3.1). -/
theorem isKSpace_iff_isOpen_of_forall_compact_inter_isOpen {X : Type u} [TopologicalSpace X] [T2Space X] :
    IsKSpace X ↔
      ∀ A : Set X,
        (∀ Z : Set X, IsCompactSpace ↥Z → IsOpen (Subtype.val ⁻¹' A : Set ↥Z)) → IsOpen A := by
  -- Pass to complements: `A` is open iff `Aᶜ` is closed, and the traces of `Aᶜ` on
  -- compact subspaces are the complements of the traces of `A`. Then apply 3.3.18.
  rw [isKSpace_iff_isClosed_of_forall_compact_inter]
  constructor
  · intro h A hA
    have hc : IsClosed Aᶜ := by
      refine h Aᶜ (fun Z hZ => ?_)
      rw [Set.preimage_compl]
      exact (hA Z hZ).isClosed_compl
    simpa using hc.isOpen_compl
  · intro h A hA
    have ho : IsOpen Aᶜ := by
      refine h Aᶜ (fun Z hZ => ?_)
      rw [Set.preimage_compl]
      exact (hA Z hZ).isOpen_compl
    exact isOpen_compl_iff.mp ho

end Engelking
