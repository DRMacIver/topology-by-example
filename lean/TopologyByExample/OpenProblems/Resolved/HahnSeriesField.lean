/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.AffineOrdered
public import Mathlib.RingTheory.HahnSeries.Lex
public import Mathlib.RingTheory.HahnSeries.Summable
import Mathlib.Order.Cofinal

/-!
# A complete ordered field with a dense proper subfield

Let `Γ` be a non-trivial ordered abelian group in which every countable set is bounded. The Hahn
series with real coefficients and exponents in `Γ` form an ordered field. In the order topology
its additive group is complete, and each sequence of positive elements has a positive lower bound.
The series with bounded support form a dense subfield, and it is not the whole field.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Function Filter Topology HahnSeries

namespace TopologyByExample.OpenProblems.Resolved.HahnSeriesField

open AffineOrdered

variable (Γ : Type) [AddCommGroup Γ] [LinearOrder Γ] [IsOrderedAddMonoid Γ]

/-- The ordered field of Hahn series. -/
abbrev L : Type := Lex (HahnSeries Γ ℝ)

variable {Γ}

/-- The coefficients. -/
def cf (x : L Γ) (i : Γ) : ℝ := (ofLex x).coeff i

omit [AddCommGroup Γ] [IsOrderedAddMonoid Γ] in
theorem cf_ext {x y : L Γ} (h : ∀ i, cf x i = cf y i) : x = y :=
  ofLex_inj.1 (HahnSeries.ext (funext h))

omit [AddCommGroup Γ] [IsOrderedAddMonoid Γ] in
theorem cf_sub (x y : L Γ) (i : Γ) : cf (x - y) i = cf x i - cf y i := rfl

omit [AddCommGroup Γ] [IsOrderedAddMonoid Γ] in
theorem cf_add (x y : L Γ) (i : Γ) : cf (x + y) i = cf x i + cf y i := rfl

omit [IsOrderedAddMonoid Γ] in
/-- An element that vanishes up to a large exponent is small. -/
theorem exists_small {ε : L Γ} (hε : 0 < ε) : ∃ γ, ∀ x : L Γ, (∀ i ≤ γ, cf x i = 0) → |x| < ε := by
  have hne : ofLex ε ≠ 0 := hε.ne'
  refine ⟨(ofLex ε).order, fun x hx ↦ ?_⟩
  rw [← abs_of_pos hε]
  refine abs_lt_abs_of_orderTop_ofLex ?_
  rw [← order_eq_orderTop_of_ne_zero hne]
  by_cases hx0 : ofLex x = 0
  · rw [hx0, orderTop_zero]
    exact WithTop.coe_lt_top _
  · rw [← order_eq_orderTop_of_ne_zero hx0, WithTop.coe_lt_coe]
    by_contra! h
    exact hx0 (coeff_order_eq_zero.1 (hx _ h))

omit [AddCommGroup Γ] [IsOrderedAddMonoid Γ] in
/-- A small element vanishes up to a large exponent. -/
theorem exists_pos_of_lt (γ : Γ) :
    ∃ ε : L Γ, 0 < ε ∧ ∀ x : L Γ, |x| < ε → ∀ i < γ, cf x i = 0 := by
  have h1 : (0 : L Γ) < toLex (single γ 1) := by
    rw [← leadingCoeff_pos_iff]
    simp
  refine ⟨toLex (single γ 1), h1, fun x hx i hi ↦ ?_⟩
  by_contra h
  refine hx.not_gt ?_
  rw [← abs_of_pos h1]
  refine abs_lt_abs_of_orderTop_ofLex ?_
  rw [ofLex_toLex, orderTop_single one_ne_zero]
  exact (orderTop_le_of_coeff_ne_zero h).trans_lt (WithTop.coe_lt_coe.2 hi)

/-- The truncation after an exponent. -/
noncomputable def trunc (γ : Γ) (x : L Γ) : L Γ :=
  toLex ⟨fun i ↦ open Classical in if i ≤ γ then cf x i else 0,
    (ofLex x).isPWO_support.mono fun i hi ↦ by
      simp only [Function.mem_support, ne_eq, ite_eq_right_iff, not_forall] at hi
      exact hi.2⟩

