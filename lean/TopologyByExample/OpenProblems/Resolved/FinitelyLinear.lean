/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.HoustonAndNadlerContinua
import Mathlib.Analysis.Real.Cardinality
import Mathlib.Topology.TietzeExtension
import Mathlib.Tactic

/-!
# A two-to-one map of the interval which is not finitely linear

Two copies of the Cantor set of binary sequences are placed in the interval, the first ordered
lexicographically and the second ordered lexicographically after a permutation of the coordinates,
and corresponding points are identified. If both copies are covered by short intervals, then the
cylinder contained in one of the intervals meets many of the intervals covering the other copy,
because long initial segments of the two enumerations of the coordinates are never almost equal.
So the resulting map is at most two-to-one and not finitely linear. This answers Problem 215 of the
Houston Problem Book, due to A. Lelek.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Topology Filter Function unitInterval

namespace TopologyByExample.OpenProblems.Resolved.FinitelyLinear

/-- Binary sequences. -/
private abbrev K : Type := ℕ → Bool

/-- The increasing embedding of the lexicographically ordered binary sequences. -/
private noncomputable def E (x : K) : ℝ := Cardinal.cantorFunction (1 / 3) x

private theorem summable (x : K) : Summable (Cardinal.cantorFunctionAux (1 / 3) x) :=
  Cardinal.summable_cantor_function x (by norm_num) (by norm_num)

private theorem aux_nonneg (x : K) (n : ℕ) : 0 ≤ Cardinal.cantorFunctionAux (1 / 3) x n :=
  Cardinal.cantorFunctionAux_nonneg (by norm_num)

private theorem aux_le (x : K) (n : ℕ) :
    Cardinal.cantorFunctionAux (1 / 3) x n ≤ (1 / 3 : ℝ) ^ n := by
  unfold Cardinal.cantorFunctionAux
  cases x n <;> simp

private theorem E_nonneg (x : K) : 0 ≤ E x := tsum_nonneg (aux_nonneg x)

private theorem E_le (x : K) : E x ≤ 3 / 2 := by
  refine ((summable x).tsum_le_tsum (aux_le x)
    (summable_geometric_of_lt_one (by norm_num) (by norm_num))).trans ?_
  rw [tsum_geometric_of_lt_one (by norm_num) (by norm_num)]
  norm_num

private theorem continuous_E : Continuous E := by
  refine continuous_tsum (u := fun n ↦ (1 / 3 : ℝ) ^ n) (fun n ↦ ?_)
    (summable_geometric_of_lt_one (by norm_num) (by norm_num)) fun n x ↦ ?_
  · have h : Continuous fun b : Bool ↦ (cond b ((1 / 3 : ℝ) ^ n) 0) :=
      continuous_of_discreteTopology
    exact h.comp (continuous_apply n)
  · rw [Real.norm_of_nonneg (aux_nonneg x n)]
    exact aux_le x n

