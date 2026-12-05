import Engelking.Glossary.Ch6
open Set Topology
namespace Engelking

universe u

/-- Helper (the book's compactness-and-connectedness argument, in a compact Hausdorff space `Y`). If
`D 0 ⊇ D 1 ⊇ …` are compact connected subsets of `Y`, their intersection is connected. Suppose the
intersection is split by two disjoint open sets. Separate the two closed pieces by disjoint open sets
`U'`, `V'`. The compact pieces of `D i` outside `U' ∪ V'` decrease to the empty set, so one of them is
empty, and then `D n` is covered by `U'` and `V'`, which contradicts connectedness of `D n`. -/
private theorem isPreconnected_iInter_of_compact_t2 {Y : Type u} [TopologicalSpace Y]
    [CompactSpace Y] [T2Space Y] (D : ℕ → Set Y) (hD : ∀ i, IsCompact (D i))
    (hconn : ∀ i, IsPreconnected (D i)) (hdec : ∀ i, D (i + 1) ⊆ D i) :
    IsPreconnected (⋂ i, D i) := by
  have hAcl : IsClosed (⋂ i, D i) := isClosed_iInter fun i => (hD i).isClosed
  rw [isPreconnected_iff_subset_of_disjoint]
  intro U V hU hV hcov hdisj
  by_contra hcon
  rw [not_or, Set.not_subset, Set.not_subset] at hcon
  obtain ⟨⟨x, hxA, hxU⟩, ⟨y, hyA, hyV⟩⟩ := hcon
  have hF1 : IsClosed ((⋂ i, D i) ∩ Vᶜ) := hAcl.inter hV.isClosed_compl
  have hF2 : IsClosed ((⋂ i, D i) ∩ Uᶜ) := hAcl.inter hU.isClosed_compl
  have hdisjF : Disjoint ((⋂ i, D i) ∩ Vᶜ) ((⋂ i, D i) ∩ Uᶜ) := by
    rw [Set.disjoint_left]
    rintro z ⟨hzA, hzV⟩ ⟨_, hzU⟩
    rcases hcov hzA with h | h
    · exact hzU h
    · exact hzV h
  obtain ⟨U', V', hU', hV', hF1U, hF2V, hU'V'⟩ := normal_separation hF1 hF2 hdisjF
  have hKc : ∀ i, IsCompact (D i ∩ (U' ∪ V')ᶜ) := fun i =>
    (hD i).inter_right (hU'.union hV').isClosed_compl
  have hKdec : ∀ i, D (i + 1) ∩ (U' ∪ V')ᶜ ⊆ D i ∩ (U' ∪ V')ᶜ := fun i z hz =>
    ⟨hdec i hz.1, hz.2⟩
  have hKcl : ∀ i, IsClosed (D i ∩ (U' ∪ V')ᶜ) := fun i => (hKc i).isClosed
  have hex : ∃ n, D n ∩ (U' ∪ V')ᶜ = ∅ := by
    by_contra hne
    have hne' : ∀ n, D n ∩ (U' ∪ V')ᶜ ≠ ∅ := fun n h => hne ⟨n, h⟩
    obtain ⟨z, hz⟩ := IsCompact.nonempty_iInter_of_sequence_nonempty_isCompact_isClosed
      (fun i => D i ∩ (U' ∪ V')ᶜ) hKdec (fun i => Set.nonempty_iff_ne_empty.2 (hne' i))
      (hKc 0) hKcl
    rw [mem_iInter] at hz
    have hzA : z ∈ ⋂ i, D i := mem_iInter.2 fun i => (hz i).1
    have hzN : z ∉ U' ∪ V' := (hz 0).2
    apply hzN
    by_cases hzV : z ∈ V
    · have hzU : z ∉ U := by
        intro hzU
        have hmem : z ∈ (⋂ i, D i) ∩ (U ∩ V) := ⟨hzA, hzU, hzV⟩
        rw [hdisj] at hmem
        simp at hmem
      exact Set.mem_union_right _ (hF2V ⟨hzA, hzU⟩)
    · exact Set.mem_union_left _ (hF1U ⟨hzA, hzV⟩)
  obtain ⟨n, hn⟩ := hex
  have hDcov : D n ⊆ U' ∪ V' := fun z hz => by
    by_contra h
    have hmem : z ∈ D n ∩ (U' ∪ V')ᶜ := ⟨hz, h⟩
    rw [hn] at hmem
    simp at hmem
  have hyU' : y ∈ U' := hF1U ⟨hyA, hyV⟩
  have hxV' : x ∈ V' := hF2V ⟨hxA, hxU⟩
  have hU'V'' : D n ∩ (U' ∩ V') = ∅ := by
    rw [Set.disjoint_iff_inter_eq_empty.1 hU'V', Set.inter_empty]
  rcases (isPreconnected_iff_subset_of_disjoint.1 (hconn n)) U' V' hU' hV' hDcov hU'V'' with
    h | h
  · exact Set.disjoint_left.1 hU'V' (h (mem_iInter.1 hxA n)) hxV'
  · exact Set.disjoint_left.1 hU'V' hyU' (h (mem_iInter.1 hyA n))

/-- Engelking 6.1.19. For a decreasing sequence `C 0 ⊇ C 1 ⊇ …` of subsets of a space `X`, each of which is a
continuum (as a subspace), the intersection of the sequence is again a continuum. Continua are
`IsContinuum` on the subtype `↥(C i)`. The sequence is indexed from `0`, not `1`, which is only a reindexing. -/
theorem isContinuum_iInter_of_antitone_isContinuum {X : Type u} [TopologicalSpace X] (C : ℕ → Set X)
    (hC : ∀ i, IsContinuum ↥(C i)) (hdec : ∀ i, C (i + 1) ⊆ C i) :
    IsContinuum ↥(⋂ i, C i) := by
  -- The sequence is decreasing, so every member lies in `C 0`.
  have hsub : ∀ i, C i ⊆ C 0 := fun i => antitone_nat_of_succ_le hdec (Nat.zero_le i)
  -- `C 0` is a compact Hausdorff space; everything is carried out inside it.
  obtain ⟨hT2, hcpt, -⟩ := isContinuum_iff.1 (hC 0)
  have himg : ∀ i, (Subtype.val : ↥(C 0) → X) '' (Subtype.val ⁻¹' C i) = C i := fun i => by
    rw [Subtype.image_preimage_coe, Set.inter_eq_right.2 (hsub i)]
  have hDc : ∀ i, IsCompact (Subtype.val ⁻¹' C i : Set ↥(C 0)) := by
    intro i
    obtain ⟨-, hc, -⟩ := isContinuum_iff.1 (hC i)
    apply (Topology.IsEmbedding.subtypeVal.isCompact_iff).2
    rw [himg i]
    exact isCompact_iff_compactSpace.2 hc
  have hconnD : ∀ i, IsPreconnected (Subtype.val ⁻¹' C i : Set ↥(C 0)) := by
    intro i
    have h1 : IsPreconnected (C i) :=
      isPreconnected_iff_preconnectedSpace.2 (isContinuum_iff.1 (hC i)).2.2
    have h2 : IsPreconnected ((Subtype.val : ↥(C 0) → X) '' (Subtype.val ⁻¹' C i)) := by
      rw [himg i]
      exact h1
    exact Topology.IsInducing.subtypeVal.isPreconnected_image.1 h2
  have hdecD : ∀ i, (Subtype.val ⁻¹' C (i + 1) : Set ↥(C 0)) ⊆ Subtype.val ⁻¹' C i :=
    fun i => Set.preimage_mono (hdec i)
  have hY := isPreconnected_iInter_of_compact_t2 (fun i => (Subtype.val ⁻¹' C i : Set ↥(C 0)))
    hDc hconnD hdecD
  have hSc : IsClosed (⋂ i, (Subtype.val ⁻¹' C i : Set ↥(C 0))) :=
    isClosed_iInter fun i => (hDc i).isClosed
  have hSimg : (Subtype.val : ↥(C 0) → X) '' (⋂ i, (Subtype.val ⁻¹' C i : Set ↥(C 0))) =
      ⋂ i, C i := by
    ext x
    constructor
    · rintro ⟨y, hy, rfl⟩
      exact mem_iInter.2 fun i => mem_iInter.1 hy i
    · intro hx
      exact ⟨⟨x, mem_iInter.1 hx 0⟩, mem_iInter.2 fun i => mem_iInter.1 hx i, rfl⟩
  have hXc : IsCompact (⋂ i, C i) := by
    rw [← hSimg]
    exact hSc.isCompact.image continuous_subtype_val
  have hXconn : IsPreconnected (⋂ i, C i) := by
    rw [← hSimg]
    exact Topology.IsInducing.subtypeVal.isPreconnected_image.2 hY
  -- Hausdorffness of `⋂ C i` comes from an embedding into the Hausdorff space `C 0`.
  have hT2A : T2Space ↥(⋂ i, C i) := by
    have hemb : Topology.IsEmbedding
        (fun x : ↥(⋂ i, C i) => (⟨x.1, mem_iInter.1 x.2 0⟩ : ↥(C 0))) := by
      refine ⟨?_, ?_⟩
      · exact (Topology.IsInducing.subtypeVal.of_comp_iff).1 Topology.IsInducing.subtypeVal
      · intro a b h
        apply Subtype.ext
        have h' := congrArg Subtype.val h
        exact h'
    exact hemb.t2Space
  exact isContinuum_iff.2
    ⟨hT2A, isCompact_iff_compactSpace.1 hXc, isPreconnected_iff_preconnectedSpace.1 hXconn⟩

end Engelking
