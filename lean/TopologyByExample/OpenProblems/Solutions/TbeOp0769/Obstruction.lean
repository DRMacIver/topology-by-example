/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.PorterWoodsMonkSetTheory
public import TopologyByExample.Axioms.Diamond

/-!
# TBE-OP-0769. A rank obstruction to properness

A countable list of partial ordinal labels on the underlying space violates properness
if distinct values for a fixed label have disjoint Borel events, and every countable
ordinal occurs somewhere on the list off a small set depending on the ordinal.
Only the ZFC countable boundedness lemma from the diamond module is needed.

The Borel bridge follows the argument of the repository's TbeOp0573.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0769

open Set Function Filter Topology
open TopologyByExample.OpenProblems.PorterWoodsMonkSetTheory
open TopologyByExample.OrdinalCombinatorics

variable {X : Type}

/-- The catalogue Borel predicate agrees with Borel measurability. -/
theorem borel_iff [TopologicalSpace X] [MeasurableSpace X] [BorelSpace X] {A : Set X} :
    IsBorelSet A ↔ MeasurableSet A := by
  constructor
  · intro h
    exact h {s | MeasurableSet s} (fun _ ho => ho.measurableSet) (fun _ hc => hc.compl)
      (fun _ hu => MeasurableSet.iUnion hu)
  · intro h C ho hc hu
    rw [BorelSpace.measurable_eq (α := X), borel] at h
    exact MeasurableSpace.generateFrom_induction _ (fun s _ => s ∈ C) (fun t ht _ => ho t ht)
      (ho ∅ isOpen_empty) (fun t _ ht => hc t ht) (fun f _ hf => hu f hf) A h

variable {I J : Set (Set X)}

/-- The generated ideal in the question. -/
def generated (I J : Set (Set X)) : Set (Set X) :=
  {S | ∃ A ∈ I, ∃ B ∈ J, S ⊆ A ∪ B}

/-- Closure properties of the join, given its nontriviality. -/
theorem generated_sigma (hi : IsSigmaIdealOn I) (hj : IsSigmaIdealOn J)
    (hnt : univ ∉ generated I J) : IsSigmaIdealOn (generated I J) := by
  refine ⟨⟨∅, hi.1, ∅, hj.1, empty_subset _⟩, hnt, ?_, ?_⟩
  · rintro _ _ ⟨a, ha, b, hb, h⟩ hs
    exact ⟨a, ha, b, hb, hs.trans h⟩
  · intro f h
    change ∀ n, ∃ a ∈ I, ∃ b ∈ J, f n ⊆ a ∪ b at h
    choose a ha b hb hs using h
    refine ⟨_, hi.2.2.2 a ha, _, hj.2.2.2 b hb, iUnion_subset fun n x hx => ?_⟩
    exact (hs n hx).imp (mem_iUnion_of_mem n) (mem_iUnion_of_mem n)

/-- Finite union closure in the catalogue convention. -/
theorem small_union (hi : IsSigmaIdealOn I) {A B : Set X} (ha : A ∈ I) (hb : B ∈ I) :
    A ∪ B ∈ I := by
  let f := fun n : ℕ => if n = 0 then A else B
  have hf : ∀ n, f n ∈ I := by
    intro n
    unfold f
    split <;> assumption
  apply hi.2.2.1 _ _ (hi.2.2.2 f hf)
  exact union_subset (show f 0 ⊆ _ from subset_iUnion f 0) (show f 1 ⊆ _ from subset_iUnion f 1)

private theorem close_countable {Y : Type} (F : List Y → Y) {A : Set Y} (ha : A.Countable) :
    ∃ M : Set Y, M.Countable ∧ A ⊆ M ∧ ∀ l, (∀ x ∈ l, x ∈ M) → F l ∈ M := by
  let C : ℕ → Set Y := Nat.rec (motive := fun _ => Set Y) A fun _ S =>
     S ∪ range (fun l : List S => F (l.map Subtype.val))
  have hm : Monotone C := monotone_nat_of_le_succ fun _ => subset_union_left
  have hc (n) : (C n).Countable := by
    induction n with
    | zero => exact ha
    | succ n ih =>
      exact ih.union (@countable_range Y (List ↥(C n)) (@List.countable _ ih.to_subtype)
        (fun l => F (l.map Subtype.val)))
  refine ⟨_, countable_iUnion hc, subset_iUnion C 0, ?_⟩
  intro l hl
  have hex : ∃ n, ∀ x ∈ l, x ∈ C n := by
    induction l with
    | nil => exact ⟨0, by simp⟩
    | cons a l ih =>
      obtain ⟨n, hn⟩ := ih fun x hx => hl x (List.mem_cons_of_mem _ hx)
      obtain ⟨m, hm'⟩ := mem_iUnion.mp (hl a List.mem_cons_self)
      refine ⟨max n m, fun x hx => ?_⟩
      rcases List.mem_cons.mp hx with rfl | hx
      · exact hm (le_max_right n m) hm'
      · exact hm (le_max_left n m) (hn x hx)
  obtain ⟨n, hn⟩ := hex
  apply mem_iUnion_of_mem (n + 1)
  refine Or.inr ⟨l.attach.map (fun x => (⟨x.val, hn _ x.property⟩ : C n)), ?_⟩
  simp [Function.comp_def]

variable [TopologicalSpace X]

/-- A literal inclusion gives a refinement modulo the ideal. -/
theorem le_of_subset (hi : IsSigmaIdealOn I) {p q : IdealPoset X I} (h : p.val ⊆ q.val) :
    IdealLe p q := by
  unfold IdealLe
  rw [sdiff_eq_empty.mpr h]
  exact hi.1

