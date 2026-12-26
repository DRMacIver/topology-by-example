/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DistributivityCompactum
import all TopologyByExample.Theorems.DistributivityCompactum

/-!
# Compacta which are not sequentially compact when there are no long towers

Suppose that no strictly almost decreasing sequence of infinite sets of naturals of length `𝔥` is
without an infinite pseudo-intersection, and that `2 ^ κ ≤ 𝔠` for `κ < 𝔥`. Then some compact
Hausdorff space of size at most `𝔠` is not sequentially compact.

Choose dense open families `G i`, `i < 𝔥`, without a common member, and by recursion a maximal
almost disjoint family `M i ⊆ G i` whose members are each almost contained in, and much smaller
than, a member of every earlier `M j`. The space is the closure of the naturals in the Cantor cube
indexed by the pairs of an index `i` and a set. A further point picks at most one member of each
`M i`. If it picks a member of `M i`, then it also picks the earlier sets almost containing it. So
its choices form an almost decreasing sequence along an initial segment of the indices. If the
segment is full the choices form a tower, since a common pseudo-intersection would belong to
every `G i`. It therefore suffices to bound the number of such towers by `𝔠`. An infinite set
which is not in `G i` is divided by a member of `M i`, and does not converge.

This file was written by Claude (Anthropic's AI model) and extended by Codex
(OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Cardinal Filter Set Topology

namespace TopologyByExample

/-- There is a tower, that is, a strictly almost decreasing sequence of infinite sets of naturals
without an infinite pseudo-intersection, whose length is the initial ordinal of `κ`. -/
@[expose] def ExistsTowerOfLength (κ : Cardinal.{0}) : Prop :=
  ∃ T : κ.ord.ToType → Set ℕ, IsTower T

namespace CardinalCharacteristics

/-- The sets whose image under an injection belongs to a dense open family form a dense open
family. -/
private theorem DenseOpenFamily.preimage {G : Set (Set ℕ)} (hG : DenseOpenFamily G) {φ : ℕ → ℕ}
    (hφ : Function.Injective φ) : DenseOpenFamily {A | φ '' A ∈ G} := by
  refine ⟨fun A hA ↦ .of_image φ (hG.1 _ hA), fun A hA B hB hBA ↦ ?_, fun Y hY ↦ ?_⟩
  · refine hG.2.1 _ hA _ (hB.image hφ.injOn) (almostSubset_iff.mpr ?_)
    rw [← image_sdiff hφ]
    exact (almostSubset_iff.mp hBA).image φ
  · obtain ⟨D, hD, hDY⟩ := hG.2.2 _ (hY.image hφ.injOn)
    have hDφ : φ '' (φ ⁻¹' D) = D :=
      image_preimage_eq_of_subset (hDY.trans (image_subset_range _ _))
    refine ⟨φ ⁻¹' D, by simpa only [mem_ofPred_eq, hDφ] using hD, fun x hx ↦ ?_⟩
    obtain ⟨y, hy, hyx⟩ := hDY hx
    exact hφ hyx ▸ hy

/-- There are `𝔥` dense open families without a common member. -/
private theorem exists_shattering : ∃ G : distributivityNumber.ord.ToType → Set (Set ℕ),
    (∀ i, DenseOpenFamily (G i)) ∧ ∀ A : Set ℕ, A.Infinite → ∃ i, A ∉ G i := by
  obtain ⟨C, hC, ⟨Y, hY, hno⟩, hc⟩ := exists_distributivityNumber
  let φ := Nat.nth (· ∈ Y)
  have hφ : StrictMono φ := Nat.nth_strictMono hY
  obtain ⟨e⟩ : Nonempty (distributivityNumber.ord.ToType ≃ C) :=
    Cardinal.eq.mp ((mk_ord_toType _).trans hc.symm)
  refine ⟨fun i ↦ {A | φ '' A ∈ (e i).val},
    fun i ↦ (hC _ (e i).property).preimage hφ.injective, fun A hA ↦ ?_⟩
  obtain ⟨G, hG, hn⟩ := hno (φ '' A)
    (by rintro _ ⟨n, -, rfl⟩; exact Nat.nth_mem_of_infinite hY n) (hA.image hφ.injective.injOn)
  exact ⟨e.symm ⟨G, hG⟩, by simpa using hn⟩

/-- Fewer than `𝔥` dense open families intersect in a dense open family. -/
private theorem denseOpenFamily_iInter {J : Type} (hJ : #J < distributivityNumber)
    {G : J → Set (Set ℕ)} (hG : ∀ j, DenseOpenFamily (G j)) :
    DenseOpenFamily {A | A.Infinite ∧ ∀ j, A ∈ G j} := by
  refine ⟨fun A hA ↦ hA.1, fun A hA B hB hBA ↦ ⟨hB, fun j ↦ (hG j).2.1 A (hA.2 j) B hB hBA⟩,
    fun Y hY ↦ ?_⟩
  by_contra! hn
  refine (mk_range_le.trans_lt hJ : #(range G) < _).not_ge (csInf_le' ⟨range G,
    forall_mem_range.mpr hG, ⟨Y, hY, fun A hA hAinf ↦ ?_⟩, rfl⟩)
  by_contra! hall
  exact hn A ⟨hAinf, fun j ↦ hall _ ⟨j, rfl⟩⟩ hA

/-- The sets almost contained in, and much smaller than, a member of a maximal almost disjoint
family form a dense open family. -/
private theorem denseOpenFamily_refine {M : Set (Set ℕ)}
    (hM : ∀ C : Set ℕ, C.Infinite → ∃ A ∈ M, (C ∩ A).Infinite) :
    DenseOpenFamily {A | A.Infinite ∧ ∃ B ∈ M, A ⊆* B ∧ (B \ A).Infinite} := by
  refine ⟨fun A hA ↦ hA.1, ?_, fun Y hY ↦ ?_⟩
  · rintro A ⟨-, B, hB, hAB, hBA⟩ D hD hDA
    refine ⟨hD, B, hB, hDA.trans hAB, (hBA.sdiff hDA).mono ?_⟩
    exact fun n hn ↦ ⟨hn.1.1, fun h ↦ hn.2 ⟨h, hn.1.2⟩⟩
  · obtain ⟨B, hB, hYB⟩ := hM Y hY
    obtain ⟨A, hA, hAinf, hd⟩ := exists_infinite_subset_infinite_sdiff hYB
    refine ⟨A, ⟨hAinf, B, hB, almostSubset_of_subset (hA.trans inter_subset_right), ?_⟩,
      hA.trans inter_subset_left⟩
    exact hd.mono (sdiff_subset_sdiff_left inter_subset_right)

/-- Maximal almost disjoint families of length `𝔥`, each refining the earlier ones, such that every
infinite set is divided. -/
private theorem exists_matrix : ∃ (G M : distributivityNumber.ord.ToType → Set (Set ℕ)),
    (∀ i, DenseOpenFamily (G i)) ∧ (∀ A : Set ℕ, A.Infinite → ∃ i, A ∉ G i) ∧
      (∀ i, M i ⊆ G i) ∧ (∀ i, ∀ A ∈ M i, ∀ B ∈ M i, A ≠ B → (A ∩ B).Finite) ∧
        (∀ i, ∀ C : Set ℕ, C.Infinite → ∃ A ∈ M i, (C ∩ A).Infinite) ∧
          ∀ i j, j < i → ∀ A ∈ M i, ∃ B ∈ M j, A ⊆* B ∧ (B \ A).Infinite := by
  classical
  obtain ⟨G, hG, hno⟩ := exists_shattering
  let ι := distributivityNumber.ord.ToType
  let P (i : ι) (old : ∀ j, j < i → Set (Set ℕ)) (M : Set (Set ℕ)) : Prop :=
    (∀ j hj, ∀ C : Set ℕ, C.Infinite → ∃ A ∈ old j hj, (C ∩ A).Infinite) →
      M ⊆ G i ∧ (∀ A ∈ M, ∀ B ∈ M, A ≠ B → (A ∩ B).Finite) ∧
        (∀ C : Set ℕ, C.Infinite → ∃ A ∈ M, (C ∩ A).Infinite) ∧
          ∀ j hj, ∀ A ∈ M, ∃ B ∈ old j hj, A ⊆* B ∧ (B \ A).Infinite
  have hP (i old) : ∃ M, P i old M := by
    by_cases h : ∀ j hj, ∀ C : Set ℕ, C.Infinite → ∃ A ∈ old j hj, (C ∩ A).Infinite
    · have hcard : #(Option (Iio i)) < distributivityNumber := by
        rw [mk_option]
        refine add_lt_of_lt aleph0_lt_distributivityNumber.le ?_
          (one_lt_aleph0.trans aleph0_lt_distributivityNumber)
        simpa only [ι, mk_ord_toType] using mk_Iio_lt i (by simp [ι])
      obtain ⟨M, hMG, hMd, hMi⟩ := exists_maximal_almostDisjoint (denseOpenFamily_iInter hcard
        (G := fun o ↦ o.elim (G i) fun j ↦
          {A | A.Infinite ∧ ∃ B ∈ old j.val j.property, A ⊆* B ∧ (B \ A).Infinite}) (by
        rintro (_ | j)
        · exact hG i
        · exact denseOpenFamily_refine (h j.val j.property)))
      exact ⟨M, fun _ ↦ ⟨fun A hA ↦ (hMG hA).2 none, hMd, hMi,
        fun j hj A hA ↦ ((hMG hA).2 (some ⟨j, hj⟩)).2⟩⟩
    · exact ⟨∅, fun h' ↦ (h h').elim⟩
  choose step hstep using hP
  let M : ι → Set (Set ℕ) := wellFounded_lt.fix step
  have hM (i : ι) : P i (fun j _ ↦ M j) (M i) := by
    have : M i = step i fun j _ ↦ M j := WellFounded.fix_eq _ _ _
    rw [this]
    exact hstep i _
  have hmax (i : ι) : ∀ C : Set ℕ, C.Infinite → ∃ A ∈ M i, (C ∩ A).Infinite := by
    induction i using WellFoundedLT.induction with
    | ind i ih => exact (hM i ih).2.2.1
  have h (i : ι) := hM i fun j _ ↦ hmax j
  exact ⟨G, M, hG, hno, fun i ↦ (h i).1, fun i ↦ (h i).2.1, hmax, fun i ↦ (h i).2.2.2⟩

end CardinalCharacteristics

open CardinalCharacteristics

/-- If each refining matrix of almost disjoint families of height `𝔥` has at most `𝔠` branches
forming towers, and `2 ^ κ ≤ 𝔠` below `𝔥`, then a compactum of size at most `𝔠` need not be
sequentially compact. -/
theorem exists_compactum_of_few_tower_branches
    (hT : ∀ M : distributivityNumber.ord.ToType → Set (Set ℕ),
      (∀ i, ∀ A ∈ M i, ∀ B ∈ M i, A ≠ B → (A ∩ B).Finite) →
      (∀ i j, j < i → ∀ A ∈ M i, ∃ B ∈ M j, A ⊆* B ∧ (B \ A).Infinite) →
      #{T | IsTower T ∧ ∀ i, T i ∈ M i} ≤ 𝔠)
    (hpow : ∀ κ < distributivityNumber, 2 ^ κ ≤ 𝔠) :
    ∃ (X : Type) (_ : TopologicalSpace X), CompactSpace X ∧ T2Space X ∧ #X ≤ 𝔠 ∧
      ¬SeqCompactSpace X := by
  classical
  obtain ⟨G, M, hG, hno, hMG, hMd, hMi, hMr⟩ := exists_matrix
  let ι := distributivityNumber.ord.ToType
  let N := ι × Set ℕ
  let e (n : ℕ) : N → Bool := fun s ↦ decide (s.2 ∈ M s.1 ∧ n ∈ s.2)
  let K : Set (N → Bool) := closure (range e)
  have hK : IsClosed K := isClosed_closure
  have hopen (s : N) (b : Bool) : IsOpen {x : N → Bool | x s = b} :=
    (isOpen_discrete ({b} : Set Bool)).preimage (continuous_apply (A := fun _ : N ↦ Bool) s)
  -- An open set containing finitely many of the points `e n` contains no other point of `K`.
  have hfin {U : Set (N → Bool)} (hU : IsOpen U) (h : {n | e n ∈ U}.Finite) :
      U ∩ K ⊆ range e := by
    refine (hU.inter_closure.trans (closure_mono ?_)).trans
      ((h.image e).isClosed.closure_eq.trans_subset (image_subset_range _ _))
    rintro _ ⟨hx, n, rfl⟩
    exact ⟨n, hx, rfl⟩
  have hmem {x : N → Bool} (hx : x ∈ K) {i : ι} {A : Set ℕ} (h : x (i, A) = true) : A ∈ M i := by
    by_contra hA
    obtain ⟨_, hy, n, rfl⟩ := mem_closure_iff.mp hx _ (hopen (i, A) true) h
    exact hA (of_decide_eq_true hy).1
  have hunique {x : N → Bool} (hx : x ∈ K \ range e) {i : ι} {A B : Set ℕ}
      (hA : x (i, A) = true) (hB : x (i, B) = true) : A = B := by
    by_contra hne
    refine hx.2 (hfin ((hopen (i, A) true).inter (hopen (i, B) true)) ?_ ⟨⟨hA, hB⟩, hx.1⟩)
    refine (hMd i A (hmem hx.1 hA) B (hmem hx.1 hB) hne).subset fun n hn ↦ ?_
    exact ⟨(of_decide_eq_true hn.1).2, (of_decide_eq_true hn.2).2⟩
  -- A further point which picks a set picks the earlier sets almost containing it.
  have hdown {x : N → Bool} (hx : x ∈ K \ range e) {i j : ι} (hij : j < i) {A : Set ℕ}
      (hA : x (i, A) = true) : ∃ B, x (j, B) = true ∧ A ⊆* B ∧ (B \ A).Infinite := by
    obtain ⟨B, hB, hAB, hBA⟩ := hMr i j hij A (hmem hx.1 hA)
    refine ⟨B, by_contra fun hn ↦ ?_, hAB, hBA⟩
    rw [Bool.not_eq_true] at hn
    refine hx.2 (hfin ((hopen (i, A) true).inter (hopen (j, B) false)) ?_ ⟨⟨hA, hn⟩, hx.1⟩)
    refine (almostSubset_iff.mp hAB).subset fun n hn ↦ ?_
    exact ⟨(of_decide_eq_true hn.1).2, fun h ↦ of_decide_eq_false hn.2 ⟨hB, h⟩⟩
  let full := {x ∈ K \ range e | ∀ i : ι, ∃ A, x (i, A) = true}
  have hfull (x : full) : ∃ T, (IsTower T ∧ ∀ i, T i ∈ M i) ∧
      ∀ i, x.val (i, T i) = true := by
    choose T hT' using x.property.2
    have hx := x.property.1
    have hmem' (i) := hmem hx.1 (hT' i)
    have hlt (i j : ι) (hij : i < j) : T j ⊆* T i ∧ (T i \ T j).Infinite := by
      obtain ⟨B, hB, h⟩ := hdown hx hij (hT' j)
      rwa [hunique hx (hT' i) hB]
    refine ⟨T, ⟨⟨fun i ↦ (hG i).1 _ (hMG i (hmem' i)), fun i j hij ↦ ?_,
      fun i j hij ↦ (hlt i j hij).2, fun P hP ↦ ?_⟩, hmem'⟩, hT'⟩
    · rcases hij.eq_or_lt with rfl | hij
      · exact almostSubset_of_subset subset_rfl
      · exact (hlt i j hij).1
    · obtain ⟨i, hi⟩ := hno P hP
      exact ⟨i, fun h ↦ hi ((hG i).2.1 _ (hMG i (hmem' i)) P hP h)⟩
  have hfullCard : #full ≤ 𝔠 := by
    choose T hTM hx using hfull
    refine le_trans (mk_le_of_injective (f := fun x ↦ ⟨T x, hTM x⟩) ?_) (hT M hMd hMr)
    intro x y he
    have he' : T x = T y := congrArg Subtype.val he
    have iff (z : full) (s : N) : z.val s = true ↔ s.2 = T z s.1 :=
      ⟨fun h ↦ hunique z.property.1 h (hx z s.1), fun h ↦ by
        rw [← Prod.mk.eta (p := s), h]
        exact hx z s.1⟩
    exact Subtype.ext (funext fun s ↦ Bool.eq_iff_iff.mpr (by rw [iff, iff, he']))
  let short := (K \ range e) \ full
  have hlast (x : short) : ∃ i : ι, ∀ A, x.val (i, A) = false := by
    by_contra! hall
    simp only [ne_eq, Bool.not_eq_false] at hall
    exact x.property.2 ⟨x.property.1, hall⟩
  have h𝔥 : distributivityNumber ≤ 𝔠 :=
    distributivityNumber_le_splittingNumber.trans splittingNumber_le_continuum
  refine ⟨K, inferInstance, isCompact_iff_compactSpace.mp hK.isCompact, inferInstance, ?_,
    fun hseq ↦ ?_⟩
  · choose top htop using hlast
    let code (x : short) : Σ i : ι, Iio i → Option (Set ℕ) :=
      ⟨top x, fun j ↦ if h : ∃ A, x.val (j.val, A) = true then some h.choose else none⟩
    have hcode (x : short) (i : ι) (A : Set ℕ) :
        x.val (i, A) = true ↔ ∃ h : i < (code x).1, (code x).2 ⟨i, h⟩ = some A := by
      constructor
      · intro hA
        have h : i < top x := by
          by_contra! hle
          rcases hle.eq_or_lt with heq | hlt
          · rw [← heq, htop x A] at hA
            exact Bool.false_ne_true hA
          · obtain ⟨B, hB, -⟩ := hdown x.property.1 hlt hA
            rw [htop x B] at hB
            exact Bool.false_ne_true hB
        have hex : ∃ A, x.val (i, A) = true := ⟨A, hA⟩
        refine ⟨h, ?_⟩
        simp only [code, hex, ↓reduceDIte, Option.some_inj]
        exact hunique x.property.1 hex.choose_spec hA
      · rintro ⟨h, hA⟩
        by_cases hex : ∃ A, x.val (i, A) = true
        · simp only [code, hex, ↓reduceDIte, Option.some_inj] at hA
          exact hA ▸ hex.choose_spec
        · simp only [code, hex, ↓reduceDIte, reduceCtorEq] at hA
    have hinj : Function.Injective code := by
      intro x y hxy
      refine Subtype.ext (funext fun s ↦ Bool.eq_iff_iff.mpr ?_)
      rw [hcode x s.1 s.2, hcode y s.1 s.2, hxy]
    have hfun (i : ι) : #(Iio i → Option (Set ℕ)) ≤ 𝔠 := by
      have hi : #(Iio i) < distributivityNumber := by
        simpa only [ι, mk_ord_toType] using mk_Iio_lt i (by simp [ι])
      have hmax : max ℵ₀ #(Iio i) < distributivityNumber :=
        max_lt aleph0_lt_distributivityNumber hi
      rw [mk_arrow, lift_id, lift_id, mk_option, mk_set, mk_nat, two_power_aleph0,
        add_one_eq aleph0_le_continuum, ← two_power_aleph0, ← power_mul]
      refine le_trans (power_le_power_left two_ne_zero ?_) (hpow _ hmax)
      exact mul_le_max_of_aleph0_le_left le_rfl
    have h1 : #↥short ≤ 𝔠 := by
      refine (mk_le_of_injective hinj).trans ?_
      rw [mk_sigma]
      refine (sum_le_mk_mul_iSup _).trans ?_
      refine (mul_le_mul' ((mk_ord_toType _).trans_le h𝔥) (ciSup_le' hfun)).trans ?_
      exact (mul_eq_self aleph0_le_continuum).le
    have h2 : K ⊆ range e ∪ (short ∪ full) := fun x hx ↦ by
      by_cases h : x ∈ range e
      · exact Or.inl h
      · exact Or.inr (or_iff_not_imp_right.mpr fun h' ↦ ⟨⟨hx, h⟩, h'⟩)
    refine (mk_le_mk_of_subset h2).trans ((mk_union_le _ _).trans ?_)
    exact add_le_of_le aleph0_le_continuum
      (mk_range_le.trans (mk_nat.trans_le aleph0_le_continuum))
      ((mk_union_le _ _).trans (add_le_of_le aleph0_le_continuum h1 hfullCard))
  · obtain ⟨z, -, φ, hφ, hz⟩ := isSeqCompact_univ
      (x := fun k ↦ (⟨e k, subset_closure ⟨_, rfl⟩⟩ : K)) fun _ ↦ mem_univ _
    have hinf : (range φ).Infinite := infinite_range_of_injective hφ.injective
    obtain ⟨i, hφi⟩ := hno _ hinf
    obtain ⟨A, hA, hi⟩ := hMi i _ hinf
    have hlim : ∀ᶠ k in atTop, e (φ k) (i, A) = z.val (i, A) :=
      (((continuous_apply _).comp continuous_subtypeVal).continuousAt.tendsto.comp hz).eventually
        ((isOpen_discrete ({z.val (i, A)} : Set Bool)).mem_nhds rfl)
    rw [← Nat.cofinite_eq_atTop, eventually_cofinite] at hlim
    cases hb : z.val (i, A)
    · refine hi ((hlim.image φ).subset ?_)
      rintro _ ⟨⟨k, rfl⟩, hk⟩
      refine ⟨k, fun h ↦ ?_, rfl⟩
      rw [hb] at h
      exact of_decide_eq_false h ⟨hA, hk⟩
    · refine hφi ((hG i).2.1 A (hMG i hA) _ hinf ((hlim.image φ).subset ?_))
      rintro _ ⟨⟨k, rfl⟩, hk⟩
      refine ⟨k, fun h ↦ ?_, rfl⟩
      rw [hb] at h
      exact hk (of_decide_eq_true h).2

/-- If there is no tower of length `𝔥` and `2 ^ κ ≤ 𝔠` for every `κ < 𝔥`, then some compact
Hausdorff space of size at most `𝔠` is not sequentially compact. -/
theorem exists_compactum_of_not_existsTowerOfLength (hT : ¬ExistsTowerOfLength distributivityNumber)
    (hpow : ∀ κ < distributivityNumber, 2 ^ κ ≤ 𝔠) :
    ∃ (X : Type) (_ : TopologicalSpace X), CompactSpace X ∧ T2Space X ∧ #X ≤ 𝔠 ∧
      ¬SeqCompactSpace X := by
  apply exists_compactum_of_few_tower_branches _ hpow
  intro M _ _
  have he : {T | IsTower T ∧ ∀ i, T i ∈ M i} = ∅ :=
    eq_empty_of_forall_notMem fun T h ↦ hT ⟨T, h.1⟩
  rw [he, mk_eq_zero]
  exact zero_le

/-- Suppose that every compact Hausdorff space of size at most `𝔠` is sequentially compact, that
`𝔠 = ℵ₂`, and that there is no tower of length `ω₂`. Then `𝔠 < 2 ^ ℵ₁`. -/
theorem TopologicalAlternatives.ContinuumSizeSequences.lt_two_pow_aleph_one_of_not_tower
    (h : TopologicalAlternatives.ContinuumSizeSequences) (hc : 𝔠 = (ℵ_ 2 : Cardinal.{0}))
    (hT : ¬ExistsTowerOfLength (ℵ_ 2)) : (𝔠 : Cardinal.{0}) < 2 ^ (ℵ₁ : Cardinal.{0}) := by
  by_contra! hle
  have h1 : ℵ₁ < distributivityNumber := lt_of_not_ge fun h𝔥 ↦
    h.lt_two_pow_distributivityNumber.not_ge ((power_le_power_left two_ne_zero h𝔥).trans hle)
  have hsucc : (ℵ_ 2 : Cardinal.{0}) = Order.succ ℵ₁ := by
    rw [succ_aleph, one_add_one_eq_two]
  have h2 : distributivityNumber = ℵ_ 2 := by
    refine le_antisymm ?_ (hsucc ▸ Order.succ_le_of_lt h1)
    exact hc ▸ distributivityNumber_le_splittingNumber.trans splittingNumber_le_continuum
  obtain ⟨X, _, _, _, hX, hn⟩ := exists_compactum_of_not_existsTowerOfLength (by rwa [h2])
    fun κ hκ ↦ (power_le_power_left two_ne_zero
      (Order.lt_succ_iff.mp (hsucc ▸ h2 ▸ hκ))).trans hle
  exact hn (h X hX)

end TopologyByExample
