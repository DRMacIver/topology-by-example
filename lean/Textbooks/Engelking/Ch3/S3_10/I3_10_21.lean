import Engelking.Glossary.Ch3
open Set Topology
namespace Engelking

universe u

/-- Auxiliary step. If `X` is `T₁`, normal and every continuous real function on `X` is bounded, then every
countable (`ℕ`-indexed) open cover of `X` has a finite subcover. The argument: otherwise pick points `p n`
avoiding the first `n + 1` members of the cover; the set of these points is closed and discrete, a
continuous function (Tietze) takes unbounded values on it, contradicting boundedness. -/
private theorem exists_finite_subcover_nat {X : Type u} [TopologicalSpace X] [T1Space X] [NormalSpace X]
    (hP : ∀ f : X → ℝ, Continuous f → IsBoundedFunction f)
    (U : ℕ → Set X) (hU : ∀ i, IsOpen (U i)) (hcov : univ ⊆ ⋃ i, U i) :
    ∃ t : Set ℕ, t.Finite ∧ univ ⊆ ⋃ i ∈ t, U i := by
  by_contra hcon
  -- no initial segment of the cover is a cover: pick `p n` outside the first `n + 1` members
  have hnot : ∀ n : ℕ, ∃ y : X, ∀ i ≤ n, y ∉ U i := by
    intro n
    by_contra h
    push Not at h
    refine hcon ⟨Iic n, Set.finite_Iic n, fun y _ => ?_⟩
    obtain ⟨i, hi, hyi⟩ := h y
    exact mem_iUnion₂.2 ⟨i, Set.mem_Iic.2 hi, hyi⟩
  choose p hp using hnot
  have hlt : ∀ i m, p m ∈ U i → m < i := fun i m hm => by
    by_contra h
    exact hp m i (not_lt.1 h) hm
  have hcov' : ∀ y : X, ∃ i, y ∈ U i := fun y => mem_iUnion.1 (hcov (mem_univ y))
  obtain ⟨k, hk⟩ : ∃ k : X → ℕ, ∀ y, y ∈ U (k y) :=
    ⟨fun y => sInf {i | y ∈ U i}, fun y => Nat.sInf_mem (show {i | y ∈ U i}.Nonempty from hcov' y)⟩
  have hkp : ∀ n, n + 1 ≤ k (p n) := fun n => by
    by_contra h
    push Not at h
    exact hp n (k (p n)) (by omega) (hk (p n))
  have hfin : ∀ i, (p '' Iio i).Finite := fun i => (Set.finite_Iio i).image p
  -- the range of `p` is closed
  have hclosed : IsClosed (range p) := by
    rw [← isOpen_compl_iff, isOpen_iff_forall_mem_open]
    intro y hy
    obtain ⟨i, hyi⟩ := hcov' y
    refine ⟨U i \ p '' Iio i, ?_, (hU i).sdiff (hfin i).isClosed, ⟨hyi, ?_⟩⟩
    · rintro z ⟨hz1, hz2⟩ ⟨m, rfl⟩
      exact hz2 ⟨m, Set.mem_Iio.2 (hlt i m hz1), rfl⟩
    · rintro ⟨m, _, hm⟩
      exact hy ⟨m, hm⟩
  -- the range of `p` is discrete
  have hdisc : DiscreteTopology (range p) := by
    rw [discreteTopology_subtype_iff']
    rintro _ ⟨n, rfl⟩
    refine ⟨U (k (p n)) \ (p '' Iio (k (p n)) \ {p n}), ?_, ?_⟩
    · exact (hU _).sdiff (((hfin _).subset sdiff_subset).isClosed)
    · ext z
      constructor
      · rintro ⟨⟨hzU, hzF⟩, ⟨m, rfl⟩⟩
        by_contra hne
        exact hzF ⟨⟨m, Set.mem_Iio.2 (hlt _ m hzU), rfl⟩, hne⟩
      · intro hz
        rw [mem_singleton_iff] at hz
        subst hz
        exact ⟨⟨hk (p n), fun h => h.2 (Set.mem_singleton _)⟩, ⟨n, rfl⟩⟩
  have := hdisc
  -- Tietze: extend the unbounded function `k ∘ p⁻¹` (continuous since the set is discrete)
  obtain ⟨g, hg⟩ := ContinuousMap.exists_restrict_eq hclosed
    (⟨fun z => ((k (z : X) : ℕ) : ℝ), continuous_of_discreteTopology⟩ : C(range p, ℝ))
  have hgp : ∀ n, g (p n) = (k (p n) : ℝ) := fun n => by
    have hmem : p n ∈ range p := ⟨n, rfl⟩
    have h1 := congrArg (fun F : C(range p, ℝ) => F ⟨p n, hmem⟩) hg
    simpa using h1
  obtain ⟨M, hM⟩ := (isBoundedFunction_iff.1 (hP g g.continuous)).1
  have h1 : g (p ⌈M⌉₊) ≤ M := hM ⟨p ⌈M⌉₊, rfl⟩
  rw [hgp] at h1
  have h2 : ⌈M⌉₊ + 1 ≤ k (p ⌈M⌉₊) := hkp _
  have h3 : ((⌈M⌉₊ + 1 : ℕ) : ℝ) ≤ (k (p ⌈M⌉₊) : ℝ) := by exact_mod_cast h2
  have h4 : M ≤ (⌈M⌉₊ : ℝ) := Nat.le_ceil M
  push_cast at h3
  linarith

/-- Engelking 3.10.21. Pseudocompactness combined with normality forces countable compactness. -/
theorem isCountablyCompactSpace_of_isPseudocompactSpace_of_isNormalSpace
    {X : Type u} [TopologicalSpace X]
    (hN : IsNormalSpace X) (hP : IsPseudocompactSpace X) :
    IsCountablyCompactSpace X := by
  obtain ⟨hT1, hNorm⟩ := isNormalSpace_iff.1 hN
  have := hT1
  have := hNorm
  have hT := isTychonoff_iff.1 hP.1
  have hT2 : T2Space X := by
    have := hT.1
    have := hT.2
    infer_instance
  refine isCountablyCompactSpace_iff.2 ⟨hT2, ⟨?_⟩⟩
  refine isCountablyCompact_iff_countable_open_cover'.2 fun U hU hcov => ?_
  exact exists_finite_subcover_nat hP.2 U hU hcov

end Engelking
