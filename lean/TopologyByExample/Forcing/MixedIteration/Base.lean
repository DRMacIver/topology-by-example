/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Definability.Choice
public import TopologyByExample.Forcing.MixedIteration.Basic
import TopologyByExample.Forcing.Cardinals.Dominating
import TopologyByExample.Forcing.Cardinals.DominatingSentence
import TopologyByExample.Forcing.Cohen.Dominating
import TopologyByExample.Forcing.Sequence.BinaryAll

/-!
# A filling family under the continuum hypothesis

Under CH enumerate all functions `ω → ω` as `a_η` for `η < ω₁`. Choose `f_ξ` to agree infinitely
often with every `a_η` for `η ≤ ξ`, and to begin with a finite sequence prescribed by
bookkeeping. If `f` were not filling then a function choosing a missing value below each large `n`
would be some `a_η`, and every `f_ξ` with `ξ > η` agrees with it somewhere.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

namespace Filling

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- An unbounded set of countable ordinals is uncountable. -/
theorem exists_mem_of_surjection {U : ZFSet.{u}} (hU : U ∈ M) (hs : U ⊆ aleph1In M)
    (h : HasSurjectionIn M U (aleph1In M)) {γ : ZFSet.{u}} (hγ : γ ∈ aleph1In M) :
    ∃ ξ ∈ U, γ ∈ ξ := by
  by_contra! hn
  have hs1 : insert γ γ ∈ aleph1In M := isLimitOrdinal_aleph1In.2.2 γ hγ
  have hc : IsCountableIn M U := by
    refine isCountableIn_of_subset hU (trans aleph1In_mem hs1) (fun ξ hξ ↦ ?_)
      (isCountableIn_of_mem_aleph1In hs1)
    rcases (isOrdinal_aleph1In.mem (hs hξ)).mem_trichotomous (isOrdinal_aleph1In.mem hγ) with
      h1 | rfl | h1
    · exact ZFSet.mem_insert_of_mem _ h1
    · exact ZFSet.mem_insert _ _
    · exact (hn ξ hξ h1).elim
  exact not_isCountableIn_aleph1In (hasInjectionIn_trans aleph1In_mem hU omega_mem
    (hasInjectionIn_of_hasSurjectionIn aleph1In_mem hU h) hc)

/-- Code a function into `ω^ω` as a function on a product. -/
private theorem exists_uncurry {w t : ZFSet.{u}} (hw : w ∈ M) (ht : t ∈ M)
    (htf : ZFSet.IsFunc w (omegaFunsIn M) t) :
    ∃ a ∈ M, ZFSet.IsFunc (ZFSet.prod w ZFSet.omega) ZFSet.omega a ∧
      ∀ ξ y, ZFSet.pair ξ y ∈ t → ∀ n v, Val a ξ n v ↔ ZFSet.pair n v ∈ y := by
  have hW : ZFSet.omega.{u} ∈ M := omega_mem
  have hF := omegaFunsIn_mem (M := M)
  have hti := isFunction_of_isFunc htf
  let R (x v : ZFSet.{u}) := ∃ ξ ∈ w, ∃ n ∈ ZFSet.omega, x = ZFSet.pair ξ n ∧
    ∃ y ∈ omegaFunsIn M, ZFSet.pair ξ y ∈ t ∧ ZFSet.pair n v ∈ y
  have hR : Definable2 M R :=
    (DefinablePred.bex_const trans hw (DefinablePred.bex_const trans hW
      ((PureDelta0.isPair 1 0 2).toDefinablePred.and (DefinablePred.bex_const trans hF
        ((Delta0Pred.pair_mem_const trans nonempty ht 2 0).toDefinable.and
          (PureDelta0.pair_mem 1 4 0).toDefinablePred))))).of_iff fun _ _ ↦ Iff.rfl
  have hval : ∀ ξ y, ZFSet.pair ξ y ∈ t → ∀ n v,
      Val (ZFSet.pairSep R (ZFSet.prod w ZFSet.omega) ZFSet.omega) ξ n v ↔
        ZFSet.pair n v ∈ y := fun ξ y hy n v ↦ by
    obtain ⟨hξ, hyF⟩ := ZFSet.pair_mem_prod.mp (htf.1 hy)
    rw [Val, pair_mem_pairSep]
    constructor
    · rintro ⟨-, -, ξ', -, n', -, he, y', -, hy', h⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact hti.2 _ _ _ hy hy' ▸ h
    · intro h
      obtain ⟨hn, hv⟩ := ZFSet.pair_mem_prod.mp ((mem_omegaFunsIn.mp hyF).2.1 h)
      exact ⟨ZFSet.pair_mem_prod.mpr ⟨hξ, hn⟩, hv, ξ, hξ, n, hn, rfl, y, hyF, hy, h⟩
  refine ⟨_, pairSep_mem hR (prod_mem hw hW) hW, ⟨pairSep_subset, fun x hx ↦ ?_⟩, hval⟩
  obtain ⟨ξ, hξ, n, hn, rfl⟩ := ZFSet.mem_prod.mp hx
  obtain ⟨y, hy, -⟩ := htf.2 ξ hξ
  obtain ⟨v, hv, hu⟩ := (mem_omegaFunsIn.mp (ZFSet.pair_mem_prod.mp (htf.1 hy)).2).2.2 n hn
  exact ⟨v, (hval ξ y hy n v).mpr hv, fun v' hv' ↦ hu v' ((hval ξ y hy n v').mp hv')⟩

