/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.UniversalCoanalytic.Tape

/-!
# Padding individual bits by variable finite strings

Before recording a bit, extend a prefix by a prescribed number of discarded
pairs carrying that same bit. Repeated extension gives a continuous coding
of Cantor space into streams of pairs.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.UniversalCoanalytic

open DescriptiveSetTheory MeasureTheory

/-- A tape prefix stored as its length and any continuation. -/
structure Prefix where
  /-- Number of already assigned coordinates. -/
  len : ℕ
  /-- An infinite stream giving the assigned bits before `len`. -/
  text : Tape

/-- Continue the prefix solely by discarded pairs ending with bit `b`. -/
def mute (u : Prefix) (b : Bool) : Tape :=
  fun i ↦ if i < u.len then u.text i else (false, b)

theorem mute_silent (u : Prefix) (b : Bool) : mute u b ∈ silent b := by
  filter_upwards [eventually_ge_atTop u.len] with i hi
  simp only [mute, ite_eq_right (not_lt.mpr hi)]

/-- A rule assigning the next data position to each prefix. -/
structure Plan where
  /-- Index of the next data bit. -/
  next : Prefix → ℕ
  /-- Previously assigned pairs must be respected. -/
  le : ∀ u, u.len ≤ next u

variable (P : Plan)

/-- Extend the prefix through the next data position, inserting discarded pairs first. -/
def extend (u : Prefix) (b : Bool) : Prefix :=
  ⟨P.next u + 1, fun i ↦ if i < P.next u then mute u b i else (true, b)⟩

theorem extend_agrees (u : Prefix) (b : Bool) {i : ℕ} (hi : i < u.len) :
    (extend P u b).text i = u.text i := by
  simp only [extend, mute, ite_eq_left (hi.trans_le (P.le u)), ite_eq_left hi]

/-- Prefix after encoding `n` bits of `x`. -/
def stage (x : Cantor) : ℕ → Prefix
  | 0 => ⟨0, fun _ ↦ (false, false)⟩
  | n + 1 => extend P (stage x n) (x n)

theorem stage_len (x : Cantor) (n : ℕ) : n ≤ (stage P x n).len := by
  induction n with
  | zero => exact Nat.zero_le _
  | succ n ih => exact Nat.succ_le_succ (ih.trans (P.le _))

theorem stage_prefix {x y : Cantor} {n : ℕ} (h : ∀ i < n, x i = y i) :
    stage P x n = stage P y n := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [stage, stage, h n (by omega), ih (fun i hi ↦ h i (by omega))]

theorem stage_agrees (x : Cantor) {m n i : ℕ} (hm : m ≤ n) (hi : i < (stage P x m).len) :
    (stage P x n).text i = (stage P x m).text i ∧ i < (stage P x n).len := by
  induction hm with
  | refl => exact ⟨rfl, hi⟩
  | @step n _ ih =>
    have hl := ih.2.trans_le (P.le (stage P x n))
    exact ⟨(extend_agrees P _ _ ih.2).trans ih.1, Nat.lt_succ_of_lt hl⟩

/-- The stream encoded by this plan. -/
def encode (x : Cantor) : Tape := fun i ↦ (stage P x (i + 1)).text i

theorem encode_agrees (x : Cantor) {n i : ℕ} (hi : i < (stage P x n).len) :
    encode P x i = (stage P x n).text i := by
  rcases le_total n (i + 1) with h | h
  · exact (stage_agrees P x h hi).1
  · exact (stage_agrees P x h (stage_len P x (i + 1))).1.symm

theorem continuous_encode : Continuous (encode P) := by
  refine continuous_pi fun i ↦ ?_
  let fromBits (v : Fin (i + 1) → Bool) : Cantor :=
    fun n ↦ if h : n < i + 1 then v ⟨n, h⟩ else false
  let F (v : Fin (i + 1) → Bool) := encode P (fromBits v) i
  have h : (fun x ↦ encode P x i) = F ∘ (fun x : Cantor ↦ fun j : Fin (i + 1) ↦ x j) := by
    funext x
    unfold F encode
    rw [comp_apply]
    apply congrArg (fun u : Prefix ↦ u.text i)
    apply stage_prefix
    intro n hn
    simp only [fromBits, dite_eq_left hn]
  rw [h]
  exact continuous_of_discreteTopology.comp (continuous_pi fun j ↦ continuous_apply j.val)

end TopologyByExample.UniversalCoanalytic
