/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.IndependentSplitting.Uniform
public import TopologyByExample.Forcing.RandomTreeIteration.Narrow
public import TopologyByExample.Forcing.RandomTreeIteration.Step
public import TopologyByExample.Forcing.CanjarIteration.Definable
import TopologyByExample.Forcing.Internal.Selector
import TopologyByExample.Forcing.MixedIteration.Basic
import all TopologyByExample.Forcing.HechlerIteration.Poset

/-!
# Sequences that avoid narrow sets

Let `L` divide the natural numbers into levels. A condition is a pair `(s, Y)` where `s` is a finite
sequence of natural numbers and `Y` is a narrow set. A stronger condition lengthens `s` and enlarges
`Y`, and the new terms of the sequence do not belong to the old narrow set. The generic sequence has
only finitely many terms in each narrow set of the ground model.

Conditions with the same sequence are compatible, so the forcing is ccc. A sequence of conditions
`(s, Yₙ)` where all `Yₙ` have width `k` has a cluster point `(s, Y)`, where `Y` is the limit of the
sets `Yₙ` along an ultrafilter. The conditions can be coded by the elements of each infinite set of
size at least the continuum, and so by countable ordinals under the continuum hypothesis. The
property of being a coded copy of this order is first-order.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Narrow

open TransitiveModel Hechler CanjarIteration IndependentSplitting

/-- The set `Y` is a narrow subset of `W`. Bounds for the levels are given by elements of `Q`. -/
@[expose] def IsNarrow (W Q L Y : ZFSet.{u}) : Prop :=
  Y ⊆ W ∧ ∃ k ∈ W, ∀ n ∈ W, ∃ g ∈ Q, ∀ i ∈ Y, ZFSet.pair i n ∈ L → ∃ j ∈ k, ZFSet.pair j i ∈ g

/-- The condition `(s, Y)` is stronger than `(t, Z)`. -/
@[expose] def NLe (W s Y t Z : ZFSet.{u}) : Prop :=
  t ⊆ s ∧ Z ⊆ Y ∧ ∀ j ∈ Z, ∀ i ∈ W, ZFSet.pair i j ∈ s → ZFSet.pair i j ∈ t

/-- The relation `R` on `O` is a copy of the forcing in the model `N`. The set `e` pairs each
element of `O` with a condition. -/
structure IsCopy (N : Set ZFSet.{u}) (W Q L R O e : ZFSet.{u}) : Prop where
  total : ∀ ξ ∈ O, ∃ s ∈ Q, ∃ Y ∈ N, IsNarrow W Q L Y ∧ ZFSet.pair ξ (ZFSet.pair s Y) ∈ e
  surj : ∀ s ∈ Q, ∀ Y ∈ N, IsNarrow W Q L Y → ∃ ξ ∈ O, ZFSet.pair ξ (ZFSet.pair s Y) ∈ e
  zero : ∀ z ∈ W, z = ∅ → ZFSet.pair z (ZFSet.pair z z) ∈ e
  le_iff : ∀ ξ ∈ O, ∀ η ∈ O, ∀ s ∈ Q, ∀ t ∈ Q, ∀ Y ∈ N, ∀ Z ∈ N, IsNarrow W Q L Y →
    IsNarrow W Q L Z → ZFSet.pair ξ (ZFSet.pair s Y) ∈ e → ZFSet.pair η (ZFSet.pair t Z) ∈ e →
      (ZFSet.pair ξ η ∈ R ↔ NLe W s Y t Z)

/-- The nonprincipal ultrafilters of a model in the form used for limits of narrow sets. -/
theorem _root_.TopologyByExample.IndependentSplitting.IsUltrafilterIn.isUltra
    {N : Set ZFSet.{u}} [TransitiveModel N] {U : ZFSet.{u}} (h : IsUltrafilterIn N U)
    (hs : U ⊆ powersetIn N ZFSet.omega) : Narrow.IsUltra N U where
  top := (h.ultra _ omega_mem subset_rfl).resolve_right fun h' ↦ by
    obtain ⟨m, -, -, hm⟩ := h.often _ h' ∅ ZFSet.omega_zero
    exact (ZFSet.mem_sdiff.mp hm).2 (ZFSet.mem_sdiff.mp hm).1
  sub := hs
  unbounded := h.often
  inter := h.inter
  ultra A hA := by
    obtain ⟨h1, h2⟩ := (mem_powersetIn omega_mem).mp hA
    exact h.ultra A h1 h2

/-- The property handed to the bookkeeping theorem. -/
private def Property (T : Set ZFSet.{u}) (ρ : ℕ → ZFSet.{u}) : Prop :=
  ∃ W ∈ T, ∃ Q ∈ T, ∃ L ∈ T, ∃ q ∈ T, ∃ e ∈ T, q = ZFSet.pair Q L ∧ ρ 2 = ZFSet.pair W q ∧
    IsCopy T W Q L (ρ 0) (ρ 1) e