/-- If `x` and `y` differ before `r`, the order of `E x` and `E y` depends only on the initial
segments of length `r`. -/
private theorem first_diff {x y : K} {r : ℕ} (h : ∃ i < r, x i ≠ y i) :
    (∀ x' y' : K, (∀ i < r, x' i = x i) → (∀ i < r, y' i = y i) → E x' < E y') ∨
      ∀ x' y' : K, (∀ i < r, x' i = x i) → (∀ i < r, y' i = y i) → E y' < E x' := by
  classical
  have hex : ∃ i, x i ≠ y i := h.imp fun _ h ↦ h.2
  obtain ⟨j, hj, hjxy⟩ := h
  have hn : Nat.find hex < r := (Nat.find_min' hex hjxy).trans_lt hj
  have hlt {k : ℕ} (hk : k < Nat.find hex) : x k = y k := not_not.1 (Nat.find_min hex hk)
  have hne := Nat.find_spec hex
  set n := Nat.find hex
  cases hx : x n <;> cases hy : y n
  · exact absurd (hx.trans hy.symm) hne
  · refine Or.inl fun x' y' hx' hy' ↦ Cardinal.increasing_cantorFunction (by norm_num) (by norm_num)
      (n := n) (fun k hk ↦ ?_) ((hx' n hn).trans hx) ((hy' n hn).trans hy)
    rw [hx' k (hk.trans hn), hy' k (hk.trans hn), hlt hk]
  · refine Or.inr fun x' y' hx' hy' ↦ Cardinal.increasing_cantorFunction (by norm_num) (by norm_num)
      (n := n) (fun k hk ↦ ?_) ((hy' n hn).trans hy) ((hx' n hn).trans hx)
    rw [hx' k (hk.trans hn), hy' k (hk.trans hn), hlt hk]
  · exact absurd (hx.trans hy.symm) hne

private theorem E_injective : Injective E := by
  intro x y h
  by_contra hne
  obtain ⟨i, hi⟩ := Function.ne_iff.1 hne
  rcases first_diff ⟨i, i.lt_succ_self, hi⟩ with h1 | h1
  · exact (h1 x y (fun _ _ ↦ rfl) fun _ _ ↦ rfl).ne h
  · exact (h1 x y (fun _ _ ↦ rfl) fun _ _ ↦ rfl).ne' h

/-- The cylinder of level `r` around `x`, for the coordinates in the order `τ`. -/
private def cyl (τ : ℕ ≃ ℕ) (r : ℕ) (x : K) : Set K := {y | ∀ i < r, y (τ i) = x (τ i)}

private theorem cyl_mono (τ : ℕ ≃ ℕ) {r s : ℕ} (h : r ≤ s) (x : K) : cyl τ s x ⊆ cyl τ r x :=
  fun _ hy i hi ↦ hy i (hi.trans_le h)

/-- A set of binary sequences which is an interval in the order given by `τ`. -/
private def Conv (τ : ℕ ≃ ℕ) (P : Set K) : Prop :=
  ∀ x ∈ P, ∀ z ∈ P, ∀ y, E (x ∘ τ) ≤ E (y ∘ τ) → E (y ∘ τ) ≤ E (z ∘ τ) → y ∈ P

/-- A convex set which meets three cylinders of the same level contains one of them. -/
private theorem three {τ : ℕ ≃ ℕ} {P : Set K} (hP : Conv τ P) {r : ℕ} {x y z : K} (hx : x ∈ P)
    (hy : y ∈ P) (hz : z ∈ P) (hxy : ∃ i < r, x (τ i) ≠ y (τ i))
    (hyz : ∃ i < r, y (τ i) ≠ z (τ i)) (hxz : ∃ i < r, x (τ i) ≠ z (τ i)) :
    ∃ w, cyl τ r w ⊆ P := by
  have h1 := first_diff (x := x ∘ τ) (y := y ∘ τ) hxy
  have h2 := first_diff (x := y ∘ τ) (y := z ∘ τ) hyz
  have h3 := first_diff (x := x ∘ τ) (y := z ∘ τ) hxz
  have rf (w : K) : ∀ i < r, (w ∘ τ) i = (w ∘ τ) i := fun _ _ ↦ rfl
  rcases h1 with h1 | h1 <;> rcases h2 with h2 | h2
  · exact ⟨y, fun w hw ↦ hP x hx z hz w (h1 _ _ (rf x) hw).le (h2 _ _ hw (rf z)).le⟩
  · rcases h3 with h3 | h3
    · exact ⟨z, fun w hw ↦ hP x hx y hy w (h3 _ _ (rf x) hw).le (h2 _ _ (rf y) hw).le⟩
    · exact ⟨x, fun w hw ↦ hP z hz y hy w (h3 _ _ hw (rf z)).le (h1 _ _ hw (rf y)).le⟩
  · rcases h3 with h3 | h3
    · exact ⟨x, fun w hw ↦ hP y hy z hz w (h1 _ _ hw (rf y)).le (h3 _ _ hw (rf z)).le⟩
    · exact ⟨z, fun w hw ↦ hP y hy x hx w (h2 _ _ (rf y) hw).le (h3 _ _ (rf x) hw).le⟩
  · exact ⟨y, fun w hw ↦ hP z hz x hx w (h2 _ _ hw (rf z)).le (h1 _ _ (rf x) hw).le⟩

/-- Counting: `2 m + 1` points in different cylinders of level `r` lie in more than `m` of the
convex sets, if these contain no cylinder of level `r`. -/
private theorem count {τ : ℕ ≃ ℕ} {k m r : ℕ} {Q : Fin k → Set K} (hQ : ∀ j, Conv τ (Q j))
    (hno : ∀ j w, ¬ cyl τ r w ⊆ Q j) (x : Fin (2 * m + 1) → K)
    (hx : ∀ a b, a < b → ∃ i < r, x a (τ i) ≠ x b (τ i)) (j : Fin (2 * m + 1) → Fin k)
    (hj : ∀ a, x a ∈ Q (j a)) : m < (Finset.univ.image j).card := by
  classical
  have hx' (a b) (h : a ≠ b) : ∃ i < r, x a (τ i) ≠ x b (τ i) := by
    rcases h.lt_or_gt with h | h
    · exact hx a b h
    · obtain ⟨i, hi, h⟩ := hx b a h; exact ⟨i, hi, h.symm⟩
  have h1 := Finset.card_le_mul_card_image (f := j) Finset.univ 2 (by
    intro l _
    by_contra! h
    obtain ⟨a, ha, b, hb, c, hc, hab, hac, hbc⟩ := Finset.two_lt_card.1 h
    simp only [Finset.mem_filter, Finset.mem_univ, true_and] at ha hb hc
    obtain ⟨w, hw⟩ := three (hQ l) (ha ▸ hj a) (hb ▸ hj b) (hc ▸ hj c) (hx' a b hab)
      (hx' b c hbc) (hx' a c hac)
    exact hno l w hw)
  rw [Finset.card_univ, Fintype.card_fin] at h1
  omega

/-- The sequence `p` modified at the coordinates `ι b`, `b < l`. -/
private def modify (p : K) (ι : ℕ → ℕ) (l : ℕ) (a : ℕ) : K := by
  classical
  exact fun n ↦ if ∃ b < l, ι b = n then decide (∃ b < a, ι b = n) else p n

private theorem modify_apply (p : K) {ι : ℕ → ℕ} (hι : Injective ι) {l a b : ℕ} (hb : b < l) :
    modify p ι l a (ι b) = decide (b < a) := by
  unfold modify
  rw [ite_eq_left ⟨b, hb, rfl⟩]
  refine decide_eq_decide.2 ⟨fun ⟨c, hc, h⟩ ↦ hι h ▸ hc, fun h ↦ ⟨b, h, rfl⟩⟩

private theorem modify_of_ne (p : K) {ι : ℕ → ℕ} {l a n : ℕ} (h : ∀ b < l, ι b ≠ n) :
    modify p ι l a n = p n := by
  unfold modify
  exact ite_eq_right fun ⟨b, hb, hb'⟩ ↦ h b hb hb'

/-- A set containing a cylinder of level `s` for `τ` meets many of the convex sets for `ρ`, if
many coordinates come early for `ρ` and late for `τ`. -/
private theorem many {τ ρ : ℕ ≃ ℕ} {k m s r : ℕ} {Q : Fin k → Set K} (hQ : ∀ j, Conv ρ (Q j))
    (hno : ∀ j w, ¬ cyl ρ r w ⊆ Q j) (hcov : ∀ x, ∃ j, x ∈ Q j) {P : Set K} {p : K}
    (hP : cyl τ s p ⊆ P) {ι : ℕ → ℕ} (hι : Injective ι) (hρ : ∀ b < 2 * m, ρ.symm (ι b) < r)
    (hτ : ∀ b < 2 * m, s ≤ τ.symm (ι b)) : m < {j | (P ∩ Q j).Nonempty}.ncard := by
  classical
  let x (a : Fin (2 * m + 1)) : K := modify p ι (2 * m) a.val
  have hxP (a) : x a ∈ P := hP fun i hi ↦ modify_of_ne p fun b hb h ↦ by
    have := hτ b hb
    rw [h, τ.symm_apply_apply] at this
    omega
  choose j hj using fun a ↦ hcov (x a)
  have h1 := count hQ hno x (fun a b hab ↦ by
    have ha : a.val < 2 * m := by have := b.isLt; have : a.val < b.val := hab; omega
    refine ⟨ρ.symm (ι a.val), hρ _ ha, ?_⟩
    rw [ρ.apply_symm_apply]
    simp only [x, modify_apply p hι ha, lt_irrefl, decide_false]
    simpa using hab) j hj
  refine h1.trans_le ?_
  rw [← ncard_coe_finset]
  refine ncard_le_ncard ?_ (toFinite _)
  intro l hl
  rw [Finset.mem_coe, Finset.mem_image] at hl
  obtain ⟨a, -, rfl⟩ := hl
  exact ⟨x a, hxP a, hj a⟩

/-- Some member of a finite cover by convex sets contains a cylinder. -/
private theorem exists_cyl {τ : ℕ ≃ ℕ} {k : ℕ} {Q : Fin k → Set K} (hQ : ∀ j, Conv τ (Q j))
    (hcov : ∀ x, ∃ j, x ∈ Q j) : ∃ r j w, cyl τ r w ⊆ Q j := by
  by_contra! hno
  have h1 := many (m := k) (τ := τ) (s := 0) (P := univ) (p := fun _ ↦ false) hQ (hno (2 * k))
    hcov (subset_univ _) τ.injective (fun b hb ↦ by rwa [τ.symm_apply_apply])
    fun b _ ↦ Nat.zero_le _
  have h2 := ncard_le_ncard (subset_univ {j | ((univ : Set K) ∩ Q j).Nonempty}) (toFinite _)
  rw [ncard_univ, Nat.card_eq_fintype_card, Fintype.card_fin] at h2
  omega

/-- The second enumeration of the coordinates, in which even numbers come twice as often as odd
numbers. -/
private def κ : ℕ ≃ ℕ where
  toFun n :=
    if n % 3 = 0 then 4 * (n / 3) else if n % 3 = 1 then 4 * (n / 3) + 2 else 2 * (n / 3) + 1
  invFun n :=
    if n % 2 = 1 then 3 * (n / 2) + 2 else if n % 4 = 0 then 3 * (n / 4) else 3 * (n / 4) + 1
  left_inv n := by dsimp only; split_ifs <;> omega
  right_inv n := by dsimp only; split_ifs <;> omega

private theorem κ_symm (n : ℕ) : κ.symm n =
    if n % 2 = 1 then 3 * (n / 2) + 2 else if n % 4 = 0 then 3 * (n / 4) else 3 * (n / 4) + 1 := rfl

/-- In two finite covers by convex sets without large cylinders for the two orders, some member of
one meets many members of the other. -/
private theorem combinatorial {k m : ℕ} {P Q : Fin k → Set K} (hP : ∀ j, Conv (Equiv.refl ℕ) (P j))
    (hQ : ∀ j, Conv κ (Q j)) (hPc : ∀ x, ∃ j, x ∈ P j) (hQc : ∀ x, ∃ j, x ∈ Q j)
    (hPn : ∀ j w, ¬ cyl (Equiv.refl ℕ) (12 * m + 12) w ⊆ P j)
    (hQn : ∀ j w, ¬ cyl κ (12 * m + 12) w ⊆ Q j) :
    (∃ i, m < {j | (P i ∩ Q j).Nonempty}.ncard) ∨ ∃ i, m < {j | (Q i ∩ P j).Nonempty}.ncard := by
  classical
  have hs := exists_cyl hP hPc
  have ht := exists_cyl hQ hQc
  obtain ⟨i, p, hp⟩ := Nat.find_spec hs
  obtain ⟨i', q, hq⟩ := Nat.find_spec ht
  have hsm {r : ℕ} (hr : r < Nat.find hs) (j w) : ¬ cyl (Equiv.refl ℕ) r w ⊆ P j :=
    fun h ↦ Nat.find_min hs hr ⟨j, w, h⟩
  have htm {r : ℕ} (hr : r < Nat.find ht) (j w) : ¬ cyl κ r w ⊆ Q j :=
    fun h ↦ Nat.find_min ht hr ⟨j, w, h⟩
  have hs0 : 12 * m + 12 < Nat.find hs := by
    by_contra h; exact hPn i p ((cyl_mono _ (not_lt.1 h) p).trans hp)
  have ht0 : 12 * m + 12 < Nat.find ht := by
    by_contra h; exact hQn i' q ((cyl_mono _ (not_lt.1 h) q).trans hq)
  set s := Nat.find hs
  set t := Nat.find ht
  by_cases h : 2 * ((t - 1) / 3 + 2 * m) + 1 < s - 1
  · refine Or.inr ⟨i', many (r := s - 1) hP (hsm (by omega)) hPc hq
      (ι := fun b ↦ 2 * ((t - 1) / 3 + 1 + b) + 1) (fun a b hab ↦ ?_) (fun b hb ↦ ?_)
      fun b hb ↦ ?_⟩
    · simp only at hab; omega
    · rw [Equiv.refl_symm, Equiv.refl_apply]; omega
    · rw [κ_symm]; split_ifs <;> omega
  · refine Or.inl ⟨i, many (r := t - 1) hQ (htm (by omega)) hQc hp
      (ι := fun b ↦ 2 * ((s + 1) / 2 + b)) (fun a b hab ↦ ?_) (fun b hb ↦ ?_) fun b hb ↦ ?_⟩
    · simp only at hab; omega
    · rw [κ_symm]; split_ifs <;> omega
    · rw [Equiv.refl_symm, Equiv.refl_apply]; omega

/-- The first copy. -/
private noncomputable def e₁ (x : K) : I :=
  ⟨E x / 6, by have := E_nonneg x; positivity, by linarith [E_le x]⟩

/-- The second copy. -/
private noncomputable def e₂ (x : K) : I :=
  ⟨3 / 4 + E (x ∘ κ) / 6, by have := E_nonneg (x ∘ κ); positivity, by linarith [E_le (x ∘ κ)]⟩

private theorem continuous_e₁ : Continuous e₁ :=
  (continuous_E.div_const 6).subtype_mk _

private theorem continuous_e₂ : Continuous e₂ := by
  have h : Continuous fun x : K ↦ E (x ∘ κ) :=
    continuous_E.comp (continuous_pi fun n ↦ continuous_apply (κ n))
  exact Continuous.subtype_mk (by fun_prop) _

private theorem e₁_injective : Injective e₁ := fun x y h ↦ by
  have h1 : E x / 6 = E y / 6 := congrArg Subtype.val h
  exact E_injective (by linarith)

private theorem e₂_injective : Injective e₂ := fun x y h ↦ by
  have h1 : 3 / 4 + E (x ∘ κ) / 6 = 3 / 4 + E (y ∘ κ) / 6 := congrArg Subtype.val h
  have h2 : x ∘ κ = y ∘ κ := E_injective (by linarith)
  exact κ.surjective.injective_comp_right h2

private theorem e₁_ne_e₂ (x y : K) : e₁ x ≠ e₂ y := fun h ↦ by
  have h1 : E x / 6 = 3 / 4 + E (y ∘ κ) / 6 := congrArg Subtype.val h
  linarith [E_le x, E_nonneg (y ∘ κ)]

/-- The union of the two copies. -/
private noncomputable def e : K ⊕ K → I := Sum.elim e₁ e₂

private theorem isClosedEmbedding_e : IsClosedEmbedding e := by
  refine (continuous_e₁.sumElim continuous_e₂).isClosedEmbedding ?_
  exact e₁_injective.sumElim e₂_injective e₁_ne_e₂

/-- A map which identifies the two copies and is one-to-one elsewhere. -/
private theorem exists_map : ∃ f : I → ℝ × ℝ × ℝ, Continuous f ∧ (∀ x, f (e₁ x) = f (e₂ x)) ∧
    ∀ y, (f ⁻¹' {y}).Finite ∧ (f ⁻¹' {y}).ncard ≤ 2 := by
  obtain ⟨G, hG⟩ := ContinuousMap.exists_extension' isClosedEmbedding_e
    ⟨Sum.elim E E, continuous_E.sumElim continuous_E⟩
  have hG' (z : K ⊕ K) : G (e z) = Sum.elim E E z := congrFun hG z
  let d (t : I) : ℝ := Metric.infDist t (range e)
  have hd : Continuous d := Metric.continuous_infDist_pt _
  have hd0 (t : I) : d t = 0 ↔ t ∈ range e :=
    (isClosedEmbedding_e.isClosed_range.mem_iff_infDist_zero (range_nonempty e)).symm
  refine ⟨fun t ↦ (G t, d t, d t * t.val), by fun_prop, fun x ↦ ?_, fun y ↦ ?_⟩
  · have h1 : d (e₁ x) = 0 := (hd0 _).2 ⟨Sum.inl x, rfl⟩
    have h2 : d (e₂ x) = 0 := (hd0 _).2 ⟨Sum.inr x, rfl⟩
    have h3 : G (e₁ x) = E x := hG' (Sum.inl x)
    have h4 : G (e₂ x) = E x := hG' (Sum.inr x)
    simp only [h1, h2, h3, h4, zero_mul]
  · suffices h : ∃ a b : I, (fun t : I ↦ (G t, d t, d t * t.val)) ⁻¹' {y} ⊆ {a, b} by
      obtain ⟨a, b, h⟩ := h
      exact ⟨(toFinite _).subset h, (ncard_le_ncard h (toFinite _)).trans
        ((ncard_insert_le a {b}).trans (by rw [ncard_singleton]))⟩
    by_cases hne : ∃ s : I, (G s, d s, d s * s.val) = y
    · obtain ⟨s, rfl⟩ := hne
      by_cases hs : d s = 0
      · obtain ⟨z, rfl⟩ := (hd0 s).1 hs
        have hval : ∃ x : K, G (e z) = E x := by
          rcases z with x | x
          exacts [⟨x, hG' _⟩, ⟨x, hG' _⟩]
        obtain ⟨x, hx⟩ := hval
        refine ⟨e₁ x, e₂ x, fun t ht ↦ ?_⟩
        have h1 : G t = G (e z) := congrArg Prod.fst ht
        have h2 : d t = d (e z) := congrArg (fun p : ℝ × ℝ × ℝ ↦ p.2.1) ht
        obtain ⟨w, rfl⟩ := (hd0 t).1 (h2.trans hs)
        rw [hx, hG'] at h1
        rcases w with w | w
        · exact Or.inl (congrArg e₁ (E_injective h1))
        · exact Or.inr (congrArg e₂ (E_injective h1))
      · refine ⟨s, s, fun t ht ↦ Or.inl ?_⟩
        have h2 : d t = d s := congrArg (fun p : ℝ × ℝ × ℝ ↦ p.2.1) ht
        have h3 : d t * t.val = d s * s.val := congrArg (fun p : ℝ × ℝ × ℝ ↦ p.2.2) ht
        rw [h2] at h3
        exact Subtype.ext (mul_left_cancel₀ hs h3)
    · exact ⟨0, 0, fun t ht ↦ absurd ⟨t, ht⟩ hne⟩

/-- Each cylinder of level `r` contains two points at distance `3⁻ʳ`. -/
private theorem cyl_wide (τ : ℕ ≃ ℕ) (r : ℕ) (x : K) :
    ∃ y ∈ cyl τ r x, ∃ z ∈ cyl τ r x, E (z ∘ τ) - E (y ∘ τ) = (1 / 3) ^ r := by
  classical
  let y : K := update x (τ r) false
  let z : K := update x (τ r) true
  have hne {i : ℕ} (hi : i ≠ r) : τ i ≠ τ r := fun h ↦ hi (τ.injective h)
  refine ⟨y, fun i hi ↦ update_of_ne (hne hi.ne) _ _, z,
    fun i hi ↦ update_of_ne (hne hi.ne) _ _, ?_⟩
  unfold E Cardinal.cantorFunction
  rw [← (summable _).tsum_sub (summable _), tsum_eq_single r]
  · simp [Cardinal.cantorFunctionAux, y, z]
  · intro i hi
    simp [Cardinal.cantorFunctionAux, y, z, update_of_ne (hne hi)]

/-- There is a continuous map of the interval, at most two-to-one, which is not finitely linear. -/
public theorem op3610 :
    HoustonAndNadlerContinua.LelekAtMostNToOneIntervalMapNotFinitelyLinear := by
  obtain ⟨f, hf, hf12, hfib⟩ := exists_map
  refine ⟨2, _, _, f, two_pos, inferInstance, hf, hfib, ?_⟩
  rintro ⟨-, m, -, H⟩
  obtain ⟨k, a, b, hab, hcov, hm⟩ := H ((1 / 3) ^ (12 * m + 12) / 6) (by positivity)
  let P (i : Fin k) : Set K := e₁ ⁻¹' Icc (a i) (b i)
  let Q (i : Fin k) : Set K := e₂ ⁻¹' Icc (a i) (b i)
  have hP (i) : Conv (Equiv.refl ℕ) (P i) := by
    intro x hx z hz y hxy hyz
    have h1 : E x ≤ E y := hxy
    have h2 : E y ≤ E z := hyz
    refine ⟨hx.1.trans ?_, le_trans ?_ hz.2⟩
    · change E x / 6 ≤ E y / 6; linarith
    · change E y / 6 ≤ E z / 6; linarith
  have hQ (i) : Conv κ (Q i) := by
    intro x hx z hz y hxy hyz
    refine ⟨hx.1.trans ?_, le_trans ?_ hz.2⟩
    · change 3 / 4 + E (x ∘ κ) / 6 ≤ 3 / 4 + E (y ∘ κ) / 6; linarith
    · change 3 / 4 + E (y ∘ κ) / 6 ≤ 3 / 4 + E (z ∘ κ) / 6; linarith
  have hPn (j w) : ¬ cyl (Equiv.refl ℕ) (12 * m + 12) w ⊆ P j := by
    intro h
    obtain ⟨y, hy, z, hz, hyz⟩ := cyl_wide (Equiv.refl ℕ) (12 * m + 12) w
    have h1 : (a j).val ≤ E y / 6 := (h hy).1
    have h2 : E z / 6 ≤ (b j).val := (h hz).2
    have h3 : E z - E y = (1 / 3) ^ (12 * m + 12) := hyz
    linarith [(hab j).2]
  have hQn (j w) : ¬ cyl κ (12 * m + 12) w ⊆ Q j := by
    intro h
    obtain ⟨y, hy, z, hz, hyz⟩ := cyl_wide κ (12 * m + 12) w
    have h1 : (a j).val ≤ 3 / 4 + E (y ∘ κ) / 6 := (h hy).1
    have h2 : 3 / 4 + E (z ∘ κ) / 6 ≤ (b j).val := (h hz).2
    linarith [(hab j).2]
  have hle {i : Fin k} {A : Fin k → Set K} (h : ∀ j, (A j).Nonempty →
      (f '' Icc (a i) (b i) ∩ f '' Icc (a j) (b j)).Nonempty) :
      {j | (A j).Nonempty}.ncard ≤ m :=
    (ncard_le_ncard (fun j hj ↦ h j hj) (toFinite _)).trans (hm i)
  have hcov' (t : I) : ∃ i, t ∈ Icc (a i) (b i) := mem_iUnion.1 (hcov ▸ mem_univ t)
  rcases combinatorial hP hQ (fun x ↦ hcov' (e₁ x)) (fun x ↦ hcov' (e₂ x)) hPn hQn with
    ⟨i, hi⟩ | ⟨i, hi⟩
  · refine hi.not_ge (hle (i := i) fun j ⟨x, hx, hx'⟩ ↦ ⟨f (e₁ x), mem_image_of_mem f hx, ?_⟩)
    rw [hf12]; exact mem_image_of_mem f hx'
  · refine hi.not_ge (hle (i := i) fun j ⟨x, hx, hx'⟩ ↦ ⟨f (e₁ x), ?_, mem_image_of_mem f hx'⟩)
    rw [hf12]; exact mem_image_of_mem f hx

end TopologyByExample.OpenProblems.Resolved.FinitelyLinear
