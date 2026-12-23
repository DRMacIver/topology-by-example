/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.TowerQSet.Poset
public import TopologyByExample.Forcing.TowerQSet.Ultrafilter
public import TopologyByExample.Forcing.HechlerIteration.Book
import all TopologyByExample.Forcing.HechlerQSet.Poset

/-!
# The first-order property of the Laver-Prikry iterands

A relation on `ω₁` has the property if it is a copy of the Laver-Prikry poset of some filter base,
which generates a good ultrafilter if there is one. Under the continuum hypothesis there is always
such a relation.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel Hechler Avoid

namespace Tower

variable {N : Set ZFSet.{u}} [TransitiveModel N] {A O R U : ZFSet.{u}}

/-- The relation `R` is a copy of the Laver-Prikry poset of a filter base which generates a good
ultrafilter if possible. -/
@[expose] def Prikry (N : Set ZFSet.{u}) [TransitiveModel N] (A R O : ZFSet.{u}) : Prop :=
  ∃ U ∈ N, (∃ D, D ∈ U) ∧ (∀ D ∈ U, ∀ D' ∈ U, ∃ E ∈ U, E ⊆ D ∧ E ⊆ D') ∧
    ((∃ U' ∈ N, Good N A O U') → Good N A O U) ∧ ∃ e ∈ N, IsCopy (dual N U) R O e

/-- Goodness, where `w` stands for `ω`. -/
private def GoodRaw (T : Set ZFSet.{u}) (A O w U : ZFSet.{u}) : Prop :=
  ((∃ D ∈ U, D = D) ∧ (∀ D ∈ U, D ⊆ w ∧ ∀ m ∈ w, ∃ j ∈ w, m ∈ j ∧ j ∈ D) ∧
    ∀ D ∈ U, ∀ D' ∈ U, ∃ E ∈ U, E ⊆ D ∧ E ⊆ D') ∧
  (∀ X ∈ T, ∃ D ∈ U, (∀ k ∈ D, k ∈ X) ∨ ∀ k ∈ D, k ∉ X) ∧
  ∀ h ∈ T, ZFSet.IsFunc w w h → ∃ D ∈ U, (∃ n ∈ w, ∀ k ∈ D, ZFSet.pair k n ∈ h) ∨
    ∃ ξ ∈ O, ∀ k ∈ D, ∃ j ∈ w, ZFSet.pair k j ∈ h ∧ ZFSet.pair ξ j ∈ A

private theorem pureFormula_goodRaw (A O w U : ℕ) : PureFormula (fun T (ρ : ℕ → ZFSet.{u}) ↦
    GoodRaw T (ρ A) (ρ O) (ρ w) (ρ U)) := by
  have h1 := ((PureDelta0.bex.{u} U (PureDelta0.eq 0 0)).and ((PureDelta0.ball U
    ((PureDelta0.subset 0 (w + 1)).and (PureDelta0.ball (w + 1) (PureDelta0.bex (w + 2)
      ((PureDelta0.mem 1 0).and (PureDelta0.mem 0 2)))))).and (PureDelta0.ball U
        (PureDelta0.ball (U + 1) (PureDelta0.bex (U + 2) ((PureDelta0.subset 0 2).and
          (PureDelta0.subset 0 1))))))).toPureFormula
  have h2 := (PureDelta0.bex.{u} (U + 1) ((PureDelta0.ball 0 (PureDelta0.mem 0 2)).or
    (PureDelta0.ball 0 (PureDelta0.mem 0 2).not))).toPureFormula.all
  have h3 := ((PureDelta0.isFunc.{u} (w + 1) (w + 1) 0).imp (PureDelta0.bex (U + 1)
    ((PureDelta0.bex (w + 2) (PureDelta0.ball 1 (PureDelta0.pair_mem 0 1 3))).or
      (PureDelta0.bex (O + 2) (PureDelta0.ball 1 (PureDelta0.bex (w + 4)
        ((PureDelta0.pair_mem 1 0 4).and (PureDelta0.pair_mem 2 0 (A + 5))))))))).toPureFormula.all
  exact h1.and (h2.and h3)

