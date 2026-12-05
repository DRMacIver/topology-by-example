import Engelking.Glossary.Ch3
open Set Topology
namespace Engelking

universe u v

/-- A countably compact sum has countably compact summands: each summand is a closed (indeed clopen)
copy of `X s` inside the sum, and closed subspaces of countably compact spaces are countably compact. -/
private lemma countablyCompact_summand {S : Type v} {X : S → Type u}
    [∀ s, TopologicalSpace (X s)] (h : CountablyCompactSpace (Σ s, X s)) (s : S) :
    CountablyCompactSpace (X s) := by
  have := h
  refine isCountablyCompact_univ_iff.mp ?_
  refine (Topology.IsEmbedding.sigmaMk (i := s)).isCountablyCompact_iff.mpr ?_
  rw [Set.image_univ]
  exact (isClosed_range_sigmaMk (i := s)).isCountablyCompact

/-- A countably compact sum has only finitely many summands: otherwise choose infinitely many distinct
summands and one point in each; the resulting sequence has no cluster point, since a neighbourhood
of any point meets only one term of the sequence. -/
private lemma finite_index_of_countablyCompact_sum {S : Type v} {X : S → Type u}
    [∀ s, TopologicalSpace (X s)] (hne : ∀ s, Nonempty (X s))
    (h : CountablyCompactSpace (Σ s, X s)) : Finite S := by
  by_contra hS
  rw [not_finite_iff_infinite] at hS
  let e : ℕ ↪ S := Infinite.natEmbedding S
  let x : ℕ → Σ s, X s := fun n => ⟨e n, (hne (e n)).some⟩
  have hx : ∀ᶠ n in Filter.atTop, x n ∈ (univ : Set (Σ s, X s)) :=
    Filter.Eventually.of_forall fun _ => mem_univ _
  obtain ⟨a, -, ha⟩ :=
    (isCountablyCompact_univ_iff.mpr h).seq_clusterPt x hx
  have hnhds : Set.range (Sigma.mk a.1 : X a.1 → Σ s, X s) ∈ 𝓝 a :=
    (isOpen_range_sigmaMk (i := a.1)).mem_nhds ⟨a.2, rfl⟩
  have hfreq := mapClusterPt_iff_frequently.mp ha _ hnhds
  rw [Filter.frequently_atTop] at hfreq
  obtain ⟨n0, -, hn0⟩ := hfreq 0
  obtain ⟨n1, hn1, hn1'⟩ := hfreq (n0 + 1)
  obtain ⟨y0, hy0⟩ := hn0
  obtain ⟨y1, hy1⟩ := hn1'
  have h0 : a.1 = e n0 := congrArg Sigma.fst hy0
  have h1 : a.1 = e n1 := congrArg Sigma.fst hy1
  have hinj : n0 = n1 := e.injective (h0.symm.trans h1)
  omega

/-- Engelking 3.10.8. Let `X_s` be non-empty spaces indexed by `s ∈ S`. The topological sum
`⊕_{s∈S} X_s` (Mathlib's `Sigma` type, with the sum topology, glossary 2.2) is countably compact
if and only if every summand is countably compact and the index set `S` is finite. -/
theorem isCountablyCompactSpace_sigma_iff {S : Type v} {X : S → Type u}
    [∀ s, TopologicalSpace (X s)] (hne : ∀ s, Nonempty (X s)) :
    IsCountablyCompactSpace (Σ s, X s) ↔ (∀ s, IsCountablyCompactSpace (X s)) ∧ Finite S := by
  simp only [isCountablyCompactSpace_iff]
  constructor
  · rintro ⟨hT2, hcc⟩
    have := hT2
    exact ⟨fun s => ⟨(Topology.IsEmbedding.sigmaMk (i := s)).t2Space,
      countablyCompact_summand hcc s⟩, finite_index_of_countablyCompact_sum hne hcc⟩
  · rintro ⟨hs, hfin⟩
    have : ∀ s, T2Space (X s) := fun s => (hs s).1
    have : Finite S := hfin
    have hcov : IsCountablyCompact (⋃ s, Set.range (Sigma.mk s : X s → Σ s, X s)) :=
      isCountablyCompact_iUnion fun s => by
        rw [← Set.image_univ]
        exact (hs s).2.isCountablyCompact_univ.image continuous_sigmaMk
    have hu : (univ : Set (Σ s, X s)) = ⋃ s, Set.range (Sigma.mk s : X s → Σ s, X s) := by
      ext ⟨s, y⟩
      simp
    refine ⟨inferInstance, isCountablyCompact_univ_iff.mp ?_⟩
    rw [hu]
    exact hcov

end Engelking
