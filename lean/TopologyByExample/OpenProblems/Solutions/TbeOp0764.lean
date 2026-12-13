/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.EncyclopediaAndHandbook
public import TopologyByExample.Theorems.SigmaDiscreteBase
public import TopologyByExample.Spaces.OmegaOne

/-!
# Stone's bounded-class question on second-countable domains

For a Borel map from a second-countable space to a metrizable space we bound the
additive ranks of all open preimages. This implies TBE-OP-0764 for every subspace
of the real line, without using coanalyticity.

The proof specializes the rectangle argument of D. H. Fremlin, R. W. Hansell and
H. J. K. Junnila, *Borel functions of bounded class*, Trans. Amer. Math. Soc. 277
(1983), 835–849, §§8–14. For separable metric domains the result also follows
from their Theorem 16(v) and Corollary 17. See S. M. Srivastava, *A Course on
Borel Sets*, §4.3, p. 144, after Corollary 4.3.9, for the question. The rectangle
argument for the square of ω₁ is due to B. V. Rao (Srivastava, Theorem 3.1.24).

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

open Set TopologicalSpace Function
open TopologyByExample.OpenProblems.EncyclopediaAndHandbook

namespace TopologyByExample.OpenProblems.StoneBoundedClass

variable {X Y I J K : Type} [TopologicalSpace X] [TopologicalSpace Y]

/-! ## A rank calculus for families -/

/-- Derivations of countable additive rank, indexed by the small type of countable ordinals. -/
private inductive Level (X : Type) [TopologicalSpace X] : OmegaOne → Set X → Prop
  | basic {U : Set X} (h : IsOpen U) : Level X ⊥ U
  | join (a : OmegaOne) (b : ℕ → OmegaOne) (S : ℕ → Set X) (hb : ∀ n, b n < a)
      (hs : ∀ n, Level X (b n) (S n)ᶜ) : Level X a (⋃ n, S n)

private theorem Level.additive {a : OmegaOne} {S : Set X} (h : Level X a S) :
    IsBorelAdditiveOfRank X a.toOrd S := by
  intro H h₀ hstep
  induction h with
  | @basic U h =>
    have hz : (⊥ : OmegaOne).toOrd = 0 :=
      OmegaOne.toOrd_mk ⟨0, Ordinal.omega_pos 1⟩
    rw [hz]
    exact h₀ U h
  | join a b S hb _ ih =>
    exact hstep a.toOrd S fun n ↦ ⟨(b n).toOrd, OmegaOne.toOrd_strictMono (hb n), ih n⟩

private theorem Level.of_compl {a b : OmegaOne} {S : Set X} (h : Level X b Sᶜ) (hb : b < a) :
    Level X a S := by
  simpa only [iUnion_const] using Level.join a (fun _ ↦ b) (fun _ ↦ S) (fun _ ↦ hb) (fun _ ↦ h)

private theorem Level.compl {a : OmegaOne} {S : Set X} (h : Level X a S) :
    Level X (Order.succ a) Sᶜ :=
  Level.of_compl (by simpa only [compl_compl] using h) (Order.lt_succ a)

private theorem level_empty (a : OmegaOne) : Level X a ∅ := by
  rcases eq_or_lt_of_le (bot_le : ⊥ ≤ a) with rfl | ha
  · exact .basic isOpen_empty
  · exact Level.of_compl (.basic (by simp)) ha

private theorem level_univ (a : OmegaOne) : Level X a univ := by
  rcases eq_or_lt_of_le (bot_le : ⊥ ≤ a) with rfl | ha
  · exact .basic isOpen_univ
  · exact Level.of_compl (.basic (by simp)) ha

/-- A single countable rank works for every member of the indexed family. -/
private def Ranked (F : I → Set X) : Prop :=
  ∃ a : OmegaOne, ∀ i, Level X a (F i)

private theorem Ranked.compl {F : I → Set X} (h : Ranked F) : Ranked (fun i ↦ (F i)ᶜ) := by
  obtain ⟨a, ha⟩ := h
  exact ⟨Order.succ a, fun i ↦ (ha i).compl⟩

