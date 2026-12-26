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

/-!
# Testing columns after forcing with a small poset which adds no reals

Let `κ` be an infinite cardinal of a model `M`, and let `P` be a poset of size at most `κ` which
adds no sets of naturals. If in `M` every free filter and every dense family are tested by `κ`
sets, then this also holds after forcing with `P`. Each condition `s` determines the filter of the
sets which it forces into the given filter, and the family of the sets which some stronger
condition forces into the given dense family. In the extension take the union of the families
testing these pairs.

* `SplittingColumns.BoundedTestsIn.extend`: the statement for `κ`;
* `SplittingColumns.SmallTestsIn.extend`: the case `κ = ℵ₁`;
* `SplittingColumns.splittingColumnsIn_iff`: the splitting columns condition if `𝔠 = ℵ₂`.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model) working under
the direction of David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.SplittingColumns

open TransitiveModel RowHitting CohenSymmetry PartitionForcing

/-- Every free filter and dense family can be tested by at most `κ` sets. -/
@[expose] def BoundedTestsIn (M : Set ZFSet.{u}) [TransitiveModel M] (κ : ZFSet.{u}) : Prop :=
  ∀ F ∈ M, ∀ K ∈ M, FreeFilterIn M F → K ⊆ powersetIn M ZFSet.omega → DenseFamilyIn M K →
    ∃ C ∈ M, C ⊆ powersetIn M ZFSet.omega ∧ HasInjectionIn M C κ ∧ TestsIn M F K C

/-- Every free filter and every dense family of infinite sets of naturals are tested by at most
`ℵ₁` sets. -/
@[expose] def SmallTestsIn (M : Set ZFSet.{u}) [TransitiveModel M] : Prop :=
  BoundedTestsIn M (aleph1In M)

