import Engelking.Glossary.Ch3
import Engelking.Ch3.S3_10.I3_10_7
import Engelking.Ch3.S3_10.I3_10_9
import Engelking.Ch3.S3_10.I3_10_13
open Set Topology Filter
namespace Engelking

universe u

/-- The disjoint sum of all compact subsets of `Y`, each taken as a subspace. -/
private abbrev CompactPiece (Y : Type u) [TopologicalSpace Y] :=
  Σ K : {K : Set Y // IsCompact K}, ↥K.1

/-- A disjoint sum of compact spaces is locally compact in Engelking's sense. -/
private theorem isLocallyCompactSpace_compactPiece (Y : Type u) [TopologicalSpace Y]
    (hT2 : T2Space Y) : IsLocallyCompactSpace (CompactPiece Y) := by
  rintro ⟨K, x⟩
  refine ⟨range (Sigma.mk K), ⟨isOpen_range_sigmaMk, mem_range_self x⟩, ?_⟩
  -- Each summand is clopen, so the closure of the summand is the summand itself.
  have hcl := (isClopen_range_sigmaMk (X := fun K : {K : Set Y // IsCompact K} => ↥K.1)
    (i := K)).isClosed.closure_eq
  rw [hcl]
  have : CompactSpace ↥K.1 := isCompact_iff_compactSpace.1 K.2
  have hcont : Continuous (fun x : ↥K.1 => (⟨K, x⟩ : CompactPiece Y)) :=
    continuous_sigmaMk (σ := fun K : {K : Set Y // IsCompact K} => ↥K.1) (i := K)
  have hc : IsCompact (range fun x : ↥K.1 => (⟨K, x⟩ : CompactPiece Y)) := isCompact_range hcont
  exact ⟨inferInstance, isCompact_iff_compactSpace.1 hc⟩

/-- A Hausdorff sequential space is a k-space: it is the image of the disjoint sum of its compact
subsets under a quotient map. -/
private theorem isKSpace_of_isSequentialSpace (Y : Type u) [TopologicalSpace Y] (hT2 : T2Space Y)
    (hYseq : IsSequentialSpace Y) : IsKSpace Y := by
  let f : CompactPiece Y → Y := fun p => p.2.1
  have hf : Continuous f := continuous_sigma fun K => continuous_subtype_val
  have hsurj : Function.Surjective f := fun y =>
    ⟨⟨⟨{y}, isCompact_singleton⟩, ⟨y, Set.mem_singleton y⟩⟩, rfl⟩
  have hquot : IsQuotientMap f := by
    refine isQuotientMap_iff_isClosed.2 ⟨hsurj, fun s => ⟨fun hs => hs.preimage hf, fun hs => ?_⟩⟩
    -- Show `s` is sequentially closed, then use Engelking's sequential property.
    refine (hYseq s).2 ?_
    intro t ht x hx
    have htend : Tendsto t atTop (𝓝 x) := mem_seqLim_iff.1 hx
    -- The range of `t` together with its limit is compact.
    let Kc : {K : Set Y // IsCompact K} := ⟨insert x (range t), htend.isCompact_insert_range⟩
    have hcl := hs.preimage (continuous_sigmaMk (σ := fun K : {K : Set Y // IsCompact K} => ↥K.1)
      (i := Kc) : Continuous (fun x : ↥Kc.1 => (⟨Kc, x⟩ : CompactPiece Y)))
    have hu : Tendsto (fun n => (⟨t n, mem_insert_of_mem x (mem_range_self n)⟩ : ↥Kc.1)) atTop
        (𝓝 ⟨x, mem_insert x _⟩) :=
      tendsto_subtype_rng.2 htend
    exact hcl.mem_of_tendsto hu (Eventually.of_forall fun n => ht n)
  exact ⟨hT2, CompactPiece Y, inferInstance, f, isLocallyCompactSpace_compactPiece Y hT2,
    isQuotientMapping_iff.2 ⟨hf, hquot⟩⟩

/-- Engelking 3.10.15. The product of a countably compact space and a countably compact sequential
space is countably compact. -/
theorem isCountablyCompactSpace_prod_of_isCountablyCompactSpace_of_isSequentialSpace
    {X : Type u} {Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    (hX : IsCountablyCompactSpace X) (hY : IsCountablyCompactSpace Y)
    (hYseq : IsSequentialSpace Y) :
    IsCountablyCompactSpace (X × Y) :=
  -- A sequential space is a k-space, so Engelking 3.10.13 applies.
  isCountablyCompactSpace_prod hX hY (isKSpace_of_isSequentialSpace Y hY.1 hYseq)

end Engelking