private theorem ranked_seq (F : ℕ → I → Set X) (h : ∀ n, Ranked (F n)) :
    Ranked (fun i ↦ ⋃ n, F n i) := by
  choose b hb using fun n ↦ (h n).compl
  obtain ⟨a, ha⟩ := OmegaOne.bddAbove_of_countable (countable_range b)
  exact ⟨Order.succ a, fun i ↦ Level.join _ b (fun n ↦ F n i)
    (fun n ↦ lt_of_le_of_lt (ha (mem_range_self n)) (Order.lt_succ _)) (fun n ↦ hb n i)⟩

private theorem ranked_iUnion [Countable K] (F : K → I → Set X) (h : ∀ k, Ranked (F k)) :
    Ranked (fun i ↦ ⋃ k, F k i) := by
  cases isEmpty_or_nonempty K with
  | inl hempty =>
    exact ⟨⊥, fun i ↦ by simpa using (level_empty (X := X) ⊥)⟩
  | inr hne =>
    obtain ⟨g, hg⟩ := exists_surjective_nat K
    have eq : (fun i ↦ ⋃ k, F k i) = (fun i ↦ ⋃ n, F (g n) i) :=
      funext fun i ↦ (iUnion_congr_of_surjective g hg (fun _ ↦ rfl)).symm
    rw [eq]
    exact ranked_seq _ fun n ↦ h (g n)

private theorem Ranked.union {F G : I → Set X} (hf : Ranked F) (hg : Ranked G) :
    Ranked (fun i ↦ F i ∪ G i) := by
  let S : Bool → I → Set X := fun b ↦ if b then G else F
  have hs : ∀ b, Ranked (S b) := by
    rintro (_ | _)
    · exact hf
    · exact hg
  have eq : (fun i ↦ F i ∪ G i) = (fun i ↦ ⋃ b, S b i) := by
    ext i x
    simp [S]
  exact eq.symm ▸ ranked_iUnion S hs

private theorem Ranked.inter {F G : I → Set X} (hf : Ranked F) (hg : Ranked G) :
    Ranked (fun i ↦ F i ∩ G i) := by
  simpa only [compl_union, compl_compl] using (hf.compl.union hg.compl).compl

private theorem level_of_borel {S : Set X} (h : IsBorelSet S) :
    ∃ a, Level X a S := by
  refine h {A | ∃ a, Level X a A} (fun _ ho ↦ ⟨⊥, .basic ho⟩) ?_ ?_
  · rintro A ⟨a, ha⟩
    exact ⟨_, ha.compl⟩
  · intro f hf
    obtain ⟨a, ha⟩ := ranked_seq (fun n (_ : Unit) ↦ f n) fun n ↦ by
      obtain ⟨b, hb⟩ := hf n
      exact ⟨b, fun _ ↦ hb⟩
    exact ⟨a, ha ()⟩

/-- To bound all the ranks it suffices to bound each family indexed by `ω₁`. -/
private theorem ranked_of_sequences (F : I → Set X)
    (h : ∀ g : OmegaOne → I, Ranked (fun a ↦ F (g a))) : Ranked F := by
  unfold Ranked
  by_contra! hn
  choose g hg using hn
  obtain ⟨a, ha⟩ := h g
  exact hg a (ha a)

/-! ## The σ-algebra generated by arbitrary rectangles -/

/-- Build a relation from rectangles by complements and countable unions. -/
private inductive Rect {I J : Type} : (I → J → Prop) → Prop
  | box (p : I → Prop) (q : J → Prop) : Rect (fun i j ↦ p i ∧ q j)
  | neg {r : I → J → Prop} (h : Rect r) : Rect (fun i j ↦ ¬ r i j)
  | sup {K : Type} [Countable K] (r : K → I → J → Prop) (h : ∀ k, Rect (r k)) :
      Rect (fun i j ↦ ∃ k, r k i j)

namespace Rect

variable {r s : I → J → Prop}

private theorem congr (h : Rect r) (he : ∀ i j, s i j ↔ r i j) : Rect s :=
  (show r = s from funext fun i ↦ funext fun j ↦ propext (he i j).symm) ▸ h

