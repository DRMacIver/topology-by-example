/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.NarrowColumns.Pseudo
public import TopologyByExample.Forcing.OpenColouringRow.NamedSlices
import TopologyByExample.Forcing.Internal.Selector
import TopologyByExample.Forcing.CohenSymmetry.FiniteMeet
import TopologyByExample.Forcing.Examples.CardinalInjectionHelpers
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Splitting columns for names with few compatibility traces

For a countable name `R` for a subset of the integers, its shadow at a condition
is the set of integers that compatible conditions put into the name. If the
order has at most `ℵ₁` compatibility traces on each countable family, at most
`ℵ₁` shadows are possible. Every shadow at a condition in the generic belongs
to the ground-model filter when all ground-model supersets of the real do.
Any infinite ground-model pseudointersection of these shadows must meet
the real infinitely, by genericity. We take the pseudointersection for two
names simultaneously and refine it using a dense family.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.SplittingColumns

open TransitiveModel KeptPair

/-- At most `ℵ₁` compatibility traces on each countable set of conditions. -/
@[expose] def FewTraces (N : Set ZFSet.{u}) [TransitiveModel N] (Q : ForcingPoset N) : Prop :=
  ∀ A ∈ N, A ⊆ Q.P → IsCountableIn N A → ∃ L ∈ N, L ⊆ Q.P ∧
    HasInjectionIn N L (aleph1In N) ∧
    ∀ p ∈ Q.P, ∃ q ∈ L, ∀ k ∈ A, Q.Compat k p ↔ Q.Compat k q

section Ground

variable {N : Set ZFSet.{u}} [TransitiveModel N] {Q : ForcingPoset N} {F R : ZFSet.{u}}

/-- An order of size at most `ℵ₁` has few traces. -/
theorem fewTraces_of_small (h : HasInjectionIn N Q.P (aleph1In N)) : FewTraces N Q :=
  fun _ _ _ _ ↦ ⟨Q.P, Q.P_mem, fun _ h ↦ h, h, fun p hp ↦ ⟨p, hp, fun _ _ ↦ Iff.rfl⟩⟩

