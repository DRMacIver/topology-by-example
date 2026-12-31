/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.HitSystems.Weighted.Atoms

/-!
# A finite limiting mass beyond a prescribed ordinal

For a sequence of masses take a compact test nearly maximizing the mass captured along a
free ultrafilter. Approximation on this one compact test then gives a single mass retaining
more than half of a prescribed positive lower bound on every compact test which eventually
carries that much weight.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.SubOstaszewski.Weighted

open TransitiveModel PPointLimit TreePoset FarRelationRows Filter

variable {V : Set ZFSet.{u}} [TransitiveModel V] {T η d c : ZFSet.{u}} {f : ℕ → ZFSet.{u}}

theorem empty_code : (∅ : ZFSet.{u}) ∈ codes V :=
  mem_codes.mpr ⟨ZFSet.empty_subset _, by simp⟩

theorem union_code (hd : d ∈ codes V) (hc : c ∈ codes V) : d ∪ c ∈ codes V := by
  obtain ⟨hd, hd'⟩ := mem_codes.mp hd
  obtain ⟨hc, hc'⟩ := mem_codes.mp hc
  exact mem_codes.mpr ⟨fun _ hz ↦ (ZFSet.mem_union.mp hz).elim (hd ·) (hc ·),
    (hd'.union hc').subset fun _ hz ↦ ZFSet.mem_union.mp hz⟩

theorem cov_union (V : Set ZFSet.{u}) [TransitiveModel V] (T d c x : ZFSet.{u}) :
    Cov V T (d ∪ c) x ↔ Cov V T d x ∨ Cov V T c x := by
  constructor
  · rintro ⟨a, ha, n, hn, h, hax⟩
    exact (ZFSet.mem_union.mp h).imp (fun h ↦ ⟨a, ha, n, hn, h, hax⟩)
      (fun h ↦ ⟨a, ha, n, hn, h, hax⟩)
  · exact fun h ↦ h.elim (fun h ↦ h.mono fun _ hz ↦ ZFSet.mem_union.mpr (.inl hz))
      (fun h ↦ h.mono fun _ hz ↦ ZFSet.mem_union.mpr (.inr hz))

theorem prob_union {F : ZFSet.{u}} (hF : F ∈ masses V) (T d c : ZFSet.{u}) :
    prob F (Cov V T (d ∪ c)) + prob F (fun x ↦ Cov V T d x ∧ Cov V T c x) =
      prob F (Cov V T d) + prob F (Cov V T c) := by
  simp_rw [prob_sum hF]
  rw [← Finset.sum_add_distrib, ← Finset.sum_add_distrib]
  refine Finset.sum_congr rfl fun z _ ↦ ?_
  by_cases hd : Cov V T d (fst z) <;> by_cases hc : Cov V T c (fst z) <;>
    simp [cov_union, hd, hc]

