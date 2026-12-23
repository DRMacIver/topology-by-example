/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.OstaszewskiModels.TreeTame
import TopologyByExample.Forcing.Constructible.Axioms
import TopologyByExample.Forcing.Internal.Selector
import TopologyByExample.Forcing.PPoint.Recursion
import TopologyByExample.Forcing.TreeIteration.SouslinDistributive
import all TopologyByExample.Forcing.Constructible.Axioms

/-!
# Bounded maximal antichains of a tree order

Let `S` be a tree order on `ω₁` such that the antichains which consist of elements that are not
maximal are bounded. For each countable ordinal `β` there is a bounded antichain above `β` such that
each late element which is not maximal has a predecessor in it.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Runs

open TransitiveModel CanjarIteration

variable {N : Set ZFSet.{u}} [TransitiveModel N] {S : ZFSet.{u}}

theorem Comp.symm {x y : ZFSet.{u}} (h : Comp S x y) : Comp S y x := by
  rcases h with h | h | h
  exacts [.inl h.symm, .inr (.inr h), .inr (.inl h)]

/-- There is an antichain above `β` which is maximal among the antichains that consist of elements
which are not maximal. -/
private theorem exists_maximal (hS : S ∈ N) {β : ZFSet.{u}} (hβ : β ∈ aleph1In N) :
    ∃ L ∈ N, L ⊆ aleph1In N ∧ (∀ t ∈ L, t ∉ β ∧ ∃ y ∈ aleph1In N, ZFSet.pair t y ∈ S) ∧
      (∀ t ∈ L, ∀ t' ∈ L, Comp S t t' → t = t') ∧
      ∀ x ∈ aleph1In N, x ∉ β → (∃ y ∈ aleph1In N, ZFSet.pair x y ∈ S) → ∃ t ∈ L, Comp S t x := by
  have hW := aleph1In_mem (M := N)
  have hWo := isOrdinal_aleph1In (M := N)
  have hβN := trans hW hβ
  have h2 : zfNat.{u} 2 ∈ N := trans omega_mem (zfNat_mem_omega 2)
  have h1 : zfNat.{u} 1 ∈ N := trans omega_mem (zfNat_mem_omega 1)
  have h02 : zfNat.{u} 0 ∈ zfNat.{u} 2 := zfNat_mem_iff.mpr (by omega)
  have h12 : zfNat.{u} 1 ∈ zfNat.{u} 2 := zfNat_mem_iff.mpr (by omega)
  have h01 : zfNat.{u} 0 ≠ zfNat.{u} 1 := fun h ↦ by simpa using zfNat_injective h
  let G (α r : ZFSet.{u}) : Prop := α ∉ β ∧ (∃ y ∈ aleph1In N, ZFSet.pair α y ∈ S) ∧
    ∀ t ∈ α, ZFSet.pair t (zfNat 1) ∈ r → ¬ Comp S t α
  obtain ⟨T, hT, hTf, hTs⟩ := exists_recursion_of_definable (M := N)
    (R := fun α r y ↦ (G α r → y = zfNat.{u} 1) ∧ (y = zfNat.{u} 1 → G α r)) hW hWo h2 h02 (by
      unfold Definable3 G Comp
      definable_terms)
  have hTi := isFunction_of_isFunc hTf
  have hmem {α : ZFSet.{u}} (hα : α ∈ aleph1In N) : ZFSet.pair α (zfNat 1) ∈ T ↔
      α ∉ β ∧ (∃ y ∈ aleph1In N, ZFSet.pair α y ∈ S) ∧
        ∀ t ∈ α, ZFSet.pair t (zfNat 1) ∈ T → ¬ Comp S t α := by
    have hp := pair_apply_mem hTi ((dom_eq_of_isFunc hTf).symm ▸ hα)
    have hG : G α (restrict T α) ↔ α ∉ β ∧ (∃ y ∈ aleph1In N, ZFSet.pair α y ∈ S) ∧
        ∀ t ∈ α, ZFSet.pair t (zfNat 1) ∈ T → ¬ Comp S t α :=
      and_congr_right fun _ ↦ and_congr_right fun _ ↦ forall₂_congr fun t ht ↦
        imp_congr_left (mem_restrict.trans (and_iff_left ⟨t, ht, _, rfl⟩))
    have h := hTs α hα (by
      by_cases h : G α (restrict T α)
      · exact ⟨_, h12, fun _ ↦ rfl, fun _ ↦ h⟩
      · exact ⟨_, h02, fun h' ↦ (h h').elim, fun h' ↦ (h01 h').elim⟩)
    rw [← hG]
    exact ⟨fun h' ↦ h.2 (apply_eq_of_mem hTi h'), fun h' ↦ h.1 h' ▸ hp⟩
  let L := ZFSet.sep (fun t ↦ ZFSet.pair t (zfNat.{u} 1) ∈ T) (aleph1In N)
  have hlt {t t' : ZFSet.{u}} (ht : t ∈ L) (ht' : t' ∈ L) (h : t ∈ t') : ¬ Comp S t t' :=
    ((hmem (ZFSet.mem_sep.mp ht').1).mp (ZFSet.mem_sep.mp ht').2).2.2 t h (ZFSet.mem_sep.mp ht).2
  refine ⟨L, sep_mem' hW (by definable_terms), ZFSet.sep_subset, fun t ht ↦ ?_,
    fun t ht t' ht' h ↦ ?_, fun x hx hxβ hxy ↦ ?_⟩
  · obtain ⟨ht, h⟩ := ZFSet.mem_sep.mp ht
    exact ⟨((hmem ht).mp h).1, ((hmem ht).mp h).2.1⟩
  · rcases (hWo.mem (ZFSet.mem_sep.mp ht).1).mem_trichotomous (hWo.mem (ZFSet.mem_sep.mp ht').1)
      with h' | h' | h'
    exacts [(hlt ht ht' h' h).elim, h', (hlt ht' ht h' h.symm).elim]
  · by_cases h : ZFSet.pair x (zfNat 1) ∈ T
    · exact ⟨x, ZFSet.mem_sep.mpr ⟨hx, h⟩, .inl rfl⟩
    · by_contra! hno
      exact h ((hmem hx).mpr ⟨hxβ, hxy, fun t ht h' ↦
        hno t (ZFSet.mem_sep.mpr ⟨hWo.isTransitive.mem_trans ht hx, h'⟩)⟩)

/-- For each `β` there are a set `L` of elements which are not below `β` and a bound `γ` for `L` and
the predecessors of the elements of `L`, such that no two elements of `L` are comparable and each
element which is not below `γ` and is not maximal has a predecessor in `L`. -/
theorem exists_cut (hS : S ∈ N) (hT : IsTree N (aleph1In N) S) (hSi : ∀ x, ZFSet.pair x x ∉ S)
    (hSa : ∀ X ∈ N, X ⊆ aleph1In N → (∀ x ∈ X, ∃ y ∈ aleph1In N, ZFSet.pair x y ∈ S) →
      (∀ x ∈ X, ∀ y ∈ X, ZFSet.pair x y ∉ S) → ∃ β ∈ aleph1In N, X ⊆ β)
    {β : ZFSet.{u}} (hβ : β ∈ aleph1In N) :
    ∃ L ∈ N, ∃ γ ∈ aleph1In N, L ⊆ γ ∧ (∀ t ∈ L, t ∉ β) ∧
      (∀ t ∈ L, ∀ t' ∈ L, Comp S t t' → t = t') ∧
      (∀ t ∈ L, ∀ x ∈ aleph1In N, ZFSet.pair x t ∈ S → x ∈ γ) ∧
      ∀ x ∈ aleph1In N, x ∉ γ → (∃ y ∈ aleph1In N, ZFSet.pair x y ∈ S) →
        ∃ t ∈ L, ZFSet.pair t x ∈ S := by
  have hW := aleph1In_mem (M := N)
  have hWo := isOrdinal_aleph1In (M := N)
  obtain ⟨L, hL, hLW, hLβ, hLa, hLm⟩ := exists_maximal hS hβ
  obtain ⟨δ, hδ, hLδ⟩ := hSa L hL hLW (fun t ht ↦ (hLβ t ht).2) fun t ht t' ht' h ↦
    hSi t' ((hLa t ht t' ht' (.inr (.inl h))) ▸ h)
  have hLc := isCountableIn_of_subset hL (trans hW hδ) hLδ (isCountableIn_of_mem_aleph1In hδ)
  obtain ⟨ε, hε, h⟩ := exists_countable_bound hL hLc
      (R := fun t γ ↦ ∀ x ∈ aleph1In N, ZFSet.pair x t ∈ S → x ∈ γ) (by
        unfold Definable2; definable_terms) fun t ht ↦ hT.bdd t (hLW ht)
  have hmax {a b : ZFSet.{u}} (ha : a ∈ aleph1In N) (hb : b ∈ aleph1In N) :
      ∃ c ∈ aleph1In N, a ⊆ c ∧ b ⊆ c := by
    rcases (hWo.mem ha).mem_trichotomous (hWo.mem hb) with h | rfl | h
    exacts [⟨b, hb, (hWo.mem hb).isTransitive _ h, fun _ h ↦ h⟩, ⟨a, ha, fun _ h ↦ h, fun _ h ↦ h⟩,
      ⟨a, ha, fun _ h ↦ h, (hWo.mem ha).isTransitive _ h⟩]
  obtain ⟨c, hc, h₁, h₂⟩ := hmax hδ hε
  obtain ⟨γ, hγ, h₃, h₄⟩ := hmax hc hβ
  have hp (t : ZFSet.{u}) (ht : t ∈ L) (x : ZFSet.{u}) (hx : x ∈ aleph1In N)
      (hxt : ZFSet.pair x t ∈ S) : x ∈ γ := by
    obtain ⟨η, hη, h⟩ := h t ht
    exact h₃ (h₂ ((hWo.mem hε).isTransitive.mem_trans (h x hx hxt) hη))
  have hLγ : L ⊆ γ := fun t ht ↦ h₃ (h₁ (hLδ ht))
  refine ⟨L, hL, γ, hγ, hLγ, fun t ht ↦ (hLβ t ht).1, hLa, hp, fun x hx hxγ hxy ↦ ?_⟩
  obtain ⟨t, ht, h | h | h⟩ := hLm x hx (fun h ↦ hxγ (h₄ h)) hxy
  exacts [(hxγ (h ▸ hLγ ht)).elim, ⟨t, ht, h⟩, (hxγ (hp t ht x hx h)).elim]

end TopologyByExample.Forcing.Runs
