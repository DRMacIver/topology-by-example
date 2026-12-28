/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.AlephOne
public import TopologyByExample.Forcing.Definability.Pure
public import TopologyByExample.Forcing.Preservation.CCC
import TopologyByExample.Forcing.Combinatorics.Club
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.Definability.Choice

/-!
# Preorders on `ω₁` with bounded antichains

* `BoundedPreorder`: a relation on `ω₁` is a preorder with the largest element `∅` and its
  antichains are bounded.
* `pureFormula_boundedPreorder`: this is given by a formula.
* `boundedPreorder_prod`: the full relation is an example.
* `boundedPreorder_of_map`, `boundedPreorder_pullback`: the preorder induced by a map onto a poset
  with the countable chain condition is an example.
* `HasCCC.exists_compat`: in a family of conditions of a poset with the countable chain condition,
  indexed by an unbounded subset of `ω₁`, two conditions with different indices are compatible.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel ZFFormula

/-- Let `R` relate conditions of a ccc poset to unboundedly many countable ordinals. Then two
conditions which are related to different ordinals are compatible. -/
theorem HasCCC.exists_compat {N : Set ZFSet.{u}} [TransitiveModel N] {Q : ForcingPoset N}
    (hQ : HasCCC N Q) {R : ZFSet.{u} → ZFSet.{u} → Prop} (hR : Definable2 N R)
    (h : ∀ γ ∈ aleph1In N, ∃ ξ ∈ aleph1In N, γ ∈ ξ ∧ ∃ p ∈ Q.P, R ξ p) :
    ∃ ξ ∈ aleph1In N, ∃ ξ' ∈ aleph1In N, ξ ≠ ξ' ∧ ∃ p ∈ Q.P, ∃ p' ∈ Q.P,
      R ξ p ∧ R ξ' p' ∧ Q.Compat p p' := by
  by_contra! hno
  have hw := aleph1In_mem (M := N)
  have hP := Q.P_mem
  let I := ZFSet.sep (fun ξ ↦ ∃ p ∈ Q.P, R ξ p) (aleph1In N)
  have hI : I ∈ N := sep_mem_of_definable (by zfdef [hR]) hw
  obtain ⟨g, hg, hgf, hgR⟩ := exists_selector_of_definable hI hP hR
    fun ξ hξ ↦ (ZFSet.mem_sep.mp hξ).2
  have hgi := isFunction_of_isFunc hgf
  have key {ξ ξ' : ZFSet.{u}} (hξ : ξ ∈ I) (hξ' : ξ' ∈ I)
      (hc : Q.Compat (apply g ξ) (apply g ξ')) : ξ = ξ' := by
    by_contra hne
    exact hno ξ (ZFSet.mem_sep.mp hξ).1 ξ' (ZFSet.mem_sep.mp hξ').1 hne _
      (apply_mem_codomain hgf hξ) _ (apply_mem_codomain hgf hξ') (hgR ξ hξ) (hgR ξ' hξ') hc
  have hran {p : ZFSet.{u}} (hp : p ∈ ran g) : ∃ ξ ∈ I, apply g ξ = p := by
    obtain ⟨ξ, h⟩ := mem_ran.mp hp
    exact ⟨ξ, (ZFSet.pair_mem_prod.mp (hgf.1 h)).1, apply_eq_of_mem hgi h⟩
  have hc : IsCountableIn N (ran g) := hQ _ (ran_mem hg) ⟨fun p hp ↦ by
      obtain ⟨ξ, hξ, rfl⟩ := hran hp
      exact apply_mem_codomain hgf hξ, fun p hp p' hp' hne hc ↦ by
      obtain ⟨ξ, hξ, rfl⟩ := hran hp
      obtain ⟨ξ', hξ', rfl⟩ := hran hp'
      exact hne (key hξ hξ' hc ▸ rfl)⟩
  obtain ⟨β, hβ, hb⟩ := exists_bound_of_isCountableIn_aleph1 hI ZFSet.sep_subset
    (hasInjectionIn_trans hI (ran_mem hg) omega_mem ⟨g, hg, ⟨fun z hz ↦ by
      obtain ⟨ξ, hξ, p, -, rfl⟩ := ZFSet.mem_prod.mp (hgf.1 hz)
      exact ZFSet.pair_mem_prod.mpr ⟨hξ, mem_ran.mpr ⟨ξ, hz⟩⟩, hgf.2⟩, fun ξ hξ ξ' hξ' p _ h h' ↦
        key hξ hξ' (by
          rw [apply_eq_of_mem hgi h, apply_eq_of_mem hgi h']
          have hp := (ZFSet.pair_mem_prod.mp (hgf.1 h)).2
          exact ⟨p, hp, Q.le_refl p hp, Q.le_refl p hp⟩)⟩ hc)
  obtain ⟨ξ, hξ, hβξ, h⟩ := h β hβ
  exact ZFSet.mem_asymm hβξ (hb ξ (ZFSet.mem_sep.mpr ⟨hξ, h⟩))

/-- A relation on `ω₁` is a preorder with largest element `∅` and its antichains in `N` are
bounded. -/
structure BoundedPreorder (N : Set ZFSet.{u}) (W R : ZFSet.{u}) : Prop where
  refl : ∀ ξ ∈ W, ZFSet.pair ξ ξ ∈ R
  top : ∀ ξ ∈ W, ZFSet.pair ξ ∅ ∈ R
  trans : ∀ ξ ∈ W, ∀ η ∈ W, ∀ ζ ∈ W, ZFSet.pair ξ η ∈ R → ZFSet.pair η ζ ∈ R → ZFSet.pair ξ ζ ∈ R
  bounded : ∀ A ∈ N, (∀ p ∈ A, p ∈ W ∧ ∀ q ∈ A, p ≠ q →
    ¬ ∃ ρ ∈ W, ZFSet.pair ρ p ∈ R ∧ ZFSet.pair ρ q ∈ R) → ∃ α ∈ W, ∀ ξ ∈ A, α ∉ ξ

/-- A preorder with bounded antichains is one in smaller models. -/
theorem BoundedPreorder.anti {N N' : Set ZFSet.{u}} (hN : N ⊆ N') {W R : ZFSet.{u}}
    (h : BoundedPreorder N' W R) : BoundedPreorder N W R :=
  ⟨h.refl, h.top, h.trans, fun A hA ↦ h.bounded A (hN hA)⟩

/-- Being a preorder with bounded antichains is given by a formula. -/
theorem pureFormula_preorder : PureFormula (fun (T : Set ZFSet.{u}) (ρ : ℕ → ZFSet.{u}) ↦
    (∀ ξ ∈ ρ 3, ZFSet.pair ξ ξ ∈ ρ 0) ∧ (∀ ξ ∈ ρ 3, ZFSet.pair ξ (ρ 9) ∈ ρ 0) ∧
    (∀ ξ ∈ ρ 3, ∀ η ∈ ρ 3, ∀ ζ ∈ ρ 3, ZFSet.pair ξ η ∈ ρ 0 → ZFSet.pair η ζ ∈ ρ 0 →
      ZFSet.pair ξ ζ ∈ ρ 0) ∧
    ∀ A ∈ T, (∀ p ∈ A, p ∈ ρ 3 ∧ ∀ q ∈ A, p ≠ q →
      ¬ ∃ r ∈ ρ 3, ZFSet.pair r p ∈ ρ 0 ∧ ZFSet.pair r q ∈ ρ 0) → ∃ α ∈ ρ 3, ∀ ξ ∈ A, α ∉ ξ) :=
  (PureDelta0.ball 3 (PureDelta0.pair_mem 0 0 1)).toPureFormula.and
    ((PureDelta0.ball 3 (PureDelta0.pair_mem 0 10 1)).toPureFormula.and
      ((PureDelta0.ball 3 (PureDelta0.ball 4 (PureDelta0.ball 5 ((PureDelta0.pair_mem 2 1 3).imp
        ((PureDelta0.pair_mem 1 0 3).imp (PureDelta0.pair_mem 2 0 3)))))).toPureFormula.and
      (PureFormula.all ((PureDelta0.ball 0 ((PureDelta0.mem 0 5).and (PureDelta0.ball 1
        ((PureDelta0.eq 1 0).not.imp (PureDelta0.bex 6 ((PureDelta0.pair_mem 0 2 4).and
          (PureDelta0.pair_mem 0 1 4))).not)))).imp
            (PureDelta0.bex 4 (PureDelta0.ball 1 (PureDelta0.mem 1 0).not))).toPureFormula)))

/-- Preorders with bounded antichains are given by a formula. -/
theorem pureFormula_boundedPreorder (r w e : ℕ) : PureFormula.{u} fun N ρ ↦
    ρ e = ∅ → BoundedPreorder N (ρ w) (ρ r) :=
  ((PureDelta0.isEmpty e).toPureFormula.imp (pureFormula_preorder.reindex
    (fun | 0 => r | 3 => w | _ => e))).of_iff fun N _ ρ _ ↦ forall_congr' fun he ↦ by
      have (ξ : ZFSet.{u}) : ZFSet.pair ξ ∅ ∈ ρ r ↔ ZFSet.pair ξ (ρ e) ∈ ρ r := by rw [he]
      exact ⟨fun h ↦ ⟨h.1, fun ξ hξ ↦ (this ξ).mpr (h.2.1 ξ hξ), h.2.2.1, h.2.2.2⟩,
        fun h ↦ ⟨h.refl, fun ξ hξ ↦ (this ξ).mp (h.top ξ hξ), h.trans, h.bounded⟩⟩

/-- The formula of `pureFormula_boundedPreorder` without a variable for the empty set. -/
theorem pureFormula_boundedPreorder' (r w : ℕ) : PureFormula.{u} fun N ρ ↦
    BoundedPreorder N (ρ w) (ρ r) := by
  refine (pureFormula_boundedPreorder (r + 1) (w + 1) 0).all.of_iff fun N hN ρ hρ ↦
    ⟨fun h ↦ h ∅ ?_ rfl, fun h _ _ _ ↦ h⟩
  have h (x : ZFSet.{u}) : x ∈ N → ∅ ∈ N := by
    induction x using ZFSet.inductionOn with | _ x ih
    intro hx
    rcases x.eq_empty_or_nonempty with rfl | ⟨y, hy⟩
    exacts [hx, ih y hy (hN hx hy)]
  exact h _ (hρ 0)

/-- The full relation is a preorder with bounded antichains. -/
theorem boundedPreorder_prod {N : Set ZFSet.{u}} {W : ZFSet.{u}} (h0 : ∅ ∈ W) :
    BoundedPreorder N W (ZFSet.prod W W) where
  refl _ h := ZFSet.pair_mem_prod.mpr ⟨h, h⟩
  top _ h := ZFSet.pair_mem_prod.mpr ⟨h, h0⟩
  trans _ h _ _ _ h' _ _ := ZFSet.pair_mem_prod.mpr ⟨h, h'⟩
  bounded A _ hA := by
    by_cases h : ∃ p, p ∈ A
    · obtain ⟨p, hp⟩ := h
      refine ⟨p, (hA p hp).1, fun ξ hξ hpξ ↦ ?_⟩
      have hW := (hA p hp).1
      have hξW := (hA ξ hξ).1
      by_cases he : p = ξ
      · exact ZFSet.mem_irrefl _ (he ▸ hpξ)
      · exact (hA p hp).2 ξ hξ he ⟨p, hW, ZFSet.pair_mem_prod.mpr ⟨hW, hW⟩,
          ZFSet.pair_mem_prod.mpr ⟨hW, hξW⟩⟩
    · exact ⟨∅, h0, fun ξ hξ ↦ (h ⟨ξ, hξ⟩).elim⟩

/-- The preorder on `ω₁` induced by a map onto a poset with the countable chain condition has
bounded antichains. -/
theorem boundedPreorder_of_map {N : Set ZFSet.{u}} [TransitiveModel N] {Q : ForcingPoset N}
    (hQ : HasCCC N Q) {π l : ZFSet.{u}} (hπ : π ∈ N) (hπf : ZFSet.IsFunc (aleph1In N) Q.P π)
    (hπ0 : apply π ∅ = Q.one) (hπs : ∀ p ∈ Q.P, ∃ ξ ∈ aleph1In N, apply π ξ = p)
    (hl : ∀ ξ ∈ aleph1In N, ∀ η ∈ aleph1In N,
      ZFSet.pair ξ η ∈ l ↔ Q.Le (apply π ξ) (apply π η)) : BoundedPreorder N (aleph1In N) l := by
  have h0 : ∅ ∈ aleph1In N := omega_subset_aleph1In ZFSet.omega_zero
  have hπP {ξ : ZFSet.{u}} (hξ : ξ ∈ aleph1In N) : apply π ξ ∈ Q.P := apply_mem_codomain hπf hξ
  refine ⟨fun ξ hξ ↦ (hl ξ hξ ξ hξ).mpr (Q.le_refl _ (hπP hξ)),
    fun ξ hξ ↦ (hl ξ hξ ∅ h0).mpr (hπ0 ▸ Q.le_one _ (hπP hξ)), fun ξ hξ η hη ζ hζ h1 h2 ↦
      (hl ξ hξ ζ hζ).mpr (Q.le_trans ((hl ξ hξ η hη).mp h1) ((hl η hη ζ hζ).mp h2)),
    fun A hA hanti ↦ ?_⟩
  by_contra! hu
  obtain ⟨ξ, -, η, -, hne, _, -, _, -, ⟨hξ, rfl⟩, ⟨hη, rfl⟩, r, hr, h1, h2⟩ :=
    hQ.exists_compat (R := fun ξ p ↦ ξ ∈ A ∧ p = apply π ξ) (by zfdef) fun γ hγ ↦ by
      obtain ⟨ξ, hξ, hγξ⟩ := hu γ hγ
      exact ⟨ξ, (hanti ξ hξ).1, hγξ, _, hπP (hanti ξ hξ).1, hξ, rfl⟩
  obtain ⟨ρ, hρ, rfl⟩ := hπs r hr
  exact (hanti ξ hξ).2 η hη hne ⟨ρ, hρ, (hl ρ hρ ξ (hanti ξ hξ).1).mpr h1,
    (hl ρ hρ η (hanti η hη).1).mpr h2⟩

/-- The form of `boundedPreorder_of_map` for the preorder as a set of pairs. -/
theorem boundedPreorder_pullback {N : Set ZFSet.{u}} [TransitiveModel N] (Q : ForcingPoset N)
    (hQ : HasCCC N Q) {π : ZFSet.{u}} (hπ : π ∈ N) (hπf : ZFSet.IsFunc (aleph1In N) Q.P π)
    (hπ0 : apply π ∅ = Q.one) (hπs : ∀ p ∈ Q.P, ∃ ξ ∈ aleph1In N, apply π ξ = p) :
    BoundedPreorder N (aleph1In N) (ZFSet.pairSep (fun ξ η ↦ Q.Le (apply π ξ) (apply π η))
      (aleph1In N) (aleph1In N)) :=
  boundedPreorder_of_map hQ hπ hπf hπ0 hπs fun ξ hξ η hη ↦ by
    rw [ZFSet.mem_pairSep]
    exact ⟨fun ⟨a, _, b, _, he, h⟩ ↦ by obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he; exact h,
      fun h ↦ ⟨ξ, hξ, η, hη, rfl, h⟩⟩

end TopologyByExample.Forcing
