/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaOverlap.Rank
public import TopologyByExample.Theorems.AlphaInfiniteOverlap
import Mathlib.Order.ConditionallyCompleteLattice.Finset

/-!
# The rank of the unordered nerve

Consider the hereditary family of finite sets of row indices with
nonempty intersection. Its ordinary rank under extension is exactly
the incidence rank. To rank a face at a common point, take the
value at its maximum and add the number of earlier labels through
the point missing from the face. This adjustment accounts for
extensions by labels below the previous maximum.

This file was written by Codex (OpenAI's AI model) working under the
direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter TallIdeal

namespace TopologyByExample.Alpha.Overlap

variable {X : Type*} {s : ℕ → Set X} {β : Ordinal.{0}}
  {r : X → ℕ → Ordinal.{0}} {F G : Finset ℕ}

private theorem last_mem (h : F.Nonempty) : F.sup id ∈ F := by
  obtain ⟨i, hi, he⟩ := Finset.exists_mem_eq_sup F h id
  exact he.symm ▸ hi

open scoped Classical in
private def missing (s : ℕ → Set X) (z : X) (F : Finset ℕ) :=
  (Finset.range (F.sup id)).filter fun i ↦ z ∈ s i ∧ i ∉ F

private theorem mem_missing {z : X} {i : ℕ} :
    i ∈ missing s z F ↔ i < F.sup id ∧ z ∈ s i ∧ i ∉ F := by
  simp only [missing, Finset.mem_filter, Finset.mem_range]

private def score (s : ℕ → Set X) (r : X → ℕ → Ordinal.{0}) (F : Finset ℕ) (z : X) :=
  r z (F.sup id) + (missing s z F).card

private theorem chain (hd : ∀ z i j, z ∈ s i → z ∈ s j → i < j → r z j < r z i)
    {z : X} {m : ℕ} (hm : z ∈ s m) (hb : r z m < β)
    (h : ∀ i ∈ F, i < m ∧ z ∈ s i ∧ r z i < β) :
    r z m + F.card < β := by
  induction F using Finset.induction_on_max generalizing m with
  | empty => simpa using hb
  | insert j T hj ih =>
    obtain ⟨hjm, hz, hb'⟩ := h j (Finset.mem_insert_self _ _)
    have hj' : j ∉ T := fun h ↦ (hj j h).false
    rw [Finset.card_insert_of_notMem hj', Nat.add_comm, Nat.cast_add, Nat.cast_one, ← add_assoc]
    apply (add_le_add_left (Order.add_one_le_iff.mpr (hd z j m hz hm hjm)) _).trans_lt
    exact ih hz hb' fun i hi ↦ ⟨hj i hi, (h i (Finset.mem_insert_of_mem hi)).2⟩

private theorem add_nat {α : Ordinal.{0}} (h : α < β) (m : ℕ) :
    α + m < β + m := by
  induction m with
  | zero => simpa using h
  | succ m ih =>
    rw [Nat.cast_succ, ← add_assoc, ← add_assoc]
    exact Order.succ_lt_succ ih

private theorem decrease (hd : ∀ z i j, z ∈ s i → z ∈ s j → i < j → r z j < r z i)
    (hf : F.Nonempty) (he : F ⊂ G) {z : X} (hz : z ∈ commonRows s G) :
    score s r G z < score s r F z := by
  have hm := last_mem hf
  have hn := last_mem (hf.mono he.1)
  have old {i : ℕ} (hi : i ∈ missing s z G) (hle : i ≤ F.sup id) : i ∈ missing s z F := by
    obtain ⟨-, h, hn'⟩ := mem_missing.mp hi
    exact mem_missing.mpr ⟨hle.lt_of_ne fun eq ↦ hn' (he.1 (eq.symm ▸ hm)),
      h, fun he' ↦ hn' (he.1 he')⟩
  have le : F.sup id ≤ G.sup id := Finset.le_sup (f := id) (he.1 hm)
  unfold score
  rcases le.eq_or_lt with eq | hl
  · rw [eq]
    apply add_lt_add_right
    apply Nat.cast_lt.mpr
    apply Finset.card_lt_card
    refine ⟨fun i hi ↦ old hi ((mem_missing.mp hi).1.le.trans_eq eq.symm), ?_⟩
    obtain ⟨i, hi, hi'⟩ := Finset.exists_of_ssubset he
    have hle : i ≤ G.sup id := Finset.le_sup (f := id) hi
    have hlt := (hle.trans_eq eq.symm).lt_of_ne fun h ↦ hi' (h.symm ▸ hm)
    exact fun h ↦ (mem_missing.mp (h (mem_missing.mpr ⟨hlt, hz i hi, hi'⟩))).2.2 hi
  let T := missing s z G
  have hh : r z (G.sup id) + (T.filter (F.sup id < ·)).card < r z (F.sup id) := by
    apply chain hd (hz _ hn) (hd z _ _ (hz _ (he.1 hm)) (hz _ hn) hl)
    intro i hi
    obtain ⟨h, hi⟩ := Finset.mem_filter.mp hi
    obtain ⟨hlt, hzi, -⟩ := mem_missing.mp h
    exact ⟨hlt, hzi, hd z _ _ (hz _ (he.1 hm)) hzi hi⟩
  have hs : T.filter (fun i ↦ ¬ F.sup id < i) ⊆ missing s z F :=
    fun _ hi ↦ old (Finset.mem_filter.mp hi).1 (le_of_not_gt (Finset.mem_filter.mp hi).2)
  rw [← Finset.card_filter_add_card_filter_not (s := T) (F.sup id < ·), Nat.cast_add,
    ← add_assoc]
  exact (add_nat hh _).trans_le (add_le_add_right (Nat.cast_le.mpr (Finset.card_le_card hs)) _)

/-- The nerve is the hereditary family of finite sets of rows with
nonempty common intersection. Its rank is the incidence rank. -/
theorem ranked_iff_nerve :
    Ranked β s ↔ NerveRank β fun J ↦ (commonRows s J).Nonempty := by
  classical
  refine ⟨?_, ranked_of_nerve⟩
  rintro ⟨r, hf, hb, hd⟩
  let R (F : Finset ℕ) := score s r F '' commonRows s F
  have hr (F : Finset ℕ) (h : F.Nonempty) : (R F).Finite := by
    refine (((hf (F.sup id)).prod (finite_Iic (F.sup id))).image
      (fun p ↦ p.1 + (p.2 : Ordinal.{0}))).subset ?_
    rintro _ ⟨z, hz, rfl⟩
    have hm : (missing s z F).card ≤ F.sup id :=
      (Finset.card_filter_le _ _).trans_eq (Finset.card_range _)
    exact ⟨(r z (F.sup id), (missing s z F).card),
      ⟨mem_image_of_mem _ (hz _ (last_mem h)), hm⟩, rfl⟩
  refine ⟨fun F ↦ if F = ∅ then β else sSup (R F), by simp, ?_⟩
  intro F G he hg
  have hn : G.Nonempty := Finset.nonempty_of_ne_empty (by
    rintro rfl
    exact he.2 (Finset.empty_subset _))
  obtain ⟨z, hz, h⟩ := (hg.image (score s r G)).csSup_mem (hr G hn)
  change score s r G z = sSup (R G) at h
  simp only [hn.ne_empty, ↓reduceIte]
  rw [← h]
  rcases F.eq_empty_or_nonempty with rfl | hF
  · simp only [↓reduceIte]
    exact chain hd (hz _ (last_mem hn)) (hb _ _ (hz _ (last_mem hn))) fun i hi ↦
      ⟨(mem_missing.mp hi).1, (mem_missing.mp hi).2.1, hb i z (mem_missing.mp hi).2.1⟩
  simp only [hF.ne_empty, ↓reduceIte]
  exact (decrease hd hF he hz).trans_le (le_csSup (hr F hF).bddAbove
    (mem_image_of_mem _ fun i hi ↦ hz i (he.1 hi)))

/-- Pull back a rank along an injective map of the labels. -/
theorem NerveRank.pullback {P Q : Finset ℕ → Prop} (h : NerveRank β P)
    {b : ℕ → ℕ} (hb : Injective b) (he : ∀ F, Q F → P (F.image b)) :
    NerveRank β Q := by
  obtain ⟨r, hr, hd⟩ := h
  exact ⟨fun F ↦ r (F.image b), by simpa using hr,
    fun F G h hg ↦ hd _ _ ((Finset.image_ssubset_image hb).mpr h) (he G hg)⟩

/-- Arbitrary injective reindexing preserves an incidence rank bound. -/
theorem Ranked.reindex (h : Ranked β s) {b : ℕ → ℕ} (hb : Injective b) :
    Ranked β (s ∘ b) := by
  refine ranked_of_nerve ((ranked_iff_nerve.mp h).pullback hb ?_)
  rintro G ⟨z, hz⟩
  refine ⟨z, ?_⟩
  intro j hj
  obtain ⟨i, hi, rfl⟩ := Finset.mem_image.mp hj
  exact hz i hi

variable [TopologicalSpace X] {x : X}

/-- For selection, infinite common intersections suffice in the
definition of the nerve. -/
theorem halfFor_iff_nerve :
    HalfFor x (Ranked β) ↔
      HalfFor x (fun s ↦ NerveRank β fun J ↦ (commonRows s J).Infinite) :=
  halfFor_iff_infinite_intersections (nerveRank_antitone β) fun _ ↦ ranked_iff_nerve

/-- Cofinite selection at rank β implies a tall capture ideal on
each qualifying array. -/
theorem halfFor_ranked_iff_tall :
    HalfFor x (Ranked β) ↔ ∀ s, Rows x s → Ranked β s → Tall (rowIdeal .cofinite x s) :=
  halfFor_iff_tall fun _ h _ hb ↦ h.reindex hb

end TopologyByExample.Alpha.Overlap
