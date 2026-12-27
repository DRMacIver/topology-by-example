/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.EberleinSplits
public import TopologyByExample.OpenProblems.Resolved.AmirLindenstrauss

/-!
# Weakly Eberlein compacta are Eberlein compact

A compact Hausdorff space `K` is weakly Eberlein compact if every function `K → ℝ` is in the closure
of some `σ`-compact set of continuous functions, in the topology of pointwise convergence. We show
that these are exactly the Eberlein compact spaces. This answers Problems 4, 5 and 9 of the survey
of V. V. Tkachuk in Questions and Answers in General Topology 35 (2017); the first statement was
known under `V = L` (D. Jardón and V. V. Tkachuk, Splittability over some classes of Corson compact
spaces). A weakly Eberlein compact space splits over the Eberlein compacta by the theorem of Amir
and Lindenstrauss, and a compact space with this property is Eberlein compact.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology TopologyByExample.OpenProblems.QagtPartQ2

namespace TopologyByExample.OpenProblems.Resolved.Retractions

variable {X : Type} [TopologicalSpace X] [CompactSpace X] [T2Space X]

omit [T2Space X] in
/-- For a pointwise compact set `S` of continuous functions there is a `c₀`-family which separates
all points separated by `S`. -/
theorem exists_c0Family_of_isCompact {S : Set (X → ℝ)} (hS : IsCompact S)
    (hc : ∀ s ∈ S, Continuous s) :
    ∃ F : C0Family X, ∀ x y, (∀ γ, F.f γ x = F.f γ y) → ∀ s ∈ S, s x = s y := by
  let E : X → (S → ℝ) := fun x s ↦ squash (s.val x)
  have hE : Continuous E := continuous_pi fun s ↦ continuous_squash.comp (hc s s.property)
  have hL : CompactSpace (range E) := isCompact_iff_compactSpace.1 (isCompact_range hE)
  have hSc : CompactSpace S := isCompact_iff_compactSpace.1 hS
  let Ψ : S → (range E → ℝ) := fun s l ↦ l.val s
  have hΨ : Continuous Ψ := by
    refine continuous_pi fun l ↦ ?_
    obtain ⟨_, x, rfl⟩ := l
    exact continuous_squash.comp ((continuous_apply x).comp continuous_subtypeVal)
  have hEb : EberleinCompactSpace (range E) := by
    refine eberleinCompactSpace_of_isCompact (isCompact_range hΨ) ?_ ?_ ?_
    · rintro _ ⟨s, rfl⟩
      exact (continuous_apply s).comp continuous_subtypeVal
    · rintro _ ⟨s, rfl⟩ ⟨_, x, rfl⟩
      exact abs_squash_le_one _
    · intro l l' h
      exact Subtype.ext (funext fun s ↦ h _ (mem_range_self s))
  obtain ⟨-, -, Γ, e, he, hfin⟩ := hEb.out
  let E' : X → range E := fun x ↦ ⟨E x, mem_range_self x⟩
  have hE' : Continuous E' := hE.subtype_mk _
  refine ⟨{
    Δ := Γ
    f := fun γ x ↦ e (E' x) γ
    continuous_f := fun γ ↦ (continuous_apply γ).comp (he.continuous.comp hE')
    finite := fun x ε hε ↦ hfin (E' x) ε hε }, fun x y h s hs ↦ ?_⟩
  have h1 : E' x = E' y := he.injective (funext h)
  exact squash_injective (congrFun (congrArg Subtype.val h1) ⟨s, hs⟩)

omit [T2Space X] in
/-- A weakly splittable compact space splits over the Eberlein compacta. -/
theorem splitsC0_of_isWeaklySplittable (h : IsWeaklySplittable X) : SplitsC0 X := by
  classical
  intro A
  obtain ⟨S, hSc, hS, hcl⟩ := h (A.indicator 1)
  let K : ℕ → Set (X → ℝ) := fun n ↦ Subtype.val '' compactCovering S n
  have hK (n) : IsCompact (K n) := (isCompact_compactCovering S n).image continuous_subtypeVal
  have hKS (n) : ∀ s ∈ K n, s ∈ S := by
    rintro _ ⟨s, -, rfl⟩
    exact s.property
  choose F hF using fun n ↦ exists_c0Family_of_isCompact (hK n) fun s hs ↦ hSc s (hKS n s hs)
  obtain ⟨G, hG⟩ := C0Family.exists_combine F
  refine ⟨G, fun x hx y hy ↦ ?_⟩
  by_contra hcon
  push Not at hcon
  obtain ⟨s, ⟨hsx, hsy⟩, hs⟩ := mem_closure_iff.1 hcl
    ({s | 1 / 2 < s x} ∩ {s | s y < 1 / 2})
    ((isOpen_lt continuous_const (continuous_apply x)).inter
      (isOpen_lt (continuous_apply y) continuous_const)) (by
        constructor
        · simp only [mem_ofPred_eq, indicator_of_mem hx, Pi.one_apply]
          norm_num
        · simp only [mem_ofPred_eq, indicator_of_notMem hy]
          norm_num)
  obtain ⟨n, hn⟩ := mem_iUnion.1
    ((iUnion_compactCovering S).ge (mem_univ (⟨s, hs⟩ : S)))
  have h1 : s x = s y := hF n x y (hG x y hcon n) s ⟨⟨s, hs⟩, hn, rfl⟩
  have h2 : 1 / 2 < s x := hsx
  have h3 : s y < 1 / 2 := hsy
  linarith

/-- A pointwise `c₀` family of continuous functions gives a `σ`-compact dense set of functions, so
Eberlein compact spaces are weakly Eberlein compact. -/
theorem isWeaklyEberleinCompact_of_eberlein {K : Type} [TopologicalSpace K]
    (h : EberleinCompactSpace K) : IsWeaklyEberleinCompact K := by
  classical
  obtain ⟨h1, h2, Γ, e, he, hfin⟩ := h.out
  refine ⟨h1, h2, fun f ↦ ?_⟩
  -- the coordinate functions and `0`
  let T : Set (K → ℝ) := insert 0 (range fun γ x ↦ e x γ)
  have hTc : ∀ t ∈ T, Continuous t := by
    rintro t (rfl | ⟨γ, rfl⟩)
    · exact continuous_const
    · exact (continuous_apply γ).comp he.continuous
  have hT : IsCompact T := by
    have h3 : Tendsto (fun γ x ↦ e x γ) cofinite (𝓝 (0 : K → ℝ)) := by
      rw [tendsto_pi_nhds]
      intro x
      rw [Metric.tendsto_nhds]
      intro ε hε
      refine (hfin x ε hε).subset fun γ hγ ↦ ?_
      simpa [Real.dist_eq] using hγ
    exact h3.isCompact_insert_range_of_cofinite
  have hTsp : CompactSpace T := isCompact_iff_compactSpace.1 hT
  let P (n : ℕ) : Type := Fin n → (Icc (-(n : ℝ)) n) × (Fin n → (Icc (-(n : ℝ)) n) ×
    (Icc (-(n : ℝ)) n) × T)
  let Φ (n : ℕ) : P n → K → ℝ := fun p x ↦
    ∑ i, (p i).1.val * ∏ j, (((p i).2 j).1.val * ((p i).2 j).2.2.val x + ((p i).2 j).2.1.val)
  have hΦ (n) : Continuous (Φ n) := by
    refine continuous_pi fun x ↦ continuous_finsetSum _ fun i _ ↦ ?_
    refine (continuous_subtypeVal.comp (continuous_fst.comp (continuous_apply i))).mul
      (continuous_finsetProd _ fun j _ ↦ ?_)
    have hj : Continuous fun p : P n ↦ (p i).2 j :=
      (continuous_apply j).comp (continuous_snd.comp (continuous_apply i))
    exact ((continuous_subtypeVal.comp (continuous_fst.comp hj)).mul
      ((continuous_apply x).comp (continuous_subtypeVal.comp
        (continuous_snd.comp (continuous_snd.comp hj))))).add
      (continuous_subtypeVal.comp (continuous_fst.comp (continuous_snd.comp hj)))
  refine ⟨⋃ n, range (Φ n), ?_, ?_, ?_⟩
  · intro g hg
    obtain ⟨n, p, rfl⟩ := mem_iUnion.1 hg
    refine continuous_finsetSum _ fun i _ ↦ continuous_const.mul
      (continuous_finsetProd _ fun j _ ↦ (continuous_const.mul (hTc _ ?_)).add continuous_const)
    exact ((p i).2 j).2.2.property
  · exact isSigmaCompact_iff_sigmaCompactSpace.1
      (isSigmaCompact_iUnion_of_isCompact _ fun n ↦ isCompact_range (hΦ n))
  · have hbasis := Filter.hasBasis_pi fun x ↦ Metric.nhds_basis_ball (x := f x)
    rw [← nhds_pi] at hbasis
    rw [mem_closure_iff_nhds_basis hbasis]
    rintro ⟨I, ε⟩ ⟨hI, hε⟩
    let Q := hI.toFinset
    let q := Q.equivFin
    -- separating coordinates
    have hsep (x y : K) : ∃ t : T, x ≠ y → t.val x ≠ t.val y := by
      by_cases hxy : x = y
      · exact ⟨⟨0, mem_insert _ _⟩, fun h ↦ absurd hxy h⟩
      · have h4 : e x ≠ e y := fun h ↦ hxy (he.injective h)
        obtain ⟨γ, hγ⟩ := Function.ne_iff.1 h4
        exact ⟨⟨_, mem_insert_of_mem _ (mem_range_self γ)⟩, fun _ ↦ hγ⟩
    choose t ht using hsep
    let u (x y : K) : ℝ := if x = y then 0 else 1 / ((t x y).val x - (t x y).val y)
    let w (x y : K) : ℝ := if x = y then 1 else -(t x y).val y / ((t x y).val x - (t x y).val y)
    obtain ⟨n, hn⟩ : ∃ n : ℕ, Q.card ≤ n ∧ 1 ≤ n ∧ ∀ x ∈ Q, |f x| ≤ n ∧ ∀ y ∈ Q,
        |u x y| ≤ n ∧ |w x y| ≤ n := by
      let N := Q.card + 1 + ∑ x ∈ Q, (⌈|f x|⌉₊ + ∑ y ∈ Q, (⌈|u x y|⌉₊ + ⌈|w x y|⌉₊))
      have hle (x) (hx : x ∈ Q) : ⌈|f x|⌉₊ + ∑ y ∈ Q, (⌈|u x y|⌉₊ + ⌈|w x y|⌉₊) ≤ N :=
        (Finset.single_le_sum (f := fun x ↦ ⌈|f x|⌉₊ + ∑ y ∈ Q, (⌈|u x y|⌉₊ + ⌈|w x y|⌉₊))
          (fun _ _ ↦ Nat.zero_le _) hx).trans (Nat.le_add_left _ _)
      refine ⟨N, by omega, by omega, fun x hx ↦ ⟨?_, fun y hy ↦ ?_⟩⟩
      · exact (Nat.le_ceil _).trans (Nat.cast_le.2 ((Nat.le_add_right _ _).trans (hle x hx)))
      · have h5 := (Finset.single_le_sum (f := fun y ↦ ⌈|u x y|⌉₊ + ⌈|w x y|⌉₊)
          (fun _ _ ↦ Nat.zero_le _) hy).trans ((Nat.le_add_left _ _).trans (hle x hx))
        exact ⟨(Nat.le_ceil _).trans (Nat.cast_le.2 ((Nat.le_add_right _ _).trans h5)),
          (Nat.le_ceil _).trans (Nat.cast_le.2 ((Nat.le_add_left _ _).trans h5))⟩
    obtain ⟨hQn, hn1, hn⟩ := hn
    have hn0 : (0 : ℝ) ≤ n := Nat.cast_nonneg n
    let pt (i : Fin n) : Option Q := if hi : i.val < Q.card then some (q.symm ⟨i, hi⟩) else none
    let co (r : ℝ) (hr : |r| ≤ n) : Icc (-(n : ℝ)) n := ⟨r, abs_le.1 hr⟩
    let p : P n := fun i ↦ match pt i with
      | none => (co 0 (by simp), fun _ ↦ (co 0 (by simp), co 0 (by simp), ⟨0, mem_insert _ _⟩))
      | some x => (co (f x) (hn x x.property).1, fun j ↦ match pt j with
        | none => (co 0 (by simp), co 1 (by simpa using hn1), ⟨0, mem_insert _ _⟩)
        | some y => (co (u x y) ((hn x x.property).2 y y.property).1,
            co (w x y) ((hn x x.property).2 y y.property).2, t x y))
    refine ⟨Φ n p, mem_iUnion.2 ⟨n, mem_range_self p⟩, fun x hx ↦ ?_⟩
    have hxQ : x ∈ Q := hI.mem_toFinset.2 hx
    have key : Φ n p x = f x := by
      let i₀ : Fin n := ⟨(q ⟨x, hxQ⟩).val, (q ⟨x, hxQ⟩).isLt.trans_le hQn⟩
      have hi₀ : pt i₀ = some ⟨x, hxQ⟩ := by simp [pt, i₀]
      have hpt (i : Fin n) (y : Q) (hy : pt i = some y) : i.val = (q y).val := by
        by_cases hi : i.val < Q.card
        · simp only [pt, dite_eq_left hi, Option.some.injEq] at hy
          rw [← hy, Equiv.apply_symm_apply]
        · simp [pt, hi] at hy
      simp only [Φ]
      rw [Finset.sum_eq_single i₀]
      · have h6 : ∀ j, ((p i₀).2 j).1.val * ((p i₀).2 j).2.2.val x + ((p i₀).2 j).2.1.val = 1 := by
          intro j
          simp only [p, hi₀]
          rcases hj : pt j with _ | y
          · simp [co]
          · simp only [co, u, w]
            by_cases hxy : x = y
            · simp [hxy]
            · have h7 : (t x y).val x - (t x y).val y ≠ 0 := sub_ne_zero.2 (ht x y hxy)
              simp only [ite_eq_right hxy]
              field_simp
              ring
        rw [Finset.prod_congr rfl fun j _ ↦ h6 j, Finset.prod_const_one, mul_one]
        simp only [p, hi₀, co]
      · intro i _ hi
        rcases hi' : pt i with _ | y
        · simp [p, hi', co]
        · have hyx : y.val ≠ x := by
            intro hyx
            refine hi (Fin.ext ?_)
            rw [hpt i y hi', show y = ⟨x, hxQ⟩ from Subtype.ext hyx]
          refine mul_eq_zero_of_right _ (Finset.prod_eq_zero (Finset.mem_univ i₀) ?_)
          simp only [p, hi', hi₀, co, u, w, ite_eq_right hyx]
          have h7 : (t y x).val y - (t y x).val x ≠ 0 := sub_ne_zero.2 (ht y x hyx)
          field_simp
          ring
      · exact fun h ↦ absurd (Finset.mem_univ _) h
    rw [key]
    exact Metric.mem_ball_self (hε x hx)

/-- Weakly Eberlein compact spaces are Eberlein compact. -/
theorem op0792 : TkachukWeaklyEberleinIsEberlein := fun _ _ ⟨_, _, h⟩ ↦
  eberleinCompactSpace_of_splitsC0 (splitsC0_of_isWeaklySplittable h)

/-- Weakly Eberlein compact spaces are Corson compact. -/
theorem op1363 : TkachukWeaklyEberleinIsCorson := by
  intro K _ ⟨h1, h2, h⟩
  exact CorsonGluing.corsonCompactSpace_of_splits (splitsC0_of_isWeaklySplittable h).splits

/-- The square of a weakly Eberlein compact space is weakly Eberlein compact. -/
theorem op4099 : TkachukSquareWeaklyEberlein := by
  intro K _ h
  obtain ⟨h1, h2, Γ, e, he, hfin⟩ := (op0792 K h).out
  refine isWeaklyEberleinCompact_of_eberlein ⟨inferInstance, inferInstance, Γ ⊕ Γ,
    fun x ↦ Sum.elim (e x.1) (e x.2), ?_, fun x ε hε ↦ ?_⟩
  · refine (Continuous.isClosedEmbedding (continuous_pi ?_) fun x y hxy ↦ ?_).isEmbedding
    · rintro (γ | γ)
      · exact (continuous_apply γ).comp (he.continuous.comp continuous_fst)
      · exact (continuous_apply γ).comp (he.continuous.comp continuous_snd)
    · exact Prod.ext (he.injective (funext fun γ ↦ congrFun hxy (Sum.inl γ)))
        (he.injective (funext fun γ ↦ congrFun hxy (Sum.inr γ)))
  · refine (((hfin x.1 ε hε).image Sum.inl).union ((hfin x.2 ε hε).image Sum.inr)).subset ?_
    rintro (γ | γ) hγ
    · exact Or.inl ⟨γ, hγ, rfl⟩
    · exact Or.inr ⟨γ, hγ, rfl⟩

end TopologyByExample.OpenProblems.Resolved.Retractions

end
