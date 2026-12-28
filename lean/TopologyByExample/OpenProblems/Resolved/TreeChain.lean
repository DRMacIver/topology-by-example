/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TreePoset
public import TopologyByExample.Forcing.Cardinals.CountablePowers
public import TopologyByExample.Forcing.CountablyClosed.AddSubsets
public import TopologyByExample.Forcing.Square.Bound
import TopologyByExample.Forcing.NoNewReals.Chain
import TopologyByExample.Forcing.Cardinals.Unions

/-!
# Antichains of approximations

Under the continuum hypothesis every antichain of the poset of countable approximations to a tree
of subsets of `ω₁` has at most `ℵ₁` elements. There are only `ℵ₁` possibilities for the height of an
approximation together with its set of rows. Two approximations with the same height and the same
rows are compatible as soon as the partial functions which they define are compatible, and the
poset of countable partial functions has only small antichains.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

universe u

namespace TopologyByExample.OpenProblems.Resolved.LuzinTree

open Forcing

variable {M : Set ZFSet.{u}} [TransitiveModel M] {κ : ZFSet.{u}}

/-- A definable relation which assigns different elements of `B` to different elements of `A`
yields an injection. -/
theorem hasInjectionIn_of_relation {A B : ZFSet.{u}} {P : ZFSet.{u} → ZFSet.{u} → Prop}
    (hA : A ∈ M) (hB : B ∈ M) (hP : Definable2 M P) (h : ∀ x ∈ A, ∃ y ∈ B, P x y)
    (hu : ∀ x ∈ A, ∀ x' ∈ A, ∀ y ∈ B, P x y → P x' y → x = x') : HasInjectionIn M A B := by
  obtain ⟨F, hF, hf, hr⟩ := exists_selector_of_definable hA hB hP h
  refine ⟨F, hF, hf, fun x hx x' hx' y hy hxy hxy' ↦ ?_⟩
  have hfn := isFunction_of_isFunc hf
  exact hu x hx x' hx' y hy (apply_eq_of_mem hfn hxy ▸ hr x hx)
    (apply_eq_of_mem hfn hxy' ▸ hr x' hx')

/-- Two conditions with the same height and the same rows which agree on common indices are
compatible. -/
theorem compat_of_rows (hκ : κ ∈ M) (h0 : ∅ ∈ κ) {A A' δ s s' : ZFSet.{u}}
    (h : IsCond M κ A δ s) (h' : IsCond M κ A' δ s')
    (hr : ∀ a ∈ A, ∃ b ∈ A', ∀ ξ ∈ δ, ZFSet.pair a ξ ∈ s ↔ ZFSet.pair b ξ ∈ s')
    (hr' : ∀ b ∈ A', ∃ a ∈ A, ∀ ξ ∈ δ, ZFSet.pair a ξ ∈ s ↔ ZFSet.pair b ξ ∈ s')
    (ha : ∀ a ∈ A, a ∈ A' → ∀ ξ ∈ δ, ZFSet.pair a ξ ∈ s ↔ ZFSet.pair a ξ ∈ s') :
    (treePoset M κ hκ h0).Compat (tr A δ s) (tr A' δ s') := by
  have h1 (a) (hA : a ∈ A) (ξ) (hξ : ξ ∈ δ) : ZFSet.pair a ξ ∈ s ∪ s' ↔ ZFSet.pair a ξ ∈ s := by
    rw [ZFSet.mem_union]
    exact ⟨fun h2 ↦ h2.elim id fun h2 ↦ (ha a hA (h'.pair_mem h2).1 ξ hξ).mpr h2, .inl⟩
  have h2 (a) (hA : a ∈ A') (ξ) (hξ : ξ ∈ δ) :
      ZFSet.pair a ξ ∈ s ∪ s' ↔ ZFSet.pair a ξ ∈ s' := by
    rw [ZFSet.mem_union]
    exact ⟨fun h2 ↦ h2.elim (fun h2 ↦ (ha a (h.pair_mem h2).1 hA ξ hξ).mp h2) id, .inr⟩
  have hc : IsCond M κ (A ∪ A') δ (s ∪ s') := by
    refine ⟨(mem_cntSubsetsIn hκ).mpr ⟨TransitiveModel.union_mem (h.mem hκ) (h'.mem hκ),
      fun x hx ↦ (ZFSet.mem_union.mp hx).elim (fun hx ↦ h.sub hκ hx) fun hx ↦ h'.sub hκ hx,
      isCountableIn_union (h.mem hκ) (h'.mem hκ) (h.countable hκ) (h'.countable hκ)⟩,
      ZFSet.mem_union.mpr (.inl h.2.1), h.2.2.1,
      TransitiveModel.union_mem h.2.2.2.1 h'.2.2.2.1, fun z hz ↦ ?_⟩
    rcases ZFSet.mem_union.mp hz with hz | hz
    · obtain ⟨a, ha, ξ, hξ, rfl⟩ := h.2.2.2.2 z hz
      exact ⟨a, ZFSet.mem_union.mpr (.inl ha), ξ, hξ, rfl⟩
    · obtain ⟨a, ha, ξ, hξ, rfl⟩ := h'.2.2.2.2 z hz
      exact ⟨a, ZFSet.mem_union.mpr (.inr ha), ξ, hξ, rfl⟩
  refine ⟨_, (mem_P hκ h0).mpr hc, (le_iff hκ h0).mpr ⟨hc, h,
    fun x hx ↦ ZFSet.mem_union.mpr (.inl hx), fun _ hx ↦ hx, h1, fun b hb ↦ ?_⟩,
    (le_iff hκ h0).mpr ⟨hc, h', fun x hx ↦ ZFSet.mem_union.mpr (.inr hx), fun _ hx ↦ hx, h2,
      fun b hb ↦ ?_⟩⟩
  · rcases ZFSet.mem_union.mp hb with hb | hb
    · exact ⟨b, hb, .refl _ _ _⟩
    obtain ⟨a, ha, hab⟩ := hr' b hb
    exact ⟨a, ha, fun ξ hξ ↦ (h1 a ha ξ hξ).trans ((hab ξ hξ).trans (h2 b hb ξ hξ).symm)⟩
  · rcases ZFSet.mem_union.mp hb with hb | hb
    · obtain ⟨a, ha, hab⟩ := hr b hb
      exact ⟨a, ha, fun ξ hξ ↦ (h2 a ha ξ hξ).trans ((hab ξ hξ).symm.trans (h1 b hb ξ hξ).symm)⟩
    · exact ⟨b, hb, .refl _ _ _⟩

/-- The set `R` consists of the rows of `s` with indices in `A`. -/
def IsRows (M : Set ZFSet.{u}) [TransitiveModel M] (A s R : ZFSet.{u}) : Prop :=
  ∀ x ∈ cntSubsetsIn M (aleph1In M), x ∈ R ↔ ∃ a ∈ A, ∀ ξ ∈ aleph1In M, ξ ∈ x ↔ ZFSet.pair a ξ ∈ s

/-- The height and the set of rows of a condition. -/
def HasType (M : Set ZFSet.{u}) [TransitiveModel M] (p y : ZFSet.{u}) : Prop :=
  ∃ A ∈ M, ∃ δ ∈ M, ∃ s ∈ M, ∃ R ∈ M, p = tr A δ s ∧ y = ZFSet.pair δ R ∧ IsRows M A s R

/-- The partial function defined by a condition. -/
def HasChar (M : Set ZFSet.{u}) (p c : ZFSet.{u}) : Prop :=
  ∃ A ∈ M, ∃ δ ∈ M, ∃ s ∈ M, p = tr A δ s ∧ ∀ z ∈ M, z ∈ c ↔ ∃ a ∈ A, ∃ ξ ∈ δ,
    (z = ZFSet.pair (ZFSet.pair a ξ) (zfNat 1) ∧ ZFSet.pair a ξ ∈ s) ∨
    (z = ZFSet.pair (ZFSet.pair a ξ) (zfNat 0) ∧ ZFSet.pair a ξ ∉ s)

theorem definable_hasType : Definable2 M (HasType M) := by
  have h1 : aleph1In M ∈ M := aleph1In_mem
  have h2 := cntSubsetsIn_mem h1
  unfold HasType tr IsRows
  zfdef

theorem definable_hasChar : Definable2 M (HasChar M) := by
  have h1 : zfNat.{u} 1 ∈ M := TransitiveModel.trans TransitiveModel.omega_mem (zfNat_mem_omega 1)
  have h2 : zfNat.{u} 0 ∈ M := TransitiveModel.trans TransitiveModel.omega_mem (zfNat_mem_omega 0)
  unfold HasChar tr
  zfdef

/-- The row of an index is a countable set of the model. -/
theorem exists_row (hκ : κ ∈ M) {A δ s a : ZFSet.{u}} (h : IsCond M κ A δ s) (ha : a ∈ A) :
    ∃ x ∈ cntSubsetsIn M (aleph1In M), ∀ ξ, ξ ∈ x ↔ ZFSet.pair a ξ ∈ s := by
  have hs := h.2.2.2.1
  have haM := TransitiveModel.trans (h.mem hκ) ha
  have hx : ZFSet.sep (fun ξ ↦ ZFSet.pair a ξ ∈ s) δ ∈ M :=
    TransitiveModel.sep_mem_of_definable (by zfdef) h.height_mem
  refine ⟨_, (mem_cntSubsetsIn aleph1In_mem).mpr ⟨hx, fun ξ hξ ↦
    h.sub_height (ZFSet.mem_sep.mp hξ).1, isCountableIn_of_subset hx h.height_mem ZFSet.sep_subset
      (isCountableIn_of_mem_aleph1In h.2.2.1)⟩, fun ξ ↦ ?_⟩
  rw [ZFSet.mem_sep]
  exact and_iff_right_of_imp fun h' ↦ (h.pair_mem h').2

/-- Conditions of the same type have the same rows. -/
theorem rows_of_type (hκ : κ ∈ M) {A A' δ s s' R : ZFSet.{u}} (h : IsCond M κ A δ s)
    (hR : IsRows M A s R) (hR' : IsRows M A' s' R) {a : ZFSet.{u}} (ha : a ∈ A) :
    ∃ b ∈ A', ∀ ξ ∈ δ, ZFSet.pair a ξ ∈ s ↔ ZFSet.pair b ξ ∈ s' := by
  obtain ⟨x, hx, hxs⟩ := exists_row hκ h ha
  obtain ⟨b, hb, hb'⟩ := (hR' x hx).mp ((hR x hx).mpr ⟨a, ha, fun ξ _ ↦ hxs ξ⟩)
  exact ⟨b, hb, fun ξ hξ ↦ (hxs ξ).symm.trans (hb' ξ (h.sub_height hξ))⟩

/-- Every condition has a type. -/
theorem exists_type (hκ : κ ∈ M) {A δ s : ZFSet.{u}} (h : IsCond M κ A δ s) :
    ∃ y ∈ ZFSet.prod (aleph1In M) (cntSubsetsIn M (cntSubsetsIn M (aleph1In M))),
      HasType M (tr A δ s) y := by
  have h1 : aleph1In M ∈ M := aleph1In_mem
  have h2 := cntSubsetsIn_mem h1
  have hs := h.2.2.2.1
  obtain ⟨R, hR, hc, hm⟩ := NoNewReals.exists_countable_image (V := M) (A := A)
    (P := fun a x ↦ x ∈ cntSubsetsIn M (aleph1In M) ∧ ∀ ξ ∈ aleph1In M, ξ ∈ x ↔ ZFSet.pair a ξ ∈ s)
    (by zfdef) (h.mem hκ) (h.countable hκ) fun a ha ↦ by
      obtain ⟨x, hx, hxs⟩ := exists_row hκ h ha
      refine ⟨x, ⟨TransitiveModel.trans h2 hx, hx, fun ξ _ ↦ hxs ξ⟩, fun y ⟨_, hy, hys⟩ ↦ ?_⟩
      ext ξ
      have hs1 := ((mem_cntSubsetsIn h1).mp hy).2.1
      have hs2 := ((mem_cntSubsetsIn h1).mp hx).2.1
      exact ⟨fun h' ↦ (hxs ξ).mpr ((hys ξ (hs1 h')).mp h'),
        fun h' ↦ (hys ξ (hs2 h')).mpr ((hxs ξ).mp h')⟩
  refine ⟨ZFSet.pair δ R, ZFSet.pair_mem_prod.mpr ⟨h.2.2.1, (mem_cntSubsetsIn h2).mpr
    ⟨hR, fun x hx ↦ ?_, hc⟩⟩, A, h.mem hκ, δ, h.height_mem, s, hs, R, hR, rfl, rfl, fun x hx ↦ ?_⟩
  · obtain ⟨-, a, -, hx, -⟩ := (hm x).mp hx
    exact hx
  · rw [hm]
    exact ⟨fun ⟨_, a, ha, _, h'⟩ ↦ ⟨a, ha, h'⟩,
      fun ⟨a, ha, h'⟩ ↦ ⟨TransitiveModel.trans h2 hx, a, ha, hx, h'⟩⟩

/-- Every condition defines a countable partial function. -/
theorem exists_char (hκ : κ ∈ M) {A δ s : ZFSet.{u}} (h : IsCond M κ A δ s) :
    ∃ c ∈ (addOmega1Poset M κ hκ).P, HasChar M (tr A δ s) c := by
  have h1 : zfNat.{u} 1 ∈ M := TransitiveModel.trans TransitiveModel.omega_mem (zfNat_mem_omega 1)
  have h2 : zfNat.{u} 0 ∈ M := TransitiveModel.trans TransitiveModel.omega_mem (zfNat_mem_omega 0)
  have hw : zfNat.{u} 2 ∈ M := TransitiveModel.trans TransitiveModel.omega_mem (zfNat_mem_omega 2)
  have hA := h.mem hκ
  have hδ := h.height_mem
  have hs := h.2.2.2.1
  let c := ZFSet.sep (fun z ↦ ∃ a ∈ A, ∃ ξ ∈ δ,
    (z = ZFSet.pair (ZFSet.pair a ξ) (zfNat 1) ∧ ZFSet.pair a ξ ∈ s) ∨
    (z = ZFSet.pair (ZFSet.pair a ξ) (zfNat 0) ∧ ZFSet.pair a ξ ∉ s))
    (ZFSet.prod (ZFSet.prod A δ) (zfNat 2))
  have hAδ := TransitiveModel.prod_mem hA hδ
  have hc : c ∈ M := TransitiveModel.sep_mem_of_definable (by zfdef)
    (TransitiveModel.prod_mem hAδ hw)
  have h12 : zfNat.{u} 1 ∈ zfNat.{u} 2 := zfNat_mem_iff.mpr (by omega)
  have h02 : zfNat.{u} 0 ∈ zfNat.{u} 2 := zfNat_mem_iff.mpr (by omega)
  have h10 : zfNat.{u} 1 ≠ zfNat 0 := fun h ↦ absurd (zfNat_injective h) (by omega)
  have hcm (z) : z ∈ c ↔ ∃ a ∈ A, ∃ ξ ∈ δ,
      (z = ZFSet.pair (ZFSet.pair a ξ) (zfNat 1) ∧ ZFSet.pair a ξ ∈ s) ∨
      (z = ZFSet.pair (ZFSet.pair a ξ) (zfNat 0) ∧ ZFSet.pair a ξ ∉ s) := by
    refine ZFSet.mem_sep.trans (and_iff_right_of_imp ?_)
    rintro ⟨a, ha, ξ, hξ, ⟨rfl, -⟩ | ⟨rfl, -⟩⟩
    · exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨ha, hξ⟩, h12⟩
    · exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨ha, hξ⟩, h02⟩
  refine ⟨c, (mem_addOmega1Poset_P hκ).mpr ⟨hc, fun z hz ↦ ?_, ⟨fun z hz ↦ ?_, fun x y y' hy hy' ↦
    ?_⟩, isCountableIn_of_subset (dom_mem hc) hAδ (fun x hx ↦ ?_)
      (hasInjectionIn_prod_of_bounds TransitiveModel.omega_mem (isCardinalIn_alephNatIn 0)
        (fun _ h ↦ h) hA hδ (h.countable hκ) (isCountableIn_of_mem_aleph1In h.2.2.1))⟩,
    A, hA, δ, hδ, s, hs, rfl, fun z _ ↦ hcm z⟩
  · obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.sep_subset hz)
    obtain ⟨a, ha, ξ, hξ, rfl⟩ := ZFSet.mem_prod.mp hx
    exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨h.sub hκ ha, h.sub_height hξ⟩, hy⟩
  · obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.sep_subset hz)
    exact ⟨x, y, rfl⟩
  · obtain ⟨a, -, ξ, -, h3⟩ := (hcm _).mp hy
    obtain ⟨a', -, ξ', -, h4⟩ := (hcm _).mp hy'
    simp only [ZFSet.pair_inj] at h3 h4
    rcases h3 with ⟨⟨hx, rfl⟩, h3⟩ | ⟨⟨hx, rfl⟩, h3⟩ <;>
      rcases h4 with ⟨⟨hx', rfl⟩, h4⟩ | ⟨⟨hx', rfl⟩, h4⟩ <;>
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (hx.symm.trans hx')
    · rfl
    · exact (h4 h3).elim
    · exact (h3 h4).elim
    · rfl
  · obtain ⟨y, hy⟩ := mem_dom.mp hx
    exact (ZFSet.pair_mem_prod.mp (ZFSet.sep_subset hy)).1

/-- Conditions of the same type with compatible partial functions are compatible. -/
theorem compat_of_type (hκ : κ ∈ M) (h0 : ∅ ∈ κ) {p p' y c c' : ZFSet.{u}}
    (hp : p ∈ (treePoset M κ hκ h0).P) (hp' : p' ∈ (treePoset M κ hκ h0).P)
    (hy : HasType M p y) (hy' : HasType M p' y) (hc : HasChar M p c) (hc' : HasChar M p' c')
    (h : (addOmega1Poset M κ hκ).Compat c c') : (treePoset M κ hκ h0).Compat p p' := by
  obtain ⟨A, -, δ, -, s, -, R, -, rfl, rfl, hR⟩ := hy
  obtain ⟨A', -, δ', -, s', -, R', -, rfl, he, hR'⟩ := hy'
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
  obtain ⟨B, -, η, -, t, -, he, hc⟩ := hc
  obtain ⟨rfl, rfl, rfl⟩ := tr_inj.mp he
  obtain ⟨B, -, η, -, t, -, he, hc'⟩ := hc'
  obtain ⟨rfl, rfl, rfl⟩ := tr_inj.mp he
  have h1 := (mem_P hκ h0).mp hp
  have h2 := (mem_P hκ h0).mp hp'
  obtain ⟨r, hr, hrc, hrc'⟩ := h
  have hf := ((mem_addOmega1Poset_P hκ).mp hr).2.2.1
  have hsub := ((addOmega1Poset_le_iff hκ).mp hrc).2.2
  have hsub' := ((addOmega1Poset_le_iff hκ).mp hrc').2.2
  have h10 : zfNat.{u} 1 ≠ zfNat 0 := fun h ↦ absurd (zfNat_injective h) (by omega)
  refine compat_of_rows hκ h0 h1 h2 (fun a ha ↦ rows_of_type hκ h1 hR hR' ha) (fun b hb ↦ ?_)
    fun a ha ha' ξ hξ ↦ ?_
  · obtain ⟨a, ha, hab⟩ := rows_of_type hκ h2 hR' hR hb
    exact ⟨a, ha, fun ξ hξ ↦ (hab ξ hξ).symm⟩
  · have hm (i : ℕ) : ZFSet.pair (ZFSet.pair a ξ) (zfNat i) ∈ M :=
      TransitiveModel.pair_mem (TransitiveModel.pair_mem (TransitiveModel.trans (h1.mem hκ) ha)
        (TransitiveModel.trans h1.height_mem hξ))
        (TransitiveModel.trans TransitiveModel.omega_mem (zfNat_mem_omega i))
    by_contra hne
    rcases not_iff.mp hne |>.symm |> fun h ↦ (em (ZFSet.pair a ξ ∈ s)) with hs | hs
    · have hs' : ZFSet.pair a ξ ∉ s' := fun h ↦ hne ⟨fun _ ↦ h, fun _ ↦ hs⟩
      exact h10 (hf.2 _ _ _ (hsub ((hc _ (hm 1)).mpr ⟨a, ha, ξ, hξ, .inl ⟨rfl, hs⟩⟩))
        (hsub' ((hc' _ (hm 0)).mpr ⟨a, ha', ξ, hξ, .inr ⟨rfl, hs'⟩⟩)))
    · have hs' : ZFSet.pair a ξ ∈ s' := by_contra fun h ↦ hne ⟨fun h' ↦ (hs h').elim,
        fun h' ↦ (h h').elim⟩
      exact h10 (hf.2 _ _ _ (hsub' ((hc' _ (hm 1)).mpr ⟨a, ha', ξ, hξ, .inl ⟨rfl, hs'⟩⟩))
        (hsub ((hc _ (hm 0)).mpr ⟨a, ha, ξ, hξ, .inr ⟨rfl, hs⟩⟩)))

