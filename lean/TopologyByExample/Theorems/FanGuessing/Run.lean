/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FanGuessing.Guessing
public import TopologyByExample.Theorems.FanGuessing.Steps
import Mathlib.Analysis.SpecificLimits.Normed

/-!
# The run determined by a sequence of guesses

A sequence of guesses determines a stage for every countable ordinal `b` by recursion. The finite
sets of the stage continue those of the earlier stages, and a sequence of ordinals below `b` lists
them. The first part of the guess at `b` is read as a sequence of fans. The second part gives the
closed set of all points for which the initial parts of the sets read by means of this sequence are
among the guessed ones. This is the base of the stage if the guess is narrow, and otherwise the base
is empty. The colouring keeps all fans.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

open Set Filter
open scoped Finset

namespace TopologyByExample.Capturing

open OrdinalCombinatorics (OmegaOne)
open SplittingCompacta (AgreeBelow countable_Iio)

/-! ### Fans coded by numbers -/

private theorem exists_decode (b : OmegaOne) :
    ∃ e : ℕ → Finset (Finset OmegaOne) × Finset OmegaOne, (∀ i, ∀ x ∈ (e i).2, x < b) ∧
      ∀ E I, (∀ s ∈ E, ∀ x ∈ s, x < b) → (∀ x ∈ I, x < b) → ∃ i, e i = (E, I) := by
  classical
  have : Countable (Iio b) := (countable_Iio b).to_subtype
  obtain ⟨e, he⟩ := exists_surjective_nat (Finset (Finset (Iio b)) × Finset (Iio b))
  let j (s : Finset (Iio b)) : Finset OmegaOne := s.map (Function.Embedding.subtype _)
  have hj (s : Finset OmegaOne) (hs : ∀ x ∈ s, x < b) : ∃ s', j s' = s :=
    ⟨s.subtype _, Finset.subtype_map_of_mem hs⟩
  refine ⟨fun i ↦ ((e i).1.image j, j (e i).2), fun i x hx ↦ ?_, fun E I hE hI ↦ ?_⟩
  · obtain ⟨y, -, rfl⟩ := Finset.mem_map.mp hx
    exact y.property
  · choose! g hg using hj
    obtain ⟨i, hi⟩ := he (E.image g, g I)
    refine ⟨i, ?_⟩
    dsimp only
    rw [hi, hg I hI, Finset.image_image]
    refine congrArg (fun E' ↦ (E', I)) ?_
    exact (Finset.image_congr fun s hs ↦ hg s (hE s hs)).trans Finset.image_id

/-- Every finite set of traces below `b`, with a finite set of ordinals below `b`, is coded by a
number. -/
def decode (b : OmegaOne) : ℕ → Finset (Finset OmegaOne) × Finset OmegaOne :=
  (exists_decode b).choose

theorem decode_lt (b : OmegaOne) (i : ℕ) : ∀ x ∈ (decode b i).2, x < b :=
  (exists_decode b).choose_spec.1 i

theorem exists_decode_eq {b : OmegaOne} {E : Finset (Finset OmegaOne)} {I : Finset OmegaOne}
    (hE : ∀ s ∈ E, ∀ x ∈ s, x < b) (hI : ∀ x ∈ I, x < b) : ∃ i, decode b i = (E, I) :=
  (exists_decode b).choose_spec.2 E I hE hI

/-! ### Lists of the finite sets -/

