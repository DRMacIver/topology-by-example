/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.MeasuredQSet.Density
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Data.Fintype.EquivFin
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# Small families in which all small patterns have the expected share

A greedy choice gives `2 ^ k` words of length `k` over an alphabet with `16 ^ D` letters such that
two of them agree at fewer than `k / D` places. A label consists of a place `i < k` and a set of
letters. The set of numbers with this label contains the numbers whose word has one of these
letters at the place `i`. If the words of the numbers in `s` have different letters at the place
`i`, then the sets with the labels `(i, u)` give all patterns on `s` exactly the same share. This
fails at few places only.

The number of labels is `k * 2 ^ 16 ^ D`, where `D` does not depend on the number `2 ^ k` of
points.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.Forcing.MeasuredQSet

/-- The number of functions with given values on a set. -/
private theorem card_prescribed {α β : Type} [Fintype α] [DecidableEq α] [Fintype β]
    (A : Finset α) (w : α → β) [DecidablePred fun v : α → β ↦ ∀ a ∈ A, v a = w a] :
    (Finset.univ.filter fun v : α → β ↦ ∀ a ∈ A, v a = w a).card =
      Fintype.card β ^ (Fintype.card α - A.card) := by
  classical
  have : (Finset.univ.filter fun v : α → β ↦ ∀ a ∈ A, v a = w a) =
      Fintype.piFinset fun a ↦ if a ∈ A then {w a} else Finset.univ := by
    ext v
    simp only [Finset.mem_filter, Finset.mem_univ, true_and, Fintype.mem_piFinset]
    refine forall_congr' fun a ↦ ?_
    by_cases h : a ∈ A <;> simp [h]
  rw [this, Fintype.card_piFinset, ← Finset.card_compl,
    ← Finset.prod_mul_prod_compl A]
  rw [Finset.prod_congr rfl fun a ha ↦ by rw [ite_eq_left ha, Finset.card_singleton],
    Finset.prod_const_one, one_mul,
    Finset.prod_congr rfl fun a ha ↦ by rw [ite_eq_right (Finset.mem_compl.mp ha)],
    Finset.prod_const, Finset.card_univ]

