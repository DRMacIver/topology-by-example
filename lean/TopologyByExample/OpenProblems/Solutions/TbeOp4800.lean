/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ2

/-!
# TBE-OP-4800: Inclusion of Vitali topologies does not imply inclusion of Vitali semigroups

We disprove `QagtPartQ2.ChatyrkoNyagahakwaVitaliTopologyInclusionImpliesSemigroup`
(Chatyrko and Nyagahakwa, *Vitali selectors in topological groups and related semigroups of sets*,
QAGT 33(2), Question 3.4, p. 101).

Take `G = ℝ` with the two countable dense subgroups `Q₁ = ℚ` and `Q₂ = ℤ[1/2]` (the dyadic
rationals). Since `Q₂ ⊆ Q₁`, every Vitali `Q₁`-selector meets each `Q₂`-coset in at most one point
and therefore extends to a Vitali `Q₂`-selector. Consequently, every finite union of Vitali
`Q₁`-selectors is contained in a finite union of Vitali `Q₂`-selectors, which yields
`τ(Q₁) ⊆ τ(Q₂)`. However, because `Q₂ ⊊ Q₁` (for example `1 / 3 ∈ Q₁ \ Q₂`), no Vitali
`Q₁`-selector `V₁` can belong to `SV(Q₂)`: any member of `SV(Q₂)` contains a Vitali `Q₂`-selector,
which must meet both `0 + Q₂` and `1/3 + Q₂` and hence contain two distinct points in the single
`Q₁`-coset `Q₁`.

This formalization was generated with Gemini 4 Neon in Antigravity and submitted by
Evgenii Pavlov. Codex prepared the submission.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4800

open TopologyByExample.OpenProblems TopologyByExample.OpenProblems.QagtPartQ2
open Set Topology

/-- The subgroup `ℚ` viewed as a subset of `ℝ`. -/
private def ratSet : Set ℝ := range ((↑) : ℚ → ℝ)

/-- The subgroup `ℤ[1/2]` of dyadic rationals in `ℝ`. -/
private def dyadicSet : Set ℝ := {x : ℝ | ∃ (k : ℤ) (n : ℕ), x = (k : ℝ) / (2 : ℝ) ^ n}

private lemma zero_mem_ratSet : (0 : ℝ) ∈ ratSet := ⟨0, by simp⟩

private lemma sub_mem_ratSet {x y : ℝ} (hx : x ∈ ratSet) (hy : y ∈ ratSet) : x - y ∈ ratSet := by
  rcases hx with ⟨p, rfl⟩
  rcases hy with ⟨q, rfl⟩
  exact ⟨p - q, by push_cast; ring⟩

private lemma countable_ratSet : ratSet.Countable := countable_range _

private lemma dense_ratSet : Dense ratSet := Rat.denseRange_cast

private lemma zero_mem_dyadicSet : (0 : ℝ) ∈ dyadicSet := ⟨0, 0, by simp⟩

private lemma sub_mem_dyadicSet {x y : ℝ} (hx : x ∈ dyadicSet) (hy : y ∈ dyadicSet) :
    x - y ∈ dyadicSet := by
  rcases hx with ⟨k₁, n₁, rfl⟩
  rcases hy with ⟨k₂, n₂, rfl⟩
  refine ⟨k₁ * (2 : ℤ) ^ n₂ - k₂ * (2 : ℤ) ^ n₁, n₁ + n₂, ?_⟩
  have h1 : (2 : ℝ) ^ n₁ ≠ 0 := by positivity
  have h2 : (2 : ℝ) ^ n₂ ≠ 0 := by positivity
  push_cast
  rw [pow_add]
  field_simp

private lemma countable_dyadicSet : dyadicSet.Countable := by
  have hsub : dyadicSet ⊆ range (fun p : ℤ × ℕ => (p.1 : ℝ) / (2 : ℝ) ^ p.2) := by
    rintro x ⟨k, n, rfl⟩
    exact ⟨(k, n), rfl⟩
  exact (countable_range _).mono hsub

