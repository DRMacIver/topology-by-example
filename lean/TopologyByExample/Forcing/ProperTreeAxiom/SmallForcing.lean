/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LargeCardinals.Supercompact
import TopologyByExample.Forcing.Precaliber.Toolkit
import TopologyByExample.Forcing.Internal.Selector
import TopologyByExample.Forcing.Examples.PFAImpliesOCA
import TopologyByExample.Forcing.Examples.KappaCCPreservation

/-!
# Small forcing keeps supercompact cardinals

Let `κ` be a supercompact cardinal and let `P` be a poset of size less than `κ`. In extensions by
`P` every normal fine `κ`-complete ultrafilter `U` on `P_κ(λ)` of the ground model generates such an
ultrafilter, and so `κ` is still supercompact.

The proof has one idea: if for all `x` in a set of `U` some condition of the generic filter has a
property which depends on `x`, then one condition of the filter has it for all `x` in a set of `U`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel CccPrecaliber

namespace SmallForcing

section Ground

variable {K : Set ZFSet.{u}} [TransitiveModel K] {κ lam U Y γ B : ZFSet.{u}}
  {R : ZFSet.{u} → ZFSet.{u} → Prop}

/-- Completeness for families indexed by a set of size less than `κ`. -/
theorem all_mem (hκ : κ ∈ K) (hlam : lam ∈ K)
    (hU : IsNormalFineKappaCompleteUltrafilterIn K κ lam U) (hY : Y ∈ K) (hγ : γ ∈ κ)
    (hi : HasInjectionIn K Y γ) (hR : Definable2 K R)
    (h : ∀ y ∈ Y, ZFSet.sep (R y) (pKappaLambdaIn K κ lam) ∈ U) :
    ZFSet.sep (fun x ↦ ∀ y ∈ Y, R y x) (pKappaLambdaIn K κ lam) ∈ U := by
  have hS := pKappaLambdaIn_mem (M := K) hκ hlam
  have hUK := hU.mem
  have hγK := trans hκ hγ
  obtain ⟨i, hiK, hif, hinj⟩ := hi
  obtain ⟨g, hg, hgf, hgs⟩ := exists_selector_of_definable (M := K) (I := γ) (B := U)
    (P := fun ξ B ↦ ∀ x ∈ pKappaLambdaIn K κ lam,
      x ∈ B ↔ ∀ y ∈ Y, ZFSet.pair y ξ ∈ i → R y x) hγK hUK (by tvdef [hR]) fun ξ hξ ↦ by
        by_cases hy : ∃ y ∈ Y, ZFSet.pair y ξ ∈ i
        · obtain ⟨y, hy, hyi⟩ := hy
          refine ⟨_, h y hy, fun x hx ↦ ZFSet.mem_sep.trans ?_⟩
          refine ⟨fun h' y' hy' hi' ↦ ?_, fun h' ↦ ⟨hx, h' y hy hyi⟩⟩
          obtain rfl := hinj y hy y' hy' ξ hξ hyi hi'
          exact h'.2
        · exact ⟨_, hU.top_mem, fun x hx ↦ ⟨fun _ y hy' hi' ↦ (hy ⟨y, hy', hi'⟩).elim,
            fun _ ↦ hx⟩⟩
  refine hU.mem_of_superset hκ hlam (hU.kappa_complete γ hγ g hg hgf)
    (sep_mem_of_definable (by tvdef [hR]) hS) ZFSet.sep_subset fun x hx ↦ ?_
  obtain ⟨hx, hx'⟩ := ZFSet.mem_sep.mp hx
  refine ZFSet.mem_sep.mpr ⟨hx, fun y hy ↦ ?_⟩
  obtain ⟨ξ, hξ, -⟩ := hif.2 y hy
  have hξγ := (ZFSet.pair_mem_prod.mp (hif.1 hξ)).2
  exact (hgs ξ hξγ x hx).mp (hx' ξ hξγ) y hy hξ

/-- A relation between a small set and `P_κ(λ)` is constant on a set of the ultrafilter. -/
theorem exists_trace (hκ : κ ∈ K) (hlam : lam ∈ K)
    (hU : IsNormalFineKappaCompleteUltrafilterIn K κ lam U) (hY : Y ∈ K) (hγ : γ ∈ κ)
    (hi : HasInjectionIn K Y γ) (hR : Definable2 K R) :
    ZFSet.sep (fun x ↦ ∀ y ∈ Y, R y x ↔ ZFSet.sep (R y) (pKappaLambdaIn K κ lam) ∈ U)
      (pKappaLambdaIn K κ lam) ∈ U := by
  have hS := pKappaLambdaIn_mem (M := K) hκ hlam
  have hUK := hU.mem
  let s := ZFSet.sep (fun y ↦ ∃ B ∈ U, ∀ x ∈ pKappaLambdaIn K κ lam, x ∈ B ↔ R y x) Y
  have hs : s ∈ K := sep_mem_of_definable (by tvdef [hR]) hY
  have hsep (y) (hy : y ∈ K) : ZFSet.sep (R y) (pKappaLambdaIn K κ lam) ∈ K :=
    sep_mem_of_definable (by tvdef [hR]) hS
  have hsm (y) (hy : y ∈ Y) : y ∈ s ↔ ZFSet.sep (R y) (pKappaLambdaIn K κ lam) ∈ U := by
    refine ZFSet.mem_sep.trans ⟨fun ⟨_, B, hB, h⟩ ↦ ?_, fun h ↦ ⟨hy, _, h, fun x hx ↦
      ZFSet.mem_sep.trans (and_iff_right hx)⟩⟩
    exact hU.mem_of_superset hκ hlam hB (hsep y (trans hY hy)) ZFSet.sep_subset fun x hx ↦
      have hxS := (hU.mem_subset_pKappaLambda hκ hlam hB).2 hx
      ZFSet.mem_sep.mpr ⟨hxS, (h x hxS).mp hx⟩
  have key := all_mem hκ hlam hU hY hγ hi (R := fun y x ↦ R y x ↔ y ∈ s) (by tvdef [hR])
    fun y hy ↦ by
      have hyK := trans hY hy
      by_cases h : y ∈ s
      · simp only [h, iff_true]
        exact (hsm y hy).mp h
      · refine hU.mem_of_superset hκ hlam ((hU.sdiff_mem_iff hκ hlam (hsep y hyK)
          ZFSet.sep_subset).mpr fun h' ↦ h ((hsm y hy).mpr h'))
          (sep_mem_of_definable (by tvdef [hR]) hS) ZFSet.sep_subset fun x hx ↦ ?_
        obtain ⟨hx, hx'⟩ := ZFSet.mem_sdiff.mp hx
        exact ZFSet.mem_sep.mpr ⟨hx, fun h' ↦ (hx' (ZFSet.mem_sep.mpr ⟨hx, h'⟩)).elim,
          fun h' ↦ (h h').elim⟩
  convert key using 1
  ext x
  rw [ZFSet.mem_sep, ZFSet.mem_sep]
  exact and_congr_right fun _ ↦ forall₂_congr fun y hy ↦ iff_congr Iff.rfl (hsm y hy).symm

