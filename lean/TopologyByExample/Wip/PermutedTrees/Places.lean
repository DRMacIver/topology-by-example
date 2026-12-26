/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.PermutedTrees.Linked
import TopologyByExample.Forcing.CohenSymmetry.Finite
import TopologyByExample.Forcing.Layer025
import TopologyByExample.Forcing.MixedIteration.Basic
import TopologyByExample.Forcing.SouslinExtension.Basic
import TopologyByExample.Forcing.TreeIteration.SouslinDistributive

/-!
# Reflection of finite sets of places

Let `F` be a set of pairs `(u, t)` of countable ordinals, and let `E` be a set of pairs `(q, t)`,
which we read as "the place `q` is allowed for `t`". Let `𝒦` be a family of finite sets of countable
ordinals which has members above each countable ordinal, such that for each `(u, t)` in `F` and each
`K ∈ 𝒦` which is contained in `u` some member of `K` is allowed for `t`.

Suppose that `F` and `𝒦` belong to an extension of the model `N` by a sorted order, that `E` belongs
to `N`, and that `F` contains the graph of a function `f` on a stationary set of the last model.
Then there are such `F'` and `𝒦'` in `N`, where `F'` contains the graph of `f` on a stationary
subset.

The set `F'` consists of the pairs which are forced into `F` by conditions of one sort, and `𝒦'`
consists of all finite sets which have the property for `F'`. If `p₁, …, pₘ` is a chain of
conditions of this sort such that `pᵢ` forces `Kᵢ` into `𝒦`, then the union of the `Kᵢ` belongs to
`𝒦'`, since each later condition of this sort is compatible with some `pᵢ`. So it is essential that
finite sets are used and not single places.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.PermutedTrees

open TransitiveModel CccPrecaliber IndependentSplitting EfimovTree

variable {N N' T : Set ZFSet.{u}} [TransitiveModel N] [TransitiveModel N'] [TransitiveModel T]
  {H : Set ZFSet.{u}} {P R C A E F K Y Z f p p₀ q t w σ : ZFSet.{u}}
  {Cl : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop} {Bd Gd : ZFSet.{u} → ZFSet.{u} → Prop}

