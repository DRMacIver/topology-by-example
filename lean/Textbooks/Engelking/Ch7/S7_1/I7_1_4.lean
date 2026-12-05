import Engelking.Glossary.Ch7
import Engelking.Ch1.S1_5.I1_5_14
open Set Topology
namespace Engelking

universe u

/-! Helpers. The book's argument is written once for an abstract class `𝒞` of sets (functionally
closed sets, or closed sets in a normal space). The class needs closure under finite unions and
intersections, and a separation property giving a real function equal to `0` on one set and `1`
on a disjoint one. -/

/-- The closure properties of a class of sets used in the swelling argument. -/
private structure SwellClass {X : Type u} [TopologicalSpace X] (𝒞 : Set X → Prop) : Prop where
  empty : 𝒞 ∅
  univ : 𝒞 Set.univ
  inter : ∀ A B : Set X, 𝒞 A → 𝒞 B → 𝒞 (A ∩ B)
  union : ∀ A B : Set X, 𝒞 A → 𝒞 B → 𝒞 (A ∪ B)
  le_half : ∀ g : X → ℝ, Continuous g → 𝒞 {x | g x ≤ 1 / 2}
  ge_half : ∀ g : X → ℝ, Continuous g → 𝒞 {x | 1 / 2 ≤ g x}
  sep : ∀ A B : Set X, 𝒞 A → 𝒞 B → Disjoint A B →
    ∃ g : X → ℝ, Continuous g ∧ (∀ x ∈ A, g x = 0) ∧ ∀ x ∈ B, g x = 1

private theorem biInter_mono {X : Type u} {ι : Type*} (M N : ι → Set X) (hMN : ∀ i, M i ⊆ N i)
    (T : Finset ι) : ⋂ i ∈ T, M i ⊆ ⋂ i ∈ T, N i :=
  fun _ hx => Set.mem_iInter₂.2 fun i hi => hMN i (Set.mem_iInter₂.1 hx i hi)

