/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.Stationary
public import TopologyByExample.Axioms.Diamond
import TopologyByExample.Operators.PairSelection
import Mathlib.Data.Set.FiniteExhaustion
import Mathlib.Tactic

/-!
# Guessing an infinite family with coordinatewise finite ranges

At a correct diamond guess closed under witnesses for finite patterns,
every finite pattern occurring infinitely often already occurs infinitely
often in the guess. There are countably many coordinates by that stage.
A diagonal choice gives infinitely many distinct members of the guessed
collection with only finitely many values in each coordinate.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Order

namespace TopologyByExample.OpenProblems.Resolved.ProfilePatterns

/-- A coordinate on the naturals. -/
abbrev Coordinate := ℕ → ℕ
private abbrev Pattern := Set (Coordinate × Option ℕ)

variable {C : Set (Set ℕ)} {e : Set ℕ → OmegaOne}

private def patterns (F : Set Coordinate) : Set Pattern :=
  {P | P.Finite ∧ P ⊆ F ×ˢ univ}

private theorem countable_patterns {F : Set Coordinate} (h : F.Countable) :
    (patterns F).Countable :=
  countable_ofPred_finite_subset (h.prod countable_univ)

private def realize (C : Set (Set ℕ)) (p : Set ℕ → Coordinate → Option ℕ) (P : Pattern) :=
  {x ∈ C | ∀ t ∈ P, p x t.1 = t.2}

private theorem bound (C : Set (Set ℕ)) (p : Set ℕ → Coordinate → Option ℕ)
    (e : Set ℕ → OmegaOne) {F : Set Coordinate} (h : F.Countable) :
    ∃ b : OmegaOne, ∀ P ∈ patterns F, (realize C p P).Infinite →
      {x ∈ realize C p P | e x < b}.Infinite := by
  classical
  let S := {P ∈ patterns F | (realize C p P).Infinite}
  have hs : S.Countable := (countable_patterns h).mono fun _ h ↦ h.1
  let T (P : S) := P.property.2.natEmbedding (realize C p P.val)
  have : Countable S := hs
  let f (w : S × ℕ) := e (T w.1 w.2).val
  obtain ⟨b, hb⟩ := OmegaOne.bddAbove_of_countable (countable_range f)
  obtain ⟨a, ha⟩ := exists_gt b
  refine ⟨a, fun P hp hi ↦ ?_⟩
  let q : S := ⟨P, hp, hi⟩
  exact infinite_of_injective_forall_mem (Subtype.val_injective.comp (T q).injective)
    fun n ↦ ⟨(T q n).property, (hb (mem_range_self (f := f) (q, n))).trans_lt ha⟩

private theorem finite_stage {F : OmegaOne → Set Coordinate} (hm : Monotone F)
    {δ : OmegaOne} (hd : ⊥ < δ) {P : Pattern} (hp : P ∈ patterns (⋃ β < δ, F β)) :
    ∃ β < δ, P ∈ patterns (F β) := by
  obtain ⟨hf, hp⟩ := hp
  induction P, hf using Set.Finite.induction_on with
  | empty => exact ⟨⊥, hd, finite_empty, empty_subset _⟩
  | @insert t s _ hs ih =>
    obtain ⟨β, hb, _, hsub⟩ := ih ((subset_insert _ _).trans hp)
    obtain ⟨γ, hg, ht⟩ := mem_iUnion₂.mp (hp (mem_insert t s)).1
    refine ⟨max β γ, max_lt hb hg, hs.insert t, ?_⟩
    rintro p (rfl | h)
    · exact ⟨hm (le_max_right β γ) ht, mem_univ _⟩
    exact ⟨hm (le_max_left β γ) (hsub h).1, mem_univ _⟩

private theorem frequent (p : Set ℕ → Coordinate → Option ℕ) (hc : ¬ C.Countable)
    {F : Set Coordinate} (h : F.Countable) :
    ∃ x ∈ C, ∀ P ∈ patterns F, x ∈ realize C p P → (realize C p P).Infinite := by
  let S := {P ∈ patterns F | (realize C p P).Finite}
  have hs : S.Countable := (countable_patterns h).mono fun _ h ↦ h.1
  have hu := hs.biUnion (t := fun P _ ↦ realize C p P) (fun _ h ↦ h.2.countable)
  obtain ⟨x, hx, hn⟩ := not_subset.mp (show ¬ C ⊆ ⋃ P ∈ S, realize C p P from
    fun h ↦ hc (hu.mono h))
  exact ⟨x, hx, fun P hp he hf ↦ hn (mem_iUnion₂.mpr ⟨P, ⟨hp, hf⟩, he⟩)⟩

/-- Diamond on the copy of the countable ordinals used by the recursion. -/
structure Predictor where
  /-- Initial segment guesses. -/
  guess : OmegaOne → Set OmegaOne
  /-- Every set is guessed stationarily often. -/
  stationary : ∀ B, IsStationary {i | guess i = B ∩ Iio i}

