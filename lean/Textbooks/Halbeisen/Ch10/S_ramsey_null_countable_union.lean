/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch10

/-!
# Halbeisen 10.S.ramsey_null_countable_union: countable unions of Ramsey-null sets

This item is a remark that leaves one fact to the reader and draws three consequences from it. The fact is that a
countable union of completely Ramsey-null subsets of `[ω]^ω` is again completely Ramsey-null; the book leaves this
to the reader, suggesting a fusion argument. The consequences are the chain of inequalities
`ω₁ ≤ add(𝓡₀) ≤ cov(𝓡₀) ≤ 𝔠`. Each is stated on its own, as a claim about the glossary's numbers
`ramseyNullAdditivity` and `ramseyNullCovering` (of type `Cardinal.{0}`), with `Cardinal.aleph.{0} 1` for ω₁ and
`Cardinal.continuum.{0}` for 𝔠. The countable union claim is stated in the book's form: the members are subsets of
`[ω]^ω` that are completely Ramsey-null, and the union is required to be such a set. "Countable" means finite or
countably infinite, as in the glossary. The inequality `ω₁ ≤ add(𝓡₀)` is stated without a hypothesis; the book
derives it from the countable union claim, and the derivation is given in the proof below.

The standing restriction of the chapter, that the sets of the ideal lie in `[ω]^ω`, is written out as an explicit
hypothesis on the members and as an explicit conclusion on the union, following the glossary's note on the
predicate `IsCompletelyRamseyNull`, which does not impose it. No degenerate-case hypothesis is added: the empty
family is covered by the statement as written.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open scoped Cardinal

/-! ### Auxiliary facts for the fusion argument

The proof of the countable union claim builds, for a finite set `s` and an infinite `x`, a set `y ⊆ x` by a
recursion on the natural numbers. At stage `k` a finite set `A_k` of chosen points and an infinite set `X_k`
are carried along. The next chosen point is the least element of a set `Y_k ⊆ X_k` that avoids the `k`-th
family for every base `s ∪ F` with `F ⊆ A_k`, and the next tail is `Y_k` restricted to the points above it.
-/

private theorem isBasicPair_of_infinite_aux {t : Finset ℕ} {X : Set ℕ} (hX : X.Infinite)
    (h : ∀ a ∈ t, ∀ b ∈ X, a < b) : IsBasicPair t X :=
  ⟨(mem_infSubsets_nat _ _).2 ⟨Set.subset_univ _, hX⟩, h⟩

private theorem isBasicPair_mono_aux {t : Finset ℕ} {X Y : Set ℕ} (hXY : Y ⊆ X) (hY : Y.Infinite)
    (h : IsBasicPair t X) : IsBasicPair t Y :=
  isBasicPair_of_infinite_aux hY fun a ha b hb => h.2 a ha b (hXY hb)

private theorem basicOpen_mono_aux {t : Finset ℕ} {Y Z : Set ℕ} (h : Y ⊆ Z) :
    basicOpen t Y ⊆ basicOpen t Z := by
  rintro z ⟨h1, h2, h3⟩
  exact ⟨h1, h2, h3.trans (Set.union_subset_union subset_rfl h)⟩

/-- Shrinking a set finitely many times: a finite list of basic conditions, each a base `s ∪ F` with a
null family, is met by one infinite subset. -/
private theorem fusion_shrink_aux (s : Finset ℕ) (f : ℕ → Set (Set ℕ))
    (hf : ∀ j, IsCompletelyRamseyNull (f j)) (P : Finset (Finset ℕ × ℕ)) :
    ∀ X : Set ℕ, X.Infinite → (∀ p ∈ P, IsBasicPair (s ∪ p.1) X) →
      ∃ Y : Set ℕ, Y ⊆ X ∧ Y.Infinite ∧ ∀ p ∈ P, basicOpen (s ∪ p.1) Y ∩ f p.2 = ∅ := by
  induction P using Finset.induction_on with
  | empty =>
    intro X hX _
    exact ⟨X, subset_rfl, hX, by simp⟩
  | insert p P hp ih =>
    intro X hX hP
    have hpX : IsBasicPair (s ∪ p.1) X := hP p (Finset.mem_insert_self _ _)
    obtain ⟨Y₁, hY₁X, hY₁, hY₁P⟩ := ih X hX (fun q hq => hP q (Finset.mem_insert_of_mem hq))
    have hpY₁ : IsBasicPair (s ∪ p.1) Y₁ := isBasicPair_mono_aux hY₁X hY₁ hpX
    obtain ⟨Y₂, hY₂mem, hY₂e⟩ := hf p.2 (s ∪ p.1) Y₁ hpY₁
    obtain ⟨hY₂Y₁, hY₂⟩ := (mem_infSubsets_nat _ _).1 hY₂mem
    refine ⟨Y₂, hY₂Y₁.trans hY₁X, hY₂, ?_⟩
    intro q hq
    rcases Finset.mem_insert.1 hq with rfl | hq'
    · exact hY₂e
    · have hq1 := hY₁P q hq'
      rw [Set.eq_empty_iff_forall_notMem] at hq1 ⊢
      rintro z ⟨hz1, hz2⟩
      exact hq1 z ⟨basicOpen_mono_aux hY₂Y₁ hz1, hz2⟩

