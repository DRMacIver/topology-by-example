/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cohen.Poset
public import TopologyByExample.Forcing.Logic.ZFC
public import TopologyByExample.Forcing.NSVTower.Definitions
import Mathlib.Data.Set.Finite.Lattice
import TopologyByExample.Forcing.Cohen.Inclusion
import TopologyByExample.Forcing.Cohen.Support
import TopologyByExample.Forcing.Combinatorics.TowerOfCH

/-!
# A tower cut by a Cohen real

Under CH there is an increasing tower of length `ω₁` (`exists_incOmega1Tower_of_ch`). If `B` is such
a tower in `M` and `c` is a Cohen real over `M`, then the sets `B(α) ∩ c` form an increasing tower
of length `ω₁` in `M[c]` (`exists_cohen_intersected_tower`), because `c` meets each infinite set of
`M` in an infinite set.

This file was written by Gemini (Google's AI model), and refactored by Antigravity (Google's AI
model) and Claude (Anthropic's AI model), working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

/-- Under CH there is an increasing `ω₁`-tower: the complements of the members of a decreasing
tower. -/
theorem exists_incOmega1Tower_of_ch {M : Set ZFSet.{u}} [TransitiveModel M] (hCH : CHIn M) :
    ∃ B ∈ M, IsIncOmega1TowerIn M B := by
  have hω : ZFSet.omega.{u} ∈ M := omega_mem
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have ho := isOrdinal_aleph1In (M := M)
  have hs : ∀ α ∈ aleph1In M, insert α α ∈ aleph1In M := isLimitOrdinal_aleph1In.2.2
  obtain ⟨T, hT, -, hTf, hTi, hTd, -⟩ := chIn_implies_towerNumberEqAleph1In hCH
  obtain ⟨B, hB, hBf, hBT⟩ := exists_selector_of_definable h1M (powersetIn_mem hω)
    (P := fun α b ↦ ∀ n ∈ ZFSet.omega, n ∈ b ↔ n ∉ apply T (insert α α)) (by zfdef) fun α hα ↦
      ⟨ZFSet.omega \ apply T (insert α α), (mem_powersetIn hω).mpr
        ⟨sdiff_mem hω (apply_mem hT (trans h1M (hs α hα))), fun _ hn ↦ (ZFSet.mem_sdiff.mp hn).1⟩,
        fun n hn ↦ by simp [ZFSet.mem_sdiff, hn]⟩
  have hBω {α n} (hα : α ∈ aleph1In M) (hn : n ∈ apply B α) : n ∈ ZFSet.omega :=
    ((mem_powersetIn hω).mp (apply_mem_codomain hBf hα)).2 hn
  refine ⟨B, hB, hBf, fun α hα ↦ ⟨fun _ ↦ hBω hα, fun N hN ↦ ?_⟩, fun α hα β hβ h ↦ ?_⟩
  · have h0 : (∅ : ZFSet.{u}) ∈ insert α α := by
      rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_omega.mem ZFSet.omega_zero)
        (ho.mem hα) with h | rfl | h
      exacts [ZFSet.mem_insert_of_mem _ h, ZFSet.mem_insert _ _, (ZFSet.notMem_empty _ h).elim]
    by_contra! hno
    refine (hTd ∅ zero_mem_aleph1 _ (hs α hα) h0).2 ⟨N, hN, fun n hn hNn ↦ by_contra fun h ↦ ?_⟩
    exact hno n ((hBT α hα n ((hTi ∅ zero_mem_aleph1).1 hn)).mpr h) hNn
  · have hab : insert α α ∈ insert β β := by
      rcases ZFSet.IsOrdinal.mem_trichotomous (ho.mem (hs α hα)) (ho.mem hβ) with h' | h' | h'
      · exact ZFSet.mem_insert_of_mem _ h'
      · exact h' ▸ ZFSet.mem_insert _ _
      · rcases ZFSet.mem_insert_iff.mp h' with rfl | h'
        exacts [(ZFSet.mem_irrefl _ h).elim, (ZFSet.mem_asymm h h').elim]
    obtain ⟨⟨N, hN, h₁⟩, h₂⟩ := hTd _ (hs α hα) _ (hs β hβ) hab
    refine ⟨⟨N, hN, fun n hn hNn ↦ ?_⟩, fun ⟨N, hN, h₁⟩ ↦ h₂ ⟨N, hN, fun n hn hNn ↦ ?_⟩⟩
    · have hnω := hBω hα hn
      exact (hBT β hβ n hnω).mpr fun h ↦ (hBT α hα n hnω).mp hn (h₁ n h hNn)
    · have hnω := (hTi _ (hs α hα)).1 hn
      exact by_contra fun h ↦ (hBT α hα n hnω).mp (h₁ n ((hBT β hβ n hnω).mpr h) hNn) hn

/-- Single Cohen real `c := { n ∈ ω | ((0, n), 1) ∈ ⋃ G_c }` added by `Add(ω, 1)`. -/
def cohenReal1 (M : CTM.{u}) {G : Set ZFSet.{u}}
    (_hG : IsGeneric (cohenPoset M.carrier (zfNat 1)
      (TransitiveModel.trans TransitiveModel.omega_mem (zfNat_mem_omega 1))) G) : ZFSet.{u} :=
  ZFSet.sep (fun n => ZFSet.pair (ZFSet.pair ∅ n) (zfNat.{u} 1) ∈
    ZFSet.sUnion (genericSet (cohenPoset M.carrier (zfNat 1)
      (TransitiveModel.trans TransitiveModel.omega_mem (zfNat_mem_omega 1))) G)) ZFSet.omega

theorem cohenReal1_mem (M : CTM.{u}) {G : Set ZFSet.{u}}
    (hG : IsGeneric (cohenPoset M.carrier (zfNat 1)
      (TransitiveModel.trans TransitiveModel.omega_mem (zfNat_mem_omega 1))) G) :
    cohenReal1 M hG ∈ (M.extend _ hG).carrier := by
  have hF := sUnion_mem (M := (M.extend _ hG).carrier)
    (genericSet_mem_genericExtension _ hG.toIsFilter)
  have h0 := empty_mem (M.extend _ hG).carrier
  exact sep_mem_of_definable (by zfdef) omega_mem

theorem mem_cohenReal1_iff (M : CTM.{u}) {G : Set ZFSet.{u}}
    (hG : IsGeneric (cohenPoset M.carrier (zfNat 1)
      (TransitiveModel.trans TransitiveModel.omega_mem (zfNat_mem_omega 1))) G)
    {n : ZFSet.{u}} :
    n ∈ cohenReal1 M hG ↔
      n ∈ ZFSet.omega ∧ ∃ p ∈ G, ZFSet.pair (ZFSet.pair ∅ n) (zfNat.{u} 1) ∈ p := by
  unfold cohenReal1
  simp only [ZFSet.mem_sep, ZFSet.mem_sUnion, mem_genericSet hG.subset]

/-- If `((0, n), 0) ∈ p` for some `p ∈ G`, then `n ∉ cohenReal1 M hG`. -/
theorem not_mem_cohenReal1_of_zero (M : CTM.{u}) {G : Set ZFSet.{u}}
    (hG : IsGeneric (cohenPoset M.carrier (zfNat 1)
      (TransitiveModel.trans TransitiveModel.omega_mem (zfNat_mem_omega 1))) G)
    {p n : ZFSet.{u}} (hpG : p ∈ G) (h0 : ZFSet.pair (ZFSet.pair ∅ n) (zfNat.{u} 0) ∈ p) :
    n ∉ cohenReal1 M hG := by
  intro hn
  obtain ⟨_, q, hqG, h1⟩ := (mem_cohenReal1_iff M hG).mp hn
  obtain ⟨r, hrG, hrp, hrq⟩ := hG.directed hpG hqG
  have h1M := TransitiveModel.trans (M := M.carrier) TransitiveModel.omega_mem (zfNat_mem_omega 1)
  have hrFn := ((mem_cohenPoset_P h1M).mp (hG.subset hrG)).2.2.1
  have hEq := hrFn.2 (ZFSet.pair ∅ n) (zfNat 0) (zfNat 1)
    (((cohenPoset_le_iff h1M).mp hrp).2.2 h0) (((cohenPoset_le_iff h1M).mp hrq).2.2 h1)
  have := zfNat_injective hEq; omega

/-- `cohenPoset M (zfNat 1)` is countable in `M`. -/
theorem cohenPoset_one_isCountableIn {M : Set ZFSet.{u}} [TransitiveModel M] :
    IsCountableIn M (cohenPoset M (zfNat 1)
      (TransitiveModel.trans TransitiveModel.omega_mem (zfNat_mem_omega 1))).P :=
  isCountableIn_cohenPoset_of_isCountableIn _ (isCountableIn_of_isFiniteIn
    (trans omega_mem (zfNat_mem_omega 1)) (isFiniteIn_zfNat 1))

/-- A condition of the Cohen poset can be extended so that it takes the value `b` at finitely many
numbers at which it is not defined. -/
theorem exists_cohenPoset_one_extension {M : Set ZFSet.{u}} [TransitiveModel M]
    (h1 : zfNat.{u} 1 ∈ M) {p b : ZFSet.{u}} (hp : p ∈ (cohenPoset M (zfNat 1) h1).P)
    (hb : b ∈ zfNat 2) {F : Set ZFSet.{u}} (hF : F.Finite)
    (h : ∀ n ∈ F, n ∈ ZFSet.omega ∧ ZFSet.pair ∅ n ∉ dom p) :
    ∃ r ∈ (cohenPoset M (zfNat 1) h1).P, (cohenPoset M (zfNat 1) h1).Le r p ∧
      ∀ n ∈ F, ZFSet.pair (ZFSet.pair ∅ n) b ∈ r := by
  have h0 : (∅ : ZFSet.{u}) ∈ zfNat 1 := zfNat_mem_iff.mpr one_pos
  have hbM : b ∈ M := trans (trans omega_mem (zfNat_mem_omega 2)) hb
  obtain ⟨s, hs, -, hsF⟩ := exists_isFiniteIn_of_finite (M := M)
    (hF.image fun n ↦ ZFSet.pair (ZFSet.pair ∅ n) b) (by
      rintro _ ⟨n, hn, rfl⟩
      exact pair_mem (pair_mem (empty_mem M) (trans omega_mem (h n hn).1)) hbM)
  have hsP : s ∈ (cohenPoset M (zfNat 1) h1).P := by
    refine (mem_cohenPoset_P h1).mpr ⟨hs, fun z hz ↦ ?_, ⟨fun z hz ↦ ?_, fun x y y' hy hy' ↦ ?_⟩,
      isFiniteIn_of_finite (dom_mem hs) (finite_dom ((hF.image _).subset fun z ↦ (hsF z).mp))⟩
    · obtain ⟨n, hn, rfl⟩ := (hsF z).mp hz
      exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨h0, (h n hn).1⟩, hb⟩
    · obtain ⟨n, -, rfl⟩ := (hsF z).mp hz
      exact ⟨_, _, rfl⟩
    · obtain ⟨n, -, e⟩ := (hsF _).mp hy
      obtain ⟨n', -, e'⟩ := (hsF _).mp hy'
      exact (ZFSet.pair_inj.mp e).2.symm.trans (ZFSet.pair_inj.mp e').2
  obtain ⟨r, hr, hrp, hrs⟩ := cohenPoset_union_compat h1 hp hsP fun x y₁ y₂ h₁ h₂ ↦ by
    obtain ⟨n, hn, e⟩ := (hsF _).mp h₂
    obtain ⟨rfl, -⟩ := ZFSet.pair_inj.mp e
    exact ((h n hn).2 (mem_dom.mpr ⟨_, h₁⟩)).elim
  exact ⟨r, hr, hrp, fun n hn ↦ ((cohenPoset_le_iff h1).mp hrs).2.2 ((hsF _).mpr ⟨n, hn, rfl⟩)⟩

/-- Every infinite ground-model `S ⊆ ω` intersects `cohenReal1 M hG` in an infinite set. -/
theorem isInfiniteSubOmega_inter_cohenReal1 (M : CTM.{u}) {G : Set ZFSet.{u}}
    (hG : IsGeneric (cohenPoset M.carrier (zfNat 1)
      (TransitiveModel.trans TransitiveModel.omega_mem (zfNat_mem_omega 1))) G)
    {S : ZFSet.{u}} (hSM : S ∈ M.carrier) (hSInf : IsInfiniteSubOmega S) :
    IsInfiniteSubOmega (S ∩ cohenReal1 M hG) := by
  refine ⟨fun n hn ↦ hSInf.1 (ZFSet.mem_inter.mp hn).1, fun N hN ↦ ?_⟩
  have h1 : zfNat.{u} 1 ∈ M.carrier := trans omega_mem (zfNat_mem_omega 1)
  have h0 := empty_mem M.carrier
  have hNM := trans (M := M.carrier) omega_mem hN
  obtain ⟨p, hpG, hp⟩ := hG.meets_dense
    (ZFSet.sep (fun p ↦ ∃ n ∈ S, N ∈ n ∧ ZFSet.pair (ZFSet.pair ∅ n) (zfNat 1) ∈ p) _)
    (sep_mem_of_definable (by zfdef) (cohenPoset _ _ h1).P_mem) fun p hp ↦ by
      have hd := ((mem_cohenPoset_P h1).mp hp).2.2.2.finite
      obtain ⟨K, hK⟩ := (Set.Finite.preimage (f := fun m ↦ ZFSet.pair ∅ (zfNat m))
        (fun _ _ _ _ e ↦ zfNat_injective (ZFSet.pair_inj.mp e).2) hd).bddAbove
      obtain ⟨k, rfl⟩ := mem_omega_iff.mp hN
      obtain ⟨n, hn, hKn⟩ := hSInf.2 (zfNat (max k K)) (zfNat_mem_omega _)
      obtain ⟨m, rfl⟩ := mem_omega_iff.mp (hSInf.1 hn)
      have hm := max_lt_iff.mp (zfNat_mem_iff.mp hKn)
      obtain ⟨r, hr, hrp, h⟩ := exists_cohenPoset_one_extension h1 hp
        (zfNat_mem_iff.mpr one_lt_two : zfNat 1 ∈ zfNat 2) (Set.finite_singleton (zfNat m))
        fun n' h ↦ by
          obtain rfl := h
          exact ⟨zfNat_mem_omega m, fun h ↦ (hK h).not_gt hm.2⟩
      exact ⟨r, ZFSet.mem_sep.mpr ⟨hr, _, hn, zfNat_mem_iff.mpr hm.1, h _ rfl⟩, hrp⟩
  obtain ⟨-, n, hn, hNn, h⟩ := ZFSet.mem_sep.mp hp
  exact ⟨n, ZFSet.mem_inter.mpr ⟨hn, (mem_cohenReal1_iff M hG).mpr ⟨hSInf.1 hn, p, hpG, h⟩⟩, hNn⟩

/-- Intersecting a ground-model increasing `ω₁`-tower `B ∈ M` with the single Cohen real
`c = cohenReal1 M hG` produces an increasing `ω₁`-tower `A(α) = B(α) ∩ c` in `M[G]`. -/
theorem exists_cohen_intersected_tower (M : CTM.{u}) {B : ZFSet.{u}} (hBM : B ∈ M.carrier)
    (hBTower : IsIncOmega1TowerIn M.carrier B) {G : Set ZFSet.{u}}
    (hG : IsGeneric (cohenPoset M.carrier (zfNat 1)
      (TransitiveModel.trans TransitiveModel.omega_mem (zfNat_mem_omega 1))) G) :
    let MG := (M.extend _ hG).carrier
    ∃ A ∈ MG, IsIncOmega1TowerIn MG A ∧
      ∀ α ∈ aleph1In M.carrier, apply A α = apply B α ∩ cohenReal1 M hG := by
  intro MG
  have h1 : aleph1In MG = aleph1In M.carrier :=
    ccc_aleph1In_eq M _ (cohenPoset_hasCCC (trans omega_mem (zfNat_mem_omega 1))) hG
  have hsub : M.carrier ⊆ MG := subset_genericExtension _ hG.one_mem
  have hω : ZFSet.omega.{u} ∈ MG := omega_mem
  have hBN := hsub hBM
  have hc : cohenReal1 M hG ∈ MG := cohenReal1_mem M hG
  have hBα {α} (hα : α ∈ aleph1In M.carrier) : apply B α ∈ M.carrier :=
    apply_mem hBM (trans aleph1In_mem hα)
  obtain ⟨A, hA, hAf, hAB⟩ := exists_selector_of_definable (M := MG) (hsub aleph1In_mem)
    (powersetIn_mem hω) (P := fun α a ↦ ∀ n ∈ ZFSet.omega,
      n ∈ a ↔ n ∈ apply B α ∧ n ∈ cohenReal1 M hG) (by zfdef) fun α hα ↦
        ⟨apply B α ∩ cohenReal1 M hG, (mem_powersetIn hω).mpr ⟨inter_mem (hsub (hBα hα)) hc,
          fun n hn ↦ (hBTower.2.1 α hα).1 (ZFSet.mem_inter.mp hn).1⟩, fun n _ ↦ ZFSet.mem_inter⟩
  have hAB' : ∀ α ∈ aleph1In M.carrier, apply A α = apply B α ∩ cohenReal1 M hG := fun α hα ↦ by
    ext n
    refine ⟨fun hn ↦ ZFSet.mem_inter.mpr ((hAB α hα n ?_).mp hn), fun hn ↦ ?_⟩
    · exact ((mem_powersetIn hω).mp (apply_mem_codomain hAf hα)).2 hn
    · have hn := ZFSet.mem_inter.mp hn
      exact (hAB α hα n ((hBTower.2.1 α hα).1 hn.1)).mpr hn
  refine ⟨A, hA, ⟨h1.symm ▸ hAf, fun α hα ↦ ?_, fun α hα β hβ h ↦ ?_⟩, hAB'⟩
  · rw [h1] at hα
    exact hAB' α hα ▸ isInfiniteSubOmega_inter_cohenReal1 M hG (hBα hα) (hBTower.2.1 α hα)
  rw [h1] at hα hβ
  rw [hAB' α hα, hAB' β hβ]
  obtain ⟨⟨N, hN, h₁⟩, h₂⟩ := hBTower.2.2 α hα β hβ h
  refine ⟨⟨N, hN, fun n hn hNn ↦ ?_⟩, fun ⟨N, hN, h₁⟩ ↦ ?_⟩
  · have hn := ZFSet.mem_inter.mp hn
    exact ZFSet.mem_inter.mpr ⟨h₁ n hn.1 hNn, hn.2⟩
  · obtain ⟨n, hn, hNn⟩ := (isInfiniteSubOmega_inter_cohenReal1 M hG
      (S := apply B β \ apply B α) (sdiff_mem (hBα hβ) (hBα hα))
      ⟨fun n hn ↦ (hBTower.2.1 β hβ).1 (ZFSet.mem_sdiff.mp hn).1, fun K hK ↦ by
        by_contra! hno
        exact h₂ ⟨K, hK, fun n hn hKn ↦ by_contra fun h ↦
          hno n (ZFSet.mem_sdiff.mpr ⟨hn, h⟩) hKn⟩⟩).2 N hN
    obtain ⟨hn, hnc⟩ := ZFSet.mem_inter.mp hn
    obtain ⟨hnB, hnA⟩ := ZFSet.mem_sdiff.mp hn
    exact hnA (ZFSet.mem_inter.mp (h₁ n (ZFSet.mem_inter.mpr ⟨hnB, hnc⟩) hNn)).1

end TopologyByExample.Forcing