open Classical in
omit [AddCommGroup Γ] [IsOrderedAddMonoid Γ] in
theorem cf_trunc (γ : Γ) (x : L Γ) (i : Γ) : cf (trunc γ x) i = if i ≤ γ then cf x i else 0 := rfl

variable (Γ) in
/-- Countable sets have strict upper bounds. -/
def CountablyBounded : Prop := ∀ u : ℕ → Γ, ∃ b, ∀ n, u n < b

omit [AddCommGroup Γ] [IsOrderedAddMonoid Γ] in
theorem exists_gt' (h : CountablyBounded Γ) (γ : Γ) : ∃ b, γ < b :=
  (h fun _ ↦ γ).imp fun _ hb ↦ hb 0

theorem uncountable (h : CountablyBounded Γ) : Uncountable' (L Γ) := by
  intro r hr
  choose γ hγ using fun n ↦ exists_small (hr n)
  obtain ⟨b, hb⟩ := h γ
  obtain ⟨ε, hε, hb'⟩ := exists_pos_of_lt b
  refine ⟨ε / 2, half_pos hε, fun n ↦ ?_⟩
  have := hγ n (ε / 2) fun i hi ↦ hb' _ (by
    rw [abs_of_pos (half_pos hε)]
    exact half_lt_self hε) i (hi.trans_lt (hb n))
  rwa [abs_of_pos (half_pos hε)] at this

noncomputable instance : TopologicalSpace (L Γ) := Preorder.topology _

instance : OrderTopology (L Γ) := ⟨rfl⟩

theorem mem_nhds_iff (h : CountablyBounded Γ) {x : L Γ} {s : Set (L Γ)} :
    s ∈ 𝓝 x ↔ ∃ γ, ∀ y, (∀ i ≤ γ, cf y i = cf x i) → y ∈ s := by
  rw [(nhds_basis_abs_sub_lt x).mem_iff]
  constructor
  · rintro ⟨ε, hε, hs⟩
    obtain ⟨γ, hγ⟩ := exists_small hε
    exact ⟨γ, fun y hy ↦ hs (hγ _ fun i hi ↦ by rw [cf_sub, hy i hi, sub_self])⟩
  · rintro ⟨γ, hγ⟩
    obtain ⟨b, hb⟩ := exists_gt' h γ
    obtain ⟨ε, hε, hb'⟩ := exists_pos_of_lt b
    refine ⟨ε, hε, fun y hy ↦ hγ y fun i hi ↦ ?_⟩
    have := hb' _ hy i (hi.trans_lt hb)
    rwa [cf_sub, sub_eq_zero] at this

theorem complete (h : CountablyBounded Γ) : Complete (L Γ) := by
  classical
  intro F hF hC
  have h1 (γ : Γ) : ∃ x : L Γ, ∀ᶠ y in F, ∀ i ≤ γ, cf y i = cf x i := by
    have h2 : {z : L Γ | ∀ i ≤ γ, cf z i = 0} ∈ 𝓝 (0 : L Γ) :=
      (mem_nhds_iff h).2 ⟨γ, fun y hy i hi ↦ hy i hi⟩
    obtain ⟨x, hx⟩ := (hC.eventually h2).curry.exists
    refine ⟨x, hx.mono fun y hy i hi ↦ ?_⟩
    have := hy i hi
    rwa [cf_sub, sub_eq_zero] at this
  choose x hx using h1
  have h2 : ∀ γ i, i ≤ γ → cf (x γ) i = cf (x i) i := fun γ i hi ↦ by
    obtain ⟨y, h3, h4⟩ := ((hx γ).and (hx i)).exists
    rw [← h3 i hi, h4 i le_rfl]
  let s : L Γ := toLex ⟨fun i ↦ cf (x i) i, by
    refine Set.isPWO_iff_isWF.2 (Set.isWF_iff_no_descending_seq.2 fun f hf hfs ↦ ?_)
    refine Set.isWF_iff_no_descending_seq.1 (ofLex (x (f 0))).isPWO_support.isWF f hf fun n ↦ ?_
    change cf (x (f 0)) (f n) ≠ 0
    rw [h2 (f 0) (f n) (hf.antitone (Nat.zero_le n))]
    exact hfs n⟩
  refine ⟨s, fun U hU ↦ ?_⟩
  obtain ⟨γ, hγ⟩ := (mem_nhds_iff h).1 hU
  filter_upwards [hx γ] with y hy
  exact hγ y fun i hi ↦ (hy i hi).trans (h2 γ i hi)

