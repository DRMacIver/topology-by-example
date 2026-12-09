/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.OcaTrivial.Basic

/-!
# Category facts on `P(ℕ)`: hereditary sets and comeagre sets in clopen pieces

For the Cantor topology on `P(ℕ)` this file proves:

* `exists_infinite_subset_mem`: a hereditary non-meagre family contains an infinite subset of
  every infinite set;
* `exists_blocks_of_isMeagre`: for a hereditary meagre family `H` there are pairwise disjoint
  nonempty finite sets `F j` such that no union of infinitely many of them lies in `H`;
* `exists_blocks_of_relComeager`: a relatively comeagre subset of a clopen piece `Cyl A d t` of
  `P(A)` contains every member of the piece that agrees with a fixed pattern `s n` on infinitely
  many of a sequence of consecutive intervals.

All three rest on one recursive construction of consecutive intervals (`exists_seq_blocks`),
which in turn rests on a single-step lemma (`block_step`): given a set `O` containing, densely in
the piece, the traces of basic cylinders, one can extend a finite pattern so that every member of
the piece following the pattern lies in `O`, whatever it does below the interval.

The first two facts are standard; the first is used in De Bondt–Farah–Vignati and the second is
the direction of the Jalali-Naini–Talagrand characterisation of meagre ideals that is needed
there. The proofs here follow the plan of B. De Bondt, I. Farah, A. Vignati, *Trivial
isomorphisms between reduced products*, arXiv:2307.06731 (preprint), and I. Farah, *Biba's
trick, with applications*, arXiv:2412.09716 (preprint); the uniform single-step construction is
our own arrangement of the standard arguments and is not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Solutions.OcaTrivial

open PN

/-! ### Convergence and basic cylinders -/

/-- Convergence in `P(ℕ)` is pointwise eventual agreement of membership. -/
lemma tendsto_nhds_iff_eventually_mem {α : Type*} {l : Filter α} {f : α → Set ℕ}
    {Y : Set ℕ} : Tendsto f l (𝓝 Y) ↔ ∀ n, ∀ᶠ j in l, (n ∈ f j ↔ n ∈ Y) := by
  rw [isInducing_chi.tendsto_nhds_iff, tendsto_pi_nhds]
  refine forall_congr' fun n => ?_
  rw [nhds_discrete, tendsto_pure]
  simp [chi]

/-- Membership in a cylinder, pointwise. -/
lemma mem_cyl_iff {d X Y : Set ℕ} : X ∈ cyl d Y ↔ ∀ n ∈ d, (n ∈ X ↔ n ∈ Y) := by
  simp only [cyl, mem_ofPred_eq, Set.ext_iff, mem_inter_iff]
  exact forall_congr' fun n => by by_cases hn : n ∈ d <;> simp [hn]

/-- A set lies in every cylinder around itself. -/
lemma mem_cyl_self (d Y : Set ℕ) : Y ∈ cyl d Y := mem_cyl_iff.2 fun _ _ => Iff.rfl

