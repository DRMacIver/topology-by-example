/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ3

/-!
# TBE-OP-4552: Universal normal `T₁`-space of density at most `τ`

We prove `QagtPartQ3.BeshimovUniversalNormalSpaceBoundedDensity`
(Beshimov et al., QAGT 44(1), Problem 2.21, p. 9): for every infinite cardinal `τ`, there exists a
normal `T₁`-space `T` of density at most `τ` into which every normal `T₁`-space `X` of density at
most `τ` embeds topologically.

## Proof

Given `τ : Cardinal.{0}` with `ℵ₀ ≤ τ`, let `K := τ.out` (`#K = τ`, infinite) and
`J := K → Bool` (`#J = 2 ^ τ`). Take the Tychonoff cube `T := J → unitInterval`:

1. **`NormalSpace T ∧ T1Space T`:** `T` is compact Hausdorff by Tychonoff's theorem, hence normal
   and `T₁`.
2. **`topDensity T ≤ τ` (Hewitt–Marczewski–Pondiczery):** Functions `J → unitInterval` that depend
   only on finitely many coordinates `F : Finset K` and take rational values in `[0, 1]` form a
   dense subset `D ⊆ T` of cardinality at most `#(Finset K) * ℵ₀ = τ`.
3. **Universality:** Any normal `T₁`-space `X` is regular, so its regular open sets
   `RegOpen X = {R | interior (closure R) = R}` form a basis. If `X` has a dense subset `D` of
   cardinality `≤ τ`, then `R ↦ R ∩ D` injects `RegOpen X` into `Set D` (since
   `closure (D ∩ R) = closure R` for open `R`), yielding `#(RegOpen X) ≤ 2 ^ τ = #J`. Applying
   Urysohn's lemma to all pairs `(R₁, R₂)` of regular open sets with `closure R₁ ⊆ R₂` produces at
   most `#J * #J = #J` continuous maps `X → unitInterval` separating points and closed sets, which
   combine into a topological embedding `X → (J → unitInterval)`.

This formalization was generated with Gemini 4 Neon in Antigravity and submitted by
Evgenii Pavlov. Codex prepared the submission.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4552

open TopologyByExample.OpenProblems TopologyByExample.OpenProblems.QagtPartQ3
open Set Filter Topology TopologicalSpace Cardinal

/-- Rational points in `[0, 1]`. -/
abbrev RatIcc : Type := {q : ℚ // (0 : ℚ) ≤ q ∧ q ≤ 1}

/-- Coercion of `RatIcc` into `unitInterval`. -/
def ratIccToUnit (q : RatIcc) : unitInterval :=
  ⟨(q.val : ℝ), by exact_mod_cast q.property.1, by exact_mod_cast q.property.2⟩

/-- Every nonempty open set in `unitInterval` contains a rational point `ratIccToUnit q`. -/
lemma exists_ratIcc_mem_of_isOpen {V : Set unitInterval} (hVo : IsOpen V) (hVne : V.Nonempty) :
    ∃ q : RatIcc, ratIccToUnit q ∈ V := by
  obtain ⟨t, htV⟩ := hVne
  obtain ⟨ε, hεpos, hball⟩ := Metric.isOpen_iff.mp hVo t htV
  have hlt : max (0 : ℝ) ((t : ℝ) - ε) < min (1 : ℝ) ((t : ℝ) + ε) := by
    have ht0 : (0 : ℝ) ≤ t := t.property.1
    have ht1 : (t : ℝ) ≤ 1 := t.property.2
    rw [max_lt_iff, lt_min_iff, lt_min_iff]
    exact ⟨⟨by linarith, by linarith⟩, ⟨by linarith, by linarith⟩⟩
  obtain ⟨q, hq1, hq2⟩ := exists_rat_btwn hlt
  have hq0 : (0 : ℚ) ≤ q := by
    have : (0 : ℝ) ≤ (q : ℝ) := le_of_lt (lt_of_le_of_lt (le_max_left _ _) hq1)
    exact_mod_cast this
  have hq1' : q ≤ (1 : ℚ) := by
    have : (q : ℝ) ≤ 1 := le_of_lt (lt_of_lt_of_le hq2 (min_le_left _ _))
    exact_mod_cast this
  refine ⟨⟨q, hq0, hq1'⟩, hball ?_⟩
  rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq, abs_lt]
  dsimp only [ratIccToUnit]
  have hlow : (t : ℝ) - ε < (q : ℝ) := lt_of_le_of_lt (le_max_right _ _) hq1
  have hhigh : (q : ℝ) < (t : ℝ) + ε := lt_of_lt_of_le hq2 (min_le_right _ _)
  exact ⟨by linarith, by linarith⟩

