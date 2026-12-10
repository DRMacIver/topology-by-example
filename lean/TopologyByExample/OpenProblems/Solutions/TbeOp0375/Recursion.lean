/-
Copyright (c) 2026 David R. MacIver, Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0375.Independent
public import Mathlib.SetTheory.Cardinal.Cofinality.Ordinal
public import Mathlib.Order.Filter.Ultrafilter.Basic

/-!
# Pair-good ultrafilters over a given ultrafilter

An ultrafilter `p` on `J` is *pair-good* if every family of members of `p` indexed by pairs of
points of `J` is refined by a family indexed by points: `W a ∩ W b ⊆ G a b` for `a ≠ b`. Every
good ultrafilter in Keisler's sense is pair-good.

Given an ultrafilter `r` on an infinite set `B`, we build a pair-good ultrafilter on
`B × Set B` whose image under the first projection is `r`. This is Kunen's construction of good
ultrafilters (Kunen, *Ultrafilters and independent sets*, Trans. Amer. Math. Soc. 172 (1972),
Theorem 3.2), with three changes: the recursion starts from the pullback of `r` (the independent
functions depend only on the second coordinate); each stage decides one set and then refines one
family indexed by pairs (only when all its members are already present); and stages are
scheduled through a bijection `Stage ≃ Stage × Data`, so each datum recurs at arbitrarily late
stages, while König's theorem bounds the stages at which the members of a family appear.

The stage bookkeeping (histories, the past filter, the well-founded recursion) is adapted from
`TopologyByExample.Theorems.LinkedFilterRecursion`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section
open Set Filter Cardinal

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0375

/-- An ultrafilter is *pair-good* for an index type `ι` if every family of its members indexed
by pairs is refined by a family of members indexed by points. -/
def PairGood {K : Type} (p : Ultrafilter K) (ι : Type) : Prop :=
  ∀ G : ι → ι → Set K, (∀ a b, G a b ∈ p) →
    ∃ W : ι → Set K, (∀ a, W a ∈ p) ∧ ∀ a b, a ≠ b → W a ∩ W b ⊆ G a b