private lemma dense_dyadicSet : Dense dyadicSet := by
  rw [dense_iff_inter_open]
  rintro U hU ⟨x, hxU⟩
  obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.mp hU x hxU
  obtain ⟨n, hn⟩ := exists_nat_gt (1 / ε)
  have h2gt : (1 / ε : ℝ) < (2 : ℝ) ^ n := lt_trans hn (by exact_mod_cast Nat.lt_two_pow_self)
  have h2pos : (0 : ℝ) < (2 : ℝ) ^ n := by positivity
  have hstep : (1 : ℝ) / (2 : ℝ) ^ n < ε := by
    rw [div_lt_iff₀ h2pos]
    have := (div_lt_iff₀ hε).mp h2gt
    linarith
  let k : ℤ := ⌊x * (2 : ℝ) ^ n⌋
  let d : ℝ := (k : ℝ) / (2 : ℝ) ^ n
  refine ⟨d, hball ?_, ⟨k, n, rfl⟩⟩
  rw [Metric.mem_ball, Real.dist_eq, abs_lt]
  have hle : (k : ℝ) ≤ x * (2 : ℝ) ^ n := Int.floor_le _
  have hlt : x * (2 : ℝ) ^ n < (k : ℝ) + 1 := Int.lt_floor_add_one _
  constructor
  · have h1 : x - d < 1 / (2 : ℝ) ^ n := by
      have : (x - d) * (2 : ℝ) ^ n < 1 := by
        dsimp only [d]
        rw [sub_mul, div_mul_cancel₀ _ h2pos.ne']
        linarith
      rw [lt_div_iff₀ h2pos]
      linarith
    linarith
  · have h1 : d ≤ x := by
      dsimp only [d]
      exact (div_le_iff₀ h2pos).mpr hle
    linarith

private lemma dyadicSet_subset_ratSet : dyadicSet ⊆ ratSet := by
  rintro x ⟨k, n, rfl⟩
  exact ⟨(k : ℚ) / (2 : ℚ) ^ n, by push_cast; rfl⟩

private lemma one_third_mem_ratSet : ((1 : ℝ) / 3) ∈ ratSet :=
  ⟨(1 : ℚ) / 3, by push_cast; rfl⟩

private lemma one_third_not_mem_dyadicSet : ((1 : ℝ) / 3) ∉ dyadicSet := by
  rintro ⟨k, n, h⟩
  have h2pos : (0 : ℝ) < (2 : ℝ) ^ n := by positivity
  have hreal : (2 : ℝ) ^ n = 3 * (k : ℝ) := by
    have := (div_eq_div_iff (by norm_num : (3 : ℝ) ≠ 0) h2pos.ne').mp h
    linarith
  have hint : (2 : ℤ) ^ n = 3 * k := by exact_mod_cast hreal
  have hdvd : (3 : ℤ) ∣ (2 : ℤ) ^ n := ⟨k, hint⟩
  have hdvdNat : (3 : ℕ) ∣ (2 : ℕ) ^ n := by
    have : ((3 : ℕ) : ℤ) ∣ (((2 : ℕ) ^ n : ℕ) : ℤ) := by simpa using hdvd
    exact Int.ofNat_dvd.mp this
  have h32 : (3 : ℕ) ∣ 2 := Nat.Prime.dvd_of_dvd_pow Nat.prime_three hdvdNat
  omega

/-- Coset equivalence relation for a subgroup `Q ⊆ G`. -/
private def cosetSetoid {G : Type*} [AddCommGroup G] (Q : Set G)
    (h0 : (0 : G) ∈ Q) (hsub : ∀ x ∈ Q, ∀ y ∈ Q, x - y ∈ Q) : Setoid G where
  r x y := x - y ∈ Q
  iseqv :=
    { refl := fun x => by simpa using h0
      symm := fun {x y} h => by
        have := hsub 0 h0 (x - y) h
        simpa [sub_eq_add_neg, add_comm] using this
      trans := fun {x y z} hxy hyz => by
        have hneg : z - y ∈ Q := by
          have := hsub 0 h0 (y - z) hyz
          simpa [sub_eq_add_neg, add_comm] using this
        have := hsub (x - y) hxy (z - y) hneg
        simpa [sub_sub_sub_cancel_right] using this }

/-- Every subgroup admits a Vitali selector. -/
private lemma exists_vitaliSelector {G : Type*} [AddCommGroup G] (Q : Set G)
    (h0 : (0 : G) ∈ Q) (hsub : ∀ x ∈ Q, ∀ y ∈ Q, x - y ∈ Q) :
    ∃ V : Set G, IsVitaliSelector Q V := by
  let s := cosetSetoid Q h0 hsub
  let V : Set G := range (@Quotient.out G s)
  refine ⟨V, fun x => ?_⟩
  refine ⟨@Quotient.out G s (Quotient.mk s x), ⟨⟨_, rfl⟩, ?_⟩, ?_⟩
  · have heq : Quotient.mk s (@Quotient.out G s (Quotient.mk s x)) = Quotient.mk s x :=
      Quotient.out_eq _
    exact (Quotient.exact heq.symm : x - _ ∈ Q)
  · rintro v ⟨⟨c, rfl⟩, hxv⟩
    have hmk : Quotient.mk s (@Quotient.out G s c) = Quotient.mk s x :=
      (Quotient.sound hxv).symm
    rw [Quotient.out_eq] at hmk
    rw [hmk]

/-- If `Q₂ ⊆ Q₁` are subgroups, every Vitali `Q₁`-selector extends to a Vitali `Q₂`-selector. -/
private lemma exists_vitaliSelector_superset {G : Type*} [AddCommGroup G] {Q₁ Q₂ V₁ : Set G}
    (h0₁ : (0 : G) ∈ Q₁)
    (h0₂ : (0 : G) ∈ Q₂) (hsub₂ : ∀ x ∈ Q₂, ∀ y ∈ Q₂, x - y ∈ Q₂)
    (hQ : Q₂ ⊆ Q₁) (hV₁ : IsVitaliSelector Q₁ V₁) :
    ∃ V₂ : Set G, IsVitaliSelector Q₂ V₂ ∧ V₁ ⊆ V₂ := by
  classical
  let s₂ := cosetSetoid Q₂ h0₂ hsub₂
  let pick : Quotient s₂ → G := fun c =>
    if h : ∃ v ∈ V₁, Quotient.mk s₂ v = c then h.choose else @Quotient.out G s₂ c
  have hpick_mk : ∀ c, Quotient.mk s₂ (pick c) = c := fun c => by
    dsimp only [pick]
    split_ifs with h
    · exact h.choose_spec.2
    · exact Quotient.out_eq c
  refine ⟨range pick, fun x => ?_, fun v hv => ?_⟩
  · refine ⟨pick (Quotient.mk s₂ x), ⟨⟨_, rfl⟩, ?_⟩, ?_⟩
    · exact (Quotient.exact (hpick_mk (Quotient.mk s₂ x)).symm : x - _ ∈ Q₂)
    · rintro y ⟨⟨c, rfl⟩, hxy⟩
      have hmk : Quotient.mk s₂ (pick c) = Quotient.mk s₂ x := (Quotient.sound hxy).symm
      rw [hpick_mk] at hmk
      rw [hmk]
  · refine ⟨Quotient.mk s₂ v, ?_⟩
    have hex : ∃ w ∈ V₁, Quotient.mk s₂ w = Quotient.mk s₂ v := ⟨v, hv, rfl⟩
    dsimp only [pick]
    rw [dite_eq_left_of_eq_true (eq_true hex)]
    have hwV : hex.choose ∈ V₁ := hex.choose_spec.1
    have hwQ₂ : v - hex.choose ∈ Q₂ := Quotient.exact hex.choose_spec.2.symm
    exact (hV₁ v).unique ⟨hwV, hQ hwQ₂⟩ ⟨hv, by simpa using h0₁⟩

/-- Consequently, `Q₂ ⊆ Q₁` implies `τ(Q₁) ⊆ τ(Q₂)`. -/
private lemma vitaliTopology_mono {G : Type*} [AddCommGroup G] {Q₁ Q₂ : Set G}
    (h0₁ : (0 : G) ∈ Q₁)
    (h0₂ : (0 : G) ∈ Q₂) (hsub₂ : ∀ x ∈ Q₂, ∀ y ∈ Q₂, x - y ∈ Q₂)
    (hQ : Q₂ ⊆ Q₁) :
    ∀ U : Set G, @IsOpen G (vitaliTopology Q₁) U → @IsOpen G (vitaliTopology Q₂) U := by
  intro U hU
  have hle : vitaliTopology Q₂ ≤ vitaliTopology Q₁ := by
    refine le_generateFrom fun W hW => ?_
    refine TopologicalSpace.isOpen_generateFrom_of_mem ?_
    rcases hW with rfl | ⟨S₁, ⟨n, V₁, hV₁, rfl⟩, hWsub⟩
    · exact Or.inl rfl
    · right
      choose V₂ hV₂ hsubV using fun i =>
        exists_vitaliSelector_superset h0₁ h0₂ hsub₂ hQ (hV₁ i)
      refine ⟨⋃ i, V₂ i, ⟨n, V₂, hV₂, rfl⟩, hWsub.trans (iUnion_mono hsubV)⟩
  exact hle U hU

/-- Disproof of `QagtPartQ2.ChatyrkoNyagahakwaVitaliTopologyInclusionImpliesSemigroup`
(TBE-OP-4800). -/
theorem disproved : ¬ ChatyrkoNyagahakwaVitaliTopologyInclusionImpliesSemigroup := by
  intro h
  have hnotMeagre : ¬ IsMeagre (univ : Set ℝ) := by
    intro hm
    have hres : (univ : Set ℝ)ᶜ ∈ residual ℝ := hm
    simp only [compl_univ] at hres
    have hne : (∅ : Set ℝ).Nonempty := dense_of_mem_residual hres |>.nonempty
    exact hne.ne_empty rfl
  have hnotCount : ¬ Countable ℝ := not_countable_iff.mpr inferInstance
  have hSV := h ℝ inferInstance (continuous_fst.sub continuous_snd) hnotCount hnotMeagre
    ratSet dyadicSet
    zero_mem_ratSet (fun x hx y hy => sub_mem_ratSet hx hy) countable_ratSet dense_ratSet
    zero_mem_dyadicSet (fun x hx y hy => sub_mem_dyadicSet hx hy)
    countable_dyadicSet dense_dyadicSet
    (vitaliTopology_mono zero_mem_ratSet
      zero_mem_dyadicSet (fun x hx y hy => sub_mem_dyadicSet hx hy) dyadicSet_subset_ratSet)
  obtain ⟨V₁, hV₁⟩ := exists_vitaliSelector ratSet zero_mem_ratSet
    (fun x hx y hy => sub_mem_ratSet hx hy)
  have hV₁_in : InFiniteUnionVitali ratSet V₁ :=
    ⟨0, fun _ => V₁, fun _ => hV₁, (iUnion_const V₁).symm⟩
  obtain ⟨m, W, hW, hV₁_eq⟩ := hSV V₁ hV₁_in
  have hW0_sub : W 0 ⊆ V₁ := by
    rw [hV₁_eq]
    exact subset_iUnion W 0
  obtain ⟨v₀, ⟨hv₀W, hv₀Q₂⟩, _⟩ := hW 0 0
  obtain ⟨v₁, ⟨hv₁W, hv₁Q₂⟩, _⟩ := hW 0 ((1 : ℝ) / 3)
  have hv₀_mem : v₀ ∈ ratSet := by
    have := sub_mem_dyadicSet zero_mem_dyadicSet hv₀Q₂
    rw [zero_sub, zero_sub, neg_neg] at this
    exact dyadicSet_subset_ratSet this
  have hv₁_mem : v₁ ∈ ratSet := by
    have h1 := sub_mem_ratSet one_third_mem_ratSet (dyadicSet_subset_ratSet hv₁Q₂)
    simpa [sub_sub_cancel] using h1
  have heq : v₀ = v₁ := by
    have h0v₀ : 0 - v₀ ∈ ratSet := dyadicSet_subset_ratSet hv₀Q₂
    have h0v₁ : 0 - v₁ ∈ ratSet := sub_mem_ratSet zero_mem_ratSet hv₁_mem
    exact (hV₁ 0).unique ⟨hW0_sub hv₀W, h0v₀⟩ ⟨hW0_sub hv₁W, h0v₁⟩
  subst heq
  have hnegv₀ : v₀ ∈ dyadicSet := by
    have := sub_mem_dyadicSet zero_mem_dyadicSet hv₀Q₂
    simpa using this
  have hthird : ((1 : ℝ) / 3) ∈ dyadicSet := by
    have h1 := sub_mem_dyadicSet hv₁Q₂ (sub_mem_dyadicSet zero_mem_dyadicSet hnegv₀)
    simpa [sub_neg_eq_add, sub_add_cancel] using h1
  exact one_third_not_mem_dyadicSet hthird

end TopologyByExample.OpenProblems.Solutions.TbeOp4800
