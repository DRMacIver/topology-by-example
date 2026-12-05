import Engelking.Glossary.Ch3
import Engelking.Ch2.S2_3.I2_3_5
import Engelking.Ch3.S3_2.I3_2_4
open Set Topology
namespace Engelking

universe u

/-- If the extension of `K.c` to `βX` sends a point `q` to `K.c x`, then `q` is the image of `x`. -/
private lemma stone_eq_of_extend_eq {X : Type u} [TopologicalSpace X] (K : Compactification X) (q : StoneCech X) (x : X)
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

/-- A `G_δ` description of `X` in `βX` gives an `F_σ` remainder in every compactification. -/
private lemma isFsigma_remainder_of_range_eq {X : Type u} [TopologicalSpace X] (K : Compactification X) (G : ℕ → Set (StoneCech X))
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

/-- A product of countably many Tychonoff spaces is Tychonoff (T₁ and completely regular). -/
private lemma isTychonoff_pi_of_countable {X : ℕ → Type u} [∀ i, TopologicalSpace (X i)]
    (hX : ∀ i, IsTychonoff (X i)) : IsTychonoff (∀ i, X i) := by
  have : ∀ i, T1Space (X i) := fun i => (isTychonoff_iff.1 (hX i)).1
  have : ∀ i, CompletelyRegularSpace (X i) := fun i => (isTychonoff_iff.1 (hX i)).2
  rw [isTychonoff_iff]
  exact ⟨inferInstance, inferInstance⟩

/-- Engelking 3.9.8. The Cartesian product of countably many Čech-complete spaces is Čech-complete.
The family is indexed by `ℕ`, and the product carries the product topology. -/
theorem isCechComplete_pi_of_countable {X : ℕ → Type u} [∀ i, TopologicalSpace (X i)]
    (hX : ∀ i, IsCechComplete (X i)) :
    IsCechComplete (∀ i, X i) := by
  have hT : ∀ i, IsTychonoff (X i) := fun i => (hX i).isTychonoff
  -- Each factor has an `F_σ` remainder in its Stone–Čech compactification.
  have hF : ∀ i, ∃ F : ℕ → Set (betaCompactification (X i) (hT i)).Y,
      (∀ n, IsClosed (F n)) ∧ (betaCompactification (X i) (hT i)).remainder = ⋃ n, F n :=
    fun i => (hX i).2 (betaCompactification (X i) (hT i))
  choose C hCc hCeq using hF
  -- The product of the Stone–Čech compactifications is a compactification of the product.
  let PK : Compactification (∀ i, X i) :=
    { Y := ∀ i, (betaCompactification (X i) (hT i)).Y
      c := fun x i => (betaCompactification (X i) (hT i)).c (x i)
      isEmbedding := IsEmbedding.piMap fun i => (betaCompactification (X i) (hT i)).isEmbedding
      dense := DenseRange.piMap fun i => (betaCompactification (X i) (hT i)).dense }
  -- A point of the product compactification lies in the remainder iff some coordinate does.
  have hkey : ∀ y : ∀ i, (betaCompactification (X i) (hT i)).Y,
      y ∉ Set.range PK.c ↔ ∃ j, y j ∉ Set.range (betaCompactification (X j) (hT j)).c := by
    intro y
    constructor
    · intro hy
      by_contra h
      simp only [not_exists, not_not] at h
      have h' : ∀ j, ∃ a, (betaCompactification (X j) (hT j)).c a = y j := fun j => h j
      choose x hx using h'
      exact hy ⟨x, funext hx⟩
    · rintro ⟨j, hj⟩ ⟨x, hx⟩
      exact hj ⟨x j, congrFun hx j⟩
  -- Pull back the `j`-th coordinate of the `n`-th closed piece, indexed by pairs `(j, n)`.
  let F : ℕ → Set (∀ i, (betaCompactification (X i) (hT i)).Y) := fun m =>
    (fun y => y (Nat.unpair m).1) ⁻¹' C (Nat.unpair m).1 (Nat.unpair m).2
  have hFc : ∀ m, IsClosed (F m) := fun m =>
    (hCc (Nat.unpair m).1 (Nat.unpair m).2).preimage (continuous_apply (Nat.unpair m).1)
  have hFeq : PK.remainder = ⋃ m, F m := by
    ext y
    rw [mem_iUnion]
    change y ∉ Set.range PK.c ↔ _
    rw [hkey y]
    constructor
    · rintro ⟨j, hj⟩
      have hj' : y j ∈ (betaCompactification (X j) (hT j)).remainder := hj
      rw [hCeq j, mem_iUnion] at hj'
      obtain ⟨n, hn⟩ := hj'
      refine ⟨Nat.pair j n, ?_⟩
      show y (Nat.unpair (Nat.pair j n)).1 ∈ C (Nat.unpair (Nat.pair j n)).1 (Nat.unpair (Nat.pair j n)).2
      rw [Nat.unpair_pair]
      exact hn
    · rintro ⟨m, hm⟩
      refine ⟨(Nat.unpair m).1, ?_⟩
      have hm' : y (Nat.unpair m).1 ∈ C (Nat.unpair m).1 (Nat.unpair m).2 := hm
      have hr : y (Nat.unpair m).1 ∈ (betaCompactification (X (Nat.unpair m).1) (hT _)).remainder := by
        rw [hCeq, mem_iUnion]
        exact ⟨_, hm'⟩
      exact hr
  have hPK : IsFsigma PK.remainder := by
    unfold IsFsigma
    exact ⟨F, hFc, hFeq⟩
  exact isCechComplete_of_fsigma_remainder (isTychonoff_pi_of_countable hT) PK hPK

end Engelking
