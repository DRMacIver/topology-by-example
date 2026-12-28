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

If a sequence of closed sets of the submodel covers almost every point, then it
covers every point passing the light sets of strings of that submodel.

This file was written by Claude (Anthropic's AI model) and refactored by Codex
(OpenAI's AI model) working under the direction of David R. MacIver.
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

/-- **A sequence of closed sets which covers almost all points covers each random point.** -/
theorem exists_body_of_ae (h𝒩 : ArithClosed 𝒩) (hTA : Ar 𝒩 fun p : ℕ × Str ↦ p.2 ∈ T p.1)
    (hT : ∀ l, Closed (T l)) (hx : ∀ᵐ x ∂bits, ∃ l, x ∈ body (T l))
    (hy : ∀ F : Set Str, (Ar 𝒩 fun s ↦ s ∈ F) → weight F ≠ ∞ → Passes y F) :
    ∃ l, y ∈ body (T l) := by
  classical
  by_contra! hcon
  let U (l : ℕ) : Set Str := {s | ∃ i, i < l ∧ s ∈ T i}
  have hUc (l) : Closed (U l) := fun s t hst ⟨i, hi, ht⟩ ↦ ⟨i, hi, hT i s t hst ht⟩
  have hyU (l) : y ∉ body (U l) := fun h ↦ by
    choose i hi hs using h
    -- one closed set contains arbitrarily long initial segments
    obtain ⟨j, hj⟩ := Finite.exists_infinite_fiber fun n ↦ (⟨i n, hi n⟩ : Fin l)
    refine hcon j fun n ↦ ?_
    have hinf := Set.infinite_coe_iff.mp hj
    obtain ⟨n', hn', hle⟩ := hinf.exists_gt n
    have h1 : i n' = j := congrArg Fin.val hn'
    exact hT _ _ _ (seg_prefix y hle.le) (h1 ▸ hs n')
  have hUA : Ar 𝒩 fun p : ℕ × Str ↦ p.2 ∈ U p.1 := by
    obtain ⟨Q, hQ, h⟩ : ∃ Q : ℕ × Str → Prop, Ar 𝒩 Q ∧ ∀ i s, s ∈ T i ↔ Q (i, s) :=
      ⟨_, hTA, fun _ _ ↦ Iff.rfl⟩
    simp only [U, Set.mem_ofPred_eq, h]
    arith h𝒩 [hQ]
  -- finitely many of the sets cover almost everything
  let G (p : ℕ × ℕ) : Prop := ∀ n c : ℕ, count (· ∈ U p.2) n = c →
    2 ^ p.1 * 2 ^ n ≤ 2 ^ p.1 * c + 2 ^ n
  have hG (p) (h : G p) : bits (body (U p.2))ᶜ ≤ 2⁻¹ ^ p.1 := by
    have h1 : 1 - 2⁻¹ ^ p.1 ≤ bits.real (body (U p.2)) := by
      refine ge_of_tendsto' (tendsto_count (hUc p.2)) fun n ↦ ?_
      have h2 : (2 : ℝ) ^ p.1 * 2 ^ n ≤ 2 ^ p.1 * count (· ∈ U p.2) n + 2 ^ n := by
        exact_mod_cast h n _ rfl
      rw [le_div_iff₀ (by positivity), sub_mul, one_mul, inv_pow]
      have h3 : (0 : ℝ) < 2 ^ p.1 := by positivity
      refine le_of_mul_le_mul_left ?_ h3
      rw [mul_sub, ← mul_assoc, mul_inv_cancel₀ h3.ne']
      linarith
    have h4 := probReal_compl_eq_one_sub (μ := bits) (measurableSet_body (U p.2))
    rw [← ofReal_measureReal (measure_ne_top _ _), h4]
    refine (ENNReal.ofReal_le_ofReal (show _ ≤ (2⁻¹ : ℝ) ^ p.1 by linarith)).trans ?_
    rw [ENNReal.ofReal_pow (by norm_num), ENNReal.ofReal_inv_of_pos two_pos, ENNReal.ofReal_ofNat]
  have hGe (j : ℕ) : ∃ l, G (j, l) := by
    have hmono : Monotone fun l ↦ body (U l) := fun a b hab x hx n ↦
      let ⟨i, hi, h⟩ := hx n
      ⟨i, hi.trans_le hab, h⟩
    have h1 := tendsto_measure_iUnion_atTop (μ := bits) hmono
    have h2 : bits (⋃ l, body (U l)) = 1 := by
      rw [← prob_compl_eq_zero_iff (.iUnion fun l ↦ measurableSet_body _)]
      have h3 : (⋃ l, body (U l))ᶜ ⊆ {x | ¬ ∃ l, x ∈ body (T l)} := by
        rintro x hx' ⟨l, hl⟩
        exact hx' (Set.mem_iUnion.mpr ⟨l + 1, fun n ↦ ⟨l, l.lt_succ_self, hl n⟩⟩)
      exact measure_mono_null h3 (ae_iff.mp hx)
    rw [h2] at h1
    have h3 : Tendsto (fun l ↦ bits.real (body (U l))) atTop (𝓝 1) := by
      exact (ENNReal.tendsto_toReal ENNReal.one_ne_top).comp h1
    obtain ⟨l, hl⟩ := (h3.eventually_const_lt
      (show (1 : ℝ) - 2⁻¹ ^ j < 1 from sub_lt_self _ (by positivity))).exists
    refine ⟨l, ?_⟩
    rintro n _ rfl
    have h4 := hl.le.trans (body_le (U l) n)
    rw [le_div_iff₀ (by positivity), sub_mul, one_mul, inv_pow] at h4
    have h3 : (0 : ℝ) < 2 ^ j := by positivity
    have h5 := mul_le_mul_of_nonneg_left h4 h3.le
    rw [mul_sub, ← mul_assoc, mul_inv_cancel₀ h3.ne'] at h5
    have h6 : (2 : ℝ) ^ j * 2 ^ n ≤ 2 ^ j * count (· ∈ U l) n + 2 ^ n := by linarith
    exact_mod_cast h6
  have hGA : Ar 𝒩 G := by
    have h1 := ar_count h𝒩 (α := ℕ × ℕ) (D := fun p s ↦ s ∈ U p.1) (hUA.comp h𝒩
      (f := fun q : (ℕ × ℕ) × Str ↦ (q.1.1, q.2)) (by arith h𝒩)) (L := fun p ↦ p.2) .snd
    have h2 : Ar 𝒩 fun q : ((ℕ × ℕ) × ℕ) × ℕ ↦ count (· ∈ U q.1.1.2) q.1.2 = q.2 :=
      h1.comp h𝒩 (f := fun q : ((ℕ × ℕ) × ℕ) × ℕ ↦ ((q.1.1.2, q.1.2), q.2)) (by arith h𝒩)
    arith h𝒩 [h2, Primrec.nat_mul, primrec_two_pow]
  let F (m : ℕ) : Set Str := {t | ∃ l, G (m, l) ∧ (∀ l', l' < l → ¬ G (m, l')) ∧ t ∈ exits (U l)}
  have hF (m : ℕ) : F m = exits (U (Nat.find (hGe m))) := by
    ext t
    constructor
    · rintro ⟨l, h1, h2, h3⟩
      rwa [(Nat.find_eq_iff (hGe m)).mpr ⟨h1, h2⟩]
    · exact fun h ↦ ⟨_, Nat.find_spec (hGe m), fun l' h' ↦ Nat.find_min (hGe m) h', h⟩
  have hFw (m : ℕ) : weight (F m) ≤ 2⁻¹ ^ m := hF m ▸
    (weight_exits _).trans (hG _ (Nat.find_spec (hGe m)))
  have hFA : Ar 𝒩 fun s ↦ s ∈ {s | ∃ i m : ℕ, i ≤ m ∧ s ∈ F m} := by
    obtain ⟨Q, hQ, h⟩ : ∃ Q : ℕ × Str → Prop, Ar 𝒩 Q ∧ ∀ i s, s ∈ U i ↔ Q (i, s) :=
      ⟨_, hUA, fun _ _ ↦ Iff.rfl⟩
    simp only [F, exits, Set.mem_ofPred_eq, h]
    arith h𝒩 [hQ, hGA]
  obtain ⟨n, hn⟩ := hy _ hFA (weight_diagonal_ne_top fun _ m ↦ hFw m)
  obtain ⟨k, hk⟩ := exists_exit (hyU (Nat.find (hGe n)))
  rw [← hF] at hk
  have h1 := le_length hk (hFw n)
  rw [length_seg] at h1
  exact hn k h1 ⟨n, n, le_rfl, hk⟩

end TopologyByExample.MeasuredTrees
