/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch22
import Halbeisen.Ch09.I9_0
import Halbeisen.Ch09.I9_1

/-!
# Halbeisen 22.S.s_b_model_idea: splitting, bounding and dominating numbers when `𝔭 = 𝔠`

The item opens the section that builds a model of `ω₁ = 𝔰 = 𝔟 < 𝔡`. Its one claim stated here is the ZFC
consequence attached to the starting model: if `ω₁ < 𝔭` and `𝔭 = 𝔠`, then `𝔰 = 𝔟 = 𝔡 = 𝔠`. The book
states this parenthetically and derives it from its Chapter 9 inequalities `𝔭 ≤ 𝔰`, `𝔭 ≤ 𝔟` and
`𝔟 ≤ 𝔡 ≤ 𝔠`. The Lean statement assumes only the book's hypotheses `ω₁ < 𝔭` and `𝔭 = 𝔠`; the inequalities
`𝔭 ≤ 𝔰` and `𝔭 ≤ 𝔟` are used in the proof, not assumed. The inequalities `𝔟 ≤ 𝔡` and `𝔡 ≤ 𝔠` are already
Lean theorems. The hypothesis `ω₁ < 𝔭` is kept as the book states it, although the conclusion only uses `𝔭 = 𝔠`.

The model-building claims are not formalized. That adding `ω₁` Cohen reals to such a model gives
`ω₁ = 𝔰 = 𝔟`, and that `𝔡 = 𝔠` still holds there, are statements about a forcing extension; they are
deferred (class `DEFERRED_META`), with the second to be obtained from the book's Lemma 22.11.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open scoped Cardinal

/-! ### Almost inclusion for sets of naturals -/

private lemma sbAlmostRefl (x : Set ℕ) : AlmostSubset x x := by
  unfold AlmostSubset
  simp

private lemma sbAlmostTrans {x y z : Set ℕ} (hxy : AlmostSubset x y) (hyz : AlmostSubset y z) :
    AlmostSubset x z := by
  unfold AlmostSubset at *
  refine (hxy.union hyz).subset ?_
  intro n hn
  by_cases h : n ∈ y
  · exact Or.inr ⟨h, hn.2⟩
  · exact Or.inl ⟨hn.1, h⟩

private lemma sbAlmostMono {x x' y : Set ℕ} (hx : x' ⊆ x) (hxy : AlmostSubset x y) :
    AlmostSubset x' y := by
  unfold AlmostSubset at *
  exact hxy.subset (fun n hn => ⟨hx hn.1, hn.2⟩)

/-! ### Chains and the strong finite intersection property -/

private lemma sbChainLeast {F : Set (Set ℕ)}
    (hch : ∀ A ∈ F, ∀ B ∈ F, AlmostSubset A B ∨ AlmostSubset B A) :
    ∀ G : Finset (Set ℕ), (G : Set (Set ℕ)) ⊆ F → G.Nonempty →
      ∃ a ∈ G, ∀ b ∈ G, AlmostSubset a b := by
  classical
  intro G
  induction G using Finset.induction_on with
  | empty => intro _ h; exact absurd h Finset.not_nonempty_empty
  | insert c G hc ih =>
    intro hsub _
    have hcF : c ∈ F := hsub (Finset.mem_insert_self c G)
    have hsub' : (G : Set (Set ℕ)) ⊆ F := fun x hx => hsub (Finset.mem_insert_of_mem hx)
    rcases G.eq_empty_or_nonempty with hG | hG
    · subst hG
      refine ⟨c, Finset.mem_insert_self c _, fun b hb => ?_⟩
      rcases Finset.mem_insert.1 hb with rfl | h
      · exact sbAlmostRefl _
      · simp at h
    · obtain ⟨a, haG, ha⟩ := ih hsub' hG
      have haF : a ∈ F := hsub' haG
      rcases hch c hcF a haF with hca | hac
      · refine ⟨c, Finset.mem_insert_self c G, fun b hb => ?_⟩
        rcases Finset.mem_insert.1 hb with rfl | hbG
        · exact sbAlmostRefl _
        · exact sbAlmostTrans hca (ha b hbG)
      · refine ⟨a, Finset.mem_insert_of_mem haG, fun b hb => ?_⟩
        rcases Finset.mem_insert.1 hb with rfl | hbG
        · exact hac
        · exact ha b hbG