/-- Conditions of the filter with a definable property, which are attached to the members of a
stationary set, have the same sort on a stationary subset. -/
theorem IsSorted.press (h : IsSorted N P R C Cl Bd) (hX : IsGenExt N N' P R H) (hNT : N' ⊆ T)
    (h1T : aleph1In T = aleph1In N) (hH : ∃ G ∈ N', ∀ p, p ∈ G ↔ p ∈ H) (hA : A ∈ T)
    (hAs : IsStationaryIn T A) {Φ : ZFSet.{u} → ZFSet.{u} → Prop} (hΦ : Definable2 T Φ)
    (hex : ∀ u ∈ A, ∃ p ∈ H, Φ p u) :
    ∃ ξ ∈ aleph1In N, ∃ A' ∈ T, A' ⊆ A ∧ A' ⊆ C ∧ IsStationaryIn T A' ∧
      ∀ u ∈ A', ∃ p ∈ H, Cl u p ξ ∧ Φ p u := by
  have hP := hX.P_mem
  have hO := aleph1In_mem (M := N)
  have hN : N ⊆ T := fun _ h ↦ hNT (hX.subset_model h)
  obtain ⟨G, hG, hGm⟩ := hH
  have hGT := hNT hG
  have hsort := h.definable_sort
  let W := ZFSet.sep (fun z ↦ ∃ u ∈ aleph1In N, ∃ p ∈ P, ∃ ξ ∈ aleph1In N,
    z = ZFSet.pair (ZFSet.pair u p) ξ ∧ Cl u p ξ)
      (ZFSet.prod (ZFSet.prod (aleph1In N) P) (aleph1In N))
  have hW : W ∈ N := sep_mem_of_definable (by tvdef [hsort]) (prod_mem (prod_mem hO hP) hO)
  have hWT := hN hW
  have hWm {u p ξ : ZFSet.{u}} : ZFSet.pair (ZFSet.pair u p) ξ ∈ W ↔
      u ∈ aleph1In N ∧ p ∈ P ∧ ξ ∈ aleph1In N ∧ Cl u p ξ := by
    refine ZFSet.mem_sep.trans ⟨fun ⟨_, u', hu, p', hp, ξ', hξ, he, h⟩ ↦ ?_,
      fun ⟨hu, hp, hξ, h⟩ ↦ ⟨ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hu, hp⟩, hξ⟩,
        u, hu, p, hp, ξ, hξ, rfl, h⟩⟩
    obtain ⟨he', rfl⟩ := ZFSet.pair_inj.mp he
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he'
    exact ⟨hu, hp, hξ, h⟩
  have hCT := hN h.club_mem
  have hAC := hAs.inter_club hCT ((isClubIn_congr h1T).mpr h.club)
  obtain ⟨ξ, hξ, hs⟩ := hAC.press (inter_mem hA hCT)
    (R := fun ξ u ↦ ∃ p ∈ G, ZFSet.pair (ZFSet.pair u p) ξ ∈ W ∧ Φ p u)
      (by tvdef [hΦ]) fun u hu ↦ by
      obtain ⟨huA, huC⟩ := ZFSet.mem_inter.mp hu
      obtain ⟨p, hp, h'⟩ := hex u huA
      obtain ⟨ξ, hξ, hc⟩ := h.exists_sort u huC p (hX.subset p hp)
      have huO := h.club.1 huC
      exact ⟨ξ, hξ, p, (hGm p).mpr hp, hWm.mpr ⟨huO, hX.subset p hp, mem_aleph1_trans hξ huO, hc⟩,
        h'⟩
  have hξT := trans (aleph1In_mem (M := T)) hξ
  refine ⟨ξ, h1T ▸ hξ, _, sep_mem_of_definable (P := fun u ↦ ∃ p ∈ G,
    ZFSet.pair (ZFSet.pair u p) ξ ∈ W ∧ Φ p u) (by tvdef [hΦ]) (inter_mem hA hCT),
      fun u hu ↦ (ZFSet.mem_inter.mp (ZFSet.mem_sep.mp hu).1).1,
        fun u hu ↦ (ZFSet.mem_inter.mp (ZFSet.mem_sep.mp hu).1).2, hs, fun u hu ↦ ?_⟩
  obtain ⟨-, p, hp, h₁, h₂⟩ := ZFSet.mem_sep.mp hu
  exact ⟨p, (hGm p).mp hp, (hWm.mp h₁).2.2.2, h₂⟩

/-- For each member `(u, t)` of `F`, the members of `𝒦` which are contained in `u` have an element
which is allowed for `t`. -/
def Meets (E 𝒦 F : ZFSet.{u}) : Prop :=
  ∀ K ∈ 𝒦, ∀ u t, ZFSet.pair u t ∈ F → K ⊆ u → ∃ q ∈ K, ZFSet.pair q t ∈ E

/-- The family `𝒦` consists of finite sets of countable ordinals, and it has members above each
countable ordinal. -/
structure IsUnbounded (N : Set ZFSet.{u}) [TransitiveModel N] (𝒦 : ZFSet.{u}) : Prop where
  subset : 𝒦 ⊆ b3FinSubsetsIn N (aleph1In N)
  exists_above : ∀ α ∈ aleph1In N, ∃ K ∈ 𝒦, ∀ q ∈ K, q ∉ α

/-- The condition `q` puts a set into `𝒦` and a pair into `F` which violate the property. -/
def PlaceViolation (N : Set ZFSet.{u}) [TransitiveModel N] (E Y Z q : ZFSet.{u}) : Prop :=
  ∃ K ∈ b3FinSubsetsIn N (aleph1In N), ∃ u ∈ aleph1In N, ∃ t ∈ aleph1In N, ZFSet.pair q K ∈ Z ∧
    ZFSet.pair q (ZFSet.pair u t) ∈ Y ∧ K ⊆ u ∧ ∀ x ∈ K, ZFSet.pair x t ∉ E

/-- Some condition of the filter has no extension which forces a violation. -/
theorem exists_place_base (hX : IsGenExt N N' P R H) (hE : E ∈ N) (hY : Y ∈ N) (hZ : Z ∈ N)
    (hT : IsTable P R H (ZFSet.prod (aleph1In N) (aleph1In N)) F Y) {𝒦 : ZFSet.{u}}
    (hS : IsTable P R H (b3FinSubsetsIn N (aleph1In N)) 𝒦 Z) (hm : Meets E 𝒦 F) :
    ∃ p₀ ∈ H, ∀ q ∈ P, ZFSet.pair q p₀ ∈ R → ¬ PlaceViolation N E Y Z q := by
  have hP := hX.P_mem
  have hR := hX.R_mem
  have hO := aleph1In_mem (M := N)
  have hB : b3FinSubsetsIn N (aleph1In N) ∈ N := b3FinSubsetsIn_mem hO
  have hV : Definable1 N (PlaceViolation N E Y Z) := by
    unfold PlaceViolation
    tvdef
  obtain ⟨p, hp, h | h⟩ := hX.meets_dense (Φ := fun q ↦ PlaceViolation N E Y Z q ∨
    ∀ q' ∈ P, ZFSet.pair q' q ∈ R → ¬ PlaceViolation N E Y Z q') (by tvdef [hV]) fun q hq ↦ by
      by_cases h : ∃ q' ∈ P, ZFSet.pair q' q ∈ R ∧ PlaceViolation N E Y Z q'
      · obtain ⟨q', hq', h₁, h₂⟩ := h
        exact ⟨q', hq', h₁, .inl h₂⟩
      · push Not at h
        exact ⟨q, hq, hX.le_refl q hq, .inr h⟩
  · obtain ⟨K, hK, u, hu, t, ht, h₁, h₂, h₃, h₄⟩ := h
    obtain ⟨x, hx, h₅⟩ := hm K ((hS.mem_iff K hK).mpr ⟨p, hp, h₁⟩) u t
      ((hT.mem_iff _ (ZFSet.pair_mem_prod.mpr ⟨hu, ht⟩)).mpr ⟨p, hp, h₂⟩) h₃
    exact (h₄ x hx h₅).elim
  · exact ⟨p, hp, h⟩

/-- **Reflection of finite sets of places, for a linked relation.** -/
theorem places_of_linked (hX : IsGenExt N N' P R H) (hN : N ⊆ T) (h1T : aleph1In T = aleph1In N)
    (hE : E ∈ N) (hY : Y ∈ N) (hZ : Z ∈ N)
    (hT : IsTable P R H (ZFSet.prod (aleph1In N) (aleph1In N)) F Y) {𝒦 : ZFSet.{u}}
    (hS : IsTable P R H (b3FinSubsetsIn N (aleph1In N)) 𝒦 Z)
    (h₀ : ∀ q ∈ P, ZFSet.pair q p₀ ∈ R → ¬ PlaceViolation N E Y Z q) (hL : IsLinked N P R C p₀ Gd)
    (hA : A ∈ T) (hAs : IsStationaryIn T A) (hsort : ∀ u ∈ A, ∃ p ∈ P, Gd u p ∧
      (∃ t ∈ aleph1In N, ZFSet.pair u t ∈ f ∧ ZFSet.pair p (ZFSet.pair u t) ∈ Y) ∧
        ∃ K ∈ b3FinSubsetsIn N (aleph1In N), (∀ q ∈ K, q ∉ u) ∧ ZFSet.pair p K ∈ Z) :
    ∃ F' ∈ N, ∃ 𝒦' ∈ N, F' ⊆ ZFSet.prod (aleph1In N) (aleph1In N) ∧ IsUnbounded N 𝒦' ∧
      Meets E 𝒦' F' ∧ ∃ A' ∈ T, A' ⊆ A ∧ IsStationaryIn T A' ∧ Follows F' f A' := by
  have hP := hX.P_mem
  have hO := aleph1In_mem (M := N)
  let B := b3FinSubsetsIn N (aleph1In N)
  have hB : B ∈ N := b3FinSubsetsIn_mem hO
  have hGd := hL.definable
  have hC := hL.club_mem
  have hA's := hAs.inter_club (hN hC) ((isClubIn_congr h1T).mpr hL.club)
  -- the new sets
  let F' := ZFSet.pairSep (fun u t ↦ u ∈ C ∧ ∃ p ∈ P, Gd u p ∧
    ZFSet.pair p (ZFSet.pair u t) ∈ Y) (aleph1In N) (aleph1In N)
  have hF' : F' ∈ N := pairSep_mem (by tvdef [hGd]) hO hO
  have hFm {u t : ZFSet.{u}} := Filling.pair_mem_pairSep (a := u) (b := t) (A := aleph1In N)
    (B := aleph1In N) (R := fun u t ↦ u ∈ C ∧ ∃ p ∈ P, Gd u p ∧
      ZFSet.pair p (ZFSet.pair u t) ∈ Y)
  let 𝒦' := ZFSet.sep (fun K ↦ ∀ u ∈ aleph1In N, ∀ t ∈ aleph1In N, ZFSet.pair u t ∈ F' → K ⊆ u →
    ∃ q ∈ K, ZFSet.pair q t ∈ E) B
  have h𝒦' : 𝒦' ∈ N := sep_mem_of_definable (by tvdef) hB
  refine ⟨F', hF', 𝒦', h𝒦', Filling.pairSep_subset, ⟨ZFSet.sep_subset, fun α hα ↦ ?_⟩,
    fun K hK u t hut hKu ↦ ?_, _, inter_mem hA (hN hC), fun u hu ↦ (ZFSet.mem_inter.mp hu).1, hA's,
      fun u hu ↦ ?_⟩
  -- the members of the new family
  · let Ψ (v p : ZFSet.{u}) : Prop := Gd v p ∧
      ∃ K ∈ B, (∀ q ∈ K, q ∉ v) ∧ ZFSet.pair p K ∈ Z
    have hΨ : Definable2 N Ψ := by
      unfold Ψ
      tvdef [hGd]
    let I := ZFSet.sep (fun v ↦ ∃ p ∈ P, Ψ v p) (aleph1In N)
    have hI : I ∈ N := sep_mem_of_definable (by tvdef [hΨ]) hO
    obtain ⟨g, hg, hgf, hgs⟩ := exists_selector_of_definable hI hP hΨ fun v hv ↦
      (ZFSet.mem_sep.mp hv).2
    have hgP {v : ZFSet.{u}} (hv : v ∈ I) : apply g v ∈ P := apply_mem_codomain hgf hv
    obtain ⟨m, v, β, hβ, hαβ, hvI, hlink⟩ := hL.link I hI ZFSet.sep_subset (fun β hβ ↦ by
      obtain ⟨u, hu, -⟩ := (hAs.above (h1T ▸ hβ)).2 _ (isClubIn_above zero_mem_aleph1).1
        (isClubIn_above zero_mem_aleph1).2
      obtain ⟨hu, hβu⟩ := ZFSet.mem_sep.mp hu
      obtain ⟨p, hp, h₁, -, h₃⟩ := hsort u hu
      exact ⟨u, ZFSet.mem_sep.mpr ⟨h1T ▸ hAs.1 hu, p, hp, h₁, h₃⟩, hβu⟩) g hg hgf
        (fun v hv ↦ (hgs v hv).1) α hα
    have hvO (i : ℕ) (hi : i < m) : v i ∈ aleph1In N := (ZFSet.mem_sep.mp (hvI i hi).1).1
    choose! K hKB hKv hKZ using fun i hi ↦ (hgs (v i) (hvI i hi).1).2
    obtain ⟨L, hL', hLm⟩ := exists_fin hO (s := {β} ∪ ⋃ i ∈ Finset.range m, {x | x ∈ K i})
      ((Set.finite_singleton β).union ((Finset.range m).finite_toSet.biUnion fun i hi ↦
        finite_of_mem_fin hO (hKB i (by simpa using hi)))) (by
          rintro x (rfl | hx)
          · exact hβ
          · simp only [Set.mem_iUnion, Finset.mem_range] at hx
            obtain ⟨i, hi, hx⟩ := hx
            exact fin_subset hO (hKB i hi) hx)
    have hLi {i : ℕ} (hi : i < m) {x : ZFSet.{u}} (hx : x ∈ K i) : x ∈ L :=
      (hLm x).mpr (.inr (by simp only [Set.mem_iUnion, Finset.mem_range]; exact ⟨i, hi, hx⟩))
    refine ⟨L, ZFSet.mem_sep.mpr ⟨hL', fun u huO t ht hut hLu ↦ ?_⟩, fun x hx hxα ↦ ?_⟩
    · obtain ⟨-, -, huC, q, hq, h₂, h₃⟩ := hFm.mp hut
      obtain ⟨i, hi, r, hr, hrp, hrq, hr₀⟩ := hlink u huC (hLu ((hLm β).mpr (.inl rfl))) q hq h₂
      by_contra! hno
      exact h₀ r hr hr₀ ⟨K i, hKB i hi, u, huO, t, ht,
        hS.mono _ (hgP (hvI i hi).1) r hr _ hrp (hKZ i hi), hT.mono q hq r hr _ hrq h₃,
          fun x hx ↦ hLu (hLi hi hx), fun x hx ↦ hno x (hLi hi hx)⟩
    · rcases (hLm x).mp hx with rfl | hx
      · exact ZFSet.mem_asymm hαβ hxα
      · simp only [Set.mem_iUnion, Finset.mem_range] at hx
        obtain ⟨i, hi, hx⟩ := hx
        exact hKv i hi x hx (mem_trans_aleph1 (hvO i hi) hxα (hvI i hi).2.1)
  · obtain ⟨hu, ht, -⟩ := hFm.mp hut
    exact (ZFSet.mem_sep.mp hK).2 u hu t ht hut hKu
  · obtain ⟨hu, huC⟩ := ZFSet.mem_inter.mp hu
    obtain ⟨p, hp, h₁, ⟨t, ht, h₃, h₄⟩, -⟩ := hsort u hu
    exact ⟨t, hFm.mpr ⟨h1T ▸ hAs.1 hu, ht, huC, p, hp, h₁, h₄⟩, h₃⟩

/-- **Reflection of finite sets of places at a sorted order.** -/
theorem reflect_places (h : IsSorted N P R C Cl Bd) (hX : IsGenExt N N' P R H) (hNT : N' ⊆ T)
    (h1T : aleph1In T = aleph1In N) (hH : ∃ G ∈ N', ∀ p, p ∈ G ↔ p ∈ H) (hE : E ∈ N) (hF : F ∈ N')
    (hFs : F ⊆ ZFSet.prod (aleph1In N) (aleph1In N)) {𝒦 : ZFSet.{u}} (h𝒦 : 𝒦 ∈ N')
    (hu : IsUnbounded N 𝒦) (hm : Meets E 𝒦 F) (hf : f ∈ T) (hA : A ∈ T)
    (hAs : IsStationaryIn T A) (hFA : Follows F f A) :
    ∃ F' ∈ N, ∃ 𝒦' ∈ N, F' ⊆ ZFSet.prod (aleph1In N) (aleph1In N) ∧ IsUnbounded N 𝒦' ∧
      Meets E 𝒦' F' ∧ ∃ A' ∈ T, A' ⊆ A ∧ IsStationaryIn T A' ∧ Follows F' f A' := by
  have hP := hX.P_mem
  have hR := hX.R_mem
  have hO := aleph1In_mem (M := N)
  have hN : N ⊆ T := fun _ h ↦ hNT (hX.subset_model h)
  let B := b3FinSubsetsIn N (aleph1In N)
  have hB : B ∈ N := b3FinSubsetsIn_mem hO
  have hBi : HasInjectionIn N B (aleph1In N) := b3_hasInjectionIn_finSubsetsIn hO hO
    isCardinalIn_aleph1In omega_subset_aleph1In (hasInjectionIn_refl hO)
  obtain ⟨Y, hY, hT⟩ := hX.exists_table_of_injection (prod_mem hO hO) hasInjectionIn_square hF
  obtain ⟨Z, hZ, hS⟩ := hX.exists_table_of_injection hB hBi h𝒦
  obtain ⟨p₀, hp₀, h₀⟩ := exists_place_base hX hE hY hZ hT hS hm
  have hp₀P := hX.subset p₀ hp₀
  have hYT := hN hY
  have hZT := hN hZ
  have hRT := hN hR
  have hOT := hN hO
  have hBT := hN hB
  have hp₀T := hN (trans hP hp₀P)
  obtain ⟨ξ, hξ, A', hA', hA'A, -, hA's, hsort⟩ := h.press hX hNT h1T hH hA hAs
    (Φ := fun p u ↦ ZFSet.pair p p₀ ∈ R ∧ (∃ t ∈ aleph1In N, ZFSet.pair u t ∈ f ∧
      ZFSet.pair p (ZFSet.pair u t) ∈ Y) ∧ ∃ K ∈ B, (∀ q ∈ K, q ∉ u) ∧ ZFSet.pair p K ∈ Z)
        (by tvdef) fun u huA ↦ by
      have huO : u ∈ aleph1In N := h1T ▸ hAs.1 huA
      obtain ⟨t, h₁, h₂⟩ := hFA u huA
      obtain ⟨p₁, hp₁, h₃⟩ := (hT.mem_iff _ (hFs h₁)).mp h₁
      obtain ⟨K, hK, hKu⟩ := hu.exists_above u huO
      obtain ⟨p₂, hp₂, h₄⟩ := (hS.mem_iff K (hu.subset hK)).mp hK
      obtain ⟨p₃, hp₃, h₅, h₆⟩ := hX.directed p₁ hp₁ p₂ hp₂
      obtain ⟨p, hp, h₇, h₈⟩ := hX.directed p₃ hp₃ p₀ hp₀
      have hpP := hX.subset p hp
      have hp₃P := hX.subset p₃ hp₃
      exact ⟨p, hp, h₈, ⟨t, (ZFSet.pair_mem_prod.mp (hFs h₁)).2, h₂, hT.mono p₃ hp₃P p hpP _ h₇
        (hT.mono p₁ (hX.subset p₁ hp₁) p₃ hp₃P _ h₅ h₃)⟩, K, hu.subset hK, hKu,
          hS.mono p₃ hp₃P p hpP _ h₇ (hS.mono p₂ (hX.subset p₂ hp₂) p₃ hp₃P _ h₆ h₄)⟩
  obtain ⟨F', hF', 𝒦', h𝒦', h₁, h₂, h₃, A'', hA'', h₄, h₅⟩ := places_of_linked hX hN h1T hE hY hZ
    hT hS h₀ (h.isLinked hP hR hX.le_refl hX.le_trans hξ hp₀P) hA' hA's fun u hu ↦
      let ⟨p, hp, h₁, h₂, h₃⟩ := hsort u hu
      ⟨p, hX.subset p hp, ⟨h₂, h₁⟩, h₃⟩
  exact ⟨F', hF', 𝒦', h𝒦', h₁, h₂, h₃, A'', hA'', fun u hu ↦ hA'A (h₄ hu), h₅⟩

/-- **Reflection of finite sets of places for finite supports**, if the members of the family are
given by conditions with late supports. -/
theorem reflect_places_supports (hX : IsGenExt N N' P R H) (hs : HasSupports N P R σ) (hN : N ⊆ T)
    (h1T : aleph1In T = aleph1In N) (hE : E ∈ N) (hY : Y ∈ N) (hZ : Z ∈ N)
    (hT : IsTable P R H (ZFSet.prod (aleph1In N) (aleph1In N)) F Y) {𝒦 : ZFSet.{u}}
    (hS : IsTable P R H (b3FinSubsetsIn N (aleph1In N)) 𝒦 Z) (hm : Meets E 𝒦 F) (hA : A ∈ T)
    (hAs : IsStationaryIn T A) (hsort : ∀ u ∈ A, ∃ p ∈ P, (∀ η ∈ u, ZFSet.pair p η ∉ σ) ∧
      (∃ t ∈ aleph1In N, ZFSet.pair u t ∈ f ∧ ZFSet.pair p (ZFSet.pair u t) ∈ Y) ∧
        ∃ K ∈ b3FinSubsetsIn N (aleph1In N), (∀ q ∈ K, q ∉ u) ∧ ZFSet.pair p K ∈ Z) :
    ∃ F' ∈ N, ∃ 𝒦' ∈ N, F' ⊆ ZFSet.prod (aleph1In N) (aleph1In N) ∧ IsUnbounded N 𝒦' ∧
      Meets E 𝒦' F' ∧ ∃ A' ∈ T, A' ⊆ A ∧ IsStationaryIn T A' ∧ Follows F' f A' := by
  obtain ⟨p₀, hp₀, h₀⟩ := exists_place_base hX hE hY hZ hT hS hm
  obtain ⟨C, hC⟩ := isLinked_of_hasSupports hs hX.le_trans (hX.subset p₀ hp₀)
  exact places_of_linked hX hN h1T hE hY hZ hT hS h₀ hC hA hAs hsort

end TopologyByExample.Forcing.PermutedTrees
