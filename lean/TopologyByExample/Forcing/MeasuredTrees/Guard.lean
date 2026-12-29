/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.MeasuredTrees.Decisions
public import TopologyByExample.Forcing.MeasuredTrees.GoodPoint

/-!
# The closed event of avoiding a family of tests

Each value decided by a cone excludes a light set of prefixes of the point.
Each code may have a prescribed set of such strings. This bounds the weight
excluded by all decisions there, uniformly in the reading condition.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.MeasuredTrees.Rows

open Forcing Forcing.TransitiveModel Forcing.PartitionTight Forcing.RandomGuess
open Filter Topology Encodable
open scoped ENNReal

variable {V : Set ZFSet.{u}} [TransitiveModel V] {N θ p : ZFSet.{u}}
  {M : CTM.{u}} {hV : M.carrier ⊆ V} {y : ℕ → Bool}
  {S : ℕ → ℕ → Prop} (K : Rows N (measured hV) S) (A : ℕ → Set Str)

/-- None of the strings decided above this node is a prefix of the point. -/
def mask (p : ZFSet.{u}) (c k : ℕ) (t v : Str) :=
  ∀ e < c, ∀ m ≥ k, ∀ a, K.Decides p t e m a → ∀ s ∈ A a, ¬ s <+: v

theorem closed_mask (p : ZFSet.{u}) (c k : ℕ) : Closed₂ (K.mask A p c k) := by
  rintro t v h t' v' ht hv _ e he m hm a ⟨r, hr, h1, h2⟩ s hs hsv
  exact h e he m hm a ⟨r, hr, h1, fun _ h' ↦ h2 _ (ht.trans h')⟩ s hs (hsv.trans hv)

variable (hs : ∀ m a, S m a → weight (A a) ≤ 2⁻¹ ^ m)

include hs in
private theorem light_mask (hp : p ∈ (measured hV).P) (c k : ℕ) :
    Light (K.mask A p c k) (mass p) (c * (2 * (2⁻¹ : ℝ) ^ k)) := by
  intro t ht
  have hw := (tree_cone hp (show t ∈ tree p from ht)).1
  let T (e m) := {s | ∃ a, K.Decides p t e m a ∧ s ∈ A a}
  have hT (e m) : weight (T e m) ≤ 2⁻¹ ^ m := by
    by_cases h : ∃ a, K.Decides p t e m a
    · obtain ⟨a, r, hr, ha, hat⟩ := h
      refine (weight_mono ?_).trans (hs _ _ (K.small ha))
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
  unfold mask at hv
  push Not at hv
  obtain ⟨e, he, m, hm, a, ha, s, hs, ht⟩ := hv
  exact ⟨_, Set.mem_iUnion.mpr ⟨⟨e, he⟩, Set.mem_iUnion.mpr
    ⟨m - k, a, by rwa [Nat.sub_add_cancel hm], hs⟩⟩, ht⟩