private theorem fc_of_real {X : Type u} [TopologicalSpace X] {A : Set X} {g : X → ℝ}
    (hg : Continuous g) (hA : A = g ⁻¹' {0}) : IsFunctionallyClosed A :=
  isFunctionallyClosed_iff_exists_real.2 ⟨g, hg, hA⟩

/-- The set `{g < 1/2}` is functionally open for continuous real `g`. -/
private theorem isFunctionallyOpen_lt_half {X : Type u} [TopologicalSpace X] {g : X → ℝ}
    (hg : Continuous g) : IsFunctionallyOpen {x | g x < 1 / 2} := by
  rw [isFunctionallyOpen_iff_exists_real]
  refine ⟨fun x => max (1 / 2 - g x) 0, by fun_prop, ?_⟩
  ext x
  simp only [Set.mem_ofPred_eq, Set.mem_preimage, Set.mem_compl_iff, Set.mem_singleton_iff]
  constructor
  · intro h hz
    rw [max_eq_left (by linarith : (0 : ℝ) ≤ 1 / 2 - g x)] at hz
    linarith
  · intro h
    by_contra hc
    push Not at hc
    apply h
    rw [max_eq_right (by linarith : 1 / 2 - g x ≤ 0)]

/-- Functionally closed sets form a `SwellClass`. -/
private theorem swellClass_fc {X : Type u} [TopologicalSpace X] :
    SwellClass (fun A : Set X => IsFunctionallyClosed A) where
  empty := fc_of_real (g := fun _ => 1) continuous_const (by ext x; simp)
  univ := fc_of_real (g := fun _ => 0) continuous_const (by ext x; simp)
  inter := by
    intro A B hA hB
    obtain ⟨g1, hg1, rfl⟩ := isFunctionallyClosed_iff_exists_real.1 hA
    obtain ⟨g2, hg2, rfl⟩ := isFunctionallyClosed_iff_exists_real.1 hB
    refine fc_of_real (g := fun x => g1 x ^ 2 + g2 x ^ 2) (by fun_prop) ?_
    ext x
    simp only [Set.mem_inter_iff, Set.mem_preimage, Set.mem_singleton_iff]
    constructor
    · rintro ⟨h1, h2⟩
      simp [h1, h2]
    · intro h
      have h1 : g1 x ^ 2 = 0 := by nlinarith [sq_nonneg (g1 x), sq_nonneg (g2 x)]
      have h2 : g2 x ^ 2 = 0 := by nlinarith [sq_nonneg (g1 x), sq_nonneg (g2 x)]
      exact ⟨(pow_eq_zero_iff two_ne_zero).1 h1, (pow_eq_zero_iff two_ne_zero).1 h2⟩
  union := by
    intro A B hA hB
    obtain ⟨g1, hg1, rfl⟩ := isFunctionallyClosed_iff_exists_real.1 hA
    obtain ⟨g2, hg2, rfl⟩ := isFunctionallyClosed_iff_exists_real.1 hB
    refine fc_of_real (g := fun x => g1 x * g2 x) (by fun_prop) ?_
    ext x
    simp [mul_eq_zero]
  le_half := fun g hg => fc_of_real (g := fun x => max (g x - 1 / 2) 0) (by fun_prop) (by
    ext x
    simp only [Set.mem_ofPred_eq, Set.mem_preimage, Set.mem_singleton_iff]
    constructor
    · intro h
      rw [max_eq_right (by linarith : g x - 1 / 2 ≤ 0)]
    · intro h
      by_contra hc
      push Not at hc
      rw [max_eq_left (by linarith : (0 : ℝ) ≤ g x - 1 / 2)] at h
      linarith)
  ge_half := fun g hg => fc_of_real (g := fun x => max (1 / 2 - g x) 0) (by fun_prop) (by
    ext x
    simp only [Set.mem_ofPred_eq, Set.mem_preimage, Set.mem_singleton_iff]
    constructor
    · intro h
      rw [max_eq_right (by linarith : 1 / 2 - g x ≤ 0)]
    · intro h
      by_contra hc
      push Not at hc
      rw [max_eq_left (by linarith : (0 : ℝ) ≤ 1 / 2 - g x)] at h
      linarith)
  sep := by
    intro A B hA hB hd
    obtain ⟨f, hf, hA', hB'⟩ :=
      exists_continuous_zero_set_eq_A_one_set_eq_B hA hB (Set.disjoint_iff_inter_eq_empty.1 hd)
    refine ⟨fun x => (f x : ℝ), continuous_subtype_val.comp hf, ?_, ?_⟩
    · intro x hx
      rw [hA'] at hx
      simp only [Set.mem_preimage, Set.mem_singleton_iff] at hx
      simp [hx]
    · intro x hx
      rw [hB'] at hx
      simp only [Set.mem_preimage, Set.mem_singleton_iff] at hx
      simp [hx]

/-- Closed sets of a normal space form a `SwellClass`. -/
private theorem swellClass_closed {X : Type u} [TopologicalSpace X] [NormalSpace X] :
    SwellClass (fun A : Set X => IsClosed A) where
  empty := isClosed_empty
  univ := isClosed_univ
  inter := fun _ _ hA hB => hA.inter hB
  union := fun _ _ hA hB => hA.union hB
  le_half := fun g hg => isClosed_le hg continuous_const
  ge_half := fun g hg => isClosed_le continuous_const hg
  sep := fun A B hA hB hd => by
    obtain ⟨f, h0, h1, -⟩ := exists_continuous_zero_one_of_isClosed hA hB hd
    exact ⟨f, f.continuous, fun x hx => h0 hx, fun x hx => h1 hx⟩

/-- The first half of 7.1.4 for an abstract class: a swelling by sets `{g < 1/2}`. -/
private theorem swelling_core {X : Type u} [TopologicalSpace X] {𝒞 : Set X → Prop}
    (h : SwellClass 𝒞) {k : ℕ} (F : Fin k → Set X) (hF : ∀ i, 𝒞 (F i)) :
    ∃ U : Fin k → Set X, IsSwelling F U ∧
      ∀ i, ∃ g : X → ℝ, Continuous g ∧ U i = {x | g x < 1 / 2} := by
  classical
  have hfin_inter : ∀ (K : Fin k → Set X), (∀ i, 𝒞 (K i)) →
      ∀ T : Finset (Fin k), 𝒞 (⋂ i ∈ T, K i) := by
    intro K hK T
    induction T using Finset.induction_on with
    | empty => simpa using h.univ
    | @insert a T _ ih =>
      rw [Finset.set_biInter_insert]
      exact h.inter _ _ (hK a) ih
  have hfin_union : ∀ (s : Finset (Finset (Fin k))) (A : Finset (Fin k) → Set X),
      (∀ T, 𝒞 (A T)) → 𝒞 (⋃ T ∈ s, A T) := by
    intro s A hA
    induction s using Finset.induction_on with
    | empty => simpa using h.empty
    | @insert a s _ ih =>
      rw [Finset.set_biUnion_insert]
      exact h.union _ _ (hA a) ih
  -- Invariant: after processing the indices in `P`, the sets `K i` form a swelling of `F`,
  -- processed sets are `{g ≤ 1/2}` with `g = 0` on `F i`, and unprocessed sets are `F i`.
  have key : ∀ P : Finset (Fin k), ∃ K : Fin k → Set X, (∀ i, 𝒞 (K i)) ∧
      (∀ i, i ∉ P → K i = F i) ∧
      (∀ i ∈ P, ∃ g : X → ℝ, Continuous g ∧ K i = {x | g x ≤ 1 / 2} ∧ ∀ x ∈ F i, g x = 0) ∧
      IsSwelling F K := by
    intro P
    induction P using Finset.induction_on with
    | empty =>
      refine ⟨F, hF, fun _ _ => rfl, fun i hi => absurd hi (Finset.notMem_empty i), ?_⟩
      unfold IsSwelling
      exact ⟨fun _ => subset_rfl, fun T => Iff.rfl⟩
    | @insert p P hp ih =>
      obtain ⟨K, hK, hKF, hKg, hKs⟩ := ih
      unfold IsSwelling at hKs
      -- the union of the intersections of `K` that miss `F p`
      obtain ⟨S, hSc, hSsub, hSdisj⟩ : ∃ S : Set X, 𝒞 S ∧
          (∀ T : Finset (Fin k), (⋂ i ∈ T, K i) ∩ F p = ∅ → ⋂ i ∈ T, K i ⊆ S) ∧
          ∀ x ∈ S, x ∉ F p := by
        refine ⟨⋃ T ∈ Finset.univ.filter (fun T : Finset (Fin k) => (⋂ i ∈ T, K i) ∩ F p = ∅),
          (⋂ i ∈ T, K i), hfin_union _ _ (fun T => hfin_inter K hK T), ?_, ?_⟩
        · intro T hT x hx
          exact Set.mem_iUnion₂.2 ⟨T, Finset.mem_filter.2 ⟨Finset.mem_univ T, hT⟩, hx⟩
        · intro x hx hxF
          obtain ⟨T, hT, hxT⟩ := Set.mem_iUnion₂.1 hx
          have hT' := (Finset.mem_filter.1 hT).2
          have hmem : x ∈ (⋂ i ∈ T, K i) ∩ F p := ⟨hxT, hxF⟩
          rw [hT'] at hmem
          exact Set.notMem_empty x hmem
      -- Urysohn function: `0` on `F p`, `1` on `S`
      obtain ⟨g, hgc, hg0, hg1⟩ := h.sep (F p) S (hF p) hSc
        (Set.disjoint_left.2 fun x hxF hxS => hSdisj x hxS hxF)
      set Kp : Set X := {x | g x ≤ 1 / 2} with hKp_def
      have hKp_mem : 𝒞 Kp := h.le_half g hgc
      have hFKp : ∀ x ∈ F p, x ∈ Kp := fun x hx => by
        show g x ≤ 1 / 2
        rw [hg0 x hx]
        norm_num
      have hcongr : ∀ T' : Finset (Fin k), (∀ i ∈ T', i ≠ p) →
          ⋂ i ∈ T', Function.update K p Kp i = ⋂ i ∈ T', K i := by
        intro T' hT'
        ext x
        simp only [Set.mem_iInter₂]
        exact ⟨fun H i hi => by
            have := H i hi
            rwa [Function.update_of_ne (hT' i hi)] at this,
          fun H i hi => by
            rw [Function.update_of_ne (hT' i hi)]
            exact H i hi⟩
      have hsplit : ∀ (T : Finset (Fin k)) (p : Fin k), p ∈ T →
          ∀ M : Fin k → Set X, ⋂ i ∈ T, M i = M p ∩ ⋂ i ∈ T.erase p, M i := by
        intro T p hpT M
        conv_lhs => rw [← Finset.insert_erase hpT]
        rw [Finset.set_biInter_insert]
      refine ⟨Function.update K p Kp, ?_, ?_, ?_, ?_⟩
      · intro i
        rcases eq_or_ne i p with rfl | hi
        · rw [Function.update_self]
          exact hKp_mem
        · rw [Function.update_of_ne hi]
          exact hK i
      · intro i hi
        have hip : i ≠ p := fun h' => hi (by rw [h']; exact Finset.mem_insert_self p P)
        rw [Function.update_of_ne hip]
        exact hKF i (fun h' => hi (Finset.mem_insert_of_mem h'))
      · intro i hi
        rcases Finset.mem_insert.1 hi with rfl | hiP
        · rw [Function.update_self]
          exact ⟨g, hgc, rfl, hg0⟩
        · have hip : i ≠ p := fun h' => hp (by rw [← h']; exact hiP)
          rw [Function.update_of_ne hip]
          exact hKg i hiP
      · unfold IsSwelling
        refine ⟨fun i => ?_, fun T => ?_⟩
        · by_cases hi : i = p
          · rw [hi, Function.update_self]
            exact fun x hx => hFKp x hx
          · rw [Function.update_of_ne hi]
            exact hKs.1 i
        · by_cases hpT : p ∈ T
          · have hA := hKs.2 T
            rw [hsplit T p hpT F, hsplit T p hpT K, hKF p hp] at hA
            rw [hsplit T p hpT F, hsplit T p hpT (Function.update K p Kp), Function.update_self,
              hcongr (T.erase p) (fun i hi => Finset.ne_of_mem_erase hi), hA]
            constructor
            · intro hFA
              refine Set.subset_empty_iff.1 (fun x hx => ?_)
              have hxS : x ∈ S := hSsub (T.erase p) (by rw [Set.inter_comm]; exact hFA) hx.2
              have h1 : g x = 1 := hg1 x hxS
              have h2 : g x ≤ 1 / 2 := hx.1
              exact False.elim (by linarith)
            · intro hKA
              exact Set.subset_empty_iff.1 (fun x hx => hKA.subset ⟨hFKp x hx.1, hx.2⟩)
          · rw [hcongr T (fun i hi h' => hpT (by rw [← h']; exact hi))]
            exact hKs.2 T
  obtain ⟨K, -, hKF, hKg, hKs⟩ := key Finset.univ
  unfold IsSwelling at hKs
  choose g hgc hgK hg0 using fun i => hKg i (Finset.mem_univ i)
  have hUK : ∀ i, {x | g i x < 1 / 2} ⊆ K i := fun i x (hx : g i x < 1 / 2) => by
    rw [hgK i]
    show g i x ≤ 1 / 2
    exact le_of_lt hx
  have hFU : ∀ i, F i ⊆ {x | g i x < 1 / 2} := fun i x hx => by
    show g i x < 1 / 2
    rw [hg0 i x hx]
    norm_num
  refine ⟨fun i => {x | g i x < 1 / 2}, ⟨hFU, fun T => ⟨fun h1 => ?_, fun h2 => ?_⟩⟩,
    fun i => ⟨g i, hgc i, rfl⟩⟩
  · exact Set.subset_empty_iff.1 ((biInter_mono _ _ hUK T).trans ((hKs.2 T).1 h1).subset)
  · exact Set.subset_empty_iff.1 ((biInter_mono _ _ hFU T).trans h2.subset)

