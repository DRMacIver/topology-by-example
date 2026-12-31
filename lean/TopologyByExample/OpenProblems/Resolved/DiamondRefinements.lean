/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CountableStages

/-!
# Guessing simultaneous refinements on countably many coordinates

Given a countable family of sequences of sets, decreasing modulo finitely many
coordinates, we can choose a common refinement by using one of the given sets
at each coordinate. If a refinement of each earlier sequence is prescribed,
we can take the corresponding refined set instead.

With diamond we can therefore meet every sequence of dense sets in a partial
order, provided the countable power of the order has size at most ℵ₁. The guess
at a stage is a list of refinements of the earlier sequences.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Set Filter Cardinal Order
open TopologyByExample.SpecialAronszajn TopologyByExample.CountableStages
open TopologyByExample.OrdinalCombinatorics

namespace TopologyByExample.OpenProblems.Resolved.DiamondRefinements

variable {B X : Type} (U : B → Set X)

private theorem diagonal {I : Type} [LinearOrder I] [Countable I] [Nonempty I]
    (p : I → ℕ → B)
    (h : ∀ i j, i < j → ∀ᶠ n in atTop, U (p j n) ⊆ U (p i n)) :
    ∃ f : ℕ → I, ∀ i, ∀ᶠ n in atTop, U (p (f n) n) ⊆ U (p i n) := by
  classical
  obtain ⟨e, he⟩ := exists_surjective_nat I
  let s (k : ℕ) := (Finset.range (k + 1)).image e
  have hn (k) : (s k).Nonempty :=
    ⟨e k, Finset.mem_image_of_mem e (Finset.mem_range.mpr k.lt_succ_self)⟩
  let j (k) := (s k).max' (hn k)
  have hgood (k) : ∀ᶠ n in atTop, ∀ i ∈ s k, U (p (j k) n) ⊆ U (p i n) := by
    refine (eventually_all_finset _).mpr fun i hi ↦ ?_
    rcases (Finset.le_max' _ _ hi : i ≤ j k).eq_or_lt with eq | hl
    · exact Eventually.of_forall fun _ ↦ by rw [eq]
    · exact h i _ hl
  choose g hg using fun k ↦ eventually_atTop.mp (hgood k)
  let r (n : ℕ) := Nat.findGreatest (fun k ↦ g k ≤ n) n
  refine ⟨fun n ↦ j (r n), fun i ↦ ?_⟩
  obtain ⟨k, rfl⟩ := he i
  filter_upwards [eventually_ge_atTop k, eventually_ge_atTop (g k)] with n hk hn
  exact hg _ n (Nat.findGreatest_spec (P := fun k ↦ g k ≤ n) hk hn) _
    (Finset.mem_image_of_mem e (Finset.mem_range.mpr
      (Nat.lt_succ_of_le (Nat.le_findGreatest hk hn))))

private def Chain {I : Type} [LinearOrder I] (p : I → ℕ → B) : Prop :=
  ∀ i j, i < j → ∀ᶠ n in atTop, U (p j n) ⊆ U (p i n)

private theorem step (a : Stage) (p q : Iio a → ℕ → B)
    (hne : Nonempty (Iio a)) (hc : Chain U p) :
    ∃ v : ℕ → B, (∀ i, ∀ᶠ n in atTop, U (v n) ⊆ U (p i n)) ∧
      ((∀ i n, U (q i n) ⊆ U (p i n)) → ∀ n, ∃ i, v n = q i n) := by
  have : Countable (Iio a) := (countable_Iio a).to_subtype
  obtain ⟨f, hf⟩ := diagonal U p hc
  by_cases hq : ∀ i n, U (q i n) ⊆ U (p i n)
  · exact ⟨fun n ↦ q (f n) n,
      fun i ↦ (hf i).mono fun n h ↦ (hq _ _).trans h, fun _ n ↦ ⟨f n, rfl⟩⟩
  · exact ⟨fun n ↦ p (f n) n, hf, fun h ↦ (hq h).elim⟩

/-- A chain decreasing modulo finite sets and simultaneously meeting every sequence of
dense sets. The guessing principle is used just at the first uncountable cardinal. -/
public theorem build [Nonempty B] (hd : DiamondForStationarySystems)
    (hb : #(ℕ → B) ≤ ℵ₁) :
    ∃ p : Stage → ℕ → B,
      (∀ i j, i < j → ∀ᶠ n in atTop, U (p j n) ⊆ U (p i n)) ∧
      ∀ D : ℕ → Set B, (∀ n b, ∃ c ∈ D n, U c ⊆ U b) → ∃ a, ∀ n, p a n ∈ D n := by
  classical
  have : Infinite Stage := aleph0_le_mk_iff.mp (stages.symm ▸ aleph0_lt_aleph_one.le)
  have sys : IsStationarySystem (κ := ℵ₁) (fun _ ↦ univ) :=
    ⟨fun _ ↦ IsStationary.univ, fun _ _ _ _ ↦ Iff.rfl⟩
  obtain ⟨g, hg⟩ := hd _ aleph0_lt_aleph_one isRegular_aleph_one _ sys
  obtain ⟨e⟩ : Nonempty ((ℕ → B) ↪ Stage) := hb.trans stages.symm.le
  let q (a : Stage) (i : Iio a) := Function.invFun e (g a i)
  let next (a : Stage) (f : ∀ i, i < a → ℕ → B) : ℕ → B :=
    let p (i : Iio a) := f i.val i.property
    if h : Nonempty (Iio a) ∧ Chain U p then (step U a p (q a) h.1 h.2).choose
    else Classical.arbitrary _
  let p : Stage → ℕ → B := WellFounded.fix wellFounded_lt next
  have hp (a : Stage) (hne : Nonempty (Iio a))
      (hc : Chain U (fun i : Iio a ↦ p i)) :
      (∀ i < a, ∀ᶠ n in atTop, U (p a n) ⊆ U (p i n)) ∧
      ((∀ (i : Iio a) n, U (q a i n) ⊆ U (p i n)) → ∀ n, ∃ i, p a n = q a i n) := by
    have eq : p a = next a (fun i _ ↦ p i) := WellFounded.fix_eq wellFounded_lt next a
    rw [eq]
    dsimp only [next]
    rw [dite_eq_left (And.intro hne hc)]
    have h := (step U a _ (q a) hne hc).choose_spec
    exact ⟨fun i hi ↦ h.1 ⟨i, hi⟩, h.2⟩
  have all (a : Stage) : ∀ i < a, ∀ᶠ n in atTop, U (p a n) ⊆ U (p i n) := by
    induction a using WellFoundedLT.induction with
    | ind a ih =>
      intro i hi
      exact (hp a ⟨⟨i, hi⟩⟩ (fun j k h ↦ ih k k.property j h)).1 i hi
  refine ⟨p, fun i j ↦ all j i, fun D hD ↦ ?_⟩
  choose r hr hs using fun (i : Stage) n ↦ hD n (p i n)
  let z := Classical.arbitrary Stage
  obtain ⟨a, ha, hza⟩ := hg (fun i ↦ e (r i)) (isClub_Ioi z)
  have eq (i : Iio a) : q a i = r i := by
    unfold q
    rw [← ha.2 i, Function.leftInverse_invFun e.injective]
  have ht := (hp a ⟨⟨z, hza⟩⟩ (fun j k h ↦ all k j h)).2
    (by intro i n; rw [eq]; exact hs i n)
  refine ⟨a, fun n ↦ ?_⟩
  obtain ⟨i, hi⟩ := ht n
  rw [hi, eq]
  exact hr _ _

end TopologyByExample.OpenProblems.Resolved.DiamondRefinements
