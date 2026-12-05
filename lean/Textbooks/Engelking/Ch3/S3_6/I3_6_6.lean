import Engelking.Glossary.Ch3
import Engelking.Ch3.S3_6.I3_6_1
open Set Topology
namespace Engelking

universe u

/-- Engelking 3.6.6. Let `Y` be a Tychonoff space and `αY` any compactification of `Y`. For every Tychonoff space `X`
and every continuous map `f : X → Y`, there is a continuous map `βX → αY` extending `f`, that is, a map which is
compatible with the embeddings of `X` into `βX` and of `Y` into `αY`. -/
theorem exists_isExtendableOver_betaCompactification
    {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    (hX : IsTychonoff X) (hY : IsTychonoff Y) (K : Compactification Y)
    (f : X → Y) (hf : Continuous f) :
    IsExtendableOver (betaCompactification X hX) K f := by
  -- The hypothesis `hY` is not needed: the argument only uses that `αY` is compact.
  have _ := hY
  -- Compose `f` with the embedding of `Y` into `αY`. This composite is a continuous map of `X`
  -- into a compact space, so it extends over `βX` by 3.6.1.
  have hg : Continuous (K.c ∘ f) := K.isEmbedding.continuous.comp hf
  obtain ⟨F, hF, hFc⟩ :=
    exists_continuous_extension_betaCompactification hX K.isCompactSpace_Y (K.c ∘ f) hg
  exact ⟨F, hF, fun x => hFc x⟩

end Engelking