private theorem disj (hr : Rect r) (hs : Rect s) : Rect (fun i j ↦ r i j ∨ s i j) := by
  let t : Bool → I → J → Prop := fun b ↦ if b then s else r
  refine (Rect.sup t ?_).congr fun i j ↦ by simp [t]
  rintro (_ | _)
  · exact hr
  · exact hs

private theorem conj (hr : Rect r) (hs : Rect s) : Rect (fun i j ↦ r i j ∧ s i j) :=
  (hr.neg.disj hs.neg).neg.congr fun _ _ ↦ by simp

private theorem all [Countable K] (t : K → I → J → Prop) (h : ∀ k, Rect (t k)) :
    Rect (fun i j ↦ ∀ k, t k i j) :=
  (Rect.sup (fun k i j ↦ ¬ t k i j) fun k ↦ (h k).neg).neg.congr fun _ _ ↦ by simp

private theorem swap (hr : Rect r) : Rect (fun j i ↦ r i j) := by
  induction hr with
  | box p q => exact (Rect.box q p).congr fun _ _ ↦ and_comm
  | neg _ ih => exact ih.neg
  | sup t _ ih => exact Rect.sup (fun k j i ↦ t k i j) ih

private theorem countable_right [Countable J] (r : I → J → Prop) : Rect r :=
  (Rect.sup (fun k i j ↦ r i k ∧ j = k) fun k ↦ Rect.box _ _).congr fun _ _ ↦ by simp

/-- Equality of ordinal codes is a countable intersection of tests on individual bits. -/
private theorem eq_code (f : I → OmegaOne) (g : J → OmegaOne) :
    Rect (fun i j ↦ f i = g j) := by
  obtain ⟨e⟩ : Nonempty (OmegaOne ↪ Set ℕ) := by
    rw [← Cardinal.le_def, Cardinal.mk_set_nat]
    change Cardinal.mk (Ordinal.omega 1).ToType ≤ _
    rw [Cardinal.mk_toType, Ordinal.card_omega]
    exact Cardinal.aleph_one_le_continuum
  have h (n : ℕ) : Rect (fun i j ↦ (n ∈ e (f i) ↔ n ∈ e (g j))) := by
    have h₁ := Rect.box (fun i ↦ n ∈ e (f i)) (fun j ↦ n ∈ e (g j))
    have h₂ := Rect.box (fun i ↦ n ∉ e (f i)) (fun j ↦ n ∉ e (g j))
    exact (h₁.disj h₂).congr fun i j ↦ by tauto
  refine (Rect.all _ h).congr fun i j ↦ ?_
  exact ⟨fun he _ ↦ by rw [he], fun he ↦ e.injective (Set.ext he)⟩

private theorem of_countable_rows (r : I → OmegaOne → Prop)
    (h : ∀ i, {j | r i j}.Countable) : Rect r := by
  have hen (i : I) : ∃ f : ℕ → OmegaOne, ∀ j, r i j ↔ (∃ k, r i k) ∧ ∃ n, f n = j := by
    by_cases hex : ∃ j, r i j
    · obtain ⟨f, hf⟩ := (h i).exists_eq_range hex
      refine ⟨f, fun j ↦ ?_⟩
      simpa only [hex, true_and, mem_ofPred_eq, mem_range] using Set.ext_iff.mp hf j
    · exact ⟨fun _ ↦ ⊥, fun j ↦ ⟨fun hj ↦ (hex ⟨j, hj⟩).elim, fun hj ↦ (hex hj.1).elim⟩⟩
  choose f hf using hen
  have hd := Rect.box (fun i ↦ ∃ k, r i k) (fun _ : OmegaOne ↦ True)
  have hg := Rect.sup (fun n i j ↦ f i n = j) fun n ↦ eq_code (fun i ↦ f i n) id
  exact (hd.conj hg).congr fun i j ↦ by simpa only [and_true] using hf i j

