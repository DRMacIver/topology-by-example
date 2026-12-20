/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.EncyclopediaAndHandbook
import all TopologyByExample.OpenProblems.Resolved.EncyclopediaAndHandbook
import TopologyByExample.Theorems.SigmaDiscreteBase

/-!
# Stone's bounded Borel class question under CH

We specialize the saturated ideal argument of Fremlin, Hansell and Junnila, *Borel
functions of bounded class*, Trans. Amer. Math. Soc. 277 (1983), §§8–14, to disjoint
families and the continuum hypothesis. We use the rectangle and rank lemmas for
TBE-OP-0764. Under CH every countable prefix of a membership pattern has at most
`ℵ₁` possible values. An Ulam matrix lets us remove all small prefix classes at once.
Only countably many complete patterns remain.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

open Set TopologicalSpace Function
open TopologyByExample.OpenProblems.EncyclopediaAndHandbook

namespace TopologyByExample.OpenProblems.StoneBoundedClass

variable {X Y I J : Type} [TopologicalSpace X] [TopologicalSpace Y] {E : J → Set X}

private abbrev subE (E : J → Set X) (A : Set J) := subunion E (fun j => j ∈ A)

/-- The ideal of subfamilies for which all subunions have a common countable rank. -/
private def SmallFamily (E : J → Set X) (A : Set J) : Prop :=
  ∃ a : OmegaOne, ∀ B : Set J, B ⊆ A → Level X a (subE E B)

private theorem SmallFamily.mono {A B : Set J} (ha : SmallFamily E A) (hs : B ⊆ A) :
    SmallFamily E B := by
  obtain ⟨a, ha⟩ := ha
  exact ⟨a, fun C hc => ha C (hc.trans hs)⟩

private theorem SmallFamily.union {A B : Set J} (ha : SmallFamily E A) (hb : SmallFamily E B) :
    SmallFamily E (A ∪ B) := by
  obtain ⟨a, ha⟩ := ha
  obtain ⟨b, hb⟩ := hb
  have h₁ : Ranked (fun C : Set J => subE E (C ∩ A : Set J)) :=
    ⟨a, fun _ => ha _ inter_subset_right⟩
  have h₂ : Ranked (fun C : Set J => subE E (C ∩ B : Set J)) :=
    ⟨b, fun _ => hb _ inter_subset_right⟩
  obtain ⟨c, hc⟩ := h₁.union h₂
  refine ⟨c, fun C hs => ?_⟩
  have he : subE E C = subE E (C ∩ A : Set J) ∪ subE E (C ∩ B : Set J) := by
    ext x
    constructor
    · rintro ⟨j, hj, hx⟩
      rcases hs hj with h | h
      · exact Or.inl ⟨j, ⟨hj, h⟩, hx⟩
      · exact Or.inr ⟨j, ⟨hj, h⟩, hx⟩
    · rintro (⟨j, hj, hx⟩ | ⟨j, hj, hx⟩) <;> exact ⟨j, hj.1, hx⟩
  rw [he]
  exact hc C

private theorem small_countable [Countable I] (A : I → Set J) (h : ∀ i, SmallFamily E (A i)) :
    SmallFamily E (⋃ i, A i) := by
  choose a ha using h
  have hr (i : I) : Ranked (fun C : Set J => subE E (C ∩ A i : Set J)) :=
    ⟨a i, fun _ => ha i _ inter_subset_right⟩
  obtain ⟨b, hb⟩ := ranked_iUnion _ hr
  refine ⟨b, fun C hs => ?_⟩
  have he : subE E C = ⋃ i, subE E (C ∩ A i : Set J) := by
    ext x
    rw [mem_iUnion]
    constructor
    · rintro ⟨j, hj, hx⟩
      obtain ⟨i, hi⟩ := mem_iUnion.mp (hs hj)
      exact ⟨i, j, ⟨hj, hi⟩, hx⟩
    · rintro ⟨i, j, hj, hx⟩
      exact ⟨j, hj.1, hx⟩
  rw [he]
  exact hb C

/-- Disjointness and Borel measurability of every subunion. -/
private structure Admissible (E : J → Set X) : Prop where
  disj : ∀ i j x, x ∈ E i → x ∈ E j → i = j
  borel : ∀ p, IsBorelSet (subunion E p)

