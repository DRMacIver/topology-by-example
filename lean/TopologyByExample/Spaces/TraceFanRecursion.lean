/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TraceFanBasic
import TopologyByExample.Spaces.TraceFanReservoir
import TopologyByExample.Spaces.TraceFanStep
import Mathlib.Logic.Equiv.List

/-!
# The countable fan under the continuum hypothesis

List height functions and sequences of omitted sets in length ω₁.
The first term of each sequence doubles as a test set. When an omitted
set is orthogonal to all generators, it occupies only finitely many
of the rows in the reservoir chosen at its test stage. The same holds
at all later stages. Consequently every countable sequence of orthogonal
sets eventually takes part in the avoidance requirements.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

open Set Cardinal

namespace TopologyByExample.TraceFan

private abbrev Challenge := (ℕ → ℕ) × (ℕ → Set Y)

private theorem schedule (hCH : continuum.{0} = aleph 1) :
    ∃ C : I → Challenge, Function.Surjective C := by
  have hY : #(Set Y) ≤ 𝔠 := by
    rw [mk_set, ← two_power_aleph0]
    exact power_le_power_left two_ne_zero mk_le_aleph0
  have hsize : #Challenge ≤ #I := by
    change #((ℕ → ℕ) × (ℕ → Set Y)) ≤ #(RudinDowker.Index 0)
    simp only [mk_prod, mk_arrow, lift_id, mk_nat, aleph0_power_aleph0,
      RudinDowker.cardinal_index, Nat.cast_zero, zero_add]
    rw [← hCH]
    exact (mul_le_mul' le_rfl (power_le_power_right hY)).trans_eq
      (by rw [continuum_power_aleph0, continuum_mul_self])
  obtain ⟨e⟩ := hsize
  exact ⟨Function.invFun e, (Function.leftInverse_invFun e.injective).surjective⟩

private structure Stage where
  H : Set ℕ
  A : Set Y

private def Chain (a : I) (p : I → Stage) : Prop :=
  ∀ i < a, (p i).H.Infinite ∧ ∀ j < i, ((p i).H \ (p j).H).Finite

private structure Step (C : I → Challenge) (a : I) (p : I → Stage) (r : Stage) : Prop where
  inf : r.H.Infinite
  dec : ∀ i < a, (r.H \ (p i).H).Finite
  sub : supp r.A ⊆ r.H
  rows : ∀ n : ℕ, {x ∈ r.A | x.1 = n}.Finite
  high : {x ∈ r.A | (C a).1 x.1 ≤ x.2}.Infinite
  hit : (r.H ∩ supp ((C a).2 0)).Infinite → ((C a).2 0 ∩ r.A).Infinite
  witness : (∀ s : Finset I, (∀ j ∈ s, j < a) →
    ((C a).2 0 \ pieces (fun i ↦ (p i).A) s).Infinite) →
    ∃ D ⊆ (C a).2 0, D.Infinite ∧ Disjoint r.H (supp D) ∧ ∀ i < a, (D ∩ (p i).A).Finite
  preserve : ∀ j < a, (∀ n, (r.H ∩ supp ((C j).2 n)).Finite) →
    ∀ s : Finset I, (∀ i ∈ s, i < a) →
    Avoids (C j).2 (pieces (fun i ↦ (p i).A) s) →
    Avoids (C j).2 (pieces (fun i ↦ (p i).A) s ∪ r.A)

private theorem countable_past (a : I) : {s : Finset I | ∀ i ∈ s, i < a}.Countable := by
  classical
  refine (countable_range (fun t : Finset (Iio a) ↦ t.image Subtype.val)).mono ?_
  intro s hs
  refine ⟨s.attach.image (fun i ↦ ⟨i.val, hs i.val i.property⟩), ?_⟩
  dsimp only
  rw [Finset.image_image]
  exact Finset.attach_image_val

private theorem choose_stage (C : I → Challenge) (a : I) (p : I → Stage) :
    ∃ r, Chain a p → Step C a p r := by
  classical
  by_cases hc : Chain a p
  · let A (i : I) := (p i).A
    obtain ⟨H, hh, hd, hw⟩ := reservoir a (fun i ↦ (p i).H) A ((C a).2 0)
      (fun i hi ↦ (hc i hi).1) (fun i hi ↦ (hc i hi).2)
    let U := (fun i ↦ (C i).2) '' Iio a
    let V := pieces A '' {s : Finset I | ∀ i ∈ s, i < a}
    let R := {t ∈ U ×ˢ V | Avoids t.1 t.2 ∧ ∀ n, (H ∩ supp (t.1 n)).Finite}
    have hu : U.Countable := (show (Iio a).Countable from to_countable _).image _
    have hv : V.Countable := (countable_past a).image _
    have hr : R.Countable := (hu.prod hv).mono fun _ h ↦ h.1
    obtain ⟨B, hsub, hf, hhi, hhit, hkeep⟩ :=
      extend H hh ((C a).2 0) (C a).1 R hr fun _ h ↦ h.2
    refine ⟨⟨H, B⟩, fun _ ↦ ⟨hh, hd, hsub, hf, hhi, hhit, hw, ?_⟩⟩
    intro j hj hj' s hs ha
    exact hkeep ((C j).2, pieces A s) ⟨⟨⟨j, hj, rfl⟩, ⟨s, hs, rfl⟩⟩, ha, hj'⟩
  exact ⟨⟨∅, ∅⟩, fun h ↦ (hc h).elim⟩

private def prior (a : I) (p : ∀ i : I, i < a → Stage) (i : I) : Stage :=
  if h : i < a then p i h else ⟨∅, ∅⟩

private def stages (C : I → Challenge) : I → Stage :=
  wellFounded_lt.fix fun a p ↦ (choose_stage C a (prior a p)).choose

private theorem valid (C : I → Challenge) (a : I) : Step C a (stages C) (stages C a) := by
  induction a using (wellFounded_lt (α := I)).induction with
  | h a ih =>
    let p := prior a (fun i _ ↦ stages C i)
    have hp (i : I) (hi : i < a) : p i = stages C i := dite_eq_left hi
    have hc : Chain a p := by
      intro i hi
      rw [hp i hi]
      refine ⟨(ih i hi).inf, ?_⟩
      intro j hj
      rw [hp j (hj.trans hi)]
      exact (ih i hi).dec j hj
    have e : stages C a = (choose_stage C a p).choose := by
      rw [stages, WellFounded.fix_eq]
      rfl
    have hs : Step C a p (stages C a) := e.symm ▸ (choose_stage C a p).choose_spec hc
    have hpieces (s : Finset I) (ht : ∀ i ∈ s, i < a) :
        pieces (fun i ↦ (p i).A) s = pieces (fun i ↦ (stages C i).A) s := by
      exact iUnion₂_congr fun i hi ↦ congrArg Stage.A (hp i (ht i hi))
    refine ⟨hs.inf, ?_, hs.sub, hs.rows, hs.high, hs.hit, ?_, ?_⟩
    · intro i hi
      rw [← hp i hi]
      exact hs.dec i hi
    · intro hb
      obtain ⟨D, hD, hi, hd, hf⟩ := hs.witness fun s ht ↦ by
        rw [hpieces s ht]
        exact hb s ht
      refine ⟨D, hD, hi, hd, fun i hi ↦ ?_⟩
      rw [← hp i hi]
      exact hf i hi
    intro j hj hj' s ht
    rw [← hpieces s ht]
    exact hs.preserve j hj hj' s ht

private theorem make_witness (C : I → Challenge) (a : I)
    (h : ¬ Small (fun i ↦ (stages C i).A) ((C a).2 0)) :
    ∃ D ⊆ (C a).2 0, D.Infinite ∧ Orth (fun i ↦ (stages C i).A) D := by
  obtain ⟨D, hD, hi, hd, hf⟩ := (valid C a).witness fun s _ hs ↦ h ⟨s, hs⟩
  refine ⟨D, hD, hi, fun i ↦ ?_⟩
  rcases lt_or_ge i a with hia | hai
  · exact hf i hia
  have hs : ((stages C i).H \ (stages C a).H).Finite := by
    rcases hai.eq_or_lt with rfl | hlt
    · rw [sdiff_self]
      exact finite_empty
    exact (valid C i).dec a hlt
  refine (hs.biUnion fun n _ ↦ (valid C i).rows n).subset ?_
  rintro x ⟨hx, hx'⟩
  exact mem_iUnion₂.mpr ⟨x.1, ⟨(valid C i).sub (mem_image_of_mem _ hx'),
    fun hmem ↦ disjoint_left.mp hd hmem (mem_image_of_mem _ hx)⟩, hx', rfl⟩

/-- Under CH one can construct a family of row-finite generators with
unbounded heights, orthogonal witnesses and eventual preservation of
countable avoidance requirements. -/
theorem exists_good (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    ∃ A : I → Set Y, Good A := by
  obtain ⟨C, hC⟩ := schedule hCH
  let A (i : I) := (stages C i).A
  have list (B : Set Y) : ∃ a, (C a).2 0 = B := by
    obtain ⟨i, hi⟩ := hC (id, fun _ ↦ B)
    exact ⟨i, by rw [hi]⟩
  refine ⟨A, fun i ↦ (valid C i).rows, ?_, ?_, ?_⟩
  · intro g
    obtain ⟨i, hi⟩ := hC (g, fun _ ↦ ∅)
    have hg := (valid C i).high
    rw [hi] at hg
    exact ⟨i, hg⟩
  · intro B hb
    obtain ⟨a, rfl⟩ := list B
    exact make_witness C a hb
  intro E he
  obtain ⟨j, hj⟩ := hC (id, E)
  have hj' : (C j).2 = E := congrArg Prod.snd hj
  choose a ha using fun n ↦ list (E n)
  obtain ⟨b, hb⟩ := OrdinalCombinatorics.exists_bound_of_countable
    ((countable_range a).insert j)
  refine ⟨b, fun i hi s hs ↦ ?_⟩
  have hji : j < i := (show j < b from hb (mem_insert _ _)).trans_le hi
  have ht (n : ℕ) : ((stages C i).H ∩ supp (E n)).Finite := by
    have hni : a n < i :=
      (show a n < b from hb (mem_insert_of_mem _ (mem_range_self n))).trans_le hi
    have hf : ((stages C (a n)).H ∩ supp (E n)).Finite := by
      by_contra inf
      have hh := (valid C (a n)).hit
      rw [ha n] at hh
      exact hh inf (he n (a n))
    refine (((valid C i).dec _ hni).union hf).subset ?_
    rintro x ⟨hx, hx'⟩
    by_cases h : x ∈ (stages C (a n)).H
    · exact Or.inr ⟨h, hx'⟩
    exact Or.inl ⟨hx, h⟩
  have hp := (valid C i).preserve j hji
  rw [hj'] at hp
  exact hp ht s hs

end TopologyByExample.TraceFan
