/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ConnectednessExtremes
public import TopologyByExample.Theorems.DiscreteCovers
public import Mathlib.Data.List.Lex
public import Mathlib.Basic.Real.Basic

/-!
# Finite words of finite sets

Order words by strict inclusion at the first differing letter, placing proper
extensions below their prefixes. Strict upper rays form a basis. Principal
upper sets give compact neighbourhoods and words with a fixed sequence of
letter sizes form a discrete subspace.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.FiniteSetWords

/-- Finite words in the alphabet of finite subsets of the reals. -/
structure Space where
  /-- The letters in order, starting at the root. -/
  letters : List (Finset ℝ)

instance : Nonempty Space := ⟨⟨[]⟩⟩

instance : Nontrivial Space :=
  ⟨⟨[]⟩, ⟨[∅]⟩, by simp⟩

instance : PartialOrder Space :=
  let r : Space → Space → Prop := fun x y ↦ List.Lex (· > ·) y.letters x.letters
  letI : IsStrictOrder Space r := {
    irrefl := fun x ↦ List.lex_irrefl (r := (· > ·)) (fun _ ↦ lt_irrefl _) x.letters
    trans := fun _ _ _ h k ↦ List.lex_trans (fun p q ↦ lt_trans q p) k h }
  partialOrderOfSO r

/-- Appending one letter gives a word immediately below the prefix in the tree. -/
def child (x : Space) (A : Finset ℝ) : Space := ⟨x.letters ++ [A]⟩

theorem child_lt (x : Space) (A : Finset ℝ) : child x A < x := by
  change List.Lex (· > ·) x.letters (x.letters ++ [A])
  simpa using List.Lex.append_left (· > ·) (List.Lex.nil (a := A) (l := [])) x.letters

theorem child_lt_child_iff {x : Space} {A B : Finset ℝ} :
    child x A < child x B ↔ A < B := by
  change List.Lex (· > ·) (x.letters ++ [B]) (x.letters ++ [A]) ↔ A < B
  induction x.letters with
  | nil => exact List.lex_singleton_iff _ _
  | cons a w ih => exact List.lex_cons_iff.trans ih

private theorem child_mono (x : Space) : Monotone (child x) := by
  intro A B h
  rcases h.eq_or_lt with rfl | h
  · exact le_rfl
  exact (child_lt_child_iff.mpr h).le

private theorem exists_letter {v w : List (Finset ℝ)} (h : List.Lex (· > ·) v w) :
    ∃ A, List.Lex (· > ·) (v ++ [A]) w := by
  induction h with
  | @nil a l =>
    obtain ⟨r, hr⟩ := Infinite.exists_notMem_finset a
    exact ⟨insert r a, .rel (Finset.ssubset_insert hr)⟩
  | rel h => exact ⟨∅, .rel h⟩
  | cons h ih =>
    obtain ⟨A, ha⟩ := ih
    exact ⟨A, .cons ha⟩

/-- The children are cofinal strictly below a word. -/
theorem exists_child_above {x y : Space} (h : y < x) : ∃ A, y < child x A :=
  exists_letter h

private theorem upper_of_children (v w : List (Finset ℝ))
    (h : ∀ A, List.Lex (· > ·) w (v ++ [A])) :
    v = w ∨ List.Lex (· > ·) w v := by
  induction v generalizing w with
  | nil =>
    cases w with
    | nil => exact Or.inl rfl
    | cons b w =>
      have he : List.Lex (· > ·) w [] := List.lex_cons_iff.mp (h b)
      cases he
  | cons a v ih =>
    cases w with
    | nil => exact Or.inr .nil
    | cons b w =>
      by_cases he : a = b
      · subst b
        exact (ih w (fun A ↦ List.lex_cons_iff.mp (h A))).imp
          (congrArg (a :: ·)) List.Lex.cons
      have hs : List.Lex (· > ·) (b :: w) (a :: (v ++ [∅])) := h ∅
      cases hs with
      | rel hlt => exact Or.inr (.rel hlt)
      | cons _ => exact (he rfl).elim

instance : TopologicalSpace Space where
  IsOpen U := ∀ x ∈ U, ∃ A, Ioi (child x A) ⊆ U
  isOpen_univ _ _ := ⟨∅, subset_univ _⟩
  isOpen_inter _ _ hu hv x hx := by
    obtain ⟨A, ha⟩ := hu x hx.1
    obtain ⟨B, hb⟩ := hv x hx.2
    refine ⟨A ∪ B, subset_inter ?_ ?_⟩
    · exact (Ioi_subset_Ioi (child_mono x Finset.subset_union_left)).trans ha
    exact (Ioi_subset_Ioi (child_mono x Finset.subset_union_right)).trans hb
  isOpen_sUnion S hs x hx := by
    obtain ⟨U, hu, hx⟩ := mem_sUnion.mp hx
    obtain ⟨A, ha⟩ := hs U hu x hx
    exact ⟨A, ha.trans (subset_sUnion_of_mem hu)⟩

/-- Every strict upper ray is open. -/
theorem isOpen_ray (x : Space) : IsOpen (Ioi x) := by
  intro y hy
  obtain ⟨A, ha⟩ := exists_child_above hy
  exact ⟨A, Ioi_subset_Ioi ha.le⟩