private theorem exists_list (b : OmegaOne) {L : ℕ → Finset OmegaOne} (hm : Monotone L)
    (hc : ∀ n, #(L n) ≤ n) : ∃ e : ℕ → OmegaOne, ∀ n, ∀ x ∈ L n, ∃ i < n, e i = x := by
  classical
  -- lists of the finite sets which extend each other
  have h (n : ℕ) (l : List OmegaOne) (hl : l.Nodup ∧ l.toFinset = L n) :
      ∃ l' : List OmegaOne, (l'.Nodup ∧ l'.toFinset = L (n + 1)) ∧ l <+: l' := by
    refine ⟨l ++ (L (n + 1) \ L n).toList, ⟨?_, ?_⟩, List.prefix_append _ _⟩
    · refine hl.1.append (Finset.nodup_toList _) fun x hx hx' ↦ ?_
      exact (Finset.mem_sdiff.mp (Finset.mem_toList.mp hx')).2 (hl.2 ▸ List.mem_toFinset.mpr hx)
    · rw [List.toFinset_append, hl.2, Finset.toList_toFinset,
        Finset.union_sdiff_of_subset (hm n.le_succ)]
  choose! next hn hp using h
  let l (n : ℕ) : List OmegaOne := Nat.rec (L 0).toList (fun n l ↦ next n l) n
  have hl (n : ℕ) : (l n).Nodup ∧ (l n).toFinset = L n := by
    induction n with
    | zero => exact ⟨Finset.nodup_toList _, Finset.toList_toFinset _⟩
    | succ n ih => exact hn n _ ih
  have hlp : ∀ {n m : ℕ}, n ≤ m → l n <+: l m := by
    intro n m hnm
    induction m, hnm using Nat.le_induction with
    | base => exact List.prefix_rfl
    | succ m _ ih => exact ih.trans (hp m _ (hl m))
  have hlen (n : ℕ) : (l n).length ≤ n := by
    rw [← List.toFinset_card_of_nodup (hl n).1, (hl n).2]
    exact hc n
  let e (i : ℕ) : OmegaOne := if h : ∃ n, i < (l n).length then (l h.choose)[i]'h.choose_spec
    else b
  have he {n i : ℕ} (hi : i < (l n).length) : e i = (l n)[i] := by
    have h : ∃ n, i < (l n).length := ⟨n, hi⟩
    simp only [e, dite_eq_left h]
    rcases le_total h.choose n with hle | hle
    · exact (hlp hle).getElem _
    · exact ((hlp hle).getElem _).symm
  refine ⟨e, fun n x hx ↦ ?_⟩
  obtain ⟨i, hi, rfl⟩ := List.getElem_of_mem (List.mem_toFinset.mp ((hl n).2 ▸ hx))
  exact ⟨i, hi.trans_le (hlen n), he hi⟩

/-- A sequence of ordinals which lists the given finite sets. -/
def listing (b : OmegaOne) (L : ℕ → Finset OmegaOne) : ℕ → OmegaOne :=
  open Classical in
  if h : Monotone L ∧ ∀ n, #(L n) ≤ n then (exists_list b h.1 h.2).choose else fun _ ↦ b

section

variable {b : OmegaOne} {L : ℕ → Finset OmegaOne} {F : ℕ → Fan} {V : ℕ → Finset (Finset ℕ)}

theorem exists_listing (hL : IsLevel b L) (hc : ∀ n, #(L n) ≤ n) {n : ℕ} {x : OmegaOne}
    (hx : x ∈ L n) : ∃ i < n, listing b L i = x := by
  have h : Monotone L ∧ ∀ n, #(L n) ≤ n := ⟨hL.mono, hc⟩
  simpa only [listing, dite_eq_left h] using (exists_list b h.1 h.2).choose_spec n x hx

/-- The set read from a point determines its traces. -/
theorem agree_of_part_eq (hL : IsLevel b L) (hc : ∀ n, #(L n) ≤ n) {p q : Point} {n : ℕ}
    (h : part (reading (listing b L) b p) n = part (reading (listing b L) b q) n) :
    Agree (L n) p q := by
  intro x hx
  obtain ⟨i, hi, rfl⟩ := exists_listing hL hc hx
  have h' := Finset.ext_iff.mp h i
  simp only [mem_part, mem_reading, hi, hL.lt n _ hx, true_and] at h'
  exact Bool.eq_iff_iff.mpr h'

/-- Points with the same restriction to a large finite set have the same initial parts. -/
theorem exists_part_eq (hL : IsLevel b L) (e : ℕ → OmegaOne) (n : ℕ) :
    ∃ m, ∀ p q : Point, Agree (L m) p q → part (reading e b p) n = part (reading e b q) n := by
  classical
  obtain ⟨m, hm⟩ := hL.exists_subset (t := ((Finset.range n).image e).filter (· < b))
    fun x hx ↦ (Finset.mem_filter.mp hx).2
  refine ⟨m, fun p q h ↦ Finset.ext fun i ↦ ?_⟩
  simp only [mem_part, mem_reading]
  refine and_congr_right fun hi ↦ and_congr_right fun hib ↦ ?_
  rw [h (e i) (hm (Finset.mem_filter.mpr ⟨Finset.mem_image_of_mem e (Finset.mem_range.mpr hi),
    hib⟩))]

/-- The points for which the initial parts of the sets which are read belong to the given sets. -/
@[expose] def withParts (b : OmegaOne) (e : ℕ → OmegaOne) (V : ℕ → Finset (Finset ℕ)) :
    Set Point :=
  {q | ∀ n, part (reading e b q) n ∈ V n}

theorem withParts_closed (hL : IsLevel b L) (e : ℕ → OmegaOne) (q : Point)
    (h : ∀ n, ∃ z ∈ withParts b e V, Agree (L n) q z) : q ∈ withParts b e V := fun n ↦
  let ⟨m, hm⟩ := exists_part_eq hL e n
  let ⟨_, hz, ha⟩ := h m
  hm _ _ ha ▸ hz n

theorem slim_empty (L : ℕ → Finset OmegaOne) (F : ℕ → Fan) : Slim ∅ L F := fun m ↦ by
  filter_upwards [eventually_ge_atTop 1] with k hk _
  have h : traces ∅ (L (F k).1) = ∅ := by simp [traces]
  rw [h, Finset.card_empty]
  cases m <;> simp [hk]

private theorem exists_pow_le (m : ℕ) : ∃ K, ∀ j k : ℕ, K ≤ k → 2 ^ 2 ^ j ≤ k → j ^ m ≤ k := by
  have h : ∀ᶠ j : ℕ in atTop, j ^ m < 2 ^ j := by
    have := (isLittleO_pow_const_const_pow_of_one_lt (R := ℝ) m (one_lt_two)).eventuallyLE
    filter_upwards [this, (isLittleO_pow_const_const_pow_of_one_lt (R := ℝ) m
      (one_lt_two)).def (by norm_num : (0 : ℝ) < 1 / 2)] with j _ h
    have h2 : (0 : ℝ) < 2 ^ j := by positivity
    rw [Real.norm_of_nonneg (by positivity), Real.norm_of_nonneg h2.le] at h
    have : (j : ℝ) ^ m < 2 ^ j := by linarith
    exact_mod_cast this
  obtain ⟨j₀, hj₀⟩ := eventually_atTop.mp h
  refine ⟨j₀ ^ m, fun j k hk hjk ↦ ?_⟩
  rcases le_total j₀ j with hj | hj
  · exact (hj₀ j hj).le.trans ((Nat.lt_two_pow_self.le.trans' le_rfl).trans hjk)
  · exact (Nat.pow_le_pow_left hj m).trans hk

/-- Narrow sets of initial parts give sets with few traces. -/
theorem slim_withParts (hL : IsLevel b L) (hc : ∀ n, #(L n) ≤ n)
    (hV : Narrow V fun k ↦ (F k).1) : Slim (withParts b (listing b L) V) L F := fun m ↦ by
  classical
  obtain ⟨K, hK⟩ := exists_pow_le m
  filter_upwards [hV, eventually_ge_atTop K] with k hk hKk hkF
  refine (Nat.pow_le_pow_left ?_ m).trans (hK _ k hKk (hk hkF))
  have h (s : Finset OmegaOne) : ∃ z, s ∈ traces (withParts b (listing b L) V) (L (F k).1) →
      z ∈ withParts b (listing b L) V ∧ trace (L (F k).1) z = s := by
    by_cases hs : s ∈ traces (withParts b (listing b L) V) (L (F k).1)
    · obtain ⟨-, z, hz⟩ := Finset.mem_filter.mp hs
      exact ⟨z, fun _ ↦ hz⟩
    · exact ⟨fun _ ↦ false, fun h ↦ (hs h).elim⟩
  choose z hz using h
  refine Finset.card_le_card_of_injOn (fun s ↦ part (reading (listing b L) b (z s)) (F k).1)
    (fun s hs ↦ (hz s hs).1 _) fun s hs t ht hst ↦ ?_
  rw [← (hz s hs).2, ← (hz t ht).2]
  exact trace_eq_iff.mpr (agree_of_part_eq hL hc hst)

end

/-! ### The next stage -/

private instance : Inhabited Stage := ⟨⟨fun _ ↦ ∅, fun _ ↦ (0, ∅), ∅, fun _ _ ↦ false⟩⟩

/-- The part of the run below `b`. -/
private def below (R : Run) (b : OmegaOne) : Run :=
  open Classical in fun a ↦ if a < b then R a else default

private theorem below_eq {R : Run} {a b : OmegaOne} (h : a < b) : below R b a = R a :=
  ite_eq_left h

private theorem below_congr {R R' : Run} {b : OmegaOne} (h : ∀ a < b, R a = R' a) :
    below R b = below R' b := by
  funext a
  by_cases ha : a < b
  · rw [below_eq ha, below_eq ha, h a ha]
  · simp [below, ha]

/-- The finite sets of the next stage. -/
private def nextLevel (R : Run) (b : OmegaOne) : ℕ → Finset OmegaOne :=
  open Classical in if h : ∃ L, Continues R b L then h.choose else fun _ ↦ ∅

/-- The fans given by a guess. -/
private def fanOf (b : OmegaOne) (S : ℕ → ℕ × ℕ) (k : ℕ) : Fan :=
  ((S k).1, (decode b (S k).2).1)

/-- The base of the next stage. -/
private def nextBase (R : Run) (b : OmegaOne) (t : Guess) : Set Point :=
  open Classical in
  if (∀ d < b, Narrow t.2 fun k ↦ ((R d).fan k).1) ∧ Narrow t.2 fun k ↦ (t.1 k).1 then
    withParts b (listing b (nextLevel R b)) t.2 else ∅

/-- The stage determined by the earlier stages and a guess. -/
private def next (R : Run) (b : OmegaOne) (t : Guess) : Stage :=
  ⟨nextLevel R b, fanOf b t.1, nextBase R b t,
    open Classical in if h : ∃ c, IsStep (Function.update R b
      ⟨nextLevel R b, fanOf b t.1, nextBase R b t, c⟩) b then h.choose else fun _ _ ↦ false⟩

variable {R R' : Run} {b : OmegaOne} {L : ℕ → Finset OmegaOne}

private theorem points_congr (h : ∀ a < b, R a = R' a) : points R b = points R' b := by
  ext q
  exact forall₂_congr fun a ha ↦ by rw [h a ha]

private theorem Continues.congr (hc : Continues R b L) (h : ∀ a < b, R a = R' a) :
    Continues R' b L :=
  ⟨hc.isLevel, hc.card_le, hc.slack, fun d hd ↦ h d hd ▸ hc.coheres d hd,
    fun d hd ↦ h d hd ▸ hc.thin d hd, fun d hd ↦ by
      rw [← points_congr h, ← points_congr fun a ha ↦ h a (ha.trans hd), ← h d hd]
      exact hc.keeps d hd⟩

private theorem IsStep.congr (hs : IsStep R b) (h : ∀ a ≤ b, R a = R' a) : IsStep R' b := by
  refine ⟨h b le_rfl ▸ hs.continues.congr fun a ha ↦ h a ha.le, h b le_rfl ▸ hs.closed,
    fun d hd ↦ ?_⟩
  rw [← points_congr fun a ha ↦ h a ha.le, ← points_congr fun a ha ↦ h a (ha.le.trans hd),
    ← h d hd, ← h b le_rfl]
  exact hs.keeps d hd

private theorem isStep_next (hR : ∀ a < b, IsStep R a) (t : Guess) :
    IsStep (Function.update R b (next R b t)) b := by
  classical
  have hL : Continues R b (nextLevel R b) := by
    have h := exists_continues hR
    simpa only [nextLevel, dite_eq_left h] using h.choose_spec
  have hB : (∀ q, (∀ n, ∃ z ∈ nextBase R b t, Agree (nextLevel R b n) q z) →
      q ∈ nextBase R b t) ∧ (∀ d < b, Slim (nextBase R b t) (nextLevel R b) (R d).fan) ∧
        Slim (nextBase R b t) (nextLevel R b) (fanOf b t.1) := by
    by_cases h : (∀ d < b, Narrow t.2 fun k ↦ ((R d).fan k).1) ∧ Narrow t.2 fun k ↦ (t.1 k).1
    · simp only [nextBase, ite_eq_left h]
      exact ⟨withParts_closed hL.isLevel _, fun d hd ↦
        slim_withParts hL.isLevel hL.card_le (h.1 d hd),
          slim_withParts hL.isLevel hL.card_le h.2⟩
    · simp only [nextBase, ite_eq_right h]
      exact ⟨fun q h ↦ let ⟨_, hz, _⟩ := h 0; hz.elim, fun d _ ↦ slim_empty _ _, slim_empty _ _⟩
  have h := exists_isStep hR hL (fanOf b t.1) hB.1 hB.2.1 hB.2.2
  simpa only [next, dite_eq_left h] using h.choose_spec

/-- **The run determined by a sequence of guesses.** -/
def runOf (T : OmegaOne → Guess) : Run :=
  wellFounded_lt.fix fun b r ↦
    next (open Classical in fun a ↦ if h : a < b then r a h else default) b (T b)

private theorem runOf_eq (T : OmegaOne → Guess) (b : OmegaOne) :
    runOf T b = next (below (runOf T) b) b (T b) := by
  refine (wellFounded_lt.fix_eq _ b).trans ?_
  simp only [dite_eq_ite]
  rfl

private theorem runOf_congr {T T' : OmegaOne → Guess} (h : ∀ a < b, T a = T' a) :
    ∀ a < b, runOf T a = runOf T' a := by
  intro a
  induction a using WellFoundedLT.induction with | _ a ih
  intro ha
  rw [runOf_eq, runOf_eq, h a ha, below_congr fun c hc ↦ ih c hc (hc.trans ha)]

/-- The finite sets of the run at the next stage. -/
def levelOf (T : OmegaOne → Guess) (b : OmegaOne) : ℕ → Finset OmegaOne :=
  nextLevel (below (runOf T) b) b

variable (T : OmegaOne → Guess)

/-- The run consists of steps. -/
theorem isStep_runOf (b : OmegaOne) : IsStep (runOf T) b := by
  induction b using WellFoundedLT.induction with | _ b ih
  have h : ∀ a < b, IsStep (below (runOf T) b) a := fun a ha ↦
    (ih a ha).congr fun c hc ↦ (below_eq (hc.trans_lt ha)).symm
  refine (isStep_next h (T b)).congr fun a ha ↦ ?_
  rcases ha.lt_or_eq with ha | rfl
  · rw [Function.update_of_ne ha.ne, below_eq ha]
  · rw [Function.update_self, ← runOf_eq]

theorem level_runOf (b : OmegaOne) : (runOf T b).level = levelOf T b := by
  rw [runOf_eq]
  rfl

theorem fan_runOf (b : OmegaOne) (k : ℕ) :
    (runOf T b).fan k = (((T b).1 k).1, (decode b ((T b).1 k).2).1) := by
  rw [runOf_eq]
  rfl

theorem isLevel_levelOf (b : OmegaOne) : IsLevel b (levelOf T b) :=
  level_runOf T b ▸ (isStep_runOf T b).continues.isLevel

theorem card_levelOf_le (b : OmegaOne) (n : ℕ) : #(levelOf T b n) ≤ n :=
  level_runOf T b ▸ (isStep_runOf T b).continues.card_le n

theorem base_runOf (h : ∀ d ≤ b, Narrow (T b).2 fun k ↦ ((T d).1 k).1) :
    (runOf T b).base = withParts b (listing b (levelOf T b)) (T b).2 := by
  classical
  rw [runOf_eq]
  refine ite_eq_left ⟨fun d hd ↦ ?_, h b le_rfl⟩
  rw [below_eq hd]
  simp only [fan_runOf]
  exact h d hd.le

variable {T} {T' : OmegaOne → Guess}

/-- The points below `b` and the finite sets at `b` depend only on the earlier guesses. -/
theorem runOf_data_congr (h : ∀ a < b, T a = T' a) :
    points (runOf T) b = points (runOf T') b ∧ levelOf T b = levelOf T' b := by
  have h' := runOf_congr h
  refine ⟨points_congr h', ?_⟩
  rw [levelOf, below_congr h']
  rfl

end TopologyByExample.Capturing
