import Engelking.Glossary.Ch3
import Engelking.Ch3.S3_10.I3_10_6
open Set Topology
namespace Engelking

universe u

/-- Engelking 3.10.20. A countably compact Tychonoff space is pseudocompact. -/
theorem isPseudocompactSpace_of_isTychonoff_and_isCountablyCompactSpace
    {X : Type u} [TopologicalSpace X] (hT : IsTychonoff X) (hc : IsCountablyCompactSpace X) :
    IsPseudocompactSpace X :=
  -- Pseudocompactness is Tychonoff plus boundedness of all real continuous functions,
  -- and 3.10.6 supplies the boundedness for countably compact spaces.
  ⟨hT, fun f hf => isBoundedFunction_of_continuous_of_isCountablyCompactSpace hc f hf⟩

end Engelking