/-- Words over an alphabet with `16 ^ D` letters which agree at few places. -/
private theorem exists_code {k D : ℕ} (hk : 0 < k) (n : ℕ) (hn : n ≤ 2 ^ k) :
    ∃ h : ℕ → Fin k → Fin (16 ^ D), ∀ x < n, ∀ y < n, x ≠ y →
      D * (Finset.univ.filter fun i ↦ h x i = h y i).card < k := by
  classical
  induction n with
  | zero => exact ⟨fun _ _ ↦ ⟨0, Nat.pow_pos (by norm_num)⟩, fun x hx ↦ absurd hx (by omega)⟩
  | succ n ih =>
    obtain ⟨h, hh⟩ := ih (by omega)
    let 𝒜 := (Finset.univ : Finset (Finset (Fin k))).filter fun A ↦ k ≤ D * A.card
    let B := (Finset.range n ×ˢ 𝒜).biUnion fun q ↦
      Finset.univ.filter fun v : Fin k → Fin (16 ^ D) ↦ ∀ i ∈ q.2, v i = h q.1 i
    have hB : 4 ^ k * B.card ≤ (16 ^ D) ^ k := by
      have h1 (q) (hq : q ∈ Finset.range n ×ˢ 𝒜) : 16 ^ k *
          (Finset.univ.filter fun v : Fin k → Fin (16 ^ D) ↦ ∀ i ∈ q.2, v i = h q.1 i).card ≤
            (16 ^ D) ^ k := by
        have hA := (Finset.mem_filter.mp (Finset.mem_product.mp hq).2).2
        have hAk : q.2.card ≤ k := by simpa using Finset.card_le_univ q.2
        rw [card_prescribed, Fintype.card_fin, Fintype.card_fin]
        calc _ ≤ 16 ^ (D * q.2.card) * (16 ^ D) ^ (k - q.2.card) :=
              Nat.mul_le_mul_right _ (Nat.pow_le_pow_right (by norm_num) hA)
          _ = _ := by rw [pow_mul, ← pow_add, Nat.add_sub_cancel' hAk]
      have h2 : 16 ^ k * B.card ≤ 4 ^ k * (16 ^ D) ^ k := by
        calc _ ≤ 16 ^ k * ∑ q ∈ Finset.range n ×ˢ 𝒜, _ :=
              Nat.mul_le_mul_left _ Finset.card_biUnion_le
          _ ≤ (Finset.range n ×ˢ 𝒜).card * (16 ^ D) ^ k := by
              rw [Finset.mul_sum, ← smul_eq_mul]
              exact Finset.sum_le_card_nsmul _ _ _ h1
          _ ≤ (2 ^ k * 2 ^ k) * (16 ^ D) ^ k := by
              refine Nat.mul_le_mul_right _ ?_
              rw [Finset.card_product, Finset.card_range]
              refine Nat.mul_le_mul (by omega) ((Finset.card_le_univ 𝒜).trans ?_)
              rw [Fintype.card_finset, Fintype.card_fin]
          _ = _ := by rw [← mul_pow]; norm_num
      refine Nat.le_of_mul_le_mul_left ?_ (Nat.pow_pos (n := k) (by norm_num : 0 < 4))
      rwa [← mul_assoc, ← mul_pow]
    obtain ⟨v, hv⟩ : ∃ v, v ∉ B := by
      by_contra hne
      push Not at hne
      rw [Finset.eq_univ_iff_forall.mpr hne, Finset.card_univ, Fintype.card_fun,
        Fintype.card_fin, Fintype.card_fin] at hB
      have h1 : 1 < 4 ^ k := Nat.one_lt_pow hk.ne' (by norm_num)
      have h2 : 0 < (16 ^ D) ^ k := by positivity
      nlinarith
    have hv' (x : ℕ) (hx : x < n) :
        D * (Finset.univ.filter fun i ↦ v i = h x i).card < k := by
      by_contra hc
      refine hv (Finset.mem_biUnion.mpr ⟨(x, Finset.univ.filter fun i ↦ v i = h x i),
        Finset.mem_product.mpr ⟨Finset.mem_range.mpr hx, Finset.mem_filter.mpr
          ⟨Finset.mem_univ _, not_lt.mp hc⟩⟩, Finset.mem_filter.mpr ⟨Finset.mem_univ _,
            fun i hi ↦ (Finset.mem_filter.mp hi).2⟩⟩)
    refine ⟨fun x ↦ if x = n then v else h x, fun x hx y hy hxy ↦ ?_⟩
    by_cases hxn : x = n
    · have hyn : y ≠ n := fun h ↦ hxy (hxn.trans h.symm)
      simp only [ite_eq_left hxn, ite_eq_right hyn]
      exact hv' y (by omega)
    · by_cases hyn : y = n
      · simp only [ite_eq_right hxn, ite_eq_left hyn, eq_comm (a := h x _)]
        exact hv' x (by omega)
      · simp only [ite_eq_right hxn, ite_eq_right hyn]
        exact hh x (by omega) y (by omega) hxy

/-- **Families with uniform patterns.** There are `k * 2 ^ 16 ^ D` sets of numbers below `2 ^ k` in
which every pattern on at most `M` numbers has nearly the expected share, if `D` is large in
comparison with `M`. -/
theorem exists_uniform {k M D j : ℕ} (hk : 0 < k) (hM : 0 < M)
    (hD : 2 ^ M * M ^ 2 * 2 ^ (j + 6) ≤ D) :
    ∃ r : ℕ → ℕ → Prop, Uniform (2 ^ k) (k * 2 ^ 16 ^ D) M j r := by
  classical
  obtain ⟨h, hh⟩ := exists_code (D := D) hk (2 ^ k) le_rfl
  let Q := 16 ^ D
  let T := Fin k × (Fin Q → Bool)
  have hT : Fintype.card T = k * 2 ^ Q := by simp [T]
  let e : T ≃ Fin (k * 2 ^ Q) := Fintype.equivFinOfCardEq hT
  let r (d p : ℕ) : Prop := ∃ hd : d < k * 2 ^ Q, (e.symm ⟨d, hd⟩).2 (h p (e.symm ⟨d, hd⟩).1) = true
  have main (s : Finset ℕ) (hs : s ⊆ Finset.range (2 ^ k)) (hc : s.card ≤ M) (σ : ℕ → Prop) :
      ∃ a b c : ℕ, a + b = k ∧ c ≤ b * 2 ^ Q ∧ 2 ^ (j + 6) * (2 ^ s.card * b) ≤ k ∧
        2 ^ s.card * (sel r s σ (Finset.range (k * 2 ^ Q))).card =
          a * 2 ^ Q + 2 ^ s.card * c := by
    let G (i : Fin k) : Finset (Fin Q → Bool) :=
      Finset.univ.filter fun g ↦ ∀ p ∈ s, g (h p i) = true ↔ σ p
    let I := Finset.univ.filter fun i : Fin k ↦ Set.InjOn (h · i) s
    have hcount : (sel r s σ (Finset.range (k * 2 ^ Q))).card = ∑ i, (G i).card := by
      rw [← Finset.card_sigma]
      symm
      refine Finset.card_bij (fun q _ ↦ (e (q.1, q.2) : ℕ)) (fun q hq ↦ ?_) (fun q _ q' _ hqq ↦ ?_)
        fun d hd ↦ ?_
      · have hq := (Finset.mem_filter.mp (Finset.mem_sigma.mp hq).2).2
        refine mem_sel.mpr ⟨Finset.mem_range.mpr (e _).isLt, fun p hp ↦ (Iff.trans ?_ (hq p hp))⟩
        have he : e.symm ⟨e (q.1, q.2), (e (q.1, q.2)).isLt⟩ = (q.1, q.2) := e.symm_apply_apply _
        exact ⟨fun ⟨_, h⟩ ↦ by rwa [he] at h, fun h ↦ ⟨(e (q.1, q.2)).isLt, by rwa [he]⟩⟩
      · have := Prod.ext_iff.mp (e.injective (Fin.ext hqq))
        exact Sigma.ext this.1 (heq_of_eq this.2)
      · obtain ⟨hd, h'⟩ := mem_sel.mp hd
        have hd := Finset.mem_range.mp hd
        refine ⟨⟨(e.symm ⟨d, hd⟩).1, (e.symm ⟨d, hd⟩).2⟩, Finset.mem_sigma.mpr
          ⟨Finset.mem_univ _, Finset.mem_filter.mpr ⟨Finset.mem_univ _, fun p hp ↦
            Iff.trans ⟨fun h ↦ ⟨hd, h⟩, fun ⟨_, h⟩ ↦ h⟩ (h' p hp)⟩⟩, ?_⟩
        simp
    have hgood (i) (hi : i ∈ I) : 2 ^ s.card * (G i).card = 2 ^ Q := by
      have hi := (Finset.mem_filter.mp hi).2
      have hG : G i = Finset.univ.filter fun g : Fin Q → Bool ↦ ∀ z ∈ s.image (h · i),
          g z = decide (∃ p ∈ s, h p i = z ∧ σ p) := by
        refine Finset.filter_congr fun g _ ↦ ⟨fun h' z hz ↦ ?_, fun h' p hp ↦ ?_⟩
        · obtain ⟨p, hp, rfl⟩ := Finset.mem_image.mp hz
          rw [Bool.eq_iff_iff, h' p hp, decide_eq_true_iff]
          exact ⟨fun h ↦ ⟨p, hp, rfl, h⟩, fun ⟨q, hq, hqp, h⟩ ↦ hi hq hp hqp ▸ h⟩
        · rw [h' _ (Finset.mem_image_of_mem _ hp), decide_eq_true_iff]
          exact ⟨fun ⟨q, hq, hqp, h⟩ ↦ hi hq hp hqp ▸ h, fun h ↦ ⟨p, hp, rfl, h⟩⟩
      have hle : s.card ≤ Q := by
        rw [← Finset.card_image_of_injOn hi]
        simpa using Finset.card_le_univ (s.image (h · i))
      rw [hG, card_prescribed, Finset.card_image_of_injOn hi, Fintype.card_fin,
        Fintype.card_bool, ← pow_add, Nat.add_sub_cancel' hle]
    have hall (i) : (G i).card ≤ 2 ^ Q := by
      simpa using Finset.card_le_univ (G i)
    refine ⟨I.card, Iᶜ.card, ∑ i ∈ Iᶜ, (G i).card, ?_, ?_, ?_, ?_⟩
    · rw [Finset.card_add_card_compl, Fintype.card_fin]
    · simpa using Finset.sum_le_card_nsmul Iᶜ _ _ fun i _ ↦ hall i
    · -- few places are bad
      have h1 : Iᶜ ⊆ s.offDiag.biUnion fun q ↦ Finset.univ.filter fun i ↦ h q.1 i = h q.2 i := by
        intro i hi
        have hi : ¬Set.InjOn (h · i) s := fun h ↦
          Finset.mem_compl.mp hi (Finset.mem_filter.mpr ⟨Finset.mem_univ _, h⟩)
        unfold Set.InjOn at hi
        push Not at hi
        obtain ⟨x, hx, y, hy, he, hne⟩ := hi
        exact Finset.mem_biUnion.mpr ⟨(x, y), Finset.mem_offDiag.mpr ⟨hx, hy, hne⟩,
          Finset.mem_filter.mpr ⟨Finset.mem_univ _, he⟩⟩
      have h2 : D * Iᶜ.card ≤ M ^ 2 * k := by
        calc _ ≤ D * ∑ q ∈ s.offDiag, (Finset.univ.filter fun i ↦ h q.1 i = h q.2 i).card :=
              Nat.mul_le_mul_left _ ((Finset.card_le_card h1).trans Finset.card_biUnion_le)
          _ ≤ s.offDiag.card * k := by
              rw [Finset.mul_sum, ← smul_eq_mul s.offDiag.card]
              refine Finset.sum_le_card_nsmul _ _ _ fun q hq ↦ ?_
              obtain ⟨hx, hy, hne⟩ := Finset.mem_offDiag.mp hq
              exact (hh _ (Finset.mem_range.mp (hs hx)) _ (Finset.mem_range.mp (hs hy)) hne).le
          _ ≤ M ^ 2 * k := by
              refine Nat.mul_le_mul_right _ ?_
              rw [Finset.offDiag_card, sq]
              exact (Nat.sub_le _ _).trans (Nat.mul_le_mul hc hc)
      refine Nat.le_of_mul_le_mul_left (?_ : M ^ 2 * _ ≤ M ^ 2 * k) (by positivity)
      calc M ^ 2 * (2 ^ (j + 6) * (2 ^ s.card * Iᶜ.card))
          ≤ M ^ 2 * (2 ^ (j + 6) * (2 ^ M * Iᶜ.card)) := by
            gcongr
        _ = 2 ^ M * M ^ 2 * 2 ^ (j + 6) * Iᶜ.card := by ring
        _ ≤ _ := (Nat.mul_le_mul_right _ hD).trans h2
    · rw [hcount, ← Finset.sum_add_sum_compl I, mul_add, Finset.mul_sum,
        Finset.sum_congr rfl hgood, Finset.sum_const, smul_eq_mul]
  refine ⟨r, fun s hs hc σ ↦ ?_, fun s hs hc σ ↦ ?_⟩
  · obtain ⟨a, b, c, hab, -, hb, hsel⟩ := main s hs hc σ
    change _ ≤ 2 ^ (j + 6) * (2 ^ s.card * (sel r s σ (Finset.range (k * 2 ^ Q))).card) + _
    rw [hsel]
    have h1 : 2 ^ (j + 6) * b ≤ k :=
      (Nat.mul_le_mul_left _ (Nat.le_mul_of_pos_left b (Nat.two_pow_pos _))).trans hb
    calc 2 ^ (j + 6) * (k * 2 ^ Q) = 2 ^ (j + 6) * (a * 2 ^ Q) + 2 ^ (j + 6) * b * 2 ^ Q := by
          rw [← hab]; ring
      _ ≤ 2 ^ (j + 6) * (a * 2 ^ Q + 2 ^ s.card * c) + k * 2 ^ Q := by
          gcongr
          exact Nat.le_add_right _ _
  · obtain ⟨a, b, c, hab, hcb, hb, hsel⟩ := main s hs hc σ
    change 2 ^ (j + 6) * (2 ^ s.card * (sel r s σ (Finset.range (k * 2 ^ Q))).card) ≤ _
    rw [hsel]
    calc 2 ^ (j + 6) * (a * 2 ^ Q + 2 ^ s.card * c)
        ≤ 2 ^ (j + 6) * (k * 2 ^ Q + 2 ^ s.card * (b * 2 ^ Q)) := by
          gcongr
          omega
      _ = 2 ^ (j + 6) * (k * 2 ^ Q) + 2 ^ (j + 6) * (2 ^ s.card * b) * 2 ^ Q := by ring
      _ ≤ 2 ^ (j + 6) * (k * 2 ^ Q) + k * 2 ^ Q := by gcongr
      _ = _ := by ring

end TopologyByExample.Forcing.MeasuredQSet
