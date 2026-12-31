/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RandomGuess.Submodel
public import TopologyByExample.Forcing.TrivialMiller.Counting

/-!
# Random points and sequences of closed sets

If the uncovered measures decay geometrically, a random point belongs to
all sufficiently late closed sets of the sequence.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model)
working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.MeasuredTrees

open MeasureTheory Filter Encodable Topology
open Forcing Forcing.TransitiveModel Forcing.PartitionTight Forcing.RandomGuess
open Forcing.TrivialMiller FairBits
open scoped ENNReal

variable {𝒩 : Set (Set ℕ)} {T : ℕ → Set Str} {U : Set Str} {y : ℕ → Bool}

/-- The strings which leave the set `U` at their last term. -/
private def exits (U : Set Str) : Set Str := {t | t ∉ U ∧ ∀ s : Str, s <+: t → s ≠ t → s ∈ U}

private theorem weight_exits (U : Set Str) : weight (exits U) ≤ bits (body U)ᶜ := by
  have h1 : weight (exits U) = ∑' t : exits U, bits (cyl t) := by
    rw [weight, ← tsum_subtype]
    refine tsum_congr fun t ↦ ?_
    have h := bits_cyl t.val
    rw [← ofReal_measureReal (measure_ne_top _ _), h, ENNReal.ofReal_pow (by norm_num),
      ENNReal.ofReal_inv_of_pos two_pos, ENNReal.ofReal_ofNat]
  rw [h1, ← measure_iUnion]
  · refine measure_mono (Set.iUnion_subset fun t x hx hxU ↦ t.prop.1 ?_)
    exact mem_cyl.mp hx ▸ hxU _
  · intro s t hst
    refine Set.disjoint_left.mpr fun x hs ht ↦ hst (Subtype.ext ?_)
    have hs := mem_cyl.mp hs
    have ht := mem_cyl.mp ht
    by_contra hne
    rcases le_total s.val.length t.val.length with h | h
    · exact s.prop.1 (t.prop.2 _ (by rw [← hs, ← ht]; exact seg_prefix x h) hne)
    · exact t.prop.1 (s.prop.2 _ (by
        rw [← hs, ← ht]
        exact seg_prefix x h) (Ne.symm hne))
  · exact fun t ↦ measurableSet_cyl _

private theorem exists_exit (hy : y ∉ body U) : ∃ k, seg y k ∈ exits U := by
  classical
  have h : ∃ k, seg y k ∉ U := not_forall.mp hy
  refine ⟨Nat.find h, Nat.find_spec h, fun s hs hne ↦ ?_⟩
  have h1 := eq_seg hs
  rw [h1]
  refine not_not.mp (Nat.find_min h ?_)
  have h2 := hs.length_le
  rw [length_seg] at h2
  refine h2.lt_of_ne fun h3 ↦ hne ?_
  rw [h1, h3]

/-- A random point belongs to every sufficiently late set in an arithmetic
sequence with summably small complements. -/
theorem eventually_body (h : ArithClosed 𝒩) (ht : Ar 𝒩 fun p : ℕ × Str ↦ p.2 ∈ T p.1)
    (hs : ∀ n, bits (body (T n))ᶜ ≤ 2⁻¹ ^ n)
    (hy : ∀ F : Set Str, (Ar 𝒩 fun s ↦ s ∈ F) → weight F ≠ ∞ → Passes y F) :
    ∃ k, ∀ n ≥ k, y ∈ body (T n) := by
  have hw (n) := (weight_exits (T n)).trans (hs n)
  have ha : Ar 𝒩 fun s ↦ s ∈ {s | ∃ i m : ℕ, i ≤ m ∧ s ∈ exits (T m)} := by
    obtain ⟨Q, hQ, e⟩ : ∃ Q : ℕ × Str → Prop, Ar 𝒩 Q ∧ ∀ i s, s ∈ T i ↔ Q (i, s) :=
      ⟨_, ht, fun _ _ ↦ Iff.rfl⟩
    simp only [exits, Set.mem_ofPred_eq, e]
    arith h [hQ]
  obtain ⟨k, hk⟩ := hy _ ha (weight_diagonal_ne_top fun _ m ↦ hw m)
  refine ⟨k, fun n hn ↦ ?_⟩
  by_contra hu
  obtain ⟨l, hl⟩ := exists_exit hu
  have h1 := le_length hl (hw n)
  rw [length_seg] at h1
  exact hk l (hn.trans h1) ⟨n, n, le_rfl, hl⟩

end TopologyByExample.MeasuredTrees