/-- An antichain of conditions of the same type has at most `ℵ₁` elements. -/
theorem class_small (hCH : CHIn M) (hκ : κ ∈ M) (h0 : ∅ ∈ κ) {C y : ZFSet.{u}} (hC : C ∈ M)
    (ha : (treePoset M κ hκ h0).IsAntichain C) (hy : ∀ p ∈ C, HasType M p y) :
    HasInjectionIn M C (aleph1In M) := by
  have hQ := (addOmega1Poset M κ hκ).P_mem
  have hchar := definable_hasChar (M := M)
  let D := ZFSet.sep (fun c ↦ ∃ p ∈ C, HasChar M p c) (addOmega1Poset M κ hκ).P
  have hD : D ∈ M := TransitiveModel.sep_mem_of_definable (by zfdef [hchar]) hQ
  have key (p) (hp : p ∈ C) (p') (hp' : p' ∈ C) (c c') (hc : HasChar M p c) (hc' : HasChar M p' c')
      (h : (addOmega1Poset M κ hκ).Compat c c') : p = p' := by
    by_contra hne
    exact ha.2 p hp p' hp' hne
      (compat_of_type hκ h0 (ha.1 hp) (ha.1 hp') (hy p hp) (hy p' hp') hc hc' h)
  refine hasInjectionIn_trans hC hD aleph1In_mem (hasInjectionIn_of_relation hC hD hchar
    (fun p hp ↦ ?_) fun p hp p' hp' c hc h h' ↦ key p hp p' hp' c c h h' ?_)
    (addOmega1Poset_aleph2_cc_of_ch hCH hκ D hD ⟨ZFSet.sep_subset, fun c hc c' hc' hne h ↦ ?_⟩)
  · obtain ⟨A, δ, s, rfl, h⟩ := exists_of_mem_P hκ h0 (ha.1 hp)
    obtain ⟨c, hc, h'⟩ := exists_char hκ h
    exact ⟨c, ZFSet.mem_sep.mpr ⟨hc, _, hp, h'⟩, h'⟩
  · have hc := (ZFSet.mem_sep.mp hc).1
    exact ⟨c, hc, .refl hc, .refl hc⟩
  · obtain ⟨hcP, p, hp, hpc⟩ := ZFSet.mem_sep.mp hc
    obtain ⟨hcP', p', hp', hpc'⟩ := ZFSet.mem_sep.mp hc'
    obtain rfl := key p hp p' hp' c c' hpc hpc' h
    obtain ⟨A, -, δ, -, s, -, rfl, h1⟩ := hpc
    obtain ⟨B, -, η, -, t, -, he, h2⟩ := hpc'
    obtain ⟨rfl, rfl, rfl⟩ := tr_inj.mp he
    refine hne (ZFSet.ext fun z ↦ ⟨fun hz ↦ ?_, fun hz ↦ ?_⟩)
    · have hzM := TransitiveModel.trans (TransitiveModel.trans hQ hcP) hz
      exact (h2 z hzM).mpr ((h1 z hzM).mp hz)
    · have hzM := TransitiveModel.trans (TransitiveModel.trans hQ hcP') hz
      exact (h1 z hzM).mpr ((h2 z hzM).mp hz)

/-- Under the continuum hypothesis all antichains of the poset of approximations have at most
`ℵ₁` elements. -/
theorem hasAleph2CC_treePoset (hCH : CHIn M) (hκ : κ ∈ M) (h0 : ∅ ∈ κ) :
    HasAleph2CC M (treePoset M κ hκ h0) := by
  intro C hC ha
  have h1 : aleph1In M ∈ M := aleph1In_mem
  have h2 := cntSubsetsIn_mem h1
  have h3 := cntSubsetsIn_mem h2
  have hY := TransitiveModel.prod_mem h1 h3
  have hw : ZFSet.omega ⊆ aleph1In M := omega_subset_aleph1In
  have hYi : HasInjectionIn M (ZFSet.prod (aleph1In M)
      (cntSubsetsIn M (cntSubsetsIn M (aleph1In M)))) (aleph1In M) :=
    hasInjectionIn_prod_of_bounds h1 isCardinalIn_aleph1In hw h1 h3 (hasInjectionIn_refl h1)
      (oca_ch_cntSubsets_inj hCH h2 (oca_ch_cntSubsets_aleph1_inj hCH))
  have hty := definable_hasType (M := M)
  obtain ⟨F, hF, hf, hFm⟩ := exists_selector_of_definable (M := M) hY
    (TransitiveModel.powersetIn_mem hC) (P := fun y b ↦ ∀ p ∈ C, p ∈ b ↔ HasType M p y)
    (by zfdef [hty]) fun y hy ↦ by
      have hyM := TransitiveModel.trans hY hy
      refine ⟨ZFSet.sep (fun p ↦ HasType M p y) C, (TransitiveModel.mem_powersetIn hC).mpr
        ⟨TransitiveModel.sep_mem_of_definable (by zfdef [hty]) hC, ZFSet.sep_subset⟩,
        fun p hp ↦ ?_⟩
      rw [ZFSet.mem_sep]
      exact and_iff_right hp
  have hsub (y) (hy : y ∈ ZFSet.prod (aleph1In M) (cntSubsetsIn M (cntSubsetsIn M (aleph1In M)))) :
      apply F y ∈ M ∧ apply F y ⊆ C :=
    (TransitiveModel.mem_powersetIn hC).mp (apply_mem_codomain hf hy)
  refine hasInjectionIn_trans hC (TransitiveModel.sUnion_mem (ran_mem hF)) h1
    (hasInjectionIn_of_subset hC fun p hp ↦ ?_)
    (hasInjectionIn_sUnion_of_indexed_card h1 isCardinalIn_aleph1In hw hY hYi hF
      (isFunction_of_isFunc hf) (dom_eq_of_isFunc hf) fun y hy ↦
        class_small hCH hκ h0 (hsub y hy).1 ⟨fun p hp ↦ ha.1 ((hsub y hy).2 hp),
          fun p hp q hq ↦ ha.2 p ((hsub y hy).2 hp) q ((hsub y hy).2 hq)⟩
          fun p hp ↦ (hFm y hy p ((hsub y hy).2 hp)).mp hp)
  obtain ⟨A, δ, s, rfl, h⟩ := exists_of_mem_P hκ h0 (ha.1 hp)
  obtain ⟨y, hy, h'⟩ := exists_type hκ h
  exact ZFSet.mem_sUnion.mpr ⟨apply F y, mem_ran.mpr ⟨y, pair_apply_mem (isFunction_of_isFunc hf)
    ((dom_eq_of_isFunc hf).symm ▸ hy)⟩, (hFm y hy _ hp).mpr h'⟩

end TopologyByExample.OpenProblems.Resolved.LuzinTree