/-- The functions of the family belong to the model. -/
private theorem exists_section {w a ξ : ZFSet.{u}} (ha : a ∈ M) (hw : w ∈ M)
    (haf : ZFSet.IsFunc (ZFSet.prod w ZFSet.omega) ZFSet.omega a) (hξ : ξ ∈ w) :
    ∃ y ∈ omegaFunsIn M, ∀ n v, ZFSet.pair n v ∈ y ↔ Val a ξ n v := by
  have hW : ZFSet.omega.{u} ∈ M := omega_mem
  have hR : Definable2 M (fun n v ↦ Val a ξ n v) :=
    ((pureDelta0_val 2 3 0 1).toDefinable2 (M := M) [a, ξ]
      (by simp [ha, trans hw hξ])).of_iff fun _ _ ↦ Iff.rfl
  have h (n v : ZFSet.{u}) : ZFSet.pair n v ∈ ZFSet.pairSep (Val a ξ) ZFSet.omega ZFSet.omega ↔
      Val a ξ n v := by
    rw [pair_mem_pairSep]
    refine ⟨fun h ↦ h.2.2, fun h ↦ ?_⟩
    obtain ⟨h1, h2⟩ := ZFSet.pair_mem_prod.mp (haf.1 h)
    exact ⟨(ZFSet.pair_mem_prod.mp h1).2, h2, h⟩
  refine ⟨_, mem_omegaFunsIn.mpr ⟨pairSep_mem hR hW hW, pairSep_subset, fun n hn ↦ ?_⟩, h⟩
  obtain ⟨v, hv, hu⟩ := haf.2 _ (ZFSet.pair_mem_prod.mpr ⟨hξ, hn⟩)
  exact ⟨v, (h n v).mpr hv, fun v' hv' ↦ hu v' ((h n v').mp hv')⟩