/-- The choice made at stage `k` from the current state: an infinite subset of the current tail avoiding the
first `k + 1` families over all bases `s ∪ F` with `F` in the powerset of the chosen points. -/
private noncomputable def fusionY (s : Finset ℕ) (f : ℕ → Set (Set ℕ)) (k : ℕ)
    (st : Finset ℕ × Set ℕ) : Set ℕ :=
  Classical.epsilon fun Y : Set ℕ => Y ⊆ st.2 ∧ Y.Infinite ∧
    ∀ p ∈ st.1.powerset ×ˢ Finset.range (k + 1), basicOpen (s ∪ p.1) Y ∩ f p.2 = ∅

/-- The fusion sequence: the state at stage `k` is a pair of the chosen points and the current tail. -/
private noncomputable def fusionSeq (s : Finset ℕ) (f : ℕ → Set (Set ℕ)) (x : Set ℕ) :
    ℕ → Finset ℕ × Set ℕ
  | 0 => (∅, x)
  | k + 1 =>
    (insert (sInf (fusionY s f k (fusionSeq s f x k))) (fusionSeq s f x k).1,
      fusionY s f k (fusionSeq s f x k) ∩ Set.Ioi (sInf (fusionY s f k (fusionSeq s f x k))))

/-- The point chosen at stage `k`: the least element of the choice made there. -/
private noncomputable def fusionA (s : Finset ℕ) (f : ℕ → Set (Set ℕ)) (x : Set ℕ) (k : ℕ) : ℕ :=
  sInf (fusionY s f k (fusionSeq s f x k))

private theorem fusionSeq_zero_aux (s : Finset ℕ) (f : ℕ → Set (Set ℕ)) (x : Set ℕ) :
    fusionSeq s f x 0 = (∅, x) := rfl

private theorem fusionSeq_succ_fst_aux (s : Finset ℕ) (f : ℕ → Set (Set ℕ)) (x : Set ℕ) (k : ℕ) :
    (fusionSeq s f x (k + 1)).1 = insert (fusionA s f x k) (fusionSeq s f x k).1 := rfl

private theorem fusionSeq_succ_snd_aux (s : Finset ℕ) (f : ℕ → Set (Set ℕ)) (x : Set ℕ) (k : ℕ) :
    (fusionSeq s f x (k + 1)).2 =
      fusionY s f k (fusionSeq s f x k) ∩ Set.Ioi (fusionA s f x k) := rfl

private theorem fusionY_spec_aux (s : Finset ℕ) (f : ℕ → Set (Set ℕ)) (k : ℕ) (st : Finset ℕ × Set ℕ)
    (h : ∃ Y : Set ℕ, Y ⊆ st.2 ∧ Y.Infinite ∧
      ∀ p ∈ st.1.powerset ×ˢ Finset.range (k + 1), basicOpen (s ∪ p.1) Y ∩ f p.2 = ∅) :
    fusionY s f k st ⊆ st.2 ∧ (fusionY s f k st).Infinite ∧
      ∀ p ∈ st.1.powerset ×ˢ Finset.range (k + 1),
        basicOpen (s ∪ p.1) (fusionY s f k st) ∩ f p.2 = ∅ :=
  Classical.epsilon_spec h

