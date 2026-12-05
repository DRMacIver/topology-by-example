import Engelking.Glossary.Ch3
import Engelking.Ch3.S3_3.I3_3_18
open Set Filter Topology
namespace Engelking

universe u

/-- Engelking 3.3.20. Every Hausdorff sequential space is a k-space. The glossary's `IsKSpace`
already contains the Hausdorff condition, which is also assumed here as `[T2Space X]`. -/
theorem isKSpace_of_isSequentialSpace {X : Type u} [TopologicalSpace X] [T2Space X]
    (h : IsSequentialSpace X) : IsKSpace X := by
  -- By 3.3.18 it suffices to show that a set meeting every compact subspace in a closed set is
  -- closed. Sequentiality reduces this to showing that limits of sequences in `A` lie in `A`.
  refine (Engelking.isKSpace_iff_isClosed_of_forall_compact_inter).2 fun A hA => ?_
  refine (h A).2 fun s hs x hx => ?_
  by_contra hxA
  have hT : Tendsto s atTop (𝓝 x) := mem_seqLim_iff.1 hx
  -- The set `Z = {x} ∪ {s n}` is compact, and `s` converges to `x` inside it.
  have hK : IsCompact (insert x (range s)) := hT.isCompact_insert_range
  have hZ : IsCompactSpace ↥(insert x (range s)) := isCompactSpace_iff.2 ⟨inferInstance, isCompact_iff_compactSpace.1 hK⟩
  have hcl := hA (insert x (range s)) hZ
  have hmem : ∀ n, s n ∈ insert x (range s) := fun n => mem_insert_of_mem _ (mem_range_self n)
  have hxZ : x ∈ insert x (range s) := mem_insert _ _
  have hT' : Tendsto (fun n => (⟨s n, hmem n⟩ : ↥(insert x (range s)))) atTop
      (𝓝 (⟨x, hxZ⟩ : ↥(insert x (range s)))) :=
    tendsto_subtype_rng.2 hT
  have hev : ∀ᶠ n in atTop, (⟨s n, hmem n⟩ : ↥(insert x (range s))) ∈
      Subtype.val ⁻¹' A := Filter.Eventually.of_forall fun n => hs n
  have hxcl := mem_closure_of_tendsto hT' hev
  rw [hcl.closure_eq] at hxcl
  exact hxA hxcl

/-- Engelking 3.3.20 (the "in particular" clause). Every Hausdorff first-countable space is a
k-space, using the glossary's `FirstCountable` (§1.1) and `IsKSpace` (§3.3). -/
theorem isKSpace_of_firstCountable {X : Type u} [TopologicalSpace X] [T2Space X]
    (h : FirstCountable X) : IsKSpace X := by
  -- First countable spaces are Fréchet-Urysohn, hence sequential.
  have : FirstCountableTopology X := Engelking.firstCountable_iff.1 h
  exact isKSpace_of_isSequentialSpace (Engelking.isSequentialSpace_iff.2 inferInstance)

end Engelking
