/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TopologicalAlternatives

/-!
# Compacta of size at most the continuum and the distributivity number

The distributivity number `𝔥` is the least number of dense open families of infinite sets of
naturals whose intersection is not dense. There is a compact Hausdorff space of size at most
`2 ^ 𝔥` which is not sequentially compact. Hence, if every compact Hausdorff space of size at most
`𝔠` is sequentially compact, then `𝔠 < 2 ^ 𝔥`. Since `𝔥 ≤ 𝔰`, this improves
`TopologicalAlternatives.ContinuumSizeSequences.lt_two_pow_splittingNumber`.

Take `𝔥` dense open families and an infinite set `Y` with no infinite subset in all of them, and
choose a maximal almost disjoint family inside each. The space is the closure of the naturals in
the Cantor cube indexed by the members of these almost disjoint families. A further point has the
value one at no more than one member of each almost disjoint family, which bounds the number of
points. An infinite subset of `Y` fails to belong to some dense open family, so it is divided by a
member of the corresponding almost disjoint family and does not converge.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Cardinal Filter Set TopologicalSpace Topology

namespace TopologyByExample

namespace CardinalCharacteristics

/-- A family of infinite sets of naturals is *dense open* if it is closed under infinite almost
subsets and every infinite set has a subset in it. -/
@[expose] def DenseOpenFamily (G : Set (Set ℕ)) : Prop :=
  (∀ A ∈ G, A.Infinite) ∧ (∀ A ∈ G, ∀ B : Set ℕ, B.Infinite → B ⊆* A → B ∈ G) ∧
    ∀ Y : Set ℕ, Y.Infinite → ∃ A ∈ G, A ⊆ Y

