/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Universe.Properties
import TopologyByExample.Forcing.Constructible.Axioms
import TopologyByExample.Forcing.Layer028
import TopologyByExample.Forcing.TreeIteration.SouslinDistributive

/-!
# Catching sequences of sets

Let `r` be a relation between `W` and a countable set `I`, with rows `r_ξ ⊆ I` for `ξ ∈ W`, and let
`E` be a family of subsets of `I`. The rows catch `E` in a model `N` if for every unbounded `Y ⊆ W`
in `N` some member of `E` is covered by the rows `r_ξ` with `ξ ∈ Y`.

Two cases matter. Let the rows be the sets of finite initial segments of the reals `x_ξ` for
`ξ < ω₁`.

* If the members of `E` are the cones in the tree of finite sequences, then no nowhere dense set
  contains uncountably many of the `x_ξ`. So `non(ℳ) = ℵ₁`.
* If `E` consists of the rows with index outside a set `A`, then `{x_ξ : ξ ∈ A}` is not the trace
  of a countable union of closed sets on the set of all `x_ξ`.

The property is kept by an extension without new subsets of `I`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

/-- Every unbounded subset of `W` in `N` has a member of `E` covered by its rows. -/
@[expose] def Catches (W r E : ZFSet.{u}) (N : Set ZFSet.{u}) : Prop :=
  ∀ Y ∈ N, Y ⊆ W → (∀ β ∈ W, ∃ ξ ∈ Y, β ∈ ξ) →
    ∃ e ∈ E, ∀ i ∈ e, ∃ ξ ∈ Y, ZFSet.pair ξ i ∈ r