/-- If each member of a set of the ultrafilter is related to a member of a small set satisfying `g`,
then so are, for one such member, the elements of a set of the ultrafilter. -/
theorem exists_index (hκ : κ ∈ K) (hlam : lam ∈ K)
    (hU : IsNormalFineKappaCompleteUltrafilterIn K κ lam U) (hY : Y ∈ K) (hγ : γ ∈ κ)
    (hi : HasInjectionIn K Y γ) (hR : Definable2 K R) (hB : B ∈ U) {g : Set ZFSet.{u}}
    (hg : ∀ y ∈ g, y ∈ Y) (h : ∀ x ∈ B, ∃ y ∈ g, R y x) :
    ∃ y ∈ g, ZFSet.sep (R y) (pKappaLambdaIn K κ lam) ∈ U := by
  obtain ⟨x, hx⟩ := hU.nonempty_of_mem
    (hU.inter_mem _ hB _ (exists_trace hκ hlam hU hY hγ hi hR))
  obtain ⟨hxB, hx⟩ := ZFSet.mem_inter.mp hx
  obtain ⟨y, hy, hyx⟩ := h x hxB
  exact ⟨y, hy, ((ZFSet.mem_sep.mp hx).2 y (hg y hy)).mp hyx⟩

end Ground

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {G : Set ZFSet.{u}} {κ lam U γ : ZFSet.{u}}

