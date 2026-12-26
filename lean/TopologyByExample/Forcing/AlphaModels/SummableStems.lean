/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RandomGuess.Nonmeagre
public import TopologyByExample.Forcing.AlphaModels.SummablePoset
import Mathlib.Analysis.SpecificLimits.Basic
import TopologyByExample.Forcing.RandomGuess.Tree

/-!
# The generic sequence of strings

The stems of the conditions in a generic filter for the poset of strings form a sequence of
strings. Its lengths dominate the functions of the ground model, its first letters form a Cohen
real, and it eventually avoids each set in the ground model which contains at most one string of
each length.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.SummableLaver

open PartitionTight RandomGuess Encodable
open scoped ENNReal

/-- The first letter of a string. -/
def hd (k : Str) : Bool := k[0]?.getD false

theorem primrec_hd : Primrec hd := Primrec.option_getD.comp
  (Primrec.list_getElem?.comp .id (.const 0)) (.const false)

/-- A set of finite weight omits a string with a given first letter. -/
theorem exists_notMem {P : Set Str} (h : weight P ≠ ∞) (b : Bool) : ∃ k, k ∉ P ∧ hd k = b := by
  by_contra! hno
  obtain ⟨n, hn⟩ := exists_tail_le h 2
  have h1 := weight_image (f := fun s : Str ↦ b :: s) (fun _ _ h ↦ by simpa using h) (k := 1)
    (fun s ↦ by simp) {s | s.length = n}
  rw [weight_level, one_mul, pow_one] at h1
  have h2 : weight ((fun s : Str ↦ b :: s) '' {s | s.length = n}) ≤ weight (tail P n) := by
    refine weight_mono ?_
    rintro _ ⟨s, hs, rfl⟩
    refine ⟨by_contra fun h ↦ hno _ h (by simp [hd]), ?_⟩
    have : s.length = n := hs
    simp [this]
  rw [h1] at h2
  have h3 := h2.trans hn
  rw [← ENNReal.inv_pow, ENNReal.inv_le_inv] at h3
  norm_num at h3

/-- A stem has extensions with prescribed first letters. -/
theorem exists_reach {φ : List Str → Set Str} (h : ∀ u, weight (φ u) ≠ ∞) (s : List Str)
    (w : Str) : ∃ t, Reach φ s t ∧ t.map hd = s.map hd ++ w := by
  induction w using List.reverseRecOn with
  | nil => exact ⟨s, .refl _ _, by simp⟩
  | append_singleton w b ih =>
    obtain ⟨t, ht, htw⟩ := ih
    obtain ⟨k, hk, rfl⟩ := exists_notMem (h t) b
    exact ⟨t ++ [k], ht.trans (.step hk) fun _ ↦ subset_rfl, by simp [htw]⟩

/-- The stems of the conditions in a generic filter over a model with the reals `𝒩`. -/
structure IsStems (𝒩 : Set (Set ℕ)) (S : Set (List Str)) : Prop where
  directed : ∀ s ∈ S, ∀ t ∈ S, ∃ r ∈ S, s <+: r ∧ t <+: r
  meets : ∀ D : List Str → Prop, Ar 𝒩 D → (∀ s, ∀ φ : List Str → Set Str,
    (∀ u, weight (φ u) ≠ ∞) → ∃ t, Reach φ s t ∧ D t) → ∃ s ∈ S, D s
  bound : ∀ φ : List Str → Set Str, Ar 𝒩 (fun a : List Str × Str ↦ a.2 ∈ φ a.1) →
    (∀ u, weight (φ u) ≠ ∞) → ∃ r ∈ S, ∀ s ∈ S, r <+: s → Reach φ r s

/-- The sequence which is the union of the stems. -/
structure IsLimit (S : Set (List Str)) (g : ℕ → Str) : Prop where
  long : ∀ n, ∃ s ∈ S, n < s.length
  eq : ∀ s ∈ S, ∀ i k, s[i]? = some k → g i = k

namespace IsStems

variable {𝒩 : Set (Set ℕ)} {S : Set (List Str)} (h𝒩 : ArithClosed 𝒩) (h : IsStems 𝒩 S)
include h𝒩 h

theorem exists_limit : ∃ g, IsLimit S g := by
  have hl (n : ℕ) : ∃ s ∈ S, n < s.length := by
    refine h.meets _ (by arith h𝒩) fun s φ hφ ↦ ?_
    obtain ⟨t, ht, htw⟩ := exists_reach hφ s (List.replicate (n + 1) false)
    refine ⟨t, ht, ?_⟩
    have := congrArg List.length htw
    simp only [List.length_map, List.length_append, List.length_replicate] at this
    omega
  choose s hs hsn using hl
  refine ⟨fun n ↦ (s n)[n]'(hsn n), fun n ↦ ⟨s n, hs n, hsn n⟩, fun t ht i k hk ↦ ?_⟩
  obtain ⟨r, -, h1, h2⟩ := h.directed _ (hs i) _ ht
  obtain ⟨h3, h4⟩ := List.getElem?_eq_some_iff.mp hk
  rw [h1.getElem (hsn i), ← h4, h2.getElem h3]

variable {g : ℕ → Str} (hg : IsLimit S g)
include hg