private theorem pure_property : PureFormula (Property.{u}) := by
  have h1 : PureFormula.{u} (fun T ρ ↦ ∀ ξ ∈ ρ 6, ∃ s ∈ ρ 3, ∃ Y ∈ T,
      IsNarrow (ρ 4) (ρ 3) (ρ 2) Y ∧ ZFSet.pair ξ (ZFSet.pair s Y) ∈ ρ 0) := by
    unfold IsNarrow
    pure_terms
  have h2 : PureFormula.{u} (fun T ρ ↦ ∀ s ∈ ρ 3, ∀ Y ∈ T, IsNarrow (ρ 4) (ρ 3) (ρ 2) Y →
      ∃ ξ ∈ ρ 6, ZFSet.pair ξ (ZFSet.pair s Y) ∈ ρ 0) := by
    unfold IsNarrow
    pure_terms
  have h3 : PureFormula.{u} (fun _ ρ ↦ ∀ z ∈ ρ 4, z = ∅ →
      ZFSet.pair z (ZFSet.pair z z) ∈ ρ 0) := by
    pure_terms
  have h4 : PureFormula.{u} (fun T ρ ↦ ∀ ξ ∈ ρ 6, ∀ η ∈ ρ 6, ∀ s ∈ ρ 3, ∀ t ∈ ρ 3, ∀ Y ∈ T,
      ∀ Z ∈ T, IsNarrow (ρ 4) (ρ 3) (ρ 2) Y → IsNarrow (ρ 4) (ρ 3) (ρ 2) Z →
        ZFSet.pair ξ (ZFSet.pair s Y) ∈ ρ 0 → ZFSet.pair η (ZFSet.pair t Z) ∈ ρ 0 →
          (ZFSet.pair ξ η ∈ ρ 5 → NLe (ρ 4) s Y t Z) ∧
            (NLe (ρ 4) s Y t Z → ZFSet.pair ξ η ∈ ρ 5)) := by
    unfold IsNarrow NLe
    pure_terms
  unfold Property
  refine pure_ex (pure_ex (pure_ex (pure_ex (pure_ex (PureFormula.and ?_ (PureFormula.and ?_
    ((h1.and (h2.and (h3.and h4))).of_iff ?_)))))))
  · exact (PureDelta0.isPair 3 2 1).toPureFormula
  · exact (PureDelta0.isPair 4 1 7).toPureFormula
  · refine fun T _ ρ _ ↦ ⟨fun ⟨a, b, c, d⟩ ↦ ⟨a, b, c, ?_⟩, fun ⟨a, b, c, d⟩ ↦ ⟨a, b, c, ?_⟩⟩
    · exact fun ξ h1 η h2 s h3 t h4 Y h5 Z h6 h7 h8 h9 h10 ↦
        iff_def.mpr (d ξ h1 η h2 s h3 t h4 Y h5 Z h6 h7 h8 h9 h10)
    · exact fun ξ h1 η h2 s h3 t h4 Y h5 Z h6 h7 h8 h9 h10 ↦
        iff_def.mp (d ξ h1 η h2 s h3 t h4 Y h5 Z h6 h7 h8 h9 h10)

/-- The first-order property that defines the copies. -/
theorem exists_property : ∃ Φ : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop, PureFormula Φ ∧
    ∀ (N : Set ZFSet.{u}) [TransitiveModel N] (L R O : ZFSet.{u}), L ∈ N →
      (Φ N (FSBook.env R O (ZFSet.pair ZFSet.omega (ZFSet.pair FS L))) ↔
        ∃ e ∈ N, IsCopy N ZFSet.omega FS L R O e) := by
  refine ⟨Property, pure_property, fun N _ L R O hL ↦ ⟨?_, ?_⟩⟩
  · rintro ⟨W, _, Q, _, L', _, q, _, e, he, hq, hp, h⟩
    subst hq
    obtain ⟨h₁, h₂⟩ := ZFSet.pair_inj.mp
      (show ZFSet.pair ZFSet.omega (ZFSet.pair FS L) = _ from hp)
    obtain ⟨h₂, h₃⟩ := ZFSet.pair_inj.mp h₂
    subst h₁ h₂ h₃
    exact ⟨e, he, h⟩
  · exact fun ⟨e, he, h⟩ ↦
      ⟨_, omega_mem, FS, FS_mem, L, hL, _, pair_mem FS_mem hL, e, he, rfl, rfl, h⟩

variable {N : Set ZFSet.{u}} [TransitiveModel N] {L : ZFSet.{u}}

/-- Narrow sets are the sets of some finite width. -/
theorem isNarrow_iff {Y : ZFSet.{u}} : IsNarrow ZFSet.omega FS L Y ↔
    Y ⊆ ZFSet.omega ∧ ∃ k : ℕ, Thin L (zfNat.{u} k) Y := by
  refine and_congr_right fun _ ↦ ⟨fun ⟨k, hk, h⟩ ↦ ?_, fun ⟨k, h⟩ ↦ ⟨_, zfNat_mem_omega k, h⟩⟩
  obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
  exact ⟨k, h⟩

/-- The union of two narrow sets is narrow. -/
theorem IsNarrow.union {Y Z : ZFSet.{u}} (hY : IsNarrow ZFSet.omega FS L Y)
    (hZ : IsNarrow ZFSet.omega FS L Z) : IsNarrow ZFSet.omega FS L (Y ∪ Z) := by
  rw [isNarrow_iff] at *
  obtain ⟨h1, k, h2⟩ := hY
  obtain ⟨h3, l, h4⟩ := hZ
  exact ⟨fun i hi ↦ (ZFSet.mem_union.mp hi).elim (h1 ·) (h3 ·), _, h2.union h1 h3 h4⟩

