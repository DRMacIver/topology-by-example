/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Spaces.KirchSpace
public import TopologyByExample.Spaces.GolombSpace

/-!
# Distinguishing points by intersections of closures

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample

namespace ArithProgSpace

variable {X : Type*} [TopologicalSpace X] {M : ModulusSet}

private def traps (x y : X) (A : Set X) :=
  ∃ U ∈ 𝓝 x, ∃ V ∈ 𝓝 y, closure U ∩ closure V ⊆ A

private theorem pull {x y : X} {A : Set X} (e : X ≃ₜ X) (h : traps (e x) (e y) A) :
    traps x y (e ⁻¹' A) := by
  obtain ⟨U, hU, V, hV, h⟩ := h
  refine ⟨_, e.continuous.continuousAt.preimage_mem_nhds hU, _,
    e.continuous.continuousAt.preimage_mem_nhds hV, ?_⟩
  rw [← e.preimage_closure, ← e.preimage_closure]
  exact preimage_mono h

private def dominates (x y z : X) := ∀ A, traps x y A → traps x z A

private theorem push {x y z : X} (e : X ≃ₜ X) (h : dominates x y z) :
    dominates (e x) (e y) (e z) := by
  intro A hA
  have ht := h _ (pull e hA)
  have ht' : traps (e.symm (e x)) (e.symm (e z)) (e ⁻¹' A) := by simpa using ht
  have he : e.symm ⁻¹' (e ⁻¹' A) = A := by ext; simp
  simpa only [he] using pull e.symm ht'

private def first (M : ModulusSet) := (mk 1 one_pos : ArithProgSpace M)
private def second (M : ModulusSet) := (mk 2 two_pos : ArithProgSpace M)
private def third (M : ModulusSet) := (mk 3 (by decide) : ArithProgSpace M)

