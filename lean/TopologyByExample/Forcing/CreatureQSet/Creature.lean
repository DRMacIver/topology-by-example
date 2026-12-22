/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Data.Finset.Card
public import Mathlib.Data.Finset.Range
public import Mathlib.Data.Set.Basic
import Mathlib.Data.Finset.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# Families of sets realising all small patterns

Let `r d p` say that the set with the label `d` contains the point `p`, where the points are the
numbers below `P`. A set `O` of labels is rich outside a finite set `E` of points if every
prescribed behaviour on few points outside `E` occurs in `O`. We show that one of the members of
a finite partition of a rich set of labels contains a rich set, outside a slightly larger set of
points. So the property of being rich outside the points at which all sets with labels in `O`
agree is preserved, with a loss, if we colour the labels, and if we prescribe the behaviour at a
few points.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.Forcing.CreatureQSet

variable {P C n m ρ : ℕ} {r : ℕ → ℕ → Prop} {E E' s : Finset ℕ} {O O' : Set ℕ}

/-- Every pattern on at most `ρ` points below `P` outside `E` occurs in `O`. -/
def RichOff (P : ℕ) (r : ℕ → ℕ → Prop) (ρ : ℕ) (E : Finset ℕ) (O : Set ℕ) : Prop :=
  ∀ s : Finset ℕ, s ⊆ Finset.range P → Disjoint s E → s.card ≤ ρ → ∀ σ : ℕ → Prop,
    ∃ d ∈ O, ∀ p ∈ s, r d p ↔ σ p

open Classical in
/-- The points at which all sets with labels in `O` agree. -/
noncomputable def fixed (P : ℕ) (r : ℕ → ℕ → Prop) (O : Set ℕ) : Finset ℕ :=
  (Finset.range P).filter fun p ↦ ∀ d ∈ O, ∀ d' ∈ O, r d p ↔ r d' p

/-- The set `O` of labels is rich outside its fixed points, and these are few. -/
structure Big (P : ℕ) (r : ℕ → ℕ → Prop) (C m n : ℕ) (O : Set ℕ) : Prop where
  rich : RichOff P r (C ^ n) (fixed P r O) O
  card : (fixed P r O).card + 2 * C ^ n ≤ 2 * m

/-- Membership in the set of fixed points. -/
theorem mem_fixed {p : ℕ} : p ∈ fixed P r O ↔ p < P ∧ ∀ d ∈ O, ∀ d' ∈ O, r d p ↔ r d' p := by
  simp [fixed]

/-- Smaller sets have more fixed points. -/
theorem fixed_mono (h : O' ⊆ O) : fixed P r O ⊆ fixed P r O' := fun _ hp ↦
  mem_fixed.mpr ⟨(mem_fixed.mp hp).1, fun d hd d' hd' ↦ (mem_fixed.mp hp).2 d (h hd) d' (h hd')⟩

/-- Fewer patterns, outside more points, occur in more sets. -/
theorem RichOff.mono {ρ' : ℕ} (h : RichOff P r ρ E O) (hρ : ρ' ≤ ρ) (hE : E ⊆ E') (hO : O ⊆ O') :
    RichOff P r ρ' E' O' := fun s hs hd hc σ ↦ by
  obtain ⟨d, hd, h⟩ := h s hs (Finset.disjoint_of_subset_right hE hd) (hc.trans hρ) σ
  exact ⟨d, hO hd, h⟩

/-- Rich sets are nonempty. -/
theorem RichOff.nonempty (h : RichOff P r ρ E O) : O.Nonempty := by
  obtain ⟨d, hd, -⟩ := h ∅ (Finset.empty_subset _) (Finset.disjoint_empty_left _) (by simp)
    fun _ ↦ True
  exact ⟨d, hd⟩

