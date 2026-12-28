/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.MeasuredTrees.GoodPoint
public import TopologyByExample.Forcing.MeasuredTrees.Readers

/-!
# The closed event of avoiding a family of tests

Each value decided by a cone excludes a light set of prefixes of the point.
On any positive cone the decided value is unique. This bounds the weight
excluded by all decisions there, uniformly in the reading condition.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.MeasuredTrees.Rows

open Forcing Forcing.TransitiveModel Forcing.PartitionTight Forcing.RandomGuess
open SplittingTrees (str num str_num primrec_str)
open Filter Topology Encodable
open scoped ENNReal

variable {V : Set ZFSet.{u}} [TransitiveModel V] {N θ p : ZFSet.{u}}
  {M : CTM.{u}} {hV : M.carrier ⊆ V} {y : ℕ → Bool}
  (K : Rows N (measured hV))

/-- None of the strings decided above this node is a prefix of the point. -/
def guard (p : ZFSet.{u}) (c k : ℕ) (t v : Str) :=
  ∀ e < c, ∀ m ≥ k, ∀ a, K.Decides p t e m a → ∀ s ∈ listSet a, ¬ s <+: v

theorem closed_guard (p : ZFSet.{u}) (c k : ℕ) : Closed₂ (K.guard p c k) := by
  rintro t v h t' v' ht hv _ e he m hm a ⟨r, hr, h1, h2⟩ s hs hsv
  exact h e he m hm a ⟨r, hr, h1, fun _ h' ↦ h2 _ (ht.trans h')⟩ s hs (hsv.trans hv)

