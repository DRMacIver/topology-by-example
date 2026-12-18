/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Theorems.SparseTwin085
import Mathlib.Tactic.TypeStar

/-!
# A uniformly dense realcompact subspace of a non-realcompact `C_p(X)`

This file constructs a Tychonoff space `X` (`OmegaOneIsolatedTop`, obtained from `WithTop OmegaOne`
by isolating every point of `OmegaOne` while keeping the tail neighbourhoods `{⊤} ∪ [β, ω₁)` at
`⊤`) such that:

* `C_p(X)` is **not** realcompact (it contains a closed copy of `OmegaOne`);
* `C_p(X)` contains a **uniformly dense realcompact subspace** `Y`.

This formalizes a ZFC counterexample to Tkachuk's Open Problem 4.3.6 (Vol. 2, p. 543),
originally refuted by Aguilar-Velázquez, Rojas-Hernández, and Tkachuk (2023).

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.CpOmegaOneIsolatedTopRealcompact

/-! ### Countable evaluation lemma for `closure (range realEvaluation)` -/

private theorem closure_realEvaluation_mul {Y : Type*} [TopologicalSpace Y]
    {Φ : C(Y, ℝ) → ℝ} (hΦ : Φ ∈ closure (range (realEvaluation (X := Y))))
    (f g : C(Y, ℝ)) : Φ (f * g) = Φ f * Φ g := by
  have hcont : Continuous (fun z : C(Y, ℝ) → ℝ ↦ z (f * g) - z f * z g) :=
    (continuous_apply (f * g)).sub ((continuous_apply f).mul (continuous_apply g))
  have hclosed : IsClosed {z : C(Y, ℝ) → ℝ | z (f * g) - z f * z g = 0} :=
    isClosed_eq hcont continuous_const
  have hsub : range (realEvaluation (X := Y)) ⊆
      {z : C(Y, ℝ) → ℝ | z (f * g) - z f * z g = 0} := by
    rintro _ ⟨y, rfl⟩
    simp only [mem_ofPred_eq, realEvaluation, ContinuousMap.mul_apply, sub_self]
  exact sub_eq_zero.1 (closure_minimal hsub hclosed hΦ)

private theorem closure_realEvaluation_one {Y : Type*} [TopologicalSpace Y]
    {Φ : C(Y, ℝ) → ℝ} (hΦ : Φ ∈ closure (range (realEvaluation (X := Y)))) :
    Φ 1 = 1 := by
  have hclosed : IsClosed {z : C(Y, ℝ) → ℝ | z 1 = 1} :=
    isClosed_eq (continuous_apply 1) continuous_const
  have hsub : range (realEvaluation (X := Y)) ⊆ {z : C(Y, ℝ) → ℝ | z 1 = 1} := by
    rintro _ ⟨y, rfl⟩
    simp only [mem_ofPred_eq, realEvaluation, ContinuousMap.one_apply]
  exact closure_minimal hsub hclosed hΦ

