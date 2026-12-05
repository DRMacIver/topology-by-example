import Engelking.Glossary.Ch3
import Engelking.Ch2.S2_3.I2_3_20
import Engelking.Ch3.S3_2.I3_2_6
import Engelking.Ch3.S3_7.I3_7_11
open Set Topology
namespace Engelking

universe u

/-- Engelking 3.7.26. Let `P` be a topological property that is hereditary with respect to closed
subspaces and preserved when a space is multiplied by a compact space. If a Tychonoff space `X`
admits a perfect mapping into a space `Y` with `P`, then `X` has `P`. -/
theorem hasProperty_of_isPerfectMapping_to_hasProperty {P : SpaceProperty.{u}}
    (hP : IsTopologicalProperty P)
    (hHered : IsHereditaryWrtClosed P)
    (hMult : ∀ (Z : Type u) [TopologicalSpace Z], IsCompactSpace Z →
      ∀ (X : Type u) [TopologicalSpace X], P X → P (X × Z))
    {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    (hX : IsTychonoff X) (f : X → Y) (hf : IsPerfectMapping f) (hY : P Y) :
    P X := by
  -- Embed `X` into a compact space `K` (Theorem 3.2.6), and form the diagonal `x ↦ (f x, g x)`
  -- into `Y × K`. This is a closed embedding, so `X` is homeomorphic to a closed subspace of
  -- `Y × K`, which has `P` by the hypotheses.
  obtain ⟨K, hKt, hK, hE⟩ := isTychonoff_iff_exists_compact_embedding.1 hX
  obtain ⟨g, hg⟩ := hE
  obtain ⟨hT2, hKc⟩ := hK
  have : T2Space K := hT2
  have hPf : IsProperMap f := isAlmostPerfectMapping_iff_isProperMap.1 hf.isAlmostPerfectMapping
  have hfc : Continuous f := hf.continuous
  -- The graph map `x ↦ (x, g x)` is a closed embedding, since `K` is Hausdorff.
  have hG : IsClosedEmbedding (fun x : X => (x, g x)) := by
    refine ⟨isEmbedding_graph hg.continuous, ?_⟩
    convert hg.continuous.isClosed_graph using 1
    ext ⟨a, b⟩
    simp [Function.graph, eq_comm]
  -- `(f, id)` is proper, hence closed, and the diagonal factors through it.
  have hFp : IsProperMap (Prod.map f (id : K → K)) := hPf.prodMap isProperMap_id
  have hh : IsClosedMap (fun x : X => (f x, g x)) :=
    hFp.isClosedMap.comp hG.isClosedMap
  have hhc : Continuous (fun x : X => (f x, g x)) := hfc.prodMk hg.continuous
  have hhi : Function.Injective (fun x : X => (f x, g x)) := fun x y hxy =>
    hg.injective (Prod.mk.inj hxy).2
  have hCE : IsClosedEmbedding (fun x : X => (f x, g x)) :=
    IsClosedEmbedding.of_continuous_injective_isClosedMap hhc hhi hh
  -- `Y × K` has `P`, so its closed subspace `range h` has `P`, and `X` is homeomorphic to it.
  have hYK : P (Y × K) := hMult K ⟨hT2, hKc⟩ Y hY
  have hRange : P (Set.range (fun x : X => (f x, g x))) :=
    hHered (Y × K) hYK _ hCE.isClosed_range
  let e : X ≃ₜ Set.range (fun x : X => (f x, g x)) := hCE.isEmbedding.toHomeomorph
  exact hP _ X e.symm (isHomeomorphism_iff.2 e.symm.isHomeomorph) e.symm.continuous
    e.symm.surjective hRange

end Engelking
