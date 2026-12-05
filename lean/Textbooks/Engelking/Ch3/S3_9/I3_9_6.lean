import Engelking.Glossary.Ch3
import Engelking.Ch3.S3_9.I3_9_2
open Set Topology
namespace Engelking

universe u

section Helpers

variable {X : Type u} [TopologicalSpace X] [T35Space X]

omit [T35Space X] in
/-- If the extension of `K.c` to `βX` sends a point `q` to `K.c x`, then `q` is the image of `x`. -/
private lemma stone_eq_of_extend_eq (K : Compactification X) (q : StoneCech X) (x : X)
    (h : stoneCechExtend K.isEmbedding.continuous q = K.c x) : q = stoneCechUnit x := by
  by_contra hne
  obtain ⟨A, B, hA, hB, hxA, hqB, hAB⟩ := t2_separation (Ne.symm hne)
  have hUo : IsOpen (stoneCechUnit ⁻¹' A : Set X) := hA.preimage continuous_stoneCechUnit
  obtain ⟨W, hW, hWpre⟩ := K.isEmbedding.isInducing.isOpen_iff.1 hUo
  have hcx : K.c x ∈ W := by
    have hx : x ∈ K.c ⁻¹' W := by
      rw [hWpre]
      exact hxA
    exact hx
  have hO : IsOpen (B ∩ stoneCechExtend K.isEmbedding.continuous ⁻¹' W) :=
    hB.inter (hW.preimage (continuous_stoneCechExtend _))
  have hOne : (B ∩ stoneCechExtend K.isEmbedding.continuous ⁻¹' W).Nonempty :=
    ⟨q, hqB, by rw [Set.mem_preimage, h]; exact hcx⟩
  obtain ⟨z, hz⟩ := denseRange_stoneCechUnit.exists_mem_open hO hOne
  have hzW : K.c z ∈ W := by
    have h2 : stoneCechExtend K.isEmbedding.continuous (stoneCechUnit z) ∈ W := hz.2
    rwa [stoneCechExtend_stoneCechUnit] at h2
  have hzA : stoneCechUnit z ∈ A := by
    have hz' : z ∈ K.c ⁻¹' W := hzW
    rw [hWpre] at hz'
    exact hz'
  exact Set.disjoint_left.1 hAB hzA hz.1

omit [T35Space X] in
/-- A `G_δ` description of `X` in `βX` gives an `F_σ` remainder in every compactification. -/
private lemma isFsigma_remainder_of_range_eq (K : Compactification X) (G : ℕ → Set (StoneCech X))
    (hG : ∀ n, IsOpen (G n)) (hrange : Set.range (stoneCechUnit : X → StoneCech X) = ⋂ n, G n) :
    IsFsigma K.remainder := by
  have hφc : Continuous (stoneCechExtend K.isEmbedding.continuous) := continuous_stoneCechExtend _
  have hφι : ∀ x, stoneCechExtend K.isEmbedding.continuous (stoneCechUnit x) = K.c x :=
    fun x => stoneCechExtend_stoneCechUnit _ x
  have hsurj : Set.range (stoneCechExtend K.isEmbedding.continuous) = univ := by
    have hcl : IsClosed (Set.range (stoneCechExtend K.isEmbedding.continuous)) :=
      (isCompact_range hφc).isClosed
    have hsub : Set.range K.c ⊆ Set.range (stoneCechExtend K.isEmbedding.continuous) := by
      rintro _ ⟨x, rfl⟩
      exact ⟨stoneCechUnit x, hφι x⟩
    have hcl' := closure_minimal hsub hcl
    rw [K.dense.closure_range] at hcl'
    exact eq_univ_of_univ_subset hcl'
  unfold IsFsigma
  refine ⟨fun n => stoneCechExtend K.isEmbedding.continuous '' (G n)ᶜ, fun n => ?_, ?_⟩
  · exact (((hG n).isClosed_compl.isCompact).image hφc).isClosed
  · unfold Compactification.remainder
    ext y
    constructor
    · intro hy
      have hyr : y ∈ Set.range (stoneCechExtend K.isEmbedding.continuous) := by
        rw [hsurj]
        exact mem_univ y
      obtain ⟨q, rfl⟩ := hyr
      have hqG : ∃ n, q ∉ G n := by
        by_contra hcon
        have hmem : q ∈ ⋂ n, G n := mem_iInter.2 fun n => by_contra fun h => hcon ⟨n, h⟩
        rw [← hrange] at hmem
        obtain ⟨x, rfl⟩ := hmem
        exact hy (Set.mem_range.2 ⟨x, (hφι x).symm⟩)
      obtain ⟨n, hn⟩ := hqG
      exact mem_iUnion.2 ⟨n, mem_image_of_mem _ hn⟩
    · intro hy
      obtain ⟨n, hn⟩ := mem_iUnion.1 hy
      obtain ⟨q, hq, rfl⟩ := hn
      rintro ⟨x, hx⟩
      apply hq
      have hq' : q = stoneCechUnit x := stone_eq_of_extend_eq K q x hx.symm
      rw [hq']
      have hmem : stoneCechUnit x ∈ Set.range (stoneCechUnit : X → StoneCech X) := ⟨x, rfl⟩
      rw [hrange] at hmem
      exact mem_iInter.1 hmem n

/-- If the remainder of some compactification `K` of a Tychonoff space `Z` is an `F_σ`-set, then `Z` is
Čech-complete. The `F_σ` decomposition of `K` pulls back along the extension `βZ → K` (which reflects `Z`)
to an `F_σ` decomposition of the remainder of `βZ`, and that gives an `F_σ` remainder in every compactification. -/
private lemma isCechComplete_of_fsigma_remainder {Z : Type u} [TopologicalSpace Z] (hZ : IsTychonoff Z)
    (K : Compactification Z) (hK : IsFsigma K.remainder) : IsCechComplete Z := by
  obtain ⟨F, hFc, hFeq⟩ := hK
  have hFβ : ∀ n, IsClosed (stoneCechExtend K.isEmbedding.continuous ⁻¹' F n) :=
    fun n => (hFc n).preimage (continuous_stoneCechExtend _)
  have hcompl : (Set.range (stoneCechUnit : Z → StoneCech Z))ᶜ =
      ⋃ n, (stoneCechExtend K.isEmbedding.continuous ⁻¹' F n) := by
    ext q
    constructor
    · intro hq
      have hqK : stoneCechExtend K.isEmbedding.continuous q ∈ K.remainder := by
        unfold Compactification.remainder
        intro hmem
        obtain ⟨z, hz⟩ := hmem
        exact hq ⟨z, (stone_eq_of_extend_eq K q z hz.symm).symm⟩
      rw [hFeq] at hqK
      obtain ⟨n, hn⟩ := mem_iUnion.1 hqK
      exact mem_iUnion.2 ⟨n, hn⟩
    · intro hq
      obtain ⟨n, hn⟩ := mem_iUnion.1 hq
      intro hmem
      obtain ⟨z, rfl⟩ := hmem
      have hmemR : stoneCechExtend K.isEmbedding.continuous (stoneCechUnit z) ∈ K.remainder := by
        rw [hFeq]
        exact mem_iUnion.2 ⟨n, hn⟩
      unfold Compactification.remainder at hmemR
      exact hmemR ⟨z, (stoneCechExtend_stoneCechUnit _ z).symm⟩
  have hrange : Set.range (stoneCechUnit : Z → StoneCech Z) =
      ⋂ n, (stoneCechExtend K.isEmbedding.continuous ⁻¹' F n)ᶜ := by
    rw [← compl_compl (Set.range (stoneCechUnit : Z → StoneCech Z)), hcompl, compl_iUnion]
  exact ⟨hZ, fun K' => isFsigma_remainder_of_range_eq K' _ (fun n => (hFβ n).isOpen_compl) hrange⟩

/-- The closure of the image of an embedding into a compact Hausdorff space, viewed as a compactification. -/
private noncomputable abbrev closureCompactification {Z : Type u} [TopologicalSpace Z] {W : Type u}
    [TopologicalSpace W] [T2Space W] [CompactSpace W] (g : Z → W) (hg : IsEmbedding g) :
    Compactification Z where
  Y := closure (Set.range g)
  c := fun z => ⟨g z, subset_closure (Set.mem_range_self z)⟩
  isEmbedding := (IsEmbedding.of_comp_iff IsEmbedding.subtypeVal).1 hg
  compact := isCompact_iff_compactSpace.1 isClosed_closure.isCompact
  dense := by
    unfold DenseRange Dense
    intro y
    have h : Subtype.val '' Set.range (fun z : Z => (⟨g z, subset_closure (Set.mem_range_self z)⟩ :
        closure (Set.range g))) = Set.range g := by
      rw [← Set.range_comp]
      rfl
    rw [IsInducing.subtypeVal.closure_eq_preimage_closure_image, h]
    exact y.2

/-- Points of the closure-compactification are points of the closure; membership in the range of `c`
is membership of the underlying point in the range of `g`. -/
private lemma mem_range_closureCompactification {Z : Type u} [TopologicalSpace Z] {W : Type u}
    [TopologicalSpace W] [T2Space W] [CompactSpace W] (g : Z → W) (hg : IsEmbedding g)
    (y : (closureCompactification g hg).Y) :
    y ∈ Set.range (closureCompactification g hg).c ↔ (y : W) ∈ Set.range g := by
  constructor
  · rintro ⟨z, rfl⟩
    exact ⟨z, rfl⟩
  · rintro ⟨z, hz⟩
    exact ⟨z, Subtype.ext hz⟩

end Helpers

/-- Engelking 3.9.6. Čech-completeness is hereditary with respect to closed subspaces: if `X` is Čech-complete
and `F ⊆ X` is closed, then the subspace `F` is Čech-complete. -/
theorem isCechComplete_of_isClosed {X : Type u} [TopologicalSpace X] (hX : IsCechComplete X)
    {F : Set X} (hF : IsClosed F) :
    IsCechComplete ↥F := by
  have hXT : IsTychonoff X := hX.isTychonoff
  have : T35Space X := isTychonoff_iff_t35Space.1 hXT
  have hβ := hX.2 (betaCompactification X hXT)
  unfold IsFsigma at hβ
  obtain ⟨C0, hCc0, hCeq0⟩ := hβ
  obtain ⟨C, hCc, hCeq'⟩ : ∃ C : ℕ → Set (StoneCech X), (∀ n, IsClosed (C n)) ∧
      (Set.range (stoneCechUnit : X → StoneCech X))ᶜ = ⋃ n, C n := ⟨C0, hCc0, hCeq0⟩
  have hemb : IsEmbedding (fun z : F => (stoneCechUnit (z : X) : StoneCech X)) :=
    (isEmbedding_stoneCechUnit (X := X)).comp IsEmbedding.subtypeVal
  have hrangeF : Set.range (fun z : F => (stoneCechUnit (z : X) : StoneCech X)) =
      stoneCechUnit '' F := by
    ext q
    constructor
    · rintro ⟨z, rfl⟩
      exact ⟨z, z.2, rfl⟩
    · rintro ⟨x, hx, rfl⟩
      exact ⟨⟨x, hx⟩, rfl⟩
  have hTF : IsTychonoff F := isTychonoff_iff_t35Space.2 inferInstance
  apply isCechComplete_of_fsigma_remainder hTF
    (closureCompactification (fun z : F => (stoneCechUnit (z : X) : StoneCech X)) hemb)
  unfold IsFsigma
  refine ⟨fun n => Subtype.val ⁻¹' (C n), fun n => (hCc n).preimage continuous_subtype_val, ?_⟩
  have hkey : ∀ x : X, stoneCechUnit x ∈ closure (stoneCechUnit '' F) → x ∈ F := by
    intro x hx
    have hxc : x ∈ closure F := by
      rw [(isEmbedding_stoneCechUnit (X := X)).isInducing.closure_eq_preimage_closure_image]
      exact hx
    rwa [hF.closure_eq] at hxc
  ext y
  have yc : (y : StoneCech X) ∈ closure (stoneCechUnit '' F) := by
    rw [← hrangeF]
    exact y.2
  have hiff : (y : StoneCech X) ∉ stoneCechUnit '' F ↔ (y : StoneCech X) ∉ Set.range stoneCechUnit := by
    constructor
    · intro h hr
      obtain ⟨x, hxy⟩ := hr
      exact h ⟨x, hkey x (by rw [hxy]; exact yc), hxy⟩
    · intro h hi
      obtain ⟨x, _, hxy⟩ := hi
      exact h ⟨x, hxy⟩
  have hrem : y ∈ (closureCompactification (fun z : F => (stoneCechUnit (z : X) : StoneCech X)) hemb).remainder
      ↔ (y : StoneCech X) ∉ Set.range stoneCechUnit := by
    unfold Compactification.remainder
    rw [mem_compl_iff, mem_range_closureCompactification]
    exact (not_congr (Set.ext_iff.1 hrangeF _)).trans hiff
  rw [hrem, mem_iUnion]
  show (y : StoneCech X) ∈ (Set.range (stoneCechUnit : X → StoneCech X))ᶜ ↔ _
  rw [hCeq', mem_iUnion]
  rfl

/-- Engelking 3.9.6. Čech-completeness is hereditary with respect to `G_δ`-subspaces: if `X` is Čech-complete
and `A ⊆ X` is a `G_δ`-set in `X`, then the subspace `A` is Čech-complete. -/
theorem isCechComplete_of_isGdelta {X : Type u} [TopologicalSpace X] (hX : IsCechComplete X)
    {A : Set X} (hA : IsGδ A) :
    IsCechComplete ↥A := by
  have hXT : IsTychonoff X := hX.isTychonoff
  have : T35Space X := isTychonoff_iff_t35Space.1 hXT
  have hβ := hX.2 (betaCompactification X hXT)
  unfold IsFsigma at hβ
  obtain ⟨C0, hCc0, hCeq0⟩ := hβ
  obtain ⟨C, hCc, hCeq'⟩ : ∃ C : ℕ → Set (StoneCech X), (∀ n, IsClosed (C n)) ∧
      (Set.range (stoneCechUnit : X → StoneCech X))ᶜ = ⋃ n, C n := ⟨C0, hCc0, hCeq0⟩
  obtain ⟨U, hUo, hAU⟩ := isGδ_iff_exists_seq.1 hA
  have hW : ∀ n, ∃ W : Set (StoneCech X), IsOpen W ∧ stoneCechUnit ⁻¹' W = U n := fun n =>
    (isEmbedding_stoneCechUnit (X := X)).isInducing.isOpen_iff.1 (hUo n)
  choose W hWo hWpre using hW
  have hemb : IsEmbedding (fun z : A => (stoneCechUnit (z : X) : StoneCech X)) :=
    (isEmbedding_stoneCechUnit (X := X)).comp IsEmbedding.subtypeVal
  have hrangeA : Set.range (fun z : A => (stoneCechUnit (z : X) : StoneCech X)) =
      (⋂ n, W n) ∩ Set.range stoneCechUnit := by
    ext q
    constructor
    · rintro ⟨z, rfl⟩
      refine ⟨mem_iInter.2 fun n => ?_, ⟨z, rfl⟩⟩
      have hz : (z : X) ∈ U n := by
        have hzA : (z : X) ∈ ⋂ n, U n := by
          rw [← hAU]
          exact z.2
        exact mem_iInter.1 hzA n
      have hzW : (z : X) ∈ stoneCechUnit ⁻¹' W n := by
        rw [hWpre n]
        exact hz
      exact hzW
    · rintro ⟨hI, x, rfl⟩
      refine ⟨⟨x, ?_⟩, rfl⟩
      rw [hAU]
      exact mem_iInter.2 fun n => by
        rw [← hWpre n]
        exact mem_iInter.1 hI n
  have hTA : IsTychonoff A := isTychonoff_iff_t35Space.2 inferInstance
  apply isCechComplete_of_fsigma_remainder hTA
    (closureCompactification (fun z : A => (stoneCechUnit (z : X) : StoneCech X)) hemb)
  unfold IsFsigma
  refine ⟨fun n => (Subtype.val ⁻¹' (W n)ᶜ ∪ Subtype.val ⁻¹' (C n)), fun n => ?_, ?_⟩
  · exact ((hWo n).isClosed_compl.preimage continuous_subtype_val).union
      ((hCc n).preimage continuous_subtype_val)
  · ext y
    have hy : y ∈ (closureCompactification (fun z : A => (stoneCechUnit (z : X) : StoneCech X)) hemb).remainder
        ↔ (y : StoneCech X) ∉ (⋂ n, W n) ∩ Set.range stoneCechUnit := by
      unfold Compactification.remainder
      rw [mem_compl_iff, mem_range_closureCompactification]
      exact not_congr (Set.ext_iff.1 hrangeA _)
    rw [hy, mem_iUnion]
    constructor
    · intro h
      by_cases hr : (y : StoneCech X) ∈ Set.range (stoneCechUnit : X → StoneCech X)
      · have hex : ∃ n, (y : StoneCech X) ∉ W n := by
          by_contra hc
          exact h ⟨mem_iInter.2 fun n => by
            by_contra hn
            exact hc ⟨n, hn⟩, hr⟩
        obtain ⟨n, hn⟩ := hex
        exact ⟨n, Or.inl hn⟩
      · have hr' : (y : StoneCech X) ∈ (Set.range (stoneCechUnit : X → StoneCech X))ᶜ := hr
        rw [hCeq', mem_iUnion] at hr'
        obtain ⟨n, hn⟩ := hr'
        exact ⟨n, Or.inr hn⟩
    · rintro ⟨n, hn | hn⟩ ⟨hI, hr⟩
      · have hn' : (y : StoneCech X) ∈ (W n)ᶜ := hn
        exact hn' (mem_iInter.1 hI n)
      · have hnot : (y : StoneCech X) ∈ (Set.range (stoneCechUnit : X → StoneCech X))ᶜ := by
          rw [hCeq']
          exact mem_iUnion.2 ⟨n, hn⟩
        exact hnot hr

end Engelking