/-- The rays based at the children form a neighbourhood base. -/
theorem nhds_basis (x : Space) : (𝓝 x).HasBasis (fun _ ↦ True) (fun A ↦ Ioi (child x A)) := by
  refine hasBasis_iff.mpr fun U ↦ ⟨fun hu ↦ ?_, ?_⟩
  · obtain ⟨V, hs, hv, hx⟩ := mem_nhds_iff.mp hu
    obtain ⟨A, ha⟩ := hv x hx
    exact ⟨A, trivial, ha.trans hs⟩
  rintro ⟨A, -, hs⟩
  exact mem_of_superset ((isOpen_ray _).mem_nhds (child_lt x A)) hs

/-- Every neighbourhood of a word contains one of its children. -/
theorem exists_child_mem {x : Space} {U : Set Space} (h : U ∈ 𝓝 x) : ∃ A, child x A ∈ U := by
  obtain ⟨A, -, hs⟩ := (nhds_basis x).mem_iff.mp h
  obtain ⟨B, hb⟩ := exists_child_above (child_lt x A)
  exact ⟨B, hs hb⟩

/-- The specialisation order agrees with the order of words. -/
theorem specializes_iff {x y : Space} : y ⤳ x ↔ x ≤ y := by
  rw [specializes_iff_forall_open]
  constructor
  · intro h
    obtain ⟨v⟩ := x
    obtain ⟨w⟩ := y
    exact (upper_of_children v w fun A ↦ h _ (isOpen_ray _) (child_lt ⟨v⟩ A)).imp
      (congrArg Space.mk) id
  intro h U hu hx
  obtain ⟨A, ha⟩ := hu x hx
  exact ha ((child_lt x A).trans_le h)

instance : T0Space Space :=
  (t0Space_iff_inseparable _).mpr fun _ _ h ↦ le_antisymm
    (specializes_iff.mp h.specializes') (specializes_iff.mp h.specializes)

/-- An open cover of a principal upper set has a one-member subcover. -/
theorem isCompact_upper (x : Space) : IsCompact (Ici x) := by
  apply isCompact_of_finite_subcover
  intro ι U ho hc
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hc self_mem_Ici)
  exact ⟨{i}, fun y hy ↦ mem_iUnion₂.mpr
    ⟨i, Finset.mem_singleton_self _, (specializes_iff.mpr hy).mem_open (ho i) hi⟩⟩

instance : LocallyCompactSpace Space where
  local_compact_nhds x U hu := by
    obtain ⟨A, -, hs⟩ := (nhds_basis x).mem_iff.mp hu
    obtain ⟨B, hb⟩ := exists_child_above (child_lt x A)
    exact ⟨Ici (child x B), mem_of_superset ((isOpen_ray _).mem_nhds (child_lt x B))
      Ioi_subset_Ici_self, fun _ h ↦ hs (hb.trans_le h), isCompact_upper _⟩

private theorem eq_of_sizes (v w : List (Finset ℝ))
    (he : w.map Finset.card = v.map Finset.card)
    (h : List.Lex (· > ·) w (v ++ [∅])) : v = w := by
  induction v generalizing w with
  | nil => simpa using he.symm
  | cons a v ih =>
    cases w with
    | nil => simp at he
    | cons b w =>
      obtain ⟨he, hw⟩ := List.cons.inj he
      rw [List.cons_append] at h
      cases h with
      | rel hlt => exact ((Finset.card_lt_card hlt).ne he.symm).elim
      | cons ht => exact congrArg (_ :: ·) (ih _ hw ht)

instance : SigmaDiscreteSpace Space where
  out := by
    obtain ⟨f, hf⟩ := Countable.exists_injective_nat (List ℕ)
    let g (x : Space) := f (x.letters.map Finset.card)
    refine ⟨fun n ↦ g ⁻¹' {n}, eq_univ_of_forall fun x ↦ mem_iUnion.mpr ⟨g x, rfl⟩, ?_⟩
    intro n
    apply isDiscrete_iff_forall_mem_exists_isOpen.mpr
    rintro ⟨v⟩ (hx : g ⟨v⟩ = n)
    refine ⟨_, isOpen_ray (child ⟨v⟩ ∅), Subset.antisymm ?_
      (singleton_subset_iff.mpr ⟨child_lt _ _, hx⟩)⟩
    rintro ⟨w⟩ ⟨hw, hy : g ⟨w⟩ = n⟩
    exact congrArg Space.mk (eq_of_sizes v w (hf (hy.trans hx.symm)) hw).symm

private theorem empty_letters_below (w : List (Finset ℝ)) (n : ℕ) (h : w.length < n) :
    List.Lex (· > ·) w (List.replicate n ∅) := by
  induction w generalizing n with
  | nil =>
    cases n with
    | zero => simp at h
    | succ n => rw [List.replicate_succ]; exact .nil
  | cons a w ih =>
    cases n with
    | zero => simp at h
    | succ n =>
      rw [List.replicate_succ]
      rcases eq_or_ne a ∅ with rfl | ha
      · exact .cons (ih n (Nat.lt_of_succ_lt_succ h))
      exact .rel (lt_of_le_of_ne (Finset.empty_subset a) ha.symm)

instance : UltraconnectedSpace Space := by
  apply ultraconnectedSpace_iff_exists_specializes.mpr
  intro x y
  let n := max x.letters.length y.letters.length
  refine ⟨⟨List.replicate (n + 1) ∅⟩, specializes_iff.mpr (le_of_lt ?_),
    specializes_iff.mpr (le_of_lt ?_)⟩
  · exact empty_letters_below x.letters _ (Nat.lt_succ_of_le (le_max_left _ _))
  exact empty_letters_below y.letters _ (Nat.lt_succ_of_le (le_max_right _ _))

end TopologyByExample.FiniteSetWords