/-- The *distributivity number* `𝔥`: the least number of dense open families such that some
infinite set has no infinite subset belonging to all of them. -/
@[expose] noncomputable def distributivityNumber : Cardinal.{0} :=
  sInf {κ | ∃ C : Set (Set (Set ℕ)), (∀ G ∈ C, DenseOpenFamily G) ∧
    (∃ Y : Set ℕ, Y.Infinite ∧ ∀ A ⊆ Y, A.Infinite → ∃ G ∈ C, A ∉ G) ∧ #C = κ}

/-- The infinite sets not divided by `S` form a dense open family. -/
theorem denseOpenFamily_undivided (S : Set ℕ) :
    DenseOpenFamily {A | A.Infinite ∧ ¬Splits S A} := by
  refine ⟨fun _ h ↦ h.1, fun A hA B hB hBA ↦ ⟨hB, fun h ↦ hA.2 ⟨?_, ?_⟩⟩, fun Y hY ↦ ?_⟩
  · refine (h.1.sdiff hBA).mono ?_
    exact fun n hn ↦ ⟨by_contra fun hnA ↦ hn.2 ⟨hn.1.1, hnA⟩, hn.1.2⟩
  · refine (h.2.sdiff hBA).mono ?_
    exact fun n hn ↦ ⟨by_contra fun hnA ↦ hn.2 ⟨hn.1.1, hnA⟩, hn.1.2⟩
  · by_cases h : (Y ∩ S).Infinite
    · refine ⟨Y ∩ S, ⟨h, fun hs ↦ hs.2 ?_⟩, inter_subset_left⟩
      exact finite_empty.subset fun n hn ↦ hn.2 hn.1.2
    · rw [not_infinite] at h
      refine ⟨Y \ S, ⟨?_, fun hs ↦ hs.1 ?_⟩, sdiff_subset⟩
      · refine (hY.sdiff h).mono ?_
        exact fun n hn ↦ ⟨hn.1, fun hS ↦ hn.2 ⟨hn.1, hS⟩⟩
      · exact finite_empty.subset fun n hn ↦ hn.1.2 hn.2

/-- A splitting family gives as many dense open families with no common member. -/
private theorem undivided_spec {S : Set (Set ℕ)} (hS : IsSplitting S) :
    (∀ G ∈ (fun s ↦ {A : Set ℕ | A.Infinite ∧ ¬Splits s A}) '' S, DenseOpenFamily G) ∧
      ∃ Y : Set ℕ, Y.Infinite ∧ ∀ A ⊆ Y, A.Infinite →
        ∃ G ∈ (fun s ↦ {A : Set ℕ | A.Infinite ∧ ¬Splits s A}) '' S, A ∉ G := by
  refine ⟨?_, univ, infinite_univ, fun A _ hA ↦ ?_⟩
  · rintro _ ⟨s, -, rfl⟩
    exact denseOpenFamily_undivided s
  · obtain ⟨s, hs, hsA⟩ := hS A hA
    exact ⟨_, ⟨s, hs, rfl⟩, fun h ↦ h.2 hsA⟩

/-- The minimum defining `𝔥` is attained. -/
theorem exists_distributivityNumber :
    ∃ C : Set (Set (Set ℕ)), (∀ G ∈ C, DenseOpenFamily G) ∧
      (∃ Y : Set ℕ, Y.Infinite ∧ ∀ A ⊆ Y, A.Infinite → ∃ G ∈ C, A ∉ G) ∧
      #C = distributivityNumber := by
  change distributivityNumber ∈ {κ | ∃ C : Set (Set (Set ℕ)), (∀ G ∈ C, DenseOpenFamily G) ∧
    (∃ Y : Set ℕ, Y.Infinite ∧ ∀ A ⊆ Y, A.Infinite → ∃ G ∈ C, A ∉ G) ∧ #C = κ}
  obtain ⟨h1, h2⟩ := undivided_spec isSplitting_infinite
  exact csInf_mem ⟨_, _, h1, h2, rfl⟩

/-- The distributivity number is at most the splitting number. -/
theorem distributivityNumber_le_splittingNumber : distributivityNumber ≤ splittingNumber := by
  obtain ⟨S, hS, hc⟩ := exists_splitting_cardinal_eq
  obtain ⟨h1, h2⟩ := undivided_spec hS
  rw [← hc]
  exact le_trans (csInf_le' ⟨_, h1, h2, rfl⟩) mk_image_le

/-- The distributivity number is uncountable. -/
theorem aleph0_lt_distributivityNumber : ℵ₀ < distributivityNumber := by
  obtain ⟨C, hC, ⟨Y, hY, hno⟩, hc⟩ := exists_distributivityNumber
  rw [← hc]
  by_contra! hle
  have hcount : C.Countable := le_aleph0_iff_set_countable.mp hle
  obtain ⟨G₀, hG₀, -⟩ := hno Y subset_rfl hY
  obtain ⟨g, rfl⟩ := hcount.exists_eq_range ⟨G₀, hG₀⟩
  have hstep (n : ℕ) (P : Set ℕ) : ∃ A ⊆ P, P.Infinite → A ∈ g n := by
    by_cases hP : P.Infinite
    · obtain ⟨A, hA, hAP⟩ := (hC (g n) ⟨n, rfl⟩).2.2 P hP
      exact ⟨A, hAP, fun _ ↦ hA⟩
    · exact ⟨P, subset_rfl, fun h ↦ (hP h).elim⟩
  choose next hsub hmem using hstep
  let A : ℕ → Set ℕ := fun n ↦ Nat.rec Y (fun n P ↦ next n P) n
  have hA (n : ℕ) : A (n + 1) = next n (A n) := rfl
  have hinf (n : ℕ) : (A n).Infinite := by
    induction n with
    | zero => exact hY
    | succ n ih => exact (hC (g n) ⟨n, rfl⟩).1 _ (hmem n _ ih)
  have hanti : Antitone A := antitone_nat_of_succ_le fun n ↦ hsub n _
  obtain ⟨S, hS, hSA⟩ := exists_infinite_forall_almostSubset hinf
    fun i j h ↦ almostSubset_of_subset (hanti h)
  have hSY : (S ∩ Y).Infinite := by
    refine (hS.sdiff (hSA 0)).mono ?_
    exact fun n hn ↦ ⟨hn.1, by_contra fun h ↦ hn.2 ⟨hn.1, h⟩⟩
  obtain ⟨_, ⟨n, rfl⟩, hn⟩ := hno _ inter_subset_right hSY
  refine hn ((hC _ ⟨n, rfl⟩).2.1 _ (hmem n _ (hinf n)) _ hSY ?_)
  exact AlmostSubset.subset_trans inter_subset_left (hSA (n + 1))

/-- A dense open family contains an almost disjoint family which every infinite set meets in an
infinite set. -/
private theorem exists_maximal_almostDisjoint {G : Set (Set ℕ)} (hG : DenseOpenFamily G) :
    ∃ M ⊆ G, (∀ A ∈ M, ∀ B ∈ M, A ≠ B → (A ∩ B).Finite) ∧
      ∀ C : Set ℕ, C.Infinite → ∃ A ∈ M, (C ∩ A).Infinite := by
  obtain ⟨M, hM⟩ := zorn_subset
    {M : Set (Set ℕ) | M ⊆ G ∧ ∀ A ∈ M, ∀ B ∈ M, A ≠ B → (A ∩ B).Finite} fun c hc hchain ↦ by
      refine ⟨⋃₀ c, ⟨sUnion_subset fun M hM ↦ (hc hM).1, ?_⟩, fun M hM ↦ subset_sUnion_of_mem hM⟩
      rintro A ⟨M, hM, hA⟩ B ⟨N, hN, hB⟩ hAB
      rcases hchain.total hM hN with h | h
      · exact (hc hN).2 A (h hA) B hB hAB
      · exact (hc hM).2 A hA B (h hB) hAB
  refine ⟨M, hM.prop.1, hM.prop.2, fun C hC ↦ ?_⟩
  by_contra! hn
  obtain ⟨B, hB, hBC⟩ := hG.2.2 C hC
  have hBM (A : Set ℕ) (hA : A ∈ M) : (B ∩ A).Finite :=
    (hn A hA).subset (inter_subset_inter_left _ hBC)
  have hins : insert B M ∈
      {M : Set (Set ℕ) | M ⊆ G ∧ ∀ A ∈ M, ∀ B ∈ M, A ≠ B → (A ∩ B).Finite} := by
    refine ⟨insert_subset hB hM.prop.1, ?_⟩
    rintro A (rfl | hA) A' (rfl | hA') hne
    · exact (hne rfl).elim
    · exact hBM A' hA'
    · rw [inter_comm]
      exact hBM A hA
    · exact hM.prop.2 A hA A' hA' hne
  have hmem : B ∈ M := hM.le_of_ge hins (subset_insert _ _) (mem_insert _ _)
  exact hG.1 B hB (by simpa only [inter_self] using hBM B hmem)

end CardinalCharacteristics

open CardinalCharacteristics

/-- Some compact Hausdorff space of size at most `2 ^ 𝔥` is not sequentially compact. -/
theorem exists_compactum_mk_le_two_pow_distributivityNumber :
    ∃ (X : Type) (_ : TopologicalSpace X), CompactSpace X ∧ T2Space X ∧
      #X ≤ 2 ^ distributivityNumber ∧ ¬SeqCompactSpace X := by
  classical
  obtain ⟨C, hC, ⟨Y, hY, hno⟩, hc⟩ := exists_distributivityNumber
  choose M hMG hMd hMi using fun G : C ↦ exists_maximal_almostDisjoint (hC G G.property)
  let N := C × Set ℕ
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
  have hmem {x : N → Bool} (hx : x ∈ K) {G : C} {A : Set ℕ} (h : x (G, A) = true) : A ∈ M G := by
    by_contra hA
    obtain ⟨_, hy, n, rfl⟩ := mem_closure_iff.mp hx _ (hopen (G, A) true) h
    exact hA (of_decide_eq_true hy).1
  have hunique {x : N → Bool} (hx : x ∈ K \ range e) {G : C} {A B : Set ℕ}
      (hA : x (G, A) = true) (hB : x (G, B) = true) : A = B := by
    by_contra hne
    refine hx.2 (hfin ((hopen (G, A) true).inter (hopen (G, B) true)) ?_ ⟨⟨hA, hB⟩, hx.1⟩)
    refine (hMd G A (hmem hx.1 hA) B (hmem hx.1 hB) hne).subset fun n hn ↦ ?_
    exact ⟨(of_decide_eq_true hn.1).2, (of_decide_eq_true hn.2).2⟩
  refine ⟨K, inferInstance, isCompact_iff_compactSpace.mp hK.isCompact, inferInstance, ?_,
    fun hseq ↦ ?_⟩
  · let code (x : ↥(K \ range e)) (G : C) : Set (Set ℕ) := {A | x.val (G, A) = true}
    let code' (x : ↥(K \ range e)) (G : C) : Option (Set ℕ) :=
      if h : (code x G).Nonempty then some h.choose else none
    have hcode (x : ↥(K \ range e)) (G : C) (A : Set ℕ) :
        x.val (G, A) = true ↔ code' x G = some A := by
      constructor
      · intro hA
        have h : (code x G).Nonempty := ⟨A, hA⟩
        simp only [code', h, ↓reduceDIte, Option.some_inj]
        exact hunique x.property h.choose_spec hA
      · intro h
        by_cases hne : (code x G).Nonempty
        · simp only [code', hne, ↓reduceDIte, Option.some_inj] at h
          exact h ▸ hne.choose_spec
        · simp only [code', hne, ↓reduceDIte, reduceCtorEq] at h
    have hinj : Function.Injective code' := by
      intro x y hxy
      refine Subtype.ext (funext fun s ↦ Bool.eq_iff_iff.mpr ?_)
      rw [hcode x s.1 s.2, hcode y s.1 s.2, hxy]
    have hpow : ℵ₀ ≤ 2 ^ distributivityNumber :=
      aleph0_lt_distributivityNumber.le.trans (cantor _).le
    have h1 : #↥(K \ range e) ≤ 2 ^ distributivityNumber := by
      refine (mk_le_of_injective hinj).trans ?_
      rw [mk_arrow, lift_id, lift_id, hc, mk_option, mk_set, mk_nat, two_power_aleph0,
        add_one_eq aleph0_le_continuum, ← two_power_aleph0, ← power_mul,
        aleph0_mul_eq aleph0_lt_distributivityNumber.le]
    have h2 : K ⊆ range e ∪ (K \ range e) := fun x hx ↦ by
      by_cases h : x ∈ range e
      · exact Or.inl h
      · exact Or.inr ⟨hx, h⟩
    refine (mk_le_mk_of_subset h2).trans ((mk_union_le _ _).trans ?_)
    exact add_le_of_le hpow (mk_range_le.trans (mk_nat.trans_le hpow)) h1
  · let y := hY.natEmbedding
    obtain ⟨z, -, φ, hφ, hz⟩ := isSeqCompact_univ
      (x := fun k ↦ (⟨e (y k), subset_closure ⟨_, rfl⟩⟩ : K)) fun _ ↦ mem_univ _
    let ψ (k : ℕ) : ℕ := y (φ k)
    have hψ : Function.Injective ψ :=
      Subtype.val_injective.comp (y.injective.comp hφ.injective)
    have hψY : range ψ ⊆ Y := by
      rintro _ ⟨k, rfl⟩
      exact (y (φ k)).property
    obtain ⟨G, hG, hψG⟩ := hno _ hψY (infinite_range_of_injective hψ)
    obtain ⟨A, hA, hi⟩ := hMi ⟨G, hG⟩ _ (infinite_range_of_injective hψ)
    have hlim : ∀ᶠ k in atTop, e (ψ k) (⟨G, hG⟩, A) = z.val (⟨G, hG⟩, A) :=
      (((continuous_apply _).comp continuous_subtypeVal).continuousAt.tendsto.comp hz).eventually
        ((isOpen_discrete ({z.val (⟨G, hG⟩, A)} : Set Bool)).mem_nhds rfl)
    rw [← Nat.cofinite_eq_atTop, eventually_cofinite] at hlim
    cases hb : z.val (⟨G, hG⟩, A)
    · refine hi ((hlim.image ψ).subset ?_)
      rintro _ ⟨⟨k, rfl⟩, hk⟩
      refine ⟨k, fun h ↦ ?_, rfl⟩
      rw [hb] at h
      exact of_decide_eq_false h ⟨hA, hk⟩
    · refine hψG ((hC G hG).2.1 A (hMG _ hA) _ (infinite_range_of_injective hψ)
        ((hlim.image ψ).subset ?_))
      rintro _ ⟨⟨k, rfl⟩, hk⟩
      refine ⟨k, fun h ↦ ?_, rfl⟩
      rw [hb] at h
      exact hk (of_decide_eq_true h).2

/-- If every compact Hausdorff space of size at most `𝔠` is sequentially compact, then
`𝔠 < 2 ^ 𝔥`. -/
theorem TopologicalAlternatives.ContinuumSizeSequences.lt_two_pow_distributivityNumber
    (h : TopologicalAlternatives.ContinuumSizeSequences) : 𝔠 < 2 ^ distributivityNumber := by
  by_contra! hle
  obtain ⟨X, _, _, _, hX, hn⟩ := exists_compactum_mk_le_two_pow_distributivityNumber
  exact hn (h X (hX.trans hle))

end TopologyByExample
