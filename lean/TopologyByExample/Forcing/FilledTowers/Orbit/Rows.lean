/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FilledTowers.Orbit.Order
public import TopologyByExample.Forcing.FilledTowers.Orbit.Points
public import TopologyByExample.Forcing.HechlerQSet.Separate
import TopologyByExample.Forcing.Definability.Choice
import TopologyByExample.Forcing.MixedIteration.Basic
import TopologyByExample.Forcing.Sequence.Binary

/-!
# Reading the code table in a transitive model

A number codes an initial segment exactly when every bit specified by that
segment is correct. This bounded test defines all the rows together. Restriction
to the untranslated rows gives an ordinary almost disjoint coding.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.MixedTower.Orbit

open TransitiveModel

open Hechler

namespace Layout

variable {V : Set ZFSet.{u}} [TransitiveModel V] {D : Layout.{u}}
  {O C X Z G H g h a i j k : ZFSet.{u}}

/-- The table of codes of the initial segments. -/
def Rows (D : Layout.{u}) (O C G X : ZFSet.{u}) :=
  ∀ g ∈ C, ∀ i ∈ O, ∀ k ∈ ZFSet.omega, Branch X g i k ↔
    ∃ s ∈ rndBinSeqs, s ⊆ D.point G g i ∧ ZFSet.pair s k ∈ D.number

theorem Rows.reads (hr : D.Rows O C G X) : Reads O C X := by
  intro g hg h hh i hi e k hk
  rw [hr _ hg _ hi _ hk, hr _ hh _ hi _ hk, point_agree (D := D) (G := G) e]