/-- Membership in a set of the extension is decided by the generic filter in a definable way. -/
theorem exists_table (hG : IsGeneric P G) {Z X : ZFSet.{u}} (hZ : Z ∈ (M.extend P hG).carrier)
    (hX : X ∈ M.carrier) : ∃ D : ZFSet.{u} → ZFSet.{u} → Prop, Definable2 M.carrier D ∧
      ∀ z ∈ X, z ∈ Z ↔ ∃ p ∈ G, D p z := by
  obtain ⟨τ, hτ, hn, rfl⟩ := hZ
  refine ⟨fun p z ↦ z ∈ X ∧ ForcesMem P p (check P.one z) τ, ?_, fun z hz ↦ ?_⟩
  · exact ((definable3_forcesMem_check M P hX).reindex
      (fun | 0 => 1 | 1 => 0 | 2 => 2 | n => n)).spec hτ
  · have := truth_mem hG (check_mem P.one_mem (trans hX hz)) hτ (isName_check P.one_mem_P z) hn
    rw [val_check hG.one_mem] at this
    rw [this]
    exact exists_congr fun p ↦ and_congr_right fun _ ↦ (and_iff_right hz).symm

/-- The filter generated by `U` in the extension. -/
@[expose] def generated (N : Set ZFSet.{u}) [TransitiveModel N] (κ lam U : ZFSet.{u}) :
    ZFSet.{u} :=
  ZFSet.sep (fun A ↦ ∃ B ∈ U, B ⊆ A) (powersetIn N (pKappaLambdaIn N κ lam))

theorem ground_subset (hG : IsGeneric P G) (hlam : lam ∈ M.carrier) :
    pKappaLambdaIn M.carrier κ lam ⊆ pKappaLambdaIn (M.extend P hG).carrier κ lam := fun x hx ↦ by
  have hs := subset_genericExtension P hG.one_mem
  obtain ⟨hxM, hxl, γ, hγ, f, hf, hi⟩ := (mem_pKappaLambdaIn hlam).mp hx
  exact (mem_pKappaLambdaIn (M := (M.extend P hG).carrier) (hs hlam)).mpr
    ⟨hs hxM, hxl, γ, hγ, f, hs hf, hi⟩

