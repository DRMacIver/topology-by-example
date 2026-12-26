/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CoverGames
import all TopologyByExample.Theorems.CoverGames
import Mathlib.Tactic.TypeStar

/-!
# Single selections with two stages of countable remainders

Suppose a neighbourhood of a designated point leaves countably many pieces,
each of which has a designated point whose neighbourhoods leave only countably
many points of that piece. Countably many sets of this kind can be treated at
once by scheduling countable lists indexed by pairs of earlier choices.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.CoverGames

variable {X : Type*} [TopologicalSpace X]

/-- The remainder outside each neighbourhood of a fixed point can be covered
by countably many sets, each concentrated up to countable sets at a point. -/
def TwoRemainders (A : Set X) : Prop :=
  ∃ t : X, ∀ U, IsOpen U → t ∈ U →
    ∃ 𝒱 : Set (Set X), 𝒱.Countable ∧ A \ U ⊆ ⋃₀ 𝒱 ∧
      ∀ V ∈ 𝒱, ∃ x : X, ∀ W, IsOpen W → x ∈ W → (V \ W).Countable

/-- The condition passes to continuous images. -/
theorem TwoRemainders.image {Y : Type*} [TopologicalSpace Y] {A : Set X}
    (h : TwoRemainders A) {f : X → Y} (hf : Continuous f) : TwoRemainders (f '' A) := by
  obtain ⟨t, ht⟩ := h
  refine ⟨f t, fun U hu htu ↦ ?_⟩
  obtain ⟨𝒱, hc, hs, hv⟩ := ht _ (hu.preimage hf) htu
  refine ⟨(fun V ↦ f '' V) '' 𝒱, hc.image _, ?_, ?_⟩
  · rintro _ ⟨⟨x, hx, rfl⟩, hxu⟩
    obtain ⟨V, hm, hxv⟩ := hs ⟨hx, hxu⟩
    exact ⟨_, mem_image_of_mem _ hm, mem_image_of_mem f hxv⟩
  · rintro _ ⟨V, hm, rfl⟩
    obtain ⟨x, hx⟩ := hv V hm
    refine ⟨f x, fun W hw hxw ↦ ((hx _ (hw.preimage hf) hxw).image f).mono ?_⟩
    rintro _ ⟨⟨y, hy, rfl⟩, hyw⟩
    exact ⟨_, ⟨hy, hyw⟩, rfl⟩

theorem twoRemainders_singleton (x : X) : TwoRemainders {x} := by
  refine ⟨x, fun U _ hx ↦ ⟨∅, countable_empty, ?_, by simp⟩⟩
  rintro _ ⟨rfl, hn⟩
  exact (hn hx).elim

/-- Eventually cover every entry on the countable list for every pair of chosen opens. -/
private theorem schedule [Nonempty X] (B : Set X → Set X → Set X)
    (hb : ∀ U W, IsOpen U → IsOpen W → (B U W).Countable)
    (𝒰 : ℕ → Set (Set X)) (hu : ∀ n, Legal .omega (𝒰 n)) :
    ∃ f : ℕ → Set X, (∀ n, f n ∈ 𝒰 n) ∧
      ∀ i j, ∀ x ∈ B (f i) (f j), ∀ᶠ n in atTop, x ∈ f n := by
  classical
  choose! d hd using fun U W hU hW ↦ countable_iff_exists_subset_range.mp (hb U W hU hW)
  let p (n : ℕ) (t : Finset (Set X)) := ⋃ U ∈ t, ⋃ W ∈ t, d U W '' Iio n
  have hp (n : ℕ) (t : Finset (Set X)) : (p n t).Finite :=
    t.finite_toSet.biUnion fun _ _ ↦ t.finite_toSet.biUnion fun _ _ ↦
      (finite_Iio n).image _
  choose g hg hs using fun n t ↦ (hu n).2.2.2 _ (hp n t)
  let T : ℕ → Finset (Set X) := Nat.rec ∅ fun n t ↦ insert (g n t) t
  have hm : Monotone T := monotone_nat_of_le_succ fun _ ↦ Finset.subset_insert _ _
  have ho (i : ℕ) := (hu i).2.1 _ (hg i (T i))
  refine ⟨fun n ↦ g n (T n), fun n ↦ hg n _, fun i j x hx ↦ ?_⟩
  obtain ⟨k, rfl⟩ := hd _ _ (ho i) (ho j) hx
  filter_upwards [eventually_gt_atTop i, eventually_gt_atTop j, eventually_gt_atTop k]
    with n hi hj hk
  exact hs n (T n) (mem_iUnion₂.mpr ⟨_, hm (Nat.succ_le_of_lt hi)
    (Finset.mem_insert_self _ _), mem_iUnion₂.mpr ⟨_, hm (Nat.succ_le_of_lt hj)
      (Finset.mem_insert_self _ _), mem_image_of_mem _ hk⟩⟩)