/-- Maximize the eventual mass of a compact test to within the reciprocal of `m`. -/
private theorem exists_maximal (T : ZFSet.{u}) (hf : ∀ i, f i ∈ masses V)
    {m : ℕ} (hm : 0 < m) :
    ∃ d ∈ codes V, ∀ c ∈ codes V, ∀ᶠ i in hyperfilter ℕ,
      prob (f i) (Cov V T c) ≤ prob (f i) (fun x ↦ Cov V T d x ∧ Cov V T c x) + 1 / m := by
  classical
  have hm' : (0 : ℝ) < m := by exact_mod_cast hm
  let A (j : ℕ) := ∃ c ∈ codes V, ∀ᶠ i in hyperfilter ℕ, (j : ℝ) / m ≤ prob (f i) (Cov V T c)
  have h0 : A 0 := ⟨_, empty_code, Eventually.of_forall fun i ↦ by
    simpa using prob_nonneg (f i) (Cov V T ∅)⟩
  have hbound (j) (hj : A j) : j ≤ m := by
    obtain ⟨c, -, h⟩ := hj
    obtain ⟨i, hi⟩ := h.exists
    have := (div_le_iff₀ hm').mp (hi.trans (prob_le_one (hf i) _))
    rw [one_mul] at this
    exact_mod_cast this
  let s := (Finset.range (m + 1)).filter A
  have hs : s.Nonempty := ⟨0, Finset.mem_filter.mpr ⟨Finset.mem_range.mpr (Nat.succ_pos _), h0⟩⟩
  let j := s.max' hs
  obtain ⟨d, hd, hlo⟩ := (show A j from (Finset.mem_filter.mp (s.max'_mem hs)).2)
  refine ⟨d, hd, fun c hc ↦ ?_⟩
  have hhi : ∀ᶠ i in hyperfilter ℕ, prob (f i) (Cov V T (d ∪ c)) < ((j + 1 : ℕ) : ℝ) / m := by
    by_contra! hno
    have hj : A (j + 1) := ⟨_, union_code hd hc, by simpa using hno⟩
    have : j + 1 ≤ j := Finset.le_max' s _ (Finset.mem_filter.mpr
      ⟨Finset.mem_range.mpr (Nat.lt_succ_of_le (hbound _ hj)), hj⟩)
    omega
  refine (hlo.and hhi).mono fun i ⟨hl, hh⟩ ↦ ?_
  rw [Nat.cast_add, Nat.cast_one, add_div] at hh
  linarith [prob_union (hf i) T d c]

/-- A single finite mass above the ordinal preserves half the lower bound on every compact
test eventually carrying more than the specified fraction of the entries. -/
theorem exists_tree_mass (h : IsDenseSystemIn V T) (hη : η ∈ aleph1In V) (k : ℕ)
    (f : ℕ → ZFSet.{u}) (hf : ∀ i, f i ∈ masses V)
    (hmiss : ∀ x ∈ η, ∀ᶠ i in Filter.atTop, ∀ y ∈ support (f i), ¬ Nb T x (zfNat 0) y) :
    ∃ G ∈ masses V, (∀ x ∈ support G, x ∉ η) ∧ ∀ c ∈ codes V,
      (∀ᶠ i in Filter.atTop, ¬ Light V (k + 1) T c (f i)) → ¬ Light V (2 * (k + 1)) T c G := by
  let m := 4 * (k + 1)
  have hm : 0 < m := by unfold m; omega
  obtain ⟨d, hd, hu⟩ := exists_maximal T hf hm
  have hB (x) (_ : x ∈ aleph1In V) (hx : x ∈ η) :
      ∃ n : ℕ, ∀ᶠ i in hyperfilter ℕ, ∀ y ∈ support (f i), ¬ Nb T x (zfNat n) y :=
    ⟨0, Nat.hyperfilter_le_atTop (hmiss x hx)⟩
  obtain ⟨G, hG, hGs, hGm⟩ := exists_approx h hd hf hη (B := (· ∈ η)) (ZFSet.mem_irrefl _) hB
    (show (0 : ℝ) < 1 / m by positivity)
  refine ⟨G, hG, hGs, fun c hc hev hg ↦ ?_⟩
  have hcl (x) (hx : x ∈ aleph1In V) (hn : ¬ Cov V T c x) :
      ∃ n : ℕ, ∀ y, Nb T x (zfNat n) y → ¬ Cov V T c y := by
    obtain ⟨n, hn⟩ := h.exists_nb_disjoint (h.cpt_cov (mem_codes.mp hc).2) hx hn
    exact ⟨n, fun y hy hcy ↦ hn y hcy hy⟩
  obtain ⟨i, hi, hi', hi''⟩ :=
    ((hu c hc).and ((hGm _ hcl).and (Eventually.filter_mono Nat.hyperfilter_le_atTop hev))).exists
  rw [light_iff_prob hG (by omega)] at hg
  refine hi'' ((light_iff_prob (hf i) (by omega)).mpr ?_)
  have he : 1 / ((2 * (k + 1) : ℕ) : ℝ) + 1 / (m : ℝ) + 1 / (m : ℝ) =
      1 / ((k + 1 : ℕ) : ℝ) := by
    unfold m
    push_cast
    field_simp
    ring
  linarith

end TopologyByExample.Forcing.SubOstaszewski.Weighted