/-- An extension without new subsets of `I` keeps the property. -/
theorem Catches.of_no_new {W I r E : ZFSet.{u}} {N N' : Set ZFSet.{u}} [TransitiveModel N]
    [TransitiveModel N'] (h : Catches W r E N) (hN : N ⊆ N') (hW : W ∈ N) (hI : I ∈ N)
    (hr : r ∈ N) (hE : ∀ e ∈ E, e ⊆ I) (hn : ∀ C ∈ N', C ⊆ I → C ∈ N) : Catches W r E N' := by
  intro Y hY hYW hu
  let U := ZFSet.sep (fun i ↦ ∃ ξ ∈ Y, ZFSet.pair ξ i ∈ r) I
  have hU : U ∈ N := hn U (sep_mem_of_definable
    (((PureDelta0.bex 1 (PureDelta0.pair_mem 0 1 3)).toDefinable1 (M := N') [Y, r]
      (by simp [hY, hN hr])).of_iff fun _ _ ↦ Iff.rfl) (hN hI)) ZFSet.sep_subset
  let Y' := ZFSet.sep (fun ξ ↦ ∀ i ∈ I, ZFSet.pair ξ i ∈ r → i ∈ U) W
  have hY' : Y' ∈ N := sep_mem_of_definable
    (((PureDelta0.ball 1 ((PureDelta0.pair_mem 1 0 3).imp (PureDelta0.mem 0 4))).toDefinable1
      (M := N) [I, r, U] (by simp [hI, hr, hU])).of_iff fun _ _ ↦ Iff.rfl) hW
  obtain ⟨e, he, hc⟩ := h Y' hY' ZFSet.sep_subset fun β hβ ↦ by
    obtain ⟨ξ, hξ, hβξ⟩ := hu β hβ
    exact ⟨ξ, ZFSet.mem_sep.mpr ⟨hYW hξ, fun i hi hr ↦ ZFSet.mem_sep.mpr ⟨hi, ξ, hξ, hr⟩⟩, hβξ⟩
  refine ⟨e, he, fun i hi ↦ ?_⟩
  obtain ⟨ξ, hξ, hri⟩ := hc i hi
  exact (ZFSet.mem_sep.mp ((ZFSet.mem_sep.mp hξ).2 i (hE e he hi) hri)).2

variable {N : Set ZFSet.{u}} [TransitiveModel N]

/-- If an unbounded set of countable ordinals is a union of countably many sets given by a
definable relation, then one of them is unbounded. -/
theorem exists_unbounded_piece {I A : ZFSet.{u}} (hI : I ∈ N) (hc : IsCountableIn N I)
    (hA : A ∈ N) {R : ZFSet.{u} → ZFSet.{u} → Prop} (hR : Definable2 N R)
    (hu : ∀ β ∈ aleph1In N, ∃ ξ ∈ A, β ∈ ξ) (hAW : A ⊆ aleph1In N)
    (h : ∀ ξ ∈ A, ∃ i ∈ I, R i ξ) :
    ∃ i ∈ I, ∀ β ∈ aleph1In N, ∃ ξ ∈ A, R i ξ ∧ β ∈ ξ := by
  by_contra! hno
  have hD : Definable2 N (fun i β ↦ ∀ ξ ∈ A, R i ξ → β ∉ ξ) :=
    (DefinablePred.ball_const trans hA ((hR.reindex (fun | 0 => 1 | _ => 0)).imp
      (DefinablePred.mem nonempty 2 0).not)).of_iff fun _ _ ↦ Iff.rfl
  obtain ⟨α, hα, hb⟩ := exists_countable_bound hI hc hD hno
  obtain ⟨ξ, hξ, hαξ⟩ := hu α hα
  obtain ⟨i, hi, hiξ⟩ := h ξ hξ
  obtain ⟨γ, hγ, hγi⟩ := hb i hi
  exact hγi ξ hξ hiξ ((isOrdinal_aleph1In.mem (hAW hξ)).isTransitive _ hαξ hγ)

/-- The initial segments of a sequence of reals. -/
@[expose] noncomputable def segments (W x : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun z ↦ ∃ ξ ∈ W, ∃ t ∈ rndBinSeqs, z = ZFSet.pair ξ t ∧
    ∃ y ∈ ran x, ZFSet.pair ξ y ∈ x ∧ t ⊆ y) (ZFSet.prod W rndBinSeqs)

/-- A finite sequence is in the row of `ξ` when it is an initial segment of the term `ξ`. -/
theorem mem_segments {W x ξ t : ZFSet.{u}} : ZFSet.pair ξ t ∈ segments W x ↔
    ξ ∈ W ∧ t ∈ rndBinSeqs ∧ ∃ y, ZFSet.pair ξ y ∈ x ∧ t ⊆ y := by
  rw [segments, ZFSet.mem_sep, ZFSet.pair_mem_prod]
  constructor
  · rintro ⟨⟨h1, h2⟩, ξ', -, t', -, he, y, -, h3, h4⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact ⟨h1, h2, y, h3, h4⟩
  · rintro ⟨h1, h2, y, h3, h4⟩
    exact ⟨⟨h1, h2⟩, ξ, h1, t, h2, rfl, y, mem_ran.mpr ⟨ξ, h3⟩, h3, h4⟩

/-- The initial segments are finite binary sequences. -/
theorem segments_subset {W x : ZFSet.{u}} : segments W x ⊆ ZFSet.prod W rndBinSeqs :=
  ZFSet.sep_subset

/-- The relation of initial segments belongs to each model containing the sequence. -/
theorem segments_mem {W x : ZFSet.{u}} (hW : W ∈ N) (hx : x ∈ N) : segments W x ∈ N := by
  have hB := rndBinSeqs_mem (M := N)
  have h : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ∃ ξ ∈ ρ 1, ∃ t ∈ ρ 2, ρ 0 = ZFSet.pair ξ t ∧
      ∃ y ∈ ran (ρ 3), ZFSet.pair ξ y ∈ ρ 3 ∧ t ⊆ y) :=
    PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
      (PureDelta0.bex_ran 5 ((PureDelta0.pair_mem 2 0 6).and (PureDelta0.subset 1 0)))))
  exact sep_mem_of_definable ((h.toDefinable1 (M := N) [W, rndBinSeqs, x]
    (by simp [hW, hB, hx])).of_iff fun _ _ ↦ Iff.rfl) (prod_mem hW hB)

/-- The family of cones in the tree of finite binary sequences. -/
@[expose] noncomputable def cones : ZFSet.{u} :=
  ZFSet.sep (fun e ↦ ∃ s ∈ rndBinSeqs, ∀ t ∈ rndBinSeqs, s ⊆ t → t ∈ e)
    (ZFSet.powerset rndBinSeqs)

/-- Cones consist of finite binary sequences. -/
theorem subset_of_mem_cones {e : ZFSet.{u}} (he : e ∈ cones) : e ⊆ rndBinSeqs :=
  ZFSet.mem_powerset.mp (ZFSet.mem_sep.mp he).1