private theorem Admissible.saturated (h : Admissible E) (A : I → Set J)
    (hd : ∀ i j x, x ∈ A i → x ∈ A j → i = j) : {i | ¬ SmallFamily E (A i)}.Countable := by
  classical
  by_contra hc
  obtain ⟨e⟩ : Nonempty (OmegaOne ↪ {i | ¬ SmallFamily E (A i)}) := by
    rw [← Cardinal.le_def]
    change Cardinal.mk (Ordinal.omega 1).ToType ≤ _
    rw [Cardinal.mk_toType, Ordinal.card_omega, Cardinal.aleph_one_le_iff,
      Cardinal.aleph0_lt_mk_iff]
    exact ⟨hc⟩
  have bad (a : OmegaOne) :
      ∃ B : Set J, B ⊆ A (e a).val ∧ ¬ Level X a (subE E B) := by
    by_contra! H
    exact (e a).property ⟨a, H⟩
  choose B hb hbad using bad
  let D (a : OmegaOne) := subE E (B a)
  have hd' : ∀ i j x, x ∈ D i → x ∈ D j → i = j := by
    rintro i j x ⟨k, hk, hx⟩ ⟨l, hl, hy⟩
    obtain rfl := h.disj k l x hx hy
    exact e.injective (Subtype.ext (hd _ _ k (hb i hk) (hb j hl)))
  have hb' (p : OmegaOne → Prop) : IsBorelSet (subunion D p) := by
    have he : subunion D p = subunion E (fun j => ∃ i, p i ∧ j ∈ B i) := by
      ext x
      constructor
      · rintro ⟨i, hi, j, hj, hx⟩
        exact ⟨j, ⟨i, hi, hj⟩, hx⟩
      · rintro ⟨j, ⟨i, hi, hj⟩, hx⟩
        exact ⟨i, hi, j, hj, hx⟩
    rw [he]
    exact h.borel _
  obtain ⟨a, ha⟩ := (Rect.square (· = ·)).ranked D hd' hb'
  apply hbad a
  have he : subunion D (fun j => a = j) = D a := by
    ext x
    simp [subunion]
  rw [← show subunion D (fun j => a = j) = subE E (B a) from he]
  exact ha a