/-- The empty set is narrow. -/
theorem isNarrow_empty : IsNarrow ZFSet.omega FS L (∅ : ZFSet.{u}) :=
  ⟨ZFSet.empty_subset _, ∅, ZFSet.omega_zero, fun _ _ ↦ ⟨∅, empty_mem_finSeqs_omega,
    fun _ h ↦ (ZFSet.notMem_empty _ h).elim⟩⟩

/-- Every transitive model contains a nonprincipal ultrafilter. -/
private theorem exists_isUltra : ∃ U ∈ N, IsUltra N U := by
  obtain ⟨U, h⟩ := exists_isUltrafilterIn (N := N)
  have hP := powersetIn_mem (omega_mem (M := N))
  have hm {A : ZFSet.{u}} : A ∈ ZFSet.sep (· ∈ U) (powersetIn N ZFSet.omega) ↔
      A ∈ powersetIn N ZFSet.omega ∧ A ∈ U := ZFSet.mem_sep
  have hV := sep_mem_of_definable (DefinablePred.mem_const h.mem 0) hP
  refine ⟨_, hV, IsUltrafilterIn.isUltra ⟨hV, fun A hA ↦ h.often A (hm.mp hA).2, fun A hA B hB ↦ ?_,
    fun A hA B hB hBs hAB ↦ hm.mpr ⟨(mem_powersetIn omega_mem).mpr ⟨hB, hBs⟩,
      h.upward A (hm.mp hA).2 B hB hBs hAB⟩, fun A hA hAs ↦ ?_⟩ ZFSet.sep_subset⟩
  · obtain ⟨h1, h2⟩ := (mem_powersetIn omega_mem).mp (hm.mp hA).1
    exact hm.mpr ⟨(mem_powersetIn omega_mem).mpr ⟨inter_mem h1 (trans hP (hm.mp hB).1),
      fun _ h ↦ h2 (ZFSet.mem_inter.mp h).1⟩, h.inter A (hm.mp hA).2 B (hm.mp hB).2⟩
  · refine (h.ultra A hA hAs).imp (fun h ↦ hm.mpr ⟨(mem_powersetIn omega_mem).mpr ⟨hA, hAs⟩, h⟩)
      fun h ↦ hm.mpr ⟨(mem_powersetIn omega_mem).mpr ⟨sdiff_mem omega_mem hA, fun _ h ↦
        (ZFSet.mem_sdiff.mp h).1⟩, h⟩

