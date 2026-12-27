/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.CountableFunctions
public import TopologyByExample.Forcing.Cardinals.FiniteSubsets
public import TopologyByExample.Forcing.Combinatorics.ClubIntersections
public import TopologyByExample.Forcing.MartinAxiom.Hechler
public import TopologyByExample.Forcing.MartinAxiom.SouslinTrees
public import TopologyByExample.Forcing.MartinAxiom.Towers
public import TopologyByExample.Forcing.MartinAxiom.Unions
public import TopologyByExample.Forcing.ShortIteration.Strategy

/-!
# Guessing strategies with a diamond sequence

Jensen's diamond principle guesses functions from finite sequences of countable ordinals to natural
numbers. At some countable ordinal `δ` the guess is correct along an enumeration of `δ` which was
fixed in advance.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- The set `K` makes at `δ` the guess that the move `β` at stage `n` is answered by `b`. -/
@[expose] def Guess (K δ n β b : ZFSet.{u}) : Prop :=
  ZFSet.pair (ZFSet.pair δ n) (ZFSet.pair β b) ∈ K

private theorem hasInjectionIn_codes :
    HasInjectionIn M (ZFSet.prod (finSeqs (aleph1In M)) ZFSet.omega) (aleph1In M) := by
  have h1 := aleph1In_mem (M := M)
  have hw : ZFSet.omega.{u} ∈ M := omega_mem
  have hf := finSeqs_mem_of_mem h1
  exact hasInjectionIn_trans (prod_mem hf hw) (prod_mem h1 h1) h1
    (hasInjectionIn_prod_map hf hw h1 h1
      (hasInjectionIn_finSeqs_card h1 isCardinalIn_aleph1In omega_subset_aleph1In hf)
      (hasInjectionIn_of_subset hw omega_subset_aleph1In))
    (hasInjectionIn_card_prod_self h1 isCardinalIn_aleph1In omega_subset_aleph1In)

private theorem isClubIn_nonempty :
    ZFSet.sep (fun α ↦ ∅ ∈ α) (aleph1In M) ∈ M ∧
      IsClubIn M (ZFSet.sep (fun α ↦ ∅ ∈ α) (aleph1In M)) := by
  have ho := isOrdinal_aleph1In (M := M)
  refine ⟨sep_mem_of_definable ((Delta0Pred.const_mem (empty_mem M) 0).toDefinable) aleph1In_mem,
    ZFSet.sep_subset, fun α hα ↦ ?_, fun α hα hne h ↦ ZFSet.mem_sep.mpr ⟨hα, ?_⟩⟩
  · have hs := isLimitOrdinal_aleph1In.2.2 α hα
    refine ⟨_, ZFSet.mem_sep.mpr ⟨hs, ?_⟩, ZFSet.mem_insert _ _⟩
    have h0 : ZFSet.IsOrdinal ∅ := ho.mem (omega_subset_aleph1In ZFSet.omega_zero)
    rcases h0.mem_trichotomous (ho.mem hα) with h | rfl | h
    · exact ZFSet.mem_insert_of_mem _ h
    · exact ZFSet.mem_insert _ _
    · exact (ZFSet.notMem_empty _ h).elim
  · obtain ⟨β, hβ⟩ : ∃ β, β ∈ α := by
      by_contra! hno
      exact hne (ZFSet.ext fun x ↦ iff_of_false (hno x) (ZFSet.notMem_empty x))
    obtain ⟨γ, hγ, -, hγα⟩ := h β hβ
    exact (ho.mem hα).isTransitive.mem_trans (ZFSet.mem_sep.mp hγ).2 hγα

