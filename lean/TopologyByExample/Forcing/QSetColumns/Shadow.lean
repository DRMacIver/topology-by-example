/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.QSetIteration.Step
public import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Shadows of new sets

Let `d` give a set `d.Z` of parameters and the finite sets `d.F` which define neighbourhoods of
them. A code `C` consists of triples `(m, (k, O))` with `k ∈ ω` and `O ∈ d.F`. Its section at a
colour `k` and a parameter `z` is the set of all `m` such that some triple `(m, (k, O))` in `C` has
`O` disjoint from `z`.

A set `A` has a shadow in a model `W` if some code in `W` has this property: each set in `W`
which is disjoint from `A` is disjoint from a section of the code which contains `A`. A model has
shadows in `W` if all its subsets of countable ground-model sets do. This relation between models
is transitive.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

/-- The element `m` belongs to the section of the code `C` at the colour `k` and the parameter
`z`. -/
@[expose] def Near (d : EscapeData.{u}) (C k z m : ZFSet.{u}) : Prop :=
  ∃ O ∈ d.F, ZFSet.pair m (ZFSet.pair k O) ∈ C ∧ Avoids O z

/-- The code `C`, with colours in `Q`, casts a shadow of the subset `A` of `J` for the
model `W`. -/
@[expose] def IsShadow (d : EscapeData.{u}) (W : Set ZFSet.{u}) (Q J A C : ZFSet.{u}) : Prop :=
  ∀ X ∈ W, X ⊆ J → (∀ m ∈ X, m ∉ A) → ∃ k ∈ Q, ∃ z ∈ d.Z,
    (∀ m ∈ A, Near d C k z m) ∧ ∀ m ∈ X, ¬ Near d C k z m

/-- Every set in `N` contained in a countable set of `M` has a shadow in `W`. -/
@[expose] def HasShadows (d : EscapeData.{u}) (M W N : Set ZFSet.{u}) : Prop :=
  ∀ J ∈ M, IsCountableIn M J → ∀ A ∈ N, A ⊆ J → ∃ C ∈ W, IsShadow d W ZFSet.omega J A C