/-- Longer windows give smaller cylinders. -/
lemma cyl_Iio_mono {m m' : ℕ} (h : m ≤ m') (Y : Set ℕ) : cyl (Iio m') Y ⊆ cyl (Iio m) Y :=
  fun _ hX => mem_cyl_iff.2 fun n hn => mem_cyl_iff.1 hX n (lt_of_lt_of_le hn h)

/-- Every open neighbourhood of `Y` contains a basic cylinder around `Y`. -/
lemma exists_cyl_subset {W : Set (Set ℕ)} (hW : IsOpen W) {Y : Set ℕ} (hY : Y ∈ W) :
    ∃ m, cyl (Iio m) Y ⊆ W := by
  by_contra! h
  choose Z hZ hZW using fun m => not_subset.1 (h m)
  have hlim : Tendsto Z atTop (𝓝 Y) := by
    rw [tendsto_nhds_iff_eventually_mem]
    intro n
    filter_upwards [eventually_gt_atTop n] with m hm
    exact mem_cyl_iff.1 (hZ m) n hm
  obtain ⟨m, hm⟩ := (hlim.eventually (hW.mem_nhds hY)).exists
  exact hZW m hm

/-- A residual set contains the intersection of a decreasing sequence of dense open sets. -/
lemma exists_antitone_of_mem_residual {Z : Type*} [TopologicalSpace Z] {s : Set Z}
    (hs : s ∈ residual Z) : ∃ O : ℕ → Set Z, (∀ n, IsOpen (O n)) ∧ (∀ n, Dense (O n)) ∧
      Antitone O ∧ ⋂ n, O n ⊆ s := by
  obtain ⟨S, hSo, hSd, hSc, hS⟩ := mem_residual_iff.1 hs
  obtain ⟨f, hf⟩ := (hSc.insert univ).exists_eq_range (insert_nonempty _ _)
  have hfo : ∀ n, IsOpen (f n) ∧ Dense (f n) := fun n => by
    have : f n ∈ insert univ S := hf ▸ mem_range_self n
    rcases this with h | h
    · rw [h]; exact ⟨isOpen_univ, dense_univ⟩
    · exact ⟨hSo _ h, hSd _ h⟩
  have hopen : ∀ n, IsOpen (⋂ i ∈ Finset.range n, f i) := fun n =>
    isOpen_biInter_finset fun i _ => (hfo i).1
  refine ⟨fun n => ⋂ i ∈ Finset.range (n + 1), f i, fun n => hopen _, fun n => ?_, ?_, ?_⟩
  · induction n with
    | zero => simpa using (hfo 0).2
    | succ k ih =>
      simp only at ih ⊢
      rw [Finset.range_add_one, Finset.set_biInter_insert]
      exact (hfo (k + 1)).2.inter_of_isOpen_left ih (hfo (k + 1)).1
  · intro m n hmn
    exact biInter_subset_biInter_left (by simpa using hmn)
  · intro x hx
    refine hS fun t ht => ?_
    have : t ∈ range f := hf ▸ mem_insert_of_mem _ ht
    obtain ⟨n, rfl⟩ := this
    exact mem_iInter₂.1 (mem_iInter.1 hx n) n (by simp)

/-! ### Cylinder-dense sets and the block construction -/

/-- `O` contains, densely in `U`, the traces on `U` of basic cylinders: every basic cylinder
around a point of `U` contains a point of `U` some basic cylinder around which has its trace on
`U` inside `O`. -/
def CylDense (U O : Set (Set ℕ)) : Prop :=
  ∀ Y ∈ U, ∀ n, ∃ Z ∈ U, Z ∈ cyl (Iio n) Y ∧ ∃ m ≥ n, ∀ X ∈ U, X ∈ cyl (Iio m) Z → X ∈ O

/-- The piece `Cyl univ ∅ ∅` is all of `P(ℕ)`. -/
lemma mem_Cyl_univ_empty (X : Set ℕ) : X ∈ Cyl univ ∅ ∅ := by simp [Cyl]

/-- A dense open subset of `P(ℕ)` is cylinder-dense in the whole space. -/
lemma cylDense_of_isOpen_of_dense {O : Set (Set ℕ)} (ho : IsOpen O) (hd : Dense O) :
    CylDense (Cyl univ ∅ ∅) O := by
  intro Y _ n
  obtain ⟨Z, hZc, hZO⟩ := hd.inter_open_nonempty _ (isClopen_cyl (finite_Iio n) Y).isOpen
    ⟨Y, mem_cyl_self _ _⟩
  obtain ⟨m, hm⟩ := exists_cyl_subset ho hZO
  exact ⟨Z, mem_Cyl_univ_empty Z, hZc, max n m, le_max_left _ _,
    fun X _ hX => hm (cyl_Iio_mono (le_max_right _ _) Z hX)⟩

/-- A dense open subset of a subspace `U` of `P(ℕ)` is cylinder-dense in `U`. -/
lemma cylDense_of_subtype {U : Set (Set ℕ)} {O : Set U} (ho : IsOpen O) (hd : Dense O) :
    CylDense U (Subtype.val '' O) := by
  intro Y hY n
  have hV : IsOpen (Subtype.val ⁻¹' cyl (Iio n) Y : Set U) :=
    (isClopen_cyl (finite_Iio n) Y).isOpen.preimage continuous_subtypeVal
  obtain ⟨z, hzV, hzO⟩ := hd.inter_open_nonempty _ hV ⟨⟨Y, hY⟩, mem_cyl_self _ _⟩
  obtain ⟨W, hW, hWO⟩ := isOpen_induced_iff.1 ho
  have hzW : z.val ∈ W := by rw [← hWO] at hzO; exact hzO
  obtain ⟨m, hm⟩ := exists_cyl_subset hW hzW
  refine ⟨z.val, z.property, hzV, max n m, le_max_left _ _, fun X hX hXc => ?_⟩
  refine ⟨⟨X, hX⟩, ?_, rfl⟩
  rw [← hWO]
  exact hm (cyl_Iio_mono (le_max_right _ _) _ hXc)

/-- One step of the block construction: inside the piece `Cyl A d t` with `d` below `a`, a finite
pattern `s0` on `[a, b0)` extends to a pattern `s` on some `[a, b)` such that every member of the
piece following `s` on `[a, b)` lies in `O`. -/
lemma block_step {A d t : Set ℕ} {O : Set (Set ℕ)} (hO : CylDense (Cyl A d t) O) {a b0 : ℕ}
    (hd : d ⊆ Iio a) (hab : a ≤ b0) {s0 : Set ℕ} (hs0 : s0 ⊆ A ∩ Ico a b0) :
    ∃ b ≥ b0, ∃ s ⊆ A ∩ Ico a b, s ∩ Iio b0 = s0 ∧
      ∀ X ∈ Cyl A d t, X ∩ Ico a b = s → X ∈ O := by
  have key : ∀ W : Set (Set ℕ), W.Finite → ∃ b ≥ b0, ∃ s ⊆ A ∩ Ico a b, s ∩ Iio b0 = s0 ∧
      ∀ X ∈ Cyl A d t, X ∩ Iio a ∈ W → X ∩ Ico a b = s → X ∈ O := by
    intro W hW
    induction W, hW using Set.Finite.induction_on with
    | empty =>
      refine ⟨b0, le_rfl, s0, hs0, inter_eq_left.2 fun n hn => (hs0 hn).2.2, ?_⟩
      intro X _ h
      exact absurd h (notMem_empty _)
    | @insert w W _ _ ih =>
      obtain ⟨b, hb, s, hsA, hs, hX⟩ := ih
      by_cases hw : ∃ Y ∈ Cyl A d t, Y ∩ Iio a = w
      · obtain ⟨Y, hY, rfl⟩ := hw
        have hY' : Y ∩ Iio a ∪ s ∈ Cyl A d t := by
          refine ⟨union_subset (inter_subset_left.trans hY.1) (hsA.trans inter_subset_left), ?_⟩
          rw [← hY.2]
          ext n
          simp only [mem_inter_iff, mem_union, mem_Iio]
          constructor
          · rintro ⟨h | h, hn⟩
            · exact ⟨h.1, hn⟩
            · exact absurd (hd hn) (not_lt.2 (hsA h).2.1)
          · rintro ⟨h, hn⟩
            exact ⟨Or.inl ⟨h, hd hn⟩, hn⟩
        obtain ⟨Z, hZ, hZc, m, hm, hZO⟩ := hO _ hY' b
        have hZc' := mem_cyl_iff.1 hZc
        refine ⟨m, hb.trans hm, Z ∩ Ico a m, fun n hn => ⟨hZ.1 hn.1, hn.2⟩, ?_, ?_⟩
        · ext n
          simp only [mem_inter_iff, mem_Ico, mem_Iio]
          constructor
          · rintro ⟨⟨hnZ, han, -⟩, hnb0⟩
            rcases (hZc' n (lt_of_lt_of_le hnb0 hb)).1 hnZ with h1 | h1
            · exact absurd h1.2 (not_lt.2 han)
            · rw [← hs]
              exact ⟨h1, hnb0⟩
          · intro hn
            have h0 := hs0 hn
            have hnb : n < b := lt_of_lt_of_le h0.2.2 hb
            refine ⟨⟨(hZc' n hnb).2 (Or.inr ?_), h0.2.1, lt_of_lt_of_le hnb hm⟩, h0.2.2⟩
            rw [← hs] at hn
            exact hn.1
        · rintro X hXU (hXw | hXW) hXs
          · apply hZO X hXU
            rw [mem_cyl_iff]
            intro n hn
            rw [mem_Iio] at hn
            by_cases han : n < a
            · have h1 := Set.ext_iff.1 hXw n
              simp only [mem_inter_iff, mem_Iio, han, and_true] at h1
              rw [h1, hZc' n (lt_of_lt_of_le han (hab.trans hb))]
              simp only [mem_union, mem_inter_iff, mem_Iio, han, and_true]
              exact ⟨Or.inl, fun h => h.elim id fun h' => absurd (hsA h').2.1 (not_le.2 han)⟩
            · have h1 := Set.ext_iff.1 hXs n
              simpa [mem_Ico, not_lt.1 han, hn] using h1
          · apply hX X hXU hXW
            ext n
            have h1 := Set.ext_iff.1 hXs n
            simp only [mem_inter_iff, mem_Ico] at h1 ⊢
            constructor
            · rintro ⟨hnX, han, hnb⟩
              have h2 := (h1.1 ⟨hnX, han, lt_of_lt_of_le hnb hm⟩).1
              rcases (hZc' n hnb).1 h2 with h3 | h3
              · exact absurd h3.2 (not_lt.2 han)
              · exact h3
            · intro hn
              have h0 := (hsA hn).2
              exact ⟨(h1.2 ⟨(hZc' n h0.2).2 (Or.inr hn), h0.1, lt_of_lt_of_le h0.2 hm⟩).1, h0⟩
      · refine ⟨b, hb, s, hsA, hs, ?_⟩
        rintro X hXU (h | h) hXs
        · exact absurd ⟨X, hXU, h⟩ hw
        · exact hX X hXU h hXs
  obtain ⟨b, hb, s, hsA, hs, hX⟩ := key (𝒫 (Iio a)) ((finite_Iio a).powerset)
  exact ⟨b, hb, s, hsA, hs, fun X hXU hXs => hX X hXU inter_subset_right hXs⟩

/-- The block construction: consecutive intervals `[a n, a (n + 1))` above `d` with patterns
`s n` such that every member of `Cyl A d t` following `s n` on the `n`-th interval lies in
`O n`; moreover `a n ∈ s n` whenever `a n ∈ A`. -/
lemma exists_seq_blocks {A d t : Set ℕ} {O : ℕ → Set (Set ℕ)}
    (hO : ∀ n, CylDense (Cyl A d t) (O n)) {a0 : ℕ} (hd : d ⊆ Iio a0) :
    ∃ a : ℕ → ℕ, StrictMono a ∧ a 0 = a0 ∧ ∃ s : ℕ → Set ℕ,
      (∀ n, s n ⊆ A ∩ Ico (a n) (a (n + 1))) ∧ (∀ n, a n ∈ A → a n ∈ s n) ∧
      ∀ n, ∀ X ∈ Cyl A d t, X ∩ Ico (a n) (a (n + 1)) = s n → X ∈ O n := by
  have step : ∀ n c : ℕ, ∃ p : ℕ × Set ℕ, a0 ≤ c → c < p.1 ∧ p.2 ⊆ A ∩ Ico c p.1 ∧
      (c ∈ A → c ∈ p.2) ∧ ∀ X ∈ Cyl A d t, X ∩ Ico c p.1 = p.2 → X ∈ O n := by
    intro n c
    by_cases hc : a0 ≤ c
    · obtain ⟨b, hb, s, hsA, hs, hX⟩ := block_step (hO n) (a := c) (b0 := c + 1)
        (fun x hx => lt_of_lt_of_le (hd hx) hc) (Nat.le_succ c) (s0 := A ∩ {c})
        (by rintro x ⟨hxA, rfl⟩; exact ⟨hxA, le_rfl, Nat.lt_succ_self x⟩)
      refine ⟨(b, s), fun _ => ⟨hb, hsA, fun hcA => ?_, hX⟩⟩
      have : c ∈ s ∩ Iio (c + 1) := by rw [hs]; exact ⟨hcA, rfl⟩
      exact this.1
    · exact ⟨(0, ∅), fun h => absurd h hc⟩
  choose f hf using step
  let a : ℕ → ℕ := fun n => Nat.rec a0 (fun k ak => (f k ak).1) n
  have ha : ∀ n, a (n + 1) = (f n (a n)).1 := fun n => rfl
  have ha0 : ∀ n, a0 ≤ a n := by
    intro n
    induction n with
    | zero => exact le_rfl
    | succ k ih => rw [ha]; exact ih.trans (hf k (a k) ih).1.le
  refine ⟨a, strictMono_nat_of_lt_succ fun n => ?_, rfl, fun n => (f n (a n)).2, fun n => ?_,
    fun n => ?_, fun n => ?_⟩
  · rw [ha]; exact (hf n (a n) (ha0 n)).1
  · rw [ha]; exact (hf n (a n) (ha0 n)).2.1
  · exact (hf n (a n) (ha0 n)).2.2.1
  · rw [ha]; exact (hf n (a n) (ha0 n)).2.2.2

/-- Distinct consecutive intervals of a strictly increasing sequence are disjoint. -/
lemma disjoint_Ico_of_strictMono {a : ℕ → ℕ} (ha : StrictMono a) {i j : ℕ} (hij : i ≠ j) :
    Disjoint (Ico (a i) (a (i + 1))) (Ico (a j) (a (j + 1))) := by
  rw [Set.disjoint_left]
  rintro x ⟨hx1, hx2⟩ ⟨hx3, hx4⟩
  rcases lt_or_gt_of_ne hij with h | h
  · have := ha.monotone (show _ + 1 ≤ _ from h)
    omega
  · have := ha.monotone (show _ + 1 ≤ _ from h)
    omega

/-! ### Comeagre sets in clopen pieces -/

/-- **Step D(c).** A relatively comeagre subset `C` of the clopen piece `Cyl A d t` of `P(A)`
(with `d` finite) contains every member of the piece that follows the pattern `s n` on the
interval `[a n, a (n + 1))` for infinitely many `n`, for suitable consecutive intervals above `d`
and patterns `s n ⊆ A`. -/
theorem exists_blocks_of_relComeager {A d t : Set ℕ} (hd : d.Finite) {C : Set (Set ℕ)}
    (hC : RelComeager (Cyl A d t) C) : ∃ a : ℕ → ℕ, StrictMono a ∧ d ⊆ Iio (a 0) ∧
      ∃ s : ℕ → Set ℕ, (∀ n, s n ⊆ A ∩ Ico (a n) (a (n + 1))) ∧
        ∀ X ∈ Cyl A d t, (∀ N, ∃ n ≥ N, X ∩ Ico (a n) (a (n + 1)) = s n) → X ∈ C := by
  obtain ⟨O, hOo, hOd, hOa, hOC⟩ := exists_antitone_of_mem_residual hC
  obtain ⟨N, hN⟩ := hd.bddAbove
  have hdN : d ⊆ Iio (N + 1) := fun x hx => Nat.lt_succ_of_le (hN hx)
  obtain ⟨a, ha, ha0, s, hsA, -, hX⟩ :=
    exists_seq_blocks (fun n => cylDense_of_subtype (hOo n) (hOd n)) hdN
  refine ⟨a, ha, ha0 ▸ hdN, s, hsA, fun X hXU hinf => ?_⟩
  have hmem : (⟨X, hXU⟩ : Cyl A d t) ∈ ⋂ n, O n := by
    refine mem_iInter.2 fun k => ?_
    obtain ⟨n, hn, hXn⟩ := hinf k
    obtain ⟨y, hy, hyX⟩ := hX n X hXU hXn
    have : y = ⟨X, hXU⟩ := Subtype.ext hyX
    exact hOa hn (this ▸ hy)
  exact hOC hmem

/-! ### Hereditary families -/

/-- **Step D(a).** A hereditary non-meagre family of subsets of `ℕ` contains an infinite subset of
every infinite set. -/
theorem exists_infinite_subset_mem (H : Set (Set ℕ)) (hH : ∀ X ∈ H, ∀ Y ⊆ X, Y ∈ H)
    (hm : ¬ IsMeagre H) {D : Set ℕ} (hD : D.Infinite) : ∃ B ⊆ D, B.Infinite ∧ B ∈ H := by
  by_contra! h
  apply hm
  let N : ℕ → Set (Set ℕ) := fun k => ⋂ n ∈ D ∩ Ici k, {Y | n ∉ Y}
  have hNc : ∀ k, IsClosed (N k) := fun k =>
    isClosed_biInter fun n _ => (isClopen_mem n).compl.isClosed
  have hNd : ∀ k, IsNowhereDense (N k) := by
    intro k
    rw [(hNc k).isNowhereDense_iff, eq_empty_iff_forall_notMem]
    intro Y hY
    obtain ⟨m, hm⟩ := exists_cyl_subset isOpen_interior hY
    obtain ⟨n, hnD, hn⟩ := hD.exists_gt (max k m)
    have h1 : insert n Y ∈ cyl (Iio m) Y := mem_cyl_iff.2 fun x hx => by
      have : x ≠ n := by
        have := le_max_right k m
        rw [mem_Iio] at hx
        omega
      simp [this]
    have h2 := interior_subset (hm h1)
    simp only [N, mem_iInter] at h2
    exact h2 n ⟨hnD, (le_max_left k m).trans hn.le⟩ (mem_insert n Y)
  refine (isMeagre_iUnion fun k => (hNd k).isMeagre).mono fun Y hY => ?_
  have hfin : (Y ∩ D).Finite := by
    by_contra hinf
    exact h _ inter_subset_right hinf (hH Y hY _ inter_subset_left)
  obtain ⟨k, hk⟩ := hfin.bddAbove
  refine mem_iUnion.2 ⟨k + 1, ?_⟩
  simp only [N, mem_iInter, mem_inter_iff, mem_Ici]
  intro n ⟨hnD, hkn⟩ hnY
  have := hk ⟨hnY, hnD⟩
  omega

/-- **Step D(b).** For a hereditary meagre family `H` of subsets of `ℕ` there are pairwise
disjoint nonempty finite sets `F j` such that no union of infinitely many of them belongs to
`H`. (Heredity of `H` is not needed for this direction.) -/
theorem exists_blocks_of_isMeagre (H : Set (Set ℕ)) (_hH : ∀ X ∈ H, ∀ Y ⊆ X, Y ∈ H)
    (hm : IsMeagre H) : ∃ F : ℕ → Set ℕ, (∀ j, (F j).Finite ∧ (F j).Nonempty) ∧
      Pairwise (Function.onFun Disjoint F) ∧
      ∀ S : Set ℕ, S.Infinite → (⋃ j ∈ S, F j) ∉ H := by
  obtain ⟨O, hOo, hOd, hOa, hOH⟩ := exists_antitone_of_mem_residual hm
  obtain ⟨a, ha, -, s, hsA, has, hX⟩ := exists_seq_blocks
    (fun n => cylDense_of_isOpen_of_dense (hOo n) (hOd n)) (empty_subset (Iio 0))
  have hsI : ∀ j, s j ⊆ Ico (a j) (a (j + 1)) := fun j x hx => (hsA j hx).2
  refine ⟨s, fun j => ⟨(finite_Ico _ _).subset (hsI j), ⟨a j, has j trivial⟩⟩,
    fun i j hij => (disjoint_Ico_of_strictMono ha hij).mono (hsI i) (hsI j), ?_⟩
  intro S hS hYH
  set Y := ⋃ j ∈ S, s j with hYdef
  obtain ⟨k, hk⟩ : ∃ k, Y ∉ O k := by
    by_contra! h
    exact hOH (mem_iInter.2 h) hYH
  obtain ⟨j, hjS, hkj⟩ := hS.exists_gt k
  refine hk (hOa hkj.le (hX j Y (mem_Cyl_univ_empty Y) ?_))
  ext x
  simp only [hYdef, mem_inter_iff, mem_iUnion]
  constructor
  · rintro ⟨⟨i, hiS, hxi⟩, hx⟩
    by_cases hij : i = j
    · exact hij ▸ hxi
    · exact absurd hx (Set.disjoint_left.1 (disjoint_Ico_of_strictMono ha hij) (hsI i hxi))
  · intro hx
    exact ⟨⟨j, hjS, hx⟩, hsI j hx⟩

end TopologyByExample.OpenProblems.Solutions.OcaTrivial
