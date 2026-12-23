/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.HereditaryRows.FreePoset
import TopologyByExample.Forcing.CohenSymmetry.Finite
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.PartitionPromise.Fusion
import TopologyByExample.Forcing.Precaliber.Toolkit
import TopologyByExample.Forcing.RandomSouslin.Unrelated
import TopologyByExample.Forcing.HereditaryRows.Limits

/-!
# Limits of finite free sets

Let `S` be a thin relation on `ω₁`. Consider the poset of finite free sets with finitely many
bounded sets to be avoided.

* `Thin.exists_limit`: let conditions be given for unboundedly many countable ordinals, and let a
  family `E` of countable sets with spines be caught by the rows of `r`. Then some condition forces
  that some `e ∈ E` is covered by the rows with indices for which the given condition is generic,
  even if a countable set of indices is ignored.

For the proof one takes a limit of the given conditions along an ultrafilter on `ω`, for the terms
of the spine, and a uniform ultrafilter on `ω₁`, for the indices. Limits of bounded sets are
bounded, and the limit condition avoids them. The sections `{α : S α β}` are bounded as well.
Including them in the limit makes later conditions compatible with the given ones.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.FreePoset

open TransitiveModel IndependentSplitting

variable {N : Set ZFSet.{u}} [TransitiveModel N] {S A a b r E I : ZFSet.{u}}