/-- The exponents of a series are at most `δ`. -/
def BoundedBy (δ : Γ) (x : L Γ) : Prop := ∀ i, cf x i ≠ 0 → i ≤ δ

theorem exists_inv_bound (h : CountablyBounded Γ) {δ : Γ} {x : L Γ} (hx : BoundedBy δ x) :
    ∃ δ', BoundedBy δ' x⁻¹ := by
  by_cases hx0 : ofLex x = 0
  · refine ⟨δ, fun i hi ↦ (hi ?_).elim⟩
    rw [show x = 0 from hx0, inv_zero]
    rfl
  -- all exponents of the series lie in a bounded subgroup
  let c : Γ := max |(ofLex x).order| |δ|
  have hc : 0 ≤ c := (abs_nonneg _).trans (le_max_right _ _)
  let Δ : AddSubgroup Γ :=
    { carrier := {g | ∃ n : ℕ, |g| ≤ n • c}
      zero_mem' := ⟨0, by simp⟩
      add_mem' := by
        rintro a b ⟨n, hn⟩ ⟨m, hm⟩
        exact ⟨n + m, (abs_add_le a b).trans ((add_le_add hn hm).trans (add_nsmul c n m).ge)⟩
      neg_mem' := by
        rintro a ⟨n, hn⟩
        exact ⟨n, by rwa [abs_neg]⟩ }
  have hxΔ : ∀ i, cf x i ≠ 0 → i ∈ Δ := fun i hi ↦ by
    refine ⟨1, ?_⟩
    rw [one_nsmul]
    refine abs_le.2 ⟨?_, (hx i hi).trans ((le_abs_self δ).trans (le_max_right _ _))⟩
    refine (neg_le_neg (le_max_left _ _)).trans ((neg_abs_le _).trans ?_)
    exact order_le_of_coeff_ne_zero hi
  obtain ⟨b, hb⟩ := h fun n ↦ n • c
  let φ : HahnSeries Δ ℝ →+* HahnSeries Γ ℝ :=
    embDomainRingHom Δ.subtype Subtype.val_injective fun _ _ ↦ Iff.rfl
  let y : HahnSeries Δ ℝ := ⟨fun i ↦ cf x i.val, by
    refine Set.isPWO_iff_isWF.2 (Set.isWF_iff_no_descending_seq.2 fun f hf hfs ↦ ?_)
    exact Set.isWF_iff_no_descending_seq.1 (ofLex x).isPWO_support.isWF (fun n ↦ (f n).val)
      (fun _ _ h ↦ hf h) hfs⟩
  have hφ : φ y = ofLex x := by
    ext i
    by_cases hi : i ∈ Δ
    · exact embDomain_mk_coeff (f := Δ.subtype) (a := ⟨i, hi⟩) Subtype.val_injective
        fun _ _ ↦ Iff.rfl
    · refine (embDomain_of_notMem_range ?_).trans ?_
      · rintro ⟨j, rfl⟩
        exact hi j.property
      · by_contra h'
        exact hi (hxΔ i (Ne.symm h'))
  refine ⟨b, fun i hi ↦ ?_⟩
  have h1 : (φ y⁻¹).coeff i ≠ 0 := by
    rw [map_inv₀, hφ]
    exact hi
  have h2 : i ∈ Δ := by
    by_contra h'
    refine h1 (embDomain_of_notMem_range ?_)
    rintro ⟨j, rfl⟩
    exact h' j.property
  obtain ⟨n, hn⟩ := h2
  exact (le_abs_self i).trans (hn.trans (hb n).le)

/-- The subfield of the series with bounded support. -/
noncomputable def K (h : CountablyBounded Γ) : Subfield (L Γ) where
  carrier := {x | ∃ δ, BoundedBy δ x}
  zero_mem' := ⟨0, fun _ hi ↦ (hi rfl).elim⟩
  one_mem' := ⟨0, fun i hi ↦ by
    by_contra h'
    exact hi (coeff_single_of_ne fun h ↦ h' h.le)⟩
  add_mem' := by
    rintro x y ⟨δ, hx⟩ ⟨ε, hy⟩
    refine ⟨max δ ε, fun i hi ↦ ?_⟩
    by_contra! h'
    refine hi ?_
    rw [cf_add, not_not.1 fun h ↦ (max_lt_iff.1 h').1.not_ge (hx i h),
      not_not.1 fun h ↦ (max_lt_iff.1 h').2.not_ge (hy i h), add_zero]
  neg_mem' := by
    rintro x ⟨δ, hx⟩
    exact ⟨δ, fun i hi ↦ hx i fun h ↦ hi (neg_eq_zero.2 h)⟩
  mul_mem' := by
    rintro x y ⟨δ, hx⟩ ⟨ε, hy⟩
    refine ⟨δ + ε, fun i hi ↦ ?_⟩
    obtain ⟨a, ha, b, hb, rfl⟩ := support_mul_subset (x := ofLex x) (y := ofLex y) hi
    exact add_le_add (hx a ha) (hy b hb)
  inv_mem' := by
    rintro x ⟨δ, hx⟩
    exact exists_inv_bound h hx

theorem dense_K (h : CountablyBounded Γ) : Dense (K h : Set (L Γ)) := by
  classical
  intro x
  refine mem_closure_iff_nhds.2 fun U hU ↦ ?_
  obtain ⟨γ, hγ⟩ := (mem_nhds_iff h).1 hU
  refine ⟨trunc γ x, hγ _ fun i hi ↦ by rw [cf_trunc, ite_eq_left hi], γ, fun i hi ↦ ?_⟩
  by_contra h'
  exact hi (by rw [cf_trunc, ite_eq_right h'])

theorem exists_notMem_K (h : CountablyBounded Γ) : ∃ p, p ∉ K h := by
  classical
  obtain ⟨r, hwo⟩ : ∃ r : Γ → Γ → Prop, IsWellOrder Γ r := ⟨WellOrderingRel, inferInstance⟩
  have hr : WellFounded r := hwo.wf
  let T : Set Γ := {a | ∀ b, r b a → b < a}
  have hT : IsCofinal T := isCofinal_setOfPred_imp_lt r
  refine ⟨toLex ⟨fun i ↦ if i ∈ T then 1 else 0, ?_⟩, ?_⟩
  · refine Set.isPWO_iff_isWF.2 (Set.isWF_iff_no_descending_seq.2 fun f hf hfs ↦ ?_)
    have h1 : ∀ n, f n ∈ T := fun n ↦ by
      by_contra h'
      exact hfs n (ite_eq_right h')
    have h2 : ∀ n, r (f (n + 1)) (f n) := fun n ↦ by
      rcases trichotomous_of r (f (n + 1)) (f n) with h3 | h3 | h3
      · exact h3
      · exact ((hf n.lt_succ_self).ne h3).elim
      · exact ((hf n.lt_succ_self).not_gt (h1 (n + 1) _ h3)).elim
    exact (wellFounded_iff_isEmpty_descending_chain.1 hr).elim ⟨f, h2⟩
  · rintro ⟨δ, hδ⟩
    obtain ⟨b, hb⟩ := exists_gt' h δ
    obtain ⟨t, ht, hbt⟩ := hT b
    refine (hb.trans_le hbt).not_ge (hδ t ?_)
    change (if t ∈ T then (1 : ℝ) else 0) ≠ 0
    rw [ite_eq_left ht]
    exact one_ne_zero

end TopologyByExample.OpenProblems.Resolved.HahnSeriesField
