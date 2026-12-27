/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BanachCK.Psi
import Mathlib.Topology.Algebra.Indicator

/-!
# Lifting partial matchings of almost disjoint families

A partial matching prescribes a linear map of branch coordinates, setting
unmatched target coordinates to zero. Under Martin's axiom for the size
of the source family there is a lift of norm at most two to the spaces
of continuous functions vanishing at infinity. The lift adds at most two
values on the isolated points at each output coordinate.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

open Set Filter Topology
open scoped Cardinal ZeroAtInfty

namespace TopologyByExample.PsiSpace

variable {A B : Set (Set ℕ)}

private def patchSet : Option B → Set (PsiSpace B)
  | none => ∅
  | some b => basic b ∅

private theorem mem_patchSet (b : B) (t : Option B) : point b ∈ patchSet t ↔ t = some b := by
  cases t with
  | none => simp [patchSet]
  | some a => simp only [patchSet, inr_mem_basic_iff, Option.some.injEq, eq_comm]

private theorem disjoint_targets (hd : B.Pairwise fun a b ↦ (a ∩ b).Finite)
    {u : A → Option B} {v : B → Option A} (hu : ∀ a b, u a = some b ↔ v b = some a) :
    Pairwise fun a a' ↦ ((nat ⁻¹' patchSet (u a)) ∩ (nat ⁻¹' patchSet (u a'))).Finite := by
  intro a a' h
  cases h₁ : u a with
  | none => simp [patchSet]
  | some b =>
    cases h₂ : u a' with
    | none => simp [patchSet]
    | some b' =>
      have hne : b ≠ b' := by
        rintro rfl
        exact h (Option.some.inj (((hu _ _).mp h₁).symm.trans ((hu _ _).mp h₂)))
      refine (hd b.property b'.property (mt Subtype.ext hne)).subset ?_
      exact fun _ hn ↦ ⟨(inl_mem_basic_iff.mp hn.1).1, (inl_mem_basic_iff.mp hn.2).1⟩

private def patch (hd : B.Pairwise fun a b ↦ (a ∩ b).Finite)
    (b : Option B) (r : ℝ) : C₀(PsiSpace B, ℝ) where
  toFun := (patchSet b).indicator fun _ ↦ r
  continuous_toFun := by
    have h : IsClopen (patchSet b) := by
      cases b with
      | none => exact isClopen_empty
      | some a => exact isClopen_basic hd a ∅
    exact h.continuous_indicator continuous_const
  zero_at_infty' := by
    have h : IsCompact (patchSet b) := by
      cases b with
      | none => exact isCompact_empty
      | some a => exact isCompact_basic a ∅
    intro V hv
    refine mem_cocompact.mpr ⟨_, h, fun x hx ↦ ?_⟩
    exact (show (patchSet b).indicator (fun _ ↦ r) x ∈ V by
      rw [indicator_of_notMem hx]
      exact mem_of_mem_nhds hv)

private theorem patch_nat (hd : B.Pairwise fun a b ↦ (a ∩ b).Finite)
    (b : Option B) (r : ℝ) (n : ℕ) :
    patch hd b r (nat n) = (nat ⁻¹' patchSet b).indicator (fun _ ↦ r) n := by
  classical
  change (patchSet b).indicator (fun _ ↦ r) (nat n) = _
  simp only [indicator_apply, mem_preimage]

private theorem sum_eval (s : Finset A) (g : A → C₀(PsiSpace B, ℝ)) (x : PsiSpace B) :
    (∑ i ∈ s, g i) x = ∑ i ∈ s, g i x := by
  classical
  induction s using Finset.induction_on with
  | empty => simp
  | @insert a s h ih => rw [Finset.sum_insert h, Finset.sum_insert h, add_apply, ih]

private def transfer (w : ℕ → Finset ℕ) (v : B → Option A) (f : C₀(PsiSpace A, ℝ)) :
    PsiSpace B → ℝ
  | nat n => ∑ k ∈ w n, f (nat k)
  | point b => (v b).elim 0 fun a ↦ f (point a)

private theorem approx_point (hd : B.Pairwise fun a b ↦ (a ∩ b).Finite)
    {u : A → Option B} {v : B → Option A} (hu : ∀ a b, u a = some b ↔ v b = some a)
    (w : ℕ → Finset ℕ) (f : C₀(PsiSpace A, ℝ)) {ε : ℝ} (he : 0 < ε)
    {F : Finset A} (hf : ∀ a ∉ F, |f (point a)| < ε) (b : B) :
    |transfer w v f (point b) - (∑ a ∈ F, patch hd (u a) (f (point a))) (point b)| < ε := by
  have hzero (a : A) (h : v b ≠ some a) : patch hd (u a) (f (point a)) (point b) = 0 :=
    indicator_of_notMem (fun hm ↦ h ((hu a b).mp ((mem_patchSet b _).mp hm)))
      (fun _ ↦ f (point a))
  rw [transfer, sum_eval]
  cases hv : v b with
  | none =>
    rw [Finset.sum_eq_zero fun a _ ↦ hzero a (by rw [hv]; simp)]
    simpa using he
  | some a =>
    by_cases ha : a ∈ F
    · have hp : patch hd (u a) (f (point a)) (point b) = f (point a) :=
        indicator_of_mem ((mem_patchSet b _).mpr ((hu a b).mpr hv)) (fun _ ↦ f (point a))
      rw [Finset.sum_eq_single_of_mem a ha, hp]
      · simpa using he
      exact fun a' _ h ↦ hzero a' fun h' ↦ h (Option.some.inj (h'.symm.trans hv))
    rw [Finset.sum_eq_zero]
    · simpa using hf a ha
    exact fun a' ha' ↦ hzero a' fun h' ↦ ha (Option.some.inj (h'.symm.trans hv) ▸ ha')

private theorem sum_bound {s : Finset ℕ} (hs : s.card ≤ 2) {r : ℕ → ℝ} {c : ℝ}
    (hc : 0 ≤ c) (h : ∀ n ∈ s, |r n| ≤ c) : |∑ n ∈ s, r n| ≤ 2 * c := by
  refine ((Finset.abs_sum_le_sum_abs _ _).trans (Finset.sum_le_sum h)).trans ?_
  rw [Finset.sum_const, nsmul_eq_mul]
  exact mul_le_mul_of_nonneg_right (by exact_mod_cast hs) hc

private theorem transfer_continuous
    (ha : A.Pairwise fun a b ↦ (a ∩ b).Finite) (hd : B.Pairwise fun a b ↦ (a ∩ b).Finite)
    {u : A → Option B} {v : B → Option A} (hu : ∀ a b, u a = some b ↔ v b = some a)
    {w : ℕ → Finset ℕ} (hw : ∀ n, (w n).card ≤ 2) (hl : ∀ n, ∀ k ∈ w n, n ≤ k)
    (ht : ∀ a : A, ∀ᶠ n in atTop, ∀ r : ℝ,
      ∑ k ∈ w n, a.val.indicator (fun _ ↦ r) k =
        (nat ⁻¹' patchSet (u a)).indicator (fun _ ↦ r) n)
    (f : C₀(PsiSpace A, ℝ)) :
    Continuous (transfer w v f) ∧ Tendsto (transfer w v f) (cocompact _) (𝓝 0) := by
  refine continuous_zero_of_approx fun ε he ↦ ?_
  obtain ⟨F, hf, hF⟩ := exists_tail_approximation ha f (show 0 < ε / 3 by positivity)
  let g := ∑ a ∈ F, patch hd (u a) (f (point a))
  refine ⟨g, approx_point hd hu w f he (fun a h ↦ (hf a h).trans (by linarith)), ?_⟩
  obtain ⟨N, hN⟩ := eventually_atTop.mp hF
  have hrow : ∀ᶠ n in atTop, ∀ a ∈ F, ∀ r : ℝ,
      ∑ k ∈ w n, a.val.indicator (fun _ ↦ r) k =
        (nat ⁻¹' patchSet (u a)).indicator (fun _ ↦ r) n :=
    (eventually_all_finset F).mpr fun a _ ↦ ht a
  filter_upwards [hrow, eventually_ge_atTop N] with n hn hNn
  have hsum : g (nat n) = ∑ k ∈ w n, ∑ a ∈ F, a.val.indicator (fun _ ↦ f (point a)) k := by
    unfold g
    rw [sum_eval, Finset.sum_comm]
    exact Finset.sum_congr rfl fun a ha ↦ (patch_nat _ _ _ n).trans (hn a ha _).symm
  rw [transfer, hsum, ← Finset.sum_sub_distrib]
  exact (sum_bound (hw n) (show 0 ≤ ε / 3 by positivity)
    fun k hk ↦ (hN k (hNn.trans (hl n k hk))).le).trans_lt (by linarith)

/-- Under Martin's axiom a partial matching of branches lifts to a bounded
linear map of norm at most two. The matching is given by partial inverses
`u` and `v`, with `none` for each unmatched branch. -/
theorem exists_lift_matching {κ : Cardinal.{0}} (hma : SetTheory.MartinsAxiomKappa κ)
    (hk : ℵ₀ ≤ κ) (hc : #A ≤ κ) (hi : ∀ a ∈ A, a.Infinite)
    (ha : A.Pairwise fun a b ↦ (a ∩ b).Finite) (hd : B.Pairwise fun a b ↦ (a ∩ b).Finite)
    (u : A → Option B) (v : B → Option A) (hu : ∀ a b, u a = some b ↔ v b = some a) :
    ∃ T : C₀(PsiSpace A, ℝ) →L[ℝ] C₀(PsiSpace B, ℝ), ‖T‖ ≤ 2 ∧
      ∀ f b, T f (point b) = (v b).elim 0 (fun a ↦ f (point a)) := by
  obtain ⟨w, hw, hl, ht⟩ := hma.exists_transferRows hk hc
    (A := fun a : A ↦ a.val) (fun a ↦ hi a a.property)
    (fun a b h ↦ ha a.property b.property (mt Subtype.ext h)) (disjoint_targets hd hu)
  have cont := transfer_continuous ha hd hu hw hl ht
  let T : C₀(PsiSpace A, ℝ) →ₗ[ℝ] C₀(PsiSpace B, ℝ) :=
    { toFun f := ⟨⟨transfer w v f, (cont f).1⟩, (cont f).2⟩
      map_add' f g := by
        apply ZeroAtInftyContinuousMap.ext
        intro x
        change transfer w v (f + g) x = transfer w v f x + transfer w v g x
        cases x with
        | nat n => simp only [transfer, add_apply, Finset.sum_add_distrib]
        | point b => cases h : v b <;> simp [transfer, h]
      map_smul' r f := by
        apply ZeroAtInftyContinuousMap.ext
        intro x
        change transfer w v (r • f) x = r * transfer w v f x
        cases x with
        | nat n => simp only [transfer, smul_apply, smul_eq_mul, Finset.mul_sum]
        | point b => cases h : v b <;> simp [transfer, h] }
  have bound (f : C₀(PsiSpace A, ℝ)) : ‖T f‖ ≤ 2 * ‖f‖ := by
    apply (BanachCK.C0.norm_le (by positivity)).mpr
    intro x
    change ‖transfer w v f x‖ ≤ _
    cases x with
    | nat n =>
      rw [transfer, Real.norm_eq_abs]
      exact sum_bound (hw n) (norm_nonneg f) fun k _ ↦
        (Real.norm_eq_abs _).symm.trans_le (BanachCK.C0.norm_apply_le f (nat k))
    | point b =>
      rw [transfer]
      cases v b with
      | none => simp
      | some a =>
        exact (BanachCK.C0.norm_apply_le f (point a)).trans
          (le_mul_of_one_le_left (norm_nonneg _) (by norm_num))
  exact ⟨T.mkContinuous 2 bound, T.mkContinuous_norm_le (by norm_num) bound, fun _ _ ↦ rfl⟩

end TopologyByExample.PsiSpace
