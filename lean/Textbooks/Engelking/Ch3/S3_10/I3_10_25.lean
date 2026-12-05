import Engelking.Glossary.Ch3
open Set Topology
open scoped Classical
namespace Engelking

universe u

/-- Gluing a continuous map on one summand with a constant on the others gives a continuous map on the sum. -/
private lemma continuous_glue {S : Type u} {X : S → Type u} [∀ s, TopologicalSpace (X s)]
    {Y : Type*} [TopologicalSpace Y] (s : S) (f : X s → Y) (hf : Continuous f) (c : Y) :
    Continuous (fun p : Σ t, X t => if hp : p.1 = s then f (cast (congrArg X hp) p.2) else c) := by
  rw [continuous_sigma_iff]
  intro t
  by_cases hts : t = s
  · subst hts
    simpa using hf
  · simpa [hts] using continuous_const

/-- A sum of Tychonoff spaces is Tychonoff. -/
private lemma isTychonoff_sigma_of {S : Type u} {X : S → Type u} [∀ s, TopologicalSpace (X s)]
    (h : ∀ s, IsTychonoff (X s)) : IsTychonoff (Σ s, X s) := by
  have h1 : ∀ s, T1Space (X s) := fun s => (isTychonoff_iff.1 (h s)).1
  have h2 : ∀ s, CompletelyRegularSpace (X s) := fun s => (isTychonoff_iff.1 (h s)).2
  have := h1
  have := h2
  rw [isTychonoff_iff]
  refine ⟨?_, ⟨?_⟩⟩
  · refine ⟨fun p => ?_⟩
    obtain ⟨s, a⟩ := p
    rw [isClosed_sigma_iff]
    intro t
    by_cases hts : t = s
    · subst hts
      have : Sigma.mk t ⁻¹' {(⟨t, a⟩ : Σ t, X t)} = {a} := by
        ext y
        simp
      rw [this]
      exact isClosed_singleton
    · have : Sigma.mk t ⁻¹' {(⟨s, a⟩ : Σ t, X t)} = ∅ := by
        ext y
        simp [hts]
      rw [this]
      exact isClosed_empty
  · intro p K hK hpK
    obtain ⟨s, a⟩ := p
    have hKs : IsClosed (Sigma.mk s ⁻¹' K) := hK.preimage continuous_sigmaMk
    obtain ⟨g, hg, hga, hgK⟩ := CompletelyRegularSpace.completely_regular a _ hKs hpK
    refine ⟨fun p => if hp : p.1 = s then g (cast (congrArg X hp) p.2) else 1,
      continuous_glue s g hg 1, ?_, ?_⟩
    · simpa using hga
    · intro p hp
      obtain ⟨t, y⟩ := p
      by_cases hts : t = s
      · subst hts
        simpa using hgK hp
      · simp [hts]

/-- Engelking 3.10.25. Let `X s` be nonempty spaces indexed by `s ∈ S`. Their topological sum `⊕_{s∈S} X_s`
is pseudocompact if and only if every summand `X s` is pseudocompact and the index set `S` is finite. -/
theorem isPseudocompactSpace_sigma_iff {S : Type u} {X : S → Type u} [∀ s, TopologicalSpace (X s)]
    (hne : ∀ s, Nonempty (X s)) :
    IsPseudocompactSpace (Σ s, X s) ↔ (∀ s, IsPseudocompactSpace (X s)) ∧ Finite S := by
  unfold IsPseudocompactSpace
  constructor
  · rintro ⟨hT, hb⟩
    have hTs : ∀ s, IsTychonoff (X s) := by
      intro s
      have : T1Space (Σ s, X s) := (isTychonoff_iff.1 hT).1
      have : CompletelyRegularSpace (Σ s, X s) := (isTychonoff_iff.1 hT).2
      rw [isTychonoff_iff]
      have he : Topology.IsEmbedding (Sigma.mk s : X s → Σ t, X t) := Topology.IsEmbedding.sigmaMk
      exact ⟨he.t1Space, Topology.IsInducing.completelyRegularSpace he.isInducing⟩
    refine ⟨fun s => ⟨hTs s, fun f hf => ?_⟩, ?_⟩
    · let g : (Σ t, X t) → ℝ := fun p => if hp : p.1 = s then f (cast (congrArg X hp) p.2) else 0
      have hg : Continuous g := continuous_glue s f hf 0
      obtain ⟨hA, hB⟩ := isBoundedFunction_iff.1 (hb g hg)
      have hsub : range f ⊆ range g := by
        rintro _ ⟨x, rfl⟩
        exact ⟨⟨s, x⟩, by simp [g]⟩
      exact isBoundedFunction_iff.2 ⟨hA.mono hsub, hB.mono hsub⟩
    · by_contra hfin
      have hinf : Infinite S := not_finite_iff_infinite.1 hfin
      let e : ℕ ↪ S := Infinite.natEmbedding S
      let φ : S → ℝ := fun s => ((Function.invFun e s : ℕ) : ℝ)
      let F : (Σ t, X t) → ℝ := fun p => φ p.1
      have hF : Continuous F := by
        rw [continuous_sigma_iff]
        intro t
        exact (continuous_const : Continuous fun _ : X t => φ t)
      obtain ⟨M, hM⟩ := (isBoundedFunction_iff.1 (hb F hF)).1
      let q : Σ t, X t := ⟨e (⌈M⌉₊ + 1), (hne (e (⌈M⌉₊ + 1))).some⟩
      have hq : F q ≤ M := hM ⟨q, rfl⟩
      have hFq : F q = ((⌈M⌉₊ + 1 : ℕ) : ℝ) := by
        show ((Function.invFun e (e (⌈M⌉₊ + 1)) : ℕ) : ℝ) = _
        rw [Function.leftInverse_invFun e.injective (⌈M⌉₊ + 1)]
      have hle := Nat.le_ceil M
      push_cast at hFq
      linarith
  · rintro ⟨hpc, hfin⟩
    have hT : IsTychonoff (Σ s, X s) := isTychonoff_sigma_of fun s => (hpc s).1
    refine ⟨hT, fun f hf => ?_⟩
    have hrange : range f = ⋃ t, range (fun y => f ⟨t, y⟩) := by
      ext z
      simp
    unfold IsBoundedFunction
    rw [isBoundedReal_iff, hrange]
    exact Bornology.isBounded_iUnion.2 fun t =>
      isBoundedReal_iff.1 ((hpc t).2 _ (hf.comp continuous_sigmaMk))

end Engelking
