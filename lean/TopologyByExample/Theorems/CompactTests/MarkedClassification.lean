/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.MarkedCoarseningDimension
public import TopologyByExample.Theorems.MarkedCoarseningFiniteCircles
import TopologyByExample.Spaces.PrefixTree
import TopologyByExample.Theorems.MarkedSheetsTransfer
import TopologyByExample.Theorems.PolishSpacesBrouwerDim
import TopologyByExample.Theorems.PolishSpacesClassic1
import TopologyByExample.Theorems.PolishSpacesOperators

/-!
# Dimensions and fixed points of marked spaces

Classify all triples of covering dimension and the two fixed point properties obtained
by marking finitely many points on two disjoint circles. On Cantor space a finite
marking gives dimension equal to the number of marks, including zero. An infinite
marking violates every finite dimension bound.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Function Topology

namespace TopologyByExample.CondensedTopology.Marks

open MarkedCoarsening

/-- With no marked points the coarsening preserves every covering dimension bound. -/
theorem unmarked_iff {X : Type*} [TopologicalSpace X] (n : ℕ) :
    CoveringDimLe (MarkedCoarsening (∅ : Set X)) n ↔ CoveringDimLe X n := by
  let e : X ≃ₜ MarkedCoarsening (∅ : Set X) :=
    { toEquiv := of ∅
      continuous_toFun := continuous_of
      continuous_invFun := continuous_def.mpr fun _ ho ↦ ⟨ho, fun _ ha ↦ ha.elim⟩ }
  exact ⟨Homeomorph.coveringDimLe_of_homeomorph e.symm,
    Homeomorph.coveringDimLe_of_homeomorph e⟩

/-- The two components contribute disjointly to the set of marks. -/
theorem encard_marks (A : Bool → Set Circle) :
    (marks A).encard = (A false).encard + (A true).encard := by
  have h : marks A = Prod.mk false '' A false ∪ Prod.mk true '' A true := by
    apply Subset.antisymm
    · rintro ⟨(_ | _), z⟩ hz
      · exact Or.inl ⟨z, hz, rfl⟩
      · exact Or.inr ⟨z, hz, rfl⟩
    · rintro _ (⟨_, hz, rfl⟩ | ⟨_, hz, rfl⟩) <;> exact hz
  have hdis : Disjoint (Prod.mk false '' A false) (Prod.mk true '' A true) := by
    rw [Set.disjoint_left]
    rintro _ ⟨_, _, rfl⟩ ⟨_, _, h⟩
    cases h
  have hi (i : Bool) : Injective (Prod.mk i : Circle → Bool × Circle) :=
    fun _ _ h ↦ congrArg Prod.snd h
  rw [h, encard_union_eq hdis, (hi false).encard_image, (hi true).encard_image]

private theorem two_circles_dim (n : ℕ) : CoveringDimLe (Bool × Circle) n ↔ 1 ≤ n := by
  refine ⟨fun h ↦ ?_, fun hn ↦
    (PolishSpaces.prod_coveringDimLe_of_discrete PolishSpaces.circle_dimAtMostOne.out).mono hn⟩
  by_contra! hn
  have h0 : n = 0 := by omega
  subst n
  have he : IsClosedEmbedding (Prod.mk false : Circle → Bool × Circle) :=
    (continuous_const.prodMk continuous_id).isClosedEmbedding (fun _ _ he ↦ congrArg Prod.snd he)
  have : Nontrivial Circle := ⟨1, -1, Circle.one_ne_neg_one⟩
  exact MarkedSheets.not_coveringDimLe_zero
    (PolishSpaces.coveringDimLe_of_isClosedEmbedding he h)