/-- A function which begins as prescribed and agrees infinitely often with countably many
given functions. -/
private theorem exists_agreeing {a η N c : ZFSet.{u}} (ha : a ∈ M)
    (haf : ZFSet.IsFunc (ZFSet.prod (aleph1In M) ZFSet.omega) ZFSet.omega a)
    (hη : η ∈ aleph1In M) (hN : N ∈ ZFSet.omega) (hc : c ∈ aleph1In M) (hc0 : c ≠ ∅) :
    ∃ g ∈ omegaFunsIn M, (∀ n ∈ N, ∀ v ∈ ZFSet.omega, ZFSet.pair n v ∈ g → Val a η n v) ∧
      ∀ δ ∈ c, ∀ k ∈ ZFSet.omega, ∃ n ∈ ZFSet.omega, k ∈ n ∧ ∃ v ∈ ZFSet.omega,
        ZFSet.pair n v ∈ g ∧ Val a δ n v := by
  have hW : ZFSet.omega.{u} ∈ M := omega_mem
  have h1 := aleph1In_mem (M := M)
  have hcM := trans h1 hc
  have hcs := isOrdinal_aleph1In.isTransitive _ hc
  obtain ⟨δ₀, hδ₀⟩ : ∃ δ, δ ∈ c := by
    by_contra! h
    exact hc0 ((ZFSet.eq_empty c).mpr h)
  obtain ⟨s, hs, hsf, hss⟩ := hasSurjectionIn_of_hasInjectionIn (prod_mem hcM hW) hW
    (ZFSet.pair_mem_prod.mpr ⟨hδ₀, ZFSet.omega_zero⟩)
    (isCountableIn_prod hcM hW (isCountableIn_of_mem_aleph1In hc) (hasInjectionIn_refl hW))
  have hsi := isFunction_of_isFunc hsf
  let R (n v : ZFSet.{u}) := (n ∈ N → Val a η n v) ∧ (n ∉ N → ∃ δ ∈ c, ∃ j ∈ ZFSet.omega,
    ZFSet.pair n (ZFSet.pair δ j) ∈ s ∧ Val a δ n v)
  have hR : Definable2 M R := by
    have h : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ (ρ 0 ∈ ρ 2 → Val (ρ 3) (ρ 4) (ρ 0) (ρ 1)) ∧
        (ρ 0 ∉ ρ 2 → ∃ δ ∈ ρ 5, ∃ j ∈ ρ 6, (∃ q ∈ ran (ρ 7), q = ZFSet.pair δ j ∧
          ZFSet.pair (ρ 0) q ∈ ρ 7) ∧ Val (ρ 3) δ (ρ 0) (ρ 1))) :=
      ((PureDelta0.mem 0 2).imp (pureDelta0_val 3 4 0 1)).and
        ((PureDelta0.mem 0 2).not.imp (PureDelta0.bex 5 (PureDelta0.bex 7
          ((PureDelta0.bex_ran 9 ((PureDelta0.isPair 2 1 0).and (PureDelta0.pair_mem 3 0 10))).and
            (pureDelta0_val 5 1 2 3)))))
    refine (h.toDefinable2 (M := M) [N, a, η, c, ZFSet.omega, s]
      (by simp [trans hW hN, ha, trans h1 hη, hcM, hW, hs])).of_iff fun ρ _ ↦ ?_
    refine and_congr Iff.rfl (imp_congr Iff.rfl (exists_congr fun δ ↦ and_congr Iff.rfl
      (exists_congr fun j ↦ and_congr Iff.rfl (and_congr ?_ Iff.rfl))))
    exact ⟨fun ⟨q, _, he, h⟩ ↦ he ▸ h, fun h ↦ ⟨_, mem_ran.mpr ⟨_, h⟩, rfl, h⟩⟩
  obtain ⟨g, hg, hgf, hgR⟩ := Singular.select_rel hW hW hR fun n hn ↦ by
    have hv (δ : ZFSet.{u}) (hδ : δ ∈ aleph1In M) : ∃ v ∈ ZFSet.omega, Val a δ n v := by
      obtain ⟨v, hv, -⟩ := haf.2 _ (ZFSet.pair_mem_prod.mpr ⟨hδ, hn⟩)
      exact ⟨v, (ZFSet.pair_mem_prod.mp (haf.1 hv)).2, hv⟩
    by_cases hnN : n ∈ N
    · obtain ⟨v, hv, h⟩ := hv η hη
      exact ⟨v, hv, fun _ ↦ h, fun h ↦ (h hnN).elim⟩
    · obtain ⟨q, hq, -⟩ := hsf.2 n hn
      obtain ⟨δ, hδ, j, hj, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.pair_mem_prod.mp (hsf.1 hq)).2
      obtain ⟨v, hv, h⟩ := hv δ (hcs hδ)
      exact ⟨v, hv, fun h ↦ (hnN h).elim, fun _ ↦ ⟨δ, hδ, j, hj, hq, h⟩⟩
  refine ⟨g, mem_omegaFunsIn.mpr ⟨hg, hgf⟩, fun n hn v _ h ↦ (hgR _ _ h).1 hn,
    fun δ hδ k hk ↦ ?_⟩
  obtain ⟨N, rfl⟩ := mem_omega_iff.mp hN
  obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
  -- some preimage of a pair with first entry `δ` is large
  have hex : ∃ m : ℕ, N ≤ m ∧ k < m ∧ ∃ j, ZFSet.pair (zfNat m) (ZFSet.pair δ j) ∈ s := by
    have hq (j : ℕ) : ∃ m : ℕ, ZFSet.pair (zfNat m) (ZFSet.pair δ (zfNat j)) ∈ s := by
      obtain ⟨m, hm, h⟩ := hss _ (ZFSet.pair_mem_prod.mpr ⟨hδ, zfNat_mem_omega j⟩)
      obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
      exact ⟨m, h⟩
    choose m hm using hq
    have hinj : Function.Injective m := fun i j h ↦ by
      have h1 := hm i
      rw [h] at h1
      exact zfNat_injective (ZFSet.pair_inj.mp (hsi.2 _ _ _ h1 (hm j))).2
    obtain ⟨i, hj⟩ : ∃ i, N + k < m i := by
      by_contra! h
      exact Set.infinite_range_of_injective hinj ((Set.finite_le_nat (N + k)).subset
        (Set.range_subset_iff.mpr h))
    exact ⟨m i, by omega, by omega, _, hm i⟩
  obtain ⟨m, hNm, hkm, j, hj⟩ := hex
  obtain ⟨v, hv, -⟩ := hgf.2 _ (zfNat_mem_omega m)
  obtain ⟨δ', -, j', -, h1, h2⟩ := (hgR _ _ hv).2 fun h ↦ absurd (zfNat_mem_iff.mp h) (by omega)
  obtain ⟨rfl, -⟩ := ZFSet.pair_inj.mp (hsi.2 _ _ _ hj h1)
  exact ⟨_, zfNat_mem_omega m, zfNat_mem_iff.mpr hkm, v, (ZFSet.pair_mem_prod.mp (hgf.1 hv)).2,
    hv, h2⟩

