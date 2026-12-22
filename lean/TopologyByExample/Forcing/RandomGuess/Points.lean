/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RandomGuess.Weight
import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Tactic.NormNum

/-!
# Points which pass countably many sets of finite weight

For countably many sets of strings given by an arithmetical relation there is a point, arithmetical
in the relation, which has only finitely many initial segments in each of these sets which has
finite weight.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.RandomGuess

open PartitionTight Encodable
open scoped ENNReal

variable {𝒩 : Set (Set ℕ)} {T : Set Str}

/-- Only finitely many initial segments of the point belong to the set. -/
def Passes (x : ℕ → Bool) (T : Set Str) : Prop := ∃ n, ∀ k, n ≤ k → seg x k ∉ T

/-- A point which passes a set passes all smaller sets. -/
theorem Passes.mono {S : Set Str} {x : ℕ → Bool} (h : Passes x S) (hT : T ⊆ S) : Passes x T :=
  h.imp fun _ h k hk hs ↦ h k hk (hT hs)

/-- An initial segment with one more term. -/
theorem seg_succ (x : ℕ → Bool) (k : ℕ) : seg x (k + 1) = seg x k ++ [x k] := by
  simp [seg, List.range_succ]

/-- There are arbitrarily long members above the string. -/
private def Ext (T : Set Str) (s : Str) : Prop := ∀ m : ℕ, ∃ t : Str, s <+: t ∧ m ≤ t.length ∧ t ∈ T

private theorem Ext.step {s : Str} (h : Ext T s) : ∃ b, Ext T (s ++ [b]) := by
  by_contra! hc
  have hc (b) := not_forall.mp (hc b)
  choose m hm using hc
  obtain ⟨t, ⟨r, rfl⟩, hl, ht⟩ := h (m false + m true + s.length + 1)
  cases r with
  | nil => simp at hl
  | cons b r =>
    refine hm b ⟨_, ⟨r, by simp⟩, ?_, ht⟩
    cases b <;> omega