/-- Cut at the diagonal so that each part has countable sections in one direction. -/
private theorem square (r : OmegaOne → OmegaOne → Prop) : Rect r := by
  have h₁ := of_countable_rows (fun i j ↦ r i j ∧ j ≤ i) fun i ↦
    (OmegaOne.countable_Iic i).mono fun _ h ↦ h.2
  have h₂ := of_countable_rows (fun j i ↦ r i j ∧ i ≤ j) fun j ↦
    (OmegaOne.countable_Iic j).mono fun _ h ↦ h.2
  refine (h₁.disj h₂.swap).congr fun i j ↦ ?_
  rw [← and_or_left]
  exact ⟨fun h ↦ ⟨h, le_total j i⟩, And.left⟩

end Rect

/-! ## Columns of bounded rank -/

private theorem Level.open_of_bot {U : Set X} (h : Level X ⊥ U) : IsOpen U := by
  cases h with
  | basic ho => exact ho
  | join a b S hb _ => exact (not_lt_bot (hb 0)).elim

private theorem Level.decompose {U : Set X} {a : OmegaOne} (h : Level X a U) (ha : a ≠ ⊥) :
    ∃ (b : ℕ → Iio a) (F : ℕ → Set X), U = ⋃ n, F n ∧ ∀ n, Level X (b n) (F n)ᶜ := by
  cases h with
  | basic _ => exact (ha rfl).elim
  | join a b S hb hs => exact ⟨fun n ↦ ⟨b n, hb n⟩, S, rfl, hs⟩

/-- On a second-countable space, a family of sets of a fixed rank gives a relation in
the rectangle σ-algebra. At a positive rank we group the terms by their lower ranks,
padding unused columns by the empty set after complementation. -/
private theorem Rect.columns [SecondCountableTopology X] (x : I → X)
    (F : J → Set X) (h : Ranked F) : Rect (fun i j ↦ x i ∈ F j) := by
  classical
  obtain ⟨a, ha⟩ := h
  induction a using WellFoundedLT.induction generalizing F with
  | ind a ih =>
    by_cases h₀ : a = ⊥
    · subst a
      let := (countable_countableBasis X).to_subtype
      have hr := Rect.sup (fun (B : countableBasis X) i j ↦ x i ∈ B.val ∧ B.val ⊆ F j)
        fun B ↦ Rect.box _ _
      refine hr.congr fun i j ↦ ⟨fun hij ↦ ?_, ?_⟩
      · obtain ⟨B, hB, hx, hs⟩ :=
          (isBasis_countableBasis X).exists_subset_of_mem_open hij (ha j).open_of_bot
        exact ⟨⟨B, hB⟩, hx, hs⟩
      · rintro ⟨B, hx, hs⟩
        exact hs hx
    · choose b S hS hs using fun j ↦ (ha j).decompose h₀
      let G : ℕ → Iio a → J → Set X :=
        fun n c j ↦ if b j n = c then (S j n)ᶜ else univ
      have hG (n : ℕ) (c : Iio a) (j : J) : Level X c (G n c j) := by
        dsimp only [G]
        split
        next he => rw [← he]; exact hs j n
        next => exact level_univ _
      let := (OmegaOne.countable_Iio a).to_subtype
      have hr := Rect.sup (fun n i j ↦ ∃ c : Iio a, x i ∉ G n c j) fun n ↦
        Rect.sup _ fun c ↦ (ih c c.property (G n c) (hG n c)).neg
      refine hr.congr fun i j ↦ ?_
      rw [hS j, mem_iUnion]
      constructor
      · rintro ⟨n, hn⟩
        exact ⟨n, b j n, by simpa [G]⟩
      · rintro ⟨n, c, hc⟩
        refine ⟨n, ?_⟩
        by_cases he : b j n = c
        · simpa [G, he] using hc
        · simp [G, he] at hc

/-! ## Disjoint families with Borel subunions -/

/-- The union of the members of `E` selected by `p`. -/
private def subunion (E : J → Set X) (p : J → Prop) : Set X :=
  {x | ∃ j, p j ∧ x ∈ E j}

