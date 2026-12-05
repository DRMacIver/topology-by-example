import Engelking.Glossary.Ch3
import Engelking.Ch3.S3_1.I3_1_5
open Set Topology
namespace Engelking

universe u

/-- Helper: the topological sum over the non-empty compact subspaces of a Hausdorff space is locally
compact, since each summand is clopen and compact. -/
private theorem isLocallyCompactSpace_xtilde_aux (X : Type u) [TopologicalSpace X] [T2Space X] :
    IsLocallyCompactSpace (Xtilde X) := by
  rintro ⟨Z, y⟩
  have hUo : IsOpen (Sigma.fst ⁻¹' {Z} : Set (Xtilde X)) := isOpen_sigma_fst_preimage {Z}
  have hUc : IsClosed (Sigma.fst ⁻¹' {Z} : Set (Xtilde X)) := by
    rw [← isOpen_compl_iff]
    convert isOpen_sigma_fst_preimage ({Z}ᶜ : Set (nonemptyCompactFamily X)) using 1
    ext q
    simp
  have hrange : (Sigma.fst ⁻¹' {Z} : Set (Xtilde X)) = Set.range (Sigma.mk Z) := by
    ext ⟨Z', w⟩
    constructor
    · intro h
      have h' : Z' = Z := h
      subst h'
      exact ⟨w, rfl⟩
    · rintro ⟨w', hw'⟩
      exact (congrArg Sigma.fst hw').symm
  have hZc : CompactSpace ↥Z.1 := (isCompactSpace_iff.1 Z.2.2).2
  have hcompact : IsCompact (Sigma.fst ⁻¹' {Z} : Set (Xtilde X)) := by
    rw [hrange]
    exact isCompact_range continuous_sigmaMk
  refine ⟨Sigma.fst ⁻¹' {Z}, ⟨hUo, rfl⟩, ?_⟩
  rw [hUc.closure_eq]
  exact isCompactSpace_iff.2 ⟨inferInstance, isCompact_iff_compactSpace.1 hcompact⟩

/-- Helper: a Hausdorff space in which a set is closed as soon as its intersection with every compact
subspace is closed in that subspace is a k-space. The witness is the sum over the non-empty compact
subspaces, with the fold map, which is a quotient mapping by the criterion. -/
private theorem isKSpace_of_closed_criterion {X : Type u} [TopologicalSpace X] [T2Space X]
    (h : ∀ A : Set X, (∀ Z : Set X, IsCompactSpace ↥Z → IsClosed (Subtype.val ⁻¹' A : Set ↥Z)) →
      IsClosed A) : IsKSpace X := by
  have hsing : ∀ x : X, ({x} : Set X) ∈ nonemptyCompactFamily X := fun x =>
    ⟨Set.singleton_nonempty x, isCompactSpace_iff.2 ⟨inferInstance,
      isCompact_iff_compactSpace.1 isCompact_singleton⟩⟩
  have hsurj : Function.Surjective (Xtilde.fold X) := fun x =>
    ⟨⟨⟨{x}, hsing x⟩, ⟨x, rfl⟩⟩, rfl⟩
  have hopen : ∀ U : Set X, IsOpen (Xtilde.fold X ⁻¹' U) ↔ IsOpen U := by
    intro U
    refine ⟨fun hU => ?_, fun hU => (Xtilde.continuous_fold X).isOpen_preimage U hU⟩
    have hopenZ : ∀ Z : Set X, IsCompactSpace ↥Z → IsOpen (Subtype.val ⁻¹' U : Set ↥Z) := by
      intro Z hZ
      rcases Z.eq_empty_or_nonempty with hE | hne
      · subst hE
        convert isOpen_empty
        ext x
        exact x.2.elim
      · have hZn : Z ∈ nonemptyCompactFamily X := ⟨hne, hZ⟩
        have hcont : Continuous (fun p : ↥Z => (⟨⟨Z, hZn⟩, p⟩ : Xtilde X)) :=
          continuous_sigmaMk (σ := fun Z : nonemptyCompactFamily X => ↥Z.1) (i := ⟨Z, hZn⟩)
        exact hcont.isOpen_preimage _ hU
    have hclosed : IsClosed Uᶜ := h Uᶜ fun Z hZ => by
      rw [Set.preimage_compl]
      exact (hopenZ Z hZ).isClosed_compl
    have hop : IsOpen Uᶜᶜ := isOpen_compl_iff.2 hclosed
    rwa [compl_compl] at hop
  refine ⟨inferInstance, Xtilde X, inferInstance, Xtilde.fold X,
    isLocallyCompactSpace_xtilde_aux X, isQuotientMapping_iff.2 ⟨Xtilde.continuous_fold X, ?_⟩⟩
  exact ⟨IsCoinducing.of_isOpen_preimage_iff_isOpen hopen, hsurj⟩

/-- Helper: in a regular space, a point of an open set has an open neighbourhood whose closure lies in
that set. -/
private theorem exists_open_closure_subset_aux {Y : Type u} [TopologicalSpace Y] [RegularSpace Y]
    {W : Set Y} (hW : IsOpen W) {y : Y} (hy : y ∈ W) :
    ∃ V : Set Y, IsOpen V ∧ y ∈ V ∧ closure V ⊆ W := by
  obtain ⟨t, ht, htc, htW⟩ := exists_mem_nhds_isClosed_subset (hW.mem_nhds hy)
  exact ⟨interior t, isOpen_interior, mem_interior_iff_mem_nhds.2 ht,
    (closure_minimal interior_subset htc).trans htW⟩

/-- Helper (the core of 3.9.5). Let `cX` be a compactification of `X` whose remainder is an `F_σ`-set,
written as `⋃ F n` with `F n` closed. If a set `A ⊆ X` meets every compact subspace of `X` in a set
closed in that subspace, then `A` is closed in `X`. The proof is the book's: a non-closure point `y`
gives shrinking neighbourhoods `U n` with `closure (U (n+1)) ⊆ U n ∩ G n`, where `G n = (F n)ᶜ`; the
intersection `Z` of their closures is compact and lies in `X`; a sequence `pt n ∈ A ∩ U n` near `y`
together with `Z` is compact, which forces the set of the `pt n` to be closed and contradicts `Z`. -/
private theorem isClosed_of_compact_inter_closed {X : Type u} [TopologicalSpace X] [T2Space X]
    (cX : Compactification X) (F : ℕ → Set cX.Y) (hFc : ∀ n, IsClosed (F n))
    (hFr : cX.remainder = ⋃ n, F n) (A : Set X)
    (hA : ∀ Z : Set X, IsCompactSpace ↥Z → IsClosed (Subtype.val ⁻¹' A : Set ↥Z)) :
    IsClosed A := by
  classical
  -- Transport of the hypothesis to compact subsets of `cX` lying in `X`.
  have hH : ∀ L : Set cX.Y, IsCompact L → L ⊆ Set.range cX.c →
      IsClosed (cX.c '' A ∩ L) := by
    intro L hL hLr
    have hLx : IsCompact (cX.c ⁻¹' L) :=
      (cX.isEmbedding.isInducing.isCompact_preimage_iff hLr).2 hL
    have : CompactSpace ↥(cX.c ⁻¹' L) := isCompact_iff_compactSpace.1 hLx
    have hcl : IsClosed (Subtype.val ⁻¹' A : Set ↥(cX.c ⁻¹' L)) :=
      hA _ ⟨inferInstance, inferInstance⟩
    have h1 : IsCompact (Subtype.val ⁻¹' A : Set ↥(cX.c ⁻¹' L)) := hcl.isCompact
    have h2 : IsCompact ((Subtype.val : ↥(cX.c ⁻¹' L) → X) '' (Subtype.val ⁻¹' A)) :=
      h1.image continuous_subtype_val
    rw [Subtype.image_preimage_coe] at h2
    have h3 : IsCompact (cX.c '' (cX.c ⁻¹' L ∩ A)) := h2.image cX.isEmbedding.continuous
    rw [Set.inter_comm (cX.c ⁻¹' L) A, Set.image_inter_preimage] at h3
    exact h3.isClosed
  by_contra hAc
  have hnc : ¬ closure A ⊆ A := fun h => hAc (isClosed_of_closure_subset h)
  obtain ⟨x0, hx0cl, hx0A⟩ := Set.not_subset.1 hnc
  have hy0P : cX.c x0 ∈ closure (cX.c '' A) := by
    have h := cX.isEmbedding.isInducing.closure_eq_preimage_closure_image A
    rw [h] at hx0cl
    exact hx0cl
  have hy0N : cX.c x0 ∉ cX.c '' A := by
    rintro ⟨a, ha, hae⟩
    obtain rfl := cX.isEmbedding.injective hae
    exact hx0A ha
  obtain ⟨y, hyP, hyN, hyR⟩ : ∃ y, y ∈ closure (cX.c '' A) ∧ y ∉ cX.c '' A ∧
      y ∈ Set.range cX.c :=
    ⟨cX.c x0, hy0P, hy0N, ⟨x0, rfl⟩⟩
  -- The sets `F n` avoid the image of `X`.
  have hFsub : ∀ n, F n ⊆ (Set.range cX.c)ᶜ := fun n z hz => by
    have hzR : z ∈ cX.remainder := by
      rw [hFr]
      exact mem_iUnion.2 ⟨n, hz⟩
    exact hzR
  have hyG : ∀ n, y ∈ (F n)ᶜ := fun n hyF => hFsub n hyF hyR
  -- The nested neighbourhoods `U n` of `y`.
  have hstep : ∀ (n : ℕ) (W : Set cX.Y), ∃ V : Set cX.Y,
      (IsOpen W ∧ y ∈ W) → (IsOpen V ∧ y ∈ V ∧ closure V ⊆ W ∩ (F n)ᶜ) := by
    intro n W
    by_cases hW : IsOpen W ∧ y ∈ W
    · obtain ⟨V, hVo, hyV, hVs⟩ :=
        exists_open_closure_subset_aux (hW.1.inter (hFc n).isOpen_compl) ⟨hW.2, hyG n⟩
      exact ⟨V, fun _ => ⟨hVo, hyV, hVs⟩⟩
    · exact ⟨Set.univ, fun h => absurd h hW⟩
  choose g hg using hstep
  obtain ⟨U, hU0, hUs⟩ : ∃ U : ℕ → Set cX.Y, U 0 = Set.univ ∧
      ∀ n, U (n + 1) = g n (U n) :=
    ⟨fun n => Nat.rec (motive := fun _ => Set cX.Y) Set.univ (fun k V => g k V) n, rfl,
      fun n => rfl⟩
  have hUopen : ∀ n, IsOpen (U n) ∧ y ∈ U n := by
    intro n
    induction n with
    | zero => rw [hU0]; exact ⟨isOpen_univ, Set.mem_univ _⟩
    | succ k ih =>
      rw [hUs]
      obtain ⟨h1, h2, _⟩ := hg k (U k) ih
      exact ⟨h1, h2⟩
  have hUcl : ∀ n, closure (U (n + 1)) ⊆ U n ∩ (F n)ᶜ := fun n => by
    rw [hUs]
    exact (hg n (U n) (hUopen n)).2.2
  have hUanti : Antitone U := by
    refine antitone_nat_of_succ_le fun n => ?_
    exact ((subset_closure : U (n + 1) ⊆ closure (U (n + 1))).trans (hUcl n)).trans
      inter_subset_left
  -- The intersection `Z` of the closures.
  set Z : Set cX.Y := ⋂ n, closure (U n) with hZdef
  have hZcl : IsClosed Z := isClosed_iInter fun n => isClosed_closure
  have hZc : IsCompact Z := hZcl.isCompact
  have hZmem : ∀ n, Z ⊆ closure (U n) := fun n => Set.iInter_subset (fun n => closure (U n)) n
  have hZrange : Z ⊆ Set.range cX.c := by
    intro z hz
    by_contra hzr
    have hzR : z ∈ cX.remainder := hzr
    rw [hFr, mem_iUnion] at hzR
    obtain ⟨m, hm⟩ := hzR
    exact (hUcl m (hZmem (m + 1) hz)).2 hm
  -- Corollary 3.1.5 applied to the closures: an open set containing `Z` contains some `U m`.
  have hsmall : ∀ W : Set cX.Y, IsOpen W → Z ⊆ W → ∃ m, U m ⊆ W := by
    intro W hWo hZW
    obtain ⟨T, hT⟩ := exists_finset_iInter_subset_of_compactSpace hWo cX.isCompactSpace_Y
      (fun n => closure (U n)) (fun n => isClosed_closure) hZW
    refine ⟨T.sup id, ?_⟩
    have hm : closure (U (T.sup id)) ⊆ ⋂ s ∈ T, closure (U s) := fun x hx =>
      mem_iInter₂.2 fun s hs => closure_mono (hUanti (Finset.le_sup (f := id) hs)) hx
    exact subset_closure.trans (hm.trans hT)
  -- A neighbourhood `V` of `y` whose closure misses `P ∩ Z`, where `P = c '' A`.
  have hPZc : IsClosed (cX.c '' A ∩ Z) := hH Z hZc hZrange
  obtain ⟨V, hVo, hyV, hVsub⟩ := exists_open_closure_subset_aux hPZc.isOpen_compl
    (show y ∈ (cX.c '' A ∩ Z)ᶜ from fun h => hyN h.1)
  -- Points `pt i ∈ A ∩ V ∩ U i`.
  have hex : ∀ i : ℕ, ∃ p, p ∈ cX.c '' A ∧ p ∈ V ∩ U i := by
    intro i
    obtain ⟨p, hpVU, hpP⟩ :=
      mem_closure_iff.1 hyP (V ∩ U i) (hVo.inter (hUopen i).1) ⟨hyV, (hUopen i).2⟩
    exact ⟨p, hpP, hpVU⟩
  choose pt hptP hptVU using hex
  -- `Z ∪ {pt i}` is compact.
  have hS : IsCompact (Z ∪ Set.range pt) := by
    refine isCompact_iff_finite_subcover.2 ?_
    intro ι 𝒲 h𝒲o hcov
    obtain ⟨T, hT⟩ := hZc.elim_finite_subcover 𝒲 h𝒲o (fun z hz => hcov (Or.inl hz))
    have hWo : IsOpen (⋃ i ∈ T, 𝒲 i) := isOpen_iUnion fun i => isOpen_iUnion fun _ => h𝒲o i
    obtain ⟨m, hm⟩ := hsmall _ hWo hT
    choose k hk using fun j => mem_iUnion.1 (hcov (Or.inr ⟨j, rfl⟩))
    refine ⟨T ∪ (Finset.range m).image k, ?_⟩
    rintro q (hqZ | ⟨j, rfl⟩)
    · obtain ⟨i, hiT, hqi⟩ := mem_iUnion₂.1 (hT hqZ)
      exact mem_iUnion₂.2 ⟨i, Finset.mem_union_left _ hiT, hqi⟩
    · by_cases hjm : j < m
      · exact mem_iUnion₂.2 ⟨k j,
          Finset.mem_union_right _ (Finset.mem_image_of_mem k (Finset.mem_range.2 hjm)), hk j⟩
      · have hWj : pt j ∈ ⋃ i ∈ T, 𝒲 i := hm (hUanti (not_lt.1 hjm) (hptVU j).2)
        obtain ⟨i, hiT, hi⟩ := mem_iUnion₂.1 hWj
        exact mem_iUnion₂.2 ⟨i, Finset.mem_union_left _ hiT, hi⟩
  -- The compact set `closure V ∩ (Z ∪ B)` meets `P` exactly in `B`.
  have hPrange : cX.c '' A ⊆ Set.range cX.c := Set.image_subset_range _ _
  have hLc : IsCompact (closure V ∩ (Z ∪ Set.range pt)) := hS.inter_left isClosed_closure
  have hLr : closure V ∩ (Z ∪ Set.range pt) ⊆ Set.range cX.c := by
    rintro q ⟨_, hq | ⟨i, rfl⟩⟩
    · exact hZrange hq
    · exact hPrange (hptP i)
  have hequal : cX.c '' A ∩ (closure V ∩ (Z ∪ Set.range pt)) = Set.range pt := by
    ext q
    constructor
    · rintro ⟨hqP, hqV, hqS⟩
      rcases hqS with hqZ | ⟨i, rfl⟩
      · exact ((hVsub hqV) ⟨hqP, hqZ⟩).elim
      · exact ⟨i, rfl⟩
    · rintro ⟨i, rfl⟩
      exact ⟨hptP i, subset_closure (hptVU i).1, Or.inr ⟨i, rfl⟩⟩
  have hBc : IsClosed (Set.range pt) := by
    rw [← hequal]
    exact hH _ hLc hLr
  -- `Z` lies in the open set `(range pt)ᶜ`, so some `U m` misses `pt m`, which is impossible.
  have hZW' : Z ⊆ (Set.range pt)ᶜ := by
    intro z hz hzB
    obtain ⟨i, rfl⟩ := hzB
    exact (hVsub (subset_closure (hptVU i).1)) ⟨hptP i, hz⟩
  obtain ⟨m, hm⟩ := hsmall _ hBc.isOpen_compl hZW'
  exact hm (hptVU m).2 ⟨m, rfl⟩

/-- Engelking 3.9.5. Every Čech-complete space is a k-space: a Čech-complete space is Hausdorff and is the
image of a locally compact space under a quotient mapping. -/
theorem isKSpace_of_isCechComplete {X : Type u} [TopologicalSpace X] (hX : IsCechComplete X) :
    IsKSpace X := by
  have hT : IsTychonoff X := hX.isTychonoff
  have : T35Space X := isTychonoff_iff_t35Space.1 hT
  have : T2Space X := inferInstance
  have hK : ∀ K : Compactification X, IsFsigma K.remainder := hX.2
  obtain ⟨F, hFc, hFr⟩ := hK (betaCompactification X hT)
  exact isKSpace_of_closed_criterion fun A hA =>
    isClosed_of_compact_inter_closed (betaCompactification X hT) F hFc hFr A hA

end Engelking
