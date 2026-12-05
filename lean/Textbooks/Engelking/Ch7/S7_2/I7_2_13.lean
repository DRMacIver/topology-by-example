import Engelking.Glossary.Ch7
open Set Topology
namespace Engelking

universe u

section Helpers

variable {X : Type u}

/-- A finite union of members of a family, when the class `C` contains `∅` and is closed under binary unions. -/
private theorem biUnion_mem_of {C : Set X → Prop} {m : ℕ} (V : Fin m → Set X) (h0 : C ∅)
    (hUn : ∀ A B : Set X, C A → C B → C (A ∪ B)) (hVC : ∀ i, C (V i)) (T : Finset (Fin m)) :
    C (⋃ s ∈ T, V s) := by
  refine Finset.induction_on T (by simpa using h0) ?_
  intro a T _ ih
  rw [Finset.set_biUnion_insert]
  exact hUn _ _ (hVC a) ih

/-- Shrinking the members of an indexed family can only lower its order. -/
private theorem orderLE_of_subset {S : Type*} {A B : S → Set X} {n : ℤ} (hsub : ∀ s, A s ⊆ B s)
    (hB : OrderLE B n) : OrderLE A n := by
  intro F hF
  have hsubset : (⋂ s ∈ F, A s) ⊆ ⋂ s ∈ F, B s :=
    fun x hx => Set.mem_iInter₂.2 fun s hs => hsub s (Set.mem_iInter₂.1 hx s hs)
  rw [hB F hF] at hsubset
  exact Set.subset_empty_iff.1 hsubset

/-- Core of 7.2.13. Let `C` be a class of sets containing `∅` and closed under finite unions and intersections,
and suppose the hypothesis of 7.2.13 holds for `C`. Then every finite `C`-cover has a `C`-shrinking of order `≤ n`.