/-- The invariant of the fusion sequence: the tail is infinite and inside `x`; every chosen point lies below
every point of the tail, and so does every point of `s`. -/
private theorem fusionSeq_inv_aux (s : Finset ℕ) (f : ℕ → Set (Set ℕ)) (x : Set ℕ) (hx : IsBasicPair s x)
    (hf : ∀ j, IsCompletelyRamseyNull (f j)) (k : ℕ) :
    (fusionSeq s f x k).2.Infinite ∧ (fusionSeq s f x k).2 ⊆ x ∧
      (∀ a ∈ (fusionSeq s f x k).1, ∀ b ∈ (fusionSeq s f x k).2, a < b) ∧
      (∀ a ∈ s, ∀ b ∈ (fusionSeq s f x k).2, a < b) := by
  induction k with
  | zero =>
    rw [fusionSeq_zero_aux]
    exact ⟨((mem_infSubsets_nat _ _).1 hx.1).2, subset_rfl, fun a ha => by simp at ha, hx.2⟩
  | succ k ih =>
    obtain ⟨hinf, hsub, hA, hs⟩ := ih
    have hex : ∃ Y : Set ℕ, Y ⊆ (fusionSeq s f x k).2 ∧ Y.Infinite ∧
        ∀ p ∈ (fusionSeq s f x k).1.powerset ×ˢ Finset.range (k + 1),
          basicOpen (s ∪ p.1) Y ∩ f p.2 = ∅ := by
      refine fusion_shrink_aux s f hf _ _ hinf ?_
      intro p hp
      rw [Finset.mem_product, Finset.mem_powerset] at hp
      refine isBasicPair_of_infinite_aux hinf ?_
      intro a ha b hb
      rcases Finset.mem_union.1 ha with ha | ha
      · exact hs a ha b hb
      · exact hA a (hp.1 ha) b hb
    obtain ⟨hYsub, hYinf, -⟩ := fusionY_spec_aux s f k _ hex
    rw [fusionSeq_succ_fst_aux, fusionSeq_succ_snd_aux]
    refine ⟨?_, ?_, ?_, ?_⟩
    · have hsub' : fusionY s f k (fusionSeq s f x k) \ Set.Iic (fusionA s f x k) ⊆
          fusionY s f k (fusionSeq s f x k) ∩ Set.Ioi (fusionA s f x k) :=
        fun b hb => ⟨hb.1, Set.mem_Ioi.2 (not_le.1 hb.2)⟩
      exact Set.Infinite.mono hsub' (hYinf.sdiff (Set.finite_Iic _))
    · exact (Set.inter_subset_left.trans hYsub).trans hsub
    · intro c hc b hb
      rcases Finset.mem_insert.1 hc with rfl | hc'
      · exact hb.2
      · exact hA c hc' b (hYsub hb.1)
    · intro c hc b hb
      exact hs c hc b (hYsub hb.1)

/-- Each stage's choice is an infinite subset of the current tail, with the avoidance property. -/
private theorem fusionY_spec_of_aux (s : Finset ℕ) (f : ℕ → Set (Set ℕ)) (x : Set ℕ)
    (hx : IsBasicPair s x) (hf : ∀ j, IsCompletelyRamseyNull (f j)) (k : ℕ) :
    fusionY s f k (fusionSeq s f x k) ⊆ (fusionSeq s f x k).2 ∧
      (fusionY s f k (fusionSeq s f x k)).Infinite ∧
      ∀ p ∈ (fusionSeq s f x k).1.powerset ×ˢ Finset.range (k + 1),
        basicOpen (s ∪ p.1) (fusionY s f k (fusionSeq s f x k)) ∩ f p.2 = ∅ := by
  obtain ⟨hinf, -, hA, hs⟩ := fusionSeq_inv_aux s f x hx hf k
  have hex : ∃ Y : Set ℕ, Y ⊆ (fusionSeq s f x k).2 ∧ Y.Infinite ∧
      ∀ p ∈ (fusionSeq s f x k).1.powerset ×ˢ Finset.range (k + 1),
        basicOpen (s ∪ p.1) Y ∩ f p.2 = ∅ := by
    refine fusion_shrink_aux s f hf _ _ hinf ?_
    intro p hp
    rw [Finset.mem_product, Finset.mem_powerset] at hp
    refine isBasicPair_of_infinite_aux hinf ?_
    intro a ha b hb
    rcases Finset.mem_union.1 ha with ha | ha
    · exact hs a ha b hb
    · exact hA a (hp.1 ha) b hb
  exact fusionY_spec_aux s f k _ hex

private theorem fusionA_mem_aux (s : Finset ℕ) (f : ℕ → Set (Set ℕ)) (x : Set ℕ)
    (hx : IsBasicPair s x) (hf : ∀ j, IsCompletelyRamseyNull (f j)) (k : ℕ) :
    fusionA s f x k ∈ (fusionSeq s f x k).2 := by
  obtain ⟨hYsub, hYinf, -⟩ := fusionY_spec_of_aux s f x hx hf k
  exact hYsub (Nat.sInf_mem hYinf.nonempty)

