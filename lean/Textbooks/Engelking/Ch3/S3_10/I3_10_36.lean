import Engelking.Glossary.Ch3
open Set Topology Filter
namespace Engelking

universe u v

/-- Helper: the product of a countably compact space and a sequentially compact space is countably
compact, in the form of cluster points of sequences. Given a sequence `z`, a subsequence of its
second coordinates converges; along it, the first coordinates have a cluster point, and the pair of
these is a cluster point of the subsequence of `z`. -/
private theorem isCountablyCompact_univ_prod_of_seqCompact {X : Type u} {Y : Type v}
    [TopologicalSpace X] [TopologicalSpace Y]
    (hX : CountablyCompactSpace X) (hY : SeqCompactSpace Y) :
    IsCountablyCompact (univ : Set (X × Y)) := by
  rw [isCountablyCompact_iff_seq_clusterPt]
  intro z _
  obtain ⟨a, φ, hφ, hyφ⟩ := SeqCompactSpace.tendsto_subseq (fun n => (z n).2)
  obtain ⟨b, -, hb⟩ := hX.isCountablyCompact_univ.seq_clusterPt (fun n => (z (φ n)).1)
    (Eventually.of_forall fun _ => mem_univ _)
  refine ⟨(b, a), mem_univ _, ?_⟩
  refine MapClusterPt.of_comp (φ := φ) hφ.tendsto_atTop ?_
  rw [mapClusterPt_iff_frequently]
  intro s hs
  rw [nhds_prod_eq, mem_prod_iff] at hs
  obtain ⟨u, hu, v, hv, huvs⟩ := hs
  have h1 : ∃ᶠ n in atTop, (z (φ n)).1 ∈ u := mapClusterPt_iff_frequently.1 hb u hu
  have h2 : ∀ᶠ n in atTop, (z (φ n)).2 ∈ v := hyφ hv
  exact (h1.and_eventually h2).mono fun n hn => huvs (show z (φ n) ∈ u ×ˢ v from hn)

/-- Engelking 3.10.36. The Cartesian product `X × Y` of a countably compact space `X` and a sequentially
compact space `Y` is countably compact. -/
theorem isCountablyCompactSpace_prod_of_countablyCompact_of_sequentiallyCompact
    {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y]
    (hX : IsCountablyCompactSpace X) (hY : IsSequentiallyCompactSpace Y) :
    IsCountablyCompactSpace (X × Y) := by
  obtain ⟨hX2, hXc⟩ := isCountablyCompactSpace_iff.1 hX
  obtain ⟨hY2, hYs⟩ := isSequentiallyCompactSpace_iff.1 hY
  refine isCountablyCompactSpace_iff.2 ⟨?_, ⟨isCountablyCompact_univ_prod_of_seqCompact hXc hYs⟩⟩
  have := hX2
  have := hY2
  infer_instance

end Engelking