/-- After thinning out, the given conditions `(a ξ, b ξ)` have a root `ρ`, and there are finite
sequences of bounded sets, of the same length, which contain all members of `b ξ` and the sets of
predecessors of all elements of `a ξ` outside the root. -/
private theorem exists_uniform (hS : Thin N S) (hA : A ∈ N) (hAW : A ⊆ aleph1In N)
    (hAu : IsCofinalAleph1In N A) (ha : a ∈ N) (hb : b ∈ N)
    (haf : ZFSet.IsFunc A (freeParts N S) a) (hbf : ZFSet.IsFunc A (promises N S) b) :
    ∃ B ∈ N, B ⊆ A ∧ IsCofinalAleph1In N B ∧ ∃ ρ ∈ N, (∀ ξ ∈ B, ρ ⊆ apply a ξ) ∧
      (∀ γ ∈ aleph1In N, ∃ δ ∈ aleph1In N, ∀ ξ ∈ B, δ ∈ ξ → ∀ α ∈ apply a ξ, α ∉ ρ → γ ∈ α) ∧
      ∃ k : ℕ, ∃ Q ∈ N, (∀ ξ ∈ B, ∀ l, ∃ z ∈ boundedSets N S, ∀ α,
          ZFSet.pair (ZFSet.pair ξ (zfNat l)) α ∈ Q → α ∈ z) ∧
        ∀ ξ ∈ B, ∀ α ∈ aleph1In N, ((∃ z ∈ apply b ξ, α ∈ z) ∨
          ∃ β ∈ apply a ξ, β ∉ ρ ∧ ZFSet.pair α β ∈ S) →
            ∃ l < k, ZFSet.pair (ZFSet.pair ξ (zfNat l)) α ∈ Q := by
  classical
  have h1 := aleph1In_mem (M := N)
  have hw := omega_mem (M := N)
  have hSN := hS.mem
  have hBd := boundedSets_mem hSN
  have hSm := freeParts_mem hSN
  have hPm := promises_mem hSN
  have hFi := isFunction_of_isFunc haf
  have hap {ξ : ZFSet.{u}} (hξ : ξ ∈ A) : ZFSet.pair ξ (apply a ξ) ∈ a :=
    pair_apply_mem hFi ((dom_eq_of_isFunc haf).symm ▸ hξ)
  have has {ξ : ZFSet.{u}} (hξ : ξ ∈ A) : apply a ξ ∈ freeParts N S := apply_mem_codomain haf hξ
  have hbs {ξ : ZFSet.{u}} (hξ : ξ ∈ A) : apply b ξ ∈ promises N S := apply_mem_codomain hbf hξ
  obtain ⟨B, hB, hBA, hBu, ρ, hρ, hρs, hlate⟩ := exists_root hA hAW hAu ha (fun ξ hξ ↦ by
    obtain ⟨h2, h3, h4, -⟩ := mem_freeParts.mp (has hξ)
    exact ⟨_, h2, hap hξ, h3, h4⟩) fun ξ s t hs ht ↦ hFi.2 _ _ _ hs ht
  have hG0 := finSeqs_mem_of_mem hBd
  -- the sequences
  let P (ξ t : ZFSet.{u}) : Prop := (∃ F ∈ promises N S, ZFSet.pair ξ F ∈ b ∧
      ∀ z ∈ F, ∃ i ∈ ZFSet.omega, ZFSet.pair i z ∈ t) ∧
    ∃ s ∈ freeParts N S, ZFSet.pair ξ s ∈ a ∧ ∀ β ∈ s, β ∉ ρ → ∃ z ∈ boundedSets N S,
      (∃ i ∈ ZFSet.omega, ZFSet.pair i z ∈ t) ∧ ∀ α ∈ aleph1In N, ZFSet.pair α β ∈ S → α ∈ z
  have hP : Definable2 N P := by
    unfold P
    zfdef
  obtain ⟨G, hG, hGf, hGP⟩ := exists_selector_of_definable hB hG0 hP fun ξ hξ ↦ by
    have hξA := hBA hξ
    obtain ⟨-, hFB, hFf⟩ := (mem_promises hBd).mp (hbs hξA)
    obtain ⟨-, hsW, hsf, -⟩ := mem_freeParts.mp (has hξA)
    let pr (β : ZFSet.{u}) := ZFSet.sep (fun α ↦ ZFSet.pair α β ∈ S) (aleph1In N)
    obtain ⟨t, ht, hr⟩ := exists_finSeq_ran (A := boundedSets N S)
      (hFf.toFinset ∪ hsf.toFinset.image pr) fun z hz ↦ by
        rcases Finset.mem_union.mp hz with hz | hz
        · exact hFB (hFf.mem_toFinset.mp hz)
        · obtain ⟨β, hβ, rfl⟩ := Finset.mem_image.mp hz
          exact hS.preds_mem (hsW (hsf.mem_toFinset.mp hβ))
    have hr' {z : ZFSet.{u}} (hz : z ∈ ran t) : ∃ i ∈ ZFSet.omega, ZFSet.pair i z ∈ t := by
      obtain ⟨i, hi⟩ := mem_ran.mp hz
      obtain ⟨m, hm, hf⟩ := mem_finSeqs.mp ht
      exact ⟨i, isOrdinal_omega.isTransitive.mem_trans (ZFSet.pair_mem_prod.mp (hf.1 hi)).1 hm, hi⟩
    refine ⟨t, ht, ⟨_, hbs hξA, pair_apply_mem (isFunction_of_isFunc hbf)
      ((dom_eq_of_isFunc hbf).symm ▸ hξA), fun z hz ↦ hr' ((hr z).mpr
        (Finset.mem_union_left _ (hFf.mem_toFinset.mpr hz)))⟩, _, has hξA, hap hξA,
          fun β hβ _ ↦ ⟨pr β,
          hS.preds_mem (hsW hβ), hr' ((hr _).mpr (Finset.mem_union_right _
            (Finset.mem_image_of_mem _ (hsf.mem_toFinset.mpr hβ)))), fun α hα h ↦
              ZFSet.mem_sep.mpr ⟨hα, h⟩⟩⟩
  -- one length
  have hGs {ξ : ZFSet.{u}} (hξ : ξ ∈ B) : apply G ξ ∈ finSeqs (boundedSets N S) :=
    apply_mem_codomain hGf hξ
  have hGp {ξ : ZFSet.{u}} (hξ : ξ ∈ B) : ZFSet.pair ξ (apply G ξ) ∈ G :=
    pair_apply_mem (isFunction_of_isFunc hGf) ((dom_eq_of_isFunc hGf).symm ▸ hξ)
  have hGu {ξ t : ZFSet.{u}} (hξ : ZFSet.pair ξ t ∈ G) : apply G ξ = t :=
    apply_eq_of_mem (isFunction_of_isFunc hGf) hξ
  let K (ξ n : ZFSet.{u}) : Prop := ∃ t ∈ finSeqs (boundedSets N S), ZFSet.pair ξ t ∈ G ∧
    ∀ i ∈ ZFSet.omega, ∀ z ∈ boundedSets N S, ZFSet.pair i z ∈ t → i ∈ n
  have hK : Definable2 N K := by
    unfold K
    zfdef
  obtain ⟨n, hn, hnu⟩ := hBu.exists_fibre hB (fun _ h ↦ hAW (hBA h)) hw isCountableIn_omega hK
    fun ξ hξ ↦ by
      obtain ⟨n, hn, hf⟩ := mem_finSeqs.mp (hGs hξ)
      exact ⟨n, hn, _, hGs hξ, hGp hξ, fun i _ z _ h ↦ (ZFSet.pair_mem_prod.mp (hf.1 h)).1⟩
  have hnN := TransitiveModel.trans hw hn
  obtain ⟨k, rfl⟩ := mem_omega_iff.mp hn
  let Q := ZFSet.sep (fun p ↦ ∃ ξ ∈ B, ∃ l ∈ ZFSet.omega, ∃ α ∈ aleph1In N,
    p = ZFSet.pair (ZFSet.pair ξ l) α ∧ ∃ t ∈ finSeqs (boundedSets N S), ZFSet.pair ξ t ∈ G ∧
      ∃ z ∈ boundedSets N S, ZFSet.pair l z ∈ t ∧ α ∈ z)
    (ZFSet.prod (ZFSet.prod B ZFSet.omega) (aleph1In N))
  have hQ : Q ∈ N := sep_mem_of_definable (by zfdef) (prod_mem (prod_mem hB hw) h1)
  refine ⟨ZFSet.sep (fun ξ ↦ K ξ (zfNat k)) B, sep_mem_of_definable (by zfdef [hK]) hB,
    fun ξ hξ ↦ hBA (ZFSet.mem_sep.mp hξ).1, hnu, ρ, hρ,
    fun ξ hξ ↦ hρs ξ (ZFSet.mem_sep.mp hξ).1 _ (hap (hBA (ZFSet.mem_sep.mp hξ).1)),
    fun γ hγ ↦ ?_, k, Q, hQ, fun ξ hξ l ↦ ?_, fun ξ hξ α hα h ↦ ?_⟩
  · obtain ⟨δ, hδ, h⟩ := hlate γ hγ
    exact ⟨δ, hδ, fun ξ hξ hδξ ↦ h ξ (ZFSet.mem_sep.mp hξ).1 hδξ _
      (hap (hBA (ZFSet.mem_sep.mp hξ).1))⟩
  · obtain ⟨hξ, -⟩ := ZFSet.mem_sep.mp hξ
    by_cases hl : ∃ z ∈ boundedSets N S, ZFSet.pair (zfNat l) z ∈ apply G ξ
    · obtain ⟨z, hz, hl⟩ := hl
      refine ⟨z, hz, fun α hα ↦ ?_⟩
      obtain ⟨-, ξ', -, l', -, α', -, he, t, ht, hξt, z', -, hz', hα'⟩ := ZFSet.mem_sep.mp hα
      obtain ⟨he', rfl⟩ := ZFSet.pair_inj.mp he
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he'
      obtain ⟨m, -, hf⟩ := mem_finSeqs.mp (hGs hξ)
      obtain rfl := hGu hξt
      exact (isFunction_of_isFunc hf).2 _ _ _ hl hz' ▸ hα'
    · refine ⟨∅, mem_boundedSets.mpr ⟨empty_mem N, ZFSet.empty_subset _, fun c _ hc _ ↦
        ⟨_, omega_mem_aleph1In, fun α hα ↦ (ZFSet.notMem_empty _ (hc hα)).elim⟩⟩, fun α hα ↦ ?_⟩
      obtain ⟨-, ξ', -, l', -, α', -, he, t, ht, hξt, z', hz, hz', -⟩ := ZFSet.mem_sep.mp hα
      obtain ⟨he', rfl⟩ := ZFSet.pair_inj.mp he
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he'
      obtain rfl := hGu hξt
      exact (hl ⟨z', hz, hz'⟩).elim
  · obtain ⟨hξ, t, -, hξt, hk⟩ := ZFSet.mem_sep.mp hξ
    obtain rfl := hGu hξt
    obtain ⟨z, ⟨i, hiw, hi⟩, hαz⟩ : ∃ z, (∃ i ∈ ZFSet.omega, ZFSet.pair i z ∈ apply G ξ) ∧
        α ∈ z := by
      obtain ⟨⟨F, -, hF, hFr⟩, s, -, hs, hsr⟩ := hGP ξ hξ
      rcases h with ⟨z, hz, hαz⟩ | ⟨β, hβ, hβρ, hαβ⟩
      · exact ⟨z, hFr z (apply_eq_of_mem (isFunction_of_isFunc hbf) hF ▸ hz), hαz⟩
      · obtain ⟨z, -, hz, h⟩ := hsr β (apply_eq_of_mem hFi hs ▸ hβ) hβρ
        exact ⟨z, hz, h α hα hαβ⟩
    obtain ⟨m, -, hf⟩ := mem_finSeqs.mp (hGs hξ)
    have hzB := (ZFSet.pair_mem_prod.mp (hf.1 hi)).2
    obtain ⟨l, rfl⟩ := mem_omega_iff.mp hiw
    exact ⟨l, zfNat_mem_iff.mp (hk _ hiw z hzB hi), ZFSet.mem_sep.mpr
      ⟨ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξ, hiw⟩, hα⟩, ξ, hξ, _, hiw, α, hα, rfl,
        _, hGs hξ, hGp hξ, z, hzB, hi, hαz⟩⟩