/-- An Ulam matrix turns saturation into closure under unions of length `ω₁`. -/
private theorem Admissible.small_omegaOne (h : Admissible E) (A : OmegaOne → Set J)
    (hs : ∀ i, SmallFamily E (A i)) : SmallFamily E (⋃ i, A i) := by
  classical
  let t (x : (⋃ i, A i)) := wellFounded_lt.min {i | x.val ∈ A i} (mem_iUnion.mp x.property)
  have ht (x : (⋃ i, A i)) : x.val ∈ A (t x) :=
    wellFounded_lt.min_mem {i | x.val ∈ A i} (mem_iUnion.mp x.property)
  have he (i : OmegaOne) : Nonempty (Iio i ↪ ℕ) := by
    have : Countable (Iio i) := (OmegaOne.countable_Iio i).to_subtype
    rw [← Cardinal.le_def, Cardinal.mk_nat]
    exact Cardinal.mk_le_aleph0
  let e (i) := (he i).some
  let B (n : ℕ) (i : OmegaOne) : Set J :=
    {x | ∃ hx : x ∈ ⋃ i, A i, ∃ hi : i < t ⟨x, hx⟩, e _ ⟨i, hi⟩ = n}
  have hd (n : ℕ) : ∀ i j x, x ∈ B n i → x ∈ B n j → i = j := by
    rintro i j x ⟨hx, hi, hn⟩ ⟨_, hj, hn'⟩
    exact congrArg Subtype.val ((e (t ⟨x, hx⟩)).injective (hn.trans hn'.symm))
  obtain ⟨a, ha⟩ := OmegaOne.bddAbove_of_countable
    (countable_iUnion fun n => h.saturated (B n) (hd n))
  have hb (n : ℕ) : SmallFamily E (B n (Order.succ a)) :=
    Classical.byContradiction fun hn => (Order.lt_succ a).not_ge (ha (mem_iUnion.mpr ⟨n, hn⟩))
  have : Countable (Iic (Order.succ a)) := (OmegaOne.countable_Iic (Order.succ a)).to_subtype
  refine ((small_countable (fun i : Iic (Order.succ a) => A i.val) (fun i => hs _)).union
    (small_countable _ hb)).mono ?_
  intro x hx
  let y : (⋃ i, A i) := ⟨x, hx⟩
  rcases le_or_gt (t y) (Order.succ a) with le | lt
  · exact Or.inl (mem_iUnion.mpr ⟨⟨_, le⟩, ht y⟩)
  · exact Or.inr (mem_iUnion.mpr ⟨e (t y) ⟨Order.succ a, lt⟩, hx, lt, rfl⟩)

private theorem Admissible.small_union (h : Admissible E) (A : I → Set J)
    (hi : Cardinal.mk I ≤ Cardinal.mk OmegaOne) (hs : ∀ i, SmallFamily E (A i)) :
    SmallFamily E (⋃ i, A i) := by
  cases isEmpty_or_nonempty I with
  | inl he => exact small_countable A hs
  | inr hn =>
    obtain ⟨e⟩ := (Cardinal.le_def _ _).mp hi
    have he : (⋃ i, A i) = ⋃ a : OmegaOne, A (invFun e a) :=
      (iUnion_congr_of_surjective (invFun e) (invFun_surjective e.injective) (fun _ => rfl)).symm
    rw [he]
    exact h.small_omegaOne _ (fun _ => hs _)

/-- If a full pattern has small fibre, so does one of its countable prefixes.
The sets of points first differing at the various indices are pairwise disjoint. -/
private theorem Admissible.prefix (h : Admissible E) (r : OmegaOne → J → Prop) (x : J)
    (hx : SmallFamily E {y | ∀ i, r i y ↔ r i x}) :
    ∃ a : OmegaOne, SmallFamily E {y | ∀ i < a, r i y ↔ r i x} := by
  let D (i : OmegaOne) := {y | ¬ (r i y ↔ r i x) ∧ ∀ j < i, r j y ↔ r j x}
  have hd (i j : OmegaOne) (y : J) (hi : y ∈ D i) (hj : y ∈ D j) : i = j := by
    rcases lt_trichotomy i j with lt | eq | gt
    · exact (hi.1 (hj.2 i lt)).elim
    · exact eq
    · exact (hj.1 (hi.2 j gt)).elim
  obtain ⟨a, ha⟩ := OmegaOne.bddAbove_of_countable (h.saturated D hd)
  have ht : SmallFamily E (⋃ i : Ioi a, D i.val) :=
    h.small_union _ (Cardinal.mk_set_le _) (fun i =>
      Classical.byContradiction fun hn => i.property.not_ge (ha hn))
  refine ⟨Order.succ a, (hx.union ht).mono ?_⟩
  intro y hy
  by_cases he : ∀ i, r i y ↔ r i x
  · exact Or.inl he
  rw [not_forall] at he
  obtain ⟨i, hi, hmin⟩ := wellFounded_lt.has_min {i | ¬ (r i y ↔ r i x)} he
  have hai : a < i := lt_of_not_ge fun le => hi (hy i (le.trans_lt (Order.lt_succ a)))
  refine Or.inr (mem_iUnion.mpr ⟨⟨i, hai⟩, hi, fun j hj => ?_⟩)
  exact Classical.byContradiction fun hn => hmin j hn hj

/-- Each countable prefix partition has at most continuum many cells. Under CH the
union of all the small cells, over all prefix lengths, is small. -/
private theorem Admissible.small_fibres (h : Admissible E)
    (ch : Cardinal.continuum.{0} = Cardinal.aleph 1) (r : OmegaOne → J → Prop) :
    SmallFamily E {x | SmallFamily E {y | ∀ i, r i y ↔ r i x}} := by
  let C (a : OmegaOne) (t : Set (Iio a)) := {y | ∀ i : Iio a, r i.val y ↔ i ∈ t}
  let T (a : OmegaOne) := {t | SmallFamily E (C a t)}
  have card (a : OmegaOne) : Cardinal.mk (T a) ≤ Cardinal.mk OmegaOne := by
    have : Countable (Iio a) := (OmegaOne.countable_Iio a).to_subtype
    refine (Cardinal.mk_set_le _).trans ?_
    change Cardinal.mk (Set (Iio a)) ≤ Cardinal.mk (Ordinal.omega 1).ToType
    rw [Cardinal.mk_toType, Ordinal.card_omega, ← ch, Cardinal.mk_set,
      ← Cardinal.two_power_aleph0]
    exact Cardinal.power_le_power_left (by norm_num) Cardinal.mk_le_aleph0
  have hs (a : OmegaOne) : SmallFamily E (⋃ t : T a, C a t.val) :=
    h.small_union _ (card a) fun t => t.property
  refine (h.small_omegaOne _ hs).mono ?_
  intro x hx
  obtain ⟨a, ha⟩ := h.prefix r x hx
  let t := {i : Iio a | r i.val x}
  have ht : t ∈ T a := ha.mono (fun y hy i hi => hy ⟨i, hi⟩)
  exact mem_iUnion.mpr ⟨a, mem_iUnion.mpr ⟨⟨t, ht⟩, fun _ => Iff.rfl⟩⟩

/-- All subunions have bounded rank. For any sequence of membership tests, the
positive pattern classes form a countable family and the rest are jointly small. -/
private theorem Admissible.ranked_ch (h : Admissible E)
    (ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : Ranked (subunion E) := by
  refine ranked_of_sequences _ fun r => ?_
  let F (t : OmegaOne → Prop) := {x | ∀ i, r i x ↔ t i}
  let P := {t | ¬ SmallFamily E (F t)}
  have hc : P.Countable :=
    h.saturated F fun i j _ hi hj => funext fun a => propext ((hi a).symm.trans (hj a))
  have : Countable P := hc.to_subtype
  let U (t : P) (i : OmegaOne) := subunion E (fun j => t.val i ∧ j ∈ F t.val)
  have hr (t : P) : Ranked (U t) :=
    (Rect.box t.val (fun j => j ∈ F t.val)).ranked E h.disj h.borel
  let S := {x | SmallFamily E (F (fun i => r i x))}
  let V (i : OmegaOne) := subunion E (fun j => r i j ∧ j ∈ S)
  have hv : Ranked V := by
    obtain ⟨a, ha⟩ := h.small_fibres ch r
    exact ⟨a, fun i => ha {j | r i j ∧ j ∈ S} (fun _ hj => hj.2)⟩
  have he : (fun i => subunion E (r i)) = fun i => V i ∪ ⋃ t : P, U t i := by
    ext i x
    rw [mem_union, mem_iUnion]
    constructor
    · rintro ⟨j, hj, hx⟩
      by_cases hs : j ∈ S
      · exact Or.inl ⟨j, ⟨hj, hs⟩, hx⟩
      · exact Or.inr ⟨⟨fun a => r a j, hs⟩, j, ⟨hj, fun _ => Iff.rfl⟩, hx⟩
    · rintro (⟨j, ⟨hj, _⟩, hx⟩ | ⟨t, j, ⟨ht, hj⟩, hx⟩)
      · exact ⟨j, hj, hx⟩
      · exact ⟨j, (hj i).mpr ht, hx⟩
  rw [he]
  exact hv.union (ranked_iUnion U hr)

/-- Under CH every Borel map into a metrizable space has bounded Borel class.
We use the σ-discrete basis reduction of TBE-OP-0764. -/
private theorem bounded_of_ch [MetrizableSpace Y] (ch : Cardinal.continuum.{0} = Cardinal.aleph 1)
    {f : X → Y} (hf : IsBorelMap f) : HasBoundedBorelClass f := by
  have := sigmaDiscreteBase_of_metrizableSpace (X := Y)
  obtain ⟨B, hb, hd⟩ := SigmaDiscreteBase.exists_basis (X := Y)
  let E (n : ℕ) (U : B n) := f ⁻¹' U.val
  let F (n : ℕ) (V : {V : Set Y // IsOpen V}) :=
    subunion (E n) fun U => U.val ⊆ V.val
  have hr (n : ℕ) : Ranked (F n) := by
    have he : Admissible (E n) := by
      constructor
      · intro i j x hi hj
        by_contra hne
        exact disjoint_left.mp ((hd n).pairwiseDisjoint hne) hi hj
      · intro p
        have hs : subunion (E n) p = f ⁻¹' ⋃ U : B n, ⋃ _ : p U, U.val := by
          ext x
          simp [subunion, E]
        rw [hs]
        exact hf _ (isOpen_iUnion fun U => isOpen_iUnion fun _ =>
          hb.isOpen (mem_iUnion.mpr ⟨n, U.property⟩))
    obtain ⟨a, ha⟩ := he.ranked_ch ch
    exact ⟨a, fun V => ha (fun U => U.val ⊆ V.val)⟩
  obtain ⟨a, ha⟩ := ranked_seq F hr
  refine ⟨a.toOrd, a.toOrd_lt_omega_one, fun V hv => ?_⟩
  have eq : f ⁻¹' V = ⋃ n, F n ⟨V, hv⟩ := by
    ext x
    rw [mem_iUnion]
    constructor
    · intro hx
      obtain ⟨U, hu, hm, hs⟩ := hb.exists_subset_of_mem_open (a := f x) hx hv
      obtain ⟨n, hn⟩ := mem_iUnion.mp hu
      exact ⟨n, ⟨U, hn⟩, hs, hm⟩
    · rintro ⟨n, U, hs, hm⟩
      exact hs hm
  rw [eq]
  exact (ha ⟨V, hv⟩).additive

/-- The positive consistency side of TBE-OP-0389 under CH. -/
public theorem stoneBorelMapBetweenMetrizableBoundedClass_of_ch
    (ch : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    StoneBorelMapBetweenMetrizableBoundedClass := by
  intro X Y _ _ _ _ f hf
  exact bounded_of_ch ch hf

end TopologyByExample.OpenProblems.StoneBoundedClass