/-- **A normal fine ultrafilter of the ground model generates one in a small extension.** -/
theorem isNormalFine_generated (hG : IsGeneric P G) (hκ : κ ∈ M.carrier) (hκo : κ.IsOrdinal)
    (hω : ZFSet.omega ∈ κ) (hlam : lam ∈ M.carrier)
    (hU : IsNormalFineKappaCompleteUltrafilterIn M.carrier κ lam U) (hγ : γ ∈ κ)
    (hi : HasInjectionIn M.carrier P.P γ) :
    IsNormalFineKappaCompleteUltrafilterIn (M.extend P hG).carrier κ lam
      (generated (M.extend P hG).carrier κ lam U) := by
  let N := (M.extend P hG).carrier
  have hs : M.carrier ⊆ N := subset_genericExtension P hG.one_mem
  have hGP (p) (hp : p ∈ G) : p ∈ P.P := hG.subset hp
  have hUM := hU.mem
  have hUN := hs hU.mem
  have hS := pKappaLambdaIn_mem (M := M.carrier) hκ hlam
  have hSN := hs hS
  have hT := pKappaLambdaIn_mem (M := N) (hs hκ) (hs hlam)
  have hST := ground_subset (M := M) (P := P) hG hlam (κ := κ)
  have hBS {B} (hB : B ∈ U) := (hU.mem_subset_pKappaLambda hκ hlam hB).2
  have hm {A} : A ∈ generated N κ lam U ↔
      A ∈ N ∧ A ⊆ pKappaLambdaIn N κ lam ∧ ∃ B ∈ U, B ⊆ A := by
    rw [generated, ZFSet.mem_sep, mem_powersetIn hT, and_assoc]
  -- one condition suffices
  have key {Z Y δ : ZFSet.{u}} (hZ : Z ∈ N) (hY : Y ∈ M.carrier) (hδ : δ ∈ κ)
      (hYi : HasInjectionIn M.carrier Y δ) {B : ZFSet.{u}} (hB : B ∈ U)
      (h : ∀ x ∈ B, ∃ y ∈ Y, ZFSet.pair x y ∈ Z) :
      ∃ y ∈ Y, ∃ B' ∈ U, ∀ x ∈ B', ZFSet.pair x y ∈ Z := by
    obtain ⟨D, hD, hDZ⟩ := exists_table hG hZ (prod_mem hS hY)
    obtain ⟨p, hp, hpU⟩ := exists_index hκ hlam hU P.P_mem hγ hi
      (R := fun p x ↦ ∃ y ∈ Y, D p (ZFSet.pair x y)) (by tvdef [hD]) hB hGP fun x hx ↦ by
        obtain ⟨y, hy, hxy⟩ := h x hx
        obtain ⟨p, hp, h'⟩ := (hDZ _ (ZFSet.pair_mem_prod.mpr ⟨hBS hB hx, hy⟩)).mp hxy
        exact ⟨p, hp, y, hy, h'⟩
    have hpM := trans P.P_mem (hGP p hp)
    obtain ⟨y, hy, hyU⟩ := exists_index hκ hlam hU hY hδ hYi
      (R := fun y x ↦ D p (ZFSet.pair x y)) (by tvdef [hD]) hpU (g := {y | y ∈ Y})
      (fun _ h ↦ h) fun x hx ↦ (ZFSet.mem_sep.mp hx).2
    refine ⟨y, hy, _, hyU, fun x hx ↦ ?_⟩
    obtain ⟨hx, h'⟩ := ZFSet.mem_sep.mp hx
    exact (hDZ _ (ZFSet.pair_mem_prod.mpr ⟨hx, hy⟩)).mpr ⟨p, hp, h'⟩
  have hultra {A} (hA : A ∈ N) (hAT : A ⊆ pKappaLambdaIn N κ lam) :
      A ∈ generated N κ lam U ∨ pKappaLambdaIn N κ lam \ A ∈ generated N κ lam U := by
    have h2 : zfNat.{u} 2 ∈ M.carrier := trans omega_mem (zfNat_mem_omega 2)
    let Z := ZFSet.sep (fun z ↦ ∃ x ∈ pKappaLambdaIn M.carrier κ lam,
      (z = ZFSet.pair x (zfNat 0) ∧ x ∈ A) ∨ (z = ZFSet.pair x (zfNat 1) ∧ x ∉ A))
      (ZFSet.prod (pKappaLambdaIn M.carrier κ lam) (zfNat 2))
    have h2N := hs h2
    have h0N : zfNat.{u} 0 ∈ N := trans omega_mem (zfNat_mem_omega 0)
    have h1N : zfNat.{u} 1 ∈ N := trans omega_mem (zfNat_mem_omega 1)
    have h02 : zfNat.{u} 0 ∈ zfNat 2 := (zfNat_mem_zfNat_iff _ _).mpr (by omega)
    have h12 : zfNat.{u} 1 ∈ zfNat 2 := (zfNat_mem_zfNat_iff _ _).mpr (by omega)
    have hZ : Z ∈ N := sep_mem_of_definable (by tvdef) (prod_mem hSN h2N)
    obtain ⟨y, hy, B, hB, h⟩ := key hZ h2 (hκo.isTransitive.mem_trans (zfNat_mem_omega 2) hω)
      (hasInjectionIn_refl h2) hU.top_mem fun x hx ↦ by
        by_cases hxA : x ∈ A
        · exact ⟨_, h02, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hx, h02⟩, x, hx,
            Or.inl ⟨rfl, hxA⟩⟩⟩
        · exact ⟨_, h12, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hx, h12⟩, x, hx,
            Or.inr ⟨rfl, hxA⟩⟩⟩
    by_cases hy0 : y = zfNat 0
    · refine Or.inl (hm.mpr ⟨hA, hAT, B, hB, fun x hx ↦ ?_⟩)
      obtain ⟨-, x', -, ⟨he, h'⟩ | ⟨he, h'⟩⟩ := ZFSet.mem_sep.mp (h x hx)
      · obtain ⟨rfl, -⟩ := ZFSet.pair_inj.mp he
        exact h'
      · have := zfNat_injective (hy0.symm.trans (ZFSet.pair_inj.mp he).2)
        omega
    · refine Or.inr (hm.mpr ⟨sdiff_mem hT hA, fun x hx ↦ (ZFSet.mem_sdiff.mp hx).1, B, hB,
        fun x hx ↦ ZFSet.mem_sdiff.mpr ⟨hST (hBS hB hx), ?_⟩⟩)
      obtain ⟨-, x', -, ⟨he, h'⟩ | ⟨he, h'⟩⟩ := ZFSet.mem_sep.mp (h x hx)
      · exact (hy0 (ZFSet.pair_inj.mp he).2).elim
      · obtain ⟨rfl, -⟩ := ZFSet.pair_inj.mp he
        exact h'
  refine ⟨sep_mem_of_definable (by tvdef) (powersetIn_mem hT), ZFSet.sep_subset, fun h ↦ ?_,
    hm.mpr ⟨hT, fun _ h ↦ h, _, hU.top_mem, hST⟩, fun A hA B hB hAB ↦ ?_, fun A hA B hB ↦ ?_,
    fun A hA ↦ ?_, fun α hα ↦ ?_, fun δ hδ g hg hgf ↦ ?_, fun A hA g hg hgf hgr ↦ ?_⟩
  · obtain ⟨-, -, B, hB, hB0⟩ := hm.mp h
    obtain ⟨x, hx⟩ := hU.nonempty_of_mem hB
    exact ZFSet.notMem_empty _ (hB0 hx)
  · obtain ⟨hB, hBT⟩ := (mem_powersetIn hT).mp hB
    obtain ⟨-, -, C, hC, h⟩ := hm.mp hA
    exact hm.mpr ⟨hB, hBT, C, hC, fun _ hx ↦ hAB (h hx)⟩
  · obtain ⟨hA, hAT, C, hC, h⟩ := hm.mp hA
    obtain ⟨hB, -, C', hC', h'⟩ := hm.mp hB
    exact hm.mpr ⟨inter_mem hA hB, fun x hx ↦ hAT (ZFSet.mem_inter.mp hx).1, _,
      hU.inter_mem _ hC _ hC', fun x hx ↦ ZFSet.mem_inter.mpr
        ⟨h (ZFSet.mem_inter.mp hx).1, h' (ZFSet.mem_inter.mp hx).2⟩⟩
  · obtain ⟨hA, hAT⟩ := (mem_powersetIn hT).mp hA
    exact hultra hA hAT
  · have hαN : α ∈ N := trans (hs hlam) hα
    refine hm.mpr ⟨sep_mem_of_definable (by tvdef) hT, ZFSet.sep_subset, _, hU.fine α hα,
      fun x hx ↦ ?_⟩
    exact ZFSet.mem_sep.mpr ⟨hST (ZFSet.mem_sep.mp hx).1, (ZFSet.mem_sep.mp hx).2⟩
  · have hδM := trans hκ hδ
    have hδN := hs hδM
    have hgF := isFunction_of_isFunc hgf
    have hgd := dom_eq_of_isFunc hgf
    have hgm {ξ A} (hξ : ξ ∈ δ) : ZFSet.pair ξ A ∈ g ↔ A = apply g ξ :=
      ⟨fun h ↦ (apply_eq_of_mem hgF h).symm, fun h ↦ h ▸ pair_apply_mem hgF (hgd ▸ hξ)⟩
    have hgen : generated N κ lam U ∈ N :=
      sep_mem_of_definable (by tvdef) (powersetIn_mem hT)
    have hsN : ZFSet.sep (fun x ↦ ∀ ξ ∈ δ, x ∈ apply g ξ) (pKappaLambdaIn N κ lam) ∈ N := by
      have he : ZFSet.sep (fun x ↦ ∀ ξ ∈ δ, x ∈ apply g ξ) (pKappaLambdaIn N κ lam) =
          ZFSet.sep (fun x ↦ ∀ ξ ∈ δ, ∃ A ∈ generated N κ lam U, ZFSet.pair ξ A ∈ g ∧ x ∈ A)
            (pKappaLambdaIn N κ lam) := by
        ext x
        rw [ZFSet.mem_sep, ZFSet.mem_sep]
        refine and_congr_right fun _ ↦ forall₂_congr fun ξ hξ ↦ ⟨fun h ↦
          ⟨_, apply_mem_codomain hgf hξ, (hgm hξ).mpr rfl, h⟩, ?_⟩
        rintro ⟨A, -, h, hx⟩
        exact (hgm hξ).mp h ▸ hx
      rw [he]
      exact sep_mem_of_definable (by tvdef) hT
    refine (hultra hsN ZFSet.sep_subset).resolve_right fun h ↦ ?_
    obtain ⟨-, -, B, hB, hBs⟩ := hm.mp h
    let Z := ZFSet.sep (fun z ↦ ∃ x ∈ pKappaLambdaIn M.carrier κ lam, ∃ ξ ∈ δ,
      z = ZFSet.pair x ξ ∧ ∃ A ∈ generated N κ lam U, ZFSet.pair ξ A ∈ g ∧ x ∉ A)
      (ZFSet.prod (pKappaLambdaIn M.carrier κ lam) δ)
    have hZ : Z ∈ N := sep_mem_of_definable (by tvdef) (prod_mem hSN hδN)
    obtain ⟨ξ, hξ, B', hB', h'⟩ := key hZ hδM hδ (hasInjectionIn_refl hδM) hB fun x hx ↦ by
      obtain ⟨hxT, hx'⟩ := ZFSet.mem_sdiff.mp (hBs hx)
      have : ∃ ξ ∈ δ, x ∉ apply g ξ := by
        by_contra hc
        push Not at hc
        exact hx' (ZFSet.mem_sep.mpr ⟨hxT, hc⟩)
      obtain ⟨ξ, hξ, hxξ⟩ := this
      exact ⟨ξ, hξ, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hBS hB hx, hξ⟩, x, hBS hB hx,
        ξ, hξ, rfl, _, apply_mem_codomain hgf hξ, (hgm hξ).mpr rfl, hxξ⟩⟩
    obtain ⟨-, -, B'', hB'', hs''⟩ := hm.mp (apply_mem_codomain hgf hξ)
    obtain ⟨x, hx⟩ := hU.nonempty_of_mem (hU.inter_mem _ hB' _ hB'')
    obtain ⟨hx1, hx2⟩ := ZFSet.mem_inter.mp hx
    obtain ⟨-, x', -, ξ', -, he, A, -, hA, hxA⟩ := ZFSet.mem_sep.mp (h' x hx1)
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact hxA ((hgm hξ).mp hA ▸ hs'' hx2)
  · obtain ⟨hAN, hAT, B, hB, hBA⟩ := hm.mp hA
    have hgF := isFunction_of_isFunc hgf
    have hgd := dom_eq_of_isFunc hgf
    obtain ⟨D, hD, hDZ⟩ := exists_table hG hg (prod_mem hS hlam)
    obtain ⟨p, hp, hpU⟩ := exists_index hκ hlam hU P.P_mem hγ hi
      (R := fun p x ↦ ∃ α ∈ lam, α ∈ x ∧ D p (ZFSet.pair x α)) (by tvdef [hD]) hB hGP
      fun x hx ↦ by
        have hα := apply_mem_codomain hgf (hBA hx)
        obtain ⟨p, hp, h'⟩ := (hDZ _ (ZFSet.pair_mem_prod.mpr ⟨hBS hB hx, hα⟩)).mp
          (pair_apply_mem hgF (hgd ▸ hBA hx))
        exact ⟨p, hp, _, hα, hgr x (hBA hx), h'⟩
    have hpM := trans P.P_mem (hGP p hp)
    let B₁ := ZFSet.sep (fun x ↦ ∃ α ∈ lam, α ∈ x ∧ D p (ZFSet.pair x α))
      (pKappaLambdaIn M.carrier κ lam)
    have hB₁ : B₁ ∈ M.carrier := trans hUM hpU
    have hDg {x α} (hx : x ∈ B₁) (hα : α ∈ lam) (h : D p (ZFSet.pair x α)) : α = apply g x :=
      (apply_eq_of_mem hgF ((hDZ _ (ZFSet.pair_mem_prod.mpr
        ⟨(ZFSet.mem_sep.mp hx).1, hα⟩)).mpr ⟨p, hp, h⟩)).symm
    obtain ⟨f, hf, hff, hfs⟩ := exists_selector_of_definable (M := M.carrier) (I := B₁) (B := lam)
      (P := fun x α ↦ α ∈ x ∧ D p (ZFSet.pair x α)) hB₁ hlam (by tvdef [hD])
      fun x hx ↦ (ZFSet.mem_sep.mp hx).2
    obtain ⟨α, hα, h⟩ := hU.normal B₁ hpU f hf hff fun x hx ↦ (hfs x hx).1
    have hαN : α ∈ N := trans (hs hlam) hα
    have hc : ZFSet.sep (fun x ↦ apply g x = α) A ∈ N := by
      have he : ZFSet.sep (fun x ↦ apply g x = α) A =
          ZFSet.sep (fun x ↦ ZFSet.pair x α ∈ g) A := by
        ext x
        rw [ZFSet.mem_sep, ZFSet.mem_sep]
        exact and_congr_right fun hx ↦ ⟨fun h ↦ h ▸ pair_apply_mem hgF (hgd ▸ hx),
          fun h ↦ apply_eq_of_mem hgF h⟩
      rw [he]
      exact sep_mem_of_definable (by tvdef) hAN
    refine ⟨α, hα, hm.mpr ⟨hc, fun x hx ↦ hAT (ZFSet.mem_sep.mp hx).1, _,
      hU.inter_mem _ hB _ h, fun x hx ↦ ?_⟩⟩
    obtain ⟨hxB, hx⟩ := ZFSet.mem_inter.mp hx
    obtain ⟨hx₁, hx⟩ := ZFSet.mem_sep.mp hx
    exact ZFSet.mem_sep.mpr ⟨hBA hxB,
      (hDg hx₁ (apply_mem_codomain hff hx₁) (hfs x hx₁).2).symm.trans hx⟩

/-- A regular cardinal with a fine complete ultrafilter stays regular in small extensions. -/
theorem isRegularCardinalIn_extend (hG : IsGeneric P G) (hSC : IsSupercompactIn M.carrier κ)
    (hγ : γ ∈ κ) (hi : HasInjectionIn M.carrier P.P γ) :
    IsRegularCardinalIn (M.extend P hG).carrier κ := by
  let N := (M.extend P hG).carrier
  have hs : M.carrier ⊆ N := subset_genericExtension P hG.one_mem
  obtain ⟨hκ, hω, hr, hall⟩ := hSC
  have hcc : HasKappaCC M.carrier P κ := fun A hA ha ↦ ⟨γ, hγ, hasInjectionIn_trans hA P.P_mem
    (trans hκ hγ) (hasInjectionIn_of_subset hA ha.1) hi⟩
  refine ⟨hasKappaCC_preserves_cardinals_ge M P hκ hr hω hcc hG hκ hr.1 fun _ h ↦ h, hr.2.1,
    fun α hα f hf hff ↦ ?_⟩
  obtain ⟨U, -, hU⟩ := hall κ hκ hr.1.1 fun _ h ↦ h
  have hV := isNormalFine_generated hG hκ hr.1.1 hω hκ hU hγ hi
  have hαN : α ∈ N := hs (trans hκ hα)
  have hκN := hs hκ
  have hT := pKappaLambdaIn_mem (M := N) hκN hκN
  have hfF := isFunction_of_isFunc hff
  have hfm {ξ β} (hξ : ξ ∈ α) : ZFSet.pair ξ β ∈ f ↔ β = apply f ξ :=
    ⟨fun h ↦ (apply_eq_of_mem hfF h).symm, fun h ↦ h ▸ pair_apply_mem hfF
      ((dom_eq_of_isFunc hff) ▸ hξ)⟩
  have h := all_mem hκN hκN hV hαN hα (hasInjectionIn_refl hαN)
    (R := fun ξ x ↦ ∃ β ∈ κ, ZFSet.pair ξ β ∈ f ∧ β ∈ x) (by tvdef) fun ξ hξ ↦ by
      have hξN : ξ ∈ N := trans hαN hξ
      refine hV.mem_of_superset hκN hκN (hV.fine _ (apply_mem_codomain hff hξ))
        (sep_mem_of_definable (by tvdef) hT) ZFSet.sep_subset fun x hx ↦ ?_
      obtain ⟨hx, hx'⟩ := ZFSet.mem_sep.mp hx
      exact ZFSet.mem_sep.mpr ⟨hx, _, apply_mem_codomain hff hξ, (hfm hξ).mpr rfl, hx'⟩
  obtain ⟨-, B, hB, hBs⟩ := ZFSet.mem_sep.mp h
  obtain ⟨x, hx⟩ := hU.nonempty_of_mem hB
  have hxS := (hU.mem_subset_pKappaLambda hκ hκ hB).2 hx
  have hb := sUnion_mem_of_mem_pKappaKappa hκ hω hr hxS
  have hlim := (isLimitOrdinal_of_isCardinalIn hκ hr.1 hr.2.1).2.2
  refine ⟨insert (ZFSet.sUnion x) (ZFSet.sUnion x), hlim _ hb, fun ξ hξ ↦ ?_⟩
  obtain ⟨β, hβ, h', hβx⟩ := (ZFSet.mem_sep.mp (hBs hx)).2 ξ hξ
  obtain rfl := (hfm hξ).mp h'
  rcases ZFSet.IsOrdinal.mem_trichotomous (hr.1.1.mem hβ) (hr.1.1.mem hb) with h | h | h
  · exact ZFSet.mem_insert_of_mem _ h
  · exact ZFSet.mem_insert_iff.mpr (Or.inl h)
  · exact (ZFSet.mem_irrefl _ (ZFSet.mem_sUnion.mpr ⟨_, hβx, h⟩)).elim

end SmallForcing

/-- **Small forcing keeps supercompact cardinals.** -/
theorem isSupercompactIn_extend_of_small {M : CTM.{u}} {κ γ : ZFSet.{u}}
    (hSC : IsSupercompactIn M.carrier κ) (P : ForcingPoset M.carrier) (hγ : γ ∈ κ)
    (hi : HasInjectionIn M.carrier P.P γ) {G : Set ZFSet.{u}} (hG : IsGeneric P G) :
    IsSupercompactIn (M.extend P hG).carrier κ := by
  have hs : M.carrier ⊆ (M.extend P hG).carrier := subset_genericExtension P hG.one_mem
  have hreg := SmallForcing.isRegularCardinalIn_extend hG hSC hγ hi
  obtain ⟨hκ, hω, hr, hall⟩ := hSC
  refine ⟨hs hκ, hω, hreg, fun lam hlam ho hsub ↦ ?_⟩
  have hlamM : lam ∈ M.carrier := (isOrdinal_mem_genericExtension_iff hG ho).mp hlam
  obtain ⟨U, -, hU⟩ := hall lam hlamM ho hsub
  have h := SmallForcing.isNormalFine_generated hG hκ hr.1.1 hω hlamM hU hγ hi
  exact ⟨_, h.mem, h⟩

end TopologyByExample.Forcing