/-- Under CH there is a filling family of functions in which initial segments recur. -/
theorem exists_fills_of_chIn (hCH : CHIn M) :
    ∃ f ∈ M, ZFSet.IsFunc (ZFSet.prod (aleph1In M) ZFSet.omega) ZFSet.omega f ∧
      Fills M (aleph1In M) f ∧ Recurs (aleph1In M) f := by
  have hW : ZFSet.omega.{u} ∈ M := omega_mem
  have h1 := aleph1In_mem (M := M)
  have h01 : (∅ : ZFSet.{u}) ∈ aleph1In M := omega_subset_aleph1In ZFSet.omega_zero
  have hF := omegaFunsIn_mem (M := M)
  have hid : idFunc ZFSet.omega ∈ omegaFunsIn M :=
    mem_omegaFunsIn.mpr ⟨idFunc_mem hW, (isBijection_idFunc _).1.1⟩
  -- enumerate all functions
  obtain ⟨t, ht, htf, hts⟩ := hasSurjectionIn_of_hasInjectionIn hF h1 hid
    (hasInjectionIn_trans hF (powersetIn_mem hW) h1 rnd_hasInjectionIn_omegaFunsIn_powerset hCH)
  obtain ⟨a, ha, haf, hat⟩ := exists_uncurry h1 ht htf
  have hall : ∀ y ∈ omegaFunsIn M, ∃ η ∈ aleph1In M, ∀ n v, Val a η n v ↔ ZFSet.pair n v ∈ y :=
    fun y hy ↦ by
      obtain ⟨η, hη, h⟩ := hts y hy
      exact ⟨η, hη, hat η y h⟩
  -- the bookkeeping of initial segments
  have hB := prod_mem (prod_mem h1 hW) h1
  have hsq := hasInjectionIn_card_prod_self h1 (isCardinalIn_aleph1In (M := M))
    omega_subset_aleph1In
  obtain ⟨e, he, hef, hes⟩ := hasSurjectionIn_of_hasInjectionIn hB h1
    (ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨h01, ZFSet.omega_zero⟩, h01⟩)
    (hasInjectionIn_trans hB (prod_mem h1 h1) h1
      (hasInjectionIn_prod_map (prod_mem h1 hW) h1 h1 h1
        (hasInjectionIn_trans (prod_mem h1 hW) (prod_mem h1 h1) h1
          (hasInjectionIn_prod_map h1 hW h1 h1 (hasInjectionIn_refl h1)
            (hasInjectionIn_of_subset hW omega_subset_aleph1In)) hsq)
        (hasInjectionIn_refl h1)) hsq)
  have hei := isFunction_of_isFunc hef
  let R (ξ g : ZFSet.{u}) := (∃ q ∈ ZFSet.prod (ZFSet.prod (aleph1In M) ZFSet.omega) (aleph1In M),
      ZFSet.pair ξ q ∈ e ∧ ∃ x ∈ ZFSet.prod (aleph1In M) ZFSet.omega, ∃ δ ∈ aleph1In M,
        q = ZFSet.pair x δ ∧ ∃ η ∈ aleph1In M, ∃ N ∈ ZFSet.omega, x = ZFSet.pair η N ∧
          ∀ n ∈ N, ∀ v ∈ ZFSet.omega, ZFSet.pair n v ∈ g → Val a η n v) ∧
    ∀ δ ∈ aleph1In M, (δ ∈ ξ ∨ δ = ξ) → ∀ k ∈ ZFSet.omega, ∃ n ∈ ZFSet.omega, k ∈ n ∧
      ∃ v ∈ ZFSet.omega, ZFSet.pair n v ∈ g ∧ Val a δ n v
  have hR : Definable2 M R := by
    have h : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ (∃ q ∈ ρ 2,
        ZFSet.pair (ρ 0) q ∈ ρ 3 ∧ ∃ x ∈ ρ 4, ∃ δ ∈ ρ 5,
        q = ZFSet.pair x δ ∧ ∃ η ∈ ρ 5, ∃ N ∈ ρ 6, x = ZFSet.pair η N ∧
          ∀ n ∈ N, ∀ v ∈ ρ 6, ZFSet.pair n v ∈ ρ 1 → Val (ρ 7) η n v) ∧
      ∀ δ ∈ ρ 5, (δ ∈ ρ 0 ∨ δ = ρ 0) → ∀ k ∈ ρ 6, ∃ n ∈ ρ 6, k ∈ n ∧
        ∃ v ∈ ρ 6, ZFSet.pair n v ∈ ρ 1 ∧ Val (ρ 7) δ n v) :=
      (PureDelta0.bex 2 ((PureDelta0.pair_mem 1 0 4).and (PureDelta0.bex 5 (PureDelta0.bex 7
        ((PureDelta0.isPair 1 0 2).and (PureDelta0.bex 8 (PureDelta0.bex 10
          ((PureDelta0.isPair 1 0 3).and (PureDelta0.ball 0 (PureDelta0.ball 12
            ((PureDelta0.pair_mem 1 0 8).imp (pureDelta0_val 14 3 1 0)))))))))))).and
      (PureDelta0.ball 5 (((PureDelta0.mem 0 1).or (PureDelta0.eq 0 1)).imp (PureDelta0.ball 7
        (PureDelta0.bex 8 ((PureDelta0.mem 1 0).and (PureDelta0.bex 9
          ((PureDelta0.pair_mem 1 0 5).and (pureDelta0_val 11 3 1 0))))))))
    exact (h.toDefinable2 (M := M) [ZFSet.prod (ZFSet.prod (aleph1In M) ZFSet.omega) (aleph1In M),
      e, ZFSet.prod (aleph1In M) ZFSet.omega, aleph1In M, ZFSet.omega, a]
      (by simp [hB, he, prod_mem h1 hW, h1, hW, ha])).of_iff fun _ _ ↦ Iff.rfl
  obtain ⟨g, hg, hgf, hgR⟩ := Singular.select_rel h1 hF hR fun ξ hξ ↦ by
    obtain ⟨q, hq, -⟩ := hef.2 ξ hξ
    have hq' := (ZFSet.pair_mem_prod.mp (hef.1 hq)).2
    obtain ⟨x, hx, δ, hδ, rfl⟩ := ZFSet.mem_prod.mp hq'
    obtain ⟨η, hη, N, hN, rfl⟩ := ZFSet.mem_prod.mp hx
    obtain ⟨g, hg, hg1, hg2⟩ := exists_agreeing ha haf hη hN
      (isLimitOrdinal_aleph1In.2.2 ξ hξ) (fun h ↦ ZFSet.notMem_empty ξ (h ▸ ZFSet.mem_insert _ _))
    exact ⟨g, hg, ⟨_, hq', hq, _, hx, δ, hδ, rfl, η, hη, N, hN, rfl, hg1⟩, fun δ' _ hδ' ↦
      hg2 δ' (ZFSet.mem_insert_iff.mpr hδ'.symm)⟩
  obtain ⟨f, hf, hff, hfg⟩ := exists_uncurry h1 hg hgf
  refine ⟨f, hf, hff, fun S hS hSs hu k hk ↦ ?_, fun η hη N hN γ hγ ↦ ?_⟩
  · by_contra! hno
    obtain ⟨y, hy, hyf, hyR⟩ := Singular.select_rel hW hW
      (R := fun n v ↦ k ∈ n → ∀ ξ ∈ S, ¬ Val f ξ n v)
      ((((PureDelta0.mem 2 0).imp (PureDelta0.ball 3 (pureDelta0_val 5 0 1 2).not)).toDefinable2
        (M := M) [k, S, f] (by simp [trans hW hk, hS, hf])).of_iff fun _ _ ↦ Iff.rfl)
      fun n hn ↦ by
        by_cases h : k ∈ n
        · obtain ⟨v, hv, h'⟩ := hno n hn h
          exact ⟨v, isOrdinal_omega.isTransitive _ hn hv, fun _ ↦ h'⟩
        · exact ⟨∅, ZFSet.omega_zero, fun h' ↦ (h h').elim⟩
    obtain ⟨η, hη, hηy⟩ := hall y (mem_omegaFunsIn.mpr ⟨hy, hyf⟩)
    obtain ⟨ξ, hξ, hηξ⟩ := hu η hη
    obtain ⟨z, hz, -⟩ := hgf.2 ξ (hSs hξ)
    obtain ⟨n, -, hkn, v, -, h2, h3⟩ := (hgR _ _ hz).2 η hη (.inl hηξ) k hk
    exact hyR n v ((hηy n v).mp h3) hkn ξ hξ ((hfg _ _ hz n v).mpr h2)
  · obtain ⟨y, hy, hyη⟩ := exists_section hf h1 hff hη
    obtain ⟨η', hη', hηy⟩ := hall y hy
    let U := ZFSet.sep (fun ξ ↦ ∃ δ ∈ aleph1In M,
      ZFSet.pair ξ (ZFSet.pair (ZFSet.pair η' N) δ) ∈ e) (aleph1In M)
    have hx : ZFSet.pair η' N ∈ ZFSet.prod (aleph1In M) ZFSet.omega :=
      ZFSet.pair_mem_prod.mpr ⟨hη', hN⟩
    have hd : Definable2 M (fun ξ δ ↦ ZFSet.pair ξ (ZFSet.pair (ZFSet.pair η' N) δ) ∈ e) := by
      have h : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ∃ q ∈ ran (ρ 3), q = ZFSet.pair (ρ 2) (ρ 1) ∧
          ZFSet.pair (ρ 0) q ∈ ρ 3) :=
        PureDelta0.bex_ran 3 ((PureDelta0.isPair 3 2 0).and (PureDelta0.pair_mem 1 0 4))
      exact (h.toDefinable2 (M := M) [ZFSet.pair η' N, e]
        (by simp [trans (prod_mem h1 hW) hx, he])).of_iff fun _ _ ↦
          ⟨fun ⟨q, _, he, h⟩ ↦ by subst he; exact h, fun h ↦ ⟨_, mem_ran.mpr ⟨_, h⟩, rfl, h⟩⟩
    have hU : U ∈ M := sep_mem_of_definable ((DefinablePred.bex_const trans h1
      (hd.reindex (fun | 0 => 1 | _ => 0))).of_iff fun _ _ ↦ Iff.rfl) h1
    obtain ⟨ξ, hξ, hγξ⟩ := exists_mem_of_surjection hU ZFSet.sep_subset (by
      refine ⟨_, pairSep_mem hd hU h1, ⟨pairSep_subset, fun ξ hξ ↦ ?_⟩, fun δ hδ ↦ ?_⟩
      · obtain ⟨-, δ, hδ, h⟩ := ZFSet.mem_sep.mp hξ
        exact ⟨δ, pair_mem_pairSep.mpr ⟨hξ, hδ, h⟩, fun δ' h' ↦
          (ZFSet.pair_inj.mp (hei.2 _ _ _ (pair_mem_pairSep.mp h').2.2 h)).2⟩
      · obtain ⟨ξ, hξ, h⟩ := hes _ (ZFSet.pair_mem_prod.mpr ⟨hx, hδ⟩)
        have hξU : ξ ∈ U := ZFSet.mem_sep.mpr ⟨hξ, δ, hδ, h⟩
        exact ⟨ξ, hξU, pair_mem_pairSep.mpr ⟨hξU, hδ, h⟩⟩) hγ
    obtain ⟨hξ, δ, -, hξe⟩ := ZFSet.mem_sep.mp hξ
    refine ⟨ξ, hξ, hγξ, fun n hn v hv h ↦ ?_⟩
    obtain ⟨z, hz, -⟩ := hgf.2 ξ hξ
    obtain ⟨⟨q, -, hq, x, -, δ', -, rfl, η₁, -, N₁, -, rfl, h3⟩, -⟩ := hgR _ _ hz
    obtain ⟨h4, -⟩ := ZFSet.pair_inj.mp (hei.2 _ _ _ hξe hq)
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h4
    exact (hyη n v).mp ((hηy n v).mp (h3 n hn v hv ((hfg _ _ hz n v).mp h)))

end Filling

end TopologyByExample.Forcing