theorem Rows.moves (hr : D.Rows O C G X) (hr' : D.Rows O C H Z)
    (hc : Blocks O C) (ha : a ∈ C) (he : D.Acts O a G H) : MovesRows O C X Z a := by
  intro g hg i hi k hk
  rw [hr _ hg _ hi _ hk, hr' _ (hc.add hg ha) _ hi _ hk, he.point_eq hc hi g]

theorem Rows.disjoint (hr : D.Rows O C G X) (hd : D.Valid O)
    (hg : g ∈ C) (hh : h ∈ C) (hi : i ∈ O) (hj : j ∈ O) (hne : D.point G g i ≠ D.point G h j) :
    ¬ Often fun k ↦ Branch X g i k ∧ Branch X h j k := by
  intro ho
  exact Avoid.Codes.finite_common hd.number point_func point_func hne
    (ho.mono fun k hk e ↦ ⟨(hr _ hg _ hi _ hk).mp e.1, (hr _ hh _ hj _ hk).mp e.2⟩)

/-- The sequence with number `k` specifies bits of point `i` after change `g`. -/
def Fits (D : Layout.{u}) (G g i k : ZFSet.{u}) :=
  ∃ s ∈ dom D.number, ZFSet.pair s k ∈ D.number ∧
    ∀ n ∈ ZFSet.omega, ∀ b ∈ zfNat 2, ZFSet.pair n b ∈ s → (D.Mark G g i n ↔ b = zfNat 1)

/-- A bounded description of the table of initial segments. -/
def Gives (D : Layout.{u}) (O C G X : ZFSet.{u}) :=
  ∀ g ∈ C, ∀ i ∈ O, ∀ k ∈ ZFSet.omega, Branch X g i k ↔ D.Fits G g i k

theorem Valid.fits (hd : D.Valid O) : D.Fits G g i k ↔
    ∃ s ∈ rndBinSeqs, s ⊆ D.point G g i ∧ ZFSet.pair s k ∈ D.number := by
  rw [Fits, dom_eq_of_isFunc hd.number.1]
  refine ⟨?_, ?_⟩
  · rintro ⟨s, hs, hk, ht⟩
    refine ⟨_, hs, fun z hz ↦ ?_, hk⟩
    obtain ⟨m, hm, hf⟩ := mem_finSeqs.mp hs
    obtain ⟨n, hn, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hf.1 hz)
    have hn' := isOrdinal_omega.isTransitive _ hm hn
    exact pair_mem_point.mpr ⟨hn', hb, ht _ hn' _ hb hz⟩
  rintro ⟨s, hs, ht, hk⟩
  exact ⟨_, hs, hk, fun _ _ _ _ h ↦ (pair_mem_point.mp (ht h)).2.2⟩

theorem Valid.gives_iff (hd : D.Valid O) : D.Gives O C G X ↔ D.Rows O C G X := by
  simp only [Gives, Rows, hd.fits]

theorem Inside.mark (hd : D.Inside V) (hG : G ∈ V) : Definable3 V (D.Mark G) := by
  obtain ⟨h₁, h₂, h₃, h₄, -⟩ := hd
  unfold Mark left right Value Bit Toggle
  zfdef

theorem Inside.fits (hd : D.Inside V) (hG : G ∈ V) : Definable3 V (D.Fits G) := by
  have hn := hd.number
  have hm := hd.mark hG
  unfold Fits
  zfdef [hm]

theorem exists_rows (hd : D.Inside V) (hG : G ∈ V) (ho : O ∈ V) (hc : C ∈ V) :
    ∃ X ∈ V, X ⊆ ZFSet.prod (ZFSet.prod C O) ZFSet.omega ∧ D.Gives O C G X := by
  let P (z k : ZFSet.{u}) :=
    ∃ g ∈ C, ∃ i ∈ O, z = ZFSet.pair g i ∧ D.Fits G g i k
  have hp : Definable2 V P := by
    have h := hd.fits hG
    unfold P
    zfdef [h]
  refine ⟨_, pairSep_mem hp (prod_mem hc ho) omega_mem,
    Filling.pairSep_subset, fun g hg i hi k hk ↦ ?_⟩
  rw [Branch, pair_mem_pairSep, and_iff_right (ZFSet.pair_mem_prod.mpr ⟨hg, hi⟩),
    and_iff_right hk]
  refine ⟨?_, fun e ↦ ⟨_, hg, _, hi, rfl, e⟩⟩
  rintro ⟨g', -, i', -, eq, e⟩
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp eq
  exact e

theorem exists_codes (hd : D.Inside V) (hv : D.Valid (aleph1In V)) (hG : G ∈ V)
    (hc : Blocks (aleph1In V) C) :
    ∃ x B, Avoid.Codes V x D.number B ∧ ∀ i ∈ aleph1In V, apply x i = D.point G ∅ i := by
  have ho := aleph1In_mem (M := V)
  have hw : ZFSet.omega.{u} ∈ V := omega_mem
  let P (i y : ZFSet.{u}) := ∀ n ∈ ZFSet.omega, ∀ b ∈ zfNat 2,
    ZFSet.pair n b ∈ y ↔ (D.Mark G ∅ i n ↔ b = zfNat 1)
  have hp : Definable2 V P := by
    have h := hd.mark hG
    unfold P
    zfdef [h]
  obtain ⟨x, hx, hxf, he⟩ := exists_selector_of_definable ho cantorRealsIn_mem hp fun i hi ↦
    ⟨_, mem_cantorRealsIn.mpr ⟨point_mem hd hG (empty_mem V) (trans ho hi), point_func⟩,
      fun n hn b hb ↦ by rw [pair_mem_point, and_iff_right hn, and_iff_right hb]⟩
  have hs (i) (hi : i ∈ aleph1In V) : apply x i = D.point G ∅ i := by
    have h1 := (mem_cantorRealsIn.mp (apply_mem_codomain hxf hi)).2.1
    refine ZFSet.ext fun z ↦ ⟨fun hz ↦ ?_, fun hz ↦ ?_⟩
    · obtain ⟨n, hn, b, hb, rfl⟩ := ZFSet.mem_prod.mp (h1 hz)
      exact pair_mem_point.mpr ⟨hn, hb, (he i hi n hn b hb).mp hz⟩
    obtain ⟨n, hn, b, hb, rfl⟩ := ZFSet.mem_prod.mp (point_func.1 hz)
    exact (he i hi n hn b hb).mpr (pair_mem_point.mp hz).2.2
  have hd' : Definable2 V (D.Fits G ∅) := by
    have h := hd.fits hG
    zfdef [h]
  refine ⟨x, _, ⟨hx, hd.number, pairSep_mem hd' ho hw, hxf, ?_, hv.number.1,
    fun s hs t ht k hk ↦ hv.number.2 s hs t ht k
      (ZFSet.pair_mem_prod.mp (hv.number.1.1 hk)).2 hk, ?_⟩, hs⟩
  · intro i hi j hj eq
    rw [hs i hi, hs j hj] at eq
    exact ((hv.eq_iff hc hc.empty hc.empty hi hj).mp eq).1
  intro i hi k
  rw [pair_mem_pairSep, and_iff_right hi, hs i hi, hv.fits]
  exact and_iff_right_of_imp fun ⟨s, hs, _, hk⟩ ↦ (ZFSet.pair_mem_prod.mp (hv.number.1.1 hk)).2

theorem Rows.often (hr : D.Rows O C G X) (hd : D.Inside V) (hv : D.Valid O) (hG : G ∈ V)
    (ho : O = aleph1In V) (hc : Blocks O C) (hi : i ∈ O) :
    Often fun k ↦ Branch X ∅ i k := by
  subst O
  obtain ⟨x, B, hb, he⟩ := exists_codes hd hv hG hc
  refine (hb.often hi).mono fun k hk h ↦ (hr _ hc.empty _ hi _ hk).mpr ?_
  rw [← he _ hi]
  exact (hb.mem_iff _ hi _).mp h

end Layout

end TopologyByExample.Forcing.MixedTower.Orbit