private lemma sbSFIP_of_chain {F : Set (Set ℕ)} (hF : F ⊆ infSubsets (Set.univ : Set ℕ))
    (hch : ∀ A ∈ F, ∀ B ∈ F, AlmostSubset A B ∨ AlmostSubset B A) : HasSFIP F := by
  classical
  intro G hG
  rcases G.eq_empty_or_nonempty with rfl | hne
  · have huniv : (⋂ x ∈ (∅ : Finset (Set ℕ)), x) = Set.univ := by simp
    rw [huniv]
    exact Set.infinite_univ
  obtain ⟨a, haG, ha⟩ := sbChainLeast hch G hG hne
  have ha_inf : a.Infinite := ((mem_infSubsets_nat _ _).1 (hF (hG haG))).2
  have hfin : (a \ ⋂ x ∈ G, x).Finite := by
    refine Set.Finite.subset
      (Set.Finite.biUnion (t := fun x => a \ x) (Finset.finite_toSet G)
        (fun x hx => ha x (Finset.mem_coe.1 hx))) ?_
    intro y hy
    obtain ⟨hya, hyI⟩ := hy
    have hex : ∃ x ∈ G, y ∉ x := by
      by_contra hcon
      exact hyI (Set.mem_iInter₂.2 fun x hx => by
        by_contra hn
        exact hcon ⟨x, hx, hn⟩)
    obtain ⟨x, hx, hyx⟩ := hex
    exact Set.mem_biUnion (Finset.mem_coe.2 hx) ⟨hya, hyx⟩
  by_contra hcon
  have hfinI : (⋂ x ∈ G, x).Finite := Set.not_infinite.1 hcon
  apply ha_inf
  refine (hfinI.union hfin).subset ?_
  intro y hy
  by_cases hyI : y ∈ ⋂ x ∈ G, x
  · exact Or.inl hyI
  · exact Or.inr ⟨hy, hyI⟩