/-- The forcing has a copy on every infinite set `O` of size at least the continuum with `O × O` of
the size of `O`. -/
theorem exists_isCopy_of_power {O : ZFSet.{u}} (h1 : O ∈ N) (hωO : ZFSet.omega ⊆ O)
    (hOO : HasInjectionIn N (ZFSet.prod O O) O)
    (hCH : HasInjectionIn N (powersetIn N ZFSet.omega) O) (hL : L ∈ N) :
    ∃ R ∈ N, R ⊆ ZFSet.prod O O ∧ ∃ e ∈ N, IsCopy N ZFSet.omega FS L R O e := by
  have hW : ZFSet.omega.{u} ∈ N := omega_mem
  have hFS : FS.{u} ∈ N := FS_mem
  let F := ZFSet.sep (fun Y ↦ IsNarrow ZFSet.omega FS L Y) (powersetIn N ZFSet.omega)
  have hFM : F ∈ N := by
    refine sep_mem' (powersetIn_mem hW) ?_
    unfold IsNarrow
    definable_terms
  have hF {Y : ZFSet.{u}} : Y ∈ F ↔ Y ∈ N ∧ IsNarrow ZFSet.omega FS L Y :=
    ZFSet.mem_sep.trans ⟨fun h ↦ ⟨((mem_powersetIn hW).mp h.1).1, h.2⟩, fun h ↦
      ⟨(mem_powersetIn hW).mpr ⟨h.1, h.2.1⟩, h.2⟩⟩
  have hFi : HasInjectionIn N F O := hasInjectionIn_trans hFM (powersetIn_mem hW) h1
    (hasInjectionIn_of_subset hFM ZFSet.sep_subset) hCH
  let S := ZFSet.prod FS.{u} F
  have hS : S ∈ N := prod_mem hFS hFM
  have hz0 : ZFSet.pair ∅ ∅ ∈ S := ZFSet.pair_mem_prod.mpr
    ⟨empty_mem_finSeqs_omega, hF.mpr ⟨empty_mem N, isNarrow_empty⟩⟩
  have hSi : HasInjectionIn N S O :=
    hasInjectionIn_trans hS (prod_mem h1 h1) h1 (hasInjectionIn_prod_map hFS hFM h1 h1
      (hasInjectionIn_trans hFS hW h1 isCountableIn_finSeqs_omega
        (hasInjectionIn_of_subset hW hωO)) hFi)
      hOO
  obtain ⟨e, he, hef, hes, he0⟩ := exists_pointed h1 hS (hωO ZFSet.omega_zero)
    hz0 (hasSurjectionIn_of_hasInjectionIn hS h1 hz0 hSi)
  let R := ZFSet.sep (fun p ↦ ∃ ξ ∈ O, ∃ η ∈ O, p = ZFSet.pair ξ η ∧
    ∃ s ∈ FS.{u}, ∃ t ∈ FS.{u}, ∃ Y ∈ F, ∃ Z ∈ F, ZFSet.pair ξ (ZFSet.pair s Y) ∈ e ∧
      ZFSet.pair η (ZFSet.pair t Z) ∈ e ∧ NLe ZFSet.omega s Y t Z)
        (ZFSet.prod O O)
  have hR : R ∈ N := by
    refine sep_mem' (prod_mem h1 h1) ?_
    unfold NLe
    definable_terms
  refine ⟨R, hR, ZFSet.sep_subset, e, he, ⟨fun ξ hξ ↦ ?_, fun s hs Y hY hY' ↦ ?_, ?_, ?_⟩⟩
  · obtain ⟨c, hc, -⟩ := hef.2 ξ hξ
    obtain ⟨s, hs, Y, hY, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.pair_mem_prod.mp (hef.1 hc)).2
    exact ⟨s, hs, Y, (hF.mp hY).1, (hF.mp hY).2, hc⟩
  · obtain ⟨ξ, hξ, h⟩ := hes _ (ZFSet.pair_mem_prod.mpr ⟨hs, hF.mpr ⟨hY, hY'⟩⟩)
    exact ⟨ξ, hξ, h⟩
  · rintro _ - rfl
    exact he0
  · intro ξ hξ η hη s hs t ht Y hY Z hZ hY' hZ' h h'
    constructor
    · intro hp
      obtain ⟨-, ξ', -, η', -, hp, s', -, t', -, Y', -, Z', -, h1, h2, hle⟩ := ZFSet.mem_sep.mp hp
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp ((isFunction_of_isFunc hef).2 _ _ _ h h1)
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp ((isFunction_of_isFunc hef).2 _ _ _ h' h2)
      exact hle
    · exact fun hle ↦ ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξ, hη⟩, ξ, hξ, η, hη, rfl,
        s, hs, t, ht, Y, hF.mpr ⟨hY, hY'⟩, Z, hF.mpr ⟨hZ, hZ'⟩, h, h', hle⟩

/-- Under the continuum hypothesis the forcing has a copy on `ω₁`. -/
theorem exists_isCopy (hCH : CHIn N) (hL : L ∈ N) :
    ∃ R ∈ N, R ⊆ ZFSet.prod (aleph1In N) (aleph1In N) ∧
      ∃ e ∈ N, IsCopy N ZFSet.omega FS L R (aleph1In N) e :=
  exists_isCopy_of_power aleph1In_mem omega_subset_aleph1In
    (hasInjectionIn_card_prod_self aleph1In_mem isCardinalIn_aleph1In omega_subset_aleph1In) hCH hL

namespace IsCopy

variable {R O e : ZFSet.{u}} (h : IsCopy N ZFSet.omega FS L R O e)
include h

omit [TransitiveModel N] in
/-- The copied relation is reflexive. -/
theorem refl {ξ : ZFSet.{u}} (hξ : ξ ∈ O) : ZFSet.pair ξ ξ ∈ R := by
  obtain ⟨s, hs, Y, hY, hY', hc⟩ := h.total ξ hξ
  exact (h.le_iff ξ hξ ξ hξ s hs s hs Y hY Y hY hY' hY' hc hc).mpr
    ⟨fun _ h ↦ h, fun _ h ↦ h, fun _ _ _ _ h ↦ h⟩

/-- The element `∅` is the weakest condition. -/
theorem le_zero (h0 : ∅ ∈ O) {ξ : ZFSet.{u}} (hξ : ξ ∈ O) : ZFSet.pair ξ ∅ ∈ R := by
  obtain ⟨s, hs, Y, hY, hY', hc⟩ := h.total ξ hξ
  exact (h.le_iff ξ hξ ∅ h0 s hs ∅ empty_mem_finSeqs_omega Y hY ∅ (empty_mem N) hY' isNarrow_empty
    hc (h.zero ∅ ZFSet.omega_zero rfl)).mpr ⟨ZFSet.empty_subset _, ZFSet.empty_subset _,
      fun _ h ↦ (ZFSet.notMem_empty _ h).elim⟩

omit [TransitiveModel N] in
/-- The copied relation is transitive. -/
theorem trans {ξ η ζ : ZFSet.{u}} (hξ : ξ ∈ O) (hη : η ∈ O) (hζ : ζ ∈ O)
    (h1 : ZFSet.pair ξ η ∈ R) (h2 : ZFSet.pair η ζ ∈ R) : ZFSet.pair ξ ζ ∈ R := by
  obtain ⟨s, hs, Y, hY, hY', hc⟩ := h.total ξ hξ
  obtain ⟨t, ht, Z, hZ, hZ', hc'⟩ := h.total η hη
  obtain ⟨r, hr, X, hX, hX', hc''⟩ := h.total ζ hζ
  have h1 := (h.le_iff ξ hξ η hη s hs t ht Y hY Z hZ hY' hZ' hc hc').mp h1
  have h2 := (h.le_iff η hη ζ hζ t ht r hr Z hZ X hX hZ' hX' hc' hc'').mp h2
  exact (h.le_iff ξ hξ ζ hζ s hs r hr Y hY X hX hY' hX' hc hc'').mpr
    ⟨h2.1.trans h1.1, h2.2.1.trans h1.2.1, fun j hj i hi hij ↦
      h2.2.2 j hj i hi (h1.2.2 j (h2.2.1 hj) i hi hij)⟩

omit [TransitiveModel N] in
/-- An element of `O` codes only one condition. -/
theorem unique {ξ s t Y Z : ZFSet.{u}} (hξ : ξ ∈ O) (hs : s ∈ FS.{u}) (ht : t ∈ FS.{u})
    (hY : Y ∈ N) (hZ : Z ∈ N) (hY' : IsNarrow ZFSet.omega FS L Y)
    (hZ' : IsNarrow ZFSet.omega FS L Z) (h1 : ZFSet.pair ξ (ZFSet.pair s Y) ∈ e)
    (h2 : ZFSet.pair ξ (ZFSet.pair t Z) ∈ e) : s = t ∧ Y = Z := by
  have h3 := (h.le_iff ξ hξ ξ hξ s hs t ht Y hY Z hZ hY' hZ' h1 h2).mp (h.refl hξ)
  have h4 := (h.le_iff ξ hξ ξ hξ t ht s hs Z hZ Y hY hZ' hY' h2 h1).mp (h.refl hξ)
  exact ⟨h4.1.antisymm h3.1, h4.2.1.antisymm h3.2.1⟩

/-- Two conditions are compatible when the sequence of one extends that of the other by terms
outside the narrow set of the other. -/
theorem exists_common {ξ η s t Y Z : ZFSet.{u}} (hξ : ξ ∈ O) (hη : η ∈ O) (hs : s ∈ FS.{u})
    (ht : t ∈ FS.{u}) (hY : Y ∈ N) (hZ : Z ∈ N) (hY' : IsNarrow ZFSet.omega FS L Y)
    (hZ' : IsNarrow ZFSet.omega FS L Z) (h1 : ZFSet.pair ξ (ZFSet.pair s Y) ∈ e)
    (h2 : ZFSet.pair η (ZFSet.pair t Z) ∈ e) (hst : t ⊆ s)
    (hav : ∀ j ∈ Z, ∀ i ∈ ZFSet.omega.{u}, ZFSet.pair i j ∈ s → ZFSet.pair i j ∈ t) :
    ∃ ρ ∈ O, ZFSet.pair ρ ξ ∈ R ∧ ZFSet.pair ρ η ∈ R := by
  have hU := union_mem hY hZ
  have hU' := hY'.union hZ'
  obtain ⟨ρ, hρ, h3⟩ := h.surj s hs _ hU hU'
  exact ⟨ρ, hρ, (h.le_iff ρ hρ ξ hξ s hs s hs _ hU Y hY hU' hY' h3 h1).mpr
    ⟨fun _ h ↦ h, fun _ h ↦ ZFSet.mem_union.mpr (.inl h), fun _ _ _ _ h ↦ h⟩,
    (h.le_iff ρ hρ η hη s hs t ht _ hU Z hZ hU' hZ' h3 h2).mpr
      ⟨hst, fun _ h ↦ ZFSet.mem_union.mpr (.inr h), hav⟩⟩

omit h [TransitiveModel N] in
/-- The colour of a condition codes its sequence and a width of its narrow set. -/
private def Col (N : Set ZFSet.{u}) (L e J ξ n : ZFSet.{u}) : Prop :=
  ∃ s ∈ FS.{u}, ∃ k ∈ ZFSet.omega.{u}, ZFSet.pair (ZFSet.pair s k) n ∈ J ∧
    ∃ Y ∈ N, Y ⊆ ZFSet.omega ∧ Thin L k Y ∧ ZFSet.pair ξ (ZFSet.pair s Y) ∈ e

/-- There is a clustered colouring such that finitely many elements of one colour have a common
lower bound. -/
theorem exists_clustered (hL : L ∈ N) (hO : O ∈ N) (he : e ∈ N) :
    ∃ c ∈ N, Clustered N O R c ∧ (∀ ξ ∈ O, ∀ η ∈ O, ∀ n, ZFSet.pair ξ n ∈ c → ZFSet.pair η n ∈ c →
      ∃ ρ ∈ O, ZFSet.pair ρ ξ ∈ R ∧ ZFSet.pair ρ η ∈ R) ∧
      ∀ A : Set ZFSet.{u}, A.Finite → ∀ n, (∀ ξ ∈ A, ZFSet.pair ξ n ∈ c) →
        ∃ ρ ∈ O, ∀ ξ ∈ A, ZFSet.pair ρ ξ ∈ R := by
  have hW : ZFSet.omega.{u} ∈ N := omega_mem
  have hFS : FS.{u} ∈ N := FS_mem
  obtain ⟨J, hJ, hJi⟩ : HasInjectionIn N (ZFSet.prod FS.{u} ZFSet.omega) ZFSet.omega :=
    hasInjectionIn_trans (prod_mem hFS hW) (prod_mem hW hW) hW
      (hasInjectionIn_prod_map hFS hW hW hW isCountableIn_finSeqs_omega (hasInjectionIn_refl hW))
      (hasInjectionIn_card_prod_self hW (isCardinalIn_alephNatIn 0) fun _ h ↦ h)
  obtain ⟨c, hc, hcf, hcs⟩ := exists_selector_of_definable (P := Col N L e J) hO hW (by
      unfold Definable2 Col Thin
      definable_terms) fun ξ hξ ↦ by
    obtain ⟨s, hs, Y, hY, hY', h1⟩ := h.total ξ hξ
    obtain ⟨k, hk, hYk⟩ := hY'.2
    obtain ⟨n, hn, -⟩ := hJi.1.2 _ (ZFSet.pair_mem_prod.mpr ⟨hs, hk⟩)
    exact ⟨n, (ZFSet.pair_mem_prod.mp (hJi.1.1 hn)).2, s, hs, k, hk, hn, Y, hY, hY'.1, hYk, h1⟩
  -- The sequence and the width are determined by the colour.
  have hcol {ξ n s k : ZFSet.{u}} (hs : s ∈ FS.{u}) (hk : k ∈ ZFSet.omega.{u})
      (hn : ZFSet.pair (ZFSet.pair s k) n ∈ J) (hξn : ZFSet.pair ξ n ∈ c) : ξ ∈ O ∧
        ∃ Y ∈ N, Y ⊆ ZFSet.omega ∧ Thin L k Y ∧ ZFSet.pair ξ (ZFSet.pair s Y) ∈ e := by
    have hξ := (ZFSet.pair_mem_prod.mp (hcf.1 hξn)).1
    obtain ⟨t, ht, l, hl, htl, h1⟩ := hcs ξ hξ
    rw [apply_eq_of_mem (isFunction_of_isFunc hcf) hξn] at htl
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (hJi.2 _ (ZFSet.pair_mem_prod.mpr ⟨hs, hk⟩) _
      (ZFSet.pair_mem_prod.mpr ⟨ht, hl⟩) n (ZFSet.pair_mem_prod.mp (hJi.1.1 hn)).2 hn htl)
    exact ⟨hξ, h1⟩
  have hdec {ξ n : ZFSet.{u}} (hξn : ZFSet.pair ξ n ∈ c) : ∃ s ∈ FS.{u}, ∃ k ∈ ZFSet.omega.{u},
      ZFSet.pair (ZFSet.pair s k) n ∈ J := by
    obtain ⟨t, ht, l, hl, htl, -⟩ := hcs ξ (ZFSet.pair_mem_prod.mp (hcf.1 hξn)).1
    exact ⟨t, ht, l, hl, apply_eq_of_mem (isFunction_of_isFunc hcf) hξn ▸ htl⟩
  refine ⟨c, hc, ⟨hcf, fun z hz hzf n hn η hη hηc hzc ↦ ?_⟩, fun ξ hξ η hη n h1 h2 ↦ ?_,
    fun A hA n hAn ↦ ?_⟩
  rotate_left
  · obtain ⟨s, hs, k, hk, hn⟩ := hdec h1
    obtain ⟨-, Y, hY, hYω, hYk, h3⟩ := hcol hs hk hn h1
    obtain ⟨-, Z, hZ, hZω, hZk, h4⟩ := hcol hs hk hn h2
    exact h.exists_common hξ hη hs hs hY hZ ⟨hYω, k, hk, hYk⟩ ⟨hZω, k, hk, hZk⟩ h3 h4
      (fun _ h ↦ h) fun _ _ _ _ h ↦ h
  · rcases A.eq_empty_or_nonempty with rfl | ⟨ξ, hξ⟩
    · obtain ⟨ρ, hρ, -⟩ := h.surj ∅ (rndBinSeqs_subset_finSeqs empty_mem_rndBinSeqs) ∅
        (empty_mem N) isNarrow_empty
      exact ⟨ρ, hρ, fun _ h ↦ h.elim⟩
    obtain ⟨s, hs, k, hk, hn⟩ := hdec (hAn ξ hξ)
    -- One narrow set contains those of all the conditions.
    obtain ⟨Z, hZ, hZ', hZA⟩ : ∃ Z ∈ N, IsNarrow ZFSet.omega FS L Z ∧ ∀ η ∈ A, ∃ Y ∈ N,
        IsNarrow ZFSet.omega FS L Y ∧ ZFSet.pair η (ZFSet.pair s Y) ∈ e ∧ Y ⊆ Z := by
      clear hξ
      induction A, hA using Set.Finite.induction_on with
      | empty => exact ⟨∅, empty_mem N, isNarrow_empty, fun _ h ↦ h.elim⟩
      | @insert η A _ _ ih =>
        obtain ⟨Z, hZ, hZ', hZA⟩ := ih fun ξ hξ ↦ hAn ξ (.inr hξ)
        obtain ⟨-, Y, hY, hYω, hYk, h3⟩ := hcol hs hk hn (hAn η (.inl rfl))
        have hY' : IsNarrow ZFSet.omega FS L Y := ⟨hYω, k, hk, hYk⟩
        refine ⟨Y ∪ Z, union_mem hY hZ, hY'.union hZ', fun ζ hζ ↦ ?_⟩
        rcases hζ with rfl | hζ
        · exact ⟨Y, hY, hY', h3, fun _ h ↦ ZFSet.mem_union.mpr (.inl h)⟩
        · obtain ⟨X, hX, hX', h4, hXZ⟩ := hZA ζ hζ
          exact ⟨X, hX, hX', h4, fun _ h ↦ ZFSet.mem_union.mpr (.inr (hXZ h))⟩
    obtain ⟨ρ, hρ, hρs⟩ := h.surj s hs Z hZ hZ'
    refine ⟨ρ, hρ, fun η hη ↦ ?_⟩
    obtain ⟨Y, hY, hY', h4, hYZ⟩ := hZA η hη
    exact (h.le_iff ρ hρ η (hcol hs hk hn (hAn η hη)).1 s hs s hs Z hZ Y hY hZ' hY' hρs h4).mpr
      ⟨fun _ h ↦ h, hYZ, fun _ _ _ _ h ↦ h⟩
  obtain ⟨s, hs, k, hk, hsk⟩ := hdec hηc
  obtain ⟨-, Z, hZ, hZω, hZk, hηZ⟩ := hcol hs hk hsk hηc
  have hZ' : IsNarrow ZFSet.omega FS L Z := ⟨hZω, k, hk, hZk⟩
  have hzY (j : ZFSet.{u}) (hj : j ∈ ZFSet.omega.{u}) := hcol hs hk hsk (hzc j hj)
  have hzp {j : ZFSet.{u}} (hj : j ∈ ZFSet.omega.{u}) : ZFSet.pair j (apply z j) ∈ z :=
    pair_apply_mem (isFunction_of_isFunc hzf) ((dom_eq_of_isFunc hzf).symm ▸ hj)
  let T := ZFSet.pairSep (fun j i ↦ ∃ x ∈ O, ZFSet.pair j x ∈ z ∧ ∃ Y ∈ N, Y ⊆ ZFSet.omega ∧
    Thin L k Y ∧ ZFSet.pair x (ZFSet.pair s Y) ∈ e ∧ i ∈ Y) ZFSet.omega ZFSet.omega
  have hsN : s ∈ N := TransitiveModel.trans hFS hs
  have hkN : k ∈ N := TransitiveModel.trans hW hk
  have hT : T ∈ N := pairSep_mem (by
    unfold Definable2 Thin
    definable_terms) hW hW
  have hTm {j Y i : ZFSet.{u}} (hj : j ∈ ZFSet.omega.{u}) (hY : Y ∈ N) (hYω : Y ⊆ ZFSet.omega)
      (hYk : Thin L k Y) (h1 : ZFSet.pair (apply z j) (ZFSet.pair s Y) ∈ e) :
      ZFSet.pair j i ∈ T ↔ i ∈ Y := by
    refine Filling.pair_mem_pairSep.trans ⟨?_, fun hi ↦ ⟨hj, hYω hi, _, (hzY j hj).1, hzp hj, Y, hY,
      hYω, hYk, h1, hi⟩⟩
    rintro ⟨-, -, x, hx, hjx, Z, hZ, hZω, hZk, h2, hi⟩
    rw [← apply_eq_of_mem (isFunction_of_isFunc hzf) hjx] at h2
    rwa [(h.unique (hzY j hj).1 hs hs hY hZ ⟨hYω, k, hk, hYk⟩ ⟨hZω, k, hk, hZk⟩ h1 h2).2]
  obtain ⟨U, hU, hu⟩ := exists_isUltra (N := N)
  have hU1 := hu.sub
  have hhits (i : ZFSet.{u}) (hi : i ∈ N) : hits T i ∈ powersetIn N ZFSet.omega :=
    (mem_powersetIn hW).mpr ⟨sep_mem' hW (by definable_terms), ZFSet.sep_subset⟩
  have hlim : lim U T ∈ N := by
    have : lim U T = ZFSet.sep (fun i ↦ ∃ X ∈ U, ∀ j ∈ ZFSet.omega.{u}, j ∈ X ↔
        ZFSet.pair j i ∈ T) ZFSet.omega := by
      ext i
      refine ZFSet.mem_sep.trans (Iff.trans (and_congr_right fun hi ↦ ?_) ZFSet.mem_sep.symm)
      refine ⟨fun h ↦ ⟨_, h, fun j hj ↦ ZFSet.mem_sep.trans (and_iff_right hj)⟩, ?_⟩
      rintro ⟨X, hX, hXj⟩
      have hXω := ((mem_powersetIn hW).mp (hU1 hX)).2
      have : hits T i = X := ZFSet.ext fun j ↦ ZFSet.mem_sep.trans
        ⟨fun h ↦ (hXj j h.1).mpr h.2, fun h ↦ ⟨hXω h, (hXj j (hXω h)).mp h⟩⟩
      exact this ▸ hX
    rw [this]
    exact sep_mem' hW (by definable_terms)
  have hlimk : Thin L k (lim U T) := by
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp hk
    refine hu.thin_lim fun j hj ↦ ?_
    obtain ⟨-, Y, hY, hYω, hYk, h1⟩ := hzY j hj
    exact ⟨Y, hYω, hYk, fun i hi ↦ (hTm hj hY hYω hYk h1).mp hi⟩
  have hlim' : IsNarrow ZFSet.omega FS L (lim U T ∪ Z) :=
    IsNarrow.union ⟨ZFSet.sep_subset, k, hk, hlimk⟩ hZ'
  have hlimZ := union_mem hlim hZ
  obtain ⟨q, hq, hqs⟩ := h.surj s hs _ hlimZ hlim'
  refine ⟨q, hq, (h.le_iff q hq η hη s hs s hs _ hlimZ Z hZ hlim' hZ' hqs hηZ).mpr
    ⟨fun _ h ↦ h, fun _ h ↦ ZFSet.mem_union.mpr (.inr h), fun _ _ _ _ h ↦ h⟩,
      fun q' hq' hle l hl ↦ ?_⟩
  obtain ⟨s', hs', Y', hY', hYn, hqs'⟩ := h.total q' hq'
  have hle := (h.le_iff q' hq' q hq s' hs' s hs Y' hY' _ hlimZ hYn hlim' hqs' hqs).mp hle
  -- The new terms are outside of almost all narrow sets.
  let A : Set ZFSet.{u} := {i | i ∈ ZFSet.omega.{u} ∧ (∃ m, ZFSet.pair m i ∈ s') ∧ i ∉ lim U T}
  have hA : A.Finite := by
    obtain ⟨m, hm⟩ := mem_omega_iff.mp (finSeqs_dom_mem_omega hs')
    refine ((Finset.range m).finite_toSet.image fun j : ℕ ↦ apply s' (zfNat.{u} j)).subset ?_
    rintro i ⟨-, ⟨j, hj⟩, -⟩
    have hjm := hm ▸ mem_dom.mpr ⟨i, hj⟩
    obtain ⟨j, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega m) hjm)
    exact ⟨j, by simpa using zfNat_mem_iff.mp hjm, apply_eq_of_mem (finSeqs_isFunction hs') hj⟩
  obtain ⟨j, hj, hlj, hjA⟩ := hu.exists_common hA (S := fun i ↦ ZFSet.omega \ hits T i)
    (fun i hi ↦ (hu.ultra _ (hhits i (TransitiveModel.trans hW hi.1))).resolve_left fun h ↦
      hi.2.2 (ZFSet.mem_sep.mpr ⟨hi.1, h⟩)) hl
  refine ⟨j, hj, (isOrdinal_omega.mem hj).isTransitive _ hlj, ?_⟩
  obtain ⟨hx, Y, hY, hYω, hYk, h1⟩ := hzY j hj
  refine h.exists_common hq' hx hs' hs hY' hY hYn ⟨hYω, k, hk, hYk⟩ hqs' h1 hle.1
    fun i hi m hm hmi ↦ ?_
  by_cases hil : i ∈ lim U T
  · exact hle.2.2 i (ZFSet.mem_union.mpr (.inl hil)) m hm hmi
  · exact ((ZFSet.mem_sdiff.mp (hjA i ⟨hYω hi, ⟨m, hmi⟩, hil⟩)).2
      (ZFSet.mem_sep.mpr ⟨hj, (hTm hj hY hYω hYk h1).mpr hi⟩)).elim

end IsCopy

/-- A poset with a countable colouring such that any two conditions of one colour are compatible is
ccc. -/
theorem hasCCC_of_colouring {Q : ForcingPoset N} {c : ZFSet.{u}} (hc : c ∈ N)
    (hcf : ZFSet.IsFunc Q.P ZFSet.omega c) (h : ∀ ξ ∈ Q.P, ∀ η ∈ Q.P, ∀ n, ZFSet.pair ξ n ∈ c →
      ZFSet.pair η n ∈ c → ∃ ρ ∈ Q.P, ZFSet.pair ρ ξ ∈ Q.le ∧ ZFSet.pair ρ η ∈ Q.le) :
    HasCCC N Q := by
  intro A hA hanti
  have hS : ZFSet.sep (fun z ↦ ∃ p ∈ A, ∃ n ∈ ZFSet.omega, z = ZFSet.pair p n) c ∈ N :=
    sep_mem' hc (by definable_terms)
  refine ⟨_, hS, ⟨fun z hz ↦ ?_, fun p hp ↦ ?_⟩, fun p hp q hq n hn h1 h2 ↦ ?_⟩
  · obtain ⟨-, p, hp, n, hn, rfl⟩ := ZFSet.mem_sep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hp, hn⟩
  · obtain ⟨n, hn, hu⟩ := hcf.2 p (hanti.1 hp)
    exact ⟨n, ZFSet.mem_sep.mpr ⟨hn, p, hp, n, (ZFSet.pair_mem_prod.mp (hcf.1 hn)).2, rfl⟩,
      fun m hm ↦ hu m (ZFSet.mem_sep.mp hm).1⟩
  · by_contra hne
    exact hanti.2 p hp q hq hne (h p (hanti.1 hp) q (hanti.1 hq) n (ZFSet.mem_sep.mp h1).1
      (ZFSet.mem_sep.mp h2).1)

end TopologyByExample.Forcing.Narrow