/-- Collect the shadows in the filter using only representatives of traces. -/
theorem FewTraces.exists_shadows (ht : FewTraces N Q)
    (hR : R ∈ N) (hRc : IsCountableIn N R) (hF : F ∈ N) :
    ∃ D ∈ N, D ⊆ F ∧ HasInjectionIn N D (aleph1In N) ∧
      ∀ p ∈ Q.P, shadow Q ZFSet.omega R p ∈ F → shadow Q ZFSet.omega R p ∈ D := by
  have hw : ZFSet.omega.{u} ∈ N := omega_mem
  have hP := Q.P_mem
  have hl := Q.le_mem
  let A := ZFSet.sep (fun a ↦ ∃ n ∈ ZFSet.omega, ZFSet.pair a n ∈ R) Q.P
  have hA : A ∈ N := sep_mem_of_definable (by zfdef) hP
  have hAc : IsCountableIn N A := by
    refine SouslinPair.countable_of_relation hA hR hRc
      (R := fun a z ↦ ∃ n ∈ ZFSet.omega, z = ZFSet.pair a n) (by zfdef) ?_ ?_
    · intro a ha
      obtain ⟨-, n, hn, h⟩ := ZFSet.mem_sep.mp ha
      exact ⟨_, h, n, hn, rfl⟩
    · rintro _ - _ - _ - ⟨_, -, rfl⟩ ⟨_, -, he⟩
      exact (ZFSet.pair_inj.mp he).1
  obtain ⟨L, hL, -, hLc, htrace⟩ := ht A hA ZFSet.sep_subset hAc
  let IsShadow (E p : ZFSet.{u}) := E ⊆ ZFSet.omega ∧
    ∀ n ∈ ZFSet.omega, n ∈ E ↔ ∃ a ∈ Q.P, ZFSet.pair a n ∈ R ∧
      ∃ r ∈ Q.P, ZFSet.pair r a ∈ Q.le ∧ ZFSet.pair r p ∈ Q.le
  have hdef : Definable2 N IsShadow := by unfold IsShadow; zfdef
  have hsh {E p} : IsShadow E p ↔ E = shadow Q ZFSet.omega R p := by
    constructor
    · rintro ⟨hE, h⟩
      ext n
      exact ⟨fun hn ↦ ZFSet.mem_sep.mpr ⟨hE hn, (h n (hE hn)).mp hn⟩, fun hn ↦
        (h n (ZFSet.mem_sep.mp hn).1).mpr (ZFSet.mem_sep.mp hn).2⟩
    · rintro rfl
      exact ⟨ZFSet.sep_subset, fun n hn ↦ ZFSet.mem_sep.trans (and_iff_right hn)⟩
  let D := ZFSet.sep (fun E ↦ ∃ p ∈ L, IsShadow E p) F
  have hD : D ∈ N := sep_mem_of_definable (by zfdef [hdef]) hF
  refine ⟨D, hD, ZFSet.sep_subset, ?_, fun p hp hFp ↦ ?_⟩
  · obtain ⟨d, hd, hdf, hs⟩ := exists_selector_of_definable hD hL hdef
      fun E hE ↦ (ZFSet.mem_sep.mp hE).2
    refine hasInjectionIn_trans hD hL aleph1In_mem ⟨d, hd, hdf, ?_⟩ hLc
    intro E hE E' hE' p _ h h'
    have hfun := isFunction_of_isFunc hdf
    exact ((hsh.mp (hs _ hE)).trans (congrArg (shadow Q ZFSet.omega R)
      ((apply_eq_of_mem hfun h).trans (apply_eq_of_mem hfun h').symm))).trans
      (hsh.mp (hs _ hE')).symm
  · obtain ⟨q, hq, h⟩ := htrace p hp
    refine ZFSet.mem_sep.mpr ⟨hFp, q, hq, hsh.mpr ?_⟩
    ext n
    rw [shadow, shadow, ZFSet.mem_sep, ZFSet.mem_sep]
    exact and_congr_right fun hn ↦ exists_congr fun a ↦ and_congr_right fun ha ↦
      and_congr_right fun han ↦ h a (ZFSet.mem_sep.mpr ⟨ha, n, hn, han⟩)

end Ground

section Generic

variable {N : CTM.{u}} {Q : ForcingPoset N.carrier} {H : Set ZFSet.{u}}
  {F K A B : ZFSet.{u}}

/-- A family of `ℵ₁` filter sets such that every infinite ground-model
pseudointersection meets the named set infinitely. -/
theorem FewTraces.exists_tests (ht : FewTraces N.carrier Q) (hcc : HasCCC N.carrier Q)
    (hH : IsGeneric Q H) (hF : F ∈ N.carrier)
    (hA : A ∈ (N.extend Q hH).carrier) (hAω : A ⊆ ZFSet.omega)
    (hAF : ∀ E ∈ N.carrier, E ⊆ ZFSet.omega → A ⊆ E → E ∈ F) :
    ∃ D ∈ N.carrier, D ⊆ F ∧ HasInjectionIn N.carrier D (aleph1In N.carrier) ∧
      ∀ T ∈ N.carrier, IsInfiniteSubOmega T → (∀ E ∈ D, A ⊆ E → AlmostSubset T E) →
        ∀ m ∈ ZFSet.omega, ∃ n ∈ T, m ∈ n ∧ n ∈ A := by
  have hw : ZFSet.omega.{u} ∈ N.carrier := omega_mem
  obtain ⟨R, hR, -, hRc, ha⟩ := exists_countable_name hcc hH hw hA hAω
    (isCountableIn_of_subset hA omega_mem hAω isCountableIn_omega)
  obtain ⟨D, hD, hDF, hDc, h⟩ := ht.exists_shadows hR hRc hF
  have hP := Q.P_mem
  have hl := Q.le_mem
  refine ⟨D, hD, hDF, hDc, fun T hT hTi hTD m hm ↦ ?_⟩
  have hmN := trans hw hm
  obtain ⟨s, hs, n, hn, hmn, a, haP, han, hsa⟩ := CohenSymmetry.meets_of_cofinal hH
    (Q := fun s ↦ ∃ n ∈ T, m ∈ n ∧ ∃ a ∈ Q.P, ZFSet.pair a n ∈ R ∧ ZFSet.pair s a ∈ Q.le)
    (by zfdef) fun p hp ↦ by
      have hsh := shadow_mem hw hR hRc (hH.subset hp)
      have hsp : A ⊆ shadow Q ZFSet.omega R p := by
        intro n hn
        obtain ⟨a, haH, han⟩ := (ha n).mp hn
        exact ZFSet.mem_sep.mpr ⟨hAω hn, a, hH.subset haH, han, hH.compat haH hp⟩
      have hFp := hAF _ ((mem_cntSubsetsIn hw).mp hsh).1 ZFSet.sep_subset hsp
      obtain ⟨m', hm', he⟩ := hTD _ (h p (hH.subset hp) hFp) hsp
      obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
      obtain ⟨m', rfl⟩ := mem_omega_iff.mp hm'
      obtain ⟨n, hn, hmn⟩ := hTi.2 _ (zfNat_mem_omega (max m m'))
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp (hTi.1 hn)
      rw [zfNat_mem_iff] at hmn
      obtain ⟨-, a, haP, han, s, hs, hsa, hsp⟩ :=
        ZFSet.mem_sep.mp (he _ hn (zfNat_mem_iff.mpr (by omega)))
      exact ⟨s, hs, hsp, _, hn, zfNat_mem_iff.mpr (by omega), a, haP, han, hsa⟩
  exact ⟨n, hn, hmn, (ha n).mpr ⟨a, hH.upward hs haP hsa, han⟩⟩

/-- Splitting two names over a ground with a large tower number. -/
theorem FewTraces.exists_meetsBoth (ht : FewTraces N.carrier Q) (hcc : HasCCC N.carrier Q)
    (hH : IsGeneric Q H) (hlarge : ¬ TowerNumberEqAleph1In N.carrier)
    (hFN : F ∈ N.carrier) (hF : FreeFilterIn N.carrier F) (hK : DenseFamilyIn N.carrier K)
    (hKN : K ∈ N.carrier) (hA : A ∈ (N.extend Q hH).carrier) (hAω : A ⊆ ZFSet.omega)
    (hAF : ∀ E ∈ N.carrier, E ⊆ ZFSet.omega → A ⊆ E → E ∈ F)
    (hB : B ∈ (N.extend Q hH).carrier) (hBω : B ⊆ ZFSet.omega)
    (hBF : ∀ E ∈ N.carrier, E ⊆ ZFSet.omega → B ⊆ E → E ∈ F) :
    ∃ T ∈ K, MeetsBoth T A B := by
  obtain ⟨D, hD, hDF, hDc, hDA⟩ := ht.exists_tests hcc hH hFN hA hAω hAF
  obtain ⟨E, hE, hEF, hEc, hEB⟩ := ht.exists_tests hcc hH hFN hB hBω hBF
  obtain ⟨S, hS, hSi, hSD⟩ := hF.exists_pseudointersection_aleph1 hFN hlarge (union_mem hD hE)
    (fun _ h ↦ (ZFSet.mem_union.mp h).elim (fun h ↦ hDF h) (fun h ↦ hEF h))
    (hasInjectionIn_union_aleph1 hD hE hDc hEc)
  obtain ⟨T, hT, hTS, hTi⟩ := hK S hS hSi
  have hTD (X) (hX : X ∈ D ∪ E) : AlmostSubset T X := by
    obtain ⟨m, hm, h⟩ := hSD X hX
    exact ⟨m, hm, fun n hn ↦ h n (hTS hn)⟩
  exact ⟨T, hT, hDA T (trans hKN hT) hTi fun x hx _ ↦ hTD x (ZFSet.mem_union.mpr (.inl hx)),
    hEB T (trans hKN hT) hTi fun x hx _ ↦ hTD x (ZFSet.mem_union.mpr (.inr hx))⟩

end Generic

end TopologyByExample.Forcing.SplittingColumns
