import Engelking.Glossary.Ch3
import Engelking.Ch2.S2_3.I2_3_23
import Engelking.Ch3.S3_2.I3_2_5
import Engelking.Ch3.S3_2.I3_2_6
open Set Topology
namespace Engelking

universe u v

/-- Engelking 3.5.D.embeddable. If `Y` is a compact space and `f : X → Y` is an embedding, then the
closure of the image `f(X)` in `Y` is compact, and the map `x ↦ f x`, viewed as a map into that closure,
is a dense embedding. Thus the pair (closure of `f(X)`, the induced embedding) is a compactification of `X`.
Here `Y` is an arbitrary compact space, in its own universe `v`. -/
theorem isCompactSpace_closure_range_and_embedding_dense {X : Type u} [TopologicalSpace X]
    {Y : Type v} [TopologicalSpace Y] (hY : IsCompactSpace Y) (f : X → Y) (hf : IsEmbedding f) :
    IsCompactSpace (closure (range f)) ∧
      IsEmbedding (fun x => (⟨f x, subset_closure (mem_range_self x)⟩ : closure (range f))) ∧
      DenseRange (fun x => (⟨f x, subset_closure (mem_range_self x)⟩ : closure (range f))) := by
  -- Y is compact and Hausdorff; its closed subset `closure (range f)` is compact and Hausdorff.
  obtain ⟨hT2, hC⟩ := isCompactSpace_iff.mp hY
  have := hT2
  have := hC
  have hcl : IsCompact (closure (range f)) := isClosed_closure.isCompact
  refine ⟨isCompactSpace_iff.mpr ⟨inferInstance, isCompact_iff_compactSpace.mp hcl⟩,
    hf.codRestrict (closure (range f)) (fun x => subset_closure (mem_range_self x)), ?_⟩
  -- Density: the image of the map in `closure (range f)` is dense because its image in `Y` is `range f`.
  intro y
  rw [closure_subtype]
  have h : Subtype.val '' range (fun x => (⟨f x, subset_closure (mem_range_self x)⟩ : closure (range f)))
      = range f := by
    ext z
    constructor
    · rintro ⟨a, ⟨x, rfl⟩, rfl⟩
      exact ⟨x, rfl⟩
    · rintro ⟨x, rfl⟩
      exact ⟨_, ⟨x, rfl⟩, rfl⟩
  rw [h]
  exact y.2

/-- Engelking 3.5.D.embeddable. Every space that embeds in a compact space has a compactification.
The compact space `Y` is arbitrary, in its own universe `v`. The conclusion is the existence of a
compactification in `X`'s universe, as in this file (see the S3_5 glossary). -/
theorem nonempty_compactification_of_embedding {X : Type u} [TopologicalSpace X]
    {Y : Type v} [TopologicalSpace Y] (hY : IsCompactSpace Y) (f : X → Y) (hf : IsEmbedding f) :
    Nonempty (Compactification X) := by
  -- The closure of `f(X)` lives in the universe `v` of `Y`, so it cannot be a compactification of `X`
  -- in universe `u` directly. Instead we use that `X` is Tychonoff: it embeds in the compact space `Y`,
  -- so it is T3.5 (its complete regularity is inherited from `Y`), and then its Stone-Čech compactification
  -- (in universe `u`) is a compactification of `X` in the required sense.
  obtain ⟨hT2, hC⟩ := isCompactSpace_iff.mp hY
  have := hT2
  have := hC
  have : T35Space Y := inferInstance
  have : T35Space X := hf.t35Space
  exact ⟨⟨StoneCech X, stoneCechUnit, isEmbedding_stoneCechUnit, denseRange_stoneCechUnit⟩⟩

end Engelking
