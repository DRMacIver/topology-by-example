/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Combinatorics.Axioms
public import TopologyByExample.Forcing.MartinAxiom.Approximation
import TopologyByExample.Forcing.Cardinals.AlephOneUnions
import TopologyByExample.Forcing.Cardinals.CountableUnions
import TopologyByExample.Forcing.Cardinals.DefinableInjection
import TopologyByExample.Forcing.Combinatorics.Club
import TopologyByExample.Forcing.Combinatorics.DeltaSystemFunction

/-!
# Martin's axiom refutes club guessing

Let `L` assign to each limit ordinal `α < ω₁` a sequence of type `ω` which is cofinal in `α`. A
condition of the poset `ladderAvoidPoset` is a finite set of countable ordinals with a finite set
of limit ordinals `α`, and new ordinals are not on the sequences of these `α`. The poset has the
countable chain condition. A filter which meets `ℵ₁` dense sets gives an uncountable set which
meets each sequence in a finite set. So Martin's axiom for `ℵ₁` dense sets refutes the club guessing
principle `♣*`.

* `ladderAvoidPoset_hasCCC`: the countable chain condition.
* `martinAxiomAleph1In_implies_not_clubGuessingStarIn`: the failure of `♣*`.

This file was written by Gemini (Google's AI model) and Claude (Anthropic's AI model) working under
the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- The countable limit ordinals. -/
def limAleph1In (M : Set ZFSet.{u}) [TransitiveModel M] : ZFSet.{u} :=
  ZFSet.sep IsLimitOrdinal (aleph1In M)

theorem limAleph1In_mem : limAleph1In M ∈ M :=
  sep_mem_of_definable (by
    have h := (Delta0Pred.isOrdinal (trans (M := M)) nonempty 0).toDefinable
    unfold IsLimitOrdinal
    exact h.and (by zfdef)) aleph1In_mem

/-- Conditions `(a, F)` with `a` a finite subset of `ω₁` and `F` a finite set of countable limit
ordinals. New elements of `a` are not values of the sequences `L α` for `α ∈ F`. -/
def ladderAvoidPoset (M : Set ZFSet.{u}) [TransitiveModel M] {L : ZFSet.{u}} (hL : L ∈ M) :
    ForcingPoset M :=
  promisePoset (finSubsetsIn_mem aleph1In_mem) ((mem_finSubsetsIn aleph1In_mem).mpr
    ⟨empty_mem M, ZFSet.empty_subset _, isFiniteIn_empty⟩) limAleph1In_mem
    (E := fun ξ α ↦ ∀ n ∈ ZFSet.omega, ZFSet.pair n ξ ∉ apply L α) (by zfdef)

/-- The values of a cofinal sequence of type `ω` in `α` below some `δ < α` are finitely many. -/
theorem IsLadder.finite_below {α l δ : ZFSet.{u}} (h : IsLadder α l) (hδ : δ ∈ α) :
    {ξ | ξ ∈ δ ∧ ∃ n ∈ ZFSet.omega, ZFSet.pair n ξ ∈ l}.Finite := by
  obtain ⟨hα, hl, hinc, hcof⟩ := h
  obtain ⟨m, hm, hδm⟩ := hcof δ hδ
  obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
  have hlate (k : ℕ) (hk : m ≤ k) : δ ∈ apply l (zfNat k) := by
    induction k, hk using Nat.le_induction with
    | base => exact hδm
    | succ k _ ih =>
      exact (hα.1.mem (apply_mem_codomain hl (zfNat_mem_omega (k + 1)))).isTransitive _
        (hinc _ (zfNat_mem_omega k)) ih
  refine ((Set.finite_lt_nat m).image fun k ↦ apply l (zfNat k)).subset ?_
  rintro ξ ⟨hξ, n, hn, hnξ⟩
  obtain ⟨k, rfl⟩ := mem_omega_iff.mp hn
  have he := apply_eq_of_mem (isFunction_of_isFunc hl) hnξ
  exact ⟨k, not_le.mp fun hk ↦ ZFSet.mem_asymm hξ (he ▸ hlate k hk), he⟩

