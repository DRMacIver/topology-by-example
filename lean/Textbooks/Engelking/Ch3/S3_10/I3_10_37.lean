import Engelking.Glossary.Ch3
import Engelking.Ch3.S3_10.I3_10_27

open Set Topology

namespace Engelking

universe u

/-- A continuous real function on `X × Y` is bounded above, when `X` is pseudocompact and `Y` is
sequentially compact. Suppose not: pick points with large values, extract a convergent subsequence
of their `Y`-coordinates, and restrict to `X × K` for the compact set `K` formed by the limit and
the subsequence; by 3.10.27 the restriction is bounded, a contradiction. -/
private theorem bddAbove_range_of_isPseudocompact_prod {X Y : Type u} [TopologicalSpace X]
    [TopologicalSpace Y] (hX : IsPseudocompactSpace X) (hY : IsSequentiallyCompactSpace Y)
    {f : X × Y → ℝ} (hf : Continuous f) : BddAbove (range f) := by
  by_contra hns
  have hun : ∀ n : ℕ, ∃ p : X × Y, (n : ℝ) < f p := by
    intro n
    obtain ⟨y, ⟨p, rfl⟩, hy⟩ := not_bddAbove_iff.1 hns (n : ℝ)
    exact ⟨p, hy⟩
  choose z hz using hun
  have hseq : SeqCompactSpace Y := hY.2
  have : T2Space Y := hY.1
  obtain ⟨a, φ, hφ, hconv⟩ := SeqCompactSpace.tendsto_subseq (fun n => (z n).2)
  set K : Set Y := insert a (range ((fun n => (z n).2) ∘ φ)) with hKdef
  have hK : IsCompact K := hconv.isCompact_insert_range
  have hKc : IsCompactSpace K := isCompactSpace_iff.2 ⟨inferInstance, isCompact_iff_compactSpace.1 hK⟩
  have hPX := isPseudocompactSpace_prod_of_isPseudocompactSpace_of_isCompactSpace hX hKc
  have hg : Continuous fun p : X × K => f (p.1, p.2.val) :=
    hf.comp (continuous_fst.prodMk (continuous_subtype_val.comp continuous_snd))
  obtain ⟨C, hC⟩ := (isBoundedFunction_iff.1 (hPX.2 _ hg)).1
  obtain ⟨m, hm⟩ := exists_nat_gt C
  have hmono : m ≤ φ m := hφ.id_le m
  have hmem : (z (φ m)).2 ∈ K := Set.mem_insert_of_mem _ ⟨m, rfl⟩
  have key : f ((z (φ m)).1, (z (φ m)).2) ≤ C := hC ⟨((z (φ m)).1, ⟨(z (φ m)).2, hmem⟩), rfl⟩
  have hval : ((φ m : ℕ) : ℝ) < f (z (φ m)) := hz (φ m)
  have hcast : (m : ℝ) ≤ ((φ m : ℕ) : ℝ) := by exact_mod_cast hmono
  linarith

/-- Engelking 3.10.37. The product of a pseudocompact space with a sequentially compact Tychonoff
space is pseudocompact. -/
theorem isPseudocompactSpace_prod_of_isPseudocompactSpace_of_isSequentiallyCompactSpace
    {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    (hX : IsPseudocompactSpace X) (hY : IsSequentiallyCompactSpace Y) (hYT : IsTychonoff Y) :
    IsPseudocompactSpace (X × Y) := by
  refine ⟨?_, ?_⟩
  · have := isTychonoff_iff_t35Space.1 hX.1
    have := isTychonoff_iff_t35Space.1 hYT
    exact isTychonoff_iff_t35Space.2 inferInstance
  · intro f hf
    have hup := bddAbove_range_of_isPseudocompact_prod hX hY hf
    obtain ⟨C, hC⟩ := bddAbove_range_of_isPseudocompact_prod hX hY hf.neg
    refine isBoundedFunction_iff.2 ⟨hup, -C, ?_⟩
    rintro _ ⟨p, rfl⟩
    have : -f p ≤ C := hC ⟨p, rfl⟩
    linarith

end Engelking