/-- A rectangle-generated relation selects subunions of uniformly bounded rank.
Disjointness lets us interpret negation as complementation within the total union. -/
private theorem Rect.ranked {r : I → J → Prop} (h : Rect r) (E : J → Set X)
    (hd : ∀ i j x, x ∈ E i → x ∈ E j → i = j)
    (hb : ∀ p, IsBorelSet (subunion E p)) : Ranked (fun i ↦ subunion E (r i)) := by
  induction h with
  | box p q =>
    obtain ⟨a, ha⟩ := level_of_borel (hb q)
    refine ⟨a, fun i ↦ ?_⟩
    by_cases hi : p i
    · simpa only [hi, true_and] using ha
    · have he : subunion E (fun j ↦ p i ∧ q j) = ∅ := by
        ext x
        simp [subunion, hi]
      change Level X a (subunion E fun j ↦ p i ∧ q j)
      rw [he]
      exact level_empty _
  | @neg r _ ih =>
    obtain ⟨a, ha⟩ := level_of_borel (hb fun _ ↦ True)
    have ht : Ranked (fun _ : I ↦ subunion E (fun _ ↦ True)) := ⟨a, fun _ ↦ ha⟩
    have he : (fun i ↦ subunion E fun j ↦ ¬ r i j) =
        (fun i ↦ subunion E (fun _ ↦ True) ∩ (subunion E (r i))ᶜ) := by
      ext i x
      constructor
      · rintro ⟨j, hj, hx⟩
        refine ⟨⟨j, trivial, hx⟩, ?_⟩
        rintro ⟨k, hk, hy⟩
        exact hj (hd k j x hy hx ▸ hk)
      · rintro ⟨⟨j, -, hx⟩, hn⟩
        exact ⟨j, fun hj ↦ hn ⟨j, hj, hx⟩, hx⟩
    rw [he]
    exact ht.inter ih.compl
  | sup t _ ih =>
    have he : (fun i ↦ subunion E fun j ↦ ∃ k, t k i j) =
        (fun i ↦ ⋃ k, subunion E (t k i)) := by
      ext i x
      rw [mem_iUnion]
      constructor
      · rintro ⟨j, ⟨k, hk⟩, hx⟩
        exact ⟨k, j, hk, hx⟩
      · rintro ⟨k, j, hk, hx⟩
        exact ⟨j, ⟨k, hk⟩, hx⟩
    rw [he]
    exact ranked_iUnion _ ih