/-- Outside any open neighbourhood `U` of the first point, list the second points.
When `W` contains a second point, also list the points of its piece missed by `W`. -/
private theorem requests [Nonempty X] {A : Set X} (h : TwoRemainders A) :
    ∃ B : Set X → Set X → Set X, (∀ U W, IsOpen U → IsOpen W → (B U W).Countable) ∧
      ∀ f : ℕ → Set X, (∀ n, IsOpen (f n)) →
        (∀ i j, ∀ x ∈ B (f i) (f j), ∀ᶠ n in atTop, x ∈ f n) →
          ∀ x ∈ A, ∀ᶠ n in atTop, x ∈ f n := by
  classical
  obtain ⟨t, ht⟩ := h
  choose! V hc hs hv using ht
  choose! a ha using hv
  let B (U W : Set X) := insert t (if t ∈ U then
    ⋃ v ∈ V U, insert (a U v) (if a U v ∈ W then v \ W else ∅) else ∅)
  refine ⟨B, fun U W hu hw ↦ ?_, fun f hf hB x hx ↦ ?_⟩
  · apply Countable.insert
    split_ifs with htu
    · refine (hc U hu htu).biUnion fun v h ↦ Countable.insert _ ?_
      split_ifs with hx
      · exact ha U hu htu v h W hw hx
      exact countable_empty
    exact countable_empty
  · by_contra hn
    have miss {y : X} (hy : ∀ᶠ n in atTop, y ∈ f n) : ∃ n, y ∈ f n ∧ x ∉ f n := by
      by_contra! h'
      exact hn (hy.mono h')
    obtain ⟨i, ht', hi⟩ := miss (hB 0 0 _ (mem_insert _ _))
    obtain ⟨v, hm, hxv⟩ := hs _ (hf i) ht' ⟨hx, hi⟩
    have hy : a (f i) v ∈ B (f i) (f i) :=
      Or.inr (by rw [ite_eq_left ht']; exact mem_iUnion₂.mpr ⟨v, hm, mem_insert _ _⟩)
    obtain ⟨j, hy', hj⟩ := miss (hB i i _ hy)
    apply hn
    apply hB i j
    refine Or.inr ?_
    rw [ite_eq_left ht']
    refine mem_iUnion₂.mpr ⟨v, hm, Or.inr ?_⟩
    rw [ite_eq_left hy']
    exact ⟨hxv, hj⟩

/-- Two successive countable remainders on each member of a countable cover
give the ω-Rothberger property. -/
theorem omegaRothberger_of_twoRemainders {ι : Type*} [Countable ι] (A : ι → Set X)
    (h : ∀ i, TwoRemainders (A i)) (hc : ∀ x, ∃ i, x ∈ A i) :
    Wins .omega .one .sequence X := by
  classical
  have aux (U : ℕ → Set (Set X)) (hu : ∀ n, Legal .omega (U n)) :
      ∃ f : ℕ → Set X, (∀ n, f n ∈ U n) ∧ ∀ s : Set X, s.Finite → ∃ n, s ⊆ f n := by
    rcases isEmpty_or_nonempty X with he | he
    · choose f hf using fun n ↦ (hu n).1
      exact ⟨f, hf, fun _ _ ↦ ⟨0, fun x ↦ isEmptyElim x⟩⟩
    choose B hb hb' using fun i ↦ requests (h i)
    obtain ⟨f, hf, he⟩ := schedule (fun U W ↦ ⋃ i, B i U W)
      (fun U W ho ho' ↦ countable_iUnion fun i ↦ hb i U W ho ho') U hu
    refine ⟨f, hf, fun s hs ↦ ?_⟩
    suffices h : ∀ᶠ n in atTop, ∀ x ∈ s, x ∈ f n from h.exists
    refine (eventually_all_finite hs).mpr fun x _ ↦ ?_
    obtain ⟨i, hi⟩ := hc x
    exact hb' i f (fun n ↦ (hu n).2.1 _ (hf n))
      (fun a b y hy ↦ he a b y (mem_iUnion.mpr ⟨i, hy⟩)) x hi
  choose! f hf hcov using aux
  refine ⟨fun U n ↦ {f U n}, ?_, ?_⟩
  · intro U V n h'
    rw [show U = V from funext fun i ↦ h' i trivial]
  · intro U hu
    refine ⟨fun n ↦ ⟨singleton_subset_iff.mpr (hf U hu n), _, rfl⟩, fun s hs ↦ ?_⟩
    obtain ⟨n, hn⟩ := hcov U hu s hs
    exact ⟨_, mem_iUnion.mpr ⟨n, rfl⟩, hn⟩

end TopologyByExample.CoverGames
