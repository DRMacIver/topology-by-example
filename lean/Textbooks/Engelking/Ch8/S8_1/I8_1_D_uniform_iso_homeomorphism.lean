import Engelking.Glossary.Ch8
open Set Topology
namespace Engelking

universe u

/-- Engelking 8.1.D.uniform-iso-homeomorphism. If `f` is a uniform isomorphism between the uniformities
`U` and `V`, and `T` and `S` are the topologies induced by `U` and `V`, then `f` is a homeomorphism
from `(X, T)` onto `(Y, S)`. -/
theorem isHomeomorphism_of_isUniformIsomorphism {X Y : Type u}
    {U : Set (Set (X × X))} {V : Set (Set (Y × Y))}
    {T : TopologicalSpace X} {S : TopologicalSpace Y}
    (hT : Engelking.InducedBy U T) (hS : Engelking.InducedBy V S)
    {f : X → Y} (hf : Engelking.IsUniformIsomorphism U V f) :
    @IsHomeomorphism X Y T S f := by
  -- A uniform isomorphism has uniformly continuous `f` and inverse `g`; uniform continuity
  -- gives continuity for the induced topologies, and `g` witnesses the homeomorphism.
  obtain ⟨g, hgl, hgr, hfu, hgu⟩ := hf
  exact ⟨hfu.continuous hT hS, ⟨hgl.injective, hgr.surjective⟩, g, hgl, hgu.continuous hS hT⟩

end Engelking