omit [TransitiveModel N] in
private theorem goodRaw_iff : GoodRaw N A O ZFSet.omega U ↔ Good N A O U :=
  ⟨fun ⟨⟨⟨D, h1, _⟩, h2, h3⟩, h4, h5⟩ ↦ ⟨⟨D, h1⟩, h2, h3, h4, h5⟩,
    fun ⟨⟨D, h1⟩, h2, h3, h4, h5⟩ ↦ ⟨⟨⟨D, h1, rfl⟩, h2, h3⟩, h4, h5⟩⟩

private def Raw (T : Set ZFSet.{u}) (ρ : ℕ → ZFSet.{u}) : Prop :=
  ∃ p A, ρ 2 = ZFSet.pair p A ∧ ∃ w ∈ T, w = ZFSet.omega ∧ ∃ U ∈ T,
    ((∃ D ∈ U, D = D) ∧ ∀ D ∈ U, ∀ D' ∈ U, ∃ E ∈ U, E ⊆ D ∧ E ⊆ D') ∧
    ((∃ U' ∈ T, GoodRaw T A (ρ 1) w U') → GoodRaw T A (ρ 1) w U) ∧
    ∃ F ∈ T, (∀ φ ∈ T, φ ∈ F ↔ (∀ z ∈ φ, ∃ u ∈ p, ∃ k ∈ w, z = ZFSet.pair u k) ∧
      ∀ u ∈ p, ∃ D ∈ U, ∀ k ∈ D, ZFSet.pair u k ∉ φ) ∧
    ∃ e ∈ T, CopyRaw F (ρ 0) (ρ 1) e p w

private theorem pureFormula_raw : PureFormula Raw.{u} := by
  -- after the pair `A, p` are `0, 1`; then `w`, `U`, `F`, `e`
  have h1 := ((PureDelta0.bex.{u} 0 (PureDelta0.eq 0 0)).and (PureDelta0.ball 0
    (PureDelta0.ball 1 (PureDelta0.bex 2 ((PureDelta0.subset 0 2).and
      (PureDelta0.subset 0 1)))))).toPureFormula
  have h2 := (pureFormula_goodRaw.{u} 3 6 2 0).ex.imp (pureFormula_goodRaw 2 5 1 0)
  have h3 := ((PureDelta0.mem.{u} 0 1).iff ((PureDelta0.ball 0 (PureDelta0.bex 6
    (PureDelta0.bex 5 (PureDelta0.isPair 1 0 2)))).and (PureDelta0.ball 5 (PureDelta0.bex 3
      (PureDelta0.ball 0 (PureDelta0.pair_mem 2 0 3).not))))).toPureFormula.all
  have h4 := (delta0_copyRaw.{u} 1 6 7 0 5 3).toPureFormula.ex
  exact PureFormula.bex_pair 2 (PureFormula.ex ((PureDelta0.isOmega 0).toPureFormula.and
    (PureFormula.ex (h1.and (h2.and (PureFormula.ex (h3.and h4)))))))

private theorem raw_iff : Raw N (FSBook.env R O (ZFSet.pair FS A)) ↔ Prikry N A R O := by
  have hw : ZFSet.omega.{u} ∈ N := omega_mem
  have hF {U φ : ZFSet.{u}} (hφ : φ ∈ N) : φ ∈ dual N U ↔
      (∀ z ∈ φ, ∃ u ∈ FS.{u}, ∃ k ∈ ZFSet.omega.{u}, z = ZFSet.pair u k) ∧
      ∀ u ∈ FS.{u}, ∃ D ∈ U, ∀ k ∈ D, ZFSet.pair u k ∉ φ := by
    rw [mem_dual, and_iff_right hφ]
    exact and_congr_left fun _ ↦ forall₂_congr fun z _ ↦ ZFSet.mem_prod
  constructor
  · rintro ⟨p, A', he, _, -, rfl, U, hU, ⟨⟨D, hD, _⟩, h1⟩, h2, F, hFN, hFF, e, heN, hc⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (show ZFSet.pair FS A = ZFSet.pair p A' from he)
    obtain rfl : F = dual N U := ZFSet.ext fun x ↦
      ⟨fun hx ↦ (hF (trans hFN hx)).mpr ((hFF x (trans hFN hx)).mp hx),
        fun hx ↦ (hFF x (trans (dual_mem hU) hx)).mpr ((hF (trans (dual_mem hU) hx)).mp hx)⟩
    exact ⟨U, hU, ⟨D, hD⟩, h1, fun ⟨U', hU', h⟩ ↦ goodRaw_iff.mp (h2 ⟨U', hU',
      goodRaw_iff.mpr h⟩), e, heN, copyRaw_iff.mp hc⟩
  · rintro ⟨U, hU, ⟨D, hD⟩, h1, h2, e, he, hc⟩
    exact ⟨FS, A, rfl, _, hw, rfl, U, hU, ⟨⟨D, hD, rfl⟩, h1⟩, fun ⟨U', hU', h⟩ ↦
      goodRaw_iff.mpr (h2 ⟨U', hU', goodRaw_iff.mp h⟩), _, dual_mem hU, fun φ hφ ↦ hF hφ, e, he,
        copyRaw_iff.mpr hc⟩

