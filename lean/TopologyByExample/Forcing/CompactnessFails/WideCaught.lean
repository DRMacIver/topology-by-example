/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.HechlerSouslin.Traces
public import TopologyByExample.Forcing.RandomTreeIteration.Labels
public import TopologyByExample.Forcing.CompactnessFails.WideChain
public import TopologyByExample.Forcing.LongMixedTower.WidePad
import TopologyByExample.Forcing.CanjarIteration.Definable
import TopologyByExample.Forcing.MixedIteration.Basic
import all TopologyByExample.Forcing.RandomTreeIteration.Labels

/-!
# Catching with labels and large posets

The rows of a relation `r` on `ω₁ × I` catch a family `E` with labels, as in
`TopologyByExample.Forcing.RandomTreeIteration.Labels`. This file shows that forcing with a poset on
a set `O`, which may be larger than `ω₁`, preserves this in three cases:

* `Clustered.covers_or_bounds`: the poset has a clustered colouring;
* `Linked.covers_or_bounds`: the poset has a linked colouring with labels;
* `CountableTraces.covers_or_bounds`: the poset is ccc and has countable traces.

In the last two cases the poset is an order on `ω₁`, padded to `O`. In each case densely many
conditions decide in one of two ways a name of a set of pairs of an index and a label, and
`CatchesLabelled.of_tables` deduces the preservation.

The proof in the third case is as follows. For `i ∈ I` and a neighbourhood `V` let `D(i, V)` be the
set of conditions which put into the named set a pair whose row contains `i` and whose label is in
`V`, and choose a countable predense part of the set of conditions incompatible with `D(i, V)`.
Uncountably many conditions which name different indices have the same trace on the union of these
countable sets. Catch `E` by the rows of these indices. Each of the conditions is in `D(i, V)` for
some `i` and `V`, and hence all of them force that the generic filter meets this `D(i, V)`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel CanjarIteration

/-- The condition `q` forces that the set of pairs named by the table `T` catches `E`. Here `O` is
the set of conditions. -/
@[expose] def CoversOn (O W Z F r E R T q : ZFSet.{u}) : Prop :=
  ∃ η ∈ W, ∃ y ∈ Z, ZFSet.pair q (ZFSet.pair η y) ∈ T ∧ ∃ e ∈ E, ∀ V ∈ F, (∀ n ∈ V, n ∉ y) →
    ∀ i ∈ e, ∀ q' ∈ O, ZFSet.pair q' q ∈ R → ∃ ρ ∈ O, ZFSet.pair ρ q' ∈ R ∧
      ∃ ξ ∈ W, ∃ y' ∈ Z, ZFSet.pair ρ (ZFSet.pair ξ y') ∈ T ∧ ZFSet.pair ξ i ∈ r ∧ ∀ n ∈ V, n ∉ y'

/-- The condition `q` forces the indices in the set named by the table `T` to be bounded. -/
@[expose] def BoundsOn (O W Z R T q : ZFSet.{u}) : Prop :=
  ∃ γ ∈ W, ∀ ζ ∈ O, ZFSet.pair ζ q ∈ R → ∀ ξ ∈ W, ∀ y ∈ Z, ZFSet.pair ζ (ZFSet.pair ξ y) ∈ T →
    γ ∉ ξ

variable {O W Z F I r E R T c : ZFSet.{u}} {N : Set ZFSet.{u}} [TransitiveModel N]