private lemma sbPseudo_of_small {F : Set (Set ℕ)} (hs : HasSFIP F)
    (hlt : #F < pseudoIntersectionNumber) : HasPseudoIntersection F := by
  by_contra hn
  exact absurd (pseudoIntersectionNumber_le_of_witness hs.subset_infSubsets hs hn) (not_le.2 hlt)

/-! ### Splitting pieces and the transfinite recursion -/

open Classical in
private noncomputable def sbPiece (Z X : Set ℕ) : Set ℕ :=
  if (Z ∩ X).Infinite then Z ∩ X else Z \ X

private lemma sbPiece_subset (Z X : Set ℕ) : sbPiece Z X ⊆ Z := by
  unfold sbPiece
  split_ifs
  · exact Set.inter_subset_left
  · exact Set.sdiff_subset

private lemma sbPiece_side (Z X : Set ℕ) : sbPiece Z X ⊆ X ∨ sbPiece Z X ⊆ Xᶜ := by
  unfold sbPiece
  split_ifs
  · exact Or.inl Set.inter_subset_right
  · exact Or.inr fun y hy => hy.2

private lemma sbPiece_infinite {Z X : Set ℕ} (hZ : Z.Infinite) : (sbPiece Z X).Infinite := by
  unfold sbPiece
  split_ifs with h
  · exact h
  · intro hf
    apply hZ
    have hsub : Z ⊆ (Z ∩ X) ∪ (Z \ X) := fun y hy => by
      by_cases hyX : y ∈ X
      · exact Or.inl ⟨hy, hyX⟩
      · exact Or.inr ⟨hy, hyX⟩
    exact ((Set.not_infinite.1 h).union hf).subset hsub

open Classical in
private noncomputable def sbStep {S : Set (Set ℕ)} (r : S → S → Prop) (x : S)
    (ih : (y : S) → r y x → Set ℕ) : Set ℕ :=
  sbPiece (if h : ∃ Y, IsPseudoIntersection
      (Set.range (fun y : {y : S // r y x} => ih y.1 y.2)) Y then Classical.choose h else Set.univ)
    x.1

private noncomputable def sbChain {S : Set (Set ℕ)} (r : S → S → Prop) (hwf : WellFounded r) :
    S → Set ℕ :=
  WellFounded.fix (C := fun _ => Set ℕ) hwf (fun x ih => sbStep r x ih)

private lemma sbChain_eq {S : Set (Set ℕ)} (r : S → S → Prop) (hwf : WellFounded r) (x : S) :
    sbChain r hwf x = sbStep r x (fun y _ => sbChain r hwf y) := by
  unfold sbChain
  exact WellFounded.fix_eq _ _ x

open Classical in
private lemma sbChain_eq' {S : Set (Set ℕ)} (r : S → S → Prop) (hwf : WellFounded r) (x : S) :
    sbChain r hwf x = sbPiece (if h : ∃ Y, IsPseudoIntersection
      (Set.range (fun y : {y : S // r y x} => sbChain r hwf y.1)) Y then Classical.choose h
      else Set.univ) x.1 := by
  rw [sbChain_eq r hwf x]
  rfl

private lemma sbChain_side {S : Set (Set ℕ)} (r : S → S → Prop) (hwf : WellFounded r) (x : S) :
    sbChain r hwf x ⊆ x.1 ∨ sbChain r hwf x ⊆ x.1ᶜ := by
  rw [sbChain_eq r hwf x]
  exact sbPiece_side _ _

private lemma sbChain_inv {S : Set (Set ℕ)} (r : S → S → Prop) (hwf : WellFounded r)
    (htri : ∀ a b : S, r a b ∨ a = b ∨ r b a) (hlt : #S < pseudoIntersectionNumber) (x : S) :
    (sbChain r hwf x).Infinite ∧ ∀ y, r y x → AlmostSubset (sbChain r hwf x) (sbChain r hwf y) := by
  refine WellFounded.induction (C := fun x => (sbChain r hwf x).Infinite ∧
      ∀ y, r y x → AlmostSubset (sbChain r hwf x) (sbChain r hwf y)) hwf x (fun x ih => ?_)
  have hchain : ∀ A ∈ Set.range (fun y : {y : S // r y x} => sbChain r hwf y.1),
      ∀ B ∈ Set.range (fun y : {y : S // r y x} => sbChain r hwf y.1),
        AlmostSubset A B ∨ AlmostSubset B A := by
    rintro _ ⟨a, rfl⟩ _ ⟨b, rfl⟩
    rcases htri a.1 b.1 with h | h | h
    · exact Or.inr ((ih b.1 b.2).2 a.1 h)
    · have hab : a.1 = b.1 := h
      show AlmostSubset (sbChain r hwf a.1) (sbChain r hwf b.1) ∨
        AlmostSubset (sbChain r hwf b.1) (sbChain r hwf a.1)
      rw [hab]
      exact Or.inl (sbAlmostRefl _)
    · exact Or.inl ((ih a.1 a.2).2 b.1 h)
  have hsubG : ∀ g ∈ Set.range (fun y : {y : S // r y x} => sbChain r hwf y.1),
      g ∈ infSubsets (Set.univ : Set ℕ) := by
    rintro g ⟨y, rfl⟩
    exact (mem_infSubsets_nat _ _).2 ⟨Set.subset_univ _, (ih y.1 y.2).1⟩
  have hcard : #(Set.range (fun y : {y : S // r y x} => sbChain r hwf y.1)) <
      pseudoIntersectionNumber :=
    lt_of_le_of_lt (Cardinal.mk_range_le.trans (Cardinal.mk_subtype_le _)) hlt
  have hex : ∃ Y, IsPseudoIntersection (Set.range (fun y : {y : S // r y x} => sbChain r hwf y.1)) Y :=
    sbPseudo_of_small (sbSFIP_of_chain hsubG hchain) hcard
  have hdef : sbChain r hwf x = sbPiece (Classical.choose hex) x.1 := by
    rw [sbChain_eq' r hwf x]
    simp only [hex, ↓reduceDIte]
  have hZ := Classical.choose_spec hex
  rw [hdef]
  refine ⟨sbPiece_infinite hZ.1, fun y hy => ?_⟩
  exact sbAlmostMono (sbPiece_subset _ _)
    (hZ.2 (sbChain r hwf y) (Set.mem_range.2 ⟨⟨y, hy⟩, rfl⟩))

private lemma sbPseudo_le_splitting : pseudoIntersectionNumber ≤ splittingNumber := by
  by_contra hlt
  have hlt' : splittingNumber < pseudoIntersectionNumber := not_le.1 hlt
  obtain ⟨S, hS, hcard⟩ := splittingNumber_exists_witness
  have hSlt : #S < pseudoIntersectionNumber := by
    rw [hcard]
    exact hlt'
  let r : S → S → Prop := WellOrderingRel
  have hwf : WellFounded r := WellOrderingRel.isWellOrder.wf
  have htri : ∀ a b : S, r a b ∨ a = b ∨ r b a := fun a b =>
    trichotomous_of (WellOrderingRel : S → S → Prop) a b
  have hsub : ∀ g ∈ Set.range (sbChain r hwf), g ∈ infSubsets (Set.univ : Set ℕ) := by
    rintro g ⟨y, rfl⟩
    exact (mem_infSubsets_nat _ _).2 ⟨Set.subset_univ _, (sbChain_inv r hwf htri hSlt y).1⟩
  have hchain : ∀ A ∈ Set.range (sbChain r hwf), ∀ B ∈ Set.range (sbChain r hwf),
      AlmostSubset A B ∨ AlmostSubset B A := by
    rintro _ ⟨a, rfl⟩ _ ⟨b, rfl⟩
    rcases htri a b with h | h | h
    · exact Or.inr ((sbChain_inv r hwf htri hSlt b).2 a h)
    · rw [h]
      exact Or.inl (sbAlmostRefl _)
    · exact Or.inl ((sbChain_inv r hwf htri hSlt a).2 b h)
  have hcardR : #(Set.range (sbChain r hwf)) < pseudoIntersectionNumber :=
    lt_of_le_of_lt Cardinal.mk_range_le hSlt
  obtain ⟨Zs, hZinf, hZsub⟩ := sbPseudo_of_small (sbSFIP_of_chain hsub hchain) hcardR
  obtain ⟨X, hX, hsplit⟩ := hS.2 Zs ((mem_infSubsets_nat _ _).2 ⟨Set.subset_univ _, hZinf⟩)
  have hA : AlmostSubset Zs (sbChain r hwf ⟨X, hX⟩) := hZsub _ (Set.mem_range_self _)
  rcases sbChain_side r hwf ⟨X, hX⟩ with hsX | hsXc
  · exact hsplit.2 (Set.Finite.subset hA (fun z hz => ⟨hz.1, fun h => hz.2 (hsX h)⟩))
  · exact hsplit.1 (Set.Finite.subset hA (fun z hz => ⟨hz.1, fun h => hsXc h hz.2⟩))

/-! ### Chains of cardinality below `𝔭` and the bounding number -/

private def sbMono (f : ℕ → ℕ) (n : ℕ) : ℕ := (Finset.range (n + 1)).sup f

private lemma sbLe_mono (f : ℕ → ℕ) (n : ℕ) : f n ≤ sbMono f n :=
  Finset.le_sup (f := f) (Finset.mem_range.2 (Nat.lt_succ_self n))

private lemma sbMono_mono (f : ℕ → ℕ) : Monotone (sbMono f) := by
  intro a b hab
  unfold sbMono
  exact Finset.sup_mono (Finset.range_subset_range.2 (by omega))

private def sbAbove (h : ℕ → ℕ) : Set ℕ := {y | h (Nat.unpair y).1 < (Nat.unpair y).2}

private def sbCol (k : ℕ) : Set ℕ := {y | k ≤ (Nat.unpair y).1}

private def sbImage (B : Set (ℕ → ℕ)) : Set (Set ℕ) :=
  (fun f : ℕ → ℕ => sbAbove (sbMono f)) '' B

private def sbFamily (B : Set (ℕ → ℕ)) : Set (Set ℕ) :=
  sbImage B ∪ Set.range sbCol

private lemma sbAbove_Q (h : ℕ → ℕ) :
    ∃ K : ℕ, ∃ g : ℕ → ℕ, ∀ n, K ≤ n → ∀ m, g n < m → Nat.pair n m ∈ sbAbove h := by
  refine ⟨0, h, fun n _ m hm => ?_⟩
  show h (Nat.unpair (Nat.pair n m)).1 < (Nat.unpair (Nat.pair n m)).2
  rw [Nat.unpair_pair]
  exact hm

private lemma sbCol_Q (k : ℕ) :
    ∃ K : ℕ, ∃ g : ℕ → ℕ, ∀ n, K ≤ n → ∀ m, g n < m → Nat.pair n m ∈ sbCol k := by
  refine ⟨k, fun _ => 0, fun n hn m _ => ?_⟩
  show k ≤ (Nat.unpair (Nat.pair n m)).1
  rw [Nat.unpair_pair]
  exact hn

private lemma sbSFIP_of_Q {F : Set (Set ℕ)}
    (hQ : ∀ X ∈ F, ∃ K : ℕ, ∃ g : ℕ → ℕ, ∀ n, K ≤ n → ∀ m, g n < m → Nat.pair n m ∈ X) :
    HasSFIP F := by
  classical
  have key : ∀ G : Finset (Set ℕ), (∀ X ∈ G, X ∈ F) → ∃ K : ℕ, ∃ g : ℕ → ℕ,
      ∀ n, K ≤ n → ∀ m, g n < m → ∀ X ∈ G, Nat.pair n m ∈ X := by
    intro G
    induction G using Finset.induction_on with
    | empty => intro _; exact ⟨0, fun _ => 0, fun _ _ _ _ X hX => by simp at hX⟩
    | insert c G hc ih =>
      intro hG
      obtain ⟨K, g, hK⟩ := ih (fun X hX => hG X (Finset.mem_insert_of_mem hX))
      obtain ⟨Kc, gc, hKc⟩ := hQ c (hG c (Finset.mem_insert_self c G))
      refine ⟨max K Kc, fun n => max (g n) (gc n), fun n hn m hm X hX => ?_⟩
      rcases Finset.mem_insert.1 hX with rfl | hXG
      · exact hKc n (le_of_max_le_right hn) m (lt_of_le_of_lt (le_max_right _ _) hm)
      · exact hK n (le_of_max_le_left hn) m (lt_of_le_of_lt (le_max_left _ _) hm) X hXG
  intro G hG
  obtain ⟨K, g, hK⟩ := key G (fun X hX => hG (Finset.mem_coe.2 hX))
  refine Set.infinite_of_forall_exists_gt (fun a => ⟨Nat.pair K (a + g K + 1), ?_, ?_⟩)
  · exact Set.mem_iInter₂.2 fun X hX => hK K le_rfl (a + g K + 1) (by omega) X hX
  · have := Nat.right_le_pair K (a + g K + 1)
    omega

private lemma sbPseudo_le_bounding (hℵ : Cardinal.aleph0 < pseudoIntersectionNumber) :
    pseudoIntersectionNumber ≤ boundingNumber := by
  by_contra hlt
  have hlt' : boundingNumber < pseudoIntersectionNumber := not_le.1 hlt
  obtain ⟨B, hB, hcard⟩ := boundingNumber_exists_witness
  have hBlt : #B < pseudoIntersectionNumber := by
    rw [hcard]
    exact hlt'
  have hFcard : #(sbFamily B) < pseudoIntersectionNumber := by
    have h1 : #(sbFamily B) ≤ #(sbImage B) + #(Set.range sbCol) :=
      Cardinal.mk_union_le (sbImage B) (Set.range sbCol)
    have h2 : #(sbImage B) ≤ #B := Cardinal.mk_image_le
    have h3 : #(Set.range sbCol) ≤ Cardinal.aleph0 := Cardinal.mk_range_le.trans Cardinal.mk_nat.le
    exact lt_of_le_of_lt (h1.trans (add_le_add h2 h3)) (Cardinal.add_lt_of_lt hℵ.le hBlt hℵ)
  have hs : HasSFIP (sbFamily B) := by
    apply sbSFIP_of_Q
    intro X hX
    rcases hX with ⟨f, -, rfl⟩ | ⟨k, rfl⟩
    · exact sbAbove_Q (sbMono f)
    · exact sbCol_Q k
  obtain ⟨Y, hYinf, hYsub⟩ := sbPseudo_of_small hs hFcard
  have hcol : ∀ n : ℕ, ∃ y ∈ Y, n ≤ (Nat.unpair y).1 := by
    intro n
    by_contra hne
    have hlow : ∀ y ∈ Y, (Nat.unpair y).1 < n := fun y hy => not_le.1 fun h => hne ⟨y, hy, h⟩
    apply hYinf
    have hfin : (Y \ sbCol n).Finite := hYsub _ (Or.inr (Set.mem_range_self n))
    refine Set.Finite.subset hfin ?_
    intro y hy
    refine ⟨hy, fun hc => ?_⟩
    have h1 : n ≤ (Nat.unpair y).1 := hc
    have h2 := hlow y hy
    omega
  choose g hgY hgcol using hcol
  have hEv : ∀ f ∈ B, EventuallyLT f (fun n => (Nat.unpair (g n)).2) := by
    intro f hf
    have hfin : (Y \ sbAbove (sbMono f)).Finite :=
      hYsub _ (Or.inl (Set.mem_image_of_mem _ hf))
    obtain ⟨M, hM⟩ := (hfin.image (fun y => (Nat.unpair y).1)).bddAbove
    refine ⟨M + 1, fun n hn => ?_⟩
    have hA : g n ∈ sbAbove (sbMono f) := by
      by_contra hA
      have hmem : (Nat.unpair (g n)).1 ∈ (fun y => (Nat.unpair y).1) '' (Y \ sbAbove (sbMono f)) :=
        ⟨g n, ⟨hgY n, hA⟩, rfl⟩
      have h1 : (Nat.unpair (g n)).1 ≤ M := hM hmem
      have h2 := hgcol n
      omega
    have h3 : sbMono f (Nat.unpair (g n)).1 < (Nat.unpair (g n)).2 := hA
    have h4 : f n ≤ sbMono f (Nat.unpair (g n)).1 :=
      (sbLe_mono f n).trans (sbMono_mono f (hgcol n))
    exact lt_of_le_of_lt h4 h3
  obtain ⟨f, hf, hnot⟩ := hB (fun n => (Nat.unpair (g n)).2)
  exact hnot (hEv f hf)

/-- Halbeisen 22.S.s_b_model_idea. In a model where `ℵ₁ < 𝔭` and `𝔭 = 𝔠`, the splitting, bounding and
dominating numbers all equal `𝔠`. The proof uses the Chapter 9 inequalities `𝔭 ≤ 𝔰` and `𝔭 ≤ 𝔟` together
with `𝔟 ≤ 𝔡 ≤ 𝔠`. -/
theorem splittingNumber_boundingNumber_dominatingNumber_eq_continuum_of_pseudoIntersection
    (h_gap : Cardinal.aleph 1 < pseudoIntersectionNumber)
    (h_eq : pseudoIntersectionNumber = Cardinal.continuum) :
    splittingNumber = Cardinal.continuum ∧ boundingNumber = Cardinal.continuum ∧
      dominatingNumber = Cardinal.continuum := by
  have hs : Cardinal.continuum ≤ splittingNumber := by
    rw [← h_eq]
    exact sbPseudo_le_splitting
  have hb : Cardinal.continuum ≤ boundingNumber := by
    rw [← h_eq]
    exact sbPseudo_le_bounding (Cardinal.aleph0_lt_aleph_one.trans h_gap)
  have hd : Cardinal.continuum ≤ dominatingNumber := hb.trans boundingNumber_le_dominatingNumber
  exact ⟨le_antisymm splittingNumber_le_continuum hs, le_antisymm boundingNumber_le_continuum hb,
    le_antisymm dominatingNumber_le_continuum hd⟩

end Halbeisen
