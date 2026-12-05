import Engelking.Glossary.Ch3
import Engelking.Ch2.S2_3.I2_3_23
import Engelking.Ch3.S3_2.I3_2_5
import Engelking.Ch3.S3_2.I3_2_6
open Set Topology
namespace Engelking

universe u

/-- If `g : X → Y` is any map, the corestriction of `g` to the closure of its range is dense in that closure. -/
private theorem denseRange_codRestrict_closure {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    (g : X → Y) :
    DenseRange (Set.codRestrict g (closure (Set.range g))
      (fun x => subset_closure (Set.mem_range_self x))) := by
  rw [denseRange_iff_closure_range, Set.eq_univ_iff_forall]
  intro y
  have himg : Subtype.val '' Set.range (Set.codRestrict g (closure (Set.range g))
      (fun x => subset_closure (Set.mem_range_self x))) = Set.range g := by
    rw [← Set.range_comp]
    rfl
  rw [closure_subtype, himg]
  exact y.2

/-- Engelking 3.5.1. A topological space admits a compactification (a compact Hausdorff space in which it is
densely and homeomorphically embedded, in the glossary's sense `Compactification`) if and only if it is a
Tychonoff space. -/
theorem nonempty_compactification_iff_isTychonoff (X : Type u) [TopologicalSpace X] :
    Nonempty (Compactification X) ↔ IsTychonoff X := by
  constructor
  · -- A compactification embeds X in a compact space, so X is Tychonoff by 3.2.6.
    rintro ⟨K⟩
    exact isTychonoff_iff_exists_compact_embedding.mpr
      ⟨K.Y, inferInstance, K.isCompactSpace_Y, K.c, K.isEmbedding⟩
  · intro h
    -- Embed X in a compact Hausdorff K (3.2.6), then take the closure of the image.
    obtain ⟨K, instK, hK, g, hg⟩ := isTychonoff_iff_exists_compact_embedding.mp h
    obtain ⟨hT2, hC⟩ := isCompactSpace_iff.mp hK
    have : T2Space K := hT2
    have : CompactSpace K := hC
    -- The closure of the image is closed in a compact space, hence compact; it is Hausdorff as a subspace.
    have : CompactSpace (closure (Set.range g)) :=
      isCompact_iff_compactSpace.mp isClosed_closure.isCompact
    exact ⟨{
      Y := closure (Set.range g)
      c := Set.codRestrict g (closure (Set.range g)) (fun x => subset_closure (Set.mem_range_self x))
      isEmbedding := hg.codRestrict _ _
      dense := denseRange_codRestrict_closure g }⟩

end Engelking