/-- Points outside `E` are not fixed in a set which is rich outside `E`. -/
theorem RichOff.fixed_subset (h : RichOff P r ρ E O) (hρ : 1 ≤ ρ) : fixed P r O ⊆ E := by
  intro p hp
  obtain ⟨hpP, hp⟩ := mem_fixed.mp hp
  by_contra hpE
  have key (σ : ℕ → Prop) := h {p} (by simpa using hpP) (by simpa using hpE) (by simpa using hρ) σ
  obtain ⟨d, hd, h₁⟩ := key fun _ ↦ True
  obtain ⟨d', hd', h₂⟩ := key fun _ ↦ False
  have h₁ := h₁ p (Finset.mem_singleton_self p)
  have h₂ := h₂ p (Finset.mem_singleton_self p)
  exact h₂.mp ((hp d hd d' hd').mp (h₁.mpr trivial))

/-- Prescribing the behaviour on a set of points keeps richness outside these points. -/
theorem RichOff.prescribe {ρ' : ℕ} (h : RichOff P r ρ E O) (hs : s ⊆ Finset.range P)
    (hc : (s \ E).card + ρ' ≤ ρ) (σ : ℕ → Prop) (hσ : ∀ d ∈ O, ∀ p ∈ s ∩ E, r d p ↔ σ p) :
    RichOff P r ρ' (E ∪ s) {d | d ∈ O ∧ ∀ p ∈ s, r d p ↔ σ p} := by
  classical
  intro t ht htE htc τ
  obtain ⟨htE, hts⟩ := (Finset.disjoint_union_right (s := t)).mp htE
  obtain ⟨d, hd, h⟩ := h (s \ E ∪ t) (Finset.union_subset (Finset.sdiff_subset.trans hs) ht)
    (Finset.disjoint_union_left.mpr ⟨Finset.sdiff_disjoint, htE⟩)
    ((Finset.card_union_le _ _).trans ((Nat.add_le_add_left htc _).trans hc))
    fun p ↦ if p ∈ t then τ p else σ p
  refine ⟨d, ⟨hd, fun p hp ↦ ?_⟩, fun p hp ↦ ?_⟩
  · by_cases hpE : p ∈ E
    · exact hσ d hd p (Finset.mem_inter.mpr ⟨hp, hpE⟩)
    · have := h p (Finset.mem_union_left _ (Finset.mem_sdiff.mpr ⟨hp, hpE⟩))
      rwa [ite_eq_right fun hpt ↦ Finset.disjoint_left.mp hts hpt hp] at this
  · have := h p (Finset.mem_union_right _ hp)
    rwa [ite_eq_left hp] at this

/-- If finitely many sets cover a rich set, one of them contains a rich set, outside more
points. -/
theorem RichOff.colour (c : ℕ) (K : ℕ → Set ℕ) (E : Finset ℕ) (O : Set ℕ)
    (h : RichOff P r ((c + 1) * ρ) E O) (hK : ∀ d ∈ O, ∃ i ≤ c, d ∈ K i) :
    ∃ i ≤ c, ∃ O' ⊆ O ∩ K i, ∃ s ⊆ fixed P r O', s.card ≤ c * ρ ∧
      RichOff P r ρ (E ∪ s) O' := by
  classical
  induction c generalizing E O with
  | zero =>
    refine ⟨0, le_rfl, O, fun d hd ↦ ⟨hd, ?_⟩, ∅, by simp, by simp, by simpa using h⟩
    obtain ⟨i, hi, hd⟩ := hK d hd
    rwa [Nat.le_zero.mp hi] at hd
  | succ c ih =>
    by_cases hr : RichOff P r ρ E (O ∩ K (c + 1))
    · exact ⟨c + 1, le_rfl, _, subset_rfl, ∅, by simp, by simp, by simpa using hr⟩
    unfold RichOff at hr
    push Not at hr
    obtain ⟨t, ht, htE, htc, σ, hσ⟩ := hr
    have hrich := h.prescribe (ρ' := (c + 1) * ρ) ht (by
      have := Finset.card_le_card (Finset.sdiff_subset (s := t) (t := E))
      have : (c + 1 + 1) * ρ = ρ + (c + 1) * ρ := by ring
      omega) σ fun d _ p hp ↦
        (Finset.disjoint_left.mp htE (Finset.mem_inter.mp hp).1 (Finset.mem_inter.mp hp).2).elim
    obtain ⟨i, hi, O', hO', s, hsf, hs, h'⟩ := ih _ _ hrich fun d hd ↦ by
      obtain ⟨i, hi, hdi⟩ := hK d hd.1
      rcases Nat.lt_or_eq_of_le hi with hi | rfl
      · exact ⟨i, by omega, hdi⟩
      · obtain ⟨p, hp, hne⟩ := hσ d ⟨hd.1, hdi⟩
        have := hd.2 p hp
        tauto
    refine ⟨i, by omega, O', fun d hd ↦ ⟨(hO' hd).1.1, (hO' hd).2⟩, t ∪ s, ?_, ?_, ?_⟩
    · refine Finset.union_subset (fun p hp ↦ mem_fixed.mpr
        ⟨Finset.mem_range.mp (ht hp), fun d hd d' hd' ↦ ?_⟩) hsf
      exact ((hO' hd).1.2 p hp).trans ((hO' hd').1.2 p hp).symm
    · have := Finset.card_union_le t s
      have : (c + 1) * ρ = ρ + c * ρ := by ring
      omega
    · rwa [← Finset.union_assoc]

/-- Big sets of labels are nonempty. -/
theorem Big.nonempty (h : Big P r C m n O) : O.Nonempty := h.rich.nonempty

/-- Big sets of labels have few fixed points. -/
theorem Big.card_fixed (h : Big P r C m n O) : (fixed P r O).card ≤ 2 * m := by
  have := h.card
  omega

/-- A set which is rich outside a small set of points is big. -/
theorem RichOff.big (h : RichOff P r (C ^ n) E O) (hC : 0 < C) (hE : E.card + 2 * C ^ n ≤ 2 * m)
    (hEO : ∀ p ∈ E, p < P → p ∈ fixed P r O) : Big P r C m n O := by
  have hs := h.fixed_subset (Nat.pow_pos hC)
  refine ⟨fun s hs hd hc σ ↦ h s hs ?_ hc σ, ?_⟩
  · exact Finset.disjoint_left.mpr fun p hp hpE ↦
      Finset.disjoint_left.mp hd hp (hEO p hpE (Finset.mem_range.mp (hs hp)))
  · have := Finset.card_le_card hs
    omega

/-- The exponent may be decreased. -/
theorem Big.mono {n' : ℕ} (h : Big P r C m n O) (hC : 0 < C) (hn : n' ≤ n) :
    Big P r C m n' O := by
  have hp := Nat.pow_le_pow_right hC hn
  have := h.card
  exact ⟨h.rich.mono hp (Finset.Subset.refl _) subset_rfl, by omega⟩

/-- **Colouring labels.** If a big set of labels is covered by at most `C` sets, then one of them
contains a big set, with the exponent decreased by one. -/
theorem Big.colour (h : Big P r C m (n + 1) O) (K : ℕ → Set ℕ) (hK : ∀ d ∈ O, ∃ i < C, d ∈ K i) :
    ∃ i < C, ∃ O' ⊆ O ∩ K i, Big P r C m n O' := by
  classical
  obtain ⟨d, hd⟩ := h.nonempty
  obtain ⟨i, hi, -⟩ := hK d hd
  obtain ⟨c, rfl⟩ : ∃ c, C = c + 1 := ⟨C - 1, by omega⟩
  have hpos : 0 < (c + 1) ^ n := Nat.pow_pos (by omega)
  have hpow : (c + 1) ^ (n + 1) = (c + 1) * (c + 1) ^ n := by ring
  have hcard := h.card
  obtain ⟨i, hi, O', hO', s, hsf, hs, hr⟩ := RichOff.colour c K (fixed P r O) O (hpow ▸ h.rich)
    fun d hd ↦ by
      obtain ⟨i, hi, h⟩ := hK d hd
      exact ⟨i, by omega, h⟩
  have hc' : (c + 1) * (c + 1) ^ n = c * (c + 1) ^ n + (c + 1) ^ n := by ring
  refine ⟨i, by omega, O', hO', hr.big (by omega) ?_ fun p hp _ ↦ ?_⟩
  · have := Finset.card_union_le (fixed P r O) s
    rw [hpow, hc'] at hcard
    have : (c + 1) ^ n ≤ (c + 1) * (c + 1) ^ n := Nat.le_mul_of_pos_left _ (by omega)
    omega
  · rcases Finset.mem_union.mp hp with hp | hp
    · exact fixed_mono (fun d hd ↦ (hO' hd).1) hp
    · exact hsf hp

/-- **Prescribing points.** The behaviour on at most `C ^ n` points may be prescribed in a big set
of labels, with the exponent decreased by one, if it agrees with the one at the fixed points. -/
theorem Big.prescribe (h : Big P r C m (n + 1) O) (hC : 2 ≤ C) (hs : s ⊆ Finset.range P)
    (hc : s.card ≤ C ^ n) (σ : ℕ → Prop) (hσ : ∀ d ∈ O, ∀ p ∈ s ∩ fixed P r O, r d p ↔ σ p) :
    Big P r C m n {d | d ∈ O ∧ ∀ p ∈ s, r d p ↔ σ p} := by
  classical
  have hpow : C ^ (n + 1) = C * C ^ n := by ring
  have hle := Nat.mul_le_mul_right (C ^ n) hC
  have hcard := h.card
  have hsd := Finset.card_le_card (Finset.sdiff_subset (s := s) (t := fixed P r O))
  refine (h.rich.prescribe (ρ' := C ^ n) hs (by omega) σ hσ).big (by omega) ?_ fun p hp _ ↦ ?_
  · have := Finset.card_union_le (fixed P r O) s
    omega
  · rcases Finset.mem_union.mp hp with hp | hp
    · exact fixed_mono (O := O) (O' := {d | d ∈ O ∧ ∀ p ∈ s, r d p ↔ σ p}) (fun _ hd ↦ hd.1) hp
    · exact mem_fixed.mpr ⟨Finset.mem_range.mp (hs hp), fun d hd d' hd' ↦
        (hd.2 p hp).trans (hd'.2 p hp).symm⟩

/-- A label can be removed from a big set of labels. -/
theorem Big.remove {P C m n : ℕ} {r : ℕ → ℕ → Prop} {O A : Set ℕ} (h : Big P r C m (n + 1) O)
    (hC : 2 ≤ C) (hP : 2 * m < P) (hA : A.Subsingleton) :
    ∃ O' ⊆ O, Big P r C m n O' ∧ ∀ d ∈ O', d ∉ A := by
  classical
  obtain ⟨i, -, O', hO', hb⟩ := h.colour (fun i ↦ if i = 0 then {d | d ∉ A} else A) fun d _ ↦ by
    by_cases hd : d ∈ A
    exacts [⟨1, by omega, by simpa using hd⟩, ⟨0, by omega, by simpa using hd⟩]
  refine ⟨O', fun d hd ↦ (hO' hd).1, hb, fun d hd hdA ↦ ?_⟩
  by_cases hi : i = 0
  · have := (hO' hd).2
    simp only [hi, ite_true] at this
    exact this hdA
  · have hs {d} (hd : d ∈ O') : d ∈ A := by
      have := (hO' hd).2
      simpa only [ite_eq_right hi] using this
    have he : fixed P r O' = Finset.range P := Finset.ext fun p ↦ by
      rw [mem_fixed, Finset.mem_range, and_iff_left_iff_imp]
      exact fun _ d hd d' hd' ↦ by rw [hA (hs hd) (hs hd')]
    have := hb.card_fixed
    rw [he, Finset.card_range] at this
    omega

end TopologyByExample.Forcing.CreatureQSet