/-- A function on finite sequences of countable ordinals has a club of closure points. -/
private theorem exists_closure {w : ZFSet.{u}} (hw : w ∈ M)
    (hwf : ZFSet.IsFunc (finSeqs (aleph1In M)) (aleph1In M) w) :
    ∃ C ∈ M, IsClubIn M C ∧ ∀ δ ∈ C, ∅ ∈ δ ∧ ∀ ξ ∈ δ, ∃ η ∈ δ, ξ ∈ η ∧
      ∀ σ ∈ finSeqs (aleph1In M), (∀ y ∈ ran σ, y ∈ ξ) → apply w σ ∈ η := by
  have ht := TransitiveModel.trans (M := M)
  have hn := TransitiveModel.nonempty (M := M)
  have h1 := aleph1In_mem (M := M)
  have ho := isOrdinal_aleph1In (M := M)
  have hω : ZFSet.omega.{u} ∈ M := omega_mem
  have hFM := finSeqs_mem_of_mem h1
  let P (p η : ZFSet.{u}) := ∃ n ∈ ZFSet.omega, ∃ ξ ∈ aleph1In M, p = ZFSet.pair n ξ ∧ ξ ∈ η ∧
    ∀ σ ∈ finSeqs (aleph1In M), (∀ y ∈ ran σ, y ∈ ξ) → ∀ γ ∈ aleph1In M,
      ZFSet.pair σ γ ∈ w → γ ∈ η
  have hP : Definable2 M P := (DefinablePred.bex_const ht hω (DefinablePred.bex_const ht h1
    ((PureDelta0.isPair 1 0 2).toDefinablePred.and ((PureDelta0.mem 0 3).toDefinablePred.and
      (DefinablePred.ball_const ht hFM
        ((PureDelta0.ball_ran 0 (PureDelta0.mem 0 2)).toDefinablePred.imp
          (DefinablePred.ball_const ht h1 ((Delta0Pred.pair_mem_const ht hn hw 1 0).toDefinable.imp
            (PureDelta0.mem 0 5).toDefinablePred)))))))).of_iff fun _ _ ↦ Iff.rfl
  obtain ⟨φ, hφ, hφf, hφs⟩ := exists_selector_of_definable (prod_mem hω h1) h1 hP fun p hp ↦ by
    obtain ⟨n, hn, ξ, hξ, rfl⟩ := ZFSet.mem_prod.mp hp
    have hξM := ht h1 hξ
    have hfξ := finSeqs_mem_of_mem hξM
    have hsub {σ : ZFSet.{u}} (hσ : σ ∈ finSeqs ξ) : σ ∈ finSeqs (aleph1In M) := by
      obtain ⟨m, hm, hf⟩ := mem_finSeqs.mp hσ
      refine mem_finSeqs.mpr ⟨m, hm, fun p hp ↦ ?_, hf.2⟩
      obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hf.1 hp)
      exact ZFSet.pair_mem_prod.mpr ⟨ha, ho.isTransitive.mem_trans hb hξ⟩
    let g := restrict w (finSeqs ξ)
    have hg : g ∈ M := restrict_mem hw hfξ
    have hgf : ZFSet.IsFunc (finSeqs ξ) (aleph1In M) g := by
      refine ⟨fun p hp ↦ ?_, fun σ hσ ↦ ?_⟩
      · obtain ⟨hp, σ, hσ, y, rfl⟩ := mem_restrict.mp hp
        exact ZFSet.pair_mem_prod.mpr ⟨hσ, (ZFSet.pair_mem_prod.mp (hwf.1 hp)).2⟩
      · obtain ⟨y, hy, hu⟩ := hwf.2 σ (hsub hσ)
        exact ⟨y, pair_mem_restrict.mpr ⟨hy, hσ⟩, fun z hz ↦ hu z (pair_mem_restrict.mp hz).1⟩
    have hc : IsCountableIn M (ran g) :=
      hasInjectionIn_trans (ran_mem hg) hfξ hω (hasInjectionIn_ran_of_func hfξ hg hgf)
        (hasInjectionIn_trans hfξ (finSeqs_mem_of_mem hω) hω
          (hasInjectionIn_finSeqs_map hξM hω (isCountableIn_of_mem_aleph1In hξ))
          isCountableIn_finSeqs_omega)
    obtain ⟨γ, hγ, hb⟩ := exists_bound_of_isCountableIn_aleph1 (M := M) (ran_mem hg) (fun y hy ↦ by
      obtain ⟨σ, hσ⟩ := mem_ran.mp hy
      exact (ZFSet.pair_mem_prod.mp (hgf.1 hσ)).2) hc
    have hmem {σ y : ZFSet.{u}} (hσ : σ ∈ finSeqs (aleph1In M)) (hr : ∀ y ∈ ran σ, y ∈ ξ)
        (hy : ZFSet.pair σ y ∈ w) : y ∈ γ := by
      refine hb _ (mem_ran.mpr ⟨σ, pair_mem_restrict.mpr ⟨hy, ?_⟩⟩)
      obtain ⟨m, hm, hf⟩ := mem_finSeqs.mp hσ
      refine mem_finSeqs.mpr ⟨m, hm, fun p hp ↦ ?_, hf.2⟩
      obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hf.1 hp)
      exact ZFSet.pair_mem_prod.mpr ⟨ha, hr _ (mem_ran.mpr ⟨a, hp⟩)⟩
    have hs := (isLimitOrdinal_aleph1In (M := M)).2.2
    have hu := union_mem_aleph1In (hs ξ hξ) hγ
    exact ⟨_, hu, n, hn, ξ, hξ, rfl, ZFSet.mem_union.mpr (.inl (ZFSet.mem_insert _ _)),
      fun σ hσ hr y _ hy ↦ ZFSet.mem_union.mpr (.inr (hmem hσ hr hy))⟩
  obtain ⟨hC, hCc⟩ := isClubIn_closedUnder_omega_prod hφ hφf
  obtain ⟨hC', hCc'⟩ := isClubIn_nonempty (M := M)
  refine ⟨_, inter_mem hC hC', isClubIn_inter hC hC' hCc hCc', fun δ hδ ↦ ?_⟩
  obtain ⟨hδ, hδ'⟩ := ZFSet.mem_inter.mp hδ
  obtain ⟨hδ1, hδ⟩ := ZFSet.mem_sep.mp hδ
  refine ⟨(ZFSet.mem_sep.mp hδ').2, fun ξ hξ ↦ ⟨_, hδ ∅ ZFSet.omega_zero ξ hξ, ?_⟩⟩
  have hp := ZFSet.pair_mem_prod.mpr
    ⟨ZFSet.omega_zero, ho.isTransitive.mem_trans hξ hδ1⟩
  obtain ⟨n, -, ξ', -, he, h2, h3⟩ := hφs _ hp
  obtain ⟨-, rfl⟩ := ZFSet.pair_inj.mp he
  exact ⟨h2, fun σ hσ hr ↦ h3 σ hσ hr _ (apply_mem_codomain hwf hσ)
    (pair_apply_mem (isFunction_of_isFunc hwf) ((dom_eq_of_isFunc hwf).symm ▸ hσ))⟩

/-- Enumerations of all nonempty countable ordinals, chosen in the model. -/
theorem exists_enumerations :
    ∃ e ∈ M, IsFunction e ∧ ∀ δ ∈ aleph1In M, ∅ ∈ δ → δ ∈ dom e ∧ apply e δ ∈ M ∧
      apply e δ ∈ powersetIn M (ZFSet.prod ZFSet.omega (aleph1In M)) ∧
      IsSurjection ZFSet.omega δ (apply e δ) := by
  have h1 := aleph1In_mem (M := M)
  have hω : ZFSet.omega.{u} ∈ M := omega_mem
  have hX := prod_mem hω h1
  let P (δ f : ZFSet.{u}) := ∅ ∈ δ → IsSurjection ZFSet.omega δ f
  have hP : Definable2 M P := by
    have h : Delta0Pred M (fun ρ ↦ ρ 1 ∈ ρ 2 → IsSurjection (ρ 0) (ρ 2) (ρ 3)) :=
      (Delta0Pred.mem TransitiveModel.nonempty 1 2).imp
        (Delta0Pred.isSurjection TransitiveModel.trans TransitiveModel.nonempty 0 2 3)
    exact ((h.spec hω).spec (empty_mem M)).toDefinable.of_iff fun _ _ ↦ Iff.rfl
  obtain ⟨e, he, hef, hes⟩ := exists_selector_of_definable h1 (powersetIn_mem hX) hP fun δ hδ ↦ by
    by_cases h0 : ∅ ∈ δ
    · obtain ⟨f, hf, hs⟩ := hasSurjectionIn_of_hasInjectionIn (TransitiveModel.trans h1 hδ) hω h0
        (isCountableIn_of_mem_aleph1In hδ)
      refine ⟨f, (mem_powersetIn hX).mpr ⟨hf, fun p hp ↦ ?_⟩, fun _ ↦ hs⟩
      obtain ⟨n, hn, β, hβ, rfl⟩ := ZFSet.mem_prod.mp (hs.1.1 hp)
      exact ZFSet.pair_mem_prod.mpr ⟨hn, isOrdinal_aleph1In.isTransitive.mem_trans hβ hδ⟩
    · exact ⟨∅, (mem_powersetIn hX).mpr ⟨empty_mem M, ZFSet.empty_subset _⟩, fun h ↦ (h0 h).elim⟩
  refine ⟨e, he, isFunction_of_isFunc hef, fun δ hδ h0 ↦
    ⟨(dom_eq_of_isFunc hef).symm ▸ hδ, ?_, apply_mem_codomain hef hδ, hes δ hδ h0⟩⟩
  exact TransitiveModel.trans (powersetIn_mem hX) (apply_mem_codomain hef hδ)

/-- Under the diamond principle a single set guesses every function from finite sequences of
countable ordinals to natural numbers, along some enumeration of a countable ordinal. -/
theorem exists_guess (hD : DiamondIn M) : ∃ K ∈ M,
    (∀ δ n β b, Guess K δ n β b → β ∈ δ) ∧
    ∀ W ∈ M, ZFSet.IsFunc (finSeqs (aleph1In M)) ZFSet.omega W →
      ∃ δ ∈ aleph1In M, ∃ s ∈ M, IsSurjection ZFSet.omega δ s ∧ ∀ n : ℕ, ∀ β b,
        Guess K δ (zfNat n) β b ↔
          β = apply s (zfNat n) ∧ b = apply W (restrict s (zfNat (n + 1))) := by
  have ht := TransitiveModel.trans (M := M)
  have hn := TransitiveModel.nonempty (M := M)
  have h1 := aleph1In_mem (M := M)
  have ho := isOrdinal_aleph1In (M := M)
  have hω : ZFSet.omega.{u} ∈ M := omega_mem
  have hFM := finSeqs_mem_of_mem h1
  have hX := prod_mem hω h1
  have hE := prod_mem hFM hω
  obtain ⟨D, hDM, hDf, -, hDs⟩ := hD
  obtain ⟨c, hcM, hc⟩ := hasInjectionIn_codes (M := M)
  obtain ⟨e, heM, hef, hes⟩ := exists_enumerations (M := M)
  let Q (p q : ZFSet.{u}) := ∃ δ ∈ aleph1In M, ∃ n ∈ ZFSet.omega, ∃ β ∈ δ, ∃ b ∈ ZFSet.omega,
    p = ZFSet.pair δ n ∧ q = ZFSet.pair β b ∧
    ∃ f ∈ powersetIn M (ZFSet.prod ZFSet.omega (aleph1In M)), ∃ d ∈ powersetIn M (aleph1In M),
      ∃ σ ∈ finSeqs (aleph1In M), ∃ n' ∈ ZFSet.omega, ∃ γ ∈ d,
        ∃ x ∈ ZFSet.prod (finSeqs (aleph1In M)) ZFSet.omega,
          ZFSet.pair δ f ∈ e ∧ ZFSet.pair δ d ∈ D ∧ n' = insert n n ∧ σ = restrict f n' ∧
            x = ZFSet.pair σ b ∧ ZFSet.pair x γ ∈ c ∧ ZFSet.pair n β ∈ f
  have hQ : Definable2 M Q := (DefinablePred.bex_const ht h1 (DefinablePred.bex_const ht hω
    (DefinablePred.bex ht 1 (DefinablePred.bex_const ht hω
      ((PureDelta0.isPair 3 2 4).toDefinablePred.and ((PureDelta0.isPair 1 0 5).toDefinablePred.and
        (DefinablePred.bex_const ht (powersetIn_mem hX) (DefinablePred.bex_const ht
          (powersetIn_mem h1) (DefinablePred.bex_const ht hFM (DefinablePred.bex_const ht hω
            (DefinablePred.bex ht 2 (DefinablePred.bex_const ht hE
              (((Delta0Pred.pair_mem_const ht hn heM 9 5).and
                ((Delta0Pred.pair_mem_const ht hn hDM 9 4).and ((Delta0Pred.isSucc ht hn 8 2).and
                  ((Delta0Pred.isRestrict ht hn 5 2 3).and ((Delta0Pred.isPair ht hn 3 6 0).and
                    ((Delta0Pred.pair_mem_const ht hn hcM 0 1).and
                      (Delta0Pred.pair_mem ht hn 8 7 5))))))).toDefinable))))))))))))).of_iff
                        fun _ _ ↦ Iff.rfl
  let K := ZFSet.pairSep Q (ZFSet.prod (aleph1In M) ZFSet.omega)
    (ZFSet.prod (aleph1In M) ZFSet.omega)
  have hK : K ∈ M := pairSep_mem hQ (prod_mem h1 hω) (prod_mem h1 hω)
  have hKQ {p q : ZFSet.{u}} (h : ZFSet.pair p q ∈ K) : Q p q := by
    obtain ⟨p', -, q', -, he, hq⟩ := ZFSet.mem_pairSep.mp h
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact hq
  refine ⟨K, hK, fun δ n β b h ↦ ?_, fun W hW hWf ↦ ?_⟩
  · obtain ⟨δ', -, n', -, β', hβ, b', -, he, he', -⟩ := hKQ h
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he'
    exact hβ
  have hcF := isFunction_of_isFunc hc.1
  have hcd {σ b : ZFSet.{u}} (hσ : σ ∈ finSeqs (aleph1In M)) (hb : b ∈ ZFSet.omega) :
      ZFSet.pair (ZFSet.pair σ b) (apply c (ZFSet.pair σ b)) ∈ c :=
    pair_apply_mem hcF ((dom_eq_of_isFunc hc.1).symm ▸ ZFSet.pair_mem_prod.mpr ⟨hσ, hb⟩)
  let P (σ γ : ZFSet.{u}) := ∃ b ∈ ZFSet.omega,
    ∃ x ∈ ZFSet.prod (finSeqs (aleph1In M)) ZFSet.omega, x = ZFSet.pair σ b ∧
      ZFSet.pair σ b ∈ W ∧ ZFSet.pair x γ ∈ c
  have hP : Definable2 M P := (DefinablePred.bex_const ht hω (DefinablePred.bex_const ht hE
    ((Delta0Pred.isPair ht hn 2 1 0).and ((Delta0Pred.pair_mem_const ht hn hW 2 1).and
      (Delta0Pred.pair_mem_const ht hn hcM 0 3))).toDefinable)).of_iff fun _ _ ↦ Iff.rfl
  obtain ⟨w, hw, hwf, hws⟩ := exists_selector_of_definable hFM h1 hP fun σ hσ ↦ by
    have hb := apply_mem_codomain hWf hσ
    exact ⟨_, apply_mem_codomain hc.1 (ZFSet.pair_mem_prod.mpr ⟨hσ, hb⟩), _, hb, _,
      ZFSet.pair_mem_prod.mpr ⟨hσ, hb⟩, rfl,
      pair_apply_mem (isFunction_of_isFunc hWf) ((dom_eq_of_isFunc hWf).symm ▸ hσ), hcd hσ hb⟩
  have hwc {σ : ZFSet.{u}} (hσ : σ ∈ finSeqs (aleph1In M)) :
      ZFSet.pair (ZFSet.pair σ (apply W σ)) (apply w σ) ∈ c := by
    obtain ⟨b, -, x, -, rfl, hb, h⟩ := hws σ hσ
    rwa [apply_eq_of_mem (isFunction_of_isFunc hWf) hb]
  have hran : ran w ⊆ aleph1In M := fun y hy ↦ by
    obtain ⟨σ, hσ⟩ := mem_ran.mp hy
    exact (ZFSet.pair_mem_prod.mp (hwf.1 hσ)).2
  obtain ⟨C, hC, hCc, hCs⟩ := exists_closure hw hwf
  obtain ⟨δ, hδ, hδC⟩ := (hDs _ ((mem_powersetIn h1).mpr ⟨ran_mem hw, hran⟩)).2 C hC hCc
  obtain ⟨hδ, hDδ⟩ := ZFSet.mem_sep.mp hδ
  obtain ⟨h0, hcl⟩ := hCs δ hδC
  obtain ⟨hδe, hsM, hsP, hs⟩ := hes δ hδ h0
  let s := apply e δ
  have hs1 : ZFSet.IsFunc ZFSet.omega (aleph1In M) s :=
    ⟨((mem_powersetIn hX).mp hsP).2, hs.1.2⟩
  have hoδ := ho.mem hδ
  have hstage (n : ℕ) : ∃ ξ ∈ δ, ∀ k < n, apply s (zfNat k) ∈ ξ := by
    induction n with
    | zero => exact ⟨∅, h0, fun k hk ↦ (Nat.not_lt_zero k hk).elim⟩
    | succ n ih =>
      obtain ⟨ξ, hξ, h⟩ := ih
      obtain ⟨η, hη, hsη, -⟩ := hcl _ (apply_mem_codomain hs.1 (zfNat_mem_omega n))
      rcases (hoδ.mem hξ).mem_trichotomous (hoδ.mem hη) with hlt | rfl | hlt
      · refine ⟨η, hη, fun k hk ↦ ?_⟩
        rcases Nat.lt_succ_iff_lt_or_eq.mp hk with hk | rfl
        · exact (hoδ.mem hη).isTransitive.mem_trans (h k hk) hlt
        · exact hsη
      · refine ⟨ξ, hξ, fun k hk ↦ ?_⟩
        rcases Nat.lt_succ_iff_lt_or_eq.mp hk with hk | rfl
        · exact h k hk
        · exact hsη
      · refine ⟨ξ, hξ, fun k hk ↦ ?_⟩
        rcases Nat.lt_succ_iff_lt_or_eq.mp hk with hk | rfl
        · exact h k hk
        · exact (hoδ.mem hξ).isTransitive.mem_trans hsη hlt
  have hwδ (n : ℕ) : apply w (restrict s (zfNat n)) ∈ δ := by
    obtain ⟨hf, hσ⟩ := prefix_mem_finSeqs hs1 n
    obtain ⟨ξ, hξ, h⟩ := hstage n
    obtain ⟨η, hη, -, h'⟩ := hcl ξ hξ
    refine hoδ.isTransitive.mem_trans (h' _ hσ fun y hy ↦ ?_) hη
    obtain ⟨i, hi⟩ := mem_ran.mp hy
    obtain ⟨hi, hin⟩ := pair_mem_restrict.mp hi
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega n) hin)
    rw [← apply_eq_of_mem (isFunction_of_isFunc hs1) hi]
    exact h k (zfNat_mem_iff.mp hin)
  have hsp {n : ℕ} {β : ZFSet.{u}} : ZFSet.pair (zfNat n) β ∈ s ↔ β = apply s (zfNat n) :=
    ⟨fun h ↦ (apply_eq_of_mem (isFunction_of_isFunc hs1) h).symm, fun h ↦ h ▸
      pair_apply_mem (isFunction_of_isFunc hs1) ((dom_eq_of_isFunc hs1).symm ▸ zfNat_mem_omega n)⟩
  refine ⟨δ, hδ, s, hsM, hs, fun n β b ↦ ⟨fun h ↦ ?_, ?_⟩⟩
  · obtain ⟨δ', -, m, -, β', -, b', -, he, he', f, -, d, -, σ, hσ, n', -, γ, hγ, x, -, h1, h2, rfl,
      rfl, rfl, h3, h4⟩ := hKQ h
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he'
    obtain rfl : s = f := apply_eq_of_mem hef h1
    refine ⟨hsp.mp h4, ?_⟩
    rw [← apply_eq_of_mem (isFunction_of_isFunc hDf) h2, hDδ] at hγ
    obtain ⟨τ, hτ⟩ := mem_ran.mp (ZFSet.mem_inter.mp hγ).1
    have hτF := (ZFSet.pair_mem_prod.mp (hwf.1 hτ)).1
    have hτc := hwc hτF
    rw [apply_eq_of_mem (isFunction_of_isFunc hwf) hτ] at hτc
    have he := hc.2 _ (ZFSet.pair_mem_prod.mp (hc.1.1 h3)).1 _
      (ZFSet.pair_mem_prod.mp (hc.1.1 hτc)).1 _ (ZFSet.pair_mem_prod.mp (hc.1.1 h3)).2 h3 hτc
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    rfl
  · rintro ⟨rfl, rfl⟩
    obtain ⟨-, hσ⟩ := prefix_mem_finSeqs hs1 (n + 1)
    have hβ : apply s (zfNat n) ∈ δ := apply_mem_codomain hs.1 (zfNat_mem_omega n)
    have hb := apply_mem_codomain hWf hσ
    have hp : ZFSet.pair δ (zfNat n) ∈ ZFSet.prod (aleph1In M) ZFSet.omega :=
      ZFSet.pair_mem_prod.mpr ⟨hδ, zfNat_mem_omega n⟩
    have hq := ZFSet.pair_mem_prod.mpr ⟨ho.isTransitive.mem_trans hβ hδ, hb⟩
    refine ZFSet.mem_pairSep.mpr ⟨_, hp, _, hq, rfl, δ, hδ, _, zfNat_mem_omega n, _, hβ, _, hb,
      rfl, rfl, s, hsP, apply D δ, apply_mem_codomain hDf hδ, _, hσ, _, zfNat_mem_omega (n + 1),
      apply w (restrict s (zfNat (n + 1))), ?_, _, ZFSet.pair_mem_prod.mpr ⟨hσ, hb⟩,
      pair_apply_mem hef hδe, pair_apply_mem (isFunction_of_isFunc hDf)
        ((dom_eq_of_isFunc hDf).symm ▸ hδ), rfl, rfl, rfl, hwc hσ, hsp.mpr rfl⟩
    rw [hDδ]
    exact ZFSet.mem_inter.mpr ⟨mem_ran.mpr ⟨_, pair_apply_mem (isFunction_of_isFunc hwf)
      ((dom_eq_of_isFunc hwf).symm ▸ hσ)⟩, hwδ (n + 1)⟩

end TopologyByExample.Forcing