/-- Hewitt–Marczewski–Pondiczery: `(K → Bool) → unitInterval` has density at most `#K` for
infinite `K`. -/
lemma exists_dense_subset_cube {K : Type} [Infinite K] :
    ∃ D : Set ((K → Bool) → unitInterval), Dense D ∧ #D ≤ #K := by
  classical
  let Idx : Type := Σ F : Finset K, (F → Bool) → RatIcc
  let eval : Idx → (K → Bool) → unitInterval :=
    fun p φ ↦ ratIccToUnit (p.2 (fun k : p.1 ↦ φ k.val))
  refine ⟨range eval, ?_, ?_⟩
  · rw [dense_iff_inter_open]
    intro U hUo ⟨f₀, hf₀⟩
    have hnhds : U ∈ 𝓝 f₀ := hUo.mem_nhds hf₀
    rw [nhds_pi, Filter.mem_pi] at hnhds
    obtain ⟨S, hSfin, V, hV, hSV⟩ := hnhds
    let Sfin : Finset (K → Bool) := hSfin.toFinset
    have hsep : ∀ p : (K → Bool) × (K → Bool), p.1 ≠ p.2 → ∃ k : K, p.1 k ≠ p.2 k := by
      intro p hne
      by_contra h
      push Not at h
      exact hne (funext h)
    let F : Finset K := (Sfin ×ˢ Sfin).biUnion fun p ↦
      if h : p.1 ≠ p.2 then {Classical.choose (hsep p h)} else ∅
    let res : (K → Bool) → (F → Bool) := fun φ k ↦ φ k.val
    have hres_inj : ∀ j₁ ∈ Sfin, ∀ j₂ ∈ Sfin, res j₁ = res j₂ → j₁ = j₂ := by
      intro j₁ hj₁ j₂ hj₂ heq
      by_contra hne
      let k := Classical.choose (hsep (j₁, j₂) hne)
      have hk_diff : j₁ k ≠ j₂ k := Classical.choose_spec (hsep (j₁, j₂) hne)
      have hkF : k ∈ F := Finset.mem_biUnion.mpr
        ⟨(j₁, j₂), Finset.mem_product.mpr ⟨hj₁, hj₂⟩, by simp [hne, k]⟩
      exact hk_diff (congrFun heq ⟨k, hkF⟩)
    have hpickQ : ∀ j ∈ Sfin, ∃ q : RatIcc, ratIccToUnit q ∈ V j := by
      intro j _
      obtain ⟨W, hWV, hWo, hf₀W⟩ := mem_nhds_iff.mp (hV j)
      obtain ⟨q, hqW⟩ := exists_ratIcc_mem_of_isOpen hWo ⟨f₀ j, hf₀W⟩
      exact ⟨q, hWV hqW⟩
    choose qS hqS using hpickQ
    let g : (F → Bool) → RatIcc := fun σ ↦
      if h : ∃ j ∈ Sfin, res j = σ then
        qS (Classical.choose h) (Classical.choose_spec h).1
      else ⟨0, le_rfl, zero_le_one⟩
    refine ⟨eval ⟨F, g⟩, ?_, ⟨⟨F, g⟩, rfl⟩⟩
    apply hSV
    intro j hjS
    have hjFin : j ∈ Sfin := hSfin.mem_toFinset.mpr hjS
    change ratIccToUnit (g (res j)) ∈ V j
    dsimp only [g]
    split_ifs with hex
    · have hEq : Classical.choose hex = j :=
        hres_inj _ (Classical.choose_spec hex).1 j hjFin (Classical.choose_spec hex).2
      have hq_mem := hqS (Classical.choose hex) (Classical.choose_spec hex).1
      simpa only [hEq] using hq_mem
    · exact False.elim (hex ⟨j, hjFin, rfl⟩)
  · refine (Cardinal.mk_range_le (f := eval)).trans ?_
    rw [Cardinal.mk_sigma]
    have hcard_fiber : ∀ F : Finset K, #((F → Bool) → RatIcc) ≤ ℵ₀ := fun F ↦ by
      have : Countable ((F → Bool) → RatIcc) := inferInstance
      exact Cardinal.mk_le_aleph0
    calc
      Cardinal.sum (fun F : Finset K ↦ #((F → Bool) → RatIcc))
          ≤ Cardinal.sum (fun _ : Finset K ↦ (ℵ₀ : Cardinal.{0})) :=
        Cardinal.sum_le_sum _ _ hcard_fiber
      _ = #(Finset K) * ℵ₀ := by
        rw [Cardinal.sum_const, Cardinal.lift_id, Cardinal.lift_id, mul_comm]
      _ = #K * ℵ₀ := by rw [Cardinal.mk_finset_of_infinite]
      _ = #K := Cardinal.mul_eq_left (Cardinal.aleph0_le_mk K) (Cardinal.aleph0_le_mk K)
          (ne_of_gt Cardinal.aleph0_pos)

/-- `topDensity ((K → Bool) → unitInterval) ≤ #K` for any infinite `K`. -/
lemma topDensity_cube_le {K : Type} [Infinite K] :
    topDensity ((K → Bool) → unitInterval) ≤ #K := by
  obtain ⟨D, hDdense, hDcard⟩ := exists_dense_subset_cube (K := K)
  unfold topDensity
  have hmem : #D ∈ {κ : Cardinal.{0} | ∃ D' : Set ((K → Bool) → unitInterval),
      Dense D' ∧ #D' = κ} := ⟨D, hDdense, rfl⟩
  exact (csInf_le (OrderBot.bddBelow _) hmem).trans hDcard