Proof outline (the book's argument, made into a minimal-counterexample argument). Suppose a cover `V0` has no
`C`-shrinking of order `≤ n`. Among the `C`-shrinkings of `V0` with the same property, pick one, `V`, for which the
number of index sets with nonempty intersection is minimal. Then `V` is a swelling of each of its `C`-shrinkings.
Since `V` has order `> n`, some `n + 2` members meet. Merge the other members into one set to get an `(n + 2)`-cover
`U'`. A `C`-shrinking `W` of `U'` with empty total intersection yields a `C`-shrinking `V'` of `V` with the same
`n + 2` members having empty intersection, contradicting the swelling property. -/
private theorem shrink_core {C : Set X → Prop} (h0 : C ∅) (hI : ∀ A B : Set X, C A → C B → C (A ∩ B))
    (hUn : ∀ A B : Set X, C A → C B → C (A ∪ B)) (n : ℕ)
    (hn : ∀ U : Fin (n + 2) → Set X, IsCover U → (∀ i, C (U i)) →
      ∃ W : Fin (n + 2) → Set X, IsCover W ∧ IsShrinking U W ∧ (∀ i, C (W i)) ∧ ⋂ i, W i = ∅)
    {m : ℕ} (V0 : Fin m → Set X) (hV0 : IsCover V0) (hV0C : ∀ i, C (V0 i)) :
    ∃ W : Fin m → Set X, IsCover W ∧ IsShrinking V0 W ∧ (∀ i, C (W i)) ∧ OrderLE W (n : ℤ) := by
  classical
  by_contra hcon
  have key : ∀ k : ℕ, ∀ V : Fin m → Set X, IsCover V → (∀ i, C (V i)) →
      (¬ ∃ W : Fin m → Set X, IsCover W ∧ IsShrinking V W ∧ (∀ i, C (W i)) ∧ OrderLE W (n : ℤ)) →
      Set.ncard {F : Finset (Fin m) | (⋂ s ∈ F, V s).Nonempty} = k →
      ∃ V' : Fin m → Set X, IsCover V' ∧ (∀ i, C (V' i)) ∧
        (¬ ∃ W : Fin m → Set X, IsCover W ∧ IsShrinking V' W ∧ (∀ i, C (W i)) ∧ OrderLE W (n : ℤ)) ∧
        ∀ W : Fin m → Set X, IsCover W → IsShrinking V' W → (∀ i, C (W i)) →
          ∀ F : Finset (Fin m), (⋂ s ∈ F, V' s).Nonempty → (⋂ s ∈ F, W s).Nonempty := by
    intro k
    induction k using Nat.strong_induction_on with
    | _ k ih =>
      intro V hV hVC hbad hk
      by_cases hsw : ∀ W : Fin m → Set X, IsCover W → IsShrinking V W → (∀ i, C (W i)) →
          ∀ F : Finset (Fin m), (⋂ s ∈ F, V s).Nonempty → (⋂ s ∈ F, W s).Nonempty
      · exact ⟨V, hV, hVC, hbad, hsw⟩
      · push Not at hsw
        obtain ⟨W, hWc, hWs, hWC, F, hF, hWF⟩ := hsw
        have hbadW : ¬ ∃ W2 : Fin m → Set X, IsCover W2 ∧ IsShrinking W W2 ∧ (∀ i, C (W2 i)) ∧
            OrderLE W2 (n : ℤ) := by
          rintro ⟨W2, h2c, h2s, h2C, h2o⟩
          apply hbad
          exact ⟨W2, h2c, ⟨h2c, fun s => (h2s.2 s).trans (hWs.2 s)⟩, h2C, h2o⟩
        have hss : {G : Finset (Fin m) | (⋂ s ∈ G, W s).Nonempty} ⊂
            {G : Finset (Fin m) | (⋂ s ∈ G, V s).Nonempty} := by
          rw [Set.ssubset_def]
          refine ⟨?_, fun hsup => (Set.not_nonempty_iff_eq_empty.2 hWF) (hsup hF)⟩
          intro G hG
          exact Set.Nonempty.mono
            (fun x hx => Set.mem_iInter₂.2 fun s hs => hWs.2 s (Set.mem_iInter₂.1 hx s hs)) hG
        have hlt : Set.ncard {G : Finset (Fin m) | (⋂ s ∈ G, W s).Nonempty} < k := by
          rw [← hk]
          exact Set.ncard_lt_ncard hss
        exact ih _ hlt W hWc hWC hbadW rfl
  obtain ⟨V, hVc, hVC, hbad, hsw⟩ := key _ V0 hV0 hV0C hcon rfl
  -- `V` has order `> n`: some `n + 2` members meet.
  have hA : ∃ F : Finset (Fin m), n + 2 ≤ F.card ∧ (⋂ s ∈ F, V s).Nonempty := by
    by_contra hA
    apply hbad
    refine ⟨V, hVc, ⟨hVc, fun s => subset_refl _⟩, hVC, ?_⟩
    intro F hF
    apply Set.not_nonempty_iff_eq_empty.1
    intro hne
    exact hA ⟨F, by omega, hne⟩
  obtain ⟨F, hFc, hFne⟩ := hA
  obtain ⟨F', hF'sub, hF'card⟩ := Finset.exists_subset_card_eq hFc
  have hF'ne : (⋂ s ∈ F', V s).Nonempty := by
    refine Set.Nonempty.mono ?_ hFne
    intro x hx
    exact Set.mem_iInter₂.2 fun s hs => Set.mem_iInter₂.1 hx s (hF'sub hs)
  obtain ⟨g, hgi, hgmem⟩ : ∃ g : Fin (n + 2) → Fin m, Function.Injective g ∧ ∀ i, g i ∈ F' :=
    ⟨F'.orderEmbOfFin hF'card, (F'.orderEmbOfFin hF'card).injective,
      fun i => Finset.orderEmbOfFin_mem _ _ i⟩
  have : Nonempty (Fin (n + 2)) := ⟨0⟩
  obtain ⟨κ, hκ⟩ : ∃ κ : Fin m → Fin (n + 2), ∀ i, κ (g i) = i :=
    ⟨Function.invFun g, fun i => Function.leftInverse_invFun hgi i⟩
  -- The `(n + 2)`-cover: group the members of `V` according to `κ`.
  have hUC : ∀ i : Fin (n + 2), C (⋃ s ∈ Finset.univ.filter (fun s => κ s = i), V s) :=
    fun i => biUnion_mem_of V h0 hUn hVC _
  have hcov : IsCover (fun i : Fin (n + 2) => ⋃ s ∈ Finset.univ.filter (fun s => κ s = i), V s) := by
    refine isCover_iff_forall_exists.2 fun x => ?_
    obtain ⟨s, hs⟩ := isCover_iff_forall_exists.1 hVc x
    exact ⟨κ s, Set.mem_iUnion₂.2 ⟨s, Finset.mem_filter.2 ⟨Finset.mem_univ _, rfl⟩, hs⟩⟩
  obtain ⟨W, hWc, hWs, hWC, hWeq⟩ := hn _ hcov hUC
  obtain ⟨V', hV'⟩ : ∃ V' : Fin m → Set X, ∀ s, V' s = W (κ s) ∩ V s :=
    ⟨fun s => W (κ s) ∩ V s, fun s => rfl⟩
  have hV'cov : IsCover V' := by
    refine isCover_iff_forall_exists.2 fun x => ?_
    obtain ⟨i, hi⟩ := isCover_iff_forall_exists.1 hWc x
    have hxU : x ∈ ⋃ s ∈ Finset.univ.filter (fun s => κ s = i), V s := hWs.2 i hi
    obtain ⟨s, hs, hxs⟩ := Set.mem_iUnion₂.1 hxU
    have hκs : κ s = i := (Finset.mem_filter.1 hs).2
    refine ⟨s, ?_⟩
    rw [hV' s]
    exact ⟨by rw [hκs]; exact hi, hxs⟩
  have hV'C : ∀ s, C (V' s) := fun s => by
    rw [hV' s]
    exact hI _ _ (hWC _) (hVC s)
  have hV'shr : IsShrinking V V' :=
    ⟨hV'cov, fun s => by rw [hV' s]; exact Set.inter_subset_right⟩
  obtain ⟨x, hx⟩ := hsw V' hV'cov hV'shr hV'C F' hF'ne
  have hxW : ∀ i, x ∈ W i := fun i => by
    have h1 := Set.mem_iInter₂.1 hx (g i) (hgmem i)
    rw [hV' (g i), hκ i] at h1
    exact h1.1
  have hxW' : x ∈ ⋂ i, W i := Set.mem_iInter.2 hxW
  rw [hWeq] at hxW'
  simp at hxW'

/-- The whole space: functionally open sets form a class closed under the relevant operations. -/
private theorem fo_empty [TopologicalSpace X] : IsFunctionallyOpen (∅ : Set X) := by
  rw [isFunctionallyOpen_iff_exists_real]
  exact ⟨fun _ => 0, continuous_const, by ext x; simp⟩

private theorem fo_inter [TopologicalSpace X] {A B : Set X} (hA : IsFunctionallyOpen A) (hB : IsFunctionallyOpen B) :
    IsFunctionallyOpen (A ∩ B) := by
  obtain ⟨f, hf, rfl⟩ := isFunctionallyOpen_iff_exists_real.1 hA
  obtain ⟨g, hg, rfl⟩ := isFunctionallyOpen_iff_exists_real.1 hB
  refine isFunctionallyOpen_iff_exists_real.2 ⟨fun x => f x * g x, hf.mul hg, ?_⟩
  ext x
  simp [mul_eq_zero]

private theorem fo_union [TopologicalSpace X] {A B : Set X} (hA : IsFunctionallyOpen A) (hB : IsFunctionallyOpen B) :
    IsFunctionallyOpen (A ∪ B) := by
  obtain ⟨f, hf, rfl⟩ := isFunctionallyOpen_iff_exists_real.1 hA
  obtain ⟨g, hg, rfl⟩ := isFunctionallyOpen_iff_exists_real.1 hB
  refine isFunctionallyOpen_iff_exists_real.2 ⟨fun x => f x * f x + g x * g x, (hf.mul hf).add (hg.mul hg), ?_⟩
  have key : ∀ a b : ℝ, a * a + b * b = 0 ↔ a = 0 ∧ b = 0 := by
    intro a b
    constructor
    · intro h
      exact ⟨mul_self_eq_zero.1 (by linarith [mul_self_nonneg a, mul_self_nonneg b]),
        mul_self_eq_zero.1 (by linarith [mul_self_nonneg a, mul_self_nonneg b])⟩
    · rintro ⟨rfl, rfl⟩
      ring
  ext x
  simp only [Set.mem_union, Set.mem_preimage, Set.mem_compl_iff, Set.mem_singleton_iff, key, not_and_or]

private theorem isOpen_of_fo [TopologicalSpace X] {A : Set X} (h : IsFunctionallyOpen A) : IsOpen A := by
  obtain ⟨g, hg, rfl⟩ := isFunctionallyOpen_iff_exists_real.1 h
  exact isOpen_compl_singleton.preimage hg

/-- Urysohn-type step: a finite open cover of a normal space has a functionally open shrinking. -/
private theorem exists_fo_shrinking [TopologicalSpace X] [NormalSpace X] {k : ℕ} (W : Fin k → Set X) (hWc : IsCover W)
    (hWo : ∀ i, IsOpen (W i)) :
    ∃ W' : Fin k → Set X, IsCover W' ∧ (∀ i, IsFunctionallyOpen (W' i)) ∧ ∀ i, W' i ⊆ W i := by
  have hcov : (univ : Set X) ⊆ ⋃ i, W i := by
    intro x _
    obtain ⟨i, hi⟩ := isCover_iff_forall_exists.1 hWc x
    exact mem_iUnion.2 ⟨i, hi⟩
  obtain ⟨v, hv_sub, _, hv_cl⟩ :=
    exists_subset_iUnion_closure_subset isClosed_univ hWo (fun _ _ => Set.toFinite _) hcov
  have hU : ∀ i, ∃ f : C(X, ℝ), EqOn f 0 (W i)ᶜ ∧ EqOn f 1 (closure (v i)) ∧
      ∀ x, f x ∈ Set.Icc (0 : ℝ) 1 := by
    intro i
    refine exists_continuous_zero_one_of_isClosed (hWo i).isClosed_compl isClosed_closure ?_
    exact Set.disjoint_left.2 fun x hxc hxcl => hxc (hv_cl i hxcl)
  choose f hf0 hf1 _ using hU
  refine ⟨fun i => (f i : X → ℝ) ⁻¹' {0}ᶜ, ?_, ?_, ?_⟩
  · refine isCover_iff_forall_exists.2 fun x => ?_
    obtain ⟨i, hi⟩ := mem_iUnion.1 (hv_sub (mem_univ x))
    refine ⟨i, ?_⟩
    have h1 : f i x = 1 := hf1 i (subset_closure hi)
    show f i x ≠ 0
    rw [h1]
    exact one_ne_zero
  · intro i
    exact isFunctionallyOpen_iff_exists_real.2 ⟨(f i : X → ℝ), (f i).continuous, rfl⟩
  · intro i x hx
    by_contra hxW
    have h0 : f i x = 0 := hf0 i hxW
    simp [h0] at hx

end Helpers

/-- Engelking 7.2.13 (Tychonoff case, with functionally open covers and shrinkings). Let `X` be a Tychonoff space and
`n` a natural number. If every functionally open cover of `X` indexed by `n + 2` elements has a functionally open
shrinking whose members have empty common intersection, then `dim X ≤ n`. -/
theorem dim_le_of_forall_functionallyOpen_shrinking_iInter_eq_empty {X : Type u} [TopologicalSpace X]
    (hX : IsTychonoff X) (n : ℕ)
    (h : ∀ U : Fin (n + 2) → Set X, IsFunctionallyOpenCover U →
      ∃ W : Fin (n + 2) → Set X, IsFunctionallyOpenCover W ∧ IsShrinking U W ∧ ⋂ i, W i = ∅) :
    dim X ≤ ((n : ℤ) : WithTop ℤ) := by
  have _unused := hX
  have hD : DimLE (n : ℤ) X := by
    intro k U hU
    obtain ⟨hUc, hUC⟩ := hU
    obtain ⟨W, hWc, hWs, hWC, hWo⟩ := shrink_core (C := IsFunctionallyOpen) fo_empty
      (fun A B hA hB => fo_inter hA hB) (fun A B hA hB => fo_union hA hB) n
      (fun U' hc hC => by
        obtain ⟨W', hW', hs, he⟩ := h U' (And.intro hc hC)
        obtain ⟨hW'c, hW'C⟩ := hW'
        exact ⟨W', hW'c, hs, hW'C, he⟩) U hUc hUC
    exact ⟨k, W, And.intro hWc hWC, fun t => ⟨t, hWs.2 t⟩, hWo⟩
  exact (dim_le_iff X n).2 hD

/-- Engelking 7.2.13 (normal case, with open covers and shrinkings). Let `X` be a normal space and `n` a natural
number. If every open cover of `X` indexed by `n + 2` elements has an open shrinking whose members have empty common
intersection, then `dim X ≤ n`. -/
theorem dim_le_of_forall_open_shrinking_iInter_eq_empty {X : Type u} [TopologicalSpace X]
    (hX : IsNormalSpace X) (n : ℕ)
    (h : ∀ U : Fin (n + 2) → Set X, IsOpenCover U →
      ∃ W : Fin (n + 2) → Set X, IsOpenCover W ∧ IsShrinking U W ∧ ⋂ i, W i = ∅) :
    dim X ≤ ((n : ℤ) : WithTop ℤ) := by
  obtain ⟨-, hN⟩ := isNormalSpace_iff.1 hX
  have hD : DimLE (n : ℤ) X := by
    intro k U hU
    obtain ⟨hUc, hUC⟩ := hU
    have hUo : ∀ i, IsOpen (U i) := fun i => isOpen_of_fo (hUC i)
    obtain ⟨W, hWc, hWs, hWo, hWord⟩ := shrink_core (C := IsOpen) isOpen_empty
      (fun A B hA hB => hA.inter hB) (fun A B hA hB => hA.union hB) n
      (fun U' hc hC => by
        obtain ⟨W', hW', hs, he⟩ := h U' (And.intro hc hC)
        obtain ⟨hW'c, hW'C⟩ := hW'
        exact ⟨W', hW'c, hs, hW'C, he⟩) U hUc hUo
    obtain ⟨W', hW'c, hW'fo, hW'sub⟩ := exists_fo_shrinking W hWc hWo
    have hW'ord : OrderLE W' (n : ℤ) := orderLE_of_subset hW'sub hWord
    exact ⟨k, W', And.intro hW'c hW'fo, fun t => ⟨t, fun x hx => hWs.2 t (hW'sub t hx)⟩, hW'ord⟩
  exact (dim_le_iff X n).2 hD

end Engelking
