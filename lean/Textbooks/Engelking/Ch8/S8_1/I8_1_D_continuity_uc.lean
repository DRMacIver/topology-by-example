import Engelking.Glossary.Ch8
open Set Topology
namespace Engelking

universe u

/-- Engelking 8.1.D.continuity-uc. A uniformly continuous map between uniform spaces `(X, 𝒰)` and
`(Y, 𝒱)` is continuous when `X` and `Y` carry the topologies induced by `𝒰` and `𝒱`. -/
theorem isUniformlyContinuous_continuous_topOfUniformity {X Y : Type u}
    (U : Set (Set (X × X))) (V : Set (Set (Y × Y))) (hU : IsUniformity U) (hV : IsUniformity V)
    {f : X → Y} (hf : IsUniformlyContinuous U V f) :
    @Continuous X Y (topOfUniformity U hU) (topOfUniformity V hV) f :=
  hf.continuous (inducedBy_topOfUniformity hU) (inducedBy_topOfUniformity hV)

end Engelking