/-- If there are uncountably many nonempty members, choose `ω₁` distinct ones. Every
subset of the selected points is the trace of a subunion of this smaller family.
The square result bounds these subunions, so the columns lemma applies to arbitrary
relations between `ω₁` and the full index set. -/
private theorem rect_of_disjoint [SecondCountableTopology X] (E : J → Set X)
    (hd : ∀ i j x, x ∈ E i → x ∈ E j → i = j)
    (hn : ∀ j, (E j).Nonempty)
    (hb : ∀ p, IsBorelSet (subunion E p)) (r : OmegaOne → J → Prop) : Rect r := by
  by_cases hc : Countable J
  · exact Rect.countable_right r
  obtain ⟨e⟩ : Nonempty (OmegaOne ↪ J) := by
    rw [← Cardinal.le_def]
    change Cardinal.mk (Ordinal.omega 1).ToType ≤ _
    rw [Cardinal.mk_toType, Ordinal.card_omega, Cardinal.aleph_one_le_iff,
      Cardinal.aleph0_lt_mk_iff]
    exact ⟨hc⟩
  let D := fun a ↦ E (e a)
  have hd' (a b : OmegaOne) (x : X) (ha : x ∈ D a) (hb' : x ∈ D b) : a = b :=
    e.injective (hd _ _ x ha hb')
  have hb' (p : OmegaOne → Prop) : IsBorelSet (subunion D p) := by
    have he : subunion D p = subunion E (fun j ↦ ∃ a, p a ∧ e a = j) := by
      ext x
      constructor
      · rintro ⟨a, ha, hx⟩
        exact ⟨e a, ⟨a, ha, rfl⟩, hx⟩
      · rintro ⟨j, ⟨a, ha, rfl⟩, hx⟩
        exact ⟨a, ha, hx⟩
    rw [he]
    exact hb _
  obtain ⟨a, ha⟩ : Ranked (subunion D) :=
    ranked_of_sequences _ fun g ↦ (Rect.square g).ranked D hd' hb'
  choose x hx using fun i ↦ hn (e i)
  have hr := Rect.columns x (fun j ↦ subunion D fun i ↦ r i j) ⟨a, fun _ ↦ ha _⟩
  refine hr.congr fun i j ↦ ⟨fun hij ↦ ⟨i, hij, hx i⟩, ?_⟩
  rintro ⟨k, hk, hmem⟩
  exact hd' k i (x i) hmem (hx i) ▸ hk

private theorem ranked_subunions [SecondCountableTopology X] (E : J → Set X)
    (hd : ∀ i j x, x ∈ E i → x ∈ E j → i = j)
    (hn : ∀ j, (E j).Nonempty)
    (hb : ∀ p, IsBorelSet (subunion E p)) : Ranked (subunion E) :=
  ranked_of_sequences _ fun r ↦ (rect_of_disjoint E hd hn hb r).ranked E hd hb

/-! ## Open preimages -/

/-- Take the nonempty preimages within each layer of a σ-discrete basis. The selected
sets in one layer are disjoint and every subunion is the preimage of an open set. -/
public theorem hasBoundedBorelClass [SecondCountableTopology X] [MetrizableSpace Y]
    {f : X → Y} (hf : IsBorelMap f) : HasBoundedBorelClass f := by
  let := sigmaDiscreteBase_of_metrizableSpace (X := Y)
  obtain ⟨B, hB, hd⟩ := SigmaDiscreteBase.exists_basis (X := Y)
  let J := fun n ↦ {U : B n // (f ⁻¹' U.val).Nonempty}
  let E := fun n (U : J n) ↦ f ⁻¹' U.val.val
  let S := fun n (V : {V : Set Y // IsOpen V}) ↦
    subunion (E n) fun U ↦ U.val.val ⊆ V.val
  have hs (n : ℕ) : Ranked (S n) := by
    have he (U W : J n) (x : X) (hu : x ∈ E n U) (hw : x ∈ E n W) : U = W := by
      apply Subtype.ext
      by_contra hne
      exact disjoint_left.mp ((hd n).pairwiseDisjoint hne) hu hw
    have hb (p : J n → Prop) : IsBorelSet (subunion (E n) p) := by
      have eq : subunion (E n) p = f ⁻¹' ⋃ U : J n, ⋃ _ : p U, U.val.val := by
        ext x
        simp [subunion, E]
      rw [eq]
      exact hf _ (isOpen_iUnion fun U ↦ isOpen_iUnion fun _ ↦
        hB.isOpen (mem_iUnion.mpr ⟨n, U.val.property⟩))
    obtain ⟨a, ha⟩ := ranked_subunions (E n) he (fun U ↦ U.property) hb
    exact ⟨a, fun V ↦ ha (fun U ↦ U.val.val ⊆ V.val)⟩
  obtain ⟨a, ha⟩ := ranked_seq S hs
  refine ⟨a.toOrd, a.toOrd_lt_omega_one, fun V hv ↦ ?_⟩
  have eq : f ⁻¹' V = ⋃ n, S n ⟨V, hv⟩ := by
    ext x
    rw [mem_iUnion]
    constructor
    · intro hx
      obtain ⟨U, hu, hxu, hsub⟩ := hB.exists_subset_of_mem_open (a := f x) hx hv
      obtain ⟨n, hn⟩ := mem_iUnion.mp hu
      exact ⟨n, ⟨⟨U, hn⟩, x, hxu⟩, hsub, hxu⟩
    · rintro ⟨n, U, hsub, hxu⟩
      exact hsub hxu
  rw [eq]
  exact (ha ⟨V, hv⟩).additive

/-- TBE-OP-0764. The subspace topology of any subset of the real line has a countable base. -/
public theorem stoneBorelMapCoanalyticRealToMetrizableBoundedClass :
    StoneBorelMapCoanalyticRealToMetrizableBoundedClass := by
  intro X _ Y _ _ f hf
  exact hasBoundedBorelClass hf

end TopologyByExample.OpenProblems.StoneBoundedClass