/-- Nonempty markings have dimension equal to the total mark count.
The unmarked disjoint union has dimension one. -/
theorem dimension {A : Bool → Set Circle} (ha : ∀ i, (A i).Finite) (n : ℕ) :
    CoveringDimLe (MarkedCoarsening (marks A)) n ↔
      max 1 ((A false).ncard + (A true).ncard) ≤ n := by
  have he : (marks A).encard = ↑((A false).ncard + (A true).ncard) := by
    rw [encard_marks, Nat.cast_add, (ha false).cast_ncard_eq, (ha true).cast_ncard_eq]
  rcases (marks A).eq_empty_or_nonempty with h | h
  · have hz : (A false).ncard + (A true).ncard = 0 := by
      rw [h, encard_empty] at he
      exact_mod_cast he.symm
    rw [h, unmarked_iff, two_circles_dim, hz, max_eq_left (Nat.zero_le _)]
  have hp := one_le_encard_iff_nonempty.mpr h
  rw [he] at hp
  have hp' : 1 ≤ (A false).ncard + (A true).ncard := by exact_mod_cast hp
  rw [coveringDimLe_iff h large_circles, he, max_eq_right hp', Nat.cast_le]

/-- The two fixed point properties, in terms of mark counts. -/
theorem fixed_iff {A : Bool → Set Circle} (ha : ∀ i, (A i).Finite) :
    (FixedPointProperty (MarkedCoarsening (marks A)) ↔ (A false).ncard + (A true).ncard = 1) ∧
    (HomeomorphismFixedPointProperty (MarkedCoarsening (marks A)) ↔
      ((A false).ncard = 1 ∧ (A true).ncard ≠ 1) ∨
      ((A true).ncard = 1 ∧ (A false).ncard ≠ 1)) := by
  rw [(circles_fixed_iff ha).1, (circles_fixed_iff ha).2]
  constructor
  · simp only [Bool.exists_bool, Bool.forall_bool, ← ncard_eq_zero (ha false),
      ← ncard_eq_zero (ha true)]
    grind only
  · simp only [ExistsUnique, Bool.exists_bool, Bool.forall_bool]
    grind only

private theorem exists_marks (n : ℕ) : ∃ S : Set Circle, S.Finite ∧ S.ncard = n := by
  rcases Nat.eq_zero_or_pos n with rfl | hn
  · exact ⟨∅, finite_empty, ncard_empty _⟩
  obtain ⟨S, hS, he⟩ := polygon_of_card n hn
  exact ⟨S, hS.finite, he⟩

/-- Markings with arbitrary prescribed counts on the two circles. -/
theorem exists_counts (a b : ℕ) : ∃ A : Bool → Set Circle, (∀ i, (A i).Finite) ∧
    (A false).ncard = a ∧ (A true).ncard = b := by
  obtain ⟨S, hs, ha⟩ := exists_marks a
  obtain ⟨T, ht, hb⟩ := exists_marks b
  refine ⟨fun i ↦ cond i T S, ?_, ha, hb⟩
  rintro (_ | _)
  · exact hs
  · exact ht

/-- A finite marking realises dimension `d` and truth values `P` and `H` of the fixed
point properties for all continuous self-maps and for homeomorphisms respectively. -/
@[expose] def Realizes (A : Bool → Set Circle) (d : ℕ) (P H : Prop) : Prop :=
  (∀ i, (A i).Finite) ∧
    (∀ n : ℕ, CoveringDimLe (MarkedCoarsening (marks A)) n ↔ d ≤ n) ∧
    (FixedPointProperty (MarkedCoarsening (marks A)) ↔ P) ∧
    (HomeomorphismFixedPointProperty (MarkedCoarsening (marks A)) ↔ H)

private theorem realizes_iff (d : ℕ) (P H : Prop) :
    (∃ A, Realizes A d P H) ↔
      ∃ a b : ℕ, d = max 1 (a + b) ∧ (P ↔ a + b = 1) ∧
        (H ↔ (a = 1 ∧ b ≠ 1) ∨ (b = 1 ∧ a ≠ 1)) := by
  constructor
  · rintro ⟨A, ha, hd, hp, hh⟩
    have h (n) := (hd n).symm.trans (dimension ha n)
    exact ⟨_, _, le_antisymm ((h _).mpr le_rfl) ((h _).mp le_rfl),
      hp.symm.trans (fixed_iff ha).1, hh.symm.trans (fixed_iff ha).2⟩
  · rintro ⟨a, b, rfl, hp, hh⟩
    obtain ⟨A, ha, rfl, rfl⟩ := exists_counts a b
    exact ⟨A, ha, dimension ha, (fixed_iff ha).1.trans hp.symm,
      (fixed_iff ha).2.trans hh.symm⟩

/-- Classification of finite markings of two circles. Both fixed point properties agree
in dimension one and fail in dimension two. From dimension three onwards, only the
homeomorphism fixed point property can hold, and both its truth values occur. -/
theorem classification (d : ℕ) (P H : Prop) :
    (∃ A, Realizes A d P H) ↔
      (d = 1 ∧ (P ↔ H)) ∨ (d = 2 ∧ ¬P ∧ ¬H) ∨ (3 ≤ d ∧ ¬P) := by
  rw [realizes_iff]
  constructor
  · rintro ⟨a, b, rfl, hp, hh⟩
    rw [hp, hh]
    omega
  · rintro (⟨rfl, he⟩ | ⟨rfl, hp, hh⟩ | ⟨hd, hp⟩)
    · by_cases hp : P
      · exact ⟨1, 0, by simp only [hp, he.mp hp]; decide⟩
      · exact ⟨0, 0, by simp only [hp, mt he.mpr hp]; decide⟩
    · exact ⟨2, 0, by simp only [hp, hh]; decide⟩
    · by_cases hh : H
      · exact ⟨d - 1, 1, by omega, iff_of_false hp (by omega),
          iff_of_true hh (Or.inr ⟨rfl, by omega⟩)⟩
      · exact ⟨d, 0, by omega, iff_of_false hp (by omega), iff_of_false hh (by omega)⟩

/-- The finite covering dimension bounds on marked Cantor space hold precisely
when the number of marks does not exceed the bound. -/
theorem cantor_dimension (S : Set (ℕ → Bool)) (n : ℕ) :
    CoveringDimLe (MarkedCoarsening S) n ↔ S.encard ≤ n := by
  rcases S.eq_empty_or_nonempty with rfl | hs
  · rw [unmarked_iff, encard_empty]
    exact iff_of_true (PolishSpaces.zeroDimensional_lindelof_coveringDimLe_zero.mono
      (Nat.zero_le _)) bot_le
  exact coveringDimLe_iff hs fun _ ↦ PrefixTree.not_countable_of_isOpen

/-- All finite dimensions occur on marked Cantor space, and there is a marking
for which every finite bound fails (the value `⊤`). -/
theorem cantor_range (d : ℕ∞) : ∃ S : Set (ℕ → Bool), S.encard = d ∧
    ∀ n : ℕ, CoveringDimLe (MarkedCoarsening S) n ↔ d ≤ n := by
  have hu : (univ : Set (ℕ → Bool)).Infinite :=
    fun hf ↦ PrefixTree.not_countable_of_isOpen isOpen_univ univ_nonempty hf.countable
  obtain ⟨S, -, hs⟩ := exists_subset_encard_eq (le_top.trans_eq hu.encard_eq.symm : d ≤ _)
  exact ⟨S, hs, fun n ↦ by rw [cantor_dimension, hs]⟩

end TopologyByExample.CondensedTopology.Marks
