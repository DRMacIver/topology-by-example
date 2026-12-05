import Engelking.Glossary.Ch2
import Engelking.Ch2.S2_1.I2_1_2
open Set Topology
namespace Engelking

universe u v w

/-- Engelking 2.1.D.homeomorphic-embedding-closure.
The composition of two homeomorphic embeddings is a homeomorphic embedding. -/
theorem isEmbedding_comp_of_isEmbedding
    {X : Type u} {Y : Type v} {Z : Type w}
    [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace Z]
    {f : X → Y} {g : Y → Z} (hf : IsEmbedding f) (hg : IsEmbedding g) :
    IsEmbedding (g ∘ f) := by
  exact hg.comp hf

/-- Engelking 2.1.D.homeomorphic-embedding-closure.
Restricting a homeomorphic embedding to any subspace of its domain, keeping the codomain,
gives a homeomorphic embedding. -/
theorem isEmbedding_domRestrict_of_isEmbedding
    {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y]
    {f : X → Y} (hf : IsEmbedding f) (M : Set X) :
    IsEmbedding (M.domRestrict f) := by
  exact hf.comp IsEmbedding.subtypeVal

/-- Engelking 2.1.D.homeomorphic-embedding-closure.
Restricting a homeomorphic embedding to any subspace of its domain, with codomain the image
of that subspace, gives a homeomorphic embedding. -/
theorem isEmbedding_restrict_image_of_isEmbedding
    {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y]
    {f : X → Y} (hf : IsEmbedding f) (M : Set X) :
    IsEmbedding (Set.MapsTo.restrict f M (f '' M) (Set.mapsTo_image f M)) := by
  exact (isEmbedding_domRestrict_of_isEmbedding hf M).codRestrict (f '' M)
    (fun x => Set.mem_image_of_mem f x.2)

/-- Engelking 2.1.D.homeomorphic-embedding-closure.
A homeomorphic embedding is a closed mapping if and only if its image is a closed set. -/
theorem isClosedMapping_iff_isClosed_range_of_isEmbedding
    {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y]
    {f : X → Y} (hf : IsEmbedding f) :
    IsClosedMapping f ↔ IsClosed (Set.range f) := by
  constructor
  · intro h
    have hu := h.2 univ isClosed_univ
    rwa [Set.image_univ] at hu
  · intro hr
    unfold IsClosedMapping
    refine ⟨hf.continuous, fun A hA => ?_⟩
    obtain ⟨c, hc, heq⟩ := hf.isInducing.image_eq_isClosed_inter_range hA
    rw [heq]
    exact hc.inter hr

/-- Engelking 2.1.D.homeomorphic-embedding-closure.
A homeomorphic embedding is an open mapping if and only if its image is an open set. -/
theorem isOpenMapping_iff_isOpen_range_of_isEmbedding
    {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y]
    {f : X → Y} (hf : IsEmbedding f) :
    IsOpenMapping f ↔ IsOpen (Set.range f) := by
  constructor
  · intro h
    have hu := h.2 univ isOpen_univ
    rwa [Set.image_univ] at hu
  · intro hr
    unfold IsOpenMapping
    exact ⟨hf.continuous, hf.isInducing.isOpenMap hr⟩

end Engelking