/-- The rows of a definable limit: the ordinals which are eventually in the given sets. -/
private theorem limit_mem {V U X Q l : ZFSet.{u}} (hV : IsUltrafilterIn N V)
    (hU : IsUniformUltrafilterIn N U) (hX : X ∈ N) (hQ : Q ∈ N) (hl : l ∈ ZFSet.omega) :
    ZFSet.sep (fun α ↦ EventuallyIn V U fun j ζ ↦ ∃ ξ ∈ aleph1In N,
      ZFSet.pair (ZFSet.pair j ζ) ξ ∈ X ∧ ZFSet.pair (ZFSet.pair ξ l) α ∈ Q) (aleph1In N) ∈ N := by
  have h1 := aleph1In_mem (M := N)
  have hVN := hV.mem
  have hUN := hU.mem
  have hlN : l ∈ N := TransitiveModel.trans omega_mem hl
  unfold EventuallyIn
  exact sep_mem_of_definable (by zfdef) h1

/-- **Limits of finite free sets.** Let `(a ξ, b ξ)` be conditions for all indices `ξ` in an
unbounded set, all stronger than `(t, H)`. Suppose that the rows of `r` catch the family `E` of
subsets of a countable set, and that the members of `E` have spines. Then there are `e ∈ E` and a
condition `(s, F)` stronger than `(t, H)` with the following property. For each `i ∈ e`, each
stronger condition is compatible with `(a ξ, b ξ)` for some arbitrarily large `ξ` such that the row
of `ξ` contains `i`. -/
theorem Thin.exists_limit (hS : Thin N S) (hA : A ∈ N) (hAW : A ⊆ aleph1In N)
    (hAu : IsCofinalAleph1In N A) (ha : a ∈ N) (hb : b ∈ N)
    (haf : ZFSet.IsFunc A (freeParts N S) a) (hbf : ZFSet.IsFunc A (promises N S) b)
    {t H : ZFSet.{u}} (ht : t ∈ freeParts N S) (hH : H ∈ promises N S)
    (hle : ∀ ξ ∈ A, FLe (apply a ξ) (apply b ξ) t H)
    (hI : I ∈ N) (hIc : IsCountableIn N I) (hE : ∀ e ∈ E, e ⊆ I) (hr : r ∈ N)
    (hs : Spined N (aleph1In N) I r E) (hc : Catches (aleph1In N) r E N) :
    ∃ e ∈ E, ∃ s ∈ freeParts N S, ∃ F ∈ promises N S, FLe s F t H ∧
      ∀ i ∈ e, ∀ s' ∈ freeParts N S, ∀ F' ∈ promises N S, FLe s' F' s F → ∀ γ ∈ aleph1In N,
        ∃ ξ ∈ A, γ ∈ ξ ∧ ZFSet.pair ξ i ∈ r ∧ ∃ s'' ∈ freeParts N S, ∃ F'' ∈ promises N S,
          FLe s'' F'' s' F' ∧ FLe s'' F'' (apply a ξ) (apply b ξ) := by
  classical
  have h1 := aleph1In_mem (M := N)
  have hw := omega_mem (M := N)
  have hBd := boundedSets_mem hS.mem
  obtain ⟨B, hB, hBA, hBu, ρ, hρ, hρs, hlate, k, Q, hQ, hQb, hQc⟩ :=
    exists_uniform hS hA hAW hAu ha hb haf hbf
  have hBW : B ⊆ aleph1In N := fun _ h ↦ hAW (hBA h)
  have has {ξ : ZFSet.{u}} (hξ : ξ ∈ B) := mem_freeParts.mp (apply_mem_codomain haf (hBA hξ))
  obtain ⟨e, he, hcov⟩ := hc.exists_persistent hI hIc hE hr hB hBW hBu
  obtain ⟨σ, hσ, hσf, hσe, hσs⟩ := hs e he
  have hσp {j : ZFSet.{u}} (hj : j ∈ ZFSet.omega) : ZFSet.pair j (apply σ j) ∈ σ :=
    pair_apply_mem (isFunction_of_isFunc hσf) ((dom_eq_of_isFunc hσf).symm ▸ hj)
  -- indices for the terms of the spine
  obtain ⟨X, hX, hXf, hXs⟩ := exists_selector_of_definable (prod_mem hw h1) hB
    (P := fun p ξ ↦ ∃ j ∈ ZFSet.omega, ∃ ζ ∈ aleph1In N, p = ZFSet.pair j ζ ∧ ζ ∈ ξ ∧
      ∃ i ∈ I, ZFSet.pair j i ∈ σ ∧ ZFSet.pair ξ i ∈ r) (by zfdef) fun p hp ↦ by
        obtain ⟨j, hj, ζ, hζ, rfl⟩ := ZFSet.mem_prod.mp hp
        obtain ⟨ξ, hξ, hζξ, hri⟩ := hcov _ (hσe j hj) ζ hζ
        exact ⟨ξ, hξ, j, hj, ζ, hζ, rfl, hζξ, _, hE e he (hσe j hj), hσp hj, hri⟩
  let x (j ζ : ZFSet.{u}) := apply X (ZFSet.pair j ζ)
  have hx {j ζ : ZFSet.{u}} (hj : j ∈ ZFSet.omega) (hζ : ζ ∈ aleph1In N) : x j ζ ∈ B ∧
      ZFSet.pair (ZFSet.pair j ζ) (x j ζ) ∈ X ∧ ζ ∈ x j ζ ∧
        ZFSet.pair (x j ζ) (apply σ j) ∈ r := by
    have hp := ZFSet.pair_mem_prod.mpr ⟨hj, hζ⟩
    obtain ⟨j', -, ζ', -, he, h2, i, -, h3, h4⟩ := hXs _ hp
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact ⟨apply_mem_codomain hXf hp, pair_apply_mem (isFunction_of_isFunc hXf)
      ((dom_eq_of_isFunc hXf).symm ▸ hp), h2, apply_eq_of_mem (isFunction_of_isFunc hσf) h3 ▸ h4⟩
  have hXu {j ζ ξ : ZFSet.{u}} (h : ZFSet.pair (ZFSet.pair j ζ) ξ ∈ X) : x j ζ = ξ :=
    apply_eq_of_mem (isFunction_of_isFunc hXf) h
  obtain ⟨V, hV⟩ := exists_isUltrafilterIn (N := N)
  obtain ⟨U, hU, -⟩ := exists_isUniformUltrafilterIn (M := N) isCofinalAleph1In_aleph1In h1
    fun _ h ↦ h
  -- the limits of the bounded sets
  let R (l : ℕ) (α j ζ : ZFSet.{u}) : Prop := ∃ ξ ∈ aleph1In N,
    ZFSet.pair (ZFSet.pair j ζ) ξ ∈ X ∧ ZFSet.pair (ZFSet.pair ξ (zfNat l)) α ∈ Q
  let z (l : ℕ) := ZFSet.sep (fun α ↦ EventuallyIn V U (R l α)) (aleph1In N)
  have hz (l : ℕ) : z l ∈ boundedSets N S := by
    refine mem_boundedSets.mpr ⟨limit_mem hV hU hX hQ (zfNat_mem_omega l), ZFSet.sep_subset,
      fun c hc hcz hcf ↦ ?_⟩
    obtain ⟨j, hj, -, ζ, hζ, -, h⟩ := (EventuallyIn.ball (N := N) hV hU hcf.toFinset (P := R l)
      fun α hα ↦ (ZFSet.mem_sep.mp (hcz (hcf.mem_toFinset.mp hα))).2).exists_above hV hU
        ZFSet.omega_zero omega_mem_aleph1In
    obtain ⟨y, hy, hQy⟩ := hQb _ (hx hj hζ).1 l
    refine (mem_boundedSets.mp hy).2.2 c hc (fun α hα ↦ ?_) hcf
    obtain ⟨ξ, -, hξ, hα⟩ := h α (hcf.mem_toFinset.mpr hα)
    exact hQy α (hXu hξ ▸ hα)
  obtain ⟨hHN, hHB, hHf⟩ := (mem_promises hBd).mp hH
  obtain ⟨F, hF, hFm⟩ := CccPrecaliber.exists_finite_mem hBd
    (hHf.toFinset ∪ (Finset.range k).image z)
    fun y hy ↦ by
      rcases Finset.mem_union.mp hy with hy | hy
      · exact hHB (hHf.mem_toFinset.mp hy)
      · obtain ⟨l, -, rfl⟩ := Finset.mem_image.mp hy
        exact hz l
  replace hF := TransitiveModel.trans (b3FinSubsetsIn_mem hBd) hF
  have hHF : H ⊆ F := fun y hy ↦
    (hFm y).mpr (Finset.mem_union_left _ (hHf.mem_toFinset.mpr hy))
  have hzF {l : ℕ} (hl : l < k) : z l ∈ F :=
    (hFm _).mpr (Finset.mem_union_right _ (Finset.mem_image_of_mem _ (Finset.mem_range.mpr hl)))
  have hFP : F ∈ promises N S := by
    refine (mem_promises hBd).mpr ⟨hF, fun y hy ↦ ?_,
      (Finset.finite_toSet _).subset fun y hy ↦ Finset.mem_coe.mpr ((hFm y).mp hy)⟩
    rcases Finset.mem_union.mp ((hFm y).mp hy) with hy | hy
    · exact hHB (hHf.mem_toFinset.mp hy)
    · obtain ⟨l, -, rfl⟩ := Finset.mem_image.mp hy
      exact hz l
  -- the root is free and contains the given finite set
  obtain ⟨ξ₀, hξ₀, -⟩ := hBu _ omega_mem_aleph1In
  obtain ⟨-, h2, h3, h4⟩ := has hξ₀
  have hρS : ρ ∈ freeParts N S := mem_freeParts.mpr ⟨hρ, fun _ h ↦ h2 (hρs _ hξ₀ h),
    h3.subset fun _ h ↦ hρs _ hξ₀ h, fun α hα β hβ ↦ h4 α (hρs _ hξ₀ hα) β (hρs _ hξ₀ hβ)⟩
  have htρ : t ⊆ ρ := by
    intro α hα
    by_contra hαρ
    obtain ⟨δ, hδ, h⟩ := hlate α ((mem_freeParts.mp ht).2.1 hα)
    obtain ⟨ξ, hξ, hδξ⟩ := hBu δ hδ
    exact ZFSet.mem_irrefl _ (h ξ hξ hδξ α ((hle ξ (hBA hξ)).1 hα) hαρ)
  refine ⟨e, he, ρ, hρS, F, hFP, ⟨htρ, hHF, fun α hα ↦
    (hle _ (hBA hξ₀)).2.2 α (hρs _ hξ₀ hα)⟩, fun i hi s' hs' F' hF' hle' γ hγ ↦ ?_⟩
  obtain ⟨hsN, hsW, hsf, hsF⟩ := mem_freeParts.mp hs'
  -- late given conditions avoid the new condition
  have hav : EventuallyIn V U fun j ζ ↦ ∀ p ∈ hsf.toFinset.filter (· ∉ ρ) ×ˢ Finset.range k,
      ¬R p.2 p.1 j ζ := by
    refine EventuallyIn.ball (N := N) hV hU _ fun p hp ↦ ?_
    obtain ⟨hp, hl⟩ := Finset.mem_product.mp hp
    obtain ⟨hp, hpρ⟩ := Finset.mem_filter.mp hp
    have hps := hsf.mem_toFinset.mp hp
    have hpN := TransitiveModel.trans hsN hps
    have hlN := TransitiveModel.trans hw (zfNat_mem_omega p.2)
    refine (EventuallyIn.or_not hV hU (P := R p.2 p.1) (by unfold R; zfdef)).resolve_left
      fun h ↦ hle'.2.2 _ hps hpρ _ (hzF (Finset.mem_range.mp hl)) (ZFSet.mem_sep.mpr ⟨hsW hps, h⟩)
  obtain ⟨m, hm, hmr⟩ := hσs i hi
  obtain ⟨δ, hδ, hδb⟩ := hS.exists_bound hF' hs'
  obtain ⟨δ', hδ', hlate'⟩ := hlate δ hδ
  obtain ⟨j, hj, hmj, ζ, hζ, hζb, hav⟩ := hav.exists_above hV hU hm
    (union_mem_of_isOrdinal isOrdinal_aleph1In hγ hδ')
  obtain ⟨hxB, hxX, hζx, hxr⟩ := hx hj hζ
  have hxW := hBW hxB
  have hub {β : ZFSet.{u}} (hβ : β ∈ aleph1In N) (h : β ⊆ γ ∪ δ') : β ∈ x j ζ :=
    mem_aleph1In_trans hxW ((isOrdinal_aleph1In.mem hβ).mem_of_subset_of_mem
      (isOrdinal_aleph1In.mem hζ) h hζb) hζx
  have hnew {α : ZFSet.{u}} (hα : α ∈ apply a (x j ζ)) (hαρ : α ∉ ρ) : δ ∈ α :=
    hlate' _ hxB (hub hδ' fun _ h ↦ ZFSet.mem_union.mpr (.inr h)) α hα hαρ
  -- the elements of the new condition are not in the given bounded sets
  have hold {α : ZFSet.{u}} (hα : α ∈ s') (hαρ : α ∉ ρ) : ¬((∃ y ∈ apply b (x j ζ), α ∈ y) ∨
      ∃ β ∈ apply a (x j ζ), β ∉ ρ ∧ ZFSet.pair α β ∈ S) := fun h ↦ by
    obtain ⟨l, hl, hQ⟩ := hQc _ hxB α (hsW hα) h
    exact hav (α, l) (Finset.mem_product.mpr ⟨Finset.mem_filter.mpr
      ⟨hsf.mem_toFinset.mpr hα, hαρ⟩, Finset.mem_range.mpr hl⟩) ⟨_, hxW, hxX, hQ⟩
  obtain ⟨haN, haW, haf', haF⟩ := has hxB
  obtain ⟨hFN', hFB', hFf'⟩ := (mem_promises hBd).mp hF'
  obtain ⟨hbN, hbB, hbf'⟩ := (mem_promises hBd).mp (apply_mem_codomain hbf (hBA hxB))
  refine ⟨x j ζ, hBA hxB, hub hγ fun _ h ↦ ZFSet.mem_union.mpr (.inl h), hmr j hj
    ((isOrdinal_omega.mem hj).isTransitive _ hmj) _ hxW hxr, s' ∪ apply a (x j ζ), ?_,
    F' ∪ apply b (x j ζ), ?_, ⟨fun _ h ↦ ZFSet.mem_union.mpr (.inl h),
      fun _ h ↦ ZFSet.mem_union.mpr (.inl h), fun α hα hαs y hy hαy ↦ ?_⟩,
    ⟨fun _ h ↦ ZFSet.mem_union.mpr (.inr h), fun _ h ↦ ZFSet.mem_union.mpr (.inr h),
      fun α hα hαa y hy hαy ↦ ?_⟩⟩
  · refine mem_freeParts.mpr ⟨union_mem hsN haN, fun _ h ↦ (ZFSet.mem_union.mp h).elim (hsW ·)
      (haW ·), (hsf.union haf').subset fun _ h ↦ ZFSet.mem_union.mp h, fun α hα β hβ hαβ ↦ ?_⟩
    by_cases hαs : α ∈ s' <;> by_cases hβs : β ∈ s'
    · exact hsF α hαs β hβs hαβ
    · have hβa := (ZFSet.mem_union.mp hβ).resolve_left hβs
      by_cases hαρ : α ∈ ρ
      · exact haF α (hρs _ hxB hαρ) β hβa hαβ
      · exact fun h ↦ hold hαs hαρ (.inr ⟨β, hβa, fun h ↦ hβs (hle'.1 h), h⟩)
    · have hαa := (ZFSet.mem_union.mp hα).resolve_left hαs
      exact (ZFSet.mem_asymm (hδb β (.inl hβs)) (mem_aleph1In_trans (hsW hβs)
        (hnew hαa fun h ↦ hαs (hle'.1 h)) hαβ)).elim
    · exact haF α ((ZFSet.mem_union.mp hα).resolve_left hαs) β
        ((ZFSet.mem_union.mp hβ).resolve_left hβs) hαβ
  · exact (mem_promises hBd).mpr ⟨union_mem hFN' hbN, fun _ h ↦ (ZFSet.mem_union.mp h).elim
      (hFB' ·) (hbB ·), (hFf'.union hbf').subset fun _ h ↦ ZFSet.mem_union.mp h⟩
  · have hαa := (ZFSet.mem_union.mp hα).resolve_left hαs
    exact ZFSet.mem_asymm (hδb α (.inr ⟨y, hy, hαy⟩)) (hnew hαa fun h ↦ hαs (hle'.1 h))
  · have hαs := (ZFSet.mem_union.mp hα).resolve_right hαa
    exact hold hαs (fun h ↦ hαa (hρs _ hxB h)) (.inl ⟨y, hy, hαy⟩)

end TopologyByExample.Forcing.FreePoset