/-- Pair-goodness passes to index types that inject into the given one. -/
theorem PairGood.of_injective {K ι ι' : Type} {p : Ultrafilter K} (hp : PairGood p ι)
    (e : ι' → ι) (he : Function.Injective e) : PairGood p ι' := by
  classical
  intro G hG
  let G' : ι → ι → Set K := fun a b ↦
    if h : (∃ a', e a' = a) ∧ ∃ b', e b' = b then G h.1.choose h.2.choose else univ
  have hG' : ∀ a b, G' a b ∈ p := by
    intro a b
    simp only [G']
    split_ifs
    · exact hG _ _
    · exact univ_mem
  obtain ⟨W, hW, hWG⟩ := hp G' hG'
  refine ⟨fun a ↦ W (e a), fun a ↦ hW _, fun a b hab ↦ ?_⟩
  have hex : (∃ a', e a' = e a) ∧ ∃ b', e b' = e b := ⟨⟨a, rfl⟩, ⟨b, rfl⟩⟩
  have := hWG (e a) (e b) (he.ne hab)
  simp only [G', dite_eq_left hex] at this
  rwa [he hex.1.choose_spec, he hex.2.choose_spec] at this

variable (B : Type) [Infinite B]

/-- The points of the new level: pairs of a point of `B` and a subset of `B`. -/
abbrev Pt := B × Set B

/-- Indices of the independent functions. -/
abbrev Idx := Set (Set B)

/-- The data handled at one stage: a set to decide and a family indexed by pairs. -/
abbrev Data := Set (Pt B ⊕ Pt B × Pt B × Pt B)

/-- The stages, indexed by the initial ordinal of cardinality `|Idx B|`. -/
abbrev Stage := (#(Idx B)).ord.ToType

instance : Infinite (Set B) :=
  Infinite.of_injective (fun b : B ↦ ({b} : Set B)) Set.singleton_injective

instance : Infinite (Pt B) := inferInstance

theorem card_pt : #(Pt B) = #(Set B) := by
  rw [mk_prod, lift_id, lift_id, mk_set]
  exact mul_eq_right (aleph0_le_mk _ |>.trans (cantor _).le) (cantor _).le (mk_ne_zero B)

omit [Infinite B] in
theorem card_prod3 (T : Type) [Infinite T] : #(T × T × T) = #T := by
  simp only [mk_prod, lift_id, mul_eq_self (aleph0_le_mk T)]

theorem card_data : #(Data B) = #(Idx B) := by
  have h3 : #(Pt B × Pt B × Pt B) = #(Pt B) := card_prod3 _
  have hs : #(Pt B ⊕ Pt B × Pt B × Pt B) = #(Set B) := by
    rw [mk_sum, lift_id, lift_id, h3, add_eq_self (aleph0_le_mk _), card_pt]
  rw [mk_set, mk_set, hs, mk_set]

theorem aleph0_lt_card_idx : ℵ₀ < #(Idx B) :=
  (aleph0_le_mk (Set B)).trans_lt (cantor _ |>.trans_eq (mk_set (α := Set B)).symm)

omit [Infinite B] in
theorem card_stage : #(Stage B) = #(Idx B) := mk_ord_toType _

omit [Infinite B] in
theorem card_Iio_stage (a : Stage B) : #(Iio a) < #(Idx B) := by
  have h : Cardinal.ord #(Stage B) = Ordinal.type (α := Stage B) (· < ·) := by
    rw [card_stage, Ordinal.type_toType]
  simpa only [card_stage] using Cardinal.mk_Iio_lt a h

theorem exists_fam : ∃ h : Idx B → Set B → Finset (Pt B), FunIndependent h :=
  exists_funIndependent (by rw [mk_finset_of_infinite, card_pt])

/-- A fixed independent family of `2^(2^|B|)` functions from `Set B` to `Finset (Pt B)`. -/
def fam : Idx B → Set B → Finset (Pt B) := (exists_fam B).choose

theorem fam_independent : FunIndependent (fam B) := (exists_fam B).choose_spec

/-- The set decoded from a datum. -/
def decodeA (d : Data B) : Set (Pt B) := {x | Sum.inl x ∈ d}

/-- The family indexed by pairs decoded from a datum. -/
def decodeG (d : Data B) (a b : Pt B) : Set (Pt B) := {x | Sum.inr (a, b, x) ∈ d}

theorem exists_schedule_equiv : Nonempty (Stage B ≃ Stage B × Data B) := by
  rw [← Cardinal.eq, mk_prod, lift_id, lift_id, card_stage, card_data,
    mul_eq_self (aleph0_lt_card_idx B).le]

/-- The schedule: each datum is handled at arbitrarily late stages. -/
def schedule (a : Stage B) : Data B := ((exists_schedule_equiv B).some a).2

theorem schedule_cofinal (d : Data B) (a : Stage B) : ∃ b, a < b ∧ schedule B b = d := by
  classical
  let e := (exists_schedule_equiv B).some
  by_contra hc
  push Not at hc
  have hsub : range (fun c : Stage B ↦ e.symm (c, d)) ⊆ Iic a := by
    rintro _ ⟨c, rfl⟩
    by_contra hlt
    exact hc _ (lt_of_not_ge hlt) (by simp [schedule, e])
  have hinj : Function.Injective fun c : Stage B ↦ e.symm (c, d) := by
    intro c c' h
    simpa using e.symm.injective h
  have h1 := mk_le_mk_of_subset hsub
  rw [mk_range_eq _ hinj, card_stage, ← insert_Iio] at h1
  have h2 : #(insert a (Iio a) : Set (Stage B)) < #(Idx B) := by
    refine (mk_insert_le).trans_lt ?_
    exact add_lt_of_lt (aleph0_lt_card_idx B).le (card_Iio_stage B a)
      (one_lt_aleph0.trans (aleph0_lt_card_idx B))
  exact h1.not_gt h2

/-- The data retained after one stage. -/
structure StageData where
  /-- The filter after this stage. -/
  filter : Filter (Pt B)
  /-- The finitely many functions consumed at this stage. -/
  spent : Finset (Idx B)

variable {B} (r : Ultrafilter B)

/-- The starting filter: the pullback of `r` along the first projection. -/
def initial : Filter (Pt B) := comap Prod.fst (r : Filter B)

/-- The functions consumed strictly before the current stage. -/
def usedBefore {a : Stage B} (old : Iio a → StageData B) : Set (Idx B) :=
  ⋃ b : Iio a, ((old b).spent : Set (Idx B))

theorem card_usedBefore_lt {a : Stage B} (old : Iio a → StageData B) :
    #(usedBefore old) < #(Idx B) := by
  have hb : #(usedBefore old) ≤ #(Iio a) * ℵ₀ :=
    (mk_iUnion_le _).trans
      (mul_le_mul' le_rfl (ciSup_le' fun _ ↦ (Finset.finite_toSet _).lt_aleph0.le))
  exact hb.trans_lt (mul_lt_of_lt (aleph0_lt_card_idx B).le (card_Iio_stage B a)
    (aleph0_lt_card_idx B))

/-- The invariants needed from an earlier history. -/
structure GoodHistory {a : Stage B} (old : Iio a → StageData B) : Prop where
  /-- Every earlier filter extends the initial filter. -/
  extends_initial : ∀ b, (old b).filter ≤ initial r
  /-- Later filters extend earlier filters. -/
  antitone : ∀ b c, b ≤ c → (old c).filter ≤ (old b).filter
  /-- Every earlier filter supports all functions still available now. -/
  independent : ∀ b, Ind (fam B) Prod.snd (old b).filter (usedBefore old)ᶜ

/-- The filter generated by the initial filter and the earlier chain. -/
def pastFilter {a : Stage B} (old : Iio a → StageData B) : Filter (Pt B) :=
  ⨅ b : Option (Iio a), b.elim (initial r) (fun b ↦ (old b).filter)

variable {r}

theorem GoodHistory.directed {a : Stage B} {old : Iio a → StageData B}
    (h : GoodHistory r old) :
    Directed (· ≥ ·) (fun b : Option (Iio a) ↦ b.elim (initial r) (fun b ↦ (old b).filter)) := by
  intro b c
  cases b with
  | none =>
    cases c with
    | none => exact ⟨none, le_rfl, le_rfl⟩
    | some c => exact ⟨some c, h.extends_initial c, le_rfl⟩
  | some b =>
    cases c with
    | none => exact ⟨some b, le_rfl, h.extends_initial b⟩
    | some c =>
      rcases le_total b c with hbc | hcb
      · exact ⟨some c, h.antitone b c hbc, le_rfl⟩
      · exact ⟨some b, le_rfl, h.antitone c b hcb⟩

theorem GoodHistory.past_independent {a : Stage B} {old : Iio a → StageData B}
    (h : GoodHistory r old) : Ind (fam B) Prod.snd (pastFilter r old) (usedBefore old)ᶜ := by
  apply Ind.iInf _ h.directed
  intro b
  cases b with
  | none => exact (ind_comap_fst (fam_independent B) (r : Filter B)).mono (subset_univ _)
  | some b => exact h.independent b

variable (r)

/-- The guarantees supplied by one completed stage. -/
structure StepProperty (a : Stage B) (old : Iio a → StageData B) (d : StageData B) : Prop where
  /-- The new filter extends the past filter. -/
  le_past : d.filter ≤ pastFilter r old
  /-- All remaining functions are independent. -/
  independent : Ind (fam B) Prod.snd d.filter (usedBefore old ∪ (d.spent : Set (Idx B)))ᶜ
  /-- The scheduled set has been decided. -/
  decided : decodeA B (schedule B a) ∈ d.filter ∨ (decodeA B (schedule B a))ᶜ ∈ d.filter
  /-- The scheduled family has been refined if all its members were present. -/
  refined : (∀ x y, decodeG B (schedule B a) x y ∈ pastFilter r old) →
    ∃ W : Pt B → Set (Pt B), (∀ x, W x ∈ d.filter) ∧
      ∀ x y, x ≠ y → W x ∩ W y ⊆ decodeG B (schedule B a) x y

theorem exists_step (a : Stage B) (old : Iio a → StageData B) (h : GoodHistory r old) :
    ∃ d : StageData B, StepProperty r a old d := by
  classical
  obtain ⟨F₁, hF₁, E, hE, hdec, hI₁⟩ := h.past_independent.decide (decodeA B (schedule B a))
  by_cases hG : ∀ x y, decodeG B (schedule B a) x y ∈ F₁
  · have hsmall : #↥(usedBefore old ∪ (E : Set (Idx B))) < #(Idx B) :=
      (mk_union_le _ _).trans_lt (add_lt_of_lt (aleph0_lt_card_idx B).le
        (card_usedBefore_lt old) ((Finset.finite_toSet E).lt_aleph0.trans
          (aleph0_lt_card_idx B)))
    obtain ⟨φ₀, hφ₀⟩ : (usedBefore old ∪ (E : Set (Idx B)))ᶜ.Nonempty := by
      by_contra hn
      rw [not_nonempty_iff_eq_empty, compl_empty_iff] at hn
      have := mk_le_mk_of_subset (subset_univ (usedBefore old ∪ (E : Set (Idx B))))
      rw [hn, mk_univ] at hsmall
      exact hsmall.false
    have hφ₀' : φ₀ ∈ (usedBefore old)ᶜ \ (E : Set (Idx B)) := by
      simpa [not_or] using hφ₀
    obtain ⟨F₂, hF₂, W, hW, hWG, hI₂⟩ := hI₁.refine hφ₀' _ hG
    refine ⟨⟨F₂, insert φ₀ E⟩, hF₂.trans hF₁, hI₂.mono ?_, ?_, fun _ ↦ ⟨W, hW, hWG⟩⟩
    · intro φ hφ
      simp only [Finset.coe_insert, mem_compl_iff, mem_union, mem_insert_iff, not_or] at hφ
      exact ⟨⟨hφ.1, hφ.2.2⟩, hφ.2.1⟩
    · rcases hdec with hA | hA
      · exact Or.inl (hF₂ hA)
      · exact Or.inr (hF₂ hA)
  · refine ⟨⟨F₁, E⟩, hF₁, hI₁.mono ?_, hdec, fun hpast ↦ ?_⟩
    · intro φ hφ
      simp only [mem_compl_iff, mem_union, not_or] at hφ
      exact ⟨hφ.1, hφ.2⟩
    · exact absurd (fun x y ↦ hF₁ (hpast x y)) hG

/-- One recursion step; the fallback is unused on the constructed valid history. -/
def step (a : Stage B) (old : Iio a → StageData B) : StageData B := by
  classical
  exact if h : GoodHistory r old then (exists_step r a old h).choose else ⟨initial r, ∅⟩

theorem step_spec (a : Stage B) (old : Iio a → StageData B) (h : GoodHistory r old) :
    StepProperty r a old (step r a old) := by
  simpa only [step, dite_eq_left h] using (exists_step r a old h).choose_spec

/-- The sequence of filter extensions. -/
def stages : Stage B → StageData B :=
  wellFounded_lt.fix fun a old ↦ step r a (fun b : Iio a ↦ old b b.property)

theorem stages_eq (a : Stage B) : stages r a = step r a (fun b : Iio a ↦ stages r b) := by
  rw [stages, WellFounded.fix_eq]

omit [Infinite B] in
theorem pastFilter_le_initial {a : Stage B} (old : Iio a → StageData B) :
    pastFilter r old ≤ initial r :=
  iInf_le _ none

omit [Infinite B] in
theorem pastFilter_le {a : Stage B} (old : Iio a → StageData B) (b : Iio a) :
    pastFilter r old ≤ (old b).filter :=
  iInf_le (fun b : Option (Iio a) ↦ b.elim (initial r) (fun b ↦ (old b).filter)) (some b)

theorem stages_spec (a : Stage B) :
    StepProperty r a (fun b : Iio a ↦ stages r b) (stages r a) := by
  induction a using (wellFounded_lt : WellFounded ((· < ·) : Stage B → Stage B → Prop)).induction
    with
  | h a ih =>
    have hh : GoodHistory r (fun b : Iio a ↦ stages r b) := by
      constructor
      · intro b
        exact (ih b b.property).le_past.trans (pastFilter_le_initial r _)
      · intro b c hbc
        rcases lt_or_eq_of_le hbc with hbc | rfl
        · exact (ih c c.property).le_past.trans (pastFilter_le r _ ⟨b, hbc⟩)
        · exact le_rfl
      · intro b
        apply (ih b b.property).independent.mono
        intro x hx hbad
        rcases hbad with hbad | hbad
        · obtain ⟨c, hc⟩ := mem_iUnion.mp hbad
          have hca : (c.val : Stage B) < a :=
            lt_trans (show (c.val : Stage B) < b.val from c.property) b.property
          exact hx (mem_iUnion.mpr ⟨⟨c, hca⟩, hc⟩)
        · exact hx (mem_iUnion.mpr ⟨b, hbad⟩)
    rw [stages_eq r a]
    exact step_spec r a _ hh

theorem stages_antitone : Antitone (fun a ↦ (stages r a).filter) := by
  intro a b hab
  rcases lt_or_eq_of_le hab with hab | rfl
  · exact (stages_spec r b).le_past.trans (pastFilter_le r _ ⟨a, hab⟩)
  · exact le_rfl

instance : Nonempty (Stage B) := by
  rw [← Cardinal.mk_ne_zero_iff, card_stage]
  exact (aleph0_lt_card_idx B).ne_bot

/-- The final filter. -/
def result : Filter (Pt B) := ⨅ a, (stages r a).filter

theorem result_neBot : NeBot (result r) := by
  apply iInf_neBot_of_directed' (stages_antitone r).directed_ge
  intro a
  have := (stages_spec r a).independent
  exact this.neBot

theorem result_le_initial : result r ≤ initial r :=
  (iInf_le _ (Classical.arbitrary (Stage B))).trans
    ((stages_spec r _).le_past.trans (pastFilter_le_initial r _))

theorem result_decides (A : Set (Pt B)) : A ∈ result r ∨ Aᶜ ∈ result r := by
  obtain ⟨a, -, ha⟩ := schedule_cofinal B (Sum.inl '' A) (Classical.arbitrary _)
  have hA : decodeA B (schedule B a) = A := by
    ext x; simp [decodeA, ha]
  have hle : result r ≤ (stages r a).filter := iInf_le _ a
  rcases (stages_spec r a).decided with h | h <;> rw [hA] at h
  · exact Or.inl (hle h)
  · exact Or.inr (hle h)

/-- The constructed ultrafilter. -/
def goodExt : Ultrafilter (Pt B) :=
  Ultrafilter.ofComplNotMemIff (result r) fun s ↦ by
    have := result_neBot r
    constructor
    · intro hs
      exact (result_decides r s).resolve_right hs
    · intro hs hsc
      exact (result r).empty_notMem (by simpa using inter_mem hs hsc) |> fun h ↦ h.elim

theorem mem_goodExt {s : Set (Pt B)} : s ∈ goodExt r ↔ s ∈ result r := Iff.rfl

theorem goodExt_map_fst : (goodExt r).map Prod.fst = r := by
  apply Ultrafilter.coe_le_coe.mp
  rw [Ultrafilter.coe_map, map_le_iff_le_comap]
  exact result_le_initial r

theorem goodExt_pairGood : PairGood (goodExt r) (Pt B) := by
  classical
  intro G hG
  have hd : Directed (· ≥ ·) fun a ↦ (stages r a).filter := (stages_antitone r).directed_ge
  have hξ : ∀ xy : Pt B × Pt B, ∃ a, G xy.1 xy.2 ∈ (stages r a).filter := fun xy ↦
    (mem_iInf_of_directed hd _).mp (hG xy.1 xy.2)
  choose ξ hξ using hξ
  have hnc : ¬ IsCofinal (range ξ) := by
    intro hc
    have h1 := Order.cof_le hc
    rw [Ordinal.cof_toType] at h1
    have h2 : #(range ξ) < (#(Idx B)).ord.cof := by
      refine mk_range_le.trans_lt ?_
      rw [mk_prod, lift_id, mul_eq_self (aleph0_le_mk _), card_pt, mk_set (α := Set B)]
      exact lt_cof_ord_power (aleph0_le_mk _) one_lt_two
    exact h1.not_gt h2
  obtain ⟨a₀, ha₀⟩ := BddAbove.of_not_isCofinal hnc
  let d : Data B := Sum.inr '' {t : Pt B × Pt B × Pt B | t.2.2 ∈ G t.1 t.2.1}
  obtain ⟨b, hab, hb⟩ := schedule_cofinal B d a₀
  have hG' : decodeG B (schedule B b) = G := by
    ext x y z; simp [decodeG, hb, d]
  have hpast : ∀ x y, decodeG B (schedule B b) x y ∈
      pastFilter r (fun c : Iio b ↦ stages r c) := by
    intro x y
    rw [hG']
    have hlt : ξ (x, y) < b := lt_of_le_of_lt (ha₀ ⟨(x, y), rfl⟩) hab
    exact pastFilter_le r _ ⟨ξ (x, y), hlt⟩ (hξ (x, y))
  obtain ⟨W, hW, hWG⟩ := (stages_spec r b).refined hpast
  rw [hG'] at hWG
  exact ⟨W, fun x ↦ (iInf_le _ b : result r ≤ _) (hW x), hWG⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp0375
