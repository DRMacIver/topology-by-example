import Engelking.Glossary.Ch3
open Set Topology
namespace Engelking

universe u v

/-- Engelking 3.3.15. The image of a locally compact space under an open mapping onto a
Hausdorff space is locally compact. -/
theorem isLocallyCompactSpace_of_isOpenMapping {X : Type u} {Y : Type v}
    [TopologicalSpace X] [TopologicalSpace Y] [T2Space Y]
    (f : X → Y) (hf : IsOpenMapping f) (hsurj : Function.Surjective f)
    (hX : IsLocallyCompactSpace X) :
    IsLocallyCompactSpace Y := by
  intro y
  obtain ⟨x, rfl⟩ := hsurj y
  -- A compact closure of a neighbourhood of `x` in `X`.
  obtain ⟨U, ⟨hUo, hxU⟩, hc⟩ := hX x
  have hKc : IsCompact (closure U) := isCompact_iff_compactSpace.2 (isCompactSpace_iff.1 hc).2
  -- Its image under `f` is compact, hence closed in the Hausdorff space `Y`.
  have himg : IsCompact (f '' closure U) := hKc.image hf.1
  have hcl : IsClosed (f '' closure U) := himg.isClosed
  -- So the closure of `f '' U` lies inside the compact set `f '' closure U`.
  have hsub : closure (f '' U) ⊆ f '' closure U :=
    closure_minimal (image_mono subset_closure) hcl
  have hcomp : IsCompact (closure (f '' U)) :=
    himg.of_isClosed_subset isClosed_closure hsub
  -- `f '' U` is open (f is open) and contains `f x`.
  exact ⟨f '' U, ⟨hf.2 U hUo, mem_image_of_mem f hxU⟩,
    isCompactSpace_iff.2 ⟨inferInstance, isCompact_iff_compactSpace.1 hcomp⟩⟩

end Engelking
