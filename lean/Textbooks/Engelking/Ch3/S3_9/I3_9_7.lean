import Engelking.Glossary.Ch3
import Engelking.Ch2.S2_2.I2_2_2
import Engelking.Ch3.S3_3.I3_3_12
import Engelking.Ch3.S3_9.I3_9_6
open Set Topology
namespace Engelking

universe u

section Helpers

/-- The remainder of a compactification is the set of points of `K.Y` outside the image of `K.c`. -/
private lemma mem_remainder_iff' {Z : Type u} [TopologicalSpace Z] (K : Compactification Z) (y : K.Y) :
    y ∈ K.remainder ↔ y ∉ Set.range K.c :=
  Iff.rfl

/-- Čech-completeness is invariant under homeomorphisms: a compactification of the target pulls back
along the homeomorphism to a compactification of the source with the same remainder. -/
private lemma isCechComplete_of_homeomorph {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    (h : X ≃ₜ Y) (hX : IsCechComplete X) : IsCechComplete Y := by
  refine ⟨?_, fun K => ?_⟩
  · rw [isTychonoff_iff]
    obtain ⟨h1, h2⟩ := (isTychonoff_iff.1 hX.isTychonoff)
    have := h1
    have := h2
    exact ⟨h.symm.isEmbedding.t1Space, h.symm.isEmbedding.isInducing.completelyRegularSpace⟩
  · have hrange : Set.range (K.c ∘ h) = Set.range K.c := by
      rw [Set.range_comp, h.surjective.range_eq, Set.image_univ]
    have hdense : DenseRange (K.c ∘ h) := by
      unfold DenseRange
      rw [hrange]
      exact K.dense
    let K' : Compactification X :=
      { Y := K.Y, c := K.c ∘ h, isEmbedding := K.isEmbedding.comp h.isEmbedding, dense := hdense }
    have hrem : K'.remainder = K.remainder := by
      show (Set.range (K.c ∘ h))ᶜ = (Set.range K.c)ᶜ
      rw [hrange]
    have key : IsFsigma K'.remainder := hX.2 K'
    rw [hrem] at key
    exact key

/-- A space whose points all have compact neighbourhoods and which is Tychonoff is Čech-complete: for
every compactification `K` the image of the space is open (a locally compact dense subspace of a Hausdorff
space is open), so the remainder is closed and hence an `F_σ`-set. -/
private lemma isOpen_range_of_compact_nbhds {Z : Type u} [TopologicalSpace Z] (K : Compactification Z)
    (hloc : ∀ z : Z, ∃ N : Set Z, IsCompact N ∧ N ∈ 𝓝 z) : IsOpen (Set.range K.c) := by
  rw [isOpen_iff_forall_mem_open]
  rintro _ ⟨z, rfl⟩
  obtain ⟨N, hNc, hN⟩ := hloc z
  obtain ⟨V, hVN, hVo, hzV⟩ := mem_nhds_iff.1 hN
  obtain ⟨O, hO, hVpre⟩ := K.isEmbedding.isInducing.isOpen_iff.1 hVo
  have hC : IsClosed (K.c '' N) := (hNc.image K.isEmbedding.continuous).isClosed
  refine ⟨O, ?_, hO, ?_⟩
  · intro y hy
    have hy' : y ∈ closure (Set.range K.c) := by
      rw [K.dense.closure_range]
      exact mem_univ y
    have h1 : y ∈ closure (O ∩ Set.range K.c) := hO.inter_closure ⟨hy, hy'⟩
    have h2 : O ∩ Set.range K.c ⊆ K.c '' N := by
      rintro w ⟨hwO, a, rfl⟩
      have ha : a ∈ V := by
        rw [← hVpre]
        exact hwO
      exact ⟨a, hVN ha, rfl⟩
    have h3 : closure (O ∩ Set.range K.c) ⊆ K.c '' N := closure_minimal h2 hC
    obtain ⟨a, _, rfl⟩ := h3 h1
    exact ⟨a, rfl⟩
  · rw [← hVpre] at hzV
    exact hzV

/-- A Tychonoff space in which every point has a compact neighbourhoods is Čech-complete. -/
private lemma isCechComplete_of_compact_nbhds {Z : Type u} [TopologicalSpace Z] (hZ : IsTychonoff Z)
    (hloc : ∀ z : Z, ∃ N : Set Z, IsCompact N ∧ N ∈ 𝓝 z) : IsCechComplete Z := by
  refine ⟨hZ, fun K => ?_⟩
  have hc : IsClosed K.remainder := by
    unfold Compactification.remainder
    exact (isOpen_range_of_compact_nbhds K hloc).isClosed_compl
  exact IsClosed.isFsigma hc

/-- A topological sum of Tychonoff spaces is Tychonoff, provided the summands are Hausdorff. -/
private lemma isTychonoff_sigma_of_summands {S : Type u} {Y : S → Type u} [∀ s, TopologicalSpace (Y s)]
    [∀ s, T2Space (Y s)] (h : ∀ s, IsTychonoff (Y s)) : IsTychonoff (Σ s, Y s) := by
  refine ⟨inferInstance, fun p F hF hp => ?_⟩
  obtain ⟨s, y⟩ := p
  have hG : IsClosed (Sigma.mk s ⁻¹' F) := hF.preimage continuous_sigmaMk
  have hyG : y ∉ Sigma.mk s ⁻¹' F := hp
  obtain ⟨g, hg, hg0, hg1⟩ := (h s).2 y (Sigma.mk s ⁻¹' F) hG hyG
  classical
  refine ⟨fun q => if hq : q.1 = s then g (hq ▸ q.2) else 1, ?_, ?_, ?_⟩
  · apply continuous_sigma
    intro t
    by_cases ht : t = s
    · subst ht
      exact hg.congr (fun a => by simp)
    · have hc : Continuous (fun _ : Y t => (1 : unitInterval)) := continuous_const
      exact hc.congr (fun a => by simp [ht])
  · simp [hg0]
  · rintro ⟨t, z⟩ hz
    by_cases ht : t = s
    · subst ht
      simpa using hg1 z hz
    · simp [ht]

/-- A sum of embeddings is an embedding of the sums. -/
private lemma isEmbedding_sigma_of_summands {S : Type u} {X Y : S → Type u} [∀ s, TopologicalSpace (X s)]
    [∀ s, TopologicalSpace (Y s)] (f : ∀ s, X s → Y s) (hf : ∀ s, IsEmbedding (f s)) :
    IsEmbedding (fun p : Σ s, X s => (⟨p.1, f p.1 p.2⟩ : Σ s, Y s)) :=
  (isEmbedding_sigmaMap (f₁ := id) (f₂ := f) Function.injective_id).2 hf

end Helpers

/-- Engelking 3.9.7. A sum of spaces is Čech-complete exactly when each summand is Čech-complete. The sum is
Mathlib's `Sigma` type (S2_2), with the sum topology. -/
theorem isCechComplete_sigma_iff {S : Type u} {X : S → Type u} [∀ s, TopologicalSpace (X s)] :
    IsCechComplete (Σ s, X s) ↔ ∀ s, IsCechComplete (X s) := by
  constructor
  · intro hSig s
    have hcl : IsClosed (Set.range (Sigma.mk s : X s → Σ s, X s)) :=
      (Engelking.isClopen_range_sigmaMk s).isClosed
    have hT : IsCechComplete ↥(Set.range (Sigma.mk s : X s → Σ s, X s)) :=
      isCechComplete_of_isClosed hSig hcl
    exact isCechComplete_of_homeomorph (IsEmbedding.sigmaMk (i := s)).toHomeomorph.symm hT
  · intro hs
    have hT : ∀ s, IsTychonoff (X s) := fun s => (hs s).isTychonoff
    let K : ∀ s, Compactification (X s) := fun s => betaCompactification (X s) (hT s)
    have hF : ∀ s, ∃ F : ℕ → Set (K s).Y, (∀ n, IsClosed (F n)) ∧ (K s).remainder = ⋃ n, F n :=
      fun s => (hs s).2 (K s)
    choose F hFc hFeq using hF
    -- the sum of the compactifications of the summands
    have hYT : ∀ s, IsTychonoff (K s).Y := fun s => isTychonoff_iff.2 ⟨inferInstance, inferInstance⟩
    have hZT : IsTychonoff (Σ s, (K s).Y) := isTychonoff_sigma_of_summands hYT
    have hZloc : ∀ z : (Σ s, (K s).Y), ∃ N : Set (Σ s, (K s).Y), IsCompact N ∧ N ∈ 𝓝 z := by
      rintro ⟨s, y⟩
      exact ⟨Set.range (Sigma.mk s), isCompact_range continuous_sigmaMk,
        isOpen_range_sigmaMk.mem_nhds ⟨y, rfl⟩⟩
    have hZC : IsCechComplete (Σ s, (K s).Y) := isCechComplete_of_compact_nbhds hZT hZloc
    -- the sum of the summands, embedded in the sum of the compactifications
    let j : (Σ s, X s) → (Σ s, (K s).Y) := fun p => ⟨p.1, (K p.1).c p.2⟩
    have hj : IsEmbedding j :=
      isEmbedding_sigma_of_summands (Y := fun s => (K s).Y) (fun s => (K s).c)
        (fun s => (K s).isEmbedding)
    let E : ℕ → Set (Σ s, (K s).Y) := fun n => {p | p.2 ∈ F p.1 n}
    have hEc : ∀ n, IsClosed (E n) := by
      intro n
      rw [isClosed_sigma_iff]
      intro s
      exact hFc s n
    have hrange : Set.range j = ⋂ n, (E n)ᶜ := by
      ext p
      rw [mem_iInter]
      constructor
      · rintro ⟨⟨s, x⟩, rfl⟩ n hn
        have hmem : (K s).c x ∈ (K s).remainder := by
          rw [hFeq s]
          exact mem_iUnion.2 ⟨n, hn⟩
        exact (mem_remainder_iff' _ _).1 hmem ⟨x, rfl⟩
      · intro hp
        obtain ⟨s, y⟩ := p
        have hy : y ∈ Set.range (K s).c := by
          by_contra hc
          have hr : y ∈ (K s).remainder := (mem_remainder_iff' _ _).2 hc
          rw [hFeq s] at hr
          obtain ⟨n, hn⟩ := mem_iUnion.1 hr
          exact hp n hn
        obtain ⟨x, rfl⟩ := hy
        exact ⟨⟨s, x⟩, rfl⟩
    have hGδ : IsGδ (Set.range j) := by
      rw [hrange]
      exact IsGδ.iInter_of_isOpen fun n => (hEc n).isOpen_compl
    have hA : IsCechComplete ↥(Set.range j) := isCechComplete_of_isGdelta hZC hGδ
    exact isCechComplete_of_homeomorph hj.toHomeomorph.symm hA

end Engelking