private theorem fusionA_mem_Y_aux (s : Finset ℕ) (f : ℕ → Set (Set ℕ)) (x : Set ℕ)
    (hx : IsBasicPair s x) (hf : ∀ j, IsCompletelyRamseyNull (f j)) (k : ℕ) :
    fusionA s f x k ∈ fusionY s f k (fusionSeq s f x k) := by
  obtain ⟨-, hYinf, -⟩ := fusionY_spec_of_aux s f x hx hf k
  exact Nat.sInf_mem hYinf.nonempty

private theorem fusionA_lt_succ_aux (s : Finset ℕ) (f : ℕ → Set (Set ℕ)) (x : Set ℕ)
    (hx : IsBasicPair s x) (hf : ∀ j, IsCompletelyRamseyNull (f j)) (k : ℕ) :
    fusionA s f x k < fusionA s f x (k + 1) := by
  have h := fusionA_mem_aux s f x hx hf (k + 1)
  rw [fusionSeq_succ_snd_aux] at h
  exact Set.mem_Ioi.1 h.2

private theorem fusionA_mem_fst_aux (s : Finset ℕ) (f : ℕ → Set (Set ℕ)) (x : Set ℕ) (j m : ℕ)
    (h : m < j) : fusionA s f x m ∈ (fusionSeq s f x j).1 := by
  induction j with
  | zero => exact absurd h (Nat.not_lt_zero _)
  | succ j ih =>
    rw [fusionSeq_succ_fst_aux]
    rcases Nat.lt_succ_iff_lt_or_eq.1 h with h' | h'
    · exact Finset.mem_insert_of_mem (ih h')
    · rw [h']
      exact Finset.mem_insert_self _ _

/-- The fusion: for a basic pair `(s, x)` and a sequence of completely Ramsey-null sets, some infinite
`y ⊆ x` has `[s, y]^ω` disjoint from every member of the sequence. -/
private theorem fusion_main_aux (s : Finset ℕ) (f : ℕ → Set (Set ℕ))
    (hf : ∀ j, IsCompletelyRamseyNull (f j)) (x : Set ℕ) (hx : IsBasicPair s x) :
    ∃ y ∈ infSubsets x, ∀ j, basicOpen s y ∩ f j = ∅ := by
  classical
  have hanti : Antitone (fun k => (fusionSeq s f x k).2) := by
    refine antitone_nat_of_succ_le fun k => ?_
    obtain ⟨hYsub, -, -⟩ := fusionY_spec_of_aux s f x hx hf k
    show (fusionSeq s f x (k + 1)).2 ⊆ (fusionSeq s f x k).2
    rw [fusionSeq_succ_snd_aux]
    exact Set.inter_subset_left.trans hYsub
  have hmono : StrictMono (fusionA s f x) :=
    strictMono_nat_of_lt_succ (fusionA_lt_succ_aux s f x hx hf)
  have hxsub : ∀ k, (fusionSeq s f x k).2 ⊆ x := fun k =>
    (fusionSeq_inv_aux s f x hx hf k).2.1
  have hrange : Set.range (fusionA s f x) ⊆ x := by
    rintro _ ⟨m, rfl⟩
    exact hxsub m (fusionA_mem_aux s f x hx hf m)
  refine ⟨Set.range (fusionA s f x), (mem_infSubsets_nat _ _).2 ⟨hrange,
    Set.infinite_range_of_injective hmono.injective⟩, ?_⟩
  intro j
  rw [Set.eq_empty_iff_forall_notMem]
  rintro z ⟨hz, hzj⟩
  obtain ⟨F, hFmem⟩ : ∃ F : Finset ℕ, ∀ a, a ∈ F ↔ a ∈ (fusionSeq s f x j).1 ∧ a ∈ z :=
    ⟨(fusionSeq s f x j).1.filter (fun a => a ∈ z), fun a => Finset.mem_filter⟩
  have hYj := fusionY_spec_of_aux s f x hx hf j
  have hzB : z ∈ basicOpen (s ∪ F) (fusionY s f j (fusionSeq s f x j)) := by
    refine ⟨hz.1, ?_, ?_⟩
    · intro c hc
      rw [Finset.mem_coe, Finset.mem_union] at hc
      rcases hc with hc | hc
      · exact hz.2.1 (Finset.mem_coe.2 hc)
      · exact ((hFmem c).1 hc).2
    · intro b hb
      by_cases hbs : b ∈ s
      · exact Or.inl (Finset.mem_coe.2 (Finset.mem_union_left _ hbs))
      by_cases hbF : b ∈ F
      · exact Or.inl (Finset.mem_coe.2 (Finset.mem_union_right _ hbF))
      right
      rcases hz.2.2 hb with hb1 | ⟨m, rfl⟩
      · exact absurd (Finset.mem_coe.1 hb1) hbs
      · by_cases hmj : m < j
        · exact absurd ((hFmem _).2 ⟨fusionA_mem_fst_aux s f x j m hmj, hb⟩) hbF
        · rcases Nat.lt_or_ge m j with h' | h'
          · exact absurd h' hmj
          rcases Nat.eq_or_lt_of_le h' with h'' | h''
          · rw [← h'']
            exact fusionA_mem_Y_aux s f x hx hf j
          · have h2 : (fusionSeq s f x (j + 1)).2 ⊆ fusionY s f j (fusionSeq s f x j) := by
              rw [fusionSeq_succ_snd_aux]
              exact Set.inter_subset_left
            exact h2 (hanti (Nat.succ_le_of_lt h'') (fusionA_mem_aux s f x hx hf m))
  have hp : (F, j) ∈ (fusionSeq s f x j).1.powerset ×ˢ Finset.range (j + 1) :=
    Finset.mem_product.2 ⟨Finset.mem_powerset.2 (by
      intro a ha
      exact ((hFmem a).1 ha).1), Finset.mem_range.2 (Nat.lt_succ_self j)⟩
  have h2 : basicOpen (s ∪ F) (fusionY s f j (fusionSeq s f x j)) ∩ f j = ∅ :=
    (hYj.2.2 (F, j) hp)
  exact (Set.eq_empty_iff_forall_notMem.1 h2) z ⟨hzB, hzj⟩

/-- The whole of `[ω]^ω` is not completely Ramsey-null: the empty set of the Ramsey test would have to miss
the infinite set `y` itself. -/
private theorem infSubsets_univ_notMem_aux :
    infSubsets (Set.univ : Set ℕ) ∉ ramseyNullIdeal := by
  rintro ⟨-, h⟩
  obtain ⟨y, hy, hempty⟩ :=
    h ∅ Set.univ ⟨(mem_infSubsets_nat _ _).2 ⟨subset_rfl, Set.infinite_univ⟩, by simp⟩
  have hmem : y ∈ basicOpen ∅ y ∩ infSubsets (Set.univ : Set ℕ) :=
    ⟨⟨hy, by simp, by simp⟩, hy⟩
  rw [hempty] at hmem
  exact hmem

/-- A singleton `{x}` with `x` infinite is completely Ramsey-null: remove from the tail a point outside `s`. -/
private theorem singleton_mem_aux {x : Set ℕ} (hx : x ∈ infSubsets (Set.univ : Set ℕ)) :
    ({x} : Set (Set ℕ)) ∈ ramseyNullIdeal := by
  refine ⟨Set.singleton_subset_iff.2 hx, ?_⟩
  rw [mem_infSubsets_nat] at hx
  rintro s x' ⟨hx', -⟩
  rw [mem_infSubsets_nat] at hx'
  obtain ⟨b, hbx, hbs⟩ := (hx.2.sdiff s.finite_toSet).nonempty
  refine ⟨x' \ {b}, (mem_infSubsets_nat _ _).2 ⟨Set.sdiff_subset, hx'.2.sdiff (Set.finite_singleton b)⟩, ?_⟩
  rw [Set.eq_empty_iff_forall_notMem]
  rintro z ⟨⟨-, -, hzsub⟩, hz⟩
  rw [Set.mem_singleton_iff] at hz
  subst hz
  rcases hzsub hbx with h | h
  · exact hbs h
  · exact h.2 rfl

/-- The family of singletons of the infinite subsets of `ω`. -/
private def singletonFamily_aux : Set (Set (Set ℕ)) :=
  (fun x => ({x} : Set (Set ℕ))) '' infSubsets (Set.univ : Set ℕ)

private theorem singletonFamily_subset_aux : singletonFamily_aux ⊆ ramseyNullIdeal := by
  rintro _ ⟨x, hx, rfl⟩
  exact singleton_mem_aux hx

private theorem singletonFamily_sUnion_aux :
    ⋃₀ singletonFamily_aux = infSubsets (Set.univ : Set ℕ) := by
  rw [singletonFamily_aux, Set.sUnion_image]
  exact Set.biUnion_of_singleton _

/-- Halbeisen 10.S.ramsey_null_countable_union. A countable family of completely Ramsey-null sets, each a subset of
`[ω]^ω`, has a union that is again a subset of `[ω]^ω` and is completely Ramsey-null. -/
theorem ramseyNull_sUnion_of_countable {𝒞 : Set (Set (Set ℕ))} (h𝒞 : 𝒞.Countable)
    (hsub : ∀ C ∈ 𝒞, C ⊆ infSubsets (Set.univ : Set ℕ))
    (hnull : ∀ C ∈ 𝒞, IsCompletelyRamseyNull C) :
    ⋃₀ 𝒞 ⊆ infSubsets (Set.univ : Set ℕ) ∧ IsCompletelyRamseyNull (⋃₀ 𝒞) := by
  classical
  have hsubU : ⋃₀ 𝒞 ⊆ infSubsets (Set.univ : Set ℕ) := by
    rintro z ⟨C, hC, hz⟩
    exact hsub C hC hz
  refine ⟨hsubU, ?_⟩
  rcases 𝒞.eq_empty_or_nonempty with rfl | hne
  · rw [Set.sUnion_empty]
    intro s x hx
    exact ⟨x, (mem_infSubsets_nat _ _).2 ⟨subset_rfl, ((mem_infSubsets_nat _ _).1 hx.1).2⟩,
      Set.inter_empty _⟩
  · obtain ⟨f, hf⟩ := h𝒞.exists_eq_range hne
    have hnullf : ∀ j, IsCompletelyRamseyNull (f j) := fun j =>
      hnull (f j) (by rw [hf]; exact ⟨j, rfl⟩)
    rw [hf, Set.sUnion_range]
    intro s x hx
    obtain ⟨y, hy, hye⟩ := fusion_main_aux s f hnullf x hx
    refine ⟨y, hy, ?_⟩
    rw [Set.eq_empty_iff_forall_notMem]
    rintro z ⟨hz1, hz2⟩
    obtain ⟨j, hj⟩ := Set.mem_iUnion.1 hz2
    exact (Set.eq_empty_iff_forall_notMem.1 (hye j)) z ⟨hz1, hj⟩

/-- Halbeisen 10.S.ramsey_null_countable_union. The additivity `add(𝓡₀)` is at least `ω₁`: every family of
completely Ramsey-null sets with union outside the ideal is uncountable. -/
theorem aleph_one_le_ramseyNullAdditivity :
    Cardinal.aleph.{0} 1 ≤ ramseyNullAdditivity := by
  obtain ⟨𝒞, h1, h2, h3⟩ := ramseyNullAdditivity_exists_witness
  rw [← h3]
  by_contra hlt
  rw [not_le, Cardinal.lt_aleph_one_iff] at hlt
  have hcount : 𝒞.Countable := Cardinal.mk_le_aleph0_iff.1 hlt
  have hU := ramseyNull_sUnion_of_countable hcount
    (fun C hC => (mem_ramseyNullIdeal.1 (h1 hC)).1)
    (fun C hC => (mem_ramseyNullIdeal.1 (h1 hC)).2)
  exact h2 (mem_ramseyNullIdeal.2 hU)

/-- Halbeisen 10.S.ramsey_null_countable_union. The additivity `add(𝓡₀)` is at most the covering number
`cov(𝓡₀)`. -/
theorem ramseyNullAdditivity_le_ramseyNullCovering :
    ramseyNullAdditivity ≤ ramseyNullCovering := by
  obtain ⟨𝒞, h1, h2, h3⟩ := ramseyNullCovering_exists_witness
  rw [← h3]
  exact ramseyNullAdditivity_le_of_witness h1 (by rw [h2]; exact infSubsets_univ_notMem_aux)

/-- Halbeisen 10.S.ramsey_null_countable_union. The covering number `cov(𝓡₀)` is at most the continuum. -/
theorem ramseyNullCovering_le_continuum :
    ramseyNullCovering ≤ Cardinal.continuum.{0} := by
  calc ramseyNullCovering ≤ #(singletonFamily_aux) :=
        ramseyNullCovering_le_of_witness singletonFamily_subset_aux singletonFamily_sUnion_aux
    _ ≤ #(infSubsets (Set.univ : Set ℕ)) := Cardinal.mk_image_le
    _ ≤ Cardinal.continuum := mk_infSubsets_le_continuum

end Halbeisen
