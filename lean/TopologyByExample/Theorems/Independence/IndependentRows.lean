/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.SetTheory.Cardinal.Arithmetic
public import Mathlib.Topology.Constructions
import Mathlib.Tactic.TypeStar
import Mathlib.Data.Finset.Preimage

/-!
# Independent rows for an enlargement with the countable chain condition

Code each column by a subset of the original carrier. Finite traces
distinguish any finitely many columns. Reserve an additional countable
set of columns on which each row has finite support.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.Independence

open Cardinal hiding univ

namespace CccEnvelope

/-- A row records a finite test, a set of accepted answers and a finite
set of extra tags. Its first coordinate allows arbitrary repetitions. -/
abbrev Row (Y : Type) := Y × Finset Y × Finset (Finset Y) × Finset ℕ

/-- The underlying set, before choosing any clopen separators. -/
def Space (Y : Type) := Y ⊕ Row Y

/-- An ordered pair of subsets of the enlarged carrier. -/
abbrev Pair (Y : Type) := Set (Space Y) × Set (Space Y)
/-- A column belongs to a pair of sets or to a natural number. -/
abbrev Column (Y : Type) := Pair Y ⊕ ℕ

variable {Y : Type}

/-- The original points. -/
def base : Y → Space Y := Sum.inl

/-- The added points. -/
def extra : Row Y → Space Y := Sum.inr

theorem base_injective : Injective (base (Y := Y)) := Sum.inl_injective

theorem extra_injective : Injective (extra (Y := Y)) := Sum.inr_injective

theorem cases {P : Space Y → Prop} (hb : ∀ x, P (base x)) (he : ∀ d, P (extra d)) :
    ∀ x, P x := Sum.rec hb he

theorem cardinality [Infinite Y] : #(Space Y) = #Y := by
  have hn := aleph0_le_mk Y
  have hd : #(Row Y) = #Y := by
    simp only [Row, mk_prod, mk_finset_of_infinite, lift_id, mk_nat, mk_mul_aleph0_eq,
      Cardinal.mul_eq_self hn]
  rw [Space, mk_sum, lift_id, lift_id, hd, Cardinal.add_eq_self hn]

variable [Uncountable Y]

/-- Each pair of sets gets a different column. -/
def code : Pair Y ↪ Set Y := by
  have he : #(Pair Y) ≤ #(Set Y) := by
    rw [Pair, mk_prod, lift_id, mk_set, cardinality, mk_set,
      Cardinal.mul_eq_self ((aleph0_le_mk Y).trans (cantor _).le)]
  exact ((Cardinal.le_def _ _).mp he).some

open scoped Classical in
/-- The trace on a finite set of the code of a pair. -/
def cut (s : Finset Y) (i : Pair Y) := s.filter (· ∈ code i)

open scoped Classical in
/-- The unconstrained binary labels of a row. -/
def label (d : Row Y) : Column Y → Bool
  | .inl i => decide (cut d.2.1 i ∈ d.2.2.1)
  | .inr n => decide (n ∈ d.2.2.2)

private theorem separate (t : Finset (Pair Y)) :
    ∃ s : Finset Y, InjOn (cut s) t := by
  classical
  have aux (i j : Pair Y) : ∃ a : Y, (a ∈ code i ↔ a ∈ code j) → i = j := by
    by_cases he : i = j
    · exact ⟨Classical.arbitrary _, fun _ ↦ he⟩
    obtain ⟨a, ha⟩ := not_forall.mp (fun h : ∀ a, a ∈ code i ↔ a ∈ code j ↦
      he (code.injective (Set.ext h)))
    exact ⟨a, fun h ↦ (ha h).elim⟩
  choose a ha using aux
  let s := (t ×ˢ t).image (fun p ↦ a p.1 p.2)
  refine ⟨s, fun i hi j hj h ↦ ha i j ?_⟩
  have hx : a i j ∈ s := Finset.mem_image.mpr ⟨(i, j), Finset.mem_product.mpr ⟨hi, hj⟩, rfl⟩
  simpa [cut, hx] using (show a i j ∈ cut s i ↔ a i j ∈ cut s j from h ▸ Iff.rfl)

/-- Smallness of an exceptional set of rows. -/
def Few (H : Set (Row Y)) := #H < #Y

theorem Few.union {H K : Set (Row Y)} (hh : Few H) (hk : Few K) : Few (H ∪ K) :=
  (mk_union_le _ _).trans_lt (add_lt_of_lt (aleph0_le_mk Y) hh hk)

theorem few_of_countable {H : Set (Row Y)} (hh : H.Countable) : Few H :=
  (le_aleph0_iff_set_countable.mpr hh).trans_lt aleph0_lt_mk

/-- Any finite pattern occurs even after excluding fewer than |Y| rows. -/
theorem realize (t : Finset (Column Y)) (p : Column Y → Bool)
    {H : Set (Row Y)} (hh : Few H) :
    ∃ d ∉ H, ∀ i ∈ t, label d i = p i := by
  classical
  let F := t.preimage Sum.inl (Sum.inl_injective.injOn)
  obtain ⟨s, hs⟩ := separate F
  let T := (F.filter (fun i ↦ p (.inl i) = true)).image (cut s)
  let A := (t.filter (fun i ↦ p i = true)).preimage Sum.inr (Sum.inr_injective.injOn)
  obtain ⟨b, hb⟩ : ∃ b, b ∉ Prod.fst '' H := by
    by_contra! h
    have hle := mk_le_of_surjective (f := fun d : H ↦ d.val.1) (fun b ↦ by
      obtain ⟨d, hd, he⟩ := h b
      exact ⟨⟨d, hd⟩, he⟩)
    exact (not_le_of_gt hh) hle
  refine ⟨(b, s, T, A), fun h ↦ hb (mem_image_of_mem _ h), ?_⟩
  rintro (i | n) hi
  · have hF : i ∈ F := Finset.mem_preimage.mpr hi
    change decide (cut s i ∈ T) = _
    rw [Bool.eq_iff_iff, decide_eq_true_eq]
    constructor
    · rintro h
      obtain ⟨j, hj, he⟩ := Finset.mem_image.mp h
      obtain ⟨hj, hp⟩ := Finset.mem_filter.mp hj
      exact hs hj hF he ▸ hp
    exact fun hp ↦ Finset.mem_image.mpr ⟨i, Finset.mem_filter.mpr ⟨hF, hp⟩, rfl⟩
  simp [label, A, hi]

end CccEnvelope

end TopologyByExample.Independence