private theorem closure_mod {x y : ArithProgSpace M} {a t : ℕ}
    (ht : M.Mem t) (hc : Nat.Coprime t x.val) (hd : t ∣ a) (hx : x ∈ closure (prog a y)) :
    x.val ≡ y.val [MOD t] := by
  obtain ⟨z, hz, hz'⟩ := (mem_closure_iff_nhds_basis' (hasBasis_nhds x)).1 hx t ⟨ht, hc⟩
  exact (mem_prog.mp hz).symm.trans ((mem_prog.mp hz').of_dvd hd)

private theorem forces_coprime {x z : ArithProgSpace M} {t k d m : ℕ}
    (hk : ∀ p : ℕ, p.Prime → p ∣ m → M.Mem (p ^ k) ∧ p ^ k ∣ t ∧ z.val < p ^ k)
    (hz : 1 < z.val) (hx : x ∈ closure (prog t (first M))) (hx' : x ∈ closure (prog t z))
    (hd : Nat.Coprime d x.val) : Nat.Coprime d m := by
  refine Nat.coprime_of_dvd fun p hp hpd hpm ↦ ?_
  obtain ⟨ht, ht', hlt⟩ := hk p hp hpm
  have hc := (Nat.Coprime.coprime_dvd_left hpd hd).pow_left k
  have he : 1 ≡ z.val [MOD p ^ k] :=
    (closure_mod ht hc ht' hx).symm.trans (closure_mod ht hc ht' hx')
  rw [Nat.ModEq, Nat.mod_eq_of_lt (hz.trans hlt), Nat.mod_eq_of_lt hlt] at he
  exact hz.ne he

private theorem dominates_of_moduli {y z : ArithProgSpace M} (hz : 1 < z.val)
    (h : ∀ m, M.Mem m → Nat.Coprime m y.val → ∃ t k r : ℕ, M.Mem t ∧ Nat.Coprime t z.val ∧
      (∀ p : ℕ, p.Prime → p ∣ r → M.Mem (p ^ k) ∧ p ^ k ∣ t ∧ z.val < p ^ k) ∧
      ∀ d w, Nat.Coprime d w → Nat.Coprime d r → w ≡ y.val [MOD Nat.gcd d m]) :
    dominates (first M) y z := by
  rintro A ⟨U, hu, V, hv, hA⟩
  obtain ⟨m, ⟨hm, hy⟩, hmV⟩ := (hasBasis_nhds y).mem_iff.1 hv
  obtain ⟨t, k, r, ht, htz, hk, hr⟩ := h m hm hy
  refine ⟨U ∩ prog t (first M), inter_mem hu ((hasBasis_nhds _).mem_of_mem
    ⟨ht, Nat.coprime_one_right _⟩), prog t z, (hasBasis_nhds _).mem_of_mem ⟨ht, htz⟩, ?_⟩
  rintro x ⟨hx, hx'⟩
  refine hA ⟨closure_mono inter_subset_left hx, closure_mono hmV ?_⟩
  refine (mem_closure_iff_nhds_basis' (hasBasis_nhds x)).2 fun d ⟨hd, hdx⟩ ↦ ?_
  have hc := forces_coprime hk hz (closure_mono inter_subset_right hx) hx' hdx
  obtain ⟨w, hw, hw', hw''⟩ := exists_pos_modEq_modEq (M.pos hd) (M.pos hm) (hr d x.val hdx hc)
  exact ⟨mk w hw, hw', hw''⟩

private theorem detected {z y : ArithProgSpace M} (h : dominates (third M) y z)
    {k : ℕ} (hk : M.Mem (3 ^ k)) (hy : Nat.Coprime 3 y.val) :
    (if 3 ∣ z.val then 2 else z.val) ≡ y.val [MOD 3 ^ k] := by
  have ht := h (closure (prog (3 ^ k) y))
    ⟨univ, univ_mem, _, (hasBasis_nhds y).mem_of_mem ⟨hk, hy.pow_left k⟩, inter_subset_right⟩
  obtain ⟨U, hu, V, hv, hA⟩ := ht
  obtain ⟨a, ⟨ha, ha3⟩, haU⟩ := (hasBasis_nhds (third M)).mem_iff.1 hu
  obtain ⟨b, ⟨hb, hbz⟩, hbV⟩ := (hasBasis_nhds z).mem_iff.1 hv
  let r := if 3 ∣ z.val then 2 else z.val
  have hr : Nat.Coprime 3 r := by
    dsimp [r]
    split
    · decide
    · exact Nat.prime_three.coprime_iff_not_dvd.2 ‹_›
  obtain ⟨j, t, ht3, rfl⟩ := Nat.exists_eq_pow_mul_and_not_dvd (M.pos hb).ne' 3 (by decide)
  have htc := Nat.prime_three.coprime_iff_not_dvd.2 ht3
  have hcop : Nat.Coprime (a * t) (3 ^ (k + j)) :=
    (Nat.Coprime.mul_right ha3.symm htc).symm.pow_right _
  have hat : 0 < a * t :=
    Nat.mul_pos (M.pos ha) (Nat.pos_of_ne_zero (fun he ↦ ht3 (he ▸ dvd_zero _)))
  obtain ⟨w, hw, hw0, hwr⟩ := exists_pos_modEq_modEq (u := 0) (v := r) hat
    (show 0 < 3 ^ (k + j) by positivity) (by simp [hcop.gcd_eq_one, Nat.ModEq, Nat.mod_one])
  have hd := Nat.modEq_zero_iff_dvd.mp hw0
  have hwj : w ≡ z.val [MOD 3 ^ j] := by
    by_cases hz : 3 ∣ z.val
    · have hj : j = 0 := by
        by_contra hj
        exact (Nat.prime_three.coprime_iff_not_dvd.mp
          (hbz.coprime_dvd_right hz).symm) ((dvd_pow_self 3 hj).trans (dvd_mul_right _ _))
      simp [hj, Nat.ModEq, Nat.mod_one]
    · simpa [r, hz] using hwr.of_dvd (pow_dvd_pow 3 (Nat.le_add_left j k))
  have hwV : mk w hw ∈ closure V := by
    apply closure_mono hbV
    refine (mem_closure_iff_nhds_basis' (hasBasis_nhds _)).2 fun d ⟨hd', hdw⟩ ↦ ?_
    have htd : Nat.Coprime d t := hdw.coprime_dvd_right ((dvd_mul_left t a).trans hd)
    have hc : w ≡ z.val [MOD Nat.gcd d (3 ^ j * t)] := by
      rw [Nat.Coprime.gcd_mul_right_cancel_right _ htd.symm]
      exact hwj.of_dvd (Nat.gcd_dvd_right _ _)
    obtain ⟨v, hv, hv', hv''⟩ := exists_pos_modEq_modEq (M.pos hd') (M.pos hb) hc
    exact ⟨mk v hv, hv', hv''⟩
  have hwU : mk w hw ∈ closure U :=
    closure_mono haU (mem_closure_prog_of_dvd (M.pos ha) _ ((dvd_mul_right a t).trans hd))
  have hwk := hwr.of_dvd (pow_dvd_pow 3 (Nat.le_add_right k j))
  exact hwk.symm.trans (closure_mod (x := mk w hw) hk
    ((coprime_iff_of_modEq hwk).mpr (hr.pow_left k))
    dvd_rfl (hA ⟨hwU, hwV⟩))

private theorem golomb_dominates {y z : GolombSpace} (hz : 1 < z.val)
    (h : ∀ m, Nat.Coprime m y.val → Nat.Coprime m z.val) :
    dominates (first golombModuli) y z := by
  apply dominates_of_moduli hz
  intro m hm hy
  refine ⟨m ^ z.val, z.val, m, pow_pos (golombModuli.pos hm) _, (h m hy).pow_left _, ?_, ?_⟩
  · intro p hp hpm
    exact ⟨pow_pos hp.pos _, pow_dvd_pow_of_dvd hpm _,
      Nat.lt_two_pow_self.trans_le (Nat.pow_le_pow_left hp.two_le _)⟩
  · intro d w _ hc
    simp [hc.gcd_eq_one, Nat.ModEq, Nat.mod_one]

/-- The Golomb space is not homogeneous. -/
theorem _root_.TopologyByExample.GolombSpace.not_homogeneous : ¬ HomogeneousSpace GolombSpace := by
  intro h
  obtain ⟨e, he⟩ := h.out (first golombModuli) (third golombModuli)
  let y := e.symm (first golombModuli)
  have hey : e y = first golombModuli := e.apply_symm_apply _
  have hy : 1 < y.val := by
    have hn : y.val ≠ 1 := by
      intro hn
      have h' : y = first golombModuli := val_injective hn
      rw [h', he] at hey
      exact absurd (congrArg val hey) (by decide)
    have := val_pos y
    omega
  let z : GolombSpace := mk (y.val ^ 2) (by positivity)
  have hz : y.val < z.val := by simp only [z, val_mk]; nlinarith
  have hd := push e (golomb_dominates (y := y) (hy.trans hz) fun _ hc ↦ hc.pow_right 2)
  rw [he, hey] at hd
  have hlt : (e z).val < 3 ^ (e z).val :=
    Nat.lt_two_pow_self.trans_le (Nat.pow_le_pow_left (by decide) _)
  have h1 : 1 < 3 ^ (e z).val := lt_of_le_of_lt (val_pos _) hlt
  have heq := detected hd (k := (e z).val) (show 0 < 3 ^ (e z).val by positivity) (by decide)
  change _ ≡ 1 [MOD 3 ^ (e z).val] at heq
  have h2 : 2 < 3 ^ (e z).val :=
    lt_of_lt_of_le (show 2 < 3 ^ 1 by decide) (Nat.pow_le_pow_right (by decide) (val_pos _))
  rw [Nat.ModEq, Nat.mod_eq_of_lt (show (if 3 ∣ (e z).val then 2 else (e z).val) < _ by
    split <;> assumption), Nat.mod_eq_of_lt h1] at heq
  split at heq
  · contradiction
  · exact hz.ne (congrArg val (e.injective (hey.trans (val_injective heq).symm)))

private theorem kirch_dominates (y : KirchSpace) :
    dominates (first kirchModuli) y (second kirchModuli) := by
  apply dominates_of_moduli (by decide)
  intro m hm hy
  change Squarefree m at hm
  let g := Nat.gcd m 2
  let t := m / g
  have hgt : g * t = m := Nat.mul_div_cancel' (Nat.gcd_dvd_left m 2)
  have ht : t ∣ m := hgt ▸ dvd_mul_left _ _
  have ht2 : Nat.Coprime t 2 := coprime_div_gcd_of_squarefree hm 2
  refine ⟨t, 1, t, hm.squarefree_of_dvd ht, ht2, ?_, ?_⟩
  · intro p hp hpt
    rw [pow_one]
    refine ⟨kirchModuli.prime_mem hp, hpt, ?_⟩
    have hne : p ≠ 2 := by
      rintro rfl
      exact Nat.prime_two.coprime_iff_not_dvd.mp ht2.symm hpt
    change 2 < p
    have := hp.two_le
    omega
  · intro d w hd hc
    rw [← hgt, Nat.Coprime.gcd_mul_right_cancel_right _ hc.symm]
    have h2 : Nat.gcd d g ∣ 2 := (Nat.gcd_dvd_right d g).trans (Nat.gcd_dvd_right m 2)
    rcases (Nat.dvd_prime Nat.prime_two).mp h2 with h1 | he
    · simp [h1, Nat.ModEq, Nat.mod_one]
    have hwd := hd.coprime_dvd_left (show 2 ∣ d by rw [← he]; exact Nat.gcd_dvd_left _ _)
    have hyt := hy.coprime_dvd_left (show 2 ∣ m by
      rw [← he]; exact (Nat.gcd_dvd_right d g).trans (Nat.gcd_dvd_left m 2))
    have := Nat.prime_two.coprime_iff_not_dvd.mp hwd
    have := Nat.prime_two.coprime_iff_not_dvd.mp hyt
    rw [he, Nat.ModEq]
    omega

/-- The Kirch space is not homogeneous. -/
theorem _root_.TopologyByExample.KirchSpace.not_homogeneous : ¬ HomogeneousSpace KirchSpace := by
  intro h
  obtain ⟨e, he⟩ := h.out (first kirchModuli) (third kirchModuli)
  have h' (y : KirchSpace) : dominates (third kirchModuli) y (e (second kirchModuli)) := by
    simpa only [he, e.apply_symm_apply] using push e (kirch_dominates (e.symm y))
  have hk : kirchModuli.Mem (3 ^ 1) := by rw [pow_one]; exact kirchModuli.prime_mem Nat.prime_three
  have h1 := detected (h' (first kirchModuli)) hk (by decide)
  have h2 := detected (h' (second kirchModuli)) hk (by decide)
  exact absurd (h1.symm.trans h2) (by decide)

end ArithProgSpace

end TopologyByExample
