import Engelking.Glossary.Ch3
open Set Topology
namespace Engelking

universe u v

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

/-- The forward direction of 3.9.2, with the covers indexed by the points of `X` itself. -/
private lemma forward_index_X (hX : IsTychonoff X) (hC : IsCechComplete X) :
    ∃ A : ℕ → X → Set X, (∀ i, IsOpenCover (A i)) ∧
      ∀ 𝓕 : Set (Set X), (∀ F ∈ 𝓕, IsClosed F) → FiniteIntersectionPropertySet 𝓕 →
        (∀ i, ∃ F ∈ 𝓕, DiamLessThanCover F (A i)) → (⋂₀ 𝓕).Nonempty := by
  unfold IsCechComplete at hC
  have hβ := hC.2 (betaCompactification X hX)
  unfold IsFsigma at hβ
  obtain ⟨F, hFc, hFeq⟩ := hβ
  have hGr : Set.range (stoneCechUnit : X → StoneCech X) = ⋂ n, (F n)ᶜ := by
    have hF' : (Set.range (stoneCechUnit : X → StoneCech X))ᶜ = ⋃ n, F n := hFeq
    exact (compl_compl _).symm.trans ((congrArg Compl.compl hF').trans (compl_iUnion _))
  have hV : ∀ (i : ℕ) (x : X), ∃ V : Set (StoneCech X), IsOpen V ∧
      stoneCechUnit x ∈ V ∧ closure V ⊆ (F i)ᶜ := by
    intro i x
    have hx : stoneCechUnit x ∈ (F i)ᶜ := by
      have hmem : stoneCechUnit x ∈ Set.range (stoneCechUnit : X → StoneCech X) := ⟨x, rfl⟩
      rw [hGr] at hmem
      exact mem_iInter.1 hmem i
    have hU : (F i)ᶜ ∈ 𝓝ˢ ({stoneCechUnit x} : Set (StoneCech X)) := by
      rw [nhdsSet_singleton]
      exact (hFc i).isOpen_compl.mem_nhds hx
    obtain ⟨V, hVo, hxV, hVU⟩ := isCompact_singleton.exists_isOpen_closure_subset hU
    exact ⟨V, hVo, hxV (mem_singleton _), hVU⟩
  choose V hVo hxV hVU using hV
  refine ⟨fun i x => stoneCechUnit ⁻¹' V i x, ?_, ?_⟩
  · intro i
    unfold IsOpenCover IsCover
    refine ⟨Set.eq_univ_of_forall fun x => mem_iUnion.2 ⟨x, hxV i x⟩, fun x =>
      (hVo i x).preimage continuous_stoneCechUnit⟩
  · intro 𝓕 hcl hfip hd
    have hfipβ : FiniteIntersectionProperty (fun F : 𝓕 => closure (stoneCechUnit '' (F : Set X))) := by
      unfold FiniteIntersectionPropertySet FiniteIntersectionProperty at hfip
      obtain ⟨hne, hT⟩ := hfip
      refine ⟨hne, fun T hTne => ?_⟩
      obtain ⟨x, hx⟩ := hT T hTne
      exact ⟨stoneCechUnit x, mem_iInter₂.2 fun s hs => subset_closure ⟨x, mem_iInter₂.1 hx s hs, rfl⟩⟩
    obtain ⟨q, hq⟩ := ((compactSpace_iff_closed_fip (X := StoneCech X)).1 inferInstance)
      (fun F : 𝓕 => closure (stoneCechUnit '' (F : Set X))) (fun _ => isClosed_closure) hfipβ
    have hqG : ∀ i, q ∈ (F i)ᶜ := by
      intro i
      obtain ⟨Fi, hFi, hdl⟩ := hd i
      unfold DiamLessThanCover at hdl
      obtain ⟨s, hsub⟩ := hdl
      have hsub' : Fi ⊆ stoneCechUnit ⁻¹' V i s := hsub
      have hq_i : q ∈ closure (stoneCechUnit '' Fi) := mem_iInter.1 hq ⟨Fi, hFi⟩
      have himg : stoneCechUnit '' Fi ⊆ V i s := by
        rintro _ ⟨x, hxF, rfl⟩
        exact hsub' hxF
      exact hVU i s (closure_mono himg hq_i)
    have hqr : q ∈ Set.range (stoneCechUnit : X → StoneCech X) := by
      rw [hGr]
      exact mem_iInter.2 hqG
    obtain ⟨x0, rfl⟩ := hqr
    refine ⟨x0, Set.mem_sInter.2 fun F hF => ?_⟩
    have hx : stoneCechUnit x0 ∈ closure (stoneCechUnit '' F) := mem_iInter.1 hq ⟨F, hF⟩
    have hcl' : x0 ∈ closure F := by
      rw [(isEmbedding_stoneCechUnit (X := X)).isInducing.closure_eq_preimage_closure_image]
      exact hx
    rwa [(hcl F hF).closure_eq] at hcl'

end Helpers

/-- Engelking 3.9.2. A Tychonoff space is Čech-complete if and only if there is a countable sequence of open
covers with the following property: every family of closed sets with the finite intersection property, which
for each index in the sequence contains a set lying inside some member of the corresponding cover, has non-empty
intersection. The covers are indexed by types in the universe of `X` (D6), and the family of closed sets is an
unindexed family of subsets of `X`. -/
theorem isCechComplete_iff_exists_countable_open_covers {X : Type u} [TopologicalSpace X]
    (hX : IsTychonoff X) :
    IsCechComplete X ↔
      ∃ (S : ℕ → Type u) (A : ∀ i, S i → Set X), (∀ i, IsOpenCover (A i)) ∧
        ∀ 𝓕 : Set (Set X), (∀ F ∈ 𝓕, IsClosed F) → FiniteIntersectionPropertySet 𝓕 →
          (∀ i, ∃ F ∈ 𝓕, DiamLessThanCover F (A i)) → (⋂₀ 𝓕).Nonempty := by
  have : T35Space X := isTychonoff_iff_t35Space.1 hX
  constructor
  · intro hC
    obtain ⟨A, hA, hprop⟩ := forward_index_X hX hC
    exact ⟨fun _ => X, A, hA, hprop⟩
  · rintro ⟨S, A, hcov, hprop⟩
    unfold IsCechComplete
    refine ⟨hX, fun K => ?_⟩
    have hcov' : ∀ i, ⋃ s, A i s = univ := fun i => (hcov i).1
    have hopen : ∀ i (s : S i), ∃ t, IsOpen t ∧ stoneCechUnit ⁻¹' t = A i s := fun i s =>
      (isEmbedding_stoneCechUnit (X := X)).isInducing.isOpen_iff.1 ((hcov i).2 s)
    choose V hVo hVpre using hopen
    have hrange : Set.range (stoneCechUnit : X → StoneCech X) = ⋂ i, ⋃ s, V i s := by
      apply Set.Subset.antisymm
      · rintro _ ⟨x, rfl⟩
        refine mem_iInter.2 fun i => ?_
        have hx : x ∈ ⋃ s, A i s := by
          rw [hcov' i]
          exact mem_univ x
        obtain ⟨s, hs⟩ := mem_iUnion.1 hx
        rw [← hVpre i s] at hs
        exact mem_iUnion.2 ⟨s, hs⟩
      · intro q hq
        have hqi : ∀ i, q ∈ ⋃ s, V i s := fun i => mem_iInter.1 hq i
        obtain ⟨𝓕, h𝓕⟩ : ∃ 𝓕 : Set (Set X), ∀ F, F ∈ 𝓕 ↔ ∃ W ∈ 𝓝 q, F = stoneCechUnit ⁻¹' closure W :=
          ⟨{F | ∃ W ∈ 𝓝 q, F = stoneCechUnit ⁻¹' closure W}, fun F => Iff.rfl⟩
        have hcl : ∀ F ∈ 𝓕, IsClosed F := by
          intro F hF
          obtain ⟨W, -, rfl⟩ := (h𝓕 F).1 hF
          exact isClosed_closure.preimage continuous_stoneCechUnit
        have hfip : FiniteIntersectionPropertySet 𝓕 := by
          have hch : ∀ s : 𝓕, ∃ W ∈ 𝓝 q, (s : Set X) = stoneCechUnit ⁻¹' closure W :=
            fun s => (h𝓕 _).1 s.2
          choose! W hWn hWeq using hch
          unfold FiniteIntersectionPropertySet FiniteIntersectionProperty
          refine ⟨⟨⟨univ, (h𝓕 _).2 ⟨univ, Filter.univ_mem, by simp⟩⟩⟩, fun T _ => ?_⟩
          have hWT : (⋂ s ∈ T, W s) ∈ 𝓝 q := (Filter.biInter_finset_mem T).2 fun s _ => hWn s
          have hint : (interior (⋂ s ∈ T, W s)).Nonempty :=
            ⟨q, mem_interior_iff_mem_nhds.2 hWT⟩
          obtain ⟨z, hz⟩ := denseRange_stoneCechUnit.exists_mem_open isOpen_interior hint
          have hzW : stoneCechUnit z ∈ ⋂ s ∈ T, W s := interior_subset hz
          refine ⟨z, mem_iInter₂.2 fun s hs => ?_⟩
          show z ∈ (s : Set X)
          rw [hWeq s]
          exact subset_closure (mem_iInter₂.1 hzW s hs)
        have hd : ∀ i, ∃ F ∈ 𝓕, DiamLessThanCover F (A i) := by
          intro i
          obtain ⟨s, hqs⟩ := mem_iUnion.1 (hqi i)
          have hW0 : V i s ∈ 𝓝ˢ ({q} : Set (StoneCech X)) := by
            rw [nhdsSet_singleton]
            exact (hVo i s).mem_nhds hqs
          obtain ⟨W, hWo, hqW, hWsub⟩ := isCompact_singleton.exists_isOpen_closure_subset hW0
          have hWn : W ∈ 𝓝 q := hWo.mem_nhds (hqW (mem_singleton _))
          refine ⟨stoneCechUnit ⁻¹' closure W, (h𝓕 _).2 ⟨W, hWn, rfl⟩, ?_⟩
          unfold DiamLessThanCover
          refine ⟨s, fun x hx => ?_⟩
          have hx' : stoneCechUnit x ∈ closure W := hx
          rw [← hVpre i s]
          exact hWsub hx'
        obtain ⟨x0, hx0⟩ := hprop 𝓕 hcl hfip hd
        have hx0' : stoneCechUnit x0 = q := by
          by_contra hne
          obtain ⟨A', B', hA', hB', hxA', hqB', hdisj⟩ := t2_separation hne
          have hmem : (stoneCechUnit ⁻¹' closure B' : Set X) ∈ 𝓕 :=
            (h𝓕 _).2 ⟨B', hB'.mem_nhds hqB', rfl⟩
          have hxF : stoneCechUnit x0 ∈ closure B' := Set.mem_sInter.1 hx0 _ hmem
          obtain ⟨y, hyA, hyB⟩ := mem_closure_iff.1 hxF A' hA' hxA'
          exact Set.disjoint_left.1 hdisj hyA hyB
        exact ⟨x0, hx0'⟩
    exact isFsigma_remainder_of_range_eq K (fun i => ⋃ s, V i s)
      (fun i => isOpen_iUnion fun s => hVo i s) hrange

end Engelking
