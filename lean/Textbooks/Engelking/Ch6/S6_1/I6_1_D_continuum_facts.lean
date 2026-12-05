import Engelking.Glossary.Ch6
import Engelking.Ch3.S3_1.I3_1_10
import Engelking.Ch3.S3_2.I3_2_4
import Engelking.Ch6.S6_1.I6_1_3
import Engelking.Ch6.S6_1.I6_1_15
open Set Topology
namespace Engelking

universe u v

/-- Engelking 6.1.D.continuum-facts. The Cartesian product of any family of continua is a continuum:
each factor is Hausdorff, connected and compact, and so is the product (with the Tychonoff topology,
Mathlib's `Pi` topology). The Hausdorff property is stated separately, since `IsContinuum` is only
compact and connected. -/
theorem isContinuum_pi_of_forall_isContinuum {S : Type u} {X : S → Type u}
    [∀ s, TopologicalSpace (X s)] (hX : ∀ s, IsContinuum (X s)) :
    IsContinuum (∀ s, X s) := by
  -- Each factor is a continuum, so it is Hausdorff, compact and connected.
  have h : ∀ s, T2Space (X s) ∧ CompactSpace (X s) ∧ PreconnectedSpace (X s) :=
    fun s => isContinuum_iff.mp (hX s)
  have : ∀ s, CompactSpace (X s) := fun s => (h s).2.1
  have : ∀ s, PreconnectedSpace (X s) := fun s => (h s).2.2
  -- The product is Hausdorff (Tychonoff topology), compact (Tychonoff's theorem) and connected.
  exact isContinuum_iff.mpr ⟨t2Space_pi fun s => (h s).1, inferInstance, inferInstance⟩

/-- Engelking 6.1.D.continuum-facts. A continuous image of a continuum is a continuum, provided the
image is a Hausdorff space. The image `f(X)` is the subspace `Set.range f` of `Y`. (`IsContinuum` uses Engelking's
`IsCompactSpace`, which includes Hausdorff.) -/
theorem isContinuum_range_of_continuous {X : Type u} {Y : Type v} [TopologicalSpace X]
    [TopologicalSpace Y] {f : X → Y} (hf : Continuous f) (hX : IsContinuum X)
    (hT2 : T2Space ↥(Set.range f)) :
    IsContinuum ↥(Set.range f) := by
  -- The source is compact and connected, so its continuous image is compact and connected.
  have hC : CompactSpace X := (isContinuum_iff.mp hX).2.1
  have hP : PreconnectedSpace X := (isContinuum_iff.mp hX).2.2
  -- The image is Hausdorff by hypothesis, quasi-compact as the image of a compact space, and connected.
  refine isContinuum_iff.mpr ⟨hT2, ?_, ?_⟩
  · exact isCompact_iff_compactSpace.mp (isCompact_range hf)
  · exact isPreconnected_iff_preconnectedSpace.mp (isPreconnected_range hf)

end Engelking