/-- Regular open subsets of a topological space `X`. -/
abbrev RegOpen (X : Type) [TopologicalSpace X] : Type :=
  {R : Set X // interior (closure R) = R}

lemma isOpen_regOpen {X : Type} [TopologicalSpace X] (R : RegOpen X) : IsOpen R.val := by
  rw [← R.property]
  exact isOpen_interior

/-- In any regular space, every open neighborhood of `x` contains a regular open neighborhood
whose closure lies inside it. -/
lemma exists_regOpen_closure_subset {X : Type} [TopologicalSpace X] [RegularSpace X]
    {x : X} {U : Set X} (hUo : IsOpen U) (hxU : x ∈ U) :
    ∃ R : RegOpen X, x ∈ R.val ∧ closure R.val ⊆ U := by
  obtain ⟨C, ⟨hCnhds, hCc⟩, hCU⟩ := (closed_nhds_basis x).mem_iff.mp (hUo.mem_nhds hxU)
  obtain ⟨V, hVC, hVo, hxV⟩ := mem_nhds_iff.mp hCnhds
  let Rset : Set X := interior (closure V)
  have hRreg : interior (closure Rset) = Rset := by
    apply Subset.antisymm
    · exact interior_mono (closure_minimal interior_subset isClosed_closure)
    · exact interior_maximal subset_closure isOpen_interior
  refine ⟨⟨Rset, hRreg⟩, ?_, ?_⟩
  · exact interior_maximal subset_closure hVo hxV
  · exact (closure_minimal (interior_subset.trans (closure_minimal hVC hCc)) hCc).trans hCU

/-- Any normal `T₁`-space `X` with `#(RegOpen X) ≤ #J` (for infinite `J`) embeds into
`J → unitInterval`. -/
lemma exists_isEmbedding_cube_of_mk_regOpen_le {X J : Type} [TopologicalSpace X]
    [NormalSpace X] [T1Space X] [Infinite J] (hcard : #(RegOpen X) ≤ #J) :
    ∃ e : X → (J → unitInterval), IsEmbedding e := by
  classical
  let GoodPair : Type := {p : RegOpen X × RegOpen X // closure p.1.val ⊆ p.2.val}
  have hGP_card : #GoodPair ≤ #J := by
    calc
      #GoodPair ≤ #(RegOpen X × RegOpen X) := Cardinal.mk_subtype_le _
      _ = #(RegOpen X) * #(RegOpen X) := by simp [Cardinal.mk_prod]
      _ ≤ #J * #J := mul_le_mul' hcard hcard
      _ = #J := Cardinal.mul_eq_self (Cardinal.aleph0_le_mk J)
  obtain ⟨ι⟩ := (Cardinal.le_def GoodPair J).mp hGP_card
  have hurysohn : ∀ p : GoodPair, ∃ φ : C(X, unitInterval),
      (∀ x ∈ closure p.val.1.val, φ x = 0) ∧ (∀ x ∈ (p.val.2.val)ᶜ, φ x = 1) := by
    intro p
    have hdisj : Disjoint (closure p.val.1.val) (p.val.2.val)ᶜ :=
      Set.disjoint_compl_right_iff_subset.mpr p.property
    obtain ⟨f, hf0, hf1, hfIcc⟩ := exists_continuous_zero_one_of_isClosed isClosed_closure
      (isOpen_regOpen p.val.2).isClosed_compl hdisj
    refine ⟨⟨fun x ↦ ⟨f x, hfIcc x⟩, f.continuous.subtype_mk hfIcc⟩, ?_, ?_⟩
    · intro x hx
      exact Subtype.ext (hf0 hx)
    · intro x hx
      exact Subtype.ext (hf1 hx)
  choose φ hφ0 hφ1 using hurysohn
  let e : X → (J → unitInterval) := fun x j ↦
    if h : ∃ p : GoodPair, ι p = j then φ (Classical.choose h) x else 0
  have he_apply : ∀ (x : X) (p : GoodPair), e x (ι p) = φ p x := by
    intro x p
    dsimp only [e]
    split_ifs with hex
    · have hEq : Classical.choose hex = p := ι.injective (Classical.choose_spec hex)
      rw [hEq]
    · exact False.elim (hex ⟨p, rfl⟩)
  have he_cont : Continuous e := by
    rw [continuous_pi_iff]
    intro j
    dsimp only [e]
    split_ifs with h
    · exact (φ (Classical.choose h)).continuous
    · exact continuous_const
  have hsep_pair : ∀ (x : X) (U : Set X), IsOpen U → x ∈ U →
      ∃ p : GoodPair, x ∈ p.val.1.val ∧ p.val.2.val ⊆ U := by
    intro x U hUo hxU
    obtain ⟨R₂, hxR₂, hR₂U⟩ := exists_regOpen_closure_subset hUo hxU
    obtain ⟨R₁, hxR₁, hR₁R₂⟩ := exists_regOpen_closure_subset (isOpen_regOpen R₂) hxR₂
    exact ⟨⟨(R₁, R₂), hR₁R₂⟩, hxR₁, subset_closure.trans hR₂U⟩
  have he_inj : Function.Injective e := by
    intro x y hxy
    by_contra hne
    obtain ⟨p, hx1, hp2⟩ := hsep_pair x {y}ᶜ isClosed_singleton.isOpen_compl hne
    have h0 : e x (ι p) = 0 := by rw [he_apply]; exact hφ0 p x (subset_closure hx1)
    have h1 : e y (ι p) = 1 := by
      rw [he_apply]
      exact hφ1 p y fun hy2 ↦ hp2 hy2 rfl
    have heq : (0 : unitInterval) = 1 := h0.symm.trans ((congrFun hxy (ι p)).trans h1)
    exact zero_ne_one heq
  have he_ind : IsInducing e := by
    rw [isInducing_iff]
    apply le_antisymm
    · exact continuous_iff_le_induced.mp he_cont
    · intro U hUo
      rw [@isOpen_iff_mem_nhds _ (TopologicalSpace.induced e inferInstance)]
      intro x hxU
      obtain ⟨p, hx1, hp2⟩ := hsep_pair x U hUo hxU
      let W : Set (J → unitInterval) := {g | g (ι p) ≠ 1}
      have hWo : IsOpen W := isClosed_singleton.isOpen_compl.preimage (continuous_apply (ι p))
      have hexW : e x ∈ W := by
        change e x (ι p) ≠ 1
        rw [he_apply, hφ0 p x (subset_closure hx1)]
        exact zero_ne_one
      have hsub : e ⁻¹' W ⊆ U := by
        intro z hzW
        by_contra hzU
        have hz2 : z ∈ (p.val.2.val)ᶜ := fun hz2 ↦ hzU (hp2 hz2)
        have hz1 : e z (ι p) = 1 := by rw [he_apply]; exact hφ1 p z hz2
        exact hzW hz1
      exact Filter.mem_of_superset
        (@IsOpen.mem_nhds _ (TopologicalSpace.induced e inferInstance) x (e ⁻¹' W) ⟨W, hWo, rfl⟩
          hexW)
        hsub
  exact ⟨e, ⟨he_ind, he_inj⟩⟩

/-- **TBE-OP-4552** is true: for every infinite cardinal `τ`, the Tychonoff cube `[0, 1]^(2^τ)`
is a universal normal `T₁`-space of density at most `τ`. -/
theorem proved : QagtPartQ3.BeshimovUniversalNormalSpaceBoundedDensity := by
  intro τ hτ
  let K : Type := τ.out
  have hKcard : #K = τ := Cardinal.mk_out τ
  have hKinf : Infinite K := Cardinal.infinite_iff.mpr (hKcard ▸ hτ)
  let J : Type := K → Bool
  have hJinf : Infinite J := by
    refine Cardinal.infinite_iff.mpr ?_
    calc
      ℵ₀ ≤ τ := hτ
      _ = #K := hKcard.symm
      _ ≤ (2 : Cardinal.{0}) ^ #K := le_of_lt (Cardinal.cantor #K)
      _ = #J := by simp [J]
  refine ⟨J → unitInterval, inferInstance, inferInstance, inferInstance, ?_, ?_⟩
  · exact hKcard ▸ topDensity_cube_le (K := K)
  · intro X _ hNorm hT1 hDens
    have hne : {κ : Cardinal.{0} | ∃ D : Set X, Dense D ∧ #D = κ}.Nonempty :=
      ⟨#(univ : Set X), univ, dense_univ, rfl⟩
    obtain ⟨D, hDdense, hDcard⟩ := csInf_mem hne
    have hDle : #D ≤ #K := hKcard.symm ▸ (hDcard.symm ▸ hDens)
    let Ψ : RegOpen X → Set D := fun R ↦ {d : D | d.val ∈ R.val}
    have hΨinj : Function.Injective Ψ := by
      intro R₁ R₂ hEq
      have hcl_eq : ∀ R : RegOpen X, closure (D ∩ R.val) = closure R.val := fun R ↦ by
        apply Subset.antisymm (closure_mono inter_subset_right)
        refine closure_minimal ?_ isClosed_closure
        intro x hxR
        rw [mem_closure_iff]
        intro U hUo hxU
        obtain ⟨y, hyUR, hyD⟩ := hDdense.inter_open_nonempty (U ∩ R.val)
          (hUo.inter (isOpen_regOpen R)) ⟨x, hxU, hxR⟩
        exact ⟨y, hyUR.1, hyD, hyUR.2⟩
      have hinter : D ∩ R₁.val = D ∩ R₂.val := by
        ext x
        constructor
        · rintro ⟨hxD, hx1⟩
          have : (⟨x, hxD⟩ : D) ∈ Ψ R₂ := hEq ▸ hx1
          exact ⟨hxD, this⟩
        · rintro ⟨hxD, hx2⟩
          have : (⟨x, hxD⟩ : D) ∈ Ψ R₁ := hEq.symm ▸ hx2
          exact ⟨hxD, this⟩
      apply Subtype.ext
      rw [← R₁.property, ← R₂.property, ← hcl_eq R₁, ← hcl_eq R₂, hinter]
    have hRegCard : #(RegOpen X) ≤ #J := by
      calc
        #(RegOpen X) ≤ #(Set D) := Cardinal.mk_le_of_injective hΨinj
        _ = (2 : Cardinal.{0}) ^ #D := Cardinal.mk_set
        _ ≤ (2 : Cardinal.{0}) ^ #K := Cardinal.power_le_power_left (by norm_num) hDle
        _ = #J := by simp [J]
    exact exists_isEmbedding_cube_of_mk_regOpen_le hRegCard

end TopologyByExample.OpenProblems.Solutions.TbeOp4552
