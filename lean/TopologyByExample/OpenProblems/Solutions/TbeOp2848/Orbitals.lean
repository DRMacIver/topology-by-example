/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ2

/-!
# Orbitals and clopen transversals on real subgroups

Convex hulls of integer orbits partition the subgroup into open sets. A cut missing from the
subgroup inside each orbital gives one clopen fundamental domain for the entire action.

This file was written by Codex (OpenAI's AI model, GPT-6.2 Astra) and checked and edited by
Claude (Anthropic's AI model), working under the direction of Lucas Wiman (lucaswiman).
-/

open Set Function

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2848

variable {G : AddSubgroup ℝ} {f : G ≃ₜ G}

private theorem mono_inv (hm : StrictMono f) : StrictMono f.symm := by
  intro x y h
  exact hm.lt_iff_lt.mp (by simpa using h)

private theorem mono_pow (hm : StrictMono f) (n : ℕ) : StrictMono (f ^ n) := by
  induction n with
  | zero => rw [pow_zero]; exact strictMono_id
  | succ n ih =>
    rw [pow_succ]
    exact ih.comp hm

private theorem mono_zpow (hm : StrictMono f) (n : ℤ) : StrictMono (f ^ n) := by
  cases n with
  | ofNat n => simpa using mono_pow hm n
  | negSucc n =>
    rw [zpow_negSucc]
    exact mono_inv (mono_pow hm _)

private theorem orbit_add (m n : ℤ) (x : G) : (f ^ m) ((f ^ n) x) = (f ^ (m + n)) x := by
  rw [zpow_add, Homeomorph.mul_apply]

private def Bracket (f : G ≃ₜ G) (x y : G) : Prop :=
  ∃ m n : ℤ, (f ^ m) x ≤ y ∧ y ≤ (f ^ n) x

private theorem bracket_refl (x : G) : Bracket f x x := ⟨0, 0, by simp⟩

private theorem bracket_symm (hm : StrictMono f) {x y : G}
    (h : Bracket f x y) : Bracket f y x := by
  obtain ⟨m, n, hl, hu⟩ := h
  exact ⟨-n, -m, by simpa [orbit_add] using (mono_zpow hm (-n)).monotone hu,
    by simpa [orbit_add] using (mono_zpow hm (-m)).monotone hl⟩

private theorem bracket_trans (hm : StrictMono f) {x y z : G}
    (h₁ : Bracket f x y) (h₂ : Bracket f y z) : Bracket f x z := by
  obtain ⟨m, n, hl, hu⟩ := h₁
  obtain ⟨i, j, hl', hu'⟩ := h₂
  refine ⟨i + m, j + n, ?_, ?_⟩
  · simpa [orbit_add] using ((mono_zpow hm i).monotone hl).trans hl'
  · simpa [orbit_add] using hu'.trans ((mono_zpow hm j).monotone hu)

private theorem bracket_pow (x : G) (n : ℤ) : Bracket f x ((f ^ n) x) :=
  ⟨n, n, le_rfl, le_rfl⟩

private theorem lt_inv_of_lt (hm : StrictMono f) {u : G} (h : f u < u) : u < f⁻¹ u :=
  hm.lt_iff_lt.mp (by simpa using h)

private theorem inv_lt_of_lt (hm : StrictMono f) {u : G} (h : u < f u) : f⁻¹ u < u :=
  hm.lt_iff_lt.mp (by simpa using h)

private theorem inv_free (hf : ∀ x, f x ≠ x) : ∀ x, f⁻¹ x ≠ x := by
  intro x h
  exact hf x (by simpa using (congrArg f h).symm)

private theorem strict_bracket (hm : StrictMono f) (hf : ∀ x, f x ≠ x) (y : G) :
    ∃ m n : ℤ, (f ^ m) y < y ∧ y < (f ^ n) y := by
  rcases lt_or_gt_of_ne (hf y) with h | h
  · exact ⟨1, -1, by simpa using h, by simpa using lt_inv_of_lt hm h⟩
  · exact ⟨-1, 1, by simpa using inv_lt_of_lt hm h, by simpa using h⟩

private theorem isOpen_bracket (hm : StrictMono f) (hf : ∀ x, f x ≠ x) (x : G) :
    IsOpen {y : G | Bracket f x y} := by
  refine isOpen_iff_forall_mem_open.mpr fun y hy => ?_
  obtain ⟨m, n, hl, hu⟩ := strict_bracket hm hf y
  refine ⟨Subtype.val ⁻¹' Ioo (((f ^ m) y : G) : ℝ) (((f ^ n) y : G) : ℝ), ?_,
    isOpen_Ioo.preimage continuous_subtypeVal, hl, hu⟩
  intro z hz
  exact bracket_trans hm hy ⟨m, n, hz.1.le, hz.2.le⟩

/-- Either the integer iterates of zero bracket the entire group, or an increasing
fixed-point-free homeomorphism has a strictly increasing forward orbit bounded in the real line. -/
public theorem orbital_alternative (G : AddSubgroup ℝ) (f : G ≃ₜ G)
    (hm : StrictMono f) (hf : ∀ x, f x ≠ x) :
    (∀ y : G, ∃ m n : ℤ, (f ^ m) 0 ≤ y ∧ y ≤ (f ^ n) 0) ∨
      ∃ (h : G ≃ₜ G) (u : G), StrictMono h ∧ (∀ x, h x ≠ x) ∧ u < h u ∧
        BddAbove (range (fun n : ℕ => (((h ^ n) u : G) : ℝ))) := by
  classical
  by_cases hall : ∀ y : G, Bracket f 0 y
  · exact Or.inl hall
  right
  obtain ⟨y, hy⟩ := not_forall.mp hall
  have hb : ∃ u b : G, ∀ n : ℤ, (f ^ n) u ≤ b := by
    by_cases h : 0 ≤ y
    · refine ⟨0, y, fun n => le_of_not_gt fun hn => hy ⟨0, n, by simpa using h, hn.le⟩⟩
    · refine ⟨y, 0, fun n => le_of_not_gt fun hn => hy (bracket_symm hm ?_)⟩
      exact ⟨0, n, by simpa using le_of_not_ge h, hn.le⟩
  obtain ⟨u, b, hb⟩ := hb
  rcases lt_or_gt_of_ne (hf u) with hu | hu
  · refine ⟨f⁻¹, u, mono_inv hm, inv_free hf, lt_inv_of_lt hm hu, b, ?_⟩
    rintro _ ⟨n, rfl⟩
    simpa [zpow_neg, inv_pow] using hb (-(n : ℤ))
  · refine ⟨f, u, hm, hf, hu, b, ?_⟩
    rintro _ ⟨n, rfl⟩
    simpa using hb n

private theorem orbital_cuts (hm : StrictMono f) (hf : ∀ x, f x ≠ x)
    (hd : Dense ((G : Set ℝ)ᶜ)) :
    ∃ c : G → ℝ, Continuous c ∧ (∀ x, c x ∉ G) ∧
      (∀ x (n : ℤ), c ((f ^ n) x) = c x) ∧
      ∀ x, (∃ m : ℤ, (((f ^ m) x : G) : ℝ) < c x) ∧
        (∃ n : ℤ, c x < (((f ^ n) x : G) : ℝ)) := by
  classical
  let s : Setoid G := ⟨Bracket f, bracket_refl, bracket_symm hm, bracket_trans hm⟩
  let q := Quotient.mk s
  have hc (b : Quotient s) : ∃ r ∉ G, (∃ m : ℤ, (((f ^ m) b.out : G) : ℝ) < r) ∧
      (∃ n : ℤ, r < (((f ^ n) b.out : G) : ℝ)) := by
    obtain ⟨m, n, hl, hu⟩ := strict_bracket hm hf b.out
    obtain ⟨r, hr, h₁, h₂⟩ := hd.exists_between (show (((f ^ m) b.out : G) : ℝ) <
      (((f ^ n) b.out : G) : ℝ) from hl.trans hu)
    exact ⟨r, hr, ⟨m, h₁⟩, ⟨n, h₂⟩⟩
  choose cut hcut ha hb using hc
  have hq {x y : G} (h : Bracket f x y) : q x = q y := Quotient.sound h
  refine ⟨fun x => cut (q x), continuous_iff_continuousAt.mpr fun x => ?_,
    fun x => hcut (q x), fun x n => congrArg cut (hq (bracket_pow x n)).symm, ?_⟩
  · apply Filter.EventuallyEq.continuousAt (y := cut (q x))
    filter_upwards [(isOpen_bracket hm hf x).mem_nhds (bracket_refl x)] with y hy
    exact congrArg cut (hq hy).symm
  · intro x
    have hx : Bracket f x (q x).out := bracket_symm hm (Quotient.mk_out x (s := s))
    obtain ⟨m, n, hl, hu⟩ := hx
    obtain ⟨i, hi⟩ := ha (q x)
    obtain ⟨j, hj⟩ := hb (q x)
    refine ⟨⟨i + m, ?_⟩, ⟨j + n, ?_⟩⟩
    · have hle := (mono_zpow hm i).monotone hl
      rw [orbit_add] at hle
      exact lt_of_le_of_lt (show (_ : ℝ) ≤ _ from hle) hi
    · have hle := (mono_zpow hm j).monotone hu
      rw [orbit_add] at hle
      exact lt_of_lt_of_le hj (show (_ : ℝ) ≤ _ from hle)

private theorem switch_of_downward {p : ℤ → Prop} (h₁ : ∃ i, p i) (h₂ : ∃ j, ¬ p j)
    (hd : ∀ ⦃i j⦄, i ≤ j → p j → p i) : ∃! k, ¬ (p k ↔ p (k + 1)) := by
  obtain ⟨j, hj⟩ := h₂
  obtain ⟨k, hk, hmax⟩ := Int.exists_greatest_of_bdd
    (P := p) ⟨j, fun i hi => le_of_not_gt fun h => hj (hd h.le hi)⟩ h₁
  have hnext : ¬ p (k + 1) := fun h => by have := hmax _ h; omega
  refine ⟨k, fun h => hnext (h.mp hk), fun i hi => ?_⟩
  rcases lt_trichotomy i k with h | h | h
  · exact (hi ⟨fun _ => hd (by omega) hk, fun _ => hd h.le hk⟩).elim
  · exact h
  · exact (hi ⟨fun hp => (h.not_ge (hmax _ hp)).elim, fun hp => hd (by omega) hp⟩).elim

private theorem unique_switch {p : ℤ → Prop} (h₁ : ∃ i, p i) (h₂ : ∃ j, ¬ p j)
    (hd : (∀ ⦃i j⦄, i ≤ j → p j → p i) ∨ (∀ ⦃i j⦄, i ≤ j → p i → p j)) :
    ∃! k, ¬ (p k ↔ p (k + 1)) := by
  classical
  rcases hd with h | h
  · exact switch_of_downward h₁ h₂ h
  · have hx := switch_of_downward (p := fun i => ¬ p i) h₂
      (h₁.imp fun _ hp => not_not_intro hp) (fun _ _ hij hj hi => hj (h hij hi))
    simpa only [not_iff_not] using hx

private theorem bijective_of_unique_visit {F : Set G}
    (hv : ∀ x : G, ∃! n : ℤ, (f ^ n) x ∈ F) :
    Bijective (fun p : ℤ × F => (f ^ p.1) p.2.val) := by
  constructor
  · rintro ⟨m, a⟩ ⟨n, b⟩ e
    change (f ^ m) a.val = (f ^ n) b.val at e
    have hm : (f ^ (-m)) ((f ^ m) a.val) ∈ F := by simp
    have hn : (f ^ (-n)) ((f ^ m) a.val) ∈ F := by rw [e]; simp
    have hmn := (hv ((f ^ m) a.val)).unique hm hn
    have : m = n := by omega
    subst n
    exact Prod.ext rfl (Subtype.ext ((f ^ m).injective e))
  · intro x
    obtain ⟨n, hn, _⟩ := hv x
    exact ⟨⟨-n, ⟨_, hn⟩⟩, by simp⟩

/-- A dense complement supplies a clopen set meeting every orbit in exactly one point. -/
public theorem exists_clopen_transversal (G : AddSubgroup ℝ) (f : G ≃ₜ G)
    (hm : StrictMono f) (hf : ∀ x, f x ≠ x) (hd : Dense ((G : Set ℝ)ᶜ)) :
    ∃ F : Set G, IsClopen F ∧ Bijective (fun p : ℤ × F => (f ^ p.1) p.2.val) := by
  obtain ⟨c, hc, hg, hi, hbr⟩ := orbital_cuts hm hf hd
  let S : Set G := {x | (x : ℝ) < c x}
  have hS : IsClopen S := by
    constructor
    · convert isClosed_le continuous_subtypeVal hc using 1
      ext x
      change (x : ℝ) < c x ↔ (x : ℝ) ≤ c x
      exact ⟨le_of_lt, fun h => h.lt_of_ne fun he => hg x (he ▸ x.property)⟩
    · exact isOpen_lt continuous_subtypeVal hc
  let F := (S \ (f ⁻¹' S)) ∪ ((f ⁻¹' S) \ S)
  have hpre := hS.preimage f.continuous
  refine ⟨F, (hS.diff hpre).union (hpre.diff hS), bijective_of_unique_visit fun x => ?_⟩
  let a (n : ℤ) : ℝ := (f ^ n) x
  let p (n : ℤ) := a n < c x
  have hstep (n : ℤ) : (f ^ (n + 1)) x = f ((f ^ n) x) := by
    rw [add_comm, zpow_add, zpow_one, Homeomorph.mul_apply]
  have htest (n : ℤ) : (f ^ n) x ∈ F ↔ ¬ (p n ↔ p (n + 1)) := by
    change (_ ∧ ¬ _) ∨ (_ ∧ ¬ _) ↔ _
    simp only [S, mem_preimage, mem_ofPred_eq, ← hstep, hi, p, a]
    tauto
  simp_rw [htest]
  obtain ⟨hl, hu⟩ := hbr x
  apply unique_switch hl (hu.imp fun _ h => not_lt_of_gt h)
  rcases lt_or_gt_of_ne (hf x) with hx | hx
  · right
    have ha : StrictAnti a := strictAnti_int_of_succ_lt fun n => by
      dsimp [a]
      rw [zpow_add, zpow_one, Homeomorph.mul_apply]
      exact mono_zpow hm n hx
    exact fun i j hij hp => lt_of_le_of_lt (ha.antitone hij) hp
  · left
    have ha : StrictMono a := strictMono_int_of_lt_succ fun n => by
      dsimp [a]
      rw [zpow_add, zpow_one, Homeomorph.mul_apply]
      exact mono_zpow hm n hx
    exact fun i j hij hp => lt_of_le_of_lt (ha.monotone hij) hp

end TopologyByExample.OpenProblems.Solutions.TbeOp2848