/-- A sequence of reals which catches the cones witnesses `non(ℳ) = ℵ₁`. -/
theorem Catches.meagreUniformityEqAleph1In {x : ZFSet.{u}} (hx : x ∈ N)
    (hxf : ZFSet.IsFunc (aleph1In N) (cantorRealsIn N) x)
    (h : Catches (aleph1In N) (segments (aleph1In N) x) cones N) :
    MeagreUniformityEqAleph1In N := by
  have hW := aleph1In_mem (M := N)
  have hxi := isFunction_of_isFunc hxf
  have hran : ran x ⊆ cantorRealsIn N := fun y hy ↦ by
    obtain ⟨ξ, hξ⟩ := mem_ran.mp hy
    exact (ZFSet.pair_mem_prod.mp (hxf.1 hξ)).2
  refine ⟨ran x, ran_mem hx, hasInjectionIn_ran_of_func hW hx hxf, hran, fun ℱ hℱ hc hT ↦ ?_⟩
  by_contra! hno
  have hR : Definable2 N (fun T ξ ↦ ∀ t ∈ rndBinSeqs, ZFSet.pair ξ t ∈ segments (aleph1In N) x →
      t ∈ T) :=
    ((PureDelta0.ball 2 ((PureDelta0.pair_mem 2 0 4).imp (PureDelta0.mem 0 1))).toDefinable2
      (M := N) [rndBinSeqs, segments (aleph1In N) x] (by
        simp [rndBinSeqs_mem (M := N), segments_mem hW hx])).of_iff fun _ _ ↦ Iff.rfl
  obtain ⟨T, hTℱ, hTu⟩ := exists_unbounded_piece hℱ hc hW hR
    (fun β hβ ↦ ⟨_, (isLimitOrdinal_aleph1In (M := N)).2.2 β hβ, ZFSet.mem_insert _ _⟩)
    (fun _ h ↦ h) fun ξ hξ ↦ by
      obtain ⟨y, hy, -⟩ := hxf.2 ξ hξ
      obtain ⟨T, hT, hyT⟩ := hno y (mem_ran.mpr ⟨ξ, hy⟩)
      refine ⟨T, hT, fun t ht htr ↦ ?_⟩
      obtain ⟨-, -, y', hy', hty⟩ := mem_segments.mp htr
      exact hyT t ht (hxi.2 _ _ _ hy' hy ▸ hty)
  obtain ⟨e, he, hce⟩ := h _ (sep_mem_of_definable
    (.of_iff (hR.spec (trans hℱ hTℱ)) fun _ _ ↦ Iff.rfl) hW) ZFSet.sep_subset
    fun β hβ ↦ by
      obtain ⟨ξ, hξ, h1, h2⟩ := hTu β hβ
      exact ⟨ξ, ZFSet.mem_sep.mpr ⟨hξ, h1⟩, h2⟩
  obtain ⟨s, hs, hse⟩ := (ZFSet.mem_sep.mp he).2
  obtain ⟨t, ht, hst, htT⟩ := (hT T hTℱ).2 s hs
  obtain ⟨ξ, hξ, hr⟩ := hce t (hse t ht hst)
  exact htT ((ZFSet.mem_sep.mp hξ).2 t ht hr)

/-- The rows of `r` with index outside `A`. -/
@[expose] noncomputable def rowsOff (W I r A : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun e ↦ ∃ j ∈ W, j ∉ A ∧ e = ZFSet.sep (fun i ↦ ZFSet.pair j i ∈ r) I)
    (ZFSet.powerset I)

/-- Rows are subsets of `I`. -/
theorem subset_of_mem_rowsOff {W I r A e : ZFSet.{u}} (he : e ∈ rowsOff W I r A) : e ⊆ I :=
  ZFSet.mem_powerset.mp (ZFSet.mem_sep.mp he).1

/-- The row of an index outside `A` belongs to the family. -/
theorem row_mem_rowsOff {W I r A j : ZFSet.{u}} (hj : j ∈ W) (hA : j ∉ A) :
    ZFSet.sep (fun i ↦ ZFSet.pair j i ∈ r) I ∈ rowsOff W I r A :=
  ZFSet.mem_sep.mpr ⟨ZFSet.mem_powerset.mpr ZFSet.sep_subset, j, hj, hA, rfl⟩

/-- If the initial segments of an injective sequence of reals catch the rows outside an unbounded
set `A`, then the set of points of the sequence is not a `Q`-set. -/
theorem Catches.not_isQSetIn {x X A : ZFSet.{u}} (hx : x ∈ N)
    (hxi : IsInjection (aleph1In N) X x) (hA : A ∈ N) (hAW : A ⊆ aleph1In N)
    (hu : ∀ β ∈ aleph1In N, ∃ ξ ∈ A, β ∈ ξ)
    (h : Catches (aleph1In N) (segments (aleph1In N) x)
      (rowsOff (aleph1In N) rndBinSeqs (segments (aleph1In N) x) A) N) : ¬ IsQSetIn N X := by
  rintro ⟨-, hQ⟩
  have hW := aleph1In_mem (M := N)
  have hxf := isFunction_of_isFunc hxi.1
  have hX {ξ y : ZFSet.{u}} (h : ZFSet.pair ξ y ∈ x) := ZFSet.pair_mem_prod.mp (hxi.1.1 h)
  have hD : Definable1 N (fun y ↦ ∃ ξ ∈ A, ZFSet.pair ξ y ∈ x) :=
    ((PureDelta0.bex 1 (PureDelta0.pair_mem 0 1 3)).toDefinable1 (M := N) [A, x]
      (by simp [hA, hx])).of_iff fun _ _ ↦ Iff.rfl
  obtain ⟨ℱ, hℱ, hc, hAℱ⟩ := hQ _ (sep_mem_of_definable hD (ran_mem hx)) fun y hy ↦ by
    obtain ⟨ξ, hξ⟩ := mem_ran.mp (ZFSet.mem_sep.mp hy).1
    exact (hX hξ).2
  have hR : Definable2 N (fun T ξ ↦ ∀ t ∈ rndBinSeqs, ZFSet.pair ξ t ∈ segments (aleph1In N) x →
      t ∈ T) :=
    ((PureDelta0.ball 2 ((PureDelta0.pair_mem 2 0 4).imp (PureDelta0.mem 0 1))).toDefinable2
      (M := N) [rndBinSeqs, segments (aleph1In N) x] (by
        simp [rndBinSeqs_mem (M := N), segments_mem hW hx])).of_iff fun _ _ ↦ Iff.rfl
  obtain ⟨T, hTℱ, hTu⟩ := exists_unbounded_piece hℱ hc hA hR hu hAW fun ξ hξ ↦ by
    obtain ⟨y, hy, -⟩ := hxi.1.2 ξ (hAW hξ)
    obtain ⟨T, hT, hyT⟩ := (hAℱ y (hX hy).2).mp
      (ZFSet.mem_sep.mpr ⟨mem_ran.mpr ⟨ξ, hy⟩, ξ, hξ, hy⟩)
    refine ⟨T, hT, fun t ht htr ↦ ?_⟩
    obtain ⟨-, -, y', hy', hty⟩ := mem_segments.mp htr
    exact hyT t ht (hxf.2 _ _ _ hy' hy ▸ hty)
  obtain ⟨e, he, hce⟩ := h _ (sep_mem_of_definable
    (.of_iff (hR.spec (trans hℱ hTℱ)) fun _ _ ↦ Iff.rfl) hA)
    (fun _ h ↦ hAW (ZFSet.mem_sep.mp h).1) fun β hβ ↦ by
      obtain ⟨ξ, hξ, h1, h2⟩ := hTu β hβ
      exact ⟨ξ, ZFSet.mem_sep.mpr ⟨hξ, h1⟩, h2⟩
  obtain ⟨j, hj, hjA, rfl⟩ := (ZFSet.mem_sep.mp he).2
  obtain ⟨y, hy, -⟩ := hxi.1.2 j hj
  obtain ⟨-, ξ, hξ, hξy⟩ := ZFSet.mem_sep.mp ((hAℱ y (hX hy).2).mpr ⟨T, hTℱ, fun t ht hty ↦ by
    obtain ⟨ξ, hξ, hr⟩ := hce t (ZFSet.mem_sep.mpr ⟨ht, mem_segments.mpr ⟨hj, ht, y, hy, hty⟩⟩)
    exact (ZFSet.mem_sep.mp hξ).2 t ht hr⟩)
  exact hjA (hxi.2 j hj ξ (hAW hξ) y (hX hy).2 hy hξy ▸ hξ)

end TopologyByExample.Forcing