/-- A set of size less than `𝔠 = ℵ₂` has size at most `ℵ₁`, and conversely. -/
theorem not_continuum_le_iff {M : Set ZFSet.{u}} [TransitiveModel M]
    (hc : ContinuumEqAleph2In M) {C : ZFSet.{u}} (hC : C ∈ M) :
    ¬ HasInjectionIn M (powersetIn M ZFSet.omega) C ↔ HasInjectionIn M C (aleph1In M) := by
  have hR : powersetIn M ZFSet.omega ∈ M := powersetIn_mem omega_mem
  have h1 : aleph1In M ∈ M := aleph1In_mem
  have h2 : aleph2In M ∈ M := aleph2In_mem
  refine ⟨fun h ↦ ?_, fun h h' ↦ ?_⟩
  · by_contra h'
    exact h (hasInjectionIn_trans hR h2 hC hc.2
      (hasInjectionIn_cardSuccIn_of_not_hasInjectionIn hC h1 h'))
  · exact not_hasInjectionIn_aleph2In_aleph1In
      (hasInjectionIn_trans h2 hC h1 (hasInjectionIn_trans h2 hR hC hc.1 h') h)

/-- If `𝔠 = ℵ₂` then the splitting columns condition says that `2 ^ ℵ₁ = 𝔠` and that every free
filter and every dense family are tested by `ℵ₁` sets. -/
theorem splittingColumnsIn_iff {M : Set ZFSet.{u}} [TransitiveModel M]
    (hc : ContinuumEqAleph2In M) :
    SplittingColumnsIn M ↔ PowerAleph1EqContinuumIn M ∧ SmallTestsIn M := by
  have hR : powersetIn M ZFSet.omega ∈ M := powersetIn_mem omega_mem
  have h1 : aleph1In M ∈ M := aleph1In_mem
  have h2 : aleph2In M ∈ M := aleph2In_mem
  refine and_congr ⟨fun h ↦ ?_, fun hp S hS _ hn ↦ ?_⟩
    (forall₄_congr fun F _ K _ ↦ forall₃_congr fun _ _ _ ↦ exists_congr fun C ↦
      and_congr_right fun hC ↦ and_congr_right fun _ ↦
        and_congr_left fun _ ↦ not_continuum_le_iff hc hC)
  · obtain ⟨S, hS, hSR, hS1, h1S⟩ : ∃ S ∈ M, S ⊆ powersetIn M ZFSet.omega ∧
        HasInjectionIn M S (aleph1In M) ∧ HasInjectionIn M (aleph1In M) S := by
      obtain ⟨f, hf, hfi⟩ := hasInjectionIn_trans h1 h2 hR
        (hasInjectionIn_of_subset h1
          (isOrdinal_aleph2In.isTransitive _ aleph1In_mem_aleph2In)) hc.1
      have hff := hfi.1
      have hrM : ran f ∈ M := ran_mem hf
      refine ⟨ran f, hrM, fun y hy ↦ ?_, hasInjectionIn_ran_of_func h1 hf hff, f, hf,
        ⟨fun z hz ↦ ?_, hff.2⟩, ?_⟩
      · obtain ⟨x, hx⟩ := mem_ran.mp hy
        exact (ZFSet.pair_mem_prod.mp (hff.1 hx)).2
      · obtain ⟨x, hx, y, -, rfl⟩ := ZFSet.mem_prod.mp (hff.1 hz)
        exact ZFSet.pair_mem_prod.mpr ⟨hx, mem_ran.mpr ⟨x, hz⟩⟩
      · intro x hx y hy z hz h h'
        exact hfi.2 x hx y hy z (ZFSet.pair_mem_prod.mp (hff.1 h)).2 h h'
    exact hasInjectionIn_trans (powersetIn_mem h1) (powersetIn_mem hS) hR
      (hasInjectionIn_powersetIn_of_hasInjectionIn h1 hS h1S)
      (h S hS hSR ((not_continuum_le_iff hc hS).mpr hS1))
  · exact hasInjectionIn_trans (powersetIn_mem hS) (powersetIn_mem h1) hR
      (hasInjectionIn_powersetIn_of_hasInjectionIn hS h1 ((not_continuum_le_iff hc hS).mp hn)) hp

section Forced

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {G : Set ZFSet.{u}}

/-- The assignment of three names and a name for `ω`. -/
private def names (P : ForcingPoset M.carrier) (a b c : ZFSet.{u}) : ℕ → ZFSet.{u}
  | 0 => a
  | 1 => b
  | 2 => c
  | _ => check P.one ZFSet.omega

private theorem exists_condition (hG : IsGeneric P G) {a b c : ZFSet.{u}}
    (ha : a ∈ M.carrier) (hna : IsName P.P a) (hb : b ∈ M.carrier) (hnb : IsName P.P b)
    (hc : c ∈ M.carrier) (hnc : IsName P.P c)
    {R : Set ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}
    (hr : PureFormula fun V ρ ↦ R V (ρ 3) (ρ 0) (ρ 1) (ρ 2))
    (h : R (M.extend P hG).carrier ZFSet.omega (val G a) (val G b) (val G c)) :
    ∃ p ∈ G, ∀ H, ∀ hH : IsGeneric P H, p ∈ H →
      R (M.extend P hH).carrier ZFSet.omega (val H a) (val H b) (val H c) := by
  have hv {H} (hH : IsGeneric P H) (x : ZFSet.{u}) : val H (check P.one x) = x :=
    val_check hH.one_mem x
  obtain ⟨p, hp, hf⟩ := exists_forces hG hr (ρ := names P a b c)
    (by rintro (_ | _ | _ | _) <;> first | assumption | exact check_mem P.one_mem omega_mem)
    (by rintro (_ | _ | _ | _) <;> first | assumption | exact isName_check P.one_mem_P _)
    (by simpa only [Function.comp_apply, names, hv hG] using h)
  exact ⟨p, hp, fun H hH h ↦ by
    simpa only [Function.comp_apply, names, hv hH] using hf H hH h⟩

private theorem infinite_def (w E : ℕ) : PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦
    ρ E ⊆ ρ w ∧ ∀ N ∈ ρ w, ∃ n ∈ ρ E, N ∈ n :=
  (PureDelta0.subset E w).and (.ball w (.bex (E + 1) (.mem 1 0)))

private theorem filter_dense_def : PureFormula fun (T : Set ZFSet.{u}) ρ ↦
    (ρ 3 ∈ ρ 0 ∧ (∀ E ∈ ρ 0, E ⊆ ρ 3 ∧ ∀ N ∈ ρ 3, ∃ n ∈ E, N ∈ n) ∧
      (∀ E ∈ ρ 0, ∀ E' ∈ ρ 0, ∃ X ∈ ρ 0, ∀ n ∈ X, n ∈ E ∧ n ∈ E') ∧
      ∀ X ∈ T, X ⊆ ρ 3 → ∀ E ∈ ρ 0, ∀ m ∈ ρ 3, (∀ n ∈ E, m ∈ n → n ∈ X) → X ∈ ρ 0) ∧
    ∀ S ∈ T, (S ⊆ ρ 3 ∧ ∀ N ∈ ρ 3, ∃ n ∈ S, N ∈ n) →
      ∃ E ∈ ρ 1, E ⊆ S ∧ E ⊆ ρ 3 ∧ ∀ N ∈ ρ 3, ∃ n ∈ E, N ∈ n := by
  have h₁ := PureDelta0.ball.{u} 0 (.ball 1 (.bex 2 (.ball 0
    ((PureDelta0.mem 0 3).and (.mem 0 2)))))
  have h₂ := (PureDelta0.subset.{u} 0 4).imp (.ball 1 (.ball 5
    ((PureDelta0.ball 1 ((PureDelta0.mem 1 0).imp (.mem 0 3))).imp (.mem 2 3))))
  have h₃ := PureDelta0.ball.{u} 0 (infinite_def 4 0)
  have h₄ := (infinite_def.{u} 4 0).imp
    (.bex 2 ((PureDelta0.subset 0 1).and (infinite_def 5 0)))
  exact ((PureDelta0.mem 3 0).toPureFormula.and (h₃.toPureFormula.and
    (h₁.toPureFormula.and (.all h₂.toPureFormula)))).and (.all h₄.toPureFormula)

private theorem tests_def : PureFormula fun (_ : Set ZFSet.{u}) ρ ↦
    ρ 1 ∈ ρ 0 ∧ ∀ E ∈ ρ 2, E ∈ ρ 0 :=
  ((PureDelta0.mem 1 0).and (.ball 2 (.mem 0 1))).toPureFormula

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

/-- **Forcing with a small poset which adds no reals.** If every free filter and every dense family
are tested by `ℵ₁` sets, then this holds after forcing with a poset of size at most `ℵ₁` which
adds no sets of naturals and preserves `ω₁`. -/
theorem SmallTestsIn.extend (h : SmallTestsIn M.carrier)
    (hP1 : HasInjectionIn M.carrier P.P (aleph1In M.carrier))
    (hreal : ∀ H, ∀ hH : IsGeneric P H, powersetIn (M.extend P hH).carrier ZFSet.omega =
      powersetIn M.carrier ZFSet.omega)
    (hG : IsGeneric P G) (h1 : aleph1In (M.extend P hG).carrier = aleph1In M.carrier) :
    SmallTestsIn (M.extend P hG).carrier := by
  unfold SmallTestsIn
  exact h1 ▸ BoundedTestsIn.extend h aleph1In_mem isCardinalIn_aleph1In omega_subset_aleph1In hP1
    hreal hG

end Forced

end TopologyByExample.Forcing.SplittingColumns