/-- The second half of 7.1.4 for an abstract class: shrink the swelling inside the given open sets. -/
private theorem swelling_closure {X : Type u} [TopologicalSpace X] {𝒞 : Set X → Prop}
    (h : SwellClass 𝒞) {k : ℕ} (F V : Fin k → Set X) (hF : ∀ i, 𝒞 (F i))
    (hV : ∀ i, 𝒞 (V i)ᶜ) (hFV : ∀ i, F i ⊆ V i) (U : Fin k → Set X) (hU : IsSwelling F U)
    (hUg : ∀ i, ∃ g : X → ℝ, Continuous g ∧ U i = {x | g x < 1 / 2}) :
    ∃ U' : Fin k → Set X, IsSwelling F U' ∧
      (∀ i, ∃ g : X → ℝ, Continuous g ∧ U' i = {x | g x < 1 / 2}) ∧
      ∀ i, closure (U' i) ⊆ V i := by
  unfold IsSwelling at hU
  choose gU hgUc hgUe using hUg
  have hB : ∀ i, 𝒞 (U i ∩ V i)ᶜ := by
    intro i
    rw [compl_inter]
    refine h.union _ _ ?_ (hV i)
    have hc : (U i)ᶜ = {x | 1 / 2 ≤ gU i x} := by
      rw [hgUe i]
      ext x
      simp
    rw [hc]
    exact h.ge_half _ (hgUc i)
  have hsep : ∀ i, ∃ g : X → ℝ, Continuous g ∧ (∀ x ∈ F i, g x = 0) ∧
      ∀ x ∈ (U i ∩ V i)ᶜ, g x = 1 :=
    fun i => h.sep (F i) _ (hF i) (hB i)
      (Set.disjoint_left.2 fun x hxF hxB => hxB ⟨hU.1 i hxF, hFV i hxF⟩)
  choose g hgc hg0 hg1 using hsep
  have hsub : ∀ i, {x | g i x < 1 / 2} ⊆ U i := by
    intro i x hx
    by_contra hc
    have hxB : x ∈ (U i ∩ V i)ᶜ := fun hUV => hc hUV.1
    have h1 : g i x = 1 := hg1 i x hxB
    have h2 : g i x < 1 / 2 := hx
    linarith
  have hFnew : ∀ i, F i ⊆ {x | g i x < 1 / 2} := fun i x hx => by
    show g i x < 1 / 2
    rw [hg0 i x hx]
    norm_num
  refine ⟨fun i => {x | g i x < 1 / 2}, ⟨hFnew, fun T => ⟨fun h1 => ?_, fun h2 => ?_⟩⟩,
    fun i => ⟨g i, hgc i, rfl⟩, fun i => ?_⟩
  · exact Set.subset_empty_iff.1 ((biInter_mono _ _ hsub T).trans ((hU.2 T).1 h1).subset)
  · exact Set.subset_empty_iff.1 ((biInter_mono _ _ hFnew T).trans h2.subset)
  · have hcl : closure {x | g i x < 1 / 2} ⊆ {x | g i x ≤ 1 / 2} :=
      closure_minimal (fun x hx => by
        show g i x ≤ 1 / 2
        have h' : g i x < 1 / 2 := hx
        exact le_of_lt h') (isClosed_le (hgc i) continuous_const)
    refine hcl.trans ?_
    intro x hx
    by_contra hc
    have hxB : x ∈ (U i ∩ V i)ᶜ := fun hUV => hc hUV.2
    have h1 : g i x = 1 := hg1 i x hxB
    have h2 : g i x ≤ 1 / 2 := hx
    linarith

/-- Engelking 7.1.4. In a topological space, every finite family of functionally closed sets has a
swelling consisting of functionally open sets. -/
theorem exists_swelling_isFunctionallyOpen_of_isFunctionallyClosed {X : Type u} [TopologicalSpace X]
    {k : ℕ} (F : Fin k → Set X) (hF : ∀ i, IsFunctionallyClosed (F i)) :
    ∃ U : Fin k → Set X, IsSwelling F U ∧ ∀ i, IsFunctionallyOpen (U i) := by
  obtain ⟨U, hU, hUg⟩ := swelling_core swellClass_fc F hF
  refine ⟨U, hU, fun i => ?_⟩
  obtain ⟨g, hg, hUi⟩ := hUg i
  rw [hUi]
  exact isFunctionallyOpen_lt_half hg

/-- Engelking 7.1.4. In a normal space, every finite family of closed sets has a swelling consisting
of functionally open sets. -/
theorem exists_swelling_isFunctionallyOpen_of_isClosed_of_isNormalSpace {X : Type u}
    [TopologicalSpace X] (hX : IsNormalSpace X) {k : ℕ} (F : Fin k → Set X)
    (hF : ∀ i, IsClosed (F i)) :
    ∃ U : Fin k → Set X, IsSwelling F U ∧ ∀ i, IsFunctionallyOpen (U i) := by
  have : NormalSpace X := (isNormalSpace_iff.1 hX).2
  obtain ⟨U, hU, hUg⟩ := swelling_core (swellClass_closed (X := X)) F hF
  refine ⟨U, hU, fun i => ?_⟩
  obtain ⟨g, hg, hUi⟩ := hUg i
  rw [hUi]
  exact isFunctionallyOpen_lt_half hg

/-- Engelking 7.1.4. In a topological space, given a finite family of functionally closed sets and a
finite family of functionally open sets each containing the corresponding closed set, some swelling
of the first family consists of functionally open sets whose closures lie in the second family. -/
theorem exists_swelling_isFunctionallyOpen_closure_subset_of_isFunctionallyClosed {X : Type u}
    [TopologicalSpace X] {k : ℕ} (F V : Fin k → Set X) (hF : ∀ i, IsFunctionallyClosed (F i))
    (hV : ∀ i, IsFunctionallyOpen (V i)) (hFV : ∀ i, F i ⊆ V i) :
    ∃ U : Fin k → Set X, IsSwelling F U ∧ (∀ i, IsFunctionallyOpen (U i)) ∧
      ∀ i, closure (U i) ⊆ V i := by
  obtain ⟨U, hU, hUg⟩ := swelling_core swellClass_fc F hF
  obtain ⟨U', hU', hUg', hcl⟩ :=
    swelling_closure swellClass_fc F V hF hV hFV U hU hUg
  refine ⟨U', hU', fun i => ?_, hcl⟩
  obtain ⟨g, hg, hUi⟩ := hUg' i
  rw [hUi]
  exact isFunctionallyOpen_lt_half hg

/-- Engelking 7.1.4. In a normal space, given a finite family of closed sets and a finite family of
open sets each containing the corresponding closed set, some swelling of the first family consists
of functionally open sets whose closures lie in the second family. -/
theorem exists_swelling_isFunctionallyOpen_closure_subset_of_isClosed_of_isNormalSpace {X : Type u}
    [TopologicalSpace X] (hX : IsNormalSpace X) {k : ℕ} (F V : Fin k → Set X)
    (hF : ∀ i, IsClosed (F i)) (hV : ∀ i, IsOpen (V i)) (hFV : ∀ i, F i ⊆ V i) :
    ∃ U : Fin k → Set X, IsSwelling F U ∧ (∀ i, IsFunctionallyOpen (U i)) ∧
      ∀ i, closure (U i) ⊆ V i := by
  have : NormalSpace X := (isNormalSpace_iff.1 hX).2
  obtain ⟨U, hU, hUg⟩ := swelling_core (swellClass_closed (X := X)) F hF
  have hVc : ∀ i, IsClosed (V i)ᶜ := fun i => (hV i).isClosed_compl
  obtain ⟨U', hU', hUg', hcl⟩ :=
    swelling_closure (swellClass_closed (X := X)) F V hF hVc hFV U hU hUg
  refine ⟨U', hU', fun i => ?_, hcl⟩
  obtain ⟨g, hg, hUi⟩ := hUg' i
  rw [hUi]
  exact isFunctionallyOpen_lt_half hg

end Engelking