/-- Transfer the guesses along equality of the indexing ordinals. -/
theorem exists_predictor (h : OrdinalCombinatorics.Diamond) : Nonempty Predictor := by
  let P (a : Ordinal.{0}) := ∃ g : a.ToType → Set a.ToType,
    ∀ B, IsStationary {i | g i = B ∩ Iio i}
  obtain ⟨d⟩ := h
  have he : P (Ordinal.omega ((0 : ℕ) + 1)) := ⟨d.guess, d.stationary⟩
  have hp : P (Ordinal.omega 1) := by simpa only [Nat.cast_zero, zero_add, Nat.cast_one] using he
  obtain ⟨g, hg⟩ := hp
  exact ⟨⟨g, hg⟩⟩

/-- Decode the diamond prediction at a countable ordinal. -/
def prediction (d : Predictor) (e : Set ℕ → OmegaOne)
    (δ : OmegaOne) : Set (Set ℕ) := {x | e x ∈ d.guess δ}

/-- Any one set occurs by itself arbitrarily late. -/
theorem individual (d : Predictor) (he : Function.Injective e)
    (x : Set ℕ) (β : OmegaOne) : ∃ δ > β, prediction d e δ = {x} := by
  obtain ⟨δ, hg, hd⟩ := d.stationary {e x} (isClub_Ioi (max β (e x)))
  change max β (e x) < δ at hd
  have hx : ({e x} : Set OmegaOne) ⊆ Iio δ :=
    singleton_subset_iff.mpr ((le_max_right _ _).trans_lt hd)
  refine ⟨δ, (le_max_left _ _).trans_lt hd, ?_⟩
  ext t
  change e t ∈ d.guess δ ↔ t = x
  rw [show d.guess δ = {e x} ∩ Iio δ from hg, inter_eq_left.mpr hx]
  exact he.eq_iff

/-- An uncountable collection is guessed with infinitely many distinct members
whose patterns have finite range at each earlier coordinate. -/
theorem reflect (d : Predictor) (he : Function.Injective e)
    (hc : ¬C.Countable) (p : Set ℕ → Coordinate → Option ℕ)
    {F : OmegaOne → Set Coordinate} (hm : Monotone F) (hf : ∀ i, (F i).Countable) :
    ∃ δ : OmegaOne, ⊥ < δ ∧ prediction d e δ ⊆ C ∧
      ∃ u : ℕ → Set ℕ, Function.Injective u ∧ (∀ n, u n ∈ prediction d e δ) ∧
        ∀ h ∈ ⋃ β < δ, F β, (range fun n ↦ p (u n) h).Finite := by
  choose b hb using fun i ↦ bound C p e (hf i)
  have hs : IsStationary {δ : OmegaOne | d.guess δ = e '' C ∩ Iio δ} :=
    d.stationary (e '' C)
  obtain ⟨δ, hd, hδ, hcl⟩ := hs (CountableStationary.isClub_closed b)
  have hd' : prediction d e δ = {x ∈ C | e x < δ} := by
    ext x
    change e x ∈ d.guess δ ↔ _
    rw [show d.guess δ = e '' C ∩ Iio δ from hd]
    exact and_congr (he.mem_set_image) Iff.rfl
  let H := ⋃ β < δ, F β
  have hh : H.Countable := (OmegaOne.countable_Iio δ).biUnion (fun i _ ↦ hf i)
  obtain ⟨x, hx, hp⟩ := frequent p hc hh
  let E := hh.finiteExhaustion
  let P (n) : Pattern := (fun k ↦ (k, p x k)) '' E n
  have hit (n) : {t ∈ realize C p (P n) | e t < δ}.Infinite := by
    have hE : E n ⊆ H := (subset_iUnion (fun i ↦ E i) n).trans E.iUnion_eq.subset
    have hi : P n ∈ patterns H :=
      ⟨(E.finite n).image _, by rintro _ ⟨k, hk, rfl⟩; exact ⟨hE hk, mem_univ _⟩⟩
    have hx' : x ∈ realize C p (P n) := ⟨hx, by rintro _ ⟨k, _, rfl⟩; rfl⟩
    obtain ⟨i, hi', hg⟩ := finite_stage hm hδ hi
    have hv := hb i (P n) hg (hp _ hi hx')
    intro hfin
    apply hv
    apply hfin.subset
    rintro x ⟨hr, hx⟩
    exact ⟨hr, hx.trans (hcl i hi').2⟩
  obtain ⟨u, hu, h⟩ := exists_injective_mem_of_infinite hit
  refine ⟨δ, hδ, ?_, u, hu, ?_, ?_⟩
  · rw [hd']; exact fun _ hx ↦ hx.1
  · rw [hd']; exact fun n ↦ ⟨(h n).1.1, (h n).2⟩
  intro k hk
  have hv : k ∈ ⋃ n, E n := by rwa [E.iUnion_eq]
  obtain ⟨n, hn⟩ := mem_iUnion.mp hv
  apply (((finite_Iio n).image (fun i ↦ p (u i) k)).insert (p x k)).subset
  rintro _ ⟨i, rfl⟩
  rcases lt_or_ge i n with hi | hi
  · exact Or.inr ⟨i, hi, rfl⟩
  exact Or.inl ((h i).1.2 (k, p x k) ⟨k, E.mono hi hn, rfl⟩)

end TopologyByExample.OpenProblems.Resolved.ProfilePatterns