/-- The poset has the countable chain condition. -/
theorem ladderAvoidPoset_hasCCC {L : ZFSet.{u}} (hL : L ∈ M)
    (hLad : ∀ α ∈ limAleph1In M, IsLadder α (apply L α)) : HasCCC M (ladderAvoidPoset M hL) := by
  have h1 := aleph1In_mem (M := M)
  have hω := omega_mem (M := M)
  have hlim := limAleph1In_mem (M := M)
  have hS := finSubsetsIn_mem h1
  have hG := finSubsetsIn_mem hlim
  have hls : limAleph1In M ⊆ aleph1In M := ZFSet.sep_subset
  intro A hA hAa
  by_contra hAu
  -- The support of a condition, and an uncountable subfamily with supports of common intersection
  -- `R` such that the parts of the first coordinates in `R` agree.
  obtain ⟨s, hs, hsf, hsR⟩ := exists_selector_of_definable hA hS
    (P := fun p d ↦ ∀ a ∈ finSubsetsIn M (aleph1In M), ∀ F ∈ finSubsetsIn M (limAleph1In M),
      p = ZFSet.pair a F → d = a ∪ F) (by zfdef) fun p hp ↦ by
        obtain ⟨a, ha, F, hF, rfl⟩ := ZFSet.mem_prod.mp (hAa.1 hp)
        obtain ⟨haM, has, haf⟩ := (mem_finSubsetsIn h1).mp ha
        obtain ⟨hFM, hFs, hFf⟩ := (mem_finSubsetsIn hlim).mp hF
        refine ⟨a ∪ F, (mem_finSubsetsIn h1).mpr ⟨union_mem haM hFM, fun x hx ↦
          (ZFSet.mem_union.mp hx).elim (has ·) fun h ↦ hls (hFs h),
          isFiniteIn_union haM hFM haf hFf⟩, fun a' _ F' _ he ↦ ?_⟩
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
        rfl
  obtain ⟨W, hW, hWA, hWu, R, hR, hRf, hR1, hWR⟩ := exists_uncountable_delta_subset hA h1 hs hAu hsf
  have hRF := finSubsetsIn_mem hR
  obtain ⟨c, hc, hcf, hcR⟩ := exists_selector_of_definable hW hRF
    (P := fun p e ↦ ∀ a ∈ finSubsetsIn M (aleph1In M), ∀ F ∈ finSubsetsIn M (limAleph1In M),
      p = ZFSet.pair a F → ∀ ξ ∈ R, ξ ∈ e ↔ ξ ∈ a) (by zfdef) fun p hp ↦ by
        obtain ⟨a, ha, F, hF, rfl⟩ := ZFSet.mem_prod.mp (hAa.1 (hWA hp))
        have haM := trans hS ha
        have hm := inter_mem haM hR
        refine ⟨a ∩ R, (mem_finSubsetsIn hR).mpr ⟨hm, fun x hx ↦ (ZFSet.mem_inter.mp hx).2,
          isFiniteIn_of_subset hm hR (fun x hx ↦ (ZFSet.mem_inter.mp hx).2) hRf⟩,
          fun a' _ F' _ he ξ hξ ↦ ?_⟩
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
        exact ZFSet.mem_inter.trans (and_iff_left hξ)
  obtain ⟨e, he, hVu⟩ := pigeonhole_uncountable_to_countable hW hRF hc hWu
    (isCountableIn_finSubsetsIn hR (isCountableIn_of_isFiniteIn hR hRf)) hcf
  -- Uncountably many supports have no elements below a given ordinal other than those of `R`.
  have hthin {V β : ZFSet.{u}} (hV : V ∈ M) (hVW : V ⊆ W) (hVu : ¬ IsCountableIn M V)
      (hβ : β ∈ aleph1In M) : ∃ V' ∈ M, V' ⊆ V ∧ ¬ IsCountableIn M V' ∧
        ∀ p ∈ V', ∀ η ∈ apply s p, η ∈ β → η ∈ R := by
    have hβM := trans h1 hβ
    have hV' : ZFSet.sep (fun p ↦ ∀ η ∈ apply s p, η ∈ β → η ∈ R) V ∈ M :=
      sep_mem_of_definable (by zfdef) hV
    refine ⟨_, hV', ZFSet.sep_subset, fun hc ↦ hVu ?_, fun p hp ↦ (ZFSet.mem_sep.mp hp).2⟩
    have hB : ZFSet.sep (fun p ↦ ∃ η ∈ β, η ∈ apply s p ∧ η ∉ R) V ∈ M :=
      sep_mem_of_definable (by zfdef) hV
    refine isCountableIn_of_subset hV (union_mem hV' hB) (fun p hp ↦ ?_)
      (isCountableIn_union hV' hB hc (isCountableIn_of_hasInjectionIn hB hβM
        (hasInjectionIn_of_selector (P := fun p η ↦ η ∈ apply s p ∧ η ∉ R) hB hβM (by zfdef)
          (fun p hp ↦ (ZFSet.mem_sep.mp hp).2) fun p hp q hq η _ h h' ↦ by_contra fun hne ↦ h.2 ?_)
        (isCountableIn_of_mem_aleph1In hβ)))
    · by_cases h : ∃ η ∈ β, η ∈ apply s p ∧ η ∉ R
      · exact ZFSet.mem_union.mpr (.inr (ZFSet.mem_sep.mpr ⟨hp, h⟩))
      · exact ZFSet.mem_union.mpr (.inl (ZFSet.mem_sep.mpr ⟨hp, fun η h1 h2 ↦
          by_contra fun h3 ↦ h ⟨η, h2, h1, h3⟩⟩))
    · exact hWR p (hVW (ZFSet.mem_sep.mp hp).1) q (hVW (ZFSet.mem_sep.mp hq).1) hne ▸
        ZFSet.mem_inter.mpr ⟨h.1, h'.1⟩
  obtain ⟨ρ, hρ, hRρ⟩ := exists_bound_of_isCountableIn_aleph1 hR hR1
    (isCountableIn_of_isFiniteIn hR hRf)
  have heM := trans hRF he
  obtain ⟨V, hV, hVe, hVu, hVρ⟩ :=
    hthin (sep_mem_of_definable (by zfdef) hW) ZFSet.sep_subset hVu hρ
  have hVW := hVe.trans ZFSet.sep_subset
  -- Infinitely many conditions `f i`, and one condition `q` with support above theirs.
  obtain ⟨f, hf, hfi⟩ := hasInjectionIn_trans hω h1 hV
    (hasInjectionIn_of_subset hω omega_subset_aleph1In) (hasInjectionIn_aleph1_of_not_isCountableIn
      hV hVu)
  have hfV {n : ZFSet.{u}} (hn : n ∈ ZFSet.omega) : apply f n ∈ V := apply_mem_codomain hfi.1 hn
  have hsM {p : ZFSet.{u}} (hp : p ∈ A) := (mem_finSubsetsIn h1).mp (apply_mem_codomain hsf hp)
  obtain ⟨g, hg, hgf, hge⟩ := exists_selector_of_definable hω hS
    (P := fun n d ↦ d = apply s (apply f n)) (by zfdef) fun n hn ↦
      ⟨_, apply_mem_codomain hsf (hWA (hVW (hfV hn))), rfl⟩
  have hgF := isFunction_of_isFunc hgf
  obtain ⟨δ, hδ, hgδ⟩ := exists_bound_of_isCountableIn_aleph1 (sUnion_mem (ran_mem hg))
    (fun x hx ↦ by
      obtain ⟨d, hd, hx⟩ := ZFSet.mem_sUnion.mp hx
      obtain ⟨n, hn⟩ := mem_ran.mp hd
      exact ((mem_finSubsetsIn h1).mp (ZFSet.pair_mem_prod.mp (hgf.1 hn)).2).2.1 hx)
    (isCountableIn_sUnion_of_isCountableIn (ran_mem hg) (hasInjectionIn_ran_of_func hω hg hgf)
      fun d hd ↦ by
        obtain ⟨n, hn⟩ := mem_ran.mp hd
        obtain ⟨hdM, -, hdf⟩ := (mem_finSubsetsIn h1).mp (ZFSet.pair_mem_prod.mp (hgf.1 hn)).2
        exact isCountableIn_of_isFiniteIn hdM hdf)
  have hsδ {n : ZFSet.{u}} (hn : n ∈ ZFSet.omega) {η} (hη : η ∈ apply s (apply f n)) : η ∈ δ :=
    hgδ η (ZFSet.mem_sUnion.mpr ⟨_, mem_ran.mpr ⟨n, pair_apply_mem hgF
      ((dom_eq_of_isFunc hgf).symm ▸ hn)⟩, (hge n hn).symm ▸ hη⟩)
  have hδo := isOrdinal_aleph1In.mem hδ
  obtain ⟨V', hV', hV'V, hV'u, hV'δ⟩ := hthin hV hVW hVu (isLimitOrdinal_aleph1In.2.2 δ hδ)
  obtain ⟨q, hq⟩ := (ZFSet.eq_empty_or_nonempty V').resolve_left fun h ↦
    hV'u (h ▸ isCountableIn_empty)
  have hqW := hVW (hV'V hq)
  obtain ⟨b, hb, H, hH, hqe⟩ := ZFSet.mem_prod.mp (hAa.1 (hWA hqW))
  have hsq := hsR q (hWA hqW) b hb H hH hqe
  -- The elements of the finitely many sequences for `q` below `δ` are finitely many.
  have hK : (⋃ α ∈ {α | α ∈ H}, {ξ | ξ ∈ δ ∧ δ ∈ α ∧ ∃ n ∈ ZFSet.omega,
      ZFSet.pair n ξ ∈ apply L α}).Finite := by
    refine Set.Finite.biUnion ((mem_finSubsetsIn hlim).mp hH).2.2.finite fun α hα ↦ ?_
    by_cases hδα : δ ∈ α
    · exact ((hLad α (((mem_finSubsetsIn hlim).mp hH).2.1 hα)).finite_below hδα).subset
        fun ξ hξ ↦ ⟨hξ.1, hξ.2.2⟩
    · exact Set.finite_empty.subset fun ξ hξ ↦ (hδα hξ.2.1).elim
  -- So some `f i` is not `q`, and its support meets this set only in `R`.
  obtain ⟨i, hi⟩ : ∃ i : ℕ, apply f (zfNat i) ≠ q ∧ ∀ ξ ∈ apply s (apply f (zfNat i)), ξ ∉ R →
      ξ ∉ ⋃ α ∈ {α | α ∈ H}, {ξ | ξ ∈ δ ∧ δ ∈ α ∧ ∃ n ∈ ZFSet.omega,
        ZFSet.pair n ξ ∈ apply L α} := by
    have hinj {i j : ℕ} (h : apply f (zfNat i) = apply f (zfNat j)) : i = j :=
      zfNat_injective (hfi.apply_inj (zfNat_mem_omega i) (zfNat_mem_omega j) h)
    have hbad := ((Set.Subsingleton.finite (s := {i : ℕ | apply f (zfNat i) = q})
      fun i hi j hj ↦ hinj (hi.trans hj.symm)).union (hK.biUnion (t := fun ξ ↦
        {i : ℕ | ξ ∈ apply s (apply f (zfNat i)) ∧ ξ ∉ R}) fun ξ _ ↦ Set.Subsingleton.finite
          fun i hi j hj ↦ hinj (by_contra fun hne ↦ hi.2 (hWR _ (hVW (hfV (zfNat_mem_omega i))) _
            (hVW (hfV (zfNat_mem_omega j))) hne ▸ ZFSet.mem_inter.mpr ⟨hi.1, hj.1⟩))))
    obtain ⟨i, hi⟩ := hbad.exists_notMem
    exact ⟨i, fun h ↦ hi (.inl h), fun ξ h1 h2 h3 ↦ hi (.inr (Set.mem_biUnion h3 ⟨h1, h2⟩))⟩
  obtain ⟨hiq, hiK⟩ := hi
  have hiω := zfNat_mem_omega i
  have hpV := hfV hiω
  have hpW := hVW hpV
  obtain ⟨a, ha, F, hF, hpe⟩ := ZFSet.mem_prod.mp (hAa.1 (hWA hpW))
  have hsp := hsR _ (hWA hpW) a ha F hF hpe
  obtain ⟨haM, has, haf⟩ := (mem_finSubsetsIn h1).mp ha
  obtain ⟨hbM, hbs, hbf⟩ := (mem_finSubsetsIn h1).mp hb
  obtain ⟨hFM, hFs, hFf⟩ := (mem_finSubsetsIn hlim).mp hF
  obtain ⟨hHM, hHs, hHf⟩ := (mem_finSubsetsIn hlim).mp hH
  have hLα {α ξ n : ZFSet.{u}} (hα : α ∈ limAleph1In M) (h : ZFSet.pair n ξ ∈ apply L α) : ξ ∈ α :=
    (ZFSet.pair_mem_prod.mp ((hLad α hα).2.1.1 h)).2
  -- The first coordinates of `f i` and `q` agree on `R`.
  have hab {ξ : ZFSet.{u}} (hξ : ξ ∈ R) : ξ ∈ a ↔ ξ ∈ b := by
    have h1 := apply_eq_of_mem (isFunction_of_isFunc hcf) (ZFSet.mem_sep.mp (hVe hpV)).2
    have h2 := apply_eq_of_mem (isFunction_of_isFunc hcf) (ZFSet.mem_sep.mp (hVe (hV'V hq))).2
    exact (hcR _ hpW a ha F hF hpe ξ hξ).symm.trans (h1.trans h2.symm ▸
      hcR q hqW b hb H hH hqe ξ hξ)
  have hU : ZFSet.pair (a ∪ b) (F ∪ H) ∈ (ladderAvoidPoset M hL).P := ZFSet.pair_mem_prod.mpr
    ⟨(mem_finSubsetsIn h1).mpr ⟨union_mem haM hbM, fun x hx ↦ (ZFSet.mem_union.mp hx).elim (has ·)
      (hbs ·), isFiniteIn_union haM hbM haf hbf⟩, (mem_finSubsetsIn hlim).mpr ⟨union_mem hFM hHM,
        fun x hx ↦ (ZFSet.mem_union.mp hx).elim (hFs ·) (hHs ·), isFiniteIn_union hFM hHM hFf hHf⟩⟩
  obtain ⟨hU1, hU2⟩ := ZFSet.pair_mem_prod.mp hU
  refine hAa.2 _ (hWA hpW) q (hWA hqW) hiq ⟨_, hU, hpe ▸ promisePoset_le_iff.mpr ⟨hU1, hU2, ha, hF,
    fun _ h ↦ ZFSet.mem_union.mpr (.inl h), fun _ h ↦ ZFSet.mem_union.mpr (.inl h),
    fun ξ hξ hξa α hα n _ h ↦ ?_⟩, hqe ▸ promisePoset_le_iff.mpr ⟨hU1, hU2, hb, hH,
    fun _ h ↦ ZFSet.mem_union.mpr (.inr h), fun _ h ↦ ZFSet.mem_union.mpr (.inr h),
    fun ξ hξ hξb α hα n hn h ↦ ?_⟩⟩
  · -- New elements from `q` are at least `δ`, and the limit ordinals of `f i` are below `δ`.
    have hξb := (ZFSet.mem_union.mp hξ).resolve_left hξa
    have hξδ := hδo.isTransitive _ (hsδ hiω (hsp ▸ ZFSet.mem_union.mpr (.inr hα))) (hLα (hFs hα) h)
    exact hξa ((hab (hV'δ q hq ξ (hsq ▸ ZFSet.mem_union.mpr (.inl hξb))
      (ZFSet.mem_insert_of_mem _ hξδ))).mpr hξb)
  · have hξa := (ZFSet.mem_union.mp hξ).resolve_right hξb
    have hξs : ξ ∈ apply s (apply f (zfNat i)) := hsp ▸ ZFSet.mem_union.mpr (.inl hξa)
    have hξR : ξ ∉ R := fun h ↦ hξb ((hab h).mp hξa)
    have hξα := hLα (hHs hα) h
    have hαs : α ∈ apply s q := hsq ▸ ZFSet.mem_union.mpr (.inr hα)
    by_cases hαR : α ∈ R
    · exact hξR (hVρ _ hpV ξ hξs ((isOrdinal_aleph1In.mem hρ).isTransitive _ (hRρ α hαR) hξα))
    · -- Now `δ < α`, so `ξ` is one of the finitely many excluded values.
      have hδα : δ ∈ α := by
        have hn := fun h' ↦ hαR (hV'δ q hq α hαs h')
        rcases ZFSet.IsOrdinal.mem_trichotomous hδo (isOrdinal_aleph1In.mem (hls (hHs hα)))
          with h' | rfl | h'
        · exact h'
        · exact (hn (ZFSet.mem_insert _ _)).elim
        · exact (hn (ZFSet.mem_insert_of_mem _ h')).elim
      exact hiK ξ hξs hξR (Set.mem_biUnion hα ⟨hsδ hiω hξs, hδα, n, hn, h⟩)

/-- Martin's Axiom at `ℵ₁` refutes Good's club-guessing principle `♣*` (`ClubGuessingStarIn M`).
-/
theorem martinAxiomAleph1In_implies_not_clubGuessingStarIn
    (hMA : MartinAxiomAleph1In M) : ¬ ClubGuessingStarIn M := by
  rintro ⟨L, hL, hLad, hguess⟩
  have h1 := aleph1In_mem (M := M)
  have hω1 := omega_subset_aleph1In (M := M)
  have hc := isCardinalIn_aleph1In (M := M)
  have hlim := limAleph1In_mem (M := M)
  have hls : limAleph1In M ⊆ aleph1In M := ZFSet.sep_subset
  have hli := hasInjectionIn_of_subset hlim hls
  have hLad' (α) (hα : α ∈ limAleph1In M) : IsLadder α (apply L α) :=
    hLad α (hls hα) (ZFSet.mem_sep.mp hα).2
  -- A filter gives an uncountable set `A` which meets each sequence in a finite set.
  obtain ⟨A, hA, hAs, hAu, hAL⟩ := exists_promise_union (hMA (ladderAvoidPoset M hL)
    (ladderAvoidPoset_hasCCC hL hLad') (hasInjectionIn_prod_of_bounds h1 hc hω1
      (finSubsetsIn_mem h1) (finSubsetsIn_mem hlim)
      (hasInjectionIn_finSubsetsIn h1 h1 hc hω1 (hasInjectionIn_refl h1))
      (hasInjectionIn_finSubsetsIn hlim h1 hc hω1 hli))) h1 h1
    (hasInjectionIn_prod_of_bounds h1 hc hω1 hlim h1 hli (hasInjectionIn_refl h1))
    ⟨_, ZFSet.mem_sep.mpr ⟨omega_mem_aleph1In, isLimitOrdinal_omega⟩⟩ ⟨_, hω1 ZFSet.omega_zero⟩
    (R := fun γ a ↦ ∃ ξ ∈ a, γ ∈ ξ) (by zfdef) fun a ha F hF γ hγ ↦ by
      obtain ⟨haM, has, haf⟩ := (mem_finSubsetsIn h1).mp ha
      obtain ⟨hFM, hFs, hFf⟩ := (mem_finSubsetsIn hlim).mp hF
      have hγM := trans h1 hγ
      obtain ⟨ξ, hξ, hξF⟩ := exists_bound_of_isCountableIn_aleph1 (insert_mem hγM hFM)
        (fun x hx ↦ (ZFSet.mem_insert_iff.mp hx).elim (· ▸ hγ) fun h ↦ hls (hFs h))
        (isCountableIn_insert hγM hFM (isCountableIn_of_isFiniteIn hFM hFf))
      have hξM := trans h1 hξ
      refine ⟨insert ξ a, (mem_finSubsetsIn h1).mpr ⟨insert_mem hξM haM, fun x hx ↦
        (ZFSet.mem_insert_iff.mp hx).elim (· ▸ hξ) (has ·), isFiniteIn_insert hξM haM haf⟩,
        fun _ h ↦ ZFSet.mem_insert_of_mem _ h, fun z hz hza α hα n _ h ↦ ?_, ξ,
        ZFSet.mem_insert _ _, hξF γ (ZFSet.mem_insert _ _)⟩
      obtain rfl := (ZFSet.mem_insert_iff.mp hz).resolve_right hza
      exact ZFSet.mem_asymm (hξF α (ZFSet.mem_insert_of_mem _ hα))
        (ZFSet.pair_mem_prod.mp ((hLad' α (hFs hα)).2.1.1 h)).2
  have hA1 : A ⊆ aleph1In M := fun x hx ↦
    have ⟨_, ha, hxa, _⟩ := hAs x hx x hx
    ((mem_finSubsetsIn h1).mp ha).2.1 hxa
  obtain ⟨C, -, ⟨hC1, hCu, -⟩, hCL⟩ := hguess A ((mem_powersetIn h1).mpr ⟨hA, hA1⟩) fun hAc ↦ by
    obtain ⟨γ, hγ, hAγ⟩ := exists_bound_of_isCountableIn_aleph1 hA hA1 hAc
    obtain ⟨a, -, haA, ξ, hξ, hγξ⟩ := hAu γ hγ
    exact ZFSet.mem_asymm hγξ (hAγ ξ (haA hξ))
  obtain ⟨α, hα, -⟩ := hCu ∅ (hω1 ZFSet.omega_zero)
  obtain ⟨hαl, hαA⟩ := hCL α hα
  have hα' := ZFSet.mem_sep.mpr ⟨hC1 hα, hαl⟩
  obtain ⟨a, ha, haA⟩ := hAL α hα'
  -- The values of the sequence at `α` in `A` are in the finite set `a`, so they are bounded in `α`.
  obtain ⟨haM, -, haf⟩ := (mem_finSubsetsIn h1).mp ha
  have hαM := trans h1 (hC1 hα)
  have hb := inter_mem haM hαM
  obtain ⟨β, hβ, haβ⟩ := exists_bound_finite_subset_limit (M := M) hαl.1 hαl.2.1 hαl.2.2
    (fun x hx ↦ (ZFSet.mem_inter.mp hx).2) (isFiniteIn_of_subset hb haM
      (fun x hx ↦ (ZFSet.mem_inter.mp hx).1) haf)
  obtain ⟨n, hn, hβn, hnA⟩ := hαA β hβ
  have hl := (hLad' α hα').2.1
  exact ZFSet.mem_asymm hβn (haβ (ZFSet.mem_inter.mpr ⟨by_contra fun h ↦ haA _ hnA h n hn
    (pair_apply_mem (isFunction_of_isFunc hl) ((dom_eq_of_isFunc hl).symm ▸ hn)),
    apply_mem_codomain hl hn⟩))

end TopologyByExample.Forcing