/-- Any point `Φ` in the closure of `range (realEvaluation (X := Y))` simultaneously agrees with
any countable family of continuous real functions at some point `y : Y`. -/
theorem exists_eq_of_mem_closure_realEvaluation {Y : Type*} [TopologicalSpace Y]
    {Φ : C(Y, ℝ) → ℝ} (hΦ : Φ ∈ closure (range (realEvaluation (X := Y))))
    (φ : ℕ → C(Y, ℝ)) : ∃ y : Y, ∀ n : ℕ, φ n y = Φ (φ n) := by
  let term : ℕ → Y → ℝ := fun n y ↦ min ((1 / 2 : ℝ) ^ n) |φ n y - Φ (φ n)|
  have hterm_cont : ∀ n, Continuous (term n) := fun n ↦
    continuous_const.min (((φ n).continuous.sub continuous_const).abs)
  have hterm_nonneg : ∀ n y, 0 ≤ term n y := fun n y ↦
    le_min (by positivity) (abs_nonneg _)
  have hterm_bound : ∀ n y, ‖term n y‖ ≤ (1 / 2 : ℝ) ^ n := fun n y ↦ by
    rw [Real.norm_of_nonneg (hterm_nonneg n y)]
    exact min_le_left _ _
  have hsumm : Summable (fun n : ℕ ↦ (1 / 2 : ℝ) ^ n) :=
    summable_geometric_of_lt_one (by norm_num) (by norm_num)
  have hψ_cont : Continuous (fun y : Y ↦ ∑' n, term n y) :=
    continuous_tsum hterm_cont hsumm hterm_bound
  let ψ : C(Y, ℝ) := ⟨fun y ↦ ∑' n, term n y, hψ_cont⟩
  have hΦψ : Φ ψ = 0 := by
    apply le_antisymm
    · refine le_of_forall_pos_le_add fun ε hε ↦ ?_
      rw [zero_add]
      obtain ⟨N, hN⟩ : ∃ N : ℕ, (∑' n : ℕ, (1 / 2 : ℝ) ^ (n + N)) < ε / 3 := by
        have hsum_tail : Tendsto (fun N : ℕ ↦ ∑' n : ℕ, (1 / 2 : ℝ) ^ (n + N)) atTop (𝓝 0) := by
          have : (fun N : ℕ ↦ ∑' n : ℕ, (1 / 2 : ℝ) ^ (n + N)) =
              (fun N : ℕ ↦ (1 / 2 : ℝ) ^ N * 2) := by
            ext N
            have hfn : (fun n : ℕ ↦ (1 / 2 : ℝ) ^ (n + N)) =
                (fun n : ℕ ↦ (1 / 2 : ℝ) ^ N * (1 / 2 : ℝ) ^ n) :=
              funext fun n ↦ by rw [pow_add, mul_comm]
            rw [hfn, tsum_mul_left, tsum_geometric_of_lt_one (by norm_num) (by norm_num)]
            norm_num
          rw [this]
          simpa using (tendsto_pow_atTop_nhds_zero_of_lt_one (r := (1 / 2 : ℝ))
            (by norm_num) (by norm_num)).mul_const 2
        exact ((tendsto_order.1 hsum_tail).2 (ε / 3) (by linarith)).exists
      let δ : ℝ := ε / (3 * (N + 1))
      have hδ : 0 < δ := by positivity
      let U : Set (C(Y, ℝ) → ℝ) :=
        {z | |z ψ - Φ ψ| < ε / 3} ∩ ⋂ i : Fin N, {z | |z (φ i.val) - Φ (φ i.val)| < δ}
      have hUo : IsOpen U :=
        (isOpen_lt ((continuous_apply ψ).sub continuous_const).abs continuous_const).inter
          (isOpen_iInter_of_finite fun i ↦
            isOpen_lt ((continuous_apply (φ i.val)).sub continuous_const).abs continuous_const)
      have hΦU : Φ ∈ U := ⟨by simp [hε], mem_iInter.2 fun i ↦ by simp [hδ]⟩
      obtain ⟨_, hyU, ⟨y, rfl⟩⟩ := mem_closure_iff.1 hΦ U hUo hΦU
      have hyψ : |ψ y - Φ ψ| < ε / 3 := hyU.1
      have hyφ : ∀ i : Fin N, |φ i.val y - Φ (φ i.val)| < δ := fun i ↦ mem_iInter.1 hyU.2 i
      have hsumm_y : Summable (fun n ↦ term n y) :=
        Summable.of_nonneg_of_le (fun n ↦ hterm_nonneg n y) (fun n ↦ min_le_left _ _) hsumm
      have hsplit : ψ y = (∑ i ∈ Finset.range N, term i y) + ∑' n, term (n + N) y :=
        (hsumm_y.sum_add_tsum_nat_add N).symm
      have hfin_le : (∑ i ∈ Finset.range N, term i y) ≤ (N : ℝ) * δ := by
        calc ∑ i ∈ Finset.range N, term i y
            ≤ ∑ _i ∈ Finset.range N, δ := by
              refine Finset.sum_le_sum fun i hi ↦ ?_
              exact (min_le_right _ _).trans (hyφ ⟨i, Finset.mem_range.1 hi⟩).le
          _ = (N : ℝ) * δ := by simp only [Finset.sum_const, Finset.card_range, nsmul_eq_mul]
      have hNδ : (N : ℝ) * δ ≤ ε / 3 := by
        dsimp only [δ]
        have hpos : (0 : ℝ) < 3 * (N + 1) := by positivity
        rw [mul_div_assoc', div_le_iff₀ hpos]
        nlinarith
      have htail_le : (∑' n, term (n + N) y) ≤ ∑' n, (1 / 2 : ℝ) ^ (n + N) :=
        Summable.tsum_le_tsum (fun n ↦ min_le_left _ _)
          ((summable_nat_add_iff N).2 hsumm_y) ((summable_nat_add_iff N).2 hsumm)
      have hψy_le : ψ y ≤ 2 * ε / 3 := by linarith
      have hΦ_le : Φ ψ ≤ ψ y + ε / 3 := by linarith [(abs_lt.1 hyψ).1]
      linarith
    · have hclosed : IsClosed {z : C(Y, ℝ) → ℝ | 0 ≤ z ψ} :=
        isClosed_le continuous_const (continuous_apply ψ)
      have hsub : range (realEvaluation (X := Y)) ⊆ {z : C(Y, ℝ) → ℝ | 0 ≤ z ψ} := by
        rintro _ ⟨y, rfl⟩
        exact tsum_nonneg fun n ↦ hterm_nonneg n y
      exact closure_minimal hsub hclosed hΦ
  by_contra hnone
  push Not at hnone
  have hpos : ∀ y : Y, 0 < ψ y := fun y ↦ by
    obtain ⟨n, hn⟩ := hnone y
    have hsumm_y : Summable (fun k ↦ term k y) :=
      Summable.of_nonneg_of_le (fun k ↦ hterm_nonneg k y) (fun k ↦ min_le_left _ _) hsumm
    have hterm_pos : 0 < term n y := lt_min (by positivity) (abs_pos.2 (sub_ne_zero.2 hn))
    exact lt_of_lt_of_le hterm_pos (hsumm_y.le_tsum n fun k _ ↦ hterm_nonneg k y)
  let invψ : C(Y, ℝ) := ⟨fun y ↦ (ψ y)⁻¹, hψ_cont.inv₀ fun y ↦ (hpos y).ne'⟩
  have hmul : invψ * ψ = 1 := by
    ext y
    exact inv_mul_cancel₀ (hpos y).ne'
  have h1 : Φ (invψ * ψ) = 1 := hmul ▸ closure_realEvaluation_one hΦ
  rw [closure_realEvaluation_mul hΦ, hΦψ, mul_zero] at h1
  norm_num at h1

/-! ### The Tychonoff space `OmegaOneIsolatedTop` -/

/-- `OmegaOne` adjoined with a top point `top`, where every `pt α` is isolated and basic
neighbourhoods of `top` are `{top} ∪ {pt β | α ≤ β}`. -/
inductive OmegaOneIsolatedTop : Type
  /-- The non-isolated top point. -/
  | top
  /-- An isolated point indexed by `OmegaOne`. -/
  | pt (α : OmegaOne)

namespace OmegaOneIsolatedTop

instance : TopologicalSpace OmegaOneIsolatedTop where
  IsOpen U := top ∈ U → ∃ β : OmegaOne, ∀ α : OmegaOne, β ≤ α → pt α ∈ U
  isOpen_univ _ := ⟨⊥, fun _ _ ↦ mem_univ _⟩
  isOpen_inter U V hU hV htop := by
    obtain ⟨β₁, hβ₁⟩ := hU htop.1
    obtain ⟨β₂, hβ₂⟩ := hV htop.2
    exact ⟨max β₁ β₂, fun α hα ↦
      ⟨hβ₁ α ((le_max_left _ _).trans hα), hβ₂ α ((le_max_right _ _).trans hα)⟩⟩
  isOpen_sUnion S hS htop := by
    obtain ⟨U, hUS, htopU⟩ := mem_sUnion.1 htop
    obtain ⟨β, hβ⟩ := hS U hUS htopU
    exact ⟨β, fun α hα ↦ mem_sUnion.2 ⟨U, hUS, hβ α hα⟩⟩

/-- Every singleton `{pt α}` is clopen. -/
theorem isClopen_singleton_pt (α : OmegaOne) :
    IsClopen ({pt α} : Set OmegaOneIsolatedTop) := by
  refine ⟨?_, fun h ↦ by cases h⟩
  rw [← isOpen_compl_iff]
  intro _
  obtain ⟨β, hαβ⟩ := exists_gt α
  refine ⟨β, fun γ hβγ hmem ↦ ?_⟩
  have heq : γ = α := by cases hmem; rfl
  subst heq
  exact hαβ.not_ge hβγ

/-- Tail sets `{top} ∪ {pt α | β ≤ α}` are clopen. -/
theorem isClopen_tail (β : OmegaOne) :
    IsClopen ({x : OmegaOneIsolatedTop | x = top ∨ ∃ α, β ≤ α ∧ x = pt α}) := by
  refine ⟨?_, fun _ ↦ ⟨β, fun α hβα ↦ Or.inr ⟨α, hβα, rfl⟩⟩⟩
  rw [← isOpen_compl_iff]
  intro htop
  exact (htop (Or.inl rfl)).elim

/-- `OmegaOneIsolatedTop` is `T₃.₅` (completely regular and `T₀`). -/
instance t35Space : T35Space OmegaOneIsolatedTop := by
  have ht0 : T0Space OmegaOneIsolatedTop := ⟨fun x y hxy ↦ by
    cases x with
    | top =>
      cases y with
      | top => rfl
      | pt α =>
        exfalso
        have ho := (isClopen_singleton_pt α).2
        have : top ∈ ({pt α} : Set OmegaOneIsolatedTop) := (hxy.mem_open_iff ho).2 rfl
        cases this
    | pt α =>
      cases y with
      | top =>
        exfalso
        have ho := (isClopen_singleton_pt α).2
        have : top ∈ ({pt α} : Set OmegaOneIsolatedTop) := (hxy.mem_open_iff ho).1 rfl
        cases this
      | pt β =>
        have ho := (isClopen_singleton_pt α).2
        have : pt β ∈ ({pt α} : Set OmegaOneIsolatedTop) := (hxy.mem_open_iff ho).1 rfl
        cases this; rfl⟩
  have hcr : CompletelyRegularSpace OmegaOneIsolatedTop := by
    refine ⟨fun x K hK hxK ↦ ?_⟩
    classical
    cases x with
    | pt α =>
      let f : OmegaOneIsolatedTop → unitInterval := fun z ↦ if z = pt α then 0 else 1
      have hf : Continuous f := by
        refine continuous_def.2 fun U _ ↦ ?_
        have hcl := isClopen_singleton_pt α
        by_cases h0 : (0 : unitInterval) ∈ U <;> by_cases h1 : (1 : unitInterval) ∈ U
        · convert isOpen_univ; ext z; by_cases h : z = pt α <;> simp [f, h, h0, h1]
        · convert hcl.2; ext z; by_cases h : z = pt α <;> simp [f, h, h0, h1]
        · convert hcl.1.isOpen_compl; ext z; by_cases h : z = pt α <;> simp [f, h, h0, h1]
        · convert isOpen_empty; ext z; by_cases h : z = pt α <;> simp [f, h, h0, h1]
      refine ⟨f, hf, by simp [f], fun y hy ↦ by
        have hne : y ≠ pt α := fun h ↦ hxK (h ▸ hy)
        simp [f, hne]⟩
    | top =>
      obtain ⟨β, hβ⟩ := hK.isOpen_compl hxK
      let T : Set OmegaOneIsolatedTop := {z | z = top ∨ ∃ α, β ≤ α ∧ z = pt α}
      have hTcl : IsClopen T := isClopen_tail β
      let f : OmegaOneIsolatedTop → unitInterval := fun z ↦ if z ∈ T then 0 else 1
      have hf : Continuous f := by
        refine continuous_def.2 fun U _ ↦ ?_
        by_cases h0 : (0 : unitInterval) ∈ U <;> by_cases h1 : (1 : unitInterval) ∈ U
        · convert isOpen_univ; ext z; by_cases h : z ∈ T <;> simp [f, h, h0, h1]
        · convert hTcl.2; ext z; by_cases h : z ∈ T <;> simp [f, h, h0, h1]
        · convert hTcl.1.isOpen_compl; ext z; by_cases h : z ∈ T <;> simp [f, h, h0, h1]
        · convert isOpen_empty; ext z; by_cases h : z ∈ T <;> simp [f, h, h0, h1]
      refine ⟨f, hf, by simp [f, T], fun y hy ↦ by
        have hnotT : y ∉ T := by
          rintro (rfl | ⟨α, hβα, rfl⟩)
          · exact hxK hy
          · exact hβ α hβα hy
        simp [f, hnotT]⟩
  exact ⟨⟩

/-- Every continuous real function on `OmegaOneIsolatedTop` is eventually constant. -/
theorem eventually_const (f : {f : OmegaOneIsolatedTop → ℝ // Continuous f}) :
    ∃ β : OmegaOne, ∀ α : OmegaOne, β ≤ α → f.val (pt α) = f.val top := by
  have hnhds : ∀ n : ℕ, ∃ β : OmegaOne, ∀ α : OmegaOne, β ≤ α →
      |f.val (pt α) - f.val top| < 1 / (n + 1 : ℝ) := fun n ↦ by
    have hopen : IsOpen (f.val ⁻¹' Metric.ball (f.val top) (1 / (n + 1 : ℝ))) :=
      Metric.isOpen_ball.preimage f.property
    obtain ⟨β, hβ⟩ := hopen (Metric.mem_ball_self (by positivity))
    exact ⟨β, fun α hβα ↦ by simpa [Real.dist_eq] using hβ α hβα⟩
  choose βseq hβseq using hnhds
  obtain ⟨β, hβ⟩ := OmegaOne.bddAbove_of_countable (countable_range βseq)
  refine ⟨β, fun α hβα ↦ ?_⟩
  have hzero : |f.val (pt α) - f.val top| = 0 := by
    by_contra hne
    have hpos : 0 < |f.val (pt α) - f.val top| := lt_of_le_of_ne (abs_nonneg _) (Ne.symm hne)
    obtain ⟨n, hn⟩ := exists_nat_one_div_lt hpos
    exact (hβseq n α ((hβ ⟨n, rfl⟩).trans hβα)).not_ge hn.le
  exact sub_eq_zero.1 (abs_eq_zero.1 hzero)

end OmegaOneIsolatedTop

/-! ### `C_p(OmegaOneIsolatedTop)` is not realcompact -/

/-- Underlying type of `C_p(OmegaOneIsolatedTop)`. -/
abbrev CpX : Type := {f : OmegaOneIsolatedTop → ℝ // Continuous f}

/-- Continuous indicator function on `OmegaOneIsolatedTop` equal to `1` on `[0, α)` and `0` on
`[α, ω₁) ∪ {top}`. -/
private noncomputable def evalAt (α : OmegaOne) : CpX :=
  ⟨fun x ↦ match x with
    | OmegaOneIsolatedTop.top => 0
    | OmegaOneIsolatedTop.pt β => if α ≤ β then 0 else 1, by
    classical
    refine continuous_def.2 fun U _ ↦ ?_
    intro htop
    refine ⟨α, fun β hαβ ↦ ?_⟩
    simpa [hαβ] using htop⟩

/-- `evalAt : OmegaOne → CpX` is a closed embedding, so `CpX` is not realcompact. -/
theorem not_realcompactSpace_cpX : ¬ RealcompactSpace CpX := by
  intro hrc
  have hcont : Continuous evalAt := by
    refine Continuous.subtype_mk (continuous_pi fun x ↦ ?_) _
    cases x with
    | top =>
      exact continuous_const
    | pt β =>
      refine continuous_def.2 fun U _ ↦ ?_
      have hIic : IsClopen (Iic β) := ⟨isClosed_Iic, OmegaOne.isOpen_Iic β⟩
      by_cases h0 : (0 : ℝ) ∈ U <;> by_cases h1 : (1 : ℝ) ∈ U
      · convert isOpen_univ
        ext α; by_cases h : α ≤ β <;> simp [h, h0, h1]
      · convert hIic.2
        ext α; by_cases h : α ≤ β <;> simp [h, h0, h1]
      · convert hIic.1.isOpen_compl
        ext α
        by_cases h : α ≤ β
        · simp only [mem_preimage, h, ↓reduceIte, h0, compl_Iic, mem_Ioi, false_iff, not_lt]
        · simp only [mem_preimage, h, ↓reduceIte, h1, compl_Iic, mem_Ioi, true_iff]
          exact lt_of_not_ge h
      · convert isOpen_empty
        ext α; by_cases h : α ≤ β <;> simp [h, h0, h1]
  have hinj : Function.Injective evalAt := fun α₁ α₂ h ↦ by
    by_contra hne
    rcases lt_or_gt_of_ne hne with hlt | hgt
    · have := congrFun (congrArg Subtype.val h) (OmegaOneIsolatedTop.pt α₁)
      simp only [evalAt, Std.le_refl, ↓reduceIte, hlt.not_ge, zero_ne_one] at this
    · have := congrFun (congrArg Subtype.val h) (OmegaOneIsolatedTop.pt α₂)
      simp only [evalAt, hgt.not_ge, ↓reduceIte, Std.le_refl, one_ne_zero] at this
  have hclosed_range : IsClosed (range evalAt) := by
    rw [← closure_subset_iff_isClosed]
    intro f hf
    have htop : f.val OmegaOneIsolatedTop.top = 0 := by
      have hcl : IsClosed {g : CpX | g.val OmegaOneIsolatedTop.top = 0} :=
        isClosed_eq ((continuous_apply OmegaOneIsolatedTop.top).comp continuous_subtypeVal)
          continuous_const
      exact closure_minimal (by rintro _ ⟨α, rfl⟩; rfl) hcl hf
    have h01 : ∀ β : OmegaOne, f.val (OmegaOneIsolatedTop.pt β) = 0 ∨
        f.val (OmegaOneIsolatedTop.pt β) = 1 := fun β ↦ by
      have hcl : IsClosed {g : CpX | g.val (OmegaOneIsolatedTop.pt β) = 0 ∨
          g.val (OmegaOneIsolatedTop.pt β) = 1} :=
        (isClosed_eq ((continuous_apply (OmegaOneIsolatedTop.pt β)).comp continuous_subtypeVal)
          continuous_const).union
          (isClosed_eq ((continuous_apply (OmegaOneIsolatedTop.pt β)).comp continuous_subtypeVal)
            continuous_const)
      refine closure_minimal ?_ hcl hf
      rintro _ ⟨α, rfl⟩
      by_cases h : α ≤ β <;> simp [evalAt, h]
    have hanti : ∀ β₁ β₂ : OmegaOne, β₁ ≤ β₂ →
        f.val (OmegaOneIsolatedTop.pt β₂) ≤ f.val (OmegaOneIsolatedTop.pt β₁) := fun β₁ β₂ hle ↦ by
      have hcl : IsClosed {g : CpX |
          g.val (OmegaOneIsolatedTop.pt β₂) ≤ g.val (OmegaOneIsolatedTop.pt β₁)} :=
        isClosed_le ((continuous_apply (OmegaOneIsolatedTop.pt β₂)).comp continuous_subtypeVal)
          ((continuous_apply (OmegaOneIsolatedTop.pt β₁)).comp continuous_subtypeVal)
      refine closure_minimal ?_ hcl hf
      rintro _ ⟨α, rfl⟩
      by_cases h1 : α ≤ β₁
      · simp only [evalAt, mem_ofPred_eq, h1.trans hle, ↓reduceIte, h1, Std.le_refl]
      · by_cases h2 : α ≤ β₂ <;> simp [evalAt, h1, h2]
    obtain ⟨γ, hγ⟩ := OmegaOneIsolatedTop.eventually_const f
    have hS_ne : {β : OmegaOne | f.val (OmegaOneIsolatedTop.pt β) = 0}.Nonempty :=
      ⟨γ, (hγ γ le_rfl).trans htop⟩
    obtain ⟨α₀, hα₀, hmin⟩ := WellFounded.has_min wellFounded_lt
      {β : OmegaOne | f.val (OmegaOneIsolatedTop.pt β) = 0} hS_ne
    refine ⟨α₀, Subtype.ext (funext fun x ↦ ?_)⟩
    cases x with
    | top => exact htop.symm
    | pt β =>
      by_cases h : α₀ ≤ β
      · have hle := hanti α₀ β h
        rcases h01 β with h0 | h1
        · simp only [evalAt, h, ↓reduceIte, h0]
        · rw [hα₀, h1] at hle; norm_num at hle
      · have hlt : β < α₀ := lt_of_not_ge h
        rcases h01 β with h0 | h1
        · exact (hmin β h0 hlt).elim
        · simp only [evalAt, h, ↓reduceIte, h1]
  have hind : IsInducing evalAt := by
    rw [isInducing_iff_nhds]
    intro α
    apply le_antisymm
    · exact hcont.continuousAt.tendsto.le_comap
    · intro s hs
      rw [mem_nhds_iff] at hs
      obtain ⟨U, hUs, hUo, hαU⟩ := hs
      obtain ⟨b, hb⟩ : ∃ b : OmegaOne, α < b := exists_gt α
      by_cases hbot : α = ⊥
      · subst hbot
        have hopen_pt : IsOpen {g : CpX | g.val (OmegaOneIsolatedTop.pt ⊥) < 1 / 2} :=
          isOpen_lt ((continuous_apply (OmegaOneIsolatedTop.pt ⊥)).comp continuous_subtypeVal)
            continuous_const
        refine Filter.mem_comap.2 ⟨{g : CpX | g.val (OmegaOneIsolatedTop.pt ⊥) < 1 / 2},
          hopen_pt.mem_nhds (by simp [evalAt]), fun γ hγ ↦ ?_⟩
        have hγ0 : γ ≤ ⊥ := by
          by_contra hne
          have h1 : (evalAt γ).val (OmegaOneIsolatedTop.pt ⊥) = 1 := by simp only [evalAt, hne,
              ↓reduceIte]
          change (evalAt γ).val (OmegaOneIsolatedTop.pt ⊥) < 1 / 2 at hγ
          rw [h1] at hγ; norm_num at hγ
        rw [le_bot_iff.1 hγ0]
        exact hUs hαU
      · have hgt : ⊥ < α := bot_lt_iff_ne_bot.2 hbot
        obtain ⟨l, u, ⟨hlα, hαu⟩, hsub⟩ :=
          (mem_nhds_iff_exists_Ioo_subset' ⟨⊥, hgt⟩ ⟨b, hb⟩).1 (hUo.mem_nhds hαU)
        let V : Set CpX :=
          {g : CpX | 1 / 2 < g.val (OmegaOneIsolatedTop.pt l)} ∩
          {g : CpX | g.val (OmegaOneIsolatedTop.pt α) < 1 / 2}
        have hVo : IsOpen V :=
          (isOpen_lt continuous_const
            ((continuous_apply (OmegaOneIsolatedTop.pt l)).comp continuous_subtypeVal)).inter
          (isOpen_lt ((continuous_apply (OmegaOneIsolatedTop.pt α)).comp continuous_subtypeVal)
            continuous_const)
        refine Filter.mem_comap.2 ⟨V, hVo.mem_nhds ⟨by simp [evalAt, hlα.not_ge]; norm_num,
          by simp [evalAt]⟩, fun γ hγ ↦ ?_⟩
        have hlγ : l < γ := by
          by_contra hle
          have h0 : (evalAt γ).val (OmegaOneIsolatedTop.pt l) = 0 := by
            simp only [evalAt, le_of_not_gt hle, ↓reduceIte]
          have hγ1 : 1 / 2 < (evalAt γ).val (OmegaOneIsolatedTop.pt l) := hγ.1
          rw [h0] at hγ1; norm_num at hγ1
        have hγα : γ ≤ α := by
          by_contra hlt
          have h1 : (evalAt γ).val (OmegaOneIsolatedTop.pt α) = 1 := by
            simp only [evalAt, hlt, ↓reduceIte]
          have hγ2 : (evalAt γ).val (OmegaOneIsolatedTop.pt α) < 1 / 2 := hγ.2
          rw [h1] at hγ2; norm_num at hγ2
        exact hUs (hsub ⟨hlγ, hγα.trans_lt hαu⟩)
  have hce : IsClosedEmbedding evalAt := ⟨⟨hind, hinj⟩, hclosed_range⟩
  have hrc_om : RealcompactSpace OmegaOne := RealcompactSpace.of_closedEmbedding hce
  exact OmegaOne.not_compactSpace RealcompactSpace.compactSpace

/-! ### A uniformly dense realcompact subspace of `CpX` -/

/-- Equivalence relation `x ~ y ↔ ∃ q : ℚ, x - y = q` on `ℝ`. -/
private def ratSetoid : Setoid ℝ where
  r x y := ∃ q : ℚ, x - y = q
  iseqv :=
    ⟨fun _ ↦ ⟨0, by simp⟩,
     fun ⟨q, hq⟩ ↦ ⟨-q, by push_cast; linarith⟩,
     fun ⟨q₁, h1⟩ ⟨q₂, h2⟩ ↦ ⟨q₁ + q₂, by push_cast; linarith⟩⟩

/-- There exists a map `γ : ℝ → OmegaOne` whose fibers are all dense in `ℝ`. -/
private theorem exists_dense_fibers_map :
    ∃ γ : ℝ → OmegaOne, ∀ β : OmegaOne, Dense {r : ℝ | γ r = β} := by
  let Q := Quotient ratSetoid
  have hcard_Q : Cardinal.continuum ≤ Cardinal.mk Q := by
    by_contra hlt
    push Not at hlt
    have hle : Cardinal.mk ℝ ≤
        Cardinal.sum (fun c : Q ↦ Cardinal.mk {x : ℝ // Quotient.mk ratSetoid x = c}) := by
      let f : ℝ → Σ c : Q, {x : ℝ // Quotient.mk ratSetoid x = c} :=
        fun x ↦ ⟨Quotient.mk ratSetoid x, ⟨x, rfl⟩⟩
      have hf : Function.Injective f := fun _ _ h ↦ by
        have := congrArg (fun p : Σ c : Q, {x : ℝ // Quotient.mk ratSetoid x = c} ↦ p.2.val) h
        exact this
      calc Cardinal.mk ℝ
          ≤ Cardinal.mk (Σ c : Q, {x : ℝ // Quotient.mk ratSetoid x = c}) :=
            Cardinal.mk_le_of_injective hf
        _ = Cardinal.sum (fun c : Q ↦ Cardinal.mk {x : ℝ // Quotient.mk ratSetoid x = c}) :=
            Cardinal.mk_sigma _
    have hfib : ∀ c : Q, Cardinal.mk {x : ℝ // Quotient.mk ratSetoid x = c} ≤ Cardinal.aleph0 := by
      intro c
      obtain ⟨x₀, rfl⟩ := Quotient.exists_rep c
      have hinj : Function.Injective
          (fun y : {x : ℝ // Quotient.mk ratSetoid x = Quotient.mk ratSetoid x₀} ↦
            (Quotient.exact y.property).choose) := fun a b hab ↦ by
        apply Subtype.ext
        have ha := (Quotient.exact a.property).choose_spec
        have hb := (Quotient.exact b.property).choose_spec
        change (Quotient.exact a.property).choose = (Quotient.exact b.property).choose at hab
        rw [hab] at ha
        linarith
      exact (Cardinal.mk_le_of_injective hinj).trans (by simp)
    have hsum : Cardinal.sum (fun c : Q ↦ Cardinal.mk {x : ℝ // Quotient.mk ratSetoid x = c}) ≤
        Cardinal.mk Q * Cardinal.aleph0 := by
      calc Cardinal.sum (fun c : Q ↦ Cardinal.mk {x : ℝ // Quotient.mk ratSetoid x = c})
          ≤ Cardinal.sum (fun _ : Q ↦ Cardinal.aleph0) := Cardinal.sum_le_sum _ _ hfib
        _ = Cardinal.mk Q * Cardinal.aleph0 := by simp only [sum_const, lift_eq_id, id_eq]
    have hmul : Cardinal.mk Q * Cardinal.aleph0 < Cardinal.continuum :=
      Cardinal.mul_lt_of_lt Cardinal.aleph0_le_continuum hlt Cardinal.aleph0_lt_continuum
    rw [Cardinal.mk_real] at hle
    exact (hle.trans hsum).not_gt hmul
  have hcard_om : Cardinal.mk OmegaOne ≤ Cardinal.mk Q := by
    have hom : Cardinal.mk OmegaOne = Cardinal.aleph 1 := by
      change Cardinal.mk (Ordinal.omega 1).ToType = _
      rw [Cardinal.mk_toType]
      simp only [Ordinal.card_omega]
    rw [hom]
    have h1 : Cardinal.aleph 1 ≤ Cardinal.continuum := by
      rw [← Cardinal.succ_aleph0]
      exact Order.succ_le_of_lt Cardinal.aleph0_lt_continuum
    exact h1.trans hcard_Q
  obtain ⟨e⟩ := (Cardinal.le_def OmegaOne Q).1 hcard_om
  have hne : Nonempty OmegaOne := ⟨⊥⟩
  let ψ : Q → OmegaOne := Function.invFun e
  have hsurj : Function.Surjective ψ := Function.invFun_surjective e.injective
  refine ⟨fun r ↦ ψ (Quotient.mk ratSetoid r), fun β ↦ ?_⟩
  obtain ⟨c, hc⟩ := hsurj β
  obtain ⟨r₀, rfl⟩ := Quotient.exists_rep c
  rw [Metric.dense_iff]
  intro x ε hε
  obtain ⟨q, hq1, hq2⟩ := exists_rat_btwn (show x - r₀ - ε < x - r₀ + ε by linarith)
  refine ⟨r₀ + q, ?_, ?_⟩
  · rw [Metric.mem_ball, Real.dist_eq, abs_lt]
    constructor <;> linarith
  · change ψ (Quotient.mk ratSetoid (r₀ + q)) = β
    have heq : Quotient.mk ratSetoid (r₀ + q) = Quotient.mk ratSetoid r₀ :=
      Quotient.sound ⟨q, by ring⟩
    rw [heq, hc]

/-- `CpX` contains a uniformly dense realcompact subspace. -/
theorem exists_uniformlyDense_realcompact :
    ∃ Y : Set CpX,
      (∀ f : CpX, ∃ s : ℕ → CpX, (∀ n, s n ∈ Y) ∧
        ∀ ε : ℝ, 0 < ε → ∃ N : ℕ, ∀ n ≥ N, ∀ x : OmegaOneIsolatedTop,
          |(s n).val x - f.val x| < ε) ∧
      RealcompactSpace ↥Y := by
  obtain ⟨γ, hγdense⟩ := exists_dense_fibers_map
  let Y : Set CpX :=
    {f : CpX | ∀ α : OmegaOne, γ (f.val OmegaOneIsolatedTop.top) ≤ α →
      f.val (OmegaOneIsolatedTop.pt α) = f.val OmegaOneIsolatedTop.top}
  refine ⟨Y, ?_, ?_⟩
  · -- Uniform density of `Y` in `CpX`
    intro f
    obtain ⟨β, hβ⟩ := OmegaOneIsolatedTop.eventually_const f
    have happrox : ∀ n : ℕ, ∃ c : ℝ,
        γ c = β ∧ |c - f.val OmegaOneIsolatedTop.top| < 1 / (n + 1 : ℝ) := fun n ↦ by
        obtain ⟨c, hcball, hcγ⟩ := Metric.dense_iff.1 (hγdense β)
          (f.val OmegaOneIsolatedTop.top) (1 / (n + 1 : ℝ)) (by positivity)
        exact ⟨c, hcγ, by simpa [Real.dist_eq] using hcball⟩
    choose c hcγ hcdist using happrox
    let s : ℕ → CpX := fun n ↦
      ⟨fun x ↦ f.val x + (c n - f.val OmegaOneIsolatedTop.top),
        f.property.add continuous_const⟩
    refine ⟨s, fun n ↦ ?_, fun ε hε ↦ ?_⟩
    · intro α hα
      have htop : (s n).val OmegaOneIsolatedTop.top = c n := by simp only [add_sub_cancel, s]
      rw [htop, hcγ n] at hα
      simp only [s, hβ α hα, add_sub_cancel]
    · obtain ⟨N, hN⟩ := exists_nat_one_div_lt hε
      refine ⟨N, fun n hn x ↦ ?_⟩
      have hsub : (s n).val x - f.val x = c n - f.val OmegaOneIsolatedTop.top := by
        simp [s]
      rw [hsub]
      refine (hcdist n).trans_le ?_
      have hle : (1 : ℝ) / (n + 1 : ℝ) ≤ 1 / (N + 1 : ℝ) := by
        gcongr
      exact hle.trans hN.le
  · -- Realcompactness of `↥Y`
    have ht35 : T35Space ↥Y := by
      have : T35Space CpX := inferInstance
      infer_instance
    have hind : IsInducing (realEvaluation (X := ↥Y)) := by
      rw [isInducing_iff_nhds]
      intro y
      apply le_antisymm
      · exact continuous_realEvaluation.continuousAt.tendsto.le_comap
      · intro s hs
        rw [mem_nhds_iff] at hs
        obtain ⟨U, hUs, hUo, hyU⟩ := hs
        obtain ⟨φ, hφc, hφy, hφU⟩ :=
          CompletelyRegularSpace.completely_regular_isOpen y U hUo hyU
        let φc : C(↥Y, ℝ) := ⟨fun z ↦ (φ z).val, continuous_subtypeVal.comp hφc⟩
        refine Filter.mem_comap.2 ⟨{z : C(↥Y, ℝ) → ℝ | z φc < 1 / 2},
          (isOpen_lt (continuous_apply φc) continuous_const).mem_nhds (by
            change (φ y).val < 1 / 2; rw [hφy]; norm_num),
          fun y' hy' ↦ hUs (by
            by_contra hy'U
            have h1 : φ y' = 1 := hφU hy'U
            change (φ y').val < 1 / 2 at hy'
            rw [h1] at hy'; norm_num at hy')⟩
    have hinj : Function.Injective (realEvaluation (X := ↥Y)) := fun y₁ y₂ h ↦ by
      by_contra hne
      obtain ⟨φ, hφc, hφne⟩ := separatesPoints_continuous_of_t35Space hne
      exact hφne (congrFun h ⟨φ, hφc⟩)
    have hclosed : IsClosed (range (realEvaluation (X := ↥Y))) := by
      rw [← closure_subset_iff_isClosed]
      intro Φ hΦ
      let ev : OmegaOneIsolatedTop → C(↥Y, ℝ) := fun x ↦
        ⟨fun y ↦ y.val.val x,
          (continuous_apply x).comp (continuous_subtypeVal.comp continuous_subtypeVal)⟩
      let r₀ : ℝ := Φ (ev OmegaOneIsolatedTop.top)
      let β₀ : OmegaOne := γ r₀
      have htail : ∀ α : OmegaOne, β₀ ≤ α → Φ (ev (OmegaOneIsolatedTop.pt α)) = r₀ := fun α hα ↦ by
        let fam : ℕ → C(↥Y, ℝ) := fun n ↦
          if n = 0 then ev OmegaOneIsolatedTop.top else ev (OmegaOneIsolatedTop.pt α)
        obtain ⟨y, hy⟩ := exists_eq_of_mem_closure_realEvaluation hΦ fam
        have h0 : y.val.val OmegaOneIsolatedTop.top = r₀ := by simpa [fam, ev, r₀] using hy 0
        have h1 : y.val.val (OmegaOneIsolatedTop.pt α) = Φ (ev (OmegaOneIsolatedTop.pt α)) := by
          simpa [fam, ev] using hy 1
        have hyY := y.property α (by rwa [h0])
        rw [← h1, hyY, h0]
      have hIic_count : (Iic β₀).Countable := OmegaOne.countable_Iic β₀
      have : Countable (Iic β₀) := hIic_count.to_subtype
      have hIic_ne : Nonempty (Iic β₀) := ⟨⟨β₀, mem_Iic.2 le_rfl⟩⟩
      obtain ⟨enum, henum⟩ := exists_surjective_nat (Iic β₀)
      let baseFam : ℕ → C(↥Y, ℝ)
        | 0 => ev OmegaOneIsolatedTop.top
        | n + 1 => ev (OmegaOneIsolatedTop.pt (enum n).val)
      obtain ⟨y₀, hy₀⟩ := exists_eq_of_mem_closure_realEvaluation hΦ baseFam
      have hy₀_top : y₀.val.val OmegaOneIsolatedTop.top = r₀ := by
        simpa [baseFam, ev, r₀] using hy₀ 0
      have hy₀_all : ∀ x : OmegaOneIsolatedTop, y₀.val.val x = Φ (ev x) := fun x ↦ by
        cases x with
        | top => exact hy₀_top
        | pt α =>
          by_cases h : β₀ ≤ α
          · rw [y₀.property α (by rwa [hy₀_top]), hy₀_top, htail α h]
          · have hle : α ≤ β₀ := le_of_not_ge h
            obtain ⟨n, hn⟩ := henum ⟨α, hle⟩
            have hval : (enum n).val = α := congrArg Subtype.val hn
            simpa only [hval, ContinuousMap.coe_mk, ev, baseFam] using hy₀ (n + 1)
      refine ⟨y₀, funext fun φ ↦ ?_⟩
      let extFam : ℕ → C(↥Y, ℝ)
        | 0 => φ
        | 1 => ev OmegaOneIsolatedTop.top
        | n + 2 => ev (OmegaOneIsolatedTop.pt (enum n).val)
      obtain ⟨y₁, hy₁⟩ := exists_eq_of_mem_closure_realEvaluation hΦ extFam
      have hy₁_top : y₁.val.val OmegaOneIsolatedTop.top = r₀ := by
        simpa [extFam, ev, r₀] using hy₁ 1
      have hy₁_eq : y₁ = y₀ := by
        apply Subtype.ext
        apply Subtype.ext
        funext x
        rw [hy₀_all x]
        cases x with
        | top => exact hy₁_top
        | pt α =>
          by_cases h : β₀ ≤ α
          · rw [y₁.property α (by rwa [hy₁_top]), hy₁_top, htail α h]
          · have hle : α ≤ β₀ := le_of_not_ge h
            obtain ⟨n, hn⟩ := henum ⟨α, hle⟩
            have hval : (enum n).val = α := congrArg Subtype.val hn
            simpa only [hval, ContinuousMap.coe_mk, ev, extFam] using hy₁ (n + 2)
      have hφ : φ y₁ = Φ φ := by simpa only using hy₁ 0
      rw [hy₁_eq] at hφ
      exact hφ
    exact ⟨⟨⟨hind, hinj⟩, hclosed⟩⟩

end TopologyByExample.CpOmegaOneIsolatedTopRealcompact