/-- **A tree with a branch has an arithmetical branch.** -/
theorem exists_branch (h𝒩 : ArithClosed 𝒩) (hT : Ar 𝒩 fun s ↦ s ∈ T)
    (hp : ∀ s t : Str, s ∈ T → t <+: s → t ∈ T) {z : ℕ → Bool} (hz : InBody T z) :
    ∃ x : ℕ → Bool, (Ar 𝒩 fun i ↦ x i = true) ∧ InBody T x := by
  classical
  have hE : Ar 𝒩 (Ext T) := by unfold Ext; arith h𝒩 [hT]
  obtain ⟨f, hf0, hf, hfA⟩ := Ar.exists_seq h𝒩 (R := fun _ v v' ↦ ∀ s : Str, encode s = v →
      ∃ s' : Str, encode s' = v' ∧ (Ext T s → Ext T s' ∧ ∃ b : Bool, s' = s ++ [b]))
    (by arith h𝒩 [hE]) fun j v ↦ by
      by_cases h : ∃ s : Str, encode s = v
      · obtain ⟨s, rfl⟩ := h
        by_cases hs : Ext T s
        · obtain ⟨b, hb⟩ := hs.step
          exact ⟨encode (s ++ [b]), fun t ht ↦ ⟨_, rfl, fun _ ↦
            ⟨hb, b, by rw [encode_injective ht]⟩⟩⟩
        · exact ⟨encode s, fun t ht ↦ ⟨_, rfl, fun h ↦ (hs (encode_injective ht ▸ h)).elim⟩⟩
      · exact ⟨0, fun s hs ↦ (h ⟨s, hs⟩).elim⟩
  have key (j : ℕ) : ∃ s : Str, encode s = f j ∧ Ext T s ∧ s.length = j := by
    induction j with
    | zero => exact ⟨[], hf0.symm, fun m ↦ ⟨_, List.nil_prefix, by simp, hz m⟩, rfl⟩
    | succ j ih =>
      obtain ⟨s, hs, he, hl⟩ := ih
      obtain ⟨s', hs', h⟩ := hf j s hs
      obtain ⟨he', b, rfl⟩ := h he
      exact ⟨_, hs', he', by simp [hl]⟩
  choose s hs he hl using key
  have hstep (j : ℕ) : ∃ b, s (j + 1) = s j ++ [b] := by
    obtain ⟨s', hs', h⟩ := hf j _ (hs j)
    obtain rfl := encode_injective (hs'.trans (hs (j + 1)).symm)
    exact (h (he j)).2
  let x (i : ℕ) : Bool := decide ((s (i + 1))[i]? = some true)
  have hseg (j : ℕ) : seg x j = s j := by
    induction j with
    | zero => exact (List.length_eq_zero_iff.mp (hl 0)).symm
    | succ j ih =>
      obtain ⟨b, hb⟩ := hstep j
      rw [seg_succ, ih, hb]
      have : x j = b := by simp [x, hb, hl]
      rw [this]
  refine ⟨x, ?_, fun k ↦ ?_⟩
  · obtain ⟨F, hF, hFf⟩ : ∃ F : ℕ × ℕ → Prop, Ar 𝒩 F ∧ ∀ j v, f j = v ↔ F (j, v) :=
      ⟨_, hfA, fun _ _ ↦ Iff.rfl⟩
    have : Ar 𝒩 fun i : ℕ ↦ ∃ t : Str, F (i + 1, encode t) ∧ t[i]? = some true := by
      arith h𝒩 [hF]
    refine this.of_iff fun i ↦ ⟨?_, fun h ↦ ⟨s (i + 1), (hFf _ _).mp (hs _).symm, by
      simpa [x] using h⟩⟩
    rintro ⟨t, ht, hi⟩
    obtain rfl := encode_injective (((hFf _ _).mpr ht).symm.trans (hs (i + 1)).symm)
    simpa [x] using hi
  · rw [hseg]
    obtain ⟨t, ht, -, h⟩ := he k 0
    exact hp _ _ h ht

/-- The sum of a geometric series. -/
theorem tsum_pow_add (k : ℕ) : ∑' n : ℕ, (2⁻¹ : ℝ≥0∞) ^ (n + (k + 1)) = 2⁻¹ ^ k := by
  simp_rw [pow_add, ENNReal.tsum_mul_right, ENNReal.tsum_geometric, ENNReal.one_sub_inv_two,
    inv_inv, pow_one]
  rw [mul_comm, mul_assoc, ENNReal.inv_mul_cancel (by simp) (by simp), mul_one]

/-- **A point which passes countably many sets.** -/
theorem exists_passes (h𝒩 : ArithClosed 𝒩) {F : ℕ → Set Str}
    (hF : Ar 𝒩 fun p : ℕ × Str ↦ p.2 ∈ F p.1) : ∃ x : ℕ → Bool, (Ar 𝒩 fun i ↦ x i = true) ∧
      ∀ n, weight (F n) ≠ ∞ → Passes x (F n) := by
  classical
  let H (n N : ℕ) : Prop := Le (tail (F n) N) (n + 2)
  let B : Set Str := {s | ∃ n N : ℕ, s ∈ F n ∧ N ≤ s.length ∧ H n N}
  have hB : weight B < 1 := by
    let N (n : ℕ) : ℕ := if h : ∃ N, H n N then Nat.find h else 0
    let F' (n : ℕ) : Set Str := {s | s ∈ tail (F n) (N n) ∧ ∃ N, H n N}
    have h1 : B ⊆ ⋃ n, F' n := by
      rintro s ⟨n, M, hs, hl, hM⟩
      refine Set.mem_iUnion.mpr ⟨n, ⟨hs, ?_⟩, M, hM⟩
      have h : ∃ N, H n N := ⟨M, hM⟩
      simp only [N, dite_eq_left h]
      exact (Nat.find_min' h hM).trans hl
    have h2 (n : ℕ) : weight (F' n) ≤ 2⁻¹ ^ (n + (1 + 1)) := by
      by_cases h : ∃ N, H n N
      · have h3 : F' n ⊆ tail (F n) (N n) := fun s hs ↦ hs.1
        refine (weight_mono h3).trans (le_iff.mp ?_)
        simp only [N, dite_eq_left h]
        exact Nat.find_spec h
      · have : F' n = ∅ :=
          Set.eq_empty_of_forall_notMem fun s (hs : _ ∧ ∃ N, H n N) ↦ h hs.2
        simp [this, weight]
    refine ((weight_mono h1).trans ((weight_iUnion_le _).trans (tsum_le_tsum h2))).trans_lt ?_
    rw [tsum_pow_add]
    simp
  obtain ⟨z, hz⟩ := exists_avoid hB
  have hHA : Ar 𝒩 fun p : ℕ × ℕ ↦ H p.1 p.2 := by
    have h1 : Ar 𝒩 fun p : (ℕ × ℕ) × Str ↦ p.2 ∈ tail (F p.1.1) p.1.2 := by
      obtain ⟨Q, hQ, h⟩ : ∃ Q : ℕ × Str → Prop, Ar 𝒩 Q ∧ ∀ a s, s ∈ F a ↔ Q (a, s) :=
        ⟨_, hF, fun _ _ ↦ Iff.rfl⟩
      simp only [tail, Set.mem_ofPred_eq, h]
      arith h𝒩 [hQ]
    exact (ar_le h𝒩 (F := fun q : ℕ × ℕ ↦ tail (F q.1) q.2) h1).comp h𝒩
      (f := fun p : ℕ × ℕ ↦ (p, p.1 + 2)) (by arith h𝒩)
  have hBA : Ar 𝒩 fun s ↦ s ∈ B := by
    obtain ⟨Q, hQ, h⟩ : ∃ Q : ℕ × Str → Prop, Ar 𝒩 Q ∧ ∀ a s, s ∈ F a ↔ Q (a, s) :=
      ⟨_, hF, fun _ _ ↦ Iff.rfl⟩
    obtain ⟨P, hP, h'⟩ : ∃ Q : ℕ × ℕ → Prop, Ar 𝒩 Q ∧ ∀ a s, H a s ↔ Q (a, s) :=
      ⟨_, hHA, fun _ _ ↦ Iff.rfl⟩
    simp only [B, Set.mem_ofPred_eq, h, h']
    arith h𝒩 [hQ, hP]
  obtain ⟨x, hx, hxT⟩ := exists_branch h𝒩 (T := {s | ∀ t : Str, t <+: s → t ∉ B})
    (by simp only [Set.mem_ofPred_eq]; arith h𝒩 [hBA])
    (fun s t hs ht u hu ↦ hs u (hu.trans ht)) (z := z) fun k t ht ↦ eq_seg ht ▸ hz _
  refine ⟨x, hx, fun n hn ↦ ?_⟩
  obtain ⟨N, hN⟩ := exists_tail_le hn (n + 2)
  exact ⟨N, fun k hk hs ↦ hxT k _ (List.prefix_refl _)
    ⟨n, N, hs, by simpa using hk, le_iff.mpr hN⟩⟩

end TopologyByExample.Forcing.RandomGuess
