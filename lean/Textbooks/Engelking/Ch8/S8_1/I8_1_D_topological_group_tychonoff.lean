import Engelking.Glossary.Ch8
open Set Topology
namespace Engelking

universe u

/-- Engelking 8.1.D.topological-group-tychonoff. Every topological group (in the book's sense, which
includes the `T₁` axiom) is a Tychonoff space. -/
theorem isTychonoff_of_isTopologicalGroup (G : Type u) [Group G] [TopologicalSpace G]
    (hG : Engelking.IsTopologicalGroup G) : Engelking.IsTychonoff G := by
  have : _root_.IsTopologicalGroup G := hG.2
  rw [isTychonoff_iff]
  refine ⟨hG.1, ?_⟩
  -- The left uniformity of the group induces the original topology, and every uniform space
  -- is completely regular.
  have hnhds : ∀ x : G, @nhds G (IsTopologicalGroup.leftUniformSpace G).toTopologicalSpace x =
      nhds x := by
    intro x
    rw [(IsTopologicalGroup.leftUniformSpace G).nhds_eq_comap_uniformity]
  have htop : (IsTopologicalGroup.leftUniformSpace G).toTopologicalSpace =
      (inferInstance : TopologicalSpace G) :=
    TopologicalSpace.ext_nhds hnhds
  have hcr : @CompletelyRegularSpace G (IsTopologicalGroup.leftUniformSpace G).toTopologicalSpace :=
    @UniformSpace.toCompletelyRegularSpace G (IsTopologicalGroup.leftUniformSpace G)
  rw [htop] at hcr
  exact hcr

end Engelking