private theorem light_guard (hp : p ∈ (measured hV).P) (c k : ℕ) :
    Light (K.guard p c k) (mass p) (c * (2 * (2⁻¹ : ℝ) ^ k)) := by
  intro t ht
  have hw := (tree_cone hp (show t ∈ tree p from ht)).1
  let T (e m) := {s | ∃ a, K.Decides p t e m a ∧ s ∈ listSet a}
  have hT (e m) : weight (T e m) ≤ 2⁻¹ ^ m := by
    by_cases h : ∃ a, K.Decides p t e m a
    · obtain ⟨a, r, hr, ha, hat⟩ := h
      refine (weight_mono ?_).trans (K.small ha)
      rintro s ⟨b, ⟨d, hd, hb, ht'⟩, hs⟩
      obtain rfl := zfNat_injective (K.uniq ⟨_, hw.mem_left, hat.le hp ht hr,
        ht'.le hp ht hd⟩ ha hb)
      exact hs
    have he : T e m = ∅ := Set.eq_empty_of_forall_notMem fun _ ⟨a, ha, _⟩ ↦ h ⟨_, ha⟩
    simp [he, weight]
  refine ⟨⋃ e : Fin c, ⋃ n, T e.val (n + k), ?_, fun v hv ↦ ?_⟩
  · refine (weight_iUnion_le _).trans (le_trans (b := ∑' _ : Fin c, (2 : ℝ≥0∞) * 2⁻¹ ^ k)
      (tsum_le_tsum fun e ↦ (weight_iUnion_le _).trans ?_) ?_)
    · refine (tsum_le_tsum fun n ↦ hT e.val (n + k)).trans_eq ?_
      simp_rw [pow_add, ENNReal.tsum_mul_right, ENNReal.tsum_geometric,
        ENNReal.one_sub_inv_two, inv_inv]
    rw [tsum_fintype, Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul,
      ENNReal.ofReal_mul (by positivity), ENNReal.ofReal_mul (by positivity),
      ENNReal.ofReal_pow (by positivity), ENNReal.ofReal_inv_of_pos two_pos,
      ENNReal.ofReal_ofNat, ENNReal.ofReal_natCast]
  unfold guard at hv
  push Not at hv
  obtain ⟨e, he, m, hm, a, ha, s, hs, ht⟩ := hv
  exact ⟨_, Set.mem_iUnion.mpr ⟨⟨e, he⟩, Set.mem_iUnion.mpr
    ⟨m - k, a, by rwa [Nat.sub_add_cancel hm], hs⟩⟩, ht⟩

/-- A late starting place works at a large fraction of the corresponding reader. -/
theorem exists_guard (h : ArithModel V θ N) (hp : (measured hV).P ∈ N)
    {r : ℕ → ZFSet.{u}} (hr : ∀ i, r i ∈ (measured hV).P)
    {R : ZFSet.{u} → ZFSet.{u} → Prop} (hR : ∀ i j, BDef N fun ρ ↦ R (ρ i) (ρ j))
    (he : ∀ i, ∀ p ∈ (measured hV).P, R (zfNat i) p ↔ p = r i)
    (hy : ∀ S : Set Str, (Ar (reals N) fun s ↦ s ∈ S) → weight S ≠ ⊤ → Passes y S)
    (c k : ℕ) :
    ∃ i, (Ar (reals N) fun p : Str × Str ↦ K.guard (r i) c i p.1 p.2) ∧
      ∀ n, mass (r i) [] ≤ seen (K.guard (r i) c i) (mass (r i)) (seg y n) +
        2⁻¹ ^ k * mass (r i) [] := by
  have hA := h.arithClosed
  have hne := h.nonempty
  have h1 {i : ℕ} {G : ZFSet.{u} → Prop} :
      (∃ p ∈ (measured hV).P, R (zfNat i) p ∧ G p) ↔ G (r i) := by
    exact ⟨fun ⟨p, hp, h, hg⟩ ↦ (he _ _ hp).mp h ▸ hg,
      fun hg ↦ ⟨_, hr i, (he _ _ (hr i)).mpr rfl, hg⟩⟩
  have hM := ar_two h (R := fun i j ↦ ∃ p ∈ (measured hV).P, R i p ∧ j ∈ p)
    (by bdef hne [hR _ _])
  have hA' := ArR.sequence hA (C := fun i ↦ nums (r i)) (hM.of_iff fun _ ↦ h1)
    fun i ↦ ((mem_measured hV).mp (hr i)).2.2
  obtain ⟨B, hB, eB⟩ := K.bounded_decides h hp
  have h2 := ar_of_bdef h (R := fun i t e m a ↦ ∃ p ∈ (measured hV).P, R i p ∧ B p t e m a)
    (by bdef hne [hR _ _, hB _ _ _ _ _])
  obtain ⟨Z, hZ, eZ⟩ : ∃ Z : ℕ × ℕ × ℕ × ℕ × ℕ → Prop, Ar (reals N) Z ∧
      ∀ i t e m a, K.Decides (r i) t e m a ↔ ∃ j, str j = t ∧ Z (i, j, e, m, a) := by
    refine ⟨_, h2, fun i t e m a ↦ ?_⟩
    simp only [h1, eB _ (hr _)]
    exact ⟨fun h ↦ ⟨_, str_num t, by rwa [str_num]⟩, fun ⟨_, e, h⟩ ↦ e ▸ h⟩
  have hf : Ar (reals N) fun p : ℕ × Str × Str ↦ K.guard (r p.1) c p.1 p.2.1 p.2.2 := by
    simp only [guard, eZ]
    simp only [listSet, Set.mem_ofPred_eq]
    arith hA [hZ, primrec_str]
  have hl := eventually_large_at hA (A := fun i ↦ mass (r i)) hA'
    (fun i ↦ ((mem_measured hV).mp (hr i)).2.nearlyFair.toIsMass)
    (fun i ↦ ((mem_measured hV).mp (hr i)).2.pos) (F := fun i ↦ K.guard (r i) c i)
    hf (fun _ ↦ K.closed_guard _ _ _) (e := fun i ↦ c * (2 * (2⁻¹ : ℝ) ^ i))
    (fun _ ↦ by positivity) (by
      intro ε hε
      have h0 := ((tendsto_pow_atTop_nhds_zero_of_lt_one (by norm_num : (0 : ℝ) ≤ 2⁻¹)
        (by norm_num)).const_mul 2).const_mul (c : ℝ)
      obtain ⟨L, hL⟩ := (h0.eventually_lt_const (by simpa using hε)).exists
      exact ⟨L, fun n ↦ by
        simp only [pow_add, ← mul_assoc]
        exact mul_le_mul_of_nonneg_right (by simpa [mul_assoc] using hL.le) (by positivity)⟩)
    (fun i ↦ K.light_guard (hr i) c i) hy k
  obtain ⟨i, hi⟩ := hl.exists
  exact ⟨i, hf.comp hA (f := fun p : Str × Str ↦ (i, p)) (by arith hA), hi⟩

end TopologyByExample.MeasuredTrees.Rows