/-- Transitivity of refinement modulo the ideal. -/
theorem le_trans_ideal (hi : IsSigmaIdealOn I) {p q r : IdealPoset X I}
    (hp : IdealLe p q) (hq : IdealLe q r) : IdealLe p r := by
  refine hi.2.2.1 _ _ (small_union hi hp hq) ?_
  exact fun x hx => by
    by_cases h : x ∈ q.val
    · exact Or.inr ⟨h, hx.2⟩
    · exact Or.inl ⟨hx.1, h⟩

private theorem small_trace (hi : IsSigmaIdealOn I) {p q : IdealPoset X I} {A : Set X}
    (hle : IdealLe q p) (hp : p.val ∩ A ∈ I) : q.val ∩ A ∈ I := by
  refine hi.2.2.1 _ _ (small_union hi hle hp) ?_
  intro x hx
  by_cases h : x ∈ p.val
  · exact Or.inr ⟨h, hx.2⟩
  · exact Or.inl ⟨hx.1, h⟩

variable [MeasurableSpace X] [BorelSpace X]

/-- A countable array that attains every countable ordinal modulo the ideal
precludes properness. Each dense set decides at most one value for its row. -/
theorem not_proper_of_events {κ : Type} [Countable κ] [Nonempty κ]
    (hi : IsSigmaIdealOn I)
    (E : κ → TopologyByExample.OrdinalCombinatorics.OmegaOne → Set X)
    (hE : ∀ s a, MeasurableSet (E s a))
    (hu : ∀ s a b, ∀ x ∈ E s a, x ∈ E s b → a = b)
    (hc : ∀ a, (⋃ s, E s a)ᶜ ∈ I) : ¬ IsProperIdealForcing X I := by
  let P := IdealPoset X I
  let L := fun s (d : P) => {a | d.val ∩ E s a ∉ I}
  let D := fun s => {d : P | (L s d).Subsingleton}
  intro hpr
  have dense (s) (p : P) : ∃ d ∈ D s, IdealLe d p := by
    by_cases h : (L s p).Nonempty
    · obtain ⟨a, ha⟩ := h
      let d : P := ⟨p.val ∩ E s a,
        borel_iff.mpr ((borel_iff.mp p.property.1).inter (hE s a)), ha⟩
      have heq {b} (hb : b ∈ L s d) : a = b := by
        by_contra hne
        apply hb
        apply hi.2.2.1 _ _ hi.1
        intro x hx
        exact (hne (hu s a b x hx.1.2 hx.2)).elim
      exact ⟨d, fun _ hb _ hc => (heq hb).symm.trans (heq hc),
        le_of_subset hi inter_subset_left⟩
    · exact ⟨p, fun _ ha _ _ => (h ⟨_, ha⟩).elim, le_of_subset hi Subset.rfl⟩
  have down (s) : ∀ d ∈ D s, ∀ q : P, IdealLe q d → q ∈ D s := by
    intro d hd q hq a ha b hb
    exact hd (fun h => ha (small_trace hi hq h)) (fun h => hb (small_trace hi hq h))
  obtain ⟨F, hF⟩ := hpr (range D) (by
    rintro _ ⟨s, rfl⟩
    exact ⟨dense s, down s⟩)
  let p : P := ⟨univ, borel_iff.mpr MeasurableSet.univ, hi.2.1⟩
  obtain ⟨M, hm, hbase, hcl⟩ := close_countable F
    ((countable_range (fun s => Sum.inr (D s))).insert (Sum.inl p))
  obtain ⟨q, _, hq⟩ := hF M hm hcl p (hbase (mem_insert _ _))
  let W := (Sum.inl : P → P ⊕ Set P) ⁻¹' M
  have hw : W.Countable := hm.preimage Sum.inl_injective
  have hl : (⋃ s, ⋃ d ∈ W ∩ D s, L s d).Countable := by
    exact countable_iUnion fun s => (hw.mono inter_subset_left).biUnion fun d hd =>
      Set.Subsingleton.countable hd.2
  obtain ⟨a, ha⟩ := exists_bound_of_countable hl
  have hex : ∃ s, q.val ∩ E s a ∉ I := by
    by_contra! h
    obtain ⟨e, he⟩ := exists_surjective_nat κ
    have hb : (⋃ s, q.val ∩ E s a) ∈ I := by
      rw [← he.iUnion_comp (fun s => q.val ∩ E s a)]
      exact hi.2.2.2 _ fun n => h (e n)
    apply q.property.2
    refine hi.2.2.1 _ _ (small_union hi hb (hc a)) ?_
    intro x hx
    by_cases h : x ∈ ⋃ s, E s a
    · obtain ⟨s, hs⟩ := mem_iUnion.mp h
      exact Or.inl (mem_iUnion.mpr ⟨s, hx, hs⟩)
    · exact Or.inr h
  obtain ⟨s, hs⟩ := hex
  let r : P := ⟨q.val ∩ E s a,
    borel_iff.mpr ((borel_iff.mp q.property.1).inter (hE s a)), hs⟩
  obtain ⟨d, hd, hdm, w, hwr, hwd⟩ := hq (D s) (mem_range_self s)
    (hbase (Or.inr ⟨s, rfl⟩)) r (le_of_subset hi inter_subset_left)
  have hpos : a ∈ L s d := by
    intro h
    apply w.property.2
    refine hi.2.2.1 _ _ (small_union hi hwr (small_trace hi hwd h)) ?_
    intro x hx
    by_cases hr : x ∈ r.val
    · exact Or.inr ⟨hx, hr.2⟩
    · exact Or.inl ⟨hx, hr⟩
  exact lt_irrefl a (ha (mem_iUnion.mpr ⟨s, mem_biUnion ⟨hdm, hd⟩ hpos⟩))

end TopologyByExample.OpenProblems.Solutions.TbeOp0769