/-- An extension by a filter `H` in which all sets of pairs have tables keeps the property if
densely many conditions decide each table. -/
theorem CatchesLabelled.of_tables {N' : Set ZFSet.{u}} {H : ZFSet.{u}} (hO : O ∈ N) (hR : R ∈ N)
    (hW : W ∈ N) (hZ : Z ∈ N) (hF : F ∈ N) (hr : r ∈ N) (hE : E ∈ N) (hHO : H ⊆ O)
    (hrefl : ∀ ζ ∈ O, ZFSet.pair ζ ζ ∈ R)
    (htr : ∀ ξ η ζ, ZFSet.pair ξ η ∈ R → ZFSet.pair η ζ ∈ R → ZFSet.pair ξ ζ ∈ R)
    (hdir : ∀ ξ ∈ H, ∀ η ∈ H, ∃ ζ ∈ H, ZFSet.pair ζ ξ ∈ R ∧ ZFSet.pair ζ η ∈ R)
    (hgen : ∀ D ∈ N, (∀ ξ ∈ O, ∃ η ∈ D, η ∈ O ∧ ZFSet.pair η ξ ∈ R) → ∃ ξ ∈ H, ξ ∈ D)
    (htab : ∀ Y ∈ N', ∃ T ∈ N,
      (∀ ζ ζ' i, ZFSet.pair ζ' ζ ∈ R → ZFSet.pair ζ i ∈ T → ZFSet.pair ζ' i ∈ T) ∧
      ∀ i ∈ ZFSet.prod W Z, i ∈ Y ↔ ∃ ζ ∈ H, ZFSet.pair ζ i ∈ T)
    (h : ∀ T ∈ N, (∀ ζ ζ' i, ZFSet.pair ζ' ζ ∈ R → ZFSet.pair ζ i ∈ T → ZFSet.pair ζ' i ∈ T) →
      ∀ η ∈ O, ∃ q ∈ O, ZFSet.pair q η ∈ R ∧ (CoversOn O W Z F r E R T q ∨ BoundsOn O W Z R T q)) :
    CatchesLabelled W Z F r E N' := by
  intro Y hY hYs hu
  obtain ⟨T, hT, hTd, hTY⟩ := htab Y hY
  obtain ⟨q, hqH, hqD⟩ := hgen (ZFSet.sep (fun q ↦
      CoversOn O W Z F r E R T q ∨ BoundsOn O W Z R T q) O) (sep_mem' hO (by
      unfold CoversOn BoundsOn
      definable_terms)) fun η hη ↦ by
    obtain ⟨q, hq, hqη, h⟩ := h T hT hTd η hη
    exact ⟨q, ZFSet.mem_sep.mpr ⟨hq, h⟩, hq, hqη⟩
  obtain ⟨hqO, hq | ⟨γ, hγ, hq⟩⟩ := ZFSet.mem_sep.mp hqD
  swap
  · obtain ⟨ξ, y, hξy, hγξ⟩ := hu γ hγ
    obtain ⟨hξ, hy⟩ := ZFSet.pair_mem_prod.mp (hYs hξy)
    obtain ⟨p, hp, hpT⟩ := (hTY _ (hYs hξy)).mp hξy
    obtain ⟨v, hv, hvp, hvq⟩ := hdir p hp q hqH
    exact (hq _ (hHO hv) hvq ξ hξ y hy (hTd _ _ _ hvp hpT) hγξ).elim
  obtain ⟨η, hη, y, hy, hqT, e, he, hq⟩ := hq
  refine ⟨η, y, (hTY _ (ZFSet.pair_mem_prod.mpr ⟨hη, hy⟩)).mpr ⟨q, hqH, hqT⟩, e, he,
    fun V hV ha i hie ↦ ?_⟩
  have hiN := trans (trans hE he) hie
  have hVN := trans hF hV
  have hqN := trans hO hqO
  obtain ⟨p, hpH, hpD⟩ := hgen (ZFSet.sep (fun θ ↦
      (∃ ξ ∈ W, ∃ y' ∈ Z, ZFSet.pair θ (ZFSet.pair ξ y') ∈ T ∧
        ZFSet.pair ξ i ∈ r ∧ ∀ n ∈ V, n ∉ y') ∨
      ¬ ∃ ρ ∈ O, ZFSet.pair ρ θ ∈ R ∧ ZFSet.pair ρ q ∈ R) O) (sep_mem' hO (by definable_terms))
      fun ζ hζ ↦ by
    by_cases hcomp : ∃ ρ ∈ O, ZFSet.pair ρ ζ ∈ R ∧ ZFSet.pair ρ q ∈ R
    · obtain ⟨ρ, hρ, hρζ, hρq⟩ := hcomp
      obtain ⟨σ, hσ, hσρ, h2⟩ := hq V hV ha i hie ρ hρ hρq
      exact ⟨σ, ZFSet.mem_sep.mpr ⟨hσ, .inl h2⟩, hσ, htr _ _ _ hσρ hρζ⟩
    · exact ⟨ζ, ZFSet.mem_sep.mpr ⟨hζ, .inr hcomp⟩, hζ, hrefl ζ hζ⟩
  rcases (ZFSet.mem_sep.mp hpD).2 with ⟨ξ, hξ, y', hy', h2, h3, h4⟩ | h2
  · exact ⟨ξ, y', (hTY _ (ZFSet.pair_mem_prod.mpr ⟨hξ, hy'⟩)).mpr ⟨p, hpH, h2⟩, h3, h4⟩
  · obtain ⟨v, hv, hvp, hvq⟩ := hdir p hpH q hqH
    exact (h2 ⟨_, hHO hv, hvp, hvq⟩).elim

section Clustered

/-- If a condition does not force the indices to be bounded, then the conditions of some colour
below it name unboundedly many indices. -/
private theorem exists_colour_on (hO : O ∈ N) (hW : W = aleph1In N) (hZ : Z ∈ N) (hR : R ∈ N)
    (hT : T ∈ N) (hc : c ∈ N) (hcf : ZFSet.IsFunc O ZFSet.omega c) {η : ZFSet.{u}} (hη : η ∈ O)
    (hno : ¬ BoundsOn O W Z R T η) :
    ∃ n ∈ ZFSet.omega.{u}, ∀ β ∈ W, ∃ ξ ∈ W, β ∈ ξ ∧ ∃ y ∈ Z, ∃ z ∈ O, ZFSet.pair z n ∈ c ∧
      ZFSet.pair z η ∈ R ∧ ZFSet.pair z (ZFSet.pair ξ y) ∈ T := by
  have hWN : W ∈ N := hW ▸ aleph1In_mem
  have hηN := trans hO hη
  let A := ZFSet.sep (fun ξ ↦ ∃ y ∈ Z, ∃ z ∈ O, ZFSet.pair z η ∈ R ∧
    ZFSet.pair z (ZFSet.pair ξ y) ∈ T) W
  have hA : A ∈ N := sep_mem' hWN (by definable_terms)
  have hRn : Definable2 N (fun n ξ ↦ ∃ y ∈ Z, ∃ z ∈ O, ZFSet.pair z n ∈ c ∧ ZFSet.pair z η ∈ R ∧
      ZFSet.pair z (ZFSet.pair ξ y) ∈ T) := by
    unfold Definable2
    definable_terms
  obtain ⟨n, hn, h⟩ := exists_unbounded_piece (N := N) omega_mem isCountableIn_omega hA hRn
    (fun β hβ ↦ by
      by_contra! hb
      exact hno ⟨β, hW ▸ hβ, fun ζ hζ hle ξ hξ y hy h ↦
        hb ξ (ZFSet.mem_sep.mpr ⟨hξ, y, hy, ζ, hζ, hle, h⟩)⟩) (hW ▸ ZFSet.sep_subset) fun ξ hξ ↦ by
      obtain ⟨-, y, hy, z, hz, h1, h2⟩ := ZFSet.mem_sep.mp hξ
      obtain ⟨n, hn, -⟩ := hcf.2 z hz
      exact ⟨n, (ZFSet.pair_mem_prod.mp (hcf.1 hn)).2, y, hy, z, hz, hn, h1, h2⟩
  refine ⟨n, hn, fun β hβ ↦ ?_⟩
  obtain ⟨ξ, hξ, h, hβξ⟩ := h β (hW ▸ hβ)
  exact ⟨ξ, (ZFSet.mem_sep.mp hξ).1, hβξ, h⟩

/-- For a clustered colouring, densely many conditions decide the name in one of the two ways. -/
theorem Clustered.covers_or_bounds (hO : O ∈ N) (hW : W = aleph1In N) (hZ : Z ∈ N) (hr : r ∈ N)
    (hR : R ∈ N) (hT : T ∈ N) (hc : c ∈ N)
    (hFb : ∀ O ∈ F, ∃ k ∈ ZFSet.omega.{u}, O ⊆ k)
    (hFs : ∀ y ∈ Z, ∀ k ∈ ZFSet.omega.{u}, k \ y ∈ F)
    (hrefl : ∀ ζ ∈ O, ZFSet.pair ζ ζ ∈ R)
    (htr : ∀ ξ η ζ, ZFSet.pair ξ η ∈ R → ZFSet.pair η ζ ∈ R → ZFSet.pair ξ ζ ∈ R)
    (hTd : ∀ ζ ζ' i, ZFSet.pair ζ' ζ ∈ R → ZFSet.pair ζ i ∈ T → ZFSet.pair ζ' i ∈ T)
    (hcol : Clustered N O R c) (hs : Spined N W I r E) (h : CatchesLabelled W Z F r E N)
    {η₀ : ZFSet.{u}} (hη₀ : η₀ ∈ O) :
    ∃ q ∈ O, ZFSet.pair q η₀ ∈ R ∧
      (CoversOn O W Z F r E R T q ∨ BoundsOn O W Z R T q) := by
  by_cases hno : BoundsOn O W Z R T η₀
  · exact ⟨η₀, hη₀, hrefl _ hη₀, .inr hno⟩
  obtain ⟨n, hn, hu⟩ := exists_colour_on hO hW hZ hR hT hc hcol.func hη₀ hno
  have hWN : W ∈ N := hW ▸ aleph1In_mem
  have hω : ZFSet.omega.{u} ∈ N := omega_mem
  have hηN := trans hO hη₀
  have hnN := trans hω hn
  let A := ZFSet.pairSep (fun ξ y ↦ ∃ z ∈ O, ZFSet.pair z n ∈ c ∧ ZFSet.pair z η₀ ∈ R ∧
    ZFSet.pair z (ZFSet.pair ξ y) ∈ T) W Z
  have hA : A ∈ N := pairSep_mem (by
    unfold Definable2
    definable_terms) hWN hZ
  obtain ⟨η, y, hηy, e, he, hcov⟩ := h A hA (fun z hz ↦ by
    obtain ⟨ξ, hξ, y, hy, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hξ, hy⟩) fun β hβ ↦ by
      obtain ⟨ξ, hξ, hβξ, y, hy, h⟩ := hu β hβ
      exact ⟨ξ, y, Filling.pair_mem_pairSep.mpr ⟨hξ, hy, h⟩, hβξ⟩
  obtain ⟨hη, hy, z₀, hz₀, hz₀n, hz₀η, hz₀T⟩ := Filling.pair_mem_pairSep.mp hηy
  obtain ⟨σ, hσ, hσf, hσe, hσs⟩ := hs e he
  have hyN := trans hZ hy
  have hσp {j : ZFSet.{u}} (hj : j ∈ ZFSet.omega) : ZFSet.pair j (apply σ j) ∈ σ :=
    pair_apply_mem (isFunction_of_isFunc hσf) ((dom_eq_of_isFunc hσf).symm ▸ hj)
  have hran : ran σ ∈ N := ran_mem hσ
  -- Conditions with labels closer and closer to `y`, whose rows contain the terms of the spine.
  have hP : Definable2 N (fun j z ↦ ZFSet.pair z n ∈ c ∧ ∃ ξ ∈ W, ∃ y' ∈ Z,
      ZFSet.pair z (ZFSet.pair ξ y') ∈ T ∧ (∃ i ∈ ran σ, ZFSet.pair j i ∈ σ ∧ ZFSet.pair ξ i ∈ r) ∧
        ∀ m ∈ j, m ∉ y → m ∉ y') := by
    unfold Definable2
    definable_terms
  obtain ⟨z, hz, hzf, hzs⟩ := exists_selector_of_definable hω hO hP fun j hj ↦ by
    obtain ⟨ξ, y', h1, h2, h3⟩ := hcov _ (hFs y hy j hj) (fun m hm ↦ (ZFSet.mem_sdiff.mp hm).2) _
      (hσe j hj)
    obtain ⟨hξ, hy', z, hz, h4, -, h5⟩ := Filling.pair_mem_pairSep.mp h1
    exact ⟨z, hz, h4, ξ, hξ, y', hy', h5, ⟨_, mem_ran.mpr ⟨j, hσp hj⟩, hσp hj, h2⟩,
      fun m hm hmy ↦ h3 m (ZFSet.mem_sdiff.mpr ⟨hm, hmy⟩)⟩
  obtain ⟨q, hq, hqz, hqc⟩ := hcol.cluster z hz hzf n hn z₀ hz₀ hz₀n fun j hj ↦ (hzs j hj).1
  refine ⟨q, hq, htr _ _ _ hqz hz₀η, .inl ⟨η, hη, y, hy, hTd _ _ _ hqz hz₀T, e, he,
    fun O hO ha i hi q' hq' hle ↦ ?_⟩⟩
  obtain ⟨k, hk, hkr⟩ := hσs i hi
  obtain ⟨l, hl, hOl⟩ := hFb O hO
  obtain ⟨m, hm, hkm, hlm⟩ : ∃ m ∈ ZFSet.omega.{u}, k ⊆ m ∧ l ⊆ m := by
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
    obtain ⟨l, rfl⟩ := mem_omega_iff.mp hl
    exact ⟨_, zfNat_mem_omega (max k l), zfNat_subset_iff.mpr (le_max_left k l),
      zfNat_subset_iff.mpr (le_max_right k l)⟩
  obtain ⟨j, hj, hmj, ρ, hρ, hρq, hρz⟩ := hqc q' hq' hle m hm
  obtain ⟨-, ξ, hξ, y', hy', hzξ, ⟨i', -, hi', hri⟩, hyy'⟩ := hzs j hj
  refine ⟨ρ, hρ, hρq, ξ, hξ, y', hy', hTd _ _ _ hρz hzξ, hkr j hj (hkm.trans hmj) ξ hξ ?_,
    fun a haO ↦ hyy' a (hmj (hlm (hOl haO))) (ha a haO)⟩
  rwa [(isFunction_of_isFunc hσf).2 _ _ _ (hσp hj) hi']

end Clustered

section Padded

open HechlerSouslin

/-- A decision for an order on `W` gives one for the padded order. -/
private theorem decide_pad (hWO : W ⊆ O) (h0 : ∅ ∈ W) (hrefl : ∀ ζ ∈ W, ZFSet.pair ζ ζ ∈ R)
    (hTd : ∀ ζ ζ' i, ZFSet.pair ζ' ζ ∈ pad W R O → ZFSet.pair ζ i ∈ T → ZFSet.pair ζ' i ∈ T)
    {η : ZFSet.{u}} (hη : η ∈ O) (h : ∃ q ∈ W, ZFSet.pair q (ret W η) ∈ R ∧
      (CoversOn W W Z F r E R T q ∨ BoundsOn W W Z R T q)) :
    ∃ q ∈ O, ZFSet.pair q η ∈ pad W R O ∧
      (CoversOn O W Z F r E (pad W R O) T q ∨ BoundsOn O W Z (pad W R O) T q) := by
  have hpad {ρ ζ : ZFSet.{u}} (hζ : ζ ∈ O) (hρ : ρ ∈ W) (h : ZFSet.pair ρ (ret W ζ) ∈ R) :
      ZFSet.pair ρ ζ ∈ pad W R O :=
    (pair_mem_pad h0).mpr ⟨hWO hρ, hζ, by rwa [ret_of_mem hρ]⟩
  obtain ⟨q, hq, hqη, hq'⟩ := h
  have hret {ζ : ZFSet.{u}} (h : ZFSet.pair ζ q ∈ pad W R O) :
      ζ ∈ O ∧ ret W ζ ∈ W ∧ ZFSet.pair (ret W ζ) q ∈ R := by
    obtain ⟨h1, -, h2⟩ := (pair_mem_pad h0).mp h
    rw [ret_of_mem hq] at h2
    exact ⟨h1, ret_mem h0, h2⟩
  refine ⟨q, hWO hq, hpad hη hq hqη, hq'.imp ?_ ?_⟩
  · rintro ⟨η, hη, y, hy, hqT, e, he, h⟩
    refine ⟨η, hη, y, hy, hqT, e, he, fun V hV ha i hi q' _ hle ↦ ?_⟩
    obtain ⟨h1, h2, h3⟩ := hret hle
    obtain ⟨ρ, hρ, hρq, h⟩ := h V hV ha i hi _ h2 h3
    exact ⟨ρ, hWO hρ, hpad h1 hρ hρq, h⟩
  · rintro ⟨γ, hγ, h⟩
    refine ⟨γ, hγ, fun ζ _ hle ξ hξ y hy hT ↦ ?_⟩
    obtain ⟨h1, h2, h3⟩ := hret hle
    exact h _ h2 h3 ξ hξ y hy (hTd _ _ _ (hpad h1 h2 (hrefl _ h2)) hT)

/-- A table for the padded order is a table for the order. -/
private theorem table_of_pad (hWO : W ⊆ O) (h0 : ∅ ∈ W) (hRW : R ⊆ ZFSet.prod W W)
    (hTd : ∀ ζ ζ' i, ZFSet.pair ζ' ζ ∈ pad W R O → ZFSet.pair ζ i ∈ T → ZFSet.pair ζ' i ∈ T)
    (ζ ζ' i : ZFSet.{u}) (h : ZFSet.pair ζ' ζ ∈ R) : ZFSet.pair ζ i ∈ T → ZFSet.pair ζ' i ∈ T := by
  obtain ⟨h1, h2⟩ := ZFSet.pair_mem_prod.mp (hRW h)
  exact hTd ζ ζ' i ((pair_mem_pad h0).mpr ⟨hWO h1, hWO h2, by rwa [ret_of_mem h1, ret_of_mem h2]⟩)

/-- For a padded linked order, densely many conditions decide the name in one of the two ways. -/
theorem Linked.covers_or_bounds {d : EscapeData.{u}} (hd : d.In N) (hW : d.W = aleph1In N)
    (hWO : d.W ⊆ O) {j l : ZFSet.{u}} (hj : j ∈ N) (hJ : IsJoin d j) (hR : R ∈ N)
    (hRW : R ⊆ ZFSet.prod d.W d.W) (hT : T ∈ N) (hc : c ∈ N) (hl : l ∈ N)
    (hrefl : ∀ ζ ∈ d.W, ZFSet.pair ζ ζ ∈ R)
    (hTd : ∀ ζ ζ' i, ZFSet.pair ζ' ζ ∈ pad d.W R O → ZFSet.pair ζ i ∈ T → ZFSet.pair ζ' i ∈ T)
    (hL : Linked d R c l) (h : CatchesLabelled d.W d.Z d.F r E N)
    {η₀ : ZFSet.{u}} (hη₀ : η₀ ∈ O) :
    ∃ q ∈ O, ZFSet.pair q η₀ ∈ pad d.W R O ∧
      (CoversOn O d.W d.Z d.F r E (pad d.W R O) T q ∨ BoundsOn O d.W d.Z (pad d.W R O) T q) := by
  have h0 : (∅ : ZFSet.{u}) ∈ d.W := hW ▸ omega_subset_aleph1In ZFSet.omega_zero
  exact decide_pad hWO h0 hrefl hTd hη₀ (hL.exists_covers_or_bounds hd hW hj hJ hR hT hc hl hrefl
    (table_of_pad hWO h0 hRW hTd) h (ret_mem h0))

private theorem exists_predense {J Y : ZFSet.{u}} (hR : R ∈ N) (hRW : R ⊆ ZFSet.prod (aleph1In N)
      (aleph1In N)) (hrefl : ∀ ζ ∈ aleph1In N, ZFSet.pair ζ ζ ∈ R)
    (htop : ∀ ζ ∈ aleph1In N, ZFSet.pair ζ ∅ ∈ R)
    (htr : ∀ ξ η ζ, ZFSet.pair ξ η ∈ R → ZFSet.pair η ζ ∈ R → ZFSet.pair ξ ζ ∈ R)
    (hccc : Frame.RelCCC N (aleph1In N) R) (hY : Y ∈ N) (hJ : J ∈ N) (hJc : IsCountableIn N J) :
    ∃ δ ∈ aleph1In N, ∀ j ∈ J, ∀ ζ ∈ aleph1In N, ZFSet.pair ζ j ∈ Y →
      ∃ κ ∈ δ, ZFSet.pair κ j ∈ Y ∧ Meets (aleph1In N) R κ ζ := by
  have ho := aleph1In_mem (M := N)
  have h0 : (∅ : ZFSet.{u}) ∈ aleph1In N := omega_subset_aleph1In ZFSet.omega_zero
  let Q : ForcingPoset N := {
    P := aleph1In N
    le := R
    one := ∅
    P_mem := ho
    le_mem := hR
    one_mem := empty_mem N
    one_mem_P := h0
    le_subset := hRW
    le_refl := hrefl
    le_trans := htr
    le_one := htop }
  have hD : Definable2 N (fun j γ ↦ ∀ ζ ∈ aleph1In N, ZFSet.pair ζ j ∈ Y →
      ∃ κ ∈ γ, ZFSet.pair κ j ∈ Y ∧ Meets (aleph1In N) R κ ζ) :=
    ((PureDelta0.ball 2 ((PureDelta0.pair_mem 0 1 4).imp (PureDelta0.bex 2
      ((PureDelta0.pair_mem 0 2 5).and (pureDelta0_meets 4 6 0 1))))).toDefinable2 (M := N)
      [aleph1In N, Y, R] (by simp [ho, hY, hR])).of_iff fun _ _ ↦ Iff.rfl
  obtain ⟨δ, hδ, h⟩ := exists_countable_bound hJ hJc hD fun j hj ↦ by
    let S := ZFSet.sep (fun ζ ↦ ZFSet.pair ζ j ∈ Y) (aleph1In N)
    have hS : S ∈ N := sep_mem_of_definable (((PureDelta0.pair_mem 0 1 2).toDefinable1 (M := N)
      [j, Y] (by simp [trans hJ hj, hY])).of_iff fun _ _ ↦ Iff.rfl) ho
    obtain ⟨A, hA, hAS, hAm⟩ := exists_max_antichain_in_subset Q hS ZFSet.sep_subset
    obtain ⟨hAN, hAa⟩ := (mem_antichainsIn Q).mp hA
    obtain ⟨γ, hγ, hb⟩ := exists_bound_of_isCountableIn_aleph1 (M := N) hAN
      (fun x hx ↦ (ZFSet.mem_sep.mp (hAS hx)).1) (hccc A hAN hAa.1 hAa.2)
    refine ⟨γ, hγ, fun ζ hζ hζi ↦ ?_⟩
    obtain ⟨κ, hκ, ρ, hρ, h1, h2⟩ := hAm ζ (ZFSet.mem_sep.mpr ⟨hζ, hζi⟩)
    exact ⟨κ, hb κ hκ, (ZFSet.mem_sep.mp (hAS hκ)).2, ρ, hρ, h2, h1⟩
  refine ⟨δ, hδ, fun i hi ζ hζ hζi ↦ ?_⟩
  obtain ⟨γ, hγ, hs⟩ := h i hi
  obtain ⟨κ, hκ, h⟩ := hs ζ hζ hζi
  exact ⟨κ, (isOrdinal_aleph1In.mem hδ).isTransitive _ hγ hκ, h⟩

/-- For a ccc order with countable traces, densely many conditions decide the name in one of the
two ways. -/
private theorem traces_decide (hZ : Z ∈ N) (hF : F ∈ N) (hI : I ∈ N)
    (hIc : IsCountableIn N (ZFSet.prod I F)) (hr : r ∈ N) (hEI : ∀ e ∈ E, e ⊆ I) (hR : R ∈ N)
    (hRW : R ⊆ ZFSet.prod (aleph1In N) (aleph1In N))
    (hrefl : ∀ ζ ∈ aleph1In N, ZFSet.pair ζ ζ ∈ R)
    (htop : ∀ ζ ∈ aleph1In N, ZFSet.pair ζ ∅ ∈ R)
    (htr : ∀ ξ η ζ, ZFSet.pair ξ η ∈ R → ZFSet.pair η ζ ∈ R → ZFSet.pair ξ ζ ∈ R)
    (hccc : Frame.RelCCC N (aleph1In N) R) (htraces : CountableTraces (aleph1In N) R) (hT : T ∈ N)
    (hTd : ∀ ζ ζ' i, ZFSet.pair ζ' ζ ∈ R → ZFSet.pair ζ i ∈ T → ZFSet.pair ζ' i ∈ T)
    (h : CatchesLabelled (aleph1In N) Z F r E N) {η₀ : ZFSet.{u}} (hη₀ : η₀ ∈ aleph1In N) :
    ∃ q ∈ aleph1In N, ZFSet.pair q η₀ ∈ R ∧ (CoversOn (aleph1In N) (aleph1In N) Z F r E R T q ∨
      BoundsOn (aleph1In N) (aleph1In N) Z R T q) := by
  by_cases hno : BoundsOn (aleph1In N) (aleph1In N) Z R T η₀
  · exact ⟨η₀, hη₀, hrefl _ hη₀, .inr hno⟩
  obtain ⟨W, hW⟩ : ∃ W, W = aleph1In N := ⟨_, rfl⟩
  have hWN : W ∈ N := hW ▸ aleph1In_mem
  have hIF := prod_mem hI hF
  have hηN := trans aleph1In_mem hη₀
  -- the conditions incompatible with all conditions that put a given point into the set
  let Y := ZFSet.sep (fun z ↦ ∃ κ ∈ W, ∃ i ∈ I, ∃ V ∈ F, z = ZFSet.pair κ (ZFSet.pair i V) ∧
    ∀ ρ ∈ W, ZFSet.pair ρ κ ∈ R → ¬ ∃ ξ ∈ W, ∃ y ∈ Z, ZFSet.pair ρ (ZFSet.pair ξ y) ∈ T ∧
      ZFSet.pair ξ i ∈ r ∧ ∀ n ∈ V, n ∉ y) (ZFSet.prod W (ZFSet.prod I F))
  have hY : Y ∈ N := sep_mem' (prod_mem hWN hIF) (by definable_terms)
  have hYm {κ i V : ZFSet.{u}} : ZFSet.pair κ (ZFSet.pair i V) ∈ Y ↔ κ ∈ W ∧ i ∈ I ∧ V ∈ F ∧
      ∀ ρ ∈ W, ZFSet.pair ρ κ ∈ R → ¬ ∃ ξ ∈ W, ∃ y ∈ Z, ZFSet.pair ρ (ZFSet.pair ξ y) ∈ T ∧
        ZFSet.pair ξ i ∈ r ∧ ∀ n ∈ V, n ∉ y := by
    refine ZFSet.mem_sep.trans ⟨?_, fun ⟨h1, h2, h3, h4⟩ ↦ ⟨ZFSet.pair_mem_prod.mpr ⟨h1,
      ZFSet.pair_mem_prod.mpr ⟨h2, h3⟩⟩, κ, h1, i, h2, V, h3, rfl, h4⟩⟩
    rintro ⟨-, κ', h1, i', h2, V', h3, he, h4⟩
    obtain ⟨rfl, he'⟩ := ZFSet.pair_inj.mp he
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he'
    exact ⟨h1, h2, h3, h4⟩
  obtain ⟨δ, hδ, hpre⟩ := exists_predense hR hRW hrefl htop htr hccc hY hIF hIc
  obtain ⟨δ', hδ', htraces⟩ := htraces δ hδ
  have hδN := trans aleph1In_mem hδ
  have hδN' := trans aleph1In_mem hδ'
  rw [← hW] at hpre htraces hδ hδ' hη₀ hno h ⊢
  have hδW : δ' ⊆ W := hW ▸ isOrdinal_aleph1In.isTransitive _ (hW ▸ hδ')
  -- unboundedly many indices are named by conditions with the same trace
  let A₀ := ZFSet.sep (fun ξ ↦ ∃ y ∈ Z, ∃ z ∈ W, ZFSet.pair z η₀ ∈ R ∧
    ZFSet.pair z (ZFSet.pair ξ y) ∈ T) W
  have hA₀ : A₀ ∈ N := sep_mem' hWN (by definable_terms)
  have hPd : Definable2 N (fun ζ ξ ↦ ∃ y ∈ Z, ∃ z ∈ W, (ZFSet.pair z η₀ ∈ R ∧
      ZFSet.pair z (ZFSet.pair ξ y) ∈ T) ∧ ∀ κ ∈ δ,
        (∃ ρ ∈ W, ZFSet.pair ρ κ ∈ R ∧ ZFSet.pair ρ z ∈ R) ↔
          ∃ ρ ∈ W, ZFSet.pair ρ κ ∈ R ∧ ZFSet.pair ρ ζ ∈ R) := by
    unfold Definable2
    definable_terms
  obtain ⟨ζ, hζ, hu⟩ := exists_unbounded_piece (N := N) hδN'
    (isCountableIn_of_mem_aleph1In (hW ▸ hδ')) hA₀ hPd (fun β hβ ↦ by
      by_contra! hb
      exact hno ⟨β, hW ▸ hβ, fun ζ hζ hle ξ hξ y hy h ↦
        hb ξ (ZFSet.mem_sep.mpr ⟨hξ, y, hy, ζ, hζ, hle, h⟩)⟩) (hW ▸ ZFSet.sep_subset) fun ξ hξ ↦ by
      obtain ⟨-, y, hy, z, hz, h1⟩ := ZFSet.mem_sep.mp hξ
      obtain ⟨ζ, hζ, h2⟩ := htraces z hz
      exact ⟨ζ, hζ, y, hy, z, hz, h1, h2⟩
  have hζN := trans hδN' hζ
  let A := ZFSet.pairSep (fun ξ y ↦ ∃ z ∈ W, (ZFSet.pair z η₀ ∈ R ∧
    ZFSet.pair z (ZFSet.pair ξ y) ∈ T) ∧ ∀ κ ∈ δ,
      (∃ ρ ∈ W, ZFSet.pair ρ κ ∈ R ∧ ZFSet.pair ρ z ∈ R) ↔
        ∃ ρ ∈ W, ZFSet.pair ρ κ ∈ R ∧ ZFSet.pair ρ ζ ∈ R) W Z
  have hA : A ∈ N := pairSep_mem (by
    unfold Definable2
    definable_terms) hWN hZ
  obtain ⟨η, y, hηy, e, he, hcov⟩ := h A hA (fun z hz ↦ by
    obtain ⟨ξ, hξ, y, hy, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hξ, hy⟩) fun β hβ ↦ by
      obtain ⟨ξ, hξ, ⟨y, hy, h⟩, hβξ⟩ := hu β (hW ▸ hβ)
      exact ⟨ξ, y, Filling.pair_mem_pairSep.mpr ⟨(ZFSet.mem_sep.mp hξ).1, hy, h⟩, hβξ⟩
  obtain ⟨hη, hy, q, hq, ⟨hqη, hqT⟩, hqt⟩ := Filling.pair_mem_pairSep.mp hηy
  refine ⟨q, hq, hqη, .inl ⟨η, hη, y, hy, hqT, e, he, fun V hV ha i hi q' hq' hle ↦ ?_⟩⟩
  obtain ⟨ξ, y', h1, hri, hVy⟩ := hcov V hV ha i hi
  obtain ⟨hξ, hy', z, hz, ⟨-, hzT⟩, hzt⟩ := Filling.pair_mem_pairSep.mp h1
  by_contra hcon
  obtain ⟨κ, hκ, hκY, ρ, hρ, h2, h3⟩ := hpre _ (ZFSet.pair_mem_prod.mpr ⟨hEI e he hi, hV⟩) q' hq'
    (hYm.mpr ⟨hq', hEI e he hi, hV, fun ρ hρ hle h ↦ hcon ⟨ρ, hρ, hle, h⟩⟩)
  obtain ⟨σ, hσ, h4, h5⟩ := (hzt κ hκ).mpr ((hqt κ hκ).mp ⟨ρ, hρ, h2, htr _ _ _ h3 hle⟩)
  exact (hYm.mp hκY).2.2.2 σ hσ h4 ⟨ξ, hξ, y', hy', hTd _ _ _ h5 hzT, hri, hVy⟩

/-- For a padded ccc order with countable traces, densely many conditions decide the name in one of
the two ways. -/
theorem CountableTraces.covers_or_bounds (hWO : aleph1In N ⊆ O) (hZ : Z ∈ N) (hF : F ∈ N)
    (hI : I ∈ N) (hIc : IsCountableIn N (ZFSet.prod I F)) (hr : r ∈ N) (hEI : ∀ e ∈ E, e ⊆ I)
    (hR : R ∈ N) (hRW : R ⊆ ZFSet.prod (aleph1In N) (aleph1In N))
    (hrefl : ∀ ζ ∈ aleph1In N, ZFSet.pair ζ ζ ∈ R)
    (htop : ∀ ζ ∈ aleph1In N, ZFSet.pair ζ ∅ ∈ R)
    (htr : ∀ ξ η ζ, ZFSet.pair ξ η ∈ R → ZFSet.pair η ζ ∈ R → ZFSet.pair ξ ζ ∈ R)
    (hccc : Frame.RelCCC N (aleph1In N) R) (htraces : CountableTraces (aleph1In N) R) (hT : T ∈ N)
    (hTd : ∀ ζ ζ' i, ZFSet.pair ζ' ζ ∈ pad (aleph1In N) R O →
      ZFSet.pair ζ i ∈ T → ZFSet.pair ζ' i ∈ T)
    (h : CatchesLabelled (aleph1In N) Z F r E N) {η₀ : ZFSet.{u}} (hη₀ : η₀ ∈ O) :
    ∃ q ∈ O, ZFSet.pair q η₀ ∈ pad (aleph1In N) R O ∧
      (CoversOn O (aleph1In N) Z F r E (pad (aleph1In N) R O) T q ∨
        BoundsOn O (aleph1In N) Z (pad (aleph1In N) R O) T q) := by
  have h0 : (∅ : ZFSet.{u}) ∈ aleph1In N := omega_subset_aleph1In ZFSet.omega_zero
  exact decide_pad hWO h0 hrefl hTd hη₀ (traces_decide hZ hF hI hIc hr hEI hR hRW hrefl htop htr
    hccc htraces hT (table_of_pad hWO h0 hRW hTd) h (ret_mem h0))

end Padded

end TopologyByExample.Forcing