variable {d : EscapeData.{u}} {M W N N' : Set ZFSet.{u}}

/-- A definable ternary relation on sets of a model gives a set of triples in the model. -/
theorem exists_triples [TransitiveModel W] {J Q F : ZFSet.{u}} (hJ : J ∈ W) (hQ : Q ∈ W)
    (hF : F ∈ W) {P : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop} (hP : Definable3 W P) :
    ∃ C ∈ W, C ⊆ ZFSet.prod J (ZFSet.prod Q F) ∧
      ∀ m k O, ZFSet.pair m (ZFSet.pair k O) ∈ C ↔ m ∈ J ∧ k ∈ Q ∧ O ∈ F ∧ P m k O := by
  have hD : Definable1 W (fun x ↦ ∃ m ∈ J, ∃ k ∈ Q, ∃ O ∈ F,
      x = ZFSet.pair m (ZFSet.pair k O) ∧ P m k O) := by zfdef [hP]
  refine ⟨_, sep_mem_of_definable hD (prod_mem hJ (prod_mem hQ hF)), ZFSet.sep_subset,
    fun m k O ↦ ?_⟩
  rw [ZFSet.mem_sep]
  constructor
  · rintro ⟨-, m', hm, k', hk, O', hO, he, h⟩
    obtain ⟨rfl, h₂⟩ := ZFSet.pair_inj.mp he
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h₂
    exact ⟨hm, hk, hO, h⟩
  · intro ⟨hm, hk, hO, h⟩
    exact ⟨ZFSet.pair_mem_prod.mpr ⟨hm, ZFSet.pair_mem_prod.mpr ⟨hk, hO⟩⟩, m, hm, k, hk, O, hO,
      rfl, h⟩

/-- The colours of a shadow may come from any countable set. -/
theorem IsShadow.reindex [TransitiveModel W] (hF : d.F ∈ W) {Q J A C : ZFSet.{u}} (hJ : J ∈ W)
    (hQ : Q ∈ W) (hQc : IsCountableIn W Q) (hAJ : A ⊆ J) (hC : C ∈ W) (h : IsShadow d W Q J A C) :
    ∃ C' ∈ W, IsShadow d W ZFSet.omega J A C' := by
  obtain ⟨i, hi, hif, hii⟩ := hQc
  obtain ⟨C', hC', -, hm⟩ := exists_triples (P := fun m n O ↦ ∃ k ∈ Q, ZFSet.pair k n ∈ i ∧
    ZFSet.pair m (ZFSet.pair k O) ∈ C) hJ (omega_mem (M := W)) hF (by zfdef)
  refine ⟨C', hC', fun X hX hXJ hXA ↦ ?_⟩
  obtain ⟨k, hk, z, hz, h1, h2⟩ := h X hX hXJ hXA
  obtain ⟨n, hn, -⟩ := hif.2 k hk
  have hnω := (ZFSet.pair_mem_prod.mp (hif.1 hn)).2
  refine ⟨n, hnω, z, hz, fun m hmA ↦ ?_, fun m hmX hnear ↦ h2 m hmX ?_⟩
  · obtain ⟨O, hO, hOC, hOz⟩ := h1 m hmA
    exact ⟨O, hO, (hm m n O).mpr ⟨hAJ hmA, hnω, hO, k, hk, hn, hOC⟩, hOz⟩
  · obtain ⟨O, hO, hOC, hOz⟩ := hnear
    obtain ⟨-, -, -, k', hk', hk'n, h⟩ := (hm m n O).mp hOC
    obtain rfl := hii k' hk' k hk n hnω hk'n hn
    exact ⟨O, hO, h, hOz⟩

/-- A model has shadows in itself. -/
theorem hasShadows_self [TransitiveModel W] (hMW : M ⊆ W) (hF : d.F ∈ W) (h0 : ∅ ∈ d.Z)
    (h0F : ∅ ∈ d.F) : HasShadows d M W W := by
  intro J hJ _ A hA hAJ
  obtain ⟨C, hC, -, hm⟩ := exists_triples (P := fun m _ _ ↦ m ∈ A) (hMW hJ) (omega_mem (M := W)) hF
    (by zfdef)
  refine ⟨C, hC, fun X _ _ hXA ↦ ⟨∅, zfNat_mem_omega 0, ∅, h0, fun m hmA ↦ ?_, ?_⟩⟩
  · exact ⟨∅, h0F, (hm _ _ _).mpr ⟨hAJ hmA, zfNat_mem_omega 0, h0F, hmA⟩,
      fun n hn ↦ (ZFSet.notMem_empty n hn).elim⟩
  · rintro m hmX ⟨O, -, hO, -⟩
    exact hXA m hmX ((hm _ _ _).mp hO).2.2.2

/-- Shadows are kept when no subsets of countable ground-model sets are added. -/
theorem HasShadows.of_no_new (h : HasShadows d M W N)
    (hN : ∀ J ∈ M, IsCountableIn M J → ∀ A ∈ N', A ⊆ J → A ∈ N) : HasShadows d M W N' :=
  fun J hJ hJc A hA hAJ ↦ h J hJ hJc A (hN J hJ hJc A hA hAJ) hAJ

/-- If `N` has shadows in `W` and `N'` has shadows in `N`, then `N'` has shadows in `W`. -/
theorem HasShadows.trans [TransitiveModel M] [TransitiveModel W] [TransitiveModel N] (hMW : M ⊆ W)
    (hWN : W ⊆ N) (hd : d.In M) (hFc : IsCountableIn M d.F) {j : ZFSet.{u}} (hj : j ∈ M)
    (hJ : IsJoin d j) (h : HasShadows d M W N) (h' : HasShadows d M N N') :
    HasShadows d M W N' := by
  intro J hJM hJc A hA hAJ
  have hω : ZFSet.omega.{u} ∈ M := omega_mem
  have hωF := prod_mem hω hd.F
  have hJ'M := prod_mem hJM hωF
  obtain ⟨C, hC, hCs⟩ := h' J hJM hJc A hA hAJ
  have hCJ : ZFSet.sep (· ∈ C) (ZFSet.prod J (ZFSet.prod ZFSet.omega d.F)) ∈ N :=
    sep_mem_of_definable (by zfdef) (hWN (hMW hJ'M))
  obtain ⟨C₁, hC₁, hCs₁⟩ := h _ hJ'M (isCountableIn_prod hJM hωF hJc
    (isCountableIn_prod hω hd.F isCountableIn_omega hFc)) _ hCJ ZFSet.sep_subset
  have hFW := hMW hd.F
  have hZW := hMW hd.Z
  have hjW := hMW hj
  have hωW : ZFSet.omega.{u} ∈ W := omega_mem
  -- The colours of the composite code are pairs.
  obtain ⟨C₂, hC₂, -, hm⟩ := exists_triples (J := J) (Q := ZFSet.prod ZFSet.omega ZFSet.omega)
    (P := fun m a V ↦ ∃ k ∈ ZFSet.omega, ∃ l ∈ ZFSet.omega, a = ZFSet.pair k l ∧
      ∃ O ∈ d.F, ∃ U ∈ d.F, ZFSet.pair (ZFSet.pair m (ZFSet.pair k O)) (ZFSet.pair l U) ∈ C₁ ∧
        ∀ y ∈ d.Z, ∀ z ∈ d.Z, ∀ w ∈ d.Z, ZFSet.pair (ZFSet.pair y z) w ∈ j →
          (∀ n ∈ V, n ∉ w) → (∀ n ∈ O, n ∉ y) ∧ ∀ n ∈ U, n ∉ z)
    (hMW hJM) (prod_mem hωW hωW) hFW (by zfdef)
  refine IsShadow.reindex hFW (hMW hJM) (prod_mem hωW hωW)
    (isCountableIn_prod hωW hωW isCountableIn_omega isCountableIn_omega) hAJ hC₂
      fun X hX hXJ hXA ↦ ?_
  obtain ⟨k, hk, z, hz, h1, h2⟩ := hCs X (hWN hX) hXJ hXA
  have hzW := TransitiveModel.trans hZW hz
  have hD : Definable1 W (fun x ↦ ∃ m ∈ X, ∃ O ∈ d.F, x = ZFSet.pair m (ZFSet.pair k O) ∧
      ∀ n ∈ O, n ∉ z) := by
    have hkW := TransitiveModel.trans hωW hk
    zfdef
  obtain ⟨l, hl, z', hz', h3, h4⟩ := hCs₁ _ (sep_mem_of_definable hD (hMW hJ'M))
    ZFSet.sep_subset fun x hx hxC ↦ by
      obtain ⟨-, m, hmX, O, hO, rfl, hav⟩ := ZFSet.mem_sep.mp hx
      exact h2 m hmX ⟨O, hO, (ZFSet.mem_sep.mp hxC).2, hav⟩
  obtain ⟨w, hw, -⟩ := hJ.func.2 _ (ZFSet.pair_mem_prod.mpr ⟨hz, hz'⟩)
  have hwZ := (ZFSet.pair_mem_prod.mp (hJ.func.1 hw)).2
  refine ⟨_, ZFSet.pair_mem_prod.mpr ⟨hk, hl⟩, w, hwZ, fun m hmA ↦ ?_, fun m hmX hnear ↦ ?_⟩
  · obtain ⟨O, hO, hOC, hOz⟩ := h1 m hmA
    obtain ⟨U, hU, hUC, hUz⟩ := h3 (ZFSet.pair m (ZFSet.pair k O)) (ZFSet.mem_sep.mpr
      ⟨ZFSet.pair_mem_prod.mpr ⟨hAJ hmA, ZFSet.pair_mem_prod.mpr ⟨hk, hO⟩⟩, hOC⟩)
    obtain ⟨V, hV, hVw, hVr⟩ := hJ.refine z z' w hw O hO U hU hOz hUz
    exact ⟨V, hV, (hm _ _ _).mpr ⟨hAJ hmA, ZFSet.pair_mem_prod.mpr ⟨hk, hl⟩, hV, k, hk, l, hl, rfl,
      O, hO, U, hU, hUC, fun y _ z _ w _ ↦ hVr y z w⟩, hVw⟩
  · obtain ⟨V, hV, hVC, hVw⟩ := hnear
    obtain ⟨hmJ, -, -, k', -, l', -, he, O, hO, U, hU, hUC, hr⟩ := (hm _ _ _).mp hVC
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    obtain ⟨hOz, hUz⟩ := hr z hz z' hz' w hwZ hw hVw
    exact h4 _ (ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hmJ, ZFSet.pair_mem_prod.mpr ⟨hk, hO⟩⟩,
      m, hmX, O, hO, rfl, hOz⟩) ⟨U, hU, hUC, hUz⟩

end TopologyByExample.Forcing