/-- The sequence eventually avoids sets of finite weight which depend on the index. -/
theorem eventually_notMem {P : ℕ → Set Str} (hP : Ar 𝒩 fun p : ℕ × Str ↦ p.2 ∈ P p.1)
    (hw : ∀ n, weight (P n) ≠ ∞) : ∃ m, ∀ n, m ≤ n → g n ∉ P n := by
  obtain ⟨r, hr, hb⟩ := h.bound (fun u ↦ P u.length)
    (hP.comp h𝒩 (f := fun a : List Str × Str ↦ (a.1.length, a.2)) (by arith h𝒩)) fun u ↦ hw _
  refine ⟨r.length, fun n hn ↦ ?_⟩
  obtain ⟨t, ht, htn⟩ := hg.long n
  obtain ⟨s, hs, hrs, hts⟩ := h.directed r hr t ht
  have hsn : n < s.length := htn.trans_le hts.length_le
  have h1 := (hb s hs hrs).2 (s.take n) s[n]
    (List.prefix_of_prefix_length_le hrs (List.take_prefix _ _) (by
      rw [List.length_take]; omega)) (by
        rw [List.take_append_getElem]; exact List.take_prefix _ _)
  simp only [List.length_take, min_eq_left hsn.le] at h1
  rwa [hg.eq s hs n _ (List.getElem?_eq_getElem hsn)]

/-- The lengths of the strings dominate the functions of the ground model. -/
theorem dominates {f : ℕ → ℕ} (hf : Ar 𝒩 fun p : ℕ × ℕ ↦ f p.1 = p.2) :
    ∃ m, ∀ n, m ≤ n → f n < (g n).length := by
  obtain ⟨m, hm⟩ := h.eventually_notMem h𝒩 hg (P := fun n ↦ {k | k.length ≤ f n}) (by
    obtain ⟨Q, hQ, hQi⟩ : ∃ Q : ℕ × ℕ → Prop, Ar 𝒩 Q ∧ ∀ n b, f n = b ↔ Q (n, b) :=
      ⟨_, hf, fun _ _ ↦ Iff.rfl⟩
    have : Ar 𝒩 fun p : ℕ × Str ↦ ∃ b : ℕ, Q (p.1, b) ∧ p.2.length ≤ b := by arith h𝒩 [hQ]
    simp only [← hQi] at this
    exact this.of_iff fun p ↦ by simp) fun n ↦ by
      refine weight_ne_top_of_tail (N := f n + 1) ?_
      have : tail {k : Str | k.length ≤ f n} (f n + 1) = ∅ :=
        Set.eq_empty_iff_forall_notMem.mpr fun k ⟨h1, h2⟩ ↦ by
          have : k.length ≤ f n := h1
          omega
      simp [this, weight]
  exact ⟨m, fun n hn ↦ not_le.mp (hm n hn)⟩

/-- The first letters avoid the nowhere dense sets of the ground model. -/
theorem exists_seg_notMem {T : Set Str} (hT : Ar 𝒩 fun s ↦ s ∈ T)
    (hn : ∀ s, ∃ t, s <+: t ∧ t ∉ T) : ∃ n, seg (fun i ↦ hd (g i)) n ∉ T := by
  have hm : Primrec fun s : List Str ↦ s.map hd := Primrec.list_map .id (primrec_hd.comp .snd)
  obtain ⟨s, hs, hsT⟩ := h.meets (fun s ↦ ¬ s.map hd ∈ T) (by arith h𝒩 [hT, hm]) fun s φ hφ ↦ by
    obtain ⟨_, ⟨w, rfl⟩, ht⟩ := hn (s.map hd)
    obtain ⟨t, hr, htw⟩ := exists_reach hφ s w
    exact ⟨t, hr, htw ▸ ht⟩
  refine ⟨s.length, ?_⟩
  convert hsT using 2
  refine List.ext_getElem (by simp) fun i h1 h2 ↦ ?_
  have hi : i < s.length := by simpa using h1
  simp [seg, hg.eq s hs i _ (List.getElem?_eq_getElem hi)]

/-- The sequence eventually avoids each set of the ground model with at most one string of each
length. -/
theorem eventually_avoids {T : Set Str} (hT : Ar 𝒩 fun s ↦ s ∈ T)
    (hu : ∀ s ∈ T, ∀ t ∈ T, s.length = t.length → s = t) : ∃ m, ∀ n, m ≤ n → g n ∉ T := by
  refine h.eventually_notMem h𝒩 hg (P := fun _ ↦ T) (hT.comp h𝒩 .snd) fun _ ↦ ?_
  have h1 (n : ℕ) : weight {s | s ∈ T ∧ s.length = n} ≤ 2⁻¹ ^ n := by
    by_cases he : ∃ s ∈ T, s.length = n
    · obtain ⟨s, hs, rfl⟩ := he
      have : {t | t ∈ T ∧ t.length = s.length} ⊆ {s} := fun t ht ↦ hu t ht.1 s hs ht.2
      exact (weight_mono this).trans (weight_singleton s).le
    · have : {s | s ∈ T ∧ s.length = n} = ∅ :=
        Set.eq_empty_iff_forall_notMem.mpr fun s hs ↦ he ⟨s, hs⟩
      simp [this, weight]
  have h2 : T ⊆ ⋃ n, {s | s ∈ T ∧ s.length = n} := fun s hs ↦
    Set.mem_iUnion.mpr ⟨s.length, hs, rfl⟩
  refine ne_top_of_le_ne_top ?_ ((weight_mono h2).trans
    ((weight_iUnion_le _).trans (tsum_le_tsum h1)))
  rw [ENNReal.tsum_geometric, ENNReal.one_sub_inv_two, inv_inv]
  exact ENNReal.ofNat_ne_top

end IsStems

end TopologyByExample.Forcing.SummableLaver
