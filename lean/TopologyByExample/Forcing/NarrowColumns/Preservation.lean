/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ConvergenceModels.Step
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.PartitionForcing.Width
import TopologyByExample.Forcing.SouslinFree.Countable.Family
import TopologyByExample.Forcing.Internal.Selector
import TopologyByExample.Forcing.SouslinExtension.Basic
import TopologyByExample.Forcing.SplittingCompacta.Cohen
import TopologyByExample.Forcing.CohenSymmetry.Names
import TopologyByExample.Forcing.Examples.PFAImpliesOCA
import TopologyByExample.Forcing.Layer015
import all TopologyByExample.Forcing.ConvergenceModels.Small

/-!
# Preservation of splitting columns with an arbitrary bound on the tests

If every free filter and every dense family of infinite subsets of the integers can
be tested by at most `κ` reals, this remains true after forcing with a partial
order of size at most `κ` adding no reals. For each condition form the filter of
sets forced into the filter and the dense family of sets possibly belonging to
the family. The union of the testing sets for these ground-model pairs works in
the extension.

This file adapts the proof by Claude (Anthropic's AI model) in
`ConvergenceModels.Small`. It was written by Codex (OpenAI's AI model) working
under the direction of David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.SplittingColumns

open TransitiveModel RowHitting CohenSymmetry PartitionForcing

/-- Every free filter and dense family can be tested by at most `κ` sets. -/
@[expose] def BoundedTestsIn (M : Set ZFSet.{u}) [TransitiveModel M] (κ : ZFSet.{u}) : Prop :=
  ∀ F ∈ M, ∀ K ∈ M, FreeFilterIn M F → K ⊆ powersetIn M ZFSet.omega → DenseFamilyIn M K →
    ∃ C ∈ M, C ⊆ powersetIn M ZFSet.omega ∧ HasInjectionIn M C κ ∧ TestsIn M F K C

section Forced

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {G : Set ZFSet.{u}}

/-- Small forcing adding no reals preserves the bound on the size of testing families. -/
theorem BoundedTestsIn.extend {κ : ZFSet.{u}} (h : BoundedTestsIn M.carrier κ)
    (hκ : κ ∈ M.carrier) (hcard : IsCardinalIn M.carrier κ) (hωκ : ZFSet.omega ⊆ κ)
    (hPκ : HasInjectionIn M.carrier P.P κ)
    (hreal : ∀ H, ∀ hH : IsGeneric P H, powersetIn (M.extend P hH).carrier ZFSet.omega =
      powersetIn M.carrier ZFSet.omega)
    (hG : IsGeneric P G) : BoundedTestsIn (M.extend P hG).carrier κ := by
  rintro _ ⟨σ, hσ, hσn, rfl⟩ _ ⟨τ, hτ, hτn, rfl⟩ hF - hK
  have hω : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have hP := P.P_mem
  let R := powersetIn M.carrier ZFSet.omega
  have hR : R ∈ M.carrier := powersetIn_mem hω
  have hRR := powersetIn_mem (M := M.carrier) hR
  have mR {x : ZFSet.{u}} : x ∈ R ↔ x ∈ M.carrier ∧ x ⊆ ZFSet.omega := mem_powersetIn hω
  have hMN {H} (hH : IsGeneric P H) : M.carrier ⊆ (M.extend P hH).carrier :=
    subset_genericExtension P hH.one_mem
  have hback {H} (hH : IsGeneric P H) {x : ZFSet.{u}} (hx : x ∈ (M.extend P hH).carrier)
      (hxω : x ⊆ ZFSet.omega) : x ∈ M.carrier := by
    have h := (mem_powersetIn omega_mem).mpr ⟨hx, hxω⟩
    rw [hreal H hH] at h
    exact (mR.mp h).1
  -- Deciding whether a set of naturals belongs to one of the two families.
  let D (s x ν : ZFSet.{u}) : Prop := x ∈ R ∧ ForcesMem P s (check P.one x) ν
  have hD : Definable3 M.carrier D :=
    ((definable3_forcesMem_check M P hR).reindex (fun | 0 => 0 | 1 => 2 | 2 => 1 | n => n)).of_iff
      fun _ _ ↦ Iff.rfl
  have hDi {s x ν : ZFSet.{u}} (hs : s ∈ P.P) (hx : x ∈ R) (hν : ν ∈ M.carrier)
      (hνn : IsName P.P ν) : D s x ν ↔ ∀ H, IsGeneric P H → s ∈ H → x ∈ val H ν := by
    refine (and_iff_right hx).trans ((forcesMem_iff_forall_generic M P hs
      (check_mem P.one_mem (mR.mp hx).1) hν (isName_check P.one_mem_P x) hνn).trans
        (forall₃_congr fun H hH _ ↦ ?_))
    rw [val_check hH.one_mem]
  have hDtruth {H : Set ZFSet.{u}} (hH : IsGeneric P H) {x ν : ZFSet.{u}} (hx : x ∈ R)
      (hν : ν ∈ M.carrier) (hνn : IsName P.P ν) (h : x ∈ val H ν) : ∃ p ∈ H, D p x ν := by
    have ht := truth_mem hH (check_mem P.one_mem (mR.mp hx).1) hν (isName_check P.one_mem_P x) hνn
    rw [val_check hH.one_mem] at ht
    obtain ⟨p, hp, h⟩ := ht.mp h
    exact ⟨p, hp, hx, h⟩
  have hDmono {s r x ν : ZFSet.{u}} (h : D s x ν) (hrs : P.Le r s) : D r x ν := ⟨h.1, h.2.mono hrs⟩
  -- A condition forcing that the two names give a free filter and a dense family.
  obtain ⟨p, hpG, hp⟩ := exists_condition hG hσ hσn hτ hτn hτ hτn
    (R := fun T w F K _ ↦ (w ∈ F ∧ (∀ E ∈ F, E ⊆ w ∧ ∀ N ∈ w, ∃ n ∈ E, N ∈ n) ∧
      (∀ E ∈ F, ∀ E' ∈ F, ∃ X ∈ F, ∀ n ∈ X, n ∈ E ∧ n ∈ E') ∧
      ∀ X ∈ T, X ⊆ w → ∀ E ∈ F, ∀ m ∈ w, (∀ n ∈ E, m ∈ n → n ∈ X) → X ∈ F) ∧
    ∀ S ∈ T, (S ⊆ w ∧ ∀ N ∈ w, ∃ n ∈ S, N ∈ n) →
      ∃ E ∈ K, E ⊆ S ∧ E ⊆ w ∧ ∀ N ∈ w, ∃ n ∈ E, N ∈ n) filter_dense_def ⟨hF, hK⟩
  have hp' {H} (hH : IsGeneric P H) (h : p ∈ H) :
      FreeFilterIn (M.extend P hH).carrier (val H σ) ∧
        DenseFamilyIn (M.extend P hH).carrier (val H τ) := hp H hH h
  -- The ground model families given by a condition.
  let F (s : ZFSet.{u}) := ZFSet.sep (fun x ↦ D s x σ) R
  let K (s : ZFSet.{u}) := ZFSet.sep (fun x ↦ ∃ r ∈ P.P, P.Le r s ∧ D r x τ) R
  let T (s C : ZFSet.{u}) : Prop := HasInjectionIn M.carrier C κ ∧
    ∀ A ∈ R, D s A σ → ∀ B ∈ R, (∀ E ∈ C, B ⊆ E → D s E σ) →
      ∃ X ∈ R, (∃ r ∈ P.P, P.Le r s ∧ D r X τ) ∧ MeetsBoth X A B
  have hle : Definable2 M.carrier (fun r s ↦ P.Le r s) :=
    (Delta0Pred.pair_mem_const trans nonempty P.le_mem 0 1).toDefinable
  have key {s : ZFSet.{u}} (hs : s ∈ P.P) (hsp : P.Le s p) :
      ∃ C ∈ powersetIn M.carrier R, T s C := by
    have hsM := trans hP hs
    have hpH {H} (hH : IsGeneric P H) (h : s ∈ H) : p ∈ H := hH.upward h (hG.subset hpG) hsp
    have mF {x : ZFSet.{u}} : x ∈ F s ↔ x ∈ R ∧ ∀ H, IsGeneric P H → s ∈ H → x ∈ val H σ := by
      rw [ZFSet.mem_sep]
      exact and_congr_right fun hx ↦ hDi hs hx hσ hσn
    have hFs : F s ∈ M.carrier := sep_mem_of_definable (by zfdef [hD]) hR
    have hKs : K s ∈ M.carrier := sep_mem_of_definable (by zfdef [hD, hle]) hR
    obtain ⟨H₀, hH₀, hsH₀⟩ := exists_generic M P hs
    obtain ⟨hF₀, hK₀⟩ := hp' hH₀ (hpH hH₀ hsH₀)
    have hFF : FreeFilterIn M.carrier (F s) := by
      refine ⟨mF.mpr ⟨mR.mpr ⟨hω, fun _ h ↦ h⟩, fun H hH h ↦ (hp' hH (hpH hH h)).1.1⟩,
        fun E hE ↦ hF₀.2.1 E ((mF.mp hE).2 _ hH₀ hsH₀), fun E hE E' hE' ↦ ⟨E ∩ E', ?_,
          fun n hn ↦ ZFSet.mem_inter.mp hn⟩, fun X hX hXω E hE m hm h ↦ mF.mpr
            ⟨mR.mpr ⟨hX, hXω⟩, fun H hH hsH ↦ (hp' hH (hpH hH hsH)).1.2.2.2 X (hMN hH hX) hXω E
              ((mF.mp hE).2 H hH hsH) m hm h⟩⟩
      obtain ⟨hER, hE⟩ := mF.mp hE
      obtain ⟨hER', hE'⟩ := mF.mp hE'
      exact mF.mpr ⟨mR.mpr ⟨inter_mem (mR.mp hER).1 (mR.mp hER').1,
        fun n hn ↦ (mR.mp hER).2 (ZFSet.mem_inter.mp hn).1⟩, fun H hH h ↦
          (hp' hH (hpH hH h)).1.inter ⟨σ, hσ, hσn, rfl⟩ (hE H hH h) (hE' H hH h)⟩
    have hKd : DenseFamilyIn M.carrier (K s) := by
      intro x hx hxi
      obtain ⟨y, hy, hyx, hyi⟩ := hK₀ x (hMN hH₀ hx) hxi
      have hτH : val H₀ τ ∈ (M.extend P hH₀).carrier := ⟨τ, hτ, hτn, rfl⟩
      have hyR : y ∈ R := mR.mpr ⟨hback hH₀ (trans hτH hy) hyi.1, hyi.1⟩
      obtain ⟨t, ht, hty⟩ := hDtruth hH₀ hyR hτ hτn hy
      obtain ⟨r, hr, hrs, hrt⟩ := hH₀.directed hsH₀ ht
      exact ⟨y, ZFSet.mem_sep.mpr ⟨hyR, r, hH₀.subset hr, hrs, hDmono hty hrt⟩, hyx, hyi⟩
    obtain ⟨C, hC, hCR, hC1, hT⟩ := h _ hFs _ hKs hFF (fun _ hx ↦ (ZFSet.mem_sep.mp hx).1) hKd
    refine ⟨C, (mem_powersetIn hR).mpr ⟨hC, hCR⟩, hC1, fun A hA hsA B hB hBC ↦ ?_⟩
    obtain ⟨X, hX, hXm⟩ := hT A (ZFSet.mem_sep.mpr ⟨hA, hsA⟩) B (mR.mp hB).1 (mR.mp hB).2
      fun E hE hBE ↦ ZFSet.mem_sep.mpr ⟨hCR hE, hBC E hE hBE⟩
    obtain ⟨hXR, hX⟩ := ZFSet.mem_sep.mp hX
    exact ⟨X, hXR, hX, hXm⟩
  obtain ⟨c, hc, hcf, hcT⟩ := exists_selector_of_definable
    (P := fun s C ↦ P.Le s p → T s C) hP hRR (by
      have hpM := trans hP (hG.subset hpG)
      unfold T MeetsBoth
      zfdef [hD, hle, definable_hasInjectionIn]) fun s hs ↦ by
      by_cases hsp : P.Le s p
      · obtain ⟨C, hC, hT⟩ := key hs hsp
        exact ⟨C, hC, fun _ ↦ hT⟩
      · exact ⟨R, (mem_powersetIn hR).mpr ⟨hR, fun _ h ↦ h⟩, fun h ↦ (hsp h).elim⟩
  have hcC {s : ZFSet.{u}} (hs : s ∈ P.P) : P.Le s p → T s (apply c s) := hcT s hs
  let S := ZFSet.sep (fun s ↦ P.Le s p) P.P
  have hS : S ∈ M.carrier := sep_mem_of_definable (by
    have hpM := trans hP (hG.subset hpG)
    zfdef [hle]) hP
  have hcSdef : Definable2 M.carrier (fun s C ↦ ZFSet.pair s C ∈ c) := by zfdef
  obtain ⟨d, hd, hdf, hdc⟩ := exists_selector_of_definable hS hRR hcSdef fun s hs ↦
    ⟨_, apply_mem_codomain hcf (ZFSet.mem_sep.mp hs).1, graph hcf (ZFSet.mem_sep.mp hs).1⟩
  have hdT {s : ZFSet.{u}} (hs : s ∈ S) : T s (apply d s) := by
    obtain ⟨hsP, hsp⟩ := ZFSet.mem_sep.mp hs
    rw [← apply_eq_of_mem (isFunction_of_isFunc hcf) (hdc s hs)]
    exact hcC hsP hsp
  -- The union of the testing families.
  let C := ZFSet.sUnion (ran d)
  have hC : C ∈ M.carrier := sUnion_mem (ran_mem hd)
  have hCR : C ⊆ R := fun x hx ↦ by
    obtain ⟨y, hy, hx⟩ := ZFSet.mem_sUnion.mp hx
    obtain ⟨s, hs⟩ := mem_ran.mp hy
    exact ((mem_powersetIn hR).mp (ZFSet.pair_mem_prod.mp (hdf.1 hs)).2).2 hx
  have hCκ : HasInjectionIn M.carrier C κ :=
    hasInjectionIn_sUnion_of_indexed_card hκ hcard hωκ hS
      (hasInjectionIn_trans hS hP hκ (hasInjectionIn_of_subset hS ZFSet.sep_subset) hPκ) hd
      (isFunction_of_isFunc hdf) (dom_eq_of_isFunc hdf) fun s hs ↦ (hdT hs).1
  refine ⟨C, hMN hG hC, ?_, ?_, fun A hA B hB hBω hBC ↦ ?_⟩
  · rw [hreal G hG]
    exact hCR
  · obtain ⟨i, hi, hii⟩ := hCκ
    exact ⟨i, hMN hG hi, hii⟩
  have hσN : val G σ ∈ (M.extend P hG).carrier := ⟨σ, hσ, hσn, rfl⟩
  have hAω := (hF.2.1 A hA).1
  have hAR : A ∈ R := mR.mpr ⟨hback hG (trans hσN hA) hAω, hAω⟩
  have hBR : B ∈ R := mR.mpr ⟨hback hG hB hBω, hBω⟩
  let C' := ZFSet.sep (fun E ↦ B ⊆ E) C
  have hC' : C' ∈ M.carrier := by
    have hBM := (mR.mp hBR).1
    exact sep_mem_of_definable (by zfdef) hC
  obtain ⟨q, hqG, hq⟩ := exists_condition hG hσ hσn (check_mem P.one_mem (mR.mp hAR).1)
    (isName_check P.one_mem_P A) (check_mem P.one_mem hC') (isName_check P.one_mem_P C')
    (R := fun _ _ F A C ↦ A ∈ F ∧ ∀ E ∈ C, E ∈ F) tests_def (by
      rw [val_check hG.one_mem, val_check hG.one_mem]
      exact ⟨hA, fun E hE ↦ hBC E (ZFSet.mem_sep.mp hE).1 (ZFSet.mem_sep.mp hE).2⟩)
  obtain ⟨s, hsG, hsp, hsq⟩ := hG.directed hpG hqG
  obtain ⟨r, hrG, ⟨X, -, hrX, hX⟩, -⟩ := hG.meets_definable_denseBelow hsG
    (Q := fun r ↦ ∃ X ∈ R, D r X τ ∧ MeetsBoth X A B) (by
      have hAM := (mR.mp hAR).1
      have hBM := (mR.mp hBR).1
      unfold MeetsBoth
      zfdef [hD]) fun t ht hts ↦ by
    have htS : t ∈ S := ZFSet.mem_sep.mpr ⟨ht, hts.trans hsp⟩
    have hqt {H} (hH : IsGeneric P H) (h : t ∈ H) : A ∈ val H σ ∧ ∀ E ∈ C', E ∈ val H σ := by
      have := hq H hH (hH.upward h (hG.subset hqG) (hts.trans hsq))
      rwa [val_check hH.one_mem, val_check hH.one_mem] at this
    obtain ⟨X, hX, ⟨r, hr, hrt, hrX⟩, hXm⟩ := (hdT htS).2 A hAR
      ((hDi ht hAR hσ hσn).mpr fun H hH h ↦ (hqt hH h).1) B hBR fun E hE hBE ↦ by
        have hEC : E ∈ C := ZFSet.mem_sUnion.mpr
          ⟨_, mem_ran.mpr ⟨t, graph hdf htS⟩, hE⟩
        exact (hDi ht (hCR hEC) hσ hσn).mpr fun H hH h ↦
          (hqt hH h).2 E (ZFSet.mem_sep.mpr ⟨hEC, hBE⟩)
    exact ⟨r, hr, hrt, X, hX, hrX, hXm⟩
  exact ⟨X, (hDi (hG.subset hrG) hrX.1 hτ hτn).mp hrX G hG hrG, hX⟩

end Forced

end TopologyByExample.Forcing.SplittingColumns
