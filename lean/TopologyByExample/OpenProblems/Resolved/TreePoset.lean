/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Forcing.Cardinals.AlephOne
public import TopologyByExample.Forcing.Cardinals.CountableSubsets
public import TopologyByExample.Forcing.Cardinals.Unions
public import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Countable approximations to a tree of subsets of `ω₁`

A condition consists of a countable set `A` of indices below `κ`, a countable height `δ`, and a
subset `s` of `A × δ`, whose rows are initial parts of generic subsets of `ω₁`. An extension of
the condition may add indices, but the row of each new index agrees below `δ` with the row of an
old index. The generic subsets therefore have only countably many initial parts of each height.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.OpenProblems.Resolved.LuzinTree

open Forcing

/-- The triple of the set `A` of indices, the height `δ` and the set `s` of positions. -/
def tr (A δ s : ZFSet.{u}) : ZFSet.{u} := ZFSet.pair (ZFSet.pair A δ) s

theorem tr_inj {A δ s A' δ' s' : ZFSet.{u}} :
    tr A δ s = tr A' δ' s' ↔ A = A' ∧ δ = δ' ∧ s = s' := by
  rw [tr, tr, ZFSet.pair_inj, ZFSet.pair_inj, and_assoc]

/-- The rows of `a` and `b` in `s` agree below `δ`. -/
def Agr (s δ a b : ZFSet.{u}) : Prop := ∀ ξ ∈ δ, ZFSet.pair a ξ ∈ s ↔ ZFSet.pair b ξ ∈ s

theorem Agr.symm {s δ a b : ZFSet.{u}} (h : Agr s δ a b) : Agr s δ b a := fun ξ hξ ↦ (h ξ hξ).symm

theorem Agr.trans {s δ a b c : ZFSet.{u}} (h : Agr s δ a b) (h' : Agr s δ b c) : Agr s δ a c :=
  fun ξ hξ ↦ (h ξ hξ).trans (h' ξ hξ)

theorem Agr.refl (s δ a : ZFSet.{u}) : Agr s δ a a := fun _ _ ↦ Iff.rfl

theorem Agr.mono {s δ η a b : ZFSet.{u}} (h : Agr s δ a b) (hη : η ⊆ δ) : Agr s η a b :=
  fun ξ hξ ↦ h ξ (hη hξ)

/-- The first condition extends the second one. -/
def Ext (A δ s A' δ' s' : ZFSet.{u}) : Prop :=
  A' ⊆ A ∧ δ' ⊆ δ ∧ (∀ a ∈ A', ∀ ξ ∈ δ', ZFSet.pair a ξ ∈ s ↔ ZFSet.pair a ξ ∈ s') ∧
    ∀ b ∈ A, ∃ a ∈ A', Agr s δ' a b

theorem Ext.refl (A δ s : ZFSet.{u}) : Ext A δ s A δ s :=
  ⟨fun _ h ↦ h, fun _ h ↦ h, fun _ _ _ _ ↦ Iff.rfl, fun b hb ↦ ⟨b, hb, .refl _ _ _⟩⟩

theorem Ext.trans {A δ s A' δ' s' A'' δ'' s'' : ZFSet.{u}} (h : Ext A δ s A' δ' s')
    (h' : Ext A' δ' s' A'' δ'' s'') : Ext A δ s A'' δ'' s'' := by
  refine ⟨fun _ hx ↦ h.1 (h'.1 hx), fun _ hx ↦ h.2.1 (h'.2.1 hx), fun a ha ξ hξ ↦
    (h.2.2.1 a (h'.1 ha) ξ (h'.2.1 hξ)).trans (h'.2.2.1 a ha ξ hξ), fun b hb ↦ ?_⟩
  obtain ⟨a, ha, hab⟩ := h.2.2.2 b hb
  obtain ⟨c, hc, hca⟩ := h'.2.2.2 a ha
  refine ⟨c, hc, .trans (fun ξ hξ ↦ ?_) (hab.mono h'.2.1)⟩
  rw [h.2.2.1 c (h'.1 hc) ξ (h'.2.1 hξ), h.2.2.1 a ha ξ (h'.2.1 hξ)]
  exact hca ξ hξ

variable {M : Set ZFSet.{u}} [TransitiveModel M] {κ : ZFSet.{u}}

/-- The conditions as a definable class. -/
def IsCond (M : Set ZFSet.{u}) [TransitiveModel M] (κ A δ s : ZFSet.{u}) : Prop :=
  A ∈ cntSubsetsIn M κ ∧ ∅ ∈ A ∧ δ ∈ aleph1In M ∧ s ∈ M ∧
    ∀ z ∈ s, ∃ a ∈ A, ∃ ξ ∈ δ, z = ZFSet.pair a ξ

/-- The set of all conditions. -/
def conds (M : Set ZFSet.{u}) [TransitiveModel M] (κ : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun p ↦ ∃ A ∈ M, ∃ δ ∈ M, ∃ s ∈ M, p = tr A δ s ∧ IsCond M κ A δ s)
    (ZFSet.prod (ZFSet.prod (cntSubsetsIn M κ) (aleph1In M))
      (TransitiveModel.powersetIn M (ZFSet.prod κ (aleph1In M))))

theorem definable_isCond (hκ : κ ∈ M) : Definable3 M (IsCond M κ) := by
  have h1 : aleph1In M ∈ M := aleph1In_mem
  have h2 := cntSubsetsIn_mem hκ
  have h : Definable3 M (fun A δ s ↦ A ∈ cntSubsetsIn M κ ∧ ∅ ∈ A ∧ δ ∈ aleph1In M ∧
      (∃ x ∈ M, x = s) ∧ ∀ z ∈ s, ∃ a ∈ A, ∃ ξ ∈ δ, z = ZFSet.pair a ξ) := by zfdef
  exact h.of_iff fun ρ hρ ↦ by simp [IsCond, hρ 2]

theorem IsCond.sub {A δ s : ZFSet.{u}} (hκ : κ ∈ M) (h : IsCond M κ A δ s) : A ⊆ κ :=
  ((mem_cntSubsetsIn hκ).mp h.1).2.1

theorem IsCond.mem {A δ s : ZFSet.{u}} (hκ : κ ∈ M) (h : IsCond M κ A δ s) : A ∈ M :=
  ((mem_cntSubsetsIn hκ).mp h.1).1

theorem IsCond.countable {A δ s : ZFSet.{u}} (hκ : κ ∈ M) (h : IsCond M κ A δ s) :
    IsCountableIn M A := ((mem_cntSubsetsIn hκ).mp h.1).2.2

theorem IsCond.height_mem {A δ s : ZFSet.{u}} (h : IsCond M κ A δ s) : δ ∈ M :=
  TransitiveModel.trans aleph1In_mem h.2.2.1

theorem IsCond.sub_height {A δ s : ZFSet.{u}} (h : IsCond M κ A δ s) : δ ⊆ aleph1In M :=
  isOrdinal_aleph1In.isTransitive _ h.2.2.1

theorem IsCond.pair_mem {A δ s a ξ : ZFSet.{u}} (h : IsCond M κ A δ s) (hz : ZFSet.pair a ξ ∈ s) :
    a ∈ A ∧ ξ ∈ δ := by
  obtain ⟨b, hb, η, hη, he⟩ := h.2.2.2.2 _ hz
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
  exact ⟨hb, hη⟩

theorem conds_mem (hκ : κ ∈ M) : conds M κ ∈ M := by
  refine TransitiveModel.sep_mem_of_definable ?_ (TransitiveModel.prod_mem
    (TransitiveModel.prod_mem (cntSubsetsIn_mem hκ) aleph1In_mem)
    (TransitiveModel.powersetIn_mem (TransitiveModel.prod_mem hκ aleph1In_mem)))
  unfold tr
  zfdef [definable_isCond hκ]

theorem tr_mem_conds (hκ : κ ∈ M) {A δ s : ZFSet.{u}} :
    tr A δ s ∈ conds M κ ↔ IsCond M κ A δ s := by
  rw [conds, ZFSet.mem_sep]
  constructor
  · rintro ⟨-, A', -, δ', -, s', -, he, h⟩
    obtain ⟨rfl, rfl, rfl⟩ := tr_inj.mp he
    exact h
  · intro h
    refine ⟨ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨h.1, h.2.2.1⟩,
      (TransitiveModel.mem_powersetIn (TransitiveModel.prod_mem hκ aleph1In_mem)).mpr
        ⟨h.2.2.2.1, fun z hz ↦ ?_⟩⟩, A, h.mem hκ, δ, h.height_mem, s, h.2.2.2.1, rfl, h⟩
    obtain ⟨a, ha, ξ, hξ, rfl⟩ := h.2.2.2.2 z hz
    exact ZFSet.pair_mem_prod.mpr ⟨h.sub hκ ha, h.sub_height hξ⟩

theorem exists_of_mem_conds {p : ZFSet.{u}} (hp : p ∈ conds M κ) :
    ∃ A δ s, p = tr A δ s ∧ IsCond M κ A δ s := by
  obtain ⟨-, A, -, δ, -, s, -, he, h⟩ := ZFSet.mem_sep.mp hp
  exact ⟨A, δ, s, he, h⟩

/-- The extension relation between conditions. -/
def ExtPair (M : Set ZFSet.{u}) (z : ZFSet.{u}) : Prop :=
  ∃ A ∈ M, ∃ δ ∈ M, ∃ s ∈ M, ∃ A' ∈ M, ∃ δ' ∈ M, ∃ s' ∈ M,
    z = ZFSet.pair (tr A δ s) (tr A' δ' s') ∧ Ext A δ s A' δ' s'

theorem definable_extPair : Definable1 M (ExtPair M) := by
  unfold ExtPair tr Ext Agr
  zfdef

theorem extPair_iff {A δ s A' δ' s' : ZFSet.{u}} (hκ : κ ∈ M) (h : IsCond M κ A δ s)
    (h' : IsCond M κ A' δ' s') :
    ExtPair M (ZFSet.pair (tr A δ s) (tr A' δ' s')) ↔ Ext A δ s A' δ' s' := by
  constructor
  · rintro ⟨B, -, η, -, t, -, B', -, η', -, t', -, he, hE⟩
    obtain ⟨h1, h2⟩ := ZFSet.pair_inj.mp he
    obtain ⟨rfl, rfl, rfl⟩ := tr_inj.mp h1
    obtain ⟨rfl, rfl, rfl⟩ := tr_inj.mp h2
    exact hE
  · exact fun hE ↦ ⟨A, h.mem hκ, δ, h.height_mem, s, h.2.2.2.1, A', h'.mem hκ, δ', h'.height_mem,
      s', h'.2.2.2.1, rfl, hE⟩

/-- The set of the extension relation. -/
def leSet (M : Set ZFSet.{u}) [TransitiveModel M] (κ : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (ExtPair M) (ZFSet.prod (conds M κ) (conds M κ))

theorem mem_leSet {A δ s A' δ' s' : ZFSet.{u}} (hκ : κ ∈ M) :
    ZFSet.pair (tr A δ s) (tr A' δ' s') ∈ leSet M κ ↔
      IsCond M κ A δ s ∧ IsCond M κ A' δ' s' ∧ Ext A δ s A' δ' s' := by
  rw [leSet, ZFSet.mem_sep, ZFSet.pair_mem_prod, tr_mem_conds hκ, tr_mem_conds hκ, and_assoc]
  exact and_congr_right fun h ↦ and_congr_right fun h' ↦ extPair_iff hκ h h'

theorem isCond_top (hκ : κ ∈ M) (h0 : ∅ ∈ κ) : IsCond M κ {∅} ∅ ∅ := by
  have he := TransitiveModel.empty_mem M
  exact ⟨(mem_cntSubsetsIn hκ).mpr ⟨TransitiveModel.singleton_mem he,
    fun _ hx ↦ ZFSet.mem_singleton.mp hx ▸ h0, isCountableIn_singleton he⟩,
    ZFSet.mem_singleton.mpr rfl, omega_subset_aleph1In ZFSet.omega_zero, he,
    fun z hz ↦ (ZFSet.notMem_empty z hz).elim⟩

theorem ext_top {A δ s : ZFSet.{u}} (h : IsCond M κ A δ s) : Ext A δ s {∅} ∅ ∅ :=
  ⟨fun _ hx ↦ ZFSet.mem_singleton.mp hx ▸ h.2.1, fun x hx ↦ (ZFSet.notMem_empty x hx).elim,
    fun _ _ x hx ↦ (ZFSet.notMem_empty x hx).elim,
    fun _ _ ↦ ⟨∅, ZFSet.mem_singleton.mpr rfl, fun x hx ↦ (ZFSet.notMem_empty x hx).elim⟩⟩

/-- The forcing poset of countable approximations to a tree of subsets of `ω₁`. -/
def treePoset (M : Set ZFSet.{u}) [TransitiveModel M] (κ : ZFSet.{u}) (hκ : κ ∈ M) (h0 : ∅ ∈ κ) :
    ForcingPoset M where
  P := conds M κ
  le := leSet M κ
  one := tr {∅} ∅ ∅
  P_mem := conds_mem hκ
  le_mem := TransitiveModel.sep_mem_of_definable definable_extPair
    (TransitiveModel.prod_mem (conds_mem hκ) (conds_mem hκ))
  one_mem := TransitiveModel.trans (conds_mem hκ) ((tr_mem_conds hκ).mpr (isCond_top hκ h0))
  one_mem_P := (tr_mem_conds hκ).mpr (isCond_top hκ h0)
  le_subset := ZFSet.sep_subset
  le_refl p hp := by
    obtain ⟨A, δ, s, rfl, h⟩ := exists_of_mem_conds hp
    exact (mem_leSet hκ).mpr ⟨h, h, .refl _ _ _⟩
  le_trans p q r hpq hqr := by
    have hp := ZFSet.pair_mem_prod.mp (ZFSet.sep_subset hpq)
    have hq := ZFSet.pair_mem_prod.mp (ZFSet.sep_subset hqr)
    obtain ⟨A, δ, s, rfl, h⟩ := exists_of_mem_conds hp.1
    obtain ⟨A', δ', s', rfl, h'⟩ := exists_of_mem_conds hp.2
    obtain ⟨A'', δ'', s'', rfl, h''⟩ := exists_of_mem_conds hq.2
    exact (mem_leSet hκ).mpr ⟨h, h'', ((mem_leSet hκ).mp hpq).2.2.trans ((mem_leSet hκ).mp hqr).2.2⟩
  le_one p hp := by
    obtain ⟨A, δ, s, rfl, h⟩ := exists_of_mem_conds hp
    exact (mem_leSet hκ).mpr ⟨h, isCond_top hκ h0, ext_top h⟩

theorem mem_P (hκ : κ ∈ M) (h0 : ∅ ∈ κ) {A δ s : ZFSet.{u}} :
    tr A δ s ∈ (treePoset M κ hκ h0).P ↔ IsCond M κ A δ s := tr_mem_conds hκ

theorem exists_of_mem_P (hκ : κ ∈ M) (h0 : ∅ ∈ κ) {p : ZFSet.{u}}
    (hp : p ∈ (treePoset M κ hκ h0).P) : ∃ A δ s, p = tr A δ s ∧ IsCond M κ A δ s :=
  exists_of_mem_conds hp

theorem le_iff (hκ : κ ∈ M) (h0 : ∅ ∈ κ) {A δ s A' δ' s' : ZFSet.{u}} :
    (treePoset M κ hκ h0).Le (tr A δ s) (tr A' δ' s') ↔
      IsCond M κ A δ s ∧ IsCond M κ A' δ' s' ∧ Ext A δ s A' δ' s' := mem_leSet hκ

end TopologyByExample.OpenProblems.Resolved.LuzinTree