/-- The property is first-order. -/
theorem exists_property : ∃ Φ : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop, PureFormula Φ ∧
    ∀ (N : Set ZFSet.{u}) [TransitiveModel N] (A R O : ZFSet.{u}),
      Φ N (FSBook.env R O (ZFSet.pair FS A)) ↔ Prikry N A R O :=
  ⟨Raw, pureFormula_raw, fun _ _ _ _ _ ↦ raw_iff⟩

/-- Under the continuum hypothesis there is a relation with the property. -/
theorem exists_prikry (hCH : CHIn N) (A : ZFSet.{u}) :
    ∃ R ∈ N, R ⊆ ZFSet.prod (aleph1In N) (aleph1In N) ∧ Prikry N A R (aleph1In N) := by
  obtain ⟨U, hU, h1, h2, h3⟩ : ∃ U ∈ N, (∃ D, D ∈ U) ∧
      (∀ D ∈ U, ∀ D' ∈ U, ∃ E ∈ U, E ⊆ D ∧ E ⊆ D') ∧
      ((∃ U' ∈ N, Good N A (aleph1In N) U') → Good N A (aleph1In N) U) := by
    by_cases h : ∃ U ∈ N, Good N A (aleph1In N) U
    · obtain ⟨U, hU, h⟩ := h
      exact ⟨U, hU, h.nonempty, h.directed, fun _ ↦ h⟩
    · refine ⟨{ZFSet.omega}, singleton_mem omega_mem, ⟨_, ZFSet.mem_singleton.mpr rfl⟩,
        fun D hD D' hD' ↦ ⟨D, hD, fun _ h ↦ h, ?_⟩, fun h' ↦ (h h').elim⟩
      rw [ZFSet.mem_singleton.mp hD, ZFSet.mem_singleton.mp hD']
  obtain ⟨R, hR, hRs, h⟩ := exists_isCopy (N := N) hCH (dual_mem hU) ZFSet.sep_subset
    (empty_dual h1)
  exact ⟨R, hR, hRs, U, hU, h1, h2, h3, h⟩

namespace Prikry

/-- A copy is a preorder with largest element `∅`. -/
theorem preorder (h : Prikry N A R O) (hRO : R ⊆ ZFSet.prod O O) :
    (∀ ξ ∈ O, ZFSet.pair ξ ξ ∈ R) ∧ (∀ ξ ∈ O, ZFSet.pair ξ ∅ ∈ R) ∧
      ∀ ξ η ζ, ZFSet.pair ξ η ∈ R → ZFSet.pair η ζ ∈ R → ZFSet.pair ξ ζ ∈ R := by
  obtain ⟨_, _, _, _, _, e, _, h⟩ := h
  refine ⟨fun ξ hξ ↦ h.refl hξ, fun ξ hξ ↦ h.le_zero hξ, fun ξ η ζ h1 h2 ↦ ?_⟩
  obtain ⟨hξ, hη⟩ := ZFSet.pair_mem_prod.mp (hRO h1)
  exact h.trans hξ hη (ZFSet.pair_mem_prod.mp (hRO h2)).2 h1 h2

/-- A copy is σ-centred. -/
theorem isSigmaCentredIn (h : Prikry N A R O) {P : ForcingPoset N} (hP : P.P = O)
    (hR : P.le = R) : IsSigmaCentredIn N P := by
  obtain ⟨U, hU, h1, h2, -, e, he, h⟩ := h
  exact isSigmaCentredIn_of_copy h (dual_mem hU) (empty_dual h1)
    (fun φ hφ ψ hψ ↦ union_dual h2 hφ hψ) hP hR he

end Prikry

end Tower

end TopologyByExample.Forcing
