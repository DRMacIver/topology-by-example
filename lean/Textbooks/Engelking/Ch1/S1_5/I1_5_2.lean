import Engelking.Glossary.Ch1
import Engelking.Ch1.S1_1.I1_1_D_BP1_BP3
open Set Topology
namespace Engelking

universe u

/-- Engelking 1.5.2. If a neighbourhood system on a set `X` satisfies (BP1)-(BP3) and also the
separation property (BP4), then the topology it generates makes `X` a Hausdorff space. -/
theorem t2Space_topologyOfNbhdSystem_of_nbhdSystemSeparated {X : Type u}
    (B : X → Set (Set X)) (hB : NbhdSystemAxioms B) (hsep : NbhdSystemSeparated B) :
    @T2Space X (topologyOfNbhdSystem B) := by
  let _inst : TopologicalSpace X := topologyOfNbhdSystem B
  -- Every member of a neighbourhood system is open in the generated topology: it is a union
  -- of a one-element subfamily of `⋃ x, B x`.
  have hopen : ∀ x : X, ∀ U ∈ B x, IsOpen U := by
    intro x U hU
    have hmem : U ∈ ⋃ y, B y := mem_iUnion.2 ⟨x, hU⟩
    exact (hB.isOpen_topologyOfNbhdSystem_iff).2 ⟨{U}, singleton_subset_iff.2 hmem, (sUnion_singleton U).symm⟩
  -- Given `x ≠ y`, (BP4) gives disjoint basic neighbourhoods, which are open and contain the points.
  refine ⟨fun x y hxy => ?_⟩
  obtain ⟨U, hU, V, hV, hUV⟩ := hsep x y hxy
  exact ⟨U, V, hopen x U hU, hopen y V hV, hB.mem x U hU, hB.mem y V hV,
    disjoint_iff_inter_eq_empty.2 hUV⟩

end Engelking