include hs in
/-- All sufficiently late starting places work at a large fraction of the corresponding reader. -/
theorem eventually_mask (ha : Ar (reals N) fun p : ℕ × Str ↦ p.2 ∈ A p.1)
    (h : ArithModel V θ N) (hp : (measured hV).P ∈ N)
    {r : ℕ → ZFSet.{u}} (hr : ∀ i, r i ∈ (measured hV).P)
    {R : ZFSet.{u} → ZFSet.{u} → Prop} (hR : ∀ i j, BDef N fun ρ ↦ R (ρ i) (ρ j))
    (he : ∀ i, ∀ p ∈ (measured hV).P, R (zfNat i) p ↔ p = r i)
    (hy : ∀ S : Set Str, (Ar (reals N) fun s ↦ s ∈ S) → weight S ≠ ⊤ → Passes y S)
    (c k : ℕ) :
    ∀ᶠ i in atTop, (Ar (reals N) fun p : Str × Str ↦ K.mask A (r i) c i p.1 p.2) ∧
      ∀ n, mass (r i) [] ≤ seen (K.mask A (r i) c i) (mass (r i)) (seg y n) +
        2⁻¹ ^ k * mass (r i) [] := by
  have hA := h.arithClosed
  obtain ⟨hA', hd⟩ := K.ar_sequence h hp hr hR he
  obtain ⟨Z, hZ, eZ⟩ : ∃ Z, Ar (reals N) Z ∧ ∀ i t e m a,
      K.Decides (r i) t e m a ↔ Z (i, t, e, m, a) :=
    ⟨_, hd, fun _ _ _ _ _ ↦ Iff.rfl⟩
  obtain ⟨Y, hY, eY⟩ : ∃ Y, Ar (reals N) Y ∧ ∀ a s, s ∈ A a ↔ Y (a, s) :=
    ⟨_, ha, fun _ _ ↦ Iff.rfl⟩
  have hf : Ar (reals N) fun p : ℕ × Str × Str ↦ K.mask A (r p.1) c p.1 p.2.1 p.2.2 := by
    simp only [mask, eZ, eY]
    arith hA [hZ, hY]
  have hl := eventually_large_at hA (A := fun i ↦ mass (r i)) hA'
    (fun i ↦ ((mem_measured hV).mp (hr i)).2.nearlyFair.toIsMass)
    (fun i ↦ ((mem_measured hV).mp (hr i)).2.pos) (F := fun i ↦ K.mask A (r i) c i)
    hf (fun _ ↦ K.closed_mask A _ _ _) (e := fun i ↦ c * (2 * (2⁻¹ : ℝ) ^ i))
    (fun _ ↦ by positivity) (by
      intro ε hε
      have h0 := ((tendsto_pow_atTop_nhds_zero_of_lt_one (by norm_num : (0 : ℝ) ≤ 2⁻¹)
        (by norm_num)).const_mul 2).const_mul (c : ℝ)
      obtain ⟨L, hL⟩ := (h0.eventually_lt_const (by simpa using hε)).exists
      exact ⟨L, fun n ↦ by
        simp only [pow_add, ← mul_assoc]
        exact mul_le_mul_of_nonneg_right (by simpa [mul_assoc] using hL.le) (by positivity)⟩)
    (fun i ↦ K.light_mask A hs (hr i) c i) hy k
  exact hl.mono fun i hi ↦ ⟨hf.comp hA (f := fun p : Str × Str ↦ (i, p)) (by arith hA), hi⟩

/-- A mask for values that encode a finite list of strings. -/
abbrev guard (K : Rows N (measured hV)) := K.mask listSet

theorem closed_guard (K : Rows N (measured hV)) (p : ZFSet.{u}) (c k : ℕ) :
    Closed₂ (K.guard p c k) := K.closed_mask listSet p c k

/-- A late starting place works at a large fraction of the corresponding reader. -/
theorem exists_guard (K : Rows N (measured hV))
    (h : ArithModel V θ N) (hp : (measured hV).P ∈ N)
    {r : ℕ → ZFSet.{u}} (hr : ∀ i, r i ∈ (measured hV).P)
    {R : ZFSet.{u} → ZFSet.{u} → Prop} (hR : ∀ i j, BDef N fun ρ ↦ R (ρ i) (ρ j))
    (he : ∀ i, ∀ p ∈ (measured hV).P, R (zfNat i) p ↔ p = r i)
    (hy : ∀ S : Set Str, (Ar (reals N) fun s ↦ s ∈ S) → weight S ≠ ⊤ → Passes y S)
    (c k : ℕ) :
    ∃ i, (Ar (reals N) fun p : Str × Str ↦ K.guard (r i) c i p.1 p.2) ∧
      ∀ n, mass (r i) [] ≤ seen (K.guard (r i) c i) (mass (r i)) (seg y n) +
        2⁻¹ ^ k * mass (r i) [] := by
  have ha := h.arithClosed
  exact (K.eventually_mask listSet (fun _ _ h ↦ h)
    (by simp only [listSet, Set.mem_ofPred_eq]; arith ha) h hp hr hR he hy c k).exists

end TopologyByExample.MeasuredTrees.Rows
